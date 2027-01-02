---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local FOUND_AROUND_FALANAAR_DESCRIPTION = createLocalizationString({
	readable = "Found around Falanaar.",
	constant = "FOUND_AROUND_FALANAAR_DESCRIPTION",
	export = true,
	text = {
		en = "Found around Falanaar.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可在法兰纳尔附近找到。",
		-- TODO: tw = "",
	},
});
local FOUND_IN_FELSOUL_HOLD_DESCRIPTION = createLocalizationString({
	readable = "Found in Felsoul Hold.",
	constant = "FOUND_IN_FELSOUL_HOLD_DESCRIPTION",
	export = true,
	text = {
		en = "Found in Felsoul Hold.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可在邪魂堡垒找到。",
		-- TODO: tw = "",
	},
});
local FOUND_IN_FELSOUL_HOLD_MAY_BE_ELUSIVE_SHARES_DESCRIPTION = createLocalizationString({
	readable = "Found in Felsoul Hold. May be elusive, shares spawn with Thornclaw Broodling.",
	constant = "FOUND_IN_FELSOUL_HOLD_MAY_BE_ELUSIVE_SHARES_DESCRIPTION",
	export = true,
	text = {
		en = "Found in Felsoul Hold. May be elusive, shares spawn with Thornclaw Broodling.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可在邪魂堡垒找到。可能较难遇见，与棘爪巢蛛共享刷新点。",
		-- TODO: tw = "",
	},
});

maproot(BROKEN_ISLES, SURAMAR, {
	petbattle(filter(BATTLE_PETS, {
		sym = {{"select","speciesID",
			425,	-- Ash Viper (PET!)
			1914,	-- Coastal Sandpiper (PET!)
			751,	-- Dancing Water Skimmer (PET!)
			1325,	-- Flamering Moth (PET!)
			1591,	-- Violet Firefly (PET!)
		}},
		groups = {
			pet(706),	-- Bandicoon (PET!)
			pet(1809, {	-- Crystalline Broodling (PET!)
				description = FOUND_AROUND_FALANAAR_DESCRIPTION,
				coord = { 21.0, 41.0, SURAMAR },
			}),
			pet(1810, {	-- Thornclaw Broodling (PET!)
				description = FOUND_IN_FELSOUL_HOLD_DESCRIPTION
			}),
			pet(1807, {	-- Vicious Broodling (PET!)
				description = FOUND_IN_FELSOUL_HOLD_MAY_BE_ELUSIVE_SHARES_DESCRIPTION,
			}),
		},
	})),
});
