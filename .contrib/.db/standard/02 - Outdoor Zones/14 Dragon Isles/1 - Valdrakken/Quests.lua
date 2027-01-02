---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local EVERY_DAY_A_NEW_SEQUENCE_OF_QUESTS_WILL_DESCRIPTION = createLocalizationString({
	readable = "Every Day a new sequence of Quests will appear.",
	constant = "EVERY_DAY_A_NEW_SEQUENCE_OF_QUESTS_WILL_DESCRIPTION",
	export = true,
	text = {
		en = "Every Day a new sequence of Quests will appear.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "每天都会出现一系列新的任务。",
		-- TODO: tw = "",
	},
});
local AN_INTERVIEW_ONLY_COUNTS_AFTER_YOU_HAVE_COMPLETED_DESCRIPTION = createLocalizationString({
	readable = "An interview only counts after you have completed that resident's own side quests, such...",
	constant = "AN_INTERVIEW_ONLY_COUNTS_AFTER_YOU_HAVE_COMPLETED_DESCRIPTION",
	export = true,
	text = {
		en = "An interview only counts after you have completed that resident's own side quests, such as For the Ward! for Zuttiki.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "只有完成该居民的支线任务后，访谈才会计入，例如祖提基的“为了守卫！”。",
		-- TODO: tw = "",
	},
});

maproot(DRAGON_ISLES, VALDRAKKEN, {
	timeline = { ADDED_10_0_2_LAUNCH },
	groups = {
		n(REWARDS, {
			i(200452, {	-- Dragonscale Expedition Insignia [Rare]
				minReputation = { FACTION_DRAGONSCALE_EXPEDITION, 25 },
				-- #if BEFORE 10.0.7
				description = [[~L.THIS_IS_ONLY_AWARDED_IF_YOUR_CHARACTER_IS_DESCRIPTION]],
				-- #endif
			}),
			i(200453, {	-- Iskaara Tuskarr Insignia [Rare]
				minReputation = { FACTION_ISKAARA_TUSKARR, 30 },
				-- #if BEFORE 10.0.7
				description = [[~L.THIS_IS_ONLY_AWARDED_IF_YOUR_CHARACTER_IS_DESCRIPTION]],
				-- #endif
			}),
			i(200454, {	-- Maruuk Centaur Insignia [Rare]
				minReputation = { FACTION_MARUUK_CENTAUR, 25 },
				-- #if BEFORE 10.0.7
				description = [[~L.THIS_IS_ONLY_AWARDED_IF_YOUR_CHARACTER_IS_DESCRIPTION]],
				-- #endif
			}),
			i(200455, {	-- Valdrakken Accord Insignia [Rare]
				minReputation = { FACTION_VALDRAKKEN_ACCORD, 30 },
				-- #if BEFORE 10.0.7
				description = [[~L.THIS_IS_ONLY_AWARDED_IF_YOUR_CHARACTER_IS_DESCRIPTION]],
				-- #endif
			}),
			-- Note: confirm whether this is raid gear or not, copied over the symlink from weekly vault boxes as template for future
			-- i(206135, {	-- Heroic Dungeon Delver's Trophy Chest
			-- 	sym = {
			-- 			{"select", "instanceID", 1200},			-- Vault of the Incarnates
			-- 			{"pop"},								-- Discard the Instance Headers and acquire all of their children.
			-- 			{"where", "difficultyID", 14},			-- Select only the Normal Difficulty Headers.
			-- 			{"pop"},								-- Discard the Difficulty Headers and acquire all of their children.
			-- 			{"is","encounterID"},					-- Only Encounter Headers
			-- 			{"pop"},								-- Discard the Encounter Headers and acquire all of their children.
			-- 			{"is", "itemID"},						-- Only Items!
			-- 			SYM.SUB.INVTYPE_ALL_SLOTS,
			-- 		},
			-- 	}),
			-- }),
		}),
		n(QUESTS, {
			header(HEADERS.Achievement, 16556, {	-- Great Gourmand of The Ruby Feast
				description = EVERY_DAY_A_NEW_SEQUENCE_OF_QUESTS_WILL_DESCRIPTION,
				groups = {
					------ Day 1 ------
					q(71238, {	-- The Ruby Feast!
						provider = { "o", 382166 },	-- The Ruby Feast!
						coords = {
							{ 11.5, 58.5, VALDRAKKEN },
							{ 29.2, 67.9, VALDRAKKEN },
							{ 36.4, 64.9, VALDRAKKEN },
							{ 43.7, 38.9, VALDRAKKEN },
							{ 47.8, 46.6, VALDRAKKEN },
							{ 53.2, 64.4, VALDRAKKEN },
							{ 60.7, 16.5, VALDRAKKEN },
							{ 72.6, 51.0, VALDRAKKEN },
						},
						isBreadcrumb = true,
					}),
					q(70930, {	-- All Tea, No Shadeleaf
						sourceQuests = { 71238 },	-- The Ruby Feast!
						altQuests = { 72258 },	-- Daily Lockout
						provider = { "n", 189479 },	-- Rumiastrasza
						coord = { 61.5, 11.8, VALDRAKKEN },
					}),
					q(67047, {	-- Warm Away These Shivers
						sourceQuests = { 70930 },	-- All Tea, No Shadeleaf
						provider = { "n", 185778 },	-- Lilial Dawnburst
						coord = { 51.7, 62.0, THE_AZURE_SPAN },
						sym = {{ "select", "itemID", 200886 }},	-- Lemon Silverleaf Tea
						groups = {
							objective(1, {	-- 0/12 Coldsnap Sagittate
								provider = { "i", 194550 },	-- Coldsnap Sagittate
							}),
							i(200759),	-- Aruunem Berrytart
							i(200885),	-- Cinna-Cinderbloom Tea
							i(246706, {	-- Elegant Dracthyr's Tea Cup (DECOR!)
								timeline = { ADDED_11_2_7 },
							}),
						},
					}),
					------ Day 2 ------
					q(70932, {	-- The Life of Spice
						sourceQuests = { 67047 },	-- Warm Away These Shivers
						altQuests = { 72258 },	-- Daily Lockout
						provider = { "n", 189479 },	-- Rumiastrasza
						coord = { 61.5, 11.8, VALDRAKKEN },
					}),
					q(67063, {	-- 10,000 Years of Roasting
						sourceQuests = { 70932 },	-- The Life of Spice
						provider = { "n", 189207 },	-- Griftah
						coord = { 25.6, 54.3, THE_WAKING_SHORES },
						groups = {
							objective(1, {	-- 0/30 Spicy Lava Spice
								provider = { "i", 194551 },	-- Spicy Lava Spice
								crs = {
									187785,	-- Surging Magma
									187868,	-- Molten Uprising
									187919,	-- Caldera Stomper
									201154,	-- Surging Magma
								},
							}),
							i(200887),	-- Charred Porter
							i(200888),	-- Coal-Fired Rib Rack
							i(200889),	-- Highly Spiced Haunch
							i(247223, {	-- Roast Riverbeast Platter (DECOR!)
								timeline = { ADDED_11_2_7 },
							}),
						},
					}),
					------ Day 3 ------
					q(70957, {	-- The Sea Out West
						sourceQuests = { 67063 },	-- 10,000 Years of Roasting
						altQuests = { 72258 },	-- Daily Lockout
						provider = { "n", 189479 },	-- Rumiastrasza
						coord = { 61.5, 11.8, VALDRAKKEN },
					}),
					q(67064, {	-- Rambling Delight
						sourceQuests = { 70957 },	-- The Sea Out West
						provider = { "n", 186502 },	-- Sugarbough
						coord = { 28.6, 60.5, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/10 Glimmering Ramblekelp Bulb
								providers = {
									{ "i", 194552 },	-- Glimmering Ramblekelp Bulb
									{ "o", 378056 },	-- Glimmering Ramblekelp
									{ "o", 378351 },	-- Glimmering Ramblekelp
								},
								coords = {
									{ 20.3, 64.3, OHNAHRAN_PLAINS },
									{ 20.4, 62.7, OHNAHRAN_PLAINS },
									{ 20.8, 60.8, OHNAHRAN_PLAINS },
									{ 20.8, 62.7, OHNAHRAN_PLAINS },
									{ 21.1, 65.0, OHNAHRAN_PLAINS },
									{ 21.1, 66.0, OHNAHRAN_PLAINS },
									{ 21.5, 63.1, OHNAHRAN_PLAINS },
									{ 21.6, 66.1, OHNAHRAN_PLAINS },
									{ 21.6, 67.7, OHNAHRAN_PLAINS },
									{ 22.5, 67.7, OHNAHRAN_PLAINS },
									{ 22.6, 68.6, OHNAHRAN_PLAINS },
								},
								cr = 193355,	-- Disturbed Frillfish
							}),
							i(200892),	-- Dragonfruit Punch
							i(200891),	-- Druidic Dreamsalad
							i(200890),	-- Stonetalon Bloom Skewer
						},
					}),
					------ Day 4 ------
					q(70958, {	-- Finest Fungi at the Feast
						sourceQuests = { 67064 },	-- Rambling Delight
						altQuests = { 72258 },	-- Daily Lockout
						provider = { "n", 189479 },	-- Rumiastrasza
						coord = { 61.5, 11.8, VALDRAKKEN },
					}),
					q(67065, {	-- Future-Fresh Fungi
						sourceQuests = { 70958 },	-- Finest Fungi at the Feast
						provider = { "n", 187025 },	-- Warden Captain Sinjoirmi
						coord = { 60.2, 82.2, THALDRASZUS },
						maps = { THE_PRIMALIST_FUTURE },
						groups = {
							objective(2, {	-- 0/7 Time-Blasted Trufflette
								provider = { "n", 193419 },	-- Time-Blasted Trufflette
								coord = { 44.0, 43.8, THE_PRIMALIST_FUTURE },
							}),
							objective(3, {	-- 0/7 Time-Blasted Trufflette
								provider = { "i", 194553 },	-- Time-Blasted Trufflette
							}),
							i(200893),	-- Azsunian Poached Lobster
							i(200895),	-- Fine Taladorian Cheese Platter
							i(200894),	-- Rare Vintage Arcwine
						},
					}),
					------ Day 5 ------
					q(70981, {	-- Savory Seas
						sourceQuests = { 67065 },	-- Future-Fresh Fungi
						altQuests = { 72258 },	-- Daily Lockout
						provider = { "n", 189479 },	-- Rumiastrasza
						coord = { 61.5, 11.8, VALDRAKKEN },
					}),
					q(67066, {	-- Delights to Delve For
						sourceQuests = { 70981 },	-- Savory Seas
						provider = { "n", 186212 },	-- Wayun
						coord = { 7.4, 44.2, THE_AZURE_SPAN },
						sym = {{ "select", "itemID", 200897 }},	-- Venrik's Goat Milk
						groups = {
							objective(1, {	-- 0/1 Savory Deviant Dealfish slain
								provider = { "n", 193079 },	-- Savory Deviant Dealfish
								coord = { 5.0, 46.6, THE_AZURE_SPAN },
							}),
							objective(2, {	-- 0/1 Savory Deviant Dealfish
								provider = { "i", 194554 },	-- Savory Deviant Dealfish
								coord = { 5.0, 46.6, THE_AZURE_SPAN },
								cr = 193083,	-- Hungering Azuretooth
							}),
							i(200896),	-- Captain's Caramelized Catfish
							i(200898),	-- Mantis Shrimp Cocktail
						},
					}),
					------ Day 6 ------
					q(70987, {	-- Hearts of Starch
						sourceQuests = { 67066 },	-- Delights to Delve For
						altQuests = { 72258 },	-- Daily Lockout
						provider = { "n", 189479 },	-- Rumiastrasza
						coord = { 61.5, 11.8, VALDRAKKEN },
					}),
					q(67067, {	-- Navigating the Leapmaize
						sourceQuests = { 70987 },	-- Hearts of Starch
						provider = { "n", 189400 },	-- Meliane Enorath
						coord = { 65.2, 58.0, THE_WAKING_SHORES },
						groups = {
							objective(1, {	-- 0/15 Wild Leapmaize
								provider = { "i", 194555 },	-- Wild Leapmaize
							}),
							i(200900),	-- Fried Emperor Wraps
							i(200899),	-- Seared Sea Mist Noodles
							i(200901),	-- Roquefort-Stuffed Peppers
						},
					}),
					------ Day 7 ------
					q(70988, {	-- The Egg's the Thing
						sourceQuests = { 67067 },	-- Navigating the Leapmaize
						altQuests = { 72258 },	-- Daily Lockout
						provider = { "n", 189479 },	-- Rumiastrasza
						coord = { 61.5, 11.8, VALDRAKKEN },
					}),
					q(67068, {	-- Anything But a Breeze
						sourceQuests = { 70988 },	-- The Egg's the Thing
						provider = { "n", 196161 },	-- Ilana
						coord = { 85.8, 35.2, OHNAHRAN_PLAINS },
						groups = {
							objective(3, {	-- 0/1 Breezehunter Egg
								provider = { "i", 194556 },	-- Breezehunter Egg
							}),
							i(200902),	-- Ravenberry Panacotta Delight
							i(200903),	-- Moira's Choice Espresso
							i(200904),	-- Picante Pomfruit Cake
						},
					}),
					------ Day 8 ------
					q(67071, {	-- What a Long, Sweet Trip It's Been
						sourceQuests = { 67068 },	-- Anything But a Breeze
						altQuests = { 72258 },	-- Daily Lockout
						provider = { "n", 189479 },	-- Rumiastrasza
						coord = { 61.5, 11.8, VALDRAKKEN },
						groups = {
							objective(1, {	-- 0/1 Ruby Recipe Journal VIII
								providers = {
									{ "i", 202013 },	-- Ruby Recipe Journal VIII
									{ "o", 384858 },	-- Chef's Hoard
								},
								coord = { 62.6, 12.5, VALDRAKKEN },
							}),
							--
							i(198132),	-- Recipe: Hoard of Draconic Delicacies (RECIPE!)
						},
					}),
				},
			}),
			------ Dryad Storyline ------
			q(67094, {	-- A Dryad's Work Is Never Done
				sourceQuests = {
					66244,	-- To Valdrakken
					70125,	-- Where is Wrathion? (A)
					69910,	-- Where is Wrathion? (H)
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 192522 },	-- Thalendra
				coord = { 72.8, 66.2, VALDRAKKEN },
			}),
			q(67606, {	-- A Dryadic Remedy
				sourceQuests = { 67094 },	-- A Dryad's Work Is Never Done
				provider = { "n", 192522 },	-- Thalendra
				coord = { 72.8, 66.2, VALDRAKKEN },
				cost = { { "i", 197769, 1 } },	-- 1x Tasty Hatchling's Treat
				groups = {
					title(467, {	-- <Name>, Honorary Dryad
						collectible = false,
					}),
				},
			}),
			q(69937, {	-- Sylvan Succor
				sourceQuests = { 67094 },	-- A Dryad's Work Is Never Done
				provider = { "n", 192522 },	-- Thalendra
				coord = { 72.8, 66.2, VALDRAKKEN },
				timeline = { ADDED_10_0_5 },
				cost = { { "i", 197769, 1 } },	-- 1x Tasty Hatchling's Treat
				isDaily = true,
				groups = {
					title(467, {	-- <Name>, Honorary Dryad
						collectible = false,
					}),
				},
			}),
			q(69939, {	-- Sylvan Succor
				sourceQuests = { 67094 },	-- A Dryad's Work Is Never Done
				provider = { "n", 192522 },	-- Thalendra
				coord = { 72.8, 66.2, VALDRAKKEN },
				timeline = { ADDED_10_0_5 },
				cost = { { "i", 197766, 1 } },	-- 1x Snow in a Cone
				isDaily = true,
				groups = {
					objective(3, {	-- 0/1 Overwrought Otter slain
						provider = { "n", 193580 },	-- Overwrought Otter
						coord = { 44.4, 74.2, VALDRAKKEN },
					}),
					title(467, {	-- <Name>, Honorary Dryad
						collectible = false,
					}),
				},
			}),
			q(69940, {	-- Sylvan Succor
				sourceQuests = { 67094 },	-- A Dryad's Work Is Never Done
				provider = { "n", 192522 },	-- Thalendra
				coord = { 72.8, 66.2, VALDRAKKEN },
				timeline = { ADDED_10_0_5 },
				cost = { { "i", 197767, 1 } },	-- 1x Blubbery Muffin
				isDaily = true,
				groups = {
					objective(3, {	-- 0/1 Anxious Eft slain
						provider = { "n", 193628 },	-- Anxious Eft
						coord = { 59.6, 22.8, VALDRAKKEN },
					}),
					title(467, {	-- <Name>, Honorary Dryad
						collectible = false,
					}),
				},
			}),
			q(69950, {	-- Sylvan Succor
				sourceQuests = { 67094 },	-- A Dryad's Work Is Never Done
				provider = { "n", 192522 },	-- Thalendra
				coord = { 72.8, 66.2, VALDRAKKEN },
				timeline = { ADDED_10_0_5 },
				cost = { { "i", 197768, 1 } },	-- 1x Tasty Hatchling's Treat
				isDaily = true,
				groups = {
					objective(3, {	-- 0/1 Anxious Eft slain
						provider = { "n", 193628 },	-- Anxious Eft
						coord = { 59.6, 22.8, VALDRAKKEN },
					}),
					title(467, {	-- <Name>, Honorary Dryad
						collectible = false,
					}),
				},
			}),
			------ Evoker ------
			q(75408, {	-- Calling All Dracthyr!
				sourceQuests = { 75417 },	-- Symbol of Hope
				provider = { "o", 398674 },	-- Vibrant Flyer
				coord = { 55.1, 40.0, VALDRAKKEN },
				timeline = { ADDED_10_1_0 },
				races = { DRACTHYR_ALLIANCE, DRACTHYR_HORDE },
				classes = { EVOKER },
			}),
			q(73092, {	-- Something Like Family
				sourceQuests = {
					75408,	-- Calling All Dracthyr!
					76597,	-- On New Wings
					73085,	-- Cold Feet
				},
				provider = { "n", 201764 },	-- Talon Scaralesh
				coord = { 23.1, 32.1, VALDRAKKEN },
				timeline = { ADDED_10_1_0 },
				races = { DRACTHYR_ALLIANCE, DRACTHYR_HORDE },
				classes = { EVOKER },
			}),
			q(73086, {	-- Healthy Competition
				sourceQuests = { 73092 },	-- Something Like Family
				provider = { "n", 203325 },	-- Amythora
				coord = { 26.3, 35.9, VALDRAKKEN },
				timeline = { ADDED_10_1_0 },
				races = { DRACTHYR_ALLIANCE, DRACTHYR_HORDE },
				classes = { EVOKER },
			}),
			q(73093, {	-- Empty Chairs
				sourceQuests = { 73086 },	-- Healthy Competition
				provider = { "n", 203629 },	-- Marithos
				coord = { 24.0, 35.8, VALDRAKKEN },
				timeline = { ADDED_10_1_0 },
				races = { DRACTHYR_ALLIANCE, DRACTHYR_HORDE },
				classes = { EVOKER },
				groups = {
					objective(4, {	-- 0/1 Shattered Horn Signet
						providers = {
							{ "i", 204830 },	-- Shattered Horn Signet
							{ "o", 398086 },	-- Shattered Horn Signet
						},
						coord = { 28.3, 33.3, VALDRAKKEN },
					}),
					objective(5, {	-- 0/1 Torn Journal Entry
						providers = {
							{ "i", 204824 },	-- Torn Journal Entry
							{ "o", 398085 },	-- Scrap of Paper
						},
						coord = { 27.3, 33.5, VALDRAKKEN },
					}),
					i(205252),	-- Momento of Rekindled Bonds
				},
			}),
			------ Miscellaneous ------
			q(67007, {	-- Archival Assistance
				provider = { "o", 381687 },	-- Discarded Note
				coord = { 47.8, 46.6, VALDRAKKEN },
			}),
			q(72585, {	-- Open Orientation
					qgs = {
						196499,	-- Therazal <Dragon Isles Emissary>
						199336,	-- Kerazal  <Dragon Isles Emissary>
						-- #if AFTER 10.2.0
						213930,	-- Koszaru
						-- #endif
					},
					coords = {
						{ 50.2, 55.9, VALDRAKKEN },
						{ 76.6, 34.2, THE_WAKING_SHORES },
						-- #if AFTER 10.2.0
						{ 48.0, 58.8, VALDRAKKEN },
						-- #endif
					},
			}),
			q(72354, {	-- The Great Vault
				qgs = {
					196499,	-- Therazal <Dragon Isles Emissary>
					199336,	-- Kerazal <Dragon Isles Emissary>
					213930,	-- Koszaru
				},
				coords = {
					{ 48.0, 59.3, VALDRAKKEN },
					{ 49.9, 56.0, VALDRAKKEN },
				},
				groups = {
					objective(1, {	-- 0/1 Resplendent Gemstone
						provider = { "i", 201793 },	-- Resplendent Gemstone
					}),
				},
			}),
			------ 10.2.6
			q(79448, {	-- Leave No Flightstone Unturned
				provider = { "n", 216449 },	-- Vaskarn
				coord = { 45.5, 55.9, VALDRAKKEN },
				timeline = { ADDED_10_2_6_SEASON_FOUR, REMOVED_11_0_2 },
			}),
			q(79453, {	-- Awakened Crests, Unlimited Possibilities
				sourceQuests = { 79448 },	-- Leave No Flightstone Unturned
				provider = { "n", 216449 },	-- Vaskarn
				coord = { 45.5, 55.9, VALDRAKKEN },
				timeline = { ADDED_10_2_6_SEASON_FOUR, REMOVED_11_0_2 },
				groups = {
					i(212458),	-- Awakened Flightstone
					i(211951),	-- Pouch of Whelpling's Awakened Crests
				},
			}),
			------ 10.2.7
			q(79511, {	-- Identity Crisis
				provider = { "n", 216946 },	-- Chromie
				coord = { 48.5, 60.4, VALDRAKKEN },
				timeline = { ADDED_10_2_7 },
				-- isBreadcrumb = xx, TODO: re-check it
			}),
			q(79512, {	-- Who Are You?
				sourceQuests = { 79511 },	-- Identity Crisis
				provider = { "n", 216945 },	-- Scalecommander Emberthal
				coord = { 29.4, 49.8, VALDRAKKEN },
				timeline = { ADDED_10_2_7 },
				groups = {
					objective(1, {	-- 0/9 Intel gathered
						providers = {
							{ "n", 217078 },	-- Taellyn <Valdrakken Visitor>
							{ "n", 217076 },	-- Doria Ravenblight <Valdrakken Visitor>
							{ "n", 217077 },	-- Stalvin Dawnburst <Valdrakken Visitor>
							{ "n", 217079 },	-- Claretta <Valdrakken Visitor>
							{ "n", 219908 },	-- Netheril Swiftstream <Druid of the Scythe>
							{ "n", 217094 },	-- Orgon Warpchain <Valdrakken Visitor>
							{ "n", 217073 },	-- Pella Keenbluff <Valdrakken Visitor>
							{ "n", 217071 },	-- Leariah Nightspear <Valdrakken Visitor>
							{ "n", 217075 },	-- Varden Claridge <Valdrakken Visitor>
						},
					}),
				},
			}),
			q(79515, {	-- Gather Your Rosebuds
				sourceQuests = { 79512 },	-- Who Are You?
				provider = { "n", 216951 },	-- Kalecgos
				coord = { 29.5, 49.5, VALDRAKKEN },
				timeline = { ADDED_10_2_7 },
				groups = {
					objective(1, {	-- 0/3 Time-touched Daisy
						provider = { "o", 421585 },	-- Time-Touched Daisy
						coord = { 79.1, 54.2, VALDRAKKEN },
					}),
					i(224296, {	-- Basket of Draconic Flowers (QI!)
						i(219283),	-- Obsidian Iris (QI!)
						i(219285),	-- Azure Lily (QI!)
						i(219287),	-- Time-Touched Daisy (QI!)
						i(219288),	-- Viridian Bloom (QI!)
						i(219290),	-- Ruby Blossom (QI!)
					}),
				},
			}),
			q(79514, {	-- Don't Threaten Me With a Good Time
				sourceQuests = { 79512 },	-- Who Are You?
				provider = { "n", 216967 },	-- Scalecommander Cindrethresh
				coord = { 29.6, 49.5, VALDRAKKEN },
				timeline = { ADDED_10_2_7 },
				groups = {
					i(217348),	-- Arcane Residue (QI!)
				},
			}),
			q(79513, {	-- Dragon Isles Adventuring: Being Yourself
				description = AN_INTERVIEW_ONLY_COUNTS_AFTER_YOU_HAVE_COMPLETED_DESCRIPTION,
				sourceQuests = {
					79514,	-- Don't Threaten Me With a Good Time
					79515,	-- Gather Your Rosebuds
				},
				provider = { "n", 216950 },	-- Scalecommander Viridia
				coord = { 29.5, 49.5, VALDRAKKEN },
				maps = { THE_WAKING_SHORES, OHNAHRAN_PLAINS, THE_AZURE_SPAN, THALDRASZUS },
				timeline = { ADDED_10_2_7 },
				groups = {
					objective(2, {	-- 0/1 Scout Santuun interviewed
						provider = { "n", 196734 },	-- Scout Santuun
						coord = { 39.6, 49.6, OHNAHRAN_PLAINS },
					}),
					objective(3, {	-- 0/1 Waywatcher Alvi interviewed
						provider = { "n", 191753 },	-- Waywatcher Alvi
						coords = {
							{ 33.2, 49.4, OHNAHRAN_PLAINS },	-- After completing Alvi's side quests
							{ 54.6, 69.4, THALDRASZUS },
						},
					}),
					objective(4, {	-- 0/1 Hunter Narman interviewed
						provider = { "n", 191924 },	-- Hunter Narman
						coord = { 63.6, 40.4, OHNAHRAN_PLAINS },
					}),
					objective(5, {	-- 0/1 Windsage Dawa interviewed
						provider = { "n", 190192 },	-- Windsage Dawa
						coord = { 62.8, 35.4, OHNAHRAN_PLAINS },
					}),
					objective(6, {	-- 0/1 Zuttiki interviewed
						provider = { "n", 190527 },	-- Zuttiki <Attendant>
						coord = { 49.6, 58.8, THALDRASZUS },
					}),
					objective(7, {	-- 0/1 Gnoll Mon-Ark interviewed
						provider = { "n", 183997 },	-- Gnoll Mon-Ark
						coord = { 12.8, 22.0, THE_AZURE_SPAN },
					}),
					objective(8, {	-- 0/1 Ecologist Tharu interviewed
						provider = { "n", 186428 },	-- Ecologist Tharu
						coord = { 74.4, 42.0, THE_WAKING_SHORES },
					}),
					objective(9, {	-- 0/1 Ecologist Iskha interviewed
						provider = { "n", 186410 },	-- Ecologist Iskha
						coord = { 74.4, 42.0, THE_WAKING_SHORES },
					}),
					i(210469),	-- Personal Tabard
				},
			}),
			q(82762, {	-- Keeping a Close Tabard
				sourceQuests = { 79513 },	-- Dragon Isles Adventuring: Being Yourself
				provider = { "n", 216946 },	-- Chromie
				coord = { 29.6, 49.5, VALDRAKKEN },
				timeline = { ADDED_10_2_7 },
			}),
		}),
		n(QUESTS, sharedData({
			provider = { "n", 194026 },	-- Azley
			coord = { 35.4, 58.8, VALDRAKKEN },
			repeatable = true,
			groups = {
				i(200285),	-- Dragonscale Expedition Insignia [Uncommon]
				i(200288),	-- Maruuk Centaur Insignia [Uncommon]
				i(200287),	-- Iskaara Tuskarr Insignia [Uncommon]
				i(200289),	-- Valdrakken Accord Insignia [Uncommon]
			},
		}, sharedData({
			timeline = { ADDED_10_0_7 },
		}, {
			------ Repeatables ------
			q(75164, {	-- In Need of Primal Foci
				cost = { { "i", 200686, 2 } },	-- 2x Primal Focus
			}),
			q(75166, {	-- In Need of Many Primal Foci
				cost = { { "i", 200686, 10 } },	-- 10x Primal Focus
			}),
			q(75165, {	-- In Need of Concentrated Primal Foci
				cost = { { "i", 190455, 1 } },	-- 1x Concentrated Primal Focus
			}),
			q(75167, {	-- In Need of Many Concentrated Primal Foci
				cost = { { "i", 190455, 10 } },	-- 10x Concentrated Primal Focus
			}),
		}))),
		n(QUESTS, sharedData({
				isWeekly = true,
			}, {
			q(76122, {	-- Fighting Is Its Own Reward
				provider = { "n", 189973 },	-- Kemora
				coord = { 35.0, 28.1, VALDRAKKEN },
				timeline = { ADDED_10_1_0 },
				sym = {{ "select", "itemID",
					200285,	-- Dragonscale Expedition Insignia [Uncommon]
					200288,	-- Maruuk Centaur Insignia [Uncommon]
					200287,	-- Iskaara Tuskarr Insignia [Uncommon]
					200289,	-- Valdrakken Accord Insignia [Uncommon]
				}},
				groups = {
					i(206135),	-- Heroic Dungeon Delver's Trophy Chest
					i(206136),	-- Heroic Dungeon Delver's Trophy Crest
					------ Reputation ------
					i(205365),	-- Loamm Niffen Insignia [Uncommon]
				},
			}),
			q(66867, {	-- Relic Recovery: Algeth'ar Academy
				provider = { "n", 191957 },	-- Theldren
				coord = { 35.1, 27.5, VALDRAKKEN },
				timeline = { ADDED_10_0_2, REMOVED_10_1_0 },
				groups = {
					objective(1, {	-- 0/1 Headteacher's Ledger
						provider = { "i", 193405 },	-- Headteacher's Ledger
						crs = {
							189670,	-- Headmaster
							190609,	-- Echo of Doragosa
						},
					}),
				},
			}),
			q(66864, {	-- Relic Recovery: Brackenhide Hollow
				provider = { "n", 191958 },	-- Theldren
				coord = { 35.1, 27.5, VALDRAKKEN },
				timeline = { ADDED_10_0_2, REMOVED_10_1_0 },
				groups = {
					objective(1, {	-- 0/1 Decatriarch's Fetish
						providers = {
							{ "i", 193402 },	-- Decatriarch's Fetish
							{ "o", 380834 },	-- Decay Tainted Chest
						},
						cr = 186121,	-- Decatriarch Wratheye
					}),
				},
			}),
			q(66866, {	-- Relic Recovery: Halls of Infusion
				provider = { "n", 191957 },	-- Theldren
				coord = { 35.1, 27.5, VALDRAKKEN },
				timeline = { ADDED_10_0_2, REMOVED_10_1_0 },
				groups = {
					objective(1, {	-- 0/1 Core of Aqueous Corruption
						provider = { "i", 193404 },	-- Core of Aqueous Corruption
						cr = 189729,	-- Primal Tsunami
					}),
				},
			}),
			q(66860, {	-- Relic Recovery: Legacy of Tyr
				provider = { "n", 191958 },	-- Theldren
				coord = { 35.1, 27.5, VALDRAKKEN },
				timeline = { ADDED_10_0_2, REMOVED_10_1_0 },
				groups = {
					objective(1, {	-- 0/1 Hourglass of Shifting Sands
						providers = {
							{ "i", 193395 },	-- Hourglass of Shifting Sands
							{ "o", 377461 },	-- Time-Warped Treasure
						},
						crs = {
							184125,	-- Chrono-Lord Deios
							191220,	-- Chrono-Lord Deios
						},
					}),
				},
			}),
			q(66861, {	-- Relic Recovery: Neltharus
				provider = { "n", 191958 },	-- Theldren
				coord = { 35.1, 27.5, VALDRAKKEN },
				timeline = { ADDED_10_0_2, REMOVED_10_1_0 },
				groups = {
					objective(1, {	-- 0/1 Spellbound Musken-Hide Satchel
						provider = { "i", 193396 },	-- Spellbound Musken-Hide Satchel
						cr = 189901,	-- Warlord Sargha
					}),
				},
			}),
			q(66865, {	-- Relic Recovery: The Azure Vault
				provider = { "n", 191957 },	-- Theldren
				coord = { 35.1, 27.5, VALDRAKKEN },
				timeline = { ADDED_10_0_2, REMOVED_10_1_0 },
				groups = {
					objective(1, {	-- 0/1 Crystalline Focus
						provider = { "i", 193403 },	-- Crystalline Focus
						cr = 186738,	-- Umbrelskul
					}),
				},
			}),
			q(66863, {	-- Relic Recovery: The Nokhud Offensive
				provider = { "n", 191957 },	-- Theldren
				coord = { 35.1, 27.5, VALDRAKKEN },
				timeline = { ADDED_10_0_2, REMOVED_10_1_0 },
				groups = {
					objective(1, {	-- 0/1 Bloodstained Musken-hide Greatbelt
						provider = { "i", 193401 },	-- Bloodstained Musken-hide Greatbelt
						cr = 186151,	-- Balakar Khan
					}),
				},
			}),
			q(66862, {	-- Relic Recovery: Ruby Life Pools
				provider = { "n", 191957 },	-- Theldren
				coord = { 35.1, 27.5, VALDRAKKEN },
				timeline = { ADDED_10_0_2, REMOVED_10_1_0 },
				groups = {
					objective(1, {	-- 0/1 Kyrakka's Fangs
						provider = { "i", 193397 },	-- Kyrakka's Fangs
						crs = {
							190484,	-- Kyrakka
							193435,	-- Kyrakka
							199790,	-- Kyrakka
						},
					}),
				},
			}),
			q(66875, {	-- Preserving the Past: Algeth'ar Academy
				provider = { "n", 189973 },	-- Kemora
				coord = { 35.0, 28.1, VALDRAKKEN },
				timeline = { ADDED_10_0_2, REMOVED_10_1_0 },
				groups = {
					objective(1, {	-- 0/1 Dreamwisp of Entangled Memories
						provider = { "i", 193417 },	-- Dreamwisp of Entangled Memories
						crs = {
							189670,	-- Headmaster
							190609,	-- Echo of Doragosa
						},
					}),
				},
			}),
			q(66872, {	-- Preserving the Past: Brackenhide Hollow
				provider = { "n", 189973 },	-- Kemora
				coord = { 35.0, 28.1, VALDRAKKEN },
				timeline = { ADDED_10_0_2, REMOVED_10_1_0 },
			}),
			q(66874, {	-- Preserving the Past: Halls of Infusion
				provider = { "n", 189973 },	-- Kemora
				coord = { 35.0, 28.1, VALDRAKKEN },
				timeline = { ADDED_10_0_2, REMOVED_10_1_0 },
				groups = {
					objective(1, {	-- 0/1 Holographic Distributor
						provider = { "i", 193416 },	-- Holographic Distributor
						cr = 189729,	-- Primal Tsunami
					}),
				},
			}),
			q(66868, {	-- Preserving the Past: Legacy of Tyr
				provider = { "n", 189973 },	-- Kemora
				coord = { 35.0, 28.1, VALDRAKKEN },
				timeline = { ADDED_10_0_2, REMOVED_10_1_0 },
				groups = {
					objective(1, {	-- 0/1 Time-Lost Curio
						providers = {
							{ "i", 193409 },	-- Time-Lost Curio
							{ "o", 377461 },	-- Time-Warped Treasure
						},
						crs = {
							184125,	-- Chrono-Lord Deios
							191220,	-- Chrono-Lord Deios
						},
					}),
				},
			}),
			q(66869, {	-- Preserving the Past: Neltharus
				provider = { "n", 189973 },	-- Kemora
				coord = { 35.0, 28.1, VALDRAKKEN },
				timeline = { ADDED_10_0_2, REMOVED_10_1_0 },
			}),
			q(66870, {	-- Preserving the Past: Ruby Life Pools
				provider = { "n", 189973 },	-- Kemora
				coord = { 35.0, 28.1, VALDRAKKEN },
				timeline = { ADDED_10_0_2, REMOVED_10_1_0 },
				groups = {
					objective(1, {	-- 0/1 Primal-Infused Dragon Egg
						provider = { "i", 193412 },	-- Primal-Infused Dragon Egg
						crs = {
							190484,	-- Kyrakka
							193435,	-- Kyrakka
							199790,	-- Kyrakka
						},
					}),
				},
			}),
			q(66873, {	-- Preserving the Past: The Azure Vault
				provider = { "n", 189973 },	-- Kemora
				coord = { 35.0, 28.1, VALDRAKKEN },
				timeline = { ADDED_10_0_2, REMOVED_10_1_0 },
				groups = {
					objective(1, {	-- 0/1 Sindragosa's Records
						provider = { "i", 193415 },	-- Sindragosa's Records
						cr = 186738,	-- Umbrelskul
					}),
				},
			}),
			q(66871, {	-- Preserving the Past: The Nokhud Offensive
				provider = { "n", 189973 },	-- Kemora
				coord = { 35.0, 28.1, VALDRAKKEN },
				timeline = { ADDED_10_0_2, REMOVED_10_1_0 },
				groups = {
					objective(1, {	-- 0/1 Plume of the Sky Mother
						provider = { "i", 193413 },	-- Plume of the Sky Mother
						cr = 186151,	-- Balakar Khan
					}),
				},
			}),
		})),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.DF, {
	m(DRAGON_ISLES, {
		m(VALDRAKKEN, {
			n(QUESTS, {
				q(72596),	-- After Open Orientation (spellID 396185)
				q(69935),	-- triggered with 'A Dryadic Remedy' (questID 67606 & 69937) (spellID 381859)
				q(72011),	-- triggers when accepting 'The Ruby Feast!' (questID 71238) (spellID 391778 & 377492)
				q(72009),	-- triggered with 'Warm Away These Shivers' (questID 67047) (spellID 377492 & 377494 & 377495 & 377496 & 377497 & 377498 & 377499 & 391779)
				q(72258, {name = "Ruby Feast Daily Lockout",isDaily = true}),	-- daily lockout of Ruby Feast quest progression (spellID 393805)
				q(67055),	-- triggered with 'Warm Away These Shivers' (questID 67047) (spellID 377492)
				q(67056),	-- triggered after '10,000 Years of Roasting' (questID 67063) (spellID 377494)
				q(67057),	-- triggered after 'Rambling Delight' (questID 67064) (spellID 377495)
				q(67058),	-- triggered after 'Future-Fresh Fungi' (questID 67065) (spellID 377496)
				q(67059),	-- triggered after 'Delights to Delve For' (questID 67066) (spellID 377497)
				q(67060),	-- triggered after 'Navigating the Leapmaize' (questID 67067) (spellID 377498)
				q(67061),	-- triggered after 'Anything But a Breeze' (questID 67068) (spellID 377499)
				q(72010),	-- triggered after 'What a Long, Sweet Trip It's Been' (questID 67071) (spellID 391779)
				q(65041),	-- Talked with Scalecommanders Cindretresh and Azurathel (spellID 388943)
				hqt(79652, {timeline = {ADDED_10_2_5}}),	-- 'Stay awhile and listen' with Kalecgos and Khadgar
				hqt(79632, {timeline = {ADDED_10_2_5}}),	-- 'Stay awhile and listen' with Wrathion and Sabellian
				hqt(79666, {timeline = {ADDED_10_2_5}}),	-- 'Stay awhile and listen' with Master Mathias Shaw
				hqt(79668, {timeline = {ADDED_10_2_5}}),	-- 'Stay awhile and listen' with Scalecommander Emberthal
				q(82833, {timeline = {ADDED_10_2_7}}),	-- triggered after turn in questID 79513 (Dragon Isles Adventuring: Being Yourself)
			}),
		}),
	}),
}));
