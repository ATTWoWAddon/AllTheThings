---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local STAND_AT_THE_COORDINATES_AND_LET_THE_MACHINE_DESCRIPTION = createLocalizationString({
	readable = "Stand at the coordinates and let the machine crush you.",
	constant = "STAND_AT_THE_COORDINATES_AND_LET_THE_MACHINE_DESCRIPTION",
	export = true,
	text = {
		en = "Stand at the coordinates and let the machine crush you.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "站在该坐标处，让机器压碎你。",
		-- TODO: tw = "",
	},
});

maproot(KHAZ_ALGAR, DORNOGAL, {
	n(ACHIEVEMENTS, {
		ach(40606, {	-- Flat Earthen
			description = STAND_AT_THE_COORDINATES_AND_LET_THE_MACHINE_DESCRIPTION,
			coord = { 50.0, 62.0, DORNOGAL },	-- The Forgegrounds
		}),
	}),
});
