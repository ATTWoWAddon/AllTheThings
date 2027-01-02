-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

local ADDED_WITH_RERELEASE = { ADDED_3_2_2 };
local REMOVED_WITH_RERELEASE = {
	ADDED_1_0_1,
	-- #if ANYCLASSIC
	REMOVED_10_0_0,	-- Blizzard added it back to Classic Wrath!
	-- #else
	REMOVED_3_2_2,
	-- #endif
};
local REMOVED_WITH_CATA = { ADDED_1_0_1, REMOVED_4_0_3 };

-- Helms were moved to Nefarian with 3.2.2
-- CRIEVE NOTE: In SOD, these are completely gone.
local BLOODFANG_HOOD = i(16908);	-- Bloodfang Hood
local DRAGONSTALKERS_HELM = i(16939);	-- Dragonstalker's Helm
local HALO_OF_TRANSCENDENCE = i(16921);	-- Halo of Transcendence
local HELM_OF_WRATH = i(16963);	-- Helm of Wrath
local HELMET_OF_TEN_STORMS = i(16947);	-- Helmet of Ten Storms
local JUDGMENT_CROWN = i(16955);	-- Judgment Crown
local NEMESIS_SKULLCAP = i(16929);	-- Nemesis Skullcap
local NETHERWIND_CROWN = i(16914);	-- Netherwind Crown
local STORMRAGE_COVER = i(16900);	-- Stormrage Cover

-- #if WRATH
-- #if ANYCLASSIC
local ONYXIAS_LAIR_FORTYMAN_ONUPDATE = FUNCTION_TEMPLATES.GenerateOnUpdateRemovedWithPhase(MOP_PHASE_LANDFALL, 100001);
-- #else
local ONYXIAS_LAIR_FORTYMAN_ONUPDATE = FUNCTION_TEMPLATES.GenerateOnUpdateRemovedWithPhase(MOP_PHASE_LANDFALL, 30202);
-- #endif
-- #endif
local ONYXIAS_LAIR_FORTYMAN_BUBBLE_DOWN_CONTENTS = {
	-- #if WRATH
	OnUpdate = ONYXIAS_LAIR_FORTYMAN_ONUPDATE,
	-- #endif
	timeline = REMOVED_WITH_RERELEASE,
};
local ONYXIAS_LAIR_FORTYMAN_BUBBLE_DOWN_FILTER = function(t)
	return not t.objectiveID;
end

root(ROOTS.Instances, expansion(EXPANSION.CLASSIC, {
	inst(760, {	-- Onyxia's Lair
		lore = "Onyxia is the daughter of the mighty dragon Deathwing, and sister of the scheming Nefarian, Lord of Blackrock Spire.\n\nIt is said that Onyxia delights in corrupting the mortal races by meddling in their political affairs. To this end it is believed that she takes on various humanoid forms and uses her charm and power to influence delicate matters between the different races. Some believe that Onyxia has even assumed an alias once used by her father - the title of the royal House Prestor. When not meddling in mortal concerns, Onyxia resides in a fiery cave below the Dragonmurk, a dismal swamp located within Dustwallow Marsh. There she is guarded by her kin, the remaining members of the insidious black dragonflight.",
		zoneTextAreaID = 2159,	-- Onyxia's Lair
		-- #if BEFORE 3.0.2
		sourceQuests = {
			6502,	-- Alliance Attunement Quest
			6602,	-- Horde Attunement Quest
		},
		attunement = { { "i", 16309 } },	-- Drakefire Amulet
		-- #endif
		mapID = ONYXIAS_LAIR,
		coord = { 52.3, 76.2, DUSTWALLOW_MARSH },
		-- #if NOT ANYCLASSIC
		-- TODO: Double check this in Retail.
		-- You can get into all three difficulties in Wrath Classic.
		sharedLockout = 1,
		-- #endif
		isRaid = true,
		lvl = lvlsquish(60, 60, 30),
		groups = {
			n(QUESTS, {
				applyclassicphase(WRATH_PHASE_THREE, q(24428, {	-- A Most Puzzling Circumstance (A)
					provider = { "i", 49644 },	-- Head of Onyxia (A)
					timeline = { ADDED_3_3_0 },
					maps = { STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					lvl = 80,
					groups = {
						i(49486),	-- Polished Dragonslayer's Signet
						i(49485),	-- Sparkling Onyxia Tooth Pendant
						i(49487),	-- Purified Onyxia Blood Talisman
					},
				})),
				applyclassicphase(WRATH_PHASE_THREE, q(24429, {	-- A Most Puzzling Circumstance (H)
					provider = { "i", 49643 },	-- Head of Onyxia (H)
					timeline = { ADDED_3_3_0 },
					maps = { ORGRIMMAR },
					races = HORDE_ONLY,
					lvl = 80,
					groups = {
						i(49486),	-- Polished Dragonslayer's Signet
						i(49485),	-- Sparkling Onyxia Tooth Pendant
						i(49487),	-- Purified Onyxia Blood Talisman
					},
				})),
				q(7635, {	-- A Proper String
					sourceQuest = 7633,	-- An Introduction
					qg = 14525,	-- Stoma the Ancient
					coord = { 47.0, 24.48, FELWOOD },
					-- #if AFTER WRATH
					maps = { BURNING_STEPPES },
					-- #endif
					timeline = REMOVED_WITH_CATA,
					classes = { HUNTER },
					lvl = lvlsquish(60, 60, 30),
					groups = {
						-- #if AFTER WRATH
						objective(1, {	-- 0/1 Mature Black Dragon Sinew
							provider = { "i", 18705 },	-- Mature Black Dragon Sinew
							crs = {
								7047,	-- Black Broodling
								7040,	-- Black Dragonspawn
								7044,	-- Black Drake
								7041,	-- Black Wyrmkin
								7049,	-- Flamescale Broodling
								7042,	-- Flamescale Dragonspawn
								7043,	-- Flamescale Wyrmkin
								8976,	-- Hematos
								10184,	-- Onyxia (Normal)
								36538,	-- Onyxia (Heroic)
								7048,	-- Scalding Broodling
								7045,	-- Scalding Drake
								7046,	-- Searscale Drake
							},
						}),
						-- #else
						objective(1, {	-- 0/1 Mature Black Dragon Sinew
							cost = {{ "i", 18705, 1 }},	-- Mature Black Dragon Sinew
						}),
						-- #endif
						i(18724),	-- Enchanted Black Dragon Sinew
					},
				}),
				q(7634, {	-- Ancient Sinew Wrapped Lamina
					sourceQuest = 7633,	-- An Introduction
					qg = 14526,	-- Hastat the Ancient
					coord = { 47.0, 24.48, FELWOOD },
					timeline = REMOVED_WITH_CATA,
					maps = { WINTERSPRING },
					classes = { HUNTER },
					lvl = lvlsquish(60, 60, 30),
					groups = {
						objective(1, {	-- 0/1 Mature Blue Dragon Sinew
							cost = {{ "i", 18704, 1 }},	-- Mature Blue Dragon Sinew
						}),
						i(18714),	-- Ancient Sinew Wrapped Lamina
					},
				}),
				q(7496, bubbleDownFiltered(ONYXIAS_LAIR_FORTYMAN_BUBBLE_DOWN_CONTENTS, ONYXIAS_LAIR_FORTYMAN_BUBBLE_DOWN_FILTER, {	-- Celebrating Good Times
					sourceQuest = 7495,	-- Victory for the Alliance
					qg = 1748,	-- Highlord Bolvar Fordragon
					coord = { 67.2, 85.1, STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					lvl = lvlsquish(60, 60, 30),
					groups = {
						i(18403),	-- Dragonslayer's Signet
						i(18404),	-- Onyxia Tooth Pendant
						i(18406),	-- Onyxia Blood Talisman
					},
				})),
				q(7491, bubbleDownFiltered(ONYXIAS_LAIR_FORTYMAN_BUBBLE_DOWN_CONTENTS, ONYXIAS_LAIR_FORTYMAN_BUBBLE_DOWN_FILTER, {	-- For All To See
					sourceQuest = 7490,	-- Victory for the Horde
					qg = 4949,	-- Thrall
					coord = { 32.0, 37.8, ORGRIMMAR },
					races = HORDE_ONLY,
					lvl = lvlsquish(60, 60, 30),
					groups = {
						i(18403),	-- Dragonslayer's Signet
						i(18404),	-- Onyxia Tooth Pendant
						i(18406),	-- Onyxia Blood Talisman
					},
				})),
				q(7507, {	-- Nostro's Compendium
					description = [[~L.YOU_GET_THIS_QUEST_BY_LOOTING_NOSTROS_COMPENDIUM_DESCRIPTION]],
					qs = 18401,	-- Nostro's Compendium of Dragon Slaying (QS!)
					timeline = { REMOVED_3_3_0 },
					maps = { DIRE_MAUL },
					classes = { WARRIOR, PALADIN },
					lvl = lvlsquish(60, 60, 30),
					groups = { i(18513) },	-- A Dull and Flat Elven Blade
				}),
				q(7636, {	-- Stave of the Ancients
					description = [[~L.YOU_MUST_DEFEAT_THE_DEMONS_LISTED_BELOW_BY_DESCRIPTION]],
					sourceQuest = 7633,	-- An Introduction
					qg = 14524,	-- Vartrus the Ancient
					qi = 18708,	-- Petrified Bark
					coord = { 47.0, 24.48, FELWOOD },
					timeline = REMOVED_WITH_CATA,
					maps = { UNGORO_CRATER, BURNING_STEPPES, SILITHUS, WINTERSPRING },
					classes = { HUNTER },
					lvl = lvlsquish(60, 60, 30),
					groups = {
						objective(1, {	-- 0/1 Simone's Head
							provider = { "i", 18952 },	-- Simone's Head
							description = [[~L.THERE_ARE_TWO_THINGS_THAT_CAN_MAKE_THIS_DESCRIPTION]],
							coord = { 34.5, 41.1, UNGORO_CRATER },
							crs = {
								14527,	-- Simone the Inconspicuous
								14533,	-- Simone the Seductress
							},
						}),
						objective(2, {	-- 0/1 Klinfran's Head
							provider = { "i", 18953 },	-- Klinfran's Head
							description = [[~L.USE_CONCUSSIVE_SHOT_SERPENT_STING_TO_KITE_HIM_DESCRIPTION]],
							coord = { 25.3, 65.9, BURNING_STEPPES },
							crs = {
								14529,	-- Franklin the Friendly
								14534,	-- Klinfran the Crazed
							},
						}),
						objective(3, {	-- 0/1 Solenor's Head
							provider = { "i", 18954 },	-- Solenor's Head
							description = [[~L.THIS_IS_THE_HARDEST_DEMON_STRENGTHS_HE_DOES_DESCRIPTION]],
							coord = { 24.7, 76.0, SILITHUS },
							crs = {
								14536,	-- Nelson the Nice
								14530,	-- Solenor the Slayer
							},
						}),
						objective(4, {	-- 0/1 Artorius's Head
							provider = { "i", 18955 },	-- Artorius's Head
							description = [[~L.KITE_HIM_USING_ASPECT_OF_THE_CHEETAH_KEEP_DESCRIPTION]],
							coord = { 60.3, 13.2, WINTERSPRING },
							crs = {
								14531,	-- Artorius the Amiable
								14535,	-- Artorius the Doombringer
							},
						}),
						i(18707, {	-- Ancient Rune Etched Stave
							cost = { { "i", 18724, 1 } },	-- Enchanted Black Dragon Sinew
							groups = {
								ach(11296, {	-- The Ancient Keeper
									timeline = { ADDED_7_0_3, REMOVED_7_0_3_LAUNCH },
									classes = { HUNTER },
								}),
								i(18713),	-- Rhok'delar, Longbow of the Ancient Keepers
							},
						}),
						i(18715, {	-- Lok'delar, Stave of the Ancient Keepers
							description = [[~L.GO_BACK_TO_FELWOOD_AFTER_HAVING_COMPLETED_ALL_DESCRIPTION]],
							sourceQuests = {
								7634,	-- Ancient Sinew Wrapped Lamina
								7635,	-- A Proper String
								7636,	-- Stave of the Ancients
							},
							classes = { HUNTER },
						}),
					},
				}),
				q(7508, {	-- The Forging of Quel'Serrar
					sourceQuest = 7507,	-- Nostro's Compendium
					qs = 18513,	-- A Dull and Flat Elven Blade
					timeline = { REMOVED_3_3_0 },
					maps = { DIRE_MAUL },
					cr = 14368,	-- Lorekeeper Lydros
					classes = { WARRIOR, PALADIN },
					lvl = lvlsquish(60, 60, 30),
				}),
				q(7509, {	-- The Forging of Quel'Serrar
					sourceQuest = 7508,	-- The Forging of Quel'Serrar
					qg = 14368,	-- Lorekeeper Lydros
					timeline = { REMOVED_3_3_0 },
					maps = { DIRE_MAUL },
					classes = { WARRIOR, PALADIN },
					lvl = lvlsquish(60, 60, 30),
					groups = {
						objective(1, {	-- 0/1 Treated Ancient Blade
							providers = {
								{ "i", 18492 },	-- Treated Ancient Blade
								{ "i", 18488 },	-- Heated Ancient Blade
							},
							description = [[~L.DROPS_FROM_ONYXIA_WHEN_YOU_USE_THE_HEATED_DESCRIPTION]],
							cr = 10184,	-- Onyxia
						}),
						{
							itemID = 18488,	-- Heated Ancient Blade
							provider = { "o", 179562 },	-- Ancient Heated Blade
							description = [[~L.ONCE_THE_BOSS_USES_HER_BREATH_ATTACK_ON_DESCRIPTION]],
							cost = { { "i", 18489, 1 } },	-- Unfired Ancient Blade
						},
						{
							itemID = 18489,	-- Unfired Ancient Blade
							description = [[~L.PLACE_THIS_IN_FRONT_OF_ONYXIAS_BREATH_ATTACK_DESCRIPTION]],
						},
						i(18348),	-- Quel'Serrar
					},
				}),
				q(7497, {	-- The Journey Has Just Begun (A)
					sourceQuests = {
						7496,	-- Celebrating Good Times
						-- #if AFTER WRATH
						24428,	-- A Most Puzzling Circumstance (A)
						-- #endif
					},
					qg = 14394,	-- Major Mattingly
					coord = { 67.0, 85.0, STORMWIND_CITY },
					requireSkill = LEATHERWORKING,
					learnedAt = 300,
					races = ALLIANCE_ONLY,
					lvl = lvlsquish(60, 60, 30),
					groups = {
						recipe(19093, {	-- Onyxia Scale Cloak
							timeline = ADDED_WITH_RERELEASE,
						}),
						i(15769, {	-- Pattern: Onyxia Scale Cloak (RECIPE!)
							timeline = REMOVED_WITH_RERELEASE,
						}),
					},
				}),
				q(7493, {	-- The Journey Has Just Begun (H)
					sourceQuests = {
						7491,	-- For All To See
						-- #if AFTER WRATH
						24429,	-- A Most Puzzling Circumstance (H)
						-- #endif
					},
					qg = 14392,	-- Overlord Runthak / Overlord Natoj
					coords = {
						-- #if BEFORE CATA
						{ 52.2, 75.8, ORGRIMMAR },
						-- #else
						{ 51.5, 83.0, ORGRIMMAR },
						-- #endif
					},
					requireSkill = LEATHERWORKING,
					learnedAt = 300,
					races = HORDE_ONLY,
					lvl = lvlsquish(60, 60, 30),
					groups = {
						recipe(19093, {	-- Onyxia Scale Cloak
							timeline = ADDED_WITH_RERELEASE,
						}),
						i(15769, {	-- Pattern: Onyxia Scale Cloak (RECIPE!)
							timeline = REMOVED_WITH_RERELEASE,
						}),
					},
				}),
				q(7495, bubbleDownFiltered(ONYXIAS_LAIR_FORTYMAN_BUBBLE_DOWN_CONTENTS, ONYXIAS_LAIR_FORTYMAN_BUBBLE_DOWN_FILTER, {	-- Victory for the Alliance
					qs = 18423,	-- Head of Onyxia (A) (QS!)
					maps = { STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					lvl = lvlsquish(60, 60, 30),
				})),
				q(7490, bubbleDownFiltered(ONYXIAS_LAIR_FORTYMAN_BUBBLE_DOWN_CONTENTS, ONYXIAS_LAIR_FORTYMAN_BUBBLE_DOWN_FILTER, {	-- Victory for the Horde
					qs = 18422,	-- Head of Onyxia (H) (QS!)
					maps = { ORGRIMMAR },
					races = HORDE_ONLY,
					lvl = lvlsquish(60, 60, 30),
				})),
			}),
			prof(SKINNING, {
				i(15410),	-- Scale of Onyxia
			}),
			-- #if AFTER WRATH
			applyclassicphase(WRATH_PHASE_THREE, d(DIFFICULTY.LEGACY_RAID.PLAYER10_NORMAL, {
				lvl = 80,
				groups = {
					e(1651, {	-- Onyxia
						creatureID = 10184,	-- Onyxia
						groups = {
							ach(4403),	-- Many Whelps! Handle It! (10 player)
							ach(4402),	-- More Dots! (10 player)
							ach(4396),	-- Onyxia's Lair (10 player)
							ach(4404),	-- She Deep Breaths More (10 player)
							i(49644, {	-- Head of Onyxia (A)
								races = ALLIANCE_ONLY,
							}),
							i(49643, {	-- Head of Onyxia (H)
								races = HORDE_ONLY,
							}),
							i(49636),	-- Onyxian Drake (MOUNT!)
							i(49295),	-- Enlarged Onyxia Hide Backpack (Bag)
							i(49294),	-- Ashen Sack of Gems (Misc)
							i(49299),	-- Keen Obsidian Edged Blade
							i(49302),	-- Reclaimed Shadowstrike
							i(49301),	-- Reclaimed Thunderstrike
							i(49437),	-- Rusted Gutgore Ripper
							i(49304),	-- Sharpened Fang of the Mystics
							i(49297),	-- Empowered Deathbringer
							i(49303),	-- Gleaming Quel'Serrar
							i(49298),	-- Glinting Azuresong Mageblade
							i(49296),	-- Singed Vis'kag the Bloodletter
							i(49305),	-- Snub-Nose Blastershot Launcher
							i(49308),	-- Antique Cornerstone Grimoire
							i(49322),	-- Bloodfang Mask (Rogue)
							i(49316),	-- Circlet of Transcendence (Priest)
							i(49331),	-- Coif of Ten Storms (Shaman)
							i(49317),	-- Coronet of Transcendence (Priest)
							i(49330),	-- Cowl of Ten Storms (Shaman)
							i(49319),	-- Dragonstalker's Helmet (Hunter)
							i(49320),	-- Faceguard of Wrath (Warrior)
							i(49333),	-- Frostforged Helmet (Death Knight)
							i(49332),	-- Frostforged Ringhelm (Death Knight)
							i(49329),	-- Gaze of Ten Storms (Shaman)
							i(49321),	-- Greathelm of Wrath (Warrior)
							i(49323),	-- Judgment Cover (Paladin)
							i(49325),	-- Judgment Helm (Paladin)
							i(49324),	-- Judgment Helmet (Paladin)
							i(49315),	-- Nemesis Skullcover (Warlock)
							i(49318),	-- Netherwind Hood (Mage)
							i(49327),	-- Stormrage Antlers (Druid)
							i(49328),	-- Stormrage Helm (Druid)
							i(49326),	-- Stormrage Hood (Druid)
							i(49306),	-- Eskhandar's Choker
							i(49307),	-- Fluttering Sapphiron Drape
							i(49309),	-- Runed Ring of Binding
							i(49463),	-- Purified Shard of the Flame
							i(49310),	-- Purified Shard of the Scale
						},
					}),
				},
			})),
			applyclassicphase(WRATH_PHASE_THREE, d(DIFFICULTY.LEGACY_RAID.PLAYER25_NORMAL, {
				lvl = 80,
				groups = {
					e(1651, {	-- Onyxia
						creatureID = 10184,	-- Onyxia
						groups = {
							ach(4406),	-- Many Whelps! Handle It! (25 player)
							ach(4405, {	-- More Dots! (25 player)
								i(244852, {timeline = { ADDED_11_2_7 }}),	-- Head of the Broodmother (DECOR!)
							}),
							ach(4397),	-- Onyxia's Lair (25 player)
							ach(4407),	-- She Deep Breaths More (25 player)
							i(49644, {	-- Head of Onyxia (A)
								races = ALLIANCE_ONLY,
							}),
							i(49643, {	-- Head of Onyxia (H)
								races = HORDE_ONLY,
							}),
							i(49636),	-- Onyxian Drake (MOUNT!)
							i(49295),	-- Enlarged Onyxia Hide Backpack (Bag)
							i(49294),	-- Ashen Sack of Gems (Misc)
							i(49496),	-- Reinforced Shadowstrike
							i(49497),	-- Reinforced Thunderstrike
							i(49498),	-- Sharpened Obsidian Edged Blade
							i(49495),	-- Burnished Quel'Serrar
							i(49494),	-- Honed Fang of the Mystics
							i(49499),	-- Polished Azuresong Mageblade
							i(49500),	-- Raging Deathbringer
							i(49465),	-- Tarnished Gutgore Ripper
							i(49501),	-- Tempered Vis'kag the Bloodletter
							i(49493),	-- Rifled Blastershot Launcher
							i(49490),	-- Antediluvian Cornerstone Grimoire
							i(49482),	-- Aurora of Transcendence (Priest)
							i(49477),	-- Bloodfang Hood (Rogue)
							i(49469),	-- Crown of Ten Storms (Shaman)
							i(49480),	-- Dragonstalker's Helm (Hunter)
							i(49467),	-- Frostforged Greathelm (Death Knight)
							i(49466),	-- Frostforged Helm (Death Knight)
							i(49483),	-- Halo of Transcendence (Priest)
							i(49468),	-- Helm of Ten Storms (Shaman)
							i(49479),	-- Helm of Wrath (Warrior)
							i(49470),	-- Helmet of Ten Storms (Shaman)
							i(49478),	-- Helmet of Wrath (Warrior)
							i(49476),	-- Judgment Crown (Paladin)
							i(49475),	-- Judgment Heaume (Paladin)
							i(49474),	-- Judgment Hood (Paladin)
							i(49484),	-- Nemesis Skullcap (Warlock)
							i(49481),	-- Netherwind Crown (Mage)
							i(49473),	-- Stormrage Cover (Druid)
							i(49471),	-- Stormrage Coverlet (Druid)
							i(49472),	-- Stormrage Crown (Druid)
							i(49492),	-- Eskhandar's Links
							i(49491),	-- Flowing Sapphiron Drape
							i(49489),	-- Signified Ring of Binding
							i(49464),	-- Shiny Shard of the Flame
							i(49488),	-- Shiny Shard of the Scale
						},
					}),
				},
			})),
			d(DIFFICULTY.LEGACY_RAID.PLAYER40, {
				sourceQuests = {
					6502,	-- Alliance Attunement Quest
					6602,	-- Horde Attunement Quest
				},
				ignoreBonus = true,
				-- #if AFTER CATA
				timeline = REMOVED_WITH_RERELEASE,
				-- #else
				OnUpdate = ONYXIAS_LAIR_FORTYMAN_ONUPDATE,
				-- #endif
				groups = {
			-- #endif
					n(10184, bubbleDownFiltered(ONYXIAS_LAIR_FORTYMAN_BUBBLE_DOWN_CONTENTS, ONYXIAS_LAIR_FORTYMAN_BUBBLE_DOWN_FILTER, {	-- Onyxia
						ach(684),	-- Onyxia's Lair (Level 60)
						i(18423, {	-- Head of Onyxia (A)
							races = ALLIANCE_ONLY,
						}),
						i(18422, {	-- Head of Onyxia (H)
							races = HORDE_ONLY,
						}),
						-- #if BEFORE WRATH
						i(18705, {	-- Mature Black Dragon Sinew
							timeline = { REMOVED_4_0_3 },
							classes = { HUNTER },
							lvl = 60,
						}),
						-- #endif
						i(17966),	-- Onyxia Hide Backpack (Bag)
						i(17068),	-- Deathbringer
						i(17075),	-- Vis'kag the Bloodletter
						i(17067),	-- Ancient Cornerstone Grimoire
						BLOODFANG_HOOD,
						DRAGONSTALKERS_HELM,
						HALO_OF_TRANSCENDENCE,
						HELM_OF_WRATH,
						HELMET_OF_TEN_STORMS,
						JUDGMENT_CROWN,
						NEMESIS_SKULLCAP,
						NETHERWIND_CROWN,
						STORMRAGE_COVER,
						i(18205),	-- Eskhandar's Collar
						i(17078),	-- Sapphiron Drape
						i(18813),	-- Ring of Binding
						i(17064),	-- Shard of the Scale
						applyclassicphase(PHASE_FIVE, i(21108, {	-- Draconic for Dummies [Chapter VI]
							timeline = { ADDED_1_9_0, REMOVED_4_0_3 },
						})),
					})),
			-- #if AFTER WRATH
				},
			}),
			-- #endif
		},
	}),
}));

-- Helms were moved to Nefarian with 3.2.2, remove the unobtainable flag.
for _,item in pairs({
	BLOODFANG_HOOD,
	DRAGONSTALKERS_HELM,
	HALO_OF_TRANSCENDENCE,
	HELM_OF_WRATH,
	HELMET_OF_TEN_STORMS,
	JUDGMENT_CROWN,
	NEMESIS_SKULLCAP,
	NETHERWIND_CROWN,
	STORMRAGE_COVER,
}) do
	for key,value in pairs(ONYXIAS_LAIR_FORTYMAN_BUBBLE_DOWN_CONTENTS) do
		item[key] = nil;
	end
end

-- #if ANYCLASSIC
root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.CLASSIC, {
	inst(760, {
		q(76175),	-- Triggered when swapping to the legacy instance by talking to Zoridormi
	}),
}));
-- #endif
