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
		cn = "你必须把该物品带在背包中，才能打开通往黑石塔上层的门。",
		-- TODO: tw = "",
	},
});
-- #endif
