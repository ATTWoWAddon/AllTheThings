-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local SPEAK_TO_MIXY_MAK_TO_MIX_A_DRINK_DESCRIPTION = createLocalizationString({
	readable = "Speak to Mixy Mak to mix a drink using this for you to relax.",
	constant = "SPEAK_TO_MIXY_MAK_TO_MIX_A_DRINK_DESCRIPTION",
	export = true,
	text = {
		en = "Speak to Mixy Mak to mix a drink using this for you to relax.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "与米克西·马克交谈，用这个为你调一杯饮品放松一下。",
		-- TODO: tw = "",
	},
});

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.SL, bubbleDown({ customCollect = "SL_COV_NFA" }, {
	n(NIGHT_FAE, {
		n(SANCTUM_UPGRADES, {
			icon = 3641394,
			groups = {
				n(TRANSPORT_NETWORK, {
					icon = 3854017,
					groups = sharedData({ icon = 3854017 }, {
						n(ACHIEVEMENTS, {
							ach(14775, {	-- Mush Appreciated
								maps = { 1819 },	-- Fungal Terminus
								groups = {
									title(435),	-- Fun Guy / Fun Gal
								},
							}),
						}),
						n(EXPLORATION, {
							visit_exploration(13385,{coord={65.7,73.6,1819}}),	-- The Ring
							visit_exploration(13483,{coord={54.2,93.6,ARDENWEALD}}),	-- Arkelios' Solace
							visit_exploration(13410,{coord={48.1,71.8,1827}}),	-- Underweald
						}),
						n(FACTIONS, {
							faction(FACTION_MARASMIUS, {	-- Marasmius
								crs = { 167455 },	-- Marasmius
								maps = { 1819 },	-- Fungal Terminus
							}),
						}),
						n(TIER_ONE, {
							n(QUESTS, {
								q(63073, {	-- A Mycelial Network
									provider = { "n", 165702 },	-- Zayhad, The Builder
									coord = { 39.6, 55.0, THE_ROOTS },
									groups = {
										objective(1, {	-- 0/1 Transportation Network activated
											provider = { "o", 364972 },	-- Fae Scroll
											coord = { 54.0, 33.2, THE_ROOTS },
										}),
									},
								}),
								q(57459, {	-- Fighting For Fungus
									sourceQuests = {
										57455,	-- Mushroom For Improvement
										57458,	-- Ring Repairs
									},
									provider = { "n", 157710 },	-- Cortinarius
									coord = { 29.5, 34.8, ARDENWEALD },
									groups = {
										objective(1, {	-- 0/1 Speak with Cortinarius
											provider = { "n", 157710 },	-- Cortinarius
											coord = { 33.2, 36.4, ARDENWEALD },
										}),
									},
								}),
								q(57455, {	-- Mushroom For Improvement
									sourceQuests = { 57454 },	-- Silence in the Stalks
									provider = { "n", 157710 },	-- Cortinarius
									coord = { 33.2, 36.3, ARDENWEALD },
									groups = {
										objective(1, {	-- 0/15 Mushrooms planted
											provider = { "i", 171989 },	-- Pouch of Spores
										}),
									},
								}),
								q(57463, {	-- My Way or the Hyphae
									sourceQuests = { 57459 },	-- Fighting For Fungus
									provider = { "n", 166982 },	-- Marasmius
									coord = { 29.5, 34.6, ARDENWEALD },
									groups = {
										objective(1, {	-- 0/30 Masked Invader slain
											provider = { "n", 158098 },	-- Masked Invader
											coord = { 31.0, 32.6, ARDENWEALD },
										}),
									},
								}),
								q(57458, {	-- Ring Repairs
									sourceQuests = { 57454 },	-- Silence in the Stalks
									provider = { "n", 157710 },	-- Cortinarius
									coord = { 33.2, 36.3, ARDENWEALD },
									qi = 172084,	-- Fungal Beacon (PQI!)
									groups = {
										objective(1, {	-- 0/6 Damaged Mushrooms healed
											provider = { "n", 157772 },	-- Damaged Mushroom
											coord = { 32.2, 35.8, ARDENWEALD },
										}),
									},
								}),
								q(57454, {	-- Silence in the Stalks
									sourceQuests = { 63073 },	-- A Mycelial Network
									provider = { "n", 174609 },	-- Zaki
									coord = { 53.2, 33.2, THE_ROOTS },
								}),
								q(57583, {	-- Through the Veil
									sourceQuests = { 57463 },	-- My Way or the Hyphae
									provider = { "n", 166982 },	-- Marasmius
									coord = { 29.5, 34.6, ARDENWEALD },
									groups = {
										objective(1, {	-- 0/1 Plant the Talkative Spore
											provider = { "i", 178033 },	-- Talkative Spore
										}),
									},
								}),
							}),
							n(QUESTS, sharedData({
								sourceQuests = { 57583 },	-- Through the Veil
								provider = { "n", 167455 },	-- Marasmius
								coord = { 53.6, 52.7, 1819 },	-- The Ring
								isDaily = true,
							}, {
								q(62606, {	-- A Blackthorn Blend
									groups = {
										objective(1, {	-- 0/6 Blackthorn Clay
											providers = {
												{ "i", 183840 },	-- Blackthorn Clay
												{ "o", 358528 },	-- Cracked Vertosol
											},
										}),
									},
								}),
								q(62608, {	-- A Royal Treat
									groups = {
										objective(1, {	-- 0/6 Royal Peat
											providers = {
												{ "i", 183837 },	-- Royal Peat
												{ "o", 358527 },	-- Rich Topsoil
											},
										}),
									},
								}),
								q(60175, {	-- A Taste of Tirna Noch
									groups = {
										objective(1, {	-- 0/6 Leafy Loam
											providers = {
												{ "i", 178215 },	-- Leafy Loam
												{ "o", 350997 },	-- Pile of Loam
											},
										}),
									},
								}),
								q(62607, {	-- Glittering Gritty Goodness
									groups = {
										objective(1, {	-- 0/6 Shimmersilt
											providers = {
												{ "i", 183836 },	-- Shimmersilt
												{ "o", 358526 },	-- Shimmering Soil
											},
										}),
									},
								}),
								q(62614),	-- Hyphae Patrol: Eventide Grove
								q(62615),	-- Hyphae Patrol: Gossamer Cliffs
								q(62611),	-- Hyphae Patrol: Heartwood Grove
								q(62610),	-- Hyphae Patrol: The Stalks
							})),
						}),
						n(TIER_TWO, {
							n(QUESTS, sharedData({
								sourceQuests = { 57583 },	-- Through the Veil
								provider = { "n", 167455 },	-- Marasmius
								coord = { 53.6, 52.7, 1819 },	-- The Ring
								isDaily = true,
							}, {
								q(62296),	-- Into the Unknown (1)
								q(60153),	-- Into the Unknown (2)
								q(62382),	-- Into the Unknown (3)
								q(62453, {	-- Into the Unknown (4)
									groups = {
										i(183961, {	-- Gorm "Juice" (QI!)
											description = SPEAK_TO_MIXY_MAK_TO_MIX_A_DRINK_DESCRIPTION
										}),
									},
								}),
							})),
						}),
						n(TIER_THREE, {
							n(QUESTS, sharedData({
								sourceQuests = { 57583 },	-- Through the Veil
								provider = { "n", 167455 },	-- Marasmius
								coord = { 53.6, 52.7, 1819 },	-- The Ring
								isDaily = true,
							}, {
								q(62466),	-- Go Beyond! (1)
								q(62263),	-- Go Beyond! (2)
								q(62459, {	-- Go Beyond! (3)
									groups = {
										objective(2, {	-- 0/8 Selenia Moth netted
											provider = { "n", 174339 },	-- Selenia Moth
											coord = { 18.8, 36.2, ARDENWEALD },
										}),
										objective(3, {	-- 0/8 Moth Net
											provider = { "i", 183725 },	-- Moth Net
										}),
									},
								}),
								q(62417, {	-- Go Beyond! (4)
									groups = {
										objective(2, {	-- 0/8 Night Lily
											providers = {
												{ "i", 183697 },	-- Night Lily
												{ "o", 358369 },	-- Night Lily
											},
										}),
									},
								}),
								q(60188, {	-- Go Beyond! (5)
									groups = {
										objective(2, {	-- 0/1 Discarded Harp
											providers = {
												{ "i", 178464 },	-- Discarded Harp
												{ "o", 351425 },	-- Discarded Harp
											},
											coord = { 18.6, 39.8, ARDENWEALD },
										}),
										objective(3, {	-- 0/1 Lonely Matriarch soothed
											provider = { "n", 167480 },	-- The Lonely Matriarch
											coord = { 18.2, 37.6, ARDENWEALD },
										}),
										objective(4, {	-- 0/1 Giant Silk Bundle
											providers = {
												{ "i", 178465 },	-- Giant Silk Bundle
												{ "o", 351427 },	-- Very Large Silk Bundle
											},
											coord = { 18.3, 37.7, ARDENWEALD },
										}),
									},
								}),
								q(62400),	-- Go Beyond! (6)
								q(62465, {	-- Go Beyond! (7)
									groups = {
										objective(2, {	-- 0/1 Speak with Lyri
											provider = { "n", 174417 },	-- Lyri <Artisan of the Mists>
											coord = { 50.4, 7.6, ARDENWEALD },
										}),
										objective(3, {	-- 0/6 Pilfered Materials
											provider = { "i", 183791 },	-- Pilfered Materials
											crs = {
												174381,	-- Stranded Witch Doctor
												174384,	-- Stranded Spriggan
											},
										}),
										objective(4, {	-- 0/1 Artisan's Implement
											provider = { "i", 183792 },	-- Artisan's Implement
											crs = {
												174381,	-- Stranded Witch Doctor
												174383,	-- Shifting Dread
												174384,	-- Stranded Spriggan
											},
										}),
									},
								}),
							})),
						}),
						n(VENDORS, {
							icon = [[~_.asset("Interface_Vendor")]],
							groups = {
								n(174609, {	-- Zaki
									coord = { 51.8, 19.6, THE_ROOTS },
									groups = {
										i(184346),	-- Damp Portalbello
										i(184345),	-- Glowing Portalbello
										i(184343),	-- Healthy Portalbello
										i(184342),	-- Large Portalbello
										i(184341),	-- Nibbled Portalbello
										i(184340),	-- Root Cellar VIP Pass
										i(184347),	-- Slender Portalbello
										i(184344),	-- Withered Portalbello
									},
								}),
								n(174766, {	-- Cortinarius <Marasmius Quartermaster>
									coord = { 56.1, 51.3, 1819 },	-- The Ring
									groups = {
										i(180724, {	-- Enchanted Winterborn Runestag (MOUNT!)
											cost = { { "c", ANIMA, 5000 } },
										}),
										i(183801, {	-- Vibrant Flutterwing (MOUNT!)
											cost = { { "c", ANIMA, 5000 } },
										}),
										iensemble(184118, {	-- Arsenal: Winterborn Weapons
											cost = { { "c", ANIMA, 30000 } },
										}),
										i(181305, {	-- Faewoven Bulb
											cost = { { "c", ANIMA, 3500 } },
										}),
										i(182661, {	-- Fun Guss (PET!)
											cost = { { "i", POLISHED_PET_CHARM, 250 } },
										}),
										i(180638, {	-- Fuzzy Shimmermoth (PET!)
											cost = { { "i", POLISHED_PET_CHARM, 250 } },
										}),
										i(181303, {	-- Night Courtier's Branches
											cost = { { "c", ANIMA, 3500 } },
										}),
										i(182674, {	-- Sir Reginald
											cost = { { "i", POLISHED_PET_CHARM, 250 } },
										}),
										i(182181, {	-- Tiger Soul
											cost = { { "c", ANIMA, 1500 } },
										}),
										i(182166, {	-- Ursine Soul
											cost = { { "c", ANIMA, 1500 } },
										}),
									},
								}),
							},
						}),
					}),
				}),
			},
		}),
	}),
})));
