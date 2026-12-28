---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(BROKEN_ISLES, ARGUS, KROKUUN, {
	n(WORLD_QUESTS, sharedData({
		isWorldQuest = true,
	},{
		q(48285),	-- Aerial Superiority
		petbattle(q(49043)),	-- Baneglow
		q(47724),	-- Besieged
		q(47496),	-- Bunker Buster
		q(47624, {	-- Bury It
			groups = {
				objective(1, {	-- 0/12 Chewed Eredar Bones
					providers = {
						{ "i", 151061 },	-- Chewed Eredar Bones
						{ "o", 271114 },	-- Eredar Bones
					},
				}),
				objective(2, {	-- 0/1 Zul'cur the Ravenous slain
					provider = { "n", 124452 },	-- Zul'cur the Ravenous
					coord = { 74.4, 65.4, KROKUUN },
				}),
			},
		}),
		q(48511, {	-- Commander Endaxis
			sym = {{"select","npcID",124775}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Commander Endaxis slain
					provider = { "n", 124775 },	-- Commander Endaxis
					coord = { 45.0, 58.8, KROKUUN },
				}),
			},
		}),
		q(48509, {	-- Commander Sathrenael
			sym = {{"select","npcID",122912}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Commander Sathrenael slain
					provider = { "n", 122912 },	-- Commander Sathrenael
					coord = { 33.2, 75.8, KROKUUN },
				}),
			},
		}),
		q(48510, {	-- Commander Vecaya
			sym = {{"select","npcID",122911}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Commander Vecaya slain
					provider = { "n", 122911 },	-- Commander Vecaya
					coord = { 38.4, 59.6, KROKUUN },
				}),
			},
		}),
		q(48286, {	-- Crystal Methods
			objective(1, {	-- 0/40 Argunite Fragments
				providers = {
					{ "i", 129749 },	-- Argunite Fragments
					{ "o", 273839 },	-- Argunite Fragments
				},
				coords = {
					{ 33.1, 71.5, KROKUUN },
					{ 34.1, 69.1, KROKUUN },
					{ 34.2, 72.7, KROKUUN },
					{ 34.3, 67.4, KROKUUN },
					{ 34.3, 71.4, KROKUUN },
					{ 35.0, 69.9, KROKUUN },
					{ 35.3, 68.4, KROKUUN },
					{ 35.7, 67.4, KROKUUN },
					{ 35.7, 69.0, KROKUUN },
					{ 35.9, 72.0, KROKUUN },
					{ 36.0, 70.4, KROKUUN },
					{ 36.9, 67.3, KROKUUN },
					{ 37.1, 70.4, KROKUUN },
					{ 38.1, 66.6, KROKUUN },
					{ 38.3, 67.5, KROKUUN },
					{ 38.8, 71.8, KROKUUN },
					{ 39.3, 69.7, KROKUUN },
					{ 40.3, 66.2, KROKUUN },
				},
			}),
			o(273839, {	-- Argunite Fragments
				coords = {
					{ 33.1, 71.5, KROKUUN },
					{ 34.1, 69.1, KROKUUN },
					{ 34.2, 72.7, KROKUUN },
					{ 34.3, 67.4, KROKUUN },
					{ 34.3, 71.4, KROKUUN },
					{ 35.0, 69.9, KROKUUN },
					{ 35.3, 68.4, KROKUUN },
					{ 35.7, 67.4, KROKUUN },
					{ 35.7, 69.0, KROKUUN },
					{ 35.9, 72.0, KROKUUN },
					{ 36.0, 70.4, KROKUUN },
					{ 36.9, 67.3, KROKUUN },
					{ 37.1, 70.4, KROKUUN },
					{ 38.1, 66.6, KROKUUN },
					{ 38.3, 67.5, KROKUUN },
					{ 38.8, 71.8, KROKUUN },
					{ 39.3, 69.7, KROKUUN },
					{ 40.3, 66.2, KROKUUN },
				},
				groups = { i(129749 ) },	-- Argunite Fragments (QI!)
			}),
		}),
		petbattle(q(49045)),	-- Deathscreech
		q(47720),	-- Eternal Vengeance
		petbattle(q(49042)),	-- Foulclaw
		petbattle(q(49046)),	-- Gnasher
		q(48287),	-- Harvesters of Sorrow
		q(48592),	-- Holding the Spire
		q(48282, {	-- Imp Mother Laglath
			sym = {{"select","npcID",125820}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Imp Mother Laglath slain
					provider = { "n", 125820 },	-- Imp Mother Laglath
					coord = { 42.2, 70.0, KROKUUN },
				}),
			},
		}),
		q(47507, {	-- Khazaduum
			sym = {{"select","npcID",125824}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Khazaduum slain
					provider = { "n", 125824 },	-- Khazaduum
					coord = { 44.2, 7.2, KROKUUN },
				}),
			},
		}),
		q(47551),	-- Lessons of Fire and Pain
		q(47707),	-- Melting Down
		q(48502, {	-- Naroua, King of the Forest
			sym = {{"select","npcID",126419}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Naroua slain
					provider = { "n", 126419 },	-- Naroua <King of the Forest>
					coord = { 71.0, 32.8, KROKUUN },
				}),
			},
		}),
		q(48284),	-- Reap the Fields
		petbattle(q(49044)),	-- Retch
		q(47646),	-- Rope Around
		petbattle(q(49041)),	-- Ruinhoof
		q(47542, {	-- Siegemaster Voraan
			sym = {{"select","npcID",120393}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Siegemaster Voraan slain
					provider = { "n", 120393 },	-- Siegemaster Voraan
					coord = { 58.4, 75.6, KROKUUN },
				}),
			},
		}),
		q(48512, {	-- Sister Subversia
			sym = {{"select","npcID",123464}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Sister Subversia slain
					provider = { "n", 123464 },	-- Sister Subversia <Coven of Shivarra>
					coord = { 53.0, 31.0, KROKUUN },
				}),
			},
		}),
		q(47563, {	-- Spirits of the Fallen
			groups = {
				objective(1, {	-- 0/12 Demons slain
					providers = {
						{ "n", 120638 },	-- Felflame Scavenger
						{ "n", 120723 },	-- Annihilan Fanatic
						{ "n", 120637 },	-- Burning Fiend
						{ "n", 120704 },	-- Annihilan Warden
					},
					coords = {
						{ 53.8, 55.8, KROKUUN },
						{ 58.2, 57.2, KROKUUN },
						{ 58.0, 56.4, KROKUUN },
						{ 58.2, 58.8, KROKUUN },
					},
				}),
				i(152995),	-- Sacred Stone (QI!)
			},
		}),
		q(48338),	-- Supplies Needed: Astral Glory
		q(47728, {	-- Talestra the Vile
			sym = {{"select","npcID",123689}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Talestra the Vile slain
					provider = { "n", 123689 },	-- Talestra the Vile
					coord = { 54.8, 81.2, KROKUUN },
				}),
			},
		}),
		q(48192, {	-- Tar Spitter
			sym = {{"select","npcID",125479}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Tar Spitter slain
					provider = { "n", 125479 },	-- Tar Spitter
					coord = { 70.0, 81.0, KROKUUN },
				}),
			},
		}),
		q(47953, {	-- Tereck the Selector
			sym = {{"select","npcID",124804}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Tereck the Selector slain
					provider = { "n", 124804 },	-- Tereck the Selector
					coord = { 69.4, 56.8, KROKUUN },
				}),
			},
		}),
		q(47712, {	-- The Devastator
			objective(1, {	-- 0/10 Devastator Energy Cell
				providers = {
					{ "i", 151188 },	-- Devastator Energy Cell
					{ "o", 271689 },	-- Fel Energy Shard
				},
				coords = {
					{ 41.3, 72.8, KROKUUN },
					{ 42.8, 85.4, KROKUUN },
					{ 42.9, 79.1, KROKUUN },
					{ 42.9, 81.5, KROKUUN },
					{ 43.0, 81.3, KROKUUN },
					{ 43.2, 77.8, KROKUUN },
					{ 43.3, 73.4, KROKUUN },
					{ 43.9, 69.7, KROKUUN },
					{ 45.0, 73.5, KROKUUN },
					{ 45.0, 78.3, KROKUUN },
					{ 46.0, 73.3, KROKUUN },
					{ 46.1, 77.8, KROKUUN },
					{ 46.6, 71.4, KROKUUN },
					{ 47.2, 75.4, KROKUUN },
					{ 47.4, 77.6, KROKUUN },
					{ 48.3, 72.0, KROKUUN },
				},
			}),
		}),
		q(47625),	-- The Ritual We Share
		q(48091, {	-- Vagath the Betrayed
			sym = {{"select","npcID",125388}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Vagath the Betrayed slain
					provider = { "n", 125388 },	-- Vagath the Betrayed
					coord = { 60.8, 19.8, KROKUUN },
				}),
			},
		}),
		q(48615),	-- War Never Changes
		q(48614),	-- Woeful Implications
		q(48337, {	-- Work Order: Astral Glory
			requireSkill = HERBALISM,
			groups = {
				objective(1, {	-- 0/40 Astral Glory
					provider = { "i", 151565 },	-- Astral Glory
				}),
			},
		}),
		q(48318, {	-- Work Order: Lightblood Elixirs
			requireSkill = ALCHEMY,
			groups = {
				objective(1, {	-- 0/2 Lightblood Elixir
					provider = { "i", 151608 },	-- Lightblood Elixir
				}),
				i(151658),	-- Recipe: Lightblood Elixir [Rank 2] (RECIPE!)
			},
		}),
		q(48323, {	-- Work Order: Tears of the Naaru
			requireSkill = ALCHEMY,
			groups = {
				objective(1, {	-- 0/2 Tears of the Naaru
					provider = { "i", 151609 },	-- Tears of the Naaru
				}),
				i(151704),	-- Recipe: Tears of the Naaru [Rank 2] (RECIPE!)
			},
		}),
	})),
});
