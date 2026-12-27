-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

root(ROOTS.Instances, expansion(EXPANSION.BFA, {
	inst(1036, {	-- Shrine of the Storm
		gameMapID = 1864,	-- Shrine of the Storm
		journalInstanceID = 1036,	-- Shrine of the Storm
		coord = { 78.8, 26.5, STORMSONG_VALLEY },
		maps = {
			1039,	-- Shrine of the Storm
			1040,	-- Storm's End
		},
		lvl = 110,
		groups = {
			n(WORLD_QUESTS, {
				q(51453, {	-- Shrine of the Storm: Behold, Pure Water
					isWorldQuest = true,
					lvl = 120,
					groups = {
						objective(1, {	-- 0/3 Mote of Pure Water
							providers = {
								{ "i", 160253 },	-- Mote of Pure Water
								{ "o", 289656 },	-- Mote of Pure Water
							},
						}),
						objective(2, {	-- 0/1 Vol'zith the Whisperer slain
							provider = { "n", 134069 },	-- Vol'zith the Whisperer
						}),
					},
				}),
				q(51455, {	-- Shrine of the Storm: Cleansing Fonts
					isWorldQuest = true,
					lvl = 120,
					groups = {
						objective(1, {	-- 0/4 Cleansing Font entered
							provider = { "n", 137801 },	-- Cleansing Font
						}),
						objective(2, {	-- 0/1 Vol'zith the Whisperer slain
							provider = { "n", 134069 },	-- Vol'zith the Whisperer
						}),
					},
				}),
				q(51456, {	-- Shrine of the Storm: Crawling Corruption
					isWorldQuest = true,
					lvl = 120,
					groups = {
						objective(1, {	-- 0/1 Black Blood slain
							provider = { "n", 137805 },	-- Black Blood
						}),
						objective(2, {	-- 0/1 Vol'zith the Whisperer slain
							provider = { "n", 134069 },	-- Vol'zith the Whisperer
						}),
					},
				}),
			}),
			d(DIFFICULTY.DUNGEON.MULTI.NORMAL_PLUS, {
				e(2156, {	-- Vol'zith the Whisperer
					dungeonEncounterID = 2133,	-- Vol'zith the Whisperer
					journalEncounterID = 2156,	-- Vol'zith the Whisperer
					crs = { 134069 },	-- Vol'zith the Whisperer
					groups = {
						i(245681, {	-- Tidesage's Fireplace
							timeline = { ADDED_11_2_7 },
						}),
					},
				}),
			}),
			d(DIFFICULTY.DUNGEON.NORMAL, {
				e(2153, {	-- Aqu'sirr
					dungeonEncounterID = 2130,	-- Aqu'sirr
					journalEncounterID = 2153,	-- Aqu'sirr
					crs = {
						134056,	-- Aqu'sirr
						134828,	-- Aqualing
					},
					groups = {
						i(159321),	-- Gloves of Corrupted Waters
						i(159366),	-- Water Shapers
						i(159239),	-- Aqu'sirr's Swirling Sash
						i(159420),	-- Stormsurger's Sabatons
						i(158318),	-- Murky Cerulean Signet
						i(159619),	-- Briny Barnacle
					},
				}),
				e(2154, {	-- Tidesage Council
					dungeonEncounterID = 2131,	-- Tidesage Council
					journalEncounterID = 2154,	-- Tidesage Council
					crs = {
						134063,	-- Brother Ironhull
						134058,	-- Galecaller Faye
					},
					groups = {
						i(158371),	-- Seabreeze
						i(159426),	-- Belt of the Unrelenting Gale
						i(159419),	-- Ironhull's Reinforced Legplates
						i(159359),	-- Sea Priest's Greaves
						i(159311),	-- Blessing Bearer's Waders
						i(159295),	-- Footpads of the Serene Wake
						i(159614),	-- Galecaller's Boon
					},
				}),
				e(2155, {	-- Lord Stormsong
					dungeonEncounterID = 2132,	-- Lord Stormsong
					journalEncounterID = 2155,	-- Lord Stormsong
					crs = {
						134060,	-- Lord Stormsong
					},
					groups = {
						i(159646),	-- Aq'mar, the Tidecaller
						i(159289),	-- Void-Drenched Cape
						i(159364),	-- Bindings of the Calling Depths
						i(159308),	-- Bracers of the Sacred Fleet
						i(159421),	-- Gauntlets of Total Subservience
						i(159242),	-- Leggings of the Drowned Lord
					},
				}),
				e(2156, {	-- Vol'zith the Whisperer
					crs = {
						134069,	-- Vol'zith the Whisperer
					},
					groups = {
						ach(12835),	-- Shrine of the Storm
						i(159135),	-- Deep Fathom's Bite
						i(159302),	-- Cowl of Fluid Machinations
						i(159430),	-- Helm of Abyssal Malevolence
						i(159244),	-- Stormlurker's Cowl
						i(159238),	-- Mantle of Void-Touched Waters
						i(159307),	-- Tentacle-Laced Spaulders
						i(159408),	-- Chestguard of the Deep Denizen
						i(159354),	-- Hauberk of Sunken Despair
						i(159377),	-- Chain of Consummate Power
						i(159620),	-- Conch of Dark Whispers
					},
				}),
			}),
			d(DIFFICULTY.DUNGEON.HEROIC, {
				lvl = 120,
				groups = {
					e(2153, {	-- Aqu'sirr
						crs = {
							134056,	-- Aqu'sirr
						},
						groups = {
							i(159321),	-- Gloves of Corrupted Waters
							i(159366),	-- Water Shapers
							i(159239),	-- Aqu'sirr's Swirling Sash
							i(159420),	-- Stormsurger's Sabatons
							i(158318),	-- Murky Cerulean Signet
							i(159619),	-- Briny Barnacle
						},
					}),
					e(2154, {	-- Tidesage Council
						crs = {
							134063,	-- Brother Ironhull
							134058,	-- Galecaller Faye
						},
						groups = {
							i(158371),	-- Seabreeze
							i(159426),	-- Belt of the Unrelenting Gale
							i(159419),	-- Ironhull's Reinforced Legplates
							i(159359),	-- Sea Priest's Greaves
							i(159311),	-- Blessing Bearer's Waders
							i(159295),	-- Footpads of the Serene Wake
							i(159614),	-- Galecaller's Boon
						},
					}),
					e(2155, {	-- Lord Stormsong
						crs = {
							134060,	-- Lord Stormsong
						},
						groups = {
							i(159646),	-- Aq'mar, the Tidecaller
							i(159289),	-- Void-Drenched Cape
							i(159364),	-- Bindings of the Calling Depths
							i(159308),	-- Bracers of the Sacred Fleet
							i(159421),	-- Gauntlets of Total Subservience
							i(159242),	-- Leggings of the Drowned Lord
						},
					}),
					e(2156, {	-- Vol'zith the Whisperer
						crs = {
							134069,	-- Vol'zith the Whisperer
						},
						groups = {
							ach(12837),	-- Heroic: Shrine of the Storm
							i(159135),	-- Deep Fathom's Bite
							i(159302),	-- Cowl of Fluid Machinations
							i(159430),	-- Helm of Abyssal Malevolence
							i(159244),	-- Stormlurker's Cowl
							i(159238),	-- Mantle of Void-Touched Waters
							i(159307),	-- Tentacle-Laced Spaulders
							i(159408),	-- Chestguard of the Deep Denizen
							i(159354),	-- Hauberk of Sunken Despair
							i(159377),	-- Chain of Consummate Power
							i(159620),	-- Conch of Dark Whispers
						},
					}),
				},
			}),
			d(DIFFICULTY.DUNGEON.MYTHIC, {
				difficulties = { DIFFICULTY.DUNGEON.KEYSTONE, DIFFICULTY.DUNGEON.MYTHIC },
				lvl = 120,
				groups = {
					ach(12600),	-- Breath of the Shrine
					e(2153, {	-- Aqu'sirr
						crs = {
							134056,	-- Aqu'sirr
						},
						groups = {
							i(159321),	-- Gloves of Corrupted Waters
							i(159366),	-- Water Shapers
							i(159239),	-- Aqu'sirr's Swirling Sash
							i(159420),	-- Stormsurger's Sabatons
							i(158318),	-- Murky Cerulean Signet
							i(159619),	-- Briny Barnacle
						},
					}),
					e(2154, {	-- Tidesage Council
						crs = {
							134063,	-- Brother Ironhull
							134058,	-- Galecaller Faye
						},
						groups = {
							iensemble(162598),	-- Ensemble: Vestments of the Tidesages
							i(158371),	-- Seabreeze
							i(159426),	-- Belt of the Unrelenting Gale
							i(159419),	-- Ironhull's Reinforced Legplates
							i(159359),	-- Sea Priest's Greaves
							i(159311),	-- Blessing Bearer's Waders
							i(159295),	-- Footpads of the Serene Wake
							i(159614),	-- Galecaller's Boon
						},
					}),
					e(2155, {	-- Lord Stormsong
						crs = {
							134060,	-- Lord Stormsong
						},
						groups = {
							ach(12601),	-- The Void Lies Sleeping
							iensemble(162598),	-- Ensemble: Vestments of the Tidesages
							i(159646),	-- Aq'mar, the Tidecaller
							i(159289),	-- Void-Drenched Cape
							i(159364),	-- Bindings of the Calling Depths
							i(159308),	-- Bracers of the Sacred Fleet
							i(159421),	-- Gauntlets of Total Subservience
							i(159242),	-- Leggings of the Drowned Lord
						},
					}),
					e(2156, {	-- Vol'zith the Whisperer
						crs = {
							134069,	-- Vol'zith the Whisperer
						},
						groups = {
							ach(12838),	-- Mythic: Shrine of the Storm
							ach(13001),	-- Mythic: Shrine of the Storm Guild Run
							ach(12602),	-- Trust No One
							i(159135),	-- Deep Fathom's Bite
							i(159302),	-- Cowl of Fluid Machinations
							i(159430),	-- Helm of Abyssal Malevolence
							i(159244),	-- Stormlurker's Cowl
							i(159238),	-- Mantle of Void-Touched Waters
							i(159307),	-- Tentacle-Laced Spaulders
							i(159408),	-- Chestguard of the Deep Denizen
							i(159354),	-- Hauberk of Sunken Despair
							i(159377),	-- Chain of Consummate Power
							i(159620),	-- Conch of Dark Whispers
						},
					}),
				},
			}),
		},
	}),
}));
