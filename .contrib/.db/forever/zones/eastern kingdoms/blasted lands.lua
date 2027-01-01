---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(MAP.EASTERN_KINGDOMS, MAP.BLASTED_LANDS, {
	lore = "The Blasted Lands bear that name for a reason: they were twisted by the magic that brought the Dark Portal into being, spewing the rampaging Horde into Azeroth.\n\nThis wasted desert of red clay is home to the original Dark Portal. The portal still stands, and leads to Outland — the remains of the orcs' sundered homeworld, Draenor. Nethergarde Keep, a Stormwind fortress of dour mages and paladins, keeps watch over the portal and the demons and ogres that would abuse its power.\n\nNow, the wretched land hosts few inhabitants and no significant settlements. Magic that leaked through the Dark Portal warped the Blasted Lands, leaving an infertile desert landscape. Hardy desert species like Basilisks, Scorpions and Hyenas have since colonized the area. The red rocks of the region do not come by their color naturally. The original tan color was transmuted into the unearthly crimson by searing heat and chaotic energies when the Dark Portal was destroyed.",
	icon = 236720,
	groups = {
		n(ACHIEVEMENTS, {
			ach(766),	-- Explore Blasted Lands
		}),
		explorationHeader({
			exploration(1441),	-- Altar of Storms
			exploration(1437),	-- Dreadmaul Hold
			exploration(1439),	-- Dreadmaul Post
			exploration(1457),	-- Garrison Armory
			exploration(1438),	-- Nethergarde Keep
			exploration(2517),	-- Rise of the Defiler
			exploration(1440),	-- Serpent's Coil
			exploration(72),	-- The Dark Portal
			exploration(73),	-- The Tainted Scar
		}),
		n(FLIGHT_PATHS, {
			fp(45, {	-- Nethergarde Keep, Blasted Lands
				cr = 8609,	-- Alexandra Constantine <Gryphon Master>
				coord = { 65.6, 24.4, MAP.BLASTED_LANDS },
				races = ALLIANCE_ONLY,
			}),
		}),
		n(QUESTS, {
			q(2583, {	-- A Boar's Vitality
				qg = 7505,	-- Bloodmage Drazial
				coord = { 50.6, 14.2, MAP.BLASTED_LANDS },
				lvl = 45,
				groups = {
					objective(1, {	-- 0/3 Blasted Boar Lung
						cost = {{ "i", 8392, 3 }},	-- 3x Blasted Boar Lung
					}),
					objective(2, {	-- 0/2 Scorpok Pincer
						cost = {{ "i", 8393, 2 }},	-- 2x Scorpok Pincer
					}),
					objective(3, {	-- 0/1 Basilisk Brain
						cost = {{ "i", 8394, 1 }},	-- Basilisk Brain
					}),
					i(8411),	-- Lung Juice Cocktail
				},
			}),
			q(96799, {	-- A Heavy Responsibility
				sourceQuest = 96811,	-- Escaping the Shadows
				qg = 266524,	-- Lieutenant Connar
				coord = { 66.0, 19.4, MAP.BLASTED_LANDS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 45,
				groups = {
					objective(1),	-- 0/1 Speak with Sergeant Danneth
				},
			}),
			q(81919, {	-- Brought to Heel
				sourceQuest = 81917,	-- Chains That Bind
				qg = 7506,	-- Bloodmage Lynnore
				qi = 220216,	-- Infernal Lasso (PQI!)
				coord = { 50.6, 14.2, MAP.BLASTED_LANDS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Fel Lifeblood
						provider = { "i", 220213 },	-- Fel Lifeblood
						coords = {
							{ 45.8, 52.6, MAP.BLASTED_LANDS },
							{ 46.8, 34.6, MAP.BLASTED_LANDS },
							{ 46.8, 51.4, MAP.BLASTED_LANDS },
							{ 47.8, 38.0, MAP.BLASTED_LANDS },
							{ 47.8, 48.6, MAP.BLASTED_LANDS },
							{ 49.2, 37.6, MAP.BLASTED_LANDS },
							{ 50.7, 36.4, MAP.BLASTED_LANDS },
						},
						cr = 221740,	-- Calefactus the Unleashed
					}),
					i(219345),	-- Infernal Lasso
				},
			}),
			q(81917, {	-- Chains That Bind
				sourceQuest = 81900,	-- The Burning Beast
				qg = 7506,	-- Bloodmage Lynnore
				coord = { 50.6, 14.2, MAP.BLASTED_LANDS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 45,
				groups = {
					objective(1, {	-- 0/5 Infernal Chain Link
						provider = { "i", 220214 },	-- Infernal Chain Link
						crs = {
							6006,	-- Shadowsworn Adept
							6004,	-- Shadowsworn Cultist
							6009,	-- Shadowsworn Dreadweaver
							6007,	-- Shadowsworn Enforcer
							6005,	-- Shadowsworn Thug
							6008,	-- Shadowsworn Warlock
						},
					}),
				},
			}),
			q(87295, {	-- Deflective Surface
				qg = 3546,	-- Bernie Heisten
				coord = { 63.4, 16.8, MAP.BLASTED_LANDS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 46,
				groups = {
					objective(1, {	-- 0/10 Redstone Basilisk Scale
						provider = { "i", 280181 },	-- Redstone Basilisk Scale
						crs = {
							5990,	-- Redstone Basilisk
							5991,	-- Redstone Crystalhide
						},
					}),
				},
			}),
			q(96811, {	-- Escaping the Shadows
				qg = 266508,	-- Sergeant Danneth
				coord = { 66.6, 31.4, MAP.BLASTED_LANDS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 45,
				groups = {
					objective(1),	-- 0/1 Escort Sergeant Danneth
				},
			}),
			q(3501, {	-- Everything Counts In Large Amounts
				qg = 7363,	-- Kum'isha the Collector
				coord = { 51.8, 35.6, MAP.BLASTED_LANDS },
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Imperfect Draenethyst Fragment
						cost = {{ "i", 10593, 1 }},	-- Imperfect Draenethyst Fragment
					}),
					i(12122),	-- Kum'isha's Junk
				},
			}),
			q(2602, {	-- Infallible Mind
				qg = 7506,	-- Bloodmage Lynnore
				coord = { 50.6, 14.3, MAP.BLASTED_LANDS },
				repeatable = true,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/10 Basilisk Brain
						cost = {{ "i", 8394, 10 }},	-- 10x Basilisk Brain
					}),
					objective(2, {	-- 0/2 Vulture Gizzard
						cost = {{ "i", 8396, 2 }},	-- 2x Vulture Gizzard
					}),
					i(8423),	-- Cerebral Cortex Compound
				},
			}),
			q(96798, {	-- Into the Darkness
				sourceQuest = 96797,	-- The Orphan
				qg = 266524,	-- Lieutenant Connar
				coord = { 66.0, 19.4, MAP.BLASTED_LANDS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 45,
			}),
			q(2522, {	-- Kum'isha's Endeavors
				sourceQuest = 2521,	-- To Serve Kum'isha
				qg = 7363,	-- Kum'isha the Collector
				coord = { 51.8, 35.6, MAP.BLASTED_LANDS },
				timeline = { TIMELINE.REMOVED_1_60_1 },
				repeatable = true,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Flawless Draenethyst Sphere
						cost = {{ "i", 8244, 1 }},	-- Flawless Draenethyst Sphere
					}),
					i(10752),	-- Emerald Encrusted Chest
				},
			}),
			q(93686, {	-- Kum'isha's Endeavors
				sourceQuest = 93685,	-- To Serve Kum'isha
				qg = 7363,	-- Kum'isha the Collector
				coord = { 51.8, 35.6, MAP.BLASTED_LANDS },
				cost = { { "i", 8244, 1 } },	-- Flawless Draenethyst Sphere
				timeline = { TIMELINE.ADDED_1_60_1 },
				repeatable = true,
				lvl = 45,
				groups = {
					i(10752),	-- Emerald Encrusted Chest
				},
			}),
			q(3502, {	-- One Draenei's Junk...
				sourceQuest = 3501,	-- Everything Counts In Large Amounts
				qg = 7363,	-- Kum'isha the Collector
				coord = { 51.8, 35.6, MAP.BLASTED_LANDS },
				repeatable = true,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Imperfect Draenethyst Fragment
						cost = {{ "i", 10593, 1 }},	-- Imperfect Draenethyst Fragment
					}),
					i(12122),	-- Kum'isha's Junk
				},
			}),
			q(2783, {	-- Petty Squabbles
				qg = 7826,	-- Ambassador Ardalan
				coord = { 67.6, 19.2, MAP.BLASTED_LANDS },
				maps = { MAP.SWAMP_OF_SORROWS },
				races = ALLIANCE_ONLY,
				lvl = 50,
			}),
			q(2582, {	-- Rage of Ages
				sourceQuest = 2581,	-- Snickerfang Jowls
				qg = 7505,	-- Bloodmage Drazial
				coord = { 50.6, 14.2, MAP.BLASTED_LANDS },
				repeatable = true,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/3 Snickerfang Jowl
						cost = {{ "i", 8391, 3 }},	-- 3x Snickerfang Jowl
					}),
					objective(2, {	-- 0/2 Blasted Boar Lung
						cost = {{ "i", 8392, 2 }},	-- 2x Blasted Boar Lung
					}),
					objective(3, {	-- 0/1 Scorpok Pincer
						cost = {{ "i", 8393, 1 }},	-- Scorpok Pincer
					}),
					i(8410),	-- R.O.I.D.S.
				},
			}),
			q(2993, {	-- Return to the Hinterlands
				sourceQuest = 2992,	-- The Divination
				qg = 8022,	-- Thadius Grimshade
				coord = { 67.0, 19.4, MAP.BLASTED_LANDS },
				maps = { MAP.THE_HINTERLANDS },
				races = ALLIANCE_ONLY,
				lvl = 40,
			}),
			q(2586, {	-- Salt of the Scorpok
				sourceQuest = 2585,	-- The Decisive Striker
				qg = 7505,	-- Bloodmage Drazial
				coord = { 50.6, 14.2, MAP.BLASTED_LANDS },
				repeatable = true,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/3 Scorpok Pincer
						cost = {{ "i", 8393, 3 }},	-- 3x Scorpok Pincer
					}),
					objective(2, {	-- 0/2 Vulture Gizzard
						cost = {{ "i", 8396, 2 }},	-- 2x Vulture Gizzard
					}),
					objective(3, {	-- 0/1 Blasted Boar Lung
						cost = {{ "i", 8392, 1 }},	-- Blasted Boar Lung
					}),
					i(8412),	-- Ground Scorpok Assay
				},
			}),
			q(2581, {	-- Snickerfang Jowls
				qg = 7505,	-- Bloodmage Drazial
				coord = { 50.6, 14.2, MAP.BLASTED_LANDS },
				lvl = 45,
				groups = {
					objective(1, {	-- 0/3 Snickerfang Jowl
						cost = {{ "i", 8391, 3 }},	-- 3x Snickerfang Jowl
					}),
					objective(2, {	-- 0/2 Blasted Boar Lung
						cost = {{ "i", 8392, 2 }},	-- 2x Blasted Boar Lung
					}),
					objective(3, {	-- 0/1 Scorpok Pincer
						cost = {{ "i", 8393, 1 }},	-- Scorpok Pincer
					}),
					i(8410),	-- R.O.I.D.S.
				},
			}),
			q(2584, {	-- Spirit of the Boar
				sourceQuest = 2583,	-- A Boar's Vitality
				qg = 7505,	-- Bloodmage Drazial
				coord = { 50.6, 14.2, MAP.BLASTED_LANDS },
				repeatable = true,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/3 Blasted Boar Lung
						cost = {{ "i", 8392, 3 }},	-- 3x Blasted Boar Lung
					}),
					objective(2, {	-- 0/2 Scorpok Pincer
						cost = {{ "i", 8393, 2 }},	-- 2x Scorpok Pincer
					}),
					objective(3, {	-- 0/1 Basilisk Brain
						cost = {{ "i", 8394, 1 }},	-- Basilisk Brain
					}),
					i(8411),	-- Lung Juice Cocktail
				},
			}),
			q(2604, {	-- Spiritual Domination
				qg = 7506,	-- Bloodmage Lynnore
				coord = { 50.6, 14.3, MAP.BLASTED_LANDS },
				repeatable = true,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/10 Vulture Gizzard
						cost = {{ "i", 8396, 10 }},	-- 10x Vulture Gizzard
					}),
					objective(2, {	-- 0/2 Snickerfang Jowl
						cost = {{ "i", 8391, 2 }},	-- 2x Snickerfang Jowl
					}),
					i(8424),	-- Gizzard Gum
				},
			}),
			q(7583, {	-- Suppression
				sourceQuests = {
					7581,	-- The Prison's Bindings
					7582,	-- The Prison's Casing
				},
				qg = 14463,	-- Daio the Decrepit
				coord = { 34.0, 50.2, MAP.BLASTED_LANDS },
				classes = { WARLOCK },
				lvl = 60,
				groups = {
					objective(1, {	-- 0/1 Imprisoned Doomguard
						providers = {
							{ "i",  18605 },	-- Imprisoned Doomguard
							{ "o", 179644 },	-- Imprisoned Doomguard
							{ "i", 18601 },	-- Glowing Crystal Prison
						},
						cr = 12396,	-- Doomguard Commander
					}),
					{
						recipeID = 18540,	-- Ritual of Doom
						classes = { WARLOCK },
					},
					i(18602),	-- Tome of Sacrifice
				},
			}),
			q(2601, {	-- The Basilisk's Bite
				qg = 7506,	-- Bloodmage Lynnore
				coord = { 50.6, 14.3, MAP.BLASTED_LANDS },
				lvl = 45,
				groups = {
					objective(1, {	-- 0/10 Basilisk Brain
						cost = {{ "i", 8394, 10 }},	-- 10x Basilisk Brain
					}),
					objective(2, {	-- 0/2 Vulture Gizzard
						cost = {{ "i", 8396, 2 }},	-- 2x Vulture Gizzard
					}),
					i(8423),	-- Cerebral Cortex Compound
				},
			}),
			q(81900, {	-- The Burning Beast
				provider = { "o", 441061 },	-- Weathered Etching
				coord = { 14.5, 36.4, MAP.SEARING_GORGE },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 45,
			}),
			q(2743, {	-- The Cover of Darkness
				sourceQuest = 2721,	-- Kirith
				qg = 7729,	-- Spirit of Kirith
				coord = { 68.4, 31.2, MAP.BLASTED_LANDS },
				lvl = 45,
			}),
			q(2585, {	-- The Decisive Striker
				qg = 7505,	-- Bloodmage Drazial
				coord = { 50.6, 14.2, MAP.BLASTED_LANDS },
				lvl = 45,
				groups = {
					objective(1, {	-- 0/3 Scorpok Pincer
						cost = {{ "i", 8393, 3 }},	-- 3x Scorpok Pincer
					}),
					objective(2, {	-- 0/2 Vulture Gizzard
						cost = {{ "i", 8396, 2 }},	-- 2x Vulture Gizzard
					}),
					objective(3, {	-- 0/1 Blasted Boar Lung
						cost = {{ "i", 8392, 1 }},	-- Blasted Boar Lung
					}),
					i(8412),	-- Ground Scorpok Assay
				},
			}),
			q(2992, {	-- The Divination
				sourceQuest = 2991,	-- Nekrum's Medallion
				qg = 8022,	-- Thadius Grimshade
				coord = { 67.0, 19.4, MAP.BLASTED_LANDS },
				maps = { MAP.THE_HINTERLANDS },
				races = ALLIANCE_ONLY,
				lvl = 40,
			}),
			q(91882, {	-- The Grand Alliance
				qg = 7826,	-- Ambassador Ardalan
				coord = { 67.4, 19.2, MAP.BLASTED_LANDS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 55,
			}),
			q(96797, {	-- The Orphan
				qg = 34365,	-- Orphan Matron Aria
				coord = { 21.5, 72.6, MAP.ALTERAC_MOUNTAINS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 45,
			}),
			q(7581, {	-- The Prison's Bindings
				qg = 14463,	-- Daio the Decrepit
				coord = { 34.0, 50.2, MAP.BLASTED_LANDS },
				maps = { MAP.DIRE_MAUL },
				classes = { WARLOCK },
				lvl = 60,
				groups = {
					objective(1, {	-- 0/15 Satyr Blood
						provider = { "i", 18603 },	-- Satyr Blood
					}),
				},
			}),
			q(7582, {	-- The Prison's Casing
				qg = 14463,	-- Daio the Decrepit
				coord = { 34.0, 50.2, MAP.BLASTED_LANDS },
				maps = { MAP.WINTERSPRING },
				classes = { WARLOCK },
				lvl = 60,
				groups = {
					objective(1, {	-- 0/5 Tears of the Hederine
						provider = { "i", 18604 },	-- Tears of the Hederine
						crs = {
							7461,	-- Hederine Initiate
							7463,	-- Hederine Slayer
							7462,	-- Hederine Manastalker
						},
					}),
				},
			}),
			q(96812, {	-- Thicker Than Water
				sourceQuest = 96799,	-- A Heavy Responsibility
				qg = 266593,	-- Sergeant Danneth
				coord = { 65.2, 15.4, MAP.BLASTED_LANDS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 45,
				groups = {
					i(276900),	-- Denric's Dog Tags
					i(276901),	-- Uncle's Heroism
					i(276902),	-- Youngster's First Bow
				},
			}),
			q(2521, {	-- To Serve Kum'isha
				qg = 7363,	-- Kum'isha the Collector
				coord = { 51.8, 35.6, MAP.BLASTED_LANDS },
				timeline = { TIMELINE.REMOVED_1_60_1 },
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Flawless Draenethyst Sphere
						cost = {{ "i", 8244, 1 }},	-- Flawless Draenethyst Sphere
					}),
					i(10752),	-- Emerald Encrusted Chest
				},
			}),
			q(93685, {	-- To Serve Kum'isha
				sourceQuest = 93684,	-- The Found One
				qg = 7363,	-- Kum'isha the Collector
				coord = { 51.8, 35.4, MAP.BLASTED_LANDS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Flawless Draenethyst Sphere
						provider = { "i", 8244 },	-- Flawless Draenethyst Sphere
					}),
				},
			}),
			q(93572, {	-- To Serve The Draenei
				-- TODO: Wowhead doesn't list the quest giver yet.
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 45,
				groups = {
					objective(1),	-- 0/1 Protect the draenei refugees as they pass through Kum'isha's rift
					i(10752),	-- Emerald Encrusted Chest
				},
			}),
			q(2603, {	-- Vulture's Vigor
				qg = 7506,	-- Bloodmage Lynnore
				coord = { 50.6, 14.3, MAP.BLASTED_LANDS },
				lvl = 45,
				groups = {
					objective(1, {	-- 0/10 Vulture Gizzard
						cost = {{ "i", 8396, 10 }},	-- 10x Vulture Gizzard
					}),
					objective(2, {	-- 0/2 Snickerfang Jowl
						cost = {{ "i", 8391, 2 }},	-- 2x Snickerfang Jowl
					}),
					i(8424),	-- Gizzard Gum
				},
			}),
			q(3628, {	-- You Are Rakh'likh, Demon
				sourceQuest = 3627,	-- Uniting the Shattered Amulet
				qg = 7572,	-- Fallen Hero of the Horde
				coord = { 34.3, 66.2, MAP.SWAMP_OF_SORROWS },
				lvl = 45,
				groups = {
					objective(1, {	-- Severed Horn of the Defiler
						providers = {
							{ "i",  10759 },	-- Severed Horn of the Defiler
							{ "i",  10757 },	-- Ward of the Defiler
							{ "o", 153205 },	-- Altar of the Defiler
						},
						coord = { 47.6, 30.0, MAP.BLASTED_LANDS },
						cr = 7664,	-- Razelikh the Defiler
					}),
					i(10778),	-- Necklace of Sanctuary
					i(10779),	-- Demon's Blood
					i(10959),	-- Demon Hide Sack
				},
			}),
		}),
		n(RARES, {
			n(8298, {	-- Akubar the Seer
				coords = {
					{ 46.8, 49.8, MAP.BLASTED_LANDS },
					{ 52.0, 52.4, MAP.BLASTED_LANDS },
					{ 59.8, 46.4, MAP.BLASTED_LANDS },
				},
				groups = {
					i(282019, {	-- Braided Seer Stones
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
					i(19260),	-- Three of Warlords
				},
			}),
			n(8301, {	-- Clack the Reaver
				coords = {
					{ 51.0, 24.8, MAP.BLASTED_LANDS },
					{ 47.0, 40.2, MAP.BLASTED_LANDS },
					{ 53.4, 39.4, MAP.BLASTED_LANDS },
					{ 61.6, 35.8, MAP.BLASTED_LANDS },
				},
				groups = {
					i(282023, {	-- Clack's Claw
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(8302, {	-- Deatheye
				coords = {
					{ 47.8, 19.6, MAP.BLASTED_LANDS },
					{ 45.4, 26.4, MAP.BLASTED_LANDS },
				},
				groups = {
					i(282020, {	-- Stonegaze Wand
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(8304, {	-- Dreadscorn
				coords = {
					{ 40.0, 34.4, MAP.BLASTED_LANDS },
					{ 44.8, 39.2, MAP.BLASTED_LANDS },
					{ 42.6, 43.0, MAP.BLASTED_LANDS },
				},
				groups = {
					i(282021, {	-- Dreadscorn's Spaulders
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(8303, {	-- Grunter
				coords = {
					{ 56.2, 31.4, MAP.BLASTED_LANDS },
					{ 61.6, 27.4, MAP.BLASTED_LANDS },
				},
				groups = {
					i(282010, {	-- Tusk of Grunter
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(8297, {	-- Magronos the Unyielding
				coords = {
					{ 44.6, 43.8, MAP.BLASTED_LANDS },
					{ 49.6, 39.6, MAP.BLASTED_LANDS },
				},
				groups = {
					i(282026, {	-- Unyielding Battle Signet
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(8296, {	-- Mojo the Twisted
				coords = {
					{ 41.8, 11.4, MAP.BLASTED_LANDS },
					{ 45.2, 17.2, MAP.BLASTED_LANDS },
				},
				groups = {
					i(282014, {	-- Twisted Shadow Staff
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(8300, {	-- Ravage
				coords = {
					{ 48.8, 35.8, MAP.BLASTED_LANDS },
					{ 59.8, 35.4, MAP.BLASTED_LANDS },
				},
				groups = {
					i(282009, {	-- Ravaged Leather Leggings
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(8299, {	-- Spiteflayer
				coords = {
					{ 60.8, 35.2, MAP.BLASTED_LANDS },
					{ 59.2, 40.6, MAP.BLASTED_LANDS },
					{ 60.0, 46.8, MAP.BLASTED_LANDS },
				},
				groups = {
					i(282012, {	-- Corsepickers
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(7846, {	-- Teremus the Devourer
				description = "Patrols all over the zone. You may even find him in Stormwind thanks to clever kiting by a Hunter.",
				groups = {
					i(282027, {	-- Scales of the Devourer
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
		}),
		n(REWARDS, {
			i(10752, {	-- Emerald Encrusted Chest
				description = "Reward for turning in Flawless Draenethyst Sphere to Kum'isha the Collector.\n\nContains a random green, blue, or epic world drop item.",
			}),
			i(12122, {	-- Kum'isha's Junk
				description = "Reward for turning in an Imperfect Draenethyst Fragment to Kum'isha the Collector.\n\nContains a random green world drop item.",
			}),
		}),
		n(TREASURES, {
			o(441254, {	-- Book
				coord = { 55.4, 32.2, MAP.BLASTED_LANDS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = {
					i(220353),	-- Conjurer's Codex
				},
			}),
		}),
		n(VENDORS, {
			n(8178, {	-- Nina Lightbrew <Alchemy Supplies>
				coord = { 66.8, 18.6, MAP.BLASTED_LANDS },
				races = ALLIANCE_ONLY,
				groups = {
					i(9300, {	-- Recipe: Potion of Demonslaying (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(5508, {	-- Strumner Flintheel <Armor Crafter>
				coords = {
					{ 66.0, 17.2, MAP.BLASTED_LANDS },
					{ 66.0, 17.6, MAP.BLASTED_LANDS },
				},
				races = ALLIANCE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_BRIGANDINE,	-- Brigandine
						SymSelector.VENDOR_PLATEMAIL,	-- Platemail
					},
					{ "pop" },
					{ "select", "itemID",
						2451,	-- Crested Heater Shield
						17190,	-- Ornate Buckler
					},
				},
			}),
		}),
		n(ZONE_DROPS, {
			i(8394, {	-- Basilisk Brain
				crs = {
					8302,	-- Deatheye
					5990,	-- Redstone Basilisk
					5991,	-- Redstone Crystalhide
				},
			}),
			i(8392, {	-- Blasted Boar Lung
				crs = {
					5992,	-- Ashmane Boar
					8303,	-- Grunter
					5993,	-- Helboar
				},
			}),
			i(21104, {	-- Draconic for Dummies [Chapter II]
				coord = { 44.6, 56.0, MAP.BLASTED_LANDS },
				crs = {
					12396,	-- Doomguard Commander
					8716,	-- Dreadlord
					8717,	-- Felguard Elite
				},
			}),
			i(8244, {	-- Flawless Draenethyst Sphere
				description = "A very rare zone drop. It has a higher chance to drop from Rare Creatures.",
				crs = {
					7846,	-- Teremus the Devourer
					7664,	-- Razelikh the Defiler
					7668,	-- Servant of Razelikh
				},
			}),
			i(4213, {	-- Grimoire of Doom
				classes = { WARLOCK },
				crs = {
					12396,	-- Doomguard Commander
					8716,	-- Dreadlord
				},
				recipeID = 18540,	-- Ritual of Doom
			}),
			i(10593, {	-- Imperfect Draenethyst Fragment (drops from pretty much the whole zone)
				description = "A rare zone drop from any creature in the zone.",
			}),
			i(254128, {	-- Pattern: Ghostweave Mantle (RECIPE!)
				cr = 5978,	-- Dreadmaul Warlock
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(252928, {	-- Pattern: Heavy Scorpid Boots (RECIPE!)
				cr = 6004,	-- Shadowsworn Cultist
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(15727, {	-- Pattern: Heavy Scorpid Vest (RECIPE!)
				cr = 5981,	-- Portal Seeker
			}),
			i(252931, {	-- Pattern: Supple Scorpid Helm (RECIPE!)
				cr = 6006,	-- Shadowsworn Adept
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(8393, {	-- Scorpok Pincer
				crs = {
					8301,	-- Clack the Reaver
					5988,	-- Scorpok Stinger
				},
			}),
			i(8391, {	-- Snickerfang Jowl
				crs = {
					  8300,	-- Ravage
					  5985,	-- Snickerfang Hyena
					272386,	-- Snickerfang Matriarch
					  5984,	-- Starving Snickerfang
				},
			}),
			i(18665, {	-- The Eye of Shadow
				classes = { PRIEST },
				crs = {
					12396,	-- Doomguard Commander
					8716,	-- Dreadlord
					8717,	-- Felguard Elite
					12397,	-- Lord Kazzak
					8718,	-- Manahound
				},
			}),
			i(8396, {	-- Vulture Gizzard
				crs = {
					5982,	-- Black Slayer
					8299,	-- Spiteflayer
				},
			}),
		}),
	},
});
