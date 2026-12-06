---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.THE_MANTLE_VAULT, {
	n(TREASURES, {
		header(HEADERS.Achievement, 63232, {	-- Treasures of the Mantle Vault
			o(642613, {	-- Makeshift Healing Kit
				coord = { 40.9, 18.0, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 95634,
				groups = { i(286723) },	-- Vintage Gleaming Libram
			}),
			o(654124, {	-- Peculiar Void Anomaly
				coord = { 59.2, 26.7, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 96551,
				groups = { i(286718) },	-- Peculiar Pocket Portal (TOY!)
			}),
			o(652618, {	-- Singularity of Temptation
				coord = { 62.7, 63.8, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 96448,
				groups = { i(264511) },	-- Singularity Core (DECOR!)
			}),
			o(644905, {	-- Void Locker
				coord = { 82.0, 46.4, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 95876,
			}),
		}),
		header(HEADERS.Achievement, 64484, {	-- Data Recovery (Lore)
			o(678371, {	-- Azerite-Smeared Tablet
				coord = { 41.1, 18.1, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 99392,
			}),
			o(678376, {	-- Dornogali Correspondence
				coord = { 69.9, 49.4, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 99396,
			}),
		}),
	}),
});
