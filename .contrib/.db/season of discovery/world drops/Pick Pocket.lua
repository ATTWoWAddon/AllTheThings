-----------------------------------------------------
--       W O R L D   D R O P S   M O D U L E       --
-----------------------------------------------------
root(ROOTS.WorldDrops, {
	pickpocketing(true, {
		description = [[~L.A_ROGUE_CAN_USE_THEIR_PICK_POCKET_SKILL_DESCRIPTION]],
		groups = {
			i(6150, {	-- A Frayed Knot
				description = [[~L.CAN_BE_PICKPOCKETED_FROM_CLASSIC_HUMANOIDS_DESCRIPTION]],
			}),
			i(5373, {	-- Lucky Charm
				description = [[~L.WHILE_THERES_NO_EVIDENCE_TO_SUGGEST_THAT_HAVING_DESCRIPTION]],
			}),
		},
	}),
});
