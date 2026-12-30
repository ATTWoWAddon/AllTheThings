-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local ONLY_A_MEMBER_OF_THE_KYRIAN_COVENANT_WHO_DESCRIPTION = createLocalizationString({
	readable = "Only a member of the Kyrian Covenant who has channeled anima to Temple of Courage can c...",
	constant = "ONLY_A_MEMBER_OF_THE_KYRIAN_COVENANT_WHO_DESCRIPTION",
	export = true,
	text = {
		en = "Only a member of the |cFF516bfeKyrian Covenant|r who has channeled anima to Temple of Courage can click the bell.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "只有曾向勇气神殿引导心能的|cFF516bfe格里恩盟约|r成员才能点击钟。",
		-- TODO: tw = "",
	},
});
local REQUIRES_CHANNELING_ANIMA_TO_THE_TEMPLE_OF_PURITY_DESCRIPTION = createLocalizationString({
	readable = "Requires channeling anima to the Temple of Purity.",
	constant = "REQUIRES_CHANNELING_ANIMA_TO_THE_TEMPLE_OF_PURITY_DESCRIPTION",
	export = true,
	text = {
		en = "Requires channeling anima to the Temple of Purity.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要向纯洁神殿引导心能。",
		-- TODO: tw = "",
	},
});
local TAKE_THE_ANIMA_GATEWAY_AND_CLICK_THE_BLACK_DESCRIPTION = createLocalizationString({
	readable = "Take the anima gateway and click the Black Bell. Only a member of the Kyrian Covenant w...",
	constant = "TAKE_THE_ANIMA_GATEWAY_AND_CLICK_THE_BLACK_DESCRIPTION",
	export = true,
	text = {
		en = "Take the anima gateway and click the Black Bell. Only a member of the |cFF516bfeKyrian Covenant|r who has channeled anima to Citadel of Loyalty can click the bell.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "使用心能传送门并点击黑钟。只有曾向忠诚堡垒引导心能的|cFF516bfe格里恩盟约|r成员才能点击钟。",
		-- TODO: tw = "",
	},
});
local TO_BE_ELIGIBLE_TO_RECEIVE_THE_PET_YOUR_DESCRIPTION = createLocalizationString({
	readable = "To be eligible to receive the pet, your Anima Conductor must be upgraded to Rank 3.",
	constant = "TO_BE_ELIGIBLE_TO_RECEIVE_THE_PET_YOUR_DESCRIPTION",
	export = true,
	text = {
		en = "To be eligible to receive the pet, your Anima Conductor must be upgraded to Rank 3.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "要获得该宠物的领取资格，你的心能导流器必须升级到3级。",
		-- TODO: tw = "",
	},
});

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.SL, bubbleDown({ customCollect = "SL_COV_KYR" }, {
	n(KYRIAN, {
		n(SANCTUM_UPGRADES, {
			icon = 3641395,
			groups = {
				n(ANIMA_CONDUCTOR, {
					icon = 3854014,
					groups = sharedData({ icon = 3854014 }, {
						n(REWARDS, {
							groups = {
								currency(GRATEFUL, {
									customCollect = IGNORED_VALUE,
									description = [[~L.GRATEFUL_OFFERINGS_CAN_BE_COLLECTED_ONCE_YOU_HAVE_DESCRIPTION]],
								}),
							},
						}),
						n(TIER_ONE, {
							n(QUESTS, {
								q(57901, {	-- All That Remains
									provider = { "n", 167745 },	-- Haephus
									coord = { 42.6, 53.1, ARCHONS_RISE },
									groups = {
										objective(1, {	-- 0/1 Anima Conductor activated
											provider = { "o", 364934 },	-- Elysian Scroll
											coord = { 38.6, 67.2, ARCHONS_RISE },
										}),
									},
								}),
								q(57903, {	-- Power in the Sky
									sourceQuests = { 57901 },	-- All That Remains
									provider = { "n", 158773 },	-- Capheus
									coord = { 37.9, 67.5, ARCHONS_RISE },
								}),
							}),
							n(RARES, {
								n(167078, {	-- Wingflayer the Cruel
									description = ONLY_A_MEMBER_OF_THE_KYRIAN_COVENANT_WHO_DESCRIPTION,
									coord = { 41.8, 55.4, BASTION },
									provider = { "o", 356756 },	-- Horn of Courage (vignette)
									questID = 60314,
									isDaily = true,
									customCollect = IGNORED_VALUE,
									groups = {
										i(182749, {	-- Regurgitated Kyrian Wings
											customCollect = IGNORED_VALUE,
										}),
									},
								}),
							}),
							n(TREASURES, {
								o(356818, {	-- Penitence of Purity
									description = REQUIRES_CHANNELING_ANIMA_TO_THE_TEMPLE_OF_PURITY_DESCRIPTION,
									isDaily = true,
									questID = 61688,
									coord = { 60.2, 78.2, BASTION },
									groups = {
										i(180762),	-- Phalynx of Humility (MOUNT!)
										i(184296),	-- Purity's Edge Greatblade
									},
								}),
							}),
						}),
						n(TIER_TWO, {
							n(QUESTS, {
								q(61179, {	-- Forge Ahead
									provider = { "n", 158773 },	-- Capheus
									coords = {
										{ 38.2, 67.8, ARCHONS_RISE },
										{ 64.2, 20.0, BASTION },
									},
								}),
							}),
							n(QUESTS, sharedData({ isDaily = true }, {
								q(61193, {	-- A Light Touch
									provider = { "n", 171671 },	-- Kofi
									coord = { 50.3, 21.4, BASTION },
									groups = {
										objective(1, {	-- 0/15 Firstborne's Light
											provider = { "i", 180897 },	-- Firstborne's Light
										}),
									},
								}),
								q(61209, {	-- A Somber Melody
									provider = { "n", 171677 },	-- Forgelite Selene
									coord = { 50.2, 21.3, BASTION },
									groups = {
										objective(1, {	-- 0/15 Kyrian echoes dissipated
											providers = {
												{ "n", 171826 },	-- Wandering Reflection
												{ "n", 171845 },	-- Wandering Reflection
											},
											coords = {
												{ 49.8, 24.8, BASTION },
												{ 47.8, 26.2, BASTION },
											},
										}),
										i(180990),	-- Eonian Lyre (QI!)
									},
								}),
								q(61199, {	-- Arms Day
									provider = { "n", 171671 },	-- Kofi
									coord = { 50.3, 21.4, BASTION },
									groups = {
										objective(1, {	-- 0/20 Blessed Armament
											providers = {
												{ "i", 180946 },	-- Blessed Armament
												{ "o", 355497 },	-- Blessed Armament
												{ "o", 355499 },	-- Blessed Armaments
												{ "o", 355498 },	-- Blessed Armaments
												{ "o", 355496 },	-- Blessed Armament
												{ "o", 355495 },	-- Blessed Armament
												{ "o", 355494 },	-- Blessed Armament
											},
											coords = {
												{ 40.3, 58.9, BASTION },
												{ 40.8, 52.3, BASTION },
												{ 24.6, 23.2, BASTION },
												{ 27.4, 23.3, BASTION },
												{ 38.1, 59.2, BASTION },
												{ 24.4, 26.4, BASTION },
												{ 25.0, 18.7, BASTION },
												{ 26.8, 26.4, BASTION },
												{ 38.1, 52.2, BASTION },
												{ 50.4, 79.4, BASTION },
											},
										}),
									},
								}),
								q(61146, {	-- Manifesting Power
									provider = { "n", 171677 },	-- Forgelite Selene
									coord = { 50.2, 21.3, BASTION },
									groups = {
										objective(1, {	-- 0/15 Condensed Essence
											provider = { "i", 180785 },	-- Condensed Essence
											crs = {
												156364,	-- Congealed Pride
												156434,	-- Crippling Pride
												157558,	-- Rising Despair
												157560,	-- Congealed Doubt
												158628,	-- Clinging Memory
												158629,	-- Bitter Memory
												165720,	-- Coalesced Fury
												171008,	-- Unstable Memory
											},
										}),
									},
								}),
								q(61182, {	-- Pollen Your Weight
									provider = { "n", 171671 },	-- Kofi
									coord = { 50.3, 21.4, BASTION },
									groups = {
										objective(1, {	-- 0/30 Twirlpetal Pollen
											provider = { "i", 180851 },	-- Twirlpetal Pollen
										}),
									},
								}),
								q(61166, {	-- Reduce, Reuse, Recycle
									provider = { "n", 171671 },	-- Kofi
									coord = { 50.3, 21.4, BASTION },
									groups = {
										objective(1, {	-- 0/20 Resonant Alloy
											providers = {
												{ "i", 180830 },	-- Resonant Alloy
												{ "o", 355361 },	-- Gilded Gauntlet
												{ "o", 355362 },	-- Discarded Spaulder
												{ "o", 355363 },	-- Incomplete Sigil
												{ "o", 355364 },	-- Goliath Chestguard
											},
											coords = {
												{ 51.5, 19.0, BASTION },
												{ 51.0, 18.4, BASTION },
												{ 51.5, 17.3, BASTION },
												{ 50.0, 16.9, BASTION },
											},
										}),
									},
								}),
								q(61159, {	-- Signs of Demise
									provider = { "n", 171676 },	-- Galakamos
									coord = { 50.4, 21.2, BASTION },
									groups = {
										objective(1, {	-- 0/20 Forsworn Insignia
											providers = {
												{ "i", 180816 },	-- Forsworn Insignia
												{ "o", 344588 },	-- Stewart's Stewpendous Stew
											},
											coord = { 41.4, 49.1, BASTION },
										}),
									},
								}),
								q(61157, {	-- Straight to the Point
									provider = { "n", 171676 },	-- Galakamos
									coord = { 50.4, 21.2, BASTION },
									groups = {
										objective(1, {	-- 0/12 Elysian Horn
											provider = { "i", 180809 },	-- Elysian Horn
										}),
									},
								}),
								q(61196, {	-- The Secret Ingredient
									provider = { "n", 171677 },	-- Forgelite Selene
									coord = { 50.2, 21.3, BASTION },
									groups = {
										objective(1, {	-- 0/10 Ephemeral Draught
											provider = { "i", 180898 },	-- Ephemeral Draught
										}),
									},
								}),
								q(61156, {	-- Where There's a Quill...
									provider = { "n", 171676 },	-- Galakamos
									coord = { 50.4, 21.2, BASTION },
									groups = {
										objective(1, {	-- 0/30 Shimmerflight Quill
											provider = { "i", 180796 },	-- Shimmerflight Quill
										}),
									},
								}),
							})),
							n(WORLD_QUESTS, {
								q(62280, {	-- Limbo
									coord = { 64.8, 45.7, BASTION },
									isWorldQuest = true,
								}),
							}),
						}),
						n(TIER_THREE, {
							n(RARES, {
								n(156340, {	-- Larionrider Orstus
									description = TAKE_THE_ANIMA_GATEWAY_AND_CLICK_THE_BLACK_DESCRIPTION,
									crs = { 156339 },	-- Eliminator Sotiros
									provider = { "o", 356677 },	-- Black Bell (vignette)
									coord = { 24.5, 22.7, BASTION },
									questID = 61634,
									isDaily = true,
									customCollect = IGNORED_VALUE,
									groups = {
										i(184401, {	-- Larion Pouncer (PET!)
											description = TO_BE_ELIGIBLE_TO_RECEIVE_THE_PET_YOUR_DESCRIPTION,
										}),
										i(184365, {	-- Aegis of Salvation
											customCollect = IGNORED_VALUE,
										}),
									},
								}),
							}),
						}),
					}),
				}),
			},
		}),
	}),
})))

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.SL, {
	n(KYRIAN,  bubbleDown({ customCollect = "SL_COV_KYR" }, {
		n(SANCTUM_UPGRADES, {
			n(ANIMA_CONDUCTOR, {
				q(61268),	-- Triggered from buff received from Kyrian Conductor Tier 3
				q(61267),	-- Triggered from buff received from Kyrian Conductor Tier 3
				q(61266),	-- Triggered from buff received from Kyrian Conductor Tier 3
			}),
		}),
	})),
}));
