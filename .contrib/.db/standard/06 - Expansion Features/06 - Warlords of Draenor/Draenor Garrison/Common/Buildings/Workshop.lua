-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local REQUIRES_GNOMISH_GEARWORKS_RANK_DESCRIPTION = createLocalizationString({
	readable = "Requires Gnomish Gearworks Rank 3.",
	constant = "REQUIRES_GNOMISH_GEARWORKS_RANK_DESCRIPTION",
	export = true,
	text = {
		en = "Requires Gnomish Gearworks Rank 3.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要 3 级侏儒齿轮工坊。",
		-- TODO: tw = "",
	},
});
local REQUIRES_GOBLIN_WORKSHOP_RANK_DESCRIPTION = createLocalizationString({
	readable = "Requires Goblin Workshop Rank 3.",
	constant = "REQUIRES_GOBLIN_WORKSHOP_RANK_DESCRIPTION",
	export = true,
	text = {
		en = "Requires Goblin Workshop Rank 3.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要 3 级地精工坊。",
		-- TODO: tw = "",
	},
});

root(ROOTS.ExpansionFeatures,
	expansion(EXPANSION.WOD, {
		n(GARRISONS, sharedData({maps = { LUNARFALL, FROSTWALL } },	{
			n(BUILDINGS, {
				garrisonBuilding(164, {	-- Goblin Workshop (rank 1: 162, rank 2: 163, rank 3: 164)
					n(ACHIEVEMENTS, {
						ach(9527, {		-- Terrific Technology
							description = [[~L.UNLOCKS_THE_ABILITY_TO_PURCHASE_THE_BLUEPRINT_FROM_DESCRIPTION]],
							groups = {
								a(i(111985)),	-- Gnomish Gearworks, Level 3 [Blueprints]
								h(i(116201)),	-- Goblin Workshop, Level 3 [Blueprints]
								crit(26627),	-- Robo-Rooster
								crit(26628),	-- Sticky Grenade
								crit(26629),	-- Pneumatic Power Gauntlet
								crit(26637),	-- Prototype Mekgineer's Chopper
								crit(26631),	-- "Skyterror" Personal Delivery System
								crit(26632),	-- GG-117 Micro-Jetpack
								crit(26635),	-- Sentry Turrets
								crit(26633),	-- XD-57 "Bullseye" Guided Rocket
								crit(26634),	-- Paint Target
							},
						}),
					}),
					n(QUESTS, {
						q(37420, {	-- Fully Armed and Operational
							description = REQUIRES_GNOMISH_GEARWORKS_RANK_DESCRIPTION,
							qg = 84286,	-- Zee
							races = ALLIANCE_ONLY,
						}),
						q(37418, {	-- Fully Armed and Operational
							description = REQUIRES_GOBLIN_WORKSHOP_RANK_DESCRIPTION,
							qg = 85369,	-- Vee
							races = HORDE_ONLY,
						}),
						q(37091, {	-- Unconventional Inventions
							qg = 84286,	-- Zee
							races = ALLIANCE_ONLY,
						}),
						q(37044, {	-- Unconventional Inventions
							qg = 85369,	-- Vee
							races = HORDE_ONLY,
						}),
					}),
				}),
			}),
		})),
	})
);
