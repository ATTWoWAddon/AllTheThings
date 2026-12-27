-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

------ Encounter Constants ------
local KASRETH = 2813;
local NYSARRA = 2814;
local LOTHRAXION = 2815;

------ EncounterToCRS ------
local EncounterToCRS = {
	[KASRETH] = { 241539 },	-- Kasreth <Chief Corewright>
	[NYSARRA] = { 254227 },	-- Corewarden Nysarra
	[LOTHRAXION] = { 241546 },	-- Lothraxion <High Commander>
};

------ Boss Functions ------
local InstanceHelper = CreateInstanceHelper(EncounterToCRS)
InstanceHelper.DungeonEncounterIDs = {
	[KASRETH] = 3328,	-- Chief Corewright Kasreth
	[NYSARRA] = 3332,	-- Corewarden Nysarra
	[LOTHRAXION] = 3333,	-- Lothraxion
}
InstanceHelper.JournalEncounterIDs = {
	[KASRETH] = 2813,	-- Chief Corewright Kasreth
	[NYSARRA] = 2814,	-- Corewarden Nysarra
	[LOTHRAXION] = 2815,	-- Lothraxion
}
local BossOnly, Difficulty =
InstanceHelper.BossOnly, InstanceHelper.Difficulty

-- TODO: M+ tooltip
-- InstanceHelper.BossObjects = {
-- 	[MPLUS] = { 574409 },	-- Challenger's Cache
-- }

root(ROOTS.Instances, expansion(EXPANSION.MID, {
	inst(1316, {	-- Nexus-Point Xenas
		gameMapID = 2915,	-- Nexus-Point Xenas
		journalInstanceID = 1316,	-- Nexus-Point Xenas
		coord = { 64.4, 61.8, MAP.MIDNIGHT.VOIDSTORM },
		timeline = { ADDED_12_0_1_LAUNCH },
		maps = { 2556 },	-- Nexus-Point Xenas
		groups = {
			Difficulty(DIFFICULTY.DUNGEON.MULTI.NORMAL_PLUS).AddGroups({
				ach(61585, {	-- You Conduit!
					description = "In Kasreth's wing of the dungeon are 5 Corespark Conduits. As a group, stand on all 5 at the same time for a few seconds to spawn a cage holding Gortham. The conduits hurt.",
					groups = {
						o(619736, {	-- Netherstorm Structural Cage
							i(262774),	-- Gortham (PET!)
						}),
					},
				}),
				BossOnly(KASRETH, {
					i(251201),	-- Corespark Multitool
					i(251202),	-- Reflux Reflector
					i(251206),	-- Fluxweave Cloak
					i(251203),	-- Kasreth's Bindings
					i(251204),	-- Corewright's Zappers
					i(251205),	-- Leyline Leggings
				}),
				BossOnly(NYSARRA, {
					i(251209),	-- Corewarden Cuffs
					i(251207),	-- Dreadflail Bludgeon
					i(251210),	-- Eclipse Espadrilles
					i(251208),	-- Lightscarred Cuisses
					i(251213),	-- Nysarra's Mantle
					i(251093),	-- Omission of Light
					i(250253),	-- Whisper of the Duskwraith
				}),
				BossOnly(LOTHRAXION, {
					ach(61640),	-- Nexus-Point Xenas
					i(256716),	-- Design: Prismatic Focusing Iris (RECIPE!)
					i(264338),	-- Domanaar Control Console (DECOR!)
					i(251211),	-- Fractured Fingerguards
					i(251215),	-- Greaves of the Divine Guile
					i(251216),	-- Maledict Vest
					i(250241),	-- Mark of Light
					i(251217),	-- Occlusion of Void
					i(251212),	-- Radiant Slicer
					i(251157),	-- Searing Spaulders
				}),
			}),
			Difficulty(DIFFICULTY.DUNGEON.MULTI.HEROIC_PLUS, {
				timeline = { ADDED_12_0_1_LAUNCH, REMOVED_12_1_0, ADDED_12_2_0 },
				groups = {
					BossOnly(LOTHRAXION, {
						ach(61646),	-- Heroic: Nexus-Point Xenas
					}),
				},
			}),
			Difficulty(DIFFICULTY.DUNGEON.MYTHIC, {
				timeline = { ADDED_12_0_1_LAUNCH, REMOVED_12_1_0, ADDED_12_2_0 },
				groups = {
					BossOnly(LOTHRAXION, {
						ach(61647),	-- Mythic: Nexus-Point Xenas
						ach(61618),	-- Mythic: Nexus-Point Xenas Guild Run
					}),
				},
			}),
		},
	}),
}));
