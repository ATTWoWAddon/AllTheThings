---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local RARE_CAN_BE_SUMMONED_AND_KILLED_ONLY_WHEN_DESCRIPTION = createLocalizationString({
	readable = "Rare can be summoned and killed only when someone is doing a Warrant quest.",
	constant = "RARE_CAN_BE_SUMMONED_AND_KILLED_ONLY_WHEN_DESCRIPTION",
	export = true,
	text = {
		en = "Rare can be summoned and killed only when someone is doing a Warrant quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "只有在有人执行悬赏任务时，才能召唤并击杀该稀有怪。",
		-- TODO: tw = "",
	},
});
local YOU_NEED_TO_INTERACT_WITH_SPECTRAL_LANTERN_DEWMINDER_DESCRIPTION = createLocalizationString({
	readable = "You need to interact with Spectral Lantern, Dewminder, Earthy Succulent, and Windcatche...",
	constant = "YOU_NEED_TO_INTERACT_WITH_SPECTRAL_LANTERN_DEWMINDER_DESCRIPTION",
	export = true,
	text = {
		en = "You need to interact with Spectral Lantern, Dewminder, Earthy Succulent, and Windcatcher inside The Oasis. Their positions are marked on the minimap.\nOnce you have obtained the buffs, you can summon Heka'tamos at the Brazier of Elemental Union near his spawn point.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "你需要与绿洲内的幽灵灯笼、凝露者、大地多肉植物和捕风者交互。它们的位置已标记在小地图上。\n获得这些增益后，你可以在其刷新点附近的元素融合火盆处召唤赫卡塔莫斯。",
		-- TODO: tw = "",
	},
});
local RARE_CAN_BE_SUMMONED_AND_KILLED_ONLY_DURING_DESCRIPTION = createLocalizationString({
	readable = "Rare can be summoned and killed only during the 'Devourer Attack: The Oasis'.",
	constant = "RARE_CAN_BE_SUMMONED_AND_KILLED_ONLY_DURING_DESCRIPTION",
	export = true,
	text = {
		en = "Rare can be summoned and killed only during the 'Devourer Attack: The Oasis'.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "只有在“吞噬者进攻：绿洲”期间，才能召唤并击杀该稀有怪。",
		-- TODO: tw = "",
	},
});
local SUGGESTION_DO_NOT_TURN_IN_QUEST_OBTAINED_FROM_DESCRIPTION = createLocalizationString({
	readable = "SUGGESTION: Do not turn in quest obtained from this item unless you have 'Ecological Su...",
	constant = "SUGGESTION_DO_NOT_TURN_IN_QUEST_OBTAINED_FROM_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFE50D12SUGGESTION:|r Do not turn in quest obtained from this item unless you have 'Ecological Succession' world quest active. Contributes 20% towards World Quest completion.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFE50D12建议：|r除非你已激活“生态演替”世界任务，否则不要上交从该物品获得的任务。它对世界任务完成度的贡献为20%。",
		-- TODO: tw = "",
	},
});
local MALEKTA_IS_BURROWED_UNDER_THE_GROUND_JUMP_AROUND_DESCRIPTION = createLocalizationString({
	readable = "Malek'ta is burrowed under the ground. Jump around to lure it out.",
	constant = "MALEKTA_IS_BURROWED_UNDER_THE_GROUND_JUMP_AROUND_DESCRIPTION",
	export = true,
	text = {
		en = "Malek'ta is burrowed under the ground. Jump around to lure it out.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "马莱克塔藏在地下。四处跳跃把它引出来。",
		-- TODO: tw = "",
	},
});
local RARE_CAN_BE_SUMMONED_AND_KILLED_ONLY_DURING_C271A_DESCRIPTION = createLocalizationString({
	readable = "Rare can be summoned and killed only during the 'Devourer Attack: Eco-dome: Primus'.",
	constant = "RARE_CAN_BE_SUMMONED_AND_KILLED_ONLY_DURING_C271A_DESCRIPTION",
	export = true,
	text = {
		en = "Rare can be summoned and killed only during the 'Devourer Attack: Eco-dome: Primus'.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "只有在“吞噬者进攻：生态穹顶：普里穆斯”期间，才能召唤并击杀该稀有怪。",
		-- TODO: tw = "",
	},
});
local RARE_CAN_BE_SUMMONED_AND_KILLED_ONLY_DURING_C78AA_DESCRIPTION = createLocalizationString({
	readable = "Rare can be summoned and killed only during the 'Devourer Attack: The Atrium'.",
	constant = "RARE_CAN_BE_SUMMONED_AND_KILLED_ONLY_DURING_C78AA_DESCRIPTION",
	export = true,
	text = {
		en = "Rare can be summoned and killed only during the 'Devourer Attack: The Atrium'.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "只有在“吞噬者进攻：中庭”期间，才能召唤并击杀该稀有怪。",
		-- TODO: tw = "",
	},
});
local RARE_CAN_BE_SUMMONED_AND_KILLED_ONLY_DURING_0B30B_DESCRIPTION = createLocalizationString({
	readable = "Rare can be summoned and killed only during the 'Devourer Attack: Tazavesh'.",
	constant = "RARE_CAN_BE_SUMMONED_AND_KILLED_ONLY_DURING_0B30B_DESCRIPTION",
	export = true,
	text = {
		en = "Rare can be summoned and killed only during the 'Devourer Attack: Tazavesh'.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "只有在“吞噬者进攻：塔扎维什”期间，才能召唤并击杀该稀有怪。",
		-- TODO: tw = "",
	},
});
local DEVOURED_ENERGY_PODS_CAN_BE_OBTAINED_BY_KILLING_DESCRIPTION = createLocalizationString({
	readable = "Devoured Energy-Pods can be obtained by killing Rare Elite Bosses of the 'Devourer Atta...",
	constant = "DEVOURED_ENERGY_PODS_CAN_BE_OBTAINED_BY_KILLING_DESCRIPTION",
	export = true,
	text = {
		en = "|cff1eff00Devoured Energy-Pods|r can be obtained by killing Rare Elite Bosses of the 'Devourer Attacks'\n1 Energy-Pod can be obtained per Rare, Warband, and Week.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cff1eff00被吞噬的能量荚|r可通过击杀“吞噬者进攻”中的稀有精英首领获得。\n每个战团每周每个稀有精英可获得1个能量荚。",
		-- TODO: tw = "",
	},
});

maproot(KHAZ_ALGAR, KARESH, {
	n(RARES, sharedData({
		isDaily = true,
	},{
		n(232098, {	-- "Chowdar" <Escaped Auction Parcel #8675308>
			coords = {	-- Runs between the coordinates
				{ 81.9, 75.6, KARESH_TAZAVESH },
				{ 76.5, 76.8, KARESH_TAZAVESH },
				{ 72.8, 84.2, KARESH_TAZAVESH },
			},
			questID = 90587,
			groups = {
				i(242323),	-- Chowdar's Favorite Ribbon (TOY!)
				i(239477),	-- Reshii Brute's Epaulettes
				i(239455),	-- Reshii Magi's Bands
				i(239460),	-- Reshii Scout's Breeches
				hqt_bonusRenown_weekly(90676, FACTION_THE_KARESH_TRUST),	-- Bonus Rep: "Chowdar"
			},
		}),
		n(241956, {	-- Arcana-Monger So'zer
			description = RARE_CAN_BE_SUMMONED_AND_KILLED_ONLY_WHEN_DESCRIPTION,
			coord = { 33.6, 36.9, KARESH_TAZAVESH },
			questID = 90696,
			groups = {
				i(239474),	-- Reshii Brute's Handguards
				i(239456),	-- Reshii Scout's Jerkin
				i(239467),	-- Reshii Skirmisher's Cowl
				hqt_bonusRenown_weekly(90697, FACTION_THE_KARESH_TRUST),	-- Bonus Rep: "Arcana-Monger So'zer"
			},
		}),
		n(238540, {	-- Grubber
			description = RARE_CAN_BE_SUMMONED_AND_KILLED_ONLY_WHEN_DESCRIPTION,
			coord = { 71.2, 57.2, KARESH_TAZAVESH },
			isDaily = IGNORED_VALUE,
			isWeekly = true,
			questID = 90698,
			provider = { "o", 517436 },	-- Vignette
			groups = {
				i(239478),	-- Reshii Brute's Greatbelt
				i(239454),	-- Reshii Magi's Cord
				i(246064),	-- Reshii Magi's Pendant
				i(239463),	-- Reshii Scout's Bracers
				i(239465),	-- Reshii Skirmisher's Boots
				i(239469),	-- Reshii Skirmisher's Pauldrons
				hqt_bonusRenown_weekly(90699, FACTION_THE_KARESH_TRUST),	-- Bonus Rep: Grubber
			},
		}),
		n(245998, {	-- Heka'tamos <the Elemental Disjunction>
			description = YOU_NEED_TO_INTERACT_WITH_SPECTRAL_LANTERN_DEWMINDER_DESCRIPTION,
			coords = {
				{ 75.2, 31.0, KARESH },
			},
			crs = {
				246163,	-- Heka'tamos [Vignette]
			},
			questID = 91276,
			groups = {
				i(245272),	-- Heka'Tarnos, Bringer of Discord (PET!)
				i(246065),	-- Reshii Magi's Band
				i(246064),	-- Reshii Magi's Pendant
				hqt_bonusRenown_weekly(91422, FACTION_THE_KARESH_TRUST),	-- Bonus Rep: Heka'tamos
			},
		}),
		n(238536, {	-- Hollowbane
			description = RARE_CAN_BE_SUMMONED_AND_KILLED_ONLY_WHEN_DESCRIPTION,
			coord = { 48.4, 16.9, KARESH },
			questID = 90689,
			groups = {
				i(239477),	-- Reshii Brute's Epaulettes
				i(239473),	-- Reshii Brute's Sollerets
				i(239462),	-- Reshii Scout's Belt
				i(239471),	-- Reshii Skirmisher's Armguards
				hqt_bonusRenown_weekly(90691, FACTION_THE_KARESH_TRUST),	-- Bonus Rep: Hollowbane
			},
		}),
		n(231229, {	-- Korgoth the Hungerer
			description = RARE_CAN_BE_SUMMONED_AND_KILLED_ONLY_DURING_DESCRIPTION,
			coord = { 71.5, 27.4, KARESH },
			crs = { 231232 },	-- Devourer Attack (Vignette)
			questID = 91286,
			isDaily = IGNORED_VALUE,
			isWeekly = true,
			groups = {
				i(232467, {	-- Crystallized Anima (QS!)
					description = SUGGESTION_DO_NOT_TURN_IN_QUEST_OBTAINED_FROM_DESCRIPTION,
				}),
				q(91309, {	-- Devoured Energy-Pod (QS!) loot lockout after the completion of 'Devourer Attack: The Oasis' (84993)
					name = "Devoured Energy-Pod Devourer Attack: The Oasis",
					isWeekly = true,
					groups = {
						i(246240),	-- Devoured Energy-Pod
					},
				}),
				i(239475),	-- Reshii Brute's Helmet
				i(240116),	-- Reshii Brute's Longsword
				i(240118),	-- Reshii Brute's Spear
				i(240115),	-- Reshii Brute's Warmace
				i(240117),	-- Reshii Magi's Wand
				i(240111),	-- Reshii Skirmisher's Axe
				i(240114),	-- Reshii Skirmisher's Morningstar
				i(240119),	-- Reshii Skirmisher's Staff
				hqt_bonusRenown_weekly(91433, FACTION_THE_KARESH_TRUST),	-- Bonus Rep: Korgoth the Hungerer
			},
		}),
		n(245997, {	-- Malek'ta <The Jaws of Oblivion>
			description = MALEKTA_IS_BURROWED_UNDER_THE_GROUND_JUMP_AROUND_DESCRIPTION,
			coord = { 54.1, 58.8, KARESH },
			questID = 91275,
			groups = {
				i(245214),	-- Palek'ti, the Mouth of Nothingness (PET!)
				i(240169),	-- Reshii Magi's Amulet
				i(240168),	-- Reshii Magi's Seal
				hqt_bonusRenown_weekly(91421, FACTION_THE_KARESH_TRUST),	-- Bonus Rep: Malek'ta
			},
		}),
		n(234970, {	-- Miasmawrath
			description = RARE_CAN_BE_SUMMONED_AND_KILLED_ONLY_DURING_C271A_DESCRIPTION,
			coord = { 50.6, 54.1, KARESH },
			crs = { 234967 },	-- Soroth Miasmawrath (Vignette)
			questID = 91287,
			isDaily = IGNORED_VALUE,
			isWeekly = true,
			groups = {
				i(238663, {	-- Crystallized Anima (QS!)
					description = SUGGESTION_DO_NOT_TURN_IN_QUEST_OBTAINED_FROM_DESCRIPTION,
				}),
				q(91310, {	-- Devoured Energy-Pod (QS!) loot lockout after the completion of 'Devourer Attack: Eco-dome: Primus' (86447)
					name = "Devoured Energy-Pod Devourer Attack: Eco-dome Primus",
					isWeekly = true,
					groups = {
						i(246240),	-- Devoured Energy-Pod
					},
				}),
				i(240121),	-- Reshii Brute's Barrier
				i(240116),	-- Reshii Brute's Longsword
				i(240118),	-- Reshii Brute's Spear
				i(240115),	-- Reshii Brute's Warmace
				i(240113),	-- Reshii Magi's Dagger
				i(240117),	-- Reshii Magi's Wand
				i(240112),	-- Reshii Scout's Blade
				i(240111),	-- Reshii Skirmisher's Axe
				i(240119),	-- Reshii Skirmisher's Staff
				hqt_bonusRenown_weekly(91434, FACTION_THE_KARESH_TRUST),	-- Bonus Rep: Miasmawrath
			},
		}),
		n(235422, {	-- Phase-Thief Tezra
			-- coord = { x, y, KARESH },
			-- questID = ,
		}),
		n(241920, {	-- Purple Peat
			description = RARE_CAN_BE_SUMMONED_AND_KILLED_ONLY_WHEN_DESCRIPTION,
			coord = { 42.5, 57.5, KARESH },
			questID = 90692,
			isDaily = IGNORED_VALUE,
			isWeekly = true,
			groups = {
				i(239472),	-- Reshii Brute's Breastplate
				i(240168),	-- Reshii Magi's Seal
				i(239448),	-- Reshii Magi's Vestments
				i(239460),	-- Reshii Scout's Breeches
				i(239459),	-- Reshii Scout's Hood
				i(239466),	-- Reshii Skirmisher's Gauntlets
				hqt_bonusRenown_weekly(90693, FACTION_THE_KARESH_TRUST),	-- Bonus Rep: Purple Peat (TODO: swap with rare questID if wrong)
			},
		}),
		n(238135, {	-- Shatterpulse
			description = RARE_CAN_BE_SUMMONED_AND_KILLED_ONLY_WHEN_DESCRIPTION,
			coord = { 49.2, 28.2, KARESH },
			questID = 90687,
			groups = {
				i(239452),	-- Reshii Magi's Leggings
				hqt_bonusRenown_weekly(90688, FACTION_THE_KARESH_TRUST),	-- Bonus Rep: Shatterpulse (TODO: swap with rare questID if wrong)
			},
		}),
		n(235087, {	-- The Harvester
			description = RARE_CAN_BE_SUMMONED_AND_KILLED_ONLY_DURING_C78AA_DESCRIPTION,
			coord = { 49.5, 64.2, KARESH },
			crs = { 235085 },	-- Devourer Attack 3 [DNT] (Vignette)
			questID = 91289,
			isDaily = IGNORED_VALUE,
			isWeekly = true,
			groups = {
				i(238664, {	-- Crystallized Anima (QS!)
					description = SUGGESTION_DO_NOT_TURN_IN_QUEST_OBTAINED_FROM_DESCRIPTION,
				}),
				q(91311, {	-- Devoured Energy-Pod (QS!) loot lockout after the completion of 'Devourer Attack: The Atrium' (86464)
					name = "Devoured Energy-Pod Devourer Attack: The Atrium",
					isWeekly = true,
					groups = {
						i(246240),	-- Devoured Energy-Pod
					},
				}),
				i(240121),	-- Reshii Brute's Barrier
				i(240118),	-- Reshii Brute's Spear
				i(240115),	-- Reshii Brute's Warmace
				i(240113),	-- Reshii Magi's Dagger
				i(240120),	-- Reshii Magi's Lantern
				i(240117),	-- Reshii Magi's Wand
				i(240112),	-- Reshii Scout's Blade
				i(240111),	-- Reshii Skirmisher's Axe
				i(240114),	-- Reshii Skirmisher's Morningstar
				i(240119),	-- Reshii Skirmisher's Staff
				hqt_bonusRenown_weekly(91435, FACTION_THE_KARESH_TRUST),	-- Bonus Rep: The Harvester
			},
		}),
		n(235104, {	-- The Wallbreaker
			description = RARE_CAN_BE_SUMMONED_AND_KILLED_ONLY_DURING_0B30B_DESCRIPTION,
			coord = { 27.5, 72.3, KARESH_TAZAVESH },
			crs = { 235102 },	-- Devourer Attack 4 (Vignette)
			questID = 91290,
			isDaily = IGNORED_VALUE,
			isWeekly = true,
			groups = {
				i(238665, {	-- Crystallized Anima (QS!)
					description = SUGGESTION_DO_NOT_TURN_IN_QUEST_OBTAINED_FROM_DESCRIPTION,
				}),
				q(91312, {	-- Devoured Energy-Pod (QS!) loot lockout after the completion of 'Devourer Attack: Tazavesh' (86465)
					name = "Devoured Energy-Pod Devourer Attack: Tazavesh",
					isWeekly = true,
					groups = {
						i(246240),	-- Devoured Energy-Pod
					},
				}),
				i(240121),	-- Reshii Brute's Barrier
				i(240116),	-- Reshii Brute's Longsword
				i(240118),	-- Reshii Brute's Spear
				i(240115),	-- Reshii Brute's Warmace
				i(240113),	-- Reshii Magi's Dagger
				i(240120),	-- Reshii Magi's Lantern
				i(240112),	-- Reshii Scout's Blade
				i(240111),	-- Reshii Skirmisher's Axe
				i(240114),	-- Reshii Skirmisher's Morningstar
				i(240119),	-- Reshii Skirmisher's Staff
				hqt_bonusRenown_weekly(91436, FACTION_THE_KARESH_TRUST),	-- Bonus Rep: The Wallbreaker
			},
		}),
		n(238384, {	-- Xy'vox the Twisted
			description = RARE_CAN_BE_SUMMONED_AND_KILLED_ONLY_WHEN_DESCRIPTION,
			coord = { 31.2, 57.8, KARESH },
			questID = 90694,
			isWeekly = true,
			groups = {
				i(239479),	-- Reshii Brute's Vambraces
				i(246065),	-- Reshii Magi's Band
				i(239461),	-- Reshii Scout's Shoulderpads
				i(239457),	-- Reshii Scout's Soles
				i(239470),	-- Reshii Skirmisher's Sash
				hqt_bonusRenown_weekly(90695, FACTION_THE_KARESH_TRUST),	-- Bonus Rep: Xy'vox the Twisted (TODO: swap with rare questID if wrong)
			},
		}),
	})),
	n(REWARDS, {
		i(246159, {	-- Translocated Gorger (MOUNT!)
			description = DEVOURED_ENERGY_PODS_CAN_BE_OBTAINED_BY_KILLING_DESCRIPTION,
			cost = { { "i", 246240, 20 } },	-- Devoured Energy-Pod
		}),
	}),
})
