-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.WOD, {
	n(GARRISONS, sharedData({maps = { LUNARFALL, FROSTWALL } },	{
		n(BUILDINGS, {
			garrisonBuilding(124, {	-- Engineering Works (rank 1: 91, rank 2: 123, rank 3: 124)
				n(QUESTS, {
					q(36646, {	-- Your First Engineering Work Order
						qg = 77365,	-- Zaren Hoffle
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Engineering Work Order Started
								provider = { "n", 86117 },	-- Engineering Work Order
							}),
							objective(2, {	-- 0/1 Engineering Work Order
								provider = { "i", 116845 },	-- Engineering Work Order
							}),
						},
					}),
					q(37571, {	-- Your First Engineering Work Order
						qg = 79826,	-- Pozzlow
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Engineering Work Order Started
								provider = { "n", 86117 },	-- Engineering Work Order
							}),
							objective(2, {	-- 0/1 Engineering Work Order
								provider = { "i", 116845 },	-- Engineering Work Order
							}),
						},
					}),
				}),
				n(TREASURES, {
					o(233899, {	-- XD-57 "Bullseye" Guided Rocket Kit
						i(114633),	-- XD-57 "Bullseye" Guided Rocket Kit
					}),
				}),
				n(VENDORS, {
					n(88607, {	-- Engineering Follower <Engineering Entrepreneur>
						races = ALLIANCE_ONLY,
						groups = {
							i(117438),	-- Gnomish Net Launcher
							i(109574),	-- GUMM-E
							i(117403),	-- Gyro-Radiant Reflector
							i(117402),	-- Ultra-Electrified Reflector
							i(109644),	-- Walter
						},
					}),
					n(88610, {	-- Engineering Follower <Engineering Entrepreneur>
						races = HORDE_ONLY,
						groups = {
							i(117438),	-- Gnomish Net Launcher
							i(109574),	-- GUMM-E
							i(117403),	-- Gyro-Radiant Reflector
							i(117402),	-- Ultra-Electrified Reflector
							i(109644),	-- Walter
						},
					}),
					n(79826, {	-- Pozzlow
						races = HORDE_ONLY,
						sym = {{"sub", "common_vendor", 87552}},	-- Nik Steelrings <Engineering Plans>
					}),
					n(77365, {	-- Zaren Hoffle <Engineer>
						races = ALLIANCE_ONLY,
						sym = {{"sub", "common_vendor", 87065}},	-- Sean Catchpole <Engineering Plans>
					}),
				}),
			}),
		}),
	})),
}));
