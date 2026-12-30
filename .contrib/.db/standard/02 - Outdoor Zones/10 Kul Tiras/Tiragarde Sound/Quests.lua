---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local CONTAINS_SOME_GEMS_AS_WELL_DESCRIPTION = createLocalizationString({
	readable = "Contains some gems as well.",
	constant = "CONTAINS_SOME_GEMS_AS_WELL_DESCRIPTION",
	export = true,
	text = {
		en = "Contains some gems as well.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "还包含一些宝石。",
		-- TODO: tw = "",
	},
});
local YOU_MUST_ACCEPT_FOR_KUL_TIRAS_IN_ORDER_DESCRIPTION = createLocalizationString({
	readable = "You must accept For Kul Tiras! in order for this Bonus Objective to become active.",
	constant = "YOU_MUST_ACCEPT_FOR_KUL_TIRAS_IN_ORDER_DESCRIPTION",
	export = true,
	text = {
		en = "You must accept |cffffff9aFor Kul Tiras!|r in order for this Bonus Objective to become active.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "你必须接受|cffffff9a为了库尔提拉斯！|r，此奖励目标才会激活。",
		-- TODO: tw = "",
	},
});
local YOU_MUST_ACCEPT_MAKING_MYSTERIES_IN_ORDER_FOR_DESCRIPTION = createLocalizationString({
	readable = "You must accept Making Mysteries in order for this Bonus Objective to become available.",
	constant = "YOU_MUST_ACCEPT_MAKING_MYSTERIES_IN_ORDER_FOR_DESCRIPTION",
	export = true,
	text = {
		en = "You must accept |cffffff00Making Mysteries|r in order for this Bonus Objective to become available.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "你必须接受|cffffff00制造谜团|r，此奖励目标才会变为可用。",
		-- TODO: tw = "",
	},
});

maproot(KUL_TIRAS, TIRAGARDE_SOUND, {
	timeline = { ADDED_8_0_1 },
	groups = {
		n(QUESTS, {
			q(49523, {	-- A Bad Deal
				sourceQuests = { 49522 },	-- Carentan's Payment
				coord = { 76.8, 85.9, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
			}),
			q(50249, {	-- A Boralus Triple Threat
				sourceQuests = {
					51226,	-- Death From Two Sides
					49733,	-- Patching Up the Rear
				},
				provider = { "n", 133035 },	-- Officer Jovan
				coord = { 81.0, 42.4, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Overseer Howling slain
						provider = { "n", 133021 },	-- Overseer Howling
						coord = { 78.8, 38.8, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/1 Stablemaster Diana slain
						provider = { "n", 133024 },	-- Stablemaster Diana
						coord = { 80.0, 37.4, TIRAGARDE_SOUND },
					}),
					objective(3, {	-- 0/1 Hayden the Madshot slain
						provider = { "n", 133028 },	-- Hayden the Madshot
						coord = { 78.4, 36.8, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(48352, {	-- A Cure from the Sea
				sourceQuests = { 48540 },	-- Aiding the Wharf
				provider = { "n", 125922 },	-- Brother Therold
				coord = { 42.2, 29.3, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Bunch of Seaweed
						providers = {
							{ "i", 152401 },	-- Bunch of Seaweed
							{ "o", 273270 },	-- Harbor Seaweed
						},
					}),
					i(160098),	-- Freebooter Bands
					i(158258),	-- Freebooter Handwraps
					i(158260),	-- Navigator's Grips
					i(160097),	-- Navigator's Wristwraps
					i(160099),	-- Outrigger Bands
					i(158261),	-- Outrigger Handguards
					i(158259),	-- Sea Raider's Handguards
					i(160100),	-- Sea Raider's Shackles
					--
					h(i(161237)),	-- Jambani Bands
					h(i(161239)),	-- Rastari Armbands
					h(i(161238)),	-- Torcalin Bands
					h(i(161236)),	-- Zanchuli Bracers
				},
			}),
			q(49869, {	-- A Desperate Defense
				sourceQuests = { 52431 },	-- No-Landing Zone
				provider = { "n", 141078 },	-- Vigil Hill Refugee
				coord = { 60.9, 59.1, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
			}),
			q(48873, {	-- A Grizzly End
				sourceQuests = { 50544 },	-- The Hunters of Kennings Lodge
				provider = { "n", 127646 },	-- Lord Kennings
				coord = { 75.8, 65.7, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				qi = 152800,	-- Simple Skinning Knife (PQI!)
				groups = {
					objective(1, {	-- 0/6 Monstrous Grizzly skinned
						provider = { "n", 144471 },	-- Monstrous Grizzly
					}),
				},
			}),
			q(48879, {	-- A Hunt for Hawk Eggs
				sourceQuests = { 50544 },	-- The Hunters of Kennings Lodge
				provider = { "n", 127646 },	-- Lord Kennings
				coord = { 75.8, 65.7, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Hawk Egg
						providers = {
							{ "i", 152817 },	-- Hawk Egg
							{ "o", 276485 },	-- Hawk Nest
						},
						coords = {
							{ 75.1, 61.1, TIRAGARDE_SOUND },
							{ 75.4, 62.9, TIRAGARDE_SOUND },
							{ 76.6, 61.4, TIRAGARDE_SOUND },
							{ 76.8, 62.5, TIRAGARDE_SOUND },
						},
					}),
				},
			}),
			q(49716, {	-- A Lesson on Trust
				sourceQuests = {
					51226,	-- Death From Two Sides
					49733,	-- Patching Up the Rear
				},
				provider = { "n", 130375 },	-- Tallis Skyheart
				coord = { 81.0, 42.4, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Marine Identification Badge
						provider = { "i", 156599 },	-- Marine Identification Badge
						coord = { 79.5, 38.5, TIRAGARDE_SOUND },
						crs = {
							130363,	-- Hardened Mutineer
							130364,	-- Mutinous Falconer
							130410,	-- Mutinous Halberdier
						},
					}),
				},
			}),
			q(51151, {	-- A Letter to the League
				provider = { "n", 129956 },	-- Dockmaster Tyndall
				coord = { 65.8, 50.1, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
				groups = {
					i(160574),	-- Sealed Letter (QI!)
				},
			}),
			q(49234, {	-- A Marine Out of Water
				sourceQuests = { 50700 },	-- Drust in Time
				provider = { "n", 130101 },	-- Recruit Brutis
				coord = { 62.9, 29.8, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Awakened Guardian slain
						provider = { "n", 128302 },	-- Awakened Guardian
						coord = { 63.3, 24.1, TIRAGARDE_SOUND },
					}),
					i(158254),	-- Freebooter Grips
					i(158253),	-- Freebooter Pantaloons
					i(158256),	-- Navigator's Mitts
					i(158251),	-- Navigator's Woolies
					i(158252),	-- Outrigger Pants
					i(158257),	-- Outrigger Strikers
					i(158255),	-- Sea Raider's Crushers
					i(158250),	-- Sea Raider's Legguards
					--
					h(i(161249)),	-- Jambani Britches
					h(i(161253)),	-- Rastari Greaves
					h(i(161251)),	-- Torcalin Leggings
					h(i(161246)),	-- Zanchuli Woolies
				},
			}),
			q(55647, {	-- A Quick Ear Hustle
				sourceQuests = { 55646 },	-- The Legend of Mechagon
				provider = { "n", 152578 },	-- Gazlowe
				coord = { 65.6, 64.6, TIRAGARDE_SOUND },
				races = HORDE_ONLY,
			}),
			q(49028, {	-- A Sweater for Rupert
				provider = { "o", 277199 },	-- Weathered Job List
				coord = { 76.1, 65.4, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/2 Sturdy Quill
						provider = { "i", 152986 },	-- Sturdy Quill
						coord = { 68.0, 65.0, TIRAGARDE_SOUND },
						cr = 126991,	-- Guarded Quillrat
					}),
					objective(2, {	-- 0/4 Fuzzy Tail
						provider = { "i", 152988 },	-- Fuzzy Tail
						coord = { 76.5, 61.7, TIRAGARDE_SOUND },
						cr = 126625,	-- Mountain Raccoon
					}),
				},
			}),
			q(50002, {	-- A Very Precious Cargo
				sourceQuests = { 50026 },	-- Save Our Shipmates
				provider = { "n", 123415 },	-- Henry Hardwick
				coord = { 50.2, 37.1, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
			}),
			q(49290, {	-- Aged to Perfection
				sourceQuests = {
					48773,	-- Papers, Please
					48558,	-- The Irontide Crew
				},
				provider = { "n", 128702 },	-- Roko <Wandering Merchant>
				coord = { 79.7, 81.8, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				qi = 153507,	-- Hundred Year Bourbon (PQI!)
			}),
			q(48540, {	-- Aiding the Wharf
				sourceQuests = { 48347 },	-- Anglepoint Wharf
				provider = { "n", 125922 },	-- Brother Therold
				coord = { 42.3, 29.3, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Bundle of Vellum
						providers = {
							{ "i", 152586 },	-- Bundle of Vellum
							{ "o", 273799 },	-- Bundle of Vellum
						},
						coord = { 43.2, 29.7, TIRAGARDE_SOUND },
					}),
					objective(3, {	-- 0/1 Seal Blubber
						providers = {
							{ "i", 152585 },	-- Seal Blubber
							{ "o", 273798 },	-- Jar of Blubber
						},
						coord = { 41.8, 30.0, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(49737, {	-- Air Raid
				sourceQuests = { 49869 },	-- A Desperate Defense
				provider = { "n", 131048 },	-- Lieutenant Tarenfold
				coord = { 56.7, 61.1, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Irontide Skyrider slain
						provider = { "n", 141485 },	-- Irontide Skyrider <Irontide Raiders>
						coord = { 55.8, 59.4, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(49292, {	-- Algae Shakes
				sourceQuests = {
					48352,	-- A Cure from the Sea
					49268,	-- Sharks in the Water
					48348,	-- Stinging Barbs
				},
				provider = { "n", 125922 },	-- Brother Therold
				coord = { 42.2, 29.3, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Nauseated Villagers treated
						providers = {
							{ "n", 128941 },	-- Nauseated Villager
							{ "n", 128979 },	-- Nauseated Villager
						},
						coords = {
							{ 42.6, 27.4, TIRAGARDE_SOUND },
							{ 42.0, 27.2, TIRAGARDE_SOUND },
						},
					}),
					i(153513),	-- Cleansing Tonic (PQI!)
				},
			}),
			q(48080, {	-- An Element of Danger
				sourceQuests = { 48070 },	-- The Norwington Festival
				provider = { "n", 125398 },	-- Harold Beckett
				coord = { 55.4, 24.6, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Rugged Boar Tusk
						provider = { "i", 151913 },	-- Rugged Boar Tusk
						coord = { 56.0, 23.8, TIRAGARDE_SOUND },
						cr = 125347,	-- Mudbrush Boar
					}),
				},
			}),
			q(50542, {	-- An Explosive Opportunity
				provider = { "n", 134509 },	-- Lead Guide Zipwrench
				coord = { 66.6, 49.9, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
			}),
			q(49710, {	-- An Offering of Eggs
				sourceQuests = { 49394 },	-- Hold Still
				provider = { "n", 129170 },	-- Rulf
				coord = { 42.4, 22.6, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/4 Spotted Gryphon Egg
						providers = {
							{ "i", 155828 },	-- Spotted Gryphon Egg
							{ "o", 278777 },	-- Spotted Gryphon Egg
						},
						coords = {
							{ 44.1, 19.6, TIRAGARDE_SOUND },
							{ 44.6, 18.2, TIRAGARDE_SOUND },
							{ 45.7, 17.1, TIRAGARDE_SOUND },
							{ 45.8, 18.5, TIRAGARDE_SOUND },
						},
					}),
				},
			}),
			q(50349, {	-- An Overrun Mine
				provider = { "n", 133550 },	-- Junior Miner Joe
				coord = { 75.6, 50.6, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
			}),
			q(48347, {	-- Anglepoint Wharf
				provider = { "o", 281718 },	-- HELP WANTED
				coord = { 53.0, 28.3, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
			}),
			q(49260, {	-- Backup While I Pack Up
				sourceQuests = { 49225 },	-- Chasing the Leader
				provider = { "n", 128349 },	-- Hilde Firebreaker
				coord = { 58.7, 37.7, 1171 },	-- Gol Thovas
				races = ALLIANCE_ONLY,
			}),
			q(50110, {	-- Bearers of Bad News
				sourceQuests = {
					49736,	-- For Kul Tiras!
					49740,	-- Cease Fire!
					49741,	-- Righteous Retribution
				},
				provider = { "n", 142393 },	-- Taelia
				coord = { 56.5, 61.3, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Galeheart mounted
						provider = { "n", 142407 },	-- Galeheart
						coord = { 56.4, 61.2, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(48004, {	-- Beginner Equitation
				sourceQuests = { 48005 },	-- Be Our Guest
				provider = { "n", 124802 },	-- Lord Aldrius Norwington
				coord = { 51.6, 27.3, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Mount Cooper
						provider = { "n", 127718 },	-- Cooper
						coord = { 51.6, 26.2, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/6 Gnoll targets jabbed
						provider = { "n", 127650 },	-- Target
					}),
					objective(3, {	-- 0/2 Paper Zeppelin shot down
						provider = { "n", 127708 },	-- Paper Zeppelin
						coord = { 50.8, 27.0, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(48005, {	-- Be Our Guest
				sourceQuests = { 48003 },	-- The Lord's Behest
				provider = { "n", 124802 },	-- Lord Aldrius Norwington
				coord = { 51.6, 27.3, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
			}),
			q(49036, {	-- Best in Show
				sourceQuests = {
					48089,	-- Mountain Sounds
					48088,	-- No Party Like a Trogg Party
				},
				provider = { "n", 124802 },	-- Lord Aldrius Norwington
				coord = { 51.6, 27.2, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Mount Cooper
						provider = { "n", 127718 },	-- Cooper
						coord = { 51.6, 26.2, TIRAGARDE_SOUND },
					}),
					i(158220),	-- Cooper's Horseshoe
				},
			}),
			q(48009, {	-- Betrayal of the Guard
				sourceQuests = {
					48355,	-- Evacuate the Premises
					48354,	-- Tainted Shipments
				},
				provider = { "n", 126308 },	-- Keegan Alby
				coord = { 39.5, 26.6, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Mind-addled Enforcer slain
						provider = { "n", 126170 },	-- Mind-addled Enforcer
						coord = { 39.0, 27.2, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(49418, {	-- Big Boss
				sourceQuests = { 49417 },	-- Roughneck Riders
				provider = { "n", 129003 },	-- Tagart
				coord = { 42.4, 22.3, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
			}),
			q(48421, {	-- Blood in the Tides (A)
				sourceQuests = { 47489 },	-- Stow and Go
				provider = { "n", 125342 },	-- Captain Keelson
				coords = {
					{ 85.6, 76.6, TIRAGARDE_SOUND },
					{ 86.3, 79.7, TIRAGARDE_SOUND },	-- not sure what causes this NPC to show up in this location instead of the other coord, but this is where it was for me
				},
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Wailing Siren slain
						provider = { "n", 126440 },	-- Wailing Siren
						coord = { 88.0, 79.8, TIRAGARDE_SOUND },
					}),
					i(155024),	-- Navigator's Sandals
					i(155026),	-- Freebooter Boots
					i(155025),	-- Outrigger Boots
					i(155023),	-- Sea Raider's Sabatons
					i(155086),	-- Keelson's Bloody Drape
				},
			}),
			q(53439, {	-- Blood in the Tides (H)
				provider = { "n", 143777 },	-- Tall Hasani
				coord = { 85.21, 80.61, TIRAGARDE_SOUND },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Wailing Siren slain
						provider = { "n", 126440 },	-- Wailing Siren
						coord = { 88.0, 79.8, TIRAGARDE_SOUND },
					}),
					i(155024),	-- Navigator's Sandals
					i(155026),	-- Freebooter Boots
					i(155025),	-- Outrigger Boots
					i(155023),	-- Sea Raider's Sabatons
					i(155086),	-- Keelson's Bloody Drape
				},
			}),
			q(48616, {	-- Bolas and Birds
				sourceQuests = { 48070 },	-- The Norwington Festival
				qg = 125398,	-- Harold Beckett
				coord = { 55.4, 24.6, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Hollowbeak Falcons shot down
						provider = { "i", 152643 },	-- Bola Launcher
					}),
					h(i(158673)),	-- Torcalin Armguards
				},
			}),
			q(49439, {	-- Boss' Revenge
				sourceQuests = { 49435 },	-- Where'd They Go?
				provider = { "n", 129655 },	-- Boss Tak
				coord = { 39.7, 13.4, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Whompus slain
						provider = { "n", 129570 },	-- Whompus
						coord = { 39.2, 12.2, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(50059, {	-- Can't Hear a Thing
				sourceQuests = { 50026 },	-- Save Our Shipmates
				provider = { "n", 131775 },	-- Earless Joe
				coord = { 51.1, 35.8, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Anthemusa slain
						provider = { "n", 130360 },	-- Anthemusa
						coord = { 53.6, 32.8, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(47755, {	-- Captured and Enraptured
				sourceQuests = { 50026 },	-- Save Our Shipmates
				provider = { "n", 123415 },	-- Henry Hardwick
				coord = { 50.2, 37.1, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Enthralled Sailor freed
						provider = { "i", 151135 },	-- Stein of Grog
					}),
				},
			}),
			q(49522, {	-- Carentan's Payment
				sourceQuests = { 49407 },	-- Trixie Business
				provider = { "n", 128903 },	-- Carentan
				coord = { 76.9, 86.0, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
			}),
			q(49757, {	-- Cat on a Hot Copper Roof
				sourceQuests = { 49869 },	-- A Desperate Defense [Discord 2023-8-2]
				provider = { "n", 131654 },	-- Meredith
				coord = { 58.5, 61.5, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				_drop = { "g" },	-- Drop Polished Pet Charm
				groups = {
					objective(1, {	-- 0/1 Scratchy
						provider = { "i", 155858 },	-- Scratchy
					}),
				},
			}),
			q(49740, {	-- Cease Fire!
				sourceQuests = { 49738 },	-- Hands Off My Booty!
				provider = { "n", 131048 },	-- Lieutenant Tarenfold
				coord = { 56.6, 61.1, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/4 Captured Cannons destroyed
						provider = { "o", 280562 },	-- Captured Cannon
						coord = { 57.6, 67.4, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(49225, {	-- Chasing the Leader
				sourceQuests = {
					51151,	-- A Letter to the League
					50700,	-- Drust in Time
				},
				provider = { "n", 128381 },	-- Drogrin Alewhisker
				coord = { 62.7, 29.8, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
			}),
			q(48008, {	-- Dangerous Cargo
				provider = { "n", 125962 },	-- Manager Yerold
				coord = { 37.6, 29.5, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Infested Cargo burned
						provider = { "o", 273212 },	-- Infested Cargo
						coord = { 37.3, 29.9, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(51226, {	-- Death from Two Sides
				sourceQuests = { 49715 },	-- Trouble at Greystone Keep
				provider = { "n", 132720 },	-- Hawkmaster Lloyd
				coord = { 80.5, 42.0, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Brinefang Saurolisk slain
						provider = { "n", 136901 },	-- Brinefang Saurolisk
						coord = { 82.2, 44.0, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(48370, {	-- Death in the Depths
				sourceQuests = { 48366 },	-- Paddle to Safety
				provider = { "n", 126308 },	-- Keegan Alby
				coord = { 35.2, 24.2, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Deepwarden Followers slain
						providers = {
							{ "n", 126020 },	-- K'thir Harbinger <Deepwarden Follower>
							{ "n", 126209 },	-- Willing Cultist <Deepwarden Follower>
							{ "n", 126681 },	-- Merciless Aberration <Deepwarden Follower>
						},
						coords = {
							{ 35.2, 24.4, TIRAGARDE_SOUND },
							{ 30.6, 30.6, TIRAGARDE_SOUND },
							{ 35.0, 24.6, TIRAGARDE_SOUND },
						},
					}),
				},
			}),
			q(48368, {	-- Deep Sea Defilement
				sourceQuests = { 48366 },	-- Paddle to Safety
				provider = { "n", 125922 },	-- Brother Therold
				coord = { 35.2, 24.2, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Southern Corrupting Pylon destroyed
						provider = { "o", 278161 },	-- Corrupting Pylon
						coord = { 30.4, 31.1, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/1 Eastern Corrupting Pylon destroyed
						provider = { "o", 281080 },	-- Corrupting Pylon
						coord = { 35.3, 24.4, TIRAGARDE_SOUND },
					}),
					objective(3, {	-- 0/1 Western Corrupting Pylon destroyed
						provider = { "o", 281081 },	-- Corrupting Pylon
						coord = { 30.0, 19.5, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(49405, {	-- Defenders of Daelin's Gate
				sourceQuests = { 49404 },	-- Fairwind's "Friends"
				provider = { "n", 130159 },	-- Taelia
				coord = { 77.1, 82.9, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Galeheart mounted
						provider = { "n", 130158 },	-- Galeheart
						coord = { 77.0, 82.8, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(49239, {	-- Dress to Impress
				sourceQuests = {
					48773,	-- Papers, Please
					48558,	-- The Irontide Crew
				},
				provider = { "n", 126158 },	-- Flynn Fairwind
				coord = { 80.3, 81.4, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak with the Irontide Recruiter
						provider = { "n", 128700 },	-- Irontide Recruiter <Irontide Raiders>
						coord = { 79.8, 82.4, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(50700, {	-- Drust in Time
				provider = { "n", 139089 },	-- Hatherford Guard
				coord = { 66.3, 24.7, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
			}),
			q(48372, {	-- Eldritch Invocations
				sourceQuests = { 48366 },	-- Paddle to Safety
				provider = { "n", 126298 },	-- Brannon Stormsong
				coord = { 35.2, 24.2, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Director Deepwarden slain
						provider = { "n", 126184 },	-- Director Deepwarden
						coord = { 30.0, 19.6, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(48369, {	-- Emergent Strategy
				sourceQuests = {
					49452,	-- Inventory Deficit
					49451,	-- Maximizing Resources
					49465,	-- Time Off Requests
				},
				provider = { "n", 129613 },	-- Maynard Algerson
				coord = { 68.9, 20.5, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
			}),
			q(49066, {	-- Encase of Emergency
				sourceQuests = { 49039 },	-- The Start of a Monster Hunt
				qgs = {
					127481,	-- Lord Kennings
					127709,	-- Lord Kennings
				},
				coord = { 70.8, 61.9, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Pristine Ice Chunks
						provider = { "i", 153020 },	-- Pristine Ice Chunks
						coord = { 68.0, 65.0, TIRAGARDE_SOUND },
						cr = 128062,	-- Agitated Ice Shardling
					}),
				},
			}),
			q(49299, {	-- Enemy Within
				provider = { "n", 125962 },	-- Manager Yerold
				coord = { 37.6, 29.5, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Overseer Bates slain
						provider = { "n", 125960 },	-- Overseer Bates
						coord = { 37.2, 28.8, TIRAGARDE_SOUND },
					}),
					i(160094),	-- Freebooter Cord
					i(160084),	-- Freebooter Shoes
					i(160083),	-- Navigator's Footwraps
					i(160093),	-- Navigator's Waistwrap
					i(160085),	-- Outrigger Waders
					i(160095),	-- Outrigger Waistwrap
					i(160086),	-- Sea Raider's Boots
					i(160096),	-- Sea Raider's Cinch
					--
					h(i(158655)),	-- Jambani Boots
					h(i(161243)),	-- Jambani Cincture
					h(i(161245)),	-- Rastari Cincture
					h(i(161244)),	-- Torcalin Cincture
					h(i(161242)),	-- Zanchuli Belt
					h(i(158657)),	-- Zanchuli Shoes
				},
			}),
			q(48087, {	-- Equine Retrieval
				sourceQuests = { 48004 },	-- Beginner Equitation
				provider = { "n", 124802 },	-- Lord Aldrius Norwington
				coord = { 51.6, 27.3, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
			}),
			q(48355, {	-- Evacuate the Premises
				sourceQuests = {
					49292,	-- Algae Shakes
					48353,	-- Pulse of the Wharf
				},
				provider = { "n", 125922 },	-- Brother Therold
				coord = { 41.2, 27.0, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Anglepoint Fishpacker evacuated
						provider = { "n", 125955 },	-- Anglepoint Fishpacker
						coord = { 40.6, 26.6, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(49404, {	-- Fairwind's "Friends"
				sourceQuests = { 49399 },	-- The Big Job
				provider = { "n", 128927 },	-- Venrik
				coord = { 77.3, 83.9, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Untie Flynn
						provider = { "n", 130081 },	-- Flynn Fairwind
						coord = { 73.8, 83.4, TIRAGARDE_SOUND },
					}),
					azeriteItem(160859),	-- Freebooter Hood
					azeriteItem(155040),	-- Freebooter Shoulderpads
					azeriteItem(160858),	-- Navigator's Crown
					azeriteItem(155042),	-- Navigator's Mantle
					azeriteItem(160860),	-- Outrigger Coif
					azeriteItem(155043),	-- Outrigger Pauldrons
					azeriteItem(160861),	-- Sea Raider's Helmet
					azeriteItem(155041),	-- Sea Raider's Spaulders
					azewrongItem(175315),	-- Freebooter Hood (no azerite version)
					azewrongItem(175318),	-- Freebooter Shoulderpads (no azerite version)
					azewrongItem(175314),	-- Navigator's Crown (no azerite version)
					azewrongItem(175320),	-- Navigator's Mantle (no azerite version)
					azewrongItem(175316),	-- Outrigger Coif (no azerite version)
					azewrongItem(175321),	-- Outrigger Pauldrons  (no azerite version)
					azewrongItem(175317),	-- Sea Raider's Helmet (no azerite version)
					azewrongItem(175319),	-- Sea Raider's Spaulders (no azerite version)
				},
			}),
			q(52750, {	-- Farmers Who Fight
				sourceQuests = { 49869 },	-- A Desperate Defense
				provider = { "n", 131048 },	-- Lieutenant Tarenfold
				coord = { 56.7, 61.1, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Vigil Hill Farmer recruited
						provider = { "n", 141519 },	-- Vigil Hill Farmer
						coord = { 56.6, 59.6, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(49402, {	-- Flew the Coop
				sourceQuests = {
					49398,	-- Raise a Glass!
					49401,	-- Rodrigo's Roost
				},
				provider = { "n", 129098 },	-- Rodrigo <Flight Master>
				coord = { 77.0, 82.9, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				qi = 154878,	-- Rodrigo's Birdseed Biscuit (PQI!)
				groups = {
					objective(1, {	-- 0/6 Runaway Macaw fed
						provider = { "n", 129445 },	-- Runaway Macaw
						coord = { 76.0, 83.4, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(48196, {	-- Following Eddie's Trail
				sourceQuests = { 48670 },	-- Runaway Rider
				provider = { "n", 127144 },	-- Melissa Kenny
				coord = { 54.4, 19.4, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Hotshot found
						provider = { "n", 127149 },	-- Hotshot
						coord = { 56.0, 17.8, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/1 Bag of Horse Treats found
						provider = { "o", 287941 },	-- Bag of Horse Treats
						coord = { 56.2, 16.2, TIRAGARDE_SOUND },
					}),
					objective(3, {	-- 0/1 Boneface's "Key"
						provider = { "i", 152109 },	-- Boneface's "Key"
						coord = { 55.6, 14.4, TIRAGARDE_SOUND },
						cr = 125475,	-- Boneface the Giant
					}),
					objective(4, {	-- 0/1 Eddie Norwington freed
						provider = { "n", 127091 },	-- Eddie Norwington
						coord = { 55.6, 14.6, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(49736, {	-- For Kul Tiras!
				sourceQuests = { 49738 },	-- Hands Off My Booty!
				provider = { "n", 131048 },	-- Lieutenant Tarenfold
				coord = { 56.6, 61.1, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/15 Vigil Hill defenders inspired
						providers = {
							{ "n", 131324 },	-- Vigil Hill Marine
							{ "n", 131325 },	-- Vigil Hill Militia
						},
						coords = {
							{ 56.8, 65.4, TIRAGARDE_SOUND },
							{ 58.4, 65.2, TIRAGARDE_SOUND },
						},
					}),
					i(156520),	-- Proudmoore Battle Standard (QI!)
					i(155085),	-- Standard Bearer's Band
					i(158235),	-- Navigator's Shoes
					i(158237),	-- Freebooter Walkers
					i(158236),	-- Outrigger Walkers
					i(158234),	-- Sea Raider's Stompers
				},
			}),
			q(49720, {	-- Free Bird
				sourceQuests = {
					51226,	-- Death From Two Sides
					49733,	-- Patching Up the Rear
				},
				provider = { "n", 132720 },	-- Hawkmaster Lloyd
				coord = { 80.6, 42.0, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Seahawk freed
						provider = { "o", 278774 },	-- Hawk Cage
						coord = { 79.5, 38.5, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(48539, {	-- Freehold
				sourceQuests = { 48505 },	-- Lovesick and Lost
				provider = { "n", 126620 },	-- Flynn Fairwind
				coord = { 80.2, 75.2, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
			}),
			q(52148, {	-- Freehold: A Pirate's End
				sourceQuests = { 49741 },	-- Righteous Retribution (must have completed objectives)
				qgs = {
					121239,	-- Flynn Fairwind
					131290,	-- Flynn Fairwind
				},
				coords = {
					{ 66.8, 33.2, BORALUS },
					{ 56.4, 61.6, TIRAGARDE_SOUND },
				},
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Defeat Harlan Sweete in Freehold
						provider = { "n", 126983 },	-- Harlan Sweete <Lord of the Irontide>
					}),
				},
			}),
			q(49419, {	-- Frozen
				sourceQuests = {
					49418,	-- Big Boss
					49412,	-- Helping Henry
				},
				provider = { "n", 130424 },	-- "Helpless" Henry
				coord = { 43.6, 15.2, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Fiery Essence
						provider = { "i", 154171 },	-- Fiery Essence
						coord = { 48.6, 14.4, TIRAGARDE_SOUND },
						cr = 129590,	-- Prince Rathaw
					}),
				},
			}),
			q(49719, {	-- Getting Paid
				sourceQuests = {
					49439,	-- Boss' Revenge
					49433,	-- Wendies
				},
				provider = { "n", 129655 },	-- Boss Tak
				races = ALLIANCE_ONLY,
			}),
			q(49453, {	-- Give a Dam
				sourceQuests = { 50699 },	-- Worker's Rights
				provider = { "n", 129670 },	-- Lyssa Treewarden
				coord = { 66.6, 17.2, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
			}),
			q(49181, {	-- Glimmering Locket (A)
				sourceQuests = { 49178 },	-- My Favorite Things (must be in log)
				provider = { "o", 277373 },	-- Glimmering Seaweed
				coord = { 88.0, 74.9, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				qi = 153184,	-- Glimmering Locket (PQI!)
			}),
			q(53444, {	-- Glimmering Locket (H)
				sourceQuests = { 53443 },	-- My Favorite Things (must be in log)
				provider = { "o", 277373 },	-- Glimmering Seaweed
				coord = { 85.48, 80.78, TIRAGARDE_SOUND },
				races = HORDE_ONLY,
				qi = 153184,	-- Glimmering Locket (PQI!)
			}),
			q(49738, {	-- Hands Off My Booty!
				sourceQuests = {
					49737,	-- Air Raid
					52750,	-- Farmers Who Fight
				},
				provider = { "n", 131048 },	-- Lieutenant Tarenfold
				coord = { 56.6, 61.1, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Looters slain
						providers = {
							{ "n", 131234 },	-- Blacktooth Brute <Blacktooth Brawlers>
							{ "n", 131236 },	-- Brinescale Wavecaller <The Bilge Rats>
							{ "n", 131238 },	-- Irontide Brinecaster <Irontide Raiders>
							{ "n", 131235 },	-- Cutwater Reaver <Cutwater Corsairs>
							{ "n", 131237 },	-- Vulpera Padfoot <The Bilge Rats>
							{ "n", 131239 },	-- Irontide Pillager <Irontide Raiders>
						},
					}),
					i(155092),	-- Master Cannoneer's Cloak
					i(158268),	-- Navigator's Bracers
					i(158271),	-- Freebooter Armbands
					i(158270),	-- Outrigger Armguards
					i(158269),	-- Sea Raider's Vambraces
				},
			}),
			q(49412, {	-- Helping Henry
				sourceQuests = { 49393 },	-- The Roughnecks
				provider = { "n", 129392 },	-- "Helpless" Henry
				coord = { 47.7, 17.6, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Brawr slain
						provider = { "n", 129398 },	-- Brawr
						coord = { 48.0, 18.0, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(50005, {	-- Hold My Hand
				sourceQuests = { 50002 },	-- A Very Precious Cargo
				provider = { "n", 131684 },	-- Penny "Precious" Hardwick
				coord = { 55.4, 35.8, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Escort Penny to her father
						provider = { "n", 131748 },	-- Penny "Precious" Hardwick
					}),
					i(158262),	-- Freebooter Mitts
					i(158264),	-- Navigator's Handwraps
					i(158265),	-- Outrigger Grips
					i(160087),	-- Penny's Friendship Ring
					i(158263),	-- Sea Raider's Gloves
					--
					h(i(158664)),	-- Rastari Grips
					h(i(158662)),	-- Torcalin Grasps
					--[[ - did not get this item here (confirmed)
					i(158663, {	-- Zanchuli Grasps
						races = HORDE_ONLY,	-- Horde appearance with no other source, granted by learning Alliance appearance
					}),
					--]]
					--[[ - did not get this item here (confirmed)
					i(158665, {	-- Jambani Grasps
						races = HORDE_ONLY,	-- Horde appearance with no other source, granted by learning Alliance appearance
					}),
					--]]
				},
			}),
			q(49394, {	-- Hold Still
				sourceQuests = { 49393 },	-- The Roughnecks
				provider = { "n", 129003 },	-- Tagart
				coord = { 42.4, 22.2, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				qi = 153596,	-- Goat Shears (PQI!)
				groups = {
					objective(1, {	-- 0/6 Goat Fur
						provider = { "i", 155681 },	-- Goat Fur
					}),
				},
			}),
			q(49233, {	-- I'm a Druid, Not a Priest
				provider = { "n", 128354 },	-- Birch Tomlin
				coord = { 50.4, 70.2, 1171 },	-- Gol Thovas
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Cursed Raiders freed
						provider = { "i", 153350 },	-- Repurposed Gilnean Staff
					}),
				},
			}),
			q(49450, {	-- Incident Reports
				sourceQuests = { 48369 },	-- Emergent Strategy
				provider = { "n", 129669 },	-- Benjamin Algerson
				coord = { 70.0, 18.5, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Enthralled beasts slain
						providers = {
							{ "n", 129626 },	-- Enthralled Mossfang
							{ "n", 130085 },	-- Enthralled Ashclaw
						},
						coords = {
							{ 70.0, 18.2, TIRAGARDE_SOUND },
							{ 71.6, 17.8, TIRAGARDE_SOUND },
						},
					}),
				},
			}),
			q(51426, {	-- Inspection Gadget
				provider = { "n", 137694 },	-- Parin Tinklocket
				coord = { 65.0, 60.6, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
			}),
			q(49452, {	-- Inventory Deficit
				sourceQuests = { 50699 },	-- Worker's Rights
				provider = { "n", 129613 },	-- Maynard Algerson
				coord = { 68.9, 20.5, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Reclaimed Axe
						providers = {
							{ "i", 158063 },	-- Reclaimed Axe
							{ "o", 281909 },	-- Abandoned Axe
						},
						coords = {
							{ 67.4, 17.3, TIRAGARDE_SOUND },
							{ 67.4, 19.4, TIRAGARDE_SOUND },
							{ 68.0, 18.4, TIRAGARDE_SOUND },
							{ 68.4, 19.7, TIRAGARDE_SOUND },
						},
					}),
				},
			}),
			q(47487, {	-- Labor Dispute
				sourceQuests = { 47485 },	-- The Ashvane Trading Company
				provider = { "n", 122671 },	-- Cagney
				coord = { 76.7, 43.4, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Ashvane Company guards slain
						providers = {
							{ "n", 122454 },	-- Company Watchman <Ashvane Trading Co.>
							{ "n", 133327 },	-- Company Enforcer <Ashvane Trading Co.>
							{ "n", 133399 },	-- Company Fusilier <Ashvane Trading Co.>
						},
						coords = {
							{ 79.6, 49.0, TIRAGARDE_SOUND },
							{ 78.8, 45.8, TIRAGARDE_SOUND },
							{ 79.4, 48.4, TIRAGARDE_SOUND },
						},
					}),
				},
			}),
			q(51149, {	-- Left at the Port
				provider = { "n", 136576 },	-- Dockmaster Leighton
				coord = { 75.0, 49.7, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
			}),
			q(54945, {	-- Let's Get It Started (A)
				sourceQuests = { 55040 },	-- Looking Inside
				provider = { "n", 149877 },	-- Tinkmaster Overspark
				coord = { 65.8, 66.3, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(3, {	-- 0/1 Attach Alpha Wire to Alpha Pylon
						provider = { "n", 150307 },	-- Alpha Pylon
						coord = { 66.0, 66.2, TIRAGARDE_SOUND },
					}),
					objective(4, {	-- 0/1 Attach Beta Wire to Beta Pylon
						provider = { "n", 150321 },	-- Beta Pylon
						coord = { 65.8, 66.4, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(55630, {	-- Let's Get It Started (H)
				sourceQuests = { 55648 },	-- This is Our Vault Now
				provider = { "n", 149809 },	-- Gazlowe
				coord = { 65.8, 66.3, TIRAGARDE_SOUND },
				races = HORDE_ONLY,
				groups = {
					objective(3, {	-- 0/1 Attach Alpha Wire to Alpha Pylon
						provider = { "n", 150307 },	-- Alpha Pylon
						coord = { 66.0, 66.2, TIRAGARDE_SOUND },
					}),
					objective(4, {	-- 0/1 Attach Beta Wire to Beta Pylon
						provider = { "n", 150321 },	-- Beta Pylon
						coord = { 65.8, 66.4, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(48606, {	-- Loaded for Bear
				sourceQuests = { 48539 },	-- Freehold
				provider = { "o", 276488 },	-- Azerite Cannonball
				coord = { 78.6, 77.8, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				qi = 152628,	-- Azerite Cannonball (PQI!)
				groups = {
					objective(1, {	-- 0/6 Ashvane Co. Supplies destroyed
						provider = { "n", 127059 },	-- Ashvane Co. Supplies
					}),
				},
			}),
			q(49230, {	-- Local Flavor (A)
				sourceQuests = { 49218 },	-- The Castaways
				provider = { "n", 128228 },	-- Hungry Sam
				coord = { 85.4, 80.7, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Juicy Lurker Tail
						provider = { "i", 153348 },	-- Juicy Lurker Tail
						coord = { 87.4, 79.4, TIRAGARDE_SOUND },
						cr = 126237,	-- Tide Lurker
					}),
				},
			}),
			q(53446, {	-- Local Flavor (H)
				sourceQuests = { 53442 },	-- The Castaways
				provider = { "n", 128228 },	-- Hungry Sam
				coord = { 85.4, 80.7, TIRAGARDE_SOUND },
				groups = {
					objective(1, {	-- 0/5 Juicy Lurker Tail
						provider = { "i", 153348 },	-- Juicy Lurker Tail
						coord = { 87.4, 79.4, TIRAGARDE_SOUND },
						cr = 126237,	-- Tide Lurker
					}),
				},
			}),
			q(55040, {	-- Looking Inside
				sourceQuests = { 54088 },	-- The Legend of Mechagon
				provider = { "n", 149864 },	-- Tinkmaster Overspark
				coord = { 65.5, 65.0, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
			}),
			q(48505, {	-- Lovesick and Lost
				sourceQuests = { 48419 },	-- Lured and Allured
				provider = { "n", 126158 },	-- Flynn Fairwind
				coord = { 84.8, 76.0, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Escort Flynn to Freehold
						provider = { "n", 126490 },	-- Flynn Fairwind
						coord = { 84.8, 76.0, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(48898, {	-- Lucky Charm
				provider = { "n", 127586 },	-- Joma
				coord = { 51.2, 25.9, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(3, {	-- 0/1 Lucktail's Tail
						provider = { "i", 152848 },	-- Lucktail's Tail
						coord = { 50.6, 22.2, TIRAGARDE_SOUND },
						cr = 127602,	-- Lucktail
					}),
				},
			}),
			q(48419, {	-- Lured and Allured
				sourceQuests = { 47489 },	-- Stow and Go
				provider = { "n", 128377 },	-- Beachcomber Bob
				coord = { 85.7, 83.4, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Ask Stabby Jane about Flynn
						provider = { "n", 128229 },	-- Stabby Jane
						coord = { 85.4, 80.8, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/1 Search the Wailing Tideway for Flynn
						provider = { "n", 126158 },	-- Flynn Fairwind
						coord = { 84.8, 76.0, TIRAGARDE_SOUND },
					}),
					objective(3, {	-- 0/1 Lugeia slain
						provider = { "n", 126157 },	-- Lugeia
						coord = { 90.0, 74.4, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(55649, {	-- Machinations for Mechagon
				sourceQuests = { 55632 },	-- You Must be This Height
				provider = { "n", 152652 },	-- Gazlowe
				coord = { 65.9, 66.4, TIRAGARDE_SOUND },
				races = HORDE_ONLY,
			}),
			q(49897, {	-- Making Mysteries
				provider = { "n", 129858 },	-- Wulferd Fizzbracket
				coord = { 67.5, 55.7, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Unassuming Chickens caught
						provider = { "n", 131174 },	-- Unassuming Chicken
						coord = { 66.0, 56.8, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(49465, {	-- Maximizing Resources
				sourceQuests = { 50699 },	-- Worker's Rights
				provider = { "n", 129613 },	-- Maynard Algerson
				coord = { 68.9, 20.5, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Wood-Adorned Skull
						provider = { "i", 154993 },	-- Wood-Adorned Skull
						coord = { 66.2, 16.6, TIRAGARDE_SOUND },
						crs = {
							129624,	-- Timberfang Lurker
							129768,	-- Timberbough Invader
						},
					}),
				},
			}),
			q(50573, {	-- Message from the Management
				sourceQuests = { 47485 },	-- The Ashvane Trading Company
				provider = { "o", 281647 },	-- Posted Notice
				coord = { 78.9, 45.7, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Note to Forgemaster Farthing
						provider = { "i", 158065 },	-- Note to Forgemaster Farthing
						coord = { 82.0, 48.6, TIRAGARDE_SOUND },
						cr = 134328,	-- Forgemaster Farthing
					}),
					objective(2, {	-- 0/1 Note to Taskmaster Williams
						provider = { "i", 158066 },	-- Note to Taskmaster Williams
						coord = { 79.2, 47.0, TIRAGARDE_SOUND },
						cr = 123264,	-- Taskmaster Williams <Ashvane Enforcer>
					}),
					i(155029),	-- Navigator's Gloves
					i(155036),	-- Navigator's Leggings
					i(155027),	-- Freebooter Gloves
					i(155038),	-- Freebooter Breeches
					i(155030),	-- Outrigger Gloves
					i(155037),	-- Outrigger Legguards
					i(155028),	-- Sea Raider's Gauntlets
					i(155035),	-- Sea Raider's Greaves
				},
			}),
			q(50351, {	-- Miner Operation
				sourceQuests = { 50349 },	-- An Overrun Mine
				provider = { "n", 133551 },	-- Chief Miner Theock
				coord = { 78.1, 55.9, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Civil Technician Alena located
						provider = { "n", 133553 },	-- Civil Technician Alena
						coord = { 77.0, 57.8, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/1 Ordnance Handler Prim located
						provider = { "n", 133554 },	-- Ordnance Handler Prim
						coord = { 77.2, 60.4, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(49409, {	-- Missing Treasure!
				sourceQuests = {
					49398,	-- Raise a Glass!
					49401,	-- Rodrigo's Roost
				},
				provider = { "o", 278313 },	-- Sternly Worded Letter
				coord = { 77.2, 84.7, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(3, {	-- 0/1 Nance Barmy asked
						provider = { "n", 129968 },	-- Nance Barmy
						coord = { 76.0, 83.0, TIRAGARDE_SOUND },
					}),
					objective(4, {	-- 0/1 Sandy Seaweed-covered Chest found
						provider = { "o", 278555 },	-- Sandy Seaweed-covered Chest
						coord = { 75.6, 80.6, TIRAGARDE_SOUND },
					}),
					objective(5, {	-- 0/1 Missing Treasure found
						provider = { "o", 278560 },	-- Dirty Diamond
						coord = { 76.3, 80.8, TIRAGARDE_SOUND },
					}),
					i(161083, {	-- Satchel of Plundered Jewels
						description = CONTAINS_SOME_GEMS_AS_WELL_DESCRIPTION,
						groups = {
							i(160261),	-- Soul of the Sea [Ring]
						},
					}),
				},
			}),
			q(48902, {	-- Monstrous Energy
				provider = { "n", 127586 },	-- Joma
				coord = { 51.2, 25.9, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Pulsating Extract
						provider = { "i", 152849 },	-- Pulsating Extract
						coord = { 50.2, 23.2, TIRAGARDE_SOUND },
						cr = 127600,	-- Venomscale Slitherer
					}),
				},
			}),
			q(48089, {	-- Mountain Sounds
				sourceQuests = { 48087 },	-- Equine Retrieval
				provider = { "n", 125042 },	-- Gora Layton
				coord = { 52.5, 28.5, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Kul Tirans rallied
						provider = { "i", 153357 },	-- Battlehorn of the Mountain
					}),
					i(252392, {	-- Admiral's Chandelier (DECOR!)
						timeline = { ADDED_11_2_7 },
					}),
				},
			}),
			q(49178, {	-- My Favorite Things (A)
				sourceQuests = { 49218 },	-- The Castaways
				provider = { "n", 128229 },	-- Stabby Jane
				coord = { 85.4, 80.8, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak with Hungry Sam
						provider = { "n", 128228 },	-- Hungry Sam
						coord = { 85.4, 80.8, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/1 Speak with Friendly Pete
						provider = { "n", 128233 },	-- Friendly Pete <Innkeeper>
						coord = { 85.2, 80.4, TIRAGARDE_SOUND },
					}),
					objective(3, {	-- 0/1 Speak with Handy Bill
						provider = { "n", 128227 },	-- Handy Bill <Repairs>
						coord = { 86.4, 81.2, TIRAGARDE_SOUND },
					}),
					objective(4, {	-- 0/1 Steel Lunchbox
						providers = {
							{ "i", 153185 },	-- Steel Lunchbox
							{ "o", 277375 },	-- Steel Lunchbox
						},
						coord = { 88.3, 72.9, TIRAGARDE_SOUND },
					}),
					objective(5, {	-- 0/1 Silver Compass
						providers = {
							{ "i", 153186 },	-- Silver Compass
							{ "o", 277376 },	-- Silver Compass
						},
						coord = { 88.3, 78.2, TIRAGARDE_SOUND },
					}),
					objective(6, {	-- 0/1 Tin Robot
						providers = {
							{ "i", 153187 },	-- Tin Robot
							{ "o", 277377 },	-- Tin Robot
						},
						coord = { 87.7, 75.1, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(53443, {	-- My Favorite Things (H)
				sourceQuests = { 53442 },	-- The Castaways
				provider = { "n", 128229 },	-- Stabby Jane
				coord = { 85.4, 80.8, TIRAGARDE_SOUND },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak with Hungry Sam
						provider = { "n", 128228 },	-- Hungry Sam
						coord = { 85.4, 80.8, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/1 Speak with Friendly Pete
						provider = { "n", 128233 },	-- Friendly Pete <Innkeeper>
						coord = { 85.2, 80.4, TIRAGARDE_SOUND },
					}),
					objective(3, {	-- 0/1 Speak with Handy Bill
						provider = { "n", 128227 },	-- Handy Bill <Repairs>
						coord = { 86.4, 81.2, TIRAGARDE_SOUND },
					}),
					objective(4, {	-- 0/1 Steel Lunchbox
						providers = {
							{ "i", 153185 },	-- Steel Lunchbox
							{ "o", 277375 },	-- Steel Lunchbox
						},
						coord = { 88.3, 72.9, TIRAGARDE_SOUND },
					}),
					objective(5, {	-- 0/1 Silver Compass
						providers = {
							{ "i", 153186 },	-- Silver Compass
							{ "o", 277376 },	-- Silver Compass
						},
						coord = { 88.3, 78.2, TIRAGARDE_SOUND },
					}),
					objective(6, {	-- 0/1 Tin Robot
						providers = {
							{ "i", 153187 },	-- Tin Robot
							{ "o", 277377 },	-- Tin Robot
						},
						coord = { 87.7, 75.1, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(48909, {	-- Noble Responsibilities
				sourceQuests = { 49039 },	-- The Start of a Monster Hunt
				qgs = {
					127481,	-- Lord Kennings
					127709,	-- Lord Kennings
				},
				coord = { 70.8, 61.9, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					i(155089),	-- Lord Kenning's Signet
					i(158281),	-- Navigator's Cord
					i(158283),	-- Freebooter Cinch
					i(158282),	-- Outrigger Chain
					i(158280),	-- Sea Raider's Belt
				},
			}),
			q(52431, {	-- No-Landing Zone
				sourceQuests = { 49405 },	-- Defenders of Daelin's Gate
				provider = { "n", 141078 },	-- Vigil Hill Refugee
				coord = { 60.9, 59.1, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Burnsy the Blade slain
						provider = { "n", 141107 },	-- Burnsy the Blade <Cutwater Corsairs>
						coord = { 61.2, 61.2, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/1 Wiley Jaki slain
						provider = { "n", 141108 },	-- Wiley Jaki <The Bilge Rats>
						coord = { 61.2, 61.2, TIRAGARDE_SOUND },
					}),
					objective(3, {	-- 0/1 Skullcrusher Cotner slain
						provider = { "n", 141113 },	-- Skullcrusher Cotner <Blacktooth Brawlers>
						coord = { 61.2, 61.2, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(48088, {	-- No Party Like a Trogg Party
				sourceQuests = { 48087 },	-- Equine Retrieval
				provider = { "n", 127559 },	-- Lord Aldrius Norwington
				coord = { 52.5, 28.5, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Grimestone intruders slain
						providers = {
							{ "n", 125381 },	-- Grimestone Invader
							{ "n", 127573 },	-- Grimestone Raider
							{ "n", 127574 },	-- Grimestone Raider
						},
						coords = {
							{ 52.0, 29.2, TIRAGARDE_SOUND },
							{ 52.2, 28.8, TIRAGARDE_SOUND },
						},
					}),
					i(155065),	-- Trogg Thumper
					i(155068),	-- Grimestone Pounder
					i(155075),	-- Lord Aldrius' Greatstaff
					i(155054),	-- Reveler's Edge
					i(155070),	-- Norwington's Poleaxe
					i(155062),	-- Stoat-Trapper's Spikefist
					i(155076),	-- Roughneck Rider Handaxe
					i(158297),	-- Equestrian's Saddle Knife
					i(158294),	-- Hollowbeak Hunting Rifle
				},
			}),
			q(52787, {	-- Numbing the Pain
				sourceQuests = { 49869 },	-- A Desperate Defense
				provider = { "n", 142393 },	-- Taelia
				coord = { 56.4, 61.6, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Evermoss Clump
						providers = {
							{ "i", 162522 },	-- Evermoss Clump
							{ "o", 293800 },	-- Evermoss
						},
						coords = {
							{ 55.0, 59.2, TIRAGARDE_SOUND },
							{ 55.2, 60.4, TIRAGARDE_SOUND },
							{ 55.2, 61.2, TIRAGARDE_SOUND },
							{ 55.7, 62.0, TIRAGARDE_SOUND },
							{ 55.9, 59.8, TIRAGARDE_SOUND },
							{ 56.0, 61.2, TIRAGARDE_SOUND },
							{ 56.3, 58.4, TIRAGARDE_SOUND },
							{ 56.3, 58.6, TIRAGARDE_SOUND },
							{ 57.0, 58.7, TIRAGARDE_SOUND },
							{ 57.1, 59.6, TIRAGARDE_SOUND },
						},
					}),
				},
			}),
			q(48366, {	-- Paddle to Safety
				sourceQuests = {
					48009,	-- Betrayal of the Guard
					48356,	-- Possessive Headgear
					48365,	-- The Young Lord Stormsong
				},
				provider = { "n", 126298 },	-- Brannon Stormsong
				coord = { 39.5, 26.6, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Rowboat used
						provider = { "n", 126437 },	-- Escape Rowboat
						coord = { 39.6, 26.8, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(48773, {	-- Papers, Please
				sourceQuests = { 48539 },	-- Freehold
				provider = { "n", 126620 },	-- Flynn Fairwind
				coord = { 80.2, 75.2, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Dockmaster's Records
						providers = {
							{ "i", 152721 },	-- Dockmaster's Records
							{ "o", 276274 },	-- Dockmaster's Strongbox
						},
						coord = { 79.1, 78.8, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/1 Dockmaster's Key
						provider = { "i", 152722 },	-- Dockmaster's Key
						coord = { 78.8, 79.0, TIRAGARDE_SOUND },
						cr = 127143,	-- Dockmaster Marl
					}),
				},
			}),
			q(48874, {	-- Pardon Our Rust
				sourceQuests = { 50544 },	-- The Hunters of Kennings Lodge
				provider = { "n", 127161 },	-- Alanna Holton
				coord = { 75.8, 65.7, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Sprung Beartrap armed
						provider = { "o", 276447 },	-- Sprung Beartrap
						coord = { 76.5, 61.7, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(49733, {	-- Patching Up the Rear
				sourceQuests = { 49715 },	-- Trouble at Greystone Keep
				provider = { "n", 130375 },	-- Tallis Skyheart
				coord = { 81.0, 42.4, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
			}),
			q(49454, {	-- Pest Prevention
				sourceQuests = { 48369 },	-- Emergent Strategy
				provider = { "n", 129669 },	-- Benjamin Algerson
				coord = { 70.0, 18.5, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Mossfang Eggs destroyed
						provider = { "n", 129842 },	-- Mossfang Egg
						coord = { 71.2, 17.6, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(50352, {	-- Pinch of Azerite
				sourceQuests = { 50349 },	-- An Overrun Mine
				provider = { "n", 133552 },	-- Head Chemist Walters
				coord = { 78.1, 55.9, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/45 Azerite Dust
						provider = { "i", 157778 },	-- Azerite Dust
						crs = {
							123713,	-- Azerite Nibbler
							133406,	-- Bubbling Azerite
							134178,	-- Animated Azerite
						},
					}),
					objective(2, {	-- 0/1 Walters' Chemistry Kit
						providers = {
							{ "i", 157857 },	-- Walters' Chemistry Kit
							{ "o", 281547 },	-- Walters' Chemistry Kit
						},
						coord = { 76.1, 57.4, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(48356, {	-- Possessive Headgear
				sourceQuests = {
					48355,	-- Evacuate the Premises
					48354,	-- Tainted Shipments
				},
				provider = { "n", 125922 },	-- Brother Therold
				coord = { 39.5, 26.6, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Parasitic Mindstealer slain
						provider = { "n", 125959 },	-- Parasitic Mindstealer
						coord = { 37.6, 29.6, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(49735, {	-- Protect the Nests
				sourceQuests = { 49394 },	-- Hold Still
				provider = { "n", 129170 },	-- Rulf
				coord = { 42.4, 22.6, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/7 Hungry Dewscale slain
						provider = { "n", 130668 },	-- Hungry Dewscale
						coord = { 43.4, 17.2, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(48353, {	-- Pulse of the Wharf
				sourceQuests = {
					48352,	-- A Cure from the Sea
					49268,	-- Sharks in the Water
					48348,	-- Stinging Barbs
				},
				provider = { "n", 125922 },	-- Brother Therold
				coord = { 42.2, 29.3, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Julian Nichols checked
						provider = { "n", 125950 },	-- Julian Nichols
						coord = { 42.2, 26.6, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/1 Ginger Freelin checked
						provider = { "n", 125947 },	-- Ginger Freelin
						coord = { 42.2, 27.4, TIRAGARDE_SOUND },
					}),
					objective(3, {	-- 0/1 Aaron Gutier checked
						provider = { "n", 125945 },	-- Aaron Gutier
						coord = { 41.6, 27.0, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(49398, {	-- Raise a Glass!
				sourceQuests = { 49239 },	-- Dress to Impress
				provider = { "n", 128927 },	-- Venrik
				coord = { 77.3, 83.9, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Order a drink from Venrik
						provider = { "n", 128927 },	-- Venrik
						coord = { 77.2, 83.8, TIRAGARDE_SOUND },
					}),
					objective(3, {	-- 0/1 Dead Man's Ale
						provider = { "i", 153599 },	-- Dead Man's Ale
					}),
					objective(4, {	-- 0/1 Goat's Milk
						provider = { "i", 153600 },	-- Goat's Milk
					}),
					objective(5, {	-- 0/1 Goat's Milk in a Skull Mug
						provider = { "i", 153601 },	-- Goat's Milk in a Skull Mug
					}),
				},
			}),
			q(49400, {	-- Recruiting Efforts
				sourceQuests = {
					49398,	-- Raise a Glass!
					49401,	-- Rodrigo's Roost
				},
				provider = { "n", 128927 },	-- Venrik
				coord = { 77.3, 83.9, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Irontide Recruiting Poster torn down
						provider = { "o", 278308 },	-- Irontide Recruiting Poster
						coord = { 76.5, 84.8, TIRAGARDE_SOUND },
					}),
					i(155083),	-- Crow's Nest Spotlight
					i(155081),	-- Great Sea Buckler
					i(158285),	-- Navigator's Belt
					i(158287),	-- Freebooter Buckle
					i(158286),	-- Outrigger Cinch
					i(158284),	-- Sea Raider's Greatbelt
				},
			}),
			q(54946, {	-- Report to Gila
				sourceQuests = { 54087 },	-- You Must be This Height
				provider = { "n", 152864 },	-- Tinkmaster Overspark
				coord = { 65.8, 66.3, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Gila Crosswires slain
						provider = { "n", 152382 },	-- Gila Crosswires <Tinkmaster's Assistant>
						coord = { 65.8, 66.2, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(49468, {	-- Required Webinar
				sourceQuests = { 48369 },	-- Emergent Strategy
				provider = { "n", 129669 },	-- Benjamin Algerson
				coord = { 70.0, 18.5, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Webbed Lumberjack freed
						provider = { "n", 134122 },	-- Webbed Lumberjack
						coord = { 70.0, 18.0, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(51430, {	-- Reverse Tinkering
				provider = { "n", 137694 },	-- Parin Tinklocket
				coord = { 65.0, 60.6, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/4 V-300 Serial Plate
						provider = { "i", 160317 },	-- V-300 Serial Plate
						coord = { 65.2, 64.6, TIRAGARDE_SOUND },
						cr = 137743,	-- V-300 SENTRY
					}),
				},
			}),
			q(49741, {	-- Righteous Retribution
				sourceQuests = {
					49738,	-- Hands Off My Booty!
					52787,	-- Numbing the Pain
				},
				provider = { "n", 142393 },	-- Taelia
				coord = { 56.4, 61.6, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Azerite Bombs stolen
						provider = { "o", 293825 },	-- Azerite Bombs
						coord = { 55.4, 67.9, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/1 The Plunder Runner bombed
						provider = { "n", 131079 },	-- Plunder Runner
					}),
					objective(3, {	-- 0/1 Landing Boat boarded
						provider = { "n", 141835 },	-- Landing Boat
					}),
					objective(4, {	-- 0/1 The Bloodwake bombed
						provider = { "n", 141837 },	-- The Bloodwake
					}),
					objective(5, {	-- 0/1 Galeheart mounted
						provider = { "n", 141838 },	-- Galeheart
						coord = { 57.4, 71.6, TIRAGARDE_SOUND },
					}),
					objective(6, {	-- 0/5 Powder Barrels ignited
						provider = { "n", 142279 },	-- Blackheart Powder Barrel
					}),
				},
			}),
			q(48776, {	-- Rig Robbing
				sourceQuests = { 48539 },	-- Freehold
				provider = { "n", 127537 },	-- Geraldine
				coord = { 79.2, 76.3, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 "Sea Dog" Grog
						providers = {
							{ "i", 152667 },	-- "Sea Dog" Grog
							{ "o", 276235 },	-- &quot;Sea Dog&quot; Grog
						},
						coord = { 77.2, 76.1, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(50356, {	-- Rock Meet Dynamite
				sourceQuests = {
					50351,	-- Miner Operation
					50352,	-- Pinch of Azerite
				},
				provider = { "n", 134628 },	-- Civil Technician Alena
				coord = { 75.5, 59.3, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Earthshaper Brugaw slain
						provider = { "n", 134212 },	-- Earthshaper Brugaw
						coord = { 75.0, 60.0, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(49403, {	-- Rodrigo's Revenge
				sourceQuests = { 49402 },	-- Flew the Coop
				provider = { "n", 129098 },	-- Rodrigo <Flight Master>
				coord = { 77.0, 82.9, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				_drop = { "g" },	-- Drop Polished Pet Charm
			}),
			q(49401, {	-- Rodrigo's Roost
				sourceQuests = { 49239 },	-- Dress to Impress
				provider = { "n", 126158 },	-- Flynn Fairwind
				coord = { 77.3, 83.9, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
			}),
			q(49417, {	-- Roughneck Riders
				sourceQuests = {
					49710,	-- An Offering of Eggs
					49735,	-- Protect the Nests
				},
				provider = { "n", 129578 },	-- Shawn McClinter
				coord = { 47.8, 16.4, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Greatfeather wrangled
						provider = { "i", 153679 },	-- Tether Shot
					}),
					i(158241),	-- Freebooter Striders
					i(158228),	-- Gryphon Rider's Ring
					i(158239),	-- Navigator's Walkers
					i(158240),	-- Outrigger Striders
					i(158238),	-- Sea Raider's Footguards
					--
					h(i(158658)),	-- Rastari Greatboots
					h(i(158656)),	-- Torcalin Striders
				},
			}),
			q(48670, {	-- Runaway Rider
				sourceQuests = {
					48080,	-- An Element of Danger
					48616,	-- Bolas and Birds
					48077,	-- The Stoat Hunt
				},
				provider = { "n", 127006 },	-- Melissa Kenny
				coord = { 55.5, 24.6, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
			}),
			q(48899, {	-- Safety First
				provider = { "n", 127492 },	-- Majo
				coord = { 51.2, 25.9, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Durable Seashell
						providers = {
							{ "i", 152847 },	-- Durable Seashell
							{ "o", 276496 },	-- Durable Seashell
						},
					}),
				},
			}),
			q(49232, {	-- Salvaging a Disaster
				provider = { "n", 128353 },	-- Pendi Cranklefuse
				coord = { 51.2, 70.6, 1171 },	-- Gol Thovas
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Drust Relic
						providers = {
							{ "i", 153349 },	-- Drust Relic
							{ "o", 277427 },	-- Packaged Relics
						},
					}),
				},
			}),
			q(53041, {	-- Sampling the Goods
				sourceQuests = { 50531 },	-- Under Their Noses
				provider = { "n", 134166 },	-- Flynn Fairwind
				coord = { 75.85, 49.08, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Chemist's Notes
						provider = { "i", 163032 },	-- Chemist's Notes
					}),
					objective(2, {	-- 0/1 Raw Azerite Sample
						providers = {
							{ "i", 163034 },	-- Raw Azerite Sample
							{ "o", 294542 },	-- Raw Azerite Sample
						},
						coord = { 74.8, 50.1, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(48597, {	-- Saurolisk Escape
				sourceQuests = { 48670 },	-- Runaway Rider
				provider = { "n", 126804 },	-- Trapped Saurolisk
				coord = { 55.9, 17.5, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Trapped Saurolisk freed
						provider = { "n", 126802 },	-- Trapped Saurolisk
						coord = { 56.2, 17.6, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(50026, {	-- Save Our Shipmates
				provider = { "n", 131627 },	-- Thomas Pinker
				coord = { 49.4, 31.2, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
			}),
			q(48965, {	-- Settle the Score
				provider = { "n", 127803 },	-- Caleb Batharen
				coord = { 58.2, 25.4, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Chartusk slain
						provider = { "n", 127800 },	-- Chartusk
						coord = { 61.6, 22.6, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(49268, {	-- Sharks in the Water
				sourceQuests = { 48540 },	-- Aiding the Wharf
				provider = { "n", 125922 },	-- Brother Therold
				coord = { 42.2, 29.3, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Invading Dreadmaw slain
						provider = { "n", 126006 },	-- Invading Dreadmaw
						coord = { 41.0, 31.2, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(52258, {	-- She Sells Seashells
				provider = { "n", 140752 },	-- Jenny Swiftbrook
				coord = { 60.9, 30.8, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/4 Gleaming Spiral
						provider = { "i", 161439 },	-- Gleaming Spiral
					}),
					objective(2, {	-- 0/6 Sparkling Tidescale
						providers = {
							{ "i", 161440 },	-- Sparkling Tidescale
							{ "o", 292917 },	-- Sparkling Tidescale
						},
					}),
				},
			}),
			q(48939, {	-- Show Me What You've Got
				sourceQuests = { 48004 },	-- Beginner Equitation
				provider = { "n", 124802 },	-- Lord Aldrius Norwington
				coord = { 51.6, 27.3, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Mount Cooper
						provider = { "n", 127718 },	-- Cooper
						coord = { 51.6, 26.2, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(49226, {	-- Silencing the Sisters (A)
				sourceQuests = { 49218 },	-- The Castaways
				provider = { "n", 128229 },	-- Stabby Jane
				coord = { 85.4, 80.8, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Patheope slain
						provider = { "n", 128407 },	-- Patheope
						coord = { 86.6, 72.4, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/1 Nolpe slain
						provider = { "n", 128408 },	-- Nolpe
						coord = { 86.6, 72.6, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(53445, {	-- Silencing the Sisters (H)
				sourceQuests = { 53442 },	-- The Castaways
				provider = { "n", 128229 },	-- Stabby Jane
				coord = { 85.4, 80.8, TIRAGARDE_SOUND },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Patheope slain
						provider = { "n", 128407 },	-- Patheope
						coord = { 86.6, 72.4, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/1 Nolpe slain
						provider = { "n", 128408 },	-- Nolpe
						coord = { 86.6, 72.6, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(47488, {	-- Small Haulers
				sourceQuests = { 47485 },	-- The Ashvane Trading Company
				provider = { "n", 122672 },	-- Olive
				coord = { 76.7, 43.4, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Urchin Worker freed
						provider = { "n", 122681 },	-- Urchin Worker
						coord = { 80.4, 48.8, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(48557, {	-- Sowing Saplings
				sourceQuests = { 50699 },	-- Worker's Rights
				provider = { "n", 129670 },	-- Lyssa Treewarden
				coord = { 66.6, 17.2, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
			}),
			q(48348, {	-- Stinging Barbs
				sourceQuests = { 48540 },	-- Aiding the Wharf
				provider = { "n", 128680 },	-- Okri Putterwrench
				coord = { 42.2, 29.3, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/4 Intact Venomous Barb
						provider = { "i", 153486 },	-- Intact Venomous Barb
						coord = { 39.8, 30.2, TIRAGARDE_SOUND },
						cr = 128676,	-- Barbtail Stingray
					}),
				},
			}),
			q(48778, {	-- Stone Soup
				provider = { "o", 276837 },	-- Recipe Rock
				qs = 152666,	-- Recipe Rock (QS!)
				coord = { 56.1, 17.9, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/4 Soup Stone
						providers = {
							{ "i", 152670 },	-- Soup Stone
							{ "o", 276270 },	-- Soup Stone
						},
					}),
					objective(2, {	-- 0/2 Unidentifiable Meat
						provider = { "i", 152671 },	-- Unidentifiable Meat
						coord = { 56.0, 17.8, TIRAGARDE_SOUND },
						cr = 127150,	-- Grimestone Chef
					}),
					objective(3, {	-- 0/1 Saurolisk Scale
						provider = { "i", 152675 },	-- Saurolisk Scale
						crs = {
							127203,	-- Grimestone Handler
							127290,	-- Mugg
						},
					}),
					objective(4, {	-- 0/1 Stirring Bone
						providers = {
							{ "i", 152678 },	-- Stirring Bone
							{ "o", 276838 },	-- Stirring Bone
						},
						coord = { 58.1, 14.6, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(47489, {	-- Stow and Go
				sourceQuests = { 53041 },	-- Sampling the Goods
				provider = { "n", 134166 },	-- Flynn Fairwind
				coord = { 75.8, 49.0, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak with Flynn
						provider = { "n", 134166 },	-- Flynn Fairwind
						coord = { 75.8, 49.0, TIRAGARDE_SOUND },
					}),
					objective(3, {	-- 0/1 Hide in Barrel of Fish
						provider = { "n", 125297 },	-- Barrel of Fish
					}),
					i(252406, {	-- Green Boralus Market Tent (DECOR!)
						timeline = { ADDED_11_2_7 },
					}),
				},
			}),
			q(47486, {	-- Suspicious Shipments
				sourceQuests = { 47485 },	-- The Ashvane Trading Company
				provider = { "n", 122671 },	-- Cagney
				coord = { 76.7, 43.4, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
			}),
			q(52311, {	-- Sweete's Strongbox
				sourceQuests = { 52253 },	-- The Keys to Success in Freehold
				provider = { "n", 141032 },	-- Flynn Fairwind (mobileNPC)
				races = ALLIANCE_ONLY,
				-- Coordinates depend on where you finish the previous quest
				groups = {
					objective(2, {	-- 0/1 Open Sweete's Strongbox
						provider = { "n", 140739 },	-- Try to Open Sweete's Chest
					}),
				},
			}),
			q(48354, {	-- Tainted Shipments
				sourceQuests = {
					49292,	-- Algae Shakes
					48353,	-- Pulse of the Wharf
				},
				provider = { "n", 125922 },	-- Brother Therold
				coord = { 41.2, 27.0, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
			}),
			q(49734, {	-- Targeting a Turncoat
				sourceQuests = {
					51226,	-- Death From Two Sides
					49733,	-- Patching Up the Rear
				},
				provider = { "n", 130375 },	-- Tallis Skyheart
				coord = { 81.0, 42.4, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Fernn the Turncoat slain
						provider = { "n", 130369 },	-- Fernn the Turncoat
						coord = { 80.0, 38.6, TIRAGARDE_SOUND },
					}),
					i(155090),	-- Lieutenant Fernn's Ring
					i(158266),	-- Southport Searchlight
					i(158330),	-- Proudmoore Marine's Crest
				},
			}),
			q(49395, {	-- The Bears and the Bees
				sourceQuests = { 49393 },	-- The Roughnecks
				provider = { "n", 129003 },	-- Tagart
				coord = { 42.4, 22.2, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Sticky Bee Honey
						providers = {
							{ "i", 153595 },	-- Sticky Bee Honey
							{ "o", 278257 },	-- Beehive
						},
						coords = {
							{ 45.4, 18.9, TIRAGARDE_SOUND },
							{ 45.4, 20.4, TIRAGARDE_SOUND },
							{ 45.4, 22.4, TIRAGARDE_SOUND },
							{ 46.4, 19.6, TIRAGARDE_SOUND },
							{ 46.5, 21.2, TIRAGARDE_SOUND },
							{ 47.4, 18.1, TIRAGARDE_SOUND },
							{ 47.5, 19.3, TIRAGARDE_SOUND },
							{ 48.5, 18.3, TIRAGARDE_SOUND },
						},
					}),
					objective(2, {	-- 0/8 Scruffhide Bear slain
						provider = { "n", 129002 },	-- Scruffhide Bear
						coord = { 44.8, 21.2, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(48774, {	-- The Beatings Will Continue
				sourceQuests = { 48539 },	-- Freehold
				provider = { "n", 127537 },	-- Geraldine
				coord = { 79.2, 76.3, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Irontide Ruffian slain
						provider = { "n", 126720 },	-- Irontide Ruffian <Irontide Raiders>
						coord = { 74.0, 83.4, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/2 Irontide Overseer slain
						provider = { "n", 126770 },	-- Irontide Overseer <Irontide Raiders>
						coord = { 77.8, 77.4, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(49531, {	-- The Beauty of Marketing
				sourceQuests = { 50542 },	-- An Explosive Opportunity
				provider = { "n", 129858 },	-- Wulferd Fizzbracket
				coord = { 67.5, 55.7, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				qi = 155009,	-- Loaned S.E.L.F.I.E. Camera (PQI!)
				groups = {
					objective(2, {	-- 0/1 Geyser captured
						provider = { "n", 130044 },	-- Geyser
					}),
					objective(3, {	-- 0/1 Waterfall captured
						provider = { "n", 130045 },	-- Waterfall
					}),
					objective(4, {	-- 0/1 Ruined Robot captured
						provider = { "n", 130061 },	-- Ruined Robot
					}),
					i(158225),	-- Over-Engineered Flash Bulb
				},
			}),
			q(49399, {	-- The Big Job
				sourceQuests = {
					49398,	-- Raise a Glass!
					49401,	-- Rodrigo's Roost
				},
				provider = { "n", 126620 },	-- Flynn Fairwind
				coord = { 77.3, 83.9, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Bilge Rat Orders
						provider = { "i", 153680 },	-- Bilge Rat Orders
						crs = {
							128991,	-- Vulpera Padfoot <The Bilge Rats>
							128994,	-- Bristleback Horker <The Bilge Rats>
							128997,	-- Brinescale Wavecaller <The Bilge Rats>
							129009,	-- Vulpera Mixologist <The Bilge Rats>
							129140,	-- Ookin Crewman <The Bilge Rats>
							129252,	-- Brinescale Gladiator <The Bilge Rats>
							176273,	-- Bristleback Horker <The Bilge Rats>
							176275,	-- Vulpera Mixologist <The Bilge Rats>
						},
					}),
					objective(2, {	-- 0/1 Cutwater Corsair Orders
						provider = { "i", 153681 },	-- Cutwater Corsair Orders
						crs = {
							129013,	-- Cutwater Knife Juggler
							129025,	-- Cutwater Duelist
							129029,	-- Cutwater Reaver
							129030,	-- Cutwater Scoundrel
							129067,	-- Cutwater Card Shark
							176271,	-- Cutwater Duelist
							176276,	-- Cutwater Reaver
						},
					}),
					objective(3, {	-- 0/1 Blacktooth Bruiser Orders
						provider = { "i", 153682 },	-- Blacktooth Bruiser Orders
					}),
				},
			}),
			q(49218, {	-- The Castaways (A)
				provider = { "n", 128377 },	-- Beachcomber Bob
				coord = { 85.8, 83.5, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
			}),
			q(53442, {	-- The Castaways (H)
				provider = { "n", 128377 },	-- Beachcomber Bob
				coord = { 85.8, 83.5, TIRAGARDE_SOUND },
				races = HORDE_ONLY,
				isBreadcrumb = true,
			}),
			q(49302, {	-- The Deadliest Catch
				sourceQuests = {
					48370,	-- Death in the Depths
					48368,	-- Deep Sea Defilement
					48372,	-- Eldritch Invocations
					48367,	-- Those Aren't Fish Eggs
				},
				coord = { 35.0, 24.2, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/10 Erupting Darkness shot down
						provider = { "n", 132115 },	-- Erupting Darkness
						coord = { 36.5, 29.0, TIRAGARDE_SOUND },
					}),
					i(155053),	-- Scaleterror Slicer
					i(155079),	-- Thrashneck Gladius
					i(155072),	-- Wavetamer Trident
					i(155059),	-- Sea Priest's Spellblade
					i(158298),	-- Fishmonger's Gutter
					i(155057),	-- Anglepoint Repeater
					i(158296),	-- Angler's Longstaff
					i(158295),	-- Shark-Hunter Glaive
					i(155064),	-- Wharf-Porter Cudgel
					--
					h(i(161311)),	-- Crescent of Zak'rajan
					h(i(155272)),	-- Loa-Defender's Waraxe
				},
			}),
			q(51199, {	-- The Glory of the Hunt
				provider = { "n", 125042 },	-- Gora Layton
				coord = { 51.6, 27.2, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,	-- you get credit for this when turning in The Norwington Festival
			}),
			q(50544, {	-- The Hunters of Kennings Lodge
				sourceQuests = { 46728 },	-- The Nation of Kul Tiras
				provider = { "o", 281551 },	-- Help Wanted Poster
				coord = { 75.5, 49.8, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
			}),
			q(48558, {	-- The Irontide Crew
				sourceQuests = { 48539 },	-- Freehold
				provider = { "n", 126620 },	-- Flynn Fairwind
				coord = { 80.2, 75.2, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/3 Azerite Cutlass
						provider = { "i", 152719 },	-- Azerite Cutlass
						coord = { 77.1, 76.3, TIRAGARDE_SOUND },
						crs = {
							126719,	-- Irontide Cutthroat <Irontide Raiders>
							150465,	-- Ashvane Worker <Ashvane Trading Co.>
						},
					}),
					objective(2, {	-- 0/2 Trickshot's Azerite Powder Horn
						provider = { "i", 152720 },	-- Trickshot's Azerite Powder Horn
						coord = { 78.6, 77.6, TIRAGARDE_SOUND },
						cr = 126774,	-- Irontide Trickshot <Irontide Raiders>
					}),
					i(155077),	-- Ashvane Captain's Cutlass
					i(155058),	-- Irontide Gambler's Dagger
					i(155066),	-- Overseer's Authority
					i(155052),	-- Port-Ruffian's Cleaver
					i(155071),	-- Salty Dog's Harpoon
					i(155080),	-- Seafury Tamer
					i(155063),	-- Trickshot Speargun
					i(155073),	-- Waverider Warstaff
				},
			}),
			q(52253, {	-- The Keys to Success in Freehold
				sourceQuests = { 52252 },	-- An Explosive Entrance
				provider = { "n", 140732 },	-- Flynn Fairwind
				coord = { 76.9, 82.8, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Reed's Strongbox Key
						provider = { "i", 161476 },	-- Reed's Strongbox Key
						coord = { 73.2, 84.2, TIRAGARDE_SOUND },
						cr = 140913,	-- Reed 'The Flirt' Fisc <Irontide Raiders>
					}),
					objective(2, {	-- 0/1 Beckett's Strongbox Key
						provider = { "i", 161477 },	-- Beckett's Strongbox Key
						coord = { 77.8, 80.4, TIRAGARDE_SOUND },
						cr = 140914,	-- Beckett 'Salty Dog' Ogden <Irontide Raiders>
					}),
					objective(3, {	-- 0/1 Luna's Strongbox Key
						provider = { "i", 161478 },	-- Luna's Strongbox Key
						coord = { 75.2, 84.4, TIRAGARDE_SOUND },
						cr = 140915,	-- Luna 'Stabby' Roscoe <Irontide Raiders>
					}),
				},
			}),
			q(48003, {	-- The Lord's Behest
				sourceQuests = {
					48196,	-- Following Eddie's Trail
					48597,	-- Saurolisk Escape
					48195,	-- Troublesome Troglodytes
				},
				provider = { "n", 127144 },	-- Melissa Kenny
				coord = { 54.5, 19.4, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
			}),
			q(48070, {	-- The Norwington Festival
				provider = { "o", 281230 },	-- Formal Invitation
				coord = { 67.1, 24.8, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
			}),
			q(48903, {	-- The Perfect Horse, of Course
				sourceQuests = {
					48898,	-- Lucky Charm
					48902,	-- Monstrous Energy
					48899,	-- Safety First
				},
				provider = { "n", 127492 },	-- Majo
				coord = { 51.2, 25.9, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Goldie inspected
						provider = { "n", 128476 },	-- Goldie
						coord = { 51.6, 25.6, TIRAGARDE_SOUND },
					}),
					objective(3, {	-- 0/1 Scout inspected
						provider = { "n", 128478 },	-- Scout
						coord = { 51.8, 25.8, TIRAGARDE_SOUND },
					}),
					objective(4, {	-- 0/1 Avalon inspected
						provider = { "n", 124847 },	-- Avalon
						coord = { 51.8, 26.0, TIRAGARDE_SOUND },
					}),
					objective(5, {	-- 0/1 Maxwell inspected
						provider = { "n", 127618 },	-- Maxwell
						coord = { 51.8, 26.2, TIRAGARDE_SOUND },
					}),
					i(158229),	-- Lucktail Riding Cloak
					i(158267),	-- Tortollan Traveling Lantern
					i(155082),	-- Durable Seashell Barrier
				},
			}),
			q(49393, {	-- The Roughnecks
				provider = { "o", 278252 },	-- Job Flyer
				coords = {
					{ 42.4, 27.2, TIRAGARDE_SOUND },
					{ 51.7, 29.7, TIRAGARDE_SOUND },
				},
				races = ALLIANCE_ONLY,
			}),
			q(49229, {	-- The Ruins Fought Back
				sourceQuests = { 50700 },	-- Drust in Time
				provider = { "n", 128381 },	-- Drogrin Alewhisker
				coord = { 62.7, 29.8, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Ancient Protector slain
						provider = { "n", 128285 },	-- Ancient Protector
						coord = { 62.8, 28.2, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(49039, {	-- The Start of a Monster Hunt
				sourceQuests = { 49072 },	-- Westward Noble
				provider = { "n", 127481 },	-- Lord Kennings
				coord = { 70.8, 61.9, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Bloodstained Fur Tuft
						provider = { "i", 153010 },	-- Bloodstained Fur Tuft
					}),
				},
			}),
			q(48077, {	-- The Stoat Hunt
				sourceQuests = { 48070 },	-- The Norwington Festival
				provider = { "n", 125309 },	-- Abbey Watkins
				coord = { 55.4, 24.6, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Soft Stoat Pelt
						provider = { "i", 152642 },	-- Soft Stoat Pelt
						coord = { 55.8, 25.2, TIRAGARDE_SOUND },
						cr = 125327,	-- Faintstep Stoat
					}),
					i(158279),	-- Freebooter Bindings
					i(158249),	-- Freebooter Pants
					i(158276),	-- Navigator's Bindings
					i(158247),	-- Navigator's Pants
					i(158278),	-- Outrigger Bindings
					i(158248),	-- Outrigger Links
					i(158246),	-- Sea Raider's Chausses
					i(158277),	-- Sea Raider's Wristguards
					--
					h(i(158672)),	-- Jambani Bracers
					h(i(158674)),	-- Rastari Wristwraps
					h(i(158675)),	-- Zanchuli Bracelets
				},
			}),
			q(50058, {	-- The Witch's Pet
				sourceQuests = { 48369 },	-- Emergent Strategy
				provider = { "n", 134325 },	-- Terrence Foster
				coord = { 72.9, 17.5, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Mossfang Matriarch slain
						provider = { "n", 129833 },	-- Mossfang Matriarch
						coord = { 73.4, 18.6, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(48365, {	-- The Young Lord Stormsong
				sourceQuests = {
					48355,	-- Evacuate the Premises
					48354,	-- Tainted Shipments
				},
				provider = { "n", 126308 },	-- Keegan Alby
				coord = { 39.5, 26.6, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Brother Conway slain
						provider = { "n", 125961 },	-- Brother Conway
						coord = { 39.4, 31.6, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(55648, {	-- This is Our Vault Now
				sourceQuests = { 55647 },	-- A Quick Ear Hustle
				provider = { "n", 152578 },	-- Gazlowe
				coord = { 65.6, 64.6, TIRAGARDE_SOUND },
				races = HORDE_ONLY,
			}),
			q(48367, {	-- Those Aren't Fish Eggs
				sourceQuests = { 48366 },	-- Paddle to Safety
				provider = { "n", 128679 },	-- Rosaline Madison
				coord = { 35.0, 24.2, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/30 Corrupted Egg destroyed
						provider = { "n", 126285 },	-- Corrupted Egg
						coord = { 33.2, 26.8, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(49451, {	-- Time Off Requests
				sourceQuests = { 50699 },	-- Worker's Rights
				provider = { "n", 129669 },	-- Benjamin Algerson
				coord = { 68.8, 19.9, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Entangled Lumberjacks freed
						provider = { "n", 129745 },	-- Entangled Lumberjack
						coord = { 67.4, 19.4, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/5 Entangled Lumberjack slain
						provider = { "n", 134586 },	-- Entangled Lumberjack
						coord = { 68.0, 18.0, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(52445, {	-- Tol Dagor: The Fourth Key
				sourceQuests = { 52311 },	-- Sweete's Strongbox
				provider = { "n", 140732 },	-- Flynn Fairwind
				coord = { 75.3, 48.8, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Overseer Korgus slain
						provider = { "n", 127503 },	-- Overseer Korgus <Ashvane Company>
					}),
					objective(2, {	-- 0/1 Ashvane Skeleton Key
						providers = {
							{ "i", 162008 },	-- Ashvane Skeleton Key
							{ "o", 293959 },	-- Ashvane Skeleton Keys
						},
					}),
					objective(3, {	-- 0/1 Speak with Flynn Fairwind at Harbormaster's Office
						provider = { "n", 140732 },	-- Flynn Fairwind
						coord = { 77.0, 82.8, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(48516, {	-- Toxic Community
				provider = { "n", 126511 },	-- Skinner MacGuff
				coord = { 82.7, 72.8, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/50 Toxic Stinger
						provider = { "i", 152514 },	-- Toxic Stinger
						crs = {
							126243,	-- Venomspine Saurolisk
							126369,	-- Marrowfly
						},
					}),
				},
			}),
			q(49407, {	-- Trixie Business
				sourceQuests = { 49290 },	-- Aged to Perfection
				provider = { "n", 128903 },	-- Carentan
				coord = { 76.9, 86.0, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 First Mate Trixie Tornsail slain
						provider = { "n", 129887 },	-- First Mate Trixie Tornsail <Irontide Raiders>
						coord = { 76.4, 82.6, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(48195, {	-- Troublesome Troglodytes
				sourceQuests = { 48670 },	-- Runaway Rider
				provider = { "n", 127144 },	-- Melissa Kenny
				coord = { 54.4, 19.4, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Grimestone Bully slain
						provider = { "n", 125467 },	-- Grimestone Bully
						coord = { 56.2, 17.6, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/3 Grimestone Thrower slain
						provider = { "n", 125469 },	-- Grimestone Thrower
						coord = { 55.0, 17.0, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(50531, {	-- Under Their Noses
				sourceQuests = {
					47487,	-- Labor Dispute
					50573,	-- Message from the Management
					47488,	-- Small Haulers
					47486,	-- Suspicious Shipments
				},
				provider = { "n", 121239 },	-- Flynn Fairwind
				coord = { 78.0, 47.9, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
			}),
			q(51358, {	-- WANTED: Gryphon 'Nappers
				provider = { "o", 288641 },	-- WANTED: Gryphon 'Nappers
				coord = { 66.8, 24.3, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Lindel the Snatcher slain
						provider = { "n", 137367 },	-- Lindel the Snatcher
						coord = { 67.2, 21.8, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/1 Silent Boris slain
						provider = { "n", 137369 },	-- Silent Boris
						coord = { 67.2, 21.8, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(49069, {	-- WANTED: Ol' Frostclaw
				provider = { "o", 277199 },	-- Weathered Job List
				coord = { 76.1, 65.4, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Old Frostclaw slain
						provider = { "n", 128093 },	-- Old Frostclaw
						coord = { 79.8, 65.6, TIRAGARDE_SOUND },
					}),
					i(158243),	-- Navigator's Legwraps
					i(158245),	-- Freebooter Trousers
					i(158244),	-- Outrigger Chausses
					i(158242),	-- Sea Raider's Legplates
					i(158272),	-- Navigator's Bands
					i(158275),	-- Freebooter Wristwraps
					i(158274),	-- Outrigger Shackles
					i(158273),	-- Sea Raider's Armplates
				},
			}),
			q(51384, {	-- WANTED: Quartermaster Ssylis (A)
				provider = { "o", 289361 },	-- WANTED: Quartermaster Ssylis
				coord = { 42.2, 27.2, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Quartermaster Ssylis slain
						provider = { "n", 137519 },	-- Quartermaster Ssylis <The Bilge Rats>
						coord = { 30.4, 17.8, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(53454, {	-- WANTED: Quartermaster Ssylis (H)
				provider = { "o", 298849 },	-- Wanted Poster
				coord = { 39.7, 17.8, TIRAGARDE_SOUND },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Quartermaster Ssylis slain
						provider = { "n", 137519 },	-- Quartermaster Ssylis <The Bilge Rats>
						coord = { 30.4, 17.8, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(51367, {	-- WANTED: Raging Earthguard (A)
				provider = { "o", 289310 },	-- WANTED: Raging Earthguard
				coord = { 53.0, 28.3, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Raging Earthguard slain
						provider = { "n", 137426 },	-- Raging Earthguard
						coord = { 47.4, 32.4, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(53451, {	-- WANTED: Raging Earthguard (H)
				provider = { "o", 298849 },	-- Wanted Poster
				coord = { 39.7, 17.8, TIRAGARDE_SOUND },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Raging Earthguard slain
						provider = { "n", 137426 },	-- Raging Earthguard
						coord = { 47.4, 32.4, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(51368, {	-- WANTED: The Hornet (A)
				provider = { "o", 289313 },	-- WANTED: The Hornet
				coord = { 42.2, 22.9, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 The Hornet slain
						provider = { "n", 137450 },	-- The Hornet
						coord = { 47.2, 18.2, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(53440, {	-- WANTED: The Hornet (H)
				sourceQuests = { 52127 },	-- The Wolf's Den
				provider = { "o", 298778 },	-- Wanted Poster
				coord = { 62.8, 14.0, TIRAGARDE_SOUND },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 The Hornet slain
						provider = { "n", 137450 },	-- The Hornet
						coord = { 47.2, 18.2, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(53438, {	-- WANTED: Wyvern Poachers
				sourceQuests = { 52127 },	-- The Wolf's Den
				provider = { "o", 298778 },	-- Wanted Poster
				coord = { 62.8, 14.0, TIRAGARDE_SOUND },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Lindel the Snatcher slain
						provider = { "n", 137367 },	-- Lindel the Snatcher
						coord = { 67.2, 21.8, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/1 Silent Boris slain
						provider = { "n", 137369 },	-- Silent Boris
						coord = { 67.2, 21.8, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(49431, {	-- Warm and Cozy
				sourceQuests = { 49418 },	-- Big Boss
				provider = { "n", 130478 },	-- Griddon
				coord = { 44.8, 15.5, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					i(153697),	-- Steamy Essence (QI!)
					i(158289),	-- Navigator's Cinch
					i(158291),	-- Freebooter Waistwrap
					i(158290),	-- Outrigger Cincture
					i(158288),	-- Sea Raider's Buckle
					i(160082),	-- Griddon's Satin Towel
				},
			}),
			q(49433, {	-- Wendies
				sourceQuests = { 49418 },	-- Big Boss
				provider = { "n", 129291 },	-- Boss Tak
				coord = { 42.0, 16.7, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Wendigo slain
						providers = {
							{ "n", 129524 },	-- Glacial Wendigo
							{ "n", 129571 },	-- Savage Wendigo
						},
						coords = {
							{ 39.8, 13.0, TIRAGARDE_SOUND },
							{ 41.4, 13.8, TIRAGARDE_SOUND },
						},
					}),
				},
			}),
			q(49072, {	-- Westward Noble
				sourceQuests = {
					48873,	-- A Grizzly End
					48879,	-- A Hunt for Hawk Eggs
					48874,	-- Pardon Our Rust
				},
				provider = { "n", 127161 },	-- Alanna Holton
				coord = { 75.8, 65.8, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
			}),
			q(49435, {	-- Where'd They Go?
				sourceQuests = { 49418 },	-- Big Boss
				provider = { "n", 129291 },	-- Boss Tak
				coord = { 42.0, 16.7, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Find evidence of the missing Roughnecks
						provider = { "o", 278357 },	-- Bloodied Boot
						coord = { 42.3, 15.6, TIRAGARDE_SOUND },
					}),
					objective(2, {	-- 0/1 Find the Supply Cart
						provider = { "o", 278809 },	-- Roughneck Supplies
						coord = { 43.7, 14.7, TIRAGARDE_SOUND },
					}),
					objective(3, {	-- 0/1 Search for more clues
						provider = { "o", 278359 },	-- Roughneck Axe
						coord = { 41.5, 13.9, TIRAGARDE_SOUND },
					}),
					objective(4, {	-- 0/1 Find the Roughneck's last location
						provider = { "o", 278361 },	-- Discarded Rucksack
						coord = { 39.7, 13.4, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(49467, {	-- Witch of the Woods
				sourceQuests = {
					49450,	-- Incident Reports
					49454,	-- Pest Prevention
					49468,	-- Required Webinar
				},
				provider = { "n", 129669 },	-- Benjamin Algerson
				coord = { 70.0, 18.5, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Petula's Locket
						provider = { "i", 155586 },	-- Petula's Locket
						coord = { 70.4, 13.8, TIRAGARDE_SOUND },
						cr = 129625,	-- Witch of the Woods
					}),
					i(158219),	-- Petula's Locket
				},
			}),
			q(50699, {	-- Worker's Rights
				provider = { "n", 134776 },	-- Davey Brindle
				coord = { 67.4, 24.0, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
			}),
			q(54087, {	-- You Must be This Height (A)
				sourceQuests = { 54945 },	-- Let's Get It Started
				provider = { "n", 149877 },	-- Tinkmaster Overspark
				coord = { 65.8, 66.3, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(3, {	-- 0/1 Tri-dimensional Coordinates
						providers = {
							{ "i", 167039 },	-- Tri-dimensional Coordinates
							{ "o", 321845 },	-- Tri-dimensional Coordinates
						},
						coord = { 65.9, 66.4, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(55632, {	-- You Must Be This Height (H)
				sourceQuests = { 55630 },	-- Let's Get It Started
				provider = { "n", 149809 },	-- Gazlowe
				coord = { 65.8, 66.3, TIRAGARDE_SOUND },
				races = HORDE_ONLY,
				groups = {
					objective(3, {	-- 0/1 Tri-dimensional Coordinates
						providers = {
							{ "i", 168218 },	-- Tri-dimensional Coordinates
							{ "o", 325907 },	-- Tri-dimensional Coordinates
						},
						coord = { 65.9, 66.4, TIRAGARDE_SOUND },
					}),
				},
			}),
			n(BONUS_OBJECTIVES, {
				-- #if AFTER MID
				description = [[~L.HOUSING_ENDEAVORS_E_G_THE_TORTOLLAN_ENDEAVOR_CAN_DESCRIPTION]],
				-- #endif
				groups = sharedData({
					lockCriteria = { 1, "lvl", 50 },
					races = ALLIANCE_ONLY,
				},{
					q(49300, {	-- Creature Corruption
						sourceQuest = 48366,	-- Paddle to Safety
						groups = {
							objective(1, {	-- 0/100% Purge the corruption
								providers = {
									{ "n", 126656 },	-- Distorted Scaleterror
									{ "n", 126189 },	-- Mindbent Thrashneck
									{ "n", 129229 },	-- Voidtouched Bloodseeker
									{ "n", 141824 },	-- Hunting Bloodseeker
								},
								coords = {
									{ 32.6, 24.6, TIRAGARDE_SOUND },
									{ 31.6, 22.0, TIRAGARDE_SOUND },
									{ 31.8, 22.6, TIRAGARDE_SOUND },
									{ 31.4, 28.0, TIRAGARDE_SOUND },
								},
							}),
						},
					}),
					q(49739, {	-- Enemies at the Gate
						description = YOU_MUST_ACCEPT_FOR_KUL_TIRAS_IN_ORDER_DESCRIPTION,
						sourceQuest = 49736,	-- For Kul Tiras!
						groups = {
							objective(1, {	-- 0/100% Defend Daelin's Gate
								providers = {
									{ "n", 131302 },	-- Irontide Pillager <Irontide Raiders>
									{ "n", 131307 },	-- Blacktooth Brute <Blacktooth Brawlers>
									{ "n", 132043 },	-- Irontide Cannoneer <Irontide Raiders>
									{ "n", 131303 },	-- Irontide Brinecaster <Irontide Raiders>
									{ "n", 131462 },	-- Blacktooth Guzzler <Blacktooth Brawlers>
									{ "n", 131304 },	-- Vulpera Padfoot <The Bilge Rats>
									{ "n", 131447 },	-- Bristleback Pounder <The Bilge Rats>
									{ "n", 131305 },	-- Brinescale Wavecaller <The Bilge Rats>
									{ "n", 131770 },	-- Vulpera Firefox <The Bilge Rats>
									{ "n", 131306 },	-- Cutwater Reaver <Cutwater Corsairs>
									{ "o", 293711 },	-- Sack of Booty
									{ "n", 141559 },	-- Inactive Harvest Thresher
								},
							}),
						},
					}),
					q(50009, {	-- Shipwreck Recovery Crew
						sourceQuest = 50026,	-- Save our Shipmates
						groups = {
							objective(1, {	-- 0/100% Kill Creatures and Collect Cargo
								providers = {
									{ "n", 123192 },	-- Alluring Siren
									{ "n", 123868 },	-- Lichenjaw Saurolisk
									{ "n", 145203 },	-- Blighted Lichenjaw
									{ "o", 280992 },	-- Siren Wind Chimes
									{ "o", 280361 },	-- Shipwrecked Supplies
								},
							}),
						},
					}),
					q(49529, {	-- Spring Cleaning
						description = YOU_MUST_ACCEPT_MAKING_MYSTERIES_IN_ORDER_FOR_DESCRIPTION,
						sourceQuest = 49897,	-- Making Mysteries
						groups = {
							objective(1, {	-- 0/100% Fizzsprings Resort cleaned
								providers = {
									{ "n", 128768 },	-- Hissing Swell
									{ "o", 277203 },	-- Soaked Plank
									{ "n", 129988 },	-- Gelatinous Sulfur
									{ "o", 278479 },	-- Volatile Bubble
									{ "o", 279391 },	-- Rusted Debris
								},
							}),
						},
					}),
				}),
			}),
			-- Want to see q49310 The Prophet's Ploy? Its under Boralus>Quests
--[[	raw quest list to check against
			-- Unknown
			q(48104, {	-- A Greater Challenge
				races = ALLIANCE_ONLY,
			}),
			q(52151, {	-- A Nation United
				races = ALLIANCE_ONLY,
			}),
			q(47894, {	-- Jump Around
				races = ALLIANCE_ONLY,
			}),
			q(49661, {	-- Locally Sourced Eggs
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Coilscale Egg
						provider = { "i", 155660 },	-- Coilscale Egg
					}),
				},
			}),
			q(54618, {	-- Paragon of the 7th Legion
				races = ALLIANCE_ONLY,
			}),
			q(54629, {	-- Paragon of the Proudmoore Admiralty
				races = ALLIANCE_ONLY,
			}),
			q(49408, {	-- Pirate Dice
				races = ALLIANCE_ONLY,
			}),
			q(49464, {	-- Saurolisk Tails
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Saurolisk Tail
						provider = { "i", 155663 },	-- Saurolisk Tail
						crs = {
							123868,	-- Lichenjaw Saurolisk
							145203,	-- Blighted Lichenjaw
						},
					}),
				},
			}),
			q(47695, {	-- Sound the Alarm
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Alluring Siren slain
						provider = { "n", 123192 },	-- Alluring Siren
						coord = { 53.6, 35.6, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(50350, {	-- We Need a Chemist
				races = ALLIANCE_ONLY,
			}),
]]--
		}),
	},
});
