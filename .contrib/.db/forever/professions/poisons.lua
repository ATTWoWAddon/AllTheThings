-----------------------------------------------------
--       P R O F E S S I O N S   M O D U L E       --
-----------------------------------------------------
profession(POISONS, {
	n(TRAINER_RECIPES, {
		symselector = SymSelector.POISONS_RECIPES,
		classes = { ROGUE },
		-- trainers pop these recipes out of this header, so each one needs the class too
		groups = bubbleDown({ classes = { ROGUE } }, {
			r(6510),	-- Blinding Powder
			r(3420),	-- Crippling Poison
			r(3421),	-- Crippling Poison II
			r(2835),	-- Deadly Poison
			r(2837),	-- Deadly Poison II
			r(11357),	-- Deadly Poison III
			r(11358),	-- Deadly Poison IV
			r(8687),	-- Instant Poison II
			r(8691),	-- Instant Poison III
			r(11341),	-- Instant Poison IV
			r(11342),	-- Instant Poison V
			r(11343),	-- Instant Poison VI
			r(5763),	-- Mind-numbing Poison
			r(8694),	-- Mind-numbing Poison II
			r(11400),	-- Mind-numbing Poison III
			r(13220),	-- Wound Poison
			r(13228),	-- Wound Poison II
			r(13229),	-- Wound Poison III
			r(13230),	-- Wound Poison IV
		}),
	}),
});
