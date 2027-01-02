-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

------ Encounter Constants ------

-- Descriptions used by this file.
local YOU_MUST_HAVE_OBTAINED_THE_QUEST_THE_BLACK_DESCRIPTION = createLocalizationString({
	readable = "You must have obtained the quest \"The Black Morass\" in order to enter.",
	constant = "YOU_MUST_HAVE_OBTAINED_THE_QUEST_THE_BLACK_DESCRIPTION",
	export = true,
	text = {
		en = "You must have obtained the quest \"The Black Morass\" in order to enter.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "你必须获得“黑色沼泽”任务才能进入。",
		-- TODO: tw = "",
	},
});
local YOU_NEED_TO_HAVE_A_KEY_TO_THE_EF616_DESCRIPTION = createLocalizationString({
	readable = "You need to have a key to the instance and the quest \"The Black Morass\" in order to acc...",
	constant = "YOU_NEED_TO_HAVE_A_KEY_TO_THE_EF616_DESCRIPTION",
	export = true,
	text = {
		en = "You need to have a key to the instance and the quest \"The Black Morass\" in order to access this mode.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "你需要拥有该副本的钥匙以及“黑色沼泽”任务，才能进入此模式。",
		-- TODO: tw = "",
	},
});

local DEJA = 552;
local TEMPORUS = 553;
local AEONUS = 554;

------ EncounterToCRS ------
local EncounterToCRS = {
	[DEJA] = { 17879 },	-- Chrono Lord Deja
	[TEMPORUS] = { 17880 },	-- Temporus
	[AEONUS] = { 17881 },	-- Aeonus
};

------ Boss Functions ------
local InstanceHelper = CreateInstanceHelper(EncounterToCRS)
local BossOnly, Difficulty, CommonBossDrops =
InstanceHelper.BossOnly, InstanceHelper.Difficulty, InstanceHelper.CommonBossDrops

root(ROOTS.Instances, expansion(EXPANSION.TBC, applyclassicphase(TBC_PHASE_ONE, {
	inst(255, {	-- The Black Morass
		lore = "The Black Morass (also known as Opening of the Dark Portal) is one of the timeways accessible in the Caverns of Time. In this wing, a group of players must defend the last Guardian Medivh, in a swamp known as The Black Morass. The Guardian Medivh, possessed by Sargeras, attempts to open the Dark Portal to Draenor, while wave upon wave of dragonkin of the Infinite Dragonflight attempt to defeat Medivh in order to alter time and halt the invasion of Azeroth from Draenor.",
		-- #if BEFORE MOP
		zoneTextAreaID = 2366,	-- The Black Morass
		-- #endif
		mapID = CAVERNS_OF_TIME_BLACK_MORASS,
		coord = { 37.2, 83.3, CAVERNS_OF_TIME },
		-- #if BEFORE 4.2.0
		description = YOU_MUST_HAVE_OBTAINED_THE_QUEST_THE_BLACK_DESCRIPTION,
		attunement = { { "q", 10296 } },	-- The Black Morass
		-- #endif
		timeline = { ADDED_2_0_3 },
		lvl = lvlsquish(65, 65, 25),
		groups = {
			n(QUESTS, {
				q(10298, {	-- Hero of the Brood
					sourceQuest = 10297,	-- The Opening of the Dark Portal
					qg = 20201,	-- Sa'at
					timeline = { REMOVED_4_3_0 },
					lvl = lvlsquish(66, 66, 25),
					-- #if BEFORE 4.3.0.14732
					groups = {
						i(29323),	-- Andormu's Tear
						i(29320),	-- Band of the Guardian
						i(29322),	-- Keeper's Ring of Piety
						i(29321),	-- Time-Bending Gem
					},
					-- #endif
				}),
				q(9837, {	-- Return to Khadgar
					sourceQuest = 9836,	-- The Master's Touch
					qg = 15608,	-- Medivh
					coord = { 48.8, 71.8, CAVERNS_OF_TIME_BLACK_MORASS },
					timeline = { REMOVED_7_1_0 },
					maps = { SHATTRATH_CITY },
					lvl = lvlsquish(69, 69, 30),
					groups = { i(24490, { timeline = { ADDED_2_0_3, DELETED_4_2_0 } }) },	-- The Master's Key
				}),
				q(10296, {	-- The Black Morass
					-- #if BEFORE 4.3.0.14732
					sourceQuest = 10285,	-- Return to Andormu
					-- #endif
					qg = 20130,	-- Andormu
					coord = { 41.6, 38.5, CAVERNS_OF_TIME },
					lvl = lvlsquish(66, 66, 25),
				}),
				q(9836, {	-- The Master's Touch
					sourceQuest = 9832,	-- The Second and Third Fragments
					qg = 18166,	-- Khadgar <Sons of Lothar>
					coord = { 54.8, 44.3, SHATTRATH_CITY },
					timeline = { REMOVED_7_1_0 },
					lvl = lvlsquish(69, 69, 30),
					groups = {
						objective(1, {	-- 0/1 Master's Touch
							provider = { "i", 24489 },	-- Restored Apprentice's Key
						}),
					},
				}),
				q(10297, {	-- The Opening of the Dark Portal
					-- #if ANYCLASSIC
					sourceQuest = 10296,	-- The Black Morass
					-- #endif
					qg = 20201,	-- Sa'at
					lvl = lvlsquish(66, 66, 25),
					-- TODO Confirm if required in classic
					groups = {
						objective(1, {	-- The Dark Portal Opened
							provider = { "i", 24289 },	-- Chrono-beacon
						}),
						i(29323, { timeline = { ADDED_4_3_0 } }),	-- Andormu's Tear
						i(29320, { timeline = { ADDED_4_3_0 } }),	-- Band of the Guardian
						i(29322, { timeline = { ADDED_4_3_0 } }),	-- Keeper's Ring of Piety
						i(29321, { timeline = { ADDED_4_3_0 } }),	-- Time-Bending Gem
					},
				}),
			}),
			-- #if AFTER 7.3.5
			Difficulty(DIFFICULTY.DUNGEON.MULTI.NORMAL_HEROIC).AddGroups({
				n(ZONE_DROPS, {
					i(31753, {	-- Essence of Infinity
						crs = {
							21104,	-- Rift Keeper
							17839,	-- Rift Lord
						},
					}),
					i(25730, {	-- Pattern: Stylin' Jungle Hat (RECIPE!)
						crs = {
							21104,	-- Rift Keeper
							17839,	-- Rift Lord
						},
					}),
				}),
				BossOnly(DEJA, {
					i(27988),	-- Burnoose of Shifting Ages
					i(27977),	-- Legplates of the Bold
					i(27994),	-- Mantle of Three Terrors
					i(27993),	-- Mask of Inner Fire
					i(27987),	-- Melmorta's Twilight Longbow
					i(27873),	-- Moonglade Pants
					i(29675, { timeline = { REMOVED_5_0_4 } }),	-- Pattern: Arcane Armor Kit (RECIPE!)
					i(27996),	-- Ring of Spiritual Precision
					i(27995),	-- Sun-Gilded Shouldercaps
				}),
				BossOnly(TEMPORUS, {
					i(28033),	-- Epoch-Mender
					i(27509),	-- Handgrips of Assassination
					i(28034),	-- Hourglass of the Unraveller
					i(28185),	-- Khadgar's Kilt of Abjuration
					i(28186),	-- Laughing Skull Battle-Harness
					i(28184),	-- Millennium Blade
					i(29356),	-- Quantum Blade
					i(28187),	-- Star-Heart Lamp
				}),
				BossOnly(AEONUS, {
					ach(655),	-- Opening of the Dark Portal
					i(28188),	-- Bloodfire Greatstaff
					i(30531),	-- Breeches of the Occultist
					i(28206),	-- Cowl of the Guiltless
					i(29247),	-- Girdle of the Deathdealer
					i(29253),	-- Girdle of Valorous Deeds
					i(28192),	-- Helm of Desolation
					i(28189),	-- Latro's Shifting Sword
					i(27839),	-- Legplates of the Righteous
					i(28193),	-- Mana-Etched Crown
					i(28207),	-- Pauldrons of the Crimson Flight
					i(28194),	-- Primal Surge Bracers
					i(28190),	-- Scarab of the Infinite Cycle
				}),
			}),
			Difficulty(DIFFICULTY.DUNGEON.NORMAL).AddGroups({
			}),
			Difficulty(DIFFICULTY.DUNGEON.HEROIC, { lvl = lvlsquish(70, 70, 30) }).AddGroups({
				CommonBossDrops({
					i(30558),	-- Glimmering Fire Opal
					i(30556),	-- Glinting Fire Opal
					i(30555),	-- Glowing Tanzanite
				}),
				BossOnly(DEJA),
				BossOnly(TEMPORUS),
				BossOnly(AEONUS, {
					ach(676),	-- Heroic: Opening of the Dark Portal
					ach(5076, { timeline = { ADDED_4_0_3 } }),	-- Heroic: Opening of the Dark Portal Guild Run
					i(33858),	-- Aeonus' Hourglass
					applyclassicphase(TBC_PHASE_ONE, i(23572)),	-- Primal Nether
				}),
			}),
			-- #else
			Difficulty(DIFFICULTY.DUNGEON.MULTI.NORMAL_HEROIC).AddGroups({
				n(ZONE_DROPS, {
					i(31753, {	-- Essence of Infinity
						crs = {
							21104,	-- Rift Keeper
							17839,	-- Rift Lord
						},
					}),
					i(25730, {	-- Pattern: Stylin' Jungle Hat (RECIPE!)
						crs = {
							21104,	-- Rift Keeper
							17839,	-- Rift Lord
						},
					}),
				}),
				BossOnly(DEJA, {
					i(27988),	-- Burnoose of Shifting Ages
					i(27994),	-- Mantle of Three Terrors
					i(27993),	-- Mask of Inner Fire
					i(27987),	-- Melmorta's Twilight Longbow
					i(29675, { timeline = { REMOVED_5_0_4 } }),	-- Pattern: Arcane Armor Kit (RECIPE!)
					i(27996),	-- Ring of Spiritual Precision
					i(27995),	-- Sun-Gilded Shouldercaps
				}),
				BossOnly(TEMPORUS, {
					i(28033),	-- Epoch-Mender
					i(28034),	-- Hourglass of the Unraveller
					i(28185),	-- Khadgar's Kilt of Abjuration
					i(28186),	-- Laughing Skull Battle-Harness
					i(28184),	-- Millennium Blade
					i(28187),	-- Star-Heart Lamp
				}),
				BossOnly(AEONUS, {
					i(28188),	-- Bloodfire Greatstaff
					i(28206),	-- Cowl of the Guiltless
					i(27509),	-- Handgrips of Assassination
					i(28192),	-- Helm of Desolation
					i(28189),	-- Latro's Shifting Sword
					i(27977),	-- Legplates of the Bold
					i(27839),	-- Legplates of the Righteous
					i(28193),	-- Mana-Etched Crown
					i(27873),	-- Moonglade Pants
					i(28207),	-- Pauldrons of the Crimson Flight
					i(28194),	-- Primal Surge Bracers
					i(28190),	-- Scarab of the Infinite Cycle
				}),
			}),
			Difficulty(DIFFICULTY.DUNGEON.NORMAL).AddGroups({
				BossOnly(AEONUS, {
					ach(655),	-- Opening of the Dark Portal
				}),
			}),
			Difficulty(DIFFICULTY.DUNGEON.HEROIC, {
				-- #if BEFORE 4.2.0
				description = YOU_NEED_TO_HAVE_A_KEY_TO_THE_EF616_DESCRIPTION,
				attunement = {
					-- #if CLASSIC_ANNIVERSARY
					{ "i", 265849 },	-- Communal Key of Time
					-- #endif
					{ "i", 30635 },	-- Key of Time
					-- #if ANYCLASSIC
					{ "i", 185693 },	-- Key of Time (Phase 4)
					-- #endif
				},
				sourceQuest = 10296,	-- The Black Morass
				-- #endif
				lvl = lvlsquish(70, 70, 30),
			}).AddGroups({
				CommonBossDrops({
					-- #if BEFORE CATA
					applyclassicphase(TBC_PHASE_FOUR, BADGE_OF_JUSTICE(1)),
					-- #endif
					i(30558),	-- Glimmering Fire Opal
					i(30556),	-- Glinting Fire Opal
					i(30555),	-- Glowing Tanzanite
				}),
				BossOnly(DEJA),
				BossOnly(TEMPORUS),
				BossOnly(AEONUS, {
					ach(676),	-- Heroic: Opening of the Dark Portal
					ach(5076, { timeline = { ADDED_4_0_3 } }),	-- Heroic: Opening of the Dark Portal Guild Run
					i(33858),	-- Aeonus' Hourglass
					i(30531),	-- Breeches of the Occultist
					i(29247),	-- Girdle of the Deathdealer
					i(29253),	-- Girdle of Valorous Deeds
					applyclassicphase(TBC_PHASE_ONE, i(23572)),	-- Primal Nether
					i(29356),	-- Quantum Blade
				}),
			}),
			-- #endif
		},
	}),
})));

root(ROOTS.HiddenQuestTriggers, {
	expansion(EXPANSION.TBC, {
		inst(255, {
			q(10737),	-- The Master's Touch Quest Completion Credit?
		}),
	}),
	expansion(EXPANSION.WOD, {
		inst(255, {
			q(35521),	-- The Black Morass Reward Quest - Normal completion
			q(35522),	-- The Black Morass Reward Quest - Heroic completion
		}),
	}),
});
