-----------------------------------------------------
--       P R O F E S S I O N S   M O D U L E       --
-----------------------------------------------------
root(ROOTS.Professions, prof(BLACKSMITHING, bubbleDownSelf({ requireSkill = BLACKSMITHING }, {
	n(QUESTS, sharedData({
		lvl = 40,
	}, {
		q(85713, {	-- The Art of the Armorsmith [A]
			description = "Upon finishing this quest, you will become a Armorsmith and be locked out of becoming a Weaponsmith.",
			altQuests = {
				85712,	-- The Art of the Armorsmith [H]
				82662,	-- The Way of the Weaponsmith [A]
				82665,	-- The Way of the Weaponsmith [H]
			},
			qg = 5164,	-- Grumnus Steelshaper
			coord = { 50.2, 42.6, IRONFORGE },
			timeline = { ADDED_1_15_4 },
			races = ALLIANCE_ONLY,
			groups = {
				objective(1, {	-- 0/4 Ornate Mithril Helm
					cost = {{ "i", 7937, 4 }},	-- 4x Ornate Mithril Helm
				}),
				objective(2, {	-- 0/2 Ornate Mithril Boots
					cost = {{ "i", 7936, 2 }},	-- 2x Ornate Mithril Boots
				}),
				objective(3, {	-- 0/1 Ornate Mithril Breastplate
					cost = {{ "i", 7935, 1 }},	-- Ornate Mithril Breastplate
				}),
			},
		}),
		q(85712, {	-- The Art of the Armorsmith [H]
			description = "Upon finishing this quest, you will become a Armorsmith and be locked out of becoming a Weaponsmith.",
			altQuests = {
				85713,	-- The Art of the Armorsmith [A]
				82662,	-- The Way of the Weaponsmith [A]
				82665,	-- The Way of the Weaponsmith [H]
			},
			qg = 11177,	-- Okothos Ironrager
			coord = { 79.8, 23.8, ORGRIMMAR },
			timeline = { ADDED_1_15_4 },
			races = HORDE_ONLY,
			groups = {
				objective(1, {	-- 0/4 Ornate Mithril Helm
					cost = {{ "i", 7937, 4 }},	-- 4x Ornate Mithril Helm
				}),
				objective(2, {	-- 0/2 Ornate Mithril Boots
					cost = {{ "i", 7936, 2 }},	-- 2x Ornate Mithril Boots
				}),
				objective(3, {	-- 0/1 Ornate Mithril Breastplate
					cost = {{ "i", 7935, 1 }},	-- Ornate Mithril Breastplate
				}),
			},
		}),
		q(5284, {	-- The Way of the Weaponsmith [A]
			description = "Upon finishing this quest, you will become a Weaponsmith and be locked out of becoming an Armorsmith.",
			altQuests = {
				85713,	-- The Art of the Armorsmith [A]
				85712,	-- The Art of the Armorsmith [H]
				5302,	-- The Way of the Weaponsmith [H]
			},
			qg = 11146,	-- Ironus Coldsteel
			coord = { 49.8, 45.0, IRONFORGE },
			timeline = { REMOVED_1_15_2 },
			races = ALLIANCE_ONLY,
			groups = {
				objective(1, {	-- 0/4 Moonsteel Broadsword
					cost = {{ "i", 3853, 4 }},	-- 4x Moonsteel Broadsword
				}),
				objective(2, {	-- 0/4 Massive Iron Axe
					cost = {{ "i", 3855, 4 }},	-- 4x Massive Iron Axe
				}),
				objective(3, {	-- 0/2 Heavy Mithril Axe
					cost = {{ "i", 7941, 2 }},	-- 2x Heavy Mithril Axe
				}),
				objective(4, {	-- 0/2 Big Black Mace
					cost = {{ "i", 7945, 2 }},	-- 2x Big Black Mace
				}),
			},
		}),
		q(5302, {	-- The Way of the Weaponsmith [H]
			description = "Upon finishing this quest, you will become a Weaponsmith and be locked out of becoming an Armorsmith.",
			altQuests = {
				85713,	-- The Art of the Armorsmith [A]
				85712,	-- The Art of the Armorsmith [H]
				5284,	-- The Way of the Weaponsmith [A]
			},
			qg = 11178,	-- Borgosh Corebender
			coord = { 79.6, 23.6, ORGRIMMAR },
			timeline = { REMOVED_1_15_2 },
			races = HORDE_ONLY,
			groups = {
				objective(1, {	-- 0/4 Moonsteel Broadsword
					cost = {{ "i", 3853, 4 }},	-- 4x Moonsteel Broadsword
				}),
				objective(2, {	-- 0/4 Massive Iron Axe
					cost = {{ "i", 3855, 4 }},	-- 4x Massive Iron Axe
				}),
				objective(3, {	-- 0/2 Heavy Mithril Axe
					cost = {{ "i", 7941, 2 }},	-- 2x Heavy Mithril Axe
				}),
				objective(4, {	-- 0/2 Big Black Mace
					cost = {{ "i", 7945, 2 }},	-- 2x Big Black Mace
				}),
			},
		}),
		applyclassicphase(SOD_PHASE_THREE, q(82662, {	-- The Way of the Weaponsmith [A]
			description = "Upon finishing this quest, you will become a Weaponsmith and be locked out of becoming an Armorsmith.",
			altQuests = {
				85713,	-- The Art of the Armorsmith [A]
				85712,	-- The Art of the Armorsmith [H]
				82665,	-- The Way of the Weaponsmith [H]
			},
			qg = 11146,	-- Ironus Coldsteel
			coord = { 49.8, 45.0, IRONFORGE },
			timeline = { ADDED_1_15_2 },
			cost = {
				{ "i", 217281, 4 },	-- Moonsteel Broadsword
				{ "i", 3855, 4 },	-- Massive Iron Axe
				{ "i", 7941, 2 },	-- Heavy Mithril Axe
				{ "i", 7945, 2 },	-- Big Black Mace
			},
			races = ALLIANCE_ONLY,
		})),
		applyclassicphase(SOD_PHASE_THREE, q(82665, {	-- The Way of the Weaponsmith [H]
			description = "Upon finishing this quest, you will become a Weaponsmith and be locked out of becoming an Armorsmith.",
			altQuests = {
				85713,	-- The Art of the Armorsmith [A]
				85712,	-- The Art of the Armorsmith [H]
				82662,	-- The Way of the Weaponsmith [A]
			},
			qg = 11178,	-- Borgosh Corebender
			coord = { 79.6, 23.6, ORGRIMMAR },
			timeline = { ADDED_1_15_2 },
			cost = {
				{ "i", 217281, 4 },	-- Moonsteel Broadsword
				{ "i", 3855, 4 },	-- Massive Iron Axe
				{ "i", 7941, 2 },	-- Heavy Mithril Axe
				{ "i", 7945, 2 },	-- Big Black Mace
			},
			races = HORDE_ONLY,
		})),
	})),
})));

root(ROOTS.HiddenQuestTriggers, {
	prof(BLACKSMITHING, {
		q(5283),	-- The Art of the Armorsmith [A] [Old] - replaced by quest 85713
		q(5301),	-- The Art of the Armorsmith [H] [Old] - replaced by quest 85712
	}),
});
