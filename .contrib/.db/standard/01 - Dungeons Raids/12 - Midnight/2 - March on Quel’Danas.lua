-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

------ Encounter Constants ------
local BELOREN = 2739;
local LURA = 2740;

------ EncounterToCRS ------
local EncounterToCRS = {
	[BELOREN] = { 249637 },	-- Belo'ren <Child of Al'ar>
	[LURA] = { 214650 },	-- L'ura
};

------ EncounterToLoot ------
local EncounterToLoot = {
	[BELOREN] = {
		i(249283),	-- Belo'melorn, the Shattered Talon
		i(249284),	-- Belo'ren's Swift Talon
		i(249377),	-- Darkstrider Treads
		i(249328),	-- Echoing Void Mantle
		i(249307),	-- Emberborn Grasps
		i(249324),	-- Eternal Flame Scaleguards
		i(249322),	-- Radiant Clutchtender's Jerkin
		i(249806),	-- Radiant Plume
		i(249919),	-- Sin'dorei Band of Hope
		i(249921),	-- Thalassian Dawnguard
		i(249807),	-- The Eternal Egg
		i(260235),	-- Umbral Plume
		i(249376),	-- Whisper-Inscribed Sash
	};
	[LURA] = {
		i(249296),	-- Alah'endal, the Dawnsong
		i(250247),	-- Amulet of the Abyssal Hymn
		i(249286),	-- Brazier of the Dissonant Dirge
		i(249915),	-- Extinction Guards
		i(249920),	-- Eye of Midnight
		i(249811),	-- Light of the Cosmic Crescendo
		i(249913),	-- Mask of Darkest Intent
		i(249914),	-- Oblivion Guise
		i(249912),	-- Robes of Endless Oblivion
		i(249810),	-- Shadow of the Empyrean Requiem
	};
};

------ Zone Drops ----------
local ZoneDropLoot = {
};

------ Boss Functions ------
local InstanceHelper = CreateInstanceHelper(EncounterToCRS, EncounterToLoot, ZoneDropLoot)
InstanceHelper.DungeonEncounterIDs = {
	[BELOREN] = 3182,	-- Belo'ren, Child of Al'ar
	[LURA] = 3183,	-- Midnight Falls
}
InstanceHelper.JournalEncounterIDs = {
	[BELOREN] = 2739,	-- Belo'ren, Child of Al'ar
	[LURA] = 2740,	-- Midnight Falls
}
local Boss, BossOnly, Difficulty, CommonBossDrops, ZoneDrops =
InstanceHelper.Boss, InstanceHelper.BossOnly, InstanceHelper.Difficulty, InstanceHelper.CommonBossDrops, InstanceHelper.ZoneDrops

InstanceHelper.UpgradeMapping = {
	-- #IF AFTER 12.1
	[DIFFICULTY.RAID.LFR] = 0,
	[DIFFICULTY.RAID.NORMAL] = 0,
	[DIFFICULTY.RAID.HEROIC] = 0,
	-- #ELSE
	[DIFFICULTY.RAID.LFR] = 3,
	[DIFFICULTY.RAID.NORMAL] = 5,
	[DIFFICULTY.RAID.HEROIC] = 6,
	-- #ENDIF
}

root(ROOTS.Instances, expansion(EXPANSION.MID, {
	inst(1308, {	-- March on Quel'Danas
		gameMapID = 2913,	-- March on Quel'Danas
		journalInstanceID = 1308,	-- March on Quel'Danas
		coord = { 52.6, 86.0, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
		timeline = { ADDED_12_0_1_SEASONSTART },
		maps = {
			2533,	-- March on Quel'Danas
			2534,	-- The Darkwell
		},
		isRaid = true,
		groups = {
			n(ACHIEVEMENTS, {
				-- Myrhial Check Automation
				ach(61367, {	-- March on Quel'Danas
					crit(109381, {	-- Belo'ren, Child of Al'ar
						_encounter = { BELOREN, DIFFICULTY.RAID.MULTI.ALL },
					}),
					crit(109382, {	-- Midnight Falls
						_encounter = { LURA, DIFFICULTY.RAID.MULTI.ALL },
					}),
				}),
				ach(61369, {	-- Heroic: March on Quel'Danas
					crit(109094, {	-- Belo'ren, Child of Al'ar
						_encounter = { BELOREN, DIFFICULTY.RAID.MULTI.HEROIC_PLUS },
					}),
					crit(109098, {	-- Midnight Falls
						_encounter = { LURA, DIFFICULTY.RAID.MULTI.HEROIC_PLUS },
					}),
				}),
				ach(61371),	-- Mythic: March on Quel'Danas (automated)
				-- Multiple Raids this tier... Duplicate Glory and Tier Set Achievements?
				ach(62352),	-- Nothing to See Here
				ach(61843),	-- Quel'Dressed
				ach(61609),	-- March on Quel'Danas Guild Run
				ach(61610),	-- Heroic: March on Quel'Danas Guild Run
			}),
			Difficulty(DIFFICULTY.RAID.MULTI.ALL).AddGroups({
				n(QUESTS, {
					q(93924, {	-- An Unrelenting March
						qg = 260421,	-- Hurried Courier
					}),
				}),
				n(REWARDS, sharedDataSelf({timeline = { ADDED_12_0_5, REMOVED_12_1_0 }}, {
					i(268650, {	-- Ascendant Voidshard
						i(268552),	-- Ascendant Voidcore
					}),
				})),
				BossOnly(BELOREN, {
					i(256715),	-- Design: Thalassian Phoenix Torque (RECIPE!)
					i(264187),	-- Blessed Phoenix Egg (DECOR!)
					i(268458, {timeline = { ADDED_12_0_5, REMOVED_12_1_0 }}),	-- Nebulous Voidcache: Belo'ren, Child of Al'ar
				}),
				BossOnly(LURA, {
					i(264492),	-- Chaotic Void Maw (DECOR!)
					i(260408),	-- Lightless Lament
					i(267646, {timeline = { REMOVED_12_1_0 }}),	-- March on Quel'Danas Vanquisher's Argent Trophy (DECOR!)
					i(262658, {timeline = { ADDED_12_0_5, REMOVED_12_1_0 }}),	-- Nebulous Voidcache: Midnight Falls
				}),
			}),
			Difficulty(DIFFICULTY.RAID.LFR).AddGroupsWithUpgrades({
				--ZoneDrops({}),
				CommonBossDrops({
					currency(VETERAN_DAWNCREST, {
						timeline = { REMOVED_12_1_0 },
					}),
				}),
				header(HEADERS.LFGDungeon, 3155, {	-- March on Quel'Danas
					Boss(BELOREN),
					Boss(LURA, {
						i(249367, {	-- Chiming Void Curio
							sym = {
								{"sub", "instance_tier",1307,DIFFICULTY.RAID.LFR},
								{"sub", "instance_tier",1314,DIFFICULTY.RAID.LFR},
							},
							up = IGNORED_VALUE,
						}),
					}),
				}),
			}),
			Difficulty(DIFFICULTY.RAID.MULTI.NORMAL_PLUS).AddGroups({
				BossOnly(BELOREN, {
					ach(61381, {	-- Eggsistential Crisis
						providers = { "n", 255969 },	-- Sunwell Egg
					}),
				}),
				BossOnly(LURA, {
					ach(62406, {	-- All the Things She Said
						providers = { "n", 261683 },	-- Void Torch
					}),
				}),
			}),
			Difficulty(DIFFICULTY.RAID.NORMAL).AddGroupsWithUpgrades({
				CommonBossDrops({
					currency(CHAMPION_DAWNCREST, {
						timeline = { REMOVED_12_1_0 },
					}),
				}),
				--ZoneDrops({}),
				Boss(BELOREN),
				Boss(LURA, {
					i(249367, {	-- Chiming Void Curio
						sym = {
							{"sub", "instance_tier",1307,DIFFICULTY.RAID.NORMAL},
							{"sub", "instance_tier",1314,DIFFICULTY.RAID.NORMAL},
						},
						up = IGNORED_VALUE,
					}),
				}),
			}),
			Difficulty(DIFFICULTY.RAID.MULTI.HEROIC_PLUS).AddGroups({
				BossOnly(BELOREN),
				BossOnly(LURA, {
					ach(61626, { timeline = { REMOVED_12_1_0 } }),	-- Ahead of the Curve: Midnight Falls
					i(265949, {timeline = { REMOVED_12_1_0 }}),	-- March on Quel'Danas Vanquisher's Aureate Trophy (DECOR!)
				}),
			}),
			Difficulty(DIFFICULTY.RAID.HEROIC).AddGroupsWithUpgrades({
				CommonBossDrops({
					currency(HERO_DAWNCREST, {
						timeline = { REMOVED_12_1_0 },
					}),
				}),
				--ZoneDrops({}),
				Boss(BELOREN),
				Boss(LURA, {
					i(249367, {	-- Chiming Void Curio
						sym = {
							{"sub", "instance_tier",1307,DIFFICULTY.RAID.HEROIC},
							{"sub", "instance_tier",1314,DIFFICULTY.RAID.HEROIC},
						},
						up = IGNORED_VALUE,
					}),
				}),
			}),
			Difficulty(DIFFICULTY.RAID.MYTHIC).AddGroups({
				CommonBossDrops({
					currency(MYTH_DAWNCREST, {
						timeline = { REMOVED_12_1_0 },
					}),
				}),
				--ZoneDrops({}),
				Boss(BELOREN, {
					ach(61378),	-- Mythic: Belo'ren, Child of Al'ar
				}),
				Boss(LURA, {
					ach(61379, {	-- Mythic: Midnight Falls
						title(678),	-- Dawnbringer <Name>
					}),
					ach(61627, {timeline = { REMOVED_12_1_0 }}),	-- Cutting Edge: Midnight Falls
					ach(61623, applyDataSelf({timeline = { ADDED_12_0_1_SEASONSTART, REMOVED_12_1_0 } }, {	-- Hall of Fame: Midnight Falls
						title(677),	-- <Name>, Famed Slayer of the Dark Naaru
					})),
					ach(61611),	-- Mythic: Midnight Falls Guild Run
					i(246590),	-- Ashes of Belo'ren (MOUNT!)
					i(266885, {timeline = { REMOVED_12_1_0 }}),	-- March on Quel'Danas Vanquisher's Gleaming Trophy (DECOR!)
					i(249367, {	-- Chiming Void Curio
						sym = {
							{"sub", "instance_tier",1307,DIFFICULTY.RAID.MYTHIC},
							{"sub", "instance_tier",1314,DIFFICULTY.RAID.MYTHIC},
						},
						up = IGNORED_VALUE,
					}),
				}),
			}),
		},
	}),
}));
--]]


root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.MID, {
	inst(1308, {	-- March on Quel'Danas
		-- journalInstanceID = 1308, gameMapID = 2913,	-- March on Quel'Danas (inherited from the main declaration)
		timeline = { ADDED_12_0_1_SEASONSTART },
		groups = {
			q(95538),	-- First kill of Midnight Falls Normal
			q(95539),	-- First kill of Midnight Falls Heroic
			q(95540),	-- First kill of Midnight Falls Mythic
		},
	}),
	-- journalInstanceID = 1308, gameMapID = 2913,	-- March on Quel'Danas (inherited by the instance)
	inst(1308, bubbleDown({	-- March on Quel'Danas
		isWeekly = true,
	},{
		timeline = { ADDED_12_0_1_SEASONSTART },
		groups = {
			-- LFR
			q(94560, name(HEADERS.NPC, 250802)),	-- Voidbreaker Throggar
			q(94564, name(HEADERS.NPC, 250803)),	-- Gladius Morinas
			-- Normal
			q(94561, name(HEADERS.NPC, 250802)),	-- Voidbreaker Throggar
			q(94565, name(HEADERS.NPC, 250803)),	-- Gladius Morinas
			-- Heroic
			q(94563, name(HEADERS.NPC, 250802)),	-- Voidbreaker Throggar
			q(94567, name(HEADERS.NPC, 250803)),	-- Gladius Morinas
			-- Mythic
			q(94562, name(HEADERS.NPC, 250802)),	-- Voidbreaker Throggar
			q(94566, name(HEADERS.NPC, 250803)),	-- Gladius Morinas
		},
	})),
}));
