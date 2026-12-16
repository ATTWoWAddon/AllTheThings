---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.THE_COILED_ISLE, {
	n(WORLD_QUESTS, {
		--sourceQuest = 92924,	-- What Lies Beyond the Fog
		groups = bubbleDownFiltered({
			isWorldQuest = true,
		},FILTERFUNC_questID,{
			q(95662, {	-- A Suspicious Stew
				coord = { 58.0, 48.8, MAP.MIDNIGHT.THE_COILED_ISLE },
				groups = {
					objective(3, {	-- 0/1 Recruitment Fliers
						provider = { "i", 250440 },	-- Recruitment Fliers
					}),
				},
			}),
			q(93671, {	-- A Tight Squeeze
				coord = { 64.7, 60.6, MAP.MIDNIGHT.THE_COILED_ISLE },
				groups = {
					objective(2, {	-- 0/1 Knotted Swamp Stick
						providers = {
							{ "i", 265622 },	-- Knotted Swamp Stick
							{ "o", 619935 },	-- Rotted Swampwood
						},
					}),
				},
			}),
			q(94571, {	-- Ashes of History
				coord = { 67.1, 63.4, MAP.MIDNIGHT.THE_COILED_ISLE },
				groups = {
					objective(1, {	-- 0/9 Ritually-Charred Bones
						provider = { "i", 265399 },	-- Ritually-Charred Bones
					}),
				},
			}),
			q(93672, {	-- Blade to Rest
				coord = { 45.7, 12.8, MAP.MIDNIGHT.THE_COILED_ISLE },
				groups = {
					objective(1, {	-- 0/8 Smith Spirits exorcised
						providers = {
							{ "n", 256886 },	-- Spectral Smith
							{ "n", 262739 },	-- Spirit-Bound Blade
						},
						coords = {
							{ 49.3, 39.7, MAP.MIDNIGHT.THE_COILED_ISLE },
							{ 49.4, 38.8, MAP.MIDNIGHT.THE_COILED_ISLE },
						},
					}),
				},
			}),
			q(94612, {	-- Claws for Celebration
				coord = { 68.2, 78.4, MAP.MIDNIGHT.THE_COILED_ISLE },
				groups = {
					objective(1, {	-- 0/35 Morsel of Crab Meat
						provider = { "i", 260425 },	-- Morsel of Crab Meat
						coord = { 69.6, 78.8, MAP.MIDNIGHT.THE_COILED_ISLE },
						cr = 256712,	-- Scrawny Pebbledweller
					}),
					objective(2, {	-- 0/5 Big Meaty Claw
						provider = { "i", 270346 },	-- Big Meaty Claw
						coord = { 69.4, 77.4, MAP.MIDNIGHT.THE_COILED_ISLE },
						cr = 260081,	-- Hefty Stonecracker
					}),
				},
			}),
			q(93669, {	-- Curse of Greed
				coord = { 34.4, 85.3, MAP.MIDNIGHT.THE_COILED_ISLE },
				groups = {
					objective(1, {	-- 0/75 Cursed Zandalari Coin
						providers = {
							{ "i", 260419 },	-- Cursed Zandalari Coin
							{ "o", 642315 },	-- Glimmering Bone Pile
							{ "o", 642441 },	-- Forgotten Coin
						},
						coords = {
							{ 33.7, 84.7, MAP.MIDNIGHT.THE_COILED_ISLE },
							{ 32.9, 83.8, MAP.MIDNIGHT.THE_COILED_ISLE },
						},
						crs = {
							255804,	-- Greed-Cursed Buccaneer
							261917,	-- Greed-Cursed Pirate
						},
					}),
				},
			}),
			q(95794, {	-- De-cryption Process
				coord = { 77.0, 41.9, 2645 },	-- Kin's Rest
				groups = {
					objective(1, {	-- 0/6 Spirits de-crypted
						provider = { "i", 276622 },	-- De-cryption Amulet
					}),
				},
			}),
			q(94574, {	-- Egg Thief
				coord = { 63.2, 38.8, MAP.MIDNIGHT.THE_COILED_ISLE },
				groups = {
					objective(1, {	-- 0/12 Speckled Seabird Egg
						providers = {
							{ "i", 265403 },	-- Speckled Seabird Egg
							{ "o", 619683 },	-- Guarded Seabird Nest
						},
					}),
				},
			}),
			q(95381, {	-- Fire in the Sky
				coord = { 54.2, 43.3, MAP.MIDNIGHT.THE_COILED_ISLE },
				groups = {
					objective(1, {	-- 0/1 Ride the War Eagle
						provider = { "n", 260380 },	-- War Eagle
					}),
					objective(3, {	-- 0/20 Children of Ula'tek slain
						providers = {
							{ "n", 260912 },	-- Feasting Flesh-Poacher
							{ "n", 260982 },	-- Vicious Fangbow
							{ "n", 260910 },	-- Vicious Bonekeeper
							{ "n", 260914 },	-- Malignant Serpent-Seer
						},
						coord = { 54.8, 39.3, MAP.MIDNIGHT.THE_COILED_ISLE },
					}),
					objective(4, {	-- 0/99 Children of Ula'tel slain HIDDEN
						providers = {
							{ "n", 260912 },	-- Feasting Flesh-Poacher
							{ "n", 260982 },	-- Vicious Fangbow
							{ "n", 260910 },	-- Vicious Bonekeeper
							{ "n", 260914 },	-- Malignant Serpent-Seer
						},
						coord = { 54.8, 39.3, MAP.MIDNIGHT.THE_COILED_ISLE },
					}),
					objective(6, {	-- 0/12 Serpents slain
						providers = {
							{ "n", 260844 },	-- Seething Venommaw
							{ "n", 260872 },	-- Writhing Neonate
						},
						coords = {
							{ 52.2, 35.4, MAP.MIDNIGHT.THE_COILED_ISLE },
							{ 52.6, 36.4, MAP.MIDNIGHT.THE_COILED_ISLE },
						},
					}),
					objective(7, {	-- 0/99 Serpents slain HIDDEN
						providers = {
							{ "n", 260844 },	-- Seething Venommaw
							{ "n", 260872 },	-- Writhing Neonate
						},
						coords = {
							{ 52.2, 35.4, MAP.MIDNIGHT.THE_COILED_ISLE },
							{ 52.6, 36.4, MAP.MIDNIGHT.THE_COILED_ISLE },
						},
					}),
				},
			}),
			q(94996, {	-- Gaze of the Dead
				coord = { 46.9, 64.9, MAP.MIDNIGHT.THE_COILED_ISLE },
				groups = {
					objective(1, {	-- 0/8 Dehydrated Troll Eye Necklace
						provider = { "i", 267233 },	-- Dehydrated Troll Eye Necklace
						crs = {
							256771,	-- Scaleskin Coilguard
							256774,	-- Scaleskin Warden
						},
					}),
				},
			}),
			q(93648, {	-- Gnarly Skullduggery
				coord = { 57.3, 76.6, MAP.MIDNIGHT.THE_COILED_ISLE },
				groups = {
					objective(1, {	-- 0/12 Gnarldin Supplies
						providers = {
							{ "i", 260417 },	-- Gnarldin Supplies
							{ "o", 615902 },	-- Gnarldin Supplies
						},
					}),
				},
			}),
			q(93649, {	-- Got the Gall
				coord = { 29.4, 50.4, MAP.MIDNIGHT.THE_COILED_ISLE },
				groups = {
					objective(1, {	-- 0/6 Lumpy Gallstone
						providers = {
							{ "i", 260424 },	-- Lumpy Gallstone
							{ "o", 642119 },	-- Cliffdweller Corpse
						},
						coords = {
							{ 28.0, 52.4, MAP.MIDNIGHT.THE_COILED_ISLE },
							{ 28.7, 51.9, MAP.MIDNIGHT.THE_COILED_ISLE },
							{ 28.9, 50.3, MAP.MIDNIGHT.THE_COILED_ISLE },
							{ 29.2, 52.5, MAP.MIDNIGHT.THE_COILED_ISLE },
							{ 29.5, 51.6, MAP.MIDNIGHT.THE_COILED_ISLE },
							{ 30.5, 48.2, MAP.MIDNIGHT.THE_COILED_ISLE },
						},
					}),
					objective(2, {	-- 0/3 Venom-Corroded Gallstone
						provider = { "i", 269918 },	-- Venom-Corroded Gallstone
						coord = { 30.0, 50.6, MAP.MIDNIGHT.THE_COILED_ISLE },
						cr = 261837,	-- Corroded Cliffcharger
					}),
				},
			}),
			q(96329, {	-- Hexes and Hoaxes
				coords = {
					{ 52.2, 43.4, MAP.MIDNIGHT.THE_COILED_ISLE },
					{ 65.9, 23.5, 2642 },	-- Tomb of the Lost Priest
				},
			}),
			q(93670, {	-- How 'Bout Them Apples?
				coord = { 66.0, 38.0, MAP.MIDNIGHT.THE_COILED_ISLE },
				groups = {
					objective(1, {	-- 0/12 Swamp Apple
						providers = {
							{ "i", 260420 },	-- Swamp Apple
							{ "o", 615898 },	-- Swamp Apple
						},
					}),
					i(260420),	-- Swamp Apple
				},
			}),
			q(94967, {	-- Ki'clak Snack Attack
				sourceQuest = 93906,	-- Untethering the Two
				coord = { 69.6, 56.5, MAP.MIDNIGHT.THE_COILED_ISLE },
				groups = {
					objective(1, {	-- 0/10 Swirling Ectoplasm
						provider = { "i", 267085 },	-- Swirling Ectoplasm
						crs = {
							256676,	-- Soulcoiler Cultist
							256743,	-- Frayed Defender
							256744,	-- Frayed Spellslinger
							256745,	-- Frayed Scout
							256755,	-- Frayed Priestess
							256777,	-- Soulcoiler Cultist
						},
					}),
					objective(3, {	-- 0/1 Ki'clak fed
						provider = { "n", 256872 },	-- Ki'clak <The Snip Snapper>
						coord = { 69.2, 52.2, MAP.MIDNIGHT.THE_COILED_ISLE },
					}),
					i(267085),	-- Swirling Ectoplasm
					ach(63633, {	-- A Stack of Snacks
						coord = { 69.3, 52.3, MAP.MIDNIGHT.THE_COILED_ISLE },
						cr = 256872,	-- Ki'clak <The Snip Shapper>
						groups = { i(279921) },	-- Ki'clak (PET!)
					}),
				},
			}),
			q(95931, {	-- Open Sea Fishing
				coord = { 66.8, 32.6, MAP.MIDNIGHT.THE_COILED_ISLE },
				minReputation = { FACTION_CAPTAIN_TOKKA, 4 },
			}),
			q(95807, {	-- Over Easy
				coord = { 45.5, 29.8, MAP.MIDNIGHT.THE_COILED_ISLE },
				groups = {
					objective(1, {	-- 0/100% Cull the Blistering Terrace
						providers = {
							{ "n", 259601 },	-- Egg of Ula'tek
							{ "n", 253716 },	-- Vilescar Brawler
							{ "n", 261373 },	-- Vilescar Brawler
							{ "n", 261375 },	-- Swarming Python
							{ "n", 261372 },	-- Dustscale Cobra
							{ "n", 261377 },	-- Preying Writhe
						},
					}),
				},
			}),
			q(94611, {	-- Predators and Prey
				coord = { 64.7, 66.1, MAP.MIDNIGHT.THE_COILED_ISLE },
				groups = {
					objective(1, {	-- 0/10 Ravenous Predators slain
						providers = {
							{ "n", 263032 },	-- Ravenous Skulker
							{ "n", 263051 },	-- Ravenous Constrictor
						},
						coords = {
							{ 64.7, 69.0, MAP.MIDNIGHT.THE_COILED_ISLE },
							{ 64.6, 68.2, MAP.MIDNIGHT.THE_COILED_ISLE },
						},
					}),
				},
			}),
			q(95513, {	-- Rattlin' the Reptiles
				coord = { 65.0, 38.4, MAP.MIDNIGHT.THE_COILED_ISLE },
			}),
			q(93664, {	-- Rotten Fish
				coord = { 61.0, 38.2, MAP.MIDNIGHT.THE_COILED_ISLE },
				groups = {
					objective(1, {	-- 0/8 Venom-Crazed Murkfen slain
						providers = {
							{ "n", 255677 },	-- Pustulated Murkfen
							{ "n", 262752 },	-- Oozing Murkfen
						},
						coords = {
							{ 62.6, 38.2, MAP.MIDNIGHT.THE_COILED_ISLE },
							{ 59.8, 36.3, MAP.MIDNIGHT.THE_COILED_ISLE },
						},
					}),
				},
			}),
			q(95923, {	-- Ruin Runner Rush
				coord = { 74.9, 62.7, MAP.MIDNIGHT.THE_COILED_ISLE },
				groups = {
					objective(1, {	-- 0/1 Talk to Sprinter Jahka
						provider = { "n", 265014 },	-- Sprinter Jahka
						coord = { 74.8, 62.6, MAP.MIDNIGHT.THE_COILED_ISLE },
					}),
				},
			}),
			q(94572, {	-- Shell the Future
				coord = { 74.5, 59.6, MAP.MIDNIGHT.THE_COILED_ISLE },
				groups = {
					objective(2, {	-- 0/99 Hidden Turtle Credit
						providers = {
							{ "n", 258111 },	-- Clouded Crystalshell
							{ "n", 262691 },	-- Crazed Crystalshell
						},
						coords = {
							{ 74.4, 59.0, MAP.MIDNIGHT.THE_COILED_ISLE },
							{ 74.5, 59.3, MAP.MIDNIGHT.THE_COILED_ISLE },
						},
					}),
				},
			}),
			q(95253, {	-- Shocking Appetites
				coord = { 61.3, 65.4, MAP.MIDNIGHT.THE_COILED_ISLE },
				groups = { i(268628) },	-- Zapgut Gland (QI!)
			}),
			q(94876, {	-- Show Some Backbone
				coord = { 31.0, 75.0, MAP.MIDNIGHT.THE_COILED_ISLE },
				groups = {
					objective(1, {	-- 0/8 Pristine Spinal Barb
						provider = { "i", 266327 },	-- Pristine Spinal Barb
					}),
				},
			}),
			q(95990, {	-- Slithering Heights
				coord = { 38.7, 47.4, MAP.MIDNIGHT.THE_COILED_ISLE },
			}),
			q(96066, {	-- Slithering Surveyor
				coord = { 56.9, 49.4, MAP.MIDNIGHT.THE_COILED_ISLE },
			}),
			q(95449, {	-- Snakes in the Grass
				coord = { 58.0, 35.2, MAP.MIDNIGHT.THE_COILED_ISLE },
				groups = {
					objective(1, {	-- 0/100% Ula'tek forces disrupted
						providers = {
							{ "n", 254671 },	-- Malignant Acolyte
							{ "n", 254672 },	-- Vilescar Lurker
							{ "n", 264159 },	-- Pugnacious Harrier
						},
						coords = {
							{ 57.2, 35.3, MAP.MIDNIGHT.THE_COILED_ISLE },
							{ 57.6, 34.3, MAP.MIDNIGHT.THE_COILED_ISLE },
							{ 57.0, 35.7, MAP.MIDNIGHT.THE_COILED_ISLE },
						},
					}),
				},
			}),
			q(95921, {	-- Special Assignment: Demand and Supply
				coord = { 59.2, 51.0, MAP.MIDNIGHT.THE_COILED_ISLE },
				groups = {
					objective(1, {	-- 0/100% Supplies Distributed
						providers = {
							{ "n", 265274 },	-- Injured Soldier
							{ "n", 265465 },	-- Hungry Soldier
							{ "n", 265466 },	-- Underequipped Soldier
						},
						coords = {
							{ 58.4, 49.0, MAP.MIDNIGHT.THE_COILED_ISLE },
							{ 58.8, 48.2, MAP.MIDNIGHT.THE_COILED_ISLE },
							{ 58.4, 48.6, MAP.MIDNIGHT.THE_COILED_ISLE },
						},
					}),
				},
			}),
			q(96492, {	-- Special Assignment: Demand and Supply
				coord = { 57.9, 49.0, MAP.MIDNIGHT.THE_COILED_ISLE },
			}),
			q(96029, {	-- Special Assignment: Face the Swarm
				coord = { 71.2, 15.4, MAP.MIDNIGHT.THE_COILED_ISLE },
			}),
			q(95918, {	-- Special Assignment: Wraith Wrath
				coord = { 44.0, 47.2, MAP.MIDNIGHT.THE_COILED_ISLE },
			}),
			q(96625, {	-- Spectral Gladiators
				coord = { 68.4, 57.1, MAP.MIDNIGHT.THE_COILED_ISLE },
			}),
			q(95529, {	-- Spearin' Sky Snakes
				coord = { 48.8, 64.7, MAP.MIDNIGHT.THE_COILED_ISLE },
				groups = {
					objective(1, {	-- 0/6 Scaleskin Harrier slain
						provider = { "n", 256792 },	-- Scaleskin Harrier
						coord = { 48.8, 65.2, MAP.MIDNIGHT.THE_COILED_ISLE },
					}),
				},
			}),
			q(95429, {	-- Swift of Foot
				coord = { 69.4, 53.4, MAP.MIDNIGHT.THE_COILED_ISLE },
				groups = {
					objective(1, {	-- 0/1 Speak to Sprinter Da'kreia
						provider = { "n", 261228 },	-- Sprinter Da'kreia
						coord = { 69.4, 53.4, MAP.MIDNIGHT.THE_COILED_ISLE },
					}),
				},
			}),
			q(95448, {	-- The Dose Makes the Poison
				coord = { 26.1, 63.3, MAP.MIDNIGHT.THE_COILED_ISLE },
				groups = {
					objective(1, {	-- 0/6 Poison Dart Frog Gland
						provider = { "i", 269578 },	-- Poison Dart Frog Gland
						coord = { 26.2, 65.0, MAP.MIDNIGHT.THE_COILED_ISLE },
						cr = 258512,	-- Tainted Dart Frog
					}),
				},
			}),
			q(94573, {	-- The Floor is Larvae
				coord = { 69.5, 47.7, MAP.MIDNIGHT.THE_COILED_ISLE },
			}),
			q(95453, {	-- Tortollan Repatriation
				coord = { 60.5, 80.5, MAP.MIDNIGHT.THE_COILED_ISLE },
				groups = {
					objective(1, {	-- 0/10 Tortollan Belongings
						provider = { "i", 274146 },	-- Tortollan Belongings
					}),
					o(639617, {	-- Tortollan Bottle
						i(274147),	-- Bottle of Sand (QI!)
					}),
					o(639623, {	-- Tortollan Satchel
						i(274148),	-- Packet of Fishing Lures (QI!)
					}),
					o_repeated({
						coords = {
							{ 59.7, 80.3, MAP.MIDNIGHT.THE_COILED_ISLE },
							{ 60.1, 82.5, MAP.MIDNIGHT.THE_COILED_ISLE },
							{ 61.2, 81.2, MAP.MIDNIGHT.THE_COILED_ISLE },
							{ 61.3, 79.8, MAP.MIDNIGHT.THE_COILED_ISLE },
						},
						groups = {
							i(274145),	-- Sheaf of Papers (QI!)
							o(639624),	-- Tortollan Scroll
							o(639625),	-- Tortollan Scroll Case
						},
					}),
				},
			}),
			q(95484, {	-- Truffle Scuffle
				coord = { 44.8, 73.0, MAP.MIDNIGHT.THE_COILED_ISLE },
			}),
			q(95451, {	-- Who Ordered the Bag of Snakes?
				coord = { 58.1, 47.7, MAP.MIDNIGHT.THE_COILED_ISLE },
				groups = {
					objective(1, {	-- 0/20 Stowaway snakes slain
						providers = {
							{ "n", 261122 },	-- Agitated Python
							{ "n", 261124 },	-- Incensed Cobra
						},
						coords = {
							{ 58.7, 47.0, MAP.MIDNIGHT.THE_COILED_ISLE },
							{ 58.6, 46.9, MAP.MIDNIGHT.THE_COILED_ISLE },
						},
					}),
				},
			}),
		}),
	}),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.MID, {
	m(MAP.MIDNIGHT.QUELTHALAS, {
		m(MAP.MIDNIGHT.THE_COILED_ISLE, {
			timeline = { ADDED_12_1_0 },
			groups = {
				n(WORLD_QUESTS, {
					q(96307),	-- Special Assignment: Wraith Wrath was unlocked
					-- q(???),	-- Special Assignment: Demand and Supply was unlocked
					q(95922),	-- Special Assignment: Face the Swarm was unlocked
				}),
			},
		}),
	}),
}));
