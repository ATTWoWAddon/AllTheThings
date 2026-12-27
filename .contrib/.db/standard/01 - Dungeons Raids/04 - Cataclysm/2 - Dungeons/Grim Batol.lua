-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

------ Encounter Constants ------
local UMBRISS = 131;
local THRONGUS = 132;
local DRAHGA = 133;
local ERUDAX = 134;

------ EncounterToCRS ------
local EncounterToCRS = {
	[UMBRISS] = { 39625 },	-- General Umbriss
	[THRONGUS] = { 40177 },	-- Forgemaster Throngus
	[DRAHGA] = { 40319 },	-- Drahga Shadowburner
	[ERUDAX] = { 40484 },	-- Erudax
};

------ Boss Functions ------
local InstanceHelper = CreateInstanceHelper(EncounterToCRS)
InstanceHelper.DungeonEncounterIDs = {
	[UMBRISS] = 1051,	-- General Umbriss
	[THRONGUS] = 1050,	-- Forgemaster Throngus
	[DRAHGA] = 1048,	-- Drahga Shadowburner
	[ERUDAX] = 1049,	-- Erudax
}
InstanceHelper.JournalEncounterIDs = {
	-- #if AFTER 11.0.0
	-- The original rows still exist with no parent. These entries belong to Grim Batol.
	[UMBRISS] = 2617,	-- General Umbriss
	[THRONGUS] = 2627,	-- Forgemaster Throngus
	[DRAHGA] = 2618,	-- Drahga Shadowburner
	[ERUDAX] = 2619,	-- Erudax, the Duke of Below
	-- #else
	[UMBRISS] = 131,	-- General Umbriss
	[THRONGUS] = 132,	-- Forgemaster Throngus
	[DRAHGA] = 133,	-- Drahga Shadowburner
	[ERUDAX] = 134,	-- Erudax, the Duke of Below
	-- #endif
}
local BossOnly, Difficulty =
InstanceHelper.BossOnly, InstanceHelper.Difficulty

root(ROOTS.Instances, expansion(EXPANSION.CATA, {
	applyclassicphase(CATA_PHASE_ONE, inst(71, {	-- Grim Batol
		gameMapID = 670,	-- Grim Batol
		journalInstanceID = 71,	-- Grim Batol
		lore = "Don't be fooled by Grim Batol's humble exterior; many of this mountain fortress's desecrated chambers are buried deep in the Twilight Highlands. Once the stronghold of the Wildhammer dwarves, and later seized by orcs as a prison for Alexstrasza, the city is now in the clutches of the Twilight's Hammer cult. Heroes brave enough to infiltrate the brooding depths of the stronghold must confront Deathwing's agents to thwart the mysterious evil within.",
		mapID = 293,
		coord = { 19.2, 54.2, TWILIGHT_HIGHLANDS },
		timeline = { ADDED_4_0_3 },
		groups = {
			n(QUESTS, {
				q(28854, {	-- Closing A Dark Chapter
					qg = 50387,	-- Baleflame
					groups = {
						objective(1, {	-- 0/1 Erudax slain
							provider = { "n", 40484 },	-- Erudax <The Duke of Below>
						}),
						i(66933),	-- Breastplate of the Witness
						i(66935),	-- Eradicator's Bracers
						i(66934),	-- Gloves of Baleflame
					},
				}),
				q(28853, {	-- Kill the Courier
					qg = 50385,	-- Farseer Tooranu
					groups = {
						objective(1, {	-- 0/1 Missive to Cho'gall
							provider = { "i", 66927 },	-- Missive to Cho'gall
							cr = 40319,	-- Drahga Shadowburner <Twilight's Hammer Courier>
						}),
						i(66936),	-- Helm of Secret Knowledge
						i(66937),	-- Sandals of the Courier
						i(66938),	-- Tooranu's Spaulders
					},
				}),
				q(28852, {	-- Soften them Up
					description = "Blizzard will occasionally mess with the way creatures scales with level, which can make this quest impossible to complete.",
					qg = 50390,	-- Velastrasza
				}),
				q(28803, {	-- Vengeance of the Wildhammer
					provider = { "o", 207411 },	-- Dwarven Bone Pile
					requireSkill = ARCHAEOLOGY,
					isRepeatable = true,
					groups = {
						objective(1, {	-- 0/1 Dwarf Rune Stone
							provider = { "i", 52843 },	-- Dwarf Rune Stone
						}),
					},
				}),
			}),
			n(ZONE_DROPS, {
				crs = {
					39415,	-- Ascended Flameseeker
					40272,	-- Ascended Rockbreaker
					40273,	-- Ascended Waterlasher
					39414,	-- Ascended Windwalker
					39854,	-- Azureborne Guardian
					40291,	-- Azureborne Seer
					39855,	-- Azureborne Seer
					39909,	-- Azureborne Warlord
					39381,	-- Crimsonborne Guardian
					39405,	-- Crimsonborne Seer
					40290,	-- Crimsonborne Seer
					39626,	-- Crimsonborne Warlord
					40166,	-- Enslaved Gronn Brute
					39392,	-- Faceless Corruptor
					41073,	-- Twilight Armsmaster
					40306,	-- Twilight Armsmaster
					40167,	-- Twilight Beguiler
					39890,	-- Twilight Earthshaper
					40448,	-- Twilight Enforcer
					39956,	-- Twilight Enforcer
					39870,	-- Twilight Firecatcher
					39962,	-- Twilight Stormbreaker
					40270,	-- Twilight Thundercaller
					40268,	-- Twilight War-Mage
					39873,	-- Twilight Wyrmcaller
				},
				groups = {
					i(56220),	-- Abandoned Dark Iron Ring
					i(56218),	-- Curse-Tainted Leggings
					i(56219),	-- Shroud of Dark Memories
				},
			}),
			Difficulty(DIFFICULTY.DUNGEON.NORMAL, { timeline = { REMOVED_7_3_5 } }).AddGroups({
				BossOnly(UMBRISS, {
					i(56113),	-- Cursed Skardyn Vest
					i(56116),	-- Modgud's Blade
					i(56115),	-- Skardyn's Grace
					i(56114),	-- Umbriss Band
					i(56112),	-- Wildhammer Riding Helm
				}),
				BossOnly(THRONGUS, {
					i(56118),	-- Belt of the Forgemaster
					i(56119),	-- Dark Iron Chain Boots
					i(56120),	-- Ring of Dun Algaz
					i(56121),	-- Throngus's Finger
					i(56122),	-- Wand of Untainted Power
				}),
				BossOnly(DRAHGA, {
					i(56126),	-- Azureborne Cloak
					i(56125),	-- Crimsonborne Bracers
					i(56124),	-- Earthshape Pauldrons
					i(56123),	-- Red Scale Boots
					i(56127),	-- Windwalker Blade
				}),
				BossOnly(ERUDAX, {
					-- #if BEFORE 7.3.5
					ach(4840),	-- Grim Batol
					-- #endif
					i(56135),	-- Bracers of Umbral Mending
					i(56129),	-- Circle of Bone
					i(56136),	-- Corrupted Egg Shell
					i(56133),	-- Crown of Enfeebled Bodies
					i(56138),	-- Gale of Shadows
					i(56130),	-- Mace of Transformed Bone
					i(56132),	-- Mark of Khardros
					i(56137),	-- Staff of Siphoned Essences
					i(56128),	-- Vest of Misshapen Hides
					i(56131),	-- Wild Hammer
				}),
			}),
			-- #if AFTER 7.3.5
			Difficulty(DIFFICULTY.DUNGEON.MULTI.NORMAL_HEROIC).AddGroups({
				BossOnly(UMBRISS, {
					i(56442),	-- Cursed Skardyn Vest
					i(157612, { timeline = { ADDED_7_3_5 } }),	-- Dragonkin Ward
					i(157596, { timeline = { ADDED_7_3_5 } }),	-- Glimmerthread Pantaloons
					i(56441),	-- Modgud's Blade
					i(56440),	-- Skardyn's Grace
					i(56444),	-- Umbriss Band
					i(56443),	-- Wildhammer Riding Helm
				}),
				BossOnly(THRONGUS, {
					i(56447),	-- Belt of the Forgemaster
					i(56448),	-- Dark Iron Chain Boots
					i(157613, { timeline = { ADDED_7_3_5 } }),	-- Geomancy Slicer
					i(56445),	-- Ring of Dun Algaz
					i(56449),	-- Throngus's Finger
					i(157597, { timeline = { ADDED_7_3_5 } }),	-- Troggstitched Drape
					i(56446),	-- Wand of Untainted Power
				}),
				BossOnly(DRAHGA, {
					i(56450),	-- Azureborne Cloak
					i(157598, { timeline = { ADDED_7_3_5 } }),	-- Courier's Dragonriding Spaulders
					i(56453),	-- Crimsonborne Bracers
					i(56452),	-- Earthshape Pauldrons
					i(157614, { timeline = { ADDED_7_3_5 } }),	-- Flame Invoker's Treads
					i(56451),	-- Red Scale Boots
					i(56454),	-- Windwalker Blade
				}),
				BossOnly(ERUDAX, {
					ach(4840),	-- Grim Batol
					i(56464),	-- Bracers of Umbral Mending
					i(56457),	-- Circle of Bone
					i(56463),	-- Corrupted Egg Shell
					i(56460),	-- Crown of Enfeebled Bodies
					i(157615, { timeline = { ADDED_7_3_5 } }),	-- Flamescale Chain Leggings
					i(56462),	-- Gale of Shadows
					i(56459),	-- Mace of Transformed Bone
					i(56458),	-- Mark of Khardros
					i(56461),	-- Staff of Siphoned Essences
					i(56455),	-- Vest of Misshapen Hides
					i(56456),	-- Wild Hammer
				}),
			}),
			Difficulty(DIFFICULTY.DUNGEON.HEROIC).AddGroups({
				BossOnly(UMBRISS, {
					ach(5297, { timeline = { REMOVED_11_1_0_SEASONSTART } }),	-- Umbrage for Umbriss
				}),
				BossOnly(ERUDAX, {
					ach(5298),	-- Don't Need to Break Eggs to Make an Omelet
					ach(5062),	-- Heroic: Grim Batol
					ach(5138),	-- Heroic: Grim Batol Guild Run
				}),
			}),
			-- #else
			Difficulty(DIFFICULTY.DUNGEON.HEROIC).AddGroups({
				BossOnly(UMBRISS, {
					ach(5297),	-- Umbrage for Umbriss
					i(56442),	-- Cursed Skardyn Vest
					i(56441),	-- Modgud's Blade
					i(56440),	-- Skardyn's Grace
					i(56444),	-- Umbriss Band
					i(56443),	-- Wildhammer Riding Helm
				}),
				BossOnly(THRONGUS, {
					i(56447),	-- Belt of the Forgemaster
					i(56448),	-- Dark Iron Chain Boots
					i(56445),	-- Ring of Dun Algaz
					i(56449),	-- Throngus's Finger
					i(56446),	-- Wand of Untainted Power
				}),
				BossOnly(DRAHGA, {
					i(56450),	-- Azureborne Cloak
					i(56453),	-- Crimsonborne Bracers
					i(56452),	-- Earthshape Pauldrons
					i(56451),	-- Red Scale Boots
					i(56454),	-- Windwalker Blade
				}),
				BossOnly(ERUDAX, {
					ach(5298),	-- Don't Need to Break Eggs to Make an Omelet
					ach(5062),	-- Heroic: Grim Batol
					ach(5138),	-- Heroic: Grim Batol Guild Run
					i(56464),	-- Bracers of Umbral Mending
					i(56457),	-- Circle of Bone
					i(56463),	-- Corrupted Egg Shell
					i(56460),	-- Crown of Enfeebled Bodies
					i(56462),	-- Gale of Shadows
					i(56459),	-- Mace of Transformed Bone
					i(56458),	-- Mark of Khardros
					i(56461),	-- Staff of Siphoned Essences
					i(56455),	-- Vest of Misshapen Hides
					i(56456),	-- Wild Hammer
				}),
			}),
			-- #endif
			-- #if ANYCLASSIC
			applyclassicphase(CATA_PHASE_RAGE_OF_THE_FIRELANDS, n(PROTOCOL_INFERNO, {
				OnInit = FUNCTION_TEMPLATES.OnInit.GenerateShouldExcludeFromTooltipForBuffs(470595),
				groups = {
					BossOnly(UMBRISS, {
						ach(41143),	-- Protocol Inferno: Grim Batol
					}),
				},
			})),
			-- #endif
			-- History: Grim Batol was rolled in as a m+ dungeon in TWW S1, and the Heroic difficulty did not return to it's pre-TWW state until September 2025.
		},
	})),
}));

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.WOD, {
	inst(71, {
		-- journalInstanceID = 71, gameMapID = 670,	-- Grim Batol (inherited from the main declaration)
		q(35404),	-- Grim Batol Reward Quest
		q(35405),	-- Grim Batol Reward Quest
	}),
}));
