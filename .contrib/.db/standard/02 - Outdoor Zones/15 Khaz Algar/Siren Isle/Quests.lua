---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local YOU_NEED_TO_GIVE_MARMADUKE_THE_WELL_LOVED_DESCRIPTION = createLocalizationString({
	readable = "You need to give Marmaduke the well loved squeky toy before to trigger this quest",
	constant = "YOU_NEED_TO_GIVE_MARMADUKE_THE_WELL_LOVED_DESCRIPTION",
	export = true,
	text = {
		en = "You need to give Marmaduke the well loved squeky toy before to trigger this quest",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要先将深受喜爱的吱吱玩具交给马玛杜克，才能触发此任务。",
		-- TODO: tw = "",
	},
});

maproot(KHAZ_ALGAR, SIREN_ISLE, {
	n(QUESTS, {
		n(BONUS_OBJECTIVES, {
			q(84836, {	-- Shuddering Hollow
				coord = { 45.5, 41.6, SIREN_ISLE },
				repeatable = true,
				groups = {
					objective(1, {	-- 0/1 Stalagnarok slain
						provider = { "n", 229992 },	-- Stalagnarok
						coord = { 39.6, 56.2, SIREN_ISLE },
					}),
				},
			}),
			q(85763, {	-- Shuddering Hollow
				coord = { 45.5, 41.6, SIREN_ISLE },
				repeatable = true,
				groups = {
					objective(1, {	-- 0/1 Stalagnarok slain
						provider = { "n", 229992 },	-- Stalagnarok
						coord = { 39.6, 56.2, SIREN_ISLE },
					}),
				},
			}),
			q(85764, {	-- Shuddering Hollow
				coord = { 45.5, 41.6, SIREN_ISLE },
				repeatable = true,
				groups = {
					objective(1, {	-- 0/1 Stalagnarok slain
						provider = { "n", 229992 },	-- Stalagnarok
						coord = { 39.6, 56.2, SIREN_ISLE },
					}),
				},
				-- TODO: I'm not sure which one of them is 'first'
			}),
			q(85765, {	-- Shuddering Hollow
				coord = { 45.5, 41.6, SIREN_ISLE },
				repeatable = true,
				groups = {
					objective(1, {	-- 0/1 Stalagnarok slain
						provider = { "n", 229992 },	-- Stalagnarok
						coord = { 39.6, 56.2, SIREN_ISLE },
					}),
				},
			}),
			q(84787, {	-- The Drain
				coord = { 57.9, 69.3, SIREN_ISLE },
				repeatable = true,
				groups = {
					objective(1, {	-- 0/1 Gravesludge slain
						provider = { "n", 228201 },	-- Gravesludge
						coord = { 58.4, 68.6, SIREN_ISLE },
					}),
				},
			}),
			q(85755, {	-- The Drain
				coord = { 56.5, 66.3, SIREN_ISLE },
				repeatable = true,
				groups = {
					objective(1, {	-- 0/1 Gravesludge slain
						provider = { "n", 228201 },	-- Gravesludge
						coord = { 58.4, 68.6, SIREN_ISLE },
					}),
				},
				-- TODO: available one every time after 85753 version is completed
			}),
			q(85753, {	-- The Drain
				coord = { 56.5, 66.3, SIREN_ISLE },
				repeatable = true,
				groups = {
					objective(1, {	-- 0/1 Gravesludge slain
						provider = { "n", 228201 },	-- Gravesludge
						coord = { 58.4, 68.6, SIREN_ISLE },
					}),
				},
				-- TODO: seems like this is first per week version
			}),
			q(85754, {	-- The Drain
				coord = { 57.9, 69.3, SIREN_ISLE },
				repeatable = true,
				groups = {
					objective(1, {	-- 0/1 Gravesludge slain
						provider = { "n", 228201 },	-- Gravesludge
						coord = { 58.4, 68.6, SIREN_ISLE },
					}),
				},
			}),
			q(84835, {	-- The Drowned Lair
				coord = { 27.4, 62.5, SIREN_ISLE },
				repeatable = true,
				groups = {
					objective(1, {	-- 0/1 Nerathor slain
						provider = { "n", 229982 },	-- Nerathor <The Storm Drowned>
						coord = { 26.8, 65.4, SIREN_ISLE },
					}),
				},
			}),
			q(85761, {	-- The Drowned Lair
				coord = { 27.4, 62.5, SIREN_ISLE },
				repeatable = true,
				groups = {
					objective(1, {	-- 0/1 Nerathor slain
						provider = { "n", 229982 },	-- Nerathor <The Storm Drowned>
						coord = { 26.8, 65.4, SIREN_ISLE },
					}),
				},
			}),
			q(85760, {	-- The Drowned Lair
				coord = { 27.3, 65.5, SIREN_ISLE },
				repeatable = true,
				groups = {
					objective(1, {	-- 0/1 Nerathor slain
						provider = { "n", 229982 },	-- Nerathor <The Storm Drowned>
						coord = { 26.8, 65.4, SIREN_ISLE },
					}),
				},
				-- TODO: seems like this is first per week version
			}),
			q(85762, {	-- The Drowned Lair
				coord = { 27.3, 65.5, SIREN_ISLE },
				repeatable = true,
				groups = {
					objective(1, {	-- 0/1 Nerathor slain
						provider = { "n", 229982 },	-- Nerathor <The Storm Drowned>
						coord = { 26.8, 65.4, SIREN_ISLE },
					}),
				},
				-- TODO: available one every time after 85760 version is completed
			}),
			-- Citrines
			i(228639),	-- Fathomdweller's Runed Citrine
			i(228646),	-- Legendary Skipper's Citrine
			i(228644),	-- Mariner's Hallowed Citrine
			i(228643),	-- Old Salt's Bardic Citrine
			i(228648),	-- Roaring War-Queen's Citrine
			i(228647),	-- Seabed Leviathan's Citrine
			i(228642),	-- Storm Sewer's Citrine
			i(228638),	-- Stormbringer's Runed Citrine
			i(228635),	-- Squall Sailor's Citrine
			i(228634),	-- Thunderlord's Crackling Citrine
			i(228636),	-- Undersea Overseer's Citrine
			i(232372, {	-- Crate of Bygone Riches
				i(233827),	-- Bilge Rat Meat Tenderizer (COSMETIC!)
				i(233814),	-- Bilge Rat Swabbie's Brush (COSMETIC!)
				i(233815),	-- Bilge Rat Swabbie's Mop (COSMETIC!)
				i(233825),	-- Goblin Screwdriver (COSMETIC!)
				i(233915),	-- Plated Sea Boots (COSMETIC!)
				i(233820),	-- Seawashed Zuldazar Mallet (COSMETIC!)
				i(233914),	-- Tarnished Vrykul Cleaver (COSMETIC!)
				i(233821),	-- Zandalari Tongs (COSMETIC!)
			}),
		}),
		q(84719, {	-- The Expedition Awaits
			-- sourceQuests = { ??? },	-- TODO: unknown
			provider = { "n", 232132 },	-- Dawn
			coord = { 41.8, 26.1, DORNOGAL },
		}),
		q(84720, {	-- To the Siren Isle!
			sourceQuests = { 84719 },	-- The Expedition Awaits
			provider = { "n", 230235 },	-- Skaggit
			coord = { 73.3, 6.2, DORNOGAL },
			groups = {
				objective(1, {	-- 0/1 Talk to Skaggit to depart from Dornogal
					provider = { "n", 230235 },	-- Skaggit
					coord = { 73.2, 6.0, DORNOGAL },
				}),
				objective(2, {	-- 0/1 Skaggit Jumps
					provider = { "n", 230238 },	-- Skaggit
					coord = { 69.4, 48.2, SIREN_ISLE },
				}),
			},
		}),
		q(84940, {	-- Friendly Competition
			sourceQuests = { 84720 },	-- To the Siren Isle!
			provider = { "n", 230238 },	-- Skaggit
			coord = { 69.3, 48.1, SIREN_ISLE },
		}),
		q(84721, {	-- To Scan a Crystal
			sourceQuests = { 84940 },	-- Friendly Competition
			provider = { "n", 230242 },	-- Bargus
			coord = { 67.5, 41.9, SIREN_ISLE },
			qi = 230770,	-- Sturdy Toolbox (PQI!)
			groups = {
				objective(4, {	-- 0/1 Earthen Prototype
					providers = {
						{ "i", 230771 },	-- Earthen Prototype
						{ "o", 475284 },	-- Earthen Prototype
					},
					coord = { 67.9, 40.8, SIREN_ISLE },
				}),
				objective(5, {	-- 0/1 Ornate Arathi Box
					provider = { "i", 230851 },	-- Ornate Arathi Box
				}),
				objective(6, {	-- 0/1 Overcharged Battery
					providers = {
						{ "i", 230773 },	-- Overcharged Battery
						{ "o", 475286 },	-- Overcharged Battery
					},
					coord = { 71.2, 46.0, SIREN_ISLE },
				}),
			},
		}),
		q(84722, {	-- Facet-nating Signals
			sourceQuests = { 84721 },	-- To Scan a Crystal
			provider = { "n", 230242 },	-- Bargus
			coord = { 67.4, 41.9, SIREN_ISLE },
			groups = {
				objective(1, {	-- 0/1 Meet up with Bargus
					provider = { "o", 469720 },	-- Earthen Pylon
					coord = { 49.0, 44.7, SIREN_ISLE },
				}),
				objective(2, {	-- 0/1 First Earthen Pylon Activated
					provider = { "o", 469721 },	-- Earthen Pylon
					coord = { 45.7, 41.9, SIREN_ISLE },
				}),
				objective(3, {	-- 0/1 Second Earthen Pylon Activated
					provider = { "o", 469722 },	-- Earthen Pylon
					coord = { 45.1, 43.6, SIREN_ISLE },
				}),
			},
		}),
		q(84727, {	-- The Second Signal
			sourceQuests = { 84722 },	-- Facet-nating Signals
			provider = { "n", 231140 },	-- Bargus
			coord = { 48.1, 44.0, SIREN_ISLE },
		}),
		q(84941, {	-- Cave Barging
			sourceQuests = { 84727 },	-- The Second Signal
			provider = { "n", 233501 },	-- Bargus
			coord = { 43.5, 28.5, SIREN_ISLE },
		}),
		q(84723, {	-- Buried Secrets
			sourceQuests = { 84941 },	-- Cave Barging
			provider = { "n", 230271 },	-- Bargus
			coord = { 48.8, 18.4, SIREN_ISLE },
			maps = { 2375 },	-- The Forgotten Vault (TODO: possibly gonna make it into separate map or just sub-map?)
			groups = {
				objective(2, {	-- 0/1 Crystalsworn Memory slain
					provider = { "n", 231438 },	-- Crystalsworn Memory
					coord = { 59.8, 21.2, 2375 },	-- The Forgotten Vault
				}),
			},
		}),
		q(84724, {	-- The Radiant Vault
			sourceQuests = { 84723 },	-- Buried Secrets
			provider = { "n", 231143 },	-- Bargus
			coord = { 40.1, 70.7, 2375 },	-- The Forgotten Vault
			groups = {
				objective(2, {	-- 0/1 Skeletal Remains inspected
					provider = { "n", 230320 },	-- Skeletal Remains
					coord = { 37.6, 77.2, 2375 },	-- The Forgotten Vault
				}),
				objective(3, {	-- 0/1 Rune-Carved Ring
					providers = {
						{ "i", 229001 },	-- Rune-Carved Ring
						{ "o", 466602 },	-- Dusty Metal Band
					},
				}),
				objective(4, {	-- 0/1 Vault Guardian defeated
					provider = { "n", 230313 },	-- Vault Guardian
					coord = { 43.8, 73.2, 2375 },	-- The Forgotten Vault
				}),
				objective(5, {	-- 0/1 Cracked Citrine
					provider = { "i", 229002 },	-- Cracked Citrine
					coord = { 43.8, 73.2, 2375 },	-- The Forgotten Vault
					cr = 230313,	-- Vault Guardian
				}),
				i(228411),	-- Cyrce's Circlet
			},
		}),
		q(84728, {	-- Reforged Anew
			sourceQuests = { 84724 },	-- The Radiant Vault
			provider = { "n", 228074 },	-- Angorla
			coord = { 71.0, 44.1, SIREN_ISLE },
			groups = {
				i(228640),	-- Windsinger's Runed Citrine
			},
		}),
		q(84725, {	-- The Circlet Calls
			sourceQuests = { 84728 },	-- Reforged Anew
			provider = { "n", 228074 },	-- Angorla
			coord = { 71.0, 44.1, SIREN_ISLE },
			-- TODO: This quest unlocks WQs / daily stuff / bonus objectives but it is not account wide in 57361 build
		}),
		q(84726, {	-- Uncovered Mysteries
			sourceQuests = { 84725 },	-- The Circlet Calls
			provider = { "n", 228074 },	-- Angorla
			coord = { 71.0, 44.1, SIREN_ISLE },
			groups = {
				objective(2, {	-- 0/1 Singing Fragments
					providers = {
						{ "i", 232860 },	-- Singing Fragments
						{ "o", 499620 },	-- Runed Storm Cache
					},
					coord = { 68.3, 73.6, SIREN_ISLE },
				}),
				objective(4, {	-- 0/1 Singing Fragments
					providers = {
						{ "i", 232861 },	-- Singing Fragments
						{ "o", 499862 },	-- Runed Storm Cache
					},
					coord = { 32.4, 69.3, SIREN_ISLE },
				}),
				objective(6, {	-- 0/1 Singing Fragments
					providers = {
						{ "i", 232862 },	-- Singing Fragments
						{ "o", 499863 },	-- Runed Storm Cache
					},
					coord = { 39.3, 20.1, SIREN_ISLE },
				}),
				-- spell(472051),	-- Runecaster's Eye
				--
				i(229365),	-- Raw Singing Citrine
			},
		}),
		q(84730, {	-- An Armored Charge
			sourceQuests = { 84726 },	-- Uncovered Mysteries
			provider = { "n", 230242 },	-- Bargus
			coord = { 67.5, 42.0, SIREN_ISLE },
			races = { DARKIRON, DWARF, EARTHEN_ALLIANCE, EARTHEN_HORDE },
			-- TODO: I am not sure with this source quest because I used the alt skip
			groups = {
				objective(1, {	-- 0/50 Storm-Flecked Debris
					provider = { "i", 234455 },	-- Storm-Flecked Debris
				}),
				sensemble(1215408),	-- Ensemble: Stonebound Earthen Regalia
			},
		}),
		q(86496, {	-- An Ordered Design
			sourceQuests = { 84730 },	-- An Armored Charge
			provider = { "n", 230242 },	-- Bargus
			coord = { 67.5, 42.0, SIREN_ISLE },
			races = { DARKIRON, DWARF, EARTHEN_ALLIANCE, EARTHEN_HORDE },
			groups = {
				objective(1, {	-- 0/50 Crystal-Splintered Rubble
					provider = { "i", 234456 },	-- Crystal-Splintered Rubble
				}),
				sensemble(1215407),	-- Ensemble: Awakened Earthen Regalia
			},
		}),
		q(85876, {	-- Reading the Runes
			sourceQuests = { 84726 },	-- Uncovered Mysteries
			provider = { "n", 230242 },	-- Bargus
			coord = { 67.5, 42.0, SIREN_ISLE },
			-- TODO: I'm still not sure what exactly trigger it. It could be first filled bar for special assignment?
			groups = {
				objective(2, {	-- 0/1 Fury of Thrayir examined
					provider = { "o", 499315 },	-- Fury of Thrayir
					coord = { 32.7, 29.5, 2375 },	-- The Forgotten Vault
				}),
				objective(3, {	-- 0/1 Keys of Thrayir examined
					provider = { "o", 499318 },	-- Keys of Thrayir
					coord = { 73.4, 63.8, 2375 },	-- The Forgotten Vault
				}),
				objective(4, {	-- 0/1 Cyrce and the Galeorn examined
					provider = { "o", 499319 },	-- Cyrce and the Galeorn
					coord = { 33.5, 83.4, 2375 },	-- The Forgotten Vault
				}),
			},
		}),
		q(85653, {	-- Dipping a Toe
			sourceQuests = { 84726 },	-- Uncovered Mysteries
			provider = { "n", 231536 },	-- Apprentice Tanmar
			coord = { 72.3, 42.9, SIREN_ISLE },
			groups = {
				objective(1, {	-- 0/1 Singing Fragments
					providers = {
						{ "i", 232860 },	-- Singing Fragments
						{ "o", 500688 },	-- Seafarer's Cache
					},
					coord = { 73.6, 52.4, SIREN_ISLE },
				}),
				objective(2, {	-- 0/1 Singing Fragments
					providers = {
						{ "i", 232861 },	-- Singing Fragments
						{ "o", 500690 },	-- Seafarer's Cache
					},
					coord = { 46.2, 87.8, SIREN_ISLE },
				}),
				objective(3, {	-- 0/1 Singing Fragments
					providers = {
						{ "i", 232862 },	-- Singing Fragments
						{ "o", 500689 },	-- Seafarer's Cache
					},
					coord = { 33.4, 20.4, SIREN_ISLE },
				}),
				-- spell(470197),	-- Blessing of the Seadweller
				--
				i(229365),	-- Raw Singing Citrine
			},
		}),
		q(85654, {	-- Juicing Up and Storming Out
			sourceQuests = { 85653 },	-- Dipping a Toe
			provider = { "n", 231997 },	-- Didi the Wrench
			coord = { 71.3, 45.9, SIREN_ISLE },
			groups = {
				objective(2, {	-- 0/1 Talk to Suzie Boltwrench to enter Storm Mode
					provider = { "n", 227815 },	-- Suzie Boltwrench <Mechanical Specialist>
					coord = { 69.2, 49.0, SIREN_ISLE },
				}),
				-- spell(470167),	-- Superjuiced
				--
				i(229365),	-- Raw Singing Citrine
			},
		}),
		q(85655, {	-- Unleashing Her Power
			sourceQuests = { 85654 },	-- Juicing Up and Storming Out
			provider = { "n", 228074 },	-- Angorla
			coord = { 71.2, 44.0, SIREN_ISLE },
			groups = {
				-- spell(470168),	-- Cyrce's Zephyr
				--
				i(229365),	-- Raw Singing Citrine
			},
		}),
		q(85656, {	-- The Singing Bandit Catcher
			sourceQuests = { 85655 },	-- Unleashing Her Power
			provider = { "n", 231536 },	-- Apprentice Tanmar
			coord = { 72.1, 42.9, SIREN_ISLE },
			groups = {
				objective(1, {	-- 0/1 Singing Fragments
					providers = {
						{ "i", 232860 },	-- Singing Fragments
						{ "o", 499620 },	-- Runed Storm Cache
						{ "o", 500688 },	-- Seafarer's Cache
					},
					coords = {
						{ 68.3, 73.4, SIREN_ISLE },
						{ 73.4, 52.3, SIREN_ISLE },
					},
					crs = {
						233562,	-- Cursed Sailor
						234607,	-- Cursed Sailor
						234898,	-- Cursed Sailor
					},
				}),
				objective(2, {	-- 0/1 Singing Fragments
					providers = {
						{ "i", 232862 },	-- Singing Fragments
						{ "o", 499863 },	-- Runed Storm Cache
						{ "o", 500690 },	-- Seafarer's Cache
					},
					coords = {
						{ 39.4, 20.1, SIREN_ISLE },
						{ 46.1, 87.4, SIREN_ISLE },
					},
					cr = 234618,	-- Cursed Sailor
				}),
				objective(3, {	-- 0/1 Singing Fragments
					providers = {
						{ "i", 232861 },	-- Singing Fragments
						{ "o", 499862 },	-- Runed Storm Cache
						{ "o", 500689 },	-- Seafarer's Cache
					},
					coords = {
						{ 32.4, 69.4, SIREN_ISLE },
						{ 33.0, 20.2, SIREN_ISLE },
					},
					cr = 234617,	-- Cursed Sailor
				}),
				-- spell(470169),	-- Thieves of the Siren
				--
				i(229365),	-- Raw Singing Citrine
			},
		}),
		q(85657, {	-- Cyrce Would Be So Proud
			sourceQuests = { 85656 },	-- The Singing Bandit Catcher
			provider = { "n", 231997 },	-- Didi the Wrench
			coord = { 71.2, 45.8, SIREN_ISLE },
			groups = {
				objective(1, {	-- 0/1 Survive a ride in the Skypiercer
					provider = { "n", 234501 },	-- The Skypiercer
					coord = { 72.0, 44.8, SIREN_ISLE },
				}),
				-- spell(470170),	-- Wings of the Siren
				i(235041),	-- Cyrce's Circlet (TOY!)
			},
		}),
		--
		q(84252, {	-- Peak Precision
			sourceQuests = { 84725 },	-- The Circlet Calls
			provider = { "n", 232255 },	-- Benny Springjet
			coord = { 42.3, 49.1, SIREN_ISLE },
			-- TODO: it look like SHOULD BE same as all weekly quests but it is not marked as such in-game
			groups = {
				objective(1, {	-- 0/6 Survey Machines activated
					provider = { "o", 475252 },	-- Survey Device
					coord = { 42.5, 51.6, SIREN_ISLE },
				}),
				objective(2, {	-- 0/6 Survey Machines activated
					provider = { "o", 475290 },	-- Survey Device
					coord = { 32.4, 53.7, SIREN_ISLE },
				}),
				objective(3, {	-- 0/6 Survey Machines activated
					provider = { "o", 475292 },	-- Survey Device
					coord = { 40.1, 79.0, SIREN_ISLE },
				}),
				objective(5, {	-- 0/1 Go-Pack activated
					provider = { "i", 230795 },	-- Experimental Go-Pack
				}),
			},
		}),
		-- Teaching to use donation system
		q(85059, {	-- A Piece of the Action
			sourceQuests = { 84725 },	-- The Circlet Calls
			provider = { "n", 227817 },	-- Jack the Hammer
			coord = { 69.3, 43.7, SIREN_ISLE },
		}),
		q(86156, {	-- Getting Involved
			sourceQuests = { 85059 },	-- A Piece of the Action
			provider = { "n", 227817 },	-- Jack the Hammer
			coord = { 69.3, 43.7, SIREN_ISLE },
			groups = {
				objective(2, {	-- 0/1 Complete an event triggered by the Siren Isle Command Map
					providers = {
						{ "n", 228201 },	-- Gravesludge
						{ "n", 229982 },	-- Nerathor <The Storm Drowned>
						{ "n", 229992 },	-- Stalagnarok
						{ "n", 248461 },	-- The Many-Broken
					},
					coords = {
						{ 58.4, 68.6, SIREN_ISLE },
						{ 26.8, 65.4, SIREN_ISLE },
						{ 39.6, 56.2, SIREN_ISLE },
					},
				}),
			},
		}),
		-- Random open world object with quest?
		q(84547, {	-- Redemption Guaranteed
			-- sourceQuests = { 85059 },	-- A Piece of the Action (TODO: ???)
			qs = 228665,	-- Empty Kaja'Cola (QS!)
			coord = { 69.3, 43.7, SIREN_ISLE },
		}),
		q(85716, {	-- Rune-Seared Spear
			-- sourceQuests = { 85059 },	-- A Piece of the Action (TODO: ???)
			qs = 232439,	-- Rune-Seared Spear (QS!)
			coord = { 57.9, 78.5, SIREN_ISLE },
		}),
		q(85570, {	-- The Tattered Journal
			-- sourceQuests = { ??? },	-- ???
			provider = { "o", 494923 },	-- Tattered Journal
			coord = { 37.1, 77.2, 2375 },	-- The Forgotten Vault
			qi = 232643,	-- Mysterious Tattered Journal (PQI!)
		}),
		q(85571, {	-- Scattered To The Winds
			sourceQuests = { 85570 },	-- The Tattered Journal
			provider = { "n", 229716 },	-- Stellin Verasa
			coord = { 71.0, 39.6, SIREN_ISLE },
			groups = {
				objective(1, {	-- 0/1 Faded Journal Page
					providers = {
						{ "i", 235543 },	-- Faded Journal Page
						{ "o", 506640 },	-- Faded Journal Page
					},
					coord = { 39.3, 54.0, SIREN_ISLE },
				}),
				objective(2, {	-- 0/1 Soggy Journal Page
					providers = {
						{ "i", 235544 },	-- Soggy Journal Page
						{ "o", 507867 },	-- Soggy Journal Page
					},
					coord = { 51.4, 75.4, SIREN_ISLE },
				}),
				objective(3, {	-- 0/1 Torn Journal Page
					providers = {
						{ "i", 235546 },	-- Torn Journal Page
						{ "o", 507869 },	-- Torn Journal Page
					},
					coord = { 46.0, 47.5, SIREN_ISLE },
				}),
				objective(4, {	-- 0/1 Weathered Journal Page
					providers = {
						{ "i", 235547 },	-- Weathered Journal Page
						{ "o", 507870 },	-- Weathered Journal Page
					},
					coord = { 70.8, 59.5, SIREN_ISLE },
				}),
				objective(5, {	-- 0/1 Stained Journal Page
					providers = {
						{ "i", 235545 },	-- Stained Journal Page
						{ "o", 507868 },	-- Stained Journal Page
					},
					coords = {
						{ 55.9, 14.4, SIREN_ISLE },
						{ 56.1, 13.3, SIREN_ISLE },
					},
				}),
				-- o(499443, {	-- Faded Journal Page
				-- 	i(232651),	-- Faded Journal Page (QI!)
				-- 	changed for some reason?
				-- }),
			},
		}),
		q(85572, {	-- A Group Effort
			sourceQuests = { 85571 },	-- Scattered To The Winds
			provider = { "n", 229716 },	-- Stellin Verasa
			coord = { 71.0, 39.6, SIREN_ISLE },
		}),
		q(85573, {	-- Laid To Rest At Last
			sourceQuests = { 85572 },	-- A Group Effort
			provider = { "n", 229716 },	-- Stellin Verasa
			coord = { 71.0, 39.6, SIREN_ISLE },
			groups = {
				objective(1, {	-- 0/1 Tattered Kul Tiran Journal
					provider = { "o", 499466 },	-- Tattered Kul Tiran Journal
					coord = { 38.9, 54.8, SIREN_ISLE },
				}),
				i(232694),	-- Transcribed Kul Tiran Journal
			},
		}),
		-- Snapdragon
		q(86482, {	-- A Lifeline
			sourceQuests = { 84726  },	-- Uncovered Mysteries
			provider = { "n", 235216 },	-- Starving Snapdragon Runt
			coord = { 70.9, 48.6, SIREN_ISLE },
			groups = {
				objective(2, {	-- 0/1 Kaja'Cola-Braised Meat
					provider = { "i", 234426 },	-- Kaja'Cola-Braised Meat
				}),
			},
		}),
		q(86483, {	-- Snap To It
			sourceQuests = { 86482 },	-- A Lifeline
			provider = { "n", 235237 },	-- Growing Snapdragon Runt
			coord = { 70.9, 48.6, SIREN_ISLE },
			groups = {
				objective(1, {	-- 0/5 Meaty Ration
					provider = { "i", 234443 },	-- Meaty Ration
				}),
			},
		}),
		q(86484, {	-- Temper Like A Tempest
			sourceQuests = { 86483 },	-- Snap To It
			provider = { "n", 235243 },	-- Maturing Prismatic Snapdragon
			coord = { 70.9, 48.6, SIREN_ISLE },
			groups = {
				objective(1, {	-- 0/5 Storminfused Mystery Meat
					provider = { "i", 234592 },	-- Storminfused Mystery Meat
					crs = {
						227569,	-- Storm-Touched Clawfiend
						227571,	-- Shadowtide Horror
						227625,	-- Seafury Spiker
						227626,	-- Storm-Touched Dreadshell
						229532,	-- Infused Stormfeather
						230827,	-- Stormtouched Pridetalon
						230830,	-- Storm-Infused Skittersong
						231280,	-- Shadowtide Watcher
						231353,	-- Tempest Talon
						231986,	-- Deepwater Matriarch
						232080,	-- Deepwater Eggtender
						235338,	-- Shadowtide Horror
					},
				}),
			},
		}),
		q(86485, {	-- A Loyal Friend
			sourceQuests = { 86484 },	-- Temper Like A Tempest
			provider = { "n", 235250 },	-- Mature Prismatic Snapdragon
			coord = { 70.9, 48.6, SIREN_ISLE },
			-- dialogs do nothing and didn't trigger additional hqts on ptr
			groups = {
				i(233489),	-- Prismatic Snapdragon (MOUNT!)
				i(233493),	-- Teal Snapdragon Treat
			},
		}),
		q(86486, {	-- Hungry, Hungry Snapdragon
			sourceQuests = { 86482 },	-- A Lifeline
			qgs = {
				235237,	-- Growing Snapdragon Runt
				235250,	-- Mature Prismatic Snapdragon
				235243,	-- Maturing Prismatic Snapdragon
			},
			coord = { 70.9, 48.6, SIREN_ISLE },
			isDaily = true,
			-- available after 24hrs (not on next day!) of turn in previous quest
			-- require 2 time per growing phase to do it
			groups = {
				objective(1, {	-- 0/8 Mystery Meat Snack
					provider = { "i", 235368 },	-- Mystery Meat Snack
				}),
			},
		}),
		-- Marmaduke (move to special?)
		q(86261, {	-- Homeward Bound to Safer Shores
			description = YOU_NEED_TO_GIVE_MARMADUKE_THE_WELL_LOVED_DESCRIPTION,
			sourceQuests = { 86240 },	-- HQT: give toy to Marmaduke
			provider = { "n", 234357 },	-- Marmaduke
			coord = { 68.3, 44.9, SIREN_ISLE },
			groups = {
				objective(1, {	-- 0/1 Pet Marmaduke
					provider = { "n", 234357 },	-- Marmaduke
					coord = { 68.2, 44.8, SIREN_ISLE },
				}),
				objective(2, {	-- 0/1 Well Loved Squeaky Toy
					providers = {
						{ "i", 233027 },	-- Well Loved Squeaky Toy
						{ "o", 500697 },	-- Well Loved Squeaky Toy
					},
					coord = { 39.3, 54.0, SIREN_ISLE },
				}),
				i(233056),	-- Marmaduke (PET!)
			},
		}),
		--- Stay awhile and listen ---
		hqt(85103, {	-- Stay awhile and listen: Apprentice Tanmar
			name = "Stay awhile and listen: Apprentice Tanmar",
			sourceQuest = 84940,	-- Friendly Competition (TODO: could be a bit early?)
			provider = { "n", 231536 },	-- Apprentice Tanmar
			coord = { 72.2, 42.9, SIREN_ISLE },
		}),
		hqt(85156, {	-- Stay awhile and listen: Angorla
			name = "Stay awhile and listen: Angorla",
			sourceQuest = 84726,	-- Uncovered Mysteries
			provider = { "n", 228074 },	-- Angorla
			coord = { 71.0, 44.1, SIREN_ISLE },
		}),
		hqt(85157, {	-- Stay awhile and listen: Didi the Wrench
			name = "Stay awhile and listen: Didi the Wrench",
			provider = { "n", 231997 },	-- Didi the Wrench
			coord = { 71.2, 45.9, SIREN_ISLE },
		}),--
		hqt(86240, {	-- Give Marmaduke the well loved squeky toy
			name = "Give Marmaduke the Well Loved Squeaky Toy",
			cost = { { "i", 233027, 1 } },	-- Well Loved Squeaky Toy
			provider = { "n", 234172 },	-- Marmaduke
			coords = {
				{ 42.5, 47.4, SIREN_ISLE },
				-- not sure if multiple spawns?
				{ 55.6, 47.0, SIREN_ISLE },	-- confirmed Runaway
			},
		}),
	}),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.TWW, {
	m(KHAZ_ALGAR, {
		m(SIREN_ISLE, {
			timeline = { ADDED_11_0_7 },
			groups = {
				n(QUESTS, {
					-- A Choir of Citrines achievement tracking quests
					-- q(85674),	-- Storm Sewer's Citrine
					-- q(85673),	-- Old Salt's Bardic Citrine
					-- q(85672),	-- Mariner's Hallowed Citrine
					-- q(85707),	-- Legendary Skipper's Citrine
					-- q(85708),	-- Seabed Leviathan's Citrine
					-- q(85709),	-- Roaring War-Queen's Citrine
					-- q(85676),	-- Stormbringer's Runed Citrine
					-- q(85677),	-- Fathomdweller's Runed Citrine
					-- q(85675),	-- Windsinger's Runed Citrine
					-- q(85669),	-- Thunderlord's Crackling Citrine
					-- q(85670),	-- Undersea Overseer's Citrine
					-- q(85671),	-- Squall Sailor's Citrine
					--
					q(85070),	-- when Special Assignment npc unlocked for storm phase (pop talking head)
					-- Snapdragon timer after quest
					q(86566),	-- [DNT] Snapdragon Progress Update (spellID 1214684)
					--
					-- It went live:
					-- it seems like questID fire per item drop for slot now
					--
					q(84839, name(HEADERS.Global, "INVTYPE_HEAD")),	-- leather / plate Head slot
					q(84840, name(HEADERS.Global, "INVTYPE_SHOULDER")),	-- leather / mail / plate Shoulder slot
					q(84841, name(HEADERS.Global, "INVTYPE_LEGS")),	-- leather / mail / plate Legs slot
					q(84842, name(HEADERS.Global, "INVTYPE_CHEST")),	-- leather / mail Chest slot
					q(84843, name(HEADERS.Global, "INVTYPE_FEET")),	-- leather / mail Waist slot
					q(84844, name(HEADERS.Global, "INVTYPE_HAND")),	-- leather / mail Waist slot
					q(84845, name(HEADERS.Global, "INVTYPE_WAIST")),	-- leather / mail Waist slot
					q(84846, name(HEADERS.Global, "INVTYPE_WRIST")),	-- leather / mail Wrist slot
					q(84847, name(HEADERS.Global, "INVTYPE_CLOAK")),	-- Back slot
					q(84871, name(HEADERS.Global, "INVTYPE_WEAPONMAINHAND")),	-- MH weapon for current spec (2h?)
					q(84872, name(HEADERS.Global, "INVTYPE_WEAPONOFFHAND")),	-- OH weapon (1h) or off-spec weapon
					q(84873, name(HEADERS.Global, "INVTYPE_HOLDABLE")),	-- OH weapon (Caster)
					q(84874, name(HEADERS.Global, "INVTYPE_NECK")),	-- Neck slot
					q(84875, name(HEADERS.Global, "INVTYPE_FINGER")),	-- Ring slot
					q(85956, name(HEADERS.Global, "INVTYPE_TRINKET")),	-- Trinket (agi/str) slot
					q(85957, name(HEADERS.Global, "INVTYPE_TRINKET")),	-- Trinket (agi/int/str) slot
				}),
			},
		}),
	}),
}));
