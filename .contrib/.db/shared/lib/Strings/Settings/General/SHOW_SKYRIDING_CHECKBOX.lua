createLocalizationString({
	readable = "Skyriding",
	constant = "SHOW_SKYRIDING_CHECKBOX",
	export = true,
	text = {
		-- #if AFTER DF
		en = [[~ACCESSIBILITY_ADV_FLY_LABEL]],
		-- #else
		en = "Dragonriding",
		de = "Drachenreiten",	-- TODO: verify it.
		es = "Jinete de dragones",
		mx = "Dracoequitación",
		fr = "Vol à dos de dragon",	-- TODO: verify it.
		it = "Volo draconico",	-- TODO: verify it.
		pt = "Pilotagem de Dragão",	-- TODO: verify it.
		ru = "Полеты на драконах",	-- TODO: verify it.
		ko = "용조련",	-- TODO: verify it.
		cn = "驭空术",
		tw = "天空騎術",
		-- #endif
	},
})
