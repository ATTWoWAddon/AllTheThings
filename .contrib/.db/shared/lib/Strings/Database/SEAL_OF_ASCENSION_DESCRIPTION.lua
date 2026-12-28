-- Keep the shared Blackrock Spire hint only in builds that require the seal.
-- #if BEFORE 3.0.8
createLocalizationString({
	readable = "Seal of Ascension (item 12344)",
	constant = "SEAL_OF_ASCENSION_DESCRIPTION",
	export = true,
	text = {
		en = "This item must be in your bags to open the door to UBRS.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		-- TODO: cn = "",
		-- TODO: tw = "",
	},
});
-- #endif
