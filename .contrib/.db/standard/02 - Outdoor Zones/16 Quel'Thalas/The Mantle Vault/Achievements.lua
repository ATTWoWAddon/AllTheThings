---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.THE_MANTLE_VAULT, {
	n(ACHIEVEMENTS, {
		ach(64758, {	-- Boulderdash!
			i(293595),	-- Fractalite Pillar (DECOR!)
		}),
		ach(64484),	-- Data Recovery
		ach(62397),	-- Eclipsed
		ach(63387),	-- Explore the Mantle Vault
		ach(64721, {	-- Generating Right Angles
			description = "You need to be creative and stack surrounding Sturdy Crystals on top of one another.\nIf you make a mistake, you can reset the whole construction through nearby Recalibration Node.",
			provider = { "o", 660773 },	-- Crystal-Encased Bounty
		}),
		ach(64717, {	-- I Just Wanted to Look
			description = "Your character needs to commit sudoku by flying beyond the map's boundaries.",
			coords = {
				{ 0.7, 54.2, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				{ 0.9, 42.6, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				{ 3.5, 17.8, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				{ 92.9, 35.7, MAP.MIDNIGHT.THE_MANTLE_VAULT },
			},
		}),
		ach(63214, {	-- Journey to the Center of Azeroth
			i(291498),	-- Bloodgem Hunter (MOUNT!)
		}),
		ach(63388, {	-- Liminal Spaces
			--iensemble(XXXXXX),	-- Liminal Vestments
		}),
		ach(63209, {	-- One for the Mantle
			i(272013),	-- Titan Forge (DECOR!)
		}),
		ach(64567),	-- One Must Imagine Porty Happy
		skyriding(ach(62856, {	-- Skyriding Glyphs: Darkwell Terminus
			coord = { 73.3, 44.7, MAP.MIDNIGHT.THE_MANTLE_VAULT },
		})),
		skyriding(ach(62851, {	-- Skyriding Glyphs: Devouring Ingress
			coord = { 57.9, 50.4, MAP.MIDNIGHT.THE_MANTLE_VAULT },
		})),
		skyriding(ach(62849, {	-- Skyriding Glyphs: Fractalite Quarry
			coord = { 64.6, 74.9, MAP.MIDNIGHT.THE_MANTLE_VAULT },
		})),
		skyriding(ach(62852, {	-- Skyriding Glyphs: Rumbleskar
			coord = { 28.8, 64.8, MAP.MIDNIGHT.THE_MANTLE_VAULT },
		})),
		skyriding(ach(62853, {	-- Skyriding Glyphs: Shining Reach
			coord = { 23.9, 56.6, MAP.MIDNIGHT.THE_MANTLE_VAULT },
		})),
		skyriding(ach(62854, {	-- Skyriding Glyphs: The Bleedout
			coord = { 23.1, 29.6, MAP.MIDNIGHT.THE_MANTLE_VAULT },
		})),
		skyriding(ach(62855, {	-- Skyriding Glyphs: The Eastern Conduits
			coord = { 72.3, 8.4, MAP.MIDNIGHT.THE_MANTLE_VAULT },
		})),
		skyriding(ach(62850, {	-- Skyriding Glyphs: The Infinite Deep
			coord = { 80.8, 67.9, MAP.MIDNIGHT.THE_MANTLE_VAULT },
		})),
		ach(62515, {	-- Sojourner of the Mantle Vault
			spell(1331393),	-- The Archaedas Gate (CAMPSITE!)
		}),
		ach(64716),	-- Terrain Advantage
		skyriding(ach(62848, {	-- The Mantle Vault Glyph Hunter
			-- Meta Achievement
			sym = {{ "meta_achievement",
				62856,	-- Skyriding Glyphs: Darkwell Terminus
				62851,	-- Skyriding Glyphs: Devouring Ingress
				62849,	-- Skyriding Glyphs: Fractalite Quarry
				62852,	-- Skyriding Glyphs: Rumbleskar
				62853,	-- Skyriding Glyphs: Shining Reach
				62854,	-- Skyriding Glyphs: The Bleedout
				62855,	-- Skyriding Glyphs: The Eastern Conduits
				62850,	-- Skyriding Glyphs: The Infinite Deep
			}},
		})),
		pvp(ach(64478)),	-- Tour of Duty: The Mantle Vault
		ach(63232, {	-- Treasures of the Mantle Vault
			i(289629),	-- Diggy (PET!)
		}),
	}),
});
