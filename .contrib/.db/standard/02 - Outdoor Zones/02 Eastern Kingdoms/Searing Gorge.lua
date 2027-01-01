---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local AFTER_LOOTING_THE_FIRST_PILLOW_DURING_KILL_EM_DESCRIPTION = createLocalizationString({
	readable = "After looting the first pillow during Kill 'em With Sleep Deprivation, a timer begins....",
	constant = "AFTER_LOOTING_THE_FIRST_PILLOW_DURING_KILL_EM_DESCRIPTION",
	export = true,
	text = {
		en = "After looting the first pillow during |cFFFFD700Kill 'em With Sleep Deprivation|r, a timer begins. After ~10 minutes, |cFFFFD700Chambermaid Pillaclencher|r spawns and drops her pillow. If the Pillamaster is already spawned on your shard, you do not need the prior quests to spawn them.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在|cFFFFD700用缺觉杀死他们|r任务中拾取第一个枕头后，计时就会开始。大约10分钟后，|cFFFFD700女仆皮拉克伦彻|r会刷新并掉落她的枕头。如果枕头大师已经在你的分线刷新，你无需完成前置任务也能让它刷新。",
		-- TODO: tw = "",
	},
});
local MUST_BE_ON_RECON_ESSENTIALS_TO_GET_THIS_DESCRIPTION = createLocalizationString({
	readable = "Must be on Recon Essentials to get this quest. Lunk will appear when you kill a Dark Ir...",
	constant = "MUST_BE_ON_RECON_ESSENTIALS_TO_GET_THIS_DESCRIPTION",
	export = true,
	text = {
		en = "Must be on |cFFFFD700Recon Essentials|r to get this quest. Lunk will appear when you kill a Dark Iron Dwarf.\n\nHigh-level players must unequip their weapons, hit the Dwarf once with auto-attack and stop after 1 hit.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "必须处于|cFFFFD700侦察必需品|r任务阶段才能接到此任务。当你击杀一个黑铁矮人时，伦克会出现。\n\n高等级玩家必须卸下武器，用自动攻击打矮人，打1下后就停手。",
		-- TODO: tw = "",
	},
});
local MUST_BE_ON_A_PROPER_ANTIVENOM_TO_GET_DESCRIPTION = createLocalizationString({
	readable = "Must be on A Proper Antivenom to get this quest. Lunk will appear when you kill a Glass...",
	constant = "MUST_BE_ON_A_PROPER_ANTIVENOM_TO_GET_DESCRIPTION",
	export = true,
	text = {
		en = "Must be on |cFFFFD700A Proper Antivenom|r to get this quest. Lunk will appear when you kill a Glassweb Spider.\n\nHigh-level players may require |cff0070ddSoft Foam Sword|r to lower creature health to 10%.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "必须处于|cFFFFD700对症的解毒剂|r任务阶段才能接到此任务。当你击杀一只玻璃网蜘蛛时，伦克会出现。\n\n高等级玩家可能需要|cff0070dd软泡沫剑|r来将生物的生命值降至10%。",
		-- TODO: tw = "",
	},
});
local MUST_BE_ON_A_PROPER_ANTIVENOM_TO_GET_E993B_DESCRIPTION = createLocalizationString({
	readable = "Must be on A Proper Antivenom to get this quest. Lunk will appear when you kill a Glass...",
	constant = "MUST_BE_ON_A_PROPER_ANTIVENOM_TO_GET_E993B_DESCRIPTION",
	export = true,
	text = {
		en = "Must be on |cFFFFD700A Proper Antivenom|r to get this quest. Lunk will appear when you kill a Glassweb Spider.\n\nHigh-level players must unequip their weapons, hit the Spider once with auto-attack and stop after 1 hit.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "必须处于|cFFFFD700对症的解毒剂|r任务阶段才能接到此任务。当你击杀一只玻璃网蜘蛛时，伦克会出现。\n\n高等级玩家必须卸下武器，用自动攻击打蜘蛛，打1下后就停手。",
		-- TODO: tw = "",
	},
});
local KILL_SEARING_FLAMEWRAITHS_UNTIL_YOU_GET_LAVA_OIL_DESCRIPTION = createLocalizationString({
	readable = "Kill Searing Flamewraiths until you get Lava Oil. Do not use it yet. Go to the metal br...",
	constant = "KILL_SEARING_FLAMEWRAITHS_UNTIL_YOU_GET_LAVA_OIL_DESCRIPTION",
	export = true,
	text = {
		en = "Kill Searing Flamewraiths until you get Lava Oil. Do not use it yet. Go to the metal bridge before the Quarry Gate. The Time Lost Chest is in the lava below in the alcove. Use the Fire Oil, jump down, open the chest, and hearth.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "击杀灼热焰魂，直到获得熔岩之油。先不要使用它。前往采石场大门前的金属桥。时光迷失宝箱就在下方熔岩中的壁龛里。使用火焰之油，跳下去，打开宝箱，然后使用炉石。",
		-- TODO: tw = "",
	},
});
local IN_ADDITION_TO_BEING_LOOTED_THIS_ITEM_CAN_DESCRIPTION = createLocalizationString({
	readable = "In addition to being looted, this item can also be passively obtained by being attacked...",
	constant = "IN_ADDITION_TO_BEING_LOOTED_THIS_ITEM_CAN_DESCRIPTION",
	export = true,
	text = {
		en = "In addition to being looted, this item can also be passively obtained by being attacked by said creatures. Required for the quest 'They Build a Better Bullet', is otherwise safe to discard.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "除了通过拾取获得外，此物品也可以在被上述生物攻击时被动获得。它是任务“他们造出更好的子弹”所需物品，除此之外可以放心丢弃。",
		-- TODO: tw = "",
	},
});
local REQUIRED_FOR_THE_LUCID_NIGHTMARE_MOUNT_DESCRIPTION = createLocalizationString({
	readable = "Required for the Lucid Nightmare mount.",
	constant = "REQUIRED_FOR_THE_LUCID_NIGHTMARE_MOUNT_DESCRIPTION",
	export = true,
	text = {
		en = "Required for the |cff3399ffLucid Nightmare|r mount.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这是|cff3399ff清醒梦魇|r坐骑所需的物品。",
		-- TODO: tw = "",
	},
});

maproot(EASTERN_KINGDOMS, SEARING_GORGE, {
	lore = "Just as Blackrock orcs and their allies dominate Burning Steppes, so Dark Iron dwarves dominate the Searing Gorge. A large population of Dark Iron dwarves, War Golems, and Elementals resides in this dark, mountainous area.\n\nThe climate is very similar to Burning Steppes, as it was the same catastrophe that blackened both: the summoning of Ragnaros. The Searing Gorge is a part of Khaz Modan. Before being shattered by the summoning it was a mountainous region, part of the Redridge Mountains.\n\nLarge mining operations take place in The Cauldron, a giant excavation site forming a huge rift in the middle of the Searing Gorge. The Slag Pit lies within The Cauldron and is an underground mining site rich with multiple types of ore. The mining work is mainly done by slave labor, which consists for the most part of captured enemies.\n\nEver since the Dark Iron dwarves' capital, Thaurissan, was destroyed by the summoning of Ragnaros, they have searched for a landmass to control for their filthy, industrious works. The Searing Gorge was the obvious choice due to a low military presence, scarce population, few settlements, and high vulnerability. The dwarven garrisons were soon overrun by a massive Dark Iron invasion which forced them to retreat to Loch Modan and seal the passage.",
	icon =
		-- #if CLASSIC_ANNIVERSARY
		135819,	-- Spell_Fire_LavaSpawn
		-- #else
		236815,
		-- #endif
	groups = {
		n(ACHIEVEMENTS, {
			ach(774),	-- Explore Searing Gorge
			ach(4910, {	-- Searing Gorge Quests
				timeline = { ADDED_4_0_1 },
				-- #if AFTER 7.3.5
				_doautomation = true,
				-- #else
				sourceQuests = {
					27964,	-- Dig-Boss Dinwhisker
					27979,	-- Dark Ministry
					28099,	-- Rasha'krak
					28035,	-- The Mountain-Lord's Support
					28064,	-- Welcome to the Brotherhood
				},
				-- #endif
			}),
		}),
		battlepets({
			sym = {{"select","speciesID",
				415,	-- Fire Beetle (PET!)
			}},
			groups = {
				pet(427),	-- Ash Spiderling (PET!)
				pet(423),	-- Lava Crab (PET!)
				pet(428),	-- Molten Hatchling (PET!)
			},
		}),
		explorationHeader({
			exploration(1957),	-- Blackchar Cave
			-- #if AFTER CATA
			exploration(1445),	-- Blackrock Mountain
			-- #endif
			exploration(1959),	-- Dustfire Valley
			exploration(1442),	-- Firewatch Ridge
			exploration(247),	-- Grimesilt Dig Site
			-- #if AFTER CATA
			visit_exploration(5615,{coord={44.4,41.0,SEARING_GORGE}}),	-- Pyrox Flats
			-- #endif
			-- #if BEFORE CATA
			exploration(1958),	-- Tanner Camp
			-- #endif
			exploration(246),	-- The Cauldron
			exploration(1444),	-- The Sea of Cinders
			-- #if AFTER CATA
			exploration(1443),	-- The Slag Pit
			exploration(5629),	-- Thorium Advance
			exploration(1446),	-- Thorium Point
			-- #endif
		}),
		n(FLIGHT_PATHS, {
			fp(673, {	-- Iron Summit, Searing Gorge
				cr = 47927,	-- Doug Deepdown <Flight Master>
				coord = { 41.0, 68.6, SEARING_GORGE },
				timeline = { ADDED_4_0_1 },
			}),
			fp(74, {	-- Thorium Point, Searing Gorge
				cr = 2941,	-- Lanie Reed <Gryphon Master>
				coord = { 37.8, 30.6, SEARING_GORGE },
				races = ALLIANCE_ONLY,
			}),
			fp(75, {	-- Thorium Point, Searing Gorge
				cr = 3305,	-- Grisha <Wind Rider Master>
				coord = { 34.8, 30.6, SEARING_GORGE },
				races = HORDE_ONLY,
			}),
		}),
		-- #if BEFORE CATA
		lockpicking({
			o(179494, {	-- Dented Footlocker
				coords = {
					{ 45.9, 28.3, SEARING_GORGE },
					{ 37.0, 39.8, SEARING_GORGE },
					{ 48.5, 43.1, SEARING_GORGE },
				},
				requireSkill = LOCKPICKING,
				learnedAt = 200,
			}),
		}),
		-- #endif
		petbattles({
			n(66515, {	-- Kortas Darkhammer <Master Pet Tamer>
				coord = { 35.4, 27.8, SEARING_GORGE },
				timeline = { ADDED_5_0_4 },
				petBattleLvl = 15,
				groups = {
					q(31912, {	-- Kortas Darkhammer
						sourceAchievement = 6603,	-- Taming Eastern Kingdoms
						races = ALLIANCE_ONLY,
						isDaily = true,
						groups = {
							objective(1, {	-- 0/1 Defeat Kortas Darkhammer
								provider = { "n", 66515 },	-- Kortas Darkhammer <Master Pet Tamer>
								coord = { 35.4, 27.8, SEARING_GORGE },
							}),
						},
					}),
				},
			}),
		}),
		n(PROFESSIONS, {
			prof(LEATHERWORKING, {
				n(7868, {	-- Sarah Tanner <Master Elemental Leatherworker>
					coord = { 63.6, 75.8, SEARING_GORGE },
					races = ALLIANCE_ONLY,
					timeline = { REMOVED_4_0_3 },
					groups = CLASSIC_TBC_ELEMENTAL,
				}),
			}),
		}),
		n(QUESTS, {
			q(27962, {	-- A Lumbering Relic
				sourceQuest = 27960,	-- The Fewer, the Better
				qg = 47267,	-- Burrian Coalpart
				coord = { 68.4, 53.2, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				groups = {
					objective(1, {	-- 0/1 Margol's Gigantic Horn
						provider = { "i", 10005 },	-- Margol's Gigantic Horn
						coord = { 73.2, 81.6, SEARING_GORGE },
						cr = 5833,	-- Margol the Rager
					}),
				},
			}),
			q(27963, {	-- A New Master... But Who?
				sourceQuests = {
					28582,	-- Hero's Call: Searing Gorge
					28512,	-- To the Aid of the Thorium Brotherhood
					28581,	-- Warchief's Command: Searing Gorge!
				},
				qg = 47266,	-- Jack Rockleg
				coord = { 68.5, 53.3, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				groups = {
					objective(1, {	-- 0/1 Dark Iron Memo
						provider = { "i", 62807 },	-- Dark Iron Memo
						coord = { 63.6, 59.0, SEARING_GORGE },
						cr = 47270,	-- Gravius Grimesilt
					}),
					i(63218),	-- Rockhead Helm
					i(63217),	-- Oilfist Globe
					i(63216),	-- Jack's Lucky Charm
				},
			}),
			q(27958, {	-- A Proper Antivenom
				sourceQuest = 27957,	-- Lunk No Kill
				qg = 47268,	-- Prisanne Dustcropper
				coord = { 68.7, 53.3, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				groups = {
					objective(1, {	-- 0/14 Glassweb Venom
						provider = { "i", 62809 },	-- Glassweb Venom
						cr = 5856,	-- Glassweb Spider
					}),
					i(63211),	-- Medical Officer Legguards
					i(63210),	-- Snakeoil Helm
					i(63209),	-- Glassweb Robes
					-- #if BEFORE MOP
					i(63208, {	-- Glassweb Spider Fangs
						timeline = { REMOVED_5_0_4 },
					}),
					-- #endif
				},
			}),
			q(3201, {	-- At Last!
				sourceQuest = 3182,	-- Proof of Deed
				qg = 8256,	-- Curator Thorius
				qi = 10022,	-- Proof of Deed
				coord = { 71.4, 16.2, IRONFORGE },
				timeline = { REMOVED_4_0_3 },
				maps = { LOCH_MODAN },
				races = ALLIANCE_ONLY,
				lvl = 40,
				groups = {
					i(5396),	-- Key to Searing Gorge
				},
			}),
			q(4449, {	-- Caught!
				provider = { "o", 173265 },	-- Wooden Outhouse
				coord = { 65.5, 62.2, SEARING_GORGE },
				timeline = { REMOVED_4_0_3 },
				lvl = 43,
				groups = {
					objective(1, {	-- 0/8 Dark Iron Geologist
						provider = { "n", 5839 },	-- Dark Iron Geologist
					}),
					objective(2, {	-- 0/15 Silk Cloth
						cost = {{ "i", 4306, 15 }},	-- 15x Silk Cloth
					}),
				},
			}),
			q(7723, {	-- Curse These Fat Fingers
				qg = 14627,	-- Hansel Heavyhands
				coord = { 38.6, 27.8, SEARING_GORGE },
				timeline = { REMOVED_4_0_3 },
				lvl = 45,
				groups = {
					objective(1, {	-- 0/20 Heavy War Golem
						provider = { "n", 5854 },	-- Heavy War Golem
					}),
					i(19126),	-- Slagplate Gauntlets
				},
			}),
			q(27976, {	-- Curse These Fat Fingers
				sourceQuest = 27965,	-- Thorium Point: The Seat of the Brotherhood
				qg = 14627,	-- Hansel Heavyhands
				coord = { 38.4, 27.8, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				groups = {
					objective(1, {	-- 0/12 Heavy War Golem
						provider = { "n", 5854 },	-- Heavy War Golem
					}),
					i(63226),	-- Fat Finger Gloves
					i(63225),	-- Pounding Leggings
					i(63224),	-- Heavyhands' Gloves
					i(63223),	-- Gretel's Pendant
				},
			}),
			q(27979, {	-- Dark Ministry
				sourceQuests = {
					27976,	-- Curse These Fat Fingers
					27977,	-- Recon Essentials
				},
				qg = 14627,	-- Hansel Heavyhands
				coord = { 38.4, 27.8, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				groups = {
					objective(1, {	-- 0/1 Twilight Tripetricine
						provider = { "i", 62828 },	-- Twilight Tripetricine
					}),
					i(62828, {	-- Twilight Tripetricine (QI!)
						cost = {
							{ "i", 62824, 1 },	-- 1x Finister's Spherule
							{ "i", 62825, 1 },	-- 1x Kiyuubi's Spherule
							{ "i", 62823, 1 },	-- 1x Letherio's Spherule
						},
					}),
					i(62824, {	-- Finister's Spherule
						coord = { 25.0, 25.8, SEARING_GORGE },
						cr = 47311,	-- Minister Finister
					}),
					i(62825, {	-- Kiyuubi's Spherule
						coord = { 18.0, 42.2, SEARING_GORGE },
						cr = 47309,	-- Minister Kiyuubi
					}),
					i(62823, {	-- Letherio's Spherule
						coord = { 14.6, 37.6, SEARING_GORGE },
						cr = 47310,	-- Minister Letherio
					}),
				},
			}),
			q(28033, {	-- Deceit
				sourceQuests = {
					28028,	-- Siege!
					28029,	-- Set Them Ablaze!
					28030,	-- They Build a Better Bullet
				},
				qg = 47393,	-- Mountain-Lord Rendan
				coord = { 39.4, 67.8, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
			}),
			q(27964, {	-- Dig-Boss Dinwhisker
				sourceQuest = 27963,	-- A New Master...But Who?
				qg = 47266,	-- Jack Rockleg
				coord = { 68.5, 53.3, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				groups = {
					objective(1, {	-- 0/1 Dark Ember
						providers = {
							{ "i",  62806 },	-- Dark Ember
							{ "o", 206573 },	-- Dark Ember
						},
						coord = { 56.3, 46.3, SEARING_GORGE },
						cr = 47271,	-- Dig-Boss Dinwhisker
					}),
				},
			}),
			q(3441, {	-- Divine Retribution
				qg = 8479,	-- Kalaran Windblade
				coord = { 39.1, 39.0, SEARING_GORGE },
				timeline = { REMOVED_4_0_3 },
				lvl = 40,
				groups = {
					objective(1, {	-- Velarok Story
						provider = { "n", 8479 },	-- Velarok Windblade
						coord = { 39.0, 39.0, SEARING_GORGE },
					}),
				},
			}),
			q(3371, {	-- Dwarven Justice
				sourceQuest = 3368,	-- Suntara Stones (2/2)
				qg = 8256,	-- Curator Thorius
				coord = { 71.4, 16.2, IRONFORGE },
				timeline = { REMOVED_4_0_3 },
				races = ALLIANCE_ONLY,
				lvl = 40,
			}),
			q(7724, {	-- Fiery Menace!
				qg = 14627,	-- Hansel Heavyhands
				coord = { 38.6, 27.8, SEARING_GORGE },
				timeline = { REMOVED_4_0_3 },
				lvl = 45,
				groups = {
					objective(1, {	-- 0/20 Greater Lava Spider
						provider = { "n", 5858 },	-- Greater Lava Spider
					}),
					i(19125),	-- Seared Mail Girdle
				},
			}),
			q(3443, {	-- Forging the Shaft
				sourceQuest = 3442,	-- The Flawless Flame
				qg = 8479,	-- Kalaran Windblade
				coord = { 39.1, 39.0, SEARING_GORGE },
				timeline = { REMOVED_4_0_3 },
				lvl = 40,
				groups = {
					objective(1, {	-- 0/8 Thorium Plated Dagger
						provider = { "i", 10551 },	-- Thorium Plated Dagger
						crs = {
							5839,	-- Dark Iron Geologist
							15692,	-- Dark Iron Kidnapper
							8566,	-- Dark Iron Lookout
							8504,	-- Dark Iron Sentry
							5844,	-- Dark Iron Slaver
							5840,	-- Dark Iron Steamsmith
							8337,	-- Dark Iron Steelshifter
							5846,	-- Dark Iron Taskmaster
							8637,	-- Dark Iron Watchman
							5843,	-- Slave Worker
						},
					}),
				},
			}),
			q(28062, {	-- From Whence He Came
				sourceQuest = 28060,	-- Twisted Twilight Ties
				qg = 14625,	-- Overseer Oilfist
				coord = { 50.0, 39.0, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				groups = {
					objective(1, {	-- Archduke Calcinder banished
						providers = {
							{ "n", 47462 },	-- Archduke Calcinder
							{ "i", 62925 },	-- Consecrated Tripetricine
						},
						coord = { 42.8, 29.4, SEARING_GORGE },
					}),
				},
			}),
			q(13662, {	-- Gaining Acceptance
				sourceQuests = {
					-- #if AFTER CATA
					28064,	-- Welcome to the Brotherhood
					-- #else
					7722,	-- What the Flux?
					-- #endif
				},
				qg = 14624,	-- Master Smith Burninate
				coord = { 38.8, 28.5, SEARING_GORGE },
				minReputation = {
					-- #if AFTER CATA
					FACTION_THORIUM_BROTHERHOOD, REVERED,
					-- #else
					FACTION_THORIUM_BROTHERHOOD, FRIENDLY,
					-- #endif
				},
				maxReputation = {
					-- #if AFTER CATA
					FACTION_THORIUM_BROTHERHOOD, EXALTED,
					-- #else
					FACTION_THORIUM_BROTHERHOOD, HONORED,
					-- #endif
				},
				timeline = { ADDED_3_3_0 },
				repeatable = true,
				lvl = 40,
				groups = {
					objective(1, {	-- 0/4 Dark Iron Residue
						cost = {{ "i", 18945, 4 }},	-- 4x Dark Iron Residue
					}),
				},
			}),
			q(7737, {	-- Gaining Acceptance [Classic] / Gaining Even More Acceptance [Wrath+]
				sourceQuests = {
					-- #if AFTER CATA
					28064,	-- Welcome to the Brotherhood
					-- #else
					7722,	-- What the Flux?
					-- #endif
				},
				qg = 14624,	-- Master Smith Burninate
				coord = { 38.8, 28.5, SEARING_GORGE },
				minReputation = {
					-- #if AFTER CATA
					FACTION_THORIUM_BROTHERHOOD, REVERED,
					-- #else
					FACTION_THORIUM_BROTHERHOOD, FRIENDLY,
					-- #endif
				},
				maxReputation = {
					-- #if AFTER CATA
					FACTION_THORIUM_BROTHERHOOD, EXALTED,
					-- #else
					FACTION_THORIUM_BROTHERHOOD, HONORED,
					-- #endif
				},
				repeatable = true,
				lvl = lvlsquish(40, 40, 15),
				groups = {
					objective(1, {	-- 0/4 or 0/100 Dark Iron Residue
						cost = {
							-- #if AFTER WRATH
							{ "i", 18945, 100 },	-- Dark Iron Residue
							-- #else
							{ "i", 18945, 4 },	-- Dark Iron Residue
							-- #endif
						},
					}),
				},
			}),
			q(27981, {	-- Heat That Just Don't Quit
				sourceQuest = 27965,	-- Thorium Point: The Seat of the Brotherhood
				qg = 14627,	-- Hansel Heavyhands
				coord = { 38.4, 27.8, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				groups = {
					objective(1, {	-- 0/10 Filled Furnace Flask
						providers = {
							{ "i", 62827 },	-- Filled Furnace Flask
							{ "i", 62826 },	-- Furnace Flasks
						},
						crs = {
							5852,	-- Inferno Elemental
							5855,	-- Magma Elemental
						},
					}),
				},
			}),
			heroscall(q(28582, {	-- Hero's Call: Searing Gorge!
				timeline = { ADDED_4_0_3 },
				maps = { IRONFORGE, STORMWIND_CITY },	-- Only found in Ironforge & Stormwind City in Cataclysm.
				isBreadcrumb = true,
				-- #if BEFORE 7.3.5
				-- Cataclysm: Minimum is level 47. (TODO: Confirm this.)
				-- Cataclysm: Maximum is level 48. (TODO: Test max level between 49 and 58)
				lvl = { 47, 48 },
				-- #endif
			})),
			q(27986, {	-- In the Hall of the Mountain-Lord
				sourceQuests = {
					27979,	-- Dark Ministry
					28099,	-- Rasha'krak
				},
				qg = 14627,	-- Hansel Heavyhands
				coord = { 38.4, 27.9, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
			}),
			q(7727, {	-- Incendosaurs? Whateverosaur is More Like It
				qg = 14627,	-- Hansel Heavyhands
				coord = { 38.6, 27.8, SEARING_GORGE },
				timeline = { REMOVED_4_0_3 },
				lvl = 45,
				groups = {
					objective(1, {	-- 0/20 Incendosaur
						provider = { "n", 9318 },	-- Incendosaur
					}),
					i(19141),	-- Luffa
				},
			}),
			q(7729, {	-- JOB OPPORTUNITY: Culling the Competition
				provider = { "o", 179827 },	-- Wanted/Missing/Lost & Found
				coord = { 37.7, 26.5, SEARING_GORGE },
				timeline = { REMOVED_4_0_3 },
				lvl = 45,
				groups = {
					objective(1, {	-- 0/15 Dark Iron Taskmaster
						provider = { "n", 5846 },	-- Dark Iron Taskmaster
					}),
					objective(2, {	-- 0/15 Dark Iron Slaver
						provider = { "n", 5844 },	-- Dark Iron Slaver
					}),
				},
			}),
			q(7702, {	-- Kill 'Em With Sleep Deprivation
				qg = 14628,	-- Evonice Sootsmoker
				coord = { 38.4, 27.7, SEARING_GORGE },
				timeline = { CREATED_1_12_1, ADDED_3_3_0, REMOVED_4_0_3 },
				lvl = 30,
				groups = {
					objective(1, {	-- 0/20 Dark Iron Pillow
						providers = {
							{ "i",  18943 },	-- Dark Iron Pillow
							{ "o", 179828 },	-- Dark Iron Pillow
						},
						cr = 14635,	-- Sleepy Dark Iron Worker
					}),
					i(19129),	-- Everglowing Robe
				},
			}),
			q(28057, {	-- Kill 'em With Sleep Deprivation
				sourceQuests = {
					28054,	-- Slavery Is Bad
					28055,	-- Sweet, Horrible Freedom
					28056,	-- Rise, Obsidion
				},
				qg = 14628,	-- Evonice Sootsmoker
				coord = { 43.7, 28.7, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				groups = {
					objective(1, {	-- 0/16 Dark Iron Pillow
						providers = {
							{ "i",  18943 },	-- Dark Iron Pillow
							{ "o", 179828 },	-- Dark Iron Pillow
						},
						cr = 14635,	-- Sleepy Dark Iron Worker
					}),
					i(63241, {	-- Very Soft Pillow
						timeline = { REMOVED_4_0_3 },
					}),
				},
			}),
			q(4450, {	-- Ledger from Tanaris
				sourceQuest = 4449,	-- Caught!
				provider = { "o", 173265 },	-- Wooden Outhouse
				coord = { 65.5, 62.2, SEARING_GORGE },
				timeline = { REMOVED_4_0_3 },
				maps = { DUSTWALLOW_MARSH, SWAMP_OF_SORROWS, TANARIS },
				lvl = 43,
				groups = {
					objective(1, {	-- 0/1 Goodsteel Ledger
						providers = {
							{ "i",  11727 },	-- Goodsteel Ledger
							{ "o", 173266 },	-- Goodsteel Ledger
						},
					}),
					objective(2, {	-- 0/20 Solid Crystal Leg Shaft
						provider = { "i", 11725 },	-- Solid Crystal Leg Shaft
						cr = 5856,	-- Glassweb Spider
					}),
					objective(3, {	-- 0/1 Overdue Package
						providers = {
							{ "i",  11724 },	-- Overdue Package
							{ "o", 174728 },	-- Damaged Crate
						},
						coord = { 54.1, 55.8, DUSTWALLOW_MARSH },
					}),
					objective(4, {	-- 0/1 Goodsteel's Balanced Flameberge
						provider = { "i", 11723 },	-- Goodsteel's Balanced Flameberge
						cr = 9916,	-- Jarquia
						coords = {
							{ 94.4, 51.8, SWAMP_OF_SORROWS },
							{ 92.6, 65.6, SWAMP_OF_SORROWS },
						},
					}),
					i(11860),	-- Charged Lightning Rod
					i(11861),	-- Girdle of Reprisal
				},
			}),
			q(7704, {	-- Look at the Size of It!
				providers = {
					{ "o", 179832 },	-- Pillamaster's Ornate Pillow
					{ "n",  14636 },	-- Chambermaid Pillaclencher
				},
				timeline = { CREATED_1_12_1, ADDED_3_3_0, REMOVED_4_0_3 },
				lvl = 45,
				qi = 18950,	-- Pillamaster's Pillow (PQI!)
				groups = {
					i(18951, {	-- Evonice's Landin' Pilla
						timeline = { CREATED_1_12_1, ADDED_3_3_0 },
					}),
				},
			}),
			q(28058, {	-- Look at the Size of It!
				description = AFTER_LOOTING_THE_FIRST_PILLOW_DURING_KILL_EM_DESCRIPTION,
				sourceQuests = {
					28054,	-- Slavery Is Bad
					28055,	-- Sweet, Horrible Freedom
					28056,	-- Rise, Obsidion
				},
				providers = {
					{ "i",  62933 },	-- Chambermaid Pillaclencher's Pillow
					{ "o", 179832 },	-- Pillaclencher's Ornate Pillow
					{ "n",  14636 },	-- Chambermaid Pillaclencher
				},
				coord = { 46.0, 29.8, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				qi = 18950,	-- Pillamaster's Pillow (PQI!)
				groups = {
					i(18951, {	-- Evonice's Landin' Pilla
						timeline = { CREATED_1_12_1, ADDED_3_3_0 },
					}),
				},
			}),
			q(28053, {	-- Lunk Like Your Style
				sourceQuest = 28064,	-- Welcome to the Brotherhood
				qg = 47429,	-- Lunk
				coord = { 38.9, 26.0, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				groups = {
					i(63245),	-- Lunk's Special Gear
				},
			}),
			q(27957, {	-- Lunk No Kill
				sourceQuest = 27956,	-- Lunk's Task
				qg = 47269,	-- Lunk
				coord = { 68.9, 53.2, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
			}),
			q(27983, {	-- Lunk's Adventure: Cranky Little Dwarfs
				description = MUST_BE_ON_RECON_ESSENTIALS_TO_GET_THIS_DESCRIPTION,
				sourceQuest = 27965,	-- Thorium Point: The Seat of the Brotherhood
				qg = 47332,	-- Lunk
				timeline = { ADDED_4_0_3 },
				groups = {
					objective(1, {	-- 0/7 Dark Iron Steamsmiths put to sleep
						provider = { "n", 5840 },	-- Dark Iron Steamsmith
					}),
				},
			}),
			q(28034, {	-- Lunk's Adventure: Rendan's Weakness
				sourceQuest = 28033,	-- Deceit
				qg = 47429,	-- Lunk
				coord = { 39.8, 67.9, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				groups = {
					objective(1, {	-- Build up a three-dwarf conga line
						provider = { "n", 47434 },	-- Iron Summit Guard
					}),
				},
			}),
			q(27959, {	-- Lunk's Adventure: Spider Rider
					-- #if AFTER 7.0.3
					description = MUST_BE_ON_A_PROPER_ANTIVENOM_TO_GET_DESCRIPTION,
					-- #else
					description = MUST_BE_ON_A_PROPER_ANTIVENOM_TO_GET_E993B_DESCRIPTION,
					-- #endif
				sourceQuest = 27957,	-- Lunk No Kill
				qg = 47280,	-- Lunk
				timeline = { ADDED_4_0_3 },
				groups = {
					objective(1, {	-- 0/7 Spiders riden
						provider = { "n", 5856 },	-- Glassweb Spider
					}),
				},
			}),
			q(27956, {	-- Lunk's Task
				qg = 47269,	-- Lunk
				coord = { 68.9, 53.2, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				groups = {
					objective(1, {	-- 0/15 Tempered Flywheel
						provider = { "i", 62805 },	-- Tempered Flywheel
						cr = 5853,	-- Tempered War Golem
					}),
				},
			}),
			q(27984, {	-- Lunthistle's Tale
				sourceQuests = {
					27976,	-- Curse These Fat Fingers
					27977,	-- Recon Essentials
				},
				qg = 8436,	-- Zamael Lunthistle
				coord = { 29.6, 26.2, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
			}),
			q(28061, {	-- Minions of Calcinder
				sourceQuest = 28060,	-- Twisted Twilight Ties
				qg = 14625,	-- Overseer Oilfist
				coord = { 50.0, 39.0, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				groups = {
					objective(1, {	-- 0/6 Searing Flamewraith slain
						provider = { "n", 47463 },	-- Searing Flamewraith <Minion of Calcinder>
					}),
				},
			}),
			q(28514, {	-- Mouton Flamestar (A)
				qg = 14625,	-- Overseer Oilfist
				coord = { 38.1, 27.0, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				maps = { BURNING_STEPPES },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
			}),
			q(28515, {	-- Mouton Flamestar (H)
				qg = 14625,	-- Overseer Oilfist
				coord = { 38.1, 27.0, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				maps = { BURNING_STEPPES },
				races = HORDE_ONLY,
				isBreadcrumb = true,
			}),
			q(28052, {	-- Operation: Stir the Cauldron
				sourceQuest = 28035,	-- The Mountain-Lord's Support
				qg = 14625,	-- Overseer Oilfist
				coord = { 38.1, 27.0, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				groups = {
					objective(1, {	-- Secure entrance into the Slag Pit
						provider = { "n", 47467 },	-- Brotherhood Flying Machine
					}),
					i(63236),	-- Mountain-Lord's Legguards
					i(63235),	-- Slag Pit Bracers
					i(63234),	-- Dancer's Belt
				},
			}),
			q(27961, {	-- Out of Place
				sourceQuest = 27960,	-- The Fewer, the Better
				qg = 47267,	-- Burrian Coalpart
				coord = { 68.4, 53.2, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				groups = {
					objective(1, {	-- 0/8 Ash Chicken
						provider = { "i", 62934 },	-- Ash Chicken
						cr = 47278,	-- Ash Chicken
					}),
					i(63215),	-- Coalpart's Bracers
					i(63214),	-- Mercy Killing Helm
					i(63213),	-- Fuzzy Headcover
					i(63212),	-- Ash Feather Cloak
				},
			}),
			q(3377, {	-- Prayer to Elune (1/2)
				qg = 8436,	-- Zamael Lunthistle
				coord = { 29.6, 26.6, SEARING_GORGE },
				timeline = { REMOVED_4_0_3 },
				races = ALLIANCE_ONLY,
				lvl = 40,
			}),
			q(3378, {	-- Prayer to Elune (2/2)
				sourceQuest = 3377,	-- Prayer to Elune (1/2)
				qg = 8436,	-- Zamael Lunthistle
				coord = { 29.6, 26.6, SEARING_GORGE },
				timeline = { REMOVED_4_0_3 },
				maps = { DARNASSUS },
				races = ALLIANCE_ONLY,
				lvl = 40,
				groups = {
					objective(1, {	-- 0/1 Prayer to Elune
						provider = { "i", 10458 },	-- Prayer to Elune
						crs = {
							5860,	-- Twilight Dark Shaman
							5861,	-- Twilight Fire Guard
							5862,	-- Twilight Geomancer
							8419,	-- Twilight Idolater
						},
					}),
					i(10745),	-- Kaylari Shoulders
					i(10746),	-- Runesteel Vambraces
				},
			}),
			q(27985, {	-- Prayer to Elune
				sourceQuest = 27984,	-- Lunthistle's Tale
				qg = 8436,	-- Zamael Lunthistle
				coord = { 29.6, 26.2, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				groups = {
					objective(1, {	-- 0/1 Prayer to Elune
						provider = { "i", 10458 },	-- Prayer to Elune
						crs = {
							5860,	-- Twilight Dark Shaman
							5861,	-- Twilight Fire Guard
							5862,	-- Twilight Geomancer
							8419,	-- Twilight Idolater
						},
					}),
				},
			}),
			q(3182, {	-- Proof of Deed
				sourceQuest = 3181,	-- The Horn of the Beast
				qg = 3836,	-- Mountaineer Pebblebitty
				qi = 10005,	-- Margol's Gigantic Horn
				coord = { 18.2, 84.0, LOCH_MODAN },
				timeline = { REMOVED_4_0_3 },
				races = ALLIANCE_ONLY,
				lvl = 40,
			}),
			q(28099, {	-- Rasha'krak
				sourceQuest = 27965,	-- Thorium Point: The Seat of the Brotherhood
				qg = 14625,	-- Overseer Oilfist
				coord = { 38.1, 26.9, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				groups = {
					objective(1, {	-- 0/1 Rasha'krak's Bracers of Binding
						provider = { "i", 63028 },	-- Rasha'krak's Bracers of Binding
						cr = 47553,	-- Rasha'krak <Minion of Calcinder>
					}),
				},
			}),
			q(27977, {	-- Recon Essentials
				sourceQuest = 27965,	-- Thorium Point: The Seat of the Brotherhood
				qg = 14626,	-- Taskmaster Scrange
				coord = { 36.1, 28.2, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				groups = {
					objective(1, {	-- 0/1 Smithing Tuyere
						provider = { "i", 18959 },	-- Smithing Tuyere
						cr = 5840,	-- Dark Iron Steamsmith
					}),
					objective(2, {	-- 0/1 Lookout's Spyglass
						provider = { "i", 18960 },	-- Lookout's Spyglass
						cr = 8566,	-- Dark Iron Lookout
					}),
					i(63222),	-- Steamsmith Helm
					i(63221),	-- Taskmaster's Loop
					i(63220),	-- Essential Pantaloons
					i(63219),	-- Mantle of the White Sheep
				},
			}),
			q(3372, {	-- Release Them
				sourceQuest = 3371,	-- Dwarven Justice
				providers = {
					{ "o", 148498 },	-- Altar of Suntara
					{ "n",   8417 },	-- Dying Archaeologist
				},
				coord = { 41.2, 25.6, SEARING_GORGE },
				timeline = { REMOVED_4_0_3 },
				races = ALLIANCE_ONLY,
				lvl = 40,
				groups = {
					objective(1, {	-- 0/1 Mysterious Artifact
						providers = {
							{ "i",  10442 },	-- Mysterious Artifact
							{ "o", 148506 },	-- Twilight Artifact
						},
						coord = { 29.2, 25.9, SEARING_GORGE },
					}),
				},
			}),
			q(8242, {	-- Restoring Fiery Flux Supplies via Heavy Leather
				sourceQuest = 7722,	-- What the Flux?
				qg = 14624,	-- Master Smith Burninate
				coord = { 38.8, 28.5, SEARING_GORGE },
				minReputation = { FACTION_THORIUM_BROTHERHOOD, NEUTRAL },
				maxReputation = { FACTION_THORIUM_BROTHERHOOD, FRIENDLY },
				timeline = { REMOVED_4_0_3 },
				repeatable = true,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/2 Incendosaur Scale
						cost = {{ "i", 18944, 2 }},	-- 2x Incendosaur Scale
					}),
					objective(2, {	-- 0/10 Heavy Leather
						cost = {{ "i", 4234, 10 }},	-- 10x Heavy Leather
					}),
					objective(3, {	-- 0/1 Coal
						cost = {{ "i", 3857, 1 }},	-- Coal
					}),
				},
			}),
			q(8241, {	-- Restoring Fiery Flux Supplies via Iron
				sourceQuest = 7722,	-- What the Flux?
				qg = 14624,	-- Master Smith Burninate
				coord = { 38.8, 28.5, SEARING_GORGE },
				minReputation = { FACTION_THORIUM_BROTHERHOOD, NEUTRAL },
				maxReputation = { FACTION_THORIUM_BROTHERHOOD, FRIENDLY },
				timeline = { REMOVED_4_0_3 },
				repeatable = true,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/2 Incendosaur Scale
						cost = {{ "i", 18944, 2 }},	-- 2x Incendosaur Scale
					}),
					objective(2, {	-- 0/4 Iron Bar
						cost = {{ "i", 3575, 4 }},	-- 4x Iron Bar
					}),
					objective(3, {	-- 0/1 Coal
						cost = {{ "i", 3857, 1 }},	-- Coal
					}),
				},
			}),
			q(7736, {	-- Restoring Fiery Flux Supplies via Kingsblood
				sourceQuest = 7722,	-- What the Flux?
				qg = 14624,	-- Master Smith Burninate
				coord = { 38.8, 28.5, SEARING_GORGE },
				minReputation = { FACTION_THORIUM_BROTHERHOOD, NEUTRAL },
				maxReputation = { FACTION_THORIUM_BROTHERHOOD, FRIENDLY },
				timeline = { REMOVED_4_0_3 },
				repeatable = true,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/2 Incendosaur Scale
						cost = {{ "i", 18944, 2 }},	-- 2x Incendosaur Scale
					}),
					objective(2, {	-- 0/4 Kingsblood
						cost = {{ "i", 3356, 4 }},	-- 4x Kingsblood
					}),
					objective(3, {	-- 0/1 Coal
						cost = {{ "i", 3857, 1 }},	-- Coal
					}),
				},
			}),
			q(3566, {	-- Rise, Obsidion!
				sourceQuest = 3372,	-- Release Them
				qg = 8417,	-- Dying Archaeologist
				coord = { 41.2, 25.6, SEARING_GORGE },
				timeline = { REMOVED_4_0_3 },
				races = ALLIANCE_ONLY,
				lvl = 40,
				groups = {
					objective(1, {	-- 0/1 Head of Lathoric the Black
						provider = { "i", 10447 },	-- Head of Lathoric the Black
						coord = { 41.6, 26.6, SEARING_GORGE },
						cr = 8391,	-- Lathoric the Black
					}),
					objective(2, {	-- 0/1 Heart of Obsidion
						provider = { "i", 10446 },	-- Heart of Obsidion
						coord = { 42.6, 27.0, SEARING_GORGE },
						cr = 8400,	-- Obsidion
					}),
					i(10740),	-- Centurion Legplates
					i(10741),	-- Lordrec Helmet
					i(10739),	-- Ring of Fortitude
				},
			}),
			q(28056, {	-- Rise, Obsidion
				sourceQuest = 28052,	-- Operation: Stir the Cauldron
				qg = 47393,	-- Mountain-Lord Rendan
				coord = { 40.8, 51.6, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				groups = {
					objective(1, {	-- 0/1 Obsidion slain
						provider = { "n", 8400 },	-- Obsidion
						coord = { 41.4, 24.4, SEARING_GORGE },
					}),
					objective(2, {	-- 0/1 Lathoric the Black slain
						provider = { "n", 8391 },	-- Lathoric the Black
						coord = { 41.2, 25.6, SEARING_GORGE },
					}),
					i(63240),	-- Dark Iron Axe
					i(63239),	-- Belt of Turning Tides
					i(63238),	-- Suntara Spaulders
					i(63237),	-- Sootsmoke Wand
					i(156936, {	-- Dark Iron Pike
						timeline = { ADDED_7_3_5 },
					}),
				},
			}),
			q(3463, {	-- Set Them Ablaze!
				sourceQuest = 3462,	-- Squire Maltrake
				qg = 8509,	-- Squire Maltrake
				coord = { 39.1, 39.1, SEARING_GORGE },
				timeline = { REMOVED_4_0_3 },
				lvl = 40,
				groups = {
					objective(1, {	-- Western Tower Ablaze
						providers = {
							{ "i",  10515 },	-- Torch of Retribution
							{ "o", 149025 },	-- Sentry Brazier
						},
						coord = { 35.7, 60.7, SEARING_GORGE },
					}),
					objective(2, {	-- Southern Tower Ablaze
						providers = {
							{ "i",  10515 },	-- Torch of Retribution
							{ "o", 149030 },	-- Sentry Brazier
						},
						coord = { 43.8, 61.0, SEARING_GORGE },
					}),
					objective(3, {	-- Eastern Tower Ablaze
						providers = {
							{ "i",  10515 },	-- Torch of Retribution
							{ "o", 149031 },	-- Sentry Brazier
						},
						coord = { 49.8, 54.8, SEARING_GORGE },
					}),
					objective(4, {	-- Northern Tower Ablaze
						providers = {
							{ "i",  10515 },	-- Torch of Retribution
							{ "o", 149032 },	-- Sentry Brazier
						},
						coord = { 33.4, 54.5, SEARING_GORGE },
					}),
					i(10742),	-- Dragonflight Leggings
					i(10743),	-- Drakefire Headguard
					i(10744),	-- Axe of the Ebon Drake
				},
			}),
			q(28029, {	-- Set Them Ablaze!
				sourceQuest = 27986,	-- In the Hall of the Mountain-Lord
				qg = 47393,	-- Mountain-Lord Rendan
				coord = { 39.4, 67.8, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				groups = {
					objective(1, {	-- Western tower ablaze
						providers = {
							{ "i",  10515 },	-- Torch of Retribution
							{ "o", 149032 },	-- Sentry Brazier
						},
						coord = { 33.30, 54.48, SEARING_GORGE },
					}),
					objective(2, {	-- Southwestern tower ablaze
						providers = {
							{ "i",  10515 },	-- Torch of Retribution
							{ "o", 149025 },	-- Sentry Brazier
						},
						coord = { 35.66, 60.68, SEARING_GORGE },
					}),
					objective(3, {	-- Southeastern tower ablaze
						providers = {
							{ "i",  10515 },	-- Torch of Retribution
							{ "o", 149030 },	-- Sentry Brazier
						},
						coord = { 44.03, 60.93, SEARING_GORGE },
					}),
					objective(4, {	-- Eastern tower ablaze
						providers = {
							{ "i",  10515 },	-- Torch of Retribution
							{ "o", 149031 },	-- Sentry Brazier
						},
						coord = { 50.60, 54.90, SEARING_GORGE },
					}),
				},
			}),
			q(3379, {	-- Shadoweaver
				qg = 8439,	-- Nilith Lokrav
				coord = { 41.0, 75.0, SEARING_GORGE },
				timeline = { REMOVED_4_0_3 },
				requireSkill = TAILORING,
				lvl = 40,
				groups = {
					objective(1, {	-- 0/5 Shadowsilk Poacher slain
						provider = { "n", 8442 },	-- Shadowsilk Poacher <The Undermarket>
					}),
					i(10461),	-- Shadowy Bracers
				},
			}),
			q(28028, {	-- Siege!
				sourceQuest = 27986,	-- In the Hall of the Mountain-Lord
				qg = 47393,	-- Mountain-Lord Rendan
				coord = { 39.4, 67.8, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				groups = {
					objective(1, {	-- 0/9 Dark Iron Marksman slain
						provider = { "n", 8338 },	-- Dark Iron Marksman
					}),
				},
			}),
			q(28054, {	-- Slavery is Bad
				sourceQuest = 28052,	-- Operation: Stir the Cauldron
				qg = 47393,	-- Mountain-Lord Rendan
				coord = { 40.8, 51.6, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				groups = {
					objective(1, {	-- 0/10 Dark Iron Taskmaster or Slaver slain
						providers = {
							{ "n", 5844 },	-- Dark Iron Slaver
							{ "n", 5846 },	-- Dark Iron Taskmaster
							{ "n", 47533 },	-- Dark Iron Digmaster
						},
					}),
				},
			}),
			q(3462, {	-- Squire Maltrake
				sourceQuest = 3454,	-- The Torch of Retribution
				qg = 8479,	-- Kalaran Windblade
				coord = { 39.1, 39.0, SEARING_GORGE },
				timeline = { REMOVED_4_0_3 },
				lvl = 40,
			}),
			q(7728, {	-- STOLEN: Smithing Tuyere and Lookout's Spyglass
				provider = { "o", 179827 },	-- Wanted/Missing/Lost & Found
				coord = { 37.7, 26.5, SEARING_GORGE },
				timeline = { REMOVED_4_0_3 },
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Smithing Tuyere
						provider = { "i", 18959 },	-- Smithing Tuyere
						cr = 5840,	-- Dark Iron Steamsmith
					}),
					objective(2, {	-- 0/1 Lookout's Spyglass
						provider = { "i", 18960 },	-- Lookout's Spyglass
						cr = 8566,	-- Dark Iron Lookout
					}),
					i(19124),	-- Slagplate Leggings
					i(19123),	-- Everwarm Handwraps
				},
			}),
			q(3367, {	-- Suntara Stones (1/2)
				qg = 8284,	-- Dorius Stonetender
				coord = { 63.8, 60.8, SEARING_GORGE },
				timeline = { REMOVED_4_0_3 },
				races = ALLIANCE_ONLY,
				lvl = 40,
				groups = {
					objective(1, {	-- Dorius Escort
						provider = { "n", 8284 },	-- Dorius Stonetender
					}),
				},
			}),
			q(3368, {	-- Suntara Stones (2/2)
				-- #if BEFORE 4.0.3.13277
				description = [[~L.THE_SINGED_LETTER_WILL_BE_ON_THE_GROUND_DESCRIPTION]],
				-- #endif
				sourceQuest = 3367,	-- Suntara Stones (1/2)
				provider = { "o", 175704 },	-- Singed Letter
				coord = { 74.5, 19.3, SEARING_GORGE },
				timeline = { REMOVED_4_0_3 },
				races = ALLIANCE_ONLY,
				lvl = 40,
				qi = 10443,	-- Singed Letter (PQI!)
			}),
			q(28055, {	-- Sweet, Horrible Freedom
				sourceQuest = 28052,	-- Operation: Stir the Cauldron
				qg = 47393,	-- Mountain-Lord Rendan
				coord = { 40.8, 51.6, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				groups = {
					objective(1, {	-- 0/12 Slave Workers freed or killed
						provider = { "n", 5843 },	-- Slave Worker
					}),
				},
			}),
			q(27960, {	-- The Fewer, the Better
				qg = 47267,	-- Burrian Coalpart
				coord = { 68.4, 53.2, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				groups = {
					objective(1, {	-- 0/10 Dark Iron Geologist or Watchman slain
						providers = {
							{ "n", 5839 },	-- Dark Iron Geologist
							{ "n", 8637 },	-- Dark Iron Watchman
							{ "n", 47275 },	-- Dark Iron Footman
						},
					}),
				},
			}),
			q(3452, {	-- The Flame's Casing
				sourceQuest = 3443,	-- Forging the Shaft
				qg = 8479,	-- Kalaran Windblade
				coord = { 39.1, 39.0, SEARING_GORGE },
				timeline = { REMOVED_4_0_3 },
				lvl = 40,
				groups = {
					objective(1, {	-- 0/1 Symbol of Ragnaros
						provider = { "i", 10552 },	-- Symbol of Ragnaros
						crs = {
							5860,	-- Twilight Dark Shaman
							5861,	-- Twilight Fire Guard
							5862,	-- Twilight Geomancer
							8419,	-- Twilight Idolater
						},
					}),
				},
			}),
			q(3442, {	-- The Flawless Flame
				sourceQuest = 3441,	-- Divine Retribution
				qg = 8479,	-- Kalaran Windblade
				coord = { 39.1, 39.0, SEARING_GORGE },
				timeline = { REMOVED_4_0_3 },
				lvl = 40,
				groups = {
					objective(1, {	-- 0/4 Heart of Flame
						provider = { "i", 10509 },	-- Heart of Flame
						crs = {
							5850,	-- Blazing Elemental
							5852,	-- Inferno Elemental
							5855,	-- Magma Elemental
							8281,	-- Scald
						},
					}),
					objective(2, {	-- 0/4 Golem Oil
						provider = { "i", 10511 },	-- Golem Oil
						crs = {
							5854,	-- Heavy War Golem
							5855,	-- Magma Elemental
							5853,	-- Tempered War Golem
						},
					}),
				},
			}),
			q(3181, {	-- The Horn of the Beast
				qs = 10000,	-- Margol's Horn (QS!)
				qi = 10005,	-- Margol's Gigantic Horn (PQI!)
				coord = { 73.0, 77.2, SEARING_GORGE },
				timeline = { REMOVED_4_0_3 },
				maps = { LOCH_MODAN },
				races = ALLIANCE_ONLY,
				cr = 5833,	-- Margol the Rager
				lvl = 40,
			}),
			q(4451, {	-- The Key to Freedom
				providers = {
					{ "i", 11818 },	-- Grimesilt Outhouse Key
					{ "o", 173265 },	-- Wooden Outhouse
				},
				coord = { 65.6, 62.5, SEARING_GORGE },
				timeline = { REMOVED_4_0_3 },
				lvl = 43,
			}),
			q(28035, {	-- The Mountain-Lord's Support
				sourceQuest = 28034,	-- Lunk's Adventure: Rendan's Weakness
				qg = 47393,	-- Mountain-Lord Rendan
				coord = { 39.4, 67.8, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				groups = {
					i(245333, {	-- Shadowforge Wooden Box (DECOR!)
						timeline = { ADDED_11_2_7 },
					}),
				},
			}),
			q(28032, {	-- The Mysteries of the Fire-Gizzard
				sourceQuest = 27986,	-- In the Hall of the Mountain-Lord
				qg = 47440,	-- Agnes Flimshale
				coord = { 38.8, 68.9, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				groups = {
					objective(1, {	-- 0/6 Fire-Gizzard
						provider = { "i", 62914 },	-- Fire-Gizzard
						cr = 9318,	-- Incendosaur
					}),
					i(63233),	-- Iron Summit Belt
					i(63232),	-- Incendosaur Gloves
					i(63231),	-- Lizard Skin Boots
					i(63230),	-- Fire-Gizzard Robes
				},
			}),
			q(27980, {	-- The Spiders Have to Go
				qg = 14634,	-- Lookout Captain Lolo Longstriker
				coord = { 37.7, 26.5, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				groups = {
					objective(1, {	-- 0/9 Lava Spider slain
						providers = {
							{ "n", 5857 },	-- Searing Lava Spider
							{ "n", 5858 },	-- Greater Lava Spider
						},
					}),
				},
			}),
			q(3453, {	-- The Torch of Retribution (1/2)
				sourceQuest = 3452,	-- The Flame's Casing
				qg = 8479,	-- Kalaran Windblade
				coord = { 39.1, 39.0, SEARING_GORGE },
				timeline = { REMOVED_4_0_3 },
				lvl = 40,
			}),
			q(3454, {	-- The Torch of Retribution (2/2)
				sourceQuest = 3453,	-- The Torch of Retribution (1/2)
				providers = {
					{ "n",   8479 },	-- Velarok Windblade
					{ "o", 149047 },	-- Torch of Retribution
					{ "i",  10515 },	-- Torch of Retribution
				},
				coord = { 39.1, 39.0, SEARING_GORGE },
				timeline = { REMOVED_4_0_3 },
				lvl = 40,
			}),
			q(3385, {	-- The Undermarket (1/2)
				sourceQuest = 3379,	-- Shadoweaver
				qg = 8439,	-- Nilith Lokrav
				coord = { 41.0, 75.0, SEARING_GORGE },
				timeline = { REMOVED_4_0_3 },
				requireSkill = TAILORING,
				lvl = 40,
				groups = {
					objective(1, {	-- 0/1 Trade Master Kovic slain
						provider = { "n", 8444 },	-- Trade Master Kovic <The Undermarket>
						coord = { 35.8, 52.6, SEARING_GORGE },
					}),
					objective(2, {	-- 0/1 Clunk slain
						provider = { "n", 8447 },	-- Clunk <The Undermarket>
						coord = { 35.8, 52.6, SEARING_GORGE },
					}),
					objective(3, {	-- 0/1 Trader's Satchel
						provider = { "i", 10467 },	-- Trader's Satchel
						coord = { 35.8, 52.6, SEARING_GORGE },
						cr = 8444,	-- Trade Master Kovic <The Undermarket>
					}),
					i(10479),	-- Kovic's Trading Satchel
					i(10462),	-- Shadowy Belt
				},
			}),
			q(3402, {	-- The Undermarket (2/2)
				sourceQuest = 3385,	-- The Undermarket (1/2)
				qg = 8439,	-- Nilith Lokrav
				coord = { 41.0, 75.0, SEARING_GORGE },
				timeline = { REMOVED_4_0_3 },
				requireSkill = TAILORING,
				lvl = 40,
				groups = {
					i(10463),	-- Pattern: Shadoweave Mask (RECIPE!)
				},
			}),
			q(28030, {	-- They Build a Better Bullet
				sourceQuest = 27986,	-- In the Hall of the Mountain-Lord
				qg = 47393,	-- Mountain-Lord Rendan
				coord = { 39.4, 67.8, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				groups = {
					objective(1, {	-- 0/200 Dark Iron Bullet
						providers = {
							{ "i",  62916 },	-- Dark Iron Bullet
							{ "o", 206659 },	-- Dark Iron Bullets
						},
						crs = {
							8338,	-- Dark Iron Marksman
							8566,	-- Dark Iron Lookout
						},
					}),
					i(63229),	-- K'Vlar Vest
					i(63228),	-- Rendan's Signet
					i(63227),	-- Dark Iron Gun
					i(156937, {	-- Dark Iron Blackjack
						timeline = { ADDED_7_3_5 },
					}),
					i(157009, {	-- Dark Iron Shank
						timeline = { ADDED_7_3_5 },
					}),
					i(157010, {	-- Dark Iron Maul
						timeline = { ADDED_7_3_5 },
					}),
				},
			}),
			q(27965, {	-- Thorium Point: The Seat of the Brotherhood
				sourceQuests = {
					27964,	-- Dig-Boss Dinwhisker
					27957,	-- Lunk No Kill
				},
				qg = 47266,	-- Jack Rockleg
				coord = { 68.5, 53.4, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
			}),
			q(3481, {	-- Trinkets...
				sourceQuest = 3463,	-- Set Them Ablaze!
				providers = {
					{ "o", 149502 },	-- Hoard of the Black Dragonflight
					{ "i",  10569 },	-- Hoard of the Black Dragonflight
				},
				coord = { 39.0, 38.9, SEARING_GORGE },
				timeline = { REMOVED_4_0_3 },
				lvl = 40,
				groups = {
					i(10575),	-- Black Dragonflight Molt
				},
			}),
			q(27982, {	-- Twilight Collars
				sourceQuests = {
					27976,	-- Curse These Fat Fingers
					27977,	-- Recon Essentials
				},
				qg = 14626,	-- Taskmaster Scrange
				coord = { 36.0, 28.4, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				groups = {
					objective(1, {	-- 0/20 Twilight Collar
						provider = { "i", 62822 },	-- Twilight Collar
						crs = {
							5860,	-- Twilight Dark Shaman
							5861,	-- Twilight Fire Guard
							5862,	-- Twilight Geomancer
							8419,	-- Twilight Idolater
							47309,	-- Minister Kiyuubi
							47310,	-- Minister Letherio
							47311,	-- Minister Finister
						},
					}),
				},
			}),
			q(28060, {	-- Twisted Twilight Ties
				sourceQuest = 28057,	-- Kill 'em With Sleep Deprivation
				qg = 14626,	-- Taskmaster Scrange
				coord = { 42.3, 34.5, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				groups = {
					objective(1, {	-- 0/1 Overseer Maltorius slain
						provider = { "n", 14621 },	-- Overseer Maltorius
						coord = { 41.2, 35.6, SEARING_GORGE },
					}),
					objective(2, {	-- 0/1 Twilight-Lord Arkkus slain
						provider = { "n", 47460 },	-- Twilight-Lord Arkkus
						coord = { 41.6, 35.6, SEARING_GORGE },
					}),
				},
			}),
			q(7701, {	-- WANTED: Overseer Maltorius
				provider = { "o", 179827 },	-- Wanted/Missing/Lost & Found
				coord = { 37.7, 26.5, SEARING_GORGE },
				timeline = { REMOVED_4_0_3 },
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Head of Overseer Maltorius
						provider = { "i", 18946 },	-- Head of Overseer Maltorius
						coord = { 41.8, 35.4, SEARING_GORGE },
						cr = 14621,	-- Overseer Maltorius
					}),
					i(19128),	-- Seared Mail Vest
					i(19127),	-- Charred Leather Tunic
				},
			}),
			warchiefscommand(q(28581, {	-- Warchief's Command: Searing Gorge!
				timeline = { ADDED_4_0_3 },
				maps = { SILVERMOON_CITY, UNDERCITY },	-- Only found in Silvermoon City & Undercity in Cataclysm.
				isBreadcrumb = true,
				-- #if BEFORE 7.3.5
				-- Cataclysm: Minimum is level 47. (TODO: Confirm this.)
				-- Cataclysm: Maximum is level 48. (TODO: Test max level)
				lvl = { 47, 48 },
				-- #endif
			})),
			q(28064, {	-- Welcome to the Brotherhood
				sourceQuest = 28062,	-- From Whence He Came
				qg = 14625,	-- Overseer Oilfist <The Thorium Brotherhood>
				coord = { 38.2, 27.0, SEARING_GORGE },
				timeline = { ADDED_4_0_3 },
				groups = {
					i(63244),	-- Pauldrons of the Thorium Brotherhood
					i(63243),	-- Hammer of the Thorium Brotherhood
					i(63242),	-- Amulet of the Thorium Brotherhood
					i(246409, {	-- Shadowforge Grinding Wheel (DECOR!)
						timeline = { ADDED_11_2_7 },
					}),
				},
			}),
			q(7722, {	-- What the Flux?
				qg = 14624,	-- Master Smith Burninate
				coord = { 38.8, 28.5, SEARING_GORGE },
				timeline = { REMOVED_4_0_3 },
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Secret Plans: Fiery Flux
						providers = {
							{ "i",  18922 },	-- Secret Plans: Fiery Flux
							{ "o", 179826 },	-- Secret Plans: Fiery Flux
						},
						coord = { 40.6, 35.7, SEARING_GORGE },
					}),
				},
			}),
		}),
		n(RARES, {
			n(50876, {	-- Avis
				timeline = { ADDED_5_1_0 },
				coord = { 71.6, 19.2, SEARING_GORGE },
			}),
			n(50948, {	-- Crystalback
				timeline = { ADDED_5_2_0 },
				coords = {
					{ 66.0, 47.2, SEARING_GORGE },
					{ 65.2, 45.0, SEARING_GORGE },
					{ 66.8, 43.8, SEARING_GORGE },
				},
			}),
			n(8279, {	-- Faulty War Golem
				coords = {
					-- #if AFTER CATA
					{ 58.0, 56.4, SEARING_GORGE },
					{ 62.2, 59.6, SEARING_GORGE },
					{ 63.0, 63.0, SEARING_GORGE },
					-- #else
					{ 34.0, 47.8, SEARING_GORGE },
					{ 33.2, 63.8, SEARING_GORGE },
					{ 44.2, 42.4, SEARING_GORGE },
					{ 48.6, 67.6, SEARING_GORGE },
					{ 60.0, 57.8, SEARING_GORGE },
					-- #endif
				},
			}),
			n(8282, {	-- Highlord Mastrogonde
				coords = {
					-- #if AFTER CATA
					{ 29.6, 26.0, SEARING_GORGE },
					-- #else
					{ 14.6, 39.4, SEARING_GORGE },
					{ 30.6, 26.8, SEARING_GORGE },
					-- #endif
				},
			}),
			n(50946, {	-- Hogzilla
				timeline = { ADDED_5_2_0 },
				coord = { 21.1, 79.5, SEARING_GORGE },
			}),
			n(8277, {	-- Rekk'tilac
				coords = {
					-- #if AFTER CATA
					{ 29.2, 67.8, SEARING_GORGE },
					{ 31.8, 73.2, SEARING_GORGE },
					-- #else
					{ 35.8, 25.8, SEARING_GORGE },
					{ 30.2, 72.0, SEARING_GORGE },
					{ 58.2, 24.6, SEARING_GORGE },
					{ 52.8, 71.2, SEARING_GORGE },
					{ 62.8, 71.6, SEARING_GORGE },
					{ 70.6, 75.6, SEARING_GORGE },
					-- #endif
				},
			}),
			n(51048, {	-- Rexxus
				timeline = { ADDED_5_2_0 },
				coords = {
					{ 42.8, 47.2, SEARING_GORGE },
					{ 40.4, 50.6, SEARING_GORGE },
					{ 39.4, 50.6, SEARING_GORGE },
				},
			}),
			n(8281, {	-- Scald
				coords = {
					-- #if AFTER CATA
					{ 41.0, 57.6, SEARING_GORGE },
					-- #else
					{ 37.0, 54.2, SEARING_GORGE },
					{ 49.6, 49.6, SEARING_GORGE },
					{ 51.6, 46.4, SEARING_GORGE },
					{ 54.8, 45.6, SEARING_GORGE },
					{ 57.2, 44.6, SEARING_GORGE },
					{ 59.4, 41.4, SEARING_GORGE },
					-- #endif
				},
			}),
			n(51002, {	-- Scorpoxx
				timeline = { ADDED_5_1_0 },
				coord = { 18.4, 38.8, SEARING_GORGE },
			}),
			n(8280, {	-- Shleipnarr
				coords = {
					-- #if AFTER CATA
					{ 57.4, 43.4, SEARING_GORGE },
					{ 56.6, 46.6, SEARING_GORGE },
					-- #else
					{ 66.0, 37.4, SEARING_GORGE },
					{ 67.0, 39.6, SEARING_GORGE },
					{ 63.6, 51.2, SEARING_GORGE },
					{ 58.4, 52.0, SEARING_GORGE },
					{ 55.6, 58.8, SEARING_GORGE },
					{ 50.6, 61.4, SEARING_GORGE },
					-- #endif
				},
			}),
			n(8283, {	-- Slave Master Blackheart
				coords = {
					-- #if AFTER CATA
					{ 38.0, 44.4, SEARING_GORGE },
					-- #else
					{ 41.8, 24.0, SEARING_GORGE },
					{ 46.6, 25.2, SEARING_GORGE },
					{ 41.6, 35.6, SEARING_GORGE },
					{ 45.6, 38.8, SEARING_GORGE },
					{ 41.6, 44.8, SEARING_GORGE },
					-- #endif
				},
			}),
			n(50846, {	-- Slavermaw
				timeline = { ADDED_5_2_0 },
				coord = { 58.7, 22.5, SEARING_GORGE },
			}),
			n(8278, {	-- Smoldar
				coords = {
					-- #if AFTER CATA
					{ 49.1, 37.4, SEARING_GORGE },
					-- #else
					{ 30.0, 50.8, SEARING_GORGE },
					{ 29.2, 60.8, SEARING_GORGE },
					-- #endif
				},
			}),
			n(51010, {	-- Snips
				timeline = { ADDED_5_1_0 },
				coord = { 35.0, 52.0, SEARING_GORGE },
			}),
		}),
		n(TREASURES, {
			o(207500, {	-- Dark Iron Treasure Chest
				timeline = { ADDED_4_0_3 },
				modelScale = 1.5,
				coords = {
					{ 73.6, 82.2, SEARING_GORGE },
					{ 63.6, 60.5, SEARING_GORGE },
					{ 49.0, 55.5, SEARING_GORGE },
					{ 49.4, 39.5, SEARING_GORGE },
					{ 44.0, 33.5, SEARING_GORGE },
					{ 37.9, 37.4, SEARING_GORGE },
					{ 40.4, 50.5, SEARING_GORGE },
					{ 38.9, 66.3, SEARING_GORGE },
					{ 36.9, 60.0, SEARING_GORGE },
					{ 33.2, 54.0, SEARING_GORGE },
					{ 17.8, 38.3, SEARING_GORGE },
					{ 14.5, 37.0, SEARING_GORGE },
				},
				groups = {
					i(1718),	-- Basilisk Hide Pants
					i(13109),	-- Blackflame Cape
					i(13043),	-- Blade of the Titans
					i(13102),	-- Cassandra's Grace
					i(13199),	-- Crushridge Bindings
					i(9434),	-- Elemental Raiment
					i(13125),	-- Elven Chain Boots
					i(13018),	-- Executioner's Cleaver
					i(9433),	-- Forgotten Wraps
					i(13100),	-- Furen's Boots
					i(13074),	-- Golem Shard Leggings
					i(13139),	-- Guttbuster
					i(13026),	-- Heaven's Light
					i(13128),	-- High Bergg Helm
					i(13064),	-- Jaina's Firestarter
					i(13082),	-- Mountainside Buckler
					i(4090),	-- Mug O' Hurt
					i(13068),	-- Obsidian Greaves
					i(13071),	-- Plated Fist of Hakoo
					i(1715),	-- Polished Jazeraint Armor
					i(13115),	-- Sheepshear Mantle
					i(754),	-- Shortsword of Vengeance
					i(13132),	-- Skeletal Shoulders
					i(13039),	-- Skull Splitting Crossbow
					i(13042),	-- Sword of the Magistrate
					i(1720),	-- Tanglewood Staff
					i(13138),	-- The Silencer
					i(13065),	-- Wand of Allistarj
					i(4091),	-- Widowmaker
					i(13112),	-- Winged Helm
					i(13051),	-- Witchfury
				},
			}),
		}),
		-- #if AFTER 7.1.5.23360
		n(TREASURES, {
			o(266289, {	-- Time Lost Chest
				description = KILL_SEARING_FLAMEWRAITHS_UNTIL_YOU_GET_LAVA_OIL_DESCRIPTION,
				coord = { 37.0, 48.9, SEARING_GORGE },
				timeline = { ADDED_7_1_5 },
				cost = { { "i", 142359, 1 } },	-- Lava Oil
				groups = {
					i(142358),	-- Plans: Blazing Rapier (RECIPE!)
				},
			}),
		}),
		-- #endif
		n(VENDORS, {
			n(14624, {	-- Master Smith Burninate <The Thorium Brotherhood>
				coord = { 38.8, 28.5, SEARING_GORGE },
				groups = {
					i(246409, {	-- Shadowforge Grinding Wheel (DECOR!)
						timeline = { ADDED_11_2_7 },
						cost = { { "g", 5600000 } },	-- 560g
					}),
					i(245333, {	-- Shadowforge Wooden Box (DECOR!)
						timeline = { ADDED_11_2_7 },
						cost = { { "g", 1200000 } },	-- 120g
					}),
				},
			}),
		}),
		n(ZONE_DROPS, {
			i(62916, {	-- Dark Iron Bullet
				description = IN_ADDITION_TO_BEING_LOOTED_THIS_ITEM_CAN_DESCRIPTION,
				timeline = { ADDED_4_0_3 },
				crs = {
					8338,	-- Dark Iron Marksman
					8566,	-- Dark Iron Lookout
				},
			}),
			i(18944, {	-- Incendosaur Scale
				cr = 9318,	-- Incendosaur
			}),
			i(11818, {	-- Grimesilt Outhouse Key
				timeline = { REMOVED_4_0_3 },
				crs = {
					15692,	-- Dark Iron Kidnapper
					8566,	-- Dark Iron Lookout
					8504,	-- Dark Iron Sentry
					5844,	-- Dark Iron Slaver
					5840,	-- Dark Iron Steamsmith
					5846,	-- Dark Iron Taskmaster
				},
			}),
			i(142359, {	-- Lava Oil
				coord = { 48.0, 42.3, SEARING_GORGE },
				timeline = { ADDED_7_1_5 },
				cr = 47463,	-- Searing Flamewraith
			}),
			i(14476, {	-- Pattern: Cindercloth Gloves (RECIPE!)
				coords = {
					{ 19.4, 36.6, SEARING_GORGE },
					{ 25.4, 25.4, SEARING_GORGE },
				},
				timeline = { ADDED_1_11_1, REMOVED_4_0_3, ADDED_8_2_0 },
				cr = 5861,	-- Twilight Fire Guard
				-- Started dropping again in 8.2. The new version (167887) is also available from Time-Lost Trader
			}),
			i(14471, {	-- Pattern: Cindercloth Vest (RECIPE!)
				coords = {
					{ 19.4, 36.6, SEARING_GORGE },
					{ 25.4, 25.4, SEARING_GORGE },
				},
				timeline = { ADDED_1_11_1, REMOVED_4_0_3, ADDED_8_2_0 },
				cr = 5861,	-- Twilight Fire Guard
				-- Started dropping again in 8.2. The new version (167886) is also available from Time-Lost Trader
			}),
			i(10463, {	-- Pattern: Shadoweave Mask (RECIPE!)
				description = REQUIRED_FOR_THE_LUCID_NIGHTMARE_MOUNT_DESCRIPTION,
				timeline = { ADDED_7_3_0 },
				cr = 5840,	-- Dark Iron Steamsmith
			}),
			applyclassicphase(PHASE_FIVE_RECIPES, i(21547, {	-- Recipe: Elixir of Greater Firepower (RECIPE!)
				coords = {
					{ 41.6, 42.2, SEARING_GORGE },
					{ 37.0, 42.8, SEARING_GORGE },
					{ 43.6, 27.6, SEARING_GORGE },
					{ 39.0, 50.8, SEARING_GORGE },
					{ 63.6, 59.0, SEARING_GORGE },
					{ 65.4, 65.6, SEARING_GORGE },
				},
				timeline = { ADDED_1_11_1, REMOVED_4_0_3, ADDED_10_1_7 },
				crs = {
					5844,	-- Dark Iron Slaver
					5846,	-- Dark Iron Taskmaster
					8637,	-- Dark Iron Watchman
				},
			})),
			i(2274, {	-- Sapper's Gloves
				coords = {
					{ 42.8, 51.6, SEARING_GORGE },
					{ 38.0, 49.8, SEARING_GORGE },
				},
				timeline = { ADDED_10_1_7 },
				cr = 5840,	-- Dark Iron Steamsmith
			}),
		}),
	},
});
