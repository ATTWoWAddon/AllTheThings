---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local DROPS_FROM_NORMAL_MOBS_DURING_THE_THE_OTHER_DESCRIPTION = createLocalizationString({
	readable = "Drops from normal mobs during the The Other Place quest.",
	constant = "DROPS_FROM_NORMAL_MOBS_DURING_THE_THE_OTHER_DESCRIPTION",
	export = true,
	text = {
		en = "Drops from normal mobs during the |cFFFFD700The Other Place|r quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在|cFFFFD700另一个地方|r任务期间由普通怪物掉落。",
		-- TODO: tw = "",
	},
});

maproot(KUL_TIRAS, MECHAGON, {
	timeline = { ADDED_8_2_0 },
	groups = {
		n(ZONE_DROPS, {
			i(168491, {	-- Blueprint: Personal Time Displacer
				description = DROPS_FROM_NORMAL_MOBS_DURING_THE_THE_OTHER_DESCRIPTION,
				crs = {
					153991,	-- Clockwork Giant
				},
			}),
			i(166971),	-- Empty Energy Cell
			i(166970),	-- Energy Cell
			i(170500),	-- Energy Cell
			i(168961),	-- Exothermic Evaporator Coil
			i(168217),	-- Hardened Spring
			i(168215),	-- Machined Gear Assembly
			i(169873),	-- Mechanized Supply Key
			i(169218),	-- Old Rusty Key
			i(168632),	-- Slipstream Generator
			i(166846),	-- Spare Parts
			i(168216),	-- Tempered Plating
		}),
	},
});
