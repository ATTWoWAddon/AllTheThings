---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(DRAGON_ISLES, THALDRASZUS, {
	timeline = { ADDED_10_0_2_LAUNCH },
	groups = {
		n(WORLD_QUESTS, {
			sourceQuests = {
				71232,	-- Renown of the Dragon Isles
				DF_ACCOUNT_CAMPAIGN_QUEST,
			},
			groups = sharedData({
				isWorldQuest = true,
			}, {
				q(70160, {	-- Alchemical Thesis Defense
					coord = { 62.3, 36.9, THALDRASZUS },
					groups = {
						objective(2, {	-- 0/5 Evil You slain
							provider = { "n", 194313 },	-- Evil You
							coord = { 62.8, 36.6, THALDRASZUS },
						}),
					},
				}),
				q(70442, {	-- Banquet Battle
					coord = { 50.9, 68.2, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/1 Table flipped
							provider = { "n", 195214 },	-- Flipped Table
						}),
						objective(3, {	-- 0/1 Unshielded Professor Intinosa splattered
							provider = { "n", 195354 },	-- Professor Intinosa <Master of Illusions>
							coord = { 58.2, 42.8, THALDRASZUS },
						}),
					},
				}),
				q(70369, {	-- Blasting the Past
					coord = { 57.3, 83.4, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/1 Timewalker Scroll used
							provider = { "o", 380920 },	-- Timewalker Scrolls
							coord = { 57.2, 81.1, THALDRASZUS },
						}),
						objective(2, {	-- 0/14 Time-Lost Enemies slain
							providers = {
								{ "n", 187232 },	-- Time-Lost Bladewing
								{ "n", 187264 },	-- Time-Lost Briarback
								{ "n", 187540 },	-- Time-Lost Mudskipper
								{ "n", 191374 },	-- Time-Lost Warcaller
								{ "n", 187239 },	-- Time-Lost Sunseeker
								{ "n", 187265 },	-- Time-Lost Geomancer
							},
						}),
						objective(3, {	-- 0/2 Time-Lost Champions slain
							providers = {
								{ "n", 187244 },	-- Time-Lost Destroyer
								{ "n", 187677 },	-- Time-Lost Murhulk
								{ "n", 195322 },	-- Qu'ruk the Time-Lost
								{ "n", 187266 },	-- Time-Lost Chieftain
							},
							coords = {
								{ 57.6, 84.6, THALDRASZUS },
								{ 58.2, 86.0, THALDRASZUS },
								{ 57.2, 85.2, THALDRASZUS },
								{ 57.4, 81.0, THALDRASZUS },
							},
						}),
					},
				}),
				pvp(q(71225, {	-- Blown Through Wind: Rhuzast
					coord = { 53.0, 40.2, THALDRASZUS },
				})),
				q(70073, {	-- Bluefeather Banners
					coord = { 50.9, 68.2, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/10 Banners planted
							provider = { "n", 194744 },	-- [DND] Banner Target
						}),
					},
				}),
				q(71160, {	-- Depth Charge
					coord = { 49.9, 59.4, THALDRASZUS },
					groups = {
						i(200561),	-- Deepwater Lure (QI!)
					},
				}),
				q(72090, {	-- Disrupting the Primalist Plan
					coord = { 61.5, 50.0, THE_PRIMALIST_FUTURE },
					groups = {
						objective(2, {	-- 0/100% Disrupt the Primalist threat
							providers = {
								{ "n", 197092 },	-- Atarakis <The Stormer>
								{ "n", 197091 },	-- Razook <The Tidal Fury>
								{ "n", 194794 },	-- Restless Icicle
								{ "n", 195838 },	-- Cragsworn Stoneshaper
								{ "n", 199795 },	-- Rimebound Froststalker
								{ "n", 200757 },	-- Rimebound Colossus
								{ "n", 201151 },	-- Stormbound Colossus
								{ "n", 195816 },	-- Restless Pebble
								{ "n", 195839 },	-- Cragsworn Conqueror
								{ "n", 199800 },	-- Stormbound Striker
								{ "n", 201147 },	-- Cragsworn Colossus
								{ "n", 201153 },	-- Stormbound Reaver
							},
						}),
					},
				}),
				q(69949, {	-- Extermination
					coord = { 61.5, 27.5, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/100% Exterminate Pests or Kill Players
							provider = { "n", 197665 },	-- Scythid Gloomhunter
							coord = { 59.8, 29.4, THALDRASZUS },
						}),
					},
				}),
				q(70224, {	-- Fetid Threat
					coord = { 56.1, 30.8, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/100% Disrupt the Encampment
							provider = { "o", 380511 },	-- Weapon Rack
							coord = { 56.6, 29.2, THALDRASZUS },
						}),
					},
				}),
				q(72029, {	-- Fishing Frenzy!
					coord = { 57.3, 66.7, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/12 Fresh Fish Steak
							provider = { "i", 198350 },	-- Fresh Fish Steak
							crs = {
								194342,	-- Spawning Thresher <Lunker>
								197883,	-- Baby Thresher <Lunker>
								200038,	-- Spawning Thresher <Lunker>
							},
						}),
					},
				}),
				q(71181, {	-- Forgotten Grotto Relics
					coord = { 58.7, 36.8, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/100% Collect Titan Relics
							providers = {
								{ "o", 382060 },	-- Titan Chest
								{ "o", 382077 },	-- Watcher Arm
								{ "o", 382074 },	-- Watcher Head
								{ "o", 382062 },	-- Watcher Leg
								{ "o", 382061 },	-- Titan Urn
								{ "o", 382076 },	-- Titan Urn
								{ "o", 382063 },	-- Titan Orb
							},
						}),
					},
				}),
				q(70602, {	-- History Lesson: War of the Shifting Sands
					coord = { 58.2, 36.2, THALDRASZUS },
					groups = {
						objective(2, {	-- 0/10 Minions of the Past slain
							providers = {
								{ "n", 195651 },	-- Silithid Drone
								{ "n", 195652 },	-- Silithid Guardian
							},
							coord = { 58.2, 35.4, THALDRASZUS },
						}),
					},
				}),
				q(71205, {	-- Hydro Tuskarr
					coord = { 53.6, 41.5, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/1 Choose Watergliders from Instructor
							provider = { "n", 199504 },	-- Watergliding Instructor
							coord = { 54.6, 39.8, THALDRASZUS },
						}),
						objective(2, {	-- 0/15 Eclipse Sturgeon
							provider = { "n", 197435 },	-- Eclipse Sturgeon
						}),
					},
				}),
				petbattle(q(74794, {	-- Right Twice a Day
					coord = { 60.63, 59.74, THALDRASZUS },
					timeline = { ADDED_10_0_7 },
				})),
				q(71156, {	-- Rebel Concerns
					coord = { 46.2, 52.2, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/100% Disrupt the Encampment
							providers = {
								{ "n", 195039 },	-- Rebel Bruiser
								{ "n", 195062 },	-- Rebel Incinerator
								{ "n", 195215 },	-- Rebel Bruiser
								{ "n", 195609 },	-- Rebel Collier
								{ "n", 195058 },	-- Rebel Bruiser
								{ "n", 195063 },	-- Rebel Conjurer
								{ "n", 195605 },	-- Rebel Collier
								{ "n", 195610 },	-- Rebel Collier
								{ "n", 195059 },	-- Rebel Bruiser
								{ "n", 195064 },	-- Rebel Mender
								{ "n", 195607 },	-- Rebel Collier
								{ "n", 195060 },	-- Rebel Mender
							},
						}),
						objective(2, {	-- 0/1 Scalewatch Cage Key
							provider = { "i", 201379 },	-- Scalewatch Cage Key
						}),
					},
				}),
				q(70066, {	-- Reclaiming the Hold
					coord = { 58.8, 57.1, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/100% Forces eliminated
							providers = {
								{ "n", 193664 },	-- Ancient Protector
								{ "n", 198385 },	-- Fragmented Energy
								{ "n", 193244 },	-- Titan Defense Matrix
								{ "n", 192694 },	-- Custodial Protector
								{ "n", 198343 },	-- Malfunctioning Protector
								{ "n", 192703 },	-- Forge-Keep Custodian
								{ "n", 192699 },	-- Forge-Keep Overseer
								{ "n", 192700 },	-- Forge-Keep Sentinel
								{ "n", 192702 },	-- Menial Attendant
								{ "n", 192696 },	-- Tyrhold Watcher
							},
						}),
					},
				}),
				q(70934, {	-- Salamanther's Embrace
					coord = { 54.7, 39.7, THALDRASZUS },
				}),
				q(71164, {	-- Stolen Bandages
					coord = { 45.4, 58.9, THALDRASZUS },
				}),
				q(70111, {	-- Temple Treasures
					coord = { 51.0, 58.5, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/8 Titan Temple Relic
							providers = {
								{ "i", 198443 },	-- Titan Temple Relic
								{ "o", 379239 },	-- Titan Temple Relic
							},
							coords = {
								{ 48.0, 56.4, THALDRASZUS },
								{ 48.0, 61.4, THALDRASZUS },
								{ 48.1, 58.1, THALDRASZUS },
								{ 48.4, 60.1, THALDRASZUS },
								{ 49.1, 57.9, THALDRASZUS },
								{ 49.6, 59.8, THALDRASZUS },
								{ 50.2, 57.1, THALDRASZUS },
								{ 50.3, 58.5, THALDRASZUS },
								{ 51.1, 59.6, THALDRASZUS },
								{ 52.1, 57.0, THALDRASZUS },
							},
						}),
					},
				}),
				q(70072, {	-- Time-Lost and Found
					coord = { 58.2, 80.0, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/8 Time-Lost Relic
							providers = {
								{ "i", 198564 },	-- Time-Lost Relic
								{ "o", 380482 },	-- Time-Lost Relic
								{ "o", 380480 },	-- Time-Lost Relic
								{ "o", 380447 },	-- Time-Lost Relic
								{ "o", 380481 },	-- Time-Lost Relic
								{ "o", 380483 },	-- Time-Lost Relic
							},
							coords = {
								{ 56.0, 82.6, THALDRASZUS },
								{ 57.1, 83.4, THALDRASZUS },
								{ 57.2, 80.4, THALDRASZUS },
								{ 57.3, 84.7, THALDRASZUS },
								{ 57.8, 81.7, THALDRASZUS },
								{ 57.9, 86.0, THALDRASZUS },
								{ 58.3, 77.3, THALDRASZUS },
								{ 59.1, 79.0, THALDRASZUS },
								{ 60.1, 78.0, THALDRASZUS },
								{ 58.3, 85.0, THALDRASZUS },
							},
						}),
						objective(2, {	-- 0/8 Time-Lost Possession
							provider = { "i", 198597 },	-- Time-Lost Possession
						}),
						i(198649),	-- Time-Lost Possession (QI!)
						i(198601),	-- Time-Lost Relic (QI!)
						i(198602),	-- Time-Lost Relic (QI!)
					},
				}),
				petbattle(q(71166, {	-- The Oldest Dragonfly
					coord = { 39.6, 73.4, THALDRASZUS },
				})),
				petbattle(q(74792, {	-- They're Full of Stars!
					coord = { 55.97, 40.54, THALDRASZUS },
					timeline = { ADDED_10_0_7 },
				})),
				q(70057, {	-- Thieving Tarasek
					coord = { 56.2, 68.7, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/10 Stolen Dragonscale Supplies
							provider = { "i", 198349 },	-- Stolen Dragonscale Supplies
							crs = {
								187426,	-- Embertooth Scavenger
								187445,	-- Embertooth Pooltender
								188948,	-- Embertooth Harvester
							},
						}),
						objective(2, {	-- 0/1 Captivating Cap
							provider = { "i", 197928 },	-- Captivating Cap
						}),
					},
				}),
				petbattle(q(71180, {	-- You Have to Start Somewhere
					coord = { 56.3, 49.2, THALDRASZUS },
				})),
				--[[
				q(70934, {	-- Salamanther's Embrace
					coord = { 54.9, 35.7, THALDRASZUS },
				}),
				]]--
			}),
		}),
	},
});
