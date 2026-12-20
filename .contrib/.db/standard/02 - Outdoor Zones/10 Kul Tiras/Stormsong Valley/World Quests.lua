---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(KUL_TIRAS, STORMSONG_VALLEY, {
	timeline = { ADDED_8_0_1 },
	groups = {
		n(WORLD_QUESTS, sharedData({
				lvl = { 50 },
				isWorldQuest = true,
		}, {
			--[[	raw quest list to check against
			q(53283, {	-- Flourishing Sea Stalks
				groups = {
					objective(1, {	-- 0/10 Flourishing Sea Stalk
						provider = { "i", 163588 },	-- Flourishing Sea Stalk
					}),
				},
			}),
			q(52115, {	-- In the Shadow of the Kraken
				groups = {
					objective(1, {	-- 0/1 Stormrider Telmin slain
						provider = { "n", 139930 },	-- Stormrider Telmin
						coord = { 81.4, 58.2, STORMSONG_VALLEY },
					}),
				},
			}),
			]]--
			q(52180, {	-- A Brennadam Shame
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Defend Brennadam
						providers = {
							{ "n", 129749 },	-- Rampaging Grunt
							{ "n", 134426 },	-- Sapper Technician
							{ "n", 138125 },	-- Tank Engineer
							{ "n", 129753 },	-- Bloodthirsty Headhunter
							{ "n", 137621 },	-- Wind Rider Bombardier
							{ "n", 140493 },	-- Veteran Commando
							{ "n", 140494 },	-- Grizzled Berserker
							{ "n", 103512 },	-- Sapper Charge
						},
					}),
				},
			}),
			q(52935, {	-- A New Era
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Souls recovered
						provider = { "i", 155919 },	-- Dead Ringer
					}),
					objective(2, {	-- 0/8 Anchor of Binding destroyed
						provider = { "n", 142214 },	-- Anchor of Binding
						coord = { 64.2, 58.4, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52936, {	-- A New Era
				groups = {
					objective(1, {	-- 0/1 Plague Barrel Sack
						providers = {
							{ "i", 162627 },	-- Plague Barrel Sack
							{ "o", 294086 },	-- Plague Barrel Sack
						},
					}),
					objective(2, {	-- 0/12 Stormsong forces slain
						providers = {
							{ "n", 130006 },	-- Stormsong Loyalist
							{ "n", 131163 },	-- Initiate Wright
							{ "n", 131166 },	-- Initiate Evans
							{ "n", 130008 },	-- Stormsong Marshal
							{ "n", 131165 },	-- Initiate Clarke
							{ "n", 134055 },	-- Tidesage Initiate
						},
					}),
				},
			}),
			q(51855, {	-- A Pirate's Life For Me
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/10 Irontide Key
						provider = { "i", 160895 },	-- Irontide Key
					}),
				},
			}),
			q(52940, {	-- Arms Deal
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Stormfused Weapon
						providers = {
							{ "i", 162629 },	-- Stormfused Weapon
							{ "o", 294119 },	-- Thundershot Rifle
							{ "o", 294120 },	-- Abyssal Spear
							{ "o", 294121 },	-- Tidal Blade
							{ "o", 294122 },	-- Harpoons
						},
						coords = {
							{ 69.7, 51.6, STORMSONG_VALLEY },
							{ 68.1, 50.8, STORMSONG_VALLEY },
							{ 69.0, 50.5, STORMSONG_VALLEY },
							{ 69.6, 50.3, STORMSONG_VALLEY },
						},
						crs = {
							130039,	-- Brinebrawn Cannoneer
							130531,	-- Shipwright Turncoat
							139571,	-- Stormfused Strikesmith
						},
					}),
				},
			}),
			q(52140, {	-- A Thorny Problem
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Clear the fields
						providers = {
							{ "n", 132226 },	-- Briarback Kraultender
							{ "n", 132207 },	-- Bramble Pod
							{ "n", 129806 },	-- Grasping Thorns
							{ "n", 129750 },	-- Briarback Skirmisher
							{ "n", 140629 },	-- Vine-Wrapped Farmer
						},
					}),
				},
			}),
			q(52236, {	-- A Thorny Problem
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Clear the fields
						providers = {
							{ "n", 132226 },	-- Briarback Kraultender
							{ "n", 132207 },	-- Bramble Pod
							{ "n", 129806 },	-- Grasping Thorns
							{ "n", 129750 },	-- Briarback Skirmisher
							{ "n", 140629 },	-- Vine-Wrapped Farmer
						},
					}),
				},
			}),
			q(54647, {	-- Ale Intent (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Aleforged Warbringer activated
						provider = { "n", 148608 },	-- Aleforged Warbringer
						coord = { 48.4, 23.4, STORMSONG_VALLEY },
					}),
					objective(3, {	-- 0/100% Mag'har forces slain
						providers = {
							{ "n", 148612 },	-- Smoldering Warder
							{ "n", 148664 },	-- Mag'har Grunt
							{ "n", 148672 },	-- Tenacious Garnrider
							{ "n", 148663 },	-- Darkcaster Mystic
							{ "n", 148670 },	-- Thunderous Grappler
							{ "n", 148668 },	-- Raging Cragstomper
							{ "n", 148666 },	-- Iron Wargronn
						},
					}),
				},
			}),
			petbattle(q(52165, {	-- Automated Chaos
				provider = { "n", 140315 },	-- Eddie Fixit
				coord = { 36.61, 33.61, STORMSONG_VALLEY },
				filterID = BATTLE_PETS,
			})),
			q(52986, {	-- A Wicked Vessel
				groups = {
					objective(1, {	-- 0/1 Tidal Kris
						providers = {
							{ "i", 162650 },	-- Tidal Kris
							{ "o", 294176 },	-- Tidal Kris
						},
					}),
					objective(2, {	-- 0/15 K'thir slain
						providers = {
							{ "n", 130098 },	-- Risen Cultist
							{ "n", 134999 },	-- Brother Halsey
							{ "n", 135071 },	-- Drowned Convert
							{ "n", 134954 },	-- K'thir Seacaller
							{ "n", 135000 },	-- Abyssal Corruptor
						},
					}),
				},
			}),
			q(52871, {	-- Azerite Empowerment
				groups = {
					objective(1, {	-- 0/1 Herald Zaxuthril slain
						provider = { "n", 141985 },	-- Herald Zaxuthril
						coord = { 72.2, 52.0, STORMSONG_VALLEY },
					}),
				},
			}),
			q(51617, {	-- Azerite Empowerment
				groups = {
					objective(1, {	-- 0/1 Tidesage Morris slain
						provider = { "n", 138332 },	-- Tidesage Morris
						coord = { 70.8, 85.6, STORMSONG_VALLEY },
					}),
				},
			}),
			q(51618, {	-- Azerite Madness
				groups = {
					objective(1, {	-- 0/100% Absorb Azerite from defeated elementals
						providers = {
							{ "n", 136285 },	-- Enslaved Murloc
							{ "n", 136550 },	-- Charged Sentinel
							{ "n", 137132 },	-- Hexbound Familiar
							{ "n", 137161 },	-- Frothing Tideblood
							{ "n", 138343 },	-- Irontide Opportunist
							{ "n", 136299 },	-- War Crawg
							{ "n", 136556 },	-- Returned Raptor
							{ "n", 137138 },	-- Trained Tusker
							{ "n", 137657 },	-- Conjured Horror
							{ "n", 136548 },	-- War Krolusk
							{ "n", 137152 },	-- Company Watchdog <Ashvane Trading Co.>
							{ "n", 138171 },	-- Company Worker <Ashvane Trading Co.>
						},
					}),
				},
			}),
			q(51644, {	-- Azerite Mining
				groups = {
					objective(1, {	-- 0/100% Azerite recovered
						providers = {
							{ "n", 136278 },	-- General Zaviul
							{ "n", 137133 },	-- Wicker Golem
							{ "n", 137553 },	-- General Krathax
							{ "n", 138347 },	-- Captain Bertson <Irontide Raiders>
							{ "n", 136305 },	-- Hunter A'kos
							{ "n", 137140 },	-- Hulking Charger
							{ "n", 137773 },	-- Ku'shif the Cruel
							{ "n", 137151 },	-- Taskmaster Zaleev <Ashvane Trading Co.>
							{ "n", 138244 },	-- Briarwood Bulwark
							{ "n", 136277 },	-- Vilescale Brute
							{ "n", 136547 },	-- Sethrak Warbringer
							{ "n", 137146 },	-- Company Fusilier <Ashvane Trading Co.>
						},
					}),
				},
			}),
			q(52873, {	-- Azerite Mining
				groups = {
					objective(1, {	-- 0/100% Azerite recovered
						providers = {
							{ "n", 136278 },	-- General Zaviul
							{ "n", 137133 },	-- Wicker Golem
							{ "n", 137553 },	-- General Krathax
							{ "n", 138347 },	-- Captain Bertson <Irontide Raiders>
							{ "n", 136305 },	-- Hunter A'kos
							{ "n", 137140 },	-- Hulking Charger
							{ "n", 137773 },	-- Ku'shif the Cruel
							{ "n", 137151 },	-- Taskmaster Zaleev <Ashvane Trading Co.>
							{ "n", 138244 },	-- Briarwood Bulwark
							{ "n", 136277 },	-- Vilescale Brute
							{ "n", 136547 },	-- Sethrak Warbringer
							{ "n", 137146 },	-- Company Fusilier <Ashvane Trading Co.>
						},
					}),
				},
			}),
			q(51623, {	-- Azerite Wounds
				groups = {
					objective(1, {	-- 0/5 Azeroth wounds healed
						provider = { "n", 136306 },	-- Azerite Wound
					}),
				},
			}),
			q(51639, {	-- Beachhead
				groups = {
					objective(1, {	-- 0/1 Speak to Scrollsage Nola
						provider = { "n", 144355 },	-- Scrollsage Nola
						coord = { 30.4, 56.8, STORMSONG_VALLEY },
					}),
				},
			}),
			q(54442, {	-- Beast Tamer Watkins (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Beast Tamer Watkins slain
						provider = { "n", 148075 },	-- Beast Tamer Watkins
						coord = { 35.0, 60.4, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52330, {	-- Beehemoth
				cr = 134147,	-- Beehemoth
				groups = {
					objective(1, {	-- 0/1 Beehemoth slain
						provider = { "n", 134147 },	-- Beehemoth
						coord = { 66.2, 74.8, STORMSONG_VALLEY },
					}),
					i(160459, {	-- Apiarist's Stingproof Belt
						bonusID = 4803,	-- WQ Bonus ID
					}),
				},
			}),
			q(52865, {	-- Blockade Runner
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Stormsong blockaders routed
						providers = {
							{ "n", 137985 },	-- Stormsong Sentinel
							{ "n", 137987 },	-- Stormsong Inspector
						},
						coords = {
							{ 57.6, 85.4, STORMSONG_VALLEY },
							{ 58.2, 84.2, STORMSONG_VALLEY },
						},
					}),
				},
			}),
			q(53286, {	-- Blooming Siren's Sting
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/1 Blooming Siren's Sting Gathered
						provider = { "n", 143404 },	-- Blooming Siren's Sting
						coord = { 27.2, 67.0, DRUSTVAR },
					}),
				},
			}),
			q(53285, {	-- Blooming Star Moss
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/1 Blooming Star Moss Gathered
						provider = { "n", 143403 },	-- Blooming Star Moss
						coord = { 32.2, 24.4, DRUSTVAR },
					}),
				},
			}),
			q(53288, {	-- Overgrown Anchor Weed
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/1 Overgrown Anchor Weed
						provider = { "i", 163601 },	-- Overgrown Anchor Weed
					}),
				},
			}),
			q(52045, {	-- Boarder Patrol
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Ride an Ornery Battleboar
						provider = { "n", 134542 },	-- Ornery Battleboar
					}),
					objective(2, {	-- 0/50 Briarback quilboar slain
						providers = {
							{ "n", 134229 },	-- Briarback Thorn-Witch
							{ "n", 134693 },	-- Briarback Soldier
							{ "n", 134697 },	-- Briarback Brute
						},
						coords = {
							{ 44.2, 75.4, STORMSONG_VALLEY },
							{ 46.0, 69.2, STORMSONG_VALLEY },
							{ 47.6, 68.4, STORMSONG_VALLEY },
						},
					}),
				},
			}),
			q(52063, {	-- Boarder Patrol
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Ride an Ornery Battleboar
						provider = { "n", 134542 },	-- Ornery Battleboar
					}),
					objective(2, {	-- 0/50 Briarback quilboar slain
						providers = {
							{ "n", 134229 },	-- Briarback Thorn-Witch
							{ "n", 134693 },	-- Briarback Soldier
							{ "n", 134697 },	-- Briarback Brute
						},
						coords = {
							{ 44.2, 75.4, STORMSONG_VALLEY },
							{ 46.0, 69.2, STORMSONG_VALLEY },
							{ 47.6, 68.4, STORMSONG_VALLEY },
						},
					}),
				},
			}),
			q(52071, {	-- Briarback Mountain
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Stormsong Supplies
						providers = {
							{ "i", 161123 },	-- Stormsong Supplies
							{ "o", 292557 },	-- Stormsong Supplies
						},
						coords = {
							{ 42.2, 76.3, STORMSONG_VALLEY },
							{ 42.4, 75.1, STORMSONG_VALLEY },
							{ 42.6, 78.9, STORMSONG_VALLEY },
							{ 43.6, 78.4, STORMSONG_VALLEY },
							{ 44.6, 74.7, STORMSONG_VALLEY },
							{ 44.7, 77.1, STORMSONG_VALLEY },
							{ 44.8, 79.0, STORMSONG_VALLEY },
							{ 45.8, 75.3, STORMSONG_VALLEY },
							{ 45.8, 80.3, STORMSONG_VALLEY },
							{ 46.2, 77.1, STORMSONG_VALLEY },
						},
					}),
					objective(2, {	-- 0/8 Battle-Piglets borrowed
						provider = { "n", 134014 },	-- Grazing Battle-Piglet
						coord = { 46.0, 77.6, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52117, {	-- Briarback Mountain
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Stormsong Supplies
						providers = {
							{ "i", 161123 },	-- Stormsong Supplies
							{ "o", 292557 },	-- Stormsong Supplies
						},
						coords = {
							{ 42.2, 76.3, STORMSONG_VALLEY },
							{ 42.4, 75.1, STORMSONG_VALLEY },
							{ 42.6, 78.9, STORMSONG_VALLEY },
							{ 43.6, 78.4, STORMSONG_VALLEY },
							{ 44.6, 74.7, STORMSONG_VALLEY },
							{ 44.7, 77.1, STORMSONG_VALLEY },
							{ 44.8, 79.0, STORMSONG_VALLEY },
							{ 45.8, 75.3, STORMSONG_VALLEY },
							{ 45.8, 80.3, STORMSONG_VALLEY },
							{ 46.2, 77.1, STORMSONG_VALLEY },
						},
					}),
					objective(2, {	-- 0/8 Battle-Piglets borrowed
						provider = { "n", 134014 },	-- Grazing Battle-Piglet
						coord = { 46.0, 77.6, STORMSONG_VALLEY },
					}),
				},
			}),
			q(51828, {	-- Burning the Legion
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/10 7th Legion Forces slain
						providers = {
							{ "n", 139084 },	-- 7th Legion Tinker
							{ "n", 139087 },	-- 7th Legion Marine
							{ "n", 139129 },	-- 7th Legion Infiltrator
						},
						coords = {
							{ 50.8, 26.6, STORMSONG_VALLEY },
							{ 50.4, 26.0, STORMSONG_VALLEY },
							{ 51.2, 25.2, STORMSONG_VALLEY },
						},
					}),
					objective(2, {	-- 0/5 Barricade burned
						provider = { "o", 291106 },	-- Barricade
						coord = { 50.7, 24.4, STORMSONG_VALLEY },
					}),
					objective(3, {	-- 0/1 Commander Alvingham slain
						provider = { "n", 139141 },	-- Commander Alvingham
						coord = { 50.4, 25.4, STORMSONG_VALLEY },
					}),
				},
			}),
			q(55341, {	-- Calligraphy
				races = ALLIANCE_ONLY,
			}),
			q(53857, {	-- Cap'n Gorok (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Cap'n Gorok slain
						provider = { "n", 145415 },	-- Cap'n Gorok
						coord = { 37.6, 47.6, STORMSONG_VALLEY },
					}),
				},
			}),
			q(51782, {	-- Captain Razorspine
				groups = {
					objective(1, {	-- 0/1 Captain Razorspine slain
						provider = { "n", 130897 },	-- Captain Razorspine
						coord = { 47.2, 65.6, STORMSONG_VALLEY },
					}),
				},
			}),
			petbattle(q(52325, {	-- Captured Evil
				provider = { "n", 141046 },	-- Leana Darkwind
				filterID = BATTLE_PETS,
			})),
			q(53106, {	-- Censership
				i(163212),	-- Cleansing Thurible (QI!)
			}),
			q(53343, {	-- Censership
				i(163212),	-- Cleansing Thurible (QI!)
			}),
			q(52882, {	-- Controlled Burn
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Rewired Harvester slain
						provider = { "n", 130131 },	-- Rewired Harvester
						coord = { 62.4, 64.8, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52310, {	-- Corrupted Tideskipper
				groups = {
					objective(1, {	-- 0/1 Corrupted Tideskipper slain
						provider = { "n", 139968 },	-- Corrupted Tideskipper
						coord = { 66.6, 50.8, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52004, {	-- Counter Intelligence
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/4 Stormwind Operative slain
						provider = { "n", 139525 },	-- Stormwind Operative <SI:7>
						coord = { 45.4, 46.0, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/1 Huntress Arnithal slain
						provider = { "n", 139518 },	-- Huntress Arnithal
						coord = { 46.0, 45.8, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52306, {	-- Croaker
				groups = {
					objective(1, {	-- 0/1 Croaker slain
						provider = { "n", 140938 },	-- Croaker
						coord = { 62.8, 32.8, STORMSONG_VALLEY },
					}),
				},
			}),
			q(51901, {	-- Crushtacean
				groups = {
					objective(1, {	-- 0/1 Crushtacean slain
						provider = { "n", 136183 },	-- Crushtacean
						coord = { 51.4, 55.4, STORMSONG_VALLEY },
					}),
				},
			}),
			q(51777, {	-- Dagrus the Scorned
				groups = {
					objective(1, {	-- 0/1 Dagrus the Scorned slain
						provider = { "n", 134897 },	-- Dagrus the Scorned
						coord = { 67.8, 40.0, STORMSONG_VALLEY },
					}),
				},
			}),
			q(51778, {	-- Deepfang
				provider = { "n", 139385 },	-- Deepfang
				groups = {
					objective(1, {	-- 0/1 Deepfang slain
						provider = { "n", 139385 },	-- Deepfang
						coord = { 52.8, 51.4, STORMSONG_VALLEY },
					}),
				},
			}),
			q(53804, {	-- Dinomancer Zakuru (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Dinomancer Zakuru slain
						provider = { "n", 145278 },	-- Dinomancer Zakuru
						coord = { 34.6, 57.8, STORMSONG_VALLEY },
					}),
				},
			}),
			q(53318, {	-- Ductile Platinum
				requireSkill = MINING,
				groups = {
					objective(1, {	-- 0/1 Ductile Platinum
						provider = { "i", 163630 },	-- Ductile Platinum
					}),
				},
			}),
			q(51981, {	-- Earthcaller's Abode
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Earthcaller Gulgort slain
						provider = { "n", 134775 },	-- Earthcaller Gulgort
						coord = { 50.0, 56.0, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/7 Restless Stone slain
						provider = { "n", 134966 },	-- Restless Stone
						coord = { 46.8, 53.2, STORMSONG_VALLEY },
					}),
					objective(3, {	-- 0/5 Binding Crystals Destroyed
						provider = { "n", 139451 },	-- Binding Crystals
					}),
				},
			}),
			q(51996, {	-- Earthcaller's Abode
				groups = {
					objective(1, {	-- 0/1 Earthcaller Gulgort slain
						provider = { "n", 134775 },	-- Earthcaller Gulgort
						coord = { 50.0, 56.0, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/7 Restless Stone slain
						provider = { "n", 134966 },	-- Restless Stone
						coord = { 46.8, 53.2, STORMSONG_VALLEY },
					}),
					objective(3, {	-- 0/5 Binding Crystals Destroyed
						provider = { "n", 139451 },	-- Binding Crystals
					}),
				},
			}),
			q(53027, {	-- Edge of Glory
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/25 Abyssal forces slain
						providers = {
							{ "n", 137188 },	-- Twisted Current
							{ "n", 137202 },	-- Fallen Hullwarden
							{ "n", 137215 },	-- Abyssal Zealot
							{ "n", 137189 },	-- Charged Gale
							{ "n", 137212 },	-- Abyssal Prophet
							{ "n", 142516 },	-- Brother Haines
						},
					}),
				},
			}),
			q(53878, {	-- Emergency Extrication (Faction Assault WQ)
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
			q(52947, {	-- Ettin Outta Here
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Talk to Marie Davenport
						providers = {
							{ "n", 136419 },	-- Ettin Stoneflinger
							{ "n", 136421 },	-- Ettin Earthcrusher
							{ "n", 142276 },	-- Throgg
						},
						coords = {
							{ 36.6, 72.4, STORMSONG_VALLEY },
							{ 35.2, 72.4, STORMSONG_VALLEY },
							{ 39.4, 76.0, STORMSONG_VALLEY },
						},
					}),
				},
			}),
			q(52972, {	-- Favored Grandchild
				races = ALLIANCE_ONLY,
				groups = {
					i(159781),	-- Mountain Goat Milk (QI!)
					i(162647),	-- Pristine Razorclaw Pelt (QI!)
				},
			}),
			q(52011, {	-- Fiendish Fields (A)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Pilot the Repaired Farmhand
						provider = { "n", 132297 },	-- Repaired Farmhand
						coord = { 51.6, 66.0, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/18 Razorspine Thornling slain
						provider = { "n", 132204 },	-- Razorspine Thornling
						coord = { 49.8, 65.0, STORMSONG_VALLEY },
					}),
					objective(3, {	-- 0/12 Grasping Thorns slain
						provider = { "n", 132206 },	-- Grasping Thorns
						coord = { 49.2, 65.2, STORMSONG_VALLEY },
					}),
					objective(4, {	-- 0/1 Razorspine Planterror slain
						provider = { "n", 139577 },	-- Razorspine Planterror
						coord = { 48.8, 64.6, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52064, {	-- Fiendish Fields (H)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Seize the Repaired Farmhand
						provider = { "n", 132297 },	-- Repaired Farmhand
						coord = { 51.6, 66.0, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/18 Razorspine Thornling slain
						provider = { "n", 132204 },	-- Razorspine Thornling
						coord = { 49.8, 65.0, STORMSONG_VALLEY },
					}),
					objective(3, {	-- 0/12 Grasping Thorns slain
						provider = { "n", 132206 },	-- Grasping Thorns
						coord = { 49.2, 65.2, STORMSONG_VALLEY },
					}),
					objective(4, {	-- 0/1 Razorspine Planterror slain
						provider = { "n", 139577 },	-- Razorspine Planterror
						coord = { 48.8, 64.6, STORMSONG_VALLEY },
					}),
				},
			}),
			q(53715, {	-- Firewarden Viton Darkflare
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Firewarden Viton Darkflare slain
						provider = { "n", 144915 },	-- Firewarden Viton Darkflare
						coord = { 49.6, 49.0, STORMSONG_VALLEY },
					}),
				},
			}),
			q(51781, {	-- Foreman Scripps
				groups = {
					objective(1, {	-- 0/1 Foreman Scripps slain
						provider = { "n", 131404 },	-- Foreman Scripps
						coord = { 64.4, 65.8, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52179, {	-- Fortified Resistance
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Defend Fort Daelin
						providers = {
							{ "n", 135404 },	-- Zeth'jir Shatterer
							{ "n", 135402 },	-- Zeth'jir Enchantress
							{ "n", 129972 },	-- Shoalbreach Lance
							{ "n", 130822 },	-- Zeth'jir Enthraller
							{ "n", 131084 },	-- Zeth'jir Tideguard
							{ "n", 131778 },	-- Zeth'jir Undertow
							{ "n", 130823 },	-- Zeth'jir Tidemaiden
							{ "n", 131085 },	-- Zeth'jir Tidelord
							{ "n", 129980 },	-- Abyssal Eel
							{ "o", 292807 },	-- Zeth'jir Banner
						},
					}),
				},
			}),
			a(q(53768, {	-- Furious Fracas (Faction Assault WQ)
				pvp(ach(13429)),	-- Azerfighter
			})),
			h(q(53769, {	-- Furious Fracas (Faction Assault WQ)
				pvp(ach(13429)),	-- Azerfighter
			})),
			q(54414, {	-- Gale's Unrest (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Alliance Invocation interrupted
						provider = { "n", 148022 },	-- Alliance Mage
						coord = { 40.0, 50.8, DRUSTVAR },
					}),
					objective(2, {	-- 0/1 Tempestion slain
						provider = { "n", 147931 },	-- Tempestion
						coord = { 46.0, 31.2, STORMSONG_VALLEY },
					}),
				},
			}),
			q(51776, {	-- Galestorm
				groups = {
					objective(1, {	-- 0/1 Galestorm slain
						provider = { "n", 132007 },	-- Galestorm
						coord = { 71.4, 54.2, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52133, {	-- Good Boy!
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Panicked Tunneler slain
						provider = { "n", 131646 },	-- Panicked Tunneler
						coord = { 51.4, 69.0, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/4 Briarback Enforcer slain
						provider = { "n", 140150 },	-- Briarback Enforcer
						coord = { 53.4, 69.2, STORMSONG_VALLEY },
					}),
				},
			}),
			q(51779, {	-- Grimscowl the Hairbrained
				coord = { 62.0, 73.9, STORMSONG_VALLEY },
				groups = {
					objective(1, {	-- 0/1 Grimscowl the Harebrained slain
						provider = { "n", 141059 },	-- Grimscowl the Harebrained
						coord = { 62.2, 73.8, STORMSONG_VALLEY },
					}),
				},
			}),
			q(53771, {	-- Gurin Stonebinder (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Gurin Stonebinder slain
						provider = { "n", 144997 },	-- Gurin Stonebinder
						coord = { 46.8, 46.0, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/1 Dolizite slain
						provider = { "n", 145020 },	-- Dolizite
						coord = { 46.8, 46.0, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52463, {	-- Haegol the Hammer
				groups = {
					objective(1, {	-- 0/1 Haegol the Hammer slain
						provider = { "n", 141226 },	-- Haegol the Hammer
						coord = { 35.2, 77.8, STORMSONG_VALLEY },
					}),
				},
			}),
			q(53316, {	-- Hardened Monelite
				requireSkill = MINING,
				groups = {
					objective(1, {	-- 0/1 Hardened Monelite
						provider = { "i", 163628 },	-- Hardened Monelite
					}),
				},
			}),
			q(53717, {	-- Hold the Highland
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Honorbound soldiers slain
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
			q(52988, {	-- House Cleaning
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Cleanse Sagehold
						providers = {
							{ "n", 130554 },	-- Bolstered Tideguard
							{ "n", 135511 },	-- Drowned Hierarch
							{ "n", 135585 },	-- Drowned Ascendant
							{ "n", 135418 },	-- Veiled Cutthroat
							{ "n", 135584 },	-- Drowned Hierarch
							{ "n", 135785 },	-- Drowned Harbinger
							{ "n", 135415 },	-- Umbral Hulk
							{ "n", 142401 },	-- Anchor of Wrath
							{ "n", 142448 },	-- Making a Splash
							{ "n", 142467 },	-- Fifty Shades of Seafoam
							{ "n", 142470 },	-- The Seven Habits of Highly Effective Tidesages
							{ "n", 142473 },	-- Sister Alice's Adventures in Nazjatar
						},
					}),
				},
			}),
			q(51854, {	-- I Am the Shark
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Talk with Rikal
						provider = { "n", 131014 },	-- Rikal
						coord = { 35.0, 47.6, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/25 Zeth'jir Deepfighter slain
						provider = { "n", 135125 },	-- Zeth'jir Deepfighter
						coord = { 27.2, 35.8, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52328, {	-- Ice Sickle
				groups = {
					objective(1, {	-- 0/1 Ice Sickle slain
						provider = { "n", 141039 },	-- Ice Sickle
						coord = { 63.4, 83.4, STORMSONG_VALLEY },
					}),
				},
			}),
			q(53108, {	-- Iconoclasm
				qi = 157771,	-- Holy Water (PQI!)
				groups = {
					objective(1, {	-- 0/3 Drowned Icons cleansed
						provider = { "o", 296463 },	-- Drowned Icon
						coord = { 84.7, 53.9, STORMSONG_VALLEY },
					}),
					ach(13042),	-- About To Break
				},
			}),
			q(53344, {	-- Iconoclasm
				sym = {{"select","achievementID",13042}},	-- About To Break
				qi = 157771,	-- Holy Water (PQI!)
				groups = {
					objective(1, {	-- 0/3 Drowned Icons cleansed
						provider = { "o", 296463 },	-- Drowned Icon
						coord = { 84.7, 53.9, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52115, {	-- In the Shadow of the Kraken
				groups = {
					objective(1, {	-- 0/1 Stormrider Telmin slain
						provider = { "n", 139930 },	-- Stormrider Telmin
						coord = { 81.4, 58.2, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52168, {	-- It's Lit
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Fires extinguished
						provider = { "n", 140368 },	-- Blazing Fire
					}),
					objective(2, {	-- 0/7 Sapper Technician slain
						provider = { "n", 134426 },	-- Sapper Technician
						coord = { 56.0, 63.0, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52321, {	-- Kickers
				crs = { 141029 },	-- Kickers
				groups = {
					objective(1, {	-- 0/1 Kickers slain
						provider = { "n", 141029 },	-- Kickers
						coord = { 31.2, 61.8, STORMSONG_VALLEY },
					}),
				},
			}),
			q(54328, {	-- Knight-Captain Joesiph (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Knight-Captain Joesiph slain
						provider = { "n", 147923 },	-- Knight-Captain Joesiph
						coord = { 31.8, 58.4, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52987, {	-- Let's Burn!
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Welding Torch
						provider = { "i", 163120 },	-- Welding Torch
						cr = 137936,	-- Goblin Engineer
					}),
					objective(2, {	-- 0/12 Warfang Lumberjack slain
						provider = { "n", 135981 },	-- Warfang Lumberjack
						coord = { 51.8, 37.0, STORMSONG_VALLEY },
					}),
					objective(4, {	-- 0/2 Siege Tower burned
						provider = { "n", 142394 },	-- Siege Tower
						coord = { 48.8, 37.4, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52941, {	-- Light in the Darkness (A)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Abyssal Beacon
						provider = { "n", 142259 },	-- Abyssal Beacon
					}),
					objective(2, {	-- 0/1 Southern Grasp dispelled
						provider = { "n", 142260 },	-- Writhing Grasp
						coord = { 67.4, 44.4, STORMSONG_VALLEY },
					}),
					objective(3, {	-- 0/1 Western Grasp dispelled
						provider = { "n", 142264 },	-- Writhing Grasp
						coord = { 66.0, 41.6, STORMSONG_VALLEY },
					}),
					objective(4, {	-- 0/1 Eastern Grasp dispelled
						provider = { "n", 142262 },	-- Writhing Grasp
						coord = { 67.6, 42.2, STORMSONG_VALLEY },
					}),
					objective(5, {	-- 0/12 Assembly forces slain
						providers = {
							{ "n", 129981 },	-- Tidebound Corsair
							{ "n", 130094 },	-- Tidesage Seacaller
							{ "n", 130088 },	-- Drowned Harpooner
							{ "n", 134450 },	-- Risen Bloodhound
						},
						coords = {
							{ 66.6, 42.4, STORMSONG_VALLEY },
							{ 65.8, 42.0, STORMSONG_VALLEY },
							{ 66.8, 42.2, STORMSONG_VALLEY },
							{ 67.0, 41.2, STORMSONG_VALLEY },
						},
					}),
					objective(6, {	-- 0/1 Abyssal Beacon
						providers = {
							{ "i", 162635 },	-- Abyssal Beacon
							{ "o", 294126 },	-- Abyssal Beacon
						},
						coords = {
							{ 65.9, 41.1, STORMSONG_VALLEY },
							{ 67.1, 45.6, STORMSONG_VALLEY },
							{ 68.0, 39.4, STORMSONG_VALLEY },
						},
					}),
				},
			}),
			q(52968, {	-- Light in the Darkness
				groups = {
					objective(1, {	-- 0/20 Tideblood
						providers = {
							{ "i", 162649 },	-- Tideblood
							{ "o", 294170 },	-- Sealed Tideblood
						},
						coord = { 66.8, 42.5, STORMSONG_VALLEY },
						cr = 130116,	-- Frothing Tideblood
					}),
					objective(2, {	-- 0/12 Assembly forces slain
						providers = {
							{ "n", 129981 },	-- Tidebound Corsair
							{ "n", 130094 },	-- Tidesage Seacaller
							{ "n", 130088 },	-- Drowned Harpooner
							{ "n", 134450 },	-- Risen Bloodhound
						},
						coords = {
							{ 66.6, 42.4, STORMSONG_VALLEY },
							{ 65.8, 42.0, STORMSONG_VALLEY },
							{ 66.8, 42.2, STORMSONG_VALLEY },
							{ 67.0, 41.2, STORMSONG_VALLEY },
						},
					}),
				},
			}),
			q(52794, {	-- Lizards and Ledgers
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Lost Supplies
						providers = {
							{ "i", 162540 },	-- Lost Supplies
							{ "o", 293773 },	-- Lost Supplies
							{ "o", 293772 },	-- Lost Supplies
							{ "o", 293771 },	-- Lost Supplies
						},
						coords = {
							{ 61.4, 71.9, STORMSONG_VALLEY },
							{ 62.3, 78.2, STORMSONG_VALLEY },
							{ 62.4, 70.8, STORMSONG_VALLEY },
							{ 62.8, 72.4, STORMSONG_VALLEY },
							{ 62.8, 76.4, STORMSONG_VALLEY },
							{ 64.3, 76.4, STORMSONG_VALLEY },
							{ 64.4, 77.6, STORMSONG_VALLEY },
							{ 65.1, 73.9, STORMSONG_VALLEY },
							{ 65.5, 78.0, STORMSONG_VALLEY },
							{ 63.2, 73.7, STORMSONG_VALLEY },
						},
					}),
					objective(2, {	-- 0/8 Stonejaw Saurolisk slain
						providers = {
							{ "n", 141641 },	-- Stonejaw Saurolisk
							{ "n", 141696 },	-- Stonejaw Matriarch
							{ "n", 141832 },	-- Rottail
						},
						coords = {
							{ 63.6, 73.8, STORMSONG_VALLEY },
							{ 62.2, 72.2, STORMSONG_VALLEY },
							{ 64.2, 74.6, STORMSONG_VALLEY },
						},
					}),
				},
			}),
			q(52230, {	-- Loose Change (A)
				races = ALLIANCE_ONLY,
				qi = 158226,	-- Magnetized Metal Collector (PQI!)
				groups = {
					objective(1, {	-- 0/60 Lost Coin
						provider = { "i", 160668 },	-- Lost Coin
					}),
				},
			}),
			q(52239, {	-- Loose Change (H)
				races = HORDE_ONLY,
				qi = 158226,	-- Magnetized Metal Collector (PQI!)
				groups = {
					objective(1, {	-- 0/60 Lost Coin
						provider = { "i", 160668 },	-- Lost Coin
					}),
				},
			}),
			q(51633, {	-- Make Loh Go
				groups = {
					objective(1, {	-- 0/1 Speak to Toki
						provider = { "n", 144360 },	-- Toki
						coord = { 22.8, 71.0, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52924, {	-- Mead Some Help?
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Flowing Honey slain
						provider = { "n", 131663 },	-- Flowing Honey
						coord = { 69.8, 69.4, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/6 Bubbling Mead slain
						provider = { "n", 133429 },	-- Bubbling Mead
						coord = { 71.0, 69.2, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52880, {	-- Milden Mud Snout
				groups = {
					objective(1, {	-- 0/1 Milden Mud Snout slain
						provider = { "n", 141977 },	-- Milden Mud Snout
						coord = { 50.2, 78.8, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52982, {	-- Mine or Trouble
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Bundle of Dynamite collected
						providers = {
							{ "n", 136015 },	-- Warfang Miner
							{ "n", 138546 },	-- Mine Excavator
							{ "n", 138793 },	-- Taskmaster Burlok
						},
						coords = {
							{ 46.6, 36.2, STORMSONG_VALLEY },
							{ 46.4, 36.8, STORMSONG_VALLEY },
							{ 44.8, 36.3, STORMSONG_VALLEY },
						},
					}),
				},
			}),
			q(54308, {	-- Mine Your Business (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/16 Blackpowder Ore
						providers = {
							{ "i", 165889 },	-- Blackpowder Ore
							{ "o", 321011 },	-- Blackpowder Ore
							{ "o", 321010 },	-- Blackpowder Ore
						},
					}),
				},
			}),
			q(54266, {	-- Mortar Master Zapfritz (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Mortar Master Zapfritz slain
						provider = { "n", 147562 },	-- Mortar Master Zapfritz
						coord = { 42.8, 46.6, STORMSONG_VALLEY },
					}),
				},
			}),
			q(53773, {	-- Naga Attack!
				objective(1, {	-- 0/100% Repel the naga invaders
					providers = {
						{ "n", 145207 },	-- Captive Villager
						{ "n", 145265 },	-- Banners Burned
						{ "n", 144817 },	-- Abyssal Eel
						{ "n", 145495 },	-- Darktide Mrrgl-gurk
						{ "n", 144769 },	-- Darktide Sorceress
						{ "n", 144777 },	-- Darktide Marauder
						{ "n", 144816 },	-- Darktide Slaver
						{ "n", 145299 },	-- Harpoon Launcher
						{ "n", 144770 },	-- Darktide Witch
						{ "n", 144778 },	-- Darktide Champion
						{ "n", 144818 },	-- Darktide Skirmisher
					},
				}),
				a(i(165605)),	-- Azsharan Medallion [A] (QS!)
				h(i(165668)),	-- Azsharan Medallion [H] (QS!)
			}),
			q(53945, {	-- Naga Attack!
				objective(1, {	-- 0/100% Repel the naga invaders
					providers = {
						{ "n", 145856 },	-- Banners Burned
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
			q(54468, {	-- Nalaess Featherseeker (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Nalaess Featherseeker slain
						provider = { "n", 148092 },	-- Nalaess Featherseeker
						coord = { 44.4, 49.0, STORMSONG_VALLEY },
					}),
				},
			}),
			q(51820, {	-- Oily Mess
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Coastline cleaned
						providers = {
							{ "n", 137110 },	-- Venture Co. Firestarter
							{ "n", 138092 },	-- Venture Co. Firestarter
							{ "n", 138095 },	-- Venture Co. Firestarter
							{ "n", 137500 },	-- Venture Co. Firestarter
							{ "n", 138093 },	-- Venture Co. Firestarter
							{ "n", 137065 },	-- Venture Co. Oiler
							{ "o", 291136 },	-- Oil Drum
							{ "o", 291148 },	-- Oil Drum
							{ "n", 137504 },	-- Venture Co. Reporter
							{ "n", 137505 },	-- Venture Co. Mechanic
							{ "n", 137992 },	-- Venture Co. Muscle
							{ "n", 139215 },	-- Oily Sandbill Piper
						},
					}),
				},
			}),
			q(51840, {	-- Oily Mess
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Coastline cleaned
						providers = {
							{ "n", 137110 },	-- Venture Co. Firestarter
							{ "n", 138092 },	-- Venture Co. Firestarter
							{ "n", 138095 },	-- Venture Co. Firestarter
							{ "n", 137500 },	-- Venture Co. Firestarter
							{ "n", 138093 },	-- Venture Co. Firestarter
							{ "o", 291148 },	-- Oil Drum
							{ "o", 291136 },	-- Oil Drum
							{ "n", 137504 },	-- Venture Co. Reporter
							{ "n", 137505 },	-- Venture Co. Mechanic
							{ "n", 137992 },	-- Venture Co. Muscle
							{ "n", 139215 },	-- Oily Sandbill Piper
							{ "n", 137649 },	-- Pest Remover Mk. II
						},
					}),
				},
			}),
			q(52939, {	-- Ordnance Orders
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Stormfused Weapon
						providers = {
							{ "i", 162629 },	-- Stormfused Weapon
							{ "o", 294119 },	-- Thundershot Rifle
							{ "o", 294120 },	-- Abyssal Spear
							{ "o", 294121 },	-- Tidal Blade
							{ "o", 294122 },	-- Harpoons
						},
						coords = {
							{ 69.7, 51.6, STORMSONG_VALLEY },
							{ 68.1, 50.8, STORMSONG_VALLEY },
							{ 69.0, 50.5, STORMSONG_VALLEY },
							{ 69.6, 50.3, STORMSONG_VALLEY },
						},
						crs = {
							130039,	-- Brinebrawn Cannoneer
							130531,	-- Shipwright Turncoat
							139571,	-- Stormfused Strikesmith
						},
					}),
				},
			}),
			q(52464, {	-- Osca the Bloodied
				groups = {
					objective(1, {	-- 0/1 Osca the Bloodied slain
						provider = { "n", 141239 },	-- Osca the Bloodied
						coord = { 42.0, 63.0, STORMSONG_VALLEY },
					}),
				},
			}),
			q(54437, {	-- Owynn Graddock (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Owynn Graddock slain
						provider = { "n", 148044 },	-- Owynn Graddock <SI:7>
						coord = { 51.0, 52.2, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52964, {	-- Pest Problem
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Bug Zapper collected
						providers = {
							{ "n", 137000 },	-- Cellar Crawler
							{ "n", 137126 },	-- Volatile Rat
							{ "n", 137164 },	-- Bilge Rat
						},
						coords = {
							{ 29.2, 69.4, STORMSONG_VALLEY },
							{ 27.6, 66.8, STORMSONG_VALLEY },
						},
					}),
				},
			}),
			q(51806, {	-- Pest Remover Mk. II
				groups = {
					objective(1, {	-- 0/1 Pest Remover Mk. II slain
						provider = { "n", 137649 },	-- Pest Remover Mk. II
						coord = { 36.0, 37.0, STORMSONG_VALLEY },
					}),
				},
			}),
			q(51886, {	-- Pinku'shon
				groups = {
					objective(1, {	-- 0/1 Pinku'shon slain
						provider = { "n", 139298 },	-- Pinku'shon
						coord = { 38.2, 51.0, STORMSONG_VALLEY },
					}),
				},
			}),
			q(53107, {	-- Plunder and Provisions
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/3 Stolen Supplies
						providers = {
							{ "i", 157784 },	-- Stolen Supplies
							{ "o", 296464 },	-- Damp Crates
							{ "o", 281312 },	-- Stolen Supplies
						},
					}),
				},
			}),
			q(53345, {	-- Plunder and Provisions
				groups = {
					objective(1, {	-- 0/3 Stolen Supplies
						providers = {
							{ "i", 157784 },	-- Stolen Supplies
							{ "o", 296464 },	-- Damp Crates
							{ "o", 281312 },	-- Stolen Supplies
						},
					}),
				},
			}),
			q(52474, {	-- Poacher Zane
				groups = {
					objective(1, {	-- 0/1 Poacher Zane slain
						provider = { "n", 141286 },	-- Poacher Zane
						coord = { 34.6, 67.8, STORMSONG_VALLEY },
					}),
				},
			}),
			q(51774, {	-- Ragna
				groups = {
					objective(1, {	-- 0/1 Ragna slain
						provider = { "n", 134884 },	-- Ragna
						coord = { 41.6, 74.2, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52211, {	-- Red Sunrise
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Forsaken Keenblade slain
						provider = { "n", 136439 },	-- Forsaken Keenblade
						coord = { 60.2, 54.6, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/1 Meat Shield slain
						provider = { "n", 140534 },	-- Meat Shield
						coord = { 62.4, 51.4, STORMSONG_VALLEY },
					}),
				},
			}),
			q(51905, {	-- Reinforced Hullbreaker
				groups = {
					objective(1, {	-- 0/1 Reinforced Hullbreaker slain
						provider = { "n", 132047 },	-- Reinforced Hullbreaker
						coord = { 69.0, 51.6, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52142, {	-- Restocking
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Salvaged Azerite Ammunition
						provider = { "i", 156583 },	-- Salvaged Azerite Ammunition
						crs = {
							129869,	-- Hungry Rooter
							129870,	-- Briarback Boarmaster
						},
					}),
					objective(2, {	-- 0/15 Handful of Scraps
						providers = {
							{ "i", 161216 },	-- Handful of Scraps
							{ "o", 292764 },	-- Metal Scraps
							{ "o", 292765 },	-- Discarded Toolbox
						},
					}),
				},
			}),
			q(52160, {	-- Restocking
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Salvaged Azerite Ammunition
						provider = { "i", 156583 },	-- Salvaged Azerite Ammunition
						crs = {
							129869,	-- Hungry Rooter
							129870,	-- Briarback Boarmaster
						},
					}),
					objective(2, {	-- 0/15 Handful of Scraps
						providers = {
							{ "i", 161216 },	-- Handful of Scraps
							{ "o", 292764 },	-- Metal Scraps
							{ "o", 292765 },	-- Discarded Toolbox
						},
					}),
				},
			}),
			q(52979, {	-- Ritual Cleansing
				coord = { 53.2, 33.4, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Tidal Kris
						providers = {
							{ "i", 162650 },	-- Tidal Kris
							{ "o", 294176 },	-- Tidal Kris
						},
						coords = {
							{ 67.2, 42.8, STORMSONG_VALLEY },
							{ 67.3, 43.9, STORMSONG_VALLEY },
						},
					}),
					objective(2, {	-- 0/15 K'thir slain
						providers = {
							{ "n", 130098 },	-- Risen Cultist
							{ "n", 134999 },	-- Brother Halsey
							{ "n", 135071 },	-- Drowned Convert
							{ "n", 134954 },	-- K'thir Seacaller
							{ "n", 135000 },	-- Abyssal Corruptor
						},
					}),
				},
			}),
			q(53012, {	-- Put Away Your Toys
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Pilot Prototype Shredder MK-03
						provider = { "n", 138904 },	-- Prototype Shredder MK-03
						coord = { 51.2, 36.8, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/60 Horde Soldiers slain
						providers = {
							{ "n", 135264 },	-- Hardened Grunt
							{ "n", 135362 },	-- Wizened Necrolyte
							{ "n", 136090 },	-- Sin'dorei Battlemage
							{ "n", 151267 },	-- Veteran Berserker
							{ "n", 135266 },	-- Wizened Shaman
							{ "n", 135754 },	-- Deathguard Shocktrooper
							{ "n", 151264 },	-- Seasoned Hunter
							{ "n", 151268 },	-- Deathguard Shocktrooper
							{ "n", 135267 },	-- Seasoned Hunter
							{ "n", 135904 },	-- Veteran Berserker
							{ "n", 151266 },	-- Wizened Shaman
							{ "n", 151269 },	-- Sin'dorei Battlemage
						},
					}),
				},
			}),
			q(52199, {	-- Rum- Paaaage!
				groups = {
					objective(1, {	-- 0/8 Irontide Rum Stash destroyed
						provider = { "n", 140365 },	-- Irontide Rum Stash
					}),
					objective(2, {	-- 0/6 Ookin Rum Guard slain
						provider = { "n", 140209 },	-- Ookin Rum Guard
						coord = { 35.8, 56.0, STORMSONG_VALLEY },
					}),
					objective(3, {	-- 0/1 Barrel Master Jojo slain
						provider = { "n", 140446 },	-- Barrel Master Jojo
						coord = { 35.4, 55.2, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52164, {	-- Rum- Paaaage!
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Irontide Rum Stash destroyed
						provider = { "n", 140365 },	-- Irontide Rum Stash
					}),
					objective(2, {	-- 0/6 Ookin Rum Guard slain
						provider = { "n", 140209 },	-- Ookin Rum Guard
						coord = { 35.8, 56.0, STORMSONG_VALLEY },
					}),
					objective(3, {	-- 0/1 Barrel Master Jojo slain
						provider = { "n", 140446 },	-- Barrel Master Jojo
						coord = { 35.4, 55.2, STORMSONG_VALLEY },
					}),
					i(161197),	-- Barrel Busting Bomb (QI!)
				},
			}),
			q(51974),	-- Sabertron (COPPER)
			q(51976),	-- Sabertron (GREEN)
			q(51978),	-- Sabertron (ORANGE)
			q(51947),	-- Sabertron (RED)
			q(51977),	-- Sabertron (YELLOW)
			q(53008, {	-- Sage Wisdom
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Cleanse Sagehold
						providers = {
							{ "n", 130554 },	-- Bolstered Tideguard
							{ "n", 135511 },	-- Drowned Hierarch
							{ "n", 135585 },	-- Drowned Ascendant
							{ "n", 135418 },	-- Veiled Cutthroat
							{ "n", 135584 },	-- Drowned Hierarch
							{ "n", 135785 },	-- Drowned Harbinger
							{ "n", 135415 },	-- Umbral Hulk
							{ "n", 142401 },	-- Anchor of Wrath
							{ "n", 142448 },	-- Making a Splash
							{ "n", 142467 },	-- Fifty Shades of Seafoam
							{ "n", 142470 },	-- The Seven Habits of Highly Effective Tidesages
							{ "n", 142473 },	-- Sister Alice's Adventures in Nazjatar
						},
					}),
				},
			}),
			q(53706, {	-- Salvage the Supplies (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Alliance Supplies recovered
						provider = { "n", 144801 },	-- Alliance Supplies
						coord = { 37.2, 64.2, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/6 Eyegouge Guerilla slain
						provider = { "n", 144897 },	-- Eyegouge Guerilla <Usha's Eyegougers>
						coord = { 37.0, 63.8, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52889, {	-- Sandscour
				groups = {
					objective(1, {	-- 0/1 Sandscour slain
						provider = { "n", 139515 },	-- Sandscour
						coord = { 72.2, 49.6, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52309, {	-- SandFang
				groups = {
					objective(1, {	-- 0/1 Sandfang slain
						provider = { "n", 139988 },	-- Sandfang
						coord = { 73.4, 60.6, STORMSONG_VALLEY },
					}),
				},
			}),
			petbattle(q(52316, {	-- Sea Creatures Are Weird
				provider = { "n", 141002 },	-- Ellie Vern
				filterID = BATTLE_PETS,
			})),
			q(52271, {	-- Sea Salt Flavored (A)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/50 Seaweed
						providers = {
							{ "i", 160055 },	-- Seaweed
							{ "o", 289317 },	-- Seaweed
							{ "o", 293119 },	-- Seaweed
							{ "o", 309706 },	-- Seaweed
						},
						coords = {
							{ 39.0, 31.2, STORMSONG_VALLEY },
							{ 39.1, 30.2, STORMSONG_VALLEY },
						},
						crs = {
							130809,	-- Makrura Brineshell
							137542,	-- Overfed Grouper
							137576,	-- Venture Co. Conscripts
						},
					}),
					objective(2, {	-- 0/1 Crackling Eel Skin
						provider = { "i", 161450 },	-- Crackling Eel Skin
						coord = { 40.6, 25.6, STORMSONG_VALLEY },
						cr = 140808,	-- Shockjaw
					}),
				},
			}),
			q(52280, {	-- Sea Salt Flavored (H)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/50 Seaweed
						providers = {
							{ "i", 160055 },	-- Seaweed
							{ "o", 289317 },	-- Seaweed
							{ "o", 293119 },	-- Seaweed
							{ "o", 309706 },	-- Seaweed
						},
						coords = {
							{ 39.0, 31.2, STORMSONG_VALLEY },
							{ 39.1, 30.2, STORMSONG_VALLEY },
						},
						crs = {
							130809,	-- Makrura Brineshell
							137542,	-- Overfed Grouper
							137576,	-- Venture Co. Conscripts
						},
					}),
					objective(2, {	-- 0/1 Crackling Eel Skin
						provider = { "i", 161450 },	-- Crackling Eel Skin
						coord = { 40.6, 25.6, STORMSONG_VALLEY },
						cr = 140808,	-- Shockjaw
					}),
				},
			}),
			q(51759, {	-- Seabreaker Skoloth
				groups = {
					objective(1, {	-- 0/1 Seabreaker Skoloth slain
						provider = { "n", 138938 },	-- Seabreaker Skoloth
						coord = { 33.2, 37.4, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52315, {	-- Severus the Outcast
				groups = {
					objective(1, {	-- 0/1 Severus the Outcast slain
						provider = { "n", 140997 },	-- Severus the Outcast
						coord = { 22.4, 73.0, STORMSONG_VALLEY },
					}),
				},
			}),
			q(53724, {	-- Shadow Hunter Mutumba
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Shadow Hunter Mutumba slain
						provider = { "n", 144987 },	-- Shadow Hunter Mutumba
						coord = { 36.4, 51.8, STORMSONG_VALLEY },
					}),
				},
			}),
			q(51627, {	-- Shell Game
				groups = {
					objective(1, {	-- 0/1 Speak to Collector Kojo
						provider = { "n", 144351 },	-- Collector Kojo
						coord = { 40.4, 34.2, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/1 Complete Collector Kojo's Shell Game
						provider = { "n", 137973 },	-- Shell Game
					}),
				},
			}),
			q(53753, {	-- Shell Outs (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Captain Jalazko slain
						provider = { "n", 131053 },	-- Captain Jalazko
						coord = { 46.4, 50.4, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/10 Horde soldiers slain
						providers = {
							{ "n", 149437 },	-- Jalazko's Ironguard
							{ "n", 149536 },	-- Honorbound Shadow Hunter
						},
						coords = {
							{ 46.6, 50.4, STORMSONG_VALLEY },
							{ 47.0, 50.2, STORMSONG_VALLEY },
						},
					}),
				},
			}),
			q(53752, {	-- Shell Outs (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Lieutenant Williams slain
						provider = { "n", 131037 },	-- Lieutenant Williams
						coord = { 46.4, 50.4, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/10 Alliance soldiers slain
						providers = {
							{ "n", 145036 },	-- 7th Legion Vicar
							{ "n", 149446 },	-- 7th Legion Sentinel
						},
						coord = { 46.4, 50.4, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52446, {	-- Sister Absinthe
				groups = {
					objective(1, {	-- 0/1 Sister Absinthe slain
						provider = { "n", 141143 },	-- Sister Absinthe
						coord = { 61.6, 57.0, STORMSONG_VALLEY },
					}),
				},
			}),
			q(51921, {	-- Slickspill
				groups = {
					objective(1, {	-- 0/1 Slickspill slain
						provider = { "n", 139319 },	-- Slickspill
						coord = { 41.8, 28.4, STORMSONG_VALLEY },
					}),
				},
			}),
			q(53707, {	-- Smoke the Supplies (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Alliance Supplies burned
						provider = { "n", 144801 },	-- Alliance Supplies
						coord = { 37.2, 64.2, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/6 Caravan Guard slain
						provider = { "n", 144890 },	-- Caravan Guard
						coord = { 36.6, 64.8, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52174, {	-- Snakes in the Shallows
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Zeth'jir Tidecaller slain
						providers = {
							{ "n", 131141 },	-- Zeth'jir Scaleguard
							{ "n", 131143 },	-- Zeth'jir Tidecaller
						},
						coords = {
							{ 28.2, 60.4, STORMSONG_VALLEY },
							{ 28.6, 58.2, STORMSONG_VALLEY },
						},
					}),
					objective(2, {	-- 0/4 Energized Tidecore
						provider = { "i", 161313 },	-- Energized Tidecore
						coord = { 28.4, 60.0, STORMSONG_VALLEY },
						cr = 134340,	-- Bound Seasurge
					}),
				},
			}),
			q(50591, {	-- Son of a Bee
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/40 Rich Honey
						providers = {
							{ "i", 161220 },	-- Rich Honey
							{ "o", 296231 },	-- Bee Hive
						},
						coord = { 72.9, 67.1, STORMSONG_VALLEY },
						cr = 132341,	-- Hive Mother
					}),
					objective(2, {	-- 0/8 Hive Guardian slain
						providers = {
							{ "n", 131377 },	-- Hive Guardian
							{ "n", 134519 },	-- Royal Guard
							{ "n", 140275 },	-- Dire Barb
						},
						coords = {
							{ 74.2, 69.6, STORMSONG_VALLEY },
							{ 74.4, 70.4, STORMSONG_VALLEY },
							{ 74.4, 66.8, STORMSONG_VALLEY },
						},
					}),
				},
			}),
			q(52452, {	-- Song Mistress Dadalea
				groups = {
					objective(1, {	-- 0/1 Song Mistress Dadalea slain
						provider = { "n", 141175 },	-- Song Mistress Dadalea
						coord = { 70.8, 32.4, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52432, {	-- Squall
				groups = {
					objective(1, {	-- 0/1 Squall slain
						provider = { "n", 141088 },	-- Squall
						coord = { 57.0, 75.8, STORMSONG_VALLEY },
					}),
				},
			}),
			q(53040, {	-- Squall Squelching
				-- races = ALLIANCE_ONLY,	-- popped on Horde 2025-09-16
				groups = {
					objective(4, {	-- 0/1 Fulminous Squall contained
						provider = { "n", 142575 },	-- Fulminous Squall
						coord = { 70.4, 57.4, STORMSONG_VALLEY },
					}),
					objective(5, {	-- 0/3 Surging Mote
						provider = { "i", 163033 },	-- Surging Mote
						crs = {
							142576,	-- Unbound Deluge
							142578,	-- Living Droplet
						},
					}),
				},
			}),
			q(52507, {	-- Sticky Mess
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/4 Crates sealed
						provider = { "o", 293681 },	-- Parasite Crate
						coord = { 43.1, 57.3, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52879, {	-- Stiff Policy
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Rewired Harvester slain
						provider = { "n", 130131 },	-- Rewired Harvester
						coord = { 62.4, 64.8, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/12 Treated Shipwood
						providers = {
							{ "i", 162599 },	-- Treated Shipwood
							{ "o", 294017 },	-- Treated Shipwood
							{ "o", 294018 },	-- Treated Shipwood
							{ "o", 294019 },	-- Treated Shipwood
							{ "o", 294022 },	-- Treated Shipwood
						},
					}),
				},
			}),
			q(53042, {	-- Stormcaller
				races = HORDE_ONLY,
				groups = {
					objective(4, {	-- 0/1 Fulminous Squall contained
						provider = { "n", 142575 },	-- Fulminous Squall
						coord = { 70.4, 57.4, STORMSONG_VALLEY },
					}),
					objective(5, {	-- 0/3 Surging Mote
						provider = { "i", 163033 },	-- Surging Mote
						crs = {
							142576,	-- Unbound Deluge
							142578,	-- Living Droplet
						},
					}),
				},
			}),
			q(51982, {	-- Storm's Rage (Faction Assault WQ)
				provider = { "n", 135800 },	-- Sister Lilyana <Storm's Wake Emissary>
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Ride Storm's Feather
						provider = { "n", 139615 },	-- Storm's Feather
						coord = { 43.0, 55.4, STORMSONG_VALLEY },
					}),
					objective(3, {	-- 0/100% Horde forces destroyed
						providers = {
							{ "n", 139665 },	-- Siege Tower
							{ "n", 139684 },	-- Goblin Shredder
							{ "n", 139693 },	-- Hardened Grunt
							{ "n", 139710 },	-- Orc Peon
							{ "n", 139720 },	-- Shredder Pilot
						},
					}),
					objective(4, {	-- 0/1 Stormsong Prisoners freed
						provider = { "n", 136959 },	-- Stormsong Prisoner
						coord = { 50.4, 26.8, STORMSONG_VALLEY },
					}),
					objective(5, {	-- 0/1 Ride Storm's Feather to safety
						provider = { "n", 148812 },	-- Storm's Feather
						coord = { 51.0, 26.4, STORMSONG_VALLEY },
					}),
					objective(6, {	-- 0/1 Xibek's Key
						provider = { "i", 166459 },	-- Xibek's Key
						coord = { 50.6, 26.6, STORMSONG_VALLEY },
						cr = 148874,	-- Keeper Xibek
					}),
				},
			}),
			q(52380, {	-- Supplies Needed: Frenzied Fangtooth
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Frenzied Fangtooth
						provider = { "i", 152545 },	-- Frenzied Fangtooth
					}),
				},
			}),
			q(52322, {	-- Taja the Tidehowler
				groups = {
					objective(1, {	-- 0/1 Taja the Tidehowler slain
						provider = { "n", 139980 },	-- Taja the Tidehowler
						coord = { 60.0, 46.0, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52198, {	-- Tank and Spank
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/30 Horde reinforcements slain
						providers = {
							{ "n", 139165 },	-- Orc Raider
							{ "n", 139168 },	-- Bloodthirsty Headhunter
							{ "n", 139245 },	-- Wind Rider Bombardier
							{ "n", 139167 },	-- Sapper Technician
							{ "n", 139169 },	-- Rampaging Grunt
						},
					}),
					objective(2, {	-- 0/5 Siege engines destroyed
						providers = {
							{ "n", 139170 },	-- Demolisher
							{ "n", 139176 },	-- Siege Tower
						},
					}),
				},
			}),
			q(55301, {	-- The Cycle of Life
				groups = {
					objective(1, {	-- 0/1 Speak to Scrollsage Nola
						provider = { "n", 151471 },	-- Scrollsage Nola
						coord = { 30.4, 56.8, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/20 Stop Juvenile Turtles From Reaching the Ocean
						provider = { "n", 150646 },	-- Juvenile Turtle
					}),
				},
			}),
			q(53025, {	-- The Culling
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/25 Abyssal forces slain
						providers = {
							{ "n", 137188 },	-- Twisted Current
							{ "n", 137202 },	-- Fallen Hullwarden
							{ "n", 137215 },	-- Abyssal Zealot
							{ "n", 137189 },	-- Charged Gale
							{ "n", 137212 },	-- Abyssal Prophet
							{ "n", 142516 },	-- Brother Haines
						},
					}),
				},
			}),
			q(52476, {	-- The Lichen King
				groups = {
					objective(1, {	-- 0/1 The Lichen King slain
						provider = { "n", 136189 },	-- The Lichen King
						coord = { 51.8, 79.6, STORMSONG_VALLEY },
					}),
				},
			}),
			q(51827, {	-- They Came From Behind!
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/10 7th Legion Forces slain
						providers = {
							{ "n", 139084 },	-- 7th Legion Tinker
							{ "n", 139087 },	-- 7th Legion Marine
							{ "n", 139129 },	-- 7th Legion Infiltrator
						},
						coords = {
							{ 50.8, 26.6, STORMSONG_VALLEY },
							{ 50.4, 26.0, STORMSONG_VALLEY },
							{ 51.2, 25.2, STORMSONG_VALLEY },
						},
					}),
					objective(2, {	-- 0/5 7th Legion Bomber shot down
						provider = { "n", 139085 },	-- 7th Legion Bomber
						coord = { 51.4, 26.2, STORMSONG_VALLEY },
					}),
					objective(3, {	-- 0/1 Siege Engineer Silvercog slain
						provider = { "n", 139149 },	-- Siege Engineer Silvercog
						coord = { 49.6, 24.6, STORMSONG_VALLEY },
					}),
				},
			}),
			petbattle(q(52126, {	-- This Little Piggy Has Sharp Tusks
				provider = { "n", 139987 },	-- Bristlespine
				coord = { 42.41, 76.61, STORMSONG_VALLEY },
				filterID = BATTLE_PETS,
			})),
			q(54403, {	-- Tidesage Clarissa (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Tidesage Clarissa slain
						provider = { "n", 147941 },	-- Tidesage Clarissa
						coord = { 41.4, 52.0, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/1 Alkalinius slain
						provider = { "n", 147951 },	-- Alkalinius
						coord = { 41.4, 52.0, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52054, {	-- Too Much To Bear (A)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Barbedclaw Flank
						provider = { "i", 161114 },	-- Barbedclaw Flank
						coord = { 36.0, 67.2, STORMSONG_VALLEY },
						cr = 139793,	-- Barbedclaw Grizzly
					}),
				},
			}),
			q(52229, {	-- Too Much To Bear (H)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Barbedclaw Flank
						provider = { "i", 161114 },	-- Barbedclaw Flank
						coord = { 36.0, 67.2, STORMSONG_VALLEY },
						cr = 139793,	-- Barbedclaw Grizzly
					}),
					objective(2, {	-- 0/5 Stormsong Hunter slain
						provider = { "n", 140595 },	-- Stormsong Hunter
						coord = { 63.4, 83.4, STORMSONG_VALLEY },
					}),
				},
			}),
			q(51817, {	-- Trapped Tortollans (A)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Trapped Tortollans Freed
						provider = { "n", 139086 },	-- Trapped Tortollan
						coord = { 30.4, 32.0, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/8 Zeth'jir Naga Slain
						providers = {
							{ "n", 139124 },	-- Zeth'jir Seashaper
							{ "n", 139147 },	-- Zeth'jir Waveguard
							{ "n", 139379 },	-- Zeth'jir Emissary
						},
						coords = {
							{ 31.6, 29.4, STORMSONG_VALLEY },
							{ 30.4, 32.0, STORMSONG_VALLEY },
							{ 34.2, 39.0, STORMSONG_VALLEY },
						},
					}),
				},
			}),
			q(51811, {	-- Trapped Tortollans (H)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Trapped Tortollans Freed
						provider = { "n", 139086 },	-- Trapped Tortollan
						coord = { 30.4, 32.0, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/8 Zeth'jir Naga Slain
						providers = {
							{ "n", 139124 },	-- Zeth'jir Seashaper
							{ "n", 139147 },	-- Zeth'jir Waveguard
							{ "n", 139379 },	-- Zeth'jir Emissary
						},
						coords = {
							{ 31.6, 29.4, STORMSONG_VALLEY },
							{ 30.4, 32.0, STORMSONG_VALLEY },
							{ 34.2, 39.0, STORMSONG_VALLEY },
						},
					}),
				},
			}),
			q(52200, {	-- Turtle Tactics
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Ai'twen mounted
						provider = { "n", 137549 },	-- Ai'twen
					}),
					objective(2, {	-- 0/40 Venture Co. Forces Slain
						providers = {
							{ "n", 137620 },	-- Venture Co. Muscle
							{ "n", 137816 },	-- Pest Remover Mk. II
							{ "n", 138545 },	-- Venture Co. Seawrench
						},
						coord = { 36.6, 28.6, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52209, {	-- Turtle Tactics
				groups = {
					objective(1, {	-- 0/1 Ai'twen mounted
						provider = { "n", 137549 },	-- Ai'twen
					}),
					objective(2, {	-- 0/40 Venture Co. Forces Slain
						providers = {
							{ "n", 137620 },	-- Venture Co. Muscle
							{ "n", 137816 },	-- Pest Remover Mk. II
							{ "n", 138545 },	-- Venture Co. Seawrench
						},
						coord = { 36.6, 28.6, STORMSONG_VALLEY },
					}),
				},
			}),
			q(53712, {	-- Unfriendly Skies (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Ride the 7th Legion Gyrocopter to the Horde airship
						provider = { "n", 145557 },	-- 7th Legion Gyrocopter
						coord = { 45.0, 60.0, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/6 Alliance Prisoners freed
						provider = { "n", 146024 },	-- Alliance Prisoner
						coord = { 47.2, 55.0, STORMSONG_VALLEY },
					}),
					objective(4, {	-- 0/4 Engines destroyed
						provider = { "o", 309886 },	-- Engine Gearing
					}),
				},
			}),
			q(52301, {	-- Vinespeaker Ratha
				groups = {
					objective(1, {	-- 0/1 Vinespeaker Ratha slain
						provider = { "n", 135939 },	-- Vinespeaker Ratha
						coord = { 49.8, 68.2, STORMSONG_VALLEY },
					}),
				},
			}),
			q(54434, {	-- Voidmaster Evenshade (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Voidmaster Evenshade slain
						provider = { "n", 147998 },	-- Voidmaster Evenshade
						coord = { 41.2, 54.0, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52300, {	-- Wagga Snarltusk
				groups = {
					objective(1, {	-- 0/1 Wagga Snarltusk slain
						provider = { "n", 130079 },	-- Wagga Snarltusk <Briarback Mystic>
					}),
				},
			}),
			q(52891, {	-- Wendigo to Sleep
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Bee Pheromones collected
						providers = {
							{ "n", 131513 },	-- Highlands Mauler
							{ "n", 131568 },	-- Honey-Crazed Mauler
							{ "n", 142106 },	-- Ironbeard
						},
						coords = {
							{ 69.2, 76.8, STORMSONG_VALLEY },
							{ 69.0, 72.4, STORMSONG_VALLEY },
							{ 71.0, 75.4, STORMSONG_VALLEY },
						},
					}),
				},
			}),
			q(53983, {	-- Wet Work: Fort Knight (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak with a Shadow Hunter Scout
						provider = { "n", 147381 },	-- Shadow Hunter Scout
						coord = { 76.6, 50.4, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/1 Target slain
						provider = { "n", 147001 },	-- Knight-Captain Johnny
						coord = { 33.2, 49.0, STORMSONG_VALLEY },
					}),
					objective(3, {	-- 0/1 Enchanted Shroud
						provider = { "i", 164731 },	-- Enchanted Shroud
					}),
				},
			}),
			q(52299, {	-- Whiplash
				groups = {
					objective(1, {	-- 0/1 Whiplash slain
						provider = { "n", 129803 },	-- Whiplash
						coord = { 47.2, 65.8, STORMSONG_VALLEY },
					}),
					n(129803, {	-- Whiplash
						questID = 52296,
						description = "This rare only spawns during its associated world quest.",
						coord = { 47.32, 65.81, STORMSONG_VALLEY },
						groups = {
							crit(41841, {	-- Whiplash
								achievementID = 12940,	-- Adventurer of Stormsong Valley
							}),
						},
					}),
				},
			}),
			q(52459, {	-- Whirlwing
				groups = {
					objective(1, {	-- 0/1 Whirlwing slain
						provider = { "n", 142088 },	-- Whirlwing
						coord = { 46.8, 42.2, STORMSONG_VALLEY },
					}),
				},
			}),
			q(53287, {	-- Winter's Kiss Cluster
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/1 Winter's Kiss Cluster Gathered
						provider = { "n", 143407 },	-- Winter's Kiss Cluster
						coord = { 36.4, 36.0, DRUSTVAR },
					}),
				},
			}),
			q(52422, {	-- Work Order: Battle Flag: Spirit of Freedom
				requireSkill = TAILORING,
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/2 Battle Flag: Spirit of Freedom
						provider = { "i", 154707 },	-- Battle Flag: Spirit of Freedom
					}),
					i(162443),	-- Pattern: Battle Flag: Spirit of Freedom [Rank 3] (RECIPE!)
				},
			}),
			q(50993, {	-- Work Order: Coarse Leather
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Coarse Leather
						provider = { "i", 152541 },	-- Coarse Leather
					}),
				},
			}),
			q(52415, {	-- Work Order: Coarse Leather Barding
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/3 Coarse Leather Barding
						provider = { "i", 154166 },	-- Coarse Leather Barding
					}),
				},
			}),
			q(52394, {	-- Work Order: Contract: Champions of Azeroth
				requireSkill = INSCRIPTION,
				groups = {
					objective(1, {	-- 0/3 Contract: Champions of Azeroth
						provider = { "i", 153668 },	-- Contract: Champions of Azeroth
					}),
					i(162374),	-- Technique: Contract: Champions of Azeroth [Rank 3] (RECIPE!)
				},
			}),
			q(52391, {	-- Work Order: Contract: Storm's Wake
				requireSkill = INSCRIPTION,
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/3 Contract: Storm's Wake
						provider = { "i", 153663 },	-- Contract: Storm's Wake
					}),
					i(162364),	-- Technique: Contract: Storm's Wake [Rank 3] (RECIPE!)
				},
			}),
			q(52367, {	-- Work Order: Electroshock Mount Motivator
				requireSkill = ENGINEERING,
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/3 Electroshock Mount Motivator
						provider = { "i", 153573 },	-- Electroshock Mount Motivator
					}),
					i(162340),	-- Schematic: Electroshock Mount Motivator  [Rank 3] (RECIPE!)
				},
			}),
			q(52353, {	-- Work Order: Enchant Ring - Seal of Haste
				requireSkill = ENCHANTING,
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/2 Enchant Ring - Seal of Haste
						provider = { "i", 153439 },	-- Enchant Ring - Seal of Haste
					}),
					i(162299),	-- Formula: Enchant Ring - Seal of Haste [Rank 3] (RECIPE!)
				},
			}),
			q(52354, {	-- Work Order: Enchant Ring - Seal of Mastery
				requireSkill = ENCHANTING,
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/2 Enchant Ring - Seal of Mastery
						provider = { "i", 153440 },	-- Enchant Ring - Seal of Mastery
					}),
					i(162300),	-- Formula: Enchant Ring - Seal of Mastery [Rank 3] (RECIPE!)
				},
			}),
			q(52347, {	-- Work Order: Honey-Glazed Haunches
				provider = { "n", 135793 },	-- Collector Kojo <Tortollan Seekers Emissary>
				requireSkill = COOKING,
				groups = {
					objective(1, {	-- 0/10 Honey-Glazed Haunches
						provider = { "i", 154882 },	-- Honey-Glazed Haunches
					}),
					i(162286),	-- Recipe: Honey-Glazed Haunches [Rank 3] (RECIPE!)
				},
			}),
			q(52344, {	-- Work Order: Kul Tiramisu
				provider = { "n", 135793 },	-- Collector Kojo <Tortollan Seekers Emissary>
				requireSkill = COOKING,
				groups = {
					objective(1, {	-- 0/20 Kul Tiramisu
						provider = { "i", 154881 },	-- Kul Tiramisu
					}),
					i(162285),	-- Recipe: Kul Tiramisu [Rank 3] (RECIPE!)
				},
			}),
			q(52400, {	-- Work Order: Kyanite
				requireSkill = JEWELCRAFTING,
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Kyanite
						providers = {
							{ "i", 153705 },	-- Kyanite
							{ "o", 322604 },	-- Precious Geode
							{ "o", 322615 },	-- Precious Geode
							{ "o", 322617 },	-- Precious Geode
							{ "o", 282647 },	-- Jani's Stash
						},
					}),
				},
			}),
			q(52332, {	-- Work Order: Lightfoot Potion
				requireSkill = ALCHEMY,
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/3 Lightfoot Potion
						provider = { "i", 152497 },	-- Lightfoot Potion
					}),
					i(162258),	-- Recipe: Lightfoot Potion [Rank 3] (RECIPE!)
				},
			}),
			q(50996, {	-- Work Order: Mistscale
				requireSkill = SKINNING,
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/15 Mistscale
						provider = { "i", 153051 },	-- Mistscale
						coord = { 63.6, 73.8, STORMSONG_VALLEY },
						cr = 141641,	-- Stonejaw Saurolisk
					}),
				},
			}),
			q(50981, {	-- Work Order: Riverbud
				requireSkill = HERBALISM,
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Riverbud
						provider = { "i", 152505 },	-- Riverbud
					}),
				},
			}),
			q(52346, {	-- Work Order: Sailor's Pie
				provider = { "n", 135793 },	-- Collector Kojo <Tortollan Seekers Emissary>
				requireSkill = COOKING,
				groups = {
					objective(1, {	-- 0/10 Sailor's Pie
						provider = { "i", 154888 },	-- Sailor's Pie
					}),
					i(162295),	-- Recipe: Sailor's Pie [Rank 3] (RECIPE!)
				},
			}),
			q(52404, {	-- Work Order: Solstone
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Solstone
						providers = {
							{ "i", 153703 },	-- Solstone
							{ "o", 322616 },	-- Precious Geode
							{ "o", 322619 },	-- Precious Geode
							{ "o", 322618 },	-- Precious Geode
						},
					}),
				},
			}),
			q(50982, {	-- Work Order: Star Moss
				requireSkill = HERBALISM,
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Star Moss
						provider = { "i", 152506 },	-- Star Moss
					}),
				},
			}),
			q(50989, {	-- Work Order: Storm Silver Ore
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Storm Silver Ore
						provider = { "i", 152579 },	-- Storm Silver Ore
						crs = {
							136614,	-- Infused Bedrock
							136615,	-- Azerite-Infused Elemental
						},
					}),
				},
			}),
			q(50997, {	-- Work Order: Tidespray Linen
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Tidespray Linen
						providers = {
							{ "i", 152576 },	-- Tidespray Linen
							{ "o", 205098 },	-- Ball and Chain
							{ "o", 271667 },	-- Naga Cage
							{ "o", 280978 },	-- Water Bucket
							{ "o", 281879 },	-- Live Explosive Trap
						},
						coords = {
							{ 44.8, 57.5, STORMSONG_VALLEY },
							{ 65.1, 62.2, STORMSONG_VALLEY },
							{ 56.0, 63.0, STORMSONG_VALLEY },
							{ 30.7, 51.3, STORMSONG_VALLEY },
						},
					}),
				},
			}),
			q(52402, {	-- Work Order: Viridium
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Viridium
						providers = {
							{ "i", 153704 },	-- Viridium
							{ "o", 322616 },	-- Precious Geode
							{ "o", 322617 },	-- Precious Geode
							{ "o", 322604 },	-- Precious Geode
							{ "o", 282647 },	-- Jani's Stash
						},
					}),
				},
			}),
			q(52352),	-- Zeritarj
		})),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.BFA, {
	m(KUL_TIRAS, {
		m(STORMSONG_VALLEY, {
			n(WORLD_QUESTS, {
				q(50541),	-- triggered after defeating Beehemoth WQ
				q(53612),	-- Pest Remover Mk. II killID
			}),
		}),
	}),
}));
