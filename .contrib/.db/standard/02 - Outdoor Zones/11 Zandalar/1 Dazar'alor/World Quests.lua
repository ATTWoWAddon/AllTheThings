---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(ZANDALAR, THE_GREAT_SEAL, {
	timeline = { ADDED_8_0_1 },
	groups = {
		n(WORLD_QUESTS, sharedData({
			isWorldQuest = true,
		}, {
			q(52251, {	-- Compromised Reconnaissance
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(2, {	-- 0/100% Hold out against Horde forces
						provider = { "n", 142082 },	-- Horde Vanguard
						coord = { 45.8, 52.6, DAZARALOR },
					}),
				},
			}),
			q(50765, {	-- Herding Children
				lvl = 120,
			}),
			q(50845, {	-- Kul'krazahn
				lvl = 120,
				groups = {
					objective(1, {	-- 0/1 Kul'krazahn slain
						provider = { "n", 120899 },	-- Kul'krazahn <Amani Champion>
						coord = { 55.0, 83.0, DAZARALOR },
					}),
				},
			}),
			q(51496, {	-- Loa Your Standards
				-- races = HORDE_ONLY,	-- This is likely Horde Only due to quests that need to be completed for phasing but needs verification
				lvl = 120,
				groups = {
					objective(1, {	-- 0/10 Raptari druids pranked
						provider = { "n", 141913 },	-- Troll Raptari Druids
					}),
				},
			}),
			q(50747, {	-- No Good Amani
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/4 Amani Disciples defeated
						providers = {
							{ "n", 120946 },	-- Disciple of Akil'zon
							{ "n", 120949 },	-- Disciple of Nalorakk
							{ "n", 120950 },	-- Disciple of Jan'alai
							{ "n", 120951 },	-- Disciple of Halazzi
						},
						coords = {
							{ 56.0, 86.8, DAZARALOR },
							{ 56.2, 86.8, DAZARALOR },
							{ 56.0, 87.0, DAZARALOR },
						},
					}),
				},
			}),
			q(50744, {	-- Refresh Their Memory
				lvl = 120,
				groups = {
					objective(1, {	-- 0/4 Amani Disciples defeated
						providers = {
							{ "n", 120946 },	-- Disciple of Akil'zon
							{ "n", 120949 },	-- Disciple of Nalorakk
							{ "n", 120950 },	-- Disciple of Jan'alai
							{ "n", 120951 },	-- Disciple of Halazzi
						},
						coords = {
							{ 56.0, 86.8, DAZARALOR },
							{ 56.2, 86.8, DAZARALOR },
							{ 56.0, 87.0, DAZARALOR },
						},
					}),
				},
			}),
			q(50964, {	-- Ritual Combat
				lvl = 120,
				groups = {
					objective(1, {	-- 0/4 Loa champions defeated
						providers = {
							{ "n", 136022 },	-- Child of Torcali
							{ "n", 136025 },	-- Child of Pa'ku
							{ "n", 136030 },	-- Spawn of Krag'wa
							{ "n", 136034 },	-- Child of Akunda
							{ "n", 136018 },	-- Child of Jani
							{ "n", 136023 },	-- Child of Gonk
							{ "n", 136028 },	-- Servant of Bwonsamdi
							{ "n", 136032 },	-- Child of Kimbul
						},
					}),
				},
			}),
			q(49413, {	-- Scamps With Scrolls
				lvl = 120,
				groups = {
					objective(1, {	-- 0/5 Scheming Street Scamps dispelled
						provider = { "n", 129394 },	-- Scheming Street Scamp
						coord = { 50.8, 93.8, DAZARALOR },
					}),
				},
			}),
			q(50737, {	-- Silence the Speakers (Faction Assault WQ)
				races = ALLIANCE_ONLY,
				lvl = 110,
				groups = {
					objective(1, {	-- 0/12 Speakers slain
						providers = {
							{ "n", 129994 },	-- Frostmane Speaker
							{ "n", 130014 },	-- Speaker Malaka'raz <Drakkari Tribe>
							{ "n", 130105 },	-- Smolderthorn Speaker
							{ "n", 130113 },	-- Gurubashi Speaker
							{ "n", 130120 },	-- Shatterspear Speaker
							{ "n", 129997 },	-- Bloodscalp Speaker
							{ "n", 130100 },	-- Firetree Speaker
							{ "n", 130108 },	-- Vilebranch Speaker
							{ "n", 130115 },	-- Skullsplitter Speaker
							{ "n", 130122 },	-- Speaker Ik'nal <Shadowtooth Clan>
							{ "n", 129998 },	-- Revantusk Speaker
							{ "n", 130103 },	-- Mossflayer Speaker
						},
					}),
				},
			}),
			q(50858, {	-- Sky Queen [Alliance]
				races = ALLIANCE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/1 Sky Queen slain
						provider = { "n", 125816 },	-- Sky Queen
						coord = { 50.0, 85.6, DAZARALOR },
					}),
				},
			}),
			q(51038, {	-- Supplies Needed: Akunda's Bite
				provider = { "n", 141936 },	-- Hanul Swiftgale <Trade Supplies>
				coord = { 44.01, 32.21, THE_GREAT_SEAL },
				races = HORDE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Akunda's Bite
						provider = { "i", 152507 },	-- Akunda's Bite
						cr = 133870,	-- Diseased Lasher
					}),
				},
			}),
			q(51044, {	-- Supplies Needed: Blood-Stained Bone
				provider = { "n", 141936 },	-- Hanul Swiftgale <Trade Supplies>
				coord = { 44.01, 32.21, THE_GREAT_SEAL },
				races = HORDE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Blood-Stained Bone
						provider = { "i", 154164 },	-- Blood-Stained Bone
						coord = { 43.2, 20.6, DAZARALOR },
						cr = 126618,	-- Bloodraged Pterrordax
					}),
				},
			}),
			q(51045, {	-- Supplies Needed: Calcified Bone
				provider = { "n", 141936 },	-- Hanul Swiftgale <Trade Supplies>
				coord = { 44.01, 32.21, THE_GREAT_SEAL },
				races = HORDE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/15 Calcified Bone
						provider = { "i", 154165 },	-- Calcified Bone
						crs = {
							126618,	-- Bloodraged Pterrordax
							136796,	-- Smuggled Crawg
						},
					}),
				},
			}),
			q(51046, {	-- Supplies Needed: Coarse Leather
				provider = { "n", 141936 },	-- Hanul Swiftgale
				races = HORDE_ONLY,
				lvl = 120,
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
			q(51051, {	-- Supplies Needed: Deep Sea Satin
				provider = { "n", 141936 },	-- Hanul Swiftgale <Trade Supplies>
				coord = { 44.01, 32.21, THE_GREAT_SEAL },
				races = HORDE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/10 Deep Sea Satin
						providers = {
							{ "i", 152577 },	-- Deep Sea Satin
							{ "o", 268897 },	-- Ancient Gong
							{ "o", 293878 },	-- Greater Idol of Gonk
						},
						coords = {
							{ 56.2, 87.3, DAZARALOR },
							{ 50.5, 12.4, DAZARALOR },
						},
					}),
				},
			}),
			q(52387, {	-- Supplies Needed: Frenzied Fangtooth
				provider = { "n", 141936 },	-- Hanul Swiftgale <Trade Supplies>
				coord = { 44.01, 32.21, THE_GREAT_SEAL },
				races = HORDE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Frenzied Fangtooth
						provider = { "i", 152545 },	-- Frenzied Fangtooth
					}),
				},
			}),
			q(52382, {	-- Supplies Needed: Great Sea Catfish
				provider = { "n", 141936 },	-- Hanul Swiftgale <Trade Supplies>
				coord = { 44.01, 32.21, THE_GREAT_SEAL },
				races = HORDE_ONLY,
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
			q(52388, {	-- Supplies Needed: Lane Snapper
				provider = { "n", 141936 },	-- Hanul Swiftgale <Trade Supplies>
				coord = { 44.01, 32.21, THE_GREAT_SEAL },
				races = HORDE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Lane Snapper
						provider = { "i", 152546 },	-- Lane Snapper
					}),
				},
			}),
			q(51049, {	-- Supplies Needed: Mistscale
				provider = { "n", 141936 },	-- Hanul Swiftgale <Trade Supplies>
				coord = { 44.01, 32.21, THE_GREAT_SEAL },
				races = HORDE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/15 Mistscale
						provider = { "i", 153051 },	-- Mistscale
						coord = { 43.2, 20.6, DAZARALOR },
						cr = 126618,	-- Bloodraged Pterrordax
					}),
				},
			}),
			q(51042, {	-- Supplies Needed: Monelite Ore
				provider = { "n", 141936 },	-- Hanul Swiftgale <Trade Supplies>
				coord = { 44.01, 32.21, THE_GREAT_SEAL },
				races = HORDE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Monelite Ore
						provider = { "i", 152512 },	-- Monelite Ore
					}),
				},
			}),
			q(51036, {	-- Supplies Needed: Riverbud
				provider = { "n", 141936 },	-- Hanul Swiftgale <Trade Supplies>
				coord = { 44.01, 32.21, THE_GREAT_SEAL },
				races = HORDE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Riverbud
						provider = { "i", 152505 },	-- Riverbud
					}),
				},
			}),
			q(52383, {	-- Supplies Needed: Sand Shifter
				provider = { "n", 141936 },	-- Hanul Swiftgale <Trade Supplies>
				coord = { 44.01, 32.21, THE_GREAT_SEAL },
				races = HORDE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Sand Shifter
						provider = { "i", 152543 },	-- Sand Shifter
					}),
				},
			}),
			q(51041, {	-- Supplies Needed: Sea Stalk
				provider = { "n", 141936 },	-- Hanul Swiftgale <Trade Supplies>
				coord = { 44.01, 32.21, THE_GREAT_SEAL },
				races = HORDE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Sea Stalk
						provider = { "i", 152511 },	-- Sea Stalk
					}),
				},
			}),
			q(51048, {	-- Supplies Needed: Shimmerscale
				provider = { "n", 141936 },	-- Hanul Swiftgale <Trade Supplies>
				coord = { 44.01, 32.21, THE_GREAT_SEAL },
				races = HORDE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Shimmerscale
						provider = { "i", 153050 },	-- Shimmerscale
						crs = {
							120850,	-- Gahz'ragon <Spawn of Gahz'rilla>
							126618,	-- Bloodraged Pterrordax
							130229,	-- Glasshide Basilisk
							130489,	-- Dazarian Stalker
						},
					}),
				},
			}),
			q(51040, {	-- Supplies Needed: Siren's Pollen
				provider = { "n", 141936 },	-- Hanul Swiftgale <Trade Supplies>
				coord = { 44.01, 32.21, THE_GREAT_SEAL },
				races = HORDE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Siren's Pollen
						providers = {
							{ "i", 152509 },	-- Siren's Pollen
							{ "o", 289311 },	-- Explosives
						},
						coord = { 61.9, 33.7, VOLDUN },
						crs = {
							142935,	-- Pollen-Coated Swarmer
							143510,	-- Pollen-Coated Drone
						},
					}),
				},
			}),
			q(51037, {	-- Supplies Needed: Star Moss
				provider = { "n", 141936 },	-- Hanul Swiftgale <Trade Supplies>
				coord = { 44.01, 32.21, THE_GREAT_SEAL },
				races = HORDE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Star Moss
						provider = { "i", 152506 },	-- Star Moss
					}),
				},
			}),
			q(51043, {	-- Supplies Needed: Storm Silver Ore
				provider = { "n", 141936 },	-- Hanul Swiftgale <Trade Supplies>
				coord = { 44.01, 32.21, THE_GREAT_SEAL },
				races = HORDE_ONLY,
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
			q(51047, {	-- Supplies Needed: Tempest Hide
				provider = { "n", 141936 },	-- Hanul Swiftgale <Trade Supplies>
				coord = { 44.01, 32.21, THE_GREAT_SEAL },
				races = HORDE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/15 Tempest Hide
						provider = { "i", 154722 },	-- Tempest Hide
					}),
				},
			}),
			q(51050, {	-- Supplies Needed: Tidespray Linen
				provider = { "n", 141936 },	-- Hanul Swiftgale <Trade Supplies>
				coord = { 44.01, 32.21, THE_GREAT_SEAL },
				races = HORDE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Tidespray Linen
						providers = {
							{ "i", 152576 },	-- Tidespray Linen
							{ "o", 268897 },	-- Ancient Gong
							{ "o", 290129 },	-- War Supply Crate
							{ "o", 293876 },	-- Idol of Gonk
							{ "o", 293878 },	-- Greater Idol of Gonk
						},
						coords = {
							{ 56.2, 87.3, DAZARALOR },
							{ 51.3, 68.7, DAZARALOR },
							{ 50.4, 11.3, DAZARALOR },
							{ 50.5, 12.4, DAZARALOR },
						},
					}),
				},
			}),
			q(52384, {	-- Supplies Needed: Tiragarde Perch
				provider = { "n", 141936 },	-- Hanul Swiftgale <Trade Supplies>
				coord = { 44.01, 32.21, THE_GREAT_SEAL },
				races = HORDE_ONLY,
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
			q(51039, {	-- Supplies Needed: Winter's Kiss
				provider = { "n", 141936 },	-- Hanul Swiftgale <Trade Supplies>
				coord = { 44.01, 32.21, THE_GREAT_SEAL },
				races = HORDE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Winter's Kiss
						provider = { "i", 152508 },	-- Winter's Kiss
						cr = 133870,	-- Diseased Lasher
					}),
				},
			}),
			q(49444, {	-- Underfoot
				races = HORDE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/8 Fragile Cargo recovered
						provider = { "n", 129646 },	-- Fragile Cargo
					}),
				},
			}),
			q(50782, {	-- Word on the Streets
				races = ALLIANCE_ONLY,
				lvl = 120,
			}),
			q(52425, {	-- Work Order: Battle Flag: Spirit of Freedom
				provider = { "n", 131287 },	-- Natal'hakata
				coord = { 65.61, 72.01, THE_GREAT_SEAL },
				requireSkill = TAILORING,
				races = HORDE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/2 Battle Flag: Spirit of Freedom
						provider = { "i", 154707 },	-- Battle Flag: Spirit of Freedom
					}),
					i(162443),	-- Pattern: Battle Flag: Spirit of Freedom [Rank 3] (RECIPE!)
				},
			}),
			q(52395, {	-- Work Order: Contract: Zandalari Empire
				requireSkill = INSCRIPTION,
				races = HORDE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/3 Contract: Zandalari Empire
						provider = { "i", 153664 },	-- Contract: Zandalari Empire
					}),
					i(162366),	-- Technique: Contract: Zandalari Empire [Rank 3] (RECIPE!)
				},
			}),
			q(52374, {	-- Work Order: Crow's Nest Scope
				requireSkill = ENGINEERING,
				races = HORDE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/3 Crow's Nest Scope
						provider = { "i", 158212 },	-- Crow's Nest Scope
					}),
					i(162343),	-- Schematic: Crow's Nest Scope [Rank 3] (RECIPE!)
				},
			}),
			q(52373, {	-- Work Order: Electroshock Mount Motivator
				requireSkill = ENGINEERING,
				races = HORDE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/3 Electroshock Mount Motivator
						provider = { "i", 153573 },	-- Electroshock Mount Motivator
					}),
					i(162340),	-- Schematic: Electroshock Mount Motivator [Rank 3] (RECIPE!)
				},
			}),
			q(52358, {	-- Work Order: Enchant Ring - Seal of Haste
				requireSkill = ENCHANTING,
				races = HORDE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/2 Enchant Ring - Seal of Haste
						provider = { "i", 153439 },	-- Enchant Ring - Seal of Haste
					}),
					i(162299),	-- Formula: Enchant Ring - Seal of Haste [Rank 3] (RECIPE!)
				},
			}),
			q(52359, {	-- Work Order: Enchant Ring - Seal of Mastery
				requireSkill = ENCHANTING,
				races = HORDE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/2 Enchant Ring - Seal of Mastery
						provider = { "i", 153440 },	-- Enchant Ring - Seal of Mastery
					}),
					i(162300),	-- Formula: Enchant Ring - Seal of Mastery [Rank 3] (RECIPE!)
				},
			}),
			q(52369, {	-- Work Order: Incendiary Ammunition
				requireSkill = ENGINEERING,
				races = HORDE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/3 Incendiary Ammunition
						provider = { "i", 158203 },	-- Incendiary Ammunition
					}),
					i(162321),	-- Schematic: Incendiary Ammunition [Rank 3] (RECIPE!)
				},
			}),
			q(51013, {	-- Work Order: Mistscale
				requireSkill = SKINNING,
				races = HORDE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Mistscale
						provider = { "i", 153051 },	-- Mistscale
						coord = { 43.2, 20.6, DAZARALOR },
						cr = 126618,	-- Bloodraged Pterrordax
					}),
				},
			}),
			q(50999, {	-- Work Order: Riverbud
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Riverbud
						provider = { "i", 152505 },	-- Riverbud
					}),
				},
			}),
			q(52421, {	-- Work Order: Shimmerscale Diving Helmet
				requireSkill = LEATHERWORKING,
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/3 Shimmerscale Diving Helmet
						provider = { "i", 154169 },	-- Shimmerscale Diving Helmet
					}),
				},
			}),
			q(51000, {	-- Work Order: Star Moss
				requireSkill = HERBALISM,
				races = HORDE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Star Moss
						provider = { "i", 152506 },	-- Star Moss
					}),
				},
			}),
			q(51014, {	-- Work Order: Tidespray Linen
				requireSkill = TAILORING,
				races = HORDE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Tidespray Linen
						providers = {
							{ "i", 152576 },	-- Tidespray Linen
							{ "o", 268897 },	-- Ancient Gong
							{ "o", 290129 },	-- War Supply Crate
							{ "o", 293876 },	-- Idol of Gonk
							{ "o", 293878 },	-- Greater Idol of Gonk
						},
						coords = {
							{ 56.2, 87.3, DAZARALOR },
							{ 51.3, 68.7, DAZARALOR },
							{ 50.4, 11.3, DAZARALOR },
							{ 50.5, 12.4, DAZARALOR },
						},
					}),
				},
			}),
			q(52398, {	-- Work Order: Ultramarine Pigment
				requireSkill = INSCRIPTION,
				races = HORDE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/20 Ultramarine Pigment
						provider = { "i", 153635 },	-- Ultramarine Pigment
					}),
				},
			}),
			q(52409, {	-- Work Order: Viridium
				requireSkill = JEWELCRAFTING,
				races = HORDE_ONLY,
				lvl = 120,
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
		})),
	},
});
