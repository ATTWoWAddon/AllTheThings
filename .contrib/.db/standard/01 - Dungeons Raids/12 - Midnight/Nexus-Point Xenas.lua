-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

------ Encounter Constants ------

-- Descriptions used by this file.
local IN_KASRETHS_WING_OF_THE_DUNGEON_ARE_CORESPARK_DESCRIPTION = createLocalizationString({
	readable = "In Kasreth's wing of the dungeon are 5 Corespark Conduits. As a group, stand on all 5 a...",
	constant = "IN_KASRETHS_WING_OF_THE_DUNGEON_ARE_CORESPARK_DESCRIPTION",
	export = true,
	text = {
		en = "In Kasreth's wing of the dungeon are 5 Corespark Conduits. As a group, stand on all 5 at the same time for a few seconds to spawn a cage holding Gortham. The conduits hurt.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在副本中卡斯雷斯的区域有5个芯火花导管。全队同时站在全部5个导管上几秒钟，就会生成一个关着高尔萨姆的笼子。导管会造成伤害。",
		-- TODO: tw = "",
	},
});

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
local BossOnly, Difficulty =
InstanceHelper.BossOnly, InstanceHelper.Difficulty

-- TODO: M+ tooltip
-- InstanceHelper.BossObjects = {
-- 	[MPLUS] = { 574409 },	-- Challenger's Cache
-- }

root(ROOTS.Instances, expansion(EXPANSION.MID, {
	inst(1316, {	-- Nexus-Point Xenas
		coord = { 64.4, 61.8, MAP.MIDNIGHT.VOIDSTORM },
		timeline = { ADDED_12_0_1_LAUNCH },
		maps = { 2556 },	-- Nexus-Point Xenas
		groups = {
			Difficulty(DIFFICULTY.DUNGEON.MULTI.NORMAL_PLUS).AddGroups({
				ach(61585, {	-- You Conduit!
					description = IN_KASRETHS_WING_OF_THE_DUNGEON_ARE_CORESPARK_DESCRIPTION,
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
