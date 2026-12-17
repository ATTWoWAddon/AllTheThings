---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(BROKEN_ISLES, EYE_OF_AZSHARA, {
	description = "The Eye of Azshara is zone south of Dalaran in the Broken Isles. It is an elite zone that is a replica of the dungeon of the same name. A flight master can be found here, you need to unlock it by visiting the flight point.",
	icon = 1417426,
	groups = {
		petbattle(filter(BATTLE_PETS, {
			sym = {{"select","speciesID",
				1914,	-- Coastal Sandpiper (PET!)
				1728,	-- Juvenile Scuttleback (PET!)
			}},
		})),
		explorationHeader({
			visit_exploration(8373,{coord={47.5,78.7,BROKEN_ISLES}}),	-- Eye of Azshara
		}),
		n(FLIGHT_PATHS, {
			fp(1870, {	-- Eye of Azshara, Azsuna
				coord = { 38.2, 46.0, EYE_OF_AZSHARA },
			}),
		}),
		n(WORLD_QUESTS, {
			q(43805, {	-- Aquatic Assassination
				isWorldQuest = true,
				lvl = 110,
				groups = {
					objective(1, {	-- 0/6 Hatecoil Naga slain
						providers = {
							{ "n", 111632 },	-- Hatecoil Crusher
							{ "n", 111636 },	-- Hatecoil Oracle
							{ "n", 111638 },	-- Hatecoil Stormweaver
							{ "n", 111635 },	-- Hatecoil Wrangler
							{ "n", 111637 },	-- Hatecoil Warrior
						},
					}),
					objective(2, {	-- 0/6 Wandering Shellback slain
						provider = { "n", 111633 },	-- Wandering Shellback
					}),
				},
			}),
		}),
	},
});
