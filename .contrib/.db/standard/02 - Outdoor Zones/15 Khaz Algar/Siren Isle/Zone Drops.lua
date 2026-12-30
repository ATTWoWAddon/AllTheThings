---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local CONTAINS_AROUND_CURRENCY_DESCRIPTION = createLocalizationString({
	readable = "Contains around 550 Currency.",
	constant = "CONTAINS_AROUND_CURRENCY_DESCRIPTION",
	export = true,
	text = {
		en = "Contains around 550 Currency.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "包含约 550 点货币。",
		-- TODO: tw = "",
	},
});

maproot(KHAZ_ALGAR, SIREN_ISLE, {
	n(ZONE_DROPS, {
		i(234816, {	-- Overflowing Bag of Iron
			description = CONTAINS_AROUND_CURRENCY_DESCRIPTION,
		}),
	}),
});
