---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(KUL_TIRAS, BORALUS, {
	timeline = { ADDED_8_0_1 },
	groups = {
		n(WORLD_QUESTS, sharedData({
			isWorldQuest = true,
		}, {
			q(52047, {	-- Against the Storm
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/100% Monastic Rituals disrupted
						providers = {
							{ "n", 136166 },	-- Brother Matthew
							{ "n", 136174 },	-- Sister Adrianna
							{ "n", 136158 },	-- Tidesage Archivist
							{ "n", 136177 },	-- Sister Celicia
							{ "n", 136110 },	-- Stormsong Loyalist
							{ "n", 139735 },	-- Tidal Scrawlings
							{ "n", 139699 },	-- Drowned Scriptures
							{ "n", 136343 },	-- K'thir Occultist
						},
					}),
				},
			}),
			q(52057, {	-- Against the Storm
				lvl = 120,
				groups = {
					objective(1, {	-- 0/100% Monastery damaged
						providers = {
							{ "n", 136166 },	-- Brother Matthew
							{ "n", 136174 },	-- Sister Adrianna
							{ "n", 136158 },	-- Tidesage Archivist
							{ "n", 136177 },	-- Sister Celicia
							{ "n", 136110 },	-- Stormsong Loyalist
							{ "n", 136343 },	-- K'thir Occultist
							{ "n", 139735 },	-- Tidal Scrawlings
							{ "n", 139699 },	-- Drowned Scriptures
						},
					}),
				},
			}),
			q(51225, {	-- Albatrocity
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/8 Terrified Civilian calmed
						provider = { "n", 136284 },	-- Terrified Civilian
						coord = { 65.6, 60.8, BORALUS },
					}),
				},
			}),
			q(51333, {	-- Anchors Aweigh!
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak with Commander Norwood
						provider = { "n", 137186 },	-- Commander Norwood
						coord = { 21.4, 79.0, BORALUS },
					}),
					objective(2, {	-- 0/8 Cannonball
						providers = {
							{ "i", 159926 },	-- Cannonball
							{ "o", 288587 },	-- Cannonball
						},
						coords = {
							{ 16.2, 89.0, BORALUS },
							{ 16.3, 86.5, BORALUS },
							{ 16.6, 90.0, BORALUS },
							{ 16.8, 84.3, BORALUS },
							{ 17.1, 87.7, BORALUS },
							{ 17.5, 85.3, BORALUS },
							{ 17.8, 89.6, BORALUS },
							{ 18.2, 83.4, BORALUS },
							{ 18.4, 87.0, BORALUS },
							{ 19.1, 85.3, BORALUS },
						},
					}),
				},
			}),
			q(53808, {	-- Crawl To Victory (Faction Assault WQ)
				races = HORDE_ONLY,
				lvl = 110,
				groups = {
					objective(1, {	-- 0/1 Acquire transport from Paratrooper Jacobs
						provider = { "n", 139776 },	-- Paratrooper Jacobs <Infiltration Specialist>
						coord = { 71.0, 49.4, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/8 Crawler Mine Parts
						providers = {
							{ "i", 164742 },	-- Crawler Mine Parts
							{ "o", 311182 },	-- Crawler Mine Parts
							{ "o", 307434 },	-- Crawler Mine Parts
						},
						coords = {
							{ 21.8, 71.0, BORALUS },
							{ 22.4, 73.4, BORALUS },
							{ 22.4, 74.5, BORALUS },
							{ 22.4, 76.8, BORALUS },
							{ 23.7, 71.5, BORALUS },
							{ 25.1, 63.4, BORALUS },
							{ 25.1, 75.5, BORALUS },
							{ 25.4, 70.3, BORALUS },
							{ 25.6, 66.4, BORALUS },
							{ 26.0, 73.6, BORALUS },
						},
					}),
					objective(3, {	-- 0/1 Use remote mine controls
						provider = { "o", 307424 },	-- Remote Mine Controls
						coord = { 24.1, 75.5, BORALUS },
					}),
				},
			}),
			q(51579, {	-- Dark Ranger Clea
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/1 Dark Ranger Clea slain
						provider = { "n", 138039 },	-- Dark Ranger Clea
						coord = { 31.4, 64.2, BORALUS },
					}),
					objective(2, {	-- 0/1 Marine Dog Tags
						provider = { "i", 160480 },	-- Marine Dog Tags
					}),
				},
			}),
			q(51577, {	-- Defending the Academy
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/100% Hold back the Horde
						providers = {
							{ "n", 138166 },	-- Fallen Marine
							{ "n", 138094 },	-- Horde Spiritcaller
							{ "n", 138136 },	-- Luske Sunmane
							{ "n", 138058 },	-- Batrider Swales
							{ "n", 138029 },	-- Deathstalker Infiltrator
							{ "n", 141472 },	-- Horde Wyvernrider
						},
					}),
					i(160480),	-- Marine Dog Tags (QI!)
				},
			}),
			q(50776, {	-- False Prophets
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/3 Disguised K'thir slain
						provider = { "n", 135233 },	-- Disguised K'thir
					}),
				},
			}),
			q(53726, {	-- Mechinations (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				lvl = 110,
				groups = {
					objective(1, {	-- 0/1 Bot Scrambler
						providers = {
							{ "i", 165841 },	-- Bot Scrambler
							{ "o", 311822 },	-- Bot Scrambler
							{ "o", 311583 },	-- Bot Scrambler
						},
					}),
					objective(2, {	-- 0/4 Siege Shredders scrambled
						provider = { "n", 144705 },	-- Siege Shredder
					}),
					objective(3, {	-- 0/8 Crawler Mines scrambled
						provider = { "n", 144994 },	-- Crawler Mine
					}),
					objective(4, {	-- 0/1 North Teleporter scrambled
						provider = { "n", 144718 },	-- Goblin Teleporter
					}),
					objective(5, {	-- 0/1 South Teleporter scrambled
						provider = { "n", 145413 },	-- Goblin Teleporter
					}),
				},
			}),
			q(53704, {	-- Not Too Sober Citizens Brigade (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				lvl = 110,
				groups = {
					objective(1, {	-- 0/1 Rusty Seafinch recruited
						provider = { "n", 145099 },	-- Rusty Seafinch
						coord = { 65.6, 60.8, BORALUS },
					}),
					objective(2, {	-- 0/1 Russel the Bard recruited
						provider = { "n", 145101 },	-- Russel the Bard
						coord = { 72.4, 69.0, BORALUS },
					}),
					objective(3, {	-- 0/1 Flynn Fairwind recruited
						provider = { "n", 146295 },	-- Flynn Fairwind
						coord = { 72.2, 61.6, BORALUS },
					}),
					objective(4, {	-- 0/1 Leeroy Jenkins recruited
						provider = { "n", 145107 },	-- Leeroy Jenkins
						coord = { 66.8, 64.0, BORALUS },
					}),
					objective(5, {	-- 0/1 Erma Milforth recruited
						provider = { "n", 145103 },	-- Erma Milforth
						coord = { 70.6, 60.0, BORALUS },
					}),
					objective(6, {	-- 0/1 Hades Prescott recruited
						provider = { "n", 145115 },	-- Hades Prescott
						coord = { 70.4, 69.6, BORALUS },
					}),
					objective(7, {	-- 0/1 Augustus Hawks recruited
						provider = { "n", 145105 },	-- Augustus Hawks
						coord = { 79.2, 74.4, BORALUS },
					}),
					objective(8, {	-- 0/1 Citybreaker Oka slain
						provider = { "n", 146826 },	-- Citybreaker Oka
						coord = { 63.6, 60.0, BORALUS },
					}),
					a(ach(13285, {	-- Upright Citizens
						i(166247, {	-- Citizens Brigade Whistle (TOY!)
							n(148048, {	-- Brigade Member
								i(163391),	-- Anchormaker
								i(156873),	-- Boozy Boot
								i(162551),	-- Jani Juice
								i(166419),	-- Kelp'thar Bubble Tea
								i(156872),	-- Loa Sweat
								i(163637),	-- Old Ironforge
								i(155907),	-- Undercity "Skull Shocker"
								i(166420),	-- Xibala Kombucha
							}),
						}),
						hqt(54400, name(HEADERS.AchCriteria, 13285.01)),	-- Russel the Bard recruited
						hqt(54401, name(HEADERS.AchCriteria, 13285.02)),	-- Flynn Fairwind recruited
						hqt(54399, name(HEADERS.AchCriteria, 13285.03)),	-- Leeroy Jenkins recruited
						crit(43718, {	-- Russel the Bard recruited
							coord = { 72.4, 68.9, BORALUS },
						}),
						crit(43719, {	-- Flynn Fairwind recruited
							coord = { 72.0, 61.6, BORALUS },
						}),
						crit(43720, {	-- Leeroy Jenkins recruited
							coord = { 66.8, 64.0, BORALUS },
						}),
					})),
				},
			}),
			q(51092, {	-- Picturesque Boralus
				races = ALLIANCE_ONLY,
				lvl = 120,
				qi = 157540,	-- Battered S.E.L.F.I.E. Camera (PQI!)
				groups = {
					objective(1, {	-- 0/1 Embassy Plaza captured
						provider = { "n", 136450 },	-- Embassy Plaza
					}),
					objective(2, {	-- 0/1 Proudmoore Keep Door captured
						provider = { "n", 136452 },	-- Proudmoore Keep Door
					}),
					objective(3, {	-- 0/1 Proudmoore Keep Steps captured
						provider = { "n", 136453 },	-- Proudmoore Keep Steps
					}),
					objective(4, {	-- 0/1 Maze Fountain captured
						provider = { "n", 136455 },	-- Maze Fountain
					}),
					objective(5, {	-- 0/1 Upper Square captured
						provider = { "n", 136456 },	-- Upper Square Fountain
					}),
					objective(6, {	-- 0/1 Admiral's Elite Guard captured
						provider = { "n", 137797 },	-- Admiral's Elite Guard
						coord = { 67.2, 36.2, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(51893, {	-- Sawtooth
				lvl = 120,
				groups = {
					objective(1, {	-- 0/1 Sawtooth slain
						provider = { "n", 139287 },	-- Sawtooth
						coord = { 79.4, 48.2, BORALUS },
					}),
				},
			}),
			q(54167, {	-- Set Sail
				races = ALLIANCE_ONLY,
				isWeekly = true,
				lvl = 110,
			}),
			q(53784, {	-- Siege Engineer Krackleboom (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				lvl = 110,
				groups = {
					objective(1, {	-- 0/1 Siege Engineer Krackleboom slain
						provider = { "n", 145161 },	-- Siege Engineer Krackleboom
						coord = { 32.2, 63.8, BORALUS },
					}),
				},
			}),
			q(51024, {	-- Supplies Needed: Akunda's Bite
				provider = { "n", 142095 },	-- Henrick Wyther <Trade Goods>
				coord = { 73.21, 11.01, BORALUS },
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Akunda's Bite
						provider = { "i", 152507 },	-- Akunda's Bite
						cr = 133870,	-- Diseased Lasher
					}),
				},
			}),
			q(51028, {	-- Supplies Needed: Blood-Stained Bone
				provider = { "n", 142095 },	-- Henrick Wyther <Trade Goods>
				coord = { 73.21, 11.01, BORALUS },
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Blood-Stained Bone
						provider = { "i", 154164 },	-- Blood-Stained Bone
						coord = { 69.6, 65.6, BORALUS },
						cr = 145457,	-- Venomous Diemetradon
					}),
				},
			}),
			q(51029, {	-- Supplies Needed: Calcified Bone
				provider = { "n", 142095 },	-- Henrick Wyther <Trade Goods>
				coord = { 73.21, 11.01, BORALUS },
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/15 Calcified Bone
						provider = { "i", 154165 },	-- Calcified Bone
					}),
				},
			}),
			q(51030, {	-- Supplies Needed: Coarse Leather
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Coarse Leather
						provider = { "i", 152541 },	-- Coarse Leather
						crs = {
							123231,	-- Sharptail Beaver
							142195,	-- Riverland Stag
						},
					}),
				},
			}),
			q(51035, {	-- Supplies Needed: Deep Sea Satin
				provider = { "n", 142095 },	-- Henrick Wyther <Trade Goods>
				coord = { 73.21, 11.01, BORALUS },
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/10 Deep Sea Satin
						providers = {
							{ "i", 152577 },	-- Deep Sea Satin
							{ "o", 205098 },	-- Ball and Chain
							{ "o", 208002 },	-- Goblin Teleporter
						},
						coords = {
							{ 37.5, 38.4, BORALUS },
							{ 28.2, 66.6, BORALUS },
						},
					}),
				},
			}),
			q(52375, {	-- Supplies Needed: Great Sea Catfish
				provider = { "n", 142095 },	-- Henrick Wyther <Trade Goods>
				coord = { 73.21, 11.01, BORALUS },
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Great Sea Catfish
						provider = { "i", 152547 },	-- Great Sea Catfish
						crs = {
							152274,	-- Bloodfin Murloc
							152883,	-- Zanj'ir Myrmidon
							154285,	-- Vengeful Highborne
						},
					}),
				},
			}),
			q(51033, {	-- Supplies Needed: Mistscale
				provider = { "n", 142095 },	-- Henrick Wyther <Trade Goods>
				coord = { 73.21, 11.01, BORALUS },
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/15 Mistscale
						provider = { "i", 153051 },	-- Mistscale
					}),
				},
			}),
			q(51017, {	-- Supplies Needed: Monelite Ore
				provider = { "n", 142095 },	-- Henrick Wyther <Trade Goods>
				coord = { 73.21, 11.01, BORALUS },
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Monelite Ore
						provider = { "i", 152512 },	-- Monelite Ore
					}),
				},
			}),
			q(52379, {	-- Supplies Needed: Redtail Loach
				provider = { "n", 142095 },	-- Henrick Wyther <Trade Goods>
				coord = { 73.21, 11.01, BORALUS },
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Redtail Loach
						provider = { "i", 152549 },	-- Redtail Loach
						crs = {
							152274,	-- Bloodfin Murloc
							152883,	-- Zanj'ir Myrmidon
							153804,	-- Chitterspine Encroacher
						},
					}),
				},
			}),
			q(51022, {	-- Supplies Needed: Riverbud
				provider = { "n", 142095 },	-- Henrick Wyther <Trade Goods>
				coord = { 73.21, 11.01, BORALUS },
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Riverbud
						provider = { "i", 152505 },	-- Riverbud
					}),
				},
			}),
			q(52376, {	-- Supplies Needed: Sand Shifter
				provider = { "n", 142095 },	-- Henrick Wyther <Trade Goods>
				coord = { 73.21, 11.01, BORALUS },
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Sand Shifter
						provider = { "i", 152543 },	-- Sand Shifter
					}),
				},
			}),
			q(51027, {	-- Supplies Needed: Sea Stalk
				provider = { "n", 142095 },	-- Henrick Wyther <Trade Goods>
				coord = { 73.21, 11.01, BORALUS },
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Sea Stalk
						provider = { "i", 152511 },	-- Sea Stalk
					}),
				},
			}),
			q(51032, {	-- Supplies Needed: Shimmerscale
				provider = { "n", 142095 },	-- Henrick Wyther <Trade Goods>
				coord = { 73.21, 11.01, BORALUS },
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Shimmerscale
						provider = { "i", 153050 },	-- Shimmerscale
						crs = {
							145457,	-- Venomous Diemetradon
							146826,	-- Citybreaker Oka
						},
					}),
				},
			}),
			q(51026, {	-- Supplies Needed: Siren's Pollen
				provider = { "n", 142095 },	-- Henrick Wyther <Trade Goods>
				coord = { 73.21, 11.01, BORALUS },
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Siren's Pollen
						providers = {
							{ "i", 152509 },	-- Siren's Pollen
							{ "o", 289311 },	-- Explosives
						},
						crs = {
							142935,	-- Pollen-Coated Swarmer
							143510,	-- Pollen-Coated Drone
						},
					}),
				},
			}),
			q(52378, {	-- Supplies Needed: Slimy Mackerel
				provider = { "n", 142095 },	-- Henrick Wyther <Trade Goods>
				coord = { 73.21, 11.01, BORALUS },
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Slimy Mackerel
						provider = { "i", 152544 },	-- Slimy Mackerel
					}),
				},
			}),
			q(51023, {	-- Supplies Needed: Star Moss
				provider = { "n", 142095 },	-- Henrick Wyther <Trade Goods>
				coord = { 73.21, 11.01, BORALUS },
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Star Moss
						provider = { "i", 152506 },	-- Star Moss
					}),
				},
			}),
			q(51021, {	-- Supplies Needed: Storm Silver Ore
				provider = { "n", 142095 },	-- Henrick Wyther <Trade Goods>
				coord = { 73.21, 11.01, BORALUS },
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/10 Storm Silver Ore
						provider = { "i", 152579 },	-- Storm Silver Ore
						crs = {
							122984,	-- Dazar'ai Colossus
							128447,	-- Stormbound Conqueror
							129436,	-- Soul-Trapped Guardian
							130635,	-- Stonefury
							133935,	-- Animated Guardian
							134739,	-- Purification Construct
							136614,	-- Infused Bedrock
							136615,	-- Azerite-Infused Elemental
							137969,	-- Interment Construct
							141727,	-- Rumbling Exile
						},
					}),
				},
			}),
			q(51031, {	-- Supplies Needed: Tempest Hide
				provider = { "n", 142095 },	-- Henrick Wyther <Trade Goods>
				coord = { 73.21, 11.01, BORALUS },
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/15 Tempest Hide
						provider = { "i", 154722 },	-- Tempest Hide
					}),
				},
			}),
			q(51034, {	-- Supplies Needed: Tidespray Linen
				provider = { "n", 142095 },	-- Henrick Wyther <Trade Goods>
				coord = { 73.21, 11.01, BORALUS },
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Tidespray Linen
						providers = {
							{ "i", 152576 },	-- Tidespray Linen
							{ "o", 205098 },	-- Ball and Chain
							{ "o", 208002 },	-- Goblin Teleporter
							{ "o", 281485 },	-- Stormsong Mead
						},
						coords = {
							{ 37.5, 38.4, BORALUS },
							{ 28.2, 66.6, BORALUS },
							{ 64.9, 83.7, BORALUS },
						},
					}),
				},
			}),
			q(52377, {	-- Supplies Needed: Tiragarde Perch
				provider = { "n", 142095 },	-- Henrick Wyther <Trade Goods>
				coord = { 73.21, 11.01, BORALUS },
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Tiragarde Perch
						provider = { "i", 152548 },	-- Tiragarde Perch
						crs = {
							152274,	-- Bloodfin Murloc
							152883,	-- Zanj'ir Myrmidon
							153804,	-- Chitterspine Encroacher
							154285,	-- Vengeful Highborne
						},
					}),
				},
			}),
			q(51025, {	-- Supplies Needed: Winter's Kiss
				provider = { "n", 142095 },	-- Henrick Wyther <Trade Goods>
				coord = { 73.21, 11.01, BORALUS },
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Winter's Kiss
						provider = { "i", 152508 },	-- Winter's Kiss
						cr = 133870,	-- Diseased Lasher
					}),
					i(157540),	-- Battered S.E.L.F.I.E. Camera (QI!)
				},
			}),
			q(50792, {	-- Taking Bribes
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/5 Dubious Guard questioned
						provider = { "n", 134847 },	-- Dubious Guard
						coord = { 64.6, 39.4, BORALUS },
					}),
				},
			}),
			q(50767, {	-- The Scrimshaw Gang
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/1 Scrimshaw Ledger
						provider = { "i", 158677 },	-- Scrimshaw Ledger
						crs = {
							134725,	-- Scrimshaw Thug
							134838,	-- Scrimshaw Footpad
							134840,	-- Scrimshaw Underboss
							135107,	-- Scrimshaw Thug
							138603,	-- Don Adams <The Don>
							151111,	-- Scrimshaw Thug
						},
					}),
					objective(2, {	-- 0/1 Don Adams slain
						provider = { "n", 138603 },	-- Don Adams <The Don>
						coord = { 55.2, 43.4, BORALUS },
					}),
				},
			}),
			q(51621, {	-- Tidal Teachings
				races = ALLIANCE_ONLY,
				lvl = 120,
			}),
			q(50958, {	-- Watch Your Wallets
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/3 Pickpocket Stopped
						provider = { "n", 134849 },	-- Scrimshaw Pickpocket
						coord = { 61.8, 41.6, BORALUS },
					}),
				},
			}),
			q(51758, {	-- Weapons Shipment
				races = ALLIANCE_ONLY,
				lvl = 50,
				groups = {
					objective(1, {	-- 0/40 Unstable Azerite Bomb
						providers = {
							{ "i", 160667 },	-- Unstable Azerite Bomb
							{ "o", 307683 },	-- Azerite Bombs
						},
					}),
				},
			}),
			q(50992, {	-- Work Order: Calcified Bone
				provider = { "n", 135808 },	-- Provisioner Fray
				coord = { 67.61, 21.81, BORALUS },
				requireSkill = SKINNING,
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/15 Calcified Bone
						provider = { "i", 154165 },	-- Calcified Bone
					}),
				},
			}),
			q(52389, {	-- Work Order: Contract: Proudmoore Admiralty
				requireSkill = INSCRIPTION,
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/3 Contract: Proudmoore Admiralty
						provider = { "i", 153661 },	-- Contract: Proudmoore Admiralty
					}),
					i(162360),	-- Technique: Contract: Proudmoore Admiralty [Rank 3] (RECIPE!)
				},
			}),
			q(52368, {	-- Work Order: Crow's Nest Scope
				requireSkill = ENGINEERING,
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/3 Crow's Nest Scope
						provider = { "i", 158212 },	-- Crow's Nest Scope
					}),
					i(162343),	-- Schematic: Crow's Nest Scope [Rank 3] (RECIPE!)
				},
			}),
			q(52355, {	-- Work Order: Enchant Weapon - Coastal Surge
				requireSkill = ENCHANTING,
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/2 Enchant Weapon - Coastal Surge
						provider = { "i", 153476 },	-- Enchant Weapon - Coastal Surge
					}),
					i(162315),	-- Formula: Enchant Weapon - Coastal Surge [Rank 3] (RECIPE!)
				},
			}),
			q(52356, {	-- Work Order: Enchant Weapon - Torrent of Elements
				requireSkill = ENCHANTING,
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/2 Enchant Weapon - Torrent of Elements
						provider = { "i", 153479 },	-- Enchant Weapon - Torrent of Elements
					}),
					i(162319),	-- Formula: Enchant Weapon - Torrent of Elements [Rank 3] (RECIPE!)
				},
			}),
			q(52363, {	-- Work Order: Incendiary Ammunition
				requireSkill = ENGINEERING,
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/3 Incendiary Ammunition
						provider = { "i", 158203 },	-- Incendiary Ammunition
					}),
					i(162321),	-- Schematic: Incendiary Ammunition [Rank 3] (RECIPE!)
				},
			}),
			q(52405, {	-- Work Order: Kubiline
				provider = { "n", 135808 },	-- Provisioner Fray
				coord = { 67.61, 21.81, BORALUS },
				requireSkill = JEWELCRAFTING,
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/5 Kubiline
						providers = {
							{ "i", 153702 },	-- Kubiline
							{ "o", 322604 },	-- Precious Geode
							{ "o", 322615 },	-- Precious Geode
							{ "o", 322619 },	-- Precious Geode
							{ "o", 281898 },	-- Dazar's Forgotten Chest
						},
					}),
				},
			}),
			q(52340, {	-- Work Order: Monel-Hardened Hoofplates
				requireSkill = BLACKSMITHING,
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/3 Monel-Hardened Hoofplates
						provider = { "i", 152812 },	-- Monel-Hardened Hoofplates
					}),
				},
			}),
			q(52339, {	-- Work Order: Monel-Hardened Stirrups
				requireSkill = BLACKSMITHING,
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/3 Monel-Hardened Stirrups
						provider = { "i", 152813 },	-- Monel-Hardened Stirrups
					}),
				},
			}),
			q(50995, {	-- Work Order: Shimmerscale
				requireSkill = SKINNING,
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Shimmerscale
						provider = { "i", 153050 },	-- Shimmerscale
						crs = {
							145457,	-- Venomous Diemetradon
							146826,	-- Citybreaker Oka
						},
					}),
				},
			}),
			q(52417, {	-- Work Order: Shimmerscale Diving Helmet
				provider = { "n", 135808 },	-- Provisioner Fray
				coord = { 67.61, 21.81, BORALUS },
				requireSkill = LEATHERWORKING,
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/3 Shimmerscale Diving Helmet
						provider = { "i", 154169 },	-- Shimmerscale Diving Helmet
					}),
				},
			}),
			q(52416, {	-- Work Order: Shimmerscale Diving Suit
				provider = { "n", 135808 },	-- Provisioner Fray
				coord = { 67.61, 21.81, BORALUS },
				requireSkill = LEATHERWORKING,
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/3 Shimmerscale Diving Suit
						provider = { "i", 154168 },	-- Shimmerscale Diving Suit
					}),
				},
			}),
			q(52392, {	-- Work Order: Ultramarine Pigment
				requireSkill = INSCRIPTION,
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Ultramarine Pigment
						provider = { "i", 153635 },	-- Ultramarine Pigment
					}),
				},
			}),
			q(50984, {	-- Work Order: Winter's Kiss
				requireSkill = HERBALISM,
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Winter's Kiss
						provider = { "i", 152508 },	-- Winter's Kiss
						cr = 133870,	-- Diseased Lasher
					}),
				},
			}),
			q(52366, {	-- Work Order: XA-1000 Surface Skimmer
				requireSkill = ENGINEERING,
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/2 XA-1000 Surface Skimmer
						provider = { "i", 153512 },	-- XA-1000 Surface Skimmer
					}),
					i(162339),	-- Schematic: XA-1000 Surface Skimmer [Rank 3] (RECIPE!)
				},
			}),
		})),
	},
});
