---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local THIS_WORLD_QUEST_ONLY_ALLOWS_ONE_COMPLETED_PET_DESCRIPTION = createLocalizationString({
	readable = "This World Quest only allows ONE completed pet battle per character per day, contrary t...",
	constant = "THIS_WORLD_QUEST_ONLY_ALLOWS_ONE_COMPLETED_PET_DESCRIPTION",
	export = true,
	text = {
		en = "This World Quest only allows ONE completed pet battle per character per day, contrary to every other Legion Pet Battle World Quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "与其他所有军团再临宠物对战世界任务不同，此世界任务每天每个角色只允许完成一次宠物对战。",
		-- TODO: tw = "",
	},
});

maproot(BROKEN_ISLES, VALSHARAH, {
	timeline = { ADDED_7_0_3_LAUNCH },
	groups = {
		n(WORLD_QUESTS, sharedData({
			isWorldQuest = true,
		}, {
			q(45924),	-- Abyssal Monstrosity (Invasion WQ)
			q(45922),	-- Agmozuul (Invasion wq)
			q(44033),	-- Aw, Nuts!
			q(45070),	-- Barrels o' Fun
			q(42080),	-- Bastion of Bradensbrook
			q(41961),	-- Black Rook Holdings
			q(42023, {	-- Black Rook Rumble
				ach(11477),	-- Off the Top Rook
			}),
			q(41955),	-- Bloodline of Stone
			q(42075),	-- Botanical Backlash
			q(41484, {	-- Brimstone Destroyer
				requireSkill = MINING,
				sym = SYM.LEGION.LEGION_MINING_INFERNAL_BRIMSTONE_R3,	-- Infernal Brimstone [Rank 3]
			}),
			q(41486, {	-- Brimstone Destroyer
				requireSkill = MINING,
				sym = SYM.LEGION.LEGION_MINING_INFERNAL_BRIMSTONE_R3,	-- Infernal Brimstone [Rank 3]
			}),
			q(41487, {	-- Brimstone Destroyer
				requireSkill = MINING,
				sym = SYM.LEGION.LEGION_MINING_INFERNAL_BRIMSTONE_R3,	-- Infernal Brimstone [Rank 3]
			}),
			q(41336, {	-- Bristly Musken Hide
				requireSkill = SKINNING,
				groups = {
					objective(1, {	-- 0/12 Bristly Musken Hide
						provider = { "i", 134812 },	-- Bristly Musken Hide
						crs = {
							96611,	-- Angerhoof Bull
							97820,	-- Bristlefur Musken
							100838,	-- Thunderhorn
							103786,	-- Well-Fed Musken
							105640,	-- Bound Goat
							107803,	-- Wild Plains Runehorn
							107805,	-- Plains Runehorn Bull
							107852,	-- Stout Highlands Runehorn
							108538,	-- Highlands Runehorn
						},
					}),
				},
			}),
			q(41273, {	-- Buoy Fishing
				requireSkill = FISHING,
				groups = {
					objective(2, {	-- 0/1 Satchel of Buoys
						provider = { "i", 139044 },	-- Satchel of Buoys
					}),
				},
			}),
			q(41532, {	-- Bushy Dreamleaf
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/10 Bushy Dreamleaf
						provider = { "i", 140956 },	-- Bushy Dreamleaf
					}),
				},
			}),
			q(42174, {	-- Champions of Elune
				maps = { 697 },	-- Azshara (scenario version)
				groups = {
					objective(1, {	-- 0/1 Speak with Leafbeard the Storied
						provider = { "n", 106638 },	-- Leafbeard the Storied <Ancient of Lore>
						coord = { 73.6, 39.4, VALSHARAH },
					}),
					objective(2, {	-- 0/25 Demons slain
						providers = {
							{ "n", 97796 },	-- Felguard Legionnaire
							{ "n", 97808 },	-- Infernal Siegebreaker
							{ "n", 98022 },	-- Plague Imp
							{ "n", 109386 },	-- Felguard Legionnaire
							{ "n", 97803 },	-- Plague Imp
							{ "n", 98020 },	-- Felguard Legionnaire
						},
					}),
					objective(3, {	-- 0/2 Infernal Siegebreaker slain
						provider = { "n", 97808 },	-- Infernal Siegebreaker
						coord = { 36.2, 36.6, AZSHARA },
					}),
					objective(4, {	-- 0/1 Pit Lord slain
						provider = { "n", 98757 },	-- Pit Lord
						coord = { 30.4, 46.0, AZSHARA },
					}),
				},
			}),
			q(43738),	-- Coastal Gloom
			q(43344),	-- DANGER: Aodh Witherpetal (rare wq)
			q(43346),	-- DANGER: Ealdis (rare wq)
			q(43345),	-- DANGER: Harbinger of Screams (rare wq)
			q(42870),	-- DANGER: Kathaw the Savage (rare wq)
			q(43152),	-- DANGER: Lytheron (rare wq)
			q(42927),	-- DANGER: Malisandra (rare wq)
			q(43333),	-- DANGER: Nylaathria the Forgotten (rare wq)
			q(43347),	-- DANGER: Rabxach (rare wq)
			q(41700),	-- DANGER: Shalas'aman (rare wq)
			q(43101),	-- DANGER: Witchdoctor Grgl-Brgl (rare wq)
			q(41995),	-- Dark Corruption
			petbattle(q(41860, {	-- Dealing with Satyrs
				coord = { 63.6, 60.6, VALSHARAH }
			})),
			q(44884),	-- Defense of Emerald Bay (Invasion WQ)
			q(41291, {	-- Dreamleaf Cluster
				requireSkill = HERBALISM,
			}),
			q(41546, {	-- Dreamleaf Cluster
				requireSkill = HERBALISM,
			}),
			q(41295, {	-- Dreamleaf-Covered Ancient
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/8 Dreamleaf Bloom gathered
						provider = { "n", 104259 },	-- Dreamleaf Bloom
					}),
				},
			}),
			q(46763),	-- Drol'maz (Invasion WQ)
			q(43756),	-- Enigmatic
			q(41439, {	-- Exquisite Leystone Deposits
				requireSkill = MINING,
				groups = {
					objective(1, {	-- 0/10 Exquisite Leystone Ore
						provider = { "i", 141233 },	-- Exquisite Leystone Ore
					}),
				},
			}),
			q(41567, {	-- Felhide
				requireSkill = SKINNING,
			}),
			q(41565, {	-- Felhide
				requireSkill = SKINNING,
			}),
			q(41566, {	-- Felhide
				requireSkill = SKINNING,
			}),
			q(41516, {	-- Felwort
				requireSkill = HERBALISM,
			}),
			q(41517, {	-- Felwort
				requireSkill = HERBALISM,
			}),
			q(41518, {	-- Felwort
				requireSkill = HERBALISM,
			}),
			q(41294, {	-- Flourishing Dreamleaf
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/10 Flourishing Dreamleaf
						provider = { "i", 140952 },	-- Flourishing Dreamleaf
					}),
				},
			}),
			q(41533, {	-- Fragrant Dreamleaf
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/10 Fragrant Dreamleaf
						provider = { "i", 140957 },	-- Fragrant Dreamleaf
					}),
				},
			}),
			q(45928),	-- Gelthrak (Invasion wq)
			q(45923),	-- Gloth (Invasion wq)
			q(42087),	-- Green Horror
			q(43332),	-- Grell in a Handbasket
			q(42124),	-- Hags and Hexes
			q(41458, {	-- Hardened Leystone Outcropping
				requireSkill = MINING,
				groups = {
					objective(1, {	-- 0/1 Hardened Leystone Ore
						provider = { "i", 141227 },	-- Hardened Leystone Ore
					}),
				},
			}),
			q(41612, {	-- Huge Mossgill Perch
				requireSkill = FISHING,
				groups = {
					objective(1, {	-- 0/10 Huge Mossgill Perch
						provider = { "i", 134568 },	-- Huge Mossgill Perch
					}),
				},
			}),
			q(41613, {	-- Huge Mossgill Perch
				requireSkill = FISHING,
				groups = {
					objective(1, {	-- 0/10 Huge Mossgill Perch
						provider = { "i", 134568 },	-- Huge Mossgill Perch
					}),
				},
			}),
			q(41270, {	-- Huge Mossgill Perch
				requireSkill = FISHING,
				groups = {
					objective(1, {	-- 0/10 Huge Mossgill Perch
						provider = { "i", 134568 },	-- Huge Mossgill Perch
					}),
				},
			}),
			q(45804),	-- Impvasion! (Invasion wq)
			q(42028),	-- Into the Nightmare
			q(41271, {	-- Into the Whirlpool
				requireSkill = FISHING,
				groups = {
					objective(1, {	-- 0/8 Albino Barracuda
						provider = { "i", 139279 },	-- Albino Barracuda
					}),
				},
			}),
			q(41531, {	-- Iridescent Dreamleaf
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/10 Iridescent Dreamleaf
						provider = { "i", 140955 },	-- Iridescent Dreamleaf
					}),
				},
			}),
			q(42150),	-- Kal'delar Naga Incursion
			q(42094),	-- Keepers of the Dream
			q(43753),	-- Ley Race
			q(41503, {	-- Leystone Basilisks
				requireSkill = MINING,
				groups = {
					objective(1, {	-- 0/60 Leystone-Encrusted Spike
						provider = { "i", 134104 },	-- Leystone-Encrusted Spike
					}),
				},
			}),
			q(41504, {	-- Leystone Basilisks
				requireSkill = MINING,
				groups = {
					objective(1, {	-- 0/60 Leystone-Encrusted Spike
						provider = { "i", 134104 },	-- Leystone-Encrusted Spike
					}),
				},
			}),
			q(41502, {	-- Leystone Basilisks
				requireSkill = MINING,
				groups = {
					objective(1, {	-- 0/60 Leystone-Encrusted Spike
						provider = { "i", 134104 },	-- Leystone-Encrusted Spike
					}),
				},
			}),
			q(45047),	-- Like the Wind
			q(41530, {	-- Lively Dreamleaf
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/10 Lively Dreamleaf
						provider = { "i", 140954 },	-- Lively Dreamleaf
					}),
				},
			}),
			q(41601, {	-- Lively Mossgill Perch
				requireSkill = FISHING,
				groups = {
					objective(1, {	-- 0/10 Lively Mossgill Perch
						provider = { "i", 134567 },	-- Lively Mossgill Perch
					}),
				},
			}),
			q(41600, {	-- Lively Mossgill Perch
				requireSkill = FISHING,
				groups = {
					objective(1, {	-- 0/10 Lively Mossgill Perch
						provider = { "i", 134567 },	-- Lively Mossgill Perch
					}),
				},
			}),
			q(41269, {	-- Lively Mossgill Perch
				requireSkill = FISHING,
				groups = {
					objective(1, {	-- 0/10 Lively Mossgill Perch
						provider = { "i", 134567 },	-- Lively Mossgill Perch
					}),
				},
			}),
			q(44011),	-- Lost Wisp
			q(41965),	-- Lunarwing Liberation
			q(41440, {	-- Magnificent Leystone Deposits
				requireSkill = MINING,
				groups = {
					objective(1, {	-- 0/10 Magnificent Leystone Ore
						provider = { "i", 141234 },	-- Magnificent Leystone Ore
					}),
				},
			}),
			petbattle(q(41861)),	-- Meet The Maw
			q(41334, {	-- Musky Bear Hide
				requireSkill = SKINNING,
				groups = {
					objective(1, {	-- 0/12 Musky Bear Hide
						provider = { "i", 134811 },	-- Musky Bear Hide
					}),
				},
			}),
			q(45925),	-- Nez'val (Invasion wq)
			petbattle(q(41862)),	-- Only Pets Can Prevent Forest Fires
			q(42145),	-- Out of the Woodwork
			q(41956),	-- Petrified Acolytes
			q(41964),	-- Poisoned Waters
			q(41337, {	-- Pristine Stag Hide
				requireSkill = SKINNING,
				groups = {
					objective(1, {	-- 0/12 Pristine Stag Hide
						provider = { "i", 134813 },	-- Pristine Stag Hide
					}),
				},
			}),
			q(43336),	-- Purge of the Nightmare
			q(41457, {	-- Radiant Leystone Outcropping
				requireSkill = MINING,
				groups = {
					objective(1, {	-- 0/1 Radiant Leystone Ore
						provider = { "i", 141230 },	-- Radiant Leystone Ore
					}),
				},
			}),
			q(43324),	-- Rage of the Owlbeasts
			q(44730),	-- Ravaged Dreams (Invasion WQ)
			q(41496, {	-- Raw Leystone Seams
				requireSkill = MINING,
				groups = {
					objective(1, {	-- 0/6 Raw Leystone Ore
						provider = { "i", 141218 },	-- Raw Leystone Ore
					}),
				},
			}),
			q(41333, {	-- Rugged Wolf Hide
				requireSkill = SKINNING,
				groups = {
					objective(1, {	-- 0/12 Rugged Wolf Hide
						provider = { "i", 134810 },	-- Rugged Wolf Hide
					}),
				},
			}),
			q(43709),	-- Seal Clubbing
			q(42076, {	-- Shadowfen Village
				objective(1, {	-- 0/1 Grelda the Hag slain
					provider = { "n", 95123 },	-- Grelda the Hag
					coord = { 65.8, 53.2, VALSHARAH },
				}),
				objective(2, {	-- 0/10 Wormtalon Harpy slain
					providers = {
						{ "n", 95138 },	-- Wormtalon Witch
						{ "n", 104644 },	-- Wormtalon Witch
						{ "n", 95152 },	-- Wormtalon Huntress
						{ "n", 104643 },	-- Wormtalon Huntress
						{ "n", 104646 },	-- Wormtalon Matriarch
					},
				}),
				objective(3, {	-- 0/20 Shadowfen Valuables
					providers = {
						{ "i", 136785 },	-- Shadowfen Valuables
						{ "o", 249393 },	-- Mistfall Cache
					},
					coords = {
						{ 64.8, 51.3, VALSHARAH },
						{ 65.8, 53.8, VALSHARAH },
						{ 65.9, 51.0, VALSHARAH },
						{ 66.9, 53.0, VALSHARAH },
						{ 67.1, 50.4, VALSHARAH },
						{ 67.2, 53.5, VALSHARAH },
					},
				}),
			}),
			q(44895),	-- Sharptalon Swarm!
			q(41553, {	-- Slab of Bacon
				requireSkill = COOKING,
				groups = {
					objective(1, {	-- 0/1 Thick Slab of Bacon
						provider = { "i", 135511 },	-- Thick Slab of Bacon
						crs = {
							103681,	-- Well-Fed Ironhorn Bull
							103784,	-- Well-Fed Lion Seal
							103785,	-- Well-Fed Bear
							103786,	-- Well-Fed Musken
							103787,	-- Baconlisk
						},
					}),
				},
			}),
			q(41554, {	-- Slab of Bacon
				requireSkill = COOKING,
				groups = {
					objective(1, {	-- 0/1 Thick Slab of Bacon
						provider = { "i", 135511 },	-- Thick Slab of Bacon
						crs = {
							103681,	-- Well-Fed Ironhorn Bull
							103784,	-- Well-Fed Lion Seal
							103785,	-- Well-Fed Bear
							103786,	-- Well-Fed Musken
							103787,	-- Baconlisk
						},
					}),
				},
			}),
			q(41260, {	-- Slab of Bacon
				requireSkill = COOKING,
				groups = {
					objective(1, {	-- 0/1 Thick Slab of Bacon
						provider = { "i", 135511 },	-- Thick Slab of Bacon
						crs = {
							103681,	-- Well-Fed Ironhorn Bull
							103784,	-- Well-Fed Lion Seal
							103785,	-- Well-Fed Bear
							103786,	-- Well-Fed Musken
							103787,	-- Baconlisk
						},
					}),
				},
			}),
			petbattle(q(41855)),	-- Stand Up to Bullies
			q(41441, {	-- Superior Leystone Deposits
				requireSkill = MINING,
				groups = {
					objective(1, {	-- 0/10 Superior Leystone Ore
						provider = { "i", 141236 },	-- Superior Leystone Ore
					}),
				},
			}),
			q(41293),	-- Supplies Needed: Dreamleaf
			q(41316),	-- Supplies Needed: Leystone
			q(41339),	-- Supplies Needed: Stonehide Leather
			q(41996),	-- Tangled Nightmare
			q(41980),	-- Temple Defense
			q(45921),	-- Thal'xur (Invasion wq)
			q(46265),	-- The Fel and the Fawns (Invasion wq)
			q(43755),	-- The Magic of Flight
			q(46261),	-- The Taste of Corruption (Invasion WQ)
			q(44759),	-- The Vale of Dread (Invasion WQ)
			q(43303),	-- Time to Rumble!
			petbattle(q(40279, {	-- Training with Durian
				-- #IF BEFORE 10.2.5
				-- Not sure when they fixed this but you can repeat the battle now :D
				description = THIS_WORLD_QUEST_ONLY_ALLOWS_ONE_COMPLETED_PET_DESCRIPTION,
				-- #ENDIF
				coord = { 46.4, 36.9, VALSHARAH },
			})),
			q(41992),	-- Twisted Ash
			q(46766),	-- Ulgthax (Invasion wq)
			q(41664, {	-- Vantus Rune Work Order: Dragons of Nightmare
				requireSkill = INSCRIPTION,
				groups = {
					objective(1, {	-- 0/1 Vantus Rune: Dragons of Nightmare
						provider = { "i", 128990 },	-- Vantus Rune: Dragons of Nightmare
					}),
					i(137770),	-- Vantus Rune Technique: Dragons of Nightmare [Rank 3] (RECIPE!)
				},
			}),
			q(42077),	-- Waking Nightmares
			q(44301),	-- WANTED: Bahagar
			q(44305),	-- WANTED: Bahagar (rare wq)
			q(44299),	-- WANTED: Darkshade
			q(44304),	-- WANTED: Darkshade (rare wq)
			q(44298),	-- WANTED: Dreadbog
			q(44303),	-- WANTED: Dreadbog (rare wq)
			q(43460),	-- WANTED: Kiranys Duskwhisper
			q(43629),	-- WANTED: Kiranys Duskwhisper (rare wq)
			q(43458),	-- WANTED: Perrexx
			q(43630),	-- WANTED: Perrexx (rare wq)
			q(44300),	-- WANTED: Seersei
			q(44302),	-- WANTED: Seersei (rare wq)
			q(43456),	-- WANTED: Skul'vrax
			q(43631),	-- WANTED: Skul'vrax (rare wq)
			q(43457),	-- WANTED: Theryssia
			q(43632),	-- WANTED: Theryssia (rare wq)
			q(43459),	-- WANTED: Thondrax
			q(43633),	-- WANTED: Thondrax (rare wq)
			q(43248, {	-- Warden Tower Assault: Darkfollow's Spire [A]
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Kill Horde Forces or Players
						providers = {
							{ "n", 103210 },	-- Forsaken Defender <Queensguard>
							{ "n", 103245 },	-- Forsaken Befouler <Queensguard>
							{ "n", 103446 },	-- Forsaken Frostflinger <Queensguard>
							{ "n", 117942 },	-- Fallen Befouler <Queensguard>
							{ "n", 103215 },	-- Forsaken Deathwarder <Queensguard>
							{ "n", 103307 },	-- Forsaken Plaguebringer <Queensguard>
							{ "n", 103449 },	-- Forsaken Coldwitch <Queensguard>
							{ "n", 103729 },	-- Forsaken Archer <Queensguard>
							{ "n", 117943 },	-- Fallen Frostflinger <Queensguard>
							{ "n", 103218 },	-- Forsaken Deceiver <Queensguard>
							{ "n", 103430 },	-- Festering Abomination <Queensguard>
							{ "n", 103453 },	-- Forsaken Rector <Queensguard>
						},
					}),
				},
			}),
			q(43247, {	-- Warden Tower Assault: Darkfollow's Spire (H)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Kill Alliance Forces or Players
						providers = {
							{ "n", 102864 },	-- Gilnean Protector <Gilneas Brigade>
							{ "n", 102868 },	-- Gilnean Armsman <Gilneas Brigade>
							{ "n", 102873 },	-- Gilnean Cleric <Gilneas Brigade>
							{ "n", 102877 },	-- Gilnean Feralheart <Gilneas Brigade>
							{ "n", 117936 },	-- Fallen Feralheart <Gilneas Brigade>
							{ "n", 102865 },	-- Gilnean Shieldwarder <Gilneas Brigade>
							{ "n", 102869 },	-- Gilnean Warmonger <Gilneas Brigade>
							{ "n", 102874 },	-- Gilnean Lightbearer <Gilneas Brigade>
							{ "n", 102878 },	-- Gilnean Wildsoul <Gilneas Brigade>
							{ "n", 117937 },	-- Fallen Armsman <Gilneas Brigade>
							{ "n", 102866 },	-- Gilnean Swiftclaw <Gilneas Brigade>
							{ "n", 102871 },	-- Gilnean Shotgunner <Gilneas Brigade>
						},
					}),
				},
			}),
			q(43183, {	-- Warden Tower Assault: Starstalker's Point [A]
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Kill Horde Forces or Players
						providers = {
							{ "n", 103210 },	-- Forsaken Defender <Queensguard>
							{ "n", 103245 },	-- Forsaken Befouler <Queensguard>
							{ "n", 103446 },	-- Forsaken Frostflinger <Queensguard>
							{ "n", 117942 },	-- Fallen Befouler <Queensguard>
							{ "n", 103215 },	-- Forsaken Deathwarder <Queensguard>
							{ "n", 103307 },	-- Forsaken Plaguebringer <Queensguard>
							{ "n", 103449 },	-- Forsaken Coldwitch <Queensguard>
							{ "n", 103729 },	-- Forsaken Archer <Queensguard>
							{ "n", 117943 },	-- Fallen Frostflinger <Queensguard>
							{ "n", 103218 },	-- Forsaken Deceiver <Queensguard>
							{ "n", 103430 },	-- Festering Abomination <Queensguard>
							{ "n", 103453 },	-- Forsaken Rector <Queensguard>
						},
					}),
				},
			}),
			q(42070, {	-- Warden Tower Assault: Starstalker's Point (H)
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Kill Alliance Forces or Players
						providers = {
							{ "n", 102864 },	-- Gilnean Protector <Gilneas Brigade>
							{ "n", 102868 },	-- Gilnean Armsman <Gilneas Brigade>
							{ "n", 102873 },	-- Gilnean Cleric <Gilneas Brigade>
							{ "n", 102877 },	-- Gilnean Feralheart <Gilneas Brigade>
							{ "n", 117936 },	-- Fallen Feralheart <Gilneas Brigade>
							{ "n", 102865 },	-- Gilnean Shieldwarder <Gilneas Brigade>
							{ "n", 102869 },	-- Gilnean Warmonger <Gilneas Brigade>
							{ "n", 102874 },	-- Gilnean Lightbearer <Gilneas Brigade>
							{ "n", 102878 },	-- Gilnean Wildsoul <Gilneas Brigade>
							{ "n", 117937 },	-- Fallen Armsman <Gilneas Brigade>
							{ "n", 102866 },	-- Gilnean Swiftclaw <Gilneas Brigade>
							{ "n", 102871 },	-- Gilnean Shotgunner <Gilneas Brigade>
						},
					}),
				},
			}),
			q(43784),	-- What a Nightmare
			q(43759),	-- Where's the Reef?
			q(43758),	-- Wherever I May Gloam
			petbattle(q(42190)),	-- Wildlife Conservationist
			q(41652, {	-- Work Order: Deep Amber Loop
				requireSkill = JEWELCRAFTING,
				groups = {
					objective(1, {	-- 0/1 Deep Amber Loop
						provider = { "i", 130223 },	-- Deep Amber Loop
					}),
					i(137838),	-- Design: Deep Amber Loop [Rank 3] (RECIPE!)
				},
			}),
			q(41292, {	-- Work Order: Dreamleaf
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/40 Dreamleaf
						provider = { "i", 124102 },	-- Dreamleaf
						coord = { 44.9, 75.3, VALSHARAH },
						crs = {
							92321,	-- Mature Deathblossom
							98234,	-- Nightmare Creeper
							99360,	-- Vilethorn Blossom
						},
					}),
				},
			}),
			q(41312, {	-- Work Order: Leystone
				requireSkill = MINING,
				groups = {
					objective(1, {	-- 0/40 Leystone Ore
						provider = { "i", 123918 },	-- Leystone Ore
						crs = {
							103514,	-- Leystone Basilisk
							104877,	-- Leystone Basilisk
							105897,	-- Darkfiend Raider
						},
					}),
				},
			}),
			q(41634, {	-- Work Order: Leystone Armguards
				provider = { "n", 106901 },	-- Sylvia Hartshorn
				requireSkill = BLACKSMITHING,
				isWorldQuest = true,
				lvl = 110,
				groups = {
					objective(1, {	-- 0/1 Leystone Armguards
						provider = { "i", 123898 },	-- Leystone Armguards
					}),
					i(123936),	-- Plans: Leystone Armguards [Rank 3] (RECIPE!)
				},
			}),
			q(41272, {	-- Work Order: Mossgill Perch
				requireSkill = FISHING,
				groups = {
					objective(1, {	-- 0/40 Mossgill Perch
						provider = { "i", 124108 },	-- Mossgill Perch
					}),
				},
			}),
			q(41676, {	-- Work Order: Pump-Action Bandage Gun
				requireSkill = ENGINEERING,
				groups = {
					objective(1, {	-- 0/1 Pump-Action Bandage Gun
						provider = { "i", 132511 },	-- Pump-Action Bandage Gun
					}),
					i(137721),	-- Schematic: Pump-Action Bandage Gun [Rank 3] (RECIPE!)
				},
			}),
			q(41646, {	-- Work Order: Silkweave Gloves
				requireSkill = TAILORING,
				groups = {
					objective(1, {	-- 0/1 Silkweave Gloves
						provider = { "i", 126989 },	-- Silkweave Gloves
					}),
					i(138012),	-- Pattern: Silkweave Gloves [Rank 3] (RECIPE!)
				},
			}),
			q(41338, {	-- Work Order: Stonehide Leather
				requireSkill = SKINNING,
				groups = {
					objective(1, {	-- 0/40 Stonehide Leather
						provider = { "i", 124113 },	-- Stonehide Leather
						crs = {
							91645,	-- Darkfiend Dreamworg
							93328,	-- Frenzybound Doe
							105104,	-- Greyhorn Goat
							109819,	-- Wild Dreamrunner
							115664,	-- Sharptalon Nest-Keeper
							115668,	-- Sharptalon Patriarch
							115676,	-- Young Sharptalon
						},
					}),
				},
			}),
			q(41658, {	-- Work Order: Sylvan Elixirs
				requireSkill = ALCHEMY,
				groups = {
					objective(1, {	-- 0/5 Sylvan Elixir
						provider = { "i", 127838 },	-- Sylvan Elixir
					}),
					i(127921),	-- Recipe: Sylvan Elixir [Rank 2] (RECIPE!)
				},
			}),
			q(41640, {	-- Work Order: Warhide Mask
				requireSkill = LEATHERWORKING,
				groups = {
					objective(1, {	-- 0/1 Warhide Mask
						provider = { "i", 128879 },	-- Warhide Mask
					}),
					i(137878),	-- Pattern: Warhide Mask [Rank 3] (RECIPE!)
				},
			}),
			q(41670, {	-- Work Order: Word of Agility
				requireSkill = ENCHANTING,
				groups = {
					objective(1, {	-- 0/1 Enchant Cloak - Word of Agility
						provider = { "i", 128546 },	-- Enchant Cloak - Word of Agility
					}),
					i(128605),	-- Formula: Enchant Cloak - Word of Agility [Rank 3] (RECIPE!)
				},
			}),
			q(45927),	-- Zagmothar (Invasion WQ)
			q(45926),	-- Zar'teth (Invasion WQ)
		})),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.LEGION, {
	m(BROKEN_ISLES, {
		m(VALSHARAH, {
			n(WORLD_QUESTS, {
				q(45485),	-- Val'sharah - WQ rare: Aodh Witherpetal
				q(45483),	-- Val'sharah - WQ rare: Ealdis
				q(45484),	-- Val'sharah - WQ rare: Harbinger of Screams
				q(45501),	-- Val'sharah - WQ rare: Malisandra
				q(45488),	-- Val'sharah - WQ rare: Nylaathria the Forgotten
				q(45487),	-- Val'sharah - WQ rare: Rabxach
				q(45493),	-- Val'sharah - WQ rare: Witchdoctor Grgl-Brgl
			}),
		}),
	}),
}));
