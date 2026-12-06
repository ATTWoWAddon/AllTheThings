---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.THE_MANTLE_VAULT, {
	n(FLIGHT_PATHS, {
		fp(3271, {	-- Coreway Landing
			sourceQuest = 95777,	-- These Are Earthen Resources
			coord = { 52.2, 82.5, MAP.MIDNIGHT.THE_MANTLE_VAULT },
			cr = 270155,	-- Krodanz <Flight Master>
		}),
		fp(3273, {	-- Solace Point
			sourceQuest = 95777,	-- These Are Earthen Resources
			coord = { 40.6, 21.6, MAP.MIDNIGHT.THE_MANTLE_VAULT },
			cr = 261347,	-- Flintra <Flight Master>
		}),
	}),
});
