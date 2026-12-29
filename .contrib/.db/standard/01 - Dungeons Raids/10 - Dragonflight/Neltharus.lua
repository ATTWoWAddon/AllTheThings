-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

root(ROOTS.Instances, expansion(EXPANSION.DF, {
	inst(1199, {	-- Neltharus
		gameMapID = 2519,	-- Neltharus
		journalInstanceID = 1199,	-- Neltharus
		coord = { 25.5, 56.9, THE_WAKING_SHORES },
		maps = {
			2080,	-- The Burning Cauldron
			2081,	-- Chamber of Flames
		},
		groups = {
			n(QUESTS, {
				q(72135, {	-- Neltharus: Secrets Within
					qgs = {
						193456,	-- Archivist Edress
						205781,	-- Archivist Edress
					},
					coord = { 25.1, 56.2, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/12 Neltharion's Notes
							provider = { "i", 201264 },	-- Neltharion's Notes
							crs = {
								189227,	-- Qalashi Hunter
								189235,	-- Overseer Lahar
								189266,	-- Qalashi Trainee
								189340,	-- Chargath, Bane of Scales
								189905,	-- High Thaumaturge Fural
								192786,	-- Qalashi Plunderer
								192787,	-- Qalashi Spinecrusher
								192788,	-- Qalashi Thaumaturge
								193293,	-- Qalashi Warden
							},
						}),
						objective(2, {	-- 0/3 Obsidian Journal
							provider = { "i", 201263 },	-- Obsidian Journal
							crs = {
								189227,	-- Qalashi Hunter
								189235,	-- Overseer Lahar
								189266,	-- Qalashi Trainee
								189340,	-- Chargath, Bane of Scales
								189901,	-- Warlord Sargha
								189905,	-- High Thaumaturge Fural
								192786,	-- Qalashi Plunderer
								192787,	-- Qalashi Spinecrusher
								192788,	-- Qalashi Thaumaturge
								193293,	-- Qalashi Warden
							},
						}),
						objective(3, {	-- 0/1 Research Tome
							provider = { "i", 201266 },	-- Research Tome
							cr = 189901,	-- Warlord Sargha
						}),
						i(193776),	-- Dragonkiln Chestguard
						i(193777),	-- Helm of Hardened Gold
						i(193787),	-- Mammoth-Trainer's Cape
						i(193788),	-- Molten Magma Mantle
						i(193789),	-- Fural's Blazing Faulds
					},
				}),
			}),
			n(TREASURES, {
				o(384317, {	-- Crumpled Schematic
					i(199229),	-- Schematic: Tinker: Breath of Neltharion (RECIPE!)
				}),
			}),
			d(DIFFICULTY.DUNGEON.MULTI.NORMAL_PLUS, {
				e(2490, {	-- Chargath, Bane of Scales
					dungeonEncounterID = 2613,	-- Chargath, Bane of Scales
					journalEncounterID = 2490,	-- Chargath, Bane of Scales
					crs = { 189340 },	-- Chargath, Bane of Scales
					groups = {
						i(193772),	-- Dragonscale Ripper
						i(193769),	-- Erupting Spear Fragment
						i(193727),	-- Obsidian-Hardened Wraps
						i(193771),	-- Pristine Magma Stompers
						i(193768),	-- Scalebane Signet
					},
				}),
				e(2489, {	-- Forgemaster Gorek
					dungeonEncounterID = 2612,	-- Forgemaster Gorek
					journalEncounterID = 2489,	-- Forgemaster Gorek
					crs = { 189478 },	-- Forgemaster Gorek
					groups = {
						i(193782),	-- Emberguard Harness
						i(193780),	-- Flare-Singed Strap
						i(193784),	-- Forgemaster's Grips
						i(193785),	-- Forgestorm
						i(193783),	-- Irontorch Igniter
						i(193781),	-- Lavabearer Legwraps
						i(194508),	-- Plans: Alvin the Anvil (RECIPE!)
					},
				}),
				e(2494, {	-- Magmatusk
					dungeonEncounterID = 2610,	-- Magmatusk
					journalEncounterID = 2494,	-- Magmatusk
					crs = { 181861 },	-- Magmatusk
					groups = {
						i(193789),	-- Fural's Blazing Faulds
						i(193787),	-- Mammoth Trainer Drape
						i(193788),	-- Molten Magma Mantle
						i(193786),	-- Mutated Magmammoth Scale
						i(193790),	-- Searing Tusk Shard
					},
				}),
				e(2501, {	-- Warlord Sargha
					dungeonEncounterID = 2611,	-- Warlord Sargha
					journalEncounterID = 2501,	-- Warlord Sargha
					crs = { 189901 },	-- Warlord Sargha
					groups = {
						ach(16263),	-- Neltharus
						i(193776),	-- Dragonkiln Chestguard
						i(193777),	-- Helm of Hardened Gold
						i(256354, {	-- Qalashi Goulash (DECOR!)
							timeline = { ADDED_11_2_7 },
						}),
						i(193778),	-- Qalashi Defender
						i(193779),	-- Sargha's Smasher
						i(193773),	-- Spoils of Neltharus
						i(193775),	-- Warlord's Cindermitts
						i(197376),	-- Renewed Proto-Drake: Ears (MM!)
						i(197397),	-- Renewed Proto-Drake: Heavy Scales (MM!)
					},
				}),
			}),
			d(DIFFICULTY.DUNGEON.MULTI.HEROIC_PLUS, {
				e(2501, {	-- Warlord Sargha
					crs = { 189901 },	-- Warlord Sargha
					groups = {
						ach(16264),	-- Heroic: Neltharus
					},
				}),
			}),
			d(DIFFICULTY.DUNGEON.MYTHIC, {
				e(2490, {	-- Chargath, Bane of Scales
					crs = { 189340 },	-- Chargath, Bane of Scales
					groups = {
						ach(16438),	-- Knowledge is... Preserved?
					},
				}),
				e(2489, {	-- Forgemaster Gorek
					crs = { 189478 },	-- Forgemaster Gorek
					groups = {
						ach(16432),	-- Ready for Raiding VIII
					},
				}),
				e(2494, {	-- Magmatusk
					crs = { 181861 },	-- Magmatusk
					groups = {
						ach(16453),	-- Liquid Hot Magma
					},
				}),
				e(2501, {	-- Warlord Sargha
					crs = { 189901 },	-- Warlord Sargha
					groups = {
						ach(16265),	-- Mythic: Neltharus
						ach(17099),	-- Mythic: Neltharus Guild Run
					},
				}),
			}),
		},
	}),
}));
