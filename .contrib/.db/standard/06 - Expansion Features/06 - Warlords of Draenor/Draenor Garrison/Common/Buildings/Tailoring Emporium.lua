-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local YOU_HAVE_TO_BUILD_LEVEL_TAILORING_EMPORIUM_AND_DESCRIPTION = createLocalizationString({
	readable = "You have to build Level 3 Tailoring Emporium and hire a tailor there in order to use th...",
	constant = "YOU_HAVE_TO_BUILD_LEVEL_TAILORING_EMPORIUM_AND_DESCRIPTION",
	export = true,
	text = {
		en = "You have to build Level 3 Tailoring Emporium and hire a tailor there in order to use these spells.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "你必须建造 3 级裁缝作坊并雇用一名裁缝，才能使用这些法术。",
		-- TODO: tw = "",
	},
});

root(ROOTS.ExpansionFeatures,
	expansion(EXPANSION.WOD, {
		n(GARRISONS, sharedData({maps = { LUNARFALL, FROSTWALL } },	{
			n(BUILDINGS, {
				garrisonBuilding(128, {	-- Enchanter's Study (rank 1: 94, rank 2: 127, rank 3: 128)
					n(QUESTS, {
						q(36262, {	-- Ameeka, Master Tailor
							sourceQuest = 36236,	-- The Cryptic Tome of Tailoring
							qg = 84776,	-- Aerun
							requireSkill = TAILORING,
							races = ALLIANCE_ONLY,
							qi = 115454,	-- Ameeka's Tome of Tailoring (PQI!)
						}),
						q(36643, {	-- Your First Tailoring Work Order
							qg = 77382,	-- Christopher Macdonald
							races = ALLIANCE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Tailoring Work Order Started
									provider = { "n", 86113 },	-- Tailoring Work Order
								}),
								objective(2, {	-- 0/1 Tailoring Work Order
									provider = { "i", 116841 },	-- Tailoring Work Order
								}),
							},
						}),
						q(37575, {	-- Your First Tailoring Work Order
							qg = 79864,	-- Warra the Weaver
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Tailoring Work Order Started
									provider = { "n", 86113 },	-- Tailoring Work Order
								}),
								objective(2, {	-- 0/1 Tailoring Work Order
									provider = { "i", 116841 },	-- Tailoring Work Order
								}),
							},
						}),
					}),
					n(VENDORS, {
						n(77382, {	-- Christopher Macdonald <Tailor>
							races = ALLIANCE_ONLY,
							sym = {{"sub", "common_vendor", 87049}},	-- Steven Cochrane <Tailoring Patterns>
						}),
						n(88283, {	-- Tailoring Follower (Alliance)
							description = YOU_HAVE_TO_BUILD_LEVEL_TAILORING_EMPORIUM_AND_DESCRIPTION,
							races = ALLIANCE_ONLY,
							groups = sharedData({u = UNLEARNABLE},{
								r(176314),	-- Fearsome Battle Standard [Alliance]
								r(176313),	-- Inspiring Battle Standard [Alliance]
							}),
						}),
						n(88285, {	-- Tailoring Follower (Horde)
							description = YOU_HAVE_TO_BUILD_LEVEL_TAILORING_EMPORIUM_AND_DESCRIPTION,
							races = HORDE_ONLY,
							groups = sharedData({u = UNLEARNABLE},{
								r(176316),	-- Fearsome Battle Standard [Horde]
								r(176315),	-- Inspiring Battle Standard [Horde]
							}),
						}),
						n(79864, {	-- Warra the Weaver <Tailor>
							races = HORDE_ONLY,
							sym = {{"sub", "common_vendor", 87543}},	-- Petir Starocean <Tailoring Patterns>
						}),
					}),
				}),
			}),
		})),
	})
);
