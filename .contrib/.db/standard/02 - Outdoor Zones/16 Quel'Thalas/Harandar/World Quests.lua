---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.HARANDAR, {
	n(WORLD_QUESTS, {
		--	sourceQuests = {
		--	},
		groups = bubbleDownFiltered({
			isWorldQuest = true,
		},FILTERFUNC_questID,{
			q(92086, {	-- A Taste of Accord
				coord = { 41.5, 24.3, MAP.MIDNIGHT.HARANDAR },
				groups = {
					objective(1, {	-- 0/4 Savory Saptor Slice
						provider = { "i", 252234 },	-- Savory Saptor Slice
						coord = { 40.2, 22.6, MAP.MIDNIGHT.HARANDAR },
						cr = 249285,	-- Salivating Saptor
					}),
					objective(2, {	-- 0/4 Sweet Beetle Wings
						provider = { "i", 252246 },	-- Sweet Beetle Wings
						coord = { 41.0, 23.4, MAP.MIDNIGHT.HARANDAR },
						cr = 248127,	-- Peckish Beetle
					}),
					objective(3, {	-- 0/4 Drifter Jelly
						provider = { "i", 252259 },	-- Drifter Jelly
						coord = { 41.0, 28.1, MAP.MIDNIGHT.HARANDAR },
						cr = 240113,	-- Delectable Root Drifter
					}),
					objective(4, {	-- 0/2 Rich Loamy Soil
						providers = {
							{ "i", 252257 },	-- Rich Loamy Soil
							{ "o", 574619 },	-- Rich Loamy Soil
						},
					}),
				},
			}),
			q(92162, {	-- A Refined Potadpalate
				coord = { 36.2, 46.1, MAP.MIDNIGHT.HARANDAR },
				groups = {
					objective(2, {	-- 0/100% Hunger sated
						providers = {
							{ "n", 250684 },	-- Delectable Dinner
							{ "n", 250742 },	-- Succulent Snack
						},
					}),
				},
			}),
			q(92582, {	-- Apply to Roots
				coord = { 41.4, 32.3, MAP.MIDNIGHT.HARANDAR },
				groups = {
					objective(1, {	-- 0/8 Verdant Stalker Sludge
						provider = { "i", 269603 },	-- Verdant Stalker Sludge
						coord = { 40.7, 27.0, MAP.MIDNIGHT.HARANDAR },
						cr = 248890,	-- Wandering Stalker
					}),
				},
			}),
			q(92119, {	-- Bitterbloom Burn Down
				coord = { 32.1, 69.5, MAP.MIDNIGHT.HARANDAR },
				groups = {
					objective(1, {	-- 0/10 Bitterbloom burned
						provider = { "o", 570674 },	-- Encroaching Bitterbloom
						coord = { 33.5, 63.5, MAP.MIDNIGHT.HARANDAR },
					}),
				},
			}),
			q(92085, {	-- Claw Enforcement
				coords = {
					{ 52.9, 52.3, MAP.MIDNIGHT.HARANDAR },
					{ 62.9, 70.4, 2576 },	-- The Den
				},
				groups = {
					objective(1, {	-- 0/1 Swift Grymlinx mounted
						provider = { "n", 251627 },	-- Swift Grimlynx
						coord = { 52.8, 52.2, MAP.MIDNIGHT.HARANDAR },
					}),
					objective(2, {	-- 0/20 Scurrying Vermin slain
						provider = { "n", 251606 },	-- Scurrying Vermin
						coord = { 52.6, 50.0, MAP.MIDNIGHT.HARANDAR },
					}),
					ach(61219),	-- No Time to Paws
				},
			}),
			q(93053, {	-- Cleaning the Den
				coord = { 47.8, 51.6, 2576 },	-- The Den
				groups = {
					objective(1, {	-- 0/8 Dried Acorn removed
						provider = { "n", 253825 },	-- Dried Acorn
						coord = { 51.6, 54.6, MAP.MIDNIGHT.HARANDAR },
					}),
				},
			}),
			q(91555, {	-- Defenders of the Vale
				coord = { 58.7, 52.8, MAP.MIDNIGHT.HARANDAR },
				groups = {
					objective(1, {	-- 0/6 Weary Defenders reinvigorated
						provider = { "n", 247648 },	-- Weary Defender
						coord = { 58.6, 50.8, MAP.MIDNIGHT.HARANDAR },
					}),
				},
			}),
			q(91490, {	-- Dousing Teldrassil
				coord = { 37.8, 29.1, MAP.MIDNIGHT.HARANDAR },
				groups = {
					objective(1, {	-- 0/18 Smoldering Fires doused
						provider = { "n", 247499 },	-- Smoldering Fire
					}),
				},
			}),
			q(91785, {	-- Ensporcelled
				coord = { 41.1, 66.0, MAP.MIDNIGHT.HARANDAR },
			}),
			q(92583, {	-- Fungicide
				coord = { 71.8, 64.4, MAP.MIDNIGHT.HARANDAR },
				groups = {
					objective(1, {	-- 0/100% Run through the Entryway
						providers = {
							{ "n", 248986 },	-- Malgar the Uprooter
							{ "n", 243776 },	-- Ingester Glorbus
							{ "n", 243780 },	-- Opportunistic Sporeglider
							{ "n", 243778 },	-- Torbrul
						},
						coords = {
							{ 47.2, 50.0, MAP.MIDNIGHT.HARANDAR },
							{ 71.8, 66.7, MAP.MIDNIGHT.HARANDAR },
							{ 71.2, 66.7, MAP.MIDNIGHT.HARANDAR },
							{ 71.7, 65.3, MAP.MIDNIGHT.HARANDAR },
						},
					}),
				},
			}),
			q(93046, {	-- Nestled Belongings
				coord = { 31.3, 85.5, MAP.MIDNIGHT.HARANDAR },
				groups = {
					objective(1, {	-- 0/4 Orweyna's Belongings found
						provider = { "n", 253808 },	-- Orweyna's Belongings
					}),
					objective(2, {	-- 0/1 Har'old
						providers = {
							{ "i", 256138 },	-- Har'old
							{ "o", 587388 },	-- Petalwing Nest
						},
						coord = { 30.2, 86.7, MAP.MIDNIGHT.HARANDAR },
					}),
					objective(3, {	-- 0/1 Wooden Spoon
						providers = {
							{ "i", 256143 },	-- Wooden Spoon
							{ "o", 587411 },	-- Petalwing Nest
						},
						coord = { 32.0, 87.5, MAP.MIDNIGHT.HARANDAR },
					}),
					objective(4, {	-- 0/1 Bone Comb
						providers = {
							{ "i", 256144 },	-- Bone Comb
							{ "o", 587412 },	-- Petalwing Nest
						},
						coord = { 33.0, 84.7, MAP.MIDNIGHT.HARANDAR },
					}),
					objective(5, {	-- 0/1 Bird Whistle
						providers = {
							{ "i", 256145 },	-- Bird Whistle
							{ "o", 587413 },	-- Petalwing Nest
						},
						coord = { 34.8, 85.5, MAP.MIDNIGHT.HARANDAR },
					}),
				},
			}),
			q(91927, {	-- Ooze Booting
				coord = { 61.2, 56.6, MAP.MIDNIGHT.HARANDAR },
				groups = {
					objective(1, {	-- 0/6 Escaping Oozes booted
						provider = { "n", 249055 },	-- Escaping Ooze
						coord = { 63.4, 57.2, MAP.MIDNIGHT.HARANDAR },
					}),
				},
			}),
			q(91937, {	-- Portraits in the Vale
				coord = { 63.4, 49.6, MAP.MIDNIGHT.HARANDAR },
				groups = {
					objective(1, {	-- 0/1 Ride Bo'ke
						provider = { "n", 249095 },	-- Bo'ke
					}),
				},
			}),
			q(92184, {	-- Potadpole Wrangling
				coord = { 67.9, 41.6, MAP.MIDNIGHT.HARANDAR },
				groups = {
					objective(1, {	-- 0/8 Potadpole captured
						provider = { "n", 250255 },	-- Frightened Potadpole
						coord = { 68.4, 38.8, MAP.MIDNIGHT.HARANDAR },
					}),
					objective(2, {	-- 0/1 Release the potatoads
						provider = { "o", 571007 },	-- Release Potadpoles
						coord = { 70.7, 38.8, MAP.MIDNIGHT.HARANDAR },
					}),
				},
			}),
			q(91582, {	-- Pruning the Lattice
				coord = { 55.0, 29.3, MAP.MIDNIGHT.HARANDAR },
				groups = {
					objective(1, {	-- 0/100% Blooming Lattice pruned
						providers = {
							{ "n", 237709 },	-- Pilfering Petalwing
							{ "n", 237655 },	-- Kazat <Prime Bloomwarden>
							{ "n", 237711 },	-- Petalchomper
							{ "n", 245659 },	-- Lattice Crawler
							{ "n", 237105 },	-- Livid Lasher
						},
					}),
				},
			}),
			q(93071, {	-- Rotten to the Core
				coord = { 46.4, 66.2, MAP.MIDNIGHT.HARANDAR },
				groups = {
					objective(1, {	-- 0/15 Decanimated fungarians slain
						providers = {
							{ "n", 246780 },	-- Decanimated Blightbringer
							{ "n", 246782 },	-- Decanimated Rotseeker
							{ "n", 246783 },	-- Decanimated Rotling
						},
						coords = {
							{ 46.5, 69.6, MAP.MIDNIGHT.HARANDAR },
							{ 45.7, 70.4, MAP.MIDNIGHT.HARANDAR },
							{ 45.0, 70.6, MAP.MIDNIGHT.HARANDAR },
						},
					}),
				},
			}),
			q(92063, {	-- Special Assignment: A Hunter's Regret
				coord = { 67.7, 37.2, MAP.MIDNIGHT.HARANDAR },
				groups = {
					objective(1, {	-- 0/1 Talk to Nu'lan
						provider = { "n", 251172 },	-- Nu'lan
						coord = { 70.8, 38.8, MAP.MIDNIGHT.HARANDAR },
					}),
					objective(2, {	-- 0/1 Dri'hara slain
						providers = {
							{ "n", 251525 },	-- Dri'hara
							{ "n", 251526 },	-- Dri'hara
						},
						coord = { 70.2, 37.0, MAP.MIDNIGHT.HARANDAR },
					}),
					objective(3, {	-- 0/1 Toa'mara slain
						providers = {
							{ "n", 251305 },	-- Toa'mara
							{ "n", 251308 },	-- Toa'mara
						},
						coord = { 70.8, 34.2, MAP.MIDNIGHT.HARANDAR },
					}),
					objective(4, {	-- 0/1 Kham'dur slain
						providers = {
							{ "n", 251544 },	-- Kham'dur
							{ "n", 251546 },	-- Kham'dur
						},
						coord = { 72.6, 34.8, MAP.MIDNIGHT.HARANDAR },
					}),
				},
			}),
			q(93013, {	-- Special Assignment: Push Back the Light
				coord = { 32.7, 77.4, MAP.MIDNIGHT.HARANDAR },
				groups = {
					objective(1, {	-- 0/1 Ride the Haranir Petalwing
						provider = { "n", 241799 },	-- Haranir Petalwing
						coord = { 33.2, 75.8, MAP.MIDNIGHT.HARANDAR },
					}),
					objective(2, {	-- 0/100% Lightbloom rutaani defeated
						providers = {
							{ "n", 237544 },	-- Lightbloom Chloroceros
							{ "n", 242944 },	-- Crazed Petalwing
							{ "n", 260287 },	-- Lightblinded Mistcaller
							{ "n", 260290 },	-- Lightblinded Grovewarden
							{ "n", 260292 },	-- Lightbloom Petalwing
							{ "n", 260286 },	-- Glimmering Thornmaw
							{ "n", 260289 },	-- Lightblinded Thornguard
							{ "n", 260291 },	-- Lightblinded Sap Spinner
							{ "n", 237543 },	-- Lightbloom Chloroceros
							{ "n", 260285 },	-- Blinding Thornmaw
							{ "n", 260288 },	-- Lightblinded Sap Weaver
							{ "n", 237498 },	-- Lightblinded Thornguard
						},
					}),
				},
			}),
			q(92062, {	-- Tending the Roots
				coord = { 35.9, 24.6, MAP.MIDNIGHT.HARANDAR },
				groups = {
					objective(1, {	-- 0/6 Withered Plant removed
						provider = { "n", 251084 },	-- Withered Plant
						coord = { 36.6, 26.0, MAP.MIDNIGHT.HARANDAR },
					}),
					objective(2, {	-- 0/8 Invasive Fungi removed
						provider = { "o", 573141 },	-- Invasive Fungi
						coord = { 36.5, 25.1, MAP.MIDNIGHT.HARANDAR },
					}),
				},
			}),
			q(91802, {	-- The Best Bites Are Bog Bugs
				coord = { 43.2, 61.3, MAP.MIDNIGHT.HARANDAR },
				qi = 260453,	-- Leech Tick (QI!)
			}),
			q(91981, {	-- To Poison and to Heal
				coord = { 43.6, 54.6, MAP.MIDNIGHT.HARANDAR },
				groups = {
					objective(1, {	-- 0/4 Healing Waters of Ahl'ua
						providers = {
							{ "i", 269022 },	-- Healing Waters of Ahl'ua
							{ "o", 539208 },	-- Healing Waters of Ahl'ua
						},
						coords = {
							{ 39.7, 53.1, MAP.MIDNIGHT.HARANDAR },
							{ 40.3, 56.3, MAP.MIDNIGHT.HARANDAR },
							{ 40.3, 56.5, MAP.MIDNIGHT.HARANDAR },
							{ 40.4, 54.4, MAP.MIDNIGHT.HARANDAR },
							{ 40.4, 54.6, MAP.MIDNIGHT.HARANDAR },
							{ 40.4, 59.7, MAP.MIDNIGHT.HARANDAR },
							{ 40.5, 54.6, MAP.MIDNIGHT.HARANDAR },
							{ 40.5, 59.7, MAP.MIDNIGHT.HARANDAR },
							{ 41.0, 52.2, MAP.MIDNIGHT.HARANDAR },
							{ 41.0, 57.9, MAP.MIDNIGHT.HARANDAR },
							{ 42.3, 52.4, MAP.MIDNIGHT.HARANDAR },
							{ 42.3, 52.5, MAP.MIDNIGHT.HARANDAR },
							{ 43.1, 54.2, MAP.MIDNIGHT.HARANDAR },
							{ 44.7, 54.1, MAP.MIDNIGHT.HARANDAR },
						},
					}),
					objective(2, {	-- 0/6 Phytogenic Poison Part
						provider = { "i", 269023 },	-- Phytogenic Poison Part
						crs = {
							244325,	-- Toxic Potatoad
							244326,	-- Toxic Potatoadling
							244338,	-- Wetland Terror
							244340,	-- Lethal Lashling
							244344,	-- Lethal Lasher
							244349,	-- Potatoad Brute
							244363,	-- Poisonous Firefly
							244371,	-- Ahl'ua Chloroceros
							244376,	-- Ahl'ua Bull
						},
					}),
				},
			}),
			q(91799, {	-- Trial of Flight
				coord = { 51.5, 76.8, MAP.MIDNIGHT.HARANDAR },
			}),
		}),
	}),
});
root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.MID, {
	m(MAP.MIDNIGHT.QUELTHALAS, {
		m(MAP.MIDNIGHT.HARANDAR, {
			n(QUESTS, {
				hqt(94390),	-- Special Assignment: A Hunter's Regret was unlocked
				hqt(94391),	-- Special Assignment: Push Back the Light was unlocked
			}),
		}),
	}),
}));
