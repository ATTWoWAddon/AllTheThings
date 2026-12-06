---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.THE_MANTLE_VAULT, {
	n(ACHIEVEMENTS, {
		ach(64484),	-- Data Recovery
		ach(62397),	-- Eclipsed
		ach(63387),	-- Explore the Mantle Vault
		ach(64721),	-- Generating Right Angles
		ach(64717),	-- I Just Wanted to Look
		ach(63214),	-- Journey to the Center of Azeroth
		ach(63388, {	-- Liminal Spaces
			--iensemble(XXXXXX),	-- Liminal Vestments
		}),
		ach(63209, {	-- One for the Mantle
			i(272013),	-- Titan Forge (DECOR!)
		}),
		ach(64567),	-- One Must Imagine Porty Happy
		ach(62515, {	-- Sojourner of the Mantle Vault
			spell(1331393),	-- The Archaedas Gate (CAMPSITE!)
		}),
		ach(64716),	-- Terrain Advantage
		pvp(ach(64478)),	-- Tour of Duty: The Mantle Vault
		ach(63232, {	-- Treasures of the Mantle Vault
			i(289629),	-- Diggy (PET!)
		}),
	}),
});
