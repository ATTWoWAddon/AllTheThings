---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local THIS_VENDOR_IS_ONLY_VISIBLE_DURING_THE_STORMS_DESCRIPTION = createLocalizationString({
	readable = "This Vendor is only visible during the Storm's Fury event.",
	constant = "THIS_VENDOR_IS_ONLY_VISIBLE_DURING_THE_STORMS_DESCRIPTION",
	export = true,
	text = {
		en = "This Vendor is only visible during the Storm's Fury event.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "该商人仅在风暴之怒事件期间可见。",
		-- TODO: tw = "",
	},
});
local POSSIBLE_BOSS_AT_THE_END_OF_THE_STORMS_DESCRIPTION = createLocalizationString({
	readable = "Possible Boss at the end of the Storm's Fury Event.",
	constant = "POSSIBLE_BOSS_AT_THE_END_OF_THE_STORMS_DESCRIPTION",
	export = true,
	text = {
		en = "Possible Boss at the end of the Storm's Fury Event.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "风暴之怒事件结束时可能出现的首领。",
		-- TODO: tw = "",
	},
});

local ESSENCE_OF_THE_STORM = 202039;
local ELEMENTAL_OVERFLOW = 2118;

maproot(DRAGON_ISLES, THALDRASZUS, {
	timeline = { ADDED_10_0_2_LAUNCH },
	groups = {
		m(THE_PRIMALIST_FUTURE, {
			n(ACHIEVEMENTS, {
				timeline = { ADDED_10_0_5 },
				groups = {
					ach(17343),	-- Drop It Like It's Hot
					ach(17342, {	-- The Future We Make
						crit(57965, {
							-- _npcs = { 199502 },	-- Glakis, Winter's Wrath
							crs = { 199502 },	-- Glakis, Winter's Wrath
						}),
						crit(57966, {
							-- _npcs = { 199667 },	-- Nimbulatus, Storm's Wrath
							crs = { 199667 },	-- Nimbulatus, Storm's Wrath
						}),
						crit(57967, {
							-- _npcs = { 200439 },	-- Seismodor, Earth's Wrath
							crs = { 200439 },	-- Seismodor, Earth's Wrath
						}),
					}),
				},
			}),
			n(EXPLORATION, {
				timeline = { ADDED_10_0_5 },
				groups = {
					visit_exploration(14148,{coord={40.9,6.5,THE_PRIMALIST_FUTURE}}),	-- Out of Temporal Bounds
					visit_exploration(14454,{coord={61.8,51.4,THE_PRIMALIST_FUTURE}}),	-- Temporal Conflux
				},
			}),
			n(QUESTS, {
				timeline = { ADDED_10_0_5 },
				groups = {
					q(74376, {	-- Coalesced Storm Remnants
						qs = 203469,	-- Coalesced Storm Remnants (QS!)
						groups = {
							i(ESSENCE_OF_THE_STORM),
						}
					}),
					q(74436, {	-- Storm Warning
						provider = { "n", 201492 },	-- Zawarudu <Timewalker Envoy>
						coord = { 63.4, 47.7, VALDRAKKEN },
						groups = {
							objective(1, {	-- 0/1 Portal to the Primalist Future taken
								provider = { "o", 379055 },	-- Portal to the Primalist Future
								coord = { 59.8, 82.2, THALDRASZUS },
							}),
						},
					}),
					q(74437, {	-- Resisting the Storm
						provider = { "n", 183860 },	-- Soridormi
						coord = { 61.1, 50.9, THE_PRIMALIST_FUTURE },
					}),
					n(BONUS_OBJECTIVES, sharedData({
						isDaily = true,
					},{
						q(74452, {	-- Avalantus
							provider = { "n", 201543 },	-- Avalantus
							coord = { 51.8, 68.5, THE_PRIMALIST_FUTURE },
							groups = {
								objective(1, {	-- 0/1 Avalantus slain
									provider = { "n", 201543 },	-- Avalantus
									coord = { 50.8, 68.8, THE_PRIMALIST_FUTURE },
								}),
							},
						}),
						q(74454, {	-- Shapemaster Za'lani
							provider = { "n", 201545 },	-- Shapemaster Za'lani
							coord = { 46.9, 42.6, THE_PRIMALIST_FUTURE },
							groups = {
								objective(1, {	-- 0/1 Shapemaster Za'lani slain
									provider = { "n", 201545 },	-- Shapemaster Za'lani
									coord = { 47.0, 42.0, THE_PRIMALIST_FUTURE },
								}),
							},
						}),
						q(74453, {	-- Shardwing
							provider = { "n", 201562 },	-- Shardwing
							coord = { 48.3, 16.9, THE_PRIMALIST_FUTURE },
							groups = {
								objective(1, {	-- 0/1 Shardwing slain
									provider = { "n", 201562 },	-- Shardwing
									coord = { 48.2, 17.2, THE_PRIMALIST_FUTURE },
								}),
							},
						}),
						q(74451, {	-- Tikarr Frostclaw
							provider = { "n", 201542 },	-- Tikarr Frostclaw
							coord = { 61.7, 31.7, THE_PRIMALIST_FUTURE },
							groups = {
								objective(1, {	-- 0/1 Tikarr Frostclaw slain
									provider = { "n", 201542 },	-- Tikarr Frostclaw
									coord = { 61.6, 31.8, THE_PRIMALIST_FUTURE },
								}),
							},
						}),
					})),
					n(WORLD_QUESTS, sharedData({
						isWorldQuest = true,
					},{
						q(74378, {	-- The Storm's Fury
							i(202371, {	-- Glowing Primalist Cache
								sym = {{"select","currencyID",
									2122,	-- Elemental Overflow
								}},
								groups = {
									i(ESSENCE_OF_THE_STORM),
									i(203476),	-- Primalist Cache
									currency(2122),	-- Storm Sigil
								},
							}),
						}),
					})),
				},
			}),
			n(RARES, sharedData({
				timeline = { ADDED_10_0_5 },
				isDaily = true,
			},{
				n(201543, {	-- Avalantus
					coord = { 51.8, 68.5, THE_PRIMALIST_FUTURE },
					questID = 74554,
					groups = {
						i(203670),	-- Prismatic Diamond Loop
					},
				}),
				n(201545, {	-- Shapemaster Za'lani
					coord = { 46.9, 42.6, THE_PRIMALIST_FUTURE },
					questID = 74553,
					groups = {
						i(203668),	-- Earthshaping Grips
					},
				}),
				n(201562, {	-- Shardwing
					coord = { 48.3, 16.9, THE_PRIMALIST_FUTURE },
					questID = 74556,
					groups = {
						i(203669),	-- Chillwing Leggings
						i(200241),	-- Stormcaller's Ritual Hatchet
					},
				}),
				n(201542, {	-- Tikarr Frostclaw
					coord = { 61.7, 31.7, THE_PRIMALIST_FUTURE },
					questID = 74558,
					groups = {
						i(203667),	-- Frostclaw's Spellfingers
					},
				}),
			})),
			n(TREASURES, {
				timeline = { ADDED_10_0_5 },
				groups = {
					o(382193, {	-- Chest of the Elements
						providers = {
							{ "o", 382195 },	-- Elemental Bound Chest (vignette)
						},
						questID = 71995,
						coord = { 28.0, 25.9, THE_PRIMALIST_FUTURE },
						timeline = { ADDED_10_0_2_LAUNCH },
						isWeekly = true,
						sym = {{"select","itemID",
							201447,	-- Primal Revenant's Breezeblade
							201445,	-- Primal Revenant's Emberblade
							201442,	-- Primal Revenant's Frostblade
							201446,	-- Primal Revenant's Firewall
							201448,	-- Primal Revenant's Windwall
							201443,	-- Primal Revenant's Icewall
						}},
						groups= {
							i(194640),	-- Design: Ring-Bound Hourglass (RECIPE!)
							i(201444),	-- Primal Revenant's Earthblade
						}
					});
				},
			}),
			n(VENDORS, {
				timeline = { ADDED_10_0_5 },
				groups = {
					n(198831, {	-- Bivogosa <Head Chef>
						coord = { 61.5, 53.3, THE_PRIMALIST_FUTURE },
						timeline = { ADDED_10_0_2_LAUNCH },
						groups = {
							i(201047),	-- Arcanostabilized Provisions
						},
					}),
					n(199425, {	-- Brendormi <Field Primal Researcher>
						coord = { 61.2, 46.8, THE_PRIMALIST_FUTURE },
						groups = {
							-- Gear?
							i(201961, {	-- Bronze Band of Destinies
								cost = {
									{ "i", ESSENCE_OF_THE_STORM, 23 },
									{ "c", ELEMENTAL_OVERFLOW, 525 },
								},
							}),
							i(201960, {	-- Chronologically Unstable Loop
								cost = {
									{ "i", ESSENCE_OF_THE_STORM, 23 },
									{ "c", ELEMENTAL_OVERFLOW, 525 },
								},
							}),
							i(201962, {	-- Heat of Primal Winter
								cost = {
									{ "i", ESSENCE_OF_THE_STORM, 30 },
									{ "c", ELEMENTAL_OVERFLOW, 750 },
								},
								sourceID = 184009,
								collectible = false,
							}),
							i(202015, {	-- Sands of Temporal Perfection
								cost = {
									{ "i", ESSENCE_OF_THE_STORM, 45 },
									{ "c", ELEMENTAL_OVERFLOW, 1000 },
								},
							}),
							-- Cache?
							i(203681, {	-- Stormed Primalist Cache
								cost = { { "i", ESSENCE_OF_THE_STORM, 30 } },
							}),
							-- Collect?
							i(202020, {	-- Chasing Storm (TOY!)
								cost = {
									{ "i", ESSENCE_OF_THE_STORM, 75 },
									{ "c", ELEMENTAL_OVERFLOW, 1200 },
								},
							}),
							i(193855, {	-- Time-Lost Vorquin Foal (PET!)
								cost = {
									{ "i", ESSENCE_OF_THE_STORM, 105 },
									{ "c", ELEMENTAL_OVERFLOW, 1500 },
								},
							}),
							i(192800, {	-- Skyskin Hornstrider (MOUNT!)
								cost = {
									{ "i", ESSENCE_OF_THE_STORM, 150 },
									{ "c", ELEMENTAL_OVERFLOW, 3000 },
								},
							}),
						},
					}),
					n(198827, {	-- Sous Chef Durang
						coord = { 61.2, 52.8, THE_PRIMALIST_FUTURE },
						timeline = { ADDED_10_0_2_LAUNCH },
						groups = {
							i(201813),	-- Spoiled Firewine
						},
					}),
					n(199541, {	-- Tarnormu <Temporal Squadron Commander>
						description = THIS_VENDOR_IS_ONLY_VISIBLE_DURING_THE_STORMS_DESCRIPTION,
						coord = { 60.8, 46.6, THE_PRIMALIST_FUTURE },
						groups = {
							i(202096),	-- Armaments of the Scale
						},
					}),
				},
			}),
			n(ZONE_DROPS, {
				timeline = { ADDED_10_0_5 },
				groups = {
					i(203469),	-- Coalesced Storm Remnants
				},
			}),
			n(199502, {		-- Glakis, Winter's Wrath
				description = POSSIBLE_BOSS_AT_THE_END_OF_THE_STORMS_DESCRIPTION,
				timeline = { ADDED_10_0_5 },
				groups	= {
					i(204215),	-- Dormanted Primordial Fragment
				},
			}),
			n(199667, {		-- Nimbulatus, Storm's Wrath
				description = POSSIBLE_BOSS_AT_THE_END_OF_THE_STORMS_DESCRIPTION,
				timeline = { ADDED_10_0_5 },
				groups	= {
					i(204215),	-- Dormanted Primordial Fragment
				},
			}),
			n(200439, {		-- Seismodor, Earth's Wrath
				description = POSSIBLE_BOSS_AT_THE_END_OF_THE_STORMS_DESCRIPTION,
				timeline = { ADDED_10_0_5 },
				groups	= {
					i(204215),	-- Dormanted Primordial Fragment
				},
			}),
		}),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.DF, {
	m(DRAGON_ISLES, {
		m(THALDRASZUS, {
			m(THE_PRIMALIST_FUTURE, {
				timeline = { ADDED_10_0_5},
				groups = {
					q(73162),	-- Killing Nimbulatus/Seismodor
				},
			}),
		}),
	}),
}));
