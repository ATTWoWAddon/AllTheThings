---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local SHARES_SPAWN_TIMER_WITH_ROSETIPPED_SPIDERLING_IN_THE_DESCRIPTION = createLocalizationString({
	readable = "Shares spawn timer with Rosetipped Spiderling in The Banewood, killing any you see will...",
	constant = "SHARES_SPAWN_TIMER_WITH_ROSETIPPED_SPIDERLING_IN_THE_DESCRIPTION",
	export = true,
	text = {
		en = "Shares spawn timer with Rosetipped Spiderling in The Banewood, killing any you see will increase spawn chances.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "与诅咒林地的玫瑰尖蛛幼体共享刷新时间，击杀你看到的任何一只都会提高刷新几率。",
		-- TODO: tw = "",
	},
});
local THERE_IS_ONLY_ONE_OF_THESE_UP_AT_DESCRIPTION = createLocalizationString({
	readable = "There is only one of these up at a time, and it runs around pools in The Endmire. Respa...",
	constant = "THERE_IS_ONLY_ONE_OF_THESE_UP_AT_DESCRIPTION",
	export = true,
	text = {
		en = "There is only one of these up at a time, and it runs around pools in The Endmire. Respawn time of ~5 minutes if it dies.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "每次只会出现一只，它在终末泥沼的水池周围奔跑。它死亡后约 5 分钟会重新刷新。",
		-- TODO: tw = "",
	},
});

maproot(SHADOWLANDS, REVENDRETH, {
	timeline = { ADDED_9_0_2_LAUNCH },
	groups = {
		petbattle(filter(BATTLE_PETS, {
			pet(2902),	-- Dusky Dredwing Pup (PET!)
			pet(2895, {	-- Lost Soul (PET!)
				description = SHARES_SPAWN_TIMER_WITH_ROSETIPPED_SPIDERLING_IN_THE_DESCRIPTION,
			}),
			pet(3014, {	-- Mire Creeper (PET!)
				description = THERE_IS_ONLY_ONE_OF_THESE_UP_AT_DESCRIPTION,
				coord = { 56.0, 59.0, REVENDRETH },
			}),
			pet(3007, {	-- Rosetipped Spiderling (PET!)
				coord = { 78.4, 47.6, REVENDRETH },
			}),
			pet(3015),	-- Withering Creeper (PET!)
		})),
	},
});
