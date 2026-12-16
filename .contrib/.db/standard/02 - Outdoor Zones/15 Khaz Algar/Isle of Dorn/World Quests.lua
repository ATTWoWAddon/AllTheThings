---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(KHAZ_ALGAR, ISLE_OF_DORN, {
	n(WORLD_QUESTS, {
		sourceQuests = {
			79197,	-- Surface Bound
			TWW_ACCOUNT_CAMPAIGN_QUEST,
		},
		groups = bubbleDownFiltered({
			isWorldQuest = true,
		},FILTERFUNC_questID,{
			petbattle(q(82292, {	-- Rock Collector
				provider = { "n", 223446 },	-- Collector Dyna
				coord = { 34.9, 85.6, ISLE_OF_DORN },
			})),
			petbattle(q(82291, {	-- Robot Rumble
				provider = { "n", 223407 },	-- Awakened Custodian
				coord = { 48.2, 32.0, ISLE_OF_DORN },
			})),
			pvp(q(80394, {	-- Along for the Ride
				coord = { 61.6, 21.4, ISLE_OF_DORN },
			})),
			q(82234, {	-- A Floral Flair for Every Ram
				coord = { 40.2, 80.4, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/5 Crimson Charmer collected
						provider = { "o", 444085 },	-- Crimson Charmer collected
						coord = { 42.8, 74.5, ISLE_OF_DORN },
					}),
					objective(2, {	-- 0/3 Amber Blooms collected
						provider = { "o", 444083 },	-- Amber Blooms collected
						coord = { 42.7, 74.2, ISLE_OF_DORN },
					}),
				},
			}),
			q(82470, {	-- Arcane Riddles
				coord = { 30.8, 52.2, ISLE_OF_DORN },
				groups = {
					i(218454),	-- Titan Artifact (QI!)
				},
			}),
			q(81465, {	-- Artifacts Galore
				coord = { 78.4, 26.7, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/7 Titan Artifact
						providers = {
							{ "i", 218454 },	-- Titan Artifact
							{ "o", 437195 },	-- Titan Artifacts
						},
					}),
				},
			}),
			q(82448, {	-- Book It to the Library
				coord = { 25.5, 59.1, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/6 Lost tomes collected
						provider = { "o", 446148 },	-- Arcane Tome
						coord = { 30.4, 56.8, ISLE_OF_DORN },
					}),
					objective(2, {	-- 0/1 Babbling Book slain
						provider = { "n", 223852 },	-- Babbling Book
						coord = { 30.6, 57.6, ISLE_OF_DORN },
					}),
				},
			}),
			q(82456, {	-- Chew On This
				coord = { 52.1, 55.8, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/1 Hungry Ramolith mounted
						provider = { "n", 225259 },	-- Hungry Ramolith
						coord = { 52.0, 56.0, ISLE_OF_DORN },
					}),
				},
			}),
			q(81854, {	-- Coreway Maintenance Request
				coord = { 31.6, 59.3, DORNOGAL },
				groups = {
					objective(1, {	-- 0/1 Fuel added
						provider = { "o", 441294 },	-- Pile of Coal
						coord = { 39.8, 58.8, DORNOGAL },
					}),
				},
			}),
			q(82658, {	-- Drop and Go
				-- coord = { 45.2, 65.0, ISLE_OF_DORN },	-- could be wrong, all Isle of Dorn missing quest zone highlights
				groups = {
					objective(1, {	-- 0/6 Opal-Mining Tools
						providers = {
							{ "i", 224074 },	-- Opal-Mining Tools
							{ "o", 449528 },	-- Opal-Mining Tools
						},
					}),
					objective(2, {	-- 0/10 Nerubians slain
						providers = {
							{ "n", 224149 },	-- Nerubian Webspinner
							{ "n", 226458 },	-- Nerubian Kinslayer
							{ "n", 224150 },	-- Nerubian Skirmisher
							{ "n", 225702 },	-- Nerubian Swarmite
						},
						coords = {
							{ 48.2, 61.0, ISLE_OF_DORN },
							{ 45.4, 56.0, ISLE_OF_DORN },
							{ 48.2, 61.8, ISLE_OF_DORN },
							{ 45.4, 64.4, ISLE_OF_DORN },
						},
					}),
				}
			}),
			q(80395, {	-- Elemental Excavation
				coord = { 74.8, 55.1, ISLE_OF_DORN },
				groups = {
					i(218124),	-- Element Extractor (QI!)
				}
			}),
			q(82225, {	-- Excavation Extravaganza
				coord = { 61.9, 71.2, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/100% Excavation Efforts Supported
						providers = {
							{ "n", 215359 },	-- Quaking Rager
							{ "n", 215362 },	-- Condensing Sprite
							{ "n", 215363 },	-- Unbound Pebblet
							{ "n", 215360 },	-- Swarming Sandwhisper
							{ "n", 212582 },	-- Sargassum Guardian
							{ "n", 215361 },	-- Rising Tidebound
							{ "o", 443990 },	-- Titan Artifact
							{ "n", 217534 },	-- Sandres the Relicbearer
						},
					}),
				},
			}),
			q(81639, {	-- Honey Thieving Nerubians
				coord = { 78.9, 37.9, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/10 Faithful of Zirix slain
						provider = { "n", 216938 },	-- Faithful of Zirix
						coord = { 75.6, 36.6, ISLE_OF_DORN },
					}),
					objective(2, {	-- 0/8 Small Glob of Fire Honey
						providers = {
							{ "i", 211811 },	-- Small Glob of Fire Honey
							{ "o", 439463 },	-- Spilled Fire honey
						},
						coords = {
							{ 75.0, 36.5, ISLE_OF_DORN },
							{ 75.1, 38.1, ISLE_OF_DORN },
							{ 75.7, 37.7, ISLE_OF_DORN },
							{ 76.1, 36.3, ISLE_OF_DORN },
							{ 76.4, 37.1, ISLE_OF_DORN },
						},
					}),
					objective(3, {	-- 0/1 Sazh'kel slain
						provider = { "n", 221166 },	-- Sazh'kel
						coord = { 75.8, 36.6, ISLE_OF_DORN },
					}),
				},
			}),
			q(81710, {	-- Mead for the Catalog
				coord = { 77.5, 48.5, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/1 Ride the Cataloger's Disc
						provider = { "n", 221495 },	-- Cataloger's Disc
					}),
				},
			}),
			q(82455, {	-- No More Bread
				coord = { 40.0, 63.6, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/100% Sea Gull habitat cut back
						providers = {
							{ "o", 446578 },	-- Sea Gull Egg
							{ "n", 224018 },	-- Bloated Sea Gull
							{ "o", 446584 },	-- Salty Bread
						},
						coords = {
							{ 40.5, 60.5, ISLE_OF_DORN },
							{ 40.6, 60.0, ISLE_OF_DORN },
							{ 39.8, 61.4, ISLE_OF_DORN },
						},
					}),
				},
			}),
			q(82451, {	-- Preserving Plush Pals
				coord = { 32.5, 53.3, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/8 Singed Plush
						providers = {
							{ "i", 223952 },	-- Singed Plush
							{ "o", 446552 },	-- Singed Plush
						},
						coords = {
							{ 29.7, 53.3, ISLE_OF_DORN },
							{ 29.9, 51.6, ISLE_OF_DORN },
							{ 31.1, 50.8, ISLE_OF_DORN },
							{ 31.4, 54.1, ISLE_OF_DORN },
							{ 31.7, 52.2, ISLE_OF_DORN },
						},
					}),
				},
			}),
			q(81512, {	-- Props and Incense
				coord = { 66.2, 58.5, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/2 Pristine Horn
						provider = { "i", 218739 },	-- Pristine Horn
						coord = { 66.4, 56.4, ISLE_OF_DORN },
						cr = 216970,	-- Shalehorn Impaler
					}),
					objective(2, {	-- 0/6 Ashenfold
						providers = {
							{ "i", 218740 },	-- Ashenfold
							{ "o", 437254 },	-- Ashenfold
						},
						coords = {
							{ 66.0, 58.5, ISLE_OF_DORN },
							{ 66.4, 56.2, ISLE_OF_DORN },
							{ 66.9, 54.4, ISLE_OF_DORN },
							{ 67.2, 57.7, ISLE_OF_DORN },
							{ 67.5, 55.9, ISLE_OF_DORN },
							{ 67.9, 53.0, ISLE_OF_DORN },
						},
					}),
				},
			}),
			q(82237, {	-- Rising the Falls
				coord = { 56.8, 42.5, ISLE_OF_DORN },
			}),
			q(80295, {	-- Rocks, Water and Elemental Fodder
				-- coord = { 73.6, 55.1, ISLE_OF_DORN },	-- need proper coords from popup, cause wq area can be started @ 71.3, 46.4
				groups = {
					objective(1, {	-- 0/20 Living Coalesced Silt
						providers = {
							{ "i", 217343 },	-- Living Coalesced Silt
							{ "o", 413246 },	-- Elemental Silt Mound
						},
						coord = { 70.2, 54.9, ISLE_OF_DORN },
						crs = {
							213699,	-- Frenzied Tidecore
							214662,	-- Scornful Sandshoal
						},
					}),
				},
			}),
			q(81803, {	-- Skyrider Racing - Basin Bypass
				coord = { 53.5, 64.2, ISLE_OF_DORN },
			}),
			q(81799, {	-- Skyrider Racing - Dornogal Drift
				coord = { 43.5, 11.7, DORNOGAL },	-- probably gonna need to move out of here
			}),
			q(81806, {	-- Skyrider Racing - Orecreg's Doglegs
				coord = { 32.9, 74.6, ISLE_OF_DORN },
			}),
			q(81802, {	-- Skyrider Racing - Storm's Watch Survey
				coord = { 38.6, 43.6, ISLE_OF_DORN },
			}),
			q(81804, {	-- Skyrider Racing - The Wold Ways
				coord = { 62.0, 46.0, ISLE_OF_DORN },
			}),
			q(81805, {	-- Skyrider Racing - Thunderhead Trail
				coord = { 58.3, 24.9, ISLE_OF_DORN },
			}),
			q(81621, {	-- Tunnels Be Gone!
				-- coord = { 63.9, 43.1, ISLE_OF_DORN },	-- could be wrong, all Isle of Dorn missing quest zone highlights
				qi = 219284,	-- Explosive Sticks (PQI!)
				groups = {
					objective(1, {	-- 0/3 Kobold Tunnels Destroyed
						provider = { "n", 221075 },	-- Kobold Tunnel
						coord = { 64.0, 43.0, ISLE_OF_DORN },
					}),
				},
			}),
			q(81675, {	-- Water the Sheep
				coord = { 58.4, 28.0, DORNOGAL },	-- probably gonna need to move out of here
				groups = {
					objective(1, {	-- 0/8 Mosswool Sheep watered
						provider = { "n", 221413 },	-- Parched Mosswool
						coord = { 59.6, 25.0, DORNOGAL },
					}),
					objective(2, {	-- 0/10 Pests punted
						provider = { "i", 219525 },	-- Globe of Nourishment
					}),
					i(219525),	-- Globe of Nourishment (QI!)
				},
			}),
			q(81615, {	-- Wick Points
				coord = { 62.4, 45.1, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/10 Kobolds Slain
						providers = {
							{ "n", 211546 },	-- Candlelit Big-Boomer
							{ "n", 213683 },	-- Candlelit Boomer
							{ "n", 214252 },	-- Candlelit Ouchpatcher
							{ "n", 213197 },	-- Candlelit Lootsnatcher
							{ "n", 213685 },	-- Candlelit Hexthrower
							{ "n", 218213 },	-- Candlelit Blind-Hound
						},
					}),
				},
			}),
			--
			q(82355, {	-- Special Assignment: Cinderbee Surge
				coord = { 71.3, 40.7, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/100% Cinderbees subdued
						providers = {
							{ "n", 222820 },	-- Cinderbee Knight
							{ "n", 215021 },	-- Cinderbee Buzzer
							{ "n", 215023 },	-- Cinderbee Worker
							{ "n", 221126 },	-- Tephratennae
							{ "n", 222960 },	-- Gargantuan Honeyslime
							{ "n", 222976 },	-- Cinderbee Forager
							{ "n", 222846 },	-- Amber Honeyslime
							{ "n", 215024 },	-- Cinderbee Drone
						},
					}),
				},
			}),
			q(82146, {	-- Special Assignment: Cinderbee Surge
				-- coord = { x, y, ISLE_OF_DORN },
			}),
			q(81650, {	-- Special Assignment: Titanic Resurgence
				coord = { 71.7, 31.1, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/1 Eroded Titan Construct slain
						provider = { "n", 221213 },	-- Eroded Titan Construct
						coord = { 73.8, 30.4, ISLE_OF_DORN },
					}),
					objective(2, {	-- 0/1 Obtain supercharged stormrook
						provider = { "n", 221535 },	-- Stormrook
						coord = { 72.4, 30.8, ISLE_OF_DORN },
					}),
				},
			}),
			q(81649, {	-- Special Assignment: Titanic Resurgence
				coord = { 73.0, 77.2, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/1 Eroded Titan Construct slain
						provider = { "n", 221205 },	-- Eroded Titan Construct
						coord = { 70.2, 74.0, ISLE_OF_DORN },
					}),
					objective(2, {	-- 0/1 Obtain supercharged stormrook
						provider = { "n", 221533 },	-- Stormrook
						coord = { 70.2, 71.8, ISLE_OF_DORN },
					}),
				},
			}),
			q(82154, {	-- Special Assignment: Titanic Resurgence
				coord = { 73.0, 77.2, ISLE_OF_DORN },
			}),
			q(83069, {	-- Special Assignment: Titanic Resurgence
				-- coord = { x, y, ISLE_OF_DORN },
			}),
			q(83070, {	-- Special Assignment: Titanic Resurgence
				-- coord = { x, y, ISLE_OF_DORN },
			}),
			q(81647, {	-- Special Assignment: Titanic Resurgence
				coord = { 31.8, 71.3, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/1 Eroded Titan Construct slain
						provider = { "n", 221180 },	-- Eroded Titan Construct
						coord = { 29.8, 72.0, ISLE_OF_DORN },
					}),
					objective(2, {	-- 0/1 Obtain supercharged stormrook
						provider = { "n", 221531 },	-- Stormrook
						coord = { 31.4, 71.0, ISLE_OF_DORN },
					}),
				},
			}),
		}),
	}),
});
