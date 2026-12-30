-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local FROSTWALL_IS_THE_HORDE_GARRISON_LOCATED_IN_FROSTFIRE_DESCRIPTION = createLocalizationString({
	readable = "Frostwall is the Horde Garrison, located in Frostfire Ridge. A fully-upgraded Frostwall...",
	constant = "FROSTWALL_IS_THE_HORDE_GARRISON_LOCATED_IN_FROSTFIRE_DESCRIPTION",
	export = true,
	text = {
		en = "Frostwall is the Horde Garrison, located in Frostfire Ridge. A fully-upgraded Frostwall garrison is considered to be a fortress.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "霜壁是部落的要塞，位于霜火岭。全面升级后的霜壁要塞堪称一座堡垒。",
		-- TODO: tw = "",
	},
});

root(ROOTS.ExpansionFeatures,
	expansion(EXPANSION.WOD, {
		n(GARRISONS, {
			m(FROSTWALL, {
				lvl = 90,
				maps = {
					585,	-- Frostwall Mine [Unclaimed / Level 1]
					586,	-- Frostwall Mine [Level 2]
					587,	-- Frostwall Mine [Level 3]
				},
				isRaid = true,
				icon = 1046795,
				description = FROSTWALL_IS_THE_HORDE_GARRISON_LOCATED_IN_FROSTFIRE_DESCRIPTION,
			}),
		}),
	})
);
