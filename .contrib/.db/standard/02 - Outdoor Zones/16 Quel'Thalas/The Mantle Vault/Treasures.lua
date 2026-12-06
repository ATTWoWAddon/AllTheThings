---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.THE_MANTLE_VAULT, {
	n(TREASURES, {
		header(HEADERS.Achievement, 63232, {	-- Treasures of the Mantle Vault
			-- Ancient Construct Tome
			-- Auspicious Geopearl
			-- Builder's Lost Towel
			-- Cracked Titan Orb
			-- Hidden Deepskar Hoard
			-- Last Light in the Dark
			-- Last Vow of the Fallen
			-- Lone Azerite Vein
			o(642613, {	-- Makeshift Healing Kit
				coord = { 40.9, 18.0, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 95634,
				groups = { i(286723) },	-- Vintage Gleaming Libram
			}),
			-- Misplaced Acquisant's Lockbox
			o(654124, {	-- Peculiar Void Anomaly
				coord = { 59.2, 26.7, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 96551,
				groups = { i(286718) },	-- Peculiar Pocket Portal (TOY!)
			}),
			-- Secret Stockpile
			o(652618, {	-- Singularity of Temptation
				coord = { 62.7, 63.8, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 96448,
				groups = { i(264511) },	-- Singularity Core (DECOR!)
			}),
			-- Sinter's Gift
			-- Skull of the Outcast
			-- Timeworn Capsule
			o(644911, {	-- Titan Watcher's Head
				coord = { 57.1, 54.6, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 95880,
				groups = { i(291772) },	-- Dilapidated Statue Head
			}),
			o(644905, {	-- Void Locker
				coord = { 82.0, 46.4, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 95876,
			}),
		}),
		header(HEADERS.Achievement, 64484, {	-- Data Recovery (Lore)
			o(678374, {	-- Ancient Foreman's Log
				sourceQuest = 95777,	-- These Are Earthen Resources
				coord = { 55.5, 88.0, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 99394,
			}),
			o(678371, {	-- Azerite-Smeared Tablet
				coord = { 41.1, 18.1, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 99392,
			}),
			-- Consecrated Shovel
			-- Crumbling Recipe Sheet
			-- Deepskar Dekreez
			o(678376, {	-- Dornogali Correspondence
				coord = { 69.9, 49.4, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 99396,
			}),
			-- Flickering Display
			-- Immured Miner
			-- Notice to Builders
			o(678379, {	-- Tainted Transmission Port
				coord = { 46.9, 54.1, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 99399,
			}),
		}),
		header(HEADERS.Achievement, 64567, {	-- One Must Imagine Porty Happy
			n(279557, {	-- Porty
				coord = { 77.7, 12.0, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				groups = {
					o(716347, {	-- Teleported Treasures
						coord = { 82.4, 2.4, MAP.MIDNIGHT.THE_MANTLE_VAULT },
						groups = { i(287532) },	-- Lustrous Glass Shard
					}),
				},
			}),
		}),
	}),
});
