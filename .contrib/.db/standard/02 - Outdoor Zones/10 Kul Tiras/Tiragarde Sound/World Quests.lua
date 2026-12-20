---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(KUL_TIRAS, TIRAGARDE_SOUND, {
	timeline = { ADDED_8_0_1 },
	groups = {
		n(WORLD_QUESTS, sharedData({
			lvl = { 50 },
			isWorldQuest = true,
		}, {
			--[[	raw quest list to check against
			-- Unknown
			q(48104, {	-- A Greater Challenge
				races = ALLIANCE_ONLY,
			}),
			q(47894, {	-- Jump Around
				races = ALLIANCE_ONLY,
			}),
			q(49661, {	-- Locally Sourced Eggs
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Coilscale Egg
						provider = { "i", 155660 },	-- Coilscale Egg
					}),
				},
			}),
			q(54618, {	-- Paragon of the 7th Legion
				races = ALLIANCE_ONLY,
			}),
			q(54629, {	-- Paragon of the Proudmoore Admiralty
				races = ALLIANCE_ONLY,
			}),
			q(49408, {	-- Pirate Dice
				races = ALLIANCE_ONLY,
			}),
			q(51580, {	-- Rear Admiral Hainsworth
				groups = {
					objective(1, {	-- 0/1 Received orders from Paratrooper Jacobs
						provider = { "n", 139776 },	-- Paratrooper Jacobs <Infiltration Specialist>
						coord = { 71.0, 49.4, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/1 Rear Admiral Hainsworth slain
						provider = { "n", 137983 },	-- Rear Admiral Hainsworth
						coord = { 32.0, 63.8, BORALUS },
					}),
				},
			}),
			q(49464, {	-- Saurolisk Tails
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Saurolisk Tail
						provider = { "i", 155663 },	-- Saurolisk Tail
						crs = {
							123868,	-- Lichenjaw Saurolisk
							145203,	-- Blighted Lichenjaw
						},
					}),
				},
			}),
			q(47695, {	-- Sound the Alarm
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Alluring Siren slain
						provider = { "n", 123192 },	-- Alluring Siren
						coord = { 53.6, 35.6, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(54781, {	-- UNUSED
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Stormray Fin
						provider = { "i", 248927 },	-- Stormray Fin
						coord = { 25.2, 70.4, MAP.MIDNIGHT.VOIDSTORM },
						cr = 249039,	-- Lurking Stormray
					}),
					objective(2, {	-- 0/6 Domanaar Snack Pack
						providers = {
							{ "i", 248929 },	-- Domanaar Snack Pack
							{ "o", 566083 },	-- Stormarion Supplies
							{ "o", 567209 },	-- Stormarion Supplies
						},
					}),
				},
			}),
			q(50350, {	-- We Need a Chemist
				races = ALLIANCE_ONLY,
			}),
			q(53281, {	-- Winter's Kiss Cluster
				groups = {
					objective(1, {	-- 0/1 Winter's Kiss Cluster Gathered
						provider = { "n", 143407 },	-- Winter's Kiss Cluster
						coord = { 36.4, 36.0, DRUSTVAR },
					}),
				},
			}),
			]]--
			q(53812, {	-- A Carefully Laid Trap (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Motega Bloodshield slain
						provider = { "n", 145286 },	-- Motega Bloodshield
						coord = { 77.0, 41.2, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/1 Zunjo of Sen'jin slain
						provider = { "n", 145287 },	-- Zunjo of Sen'jin
						coord = { 77.2, 41.2, TIRAGARDE_SOUND },
					}),
					objective(3, {	-- 0/1 Alsian Vistreth slain
						provider = { "n", 145292 },	-- Alsian Vistreth
						coord = { 77.2, 41.2, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(50322, {	-- A Feathery Fad
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Pristine Skyhunter Feather
						provider = { "i", 157538 },	-- Pristine Skyhunter Feather
						coord = { 77.4, 62.8, TIRAGARDE_SOUND },
						cr = 141049,	-- Tiragarde Skyhunter
					}),
					objective(2, {	-- 0/1 Rustfur Matriarch slain
						provider = { "n", 141051 },	-- Rustfur Matriarch
						coord = { 75.6, 62.2, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(53711, {	-- A Sound Defense (Faction Assault WQ)
				provider = { "n", 135808 },	-- Provisioner Fray <Proudmoore Admiralty Emissary>
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Ride the Proudmoore Gryphon to the target
						provider = { "n", 144932 },	-- Proudmoore Gryphon
						coord = { 79.6, 67.8, BORALUS },
					}),
					objective(3, {	-- 0/100% Sabotage the Horde Airship
						providers = {
							{ "n", 144928 },	-- Pressure Valve
							{ "n", 144925 },	-- Horde Supplies
							{ "n", 144823 },	-- Chief Engineer Erzog
							{ "n", 144720 },	-- Hardened Warrior
							{ "n", 144803 },	-- Bloodthirsty Crewman
							{ "n", 145153 },	-- Sharpspear Farseer
							{ "n", 144727 },	-- Cloudbreaker Shaman
							{ "n", 144810 },	-- Airship Engineer
							{ "n", 149303 },	-- Hardened Warrior
							{ "n", 144898 },	-- Captain Nashashuk <Airship Command>
						},
					}),
					objective(4, {	-- 0/1 Ride the Proudmoore Gryphon to safety
						provider = { "n", 144936 },	-- Proudmoore Gryphon
					}),
				},
			}),
			q(51385, {	-- A Supply of Stingers
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Intact Venomous Barb
						provider = { "i", 153486 },	-- Intact Venomous Barb
						coord = { 39.8, 30.2, TIRAGARDE_SOUND },
						cr = 128676,	-- Barbtail Stingray
					}),
				},
			}),
			q(51610),	-- Adhara White
			q(54295, {	-- Artillery Master Goodwin (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Artillery Master Goodwin slain
						provider = { "n", 147750 },	-- Artillery Master Goodwin
						coord = { 83.2, 40.6, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(51653),	-- Auditor Dolp
			q(52869),	-- Azerite Empowerment
			q(51586),	-- Azerite Empowerment
			q(51584),	-- Azerite Madness
			q(52874),	-- Azerite Mining
			q(51581),	-- Azerite Mining
			q(51583),	-- Azerite Wounds
			q(51652),	-- Barman Bill
			q(51666),	-- Bashmu
			q(51638),	-- Beachhead
			q(54182, {	-- Bilgewater Bash Brothers (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Grubb slain
						provider = { "n", 147061 },	-- Grubb <Bilgewater Bash Brothers>
						coord = { 84.2, 35.2, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/1 Brugg slain
						provider = { "n", 147062 },	-- Brugg <Bilgewater Bash Brothers>
						coord = { 84.2, 35.0, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(50296, {	-- Billy Goat Barber (A)
				races = ALLIANCE_ONLY,
				qi = 153596,	-- Goat Shears (PQI!)
				groups = {
					objective(1, {	-- 0/6 Goat Fur
						provider = { "i", 155681 },	-- Goat Fur
					}),
				},
			}),
			q(51671, {	-- Billy Goat Barber (H)
				races = HORDE_ONLY,
				qi = 153596,	-- Goat Shears (PQI!)
				groups = {
					objective(1, {	-- 0/6 Goat Fur
						provider = { "i", 155681 },	-- Goat Fur
					}),
				},
			}),
			q(51669),	-- Black-Eyed Bart
			q(51841),	-- Blackthorne
			q(53755, {	-- Blight and Sound (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Blight Barrels destroyed
						provider = { "o", 307029 },	-- Blight Barrel
						coord = { 77.5, 46.1, TIRAGARDE_SOUND },
					}),
					objective(3, {	-- 0/1 Stack 1
						provider = { "o", 307032 },	-- Stack of Blight Barrels
						coord = { 77.0, 46.1, TIRAGARDE_SOUND },
					}),
					objective(4, {	-- 0/1 Stack 2
						provider = { "o", 278495 },	-- Stack of Blight Barrels
						coord = { 76.9, 47.8, TIRAGARDE_SOUND },
					}),
					objective(5, {	-- 0/1 Stack 3
						provider = { "o", 307429 },	-- Stack of Blight Barrels
						coord = { 77.6, 46.6, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(51613),	-- Bloodmaw
			q(53279, {	-- Blooming Star Moss
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/1 Blooming Star Moss Gathered
						provider = { "n", 143403 },	-- Blooming Star Moss
						coord = { 32.2, 24.4, DRUSTVAR },
					}),
				},
			}),
			q(53280, {	-- Blooming Siren's Sting
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/1 Blooming Siren's Sting Gathered
						provider = { "n", 143404 },	-- Blooming Siren's Sting
						coord = { 27.2, 67.0, DRUSTVAR },
					}),
				},
			}),
			q(54281, {	-- Bombing Ballistae
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Horde invaders slain
						providers = {
							{ "n", 145012 },	-- Honorbound Berserker
							{ "n", 145029 },	-- Honorbound Summoner
							{ "n", 145017 },	-- Honorbound Axe Thrower
							{ "n", 145281 },	-- Honorbound Engineer
						},
						coords = {
							{ 81.6, 36.4, TIRAGARDE_SOUND },
							{ 83.8, 35.8, TIRAGARDE_SOUND },
							{ 84.0, 35.4, TIRAGARDE_SOUND },
							{ 82.6, 35.8, TIRAGARDE_SOUND },
						},
					}),
				},
			}),
			q(53939, {	-- Breaching Boralus (Faction Assault WQ)
				provider = { "n", 135447 },	-- Ransa Greyfeather <The Honorbound Emissary>
				races = HORDE_ONLY,
				groups = {
					objective(3, {	-- 0/100% Destroy the Alliance army
						providers = {
							{ "n", 145718 },	-- 7th Legion Stalwart
							{ "n", 145799 },	-- 7th Legion Arcanist
							{ "n", 145831 },	-- 7th Legion Crusader
							{ "n", 145833 },	-- 7th Legion Warframe
							{ "n", 145834 },	-- 7th Legion Cavalry
							{ "n", 145839 },	-- Azerite Bombs
						},
					}),
					objective(6, {	-- 0/1 Captain Briggs slain
						provider = { "n", 147072 },	-- Captain Briggs <Captain of the Guard>
						coord = { 78.0, 74.2, BORALUS },
					}),
				},
			}),
			q(52755, {	-- Bringing the Heat
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Steam Elemental slain
						provider = { "n", 129484 },	-- Steam Elemental
						coord = { 46.0, 14.8, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/1 Prince Rathaw slain
						provider = { "n", 129590 },	-- Prince Rathaw
						coord = { 48.6, 14.4, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(51665),	-- Broodmother Razora
			q(55340, {	-- Calligraphy
				races = ALLIANCE_ONLY,
			}),
			q(54257, {	-- Captain Greensails (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Captain Greensails slain
						provider = { "n", 147489 },	-- Captain Greensails
						coord = { 76.0, 39.4, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(51848),	-- Captain Wintersail
			q(51842),	-- Carla Smirk
			q(53314, {	-- Coarse Storm Silver
				requireSkill = MINING,
				groups = {
					objective(1, {	-- 0/1 Coarse Storm Silver
						provider = { "i", 163626 },	-- Coarse Storm Silver
					}),
				},
			}),
			q(51405, {	-- Corruption in the Bay
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Purge the corruption
						providers = {
							{ "n", 126656 },	-- Distorted Scaleterror
							{ "n", 126189 },	-- Mindbent Thrashneck
							{ "n", 129229 },	-- Voidtouched Bloodseeker
							{ "n", 141824 },	-- Hunting Bloodseeker
							{ "n", 126285 },	-- Corrupted Egg
						},
					}),
				},
			}),
			q(53832, {	-- Counter-Sabotage (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/6 Alliance saboteurs slain
						provider = { "n", 145410 },	-- Cloaked Saboteur
						coord = { 83.2, 36.2, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(51647, {	-- Crews of Freehold
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Bilge Rat Orders
						providers = {
							{ "i", 153680 },	-- Bilge Rat Orders
							{ "o", 278308 },	-- Irontide Recruiting Poster
						},
						coords = {
							{ 76.3, 83.7, TIRAGARDE_SOUND },
							{ 76.5, 84.8, TIRAGARDE_SOUND },
							{ 77.6, 84.7, TIRAGARDE_SOUND },
						},
						crs = {
							128991,	-- Vulpera Padfoot <The Bilge Rats>
							128994,	-- Bristleback Horker <The Bilge Rats>
							128997,	-- Brinescale Wavecaller <The Bilge Rats>
							129009,	-- Vulpera Mixologist <The Bilge Rats>
							129140,	-- Ookin Crewman <The Bilge Rats>
							129252,	-- Brinescale Gladiator <The Bilge Rats>
							176273,	-- Bristleback Horker <The Bilge Rats>
							176275,	-- Vulpera Mixologist <The Bilge Rats>
						},
					}),
					objective(2, {	-- 0/1 Cutwater Corsair Orders
						providers = {
							{ "i", 153681 },	-- Cutwater Corsair Orders
							{ "o", 278308 },	-- Irontide Recruiting Poster
						},
						coords = {
							{ 76.3, 83.7, TIRAGARDE_SOUND },
							{ 76.5, 84.8, TIRAGARDE_SOUND },
							{ 77.6, 84.7, TIRAGARDE_SOUND },
						},
						crs = {
							129013,	-- Cutwater Knife Juggler
							129025,	-- Cutwater Duelist
							129029,	-- Cutwater Reaver
							129030,	-- Cutwater Scoundrel
							129067,	-- Cutwater Card Shark
							176271,	-- Cutwater Duelist
							176276,	-- Cutwater Reaver
						},
					}),
					objective(3, {	-- 0/1 Blacktooth Bruiser Orders
						providers = {
							{ "i", 153682 },	-- Blacktooth Bruiser Orders
							{ "o", 278308 },	-- Irontide Recruiting Poster
						},
						coord = { 76.5, 84.8, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(50234, {	-- Crews of Freehold
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Bilge Rat Orders
						providers = {
							{ "i", 153680 },	-- Bilge Rat Orders
							{ "o", 278308 },	-- Irontide Recruiting Poster
						},
						coords = {
							{ 76.3, 83.7, TIRAGARDE_SOUND },
							{ 76.5, 84.8, TIRAGARDE_SOUND },
							{ 77.6, 84.7, TIRAGARDE_SOUND },
						},
						crs = {
							128991,	-- Vulpera Padfoot <The Bilge Rats>
							128994,	-- Bristleback Horker <The Bilge Rats>
							128997,	-- Brinescale Wavecaller <The Bilge Rats>
							129009,	-- Vulpera Mixologist <The Bilge Rats>
							129140,	-- Ookin Crewman <The Bilge Rats>
							129252,	-- Brinescale Gladiator <The Bilge Rats>
							176273,	-- Bristleback Horker <The Bilge Rats>
							176275,	-- Vulpera Mixologist <The Bilge Rats>
						},
					}),
					objective(2, {	-- 0/1 Cutwater Corsair Orders
						providers = {
							{ "i", 153681 },	-- Cutwater Corsair Orders
							{ "o", 278308 },	-- Irontide Recruiting Poster
						},
						coords = {
							{ 76.3, 83.7, TIRAGARDE_SOUND },
							{ 76.5, 84.8, TIRAGARDE_SOUND },
							{ 77.6, 84.7, TIRAGARDE_SOUND },
						},
						crs = {
							129013,	-- Cutwater Knife Juggler
							129025,	-- Cutwater Duelist
							129029,	-- Cutwater Reaver
							129030,	-- Cutwater Scoundrel
							129067,	-- Cutwater Card Shark
							176271,	-- Cutwater Duelist
							176276,	-- Cutwater Reaver
						},
					}),
					objective(3, {	-- 0/1 Blacktooth Bruiser Orders
						providers = {
							{ "i", 153682 },	-- Blacktooth Bruiser Orders
							{ "o", 278308 },	-- Irontide Recruiting Poster
						},
						coord = { 76.5, 84.8, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(50998, {	-- Work Order: Deep Sea Satin
				requireSkill = TAILORING,
				races = ALLIANCE_ONLY,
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
			q(53716, {	-- Eastpoint Emergency (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Wounded Grunts bandaged
						providers = {
							{ "n", 144959 },	-- 7th Legion Infantryman
							{ "n", 145178 },	-- 7th Legion Vicar
							{ "n", 146294 },	-- 7th Legion Voidcaster
							{ "n", 147236 },	-- 7th Legion Flamecaster
							{ "n", 148129 },	-- Wounded Infantryman
							{ "n", 144981 },	-- SI:7 Assassin
							{ "n", 145179 },	-- 7th Legion Infantryman
							{ "n", 147079 },	-- 7th Legion Marksman
							{ "n", 147239 },	-- 7th Legion Scout
							{ "n", 145036 },	-- 7th Legion Vicar
						},
					}),
					objective(2, {	-- 0/1 SI:7 Assassin
						provider = { "n", 145183 },	-- SI:7 Assassin
					}),
					objective(3, {	-- 0/1 Battlefield Mechanic
						provider = { "n", 147080 },	-- Battlefield Mechanic
					}),
					objective(4, {	-- 0/1 SI:7 Assassin
						provider = { "n", 147346 },	-- SI:7 Assassin
					}),
				},
			}),
			q(53877, {	-- Eastpoint Encounter (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Horde soldiers slain
						providers = {
							{ "n", 144911 },	-- Wounded Grunt
							{ "n", 145008 },	-- Honorbound Spiritcaller
							{ "n", 145180 },	-- Honorbound Shadow Hunter
							{ "n", 148185 },	-- Deathstalker Assassin
							{ "n", 144958 },	-- Honorbound Grunt
							{ "n", 145028 },	-- Honorbound Shadow Hunter
							{ "n", 145181 },	-- Honorbound Spiritcaller
							{ "n", 148212 },	-- Infested Grunt
							{ "n", 145002 },	-- Wounded Grunt
							{ "n", 145163 },	-- Honorbound Grunt
							{ "n", 147396 },	-- Honorbound Priest
							{ "n", 148513 },	-- Deathstalker Assassin
						},
					}),
				},
			}),
			q(53874),	-- End Their Vigil
			q(51311, {	-- Energizing Extract
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Pulsating Extract
						provider = { "i", 152849 },	-- Pulsating Extract
						coord = { 50.2, 23.2, TIRAGARDE_SOUND },
						cr = 127600,	-- Venomscale Slitherer
					}),
				},
			}),
			q(53951, {	-- Explosive Relief (A, Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Captain Holgresh slain
						provider = { "n", 145817 },	-- Captain Holgresh
						coord = { 81.8, 40.8, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/10 Horde soldiers slain
						providers = {
							{ "n", 144911 },	-- Wounded Grunt
							{ "n", 145008 },	-- Honorbound Spiritcaller
							{ "n", 145180 },	-- Honorbound Shadow Hunter
							{ "n", 148185 },	-- Deathstalker Assassin
							{ "n", 144958 },	-- Honorbound Grunt
							{ "n", 145028 },	-- Honorbound Shadow Hunter
							{ "n", 145181 },	-- Honorbound Spiritcaller
							{ "n", 148212 },	-- Infested Grunt
							{ "n", 145002 },	-- Wounded Grunt
							{ "n", 145163 },	-- Honorbound Grunt
							{ "n", 147396 },	-- Honorbound Priest
							{ "n", 148513 },	-- Deathstalker Assassin
						},
					}),
				},
			}),
			q(53950, {	-- Explosive Relief (H, Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Lieutenant Haas slain
						provider = { "n", 145818 },	-- Lieutenant Haas
						coord = { 81.8, 40.8, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/10 Alliance soldiers slain
						providers = {
							{ "n", 144959 },	-- 7th Legion Infantryman
							{ "n", 145178 },	-- 7th Legion Vicar
							{ "n", 146294 },	-- 7th Legion Voidcaster
							{ "n", 147236 },	-- 7th Legion Flamecaster
							{ "n", 148129 },	-- Wounded Infantryman
							{ "n", 144981 },	-- SI:7 Assassin
							{ "n", 145179 },	-- 7th Legion Infantryman
							{ "n", 147079 },	-- 7th Legion Marksman
							{ "n", 147239 },	-- 7th Legion Scout
							{ "n", 145036 },	-- 7th Legion Vicar
							{ "n", 145183 },	-- SI:7 Assassin
							{ "n", 147080 },	-- Battlefield Mechanic
						},
					}),
					o(307028, {	-- Azerite Grenades
						i(164741),	-- Unstable Azerite Grenade
					}),
				},
			}),
			q(51284, {	-- Falcon Hunt
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Hollowbeak Falcons shot down
						provider = { "i", 152643 },	-- Bola Launcher
					}),
				},
			}),
			q(54129, {	-- First Mate Malone (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 First Mate Malone slain
						provider = { "n", 146773 },	-- First Mate Malone <The Fogsail Freebooters>
						coord = { 84.6, 47.4, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(53814, {	-- First Sergeant Steelfang (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 First Sergeant Steelfang slain
						provider = { "n", 145308 },	-- First Sergeant Steelfang
						coord = { 85.8, 42.4, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(53278, {	-- Flourishing Riverbud
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/10 Flourishing Riverbud
						provider = { "i", 163595 },	-- Flourishing Riverbud
					}),
				},
			}),
			q(53277, {	-- Flourishing Sea Stalks
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/10 Flourishing Sea Stalk
						provider = { "i", 163588 },	-- Flourishing Sea Stalk
					}),
				},
			}),
			q(53875, {	-- Fogsail for a Day (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/100% Alliance supply chain disrupted
						providers = {
							{ "n", 147539 },	-- Foundry Worker
							{ "n", 147541 },	-- Foundry Guardian
							{ "n", 147542 },	-- Foundry Medic
							{ "n", 147543 },	-- Foundry Escort
							{ "n", 134328 },	-- Forgemaster Farthing
							{ "n", 147656 },	-- Foundry Commander
						},
					}),
				},
			}),
			q(52144),	-- Foundry Meltdown
			q(53076),	-- Foundry Meltdown
			q(51654),	-- Fowlmouth
			q(51662),	-- Foxhollow Skyterror
			q(53188, {	-- Frozen Freestyle
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Talk to the Penguing Sledding Barker
						provider = { "n", 131575 },	-- Pengling Sledding Barker
						coord = { 75.2, 12.0, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(53699, {	-- Gate Crashers (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Rampaging Gatecrasher slain
						provider = { "n", 144728 },	-- Rampaging Gatecrasher
						coord = { 76.8, 39.6, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(51611),	-- Ghost of the Deep
			q(52120, {	-- Gnomish Azerite Extraction
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Protect the Azerite Extractor
						providers = {
							{ "n", 123712 },	-- Azerite Gorger
							{ "n", 142064 },	-- Animated Azerite
							{ "n", 142070 },	-- Azerite Nibbler
						},
						coord = { 77.6, 58.8, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(52119, {	-- Goblin Azerite Extraction
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Protect the Azerite Extractor
						providers = {
							{ "n", 123712 },	-- Azerite Gorger
							{ "n", 142064 },	-- Animated Azerite
							{ "n", 142070 },	-- Azerite Nibbler
						},
						coord = { 77.6, 58.8, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(51318, {	-- Go for the Boat
				races = ALLIANCE_ONLY,
			}),
			q(52757),	-- Grimestone Crimes
			q(51317, {	-- Grounding the Grimestone
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Grimstone troggs slain
						providers = {
							{ "n", 125467 },	-- Grimestone Bully
							{ "n", 127150 },	-- Grimestone Chef
							{ "n", 125469 },	-- Grimestone Thrower
							{ "n", 127203 },	-- Grimestone Handler
						},
						coords = {
							{ 56.2, 17.6, TIRAGARDE_SOUND },
							{ 56.0, 17.8, TIRAGARDE_SOUND },
							{ 55.0, 17.0, TIRAGARDE_SOUND },
							{ 58.6, 16.0, TIRAGARDE_SOUND },
						},
					}),
				},
			}),
			q(50299, {	-- Gryphon Wranglin'
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Wild Gryphon wrangled
						provider = { "i", 156928 },	-- Tether Shot
					}),
				},
			}),
			q(51844),	-- Gulliver
			q(52167, {	-- Hardcore Raiders
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Defend Daelin's Gate
						providers = {
							{ "n", 131302 },	-- Irontide Pillager <Irontide Raiders>
							{ "n", 131307 },	-- Blacktooth Brute <Blacktooth Brawlers>
							{ "n", 132043 },	-- Irontide Cannoneer <Irontide Raiders>
							{ "n", 131303 },	-- Irontide Brinecaster <Irontide Raiders>
							{ "n", 131462 },	-- Blacktooth Guzzler <Blacktooth Brawlers>
							{ "n", 131304 },	-- Vulpera Padfoot <The Bilge Rats>
							{ "n", 131447 },	-- Bristleback Pounder <The Bilge Rats>
							{ "n", 131305 },	-- Brinescale Wavecaller <The Bilge Rats>
							{ "n", 131770 },	-- Vulpera Firefox <The Bilge Rats>
							{ "n", 131306 },	-- Cutwater Reaver <Cutwater Corsairs>
							{ "o", 296164 },	-- Sack of Booty
							{ "n", 142810 },	-- Inactive Harvest Thresher
						},
					}),
				},
			}),
			q(54119, {	-- Hartford Sternbach
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Hartford Sternbach slain
						provider = { "n", 146675 },	-- Hartford Sternbach
						coord = { 80.2, 37.0, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(52145, {	-- Heave-Ho!
				description = "This WQ doesn't show up on the map when active, plot waypoint to find the location!",
				coord = { 77.10, 76.25, TIRAGARDE_SOUND },
				groups = {
					objective(1, {	-- 0/1 "Sea Dog" Grog
						providers = {
							{ "i", 152667 },	-- "Sea Dog" Grog
							{ "o", 276235 },	-- &quot;Sea Dog&quot; Grog
						},
						coord = { 77.2, 76.1, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(51245, {	-- I'm a Lumberjack and I'm Okay
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/4 Entangled Lumberjack freed
						provider = { "n", 143791 },	-- Entangled Lumberjack
						coord = { 67.4, 19.4, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/8 Wicker invaders slain
						providers = {
							{ "n", 129624 },	-- Timberfang Lurker
							{ "n", 129768 },	-- Timberbough Invader
						},
						coords = {
							{ 68.6, 19.4, TIRAGARDE_SOUND },
							{ 68.0, 20.6, TIRAGARDE_SOUND },
						},
					}),
					objective(3, {	-- 0/4 Entangled Lumberjack slain
						provider = { "n", 143790 },	-- Entangled Lumberjack
						coord = { 67.6, 19.2, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(54268, {	-- Impulsive Propulsion (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Gallywix's Getaway Pack
						providers = {
							{ "i", 165942 },	-- Gallywix's Getaway Pack
							{ "o", 312155 },	-- Gallywix's Getaway Pack
						},
						coord = { 87.6, 50.7, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/5 7th Legion Marksman slain
						provider = { "n", 147079 },	-- 7th Legion Marksman
					}),
					objective(7, {	-- 0/1 Alliance Gyrocopter shot
						provider = { "n", 147697 },	-- 7th Legion Gyrocopter
					}),
				},
			}),
			q(51664),	-- Kulett the Ornery
			q(52760, {	-- Like Fish in a Barrel
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak with Eaglemaster Dawnhorn
						provider = { "n", 141578 },	-- Eaglemaster Dawnhorn <Infiltration Specialist>
						coord = { 59.2, 48.8, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/1 Commodore Rooke slain
						provider = { "n", 141747 },	-- Commodore Rooke
						coord = { 58.8, 41.6, TIRAGARDE_SOUND },
					}),
					objective(3, {	-- 0/1 Sister Price slain
						provider = { "n", 141731 },	-- Sister Price
						coord = { 58.6, 42.0, TIRAGARDE_SOUND },
					}),
					objective(4, {	-- 0/1 Chef "Crablegs" Carl slain
						provider = { "n", 141748 },	-- Chef "Crablegs" Carl
						coord = { 58.6, 41.8, TIRAGARDE_SOUND },
					}),
					objective(5, {	-- 0/10 Ship crew slain
						providers = {
							{ "n", 141594 },	-- Proudmoore Deckhand
							{ "n", 141646 },	-- Admiralty Marine
							{ "n", 141662 },	-- Proudmoore Tidesage
							{ "n", 141697 },	-- Munitions Officer
						},
						coords = {
							{ 58.0, 42.6, TIRAGARDE_SOUND },
							{ 58.6, 41.8, TIRAGARDE_SOUND },
							{ 58.8, 41.6, TIRAGARDE_SOUND },
						},
					}),
				},
			}),
			q(50295, {	-- Like Pulling Teeth (A)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/25 Intact Wendigo Tooth
						provider = { "i", 161312 },	-- Intact Wendigo Tooth
						crs = {
							129524,	-- Glacial Wendigo
							129571,	-- Savage Wendigo
							140404,	-- Gore Horn
						},
					}),
					objective(2, {	-- 0/1 Gore Horn slain
						provider = { "n", 140404 },	-- Gore Horn
						coord = { 43.4, 12.8, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(52805, {	-- Like Pulling Teeth (H)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/25 Intact Wendigo Tooth
						provider = { "i", 161312 },	-- Intact Wendigo Tooth
						crs = {
							129524,	-- Glacial Wendigo
							129571,	-- Savage Wendigo
							140404,	-- Gore Horn
						},
					}),
					objective(2, {	-- 0/1 Gore Horn slain
						provider = { "n", 140404 },	-- Gore Horn
						coord = { 43.4, 12.8, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(53759, {	-- Look Out Below! (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Use the Siege Cannon
						provider = { "n", 144930 },	-- Siege Cannon
						coord = { 78.2, 38.6, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/40 Boralus Defenders slain
						provider = { "n", 145241 },	-- Boralus Defender
					}),
				},
			}),
			q(52124),	-- Losers Weepers
			q(51670),	-- Lumberjack Sentinel
			q(51895),	-- Maison the Portable
			q(51632),	-- Make Loh Go
			q(51659),	-- Merianae
			q(54112, {	-- Mistweaver Nian (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Mistweaver Nian slain
						provider = { "n", 146651 },	-- Mistweaver Nian
						coord = { 74.4, 44.8, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(53994, {	-- Naga Attack!
				objective(1, {	-- 0/100% Repel the naga invaders
					providers = {
						{ "n", 146056 },	-- Banners Burned
						{ "n", 144817 },	-- Abyssal Eel
						{ "n", 145495 },	-- Darktide Mrrgl-gurk
						{ "n", 144769 },	-- Darktide Sorceress
						{ "n", 144777 },	-- Darktide Marauder
						{ "n", 144816 },	-- Darktide Slaver
						{ "n", 145299 },	-- Harpoon Launcher
						{ "n", 144770 },	-- Darktide Witch
						{ "n", 144778 },	-- Darktide Champion
						{ "n", 144818 },	-- Darktide Skirmisher
						{ "n", 144780 },	-- Darktide Brute
					},
				}),
				a(i(165605)),	-- Azsharan Medallion [A] (QS!)
				h(i(165668)),	-- Azsharan Medallion [H] (QS!)
			}),
			q(50315, {	-- Not On the Itinerary
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Save the Resort Guests!
						providers = {
							{ "n", 133415 },	-- Frazzled Guide
							{ "n", 133418 },	-- Terrified Guest
							{ "n", 133419 },	-- Terrified Guest
							{ "n", 133434 },	-- Sulfurous Fury
							{ "n", 128768 },	-- Hissing Swell
							{ "o", 278479 },	-- Volatile Bubble
							{ "n", 129988 },	-- Gelatinous Sulfur
						},
					}),
				},
			}),
			petbattle(q(52430, {	-- Not So Bad Down Here
				provider = { "n", 141077 },	-- Kwint
				filterID = BATTLE_PETS,
			})),
			q(51843),	-- P4-N73R4
			q(51660),	-- Pack Leader Asenya
			q(51462),	-- Paratroopers
			q(50324, {	-- Picturesque Fizzsprings Resort
				races = ALLIANCE_ONLY,
				qi = 157540,	-- Battered S.E.L.F.I.E. Camera (PQI!)
				groups = {
					objective(2, {	-- 0/1 Resort Lodge captured
						provider = { "n", 133481 },	-- Resort Lodge
					}),
					objective(4, {	-- 0/1 Secluded Spring captured
						provider = { "n", 133485 },	-- Secluded Spring
					}),
				},
			}),
			q(51090, {	-- Picturesque Norwington Estate
				races = ALLIANCE_ONLY,
				qi = 157540,	-- Battered S.E.L.F.I.E. Camera (PQI!)
				groups = {
					objective(1, {	-- 0/1 Estate Entrance captured
						provider = { "n", 136444 },	-- Estate Entrance
					}),
					objective(2, {	-- 0/1 Tall Waterfall captured
						provider = { "n", 136443 },	-- Tall Waterfall
					}),
					objective(3, {	-- 0/1 Award Podium captured
						provider = { "n", 136442 },	-- Placing Podium
					}),
					objective(4, {	-- 0/1 Lady Norwington captured
						provider = { "n", 132673 },	-- Lady Elena Norwington
						coord = { 54.0, 30.4, TIRAGARDE_SOUND },
					}),
					objective(5, {	-- 0/1 Magoo captured
						provider = { "n", 128441 },	-- Magoo
						coord = { 51.6, 25.6, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(50164, {	-- Polly Want A Cracker?
				races = ALLIANCE_ONLY,
				qi = 154878,	-- Rodrigo's Birdseed Biscuit (PQI!)
				groups = {
					objective(1, {	-- 0/6 Runaway Macaw fed
						provider = { "n", 132339 },	-- Runaway Macaw
						coord = { 76.0, 83.6, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(51646, {	-- Polly Want A Cracker?
				races = HORDE_ONLY,
				qi = 154878,	-- Rodrigo's Birdseed Biscuit (PQI!)
				groups = {
					objective(1, {	-- 0/6 Runaway Macaw fed
						provider = { "n", 132339 },	-- Runaway Macaw
						coord = { 76.0, 83.6, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(51661),	-- Raging Swell
			q(51890),	-- Ranja the Last Chillpaw
			q(51566, {	-- Resurgence of the Beast
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/10 Erupting Darkness shot down
						provider = { "n", 132115 },	-- Erupting Darkness
						coord = { 36.5, 29.0, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(53313, {	-- Rough Monelite
				requireSkill = MINING,
				groups = {
					objective(1, {	-- 0/1 Rough Monelite
						provider = { "i", 163625 },	-- Rough Monelite
					}),
				},
			}),
			q(51656),	-- Saurolisk Tamer Mugg
			q(52780),	-- Siege of Boralus: Breaking the Alliance
			q(52763),	-- Siege of Boralus: Breaking Their Ranks
			q(51626),	-- Shell Game
			q(51892),	-- Shiverscale the Toxic
			q(53331, {	-- Show-Off
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Mount Cooper
						provider = { "n", 127718 },	-- Cooper
						coord = { 51.6, 26.2, TIRAGARDE_SOUND },
					}),
					a(ach(12087)),	-- The Reining Champion
				},
			}),
			q(51463, {	-- Sky Drop Rescue
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Received orders from Paratrooper Ort
						provider = { "n", 139434 },	-- Paratrooper Ort <Infiltration Specialist>
						coord = { 67.0, 21.2, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/1 Captive Ta'dom rescued
						provider = { "n", 137751 },	-- Captive Ta'dom
						coord = { 42.6, 35.0, BORALUS },
					}),
					objective(3, {	-- 0/1 Captive Idina rescued
						provider = { "n", 137750 },	-- Captive Idina
						coord = { 40.0, 37.4, BORALUS },
					}),
					objective(4, {	-- 0/1 Captive Tanra rescued
						provider = { "n", 137747 },	-- Captive Tanra
						coord = { 39.8, 39.8, BORALUS },
					}),
					objective(5, {	-- 0/1 Captive Ortuk rescued
						provider = { "n", 137695 },	-- Captive Ortuk
						coord = { 37.4, 38.4, BORALUS },
					}),
				},
			}),
			q(49994, {	-- Sliding with Style
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Talk to the Penguing Sledding Barker
						provider = { "n", 131575 },	-- Pengling Sledding Barker
						coord = { 75.2, 12.0, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(53189, {	-- Slippery Slopes
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Talk to the Pengling Sledding Barker
						provider = { "n", 131575 },	-- Pengling Sledding Barker
						coord = { 75.2, 12.0, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(52143, {	-- Smaller Haulers
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Urchin Worker freed
						provider = { "n", 142727 },	-- Urchin Worker
						coord = { 79.8, 47.8, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/8 Ashvane Company Worker slain
						providers = {
							{ "n", 122454 },	-- Company Watchman <Ashvane Trading Co.>
							{ "n", 133327 },	-- Company Enforcer <Ashvane Trading Co.>
							{ "n", 133399 },	-- Company Fusilier <Ashvane Trading Co.>
						},
						coords = {
							{ 79.6, 49.0, TIRAGARDE_SOUND },
							{ 78.8, 45.8, TIRAGARDE_SOUND },
							{ 79.4, 48.4, TIRAGARDE_SOUND },
						},
					}),
				},
			}),
			q(53315, {	-- Smooth Platinum
				requireSkill = MINING,
				groups = {
					objective(1, {	-- 0/1 Smooth Platinum
						provider = { "i", 163627 },	-- Smooth Platinum
					}),
				},
			}),
			q(50977, {	-- Smuggler Shakedown
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Bootleg Weapon Crate
						providers = {
							{ "i", 159673 },	-- Bootleg Weapon Crate
							{ "o", 287091 },	-- Bootleg Weapon Crate
						},
						coords = {
							{ 62.4, 62.8, BORALUS },
							{ 63.7, 62.6, BORALUS },
							{ 63.8, 59.1, BORALUS },
							{ 63.9, 63.8, BORALUS },
							{ 64.8, 65.4, BORALUS },
							{ 65.4, 63.0, BORALUS },
							{ 65.9, 58.4, BORALUS },
							{ 66.1, 60.5, BORALUS },
							{ 66.3, 61.6, BORALUS },
							{ 66.4, 64.4, BORALUS },
						},
					}),
					objective(2, {	-- 0/1 Mattius "The Gun" Grubb slain
						provider = { "n", 136198 },	-- Mattius "The Gun" Grubb
						coord = { 62.6, 61.8, BORALUS },
					}),
				},
			}),
			q(52756, {	-- Snow Way Out
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Wendigo slain
						providers = {
							{ "n", 129524 },	-- Glacial Wendigo
							{ "n", 129571 },	-- Savage Wendigo
						},
						coords = {
							{ 39.8, 13.0, TIRAGARDE_SOUND },
							{ 41.4, 13.8, TIRAGARDE_SOUND },
						},
					}),
					objective(2, {	-- 0/5 Horde Scouts freed
						provider = { "n", 141548 },	-- Horde Scout
						coord = { 40.6, 14.0, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(52804, {	-- Something Stirs in the Depths
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Abyss Idol destroyed
						provider = { "n", 141782 },	-- Abyss Idol
					}),
					objective(2, {	-- 0/8 Corrupted Wildlife slain
						providers = {
							{ "n", 126189 },	-- Mindbent Thrashneck
							{ "n", 126656 },	-- Distorted Scaleterror
							{ "n", 129229 },	-- Voidtouched Bloodseeker
							{ "n", 141824 },	-- Hunting Bloodseeker
						},
						coords = {
							{ 31.6, 22.0, TIRAGARDE_SOUND },
							{ 32.6, 24.6, TIRAGARDE_SOUND },
							{ 31.8, 22.6, TIRAGARDE_SOUND },
							{ 31.4, 28.0, TIRAGARDE_SOUND },
						},
					}),
				},
			}),
			q(50421, {	-- Sparring on the Spar
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Climb the mast
						provider = { "o", 281297 },	-- Strong Rope
						coord = { 72.1, 81.3, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(51651),	-- Squacks
			q(51839),	-- Squirgle of the Depths
			q(51388, {	-- Stopping the Infestation
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Infested Cargo burned
						provider = { "o", 289363 },	-- Infested Cargo
						coord = { 37.7, 29.3, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/5 Parasitic Mindstealer slain
						provider = { "n", 125959 },	-- Parasitic Mindstealer
						coord = { 37.6, 29.6, TIRAGARDE_SOUND },
					}),
				},
			}),
			petbattle(q(52751, {	-- Strange Looking Dogs
				provider = { "n", 141479 },	-- Burly
				filterID = BATTLE_PETS,
			})),
			q(54091, {	-- Strong Arm John (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Strong Arm John slain
						provider = { "n", 146611 },	-- Strong Arm John
						coord = { 78.0, 49.2, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(52159, {	-- Swab This! (Alliance)
				races = ALLIANCE_ONLY,
			}),
			q(53196, {	-- Swab This! (Horde)
				races = HORDE_ONLY,
			}),
			q(51891),	-- Sythian the Swift
			q(51849),	-- Tempestria
			q(51894),	-- Tentulos the Drifter
			q(51655),	-- Teres
			petbattle(q(52471, {	-- That's a Big Carcass
				provider = { "n", 141292 },	-- Delia Hanako
				filterID = BATTLE_PETS,
			})),
			q(54251, {	-- The Ambassador (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Ambassador Gaines slain
						provider = { "n", 145392 },	-- Ambassador Gaines
						coord = { 79.2, 42.2, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/1 Katrianna slain
						provider = { "n", 145395 },	-- Katrianna <Ambassador Gaines' Guardian>
						coord = { 79.2, 42.2, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(51241, {	-- The Bear Witch Project
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Enthralled Ashclaw slain
						provider = { "n", 130085 },	-- Enthralled Ashclaw
						coord = { 71.6, 17.8, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(55300),	-- The Cycle of Life
			q(51406, {	-- The Lord's Hunt
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Join in the hunt!
						providers = {
							{ "n", 125347 },	-- Mudbrush Boar
							{ "n", 125327 },	-- Faintstep Stoat
							{ "n", 126455 },	-- Cragbound Fox
							{ "n", 126626 },	-- Hollowbeak Falcon
							{ "n", 126708 },	-- Noblehoof Stag
							{ "n", 126709 },	-- Noblehoof Doe
						},
					}),
				},
			}),
			q(51578, {	-- The Sea Runs Red
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Received orders from Paratrooper Jacobs
						provider = { "n", 139776 },	-- Paratrooper Jacobs <Infiltration Specialist>
						coord = { 71.0, 49.4, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/100% Academy and Alliance forces sieged
						providers = {
							{ "o", 290532 },	-- Military Documents
							{ "n", 137957 },	-- Proudmoore Cadet
							{ "n", 137920 },	-- Fleet Navigator Norrison
							{ "n", 137821 },	-- Academy Marine
							{ "n", 137823 },	-- Tidesage Officer
							{ "n", 137822 },	-- Proudmoore Captain
							{ "n", 137833 },	-- Commodore Altham
							{ "n", 140284 },	-- Academy Squallrunner
						},
					}),
				},
			}),
			q(52010, {	-- The Tendrils of Fate (A)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Sister Celicia slain
						provider = { "n", 136177 },	-- Sister Celicia
						coord = { 63.4, 88.2, BORALUS },
					}),
					objective(2, {	-- 0/1 Brother Matthew slain
						provider = { "n", 136166 },	-- Brother Matthew
						coord = { 73.6, 39.4, TIRAGARDE_SOUND },
					}),
					objective(3, {	-- 0/1 Sister Adrianna slain
						provider = { "n", 136174 },	-- Sister Adrianna
						coord = { 68.4, 75.0, BORALUS },
					}),
					objective(4, {	-- 0/6 Tidesage Archivist slain
						provider = { "n", 136158 },	-- Tidesage Archivist
						coord = { 73.6, 39.4, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(52056, {	-- The Tendrils of Fate (H)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Sister Celicia slain
						provider = { "n", 136177 },	-- Sister Celicia
						coord = { 63.4, 88.2, BORALUS },
					}),
					objective(2, {	-- 0/1 Brother Matthew slain
						provider = { "n", 136166 },	-- Brother Matthew
						coord = { 73.6, 39.4, TIRAGARDE_SOUND },
					}),
					objective(3, {	-- 0/1 Sister Adrianna slain
						provider = { "n", 136174 },	-- Sister Adrianna
						coord = { 68.4, 75.0, BORALUS },
					}),
					objective(4, {	-- 0/6 Tidesage Archivist slain
						provider = { "n", 136158 },	-- Tidesage Archivist
						coord = { 73.6, 39.4, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(51622, {	-- Tidal Teachings
				races = HORDE_ONLY,
			}),
			q(54237, {	-- Togoth Cruelarm (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Togoth Cruelarm slain
						provider = { "n", 144722 },	-- Togoth Cruelarm <Unit Commander>
						coord = { 79.2, 37.8, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(51847),	-- Tort Jaw
			q(53078, {	-- Treasure in the Tides (H)
				objective(1, {	-- 0/8 Proudmoore Supply Crate
					providers = {
						{ "i", 163099 },	-- Proudmoore Supply Crate
						{ "o", 296159 },	-- Washed Up Cargo
					},
					coords = {
						{ 86.2, 79.0, TIRAGARDE_SOUND },
						{ 87.4, 79.4, TIRAGARDE_SOUND },
						{ 87.4, 80.5, TIRAGARDE_SOUND },
						{ 87.6, 82.4, TIRAGARDE_SOUND },
						{ 87.6, 83.5, TIRAGARDE_SOUND },
						{ 88.1, 78.4, TIRAGARDE_SOUND },
						{ 89.1, 78.4, TIRAGARDE_SOUND },
						{ 90.0, 73.9, TIRAGARDE_SOUND },
						{ 90.3, 75.0, TIRAGARDE_SOUND },
						{ 90.3, 79.4, TIRAGARDE_SOUND },
					},
				}),
				objective(2, {	-- 0/6 Wailing Siren slain
					provider = { "n", 126440 },	-- Wailing Siren
					coord = { 88.0, 79.8, TIRAGARDE_SOUND },
				}),
			}),
			q(52155, {	-- Treasure in the Tides (A)
				objective(1, {	-- 0/8 Proudmoore Supply Crate
					providers = {
						{ "i", 163099 },	-- Proudmoore Supply Crate
						{ "o", 296159 },	-- Washed Up Cargo
					},
					coords = {
						{ 86.2, 79.0, TIRAGARDE_SOUND },
						{ 87.4, 79.4, TIRAGARDE_SOUND },
						{ 87.4, 80.5, TIRAGARDE_SOUND },
						{ 87.6, 82.4, TIRAGARDE_SOUND },
						{ 87.6, 83.5, TIRAGARDE_SOUND },
						{ 88.1, 78.4, TIRAGARDE_SOUND },
						{ 89.1, 78.4, TIRAGARDE_SOUND },
						{ 90.0, 73.9, TIRAGARDE_SOUND },
						{ 90.3, 75.0, TIRAGARDE_SOUND },
						{ 90.3, 79.4, TIRAGARDE_SOUND },
					},
				}),
				objective(2, {	-- 0/6 Wailing Siren slain
					provider = { "n", 126440 },	-- Wailing Siren
					coord = { 88.0, 79.8, TIRAGARDE_SOUND },
				}),
			}),
			a(q(53346, {	-- Trogg Tromping
				groups = {
					a(ach(13059)),	-- Drag Race
				},
			})),
			q(51657),	-- Twin-Hearted Construct
			petbattle(q(52455, {	-- Unbreakable
				provider = { "n", 141215 },	-- Chitara
				filterID = BATTLE_PETS,
			})),
			q(52752, {	-- Vigilant Lookouts
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Daelin's Gate Dossier
						provider = { "i", 162448 },	-- Daelin's Gate Dossier
						coord = { 54.0, 56.6, TIRAGARDE_SOUND },
						cr = 141510,	-- Commander Hallewell
					}),
					objective(2, {	-- 0/1 Vigil Hill Documents
						providers = {
							{ "i", 162449 },	-- Vigil Hill Documents
							{ "o", 293688 },	-- Vigil Hill Documents
						},
						coord = { 53.4, 57.2, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(53713, {	-- Wet Work: Bridgeport (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak with a Shadow Hunter Scout
						provider = { "n", 147381 },	-- Shadow Hunter Scout
						coord = { 76.6, 50.4, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/1 Target slain
						providers = {
							{ "n", 144791 },	-- Quartermaster Tallybolt
							{ "n", 146943 },	-- Field Marshal Yosk
							{ "n", 147084 },	-- Bryndla Frostbraid
							{ "n", 147250 },	-- Wavebreaker Xiang
							{ "n", 147001 },	-- Knight-Captain Johnny
							{ "n", 147245 },	-- Captain Cracklepants
							{ "n", 147251 },	-- Legate Favre
						},
					}),
				},
			}),
			q(52475, {	-- Where Eagles Prey (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Grizzek's Rocket Hop
						providers = {
							{ "i", 165943 },	-- Grizzek's Rocket Hop
							{ "o", 315934 },	-- Grizzek's Rocket Hop
							{ "o", 316969 },	-- Grizzek's Rocket Hop
							{ "o", 312184 },	-- Grizzek's Rocket Hop
						},
					}),
				},
			}),
			q(50983, {	-- Work Order: Akunda's Bite
				requireSkill = HERBALISM,
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Akunda's Bite
						provider = { "i", 152507 },	-- Akunda's Bite
						cr = 133870,	-- Diseased Lasher
					}),
				},
			}),
			q(52423, {	-- Work Order: Battle Flag: Phalanx Defense
				requireSkill = TAILORING,
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/2 Battle Flag: Phalanx Defense
						provider = { "i", 154706 },	-- Battle Flag: Phalanx Defense
					}),
					i(162444),	-- Pattern: Battle Flag: Phalanx Defense [Rank 3] (RECIPE!)
				},
			}),
			q(52331, {	-- Work Order: Demitri's Draught of Deception
				requireSkill = ALCHEMY,
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/3 Demitri's Draught of Deception
						provider = { "i", 152496 },	-- Demitri's Draught of Deception
					}),
					i(162257),	-- Recipe: Demitri's Draught of Deception [Rank 3] (RECIPE!)
				},
			}),
			q(52333, {	-- Work Order: Sea Mist Potion
				requireSkill = ALCHEMY,
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/3 Sea Mist Potion
						provider = { "i", 152550 },	-- Sea Mist Potion
					}),
					i(162259),	-- Recipe: Sea Mist Potion [Rank 3] (RECIPE!)
				},
			}),
			q(53772, {	-- Zagg Brokeneye (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Zagg Brokeneye slain
						provider = { "n", 145112 },	-- Zagg Brokeneye
						coord = { 76.6, 43.0, TIRAGARDE_SOUND },
					}),
				},
			}),
		})),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.BFA, {
	m(KUL_TIRAS, {
		m(TIRAGARDE_SOUND, {
			n(WORLD_QUESTS, {
				q(54953),	-- Killing Adhara White
				q(55627),	-- triggered additionally when completing the WQ to kill P4-N73R4. this is not the first-time kill tracking quest for the rare, so i'm not sure what it's for
			}),
		}),
	}),
}));
