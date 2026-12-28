---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(EASTERN_KINGDOMS, BLASTED_LANDS, {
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
				coords = {
					{ 65.6, 24.4, BLASTED_LANDS },
				},
				races = ALLIANCE_ONLY,
			}),
		}),
		n(QUESTS, {
			q(2583, {	-- A Boar's Vitality
				qg = 7505,	-- Bloodmage Drazial
				coord = { 50.6, 14.2, BLASTED_LANDS },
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
			q(3501, {	-- Everything Counts In Large Amounts
				qg = 7363,	-- Kum'isha the Collector
				coord = { 51.8, 35.6, BLASTED_LANDS },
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
				coord = { 50.6, 14.3, BLASTED_LANDS },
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
			q(2522, {	-- Kum'isha's Endeavors
				sourceQuest = 2521,	-- To Serve Kum'isha
				qg = 7363,	-- Kum'isha the Collector
				coord = { 51.8, 35.6, BLASTED_LANDS },
				repeatable = true,
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Flawless Draenethyst Sphere
						cost = {{ "i", 8244, 1 }},	-- Flawless Draenethyst Sphere
					}),
					i(10752),	-- Emerald Encrusted Chest
				},
			}),
			q(3502, {	-- One Draenei's Junk...
				sourceQuest = 3501,	-- Everything Counts In Large Amounts
				qg = 7363,	-- Kum'isha the Collector
				coord = { 51.8, 35.6, BLASTED_LANDS },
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
				coord = { 67.6, 19.2, BLASTED_LANDS },
				maps = { SWAMP_OF_SORROWS },
				races = ALLIANCE_ONLY,
				lvl = 50,
			}),
			q(2582, {	-- Rage of Ages
				sourceQuest = 2581,	-- Snickerfang Jowls
				qg = 7505,	-- Bloodmage Drazial
				coord = { 50.6, 14.2, BLASTED_LANDS },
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
				coord = { 67.0, 19.4, BLASTED_LANDS },
				maps = { THE_HINTERLANDS },
				races = ALLIANCE_ONLY,
				lvl = 40,
			}),
			q(2586, {	-- Salt of the Scorpok
				sourceQuest = 2585,	-- The Decisive Striker
				qg = 7505,	-- Bloodmage Drazial
				coord = { 50.6, 14.2, BLASTED_LANDS },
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
				coord = { 50.6, 14.2, BLASTED_LANDS },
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
				coord = { 50.6, 14.2, BLASTED_LANDS },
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
				coord = { 50.6, 14.3, BLASTED_LANDS },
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
				coord = { 34.0, 50.2, BLASTED_LANDS },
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
				coord = { 50.6, 14.3, BLASTED_LANDS },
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
			q(2743, {	-- The Cover of Darkness
				sourceQuest = 2721,	-- Kirith
				qg = 7729,	-- Spirit of Kirith
				coord = { 68.4, 31.2, BLASTED_LANDS },
				lvl = 45,
			}),
			q(2585, {	-- The Decisive Striker
				qg = 7505,	-- Bloodmage Drazial
				coord = { 50.6, 14.2, BLASTED_LANDS },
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
				coord = { 67.0, 19.4, BLASTED_LANDS },
				maps = { THE_HINTERLANDS },
				races = ALLIANCE_ONLY,
				lvl = 40,
			}),
			q(7581, {	-- The Prison's Bindings
				qg = 14463,	-- Daio the Decrepit
				coord = { 34.0, 50.2, BLASTED_LANDS },
				maps = { DIRE_MAUL },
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
				coord = { 34.0, 50.2, BLASTED_LANDS },
				maps = { WINTERSPRING },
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
			q(2521, {	-- To Serve Kum'isha
				qg = 7363,	-- Kum'isha the Collector
				coord = { 51.8, 35.6, BLASTED_LANDS },
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Flawless Draenethyst Sphere
						cost = {{ "i", 8244, 1 }},	-- Flawless Draenethyst Sphere
					}),
					i(10752),	-- Emerald Encrusted Chest
				},
			}),
			q(2603, {	-- Vulture's Vigor
				qg = 7506,	-- Bloodmage Lynnore
				coord = { 50.6, 14.3, BLASTED_LANDS },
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
				coord = { 34.3, 66.2, SWAMP_OF_SORROWS },
				lvl = 45,
				groups = {
					objective(1, {	-- Severed Horn of the Defiler
						providers = {
							{ "i",  10759 },	-- Severed Horn of the Defiler
							{ "i",  10757 },	-- Ward of the Defiler
							{ "o", 153205 },	-- Altar of the Defiler
						},
						coord = { 47.6, 30.0, BLASTED_LANDS },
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
					{ 46.8, 49.8, BLASTED_LANDS },
					{ 52.0, 52.4, BLASTED_LANDS },
					{ 59.8, 46.4, BLASTED_LANDS },
				},
				groups = {
					applyclassicphase(PHASE_THREE_DMF_CARDS, i(19260)),	-- Three of Warlords
				},
			}),
			n(8301, {	-- Clack the Reaver
				coords = {
					{ 51.0, 24.8, BLASTED_LANDS },
					{ 47.0, 40.2, BLASTED_LANDS },
					{ 53.4, 39.4, BLASTED_LANDS },
					{ 61.6, 35.8, BLASTED_LANDS },
				},
			}),
			n(8302, {	-- Deatheye
				coords = {
					{ 47.8, 19.6, BLASTED_LANDS },
					{ 45.4, 26.4, BLASTED_LANDS },
				},
			}),
			n(8304, {	-- Dreadscorn
				coords = {
					{ 40.0, 34.4, BLASTED_LANDS },
					{ 44.8, 39.2, BLASTED_LANDS },
					{ 42.6, 43.0, BLASTED_LANDS },
				},
			}),
			n(8303, {	-- Grunter
				coords = {
					{ 56.2, 31.4, BLASTED_LANDS },
					{ 61.6, 27.4, BLASTED_LANDS },
				},
			}),
			n(8297, {	-- Magronos the Unyielding
				coords = {
					{ 44.6, 43.8, BLASTED_LANDS },
					{ 49.6, 39.6, BLASTED_LANDS },
				},
			}),
			n(8296, {	-- Mojo the Twisted
				coords = {
					{ 41.8, 11.4, BLASTED_LANDS },
					{ 45.2, 17.2, BLASTED_LANDS },
				},
			}),
			n(8300, {	-- Ravage
				coords = {
					{ 48.8, 35.8, BLASTED_LANDS },
					{ 59.8, 35.4, BLASTED_LANDS },
				},
			}),
			n(8299, {	-- Spiteflayer
				coords = {
					{ 60.8, 35.2, BLASTED_LANDS },
					{ 59.2, 40.6, BLASTED_LANDS },
					{ 60.0, 46.8, BLASTED_LANDS },
				},
			}),
			n(7846, {	-- Teremus the Devourer
				description = "Patrols all over the zone. You may even find him in Stormwind thanks to clever kiting by a Hunter.",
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
			applyclassicphase(SOD_PHASE_FOUR, i(226417, {	-- Rune of Shadow Specialization
				provider = { "o", 457089 },	-- The Shadow Connection
				coord = { 33.6, 48.7, BLASTED_LANDS },
				timeline = { ADDED_1_15_3 },
				classes = { PRIEST, WARLOCK },
				groups = {
					recipe(453700, {	-- Engrave Ring - Shadow Specialization
						classes = { PRIEST, WARLOCK },
					}),
				},
			})),
		}),
		n(VENDORS, {
			n(8178, {	-- Nina Lightbrew <Alchemy Supplies>
				coords = {
					{ 66.8, 18.6, BLASTED_LANDS },
				},
				races = ALLIANCE_ONLY,
				groups = {
					i(9300, {	-- Recipe: Elixir of Demonslaying (RECIPE!)
						isLimited = true,
					}),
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
			applyclassicphase(PHASE_FIVE, i(21104, {	-- Draconic for Dummies [Chapter II]
				timeline = { ADDED_1_9_0 },
				coord = { 44.6, 56.0, BLASTED_LANDS },
				crs = {
					12396,	-- Doomguard Commander
					8716,	-- Dreadlord
					8717,	-- Felguard Elite
				},
			})),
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
			i(15727, {	-- Pattern: Heavy Scorpid Vest (RECIPE!)
				timeline = { ADDED_1_11_1 },
				cr = 5981,	-- Portal Seeker
				-- added to burning steps in 10.1.5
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
