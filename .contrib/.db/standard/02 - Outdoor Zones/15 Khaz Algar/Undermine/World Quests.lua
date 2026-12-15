---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(KHAZ_ALGAR, UNDERMINE, {
	n(WORLD_QUESTS, {
		groups = bubbleDownFiltered({
			isWorldQuest = true,
		},FILTERFUNC_questID,{
			petbattle(q(86952, {	-- Approach the Croach
				provider = { "n", 237718 },	-- Creech
				coord = { 31.8, 79.6, UNDERMINE },
			})),
			petbattle(q(86943, {	-- Drilling Down
				provider = { "n", 237701 },	-- Precision Powerdrill
				coord = { 53.4, 71.2, UNDERMINE },
			})),
			petbattle(q(86949, {	-- Loyal Crewmates
				provider = { "n", 237712 },	-- Prezly Wavecutter
				coord = { 58.2, 28.4, UNDERMINE },
			})),
			petbattle(q(86947, {	-- Tiny, Expensive, and Deadly
				provider = { "n", 237703 },	-- Baxx the Purveyor
				coord = { 40.1, 18.6, UNDERMINE },
			})),
			pvp(q(85479, {	-- Rock 'Em, Explode 'Em
				coord = { 36.6, 24.2, UNDERMINE },
			})),
			q(85497, {	-- Blown a Gasket
				coord = { 42.2, 76.7, UNDERMINE },
			}),
			q(85398, {	-- Bomb Voyage!
				coord = { 65.5, 15.2, UNDERMINE },
			}),
			q(85519, {	-- Boom and Burst
				coord = { 64.9, 70.8, UNDERMINE },
				groups = {
					objective(1, {	-- 0/15 New-To-You Mechanical Parts
						providers = {
							{ "i", 231889 },	-- New-To-You Mechanical Parts
							{ "o", 478679 },	-- Salvage Part
						},
					}),
				},
			}),
			q(85269, {	-- Boom Balloon
				coord = { 37.0, 30.8, UNDERMINE },
				groups = {
					objective(1, {	-- 0/1 Rooftop Teleporter used
						provider = { "o", 508718 },	-- Rooftop Teleporter used
						coord = { 37.4, 33.7, UNDERMINE },
					}),
					objective(2, {	-- 0/1 Party Bazooka taken
						provider = { "n", 232787 },	-- Party Bazooka
					}),
					objective(3, {	-- 0/10 Rogue Balloons burst
						provider = { "n", 232792 },	-- Rogue Balloon
						coord = { 36.8, 34.2, UNDERMINE },
					}),
				},
			}),
			q(85263, {	-- Boomball
				coord = { 66.0, 60.3, UNDERMINE },
			}),
			q(85527, {	-- Buccaneer Bonzai
				coord = { 68.8, 81.5, UNDERMINE },
				groups = {
					objective(1, {	-- 0/1 "Mighty Steed" mounted
						provider = { "n", 236264 },	-- Mighty Steed
						coord = { 67.4, 72.4, UNDERMINE },
					}),
					objective(3, {	-- 0/12 Stink bombs dropped on "Bloodsail Buccaneers"
						providers = {
							{ "n", 236248 },	-- "Bloodsail Buccaneer"
							{ "n", 236555 },	-- "Bloodsail Buccaneer"
						},
						coords = {
							{ 66.8, 71.8, UNDERMINE },
							{ 68.2, 74.6, UNDERMINE },
						},
					}),
				},
			}),
			q(85399, {	-- Caddyshock
				coord = { 69.7, 81.6, UNDERMINE },
				groups = {
					objective(1, {	-- 0/8 Berserk Caddy-Matic knocked down
						providers = {
							{ "n", 233643 },	-- Berserk Caddy-Matic
							{ "n", 233704 },	-- Berserk Caddy-Matic
						},
						coords = {
							{ 66.2, 59.6, UNDERMINE },
							{ 76.6, 64.4, UNDERMINE },
						},
					}),
				},
			}),
			q(85428, {	-- Code Violations
				coord = { 34.8, 28.0, UNDERMINE },
				groups = {
					objective(2, {	-- 0/100% Building code violations identified or pests slain
						providers = {
							{ "n", 234253 },	-- Well-Fed Croach
							{ "n", 234292 },	-- Nesting Rat
						},
						coords = {
							{ 33.2, 22.2, UNDERMINE },
							{ 33.6, 24.6, UNDERMINE },
						},
					}),
					i(232989),	-- S4F3-T Inspectors (QI!)
				},
			}),
			q(85270, {	-- Cold as Ice
				coord = { 39.2, 31.5, UNDERMINE },
				groups = {
					objective(1, {	-- 0/1 Anti-Anti-Freeze Shredder mounted
						provider = { "n", 234977 },	-- Anti-Anti-Freeze Shredder
						coord = { 31.0, 33.4, UNDERMINE },
					}),
					objective(2, {	-- 0/100% Targets frozen
						providers = {
							{ "n", 234978 },	-- Freezie Flamingo
							{ "n", 234981 },	-- Freeze-Resistant Flearoach
							{ "n", 235685 },	-- Anti-Anti-Freeze Test Subject
							{ "n", 240184 },	-- Anti-Anti-Freeze Test Subject
						},
						coords = {
							{ 32.6, 42.4, UNDERMINE },
							{ 31.4, 47.4, UNDERMINE },
							{ 30.2, 35.4, UNDERMINE },
							{ 32.6, 42.2, UNDERMINE },
						},
					}),
				},
			}),
			q(84955, {	-- Contraband Banned
				coord = { 23.7, 51.2, UNDERMINE },
			}),
			q(84948, {	-- Contract Work
				coord = { 42.9, 52.3, UNDERMINE },
				-- This one is 'forge a pact'?
				groups = {
					i(234281),	-- Undermine Cartel Work
				},
			}),
			-- Under Rares
			-- Darkfuse Precipitant
			q(85524, {	-- Disarming the Darkfuse
				coord = { 43.7, 27.0, UNDERMINE },
				groups = {
					objective(1, {	-- 0/100% Darkfuse slain
						providers = {
							{ "n", 225851 },	-- Darkfuse Enforcer
							{ "n", 225853 },	-- Darkfuse Harasser
							{ "n", 225854 },	-- Darkfuse Oppressor
							{ "n", 225852 },	-- Darkfuse Growler
						},
						coords = {
							{ 50.6, 41.4, UNDERMINE },
							{ 48.6, 41.0, UNDERMINE },
							{ 51.4, 34.0, UNDERMINE },
							{ 54.6, 30.6, UNDERMINE },
						},
					}),
				},
			}),
			q(85467, {	-- Dumpster Fire
				coord = { 51.6, 88.6, UNDERMINE },
				groups = {
					objective(1, {	-- 0/8 Dumpster Fire extinguished
						provider = { "n", 237458 },	-- Dumpster Fire
						coord = { 52.6, 83.0, UNDERMINE },
					}),
				},
			}),
			q(84994, {	-- Evidence of Effect
				coord = { 45.6, 48.8, UNDERMINE },
				groups = {
					objective(1, {	-- 0/1 Ride the Rocketboard
						provider = { "n", 231246 },	-- Rocketboard
					}),
				},
			}),
			q(85427, {	-- Explosive Expiration
				coord = { 58.1, 88.9, UNDERMINE },
			}),
			q(85473, {	-- Extra! Extra!
				coord = { 36.5, 79.6, UNDERMINE },
			}),
			q(85498, {	-- Firework It
				coord = { 48.5, 51.4, UNDERMINE },
				groups = {
					objective(1, {	-- 0/12 Malfunctioning Drones destroyed
						provider = { "n", 233032 },	-- Malfunctioning Drone
						coord = { 52.8, 47.0, UNDERMINE },
					}),
				},
			}),
			q(84971, {	-- For Love of Grog
				coord = { 44.6, 78.4, UNDERMINE },
				groups = {
					objective(1, {	-- 0/30 Citrus Acid
						provider = { "i", 229407 },	-- Citrus Acid
						crs = {
							225430,	-- Acidic Salvage
							226984,	-- Cuisine Competitor
							240060,	-- Cuisine Competitor
						},
					}),
				},
			}),
			q(85515, {	-- Free Samples!
				coord = { 27.8, 45.5, UNDERMINE },
				groups = {
					objective(1, {	-- 0/8 Sample Potions given
						provider = { "i", 231900 },	-- Sample Potion
					}),
					i(231900),	-- Sample Potion (QI!)
				},
			}),
			q(85500, {	-- Hazardous Waste
				coord = { 56.6, 30.4, UNDERMINE },
				groups = {
					objective(1, {	-- 0/10 Depleted Hotrod Battery
						providers = {
							{ "i", 232054 },	-- Depleted Hotrod Battery
							{ "o", 479594 },	-- Depleted Hotrod Battery
						},
					}),
					objective(2, {	-- 0/6 Electro-Gland
						provider = { "i", 232053 },	-- Electro-Gland
						coord = { 66.6, 23.8, UNDERMINE },
						cr = 227645,	-- Marina Zapper
					}),
				},
			}),
			q(85396, {	-- Heaps o' Scrap
				coord = { 44.2, 78.6, UNDERMINE },
				groups = {
					i(231022),	-- Bits o' Scrap (QI!)
					i(231164),	-- Goblin Grapnel (QI!)
					o(475990),	-- Junk Pile
					o(475987),	-- Pile 'o' Scrap
				},
			}),
			q(85466, {	-- Hob or Cold
				coord = { 43.7, 75.7, UNDERMINE },
			}),
			q(85514, {	-- If They're Not Using It...
				coord = { 48.7, 49.3, UNDERMINE },
				groups = {
					objective(1, {	-- 0/20 Useful Trash
						provider = { "i", 231894 },	-- Useful Trash
					}),
					i(231898),	-- Industrial-Grade Makeup Remover (QI!)
					i(231895),	-- Leftover Mocktail (QI!)
					i(231897),	-- Rusted Coin (QI!)
					i(231896),	-- Unused Jar (QI!)
					o_repeated({
						o(478435),	-- Waiting Garbage Can
						o(478436),	-- Waiting Garbage Can
						o(478437),	-- Waiting Garbage Can
						o(478438),	-- Waiting Garbage Can
					}),
				},
			}),
			q(85402, {	-- In The Heights
				coord = { 53.0, 45.1, UNDERMINE },
			}),
			q(85472, {	-- It's Free Reagents!
				coord = { 54.6, 85.6, UNDERMINE },
			}),
			q(84929, {	-- Lifeguard On Duty
				coord = { 56.6, 32.7, UNDERMINE },
				groups = {
					objective(1, {	-- 0/8 Struggling Swimmer aided
						provider = { "n", 231016 },	-- Struggling Swimmer
						coord = { 60.6, 28.6, UNDERMINE },
					}),
				},
			}),
			q(85474, {	-- Rat Pack Attack
				coord = { 36.6, 59.2, UNDERMINE },
				groups = {
					objective(1, {	-- 0/12 Litter Nibblers Slain
						providers = {
							{ "n", 230611 },	-- Litter Nibbler
							{ "n", 230612 },	-- Littler Litter Nibbler
						},
						coords = {
							{ 26.0, 57.0, UNDERMINE },
							{ 29.6, 58.2, UNDERMINE },
						},
					}),
				},
			}),
			q(85499, {	-- One Goblin's Trash
				coord = { 68.5, 63.5, UNDERMINE },
				groups = {
					objective(1, {	-- 0/8 Defunct Boomball collected
						provider = { "n", 233068 },	-- Defunct Boomball
					}),
				},
			}),
			q(84995, {	-- Pictures! Pictures of Undermine!
				coord = { 42.1, 52.1, UNDERMINE },
				groups = {
					objective(1, {	-- 0/1 Ride the Rocketboard
						provider = { "n", 231243 },	-- Rocketboard
					}),
				},
			}),
			q(85268, {	-- Pow-Arr Wash Simulator
				coord = { 65.4, 12.7, UNDERMINE },
				groups = {
					objective(1, {	-- 0/1 Water Cannon entered
						provider = { "n", 232293 },	-- Water Cannon
						coord = { 65.4, 12.8, UNDERMINE },
					}),
					objective(2, {	-- 0/100% Oily Octopus cleaned
						providers = {
							{ "o", 475326 },	-- Barnacles
							{ "o", 475859 },	-- Barnacles
							{ "o", 475860 },	-- Barnacles
							{ "o", 475861 },	-- Barnacles
							{ "o", 475862 },	-- Barnacles
						},
					}),
				},
			}),
			q(85528, {	-- Recrewtment
				coord = { 39.5, 45.8, UNDERMINE },
				groups = {
					objective(1, {	-- 0/8 Blackwater Free Trials offered
						provider = { "n", 236603 },	-- Blackwater Free Trial
						coord = { 37.6, 45.8, UNDERMINE },
					}),
				},
			}),
			q(85400, {	-- Reduce, Re-ooze, Recycle
				coord = { 36.6, 59.2, UNDERMINE },
				groups = {
					objective(1, {	-- 0/8 Oozing Barrels broken
						provider = { "n", 234407 },	-- Oozing Barrel
						coord = { 38.0, 72.0, UNDERMINE },
					}),
				},
			}),
			q(85512, {	-- Rooting Out Counterfeits
				coord = { 26.9, 71.8, UNDERMINE },
				groups = {
					objective(1, {	-- 0/3 Knock-off Potion destroyed
						provider = { "o", 478439 },	-- Knock-off Potion destroyed
						coord = { 31.4, 61.8, UNDERMINE },
					}),
					objective(2, {	-- 0/6 Counterfeit Potion-Maker slain
						provider = { "n", 232991 },	-- Counterfeit Potion-Maker
						coord = { 35.8, 67.6, UNDERMINE },
					}),
				},
			}),
			q(85518, {	-- Scalper Scum
				coord = { 49.9, 33.1, UNDERMINE },
				groups = {
					objective(1, {	-- 0/8 Scalpers dispersed
						provider = { "n", 234122 },	-- Demolition Scalper
						coord = { 50.4, 30.0, UNDERMINE },
					}),
					objective(2, {	-- 0/6 Resold Goods
						providers = {
							{ "i", 232922 },	-- Resold Goods
							{ "o", 500203 },	-- Resold Goods
						},
					}),
				},
			}),
			q(85526, {	-- Scum Bag
				coord = { 36.2, 66.5, UNDERMINE },
			}),
			q(85390, {	-- Sunrise Sudser
				coord = { 59.5, 38.7, UNDERMINE },
				groups = {
					objective(1, {	-- 0/100% Oil cleaned
						providers = {
							{ "n", 232414 },	-- Oily Beachgoer
							{ "n", 232271 },	-- Oil Patch
						},
						coord = { 59.8, 31.4, UNDERMINE },
					}),
				},
			}),
			q(85513, {	-- Underrider Grease
				coord = { 47.1, 55.7, UNDERMINE },
				groups = {
					objective(1, {	-- 0/12 Grease Residue
						providers = {
							{ "i", 231893 },	-- Grease Residue
							{ "o", 290129 },	-- War Supply Crate
							{ "o", 290129 },	-- War Supply Crate
							{ "o", 290129 },	-- War Supply Crate
							{ "o", 290129 },	-- War Supply Crate
						},
						crs = {
							228863,	-- Underrider Pillager
							230626,	-- Underrider Roadhog
							230665,	-- Underrider Pyromaniac
							230731,	-- Underrider Brawler
						},
					}),
				},
			}),
			q(85397, {	-- What Plants Crave
				coord = { 65.2, 59.4, UNDERMINE },
			}),
			-- Racings
			q(85925, {	-- Breakneck Racing - Breakneck Bolt
				coord = { 24.8, 51.1, UNDERMINE },
			}),
			q(85927, {	-- Breakneck Racing - Casino Cruise
				coord = { 39.8, 52.7, UNDERMINE },
			}),
			q(85926, {	-- Breakneck Racing - Junkyard Jaunt
				coord = { 43.2, 76.8, UNDERMINE },
			}),
			q(85928, {	-- Breakneck Racing - Sandy Scuttle
				coord = { 46.5, 43.7, UNDERMINE },
			}),
			q(85107, {	-- Skyrider Racing - Rags to Riches Rush
				coord = { 25.9, 41.7, UNDERMINE },
			}),
			q(85106, {	-- Skyrider Racing - Scrapshop Shot
				coord = { 39.7, 12.2, UNDERMINE },
			}),
			q(85104, {	-- Skyrider Racing - Skyrocketing Sprint
				coord = { 38.4, 29.8, UNDERMINE },
			}),
			q(85105, {	-- Skyrider Racing - The Heaps Leap
				coord = { 34.8, 75.3, UNDERMINE },
			}),
			-- Special Assignments
			q(85487, {	-- Special Assignment: Boom! Headshot!
				coord = { 38.4, 52.0, UNDERMINE },
				groups = {
					objective(1, {	-- 0/1 Use the Rooftop Teleporter
						provider = { "o", 504338 },	-- Use the Rooftop Teleporter
						coord = { 35.8, 52.2, UNDERMINE },
					}),
				},
			}),
			q(85488, {	-- Special Assignment: Security Detail
				coord = { 57.9, 45.1, UNDERMINE },
			}),
		}),
	}),
});
