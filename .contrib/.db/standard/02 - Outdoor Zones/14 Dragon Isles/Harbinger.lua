---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(DRAGON_ISLES, {
	header(HEADERS.Quest, 79009, {	-- The Harbinger
		timeline = { ADDED_10_2_7 },
		groups = {
			q(79009, {	-- The Harbinger
				-- Auto accepted when logging in
				groups = {
					objective(1, {	-- 0/1 Approach the Chamber of the Guardian
						provider = { "i", 223988 },	-- Dalaran Hearthstone
					}),
					i(223988),	-- Dalaran Hearthstone (QI!)
				},
			}),
			q(81654, {	-- The Harbinger
				aqd = {
					coord = { 84.8, 25.2, STORMWIND_CITY },
				},
				hqd = {
					coord = { 41.4, 75.6, ORGRIMMAR },
				},
				provider = { "n", 221491 },	-- Khadgar's Summons
				groups = {
					objective(1, {	-- 0/1 Approach the Chamber of the Guardian
						provider = { "i", 223988 },	-- Dalaran Hearthstone
					}),
					i(223988),	-- Dalaran Hearthstone (QI!)
				},
			}),
			q(79010, {	-- Door to the Ren'dorei
				sourceQuests = {
					79009,	-- The Harbinger
					81654,	-- The Harbinger
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 215013 },	-- Alleria Windrunner
				coord = { 31.4, 41.8, AEGWYNNS_GALLERY },
				groups = {
					objective(2, {	-- 0/1 Use the Void Rift to enter Telogrus Rift
						provider = { "o", 415412 },	-- Use the Void Rift to enter Telogrus Rift
					}),
				},
			}),
			q(79011, {	-- Riftwalker Reports
				sourceQuests = { 79010 },	-- Door to the Ren'dorei
				provider = { "n", 214702 },	-- Magister Umbric
				coord = { 27.2, 27.8, TELOGRUS_RIFT },
			}),
			q(79012, {	-- Cracks in the Void
				sourceQuests = { 79010 },	-- Door to the Ren'dorei
				provider = { "n", 214702 },	-- Magister Umbric
				coord = { 27.2, 27.8, TELOGRUS_RIFT },
				groups = {
					objective(1, {	-- 0/5 Unstable Void Rift closed
						provider = { "n", 215171 },	-- Unstable Void Rift
					}),
				},
			}),
			q(79013, {	-- Galakrond's Unrest
				sourceQuests = {
					79011,	-- Riftwalker Reports
					79012,	-- Cracks in the Void
				},
				provider = { "n", 214698 },	-- Alleria Windrunner
				coord = { 40.7, 60.7, TELOGRUS_RIFT },
				groups = {
					objective(1, {	-- 0/1 Take Rift from Telogrus Rift to Northrend
						provider = { "o", 415214 },	-- Take Rift from Telogrus Rift to Northrend
					}),
				},
			}),
			q(79014, {	-- Walk a Mile in Her Shadows
				sourceQuests = { 79013 },	-- Galakrond's Unrest
				provider = { "n", 214634 },	-- Alleria Windrunner
				coord = { 56.6, 39.0, DRAGONBLIGHT },
				groups = {
					objective(1, {	-- 0/1 Inspect the void presence
						provider = { "n", 215484 },	-- Riftwalker Tracks
					}),
				},
			}),
			q(79015, {	-- Dark Descension
				sourceQuests = { 79014 },	-- Walk a Mile in Her Shadows
				provider = { "n", 214759 },	-- Alleria Windrunner
				coord = { 41.5, 22.7, THE_STORM_PEAKS },
				groups = {
					objective(1, {	-- 0/1 Riftwalker Nilara confronted
						provider = { "n", 214644 },	-- Riftwalker Nilara
					}),
				},
			}),
			q(79016, {	-- Legacy of the Void
				sourceQuests = { 79015 },	-- Dark Descension
				provider = { "n", 221539 },	-- Alleria Windrunner
				coord = { 44.0, 21.0, THE_STORM_PEAKS },
				groups = {
					objective(1, {	-- 0/1 Use the void portal to Eredath
						provider = { "o", 415364 },	-- Use the void portal to Eredath
					}),
				},
			}),
			q(79017, {	-- The Path Taken
				sourceQuests = { 79016 },	-- Legacy of the Void
				provider = { "n", 214645 },	-- Alleria Windrunner
				coord = { 22.5, 53.4, EREDATH },
			}),
			q(79018, {	-- And Be One Traveler, Long I Stood
				sourceQuests = { 79017 },	-- The Path Taken
				provider = { "n", 215597 },	-- Alleria Windrunner
				coord = { 22.5, 53.4, EREDATH },
				groups = {
					objective(2, {	-- 0/1 Follow Turalyon to Telogrus
						provider = { "o", 415360 },	-- Follow Turalyon to Telogrus
						coord = { 24.2, 42.9, EREDATH },
					}),
				},
			}),
			q(79019, {	-- Defend Telogrus Rift
				sourceQuests = { 79018 },	-- And Be One Traveler, Long I Stood
				provider = { "n", 214660 },	-- Alleria Windrunner
				coord = { 28.6, 23.8, TELOGRUS_RIFT },
				groups = {
					objective(1, {	-- 0/100% Defend Telogrus Rift
						providers = {
							{ "n", 216259 },	-- Unstable Void Rift
							{ "n", 214659 },	-- Trapped Void Elf
							{ "n", 216261 },	-- Cosmic Ooze
							{ "n", 216262 },	-- Shadowguard Phaseblade
							{ "n", 216263 },	-- Shadowguard Adept
							{ "n", 221073 },	-- Shadowguard Adept
							{ "n", 216260 },	-- Darklost Brute
							{ "n", 214869 },	-- Modgud <Memory of a Wielder>
							{ "n", 214870 },	-- Zan'do <Memory of a Wielder>
							{ "n", 214871 },	-- Natalie Seline <Memory of a Wielder>
						},
					}),
				},
			}),
			q(79020, {	-- Null and Void
				sourceQuests = { 79019 },	-- Defend Telogrus Rift
				provider = { "n", 216264 },	-- Alleria Windrunner
				coord = { 43.6, 63.8, TELOGRUS_RIFT },
				groups = {
					objective(1, {	-- 0/1 Rift to Equinox Reach
						provider = { "o", 415220 },	-- Rift to Equinox Reach
					}),
					objective(2, {	-- 0/1 Defeat Corrupted Memory of Turalyon
						provider = { "n", 214616 },	-- Corrupted Memory of Turalyon
					}),
					i(213269),	-- Bow of the Ranger Captain
					i(217711),	-- Voidtouched Flail
					i(217712),	-- Voidtouched Apparatus
					i(217713),	-- Voidtouched Shield
					i(217714),	-- Voidtouched Scimitar
				},
			}),
			q(79021, {	-- Radiant Warnings
				sourceQuests = { 79020 },	-- Null and Void
				provider = { "n", 214657 },	-- Locus-Walker
				coord = { 50.2, 75.2, TELOGRUS_RIFT },
				groups = {
					i(213561),	-- Winding Slitherdrake: Void Scales (MM!)
					ach(40382),	-- Hunt the Harbinger
				},
			}),
		},
	}),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.DF, {
	m(DRAGON_ISLES, {
		header(HEADERS.Quest, 79009, {	-- The Harbinger
			timeline = { ADDED_10_2_7 },
			groups = {
				q(80199),	-- Bow of the Ranger Captain
				q(80450),	-- Arsenal: Voidtouched Weaponry
				q(80198),	-- Triggered with completion of Quest 79016
				hqt(80019),	-- Stay awhile and listen - Magister Umbric (n: 217360)
				hqt(80021),	-- Stay awhile and listen - Archmage Khadgar (n: 214972), autoplay first time after turn in questID 79021 (Radiant Warnings)
				hqt(80020, {	-- Stay awhile and listen: Locus-Walker
					name = "Stay awhile and listen: Locus-Walker",
					sourceQuests = { 79010 },	-- Door to the Ren'dorei
					provider = { "n", 126773 },	-- Locus-Walker
					coord = { 29.7, 27.1, TELOGRUS_RIFT },
				}),
			},
		}),
	}),
}));
