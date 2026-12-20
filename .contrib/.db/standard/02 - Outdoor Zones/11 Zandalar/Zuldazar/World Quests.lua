---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(ZANDALAR, ZULDAZAR, {
	timeline = { ADDED_8_0_1 },
	groups = {
		n(WORLD_QUESTS, sharedData({
			isWorldQuest = true,
			lvl = { 50 },
		}, {
			petbattle(q(52923, {	-- Add More to the Collection
				provider = { "n", 142114 },	-- Talia Sparkbrow
			})),
			q(50864),	-- Atal'zul Gotaka
			q(50863),	-- Avatar of Xolotal
			q(52858),	-- Azerite Empowerment
			q(51444),	-- Azerite Empowerment
			q(51179),	-- Azerite Madness
			q(52877),	-- Azerite Mining
			q(51450),	-- Azerite Mining
			q(54016, {	-- Azerite Transport (Faction Assault WQ)
				races = HORDE_ONLY,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Caravan Leader slain
						provider = { "n", 145391 },	-- Caravan Leader
						coord = { 77.2, 37.6, ZULDAZAR },
					}),
				},
			}),
			q(51175),	-- Azerite Wounds
			q(51642),	-- Beachhead
			q(50527, {	-- Behind Mogu Lines
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Chao's report received
						provider = { "n", 134117 },	-- Chao
						coord = { 47.6, 66.2, ZULDAZAR },
					}),
					objective(2, {	-- 0/1 Feng's report received
						provider = { "n", 134125 },	-- Feng
						coord = { 47.2, 62.6, ZULDAZAR },
					}),
					objective(3, {	-- 0/1 Pao-me's report received
						provider = { "n", 134126 },	-- Pao-me
						coord = { 45.2, 61.2, ZULDAZAR },
					}),
					objective(4, {	-- 0/8 Mogu slain
						providers = {
							{ "n", 127762 },	-- Kao-Tien Marauder
							{ "n", 128447 },	-- Stormbound Conqueror
							{ "n", 128474 },	-- Jao-Ti the Thunderous
							{ "n", 133865 },	-- Kao-Tien Subjugator
							{ "n", 127778 },	-- Kao-Tien Stormbinder
							{ "n", 128472 },	-- Subjugator Zheng
							{ "n", 128586 },	-- Enthralled Tempest
						},
					}),
				},
			}),
			q(54537, {	-- Bilestomper (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Bilestomper slain
						provider = { "n", 148428 },	-- Bilestomper
						coord = { 75.2, 49.4, ZULDAZAR },
					}),
				},
			}),
			q(50652, {	-- Biting the Hand that Feeds Them
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Savagemane Hatchling Fed
						provider = { "n", 134619 },	-- Savagemane Hatchling
						coord = { 70.0, 40.2, ZULDAZAR },
					}),
					objective(2, {	-- 0/5 Fresh Meat
						provider = { "i", 158184 },	-- Fresh Meat
						crs = {
							122504,	-- Savagemane Ravasaur
							130754,	-- Muddy Riverbeast
							139365,	-- Queenfeather <Savagemane Matriarch>
							148871,	-- Voidcrafted Ravasaur
						},
					}),
				},
			}),
			q(54523, {	-- Blinky Gizmospark (Faction Assault WQ)
				races = HORDE_ONLY,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Blinky Gizmospark slain
						provider = { "n", 148322 },	-- Blinky Gizmospark
						coord = { 76.2, 33.4, ZULDAZAR },
					}),
				},
			}),
			q(50862),	-- Bloodbulge
			q(53304, {	-- Blooming Siren's Sting
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/1 Blooming Siren's Sting Gathered
						provider = { "n", 143404 },	-- Blooming Siren's Sting
					}),
				},
			}),
			q(53303, {	-- Blooming Star Moss
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/1 Blooming Star Moss Gathered
						provider = { "n", 143403 },	-- Blooming Star Moss
					}),
				},
			}),
			q(50868),	-- Bramblewing
			q(50578),	-- Bring Ruin Again
			q(51475),	-- Brutal Escort
			q(55344, {	-- Calligraphy
				races = HORDE_ONLY,
			}),
			q(50966, {	-- Cleanup Crew
				groups = {
					objective(1, {	-- 0/10 7th Legion Sailor slain
						providers = {
							{ "n", 135858 },	-- 7th Legion Sailor
							{ "n", 136075 },	-- Injured Shipwrecked Sailor
							{ "n", 137849 },	-- 7th Legion Windfinder
							{ "n", 135863 },	-- 7th Legion Sailor
							{ "n", 136897 },	-- Injured Shipwrecked Sailor
						},
					}),
					objective(2, {	-- 0/5 Bundle of Supplies
						providers = {
							{ "i", 160703 },	-- Bundle of Supplies
							{ "o", 284468 },	-- 7th Legion Supply Crate
						},
					}),
				},
			}),
			q(54524, {	-- Crate n' Barrel (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Command a Burly Deckhand
						provider = { "n", 148328 },	-- Burly Deckhand
						coord = { 77.0, 36.4, ZULDAZAR },
					}),
					pvp(ach(13439, {	-- Boxing Match (A)
						races = ALLIANCE_ONLY,
					})),
				},
			}),
			q(54516, {	-- Crate n' Barrel (Faction Assault WQ)
				races = HORDE_ONLY,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Command a Peon
						provider = { "n", 148229 },	-- Extra Buff Peon
						coord = { 75.4, 40.6, ZULDAZAR },
					}),
					pvp(ach(13438, {	-- Boxing Match (H)
						races = HORDE_ONLY,
					})),
				},
			}),
			q(50854),	-- Crimsonclaw
			petbattle(q(52892)),	-- Critters are Friends, Not Food
			q(50651, {	-- Cut Off Potential
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Preserves Beasts darted
						provider = { "i", 158185 },	-- Poison Dart
					}),
					objective(2, {	-- 0/1 Zandalari Beastkeeper slain
						provider = { "n", 134585 },	-- Zandalari Beastkeeper
						coord = { 68.6, 20.4, ZULDAZAR },
					}),
				},
			}),
			q(50871),	-- Daggerjaw
			q(51084),	-- Dark Chronicler
			q(50875),	-- Darkspeaker Jo'la
			q(53328, {	-- Dense Storm Silver
				requireSkill = MINING,
				groups = {
					objective(1, {	-- 0/1 Dense Storm Silver
						provider = { "i", 163629 },	-- Dense Storm Silver
					}),
				},
			}),
			q(54513, {	-- Dino Time! (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Dinomancer Dajingo slain
						provider = { "n", 148264 },	-- Dinomancer Dajingo
						coord = { 67.2, 37.4, ZULDAZAR },
					}),
				},
			}),
			q(54527, {	-- Dinohunter Wildbeard (Faction Assault WQ)
				races = HORDE_ONLY,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Dinohunter Wildbeard slain
						provider = { "n", 148343 },	-- Dinohunter Wildbeard
						coord = { 64.8, 39.8, ZULDAZAR },
					}),
				},
			}),
			q(54511, {	-- Down with the Death Captains! (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Detheca slain
						provider = { "n", 148253 },	-- Death Captain Detheca
						coord = { 78.6, 55.8, ZULDAZAR },
					}),
					objective(2, {	-- 0/1 Danielle slain
						provider = { "n", 148257 },	-- Death Captain Danielle
						coord = { 78.6, 55.8, ZULDAZAR },
					}),
					objective(3, {	-- 0/1 Delilah slain
						provider = { "n", 148259 },	-- Death Captain Delilah
						coord = { 78.6, 55.8, ZULDAZAR },
					}),
				},
			}),
			q(53329, {	-- Ductile Platinum
				requireSkill = MINING,
				groups = {
					objective(1, {	-- 0/1 Ductile Platinum
						provider = { "i", 163630 },	-- Ductile Platinum
					}),
				},
			}),
			q(51373, {	-- Ears Everywhere
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Zandalari Spy slain
						providers = {
							{ "n", 137489 },	-- Zandalari Spy
							{ "n", 137491 },	-- Ear of the Zandalari
						},
						coords = {
							{ 56.8, 23.2, ZULDAZAR },
							{ 56.4, 23.6, ZULDAZAR },
						},
					}),
				},
			}),
			q(51815, {	-- Eggstermination (A)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Feathered Viper Eggs destroyed
						provider = { "n", 132413 },	-- Feathered Viper Egg
						coord = { 64.8, 19.0, ZULDAZAR },
					}),
				},
			}),
			q(50571, {	-- Eggstermination (H)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Feathered Viper Eggs destroyed
						provider = { "n", 132413 },	-- Feathered Viper Egg
						coord = { 64.8, 19.0, ZULDAZAR },
					}),
				},
			}),
			q(50969, {	-- Emergency Management
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Forsaken Deathguard slain
						providers = {
							{ "n", 135886 },	-- Forsaken Deathguard
							{ "n", 137771 },	-- Bleak Conjurer
						},
						coord = { 83.2, 54.6, ZULDAZAR },
					}),
					objective(2, {	-- 0/5 Injured Sailor Healed
						provider = { "n", 136897 },	-- Injured Shipwrecked Sailor
						coord = { 79.0, 54.0, ZULDAZAR },
					}),
				},
			}),
			q(50548, {	-- Enforcing the Will of the King
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Enforce the Will of Rastakhan
						providers = {
							{ "n", 129752 },	-- Mindslaved Gurubashi
							{ "n", 130219 },	-- Mindslaved Berserker
							{ "n", 130221 },	-- Jambani Chosen
							{ "n", 134156 },	-- Jambani Crusher
							{ "n", 129487 },	-- Jambani Crusher
							{ "n", 129513 },	-- Jambani Spirit Twister
							{ "n", 128933 },	-- Howling Voodoo Mask
							{ "n", 133375 },	-- Howling Voodoo Mask
						},
					}),
					objective(2, {	-- 0/1 Mindbreaker Chant
						provider = { "i", 157867 },	-- Mindbreaker Chant
					}),
				},
			}),
			q(53301, {	-- Flourishing Sea Stalks
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/10 Flourishing Sea Stalk
						provider = { "i", 163588 },	-- Flourishing Sea Stalk
					}),
				},
			}),
			q(50877),	-- Gahz'ralka
			h(q(54505, {	-- Get on the Payload (Faction Assault WQ)
				h(ach(13441)),	-- Pushing the Payload (H)
			})),
			q(50870),	-- G'Naat
			q(54243, {	-- Gobliteration
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Stabilize Magma Elemental
						provider = { "i", 160058 },	-- Stabilize Magma Elemental
					}),
				},
			}),
			q(50857),	-- Golrakahn
			q(54298, {	-- Gravity Matters (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 X-52 Delevitator
						providers = {
							{ "i", 165878 },	-- X-52 Delevitator
							{ "o", 312047 },	-- X52 Delevitator
						},
						coord = { 77.4, 55.4, ZULDAZAR },
					}),
					objective(2, {	-- 0/10 Pterrordax repelled
						provider = { "n", 147839 },	-- Pterrordax Rider
						coord = { 78.6, 54.4, ZULDAZAR },
					}),
				},
			}),
			q(50874),	-- Hakbi the Risen
			q(54162, {	-- Hard Landing (Faction Assault WQ)
				races = HORDE_ONLY,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 BOOM-O-MATIC 9000
						providers = {
							{ "i", 165877 },	-- BOOM-O-MATIC 9000
							{ "o", 311900 },	-- BOOM-O-MATIC 9000
						},
						coord = { 76.8, 48.9, ZULDAZAR },
					}),

				},
			}),
			q(53327, {	-- Hardened Monelite
				requireSkill = MINING,
				groups = {
					objective(1, {	-- 0/1 Hardened Monelite
						provider = { "i", 163628 },	-- Hardened Monelite
					}),
				},
			}),
			q(50846),	-- Headhunter Lee'za
			q(51497, {	-- Hex Education
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Priests hexed
						provider = { "i", 160307 },	-- Raal's Hexing Stick
					}),
				},
			}),
			q(54132, {	-- Horde of Heroes (Faction Assault WQ)
				provider = { "n", 135447 },	-- Ransa Greyfeather <The Honorbound Emissary>
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Meet up with Usha Eyegouge
						provider = { "n", 147157 },	-- Usha Eyegouge
					}),
					objective(4, {	-- 0/5 Siege Engine slain
						provider = { "n", 147184 },	-- Siege Engine
					}),
					objective(5, {	-- 0/1 Siege Tower slain
						provider = { "n", 147181 },	-- Siege Tower
					}),
					objective(8, {	-- 0/15 7th Legion Troops slain
						providers = {
							{ "n", 145769 },	-- 7th Legion Battlemage
							{ "n", 147207 },	-- Battleready Champion
							{ "n", 149203 },	-- 7th Legion Footman
							{ "n", 147195 },	-- 7th Legion Footman
							{ "n", 147239 },	-- 7th Legion Scout
							{ "n", 148746 },	-- Bennel Swiftstrike <Force Commander>
						},
					}),
				},
			}),
			a(q(51178, {	-- Hundred Troll Holdout (A)
				ach(13035),	-- By de Power of de Loa!
			})),
			h(q(51232, {	-- Hundred Troll Holdout (H)
				ach(13035),	-- By de Power of de Loa!
			})),
			q(51305),	-- Jelly Clouds (possibly NYI?)
			q(50859),	-- Kandak
			q(50869),	-- Kiboku
			q(50547),	-- Knives of Zul
			q(50852),	-- Lady Seirine
			q(50885),	-- Lei-zhi
			q(51636),	-- Make Loh Go
			q(50876),	-- Murderbeak
			q(54051, {	-- Naga Attack!
				objective(1, {	-- 0/100% Repel the naga invaders
					providers = {
						{ "n", 146376 },	-- Captive Tortollan
						{ "n", 146397 },	-- Banners Burned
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
			q(54060, {	-- Naga Attack!
				objective(1, {	-- 0/100% Repel the naga invaders
					providers = {
						{ "n", 146517 },	-- Captive Tortollan
						{ "n", 146519 },	-- Banners Burned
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
			q(54508, {	-- No Bridge Too Dire (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Siegebreaker Vol'gar slain
						provider = { "n", 148231 },	-- Siegebreaker Vol'gar
						coord = { 76.2, 35.6, ZULDAZAR },
					}),
				},
			}),
			q(50855, {	-- Old R'gal
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Old R'gal slain
						provider = { "n", 122639 },	-- Old R'gal <Strength of Rezan>
						coord = { 50.0, 59.6, DAZARALOR },
					}),
					i(160509),	-- Echoes of Rezan (TOY!)
				},
			}),
			q(51495),	-- Old Rotana
			q(53305, {	-- Overgrown Anchor Weed
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/1 Overgrown Anchor Weed
						provider = { "i", 163601 },	-- Overgrown Anchor Weed
					}),
				},
			}),
			q(54535, {	-- Portal Keeper Romiir (Faction Assault WQ)
				races = HORDE_ONLY,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Portal Keeper Romiir slain
						provider = { "n", 148403 },	-- Portal Keeper Romiir
						coord = { 79.0, 44.4, ZULDAZAR },
					}),
				},
			}),
			q(50574, {	-- Preservation Methods
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Preserves Beasts darted
						provider = { "i", 158067 },	-- Potent Inoculation Dart
					}),
				},
			}),
			q(51816, {	-- Pterrible Ingredients
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Pterrordax Salivary Gland
						provider = { "i", 158177 },	-- Pterrordax Salivary Gland
						crs = {
							122113,	-- Pterrordax Skyrender
							133854,	-- Wild Pterrorchick
						},
					}),
				},
			}),
			q(50633, {	-- Pterrible Ingredients
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Pterrordax Salivary Gland
						provider = { "i", 158177 },	-- Pterrordax Salivary Gland
						crs = {
							122113,	-- Pterrordax Skyrender
							133854,	-- Wild Pterrorchick
						},
					}),
				},
			}),
			q(50524),	-- Purify the Temple
			q(49068, {	-- Quelling the Cove
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Dreadpearl Disrupted
						providers = {
							{ "n", 127833 },	-- Squallfin Pearlguard
							{ "n", 127835 },	-- Squallfin Tideweaver
							{ "n", 127836 },	-- Squallfin Oracle
							{ "n", 127839 },	-- Squallfin Sailsplitter
							{ "n", 129433 },	-- Squallfin Tadpole
							{ "n", 128632 },	-- Nazeshi Overseer
							{ "n", 129707 },	-- Nazeshi Hulk
							{ "n", 128604 },	-- Nazeshi Tempest-Wielder
						},
					}),
				},
			}),
			q(51821, {	-- Quelling the Cove
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Dreadpearl Disrupted
						providers = {
							{ "n", 127833 },	-- Squallfin Pearlguard
							{ "n", 127835 },	-- Squallfin Tideweaver
							{ "n", 127836 },	-- Squallfin Oracle
							{ "n", 129433 },	-- Squallfin Tadpole
							{ "n", 128632 },	-- Nazeshi Overseer
							{ "n", 129707 },	-- Nazeshi Hulk
							{ "n", 128604 },	-- Nazeshi Tempest-Wielder
							{ "n", 127839 },	-- Squallfin Sailsplitter
						},
					}),
				},
			}),
			q(50540, {	-- Rally the Rastari
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Rastari Defenders rallied
						provider = { "n", 134196 },	-- Rastari Defender
						coord = { 48.0, 63.8, ZULDAZAR },
					}),
					objective(2, {	-- 0/8 Mogu slain
						providers = {
							{ "n", 127762 },	-- Kao-Tien Marauder
							{ "n", 128447 },	-- Stormbound Conqueror
							{ "n", 128474 },	-- Jao-Ti the Thunderous
							{ "n", 133865 },	-- Kao-Tien Subjugator
							{ "n", 127778 },	-- Kao-Tien Stormbinder
							{ "n", 128472 },	-- Subjugator Zheng
							{ "n", 128586 },	-- Enthralled Tempest
						},
					}),
					i(157858),	-- Rastari Skull Whistle (QI!)
				},
			}),
			q(50636, {	-- Ravoracious
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Ravasaur Stomach Lining
						provider = { "i", 159755 },	-- Ravasaur Stomach Lining
						crs = {
							122504,	-- Savagemane Ravasaur
							131560,	-- Feral Ravasaur
							139365,	-- Queenfeather <Savagemane Matriarch>
							148871,	-- Voidcrafted Ravasaur
						},
					}),
				},
			}),
			q(51814, {	-- Ravoracious
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Ravasaur Stomach Lining
						provider = { "i", 159755 },	-- Ravasaur Stomach Lining
						crs = {
							122504,	-- Savagemane Ravasaur
							131560,	-- Feral Ravasaur
							139365,	-- Queenfeather <Savagemane Matriarch>
							148871,	-- Voidcrafted Ravasaur
						},
					}),
				},
			}),
			q(54532, {	-- Receding Treeline (Faction Assault WQ)
				races = HORDE_ONLY,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Jessibelle Moonshield slain
						provider = { "n", 148390 },	-- Jessibelle Moonshield
						coord = { 75.4, 36.0, ZULDAZAR },
					}),
					objective(2, {	-- 0/1 Ancient Defender slain
						provider = { "n", 148393 },	-- Ancient Defender
						coord = { 75.6, 36.0, ZULDAZAR },
					}),
				},
			}),
			q(54138, {	-- Ritual Rampage (Faction Assault WQ)
				provider = { "n", 135446 },	-- Vindicator Jaelaana <7th Legion Emissary>
				races = ALLIANCE_ONLY,
				lvl = 45,
				groups = {
					objective(2, {	-- 0/100% Horde forces slain
						providers = {
							{ "n", 147584 },	-- Apprentice Beastcaller
							{ "n", 147535 },	-- Beastcaller Guardian
						},
						coords = {
							{ 71.6, 38.8, ZULDAZAR },
							{ 67.8, 42.6, ZULDAZAR },
						},
					}),
					objective(3, {	-- 0/1 Mighty An'ja slain
						provider = { "n", 147930 },	-- Mighty An'ja
						coord = { 67.6, 45.0, ZULDAZAR },
					}),
				},
			}),
			q(52250, {	-- Saving Xibala
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Ride the Gryphon
						provider = { "n", 141793 },	-- Wildhammer Gryphon
						coord = { 40.4, 71.6, ZULDAZAR },
					}),
					objective(2, {	-- 0/50 Horde forces slain
						providers = {
							{ "n", 141626 },	-- Forsaken Battleguard
							{ "n", 141638 },	-- Forsaken Deckhand
							{ "n", 141765 },	-- Forsaken Apothecary
							{ "n", 141632 },	-- Forsaken Apothecary
							{ "n", 141750 },	-- Forsaken Deckhand
							{ "n", 141766 },	-- Forsaken Battleguard
						},
					}),
					objective(3, {	-- 0/1 Forsaken Blight Thrower destroyed
						provider = { "n", 141640 },	-- Forsaken Blight Thrower
						coord = { 35.6, 75.4, ZULDAZAR },
					}),
				},
			}),
			q(54504, {	-- Scout Captain Grizzleknob (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Scout Captain Grizzleknob slain
						provider = { "n", 148198 },	-- Scout Captain Grizzleknob
						coord = { 77.2, 41.8, ZULDAZAR },
					}),
				},
			}),
			q(50581, {	-- Scrolls and Scales
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Dreadcoil Seeker slain
						provider = { "n", 125174 },	-- Dreadcoil Seeker
						coord = { 82.8, 42.2, ZULDAZAR },
					}),
					objective(2, {	-- 0/4 Scroll of Gral
						providers = {
							{ "i", 158068 },	-- Scroll of Gral
							{ "o", 281652 },	-- Scroll of Gral
						},
						coords = {
							{ 78.2, 37.8, ZULDAZAR },
							{ 80.3, 37.2, ZULDAZAR },
							{ 80.8, 38.4, ZULDAZAR },
							{ 81.0, 39.7, ZULDAZAR },
							{ 81.1, 40.7, ZULDAZAR },
							{ 82.3, 39.4, ZULDAZAR },
							{ 83.1, 37.9, ZULDAZAR },
							{ 83.4, 39.4, ZULDAZAR },
						},
					}),
				},
			}),
			q(51822, {	-- Scrolls and Scales
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Dreadcoil Seeker slain
						provider = { "n", 125174 },	-- Dreadcoil Seeker
						coord = { 82.8, 42.2, ZULDAZAR },
					}),
					objective(2, {	-- 0/4 Scroll of Gral
						providers = {
							{ "i", 158068 },	-- Scroll of Gral
							{ "o", 281652 },	-- Scroll of Gral
						},
						coords = {
							{ 78.2, 37.8, ZULDAZAR },
							{ 80.3, 37.2, ZULDAZAR },
							{ 80.8, 38.4, ZULDAZAR },
							{ 81.0, 39.7, ZULDAZAR },
							{ 81.1, 40.7, ZULDAZAR },
							{ 82.3, 39.4, ZULDAZAR },
							{ 83.1, 37.9, ZULDAZAR },
							{ 83.4, 39.4, ZULDAZAR },
						},
					}),
				},
			}),
			q(51630),	-- Shell Game
			q(53883, {	-- Shores of Zuldazar (Faction Assault WQ)
				provider = { "n", 135447 },	-- Ransa Greyfeather <The Honorbound Emissary>
				races = HORDE_ONLY,
				lvl = 45,
				groups = {
					objective(2, {	-- 0/1 Ride the Trained Pterrordax to the target
						provider = { "n", 145710 },	-- Trained Pterrordax
						coord = { 66.4, 44.4, ZULDAZAR },
					}),
					objective(3, {	-- 0/6 Prisoners freed
						provider = { "n", 145807 },	-- Horde Prisoner
						coord = { 63.8, 46.2, ZULDAZAR },
					}),
					objective(5, {	-- 0/2 Fuel Stores sabotaged
						provider = { "n", 146223 },	-- Fuel Stores
					}),
					objective(6, {	-- 0/1 Ride the Trained Pterrordax to safety
						provider = { "n", 145742 },	-- Trained Pterrordax
						coord = { 63.4, 46.2, ZULDAZAR },
					}),
				},
			}),
			q(54522, {	-- Short for an Orc (Faction Assault WQ)
				races = HORDE_ONLY,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Eric Quietfist slain
						provider = { "n", 148308 },	-- Eric Quietfist
						coord = { 77.6, 48.4, ZULDAZAR },
					}),
				},
			}),
			petbattle(q(52938, {	-- Small Beginnings
				filterID = BATTLE_PETS,
			})),
			q(54712, {	-- Spell Components (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Report to Magister Umbric in the Feeding Grounds
						provider = { "n", 148895 },	-- Magister Umbric
						coord = { 71.2, 38.8, ZULDAZAR },
					}),
					objective(2, {	-- 0/20 Fresh Ravasaur Bits
						provider = { "i", 166460 },	-- Fresh Ravasaur Bits
						crs = {
							122060,	-- Direhorn Cow
							122224,	-- Direhorn Bull
							122504,	-- Savagemane Ravasaur
							131560,	-- Feral Ravasaur
							139365,	-- Queenfeather <Savagemane Matriarch>
							139703,	-- Young Savagelands Devilsaur
							139706,	-- Savagelands Devilsaur
							148871,	-- Voidcrafted Ravasaur
							148896,	-- Voidcrafted Ravasaur
							152296,	-- Hungry Savagelands Juvenile
						},
					}),
				},
			}),
			a(q(54498, {	-- Stack On The Tank
				a(ach(13440)),	-- Pushing the Payload (A)
			})),
			q(53165, {	-- Stopping Antiquities Theft
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Goblin Treasure Thieves
						providers = {
							{ "n", 140717 },	-- Bilgewater Treasure Thief
							{ "n", 140718 },	-- Bilgewater Gold Mook
						},
						coords = {
							{ 40.4, 40.4, ZULDAZAR },
							{ 40.0, 43.4, ZULDAZAR },
						},
					}),
				},
			}),
			q(50873),	-- Strange Egg
			q(50756, {	-- Subterranean Evacuation
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Kul Tiran Captive freed
						provider = { "i", 158652 },	-- Mole Machine Remote Control
					}),
					objective(2, {	-- 0/1 Interrogator Xi'pe slain
						provider = { "n", 135156 },	-- Interrogator Xi'pe
						coord = { 61.0, 64.4, ZULDAZAR },
					}),
				},
			}),
			q(51081),	-- Syrawon the Dominus
			q(50867),	-- Tambano
			q(51494),	-- The Blood Gate
			q(55304),	-- The Cycle of Life
			q(52248, {	-- The Shores of Xibala
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Dark Iron dwarves slain
						providers = {
							{ "n", 131814 },	-- Dark Iron Grenadier
							{ "n", 132188 },	-- Dark Iron Earthbreaker
						},
						coords = {
							{ 38.6, 72.6, ZULDAZAR },
							{ 39.4, 72.8, ZULDAZAR },
						},
					}),
				},
			}),
			q(52249, {	-- The Shores of Xibala
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Nightborne or Zandalari slain
						providers = {
							{ "n", 135864 },	-- Nightborne Envoy
							{ "n", 135865 },	-- Zandalari Drudge
						},
						coords = {
							{ 46.8, 71.4, ZULDAZAR },
							{ 46.6, 72.0, ZULDAZAR },
						},
					}),
				},
			}),
			q(54685, {	-- They Love Iron (Faction Assault WQ)
				races = HORDE_ONLY,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Speak to Kaz the Shrieker
						provider = { "n", 148702 },	-- Kaz the Shrieker
						coord = { 70.4, 36.4, ZULDAZAR },
					}),
					objective(2, {	-- 0/4 Dark Iron Mole Machine destroyed
						provider = { "n", 148433 },	-- Dark Iron Mole Machine
					}),
					objective(3, {	-- 0/12 Alliance forces slain
						providers = {
							{ "n", 148708 },	-- Crafted Linebreaker
							{ "n", 148737 },	-- Assault Earthshaper
							{ "n", 148741 },	-- Rear Assault Footman
						},
						coords = {
							{ 71.2, 36.0, ZULDAZAR },
							{ 72.0, 34.8, ZULDAZAR },
						},
					}),
				},
			}),
			q(50850),	-- Tia'Kawan
			q(54515, {	-- Tidebinder Maka (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Tidebinder Maka slain
						provider = { "n", 148276 },	-- Tidebinder Maka
						coord = { 83.2, 52.8, ZULDAZAR },
					}),
				},
			}),
			q(50592),	-- Tiny Terror
			q(50861),	-- Torraske the Eternal
			q(50847),	-- Twisted Child of Rezan
			q(50853, {	-- Umbra'rix
				groups = {
					objective(1, {	-- 0/1 Umbra'rix slain
						provider = { "n", 134717 },	-- Umbra'rix <Servant of Shadra>
						coord = { 49.0, 29.2, ZULDAZAR },
					}),
					n(134717, {	-- Umbra'rix
						description = "This rare is only up when its associated world quest is active.",
						questID = 50673,
						isDaily = true,	-- this questID seems to reset / trigger again when you complete the WQ
						coord = { 49.0, 29.2, ZULDAZAR },
						groups = {
							i(162617),	-- Shadraspawn Shoulderpads
						},
					}),
				},
			}),
			q(51374, {	-- Unending Gorilla Warfare
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Disrupt Da'kani Gorillas
						providers = {
							{ "n", 130953 },	-- Da'kani Pugilist
							{ "n", 130954 },	-- Da'kani Highbrow
							{ "n", 130948 },	-- King Da'ka <Lord of the Mists>
							{ "n", 131476 },	-- Zayoos <Da'kani Witch Doctor>
						},
						coords = {
							{ 51.2, 53.8, ZULDAZAR },
							{ 48.2, 51.8, ZULDAZAR },
							{ 46.8, 50.6, ZULDAZAR },
							{ 48.2, 54.2, ZULDAZAR },
						},
					}),
				},
			}),
			q(50287, {	-- Unending Gorilla Warfare
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Disrupt Da'kani Gorillas
						providers = {
							{ "n", 130953 },	-- Da'kani Pugilist
							{ "n", 130954 },	-- Da'kani Highbrow
							{ "n", 130948 },	-- King Da'ka <Lord of the Mists>
							{ "n", 131476 },	-- Zayoos <Da'kani Witch Doctor>
						},
						coords = {
							{ 51.2, 53.8, ZULDAZAR },
							{ 48.2, 51.8, ZULDAZAR },
							{ 46.8, 50.6, ZULDAZAR },
							{ 48.2, 54.2, ZULDAZAR },
						},
					}),
				},
			}),
			q(50872),	-- Warcrawler Karkithiss
			q(54017, {	-- Wet Work: Warbeast Kraal (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Speak with an SI:7 Infiltrator
						provider = { "n", 147369 },	-- SI:7 Infiltrator
						coord = { 69.2, 40.4, ZULDAZAR },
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
			q(50619),	-- What Goes Up
			q(50849),	-- Witch Doctor Habra'du
			q(51010, {	-- Work Order: Coarse Leather
				requireSkill = SKINNING,
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Coarse Leather
						provider = { "i", 152541 },	-- Coarse Leather
						crs = {
							130256,	-- Amani Bear
							130257,	-- Amani Battle Bear
							136796,	-- Smuggled Crawg
						},
					}),
				},
			}),
			q(52393, {	-- Work Order: Contract: Tortollan Seekers
				requireSkill = INSCRIPTION,
				groups = {
					objective(1, {	-- 0/3 Contract: Tortollan Seekers
						provider = { "i", 153667 },	-- Contract: Tortollan Seekers
					}),
					i(162372),	-- Technique: Contract: Tortollan Seekers [Rank 3] (RECIPE!)
				},
			}),
			q(52335, {	-- Work Order: Demitri's Draught of Deception
				requireSkill = ALCHEMY,
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/3 Demitri's Draught of Deception
						provider = { "i", 152496 },	-- Demitri's Draught of Deception
					}),
					i(162257),	-- Recipe: Demitri's Draught of Deception (Rank 3)
				},
			}),
			q(52336, {	-- Work Order: Lightfoot Potion
				requireSkill = ALCHEMY,
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/3 Lightfoot Potion
						provider = { "i", 152497 },	-- Lightfoot Potion
					}),
					i(162258),	-- Recipe: Lightfoot Potion [Rank 3] (RECIPE!)
				},
			}),
			q(52342, {	-- Work Order: Monel-Hardened Hoofplates
				requireSkill = BLACKSMITHING,
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/3 Monel-Hardened Hoofplates
						provider = { "i", 152812 },	-- Monel-Hardened Hoofplates
					}),
				},
			}),
			q(52341, {	-- Work Order: Monel-Hardened Stirrups
				requireSkill = BLACKSMITHING,
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/3 Monel-Hardened Stirrups
						provider = { "i", 152813 },	-- Monel-Hardened Stirrups
					}),
				},
			}),
			q(52349, {	-- Work Order: Loa Loaf
				requireSkill = COOKING,
				groups = {
					objective(1, {	-- 0/20 Loa Loaf
						provider = { "i", 154887 },	-- Loa Loaf
					}),
					i(162294),	-- Recipe: Loa Loaf [Rank 3] (RECIPE!)
				},
			}),
			q(52348, {	-- Work Order: Mon'Dazi [Note: This WQ stays here as it is in the city and not the zone]
				requireSkill = COOKING,
				groups = {
					objective(1, {	-- 0/20 Mon'Dazi
						provider = { "i", 154885 },	-- Mon'Dazi
					}),
					i(162296),	-- Recipe: Mon'Dazi [Rank 3] (RECIPE!)
				},
			}),
			q(52345, {	-- Work Order: Ravenberry Tarts
				requireSkill = COOKING,
				groups = {
					objective(1, {	-- 0/20 Ravenberry Tarts
						provider = { "i", 154883 },	-- Ravenberry Tarts
					}),
					i(162290),	-- Recipe: Ravenberry Tarts [Rank 3] (RECIPE!)
				},
			}),
			q(52420, {	-- Work Order: Shimmerscale Diving Suit
				requireSkill = LEATHERWORKING,
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/3 Shimmerscale Diving Suit
						provider = { "i", 154168 },	-- Shimmerscale Diving Suit
					}),
				},
			}),
			q(52351, {	-- Work Order: Spiced Snapper
				requireSkill = COOKING,
				groups = {
					objective(1, {	-- 0/10 Spiced Snapper
						provider = { "i", 154886 },	-- Spiced Snapper
					}),
					i(162297),	-- Recipe: Spiced Snapper [Rank 3] (RECIPE!)
				},
			}),
			q(52350, {	-- Work Order: Swamp Fish 'n Chips
				requireSkill = COOKING,
				groups = {
					objective(1, {	-- 0/10 Swamp Fish 'n Chips
						provider = { "i", 154884 },	-- Swamp Fish 'n Chips
					}),
					i(162291),	-- Recipe: Swamp Fish 'n Chips [Rank 3] (RECIPE!)
				},
			}),
			q(50957, {	-- Wrath of Rezan
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Climb aboard Old K'zlotec
						provider = { "n", 135908 },	-- Old K'zlotec <Wrath of Rezan>
						coord = { 73.2, 28.4, ZULDAZAR },
					}),
					objective(2, {	-- 0/100% Deliver Rezan's Wrath
						providers = {
							{ "n", 135920 },	-- Kao-Tien Pillager <Zanchuli Loyalist>
							{ "n", 135921 },	-- Atal'zul Zealot
							{ "n", 135922 },	-- Zanchuli Oathbreaker
						},
						coords = {
							{ 74.0, 28.0, ZULDAZAR },
							{ 74.6, 26.4, ZULDAZAR },
							{ 75.0, 23.8, ZULDAZAR },
						},
					}),
					i(160509),	-- Echoes of Rezan (TOY!)
				},
			}),
			q(54701, {	-- Wrath of the Ravasaur (Faction Assault WQ)
				races = HORDE_ONLY,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Report to Gonk in Warbeast Kraal
						provider = { "n", 148849 },	-- Gonk
						coord = { 68.8, 40.4, ZULDAZAR },
					}),
					objective(2, {	-- 0/8 Void Elf Head
						provider = { "i", 166441 },	-- Void Elf Head
						coord = { 69.8, 39.4, ZULDAZAR },
						cr = 148778,	-- 7th Legion Voidshaper
					}),
				},
			}),
			q(51824, {	-- You're Grounded
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Traps set
						provider = { "o", 293674 },	-- Dark Iron Trap
						coord = { 47.1, 71.3, ZULDAZAR },
					}),
				},
			}),
			petbattle(q(52937)),	-- You've Never Seen Jammer Upset
			q(50866),	-- Zayoos
		})),
	},
});

-- root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.BFA, {
-- 	m(ZANDALAR, {
-- 		m(ZULDAZAR, {
-- 			n(WORLD_QUESTS, {
-- 				q(54324),	-- completing 'Ritual Rampage'
-- 				q(54776),	-- completing 'Horde of Heroes'
-- 			}),
-- 		}),
-- 	}),
-- }));
