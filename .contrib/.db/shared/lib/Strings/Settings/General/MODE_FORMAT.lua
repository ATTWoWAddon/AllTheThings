createLocalizationString({
	readable = "Mode Format",
	constant = "MODE_FORMAT",
	export = true,
	-- The order of the parts of a mode's name. {EXTRA}: what is tracked (Solo, Insane, Mounts Only, ...), {WHO}: the class, Account or Debug,
	-- {TYPE}: Completionist or Unique, {MODE}: the word Mode. Parts which don't apply are left out.
	text = {
		en = "{EXTRA} {WHO} {TYPE} {MODE}",
		de = "{EXTRA} {WHO} {TYPE} {MODE}",	-- TODO: verify it.
		es = "{WHO} {MODE} {EXTRA} {TYPE}",
		mx = "{WHO} {MODE} {EXTRA} {TYPE}",
		fr = "{MODE} {EXTRA} {WHO} {TYPE}",	-- TODO: verify it.
		it = "{MODE} {EXTRA} {WHO} {TYPE}",	-- TODO: verify it.
		ko = "{EXTRA} {WHO} {TYPE} {MODE}",	-- TODO: verify it.
		pt = "{MODE} {EXTRA} {WHO} {TYPE}",	-- TODO: verify it.
		ru = "{EXTRA} {WHO} {TYPE} {MODE}",	-- TODO: verify it.
		cn = "{EXTRA} {WHO} {TYPE} {MODE}",
		tw = "{EXTRA} {WHO} {TYPE} {MODE}",
	},
})
