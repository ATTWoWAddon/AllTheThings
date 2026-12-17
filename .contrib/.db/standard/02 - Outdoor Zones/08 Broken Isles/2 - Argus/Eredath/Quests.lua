---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(BROKEN_ISLES, ARGUS, EREDATH, {
	n(QUESTS, {
		q(47220, {	-- A Beacon in the Dark
			sourceQuests = { 47219 },	-- A Vessel Made Ready
			provider = { "n", 121230 },	-- Alleria Windrunner
			coord = { 28.3, 47.0, EREDATH },
			groups = {
				objective(1, {	-- 0/1 Return to the Vindicaar
					provider = { "i", 152602 },	-- Remnant of Nhal'athoth
				}),
			},
		}),
		q(47856, {	-- Across the Universe
			sourceQuests = { 47855 },
			provider = { "n", 120533 },	-- Prophet Velen
			coord = { 48.8, 19.5, EREDATH },
			groups = {
				objective(1, {	-- 0/1 Talk to Velen
					provider = { "n", 120533 },	-- Prophet Velen
					coord = { 39.8, 24.6, THE_VINDICAAR_KROKUUN_UPPER },
				}),
				objective(2, {	-- 0/1 Talgath defeated
					provider = { "n", 125233 },	-- Talgath <Kil'jaeden's Second>
					coord = { 50.2, 18.0, EREDATH },
				}),
			},
		}),
		q(47691, {	-- A Non-Prophet Organization
			sourceQuests = { 48344 },	-- We Have a Problem
			provider = { "n", 124312 },	-- High Exarch Turalyon
			coord = { 62.7, 39.4, EREDATH },
			groups = {
				objective(3, {	-- 0/1 Find Velen
					provider = { "n", 120533 },	-- Prophet Velen
					coord = { 39.8, 24.6, THE_VINDICAAR_KROKUUN_UPPER },
				}),
			},
		}),
		q(47100, {	-- Arkhaan's Pain
			sourceQuests = {
				47101,	-- Arkhaan's Prayers
				40761,	-- Whispers from Oronaar
			},
			provider = { "n", 121518 },	-- Arkhaan
			coord = { 43.5, 67.5, EREDATH },
			groups = {
				objective(1, {	-- 0/12 Broken slain
					providers = {
						{ "n", 119749 },	-- Voidscarred Krokul
						{ "n", 123301 },	-- Shadow-Touched Krokul
						{ "n", 123302 },	-- Void-Addled Krokul
					},
					coords = {
						{ 41.0, 70.0, EREDATH },
						{ 42.4, 68.0, EREDATH },
						{ 39.6, 68.4, EREDATH },
					},
				}),
			},
		}),
		q(47184, {	-- Arkhaan's Peril
			sourceQuests = { 47183 },	-- Arkhaan's Plan
			provider = { "n", 121230 },	-- Alleria Windrunner
			coord = { 35.4, 59.6, EREDATH },
			groups = {
				objective(2, {	-- 0/1 Deal with Arkhaan
					provider = { "n", 121546 },	-- Arkhaan
					coord = { 35.6, 58.8, EREDATH },
				}),
			},
		}),
		q(47183, {	-- Arkhaan's Plan
			sourceQuests = {
				47100,	-- Arkhaan's Pain
				47180,	-- The Pulsing Madness
			},
			provider = { "n", 121518 },	-- Arkhaan
			coord = { 43.5, 67.5, EREDATH },
			groups = {
				objective(1, {	-- 0/1 Follow Arkhaan
					provider = { "n", 121518 },	-- Arkhaan
					coord = { 43.4, 67.6, EREDATH },
				}),
			},
		}),
		q(47101, {	-- Arkhaan's Prayers
			sourceQuests = { 47238 },	-- The Seat of the Triumvirate
			provider = { "o", 271103 },	-- Prayer Effigy
			coord = { 46.7, 68.8, EREDATH },
			groups = {
				objective(1, {	-- 0/5 Fragmented Prayers
					providers = {
						{ "i", 147763 },	-- Fragmented Prayers
						{ "o", 271100 },	-- Frantic Wall Scrawling
					},
					coord = { 48.2, 66.4, EREDATH },
					crs = {
						121250,	-- Shadow-Touched Krokul
						121251,	-- Void-Addled Krokul
						122838,	-- Shadowcaster Voruun
					},
				}),
			},
		}),
		q(47219, {	-- A Vessel Made Ready
			sourceQuests = {
				47217,	-- Sources of Darkness
				47218,	-- The Shadowguard Incursion
			},
			provider = { "n", 121597 },	-- Locus-Walker
			coord = { 32.0, 37.4, EREDATH },
			groups = {
				objective(1, {	-- 0/1 Enter the Void Tear
					provider = { "n", 128882 },	-- Void Tear
				}),
				objective(2, {	-- 0/1 Defeat Nhal'athoth
					provider = { "n", 121663 },	-- Nhal'athoth
					coord = { 26.8, 45.0, EREDATH },
				}),
				objective(3, {	-- 0/1 Heart of Nhal'athoth
					providers = {
						{ "i", 151088 },	-- Heart of Nhal'athoth
						{ "o", 273833 },	-- Heart of Nhal'athoth
					},
					coord = { 26.6, 45.0, EREDATH },
				}),
			},
		}),
		q(48654, {	-- Beneath Oronaar
			sourceQuests = { 48445 },	-- The Ruins of Oronaar
			provider = { "n", 121230 },	-- Alleria Windrunner
			coords = {
				{ 45.6, 24.5, THE_VINDICAAR_EREDATH_UPPER },
				{ 38.8, 25.5, THE_VINDICAAR_KROKUUN_UPPER },
			},
		}),
		q(47066, {	-- Consecrating Ground
			sourceQuests = {
				46818,	-- Defenseless and Afraid
				46834,	-- Khazaduum, First of His Name
			},
			provider = { "n", 120533 },	-- Prophet Velen
			coord = { 54.4, 77.7, EREDATH },
			groups = {
				objective(1, {	-- 0/1 Argunite Matrix restored
					provider = { "n", 120573 },	-- Argunite Matrix
				}),
			},
		}),
		q(47882, {	-- Conservation of Magic
			sourceQuests = { 47686 },	-- Not-So-Humble Beginnings
			provider = { "n", 123413 },	-- Archmage Y'mera
			coord = { 59.5, 50.5, EREDATH },
			qi = 151624,	-- Y'mera's Arcanocrystal (PQI!)
			groups = {
				objective(1, {	-- 0/8 Power Conduits stabilized
					provider = { "n", 123560 },	-- Erratic Power Conduit
					coord = { 59.6, 52.0, EREDATH },
				}),
			},
		}),
		q(46818, {	-- Defenseless and Afraid
			sourceQuests = { 46815 },	-- Eredath, Jewel of Argus
			provider = { "n", 120533 },	-- Prophet Velen
			coord = { 54.5, 78.0, EREDATH },
			groups = {
				objective(1, {	-- 0/3 Ancient Pylons activated
					provider = { "n", 120536 },	-- Ancient Pylon
				}),
				objective(2, {	-- 0/3 Stolen Pylon Core
					providers = {
						{ "i", 152408 },	-- Stolen Pylon Core
						{ "o", 268745 },	-- Ancient Pylon
					},
					coord = { 51.5, 73.5, EREDATH },
					crs = {
						119864,	-- Fanatical Echo
						119866,	-- Fanatical Echo
						120603,	-- Zealous Echo
						120604,	-- Zealous Echo
						120836,	-- Soultwisted Echo
					},
				}),
				i(153052),	-- Depleted Pylon Core
			},
		}),
		q(47853, {	-- Flanking Maneuvers
			sourceQuests = {
				47691,	-- A Non-Prophet Organization
				47995,	-- Overt Ops
				47854,	-- Wrath of the High Exarch
			},
			provider = { "n", 124312 },	-- High Exarch Turalyon
			coord = { 59.0, 20.2, EREDATH },
			groups = {
				objective(2, {	-- 0/3 Legion portals closed
					provider = { "n", 125128 },	-- Legion Portal
				}),
			},
		}),
		q(47685, {	-- Gatekeeper's Challenge: Cunning
			sourceQuests = { 47883 },	-- The Longest Vigil
			provider = { "n", 124070 },	-- Vigilant Quoram
			coord = { 59.8, 50.5, EREDATH },
			groups = {
				objective(1, {	-- 0/1 Inspect the Well-Preserved Tome
					provider = { "o", 273775 },	-- Well-Preserved Tome
					coord = { 62.5, 46.1, EREDATH },
				}),
				objective(2, {	-- 0/1 Fragment of Acuity
					providers = {
						{ "i", 151126 },	-- Fragment of Acuity
						{ "o", 276395 },	-- Cache of Acuity
						{ "o", 271668 },	-- Cache of Acuity
					},
					coords = {
						{ 60.9, 44.2, EREDATH },
						{ 61.9, 42.9, EREDATH },
						{ 63.7, 44.8, EREDATH },
					},
				}),
				objective(3, {	-- 0/1 Fragment of Wit
					providers = {
						{ "i", 151127 },	-- Fragment of Wit
						{ "o", 276396 },	-- Cache of Wit
						{ "o", 271669 },	-- Cache of Wit
					},
					coords = {
						{ 60.9, 44.2, EREDATH },
						{ 61.9, 42.9, EREDATH },
						{ 63.7, 44.8, EREDATH },
					},
				}),
				objective(4, {	-- 0/1 Fragment of Guile
					providers = {
						{ "i", 151128 },	-- Fragment of Guile
						{ "o", 276397 },	-- Cache of Guile
						{ "o", 271670 },	-- Cache of Guile
					},
					coords = {
						{ 60.9, 44.2, EREDATH },
						{ 61.9, 42.9, EREDATH },
						{ 63.7, 44.8, EREDATH },
					},
				}),
			},
		}),
		q(47687, {	-- Gatekeeper's Challenge: Mastery
			sourceQuests = { 47883 },	-- The Longest Vigil
			provider = { "n", 124070 },	-- Vigilant Quoram
			coord = { 59.8, 50.5, EREDATH },
			groups = {
				objective(1, {	-- 0/1 Grand Vizier Jarasum defeated
					provider = { "n", 123521 },	-- Grand Vizier Jarasum
					coord = { 63.6, 49.0, EREDATH },
				}),
				objective(2, {	-- 0/1 Arc-Consul Velara defeated
					provider = { "n", 123520 },	-- Arc-Consul Velara
					coord = { 63.8, 50.4, EREDATH },
				}),
				objective(3, {	-- 0/1 High Wakener Aargon defeated
					provider = { "n", 123522 },	-- High Wakener Aargon
					coord = { 63.6, 51.6, EREDATH },
				}),
			},
		}),
		q(47689, {	-- Gatekeeper's Challenge: Tenacity
			sourceQuests = { 47883 },	-- The Longest Vigil
			provider = { "n", 124070 },	-- Vigilant Quoram
			coord = { 59.8, 50.5, EREDATH },
		}),
		q(47688, {	-- Invasive Species
			sourceQuests = { 47686 },	-- Not-So-Humble Beginnings
			provider = { "n", 123413 },	-- Archmage Y'mera
			coord = { 59.5, 50.5, EREDATH },
			groups = {
				objective(1, {	-- 0/30 Partially Digested Arcana
					provider = { "i", 151366 },	-- Partially Digested Arcana
					coord = { 66.2, 52.4, EREDATH },
					cr = 123508,	-- Manafeeder Panthara
				}),
			},
		}),
		q(46834, {	-- Khazaduum, First of His Name
			sourceQuests = { 46815 },	-- Eredath, Jewel of Argus
			provider = { "n", 120533 },	-- Prophet Velen
			coord = { 54.5, 78.0, EREDATH },
			groups = {
				objective(1, {	-- 0/1 Argunite Keystone
					provider = { "i", 152407 },	-- Argunite Keystone
					coord = { 52.8, 68.2, EREDATH },
					cr = 120764,	-- Echo of Khazaduum
				}),
			},
		}),
		q(48668, {	-- Lightforged Beacon: City Center
			qg = 127083,	-- Artificer Andaara
			coord = { 46.9, 55.5, EREDATH },
		}),
		q(48635, {	-- More Void Inoculation
			sourceQuest = 48911,	-- Void Inoculation
			provider = { "n", 127037 },	-- Nabiru
			coord = { 44.0, 60.9, EREDATH },
			repeatable = true,
			groups = {
				i(152096, {	-- Void-Purged Krokul
					follower(1057, {	-- Void-Purged Krokul (Temporary Troop)
						collectible = false,
						u = UNLEARNABLE,
					}),
					follower(1058, {	-- Void-Purged Krokul (Temporary Troop)
						collectible = false,
						u = UNLEARNABLE,
					}),
				}),
			},
		}),
		q(47686, {	-- Not-So-Humble Beginnings
			sourceQuests = { 46941 },	-- The Path Forward
			provider = { "n", 120533 },	-- Prophet Velen
			coord = { 52.8, 76.0, EREDATH },
		}),
		q(47995, {	-- Overt Ops
			sourceQuests = { 48344 },	-- We Have a Problem
			provider = { "n", 123668 },	-- Captain Fareeya
			coord = { 62.7, 39.4, EREDATH },
			groups = {
				objective(1, {	-- 0/1 Orders given to Baraat
					provider = { "n", 123670 },	-- Baraat the Longshot
					coord = { 54.8, 35.2, EREDATH },
				}),
				objective(2, {	-- 0/1 Orders given to Sorvos
					provider = { "n", 123669 },	-- Grand Vindicator Sorvos
					coord = { 53.6, 26.4, EREDATH },
				}),
				objective(3, {	-- 0/1 Orders given to Telaamon
					provider = { "n", 123671 },	-- Blademaster Telaamon
					coord = { 52.6, 71.8, THE_VINDICAAR_KROKUUN_UPPER },
				}),
			},
		}),
		q(48446, {	-- Relics of the Ancient Eredar
			sourceQuests = { 48445 },	-- The Ruins of Oronaar
			provider = { "n", 121230 },	-- Alleria Windrunner
			coords = {
				{ 45.6, 24.5, THE_VINDICAAR_EREDATH_UPPER },
				{ 38.8, 25.5, THE_VINDICAAR_KROKUUN_UPPER },
			},
		}),
		q(47416, {	-- Shadow of the Triumvirate
			sourceQuests = { 47856 },	-- Across the Universe
			provider = { "n", 120533 },	-- Prophet Velen
			coord = { 50.0, 18.1, EREDATH },
		}),
		q(48447, {	-- Shadowguard Dispersion
			sourceQuests = {
				48446,	-- Relics of the Ancient Eredar
				48654,	-- Beneath Oronaar
			},
			provider = { "n", 121230 },	-- Alleria Windrunner
			coords = {
				{ 39.6, 26.1, THE_VINDICAAR_KROKUUN_UPPER },
				{ 45.8, 24.9, THE_VINDICAAR_EREDATH_UPPER },
			},
		}),
		q(47217, {	-- Sources of Darkness
			sourceQuests = { 47203 },	-- Throwing Shade
			provider = { "n", 121230 },	-- Alleria Windrunner
			coord = { 31.9, 37.4, EREDATH },
			groups = {
				objective(1, {	-- 0/5 Void Harvesters deactivated
					provider = { "n", 121676 },	-- Void Harvester
				}),
			},
		}),
		q(48345, {	-- Talgath's Forces
			sourceQuests = {
				47691,	-- A Non-Prophet Organization
				47995,	-- Overt Ops
				47854,	-- Wrath of the High Exarch
			},
			provider = { "n", 120533 },	-- Prophet Velen
			coord = { 59.0, 20.2, EREDATH },
			groups = {
				objective(1, {	-- 0/12 Talgath's forces slain
					providers = {
						{ "n", 125158 },	-- Talgathi Portal Keeper
						{ "n", 125167 },	-- Talgathi Hound
						{ "n", 125183 },	-- Talgathi Watcher
						{ "n", 125159 },	-- Talgathi Executioner
						{ "n", 125168 },	-- Talgathi Huntmaster
						{ "n", 125190 },	-- Talgathi Incinerator
					},
				}),
			},
		}),
		q(47690, {	-- The Defiler's Legacy
			sourceQuests = {
				47685,	-- Gatekeeper's Challenge: Cunning
				47687,	-- Gatekeeper's Challenge: Mastery
				47689,	-- Gatekeeper's Challenge: Tenacity
			},
			provider = { "n", 124070 },	-- Vigilant Quoram
			coord = { 59.8, 50.5, EREDATH },
			groups = {
				objective(1, {	-- 0/1 Archimonde defeated
					provider = { "n", 124677 },	-- Archimonde <Master of the Augari>
					coord = { 68.6, 33.2, EREDATH },
				}),
				objective(2, {	-- 0/1 Sigil of Awakening
					providers = {
						{ "i", 151476 },	-- Sigil of Awakening
						{ "o", 271979 },	-- Sigil of Awakening
					},
					coord = { 68.2, 33.5, EREDATH },
				}),
			},
		}),
		q(47883, {	-- The Longest Vigil
			sourceQuests = {
				47882,	-- Conservation of Magic
				47688,	-- Invasive Species
			},
			provider = { "n", 123413 },
			coord = { 59.5, 50.5, EREDATH },
		}),
		q(46941, {	-- The Path Forward
			sourceQuests = { 47066 },	-- Consecrating Ground
			provider = { "n", 120533 },	-- Prophet Velen
			coord = { 52.8, 76.0, EREDATH },
		}),
		q(47180, {	-- The Pulsing Madness
			sourceQuests = {
				47101,	-- Arkhaan's Prayers
				40761,	-- Whispers from Oronaar
			},
			provider = { "n", 121230 },	-- Alleria Windrunner
			coord = { 43.5, 67.5, EREDATH },
			qi = 151563,	-- Hallowed Prayer Effigy (PQI!)
			groups = {
				objective(1, {	-- 0/5 Void Manifestations cleansed
					provider = { "n", 121539 },	-- Void Manifestation
					coord = { 42.4, 68.0, EREDATH },
				}),
			},
		}),
		q(48445, {	-- The Ruins of Oronaar
			sourceQuests = { 48443 },	-- Supplying Krokuun
			provider = { "n", 121230 },	-- Alleria Windrunner
			coords = {
				{ 45.5, 24.6, THE_VINDICAAR_EREDATH_UPPER },
				{ 38.8, 25.6, THE_VINDICAAR_KROKUUN_UPPER },
			},
		}),
		q(47218, {	-- The Shadowguard Incursion
			sourceQuests = { 47203 },	-- Throwing Shade
			provider = { "n", 121597 },	-- Locus-Walker
			coord = { 31.9, 37.4, EREDATH },
			groups = {
				objective(1, {	-- 0/15 Shadowguard ethereals slain
					providers = {
						{ "n", 121629 },	-- Enthralled Voidstalker
						{ "n", 121670 },	-- Shadowguard Adept
						{ "n", 121671 },	-- Shadowguard Siphoner
						{ "n", 121672 },	-- Shadowguard Phaseblade
					},
					coords = {
						{ 24.0, 35.8, EREDATH },
						{ 25.0, 40.8, EREDATH },
						{ 25.4, 38.8, EREDATH },
						{ 29.8, 37.0, EREDATH },
					},
				}),
			},
		}),
		q(48107, {	-- The Sigil of Awakening
			sourceQuests = { 47690 },	-- The Defiler's Legacy
			provider = { "n", 123413 },	-- Archmage Y'mera
			coord = { 63.3, 39.8, EREDATH },
		}),
		q(47203, {	-- Throwing Shade
			sourceQuests = { 47184 },	-- Arkhaan's Peril
			provider = { "n", 121230 },	-- Alleria Windrunner
			coord = { 35.4, 59.6, EREDATH },
			groups = {
				objective(3, {	-- 0/1 Dismantled Portal examined
					provider = { "n", 126414 },	-- Dismantled Portal
				}),
				objective(4, {	-- 0/1 Image of Saprish examined
					provider = { "n", 126411 },	-- Image of Saprish
				}),
				objective(5, {	-- 0/1 Voidforge examined
					provider = { "n", 126413 },	-- Voidforge
				}),
			},
		}),
		q(48911, {	-- Void Inoculation
			sourceQuests = {
				48654,	-- Beneath Oronaar
			},
			provider = { "n", 127037 },	-- Nabiru
			coord = { 44.0, 60.9, EREDATH },
			isWeekly = true,
			groups = {
				i(152096, {	-- Void-Purged Krokul
					follower(1057, {	-- Void-Purged Krokul (Temporary Troop)
						collectible = false,
						u = UNLEARNABLE,
					}),
					follower(1058, {	-- Void-Purged Krokul (Temporary Troop)
						collectible = false,
						u = UNLEARNABLE,
					}),
				}),
			},
		}),
		q(47855, {	-- What Might Have Been
			sourceQuests = {
				47853,	-- Flanking Maneuvers
				48345,	-- Talgath's Forces
			},
			provider = { "n", 120533 },	-- Prophet Velen
			coord = { 48.8, 19.5, EREDATH },
			groups = {
				objective(1, {	-- 0/1 Talk to Velen
					provider = { "n", 120533 },	-- Prophet Velen
					coord = { 39.8, 24.6, THE_VINDICAAR_KROKUUN_UPPER },
				}),
			},
		}),
		q(47854, {	-- Wrath of the High Exarch
			sourceQuests = { 48344 },	-- We Have a Problem
			provider = { "n", 124312 },	-- High Exarch Turalyon
			coord = { 62.7, 39.4, EREDATH },
		}),
	}),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.LEGION, {
	m(BROKEN_ISLES, {
		m(ARGUS, {
			timeline = { ADDED_7_3_0 },
			groups = {
				m(EREDATH, {
					n(QUESTS, {
						q(49204),	-- Arriving in Eredath
					}),
				}),
			},
		}),
	}),
}));
