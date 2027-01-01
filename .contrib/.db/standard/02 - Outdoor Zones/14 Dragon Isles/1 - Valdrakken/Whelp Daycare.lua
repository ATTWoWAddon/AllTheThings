---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

local WHELP_DAYCARE = createHeader({
	readable = "Little Scales Daycare",
	constant = "WHELP_DAYCARE",
	export = true,
	icon =
		-- #if CLASSIC_ANNIVERSARY
		134156,	-- INV_Misc_Head_Dragon_Bronze
		-- #else
		3846202,
		-- #endif
	text = {
		en = "Little Scales Daycare",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		ru = "Драконьи ясли",
		cn = "幼鳞日托所",
		tw = "幼鱗托育所",
	},
});

maproot(DRAGON_ISLES, VALDRAKKEN, {
	timeline = { ADDED_10_0_2_LAUNCH },
	groups = {
		n(WHELP_DAYCARE, {
			timeline = { ADDED_10_1_5 },
			groups = {
				n(ACHIEVEMENTS, {
					ach(17782, {	-- Daycare Derby
						i(197961),	-- Whelps on Strings (TOY!)
						crit(59192, {	-- Runaway Rusziona
							sourceQuests = { 74488 },	-- Runaway Rusziona
						}),
						crit(59194, {	-- Zaleth on the Go
							sourceQuests = { 74490 },	-- Zaleth on the Go
						}),
						crit(59193, {	-- Zhoomsa
							sourceQuests = { 74489 },	-- Zhoomsa
						}),
						crit(59195, {	-- Pole Position Posidriss
							sourceQuests = { 74491 },	-- Pole Position Posidriss
						}),
						crit(59196, {	-- Blistering Belastrasza
							sourceQuests = { 74492 },	-- Blistering Belastrasza
						}),
					}),
					ach(18383, {	-- Hey Nanny Nanny
						title(510),	-- Whelptender <Name>
						crit(60127, {	-- Rusziona
							sourceQuests = { 72461 },	-- Anatidaephobia
						}),
						crit(60128, {	-- Belastrasza
							sourceQuests = { 72995 },	-- Patience, Please
						}),
						crit(60129, {	-- Zhusadormu
							sourceQuests = { 73002 },	-- Temporal Immunity
						}),
						crit(60130, {	-- Zalethgos
							sourceQuests = { 73009 },	-- Sight Isn't Everything
						}),
						crit(60131, {	-- Posidriss
							sourceQuests = { 73016 },	-- Hibernation
						}),
					}),
					ach(18384, {	-- Whelp, There It Is
						i(205165),	-- Axel (PET!)
						crit(60132, {	-- A Wealth of Whelp Snacks
							sourceQuests = { 73119 },	-- A Wealth of Whelp Snacks
						}),
						crit(60133, {	-- Appetizing Aftermath
							sourceQuests = { 73120 },	-- Appetizing Aftermath
						}),
						crit(60134, {	-- Hoard Behavior
							sourceQuests = { 73124 },	-- Hoard Behavior
						}),
						crit(60135, {	-- Arts and Crafts and Baths
							sourceQuests = { 73126 },	-- Arts and Crafts and Baths
						}),
						crit(60136, {	-- Off the Page
							sourceQuests = { 73128 },	-- Off the Page
						}),
						crit(60137, {	-- Fowl Runic Scribblings
							sourceQuests = { 73130 },	-- Fowl Runic Scribblings
						}),
						crit(60138, {	-- Dignified Disguises
							sourceQuests = { 73131 },	-- Dignified Disguises
						}),
						crit(60139, {	-- Scanning the Stacks
							sourceQuests = { 73132 },	-- Scanning the Stacks
						}),
						crit(60140, {	-- Cozy Camouflage
							sourceQuests = { 73133 },	-- Cozy Camouflage
						}),
						crit(60141, {	-- Eternal Escapades
							sourceQuests = { 73134 },	-- Eternal Escapades
						}),
						crit(60142, {	-- Obsidian Obfuscation
							sourceQuests = { 73135 },	-- Obsidian Obfuscation
						}),
						crit(60143, {	-- Runaway Rusziona
							sourceQuests = { 74488 },	-- Runaway Rusziona
						}),
						crit(60144, {	-- Zhoomsa
							sourceQuests = { 74489 },	-- Zhoomsa
						}),
						crit(60145, {	-- Zaleth on the Go
							sourceQuests = { 74490 },	-- Zaleth on the Go
						}),
						crit(60146, {	-- Pole Position Posidriss
							sourceQuests = { 74491 },	-- Pole Position Posidriss
						}),
						crit(60147, {	-- Blistering Belastrasza
							sourceQuests = { 74492 },	-- Blistering Belastrasza
						}),
					}),
				}),
				n(QUESTS, {
					------ Introduction ------
					q(72664, {	-- Eggs in Abundance
						providers = {
							{ "n", 197478 },	-- Herald Flaps <Valdrakken Messenger>
							-- #if AFTER 10.2.0
							{ "n", 214121 },	-- Herald Flaps <Valdrakken Messenger>
							-- #endif
						},
						-- #if AFTER 10.2.0
						coords = {
							-- #if AFTER 10.2.6
							{ 45.4, 55.2, VALDRAKKEN },
							-- #endif
							{ 13.0, 58.5, VALDRAKKEN },
						},
						-- #endif
						maps = {
							THE_WAKING_SHORES,
							-- #if BEFORE 10.2.6
							OHNAHRAN_PLAINS, THE_AZURE_SPAN, THALDRASZUS, VALDRAKKEN, ZARALEK_CAVERN,
							-- #endif
						},
						groups = { spell(419215) },	-- Unlock the Whelp Daycare
					}),
					q(72665, {	-- Whelptender's Wisdom
						sourceQuests = { 72664 },	-- Eggs in Abundance
						provider = { "n", 187130 },	-- Amella
						coord = { 62.2, 73.4, THE_WAKING_SHORES },
					}),
					q(72666, {	-- Daycare Director Agapanthus
						sourceQuests = { 72665 },	-- Whelptender's Wisdom
						provider = { "n", 191881 },	-- Lasztak
						coord = { 55.1, 63.6, THE_WAKING_SHORES },
					}),
					q(73021, {	-- A Lesson in Responsibility
						sourceQuests = { 72666 },	-- Daycare Director Agapanthus
						provider = { "n", 182082 },	-- Agapanthus
						coord = { 13.3, 57.2, VALDRAKKEN },
						groups = {
							objective(1, {	-- 0/1 Stuffed Doll
								provider = { "i", 203445 },	-- Stuffed Doll
							}),
							objective(2, {	-- 0/1 Decorative Shrubbery
								providers = {
									{ "i", 203451 },	-- Decorative Shrubbery
									{ "o", 386238 },	-- Decorative Shrubbery
								},
							}),
							objective(3, {	-- 0/1 Soothing Incense
								provider = { "i", 203446 },	-- Soothing Incense
							}),
							objective(4, {	-- 0/3 Habitat pieces placed
								providers = {
									{ "o", 386239 },	-- Decorative Shrubbery
									{ "o", 386237 },	-- Stuffed Doll
									{ "o", 386240 },	-- Homely Incense
								},
								coords = {
									{ 11.3, 53.9, VALDRAKKEN },
									{ 11.4, 53.7, VALDRAKKEN },
									{ 11.3, 53.8, VALDRAKKEN },
								},
							}),
						},
					}),
					q(72668, {	-- A Nurturing Environment
						sourceQuests = { 72666 },	-- Daycare Director Agapanthus
						provider = { "n", 182082 },	-- Agapanthus
						coord = { 13.3, 57.2, VALDRAKKEN },
						groups = {
							objective(2, {	-- 0/3 Sand cleared
								provider = { "o", 384967 },	-- Lost Sand
								coord = { 14.0, 61.9, VALDRAKKEN },
							}),
							objective(3, {	-- 0/6 Hungry Crawler slain
								provider = { "n", 200482 },	-- Hungry Crawler
								coord = { 11.4, 62.8, VALDRAKKEN },
							}),
						},
					}),
					q(72667, {	-- Snack Run
						sourceQuests = { 72666 },	-- Daycare Director Agapanthus
						provider = { "n", 182082 },	-- Agapanthus
						coord = { 13.3, 57.2, VALDRAKKEN },
						groups = {
							objective(1, {	-- 0/1 Wheel of Whelpwhisper Brie
								provider = { "i", 203433 },	-- Wheel of Whelpwhisper Brie
							}),
							objective(2, {	-- 0/1 Bag of Spicy Pet Snacks
								provider = { "i", 203432 },	-- Bag of Spicy Pet Snacks
							}),
							objective(3, {	-- 0/1 Box of Leapmaize Crackers
								provider = { "i", 203443 },	-- Box of Leapmaize Crackers
							}),
							objective(5, {	-- 0/1 Box of Leapmaize Crackers
								provider = { "i", 203386 },	-- Box of Leapmaize Crackers
							}),
							objective(6, {	-- 0/1 Bag of Spicy Pet Snacks
								provider = { "i", 202266 },	-- Bag of Spicy Pet Snacks
							}),
							objective(7, {	-- 0/1 Wheel of Whelpwhisper Brie
								provider = { "i", 202265 },	-- Wheel of Whelpwhisper Brie
							}),
						},
					}),
					------ Obsidian Whelp ------
					------ Day 1 ------
					q(72454, {	-- The Obsidian Hatchling
						sourceQuests = {
							73021,	-- A Lesson in Responsibility
							72668,	-- A Nurturing Environment
							72667,	-- Snack Run
						},
						provider = { "n", 199259 },	-- Lasztak
						coord = { 13.3, 57.5, VALDRAKKEN },
					}),
					q(72455, {	-- Warmth and Comfort
						sourceQuests = {
							73021,	-- A Lesson in Responsibility
							72668,	-- A Nurturing Environment
							72667,	-- Snack Run
						},
						provider = { "n", 199259 },	-- Lasztak
						coord = { 13.3, 57.5, VALDRAKKEN },
						maps = { THE_WAKING_SHORES },
						groups = {
							objective(1, {	-- 0/5 Warmed Coal
								providers = {
									{ "i", 202286 },	-- Warmed Coal
									{ "o", 406345 },	-- Pile of Coal
								},
								coord = { 35.5, 68.6, THE_WAKING_SHORES },
							}),
							objective(2, {	-- 0/1 Obsidian Gemstone
								provider = { "i", 202288 },	-- Obsidian Gemstone
							}),
							objective(3, {	-- 0/1 Crystalline Shell
								providers = {
									{ "i", 202292 },	-- Crystalline Shell
									{ "o", 406345 },	-- Pile of Coal
								},
								coord = { 35.5, 68.6, THE_WAKING_SHORES },
							}),
						},
					}),
					------ Day 2 ------
					q(72457, {	-- A Home-Cooked Meal
						sourceQuests = {
							72454,	-- The Obsidian Hatchling
							72455,	-- Warmth and Comfort
						},
						provider = { "n", 199259 },	-- Lasztak
						coord = { 13.3, 57.5, VALDRAKKEN },
						groups = {
							objective(1, {	-- 0/1 Roast Duck Delight
								cost = {{ "i", 197790, 1 }},	-- Roast Duck Delight
							}),
						},
					}),
					q(72458, {	-- Tag, You're Anxious
						sourceQuests = { 72457 },	-- A Home-Cooked Meal
						provider = { "n", 182082 },	-- Agapanthus
						coord = { 13.3, 57.2, VALDRAKKEN },
						groups = {
							objective(1, {	-- 0/1 Tag started with Obsidian Hatchling
								provider = { "n", 200466 },	-- Obsidian Hatchling
								coord = { 11.4, 57.4, VALDRAKKEN },
							}),
							objective(2, {	-- 0/1 Hatchling chased to nest
								provider = { "n", 201645 },	-- Obsidian Hatchling
								coord = { 11.4, 57.4, VALDRAKKEN },
							}),
						},
					}),
					------ Day 3 ------
					q(72459, {	-- What's a Duck?
						sourceQuests = { 72458 },	-- Tag, You're Anxious
						provider = { "n", 182082 },	-- Agapanthus
						coord = { 13.3, 57.2, VALDRAKKEN },
						groups = {
							objective(1, {	-- 0/5 Bluebill Waddler slain with Rusziona
								provider = { "i", 202293 },	-- Rusziona's Whistle
							}),
						},
					}),
					------ Day 4 ------
					q(72460, {	-- A Solid Pet
						sourceQuests = { 72459 },	-- What's a Duck?
						provider = { "n", 182082 },	-- Agapanthus
						coord = { 13.3, 57.2, VALDRAKKEN },
						groups = {
							i(205232),	-- Iggy (PET) [Didn't get item. Insta Learned him...]
						},
					}),
					q(72461, {	-- Anatidaephobia
						sourceQuests = { 72460 },	-- A Solid Pet
						provider = { "n", 199259 },	-- Lasztak
						coord = { 13.3, 57.5, VALDRAKKEN },
						groups = {
							i(206682),	-- Rusziona (PET!)
						},
					}),
					------ Ruby Whelp ------
					------ Day 1 ------
					q(72989, {	-- The Ruby Hatchling
						sourceQuests = { 72461 },	-- Anatidaephobia
						provider = { "n", 199259 },	-- Lasztak
						coord = { 13.3, 57.5, VALDRAKKEN },
					}),
					q(72990, {	-- Crimson Comfort
						sourceQuests = { 72989 },	-- The Ruby Hatchling
						provider = { "n", 199259 },	-- Lasztak
						coord = { 13.3, 57.5, VALDRAKKEN },
						groups = {
							objective(1, {	-- 0/2 Bolt of Ruby Cloth
								providers = {
									{ "i", 204869 },	-- Bolt of Ruby Cloth
									{ "o", 398664 },	-- Bolt of Ruby Cloth
								},
							}),
							objective(2, {	-- 0/3 Soft Peafowl Down
								provider = { "i", 203712 },	-- Soft Peafowl Down
								crs = {
									192383,	-- Iridescent Peafowl
									192550,	-- Iridescent Peafowl
									199246,	-- Academy Peafowl
								},
							}),
							objective(3, {	-- 0/1 Lasztak's Thread Order
								provider = { "i", 204870 },	-- Lasztak's Thread Order
								crs = {
									192383,	-- Iridescent Peafowl
									192550,	-- Iridescent Peafowl
									199246,	-- Academy Peafowl
								},
							}),
							objective(4, {	-- 0/1 Crimson Cushion
								provider = { "i", 202697 },	-- Crimson Cushion
							}),
						},
					}),
					------ Day 2 ------
					q(72991, {	-- Warm Dragonfruit Pie
						sourceQuests = {
							72989,	-- The Ruby Hatchling
							72990,	-- Crimson Comfort
						},
						provider = { "n", 199259 },	-- Lasztak
						coord = { 13.3, 57.5, VALDRAKKEN },
						maps = { THE_WAKING_SHORES },
						groups = {
							objective(1, {	-- 0/5 Ripened Dragonfruit
								provider = { "n", 191296 },	-- Ripened Dragonfruit
								coord = { 60.2, 65.8, THE_WAKING_SHORES },
							}),
							objective(2, {	-- 0/1 Pre-Made Pie Crust
								provider = { "i", 204868 },	-- Pre-Made Pie Crust
							}),
							objective(3, {	-- 0/1 Dragonfruit Pie
								provider = { "i", 202693 },	-- Dragonfruit Pie
							}),
							objective(4, {	-- 0/1 Ruby Hatchling fed
								provider = { "i", 193826 },	-- Trusty Dragonkin Rake
							}),
						},
					}),
					q(72992, {	-- You're Playing Wrong!
						sourceQuests = { 72991 },	-- Warm Dragonfruit Pie
						provider = { "n", 199259 },	-- Lasztak
						coord = { 13.3, 57.5, VALDRAKKEN },
						groups = {
							objective(1, {	-- 0/1 Tag started with Ruby Hatchling
								provider = { "n", 200875 },	-- Ruby Hatchling
								coord = { 10.6, 59.0, VALDRAKKEN },
							}),
							objective(2, {	-- 0/1 Hatchling chased to nest
								provider = { "n", 202626 },	-- Ruby Hatchling
								coord = { 15.6, 57.6, VALDRAKKEN },
							}),
						},
					}),
					------ Day 3 ------
					q(72993, {	-- I'm the Boss!
						sourceQuests = { 72992 },	-- You're Playing Wrong!
						provider = { "n", 182082 },	-- Agapanthus
						coord = { 13.3, 57.2, VALDRAKKEN },
						maps = { THALDRASZUS },
						groups = {
							objective(1, {	-- 0/1 Report to Belastrasza
								provider = { "n", 199990 },	-- Belastrasza
								coord = { 10.6, 59.0, VALDRAKKEN },
							}),
							objective(2, {	-- 0/5 Sweet Snapflower Bulb
								providers = {
									{ "i", 202250 },	-- Sweet Snapflower Bulb
									{ "o", 386078 },	-- Sweet Snapflower
								},
							}),
							objective(3, {	-- 0/1 Lasztak asked
								provider = { "n", 199259 },	-- Lasztak
								coord = { 13.0, 57.4, VALDRAKKEN },
							}),
							objective(4, {	-- 0/2 Studious Whelp asked
								provider = { "n", 195683 },	-- Studious Whelp
								coord = { 9.4, 58.4, VALDRAKKEN },
							}),
							objective(5, {	-- 0/2 Playful Whelp asked
								provider = { "n", 195680 },	-- Playful Whelp
								coord = { 34.6, 61.8, THALDRASZUS },
							}),
							i(203625),	-- Belastrasza's Whistle (QI!)
						},
					}),
					------ Day 4 ------
					q(72994, {	-- A Cavalier Pet
						sourceQuests = { 72993 },	-- I'm the Boss!
						provider = { "n", 182082 },	-- Agapanthus
						coord = { 13.3, 57.2, VALDRAKKEN },
						groups = {
							i(207019),	-- Princess Vorquistrasza (PET!) [Not sure if you actually get item]
						},
					}),
					q(72995, {	-- Patience, Please
						sourceQuests = { 72994 },	-- A Cavalier Pet
						provider = { "n", 199259 },	-- Lasztak
						coord = { 13.3, 57.5, VALDRAKKEN },
						groups = {
							i(206758),	-- Belastrasza (PET!)
						},
					}),
					------ Bronze Whelp ------
					------ Day 1 ------
					q(72996, {	-- The Bronze Hatchling
						sourceQuests = { 72995 },	-- Patience, Please
						provider = { "n", 199259 },	-- Lasztak
						coord = { 13.3, 57.5, VALDRAKKEN },
					}),
					q(72997, {	-- Nothing Like a Sandy Nap
						sourceQuests = { 72996 },	-- The Bronze Hatchling
						provider = { "n", 199259 },	-- Lasztak
						coord = { 13.3, 57.5, VALDRAKKEN },
						groups = {
							objective(1, {	-- 0/5 Soft Sand
								providers = {
									{ "i", 202643 },	-- Soft Sand
									{ "o", 392596 },	-- Pile of Soft Sand
								},
							}),
							objective(2, {	-- 0/1 Whelp's First Hourglass
								provider = { "i", 202644 },	-- Whelp's First Hourglass
							}),
							objective(3, {	-- 0/1 Unused Bowl
								providers = {
									{ "i", 202645 },	-- Unused Bowl
									{ "o", 385992 },	-- Unused Bowl
								},
								coord = { 71.9, 49.8, VALDRAKKEN },
							}),
						},
					}),
					------ Day 2 ------
					q(72998, {	-- Artisanal Aging
						sourceQuests = {
							72996,	-- The Bronze Hatchling
							72997,	-- Nothing Like a Sandy Nap
						},
						provider = { "n", 199259 },	-- Lasztak
						coord = { 13.3, 57.5, VALDRAKKEN },
						groups = {
							objective(1, {	-- 0/1 Temporal Parmesan
								provider = { "i", 201415 },	-- Temporal Parmesan
							}),
							i(201415),	-- Temporal Parmesan
						},
					}),
					q(72999, {	-- Here? There? Everywhere!
						sourceQuests = { 72998 },	-- Artisanal Aging
						provider = { "n", 182082 },	-- Agapanthus
						coord = { 13.3, 57.2, VALDRAKKEN },
						groups = {
							objective(1, {	-- 0/1 Tag started with Bronze Hatchling
								provider = { "n", 200855 },	-- Bronze Hatchling
								coord = { 14.2, 54.8, VALDRAKKEN },
							}),
							objective(2, {	-- 0/1 Hatchling chased to nest
								provider = { "n", 202631 },	-- Bronze Hatchling
								coord = { 12.6, 58.4, VALDRAKKEN },
							}),
						},
					}),
					------ Day 3 ------
					q(73000, {	-- Sneezing Through Time
						sourceQuests = { 72999 },	-- Here? There? Everywhere!
						provider = { "n", 182082 },	-- Agapanthus
						coord = { 13.3, 57.2, VALDRAKKEN },
						groups = {
							objective(2, {	-- 0/1 Zhusadormu found in the Artisan's Market
								provider = { "n", 201636 },	-- Zhusadormu
								coord = { 37.8, 67.4, VALDRAKKEN },
							}),
							objective(3, {	-- 0/1 Zhusadormu found in the Roasted Ram
								provider = { "n", 201633 },	-- Zhusadormu
								coord = { 46.4, 48.0, VALDRAKKEN },
							}),
							objective(4, {	-- 0/1 Zhusadormu found in the Bronze Enclave
								provider = { "n", 201635 },	-- Zhusadormu
								coord = { 80.4, 46.0, VALDRAKKEN },
							}),
							i(203624),	-- Zhusadormu's Whistle (QI!)
						},
					}),
					------ Day 4 ------
					q(73001, {	-- A Scaly Pet
						sourceQuests = { 73000 },	-- Sneezing Through Time
						provider = { "n", 182082 },	-- Agapanthus
						coord = { 13.3, 57.2, VALDRAKKEN },
						groups = {
							objective(2, {	-- 0/3 Bronze Skitterflies captured
								provider = { "n", 207651 },	-- Bronze Skitterfly
								coord = { 46.8, 80.2, VALDRAKKEN },
							}),
							i(205009),	-- Annuna (PET!) [Not sure if you actually get item]
						},
					}),
					q(73002, {	-- Temporal Immunity
						sourceQuests = { 73001 },	-- A Scaly Pet
						provider = { "n", 199259 },	-- Lasztak
						coord = { 13.3, 57.5, VALDRAKKEN },
						groups = {
							i(206971),	-- Zhusadormu (PET!)
						},
					}),
					------ Azure Whelp ------
					------ Day 1 ------
					q(73003, {	-- The Azure Hatchling
						sourceQuests = { 73002 },	-- Temporal Immunity
						provider = { "n", 199259 },	-- Lasztak
						coord = { 13.3, 57.5, VALDRAKKEN },
					}),
					q(73004, {	-- A Scholar's Delight
						sourceQuests = { 73003 },	-- The Azure Hatchling
						provider = { "n", 199259 },	-- Lasztak
						coord = { 13.3, 57.5, VALDRAKKEN },
						maps = { THE_AZURE_SPAN },
						groups = {
							objective(1, {	-- 0/1 Fine-Pointed Quill
								provider = { "i", 202330 },	-- Fine-Pointed Quill
								coord = { 60.6, 24.4, THE_AZURE_SPAN },
								cr = 194414,	-- Snowspine Snuffler
							}),
							objective(2, {	-- 0/1 Awakened Frost
								provider = { "i", 190329 },	-- Awakened Frost
								coord = { 60.6, 24.4, THE_AZURE_SPAN },
								cr = 194414,	-- Snowspine Snuffler
							}),
							objective(3, {	-- 0/1 Blue Dragon Bedtime Story
								provider = { "i", 202332 },	-- Blue Dragon Bedtime Story
							}),
						-- Removed Frost since it duplicates into 50+ things that require Awakened Frost
							-- i(190329),	-- Awakened Frost
						},
					}),
					------ Day 2 ------
					q(73005, {	-- Crystal Nutrition
						sourceQuests = {
							73003,	-- The Azure Hatchling
							73004,	-- A Scholar's Delight
						},
						provider = { "n", 182082 },	-- Agapanthus
						coord = { 13.3, 57.2, VALDRAKKEN },
						groups = {
							objective(1, {	-- 0/6 Bite-Sized Ley Crystal
								providers = {
									{ "i", 202404 },	-- Bite-Sized Ley Crystal
									{ "o", 385941 },	-- Bite-Sized Ley Crystal
								},
							}),
						},
					}),
					q(73006, {	-- Well, Actually...
						sourceQuests = { 73005 },	-- Crystal Nutrition
						provider = { "n", 182082 },	-- Agapanthus
						coord = { 13.3, 57.2, VALDRAKKEN },
						groups = {
							objective(1, {	-- 0/1 Tag started with Azure Hatchling
								provider = { "n", 200767 },	-- Azure Hatchling
								coord = { 9.8, 56.6, VALDRAKKEN },
							}),
							objective(2, {	-- 0/1 Hatchling chased to nest
								provider = { "n", 202570 },	-- Azure Hatchling
								coord = { 12.6, 55.8, VALDRAKKEN },
							}),
						},
					}),
					------ Day 3 ------
					q(73007, {	-- New Lenses
						sourceQuests = { 73006 },	-- Well, Actually...
						provider = { "n", 182082 },	-- Agapanthus
						coord = { 13.3, 57.2, VALDRAKKEN },
						qi = 202409,	-- Zalethgos's Whistle (PQI!)
						groups = {
							objective(2, {	-- 0/3 Glasses tried on
								providers = {
									{ "o", 385955 },	-- Dark Blue Shades
									{ "o", 385960 },	-- Rhinestone Sunglasses
									{ "o", 385959 },	-- Dazzling Spectacles
								},
								coords = {
									{ 30.3, 47.4, VALDRAKKEN },
									{ 30.4, 47.4, VALDRAKKEN },
									{ 30.4, 47.2, VALDRAKKEN },
								},
							}),
						},
					}),
					------ Day 4 ------
					q(73008, {	-- A Scholar's Pet
						sourceQuests = { 73007 },	-- New Lenses
						provider = { "n", 182082 },	-- Agapanthus
						coord = { 13.3, 57.2, VALDRAKKEN },
						groups = {
							i(206973),	-- Pallibrius (PET!) [Not sure if you actually get item]
						},
					}),
					q(73009, {	-- Sight Isn't Everything
						sourceQuests = { 73008 },	-- A Scholar's Pet
						provider = { "n", 199259 },	-- Lasztak
						coord = { 13.3, 57.5, VALDRAKKEN },
						groups = {
							i(206974),	-- Zalethgos (PET!)
						},
					}),
					------ Emerald Whelp ------
					------ Day 1 ------
					q(73010, {	-- The Emerald Hatchling
						sourceQuests = { 73009 },	-- Sight Isn't Everything
						provider = { "n", 199259 },	-- Lasztak
						coord = { 13.3, 57.5, VALDRAKKEN },
					}),
					q(73011, {	-- Home Sweet Dirt
						sourceQuests = { 73010 },	-- The Emerald Hatchling
						provider = { "n", 199259 },	-- Lasztak
						coord = { 13.3, 57.5, VALDRAKKEN },
						groups = {
							objective(1, {	-- 0/5 Loamy Soil
								provider = { "i", 202694 },	-- Loamy Soil
								crs = {
									187545,	-- Vigorous Lasher
									190198,	-- Vigorous Lasher
									194588,	-- Giant Lasher
								},
							}),
							objective(2, {	-- 0/1 Ancient Water
								provider = { "i", 202695 },	-- Ancient Water
								crs = {
									187545,	-- Vigorous Lasher
									190198,	-- Vigorous Lasher
									194588,	-- Giant Lasher
								},
							}),
							objective(3, {	-- 0/1 Comforting Ducky
								provider = { "i", 202696 },	-- Comforting Ducky
							}),
						},
					}),
					------ Day 2 ------
					q(73012, {	-- Hochenblume Harvest
						sourceQuests = {
							73010,	-- The Emerald Hatchling
							73011,	-- Home Sweet Dirt
						},
						provider = { "n", 182082 },	-- Agapanthus
						coord = { 13.3, 57.2, VALDRAKKEN },
						-- groups = {
						-- 	i(191461),	-- Hochenblume
						-- },
						groups = {
							objective(1, {	-- 0/5 Hochenblume
								providers = {
									{ "i", 191461 },	-- Hochenblume
									{ "o", 381209 },	-- Hochenblume
									{ "o", 381214 },	-- Frigid Hochenblume
									{ "o", 381960 },	-- Lush Hochenblume
									{ "o", 382075 },	-- Frozen Herb
								},
								cr = 200738,	-- Kangalo
							}),
						},
					}),
					q(73013, {	-- So... Tired....
						sourceQuests = { 73012 },	-- Hochenblume Harvest
						provider = { "n", 182082 },	-- Agapanthus
						coord = { 13.3, 57.2, VALDRAKKEN },
						groups = {
							objective(1, {	-- 0/1 Tag started with Emerald Hatchling
								provider = { "n", 200873 },	-- Emerald Hatchling
								coord = { 16.0, 54.8, VALDRAKKEN },
							}),
							objective(2, {	-- 0/1 Hatchling chased to nest
								provider = { "n", 202629 },	-- Emerald Hatchling
								coord = { 12.4, 54.4, VALDRAKKEN },
							}),
						},
					}),
					------ Day 3 ------
					q(73014, {	-- A Green Who Can't Sleep?
						sourceQuests = { 73013 },	-- So... Tired....
						provider = { "n", 182082 },	-- Agapanthus
						coord = { 13.3, 57.2, VALDRAKKEN },
						qi = 203621,	-- Posidriss's Whistle (PQI!)
						groups = {
							objective(1, {	-- 0/1 Tell Posidriss a bedtime story
								provider = { "n", 199987 },	-- Posidriss
								coord = { 16.0, 54.8, VALDRAKKEN },
							}),
							objective(2, {	-- 0/1 Acorn Milk
								provider = { "i", 196584 },	-- Acorn Milk
							}),
						},
					}),
					------ Day 4 ------
					q(73015, {	-- A Sleepy Pet
						sourceQuests = { 73014 },	-- A Green Who Can't Sleep?
						provider = { "n", 182082 },	-- Agapanthus
						coord = { 13.3, 57.2, VALDRAKKEN },
						groups = {
							i(206978),	-- Somnius (PET!) [Not sure if you actually get item]
						},
					}),
					q(73016, {	-- Hibernation
						sourceQuests = { 73015 },	-- A Sleepy Pet
						provider = { "n", 182082 },	-- Agapanthus
						coord = { 13.3, 57.2, VALDRAKKEN },
						groups = {
							i(206979),	-- Posidriss (PET!)
						},
					}),
				}),
				n(QUESTS, sharedData({ isDaily = true }, {
					q(73119, {	-- A Wealth of Whelp Snacks
						sourceQuests = { 72459 },	-- What's a Duck?
						provider = { "n", 199259 },	-- Lasztak
						coord = { 13.3, 57.5, VALDRAKKEN },
						groups = {
							objective(1, {	-- 0/1 Wheel of Whelpwhisper Brie
								provider = { "i", 202265 },	-- Wheel of Whelpwhisper Brie
							}),
							objective(2, {	-- 0/1 Bag of Spicy Pet Snacks
								provider = { "i", 202266 },	-- Bag of Spicy Pet Snacks
							}),
							objective(3, {	-- 0/1 Box of Leapmaize Crackers
								provider = { "i", 203386 },	-- Box of Leapmaize Crackers
							}),
						},
					}),
					q(73126, {	-- Arts and Crafts and Baths
						sourceQuests = { 72459 },	-- What's a Duck?
						provider = { "n", 182082 },	-- Agapanthus
						coord = { 13.3, 57.2, VALDRAKKEN },
						groups = {
							objective(2, {	-- 0/6 Paint splatter cleaned
								provider = { "n", 202821 },	-- Paint Splatter
								coord = { 14.0, 58.2, VALDRAKKEN },
							}),
							objective(3, {	-- 0/1 The Stickiness slain
								provider = { "n", 200731 },	-- The Stickiness
								coord = { 10.0, 57.4, VALDRAKKEN },
							}),
						},
					}),
					q(73120, {	-- Appetizing Aftermath
						sourceQuests = { 72459 },	-- What's a Duck?
						provider = { "n", 199259 },	-- Lasztak
						coord = { 13.3, 57.5, VALDRAKKEN },
						groups = {
							objective(2, {	-- 0/3 Sand cleared
								provider = { "o", 386388 },	-- Lost Sand
								coord = { 14.0, 62.0, VALDRAKKEN },
							}),
							objective(3, {	-- 0/6 Hungry Crawler slain
								provider = { "n", 200482 },	-- Hungry Crawler
								coord = { 11.4, 62.8, VALDRAKKEN },
							}),
						},
					}),
					q(74492, {	-- Blistering Belastrasza
						sourceQuests = { 72993 },	-- I'm the Boss!
						provider = { "n", 201443 },	-- Celetiros
						coord = { 13.9, 59.2, VALDRAKKEN },
						groups = {
							objective(1, {	-- 0/1 Start the Race at Celetiros and Complete It
								provider = { "i", 203684 },	-- Silver Timepiece
							}),
						},
					}),
					q(73133, {	-- Cozy Camouflage
						sourceQuests = { 73014 },	-- A Green Who Can't Sleep?
						provider = { "n", 199987 },	-- Posidriss
						coord = { 16.6, 54.8, VALDRAKKEN },
					}),
					q(73131, {	-- Dignified Disguises
						sourceQuests = { 72993 },	-- I'm the Boss!
						provider = { "n", 199990 },	-- Belastrasza
						coord = { 10.7, 59.0, VALDRAKKEN },
					}),
					q(73134, {	-- Eternal Escapades
						sourceQuests = { 73000 },	-- Sneezing Through Time
						provider = { "n", 199986 },	-- Zhusadormu
						coord = { 14.0, 54.7, VALDRAKKEN },
					}),
					q(73130, {	-- Fowl Runic Scribblings
						sourceQuests = { 72459 },	-- What's a Duck?
						provider = { "n", 182082 },	-- Agapanthus
						coord = { 13.3, 57.2, VALDRAKKEN },
						groups = {
							objective(1, {	-- 0/5 Scrawled Rune dispelled
								provider = { "o", 385936 },	-- Scrawled Rune
								coord = { 12.3, 57.7, VALDRAKKEN },
							}),
							objective(2, {	-- 0/1 Ducks Devil slain
								provider = { "n", 200751 },	-- Ducks Devil
								coord = { 12.8, 62.4, VALDRAKKEN },
							}),
							objective(3, {	-- 0/5 Misplaced Toy collected
								provider = { "o", 385935 },	-- Misplaced Toy
								coord = { 9.6, 58.1, VALDRAKKEN },
							}),
						},
					}),
					q(73124, {	-- Hoard Behavior
						sourceQuests = { 72459 },	-- What's a Duck?
						provider = { "n", 182082 },	-- Agapanthus
						coord = { 13.3, 57.2, VALDRAKKEN },
						groups = {
							objective(1, {	-- 0/1 Stuffed Doll
								provider = { "i", 202399 },	-- Stuffed Doll
							}),
							objective(2, {	-- 0/1 Decorative Shrubbery
								providers = {
									{ "i", 202690 },	-- Decorative Shrubbery
									{ "o", 386154 },	-- Decorative Shrubbery
								},
							}),
							objective(3, {	-- 0/1 Soothing Incense
								provider = { "i", 202400 },	-- Soothing Incense
							}),
							objective(4, {	-- 0/3 Habitat pieces placed
								providers = {
									{ "o", 398082 },	-- Homely Incense
									{ "o", 398081 },	-- Decorative Shrubbery
									{ "o", 398083 },	-- Stuffed Doll
								},
								coords = {
									{ 10.9, 54.9, VALDRAKKEN },
									{ 11.2, 53.9, VALDRAKKEN },
									{ 11.5, 53.8, VALDRAKKEN },
								},
							}),
						},
					}),
					q(73135, {	-- Obsidian Obfuscation
						sourceQuests = { 72459 },	-- What's a Duck?
						provider = { "n", 198612 },	-- Rusziona
						coord = { 11.4, 57.2, VALDRAKKEN },
					}),
					q(73128, {	-- Off the Page
						sourceQuests = { 72459 },	-- What's a Duck?
						provider = { "n", 182082 },	-- Agapanthus
						coord = { 13.3, 57.2, VALDRAKKEN },
						groups = {
							objective(1, {	-- 0/3 Stories slain
								providers = {
									{ "n", 200864 },	-- Myrmidon Solek'vosh
									{ "n", 200867 },	-- Osthilde
									{ "n", 200965 },	-- Nixke Voltscroll
									{ "n", 200865 },	-- Void Lord Aurvizk
									{ "n", 200981 },	-- Apiazhus
								},
							}),
						},
					}),
					q(74491, {	-- Pole Position Posidriss
						sourceQuests = { 73014 },	-- A Green Who Can't Sleep?
						provider = { "n", 201443 },	-- Celetiros
						coord = { 13.9, 59.2, VALDRAKKEN },
						groups = {
							objective(1, {	-- 0/1 Start the Race at Celetiros and Complete It
								provider = { "i", 203684 },	-- Silver Timepiece
							}),
						},
					}),
					q(74488, {	-- Runaway Rusziona
						sourceQuests = { 72459 },	-- What's a Duck?
						provider = { "n", 201443 },	-- Celetiros
						coord = { 13.9, 59.2, VALDRAKKEN },
						groups = {
							objective(1, {	-- 0/1 Start the Race at Celetiros and Complete It
								provider = { "i", 203684 },	-- Silver Timepiece
							}),
						},
					}),
					q(73132, {	-- Scanning the Stacks
						sourceQuests = { 73007 },	-- New Lenses
						provider = { "n", 199985 },	-- Zalethgos
						coord = { 9.7, 56.6, VALDRAKKEN },
					}),
					q(74490, {	-- Zaleth on the Go
						sourceQuests = { 73007 },	-- New Lenses
						provider = { "n", 201443 },	-- Celetiros
						coord = { 13.9, 59.2, VALDRAKKEN },
						groups = {
							objective(1, {	-- 0/1 Start the Race at Celetiros and Complete It
								provider = { "i", 203684 },	-- Silver Timepiece
							}),
						},
					}),
					q(74489, {	-- Zhoomsa
						sourceQuests = { 73000 },	-- Sneezing Through Time
						provider = { "n", 201443 },	-- Celetiros
						coord = { 13.9, 59.2, VALDRAKKEN },
						groups = {
							objective(1, {	-- 0/1 Start the Race at Celetiros and Complete It
								provider = { "i", 203684 },	-- Silver Timepiece
							}),
						},
					}),
				})),
				n(QUESTS, sharedData({ isRepeatable = true }, {
					q(77430, {	-- Practice Makes Perfect: Belastrasza
						sourceQuests = { 74492 },	-- Blistering Belastrasza
						provider = { "n", 201443 },	-- Celetiros
						coord = { 13.9, 59.2, VALDRAKKEN },
						groups = {
							objective(1, {	-- 0/1 Complete the Race
								provider = { "i", 203684 },	-- Silver Timepiece
							}),
						},
					}),
					q(77429, {	-- Practice Makes Perfect: Posidriss
						sourceQuests = { 74491 },	-- Pole Position Posidriss
						provider = { "n", 201443 },	-- Celetiros
						coord = { 13.9, 59.2, VALDRAKKEN },
						groups = {
							objective(1, {	-- 0/1 Complete the Race
								provider = { "i", 203684 },	-- Silver Timepiece
							}),
						},
					}),
					q(77426, {	-- Practice Makes Perfect: Rusziona
						sourceQuests = { 74488 },	-- Runaway Rusziona
						provider = { "n", 201443 },	-- Celetiros
						coord = { 13.9, 59.2, VALDRAKKEN },
						groups = {
							objective(1, {	-- 0/1 Complete the Race
								provider = { "i", 203684 },	-- Silver Timepiece
							}),
						},
					}),
					q(77428, {	-- Practice Makes Perfect: Zalethgos
						sourceQuests = { 74490 },	-- Zaleth on the Go
						provider = { "n", 201443 },	-- Celetiros
						coord = { 13.9, 59.2, VALDRAKKEN },
						groups = {
							objective(1, {	-- 0/1 Complete the Race
								provider = { "i", 203684 },	-- Silver Timepiece
							}),
						},
					}),
					q(77427, {	-- Practice Makes Perfect: Zhusadormu
						sourceQuests = { 74489 },	-- Zhoomsa
						provider = { "n", 201443 },	-- Celetiros
						coord = { 13.9, 59.2, VALDRAKKEN },
						groups = {
							objective(1, {	-- 0/1 Complete the Race
								provider = { "i", 203684 },	-- Silver Timepiece
							}),
						},
					}),
				})),
			},
		}),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.DF, {
	m(DRAGON_ISLES, {
		m(VALDRAKKEN, {
			n(WHELP_DAYCARE, {
				timeline = { ADDED_10_1_5 },
				groups = {
					q(77173),	-- I think this is for activating Whelp Care? Or Daily?
					q(76204),	-- After completing Warmth and Comfort [72455], end of day 1 obsidian?
					q(76252),	-- Obsidian Whelp dailies unlock
					q(76253),	-- Ruby Whelping dailies unlock
					q(76254),	-- Bronze Whelp dailies unlock
					q(76255),	-- Azure Whelp dailies unlock
					q(76256),	-- Emerald Whelp dailies unlock
				},
			}),
		}),
	}),
}));
