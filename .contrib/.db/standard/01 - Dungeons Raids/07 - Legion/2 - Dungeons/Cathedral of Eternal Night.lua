-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

-- Descriptions used by this file.
local THIS_IS_A_RARE_DROP_FROM_THE_HELLBLAZE_DESCRIPTION = createLocalizationString({
	readable = "This is a rare drop from the Hellblaze Temptress mobs in the Cathedral of Eternal Night...",
	constant = "THIS_IS_A_RARE_DROP_FROM_THE_HELLBLAZE_DESCRIPTION",
	export = true,
	text = {
		en = "This is a rare drop from the Hellblaze Temptress mobs in the Cathedral of Eternal Night, on Heroic or Mythic difficulty.\n\nThere are 7 Temptress' available before the first boss. Kill all 7 and then reset the dungeon.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这是在英雄或史诗难度下，永夜大教堂中的地狱烈焰魅魔稀有掉落的物品。\n\n第一个首领前共有 7 个魅魔。击杀全部 7 个，然后重置地下城。",
		-- TODO: tw = "",
	},
});
local NEED_TO_BE_IN_A_FULL_MAN_PARTY_DESCRIPTION = createLocalizationString({
	readable = "Need to be in a full 5 man party for this achievement.",
	constant = "NEED_TO_BE_IN_A_FULL_MAN_PARTY_DESCRIPTION",
	export = true,
	text = {
		en = "Need to be in a full 5 man party for this achievement.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要组成完整的 5 人小队才能获得此成就。",
		-- TODO: tw = "",
	},
});

root(ROOTS.Instances, expansion(EXPANSION.LEGION, {
	inst(900, {	-- Cathedral of Eternal Night
		coord = { 64.7, 16.6, BROKEN_SHORE },
		timeline = { ADDED_7_2_0 },
		maps = { 845, 846, 847, 848, 849 },
		groups = {
			n(WORLD_QUESTS, {
				q(46867, {	-- Cathedral of Eternal Night: Fel Beast
					sourceQuests = { 46773 },	-- The Command Center
					isWorldQuest = true,
					groups = {
						objective(1, {	-- 0/1 Wa'glur Slain
							provider = { "n", 120713 },	-- Wa'glur
						}),
						objective(2, {	-- 0/1 Mephistroth Slain
							provider = { "n", 116944 },	-- Mephistroth
						}),
					},
				}),
				q(46868, {	-- Cathedral of Eternal Night: Infernal Dead
					sourceQuests = { 46773 },	-- The Command Center
					isWorldQuest = true,
					groups = {
						objective(1, {	-- 0/1 Serilis Slain
							provider = { "n", 120716 },	-- Dreadspeaker Serilis
						}),
						objective(2, {	-- 0/1 Mephistroth Slain
							provider = { "n", 116944 },	-- Mephistroth
						}),
					},
				}),
				q(46844, {	-- Cathedral of Eternal Night: Mistress of Blades
					sourceQuests = { 46773 },	-- The Command Center
					isWorldQuest = true,
					groups = {
						objective(1, {	-- 0/1 Larithia Slain
							provider = { "n", 120712 },	-- Larithia
						}),
						objective(2, {	-- 0/1 Mephistroth Slain
							provider = { "n", 116944 },	-- Mephistroth
						}),
					},
				}),
				q(46865, {	-- Cathedral of Eternal Night: Mother of Flame
					sourceQuests = { 46773 },	-- The Command Center
					isWorldQuest = true,
					groups = {
						objective(1, {	-- 0/1 Raga'yut Slain
							provider = { "n", 120715 },	-- Raga'yut
						}),
						objective(2, {	-- 0/1 Mephistroth Slain
							provider = { "n", 116944 },	-- Mephistroth
						}),
					},
				}),
				q(46869, {	-- Cathedral of Eternal Night: Temptress of Pain
					sourceQuests = { 46773 },	-- The Command Center
					isWorldQuest = true,
					groups = {
						objective(1, {	-- 0/1 Dominix Slain
							provider = { "n", 120717 },	-- Mistress Dominix
						}),
						objective(2, {	-- 0/1 Mephistroth Slain
							provider = { "n", 116944 },	-- Mephistroth
						}),
					},
				}),
			}),
			n(ZONE_DROPS, {
				crs = {
					118704,	-- Dul'zak
					118723,	-- Gazerax
					118705,	-- Nal'asha
					120713,	-- Wa'glur
					120716,	-- Dreadspeaker Serilis
					120715,	-- Raga'yut
					120717,	-- Mistress Dominix
				},
				groups = sharedData({
					bonusID = 1812,
				},{
					i(147514),	-- Felguard Destroyer's Legplates
					i(147515),	-- Hellblaze Invader's Greaves
					i(147517),	-- Inquisitor's Battle Cowl
					i(147516),	-- Legion Stalker's Hood
					i(147117, {	-- Orb of the Fel Temptress (CI!)
						description = THIS_IS_A_RARE_DROP_FROM_THE_HELLBLAZE_DESCRIPTION,
						crs = {
							120366,	-- Hellblaze Temptress
							118714,	-- Hellblaze Temptress
						},
						ignoreBonus = true,
					}),
				}),
			}),
			d(DIFFICULTY.DUNGEON.HEROIC, {
				cr(117193, e(1905, {	-- Agronox
					i(144469),	-- Caretaker's Budding Mantle
					i(144491),	-- Choking Vine Bindings
					i(144490),	-- Corruption-Fused Stompers
					i(144468),	-- Felpruner's Shroud
					i(144470),	-- Grovetender's Handwraps
					i(144497),	-- Petrified Husk Girdle
					i(144477),	-- Splinters of Agronox
					i(144483),	-- Spore-Coated Vest
					i(144498),	-- Vambraces of Fel Crust
					i(144458),	-- Agronox's Unsullied Heartwood
					i(144459),	-- Knot of Fel
				})),
				cr(117194, e(1906, {	-- Thrashbite the Scornful
					i(144492),	-- Chain-Draped Gauntlets
					i(144482),	-- Fel-Oiled Infernal Machine
					i(144493),	-- Link-Lashed Spaulders
					i(144479),	-- Master Thrasher's Lockcollar
					i(144485),	-- Mo'arg Heavyweight's Wristwraps
					i(144471),	-- Pulverizing Felsoles
					i(144484),	-- Tattered Scornful Leggings
					i(144499),	-- Tenderized Breastplate
					i(144472),	-- Thrashbite's Cummerbund
					i(144462),	-- Fel-Tempered Link
					i(144460),	-- Fury of the Scorned
					i(144461),	-- Thrashbite's Spite
				})),
				cr(119542, e(1904, {	-- Domatrax
					i(144496),	-- Burning Chain Waistguard
					i(144476),	-- Cloak of the Unending Assault
					i(144475),	-- Dark Mistress' Cuffs
					i(144495),	-- Domatrax's Chain Hauberk
					i(144488),	-- Feaster Hide Gloves
					i(144503),	-- Helm of Domatrax
					i(144481),	-- Ring of Fel Domination
					i(144474),	-- Sheer Felwoven Hosiery
					i(144489),	-- Shoulderguards of Legion Domination
					i(144500),	-- Two-Toed Thrashstompers
					i(144466),	-- Gore-Flecked Feaster Fang
					i(144467),	-- Vial of Eternal Moon
				})),
				cr(120793, e(1878, {	-- Mephistroth
					ach(11700),	-- Cathedral of Eternal Night
					ach(11701),	-- Heroic: Cathedral of Eternal Night
					i(144478),	-- Band of Dark Solitude
					i(144486),	-- Cerulean Shadowfade Belt
					i(144501),	-- Dread Commander's Pauldrons
					i(144480),	-- Dreadstone of Endless Shadows
					i(144494),	-- Imposing Dreadsoul Headgear
					i(144473),	-- Nathrezim Acolyte's Robes
					i(144502),	-- Shadowed Grips of the Nathrezim
					i(144487),	-- Treads of Creeping Shadows
					i(144465),	-- Essence of the Legion Tempest
					i(144464),	-- Mephistroth's Nail
					i(144463),	-- Shard of Kaldorei Stained Glass
				})),
			}),
			d(DIFFICULTY.DUNGEON.MYTHIC, {
				ItemAppearanceModifierID = 0,
				groups = {
					cr(117193, e(1905, {	-- Agronox
						ach(11768, {	-- Boom Bloom
							crs = { 121695 },	-- Budding Flower
						}),
						i(144469),	-- Caretaker's Budding Mantle
						i(144491),	-- Choking Vine Bindings
						i(144490),	-- Corruption-Fused Stompers
						i(144468),	-- Felpruner's Shroud
						i(144470),	-- Grovetender's Handwraps
						i(144497),	-- Petrified Husk Girdle
						i(144477),	-- Splinters of Agronox
						i(144483),	-- Spore-Coated Vest
						i(144498),	-- Vambraces of Fel Crust
						i(144458),	-- Agronox's Unsullied Heartwood
						i(144459),	-- Knot of Fel
					})),
					cr(117194, e(1906, {	-- Thrashbite the Scornful
						ach(11769, {	-- A Steamy Romance Saga
							description = NEED_TO_BE_IN_A_FULL_MAN_PARTY_DESCRIPTION,
						}),
						i(144492),	-- Chain-Draped Gauntlets
						i(144482),	-- Fel-Oiled Infernal Machine
						i(144493),	-- Link-Lashed Spaulders
						i(144479),	-- Master Thrasher's Lockcollar
						i(144485),	-- Mo'arg Heavyweight's Wristwraps
						i(144471),	-- Pulverizing Felsoles
						i(144484),	-- Tattered Scornful Leggings
						i(144499),	-- Tenderized Breastplate
						i(144472),	-- Thrashbite's Cummerbund
						i(144462),	-- Fel-Tempered Link
						i(144460),	-- Fury of the Scorned
						i(144461),	-- Thrashbite's Spite
					})),
					cr(119542, e(1904, {	-- Domatrax
						i(144496),	-- Burning Chain Waistguard
						i(144476),	-- Cloak of the Unending Assault
						i(144475),	-- Dark Mistress' Cuffs
						i(144495),	-- Domatrax's Chain Hauberk
						i(144488),	-- Feaster Hide Gloves
						i(144503),	-- Helm of Domatrax
						i(144481),	-- Ring of Fel Domination
						i(144474),	-- Sheer Felwoven Hosiery
						i(144489),	-- Shoulderguards of Legion Domination
						i(144500),	-- Two-Toed Thrashstompers
						i(144466),	-- Gore-Flecked Feaster Fang
						i(144467),	-- Vial of Eternal Moon
					})),
					cr(120793, e(1878, {	-- Mephistroth
						ach(11703),	-- Master of Shadows
						ach(11702),	-- Mythic: Cathedral of Eternal Night
						i(144478),	-- Band of Dark Solitude
						i(144486),	-- Cerulean Shadowfade Belt
						i(144501),	-- Dread Commander's Pauldrons
						i(144480),	-- Dreadstone of Endless Shadows
						i(144494),	-- Imposing Dreadsoul Headgear
						i(144473),	-- Nathrezim Acolyte's Robes
						i(144502),	-- Shadowed Grips of the Nathrezim
						i(144487),	-- Treads of Creeping Shadows
						i(144465),	-- Essence of the Legion Tempest
						i(144464),	-- Mephistroth's Nail
						i(144463),	-- Shard of Kaldorei Stained Glass
					})),
				},
			}),
		},
	}),
}));
