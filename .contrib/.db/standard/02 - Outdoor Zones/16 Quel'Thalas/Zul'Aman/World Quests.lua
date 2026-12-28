---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.ZULAMAN, {
	n(WORLD_QUESTS, {
	--	sourceQuests = {
	--	},
		groups = bubbleDownFiltered({
			isWorldQuest = true,
		},FILTERFUNC_questID,{
			q(91811, {	-- A Scorched Mirror
				coord = { 52.0, 19.8, MAP.MIDNIGHT.ZULAMAN },
				groups = {
					objective(2, {	-- 0/1 Manifestation of Yourself slain
						provider = { "n", 256292 },	-- Manifestation of Yourself
						coord = { 55.0, 18.2, MAP.MIDNIGHT.ZULAMAN },
					}),
				},
			}),
			q(91806, {	-- Big Game Hunting
				coord = { 29.3, 37.7, MAP.MIDNIGHT.ZULAMAN },
				groups = {
					objective(1, {	-- 0/12 Stolen Game Meat
						providers = {
							{ "i", 258324 },	-- Stolen Game Meat
							{ "o", 612282 },	-- Stolen Meat
						},
						coords = {
							{ 26.0, 37.6, MAP.MIDNIGHT.ZULAMAN },
							{ 27.4, 36.0, MAP.MIDNIGHT.ZULAMAN },
							{ 27.4, 37.4, MAP.MIDNIGHT.ZULAMAN },
							{ 27.4, 39.4, MAP.MIDNIGHT.ZULAMAN },
							{ 27.5, 35.9, MAP.MIDNIGHT.ZULAMAN },
							{ 27.6, 34.8, MAP.MIDNIGHT.ZULAMAN },
							{ 28.1, 37.0, MAP.MIDNIGHT.ZULAMAN },
							{ 28.6, 38.2, MAP.MIDNIGHT.ZULAMAN },
							{ 28.1, 39.0, MAP.MIDNIGHT.ZULAMAN },
							{ 28.4, 34.2, MAP.MIDNIGHT.ZULAMAN },
							{ 28.5, 38.5, MAP.MIDNIGHT.ZULAMAN },
						},
					}),
				},
			}),
			q(91810, {	-- Blistereel Boar Buffet
				coord = { 45.3, 28.5, MAP.MIDNIGHT.ZULAMAN },
				groups = {
					objective(4, {	-- 0/1 Bag of Skewers
						provider = { "i", 260890 },	-- Bag of Skewers
					}),
				},
			}),
			q(91805, {	-- Boughs in the Burrows
				coord = { 42.2, 47.8, MAP.MIDNIGHT.ZULAMAN },
				groups = {
					objective(1, {	-- 0/20 Heartwisp Frond
						providers = {
							{ "i", 252370 },	-- Heartwisp Frond
							{ "o", 574830 },	-- Heartwisp Shrub
						},
						coords = {
							{ 37.8, 49.6, MAP.MIDNIGHT.ZULAMAN },
							{ 38.3, 48.9, MAP.MIDNIGHT.ZULAMAN },
							{ 38.8, 49.1, MAP.MIDNIGHT.ZULAMAN },
							{ 38.9, 44.6, MAP.MIDNIGHT.ZULAMAN },
							{ 39.1, 50.1, MAP.MIDNIGHT.ZULAMAN },
							{ 39.2, 50.5, MAP.MIDNIGHT.ZULAMAN },
							{ 39.4, 45.6, MAP.MIDNIGHT.ZULAMAN },
							{ 39.6, 45.6, MAP.MIDNIGHT.ZULAMAN },
							{ 39.8, 44.4, MAP.MIDNIGHT.ZULAMAN },
							{ 40.2, 48.4, MAP.MIDNIGHT.ZULAMAN },
							{ 40.3, 45.2, MAP.MIDNIGHT.ZULAMAN },
							{ 40.4, 49.0, MAP.MIDNIGHT.ZULAMAN },
							{ 40.7, 47.0, MAP.MIDNIGHT.ZULAMAN },
							{ 40.7, 47.8, MAP.MIDNIGHT.ZULAMAN },
							{ 41.1, 48.9, MAP.MIDNIGHT.ZULAMAN },
							{ 41.3, 49.5, MAP.MIDNIGHT.ZULAMAN },
							{ 41.5, 48.5, MAP.MIDNIGHT.ZULAMAN },
							{ 41.6, 47.5, MAP.MIDNIGHT.ZULAMAN },
							{ 41.6, 49.5, MAP.MIDNIGHT.ZULAMAN },
						},
					}),
				},
			}),
			q(91804, {	-- Fish for the Fire
				coord = { 49.4, 51.4, MAP.MIDNIGHT.ZULAMAN },
				groups = {
					objective(2, {	-- 0/15 Lumpy Fish Guts
						provider = { "i", 257241 },	-- Lumpy Fish Guts
					}),
				},
			}),
			q(91798, {	-- Fish of the Day
				coord = { 40.2, 77.1, MAP.MIDNIGHT.ZULAMAN },
				groups = {
					objective(1, {	-- 0/10 Slippery Snapper
						provider = { "i", 252003 },	-- Slippery Snapper
						crs = {
							251705,	-- Hungry Hatchling
							252221,	-- King Crab
							252222,	-- Carnivorous Crab
							252224,	-- Snacking Warrior
							252225,	-- Snacking Gatherer
						},
					}),
					objective(2, {	-- 0/10 Slippery Snapper slain
						provider = { "n", 251636 },	-- Slippery Snapper
						coord = { 40.2, 80.0, MAP.MIDNIGHT.ZULAMAN },
					}),
				},
			}),
			q(91800, {	-- Heirlooming Danger
				coord = { 25.8, 65.2, MAP.MIDNIGHT.ZULAMAN },
				groups = {
					objective(1, {	-- 0/12 Ransacked Heirloom
						providers = {
							{ "i", 258321 },	-- Ransacked Heirloom
							{ "o", 612932 },	-- Ransacked Heirloom
							{ "o", 612930 },	-- Ransacked Heirloom
						},
						coords = {
							{ 23.3, 60.4, MAP.MIDNIGHT.ZULAMAN },
							{ 23.5, 61.3, MAP.MIDNIGHT.ZULAMAN },
							{ 23.9, 62.4, MAP.MIDNIGHT.ZULAMAN },
							{ 23.9, 62.7, MAP.MIDNIGHT.ZULAMAN },
							{ 24.2, 64.0, MAP.MIDNIGHT.ZULAMAN },
							{ 24.7, 61.7, MAP.MIDNIGHT.ZULAMAN },
							{ 25.2, 61.5, MAP.MIDNIGHT.ZULAMAN },
							{ 24.7, 62.5, MAP.MIDNIGHT.ZULAMAN },
							{ 25.0, 63.2, MAP.MIDNIGHT.ZULAMAN },
							{ 25.0, 64.5, MAP.MIDNIGHT.ZULAMAN },
							{ 25.8, 63.7, MAP.MIDNIGHT.ZULAMAN },
							{ 25.1, 64.6, MAP.MIDNIGHT.ZULAMAN },
							{ 26.2, 62.4, MAP.MIDNIGHT.ZULAMAN },
							{ 26.3, 62.8, MAP.MIDNIGHT.ZULAMAN },
						},
					}),
				},
			}),
			q(91803, {	-- Marsh Menace
				coord = { 48.3, 63.5, MAP.MIDNIGHT.ZULAMAN },
				groups = {
					objective(1, {	-- 0/8 Stolen Supplies
						providers = {
							{ "i", 249498 },	-- Stolen Supplies
							{ "o", 574750 },	-- Stolen Supplies
						},
						coords = {
							{ 48.6, 64.9, MAP.MIDNIGHT.ZULAMAN },
							{ 48.7, 66.1, MAP.MIDNIGHT.ZULAMAN },
							{ 49.5, 66.2, MAP.MIDNIGHT.ZULAMAN },
							{ 49.8, 63.4, MAP.MIDNIGHT.ZULAMAN },
							{ 50.5, 64.5, MAP.MIDNIGHT.ZULAMAN },
							{ 51.4, 63.9, MAP.MIDNIGHT.ZULAMAN },
							{ 51.4, 65.7, MAP.MIDNIGHT.ZULAMAN },
							{ 51.9, 64.7, MAP.MIDNIGHT.ZULAMAN },
							{ 52.0, 65.5, MAP.MIDNIGHT.ZULAMAN },
							{ 52.7, 63.4, MAP.MIDNIGHT.ZULAMAN },
							{ 53.1, 64.8, MAP.MIDNIGHT.ZULAMAN },
							{ 53.9, 66.3, MAP.MIDNIGHT.ZULAMAN },
						},
					}),
				},
			}),
			q(91808, {	-- Resource Recovery
				coord = { 30.0, 30.0, MAP.MIDNIGHT.ZULAMAN },
				qi = 238962,	-- Lightwood Splinters (PQI!)
				groups = {
					objective(1, {	-- 0/10 Stolen Equipment
						providers = {
							{ "i", 238964 },	-- Stolen Equipment
							{ "o", 525374 },	-- Stolen Equipment
						},
						coords = {
							{ 28.9, 29.7, MAP.MIDNIGHT.ZULAMAN },
							{ 29.2, 30.5, MAP.MIDNIGHT.ZULAMAN },
							{ 29.3, 28.3, MAP.MIDNIGHT.ZULAMAN },
							{ 29.3, 29.0, MAP.MIDNIGHT.ZULAMAN },
							{ 29.5, 29.6, MAP.MIDNIGHT.ZULAMAN },
							{ 29.9, 31.0, MAP.MIDNIGHT.ZULAMAN },
							{ 30.3, 28.4, MAP.MIDNIGHT.ZULAMAN },
							{ 30.4, 27.3, MAP.MIDNIGHT.ZULAMAN },
							{ 30.5, 27.3, MAP.MIDNIGHT.ZULAMAN },
							{ 30.5, 29.8, MAP.MIDNIGHT.ZULAMAN },
							{ 30.6, 30.8, MAP.MIDNIGHT.ZULAMAN },
							{ 30.7, 27.6, MAP.MIDNIGHT.ZULAMAN },
							{ 30.7, 29.1, MAP.MIDNIGHT.ZULAMAN },
							{ 31.7, 29.8, MAP.MIDNIGHT.ZULAMAN },
						},
					}),
				},
			}),
			q(91796, {	-- Special Assignment: Ours Once More!
				coord = { 73.6, 35.6, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
				groups = {
					objective(2, {	-- 0/50 Slay Echoes
						providers = {
							{ "n", 254534 },	-- Raiding Warrior
							{ "n", 254734 },	-- Raiding Caster
							{ "n", 255881 },	-- Raiding Warrior
							{ "n", 255883 },	-- Raiding Caster
							{ "n", 254731 },	-- Raiding Rogue
							{ "n", 255882 },	-- Raiding Rogue
						},
					}),
					objective(4, {	-- 0/1 Raid Leader slain
						provider = { "n", 254902 },	-- Raid Leader
						coord = { 63.8, 47.2, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
					}),
				},
			}),
			q(91390, {	-- Special Assignment: What Remains of a Temple Broken
				-- Complete three dailies
				-- coord = { X, Y, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
			}),
			q(91399, {	-- Ashes of the Void
				sourceQuest = 91390,	-- Special Assignment: What Remains of a Temple Broken
				qg = 246878,	-- Nan'kejo
				coord = { 22.6, 73.2, MAP.MIDNIGHT.ZULAMAN },
				isDaily = true,
				groups = {
					objective(1, {	-- 0/50 Void Ashes
						provider = { "i", 246439 },	-- Void Ashes
						crs = {
							246614,	-- Flickering Shadow
							246615,	-- Encroaching Darkness
							246616,	-- Twilight's Shade
						},
					}),
				},
			}),
			q(91400, {	-- Blades of the Fallen
				sourceQuest = 91390,	-- Special Assignment: What Remains of a Temple Broken
				qg = 246879,	-- Akovu
				coord = { 22.5, 79.7, MAP.MIDNIGHT.ZULAMAN },
				isDaily = true,
			}),
			q(91401, {	-- Dead by Dusk
				sourceQuest = 91390,	-- Special Assignment: What Remains of a Temple Broken
				qg = 246880,	-- Kul'kul
				coord = { 28.4, 76.8, MAP.MIDNIGHT.ZULAMAN },
				isDaily = true,
				groups = {
					objective(1, {	-- 0/20 Cultist Femur
						provider = { "i", 246440 },	-- Cultist Femur
						crs = {
							246619,	-- Twilight Warrior
							246620,	-- Twilight Occultist
						},
					}),
				},
			}),
			q(91398, {	-- Tomes of Terror
				sourceQuest = 91390,	-- Special Assignment: What Remains of a Temple Broken
				qg = 246877,	-- Tenak
				coord = { 27.3, 72.6, MAP.MIDNIGHT.ZULAMAN },
				isDaily = true,
				qi = 246437,	-- Ogre Tome of Fighting Techniques (QI!)
				groups = {
					objective(1, {	-- 0/4 Ogre Tome of Dark Magic
						provider = { "i", 246436 },	-- Ogre Tome of Dark Magic
						coord = { 23.9, 71.4, MAP.MIDNIGHT.ZULAMAN },
						cr = 246617,	-- Ogre Voidweaver
					}),
				},
			}),
			q(91402, {	-- Ultra Deadly Ultradon
				sourceQuest = 91390,	-- Special Assignment: What Remains of a Temple Broken
				qg = 246881,	-- Jan'teko
				coord = { 25.5, 74.6, MAP.MIDNIGHT.ZULAMAN },
				isDaily = true,
				groups = {
					objective(1, {	-- 0/1 Eminent Ultradon slain
						provider = { "n", 246916 },	-- Eminent Ultradon
						coord = { 24.8, 77.2, MAP.MIDNIGHT.ZULAMAN },
					}),
				},
			}),
			q(91801, {	-- Twilight's Bane
				coord = { 38.7, 73.1, MAP.MIDNIGHT.ZULAMAN },
				groups = {
					objective(3, {	-- 0/1 Interactable 01
						provider = { "o", 574751 },	-- Ritual Component
						coord = { 37.3, 72.3, MAP.MIDNIGHT.ZULAMAN },
					}),
					objective(4, {	-- 0/1 Interactable 02
						provider = { "o", 574757 },	-- Ritual Component
						coord = { 37.7, 70.0, MAP.MIDNIGHT.ZULAMAN },
					}),
					objective(5, {	-- 0/1 Interactable 03
						provider = { "o", 574758 },	-- Ritual Component
						coord = { 35.7, 71.9, MAP.MIDNIGHT.ZULAMAN },
					}),
				},
			}),
		}),
	}),
});
root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.MID, {
	m(MAP.MIDNIGHT.QUELTHALAS, {
		m(MAP.MIDNIGHT.ZULAMAN, {
			n(QUESTS, {
				hqt(94866),	-- Special Assignment: Ours Once More! was unlocked
				hqt(94865),	-- Special Assignment: What Remains of a Temple Broken was unlocked
			}),
		}),
	}),
}));
