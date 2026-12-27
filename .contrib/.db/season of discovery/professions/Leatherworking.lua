-----------------------------------------------------
--       P R O F E S S I O N S   M O D U L E       --
-----------------------------------------------------
root(ROOTS.Professions, prof(LEATHERWORKING, bubbleDownSelf({ requireSkill = LEATHERWORKING }, {
	n(QUESTS, sharedDataSelf({
		lvl = 40,
	}, {
		q(5141, {	-- Dragonscale Leatherworking [A]
			altQuests = {
				5144,	-- Elemental Leatherworking
				5143,	-- Tribal Leatherworking
			},
			qg = 7866,	-- Peter Galen
			coord = { 37.4, 65.4, AZSHARA },
			requireSkill = LEATHERWORKING,
			learnedAt = 225,
			races = ALLIANCE_ONLY,
			groups = {
				objective(1, {	-- 0/2 Tough Scorpid Breastplate
					cost = {{ "i", 8203, 2 }},	-- 2x Tough Scorpid Breastplate
				}),
				objective(2, {	-- 0/2 Tough Scorpid Gloves
					cost = {{ "i", 8204, 2 }},	-- 2x Tough Scorpid Gloves
				}),
				objective(3, {	-- 0/10 Worn Dragonscale
					cost = {{ "i", 8165, 10 }},	-- 10x Worn Dragonscale
				}),
			},
		}),
		q(5145, {	-- Dragonscale Leatherworking [H]
			altQuests = {
				5146,	-- Elemental Leatherworking
				5148,	-- Tribal Leatherworking
			},
			qg = 7867,	-- Thorkaf Dragoneye
			coord = { 62.6, 57.4, BADLANDS },
			requireSkill = LEATHERWORKING,
			learnedAt = 225,
			races = HORDE_ONLY,
			groups = {
				objective(1, {	-- 0/2 Tough Scorpid Breastplate
					cost = {{ "i", 8203, 2 }},	-- 2x Tough Scorpid Breastplate
				}),
				objective(2, {	-- 0/2 Tough Scorpid Gloves
					cost = {{ "i", 8204, 2 }},	-- 2x Tough Scorpid Gloves
				}),
				objective(3, {	-- 0/10 Worn Dragonscale
					cost = {{ "i", 8165, 10 }},	-- 10x Worn Dragonscale
				}),
			},
		}),
		q(5144, {	-- Elemental Leatherworking [A]
			altQuests = {
				5141,	-- Dragonscale Leatherworking
				5143,	-- Tribal Leatherworking
			},
			qg = 7868,	-- Sarah Tanner
			coord = { 63.6, 76.0, SEARING_GORGE },
			requireSkill = LEATHERWORKING,
			learnedAt = 225,
			races = ALLIANCE_ONLY,
			groups = {
				objective(1, {	-- 0/2 Heart of Fire
					cost = {{ "i", 7077, 2 }},	-- 2x Heart of Fire
				}),
				objective(2, {	-- 0/2 Globe of Water
					cost = {{ "i", 7079, 2 }},	-- 2x Globe of Water
				}),
				objective(3, {	-- 0/2 Core of Earth
					cost = {{ "i", 7075, 2 }},	-- 2x Core of Earth
				}),
				objective(4, {	-- 0/2 Breath of Wind
					cost = {{ "i", 7081, 2 }},	-- 2x Breath of Wind
				}),
			},
		}),
		q(5146, {	-- Elemental Leatherworking [H]
			altQuests = {
				5145,	-- Dragonscale Leatherworking
				5148,	-- Tribal Leatherworking
			},
			qg = 7869,	-- Brumn Winterhoof
			coord = { 28.2, 45.0, ARATHI_HIGHLANDS },
			requireSkill = LEATHERWORKING,
			learnedAt = 225,
			races = HORDE_ONLY,
			groups = {
				objective(1, {	-- 0/2 Heart of Fire
					cost = {{ "i", 7077, 2 }},	-- 2x Heart of Fire
				}),
				objective(2, {	-- 0/2 Globe of Water
					cost = {{ "i", 7079, 2 }},	-- 2x Globe of Water
				}),
				objective(3, {	-- 0/2 Core of Earth
					cost = {{ "i", 7075, 2 }},	-- 2x Core of Earth
				}),
				objective(4, {	-- 0/2 Breath of Wind
					cost = {{ "i", 7081, 2 }},	-- 2x Breath of Wind
				}),
			},
		}),
		q(5143, {	-- Tribal Leatherworking [A]
			sourceQuest = 2853,	-- Master of the Wild Leather [A]
			altQuests = {
				5141,	-- Dragonscale Leatherworking
				5144,	-- Elemental Leatherworking
			},
			qg = 7870,	-- Caryssia Moonhunter
			coord = { 89.4, 46.5, FERALAS },
			requireSkill = LEATHERWORKING,
			learnedAt = 225,
			races = ALLIANCE_ONLY,
			groups = {
				objective(1, {	-- 0/1 Wild Leather Vest
					cost = {{ "i", 8211, 1 }},	-- Wild Leather Vest
				}),
				objective(2, {	-- 0/1 Wild Leather Helmet
					cost = {{ "i", 8214, 1 }},	-- Wild Leather Helmet
				}),
			},
		}),
		q(5148, {	-- Tribal Leatherworking [H]
			sourceQuest = 2860,	-- Master of the Wild Leather [H]
			altQuests = {
				5145,	-- Dragonscale Leatherworking
				5146,	-- Elemental Leatherworking
			},
			qg = 7871,	-- Se'Jib
			coord = { 36.6, 34.2, STRANGLETHORN_VALE },
			requireSkill = LEATHERWORKING,
			learnedAt = 225,
			races = HORDE_ONLY,
			groups = {
				objective(1, {	-- 0/1 Wild Leather Vest
					cost = {{ "i", 8211, 1 }},	-- Wild Leather Vest
				}),
				objective(2, {	-- 0/1 Wild Leather Helmet
					cost = {{ "i", 8214, 1 }},	-- Wild Leather Helmet
				}),
			},
		}),
	})),
})));



profession(LEATHERWORKING);
