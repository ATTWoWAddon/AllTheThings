---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(KHAZ_ALGAR, SIREN_ISLE, {
	n(INVASION_VRYKUL, {
		description = "Every week a faction invades the island.\n\nThe rotation is Vrykul>Naga>Pirates repeat.\n\nZone Drops listed here are only available when the invasion is active.",
		groups = {
			petbattle(filter(BATTLE_PETS, {
				pet(4724, {	-- Battleboar Piglet
					description = "Only spawns during Vrykul invasion week.",
				}),
			})),
			n(QUESTS, {
				q(84248, {	-- A Ritual of Runes
					sourceQuests = { 84725 },	-- The Circlet Calls
					provider = { "n", 233139 },	-- Machinist Kromleg
					coord = { 51.4, 48.2, SIREN_ISLE },
					isWeekly = true,
					groups = {
						objective(2, {	-- 0/1 Inhyldir the Cursed slain
							provider = { "n", 233137 },	-- Inhyldir the Cursed <The Broken Shade>
							coord = { 53.6, 37.4, SIREN_ISLE },
						}),
					},
				}),
				q(83932, {	-- Historical Documents
					sourceQuests = { 84725 },	-- The Circlet Calls
					provider = { "n", 229716 },	-- Stellin Verasa
					coord = { 71.0, 39.6, SIREN_ISLE },
					isWeekly = true,
					groups = {
						objective(1, {	-- 0/12 Interesting Notes added to the Research Journal
							provider = { "i", 227405 },	-- Research Journal
						}),
						objective(2, {	-- 0/1 Interesting Notes
							providers = {
								{ "i", 227406 },	-- Interesting Notes
								{ "o", 457181 },	-- Interesting Notes
							},
						}),
					},
				}),
				q(84432, {	-- Longship Landing
					sourceQuests = { 84725 },	-- The Circlet Calls
					provider = { "n", 228096 },	-- Dawn
					coords = {
						{ 69.1, 43.0, SIREN_ISLE },
						{ 71.4, 44.1, SIREN_ISLE },
					},
					isWeekly = true,
				}),
				q(84222, {	-- Secure the Perimeter
					sourceQuests = { 84725 },	-- The Circlet Calls
					provider = { "n", 227796 },	-- Sky-Captain Elaena Lancekat
					coord = { 69.4, 42.8, SIREN_ISLE },
					isWeekly = true,
				}),
				q(84680, {	-- Rock 'n Stone Revival
					sourceQuests = { 84725 },	-- The Circlet Calls
					provider = { "n", 228096 },	-- Dawn
					coords = {
						{ 69.1, 43.0, SIREN_ISLE },
						{ 71.4, 44.1, SIREN_ISLE },
					},
					isWeekly = true,
					groups = {
						objective(1, {	-- 0/8 Restless Stones and Pebbles animated
							provider = { "i", 228988 },	-- Rock Reviver
						}),
						objective(2, {	-- 0/8 Bloodbrine Horror slain
							provider = { "n", 229973 },	-- Bloodbrine Horror
							coord = { 50.4, 76.6, SIREN_ISLE },
						}),
						objective(3, {	-- 0/1 Brined Monstrosity slain
							provider = { "n", 230263 },	-- Brined Monstrosity
							coord = { 39.0, 73.4, SIREN_ISLE },
						}),
					},
				}),
			}),
			n(RARES, sharedData({
				isDaily = true,
			},{
				n(227545, {	-- Ikir the Flotsurge
					coord = { 32.8, 73.7, SIREN_ISLE },
					questID = 84792,
				}),
				n(230137, {	-- Asbjorn the Bloodsoaked
					coord = { 63.9, 87.3, SIREN_ISLE },
					questID = 84805,
					groups = {
						i(234972),	-- Bloodwake Missive [book]
					},
				}),
			})),
			n(TREASURES, {
				o(493375, {	-- Rune-Sealed Coffer
					coord = { 67.8, 73.5, SIREN_ISLE },
					questID = 86171,
					isWeekly = true,
				}),
				o(493373, {	-- Unsolved Amethyst Runelock
					coord = { 67.8, 73.5, SIREN_ISLE },
					questID = 85714,
					isWeekly = true,
				}),
			}),
			n(WORLD_QUESTS, {
				sourceQuests = {
					TWW_ACCOUNT_CAMPAIGN_QUEST,
					84725,	-- The Circlet Calls
				},
				groups = bubbleDownFiltered({ isWorldQuest = true, },FILTERFUNC_questID,{
					q(84852, {	-- Legacy of the Vrykul
						groups = {
							i(228648),	-- Roaring War-Queen's Citrine
						},
					}),
				}),
			}),
			n(ZONE_DROPS, {
				i(233494, {	-- Muddy Snapdragon Treat (CI!)
					description = "You must have the Prismatic Snapdragon Mount before this can drop.\n\nCan be looted from Vrykul.",
					-- n: 232324 / n: 232323
				}),
			}),
		},
	}),
});
