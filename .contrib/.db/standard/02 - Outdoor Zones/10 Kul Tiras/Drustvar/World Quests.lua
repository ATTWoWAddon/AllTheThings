---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(KUL_TIRAS, DRUSTVAR, {
	timeline = { ADDED_8_0_1 },
	groups = {
		n(WORLD_QUESTS, sharedData({
			lvl = { 50 },
			isWorldQuest = true,
		}, {
--[[	raw quest list to check against
		-- Unknown
			q(50195, {	-- Bilgemaul's Brigade
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Captain Bilgemaul slain
						provider = { "n", 132432 },	-- Captain Bilgemaul
					}),
				},
			}),
			q(53280, {	-- Blooming Siren's Sting
				isWorldQuest = true,
				lvl = { 50 },
				groups = {
					objective(1, {	-- 0/1 Blooming Siren's Sting Gathered
						provider = { "n", 143404 },	-- Blooming Siren's Sting
						coord = { 27.2, 67.0, DRUSTVAR },
					}),
				},
			}),
			q(53299, {	-- Blooming Siren's Sting
				isWorldQuest = true,
				lvl = { 50 },
				groups = {
					objective(1, {	-- 0/1 Blooming Siren's Sting Gathered
						provider = { "n", 143404 },	-- Blooming Siren's Sting
						coord = { 27.2, 67.0, DRUSTVAR },
					}),
				},
			}),
			q(53271, {	-- Blooming Star Moss
				isWorldQuest = true,
				lvl = { 50 },
				groups = {
					objective(1, {	-- 0/1 Blooming Star Moss Gathered
						provider = { "n", 143403 },	-- Blooming Star Moss
						coord = { 32.2, 24.4, DRUSTVAR },
					}),
				},
			}),
			q(53302, {	-- Flourishing Riverbud
				isWorldQuest = true,
				lvl = { 50 },
				groups = {
					objective(1, {	-- 0/10 Flourishing Riverbud
						provider = { "i", 163595 },	-- Flourishing Riverbud
					}),
				},
			}),
			q(53297, {	-- Flourishing Riverbud
				isWorldQuest = true,
				lvl = { 50 },
				groups = {
					objective(1, {	-- 0/10 Flourishing Riverbud
						provider = { "i", 163595 },	-- Flourishing Riverbud
					}),
				},
			}),
			q(53284, {	-- Flourishing Riverbud
				isWorldQuest = true,
				lvl = { 50 },
				groups = {
					objective(1, {	-- 0/10 Flourishing Riverbud
						provider = { "i", 163595 },	-- Flourishing Riverbud
					}),
				},
			}),
			q(48604, {	-- Home Again, Home Again
				races = ALLIANCE_ONLY,
			}),
			q(54627),	-- Paragon of the Order of Embers
			q(48515, {	-- Silver Blades
				races = ALLIANCE_ONLY,
				qi = 155906,	-- Tarnished Silver Blade (PQI!)
			}),
			q(50206, {	-- Strike Back
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Dread-Admiral Tattersail slain
						provider = { "n", 132451 },	-- Dread-Admiral Tattersail <Admiral of the Banshee's Wail>
					}),
				},
			}),
			q(48808, {	-- Thesis Statement
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/3 Thesis Paper Page
						provider = { "i", 152705 },	-- Thesis Paper Page
						coord = { 51.8, 24.2, DRUSTVAR },
						cr = 127699,	-- Tamed Boar
					}),
				},
			}),
]]--
			q(53701, {	-- A Drust Cause (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				isDaily = true,
				groups = {
					objective(2, {	-- 0/1 Ride the Waycrest Gryphon to the target
						provider = { "n", 144984 },	-- Waycrest Gryphon
						coord = { 37.0, 51.2, DRUSTVAR },
					}),
					objective(4, {	-- 0/1 Kaldras Snape slain
						provider = { "n", 144861 },	-- Kaldras Snape <Plague Bomber Command>
						coord = { 39.6, 42.0, DRUSTVAR },
					}),
					objective(5, {	-- 0/1 Lifter Machock slain
						provider = { "n", 144874 },	-- Lifter Machock
						coord = { 39.6, 43.2, DRUSTVAR },
					}),
					objective(6, {	-- 0/1 Ride the Waycrest Gryphon to safety
						provider = { "n", 145044 },	-- Waycrest Gryphon
						coord = { 39.2, 43.2, DRUSTVAR },
					}),
				},
			}),
			q(51616, {	-- A Final Rest
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Enraged Spirit slain
						provider = { "n", 126264 },	-- Enraged Spirit
						coord = { 60.0, 45.6, DRUSTVAR },
					}),
					objective(2, {	-- 0/3 Soulgorged Gravestalker slain
						provider = { "n", 126263 },	-- Soulgorged Gravestalker
						coord = { 60.0, 45.6, DRUSTVAR },
					}),
					objective(3, {	-- 0/5 Lost Soul released
						provider = { "n", 138320 },	-- Lost Soul
						coord = { 61.8, 47.2, DRUSTVAR },
					}),
				},
			}),
			q(51719, {	-- A Glaive Mistake
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Kerie Shadeswift slain
						provider = { "n", 138732 },	-- Kerie Shadeswift
						coord = { 50.8, 36.6, DRUSTVAR },
					}),
					objective(2, {	-- 0/2 Sentinel escort slain
						provider = { "n", 138752 },	-- Darnassus Sentinel
						coord = { 50.8, 36.6, DRUSTVAR },
					}),
				},
			}),
			q(51727, {	-- A Shot at the Dark Iron
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/2 Shadowforge Miner slain
						provider = { "n", 138768 },	-- Shadowforge Miner
						coord = { 32.4, 44.2, DRUSTVAR },
					}),
					objective(2, {	-- 0/1 Overseer Forgeaxe slain
						provider = { "n", 138765 },	-- Overseer Forgeaxe
						coord = { 32.4, 44.2, DRUSTVAR },
					}),
				},
			}),
			q(51687, {	-- A Smelly Solution
				races = ALLIANCE_ONLY,
				qi = 160557,	-- Pungent Onion (PQI!)
				groups = {
					objective(1, {	-- 0/8 Cursed Gyrfalcons hit
						provider = { "n", 133988 },	-- Cursed Gyrfalcon
						coord = { 29.0, 26.4, DRUSTVAR },
					}),
				},
			}),
			q(51745, {	-- A Smelly Solution
				races = HORDE_ONLY,
				qi = 160557,	-- Pungent Onion (PQI!)
				groups = {
					objective(1, {	-- 0/8 Cursed Gyrfalcons hit
						provider = { "n", 133988 },	-- Cursed Gyrfalcon
						coord = { 29.0, 26.4, DRUSTVAR },
					}),
				},
			}),
			q(51576, {	-- Any Witch Way but Dead
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Imprisoned Villagers freed
						providers = {
							{ "n", 133111 },	-- Hexwood Seer
							{ "n", 133118 },	-- Gnarled Hulk
							{ "n", 134078 },	-- Heartwood Soldier
							{ "n", 138088 },	-- Hexwood Sentry
							{ "n", 147823 },	-- Cursed Brambleback
							{ "n", 133112 },	-- Hexwood Binder
							{ "n", 133183 },	-- Gnarled Brute
							{ "n", 134080 },	-- Wildwood Mongrel
							{ "n", 133116 },	-- Timber Mongrel
							{ "n", 134076 },	-- Crimson Evoker
							{ "n", 134753 },	-- Cursed Brambleback
							{ "n", 147821 },	-- Infused Gnarled Hulk
						},
					}),
					objective(2, {	-- 0/1 Crimson Evoker
						provider = { "n", 147822 },	-- Crimson Evoker
					}),
				},
			}),
			q(53714, {	-- Apothecary Jerrod (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Apothecary Jerrod slain
						provider = { "n", 144855 },	-- Apothecary Jerrod <Royal Apothecary Society>
						coord = { 35.2, 41.6, DRUSTVAR },
					}),
				},
			}),
			q(51541),	-- Arclight
			q(51466),	-- Arvon the Betrayed
			q(51542),	-- Avalanche
			q(54681, {	-- Azerite Caravan (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Caravan Commander Veronica slain
						provider = { "n", 148676 },	-- Caravan Commander Veronica
						coord = { 32.2, 46.6, DRUSTVAR },
					}),
				},
			}),
			q(52862),	-- Azerite Empowerment
			q(51612),	-- Azerite Empowerment
			q(51608),	-- Azerite Madness
			q(52872),	-- Azerite Mining
			q(51615),	-- Azerite Mining
			q(51609),	-- Azerite Wounds
			q(51491),	-- Balethorn
			q(51506),	-- Barbthorn Queen
			q(51681, {	-- Basic Witch
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Reclaim Fletcher's Hollow
						providers = {
							{ "n", 126506 },	-- Ensorcelled Pig Heart
							{ "n", 126629 },	-- Captured Villager
							{ "n", 126151 },	-- Curseformed Familiar
							{ "n", 137748 },	-- Grotesque Thrall
							{ "n", 130083 },	-- Curseformed Ravager
							{ "n", 137842 },	-- Grotesque Thrall
							{ "n", 126523 },	-- Sister Mooring
						},
					}),
				},
			}),
			q(51637),	-- Beachhead
			q(50000, {	-- Beastly Dealings
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Destroy signs of witchcraft
						providers = {
							{ "n", 131372 },	-- Briarwood Hound
							{ "n", 131388 },	-- Briarwood Subjugator
							{ "n", 133036 },	-- Briarwood Sentry
							{ "n", 131373 },	-- Briarwood Invader
							{ "n", 131883 },	-- Briarwood Invader
							{ "n", 135486 },	-- Briarwood Evoker
						},
					}),
				},
			}),
			q(51832, {	-- Beat Around The Bush
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Exposed Operative slain
						provider = { "n", 139079 },	-- Exposed Operative <SI:7>
						coord = { 24.4, 48.4, DRUSTVAR },
					}),
					objective(2, {	-- 0/10 Witch Forces slain
						providers = {
							{ "n", 133111 },	-- Hexwood Seer
							{ "n", 133118 },	-- Gnarled Hulk
							{ "n", 134078 },	-- Heartwood Soldier
							{ "n", 138088 },	-- Hexwood Sentry
							{ "n", 147823 },	-- Cursed Brambleback
							{ "n", 133112 },	-- Hexwood Binder
							{ "n", 133183 },	-- Gnarled Brute
							{ "n", 134080 },	-- Wildwood Mongrel
							{ "n", 133116 },	-- Timber Mongrel
							{ "n", 134076 },	-- Crimson Evoker
							{ "n", 134753 },	-- Cursed Brambleback
							{ "n", 147821 },	-- Infused Gnarled Hulk
						},
					}),
				},
			}),
			q(51917),	-- Beshol
			q(51469),	-- Betsy
			q(51512),	-- Bilefang Mother
			q(54143, {	-- Bird's-Eye (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Grizzek's Rocket Hop
						providers = {
							{ "i", 165943 },	-- Grizzek's Rocket Hop
							{ "o", 315934 },	-- Grizzek's Rocket Hop
							{ "o", 316969 },	-- Grizzek's Rocket Hop
							{ "o", 312184 },	-- Grizzek's Rocket Hop
						},
						coord = { 37.3, 51.8, DRUSTVAR },
					}),
					objective(2, {	-- 0/8 Shadoweye Scout slain
						provider = { "n", 146819 },	-- Shadoweye Scout
						coord = { 36.0, 49.8, DRUSTVAR },
					}),
					objective(3, {	-- 0/8 Spy Gear
						providers = {
							{ "i", 165656 },	-- Spy Gear
							{ "o", 311147 },	-- Spy Gear
							{ "o", 311149 },	-- Spy Gear
							{ "o", 311148 },	-- Spy Gear
							{ "o", 310747 },	-- Spy Gear
							{ "o", 311143 },	-- Spy Gear
							{ "o", 311140 },	-- Spy Gear
						},
						coords = {
							{ 37.1, 50.2, DRUSTVAR },
							{ 37.3, 48.5, DRUSTVAR },
							{ 37.3, 51.9, DRUSTVAR },
							{ 37.4, 47.4, DRUSTVAR },
							{ 35.7, 51.1, DRUSTVAR },
							{ 36.1, 49.8, DRUSTVAR },
							{ 36.3, 53.2, DRUSTVAR },
							{ 38.1, 52.9, DRUSTVAR },
							{ 38.4, 47.1, DRUSTVAR },
						},
					}),
				},
			}),
			q(51699),	-- Blighted Monstrosity
			q(53272, {	-- Blooming Siren's Sting
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/1 Blooming Siren's Sting Gathered
						provider = { "n", 143404 },	-- Blooming Siren's Sting
						coord = { 27.2, 67.0, DRUSTVAR },
					}),
				},
			}),
			q(51709, {	-- Bombarbment (A)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Clear out Barbthorn Ridge
						providers = {
							{ "n", 127038 },	-- Barbthorn Hive
							{ "n", 126974 },	-- Barbthorn Worker
							{ "n", 126973 },	-- Barbthorn Drone
							{ "n", 127333 },	-- Barbthorn Queen
						},
						coords = {
							{ 60.6, 17.4, DRUSTVAR },
							{ 59.0, 17.0, DRUSTVAR },
						},
					}),
				},
			}),
			q(51741, {	-- Bombarbment (H)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Clear out Barbthorn Ridge
						providers = {
							{ "n", 127038 },	-- Barbthorn Hive
							{ "n", 126974 },	-- Barbthorn Worker
							{ "n", 126973 },	-- Barbthorn Drone
							{ "n", 127333 },	-- Barbthorn Queen
						},
						coords = {
							{ 60.6, 17.4, DRUSTVAR },
							{ 59.0, 17.0, DRUSTVAR },
						},
					}),
				},
			}),
			q(51468),	-- Bonesquall
			q(51989),	-- Braedan Whitewall
			q(54662, {	-- Brought to Light (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/6 Horde saboteurs slain
						provider = { "n", 148639 },	-- Veiled Saboteur
						coord = { 40.4, 48.4, DRUSTVAR },
					}),
				},
			}),
			q(50369, {	-- Bruin Potions (A)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Bear Heart
						provider = { "i", 157545 },	-- Bear Heart
						coord = { 18.0, 59.2, DRUSTVAR },
						cr = 133501,	-- Hexed Brambleback
					}),
					objective(2, {	-- 0/10 Hearthbloom Petals
						provider = { "i", 157546 },	-- Hearthbloom Petals
					}),
					objective(3, {	-- 0/4 Caustic Sap
						provider = { "i", 160442 },	-- Caustic Sap
						coord = { 17.8, 59.2, DRUSTVAR },
						cr = 138088,	-- Hexwood Sentry
					}),
				},
			}),
			q(51737, {	-- Bruin Potions (H)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Bear Heart
						provider = { "i", 157545 },	-- Bear Heart
						coord = { 18.0, 59.2, DRUSTVAR },
						cr = 133501,	-- Hexed Brambleback
					}),
					objective(2, {	-- 0/10 Hearthbloom Petals
						provider = { "i", 157546 },	-- Hearthbloom Petals
					}),
					objective(3, {	-- 0/4 Caustic Sap
						provider = { "i", 160442 },	-- Caustic Sap
						coord = { 17.8, 59.2, DRUSTVAR },
						cr = 138088,	-- Hexwood Sentry
					}),
				},
			}),
			q(53312, {	-- Burnished Platinum
				requireSkill = MINING,
				groups = {
					objective(1, {	-- 0/1 Burnished Platinum
						provider = { "i", 163624 },	-- Burnished Platinum
					}),
				},
			}),
			q(55264, {	-- Calligraphy
				races = ALLIANCE_ONLY,
			}),
			q(51528),	-- Captain Leadfist
			q(51920),	-- Cottontail Matron
			petbattle(q(52009, {	-- Crab People
				filterID = BATTLE_PETS,
			})),
			q(51706, {	-- Deadwood
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/100% Destroy Witch Forces
						providers = {
							{ "n", 134185 },	-- Hexwood Seer
							{ "n", 134187 },	-- Hexwood Binder
							{ "n", 134208 },	-- Crimson Evoker
							{ "n", 134186 },	-- Timber Mongrel
							{ "n", 134188 },	-- Timber Mongrel
							{ "n", 134211 },	-- Heartwood Soldier
						},
					}),
				},
			}),
			q(51461),	-- Deathcap
			q(53317, {	-- Dense Storm Silver
				requireSkill = MINING,
				groups = {
					objective(1, {	-- 0/1 Dense Storm Silver
						provider = { "i", 163629 },	-- Dense Storm Silver
					}),
				},
			}),
			q(51754, {	-- Dogged Tenacity
				isWorldQuest = true,
			}),
			q(54665, {	-- Duchess Fallensong (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Duchess Fallensong the Frigid slain
						provider = { "n", 148563 },	-- Duchess Fallensong the Frigid
						coord = { 40.2, 50.6, DRUSTVAR },
					}),
				},
			}),
			q(51747, {	-- Early Warning
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/9 Alliance Forces killed
						providers = {
							{ "n", 138808 },	-- Sentinel Shadowblade
							{ "n", 138809 },	-- Alliance Soldier
							{ "n", 138791 },	-- Amaeas Starbough
						},
						coords = {
							{ 18.4, 8.0, DRUSTVAR },
							{ 19.6, 8.4, DRUSTVAR },
							{ 19.4, 8.4, DRUSTVAR },
						},
					}),
				},
			}),
			q(54449, {	-- Elemental Azerite (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Acquire Azerite
						provider = { "n", 146917 },	-- Enraged Azerite Elemental
					}),
					i(164767),	-- Unrefined Azerite Shard (QI!)
				},
			}),
			q(54448, {	-- Elemental Azerite (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Acquire Azerite
						provider = { "n", 146917 },	-- Enraged Azerite Elemental
					}),
					i(164767),	-- Unrefined Azerite Shard (QI!)
				},
			}),
			q(51919),	-- Emily Mayville
			q(53867, {	-- Engineer Bolthold (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Engineer Bolthold slain
						provider = { "n", 145465 },	-- Engineer Bolthold
						coord = { 27.6, 43.4, DRUSTVAR },
					}),
				},
			}),
			q(51527),	-- Executioner Blackwell
			q(51761, {	-- Familiar Foes
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/10 Enthralled Wildlife slain
						providers = {
							{ "n", 124885 },	-- Bewitched Darkmaw
							{ "n", 124890 },	-- Ensorcelled Bonepicker
						},
						coords = {
							{ 58.8, 29.8, DRUSTVAR },
							{ 59.4, 28.2, DRUSTVAR },
						},
					}),
					objective(3, {	-- 0/5 Bloody Banner burned
						provider = { "o", 302779 },	-- Bloody Banner
						coord = { 57.4, 28.4, DRUSTVAR },
					}),
				},
			}),
			q(51588, {	-- Familiar Foes
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/10 Enthralled Wildlife slain
						providers = {
							{ "n", 124885 },	-- Bewitched Darkmaw
							{ "n", 124890 },	-- Ensorcelled Bonepicker
						},
						coords = {
							{ 58.8, 29.8, DRUSTVAR },
							{ 59.4, 28.2, DRUSTVAR },
						},
					}),
					objective(3, {	-- 0/5 Bloody Banners burned
						provider = { "o", 302779 },	-- Bloody Banner
						coord = { 57.4, 28.4, DRUSTVAR },
					}),
				},
			}),
			q(53270, {	-- Flourishing Riverbud
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/10 Flourishing Riverbud
						provider = { "i", 163595 },	-- Flourishing Riverbud
					}),
				},
			}),
			q(53266, {	-- Flourishing Sea Stalks
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/10 Flourishing Sea Stalk
						provider = { "i", 163588 },	-- Flourishing Sea Stalk
					}),
				},
			}),
			q(51658, {	-- Fly the Coop!
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/5 Falconer's Key
						providers = {
							{ "i", 157840 },	-- Falconer's Key
							{ "o", 281326 },	-- Falcon Cage
						},
						coords = {
							{ 31.8, 25.5, DRUSTVAR },
							{ 31.9, 24.2, DRUSTVAR },
							{ 31.6, 24.9, DRUSTVAR },
							{ 31.4, 24.2, DRUSTVAR },
							{ 31.3, 24.8, DRUSTVAR },
						},
					}),
				},
			}),
			q(54507, {	-- Fungal Infestation (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Cleanse Teller Farm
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
			q(54506, {	-- Fungal Infestation (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Despoil Teller Farm
						providers = {
							{ "n", 148252 },	-- Slain Infantryman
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
						},
					}),
				},
			}),
			q(51887),	-- Fungi Trio
			q(53311, {	-- Gleaming Storm Silver
				requireSkill = MINING,
				groups = {
					objective(1, {	-- 0/1 Gleaming Storm Silver
						provider = { "i", 163623 },	-- Gleaming Storm Silver
					}),
				},
			}),
			q(51507),	-- Gorehorn
			q(51874),	-- Gorged Boar
			q(51909),	-- Grozgore
			q(51884),	-- Haywire Golem
			q(51604, {	-- Hunters Hunted
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Purge the woods
						providers = {
							{ "n", 129764 },	-- Hexcrazed Doe
							{ "n", 122961 },	-- Cursed Game-Hawk
							{ "n", 128361 },	-- Hexcrazed Greatstag
							{ "o", 271176 },	-- Bewitching Fetish
							{ "o", 271186 },	-- Disturbing Charm
							{ "o", 277191 },	-- Disturbing Charm
							{ "o", 277192 },	-- Disturbing Charm
							{ "o", 277193 },	-- Disturbing Charm
							{ "n", 129835 },	-- Gorehorn <Trophy Buck>
							{ "n", 129877 },	-- Ensorcelled Hare
							{ "n", 129904 },	-- Cottontail Matron
							{ "n", 138267 },	-- Injured Hunter
						},
					}),
				},
			}),
			q(51764, {	-- Hunters Hunted
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Purge the woods
						providers = {
							{ "n", 129764 },	-- Hexcrazed Doe
							{ "n", 122961 },	-- Cursed Game-Hawk
							{ "n", 128361 },	-- Hexcrazed Greatstag
							{ "o", 271176 },	-- Bewitching Fetish
							{ "o", 271186 },	-- Disturbing Charm
							{ "o", 277191 },	-- Disturbing Charm
							{ "o", 277192 },	-- Disturbing Charm
							{ "o", 277193 },	-- Disturbing Charm
							{ "n", 129835 },	-- Gorehorn <Trophy Buck>
							{ "n", 129877 },	-- Ensorcelled Hare
							{ "n", 129904 },	-- Cottontail Matron
							{ "n", 138267 },	-- Injured Hunter
						},
					}),
				},
			}),
			q(51697, {	-- Hunting for Truffle Hunters (A)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Funggarians slain
						providers = {
							{ "n", 135901 },	-- Bloodbough Funggarian
							{ "n", 135902 },	-- Bloodbough Fungalmancer
						},
						coords = {
							{ 24.0, 41.0, DRUSTVAR },
							{ 25.2, 41.0, DRUSTVAR },
						},
					}),
					objective(2, {	-- 0/5 Lost Piglets saved
						provider = { "n", 138610 },	-- Lost Piglet
						coord = { 25.2, 41.0, DRUSTVAR },
					}),
				},
			}),
			q(51740),	-- Hunting for Truffle Hunters
			q(51467),	-- Hyo'gi
			q(54137, {	-- In Every Dark Corner (Faction Assault WQ)
				races = HORDE_ONLY,
				isDaily = true,
				groups = {
					objective(3, {	-- 0/100% Alliance army crushed
						providers = {
							{ "n", 148287 },	-- Purified Healer
							{ "n", 148366 },	-- Purified Soldier
							{ "n", 148279 },	-- Arom's Stand Watchman
							{ "n", 148349 },	-- Purified Protector
							{ "n", 148280 },	-- Arom's Stand Inquisitor <Order of Embers>
							{ "n", 148315 },	-- Purified Bulwark
							{ "n", 148317 },	-- Purified Crystal
							{ "n", 148288 },	-- Purified Warframe
							{ "n", 148289 },	-- Purified Battery
							{ "n", 149440 },	-- Purified World-Cleanser
							{ "n", 148380 },	-- Vindicator Caeduum
						},
					}),
				},
			}),
			q(54688, {	-- Inquisitor Erik (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Inquisitor Erik slain
						provider = { "n", 148717 },	-- Inquisitor Erik <Order of Embers>
						coord = { 27.8, 33.4, DRUSTVAR },
					}),
				},
			}),
			q(51693, {	-- Intercepting the Irontide
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Drive back the Irontide
						providers = {
							{ "n", 135771 },	-- Irontide Brigand <Irontide Raiders>
							{ "n", 135777 },	-- Irontide Bruiser <Irontide Raiders>
							{ "n", 135773 },	-- Irontide Mastiff
							{ "n", 135796 },	-- Captain Leadfist <Irontide Raiders>
							{ "o", 284451 },	-- Pirate Grog
							{ "o", 284461 },	-- Outlaw Cannon
						},
					}),
				},
			}),
			q(51742, {	-- Intercepting the Irontide
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Drive back the Irontide
						providers = {
							{ "n", 135771 },	-- Irontide Brigand <Irontide Raiders>
							{ "n", 135777 },	-- Irontide Bruiser <Irontide Raiders>
							{ "n", 135773 },	-- Irontide Mastiff
							{ "n", 135796 },	-- Captain Leadfist <Irontide Raiders>
							{ "o", 284451 },	-- Pirate Grog
							{ "o", 284461 },	-- Outlaw Cannon
						},
					}),
				},
			}),
			q(54689, {	-- Lights Out (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/100% Arom's Stand defenses breached
						providers = {
							{ "n", 148963 },	-- Arom's Stand Watchman
							{ "n", 148967 },	-- Purified Soldier
							{ "n", 148887 },	-- Purified Healer
							{ "n", 148966 },	-- Purified Protector
							{ "n", 148971 },	-- Arom's Stand Militiaman
							{ "n", 148800 },	-- Purified Bulwark
							{ "n", 148975 },	-- Reinforced Bulwark
							{ "n", 148978 },	-- Makeshift Barricade
							{ "n", 148964 },	-- Purified Battery
						},
					}),
					ach(13435, {	-- Doomsoul Surprise
						races = HORDE_ONLY,
					}),
				},
			}),
			q(51972),	-- Lost Goat
			q(53308, {	-- Luminous Monelite
				requireSkill = MINING,
				groups = {
					objective(1, {	-- 0/1 Luminous Monelite
						provider = { "i", 163609 },	-- Luminous Monelite
					}),
				},
			}),
			q(54690, {	-- Maddok the Sniper (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Maddok the Sniper slain
						provider = { "n", 148723 },	-- Maddok the Sniper
						coord = { 34.8, 33.0, DRUSTVAR },
					}),
				},
			}),
			q(54692, {	-- Magister Crystalynn
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Magister Crystalynn slain
						provider = { "n", 148739 },	-- Magister Crystalynn
						coord = { 39.4, 32.6, DRUSTVAR },
					}),
				},
			}),
			q(51433),	-- Matron Morana
			q(54686, {	-- Medical Emergency (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Doctor Lazane slain
						provider = { "n", 148695 },	-- Doctor Lazane <Field Surgeon>
						coord = { 31.6, 41.6, DRUSTVAR },
					}),
				},
			}),
			{	-- More Valuable Than Gold
				allianceQuestData = q(51707, {	-- More Valuable Than Gold (Alliance)
					races = ALLIANCE_ONLY,
				}),
				hordeQuestData = q(51743, {	-- More Valuable Than Gold (Horde)
					races = HORDE_ONLY,
				}),
				groups = {
					o(290975, {	-- Silver Nugget
						i(160577),	-- Silver Nugget (QI!)
					}),
				},
			},
			q(54650, {	-- Muk'luk (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Muk'luk slain
						provider = { "n", 148155 },	-- Muk'luk
						coord = { 33.6, 37.8, DRUSTVAR },
					}),
				},
			}),
			q(53979, {	-- Naga Attack!
				objective(1, {	-- 0/100% Repel the naga invaders
					providers = {
						{ "n", 145974 },	-- Banners Burned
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
			q(53963, {	-- Naga Attack!
				objective(1, {	-- 0/100% Repel the naga invaders
					providers = {
						{ "n", 145873 },	-- Banners Burned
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
			q(51620, {	-- Natural Resources
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Questionable Tuber collected
						provider = { "n", 138357 },	-- Questionable Tuber
					}),
					objective(2, {	-- 0/5 Intact Venom Gland
						provider = { "i", 151935 },	-- Intact Venom Gland
						coord = { 69.8, 39.8, DRUSTVAR },
						cr = 125452,	-- Shallows Saurolisk
					}),
					objective(3, {	-- 0/3 Pristine Quillrat Quill
						provider = { "i", 160516 },	-- Pristine Quillrat Quill
						coord = { 66.4, 42.4, DRUSTVAR },
						cr = 125401,	-- Invasive Quillrat
					}),
				},
			}),
			q(51768),	-- Natural Resources
			q(51908),	-- Nevermore
			petbattle(q(52218, {	-- Night Horrors
				filterID = BATTLE_PETS,
			})),
			q(54089, {	-- Omgar Doombow (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Omgar Doombow slain
						provider = { "n", 146607 },	-- Omgar Doombow
						coord = { 31.8, 33.0, DRUSTVAR },
					}),
				},
			}),
			q(51454, {	-- Once More Into Battle
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Join in the endless battle
						providers = {
							{ "n", 137788 },	-- Weary Spirit
							{ "n", 130849 },	-- Fallen Defender
							{ "n", 137758 },	-- Drust Evoker
							{ "n", 130848 },	-- Runic Warrior
							{ "n", 130868 },	-- Runic Bulwark
						},
					}),
				},
			}),
			q(53274, {	-- Overgrown Anchor Weed
				requireSkill = HERBALISM,
				races = ALLIANCE_ONLY,	-- probably?  reported as seen on an alliance character
				groups = {
					objective(1, {	-- 0/1 Overgrown Anchor Weed
						provider = { "i", 163601 },	-- Overgrown Anchor Weed
					}),
				},
			}),
			q(53282, {	-- Overgrown Anchor Weed
				requireSkill = HERBALISM,
				races = HORDE_ONLY,	-- probably?
				groups = {
					objective(1, {	-- 0/1 Overgrown Anchor Weed
						provider = { "i", 163601 },	-- Overgrown Anchor Weed
					}),
				},
			}),
			q(54666, {	-- Packmaster Swiftarrow (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Packmaster Swiftarrow slain
						provider = { "n", 148648 },	-- Packmaster Swiftarrow
						coord = { 44.0, 38.0, DRUSTVAR },
					}),
				},
			}),
			q(54472, {	-- Plowing the Field (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Alliance soldiers slain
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
				},
			}),
			q(51505),	-- Quillrat Matriarch
			q(51585, {	-- Quit Your Witchin'
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Fallhaven cleansed
						providers = {
							{ "n", 124170 },	-- Fallhaven Pig
							{ "n", 124382 },	-- Bonepicker Raven
							{ "n", 124173 },	-- Blightfly Swarm
							{ "n", 124548 },	-- Betsy <Shelvey's Prized Pig>
						},
						coords = {
							{ 58.2, 33.8, DRUSTVAR },
							{ 53.2, 35.2, DRUSTVAR },
							{ 58.4, 33.4, DRUSTVAR },
						},
					}),
				},
			}),
			q(51897),	-- Rimestone
			q(51710, {	-- Rise of the Yetis (A)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Chillfur Yeti slain
						provider = { "n", 127682 },	-- Chillfur Yeti
						coord = { 45.6, 34.0, DRUSTVAR },
					}),
					objective(2, {	-- 0/4 Awakened Dead slain
						provider = { "n", 136490 },	-- Awakened Dead
						coord = { 45.4, 30.0, DRUSTVAR },
					}),
					objective(3, {	-- 0/5 Lost Supplies
						providers = {
							{ "i", 164309 },	-- Lost Supplies
							{ "o", 302770 },	-- Lost Supplies
						},
						coords = {
							{ 43.6, 30.7, DRUSTVAR },
							{ 44.3, 36.3, DRUSTVAR },
							{ 45.0, 28.1, DRUSTVAR },
							{ 45.0, 32.5, DRUSTVAR },
							{ 45.1, 30.3, DRUSTVAR },
							{ 45.4, 34.6, DRUSTVAR },
							{ 45.8, 26.8, DRUSTVAR },
							{ 46.2, 36.6, DRUSTVAR },
						},
					}),
				},
			}),
			q(51739, {	-- Rise of the Yetis (H)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Chillfur Yeti slain
						provider = { "n", 127682 },	-- Chillfur Yeti
						coord = { 45.6, 34.0, DRUSTVAR },
					}),
					objective(2, {	-- 0/4 Awakened Dead slain
						provider = { "n", 136490 },	-- Awakened Dead
						coord = { 45.4, 30.0, DRUSTVAR },
					}),
					objective(3, {	-- 0/5 Lost Supplies
						providers = {
							{ "i", 164309 },	-- Lost Supplies
							{ "o", 302770 },	-- Lost Supplies
						},
						coords = {
							{ 43.6, 30.7, DRUSTVAR },
							{ 44.3, 36.3, DRUSTVAR },
							{ 45.0, 28.1, DRUSTVAR },
							{ 45.0, 32.5, DRUSTVAR },
							{ 45.1, 30.3, DRUSTVAR },
							{ 45.4, 34.6, DRUSTVAR },
							{ 45.8, 26.8, DRUSTVAR },
							{ 46.2, 36.6, DRUSTVAR },
						},
					}),
				},
			}),
			petbattle(q(52278, {	-- Rogue Azerite
				filterID = BATTLE_PETS,
			})),
			q(49397, {	-- Sausage Party
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Transformed Workers rescued
						provider = { "n", 137854 },	-- Rescued Worker
					}),
					objective(2, {	-- 0/8 Hexed Howler slain
						providers = {
							{ "n", 124814 },	-- Hexed Howler
							{ "n", 128513 },	-- Animated Guardian
						},
						coord = { 63.4, 30.2, DRUSTVAR },
					}),
				},
			}),
			q(51625),	-- Shell Game
			q(51906),	-- Sister Martha
			q(51683, {	-- Slash and Burn Tactics
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Frightened Woodsman rallied
						provider = { "n", 138525 },	-- Frightened Woodsman
						coord = { 70.6, 59.2, DRUSTVAR },
					}),
					objective(2, {	-- 0/8 Curseformed Familiar slain
						provider = { "n", 126151 },	-- Curseformed Familiar
						coord = { 69.4, 60.4, DRUSTVAR },
					}),
				},
			}),
			q(51431),	-- Soul Goliath
			q(51434),	-- Stone Golem
			q(52381, {	-- Supplies Needed: Lane Snapper
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Lane Snapper
						provider = { "i", 152546 },	-- Lane Snapper
					}),
				},
			}),
			q(51529),	-- Talon
			q(51672, {	-- Tangled Webs (A)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Kill spiders and egg sacs
						providers = {
							{ "n", 125130 },	-- Venomous Weaver
							{ "n", 125132 },	-- Skittering Spiderling
							{ "o", 290754 },	-- Egg Sac
							{ "n", 144214 },	-- Trapped Thornspeaker
						},
						coords = {
							{ 65.2, 57.0, DRUSTVAR },
							{ 66.0, 53.0, DRUSTVAR },
							{ 64.1, 56.1, DRUSTVAR },
							{ 67.0, 51.2, DRUSTVAR },
						},
					}),
				},
			}),
			q(51765, {	-- Tangled Webs (H)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Kill spiders and egg sacs
						providers = {
							{ "n", 125130 },	-- Venomous Weaver
							{ "n", 125132 },	-- Skittering Spiderling
							{ "o", 290754 },	-- Egg Sac
							{ "n", 144216 },	-- Highmountain Protector
						},
						coords = {
							{ 65.2, 57.0, DRUSTVAR },
							{ 66.0, 53.0, DRUSTVAR },
							{ 64.1, 56.1, DRUSTVAR },
							{ 65.8, 53.8, DRUSTVAR },
						},
					}),
				},
			}),
			q(54187, {	-- Tea for Two
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Conjured Horror slain
						provider = { "n", 122673 },	-- Conjured Horror
						coord = { 58.0, 47.8, DRUSTVAR },
					}),
				},
			}),
			q(54190, {	-- Tea for Two
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Conjured Horror slain
						provider = { "n", 122673 },	-- Conjured Horror
						coord = { 58.0, 47.8, DRUSTVAR },
					}),
				},
			}),
			q(54471, {	-- Tend the Wounded (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Wounded Infantrymen bandaged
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
						},
					}),
					objective(2, {	-- 0/1 Honorbound Priest
						provider = { "n", 147396 },	-- Honorbound Priest
					}),
					objective(3, {	-- 0/1 Deathstalker Assassin
						provider = { "n", 148513 },	-- Deathstalker Assassin
					}),
				},
			}),
			q(51970),	-- The Caterer
			q(55215),	-- The Cycle of Life
			q(51690, {	-- The Shadows of Corlain
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/4 Blighted Echo slain
						provider = { "n", 138543 },	-- Blighted Echo
						coord = { 31.6, 16.8, DRUSTVAR },
					}),
					objective(2, {	-- 0/8 Witches slain
						providers = {
							{ "n", 134237 },	-- Heartsbane Disciple
							{ "n", 134239 },	-- Coven Hexcaller
							{ "n", 134240 },	-- Coven Headmistress
							{ "n", 134310 },	-- Heartsbane Disciple
						},
						coords = {
							{ 31.0, 16.8, DRUSTVAR },
							{ 30.4, 17.6, DRUSTVAR },
							{ 35.6, 11.8, DRUSTVAR },
							{ 32.6, 19.8, DRUSTVAR },
						},
					}),
				},
			}),
			q(51746),	-- The Shadows of Corlain
			q(51667, {	-- This Bird You Cannot Change
				races = ALLIANCE_ONLY,
				qi = 157845,	-- Falconer's Whistle (PQI!)
				groups = {
					objective(1, {	-- 0/7 Wicker Charms destroyed
						provider = { "n", 138405 },	-- Wicker Charm
					}),
				},
			}),
			q(51767, {	-- Trapline
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/4 Watchful Raven slain
						provider = { "n", 125411 },	-- Watchful Raven
						coord = { 69.0, 43.4, DRUSTVAR },
					}),
					objective(2, {	-- 0/6 Darkmaw Prowler slain
						provider = { "n", 125464 },	-- Darkmaw Prowler
						coord = { 68.4, 43.0, DRUSTVAR },
					}),
				},
			}),
			q(51619, {	-- Trapline
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/4 Watchful Raven slain
						provider = { "n", 125411 },	-- Watchful Raven
						coord = { 69.0, 43.4, DRUSTVAR },
					}),
					objective(2, {	-- 0/6 Darkmaw Prowler slain
						provider = { "n", 125464 },	-- Darkmaw Prowler
						coord = { 68.4, 43.0, DRUSTVAR },
					}),
				},
			}),
			q(51397, {	-- Up In Your Drill
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Mining Machine commandeered
						provider = { "n", 137518 },	-- Goblin Mining Machine
						coord = { 35.0, 37.8, DRUSTVAR },
					}),
					objective(2, {	-- 0/100% Horde drilled
						providers = {
							{ "n", 138456 },	-- Bilgewater Incinerator
							{ "n", 138457 },	-- Krazzlefrazz Guard
							{ "n", 138459 },	-- Bilgewater Worker
							{ "n", 138458 },	-- Krazzlefrazz Officer
						},
						coords = {
							{ 36.2, 36.8, DRUSTVAR },
							{ 35.6, 37.6, DRUSTVAR },
							{ 36.2, 36.6, DRUSTVAR },
							{ 35.8, 37.4, DRUSTVAR },
						},
					}),
				},
			}),
			q(51508),	-- Vicemaul
			q(51530, {	-- Wedding Crashers
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Terrified Guests rescued
						provider = { "n", 137909 },	-- Terrified Guest
						coord = { 25.0, 15.2, DRUSTVAR },
					}),
					objective(2, {	-- 0/6 Wedding Gifts collected
						provider = { "n", 137938 },	-- Wedding Gift
					}),
					objective(3, {	-- 0/10 Invader slain
						providers = {
							{ "n", 137921 },	-- Invading Timberclaw
							{ "n", 137937 },	-- Invading Timberfang
						},
						coords = {
							{ 23.6, 14.4, DRUSTVAR },
							{ 23.2, 14.6, DRUSTVAR },
						},
					}),
				},
			}),
			q(54011, {	-- Wet Work: Arom's Stand (Faction Assault WQ)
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
			q(51457),	-- Whargarble the Ill-Tempered
			petbattle(q(52297, {	-- What's the Buzz?
				filterID = BATTLE_PETS,
			})),
			q(51676, {	-- What a Gull Wants (A)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Ravenous Gull slain
						provider = { "n", 127530 },	-- Ravenous Gull
						coord = { 71.0, 52.0, DRUSTVAR },
					}),
					objective(2, {	-- 0/9 Mudfish Innards
						providers = {
							{ "i", 167097 },	-- Mudfish Innards
							{ "o", 302939 },	-- Intact Mudfish
							{ "o", 290775 },	-- Intact Mudfish
						},
						coords = {
							{ 70.0, 49.8, DRUSTVAR },
							{ 70.4, 52.2, DRUSTVAR },
							{ 70.4, 54.3, DRUSTVAR },
							{ 69.6, 55.6, DRUSTVAR },
						},
					}),
					objective(3, {	-- 0/5 Fishing Rod reeled in
						provider = { "n", 144217 },	-- Fishing Rod
					}),
				},
			}),
			q(51769, {	-- What a Gull Wants (H)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Ravenous Gull slain
						provider = { "n", 127530 },	-- Ravenous Gull
						coord = { 71.0, 52.0, DRUSTVAR },
					}),
					objective(2, {	-- 0/9 Mudfish Innards
						providers = {
							{ "i", 167097 },	-- Mudfish Innards
							{ "o", 302939 },	-- Intact Mudfish
							{ "o", 290775 },	-- Intact Mudfish
						},
						coords = {
							{ 70.0, 49.8, DRUSTVAR },
							{ 70.4, 52.2, DRUSTVAR },
							{ 70.4, 54.3, DRUSTVAR },
							{ 69.6, 55.6, DRUSTVAR },
						},
					}),
					objective(3, {	-- 0/5 Fishing Rods reeled in
						provider = { "n", 144217 },	-- Fishing Rod
					}),
				},
			}),
			q(51686, {	-- Where My Witches at?
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Dormant Ravager controlled
						provider = { "n", 138532 },	-- Dormant Ravager
						coord = { 70.0, 60.4, DRUSTVAR },
					}),
					objective(2, {	-- 0/100% Slay Heartsbane minions
						providers = {
							{ "n", 126410 },	-- Heartsbane Acolyte
							{ "n", 129059 },	-- Curseformed Servitor
							{ "n", 131669 },	-- Jagged Hound
							{ "n", 137851 },	-- Blighted Essence
							{ "n", 129058 },	-- Curseformed Thrasher
							{ "n", 129656 },	-- Thornhound
							{ "n", 137850 },	-- Blighted Fiend
							{ "n", 137748 },	-- Grotesque Thrall
							{ "n", 137842 },	-- Grotesque Thrall
							{ "n", 130083 },	-- Curseformed Ravager
						},
					}),
				},
			}),
			q(51694, {	-- Which Witch?
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Corlain Refugee tested
						providers = {
							{ "n", 129575 },	-- Corlain Refugee
							{ "n", 129641 },	-- Corlain Refugee
						},
						coord = { 37.8, 50.2, DRUSTVAR },
					}),
					i(160571),	-- Lucille's Sewing Needle (QI!)
				},
			}),
			q(51988),	-- Whitney "Steelclaw" Ramsay
			q(51682, {	-- Witches by the Dozen (A)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/4 Blighted Horror slain
						provider = { "n", 137568 },	-- Blighted Horror
						coord = { 31.0, 19.2, DRUSTVAR },
					}),
					objective(2, {	-- 0/12 Witches slain
						providers = {
							{ "n", 134237 },	-- Heartsbane Disciple
							{ "n", 134239 },	-- Coven Hexcaller
							{ "n", 134240 },	-- Coven Headmistress
							{ "n", 134310 },	-- Heartsbane Disciple
						},
						coords = {
							{ 31.0, 16.8, DRUSTVAR },
							{ 30.4, 17.6, DRUSTVAR },
							{ 35.6, 11.8, DRUSTVAR },
							{ 32.6, 19.8, DRUSTVAR },
						},
					}),
				},
			}),
			q(51738, {	-- Witches by the Dozen (H)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/4 Blighted Horror slain
						provider = { "n", 137568 },	-- Blighted Horror
						coord = { 31.0, 19.2, DRUSTVAR },
					}),
					objective(2, {	-- 0/12 Witches slain
						providers = {
							{ "n", 134237 },	-- Heartsbane Disciple
							{ "n", 134239 },	-- Coven Hexcaller
							{ "n", 134240 },	-- Coven Headmistress
							{ "n", 134310 },	-- Heartsbane Disciple
						},
						coords = {
							{ 31.0, 16.8, DRUSTVAR },
							{ 30.4, 17.6, DRUSTVAR },
							{ 35.6, 11.8, DRUSTVAR },
							{ 32.6, 19.8, DRUSTVAR },
						},
					}),
				},
			}),
			q(53273, {	-- Winter's Kiss Cluster
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/1 Winter's Kiss Cluster
						provider = { "n", 143407 },	-- Winter's Kiss Cluster
						coord = { 36.4, 36.0, DRUSTVAR },
					}),
				},
			}),
			q(52424, {	-- Work Order: Battle Flag: Rallying Swiftness
				requireSkill = TAILORING,
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/2 Battle Flag: Rallying Swiftness
						provider = { "i", 154705 },	-- Battle Flag: Rallying Swiftness
					}),
					i(162445),	-- Pattern: Battle Flag: Rallying Swiftness [Rank 3] (RECIPE!)
				},
			}),
			q(50991, {	-- Work Order: Blood-Stained Bone
				requireSkill = SKINNING,
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Blood-Stained Bone
						provider = { "i", 154164 },	-- Blood-Stained Bone
					}),
				},
			}),
			q(52390, {	-- Work Order: Contract: Order of Embers
				requireSkill = INSCRIPTION,
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/3 Contract: Order of Embers
						provider = { "i", 153662 },	-- Contract: Order of Embers
					}),
					i(162362),	-- Technique: Contract: Order of Embers [Rank 3] (RECIPE!)
				},
			}),
			q(52414, {	-- Work Order: Drums of the Maelstrom
				requireSkill = LEATHERWORKING,
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/2 Drums of the Maelstrom
						provider = { "i", 154167 },	-- Drums of the Maelstrom
					}),
				},
			}),
			q(52357, {	-- Work Order: Enchant Weapon - Quick Navigation
				requireSkill = ENCHANTING,
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/2 Enchant Weapon - Quick Navigation
						provider = { "i", 159786 },	-- Enchant Weapon - Quick Navigation
					}),
					i(162314),	-- Formula: Enchant Weapon - Quick Navigation [Rank 3] (RECIPE!)
				},
			}),
			q(52365, {	-- Work Order: F.R.I.E.D.
				requireSkill = ENGINEERING,
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 F.R.I.E.D.
						provider = { "i", 153490 },	-- F.R.I.E.D.
					}),
					i(162331),	-- Schematic: F.R.I.E.D. [Rank 3] (RECIPE!)
				},
			}),
			q(52407, {	-- Work Order: Golden Beryl
				requireSkill = JEWELCRAFTING,
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Golden Beryl
						providers = {
							{ "i", 153700 },	-- Golden Beryl
							{ "o", 322616 },	-- Precious Geode
							{ "o", 322617 },	-- Precious Geode
							{ "o", 322618 },	-- Precious Geode
						},
					}),
				},
			}),
			q(50987, {	-- Work Order: Monelite Ore
				requireSkill = MINING,
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Monelite Ore
						provider = { "i", 152512 },	-- Monelite Ore
						crs = {
							123713,	-- Azerite Nibbler
							130868,	-- Runic Bulwark
							136613,	-- Infused Crag
							136614,	-- Infused Bedrock
							136615,	-- Azerite-Infused Elemental
						},
					}),
				},
			}),
			q(52334, {	-- Work Order: Potion of Concealment
				requireSkill = ALCHEMY,
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/3 Potion of Concealment
						provider = { "i", 152503 },	-- Potion of Concealment
					}),
					i(162260),	-- Recipe: Potion of Concealment [Rank 3] (RECIPE!)
				},
			}),
			q(52406, {	-- Work Order: Rubellite
				requireSkill = JEWELCRAFTING,
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Rubellite
						providers = {
							{ "i", 153701 },	-- Rubellite
							{ "o", 322618 },	-- Precious Geode
							{ "o", 322619 },	-- Precious Geode
							{ "o", 322615 },	-- Precious Geode
						},
					}),
				},
			}),
			q(50986, {	-- Work Order: Sea Stalk
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Sea Stalk
						provider = { "i", 152511 },	-- Sea Stalk
					}),
				},
			}),
			q(50985, {	-- Work Order: Siren's Pollen
				requireSkill = HERBALISM,
				races = ALLIANCE_ONLY,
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
			q(50994, {	-- Work Order: Tempest Hide
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/15 Tempest Hide
						provider = { "i", 154722 },	-- Tempest Hide
						crs = {
							124170,	-- Fallhaven Pig
							124814,	-- Hexed Howler
							124885,	-- Bewitched Darkmaw
							125401,	-- Invasive Quillrat
							125464,	-- Darkmaw Prowler
							127682,	-- Chillfur Yeti
							127806,	-- Mountain Greatstag
							127807,	-- Mountain Doe
							128361,	-- Hexcrazed Greatstag
							129764,	-- Hexcrazed Doe
							129877,	-- Ensorcelled Hare
							133501,	-- Hexed Brambleback
						},
					}),
				},
			}),
			q(52364, {	-- Work Order: Thermo-Accelerated Plague Spreader
				requireSkill = ENGINEERING,
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Thermo-Accelerated Plague Spreader
						provider = { "i", 153494 },	-- Thermo-Accelerated Plague Spreader
					}),
					i(162332),	-- Schematic: Thermo-Accelerated Plague Spreader [Rank 3] (RECIPE!)
				},
			}),
			q(54711, {	-- Zillie Wunderwrench and Grizzwald (Faction Assault WQ)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Zillie Wunderwrench slain
						provider = { "n", 148862 },	-- Zillie Wunderwrench
						coord = { 39.4, 40.0, DRUSTVAR },
					}),
				},
			}),
			q(54488, {	-- Zul'aki the Headhunter (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Zul'aki the Headhunter slain
						provider = { "n", 148146 },	-- Zul'aki the Headhunter
						coord = { 31.0, 36.0, DRUSTVAR },
					}),
				},
			}),
		})),
	},
});
