---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(MAP.MIDNIGHT.QUELTHALAS, {
	timeline = { ADDED_12_0_0 },
	groups = {
		n(ACHIEVEMENTS, {
			ach(41805, { timeline = { ADDED_12_0_1_LAUNCH } }),	-- Arator's Journey
			ach(64855, { timeline = { ADDED_12_2_0 } }),	-- Different Beginnings
			ach(64856, { timeline = { ADDED_12_2_0 } }),	-- Forging Their Own Path
			ach(62386, {	-- Light Up the Night
				i(252011),	-- Brilliant Petalwing (MOUNT)
			}),
			ach(62110, {	-- Loremaster of Midnight
				i(FINERY_FUNDS),
			}),
			ach(42045),	-- Midnight
			ach(62192, {	-- Midnight Diplomat
				i(FINERY_FUNDS),
			}),
			ach(61859),	-- Midnight Flight Master
			skyriding(ach(61584, {	-- Midnight Glyph Hunter
				-- Meta Achievement
				sym = {{"meta_achievement",
					61576,	-- Eversong Woods Glyph Hunter
					61582,	-- Harandar Glyph Hunter
					61583,	-- Voidstorm Glyph Hunter
					61581,	-- Zul'Aman Glyph Hunter
				}},
				groups = { i(257145) },	-- Crimson Dragonhawk (MOUNT!)
			})),
			ach(62104),	-- Midnight Lore Hunter
			ach(61839, {	-- Midnight Pathfinder
				i(FINERY_FUNDS),
			}),
			ach(61091, {	-- Midnight Safari
				i(258189),	-- Do, child of Filo (PET!)
			}),
			ach(62057),	-- Midnight: The Highest Peaks
			ach(61910, {	-- Mrglgrgl of Grglmrgl
				title(766, { timeline = { ADDED_12_0_5 } }),	-- <Name>, Mrglgrgl of Grglmrgl
			}),
			ach(62188, { timeline = { ADDED_12_0_1_LAUNCH } }),	-- More Than Just Their Roots (Automated)
			ach(64854, { timeline = { ADDED_12_2_0 } }),	-- Order of the Martyr
			ach(60891, { timeline = { ADDED_12_0_1_LAUNCH } }),	-- The Crimson Rogue
			ach(63713, { timeline = { ADDED_12_1_7 } }),	-- The Coreway Advance
			ach(61854, {	-- The Midnight Explorer
				-- Meta Achievement
				sym = {{"meta_achievement",
					61855,	-- Explore Eversong Woods
					61520,	-- Explore Harandar
					61857,	-- Explore Voidstorm
					61856,	-- Explore Zul'Aman
				}},
			}),
			ach(63519, {	-- The Promise of Tomorrow
				timeline = { ADDED_12_1_5 },
				groups = { title(780) },	-- <Name>, Light's Faithful
			}),
			ach(42117),	-- The War of Light and Shadow
		}),
		header(HEADERS.Achievement, 62188, {	-- More Than Just Their Roots
			timeline = { ADDED_12_0_1_LAUNCH },
			groups = {
				-- This allows achCriteria to link NPCs and plot coordinates directly from the Achievement
				n(245103, {	-- Chonon
					coord = { 58.4, 30.0, MOUNT_HYJAL },
				}),
				n(245107, {	-- Fuunid
					coord = { 34.2, 52.6, AMIRDRASSIL },
				}),
				n(251936, {	-- Kawayn
					coord = { 50.8, 42.6, GRIZZLY_HILLS },
				}),
				n(245105, {	-- Or'jan
					coord = { 33.2, 66.8, DARKSHORE },
				}),
				n(245106, {	-- Zhakir
					coord = { 46.6, 35.6, VALSHARAH },
				}),
			},
		}),
	},
});
