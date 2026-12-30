---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local LOCATED_INSIDE_THE_HOT_HOUSE_DESCRIPTION = createLocalizationString({
	readable = "Located inside the Hot House.",
	constant = "LOCATED_INSIDE_THE_HOT_HOUSE_DESCRIPTION",
	export = true,
	text = {
		en = "Located inside the |cFFFFD700Hot House|r.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "位于|cFFFFD700温室|r内。",
		-- TODO: tw = "",
	},
});

maproot(ZANDALAR, THE_GREAT_SEAL, {
	timeline = { ADDED_8_0_1 },
	groups = {
		n(TREASURES, {
			o(293110, {	-- Pepe'jin
				description = LOCATED_INSIDE_THE_HOT_HOUSE_DESCRIPTION,
				coord = { 38.98, 15.80, DAZARALOR },
				groups = { i(161443) },	-- A Tiny Voodoo Mask (Pepe!)
			}),
		}),
	},
});
