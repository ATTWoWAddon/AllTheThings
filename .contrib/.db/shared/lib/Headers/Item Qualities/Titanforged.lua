TITANFORGED = createHeader({
	readable = "Titanforged",
	icon = 450907,
	text = {
		-- #if AFTER 7.2.5
		en = WOWAPI_GetSpellName(257215),
		-- #else
		en = "Titanforged",
		-- TODO: de = "",
		es = "Forjado por los titanes",
		mx = "Forjado por los titanes",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "泰坦造物",
		-- #endif
		-- The zhTW gear bonus has a different name from spell 257215 (泰坦之塑).
		tw = "泰坦造物",
	},
});
