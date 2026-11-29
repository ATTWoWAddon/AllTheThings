createLocalizationString({
	readable = "Mode Format",
	constant = "MODE_FORMAT",
	export = true,
	-- The order of the parts of a mode's name. {EXTRA}: what is tracked (Solo, Insane, Mounts Only, ...), {WHO}: the class, Account or Debug,
	-- {TYPE}: Completionist or Unique, {MODE}: the word Mode. Parts which don't apply are left out.
	text = {
		en = "{EXTRA} {WHO} {TYPE} {MODE}",
		-- TODO: de = "",
		es = "{WHO} {MODE} {EXTRA} {TYPE}",
		mx = "{WHO} {MODE} {EXTRA} {TYPE}",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		-- TODO: ko = "",
		-- TODO: cn = "",
		-- TODO: tw = "",
	},
})
