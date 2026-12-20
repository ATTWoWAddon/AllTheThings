---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(DRAGON_ISLES, THE_WAKING_SHORES, {
	timeline = { ADDED_10_0_2_LAUNCH },
	groups = {
		n(WORLD_QUESTS, {
			sourceQuests = {
				71232,	-- Renown of the Dragon Isles
				DF_ACCOUNT_CAMPAIGN_QUEST,
			},
			groups = sharedData({
				isWorldQuest = true,
			}, {
				q(70150, {	-- 'Many Whelps, Handle It'
					coord = { 57.8, 68.0, THE_WAKING_SHORES },
					groups = {
						objective(2, {	-- 0/12 Agitated Weedling slain
							provider = { "n", 193994 },	-- Agitated Weedling
							coord = { 62.0, 72.0, THE_WAKING_SHORES },
						}),
						objective(3, {	-- 0/6 Intrusive Pupstinger slain
							provider = { "n", 194142 },	-- Intrusive Pupstinger
							coord = { 62.0, 71.8, THE_WAKING_SHORES },
						}),
						objective(4, {	-- 0/1 Relentless Gust slain
							provider = { "n", 194159 },	-- Relentless Gust
							coord = { 61.8, 71.0, THE_WAKING_SHORES },
						}),
					},
				}),
				petbattle(q(74841, {	-- Adinakon
					coord = { 51.90, 72.39, THE_WAKING_SHORES },
					timeline = { ADDED_10_0_7 },
				})),
				q(70636, {	-- Ancient Proto-Dragons
					coord = { 35.1, 81.6, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/3 Ancient protodragons slain
							providers = {
								{ "n", 196379 },	-- Khakad the Ancient
								{ "n", 196381 },	-- Mellg the Ancient
								{ "n", 196385 },	-- Grod the Ancient
								{ "n", 196380 },	-- Frizkon the Ancient
								{ "n", 196382 },	-- Thornmu the Ancient
								{ "n", 196386 },	-- Quilmo the Ancient
							},
						}),
					},
				}),
				q(66902, {	-- Bee-Gone
					coord = { 56.8, 68.0, THE_WAKING_SHORES },
				}),
				q(67010, {	-- Boiling Over
					coord = { 48.9, 45.9, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Zhurtan the Riverboiler slain
							provider = { "n", 188687 },	-- Zhurtan the Riverboiler
							coord = { 48.6, 46.0, THE_WAKING_SHORES },
						}),
						objective(2, {	-- 0/4 Elementals slain
							providers = {
								{ "n", 188696 },	-- Tormented Steam
								{ "n", 188697 },	-- Provoking Flame
							},
							coords = {
								{ 49.0, 45.8, THE_WAKING_SHORES },
								{ 48.6, 46.0, THE_WAKING_SHORES },
							},
						}),
					},
				}),
				q(66934, {	-- Break the Breaker
					coord = { 66.3, 26.2, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Gragza the Dragon-Breaker slain
							provider = { "n", 191507 },	-- Gragza the Dragon-Breaker
							coord = { 66.8, 25.6, THE_WAKING_SHORES },
						}),
						objective(2, {	-- 0/4 Qalashi Drakeflayer slain
							provider = { "n", 192341 },	-- Qalashi Drakeflayer
							coord = { 66.8, 25.4, THE_WAKING_SHORES },
						}),
					},
				}),
				q(70782, {	-- Canopy Banners
					coord = { 25.7, 78.9, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/10 Banners planted
							provider = { "n", 196363 },	-- [DND] Banner Target
						}),
					},
				}),
				q(67062, {	-- Cascading Conflict
					coord = { 48.0, 52.2, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/100% Primalist Forces slain
							providers = {
								{ "n", 192462 },	-- Summoned Downpour
								{ "n", 192457 },	-- Augmented Flood
								{ "n", 192463 },	-- Summoned Ripple
								{ "n", 192456 },	-- Primalist Springfeeder
							},
							coords = {
								{ 48.4, 53.4, THE_WAKING_SHORES },
								{ 48.4, 52.2, THE_WAKING_SHORES },
								{ 47.8, 55.2, THE_WAKING_SHORES },
								{ 48.2, 52.2, THE_WAKING_SHORES },
							},
						}),
					},
				}),
				q(70502, {	-- Clearing the Skies
					coord = { 56.6, 56.5, THE_WAKING_SHORES },
				}),
				q(67113, {	-- Excavation Emergency
					coord = { 66.2, 57.8, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/15 Earth Elementals slain
							providers = {
								{ "n", 187393 },	-- Displaced Earth
								{ "n", 189795 },	-- Unsettled Rubble
								{ "n", 190976 },	-- Earth Elementals
								{ "n", 193950 },	-- Expelled Rubble
							},
							coords = {
								{ 68.0, 55.8, THE_WAKING_SHORES },
								{ 66.8, 56.4, THE_WAKING_SHORES },
								{ 68.8, 60.6, THE_WAKING_SHORES },
							},
						}),
					},
				}),
				q(69916, {	-- Famous Frogs
					coord = { 38.1, 93.4, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/5 Hornswogs made famous
							provider = { "i", 197928 },	-- Captivating Cap
						}),
					},
				}),
				q(69938, {	-- Fishing Frenzy!
					coord = { 68.8, 71.4, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/8 Fresh Fish Steak
							provider = { "i", 198350 },	-- Fresh Fish Steak
							crs = {
								194342,	-- Spawning Thresher <Lunker>
								197883,	-- Baby Thresher <Lunker>
								200038,	-- Spawning Thresher <Lunker>
							},
						}),
					},
				}),
				q(72030, {	-- Fishing Frenzy!
					coord = { 33.6, 63.2, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/8 Cooked Caviar
							provider = { "i", 200854 },	-- Cooked Caviar
							coord = { 33.8, 64.4, THE_WAKING_SHORES },
							cr = 192930,	-- Lava Thresher <Lunker>
						}),
					},
				}),
				q(67014, {	-- Gorlocs No More-locs
					coord = { 80.0, 39.6, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/15 Gorlocs slain
							providers = {
								{ "n", 187263 },	-- Soggymaw Wavebringer
								{ "n", 187431 },	-- Windyfin Skybasher
								{ "n", 187433 },	-- Windyfin Squallstalker
								{ "n", 187320 },	-- Soggymaw Seabasher
								{ "n", 187432 },	-- Windyfin Windbringer
								{ "n", 187971 },	-- Soggymaw Crabtrapper
								{ "n", 188860 },	-- Whirglgurgl <King of the Windyfin>
								{ "n", 188859 },	-- Sogglmoggl <King of the Soggymaw>
							},
						}),
					},
				}),
				q(66989, {	-- Helpful Harvest
					coord = { 58.2, 64.7, THE_WAKING_SHORES },
					qi = 204343,	-- Trusty Dragonkin Rake (PQI!)
					groups = {
						objective(1, {	-- 0/100% Garden Tended
							providers = {
								{ "n", 191254 },	-- Fragrant Dragonflower
								{ "n", 191296 },	-- Ripened Dragonfruit
								{ "n", 191297 },	-- Lush Seed Pod
								{ "n", 191099 },	-- Overzealous Bloom
								{ "n", 193670 },	-- Lively Bloom
							},
						}),
						i(204343),	-- Trusty Dragonkin Rake
					}
				}),
				q(67026, {	-- Hold the Shrine
					coord = { 58.4, 78.5, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/100% Help hold back the Primalists
							providers = {
								{ "n", 187078 },	-- Enraged Shards
								{ "n", 187079 },	-- Convoked Tremor
								{ "n", 187084 },	-- Galestrike Primalist
								{ "n", 187089 },	-- Flashfrost Tarasek
								{ "n", 187175 },	-- Galestrike Primalist
								{ "n", 187206 },	-- Rumbling Primalist
								{ "n", 190095 },	-- Primal Avalanche
								{ "n", 187081 },	-- Enraged Tremor
								{ "n", 187085 },	-- Galestrike Primalist
								{ "n", 187172 },	-- Rumbling Primalist
								{ "n", 187203 },	-- Frozen Revenant
								{ "n", 187207 },	-- Galestrike Primalist
							},
						}),
					},
				}),
				q(67009, {	-- Hornswog Hogwash
					coord = { 67.5, 64.2, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/12 Pacified Frogs Collected
							provider = { "n", 190981 },	-- Bullied Frog
							coord = { 66.0, 64.6, THE_WAKING_SHORES },
						}),
						objective(2, {	-- 0/8 Hornswogs Disciplined
							providers = {
								{ "n", 190980 },	-- Rowdy Hornswog
								{ "n", 190998 },	-- Bossy Hornswog
							},
							coords = {
								{ 66.2, 64.6, THE_WAKING_SHORES },
								{ 66.4, 63.8, THE_WAKING_SHORES },
							},
						}),
					},
				}),
				pvp(q(67005, {	-- How to Train a Proto-Drake
					coord = { 40.0, 89.0, THE_WAKING_SHORES },
					groups = {
						i(194818),	-- Proto-Drake Wrangler Rope (QI!)
					},
				})),
				q(66833, {	-- Marmoni in Distress
					coord = { 78.1, 31.6, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/5 Distressed Marmoni rescued
							providers = {
								{ "n", 184862 },	-- Primal Proto-Whelp
								{ "n", 189801 },	-- Ancient Proto-Dragon
								{ "n", 193806 },	-- Primal Proto-Drake
								{ "n", 195241 },	-- Primal Proto-Drake
								{ "n", 198193 },	-- Trapped Proto-Whelp
								{ "n", 184869 },	-- Primal Proto-Drake
								{ "n", 190056 },	-- Primal Proto-Drake
								{ "n", 193811 },	-- Primal Proto-Drake
							},
						}),
						objective(2, {	-- 0/1 Primal Proto-Whelp
							provider = { "n", 195577 },	-- Primal Proto-Whelp
							coord = { 81.8, 33.4, THE_WAKING_SHORES },
						}),
						objective(3, {	-- 0/1 Hungry Proto-Dragon
							provider = { "n", 187120 },	-- Hungry Proto-Dragon
							coord = { 78.2, 29.2, THE_WAKING_SHORES },
						}),
						objective(4, {	-- 0/1 Ancient Proto-Dragon
							provider = { "n", 190587 },	-- Ancient Proto-Dragon
							coord = { 81.6, 36.4, THE_WAKING_SHORES },
						}),
						objective(5, {	-- 0/1 Primal Proto-Drake
							provider = { "n", 193816 },	-- Primal Proto-Drake
							coord = { 82.4, 32.6, THE_WAKING_SHORES },
						}),
						objective(6, {	-- 0/1 Primal Proto-Whelp
							provider = { "n", 195597 },	-- Primal Proto-Whelp
							coord = { 79.0, 26.0, THE_WAKING_SHORES },
						}),
						objective(7, {	-- 0/1 Ancient Proto-Dragon
							provider = { "n", 189798 },	-- Ancient Proto-Dragon
							coord = { 77.8, 32.4, THE_WAKING_SHORES },
						}),
						objective(8, {	-- 0/1 Primal Proto-Whelp
							provider = { "n", 193876 },	-- Primal Proto-Whelp
							coord = { 81.6, 32.6, THE_WAKING_SHORES },
						}),
						objective(9, {	-- 0/1 Primal Proto-Drake
							provider = { "n", 195639 },	-- Primal Proto-Drake
							coord = { 79.8, 28.0, THE_WAKING_SHORES },
						}),
						i(193212),	-- Marmoni Rescue Pack (QI!)
					},
				}),
				q(70172, {	-- Mountain Mysteries
					coord = { 49.3, 53.4, THE_WAKING_SHORES },
				}),
				q(66896, {	-- Net Income
					coord = { 51.6, 35.1, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/10 Warmwater Riverfish caught
							provider = { "i", 192191 },	-- Tuskarr Fishing Net
						}),
						objective(2, {	-- 0/6 Agitated Snapper slain
							provider = { "n", 188334 },	-- Agitated Snapper
							coord = { 52.8, 35.4, THE_WAKING_SHORES },
						}),
						i(191857),	-- Warmwater Riverfish (QI!)
					},
				}),
				pvp(q(72008, {	-- Overcoming A Mountain: Krolkoth
					coord = { 43.2, 58.0, THE_WAKING_SHORES },
				})),
				q(70012, {	-- Protect the Nets!
					coord = { 55.6, 58.3, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/6 Inspect fishing nets
							provider = { "o", 381396 },	-- Tuskarr Fishing Net
							coord = { 54.5, 59.5, THE_WAKING_SHORES },
						}),
					},
				}),
				q(67006, {	-- Quenching the Flame
					coord = { 67.5, 31.8, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/3 Qalashi Ragetamer slain
							provider = { "n", 190766 },	-- Qalashi Ragetamer
							coord = { 64.0, 33.2, THE_WAKING_SHORES },
						}),
						objective(2, {	-- 0/3 Qalashi Skirmisher slain
							provider = { "n", 186792 },	-- Qalashi Skirmisher
							coord = { 65.4, 30.6, THE_WAKING_SHORES },
						}),
						objective(3, {	-- 0/3 Qalashi Scoundrel slain
							provider = { "n", 191446 },	-- Qalashi Scoundrel
							coord = { 64.4, 34.4, THE_WAKING_SHORES },
						}),
						objective(4, {	-- 0/5 Qalashi beasts slain
							providers = {
								{ "n", 180705 },	-- Magmammoth Calf
								{ "n", 186684 },	-- Lava Phoenix
								{ "n", 191509 },	-- Blazing Dreadsquall
								{ "n", 191903 },	-- Magmammoth Bull
							},
							coords = {
								{ 66.0, 31.0, THE_WAKING_SHORES },
								{ 64.6, 29.8, THE_WAKING_SHORES },
								{ 66.2, 32.8, THE_WAKING_SHORES },
								{ 66.8, 30.8, THE_WAKING_SHORES },
							},
						}),
					},
				}),
				petbattle(q(74840, {	-- Sharp as Flint
					coord = { 68.96, 46.78, THE_WAKING_SHORES },
					timeline = { ADDED_10_0_7 },
				})),
				q(67024, {	-- Smoldering Reinforcement
					coord = { 53.9, 27.0, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/100% Primalist Forces Cleared
							providers = {
								{ "n", 188666 },	-- Unleashed Lavaburst
								{ "n", 188667 },	-- Swelling Fire Elemental
								{ "n", 186823 },	-- Lavacaller Primalist
								{ "n", 186825 },	-- Molten Primalist
								{ "n", 190080 },	-- Tarasek Elementalist
								{ "n", 191883 },	-- Infused Ruby Whelpling
								{ "n", 186836 },	-- Lava Burster
								{ "n", 188372 },	-- Primal Tarasek
								{ "n", 195917 },	-- Primal Revenant
							},
						}),
					},
				}),
				petbattle(q(66588, {	-- Swog the Elder
					coord = { 25.6, 92.1, THE_WAKING_SHORES },
				})),
				q(69931, {	-- Swoop And Grab
					coord = { 53.4, 21.0, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/7 Supplies Recovered
							provider = { "n", 193542 },	-- Stolen Supplies
							coord = { 50.4, 21.6, THE_WAKING_SHORES },
						}),
					},
				}),
				q(70021, {	-- Tale of Tapionnuq
					coord = { 15.1, 91.3, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Speak with Memory of Tapionnuq
							provider = { "n", 194730 },	-- Memory of Tapionnuq
							coord = { 14.0, 91.4, THE_WAKING_SHORES },
						}),
						objective(3, {	-- 0/1 Cuddle Kilpi the Sea Turtle
							provider = { "n", 194732 },	-- Kilpi <Sea Turtle>
							coord = { 14.0, 91.4, THE_WAKING_SHORES },
						}),
					},
				}),
				petbattle(q(66551, {	-- The Terrible Three
					coord = { 39.0, 83.5, THE_WAKING_SHORES },
				})),
				q(69913, {	-- Towers of Earthen Power
					coord = { 65.7, 58.4, THE_WAKING_SHORES },
					timeline = { ADDED_10_1_0 },
				}),
				q(69924, {	-- Towers of Flaming Power
					coord = { 55.2, 24.5, THE_WAKING_SHORES },
				}),
				q(66203, {	-- Wash Over Them
					coord = { 39.5, 75.1, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Surging Torrent summoned
							provider = { "n", 187624 },	-- Surging Torrent
						}),
						objective(2, {	-- 0/100% Elemental attackers extinguished
							providers = {
								{ "n", 188649 },	-- Blazing Manifestation
								{ "n", 188672 },	-- Consuming Upswell
							},
							coords = {
								{ 39.8, 74.8, THE_WAKING_SHORES },
								{ 37.4, 74.6, THE_WAKING_SHORES },
							},
						}),
					},
				}),
				q(67012, {	-- When Riverbeasts Fly
					coord = { 77.4, 48.4, THE_WAKING_SHORES },
					groups = {
						objective(2, {	-- 0/10 Elementals slain
							providers = {
								{ "n", 187493 },	-- Rampaging Water
								{ "n", 187494 },	-- Rampaging Wind
							},
							coords = {
								{ 75.6, 45.2, THE_WAKING_SHORES },
								{ 73.6, 43.8, THE_WAKING_SHORES },
							},
						}),
					},
				}),
			}),
		}),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.DF, {
	m(DRAGON_ISLES, {
		m(THE_WAKING_SHORES, {
			n(WORLD_QUESTS, {
				q(74069),	-- Triggered after killing Zhurtan the Riverboiler during 'Boiling Over'
			}),
		}),
	}),
}));
