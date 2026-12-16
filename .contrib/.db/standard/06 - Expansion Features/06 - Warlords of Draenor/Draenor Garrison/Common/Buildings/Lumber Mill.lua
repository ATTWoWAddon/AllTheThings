-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

root(ROOTS.ExpansionFeatures,
	expansion(EXPANSION.WOD, {
		n(GARRISONS, sharedData({maps = { LUNARFALL, FROSTWALL } },	{
			n(BUILDINGS, {
				garrisonBuilding(138, {	-- Lumber Mill (rank 1: 40, rank 2: 41, rank 3: 138)
					n(ACHIEVEMENTS, {
						a(ach(9078, {	-- Choppin' Even More Logs (Alliance) (100)
							a(title(259)),	-- the Commandojack
						})),
						h(ach(9080, {	-- Choppin' Even More Logs (Horde) (100)
							h(title(258)),	-- Timber Lord
						})),
						ach(9077, {		-- Choppin' Some More Logs (50)
							title(257),	-- Lumberjack
						}),
						-- not nesting these since they are neutral achievements within horde/alliance achievements... ugh
						ach(9076),	-- Choppin' Some Logs (10)
						ach(9429, {		-- Upgrading the Mill
							description = "Unlocks the ability to purchase the blueprint from Blueprints Vendors.",
							groups = {
								crit(25174),	-- Place 75 Work Order at the Lumber Mill
								crit(25733),	-- Legacy of the Ancients
								crit(25731, {		-- Reduction in Force
									sourceQuests = {
										36448,
										36449,
									}
								}),
								i(109255),	-- Lumber Mill, Level 3 [Blueprints]
							},
						}),
					}),
					n(QUESTS, {
						q(36189, {	-- Easing into Lumberjacking
							qg = 84248,	-- Justin Timberlord <Work Orders>
							races = ALLIANCE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Timber Sample
									provider = { "i", 114827 },	-- Timber Sample
								}),
							},
						}),
						q(36137, {	-- Easing into Lumberjacking
							qg = 84247,	-- Lumber Lord Oktron <Work Orders>
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Timber Sample
									provider = { "i", 114827 },	-- Timber Sample
								}),
							},
						}),
						q(36296, {	-- Phylarch the Evergreen
							description = "Chance to spawn when you cut down trees with a rank 3 lumbermill in your garrison. After spawning 3 times, he will become your follower.",
							groups = { follower(194) },	-- Phylarch the Evergreen
						}),
						q(36448, {	-- Reduction in Force
							description = "Weldon Barov must be an active follower (ideally assigned to a building) to be available to give this quest.",
							sourceQuest = 36429,	-- The Rise and Fall of Barov Industries: Weldon Barov
							qg = 85413,	-- Weldon Barov <Barov Industries>
							races = ALLIANCE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Head of Alexi Barov
									provider = { "i", 116152 },	-- Head of Alexi Barov
									coord = { 81.4, 33.0, DRAENOR_NAGRAND },
									cr = 85446,	-- Alexi Barov <Barov Industries>
								}),
								i(116154),	-- Barov Lumberjack Caller
							},
						}),
						q(36449, {	-- Reduction in Force
							description = "Weldon Barov must be an active follower (ideally assigned to a building) to be available to give this quest.",
							sourceQuest = 36427,	-- The Rise and Fall of Barov Industries: Alexi Barov
							qg = 85414,	-- Alexi Barov <Barov Industries>
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Head of Weldon Barov
									provider = { "i", 116153 },	-- Head of Weldon Barov
									coord = { 76.2, 67.4, DRAENOR_NAGRAND },
									cr = 85447,	-- Weldon Barov <Barov Industries>
								}),
								i(116154),	-- Barov Lumberjack Caller
							},
						}),
						q(36194, {	-- Sharper Blades, Bigger Timber
							description = "Requires Lumber Mill level 2",
							qg = 84248,	-- Justin Timberlord <Work Orders>
							races = ALLIANCE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Timber Sample
									provider = { "i", 114898 },	-- Timber Sample
								}),
							},
						}),
						q(36142, {	-- Sharper Blades, Bigger Timber
							description = "Requires Lumber Mill level 2",
							qg = 84247,	-- Lumber Lord Oktron <Work Orders>
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Timber Sample
									provider = { "i", 114898 },	-- Timber Sample
								}),
							},
						}),
						q(36813, {	-- Subversive Infestation
							description = "This Quest requires a Level 3 Lumber Mill as well as the Follower Phylarch the Green either active or attached to the Lumber Mill.",
							qg = 84889,	-- Phylarch the Evergreen
							groups = {
								objective(1, {	-- 0/3 Depleted Everbloom Seed
									provider = { "i", 117436 },	-- Depleted Everbloom Seed
								}),
								objective(2, {	-- 0/1 Phylarch's Research
									providers = {
										{ "i", 117434 },	-- Phylarch's Research
										{ "o", 236462 },	-- Phylarch's Research
									},
								}),
								objective(3, {	-- 0/1 Xeri'tac's Venom Gland
									provider = { "i", 117435 },	-- Xeri'tac's Venom Gland
									cr = 84550,	-- Xeri'tac
								}),
								i(117398),	-- Everbloom Seed Pouch
							},
						}),
						q(36429, {	-- The Rise and Fall of Barov Industries: Weldon Barov
							description = "Weldon Barov is found at various locations in Draenor. He is stuck under a log and you need the lumber mill to get him out of there.",
							qg = 85378,	-- Weldon Barov <Barov Industries>
							coords = {
								{ 54.9, 79.7, SPIRES_OF_ARAK },
								{ 59.0, 38.4, DRAENOR_NAGRAND },
								{ 56.0, 70.0, DRAENOR_NAGRAND },
								{ 59.0, 29.0, TALADOR },
								{ 73.0, 28.0, TALADOR },
								{ 73.7, 64.0, TALADOR },
								{ 46.0, 31.5, DRAENOR_SHADOWMOON_VALLEY },
								{ 45.5, 66.3, GORGROND },
							},
							races = ALLIANCE_ONLY,
							groups = { follower(195) },	-- Weldon Barov / Alexi Barov
						}),
						q(36427, {	-- The Rise and Fall of Barov Industries: Alexi Barov
							description = "Alexi Barov can be found in multiple zones under a Fallen Tree. A lumber mill is required to rescue him.",
							qg = 85379,	-- Alexi Barov <Barov Industries>
							coords = {
								{ 36.0, 48.3, DRAENOR_NAGRAND },
								{ 56.5, 70.1, DRAENOR_NAGRAND },
								{ 59.0, 38.5, DRAENOR_NAGRAND },
								{ 72.2, 29.1, DRAENOR_NAGRAND },
								{ 84.4, 54.1, DRAENOR_NAGRAND },
								{ 43.5, 66.4, GORGROND },
								{ 51.5, 45.0, GORGROND },
								{ 51.3, 61.9, GORGROND },
								{ 53.6, 74.9, GORGROND },
								{ 61.3, 39.3, GORGROND },
								{ 36.6, 43.2, SPIRES_OF_ARAK },
								{ 47.9, 72.4, SPIRES_OF_ARAK },
								{ 55.2, 55.1, SPIRES_OF_ARAK },
								{ 55.2, 79.5, SPIRES_OF_ARAK },
								{ 62.4, 69.5, SPIRES_OF_ARAK },
								{ 54.3, 56.2, TALADOR },
								{ 59.1, 30.0, TALADOR },
								{ 70.1, 54.2, TALADOR },
								{ 73.8, 28.2, TALADOR },
								{ 73.6, 64.0, TALADOR },
							},
							races = HORDE_ONLY,
							groups = { follower(195) },	-- Weldon Barov / Alexi Barov
						}),
						q(36195, {	-- Tree-i-cide
							description = "This Quest requires a Level 3 Lumber Mill.",
							qg = 84248,	-- Justin Timberlord <Work Orders>
							races = ALLIANCE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Timber Sample
									provider = { "i", 114899 },	-- Timber Sample
								}),
							},
						}),
						q(36182, {	-- Tree-i-cide
							description = "This Quest requires a Level 3 Lumber Mill.",
							qg = 84247,	-- Lumber Lord Oktron <Work Orders>
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Timber Sample
									provider = { "i", 114899 },	-- Timber Sample
								}),
							},
						}),
						q(36192, {	-- Turning Timber into Profit
							sourceQuest = 36189,	-- Easing into Lumberjacking
							qg = 84248,	-- Justin Timberlord <Work Orders>
							races = ALLIANCE_ONLY,
							groups = {
								objective(1, {	-- 0/10 Timber
									provider = { "i", 114781 },	-- Timber
								}),
							},
						}),
						q(36138, {	-- Turning Timber into Profit
							sourceQuest = 36137,	-- Easing into Lumberjacking
							qg = 84247,	-- Lumber Lord Oktron <Work Orders>
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/10 Timber
									provider = { "i", 114781 },	-- Timber
								}),
							},
						}),
						n(85199, {	-- Petrified Ancient
							description = "These will appear as nodes on your mini-map as trees do after you have built your Level 2 Lumber Mill.",
							groups = {
								q(36385, {	-- Legacy of the Ancients
									qs = 115467,	-- Barkskin Tome (QS!)
									groups = {
										objective(1, {	-- 0/1 Heart of Kuruk
											provider = { "i", 115476 },	-- Heart of Kuruk
											coord = { 46.6, 52.4, DRAENOR_SHADOWMOON_VALLEY },
											cr = 85271,	-- Kuruk the Ancient
										}),
										objective(2, {	-- 0/1 Trunk of Autuk
											provider = { "i", 115477 },	-- Trunk of Autuk
											coord = { 81.0, 57.4, DRAENOR_NAGRAND },
											cr = 85274,	-- Autuk the Ancient
										}),
										objective(3, {	-- 0/1 Twig of Loruk
											provider = { "i", 115478 },	-- Twig of Loruk
											coord = { 63.0, 35.0, GORGROND },
											cr = 85272,	-- Loruk the Ancient
										}),
										objective(4, {	-- 0/1 Roots of Hanuk
											provider = { "i", 115480 },	-- Roots of Hanuk
											coord = { 52.8, 55.6, SPIRES_OF_ARAK },
											cr = 85273,	-- Hanuk the Ancient
										}),
										i(115506),	-- Treessassin's Guise (TOY!)
									},
								}),
							},
						}),
					}),
				}),
			}),
		})),
	})
);

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.WOD, {
	n(GARRISONS, {
		n(BUILDINGS, {	-- Buildings
			garrisonBuilding(138, {	-- Lumber Mill
				q(36294),	-- Phylarch the Evergreen A - Lumber Mill first attack
				q(36295),	-- Phylarch the Evergreen B - Lumber Mill second attack
			}),
		}),
	}),
}));
