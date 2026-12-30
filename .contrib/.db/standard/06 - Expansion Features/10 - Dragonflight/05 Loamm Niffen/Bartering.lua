-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local HAT_APPEARS_WHEN_YOU_CLICK_DIALOG_OPTIONS_FOR_DESCRIPTION = createLocalizationString({
	readable = "Hat appears when you click dialog options (for the best price - click it a few times)",
	constant = "HAT_APPEARS_WHEN_YOU_CLICK_DIALOG_OPTIONS_FOR_DESCRIPTION",
	export = true,
	text = {
		en = "Hat appears when you click dialog options (for the best price - click it a few times)",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "点击对话选项时帽子会出现（想获得最优惠的价格，就多点几次）。",
		-- TODO: tw = "",
	},
});

local BARTER_BOULDER = 205188;
local BARTER_BRICK = 204985;
local PONZOS_CREAM = 205452;
local VOUCHER = 205453;

-- @ renown 13 all Costs and Rewards turn to Boulders, so let's have both listed
local function BarterCost(bricks, boulders)
	return {
		{"i",BARTER_BRICK,bricks},
		{"i",BARTER_BOULDER,boulders},
	};
end

local BARTERING = createHeader({
	readable = "Bartering",
	icon = 413570,
	text = {
		en = "Bartering",
		de = "Tauschhandels",
		es = "Comercio",
		-- TODO: mx = "",
		fr = "Marchandage",
		it = "Baratto",
		-- TODO: ko = "",
		pt = "Pechincha",
		ru = "Обмен",
		cn = "以物易物",
		tw = "以物易物",
	},
});

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.DF, {
	header(HEADERS.Faction, FACTION_LOAMM_NIFFEN, {
		timeline = { ADDED_10_1_0 },
		groups = {
			n(BARTERING, bubbleDownSelf({ minReputation = { FACTION_LOAMM_NIFFEN, 3 } }, {
				n(ACHIEVEMENTS, {
					ach(17841, {	-- Pyramid Scheme
						provider = { "i", 205421 },	-- Ponzo's Scheming Topper
						groups = {
							title(502),	-- <Name>, Barter Boss
						},
					}),
				}),
				n(QUESTS, sharedData({
					provider = { "n", 203516 },	-- Kayann
					coord = { 36.5, 62.5, VALDRAKKEN },
					isWeekly = true,
				}, {
					q(75286, {	-- Blacksmith's Back
						altQuests = { 75288, 75304, 75289, 75309, 75351, 75301, 75307, 75308 },
						groups = {
							objective(1, {	-- 0/10 Sturdy Expedition Shovel
								cost = {{ "i", 191304, 10 }},	-- 10x Sturdy Expedition Shovel
							}),
						},
					}),
					q(75288, {	-- Enchanted Tales with Topuiz
						altQuests = { 75286, 75304, 75289, 75309, 75351, 75301, 75307, 75308 },
						groups = {
							objective(1, {	-- 0/5 Enchant Cloak - Writ of Leech+++
								cost = {{ "i", 200035, 5 }},	-- 5x Enchant Cloak - Writ of Leech+++
							}),
							objective(2, {	-- 0/5 Enchant Cloak - Writ of Speed+++
								cost = {{ "i", 200036, 5 }},	-- 5x Enchant Cloak - Writ of Speed+++
							}),
							objective(3, {	-- 0/5 Enchant Cloak - Writ of Avoidance+++
								cost = {{ "i", 200034, 5 }},	-- 5x Enchant Cloak - Writ of Avoidance+++
							}),
						},
					}),
					q(75304, {	-- I Need... a Tailor
						altQuests = { 75286, 75288, 75289, 75309, 75351, 75301, 75307, 75308 },
						groups = {
							objective(1, {	-- 0/75 Vibrant Wildercloth Bolt++
								cost = {{ "i", 193930, 75 }},	-- 75x Vibrant Wildercloth Bolt++
							}),
						},
					}),
					q(75289, {	-- Ink Master
						altQuests = { 75286, 75288, 75304, 75309, 75351, 75301, 75307, 75308 },
						groups = {
							objective(1, {	-- 0/30 Shimmering Pigment+++
								cost = {{ "i", 198423, 30 }},	-- 30x Shimmering Pigment+++
							}),
							objective(2, {	-- 0/15 Chilled Rune++
								cost = {{ "i", 194767, 15 }},	-- 15x Chilled Rune++
							}),
						},
					}),
					q(75309, {	-- If a Gem Isn't Pretty
						altQuests = { 75286, 75288, 75304, 75289, 75351, 75301, 75307, 75308 },
						groups = {
							objective(1, {	-- 0/50 Silken Gemdust+++
								cost = {{ "i", 193370, 50 }},	-- 50x Silken Gemdust+++
							}),
							objective(2, {	-- 0/5 Alexstraszite+++
								cost = {{ "i", 192855, 5 }},	-- 5x Alexstraszite+++
							}),
							objective(3, {	-- 0/5 Ysemerald+++
								cost = {{ "i", 192861, 5 }},	-- 5x Ysemerald+++
							}),
						},
					}),
					q(75351, {	-- Keep a Leather Eye Open
						altQuests = { 75286, 75288, 75304, 75289, 75309, 75301, 75307, 75308 },
						groups = {
							objective(1, {	-- 0/10 Feral Hide Drums
								cost = {{ "i", 193470, 10 }},	-- 10x Feral Hide Drums
							}),
						},
					}),
					q(75301, {	-- Mistie's Mix Magic
						altQuests = { 75286, 75288, 75304, 75289, 75309, 75351, 75307, 75308 },
						groups = {
							objective(1, {	-- 0/50 Aerated Mana Potion+++
								cost = {{ "i", 191386, 50 }},	-- 50x Aerated Mana Potion+++
							}),
							objective(2, {	-- 0/15 Omnium Draconis++
								cost = {{ "i", 191497, 15 }},	-- 15x Omnium Draconis++
							}),
						},
					}),
					q(75307, {	-- Road to Season City
						altQuests = { 75286, 75288, 75304, 75289, 75309, 75351, 75301, 75308 },
						groups = {
							objective(1, {	-- 0/40 Yusa's Hearty Stew
								cost = {{ "i", 197793, 40 }},	-- 40x Yusa's Hearty Stew
							}),
							objective(2, {	-- 0/5 Grand Banquet of the Kalu'ak
								cost = {{ "i", 197794, 5 }},	-- 5x Grand Banquet of the Kalu'ak
							}),
						},
					}),
					q(75308, {	-- Scrybbil Engineering
						altQuests = { 75286, 75288, 75304, 75289, 75309, 75351, 75301, 75307 },
						groups = {
							objective(1, {	-- 0/2 Draconium Fisherfriend
								cost = {{ "i", 198225, 2 }},	-- 2x Draconium Fisherfriend
							}),
						},
					}),
				})),
				n(REWARDS, {
					maps = {
						ZARALEK_CAVERN,
					},
					groups = {
						i(BARTER_BRICK, {
							maxReputation = { FACTION_LOAMM_NIFFEN, 12 },
						}),
						i(BARTER_BOULDER, {
							minReputation = { FACTION_LOAMM_NIFFEN, 13 },
						}),
					},
				}),
				n(VENDORS, {
					n(203172, {	-- Dustmonger Topuiz
						coord = { 55.9, 56.8, ZARALEK_CAVERN },
						groups = {
							i(204978, {	-- Formula: Enchant Weapon - Spore Tender (RECIPE!)
								cost = { { "i", PONZOS_CREAM, 1 } },
							}),
							i(204977, {	-- Formula: Illusory Adornment: Spores (RECIPE!)
								cost = { { "i", VOUCHER, 1 } },
							}),
							i(204976, {	-- Formula: Spore Keeper's Baton (RECIPE!)
								cost = { { "i", PONZOS_CREAM, 1 } },
							}),
							i(205263, {	-- Empowered Flightstone
								cost = { { "c", 2245, 150 } },	-- 150x Flightstones
							}),
						},
					}),
					n(203612, {	-- Fanilly
						coord = { 56.7, 55.3, ZARALEK_CAVERN },
						groups = {
							i(205174, {	-- Design: B.B.F. Fist (RECIPE!)
								cost = { { "i", VOUCHER, 1 } },
							}),
							i(205176, {	-- Design: Figurine of the Gathering Storm (RECIPE!)
								cost = { { "i", PONZOS_CREAM, 1 } },
							}),
							i(205175, {	-- Design: Statuette of Foreseen Power (RECIPE!)
								cost = { { "i", PONZOS_CREAM, 1 } },
							}),
						},
					}),
					n(203644, {	-- Garram
						coord = { 57.3, 55.9, ZARALEK_CAVERN },
						groups = {
							i(204970, {	-- Pattern: Adaptive Dracothyst Armguards (RECIPE!)
								cost = { { "i", VOUCHER, 1 } },
							}),
							i(204974, {	-- Pattern: Lambent Armor Kit (RECIPE!)
								cost = { { "i", VOUCHER, 1 } },
							}),
							i(204969, {	-- Pattern: Spore Colony Shoulderguards (RECIPE!)
								cost = { { "i", PONZOS_CREAM, 1 } },
							}),
						},
					}),
					n(203170, {	-- Kilnmaster Crubus
						coord = { 57.1, 55.0, ZARALEK_CAVERN },
						groups = {
							i(205137, {	-- Plans: Shadowed Alloy (RECIPE!)
								cost = { { "i", PONZOS_CREAM, 1 } },
							}),
							i(205143, {	-- Plans: Shadowed Belt Clasp (RECIPE!)
								cost = { { "i", VOUCHER, 1 } },
							}),
							i(204634),	-- Rot Resistant Cauldron
						},
					}),
					n(203607, {	-- Mistie
						coord = { 56.0, 56.5, ZARALEK_CAVERN },
						groups = {
							i(204984, {	-- Recipe: Stinky Bright Potion (RECIPE!)
								cost = { { "i", VOUCHER, 1 } },
							}),
							i(204631, {	-- Recipe: Transmute: Dracothyst (RECIPE!)
								cost = { { "i", PONZOS_CREAM, 1 } },
							}),
						},
					}),
					n(203609, {	-- Phiary <Cooking>
						coord = { 56.9, 56.3, ZARALEK_CAVERN },
						groups = {
							i(205690, {	-- Barter-B-Q
								cost = BarterCost(5, 1),
							}),
						}
					}),
					n(204693, {	-- Ponzo
						coord = { 58.1, 53.8, ZARALEK_CAVERN },
						groups = {
							i(BARTER_BOULDER, {
								cost = { { "i", BARTER_BRICK, 3 } },
							}),
							i(PONZOS_CREAM, {
								cost = BarterCost(25, 10),
							}),
							i(VOUCHER, {
								cost = BarterCost(80, 40),
							}),
							i(205984, {	-- Bartered Dig Map
								questID = 76077,
								isWeekly = true,
								cost = BarterCost(3, 1),
							}),
							i(225881, {	-- Big Bag of Barter Boulders
								cost = { { "i", 225798, 1 } },	-- Intricately Carved Barter Boulder
								timeline = {ADDED_11_0_2}
							}),
							i(203308, {	-- Winding Slitherdrake: Hairy Brow (MM!)
								cost = BarterCost(55, 30),
							}),
							i(203312, {	-- Winding Slitherdrake: Cluster Chin Horn (MM!)
								cost = BarterCost(55, 30),
							}),
							i(203346, {	-- Winding Slitherdrake: Curled Nose (MM!)
								cost = BarterCost(55, 30),
							}),
							i(205120, {	-- Thimblerig (PET!)
								cost = BarterCost(85, 45),
							}),
							i(205209, {	-- Boulder Hauler (MOUNT!)
								cost = BarterCost(170, 85),
							}),
							-- Professions
							i(205440, {	-- Bartered Alchemy Journal (CI!)
								requireSkill = ALCHEMY,
								cost = BarterCost(90, 40),
							}),
							i(205439, {	-- Bartered Blacksmithing Journal (CI!)
								requireSkill = BLACKSMITHING,
								cost = BarterCost(90, 40),
							}),
							i(205438, {	-- Bartered Enchanting Journal (CI!)
								requireSkill = ENCHANTING,
								cost = BarterCost(90, 40),
							}),
							i(205436, {	-- Bartered Engineering Journal (CI!)
								requireSkill = ENGINEERING,
								cost = BarterCost(90, 40),
							}),
							i(205445, {	-- Bartered Herbalism Journal (CI!)
								requireSkill = HERBALISM,
								cost = BarterCost(90, 40),
							}),
							i(205441, {	-- Bartered Inscription Journal (CI!)
								requireSkill = INSCRIPTION,
								cost = BarterCost(90, 40),
							}),
							i(205435, {	-- Bartered Jewelcrafting Journal (CI!)
								requireSkill = JEWELCRAFTING,
								cost = BarterCost(90, 40),
							}),
							i(205437, {	-- Bartered Leatherworking Journal (CI!)
								requireSkill = LEATHERWORKING,
								cost = BarterCost(90, 40),
							}),
							i(205443, {	-- Bartered Mining Journal (CI!)
								requireSkill = MINING,
								cost = BarterCost(90, 40),
							}),
							i(205444, {	-- Bartered Skinning Journal (CI!)
								requireSkill = SKINNING,
								cost = BarterCost(90, 40),
							}),
							i(205442, {	-- Bartered Tailoring Journal (CI!)
								requireSkill = TAILORING,
								cost = BarterCost(90, 40),
							}),
							i(205429, {	-- Bartered Alchemy Notes (CI!)
								requireSkill = ALCHEMY,
								cost = BarterCost(35, 25),
							}),
							i(205428, {	-- Bartered Blacksmithing Notes (CI!)
								requireSkill = BLACKSMITHING,
								cost = BarterCost(35, 25),
							}),
							i(205427, {	-- Bartered Enchanting Notes (CI!)
								requireSkill = ENCHANTING,
								cost = BarterCost(35, 25),
							}),
							i(205425, {	-- Bartered Engineering Notes (CI!)
								requireSkill = ENGINEERING,
								cost = BarterCost(35, 25),
							}),
							i(205434, {	-- Bartered Herbalism Notes (CI!)
								requireSkill = HERBALISM,
								cost = BarterCost(35, 25),
							}),
							i(205430, {	-- Bartered Inscription Notes (CI!)
								requireSkill = INSCRIPTION,
								cost = BarterCost(35, 25),
							}),
							i(205424, {	-- Bartered Jewelcrafting Notes (CI!)
								requireSkill = JEWELCRAFTING,
								cost = BarterCost(35, 25),
							}),
							i(205426, {	-- Bartered Leatherworking Notes (CI!)
								requireSkill = LEATHERWORKING,
								cost = BarterCost(35, 25),
							}),
							i(205432, {	-- Bartered Mining Notes (CI!)
								requireSkill = MINING,
								cost = BarterCost(35, 25),
							}),
							i(205433, {	-- Bartered Skinning Notes (CI!)
								requireSkill = SKINNING,
								cost = BarterCost(35, 25),
							}),
							i(205431, {	-- Bartered Tailoring Notes (CI!)
								requireSkill = TAILORING,
								cost = BarterCost(35, 25),
							}),
							-- Cosmetic
							i(205421, {	-- Ponzo's Scheming Topper
								description = HAT_APPEARS_WHEN_YOU_CLICK_DIALOG_OPTIONS_FOR_DESCRIPTION,
								cost = { { "i", BARTER_BOULDER, 249 } },
							}),
						},
					}),
					n(203608, {	-- Rossmar
						coord = { 56.1, 56.7, ZARALEK_CAVERN },
						groups = {
							i(205138, {	-- Pattern: Medical Wrap Kit (RECIPE!)
								cost = { { "i", VOUCHER, 1 } },
							}),
							i(205139, {	-- Pattern: Reserve Parachute (RECIPE!)
								cost = { { "i", VOUCHER, 1 } },
							}),
						}
					}),
					n(203171, {	-- Scridorsa the Chiseler
						coord = { 55.8, 55.7, ZARALEK_CAVERN },
						groups = {
							i(205136, {	-- Technique: Contract: Loamm Niffen (RECIPE!)
								cost = { { "i", VOUCHER, 1 } },
							}),
							i(205132, {	-- Technique: Glyph of the Chosen Glaive (RECIPE!)
								cost = { { "i", VOUCHER, 1 } },
							}),
							i(205133, {	-- Technique: Glyph of the Heaved Armament (RECIPE!)
								cost = { { "i", VOUCHER, 1 } },
							}),
							i(205135, {	-- Technique: Hissing Rune (RECIPE!)
								cost = { { "i", PONZOS_CREAM, 1 } },
							}),
							i(205134, {	-- Technique: Vantus Rune: Aberrus, the Shadowed Crucible (RECIPE!)
								cost = { { "i", PONZOS_CREAM, 1 } },
							}),
							i(205131, {	-- Technique: Winding Slitherdrake: Small Finned Throat (RECIPE!)
								cost = { { "i", PONZOS_CREAM, 1 } },
							}),
							i(205130, {	-- Technique: Winding Slitherdrake: White Hair (RECIPE!)
								cost = { { "i", VOUCHER, 1 } },
							}),
						},
					}),
					n(203610, {	-- Scrybbil
						coord = { 55.8, 55.9, ZARALEK_CAVERN },
						groups = {
							i(205178, {	-- Schematic: Mallard Mortar (RECIPE!)
								cost = { { "i", VOUCHER, 1 } },
							}),
							i(204844, {	-- Schematic: Polarity Bomb (RECIPE!)
								cost = { { "i", PONZOS_CREAM, 1 } },
							}),
						},
					}),
				}),
			})),
		},
	}),
}));
