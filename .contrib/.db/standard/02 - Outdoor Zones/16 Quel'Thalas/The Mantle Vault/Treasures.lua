---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local AVOID_THE_WAX_DESCRIPTION = createLocalizationString({
	readable = "Avoid the wax.",
	constant = "AVOID_THE_WAX_DESCRIPTION",
	export = true,
	text = {
		en = "Avoid the wax.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "避开蜡。",
		-- TODO: tw = "",
	},
});
local HELP_SINTER_BY_FINDING_HIS_PEBBLE_AND_RETURNING_DESCRIPTION = createLocalizationString({
	readable = "Help Sinter by finding his Pebble and returning it to him.",
	constant = "HELP_SINTER_BY_FINDING_HIS_PEBBLE_AND_RETURNING_DESCRIPTION",
	export = true,
	text = {
		en = "Help Sinter by finding his Pebble and returning it to him.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "找到辛特的小石子并还给他，帮助辛特。",
		-- TODO: tw = "",
	},
});

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.THE_MANTLE_VAULT, {
	n(TREASURES, {
		header(HEADERS.Achievement, 64721, {	-- Generating Right Angles
			o(660773, {	-- Crystal-Encased Bounty
				coords = {
					{ 95.0, 12.7, MAP.MIDNIGHT.THE_MANTLE_VAULT },	-- Cave Entrance
					{ 98.1, 15.8, MAP.MIDNIGHT.THE_MANTLE_VAULT },	-- Crystal-Encased Bounty
				},
				questID = 95638,
				groups = { i(288953) },	-- Recipe: Rock Candy (RECIPE!)
			}),
		}),
		header(HEADERS.Achievement, 63232, {	-- Treasures of the Mantle Vault
			o(644908, {	-- Ancient Construct Tome
				coord = { 63.7, 66.0, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 95878,
				groups = { i(289313) },	-- Schematic: Titan Energy Pylon (RECIPE!)
			}),
			o(651716, {	-- Auspicious Geopearl
				coord = { 39.2, 72.2, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 96330,
				groups = { i(287051) },	-- Auspicious Geopearl
			}),
			o(656195, {	-- Builder's Lost Towel
				coord = { 84.1, 65.8, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 96870,
				groups = { i(286564) },	-- Builder's Lost Towel (COSMETIC!)
			}),
			o(642612, {	-- Cracked Titan Orb
				coord = { 46.1, 39.1, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 95633,
				groups = { i(291769) },	-- Chipped Titan Orb (DECOR!)
			}),
			o(642616, {	-- Hidden Deepskar Hoard
				description = AVOID_THE_WAX_DESCRIPTION,
				coords = {
					{ 5.5, 57.8, MAP.MIDNIGHT.THE_MANTLE_VAULT },	-- Cave Entrance
					{ 2.5, 56.5, MAP.MIDNIGHT.THE_MANTLE_VAULT },	-- Treasure
				},
				questID = 95637,
				groups = { i(223500) },	-- Waxter (MOUNT!)
			}),
			o(644910, {	-- Last Light in the Dark
				coord = { 66.1, 73.4, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 95879,
				groups = { i(286769) },	-- Illuminated Signet
			}),
			o(656194, {	-- Last Vow of the Fallen
				coord = { 88.9, 38.0, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 96869,
				groups = { i(287048) },	-- Bulwark of the Last Vow (COSMETIC!)
			}),
			o(651719, {	-- Lone Azerite Vein
				coord = { 34.5, 77.0, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 96331,
				groups = { i(286763) },	-- Reusable Azerite Geode (TOY!)
			}),
			o(642613, {	-- Makeshift Healing Kit
				coord = { 40.9, 18.0, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 95634,
				groups = { i(286723) },	-- Vintage Gleaming Libram
			}),
			o(644906, {	-- Misplaced Acquisant's Lockbox
				coord = { 73.2, 65.3, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 95877,
				groups = { i(287052) },	-- Recurve of the Lost Edict (COSMETIC!)
			}),
			o(654124, {	-- Peculiar Void Anomaly
				coord = { 59.2, 26.7, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 96551,
				groups = { i(286718) },	-- Peculiar Pocket Portal (TOY!)
			}),
			o(642614, {	-- Secret Stockpile
				coord = { 23.5, 56.9, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 95635,
				groups = { i(286557) },	-- Crush (PET!)
			}),
			o(652618, {	-- Singularity of Temptation
				coord = { 62.7, 63.8, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 96448,
				groups = { i(264511) },	-- Singularity Core (DECOR!)
			}),
			header(HEADERS.Object, 654912, {	-- Sinter's Gift
				description = HELP_SINTER_BY_FINDING_HIS_PEBBLE_AND_RETURNING_DESCRIPTION,
				coord = { 18.5, 17.1, MAP.MIDNIGHT.THE_MANTLE_VAULT },	-- Cave Entrance
				groups = {
					o(654593, {	-- Lost Azerite Pebble
						coord = { 17.9, 20.0, MAP.MIDNIGHT.THE_MANTLE_VAULT },
						groups = { i(274973) },	-- Lost Azerite Pebble
					}),
					hqt(96613, {	-- Pebble returned to Sinter
						name = "Pebble returned to Sinter",
						qg = 265844,	-- Sinter
						coord = { 20.6, 13.3, MAP.MIDNIGHT.THE_MANTLE_VAULT },
						cost = { { "i", 274973, 1 } },	-- 1x Lost Azerite Pebble
					}),
					o(654912, {	-- Sinter's Gift
						coords = { 20.6, 13.6, MAP.MIDNIGHT.THE_MANTLE_VAULT },	-- Sinter's Gift
						questID = 96648,
						groups = { i(287053) },	-- Adopted Azerite (PET!)
					}),
				},
			}),
			o(656196, {	-- Skull of the Outcast
				coord = { 21.4, 54.9, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 96871,
			}),
			o(642615, {	-- Timeworn Capsule
				coord = { 66.6, 6.4, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 95636,
				groups = { i(291773) },	-- A Letter to the Future
			}),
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
			o(678375, {	-- Consecrated Shovel
				coord = { 88.6, 38.2, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 99395,
			}),
			o(678378, {	-- Crumbling Recipe Sheet
				coord = { 64.2, 65.8, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 99398,
			}),
			o(678377, {	-- Deepskar Dekreez
				coord = { 23.0, 74.0, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 99397,
			}),
			o(678376, {	-- Dornogali Correspondence
				coord = { 69.9, 49.4, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 99396,
			}),
			o(716144, {	-- Flickering Display
				coord = { 35.3, 56.8, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 100043,
			}),
			header(HEADERS.Object, 678373, {	-- Immured Miner
				q(100042, {	-- Fractalite Cave Entrance Cleared
					name = "Fractalite Cave Entrance Cleared",
					sourceQuest = 95840,	-- Controlled Volatility
					coord = { 72.0, 78.8, MAP.MIDNIGHT.THE_MANTLE_VAULT },
					cost = { { "i", 290312, 1 } },	-- 1x Azerite Grenade
				}),
				o(678373, {	-- Immured Miner
					sourceQuest = 100042,	-- Fractalite Cave Entrance Cleared
					coord = { 74.7, 81.8, MAP.MIDNIGHT.THE_MANTLE_VAULT },
					questID = 99393,
				}),
			}),
			o(716145, {	-- Notice to Builders
				coord = { 71.1, 72.8, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 100044,
			}),
			o(678379, {	-- Tainted Transmission Port
				coord = { 46.9, 54.1, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 99399,
			}),
		}),
		header(HEADERS.Achievement, 64567, {	-- One Must Imagine Porty Happy
			n(279557, {	-- Porty
				coord = { 77.7, 12.0, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				--questID = XXXXXX,	-- I missed it somehow... Will re-do on an alt
				groups = {
					o(716347, {	-- Teleported Treasures
						coord = { 82.4, 2.4, MAP.MIDNIGHT.THE_MANTLE_VAULT },
						--questID = XXXXXX,	-- I missed it somehow... Will re-do on an alt
						groups = { i(287532) },	-- Lustrous Glass Shard
					}),
				},
			}),
			n(279560, {	-- Porty
				coord = { 71.8, 74.4, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 100107,
				groups = {
					o(716350, {	-- Teleported Treasures
						coord = { 73.2, 75.4, MAP.MIDNIGHT.THE_MANTLE_VAULT },
						--questID = XXXXXX,	-- I missed it somehow... Will re-do on an alt
						groups = { i(287532) },	-- Lustrous Glass Shard
					}),
				},
			}),
			n(279558, {	-- Porty
				coord = { 19.8, 54.8, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 100105,
				groups = {
					o(716348, {	-- Teleported Treasures
						coord = { 15.2, 59.6, MAP.MIDNIGHT.THE_MANTLE_VAULT },
						questID = 100097,
						groups = { i(287532) },	-- Lustrous Glass Shard
					}),
				},
			}),
			n(279556, {	-- Porty
				coord = { 81.5, 61.7, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 100103,
				groups = {
					o(716346, {	-- Teleported Treasures
						coord = { 84.3, 64.6, MAP.MIDNIGHT.THE_MANTLE_VAULT },
						questID = 100095,	-- 12.2 Worldcore - Complex 03 - Porty (KNF)
						groups = { i(287532) },	-- Lustrous Glass Shard
					}),
				},
			}),
			n(279559, {	-- Porty
				coord = { 43.7, 47.3, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				questID = 100106,
				groups = {
					o(716349, {	-- Teleported Treasures
						coord = { 39.5, 39.5, MAP.MIDNIGHT.THE_MANTLE_VAULT },
						questID = 100098,
						groups = { i(287532) },	-- Lustrous Glass Shard
					}),
				},
			}),
			n(REWARDS, {
				i(287533, {	-- Remade Crystalline Elemental (MOUNT!)
					cost = { { "i", 287532, 5 } },	-- 5x Lustrous Glass Shard
				}),
			}),
		}),
		-- Repeatables
		o(653593, {	-- Deepskar Loot
			description = [[~L.SPAWNS_RANDOMLY_THROUGHOUT_THE_ZONE_DESCRIPTION]],
		}),
	}),
});
