---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local SET_TO_RAID_GROUP_TO_COMPLETE_ALL_DIALOGS_DESCRIPTION = createLocalizationString({
	readable = "Set to 'Raid' group to complete all dialogs without completing the quest.",
	constant = "SET_TO_RAID_GROUP_TO_COMPLETE_ALL_DIALOGS_DESCRIPTION",
	export = true,
	text = {
		en = "Set to 'Raid' group to complete all dialogs without completing the quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "将队伍设置为“团队”，即可完成所有对话而不实际完成任务。",
		-- TODO: tw = "",
	},
});

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.EVERSONG_WOODS, {
	n(WORLD_QUESTS, {
	--	sourceQuests = {
	--	},
		groups = bubbleDownFiltered({
			isWorldQuest = true,
		},FILTERFUNC_questID,{
			q(92150, {	-- A Breeze Through Fairbreeze
				coord = { 46.5, 45.1, MAP.MIDNIGHT.EVERSONG_WOODS },
				groups = {
					objective(1, {	-- 0/100% Help Fairbreeze
						providers = {
							{ "n", 237399 },	-- Erratic Light Wyrm
							{ "n", 242513 },	-- Displaced Hawkstrider
							{ "n", 237400 },	-- Displaced Lynx
							{ "n", 237407 },	-- Displaced Hawkstrider
						},
						coords = {
							{ 44.6, 45.0, MAP.MIDNIGHT.EVERSONG_WOODS },
							{ 45.6, 46.4, MAP.MIDNIGHT.EVERSONG_WOODS },
							{ 45.8, 45.4, MAP.MIDNIGHT.EVERSONG_WOODS },
							{ 46.8, 45.8, MAP.MIDNIGHT.EVERSONG_WOODS },
						},
					}),
				},
			}),
			q(92143, {	-- Arcane Reallocation
				coord = { 37.5, 64.6, MAP.MIDNIGHT.EVERSONG_WOODS },
				qis = {
					269606,	-- Borrowed Wand (QI!)
					258034,	-- Unstable Arcana (QI!)
				},
			}),
			q(92152, {	-- Battling the Bloom
				coord = { 39.9, 56.8, MAP.MIDNIGHT.EVERSONG_WOODS },
				groups = {
					objective(1, {	-- 0/100% Lightbloom creatures slain
						providers = {
							{ "n", 240644 },	-- Irradiant Thornmaw
							{ "n", 237402 },	-- Lightbloom Petalwing
							{ "n", 237404 },	-- Lightbloom Crawler
							{ "n", 237414 },	-- Lightbloom Hydra
							{ "n", 237408 },	-- Light Wyrm
							{ "n", 237395 },	-- Lightbloom Lasher
							{ "n", 246523 },	-- Lightfed Growth
						},
					}),
				},
			}),
			q(92122, {	-- Beneath the Sunsails
				coord = { 37.9, 44.6, MAP.MIDNIGHT.EVERSONG_WOODS },
				groups = {
					objective(2, {	-- 0/100% Disrupt smuggling operations
						providers = {
							{ "n", 249961 },	-- Cargo 1 Target
							{ "n", 250184 },	-- Flaming Boat Target
						},
					}),
				},
			}),
			q(92141, {	-- Classic Threats
				coord = { 38.2, 22.9, MAP.MIDNIGHT.EVERSONG_WOODS },
				groups = {
					objective(1, {	-- 0/6 Lynx Collar
						provider = { "i", 258966 },	-- Lynx Collar
						crs = {
							246365,	-- Encroaching Lynx
							246580,	-- Invasive Lynx
						},
					}),
				},
			}),
			q(92195, {	-- Come On Down
				coord = { 64.3, 32.2, MAP.MIDNIGHT.EVERSONG_WOODS },
				groups = {
					objective(1, {	-- 0/15 Ring the dinner bell for Brightwing Butterflies
						provider = { "n", 250350 },	-- Brightwing Butterfly
						coord = { 63.6, 29.6, MAP.MIDNIGHT.EVERSONG_WOODS },
					}),
				},
			}),
			q(92149, {	-- Complex 04 (TODO: unsure if it is not a ph name?)
				coord = { 42.2, 87.7, MAP.MIDNIGHT.EVERSONG_WOODS },
				groups = {
					objective(1, {	-- 0/10 Cultists slain
						providers = {
							{ "n", 242976 },	-- Darkness Evoker
							{ "n", 242979 },	-- Dark Caller
							{ "n", 242982 },	-- Twilight Bruiser
							{ "n", 242978 },	-- Death Caster
							{ "n", 242980 },	-- Twilight Death-Dealer
							{ "n", 246100 },	-- Overseer Mognak
						},
					}),
				},
			}),
			q(92146, {	-- Containment Zone
				coord = { 54.5, 59.2, MAP.MIDNIGHT.EVERSONG_WOODS },
				groups = {
					objective(1, {	-- 0/100% Lightbloom suppressed
						providers = {
							{ "n", 239866 },	-- Infused Seedling
							{ "n", 251645 },	-- Incubating Lasher
							{ "n", 236557 },	-- Lightfrenzied Lasher
							{ "n", 240138 },	-- Lightfrenzied Lasher
							{ "n", 236552 },	-- Lightbloat Trampler
							{ "n", 236367 },	-- Bloom Propagator
							{ "n", 240103 },	-- Bloom Propagator
							{ "n", 236369 },	-- Bloom Dominator
							{ "n", 236560 },	-- Lucent Hookbeak
							{ "n", 244533 },	-- Lucent Hookbeak
							{ "n", 240129 },	-- Overfester Hydra
						},
					}),
				},
			}),
			q(92160, {	-- Hatchling Havoc
				coord = { 56.8, 35.6, MAP.MIDNIGHT.EVERSONG_WOODS },
				groups = {
					objective(1, {	-- 0/10 Unruly hatchling captured
						provider = { "n", 251163 },	-- Unruly Hawkstrider Fledgling
						coord = { 56.6, 35.6, MAP.MIDNIGHT.EVERSONG_WOODS },
					}),
				},
			}),
			q(92138, {	-- Mobilize! Enlist! Recruit!
				coord = { 41.7, 20.5, MAP.MIDNIGHT.EVERSONG_WOODS },
				groups = {
					objective(1, {	-- 0/1 Pick Up Flyers
						provider = { "n", 257736 },	-- Pick Up Flyers
					}),
					objective(3, {	-- 0/1 Recruitment Fliers
						provider = { "i", 250440 },	-- Recruitment Fliers
					}),
				},
			}),
			q(92144, {	-- No Squatters
				coord = { 61.2, 48.7, MAP.MIDNIGHT.EVERSONG_WOODS },
				groups = {
					objective(1, {	-- 0/10 Amani defectors slain
						providers = {
							{ "n", 236372 },	-- Amani Feller
							{ "n", 237344 },	-- Amani Watcher
							{ "n", 250719 },	-- Cre'van <Cruel Taskmaster>
							{ "n", 252525 },	-- Amani Hauler
							{ "n", 236374 },	-- Amani Enforcer
							{ "n", 252521 },	-- Amani Watcher
						},
					}),
				},
			}),
			q(92105, {	-- Papers, Please!
				objective(1, {	-- 0/1 Ride the Cataloger's Carpet
					provider = { "n", 249681 },	-- Cataloger's Carpet
				}),
				--coord = { 35.7, 69.0, MAP.MIDNIGHT.SILVERMOON_CITY },
			}),
			q(92364, {	-- Sun Support
				coord = { 50.5, 75.2, MAP.MIDNIGHT.EVERSONG_WOODS },
				qi = 250854,	-- Sun's Focus (QI!)
				groups = {
					objective(1, {	-- 0/8 Invading Wildlife slain
						providers = {
							{ "n", 238087 },	-- Agitated Wyrm
							{ "n", 238089 },	-- Territorial Dragonhawk
						},
						coords = {
							{ 51.0, 75.9, MAP.MIDNIGHT.EVERSONG_WOODS },
							{ 50.8, 77.0, MAP.MIDNIGHT.EVERSONG_WOODS },
						},
					}),
				},
			}),
			q(92121, {	-- The Great Outdoors
				coord = { 58.7, 68.9, MAP.MIDNIGHT.EVERSONG_WOODS },
				groups = {
					objective(1, {	-- 0/100% Pests Cleared Out
						providers = {
							{ "n", 249271 },	-- Messy Nest
							{ "n", 247630 },	-- Watchful Striker
							{ "n", 247603 },	-- Enclave Lurker
							{ "n", 249397 },	-- Enclave Skitterer
						},
						coords = {
							{ 60.2, 68.0, MAP.MIDNIGHT.EVERSONG_WOODS },
							{ 59.4, 67.4, MAP.MIDNIGHT.EVERSONG_WOODS },
							{ 58.8, 68.4, MAP.MIDNIGHT.EVERSONG_WOODS },
						},
					}),
				},
			}),
			q(92153, {	-- The Moon at Twilight
				coord = { 43.3, 69.6, MAP.MIDNIGHT.EVERSONG_WOODS },
				groups = {
					objective(1, {	-- 0/15 Twilight Shadecaster slain
						providers = {
							{ "n", 242970 },	-- Twilight Blade
							{ "n", 242971 },	-- Twilight Shadecaster
							{ "n", 242972 },	-- Twilight Heavyweight
						},
						coords = {
							{ 43.4, 69.0, MAP.MIDNIGHT.EVERSONG_WOODS },
							{ 44.2, 69.6, MAP.MIDNIGHT.EVERSONG_WOODS },
							{ 43.4, 68.2, MAP.MIDNIGHT.EVERSONG_WOODS },
						},
					}),
				},
			}),
			q(92120, {	-- To Understand Magic
				coord = { 35.0, 59.9, MAP.MIDNIGHT.SILVERMOON_CITY },
				groups = {
					objective(1, {	-- 0/1 Training Rod of Polymorph
						providers = {
							{ "i", 255842 },	-- Training Rod of Polymorph
							{ "o", 587126 },	-- Training Rod of Polymorph
						},
						coord = { 36.1, 56.0, MAP.MIDNIGHT.SILVERMOON_CITY },
					}),
					objective(3, {	-- 0/4 Tome of Polymorph
						providers = {
							{ "i", 258965 },	-- Tome of Polymorph
							{ "o", 613517 },	-- Tome of Polymorph
						},
						coords = {
							{ 32.9, 55.2, MAP.MIDNIGHT.SILVERMOON_CITY },
							{ 33.1, 51.4, MAP.MIDNIGHT.SILVERMOON_CITY },
							{ 33.6, 49.1, MAP.MIDNIGHT.SILVERMOON_CITY },
							{ 33.9, 58.1, MAP.MIDNIGHT.SILVERMOON_CITY },
							{ 34.7, 55.0, MAP.MIDNIGHT.SILVERMOON_CITY },
							{ 34.9, 58.4, MAP.MIDNIGHT.SILVERMOON_CITY },
							{ 35.1, 51.4, MAP.MIDNIGHT.SILVERMOON_CITY },
							{ 35.7, 55.1, MAP.MIDNIGHT.SILVERMOON_CITY },
							{ 38.0, 53.0, MAP.MIDNIGHT.SILVERMOON_CITY },
							{ 38.0, 54.6, MAP.MIDNIGHT.SILVERMOON_CITY },
							{ 38.2, 57.4, MAP.MIDNIGHT.SILVERMOON_CITY },
						},
					}),
				},
			}),
			q(92140, {	-- Uprooting Efforts
				coord = { 61.6, 55.9, MAP.MIDNIGHT.EVERSONG_WOODS },
				groups = {
					objective(2, {	-- 0/4 Encroaching Roots destroyed
						provider = { "o", 570619 },	-- Encroaching Roots
						coord = { 60.9, 58.0, MAP.MIDNIGHT.EVERSONG_WOODS },
					}),
				},
			}),
			--
			q(92139, {	-- Special Assignment: Shade and Claw
				coord = { 60.2, 81.5, MAP.MIDNIGHT.EVERSONG_WOODS },
			}),
			q(92145, {	-- Special Assignment: The Grand Magister's Drink
				coord = { 40.7, 61.2, MAP.MIDNIGHT.EVERSONG_WOODS },
				groups = {
					objective(1, {	-- 0/10 Ornery Winebat slain
						provider = { "n", 251339 },	-- Ornery Winebat
						coord = { 40.8, 61.5, MAP.MIDNIGHT.EVERSONG_WOODS },
					}),
					ach(62187, {	-- Grand Magister's Sommelier
						description = SET_TO_RAID_GROUP_TO_COMPLETE_ALL_DIALOGS_DESCRIPTION,
						groups = {
							crit(111945, {	-- Heron's Vision of Cloudwalking
								provider = { "n", 249861 },
								coords = { { 39.3, 60.2, MAP.MIDNIGHT.EVERSONG_WOODS } },
							}),
							crit(111957, {	-- Areyn's Elrendar Red
								provider = { "n", 249879 },
								coords = { { 39.3, 61.4, MAP.MIDNIGHT.EVERSONG_WOODS } },
							}),
							crit(111958, {	-- Kreynna's Khadgar's Imitation
								provider = { "n", 251409 },
								coords = { { 40.7, 59.5, MAP.MIDNIGHT.EVERSONG_WOODS } },
							}),
							crit(111959, {	-- Lady Marilin's Arcwine Reserve
								provider = { "n", 252649 },
								coords = { { 40.3, 61.2, MAP.MIDNIGHT.EVERSONG_WOODS } },
							}),
							crit(111960, {	-- Landraelanis' Muskmelon Draught
								provider = { "n", 251406 },
								coords = { { 41.5, 61.3, MAP.MIDNIGHT.EVERSONG_WOODS } },
							}),
							crit(111961, {	-- Limien's Arcane Infusion
								provider = { "n", 249426 },
								coords = { { 40.7, 60.1, MAP.MIDNIGHT.EVERSONG_WOODS } },
							}),
							crit(111962, {	-- Duskwither's Dancing Merlot
								provider = { "n", 249862 },
								coords = { { 38.3, 58.4, MAP.MIDNIGHT.EVERSONG_WOODS } },
							}),
							crit(111963, {	-- Nara's Essence of Butterfly
								provider = { "n", 249437 },
								coords = { { 39.6, 60.6, MAP.MIDNIGHT.EVERSONG_WOODS } },
							}),
							crit(111964, {	-- Quarelestra's Sanguine Affair
								provider = { "n", 251408 },
								coords = { { 39.8, 60.9, MAP.MIDNIGHT.EVERSONG_WOODS } },
							}),
							crit(111965, {	-- Sheri's Laughing Rose
								provider = { "n", 251405 },
								coords = { { 40.8, 60.5, MAP.MIDNIGHT.EVERSONG_WOODS } },
							}),
							crit(111966, {	-- Vehn's Shimmerveil Blanc
								provider = { "n", 249436 },
								coords = { { 39.3, 61.1, MAP.MIDNIGHT.EVERSONG_WOODS } },
							}),
							crit(111967, {	-- Zalene's Twilight Claret
								provider = { "n", 249882 },
								coords = { { 40.3, 61.5, MAP.MIDNIGHT.EVERSONG_WOODS } },
							}),
						},
					}),
					i(254373),	-- Areyn's Elrendar Red
					i(254387),	-- Duskwither's Dancing Merlot
					i(253521),	-- Heron's Vision of Cloudwalking
					i(254673),	-- Kreynna's Khadgar's Imitation
					i(254384),	-- Lady Marilin's Arcwine Reserve
					i(254385),	-- Landraelanis' Muskmelon Draught
					i(254386),	-- Limien's Arcane Infusion
					i(254388),	-- Nara's Essence of Butterfly
					i(254389),	-- Quarelestra's Sanguine Affair
					i(254390),	-- Sheri's Laughing Rose
					i(254391),	-- Vehn's Shimmerveil Blanc
					i(254394),	-- Zalene's Twilight Claret
				},
			}),
		}),
	}),
});
root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.MID, {
	m(MAP.MIDNIGHT.QUELTHALAS, {
		m(MAP.MIDNIGHT.EVERSONG_WOODS, {
			n(QUESTS, {
				q(94815),	-- HIDDEN QUEST - Special Assignment: The Grand Magister's Drink [DNT], pop in area for SA (@38.7, 64.1). // Probably RP part for NPCs in area about wine, wrapper for achievement to test out different wines during SA?
				hqt(95435),	-- Special Assignment: Shade and Claw was unlocked
				hqt(92848),	-- Special Assignment: The Grand Magister's Drink was unlocked
			}),
		}),
	}),
}));
