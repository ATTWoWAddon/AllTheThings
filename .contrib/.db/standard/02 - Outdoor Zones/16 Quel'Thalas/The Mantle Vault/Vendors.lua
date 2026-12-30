---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.THE_MANTLE_VAULT, {
	n(VENDORS, {
		n(279927, {	-- Barnadaz <Decor Specialist>
			sourceQuest = 95777,	-- These Are Earthen Resources
			coord = { 52.1, 83.2, MAP.MIDNIGHT.THE_MANTLE_VAULT },
			groups = sharedData({ cost = { { "c", VOIDLIGHT_MARL, 150 } } }, {
				i(291769),	-- Chipped Titan Orb (DECOR!)
				i(291354),	-- Earthen Defense Artillery (DECOR!)
				i(293595),	-- Fractalite Pillar (DECOR!)
				i(264511),	-- Singularity Core (DECOR!)
			}),
		}),
		n(262859, {	-- Daonan Hael <Munitions Specialist>
			coord = { 51.6, 80.8, MAP.MIDNIGHT.THE_MANTLE_VAULT },
			groups = sharedData({ sourceQuest = 95840 }, {	-- Controlled Volatility
				i(290312),	-- Azerite Grenade
				i(290313),	-- Tempered Vial
			}),
		}),
	}),
});
