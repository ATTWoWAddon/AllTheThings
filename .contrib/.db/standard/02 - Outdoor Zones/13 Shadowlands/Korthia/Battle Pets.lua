---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local THIS_IS_A_SECONDARY_BATTLE_PET_THAT_HAS_DESCRIPTION = createLocalizationString({
	readable = "This is a secondary battle pet that has a chance to join the battle. Appears in 9 diffe...",
	constant = "THIS_IS_A_SECONDARY_BATTLE_PET_THAT_HAS_DESCRIPTION",
	export = true,
	text = {
		en = "This is a secondary battle pet that has a chance to join the battle.\nAppears in 9 different colors.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这是一只次要战斗宠物，有几率加入战斗。\n共有 9 种不同的颜色。",
		-- TODO: tw = "",
	},
});

maproot(SHADOWLANDS, KORTHIA, {
	timeline = { ADDED_9_1_0 },
	groups = {
		petbattle(filter(BATTLE_PETS, {
			pet(3102, {		-- Animite Broodling (PET!)
				coords = {
					{ 51.9, 23.5, KORTHIA },
					{ 40.0, 51.3, KORTHIA },
				},
			}),
			pet(3134, {		-- Anxious Nibbler (PET!)
				coords = {
					{ 37.6, 33.6, KORTHIA },
					{ 45.8, 36.2, KORTHIA },
				},
			}),
			pet(3139, {		-- Devourling (PET!)
				coords = {
					{ 54.0, 19.8, KORTHIA },
					{ 34.0, 46.0, KORTHIA },
				},
			}),
			pet(3126, {		-- Eye of Affliction (PET!)
				coords = {
					{ 60.4, 34.6, KORTHIA },
					{ 60.4, 55.0, KORTHIA },
					{ 49.6, 51.8, KORTHIA },
				},
			}),
			pet(3141, {		-- Wild Corpsefly (PET!)
				description = THIS_IS_A_SECONDARY_BATTLE_PET_THAT_HAS_DESCRIPTION,
				coords = {
					{ 40.0, 48.0, KORTHIA },
				},
			}),
			pet(3135, {		-- Young Garnetgullet (PET!)
				coords = {
					{ 50.7, 27.0, KORTHIA },
					{ 45.8, 33.6, KORTHIA },
				},
			}),
		})),
	},
});
