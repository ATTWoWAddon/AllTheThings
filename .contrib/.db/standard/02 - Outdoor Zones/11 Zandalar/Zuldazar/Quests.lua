---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local YOU_HAVE_TO_ENABLE_WAR_MODE_TO_GET_DESCRIPTION = createLocalizationString({
	readable = "You have to enable War Mode to get this quest.",
	constant = "YOU_HAVE_TO_ENABLE_WAR_MODE_TO_GET_DESCRIPTION",
	export = true,
	text = {
		en = "You have to enable War Mode to get this quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "你必须启用战争模式才能获得此任务。",
		-- TODO: tw = "",
	},
});

local ASPIRANTS_EQUIPMENT_CACHE = i(167744, {	-- Aspirant's Equipment Cache
	sym = {
		{ "sub", "pvp_gear_base", EXPANSION.BFA, SEASON_CORRUPTED, PVP_ASPIRANT },{"merge"},	-- BFA header > Season 4 header > Aspirant gear header
		{ "pop" },	-- discard Aspirant / Combatant Gear header
		{ "pop" },	-- discard item type headers
		{ "modID", 47 },	-- blue. still the wrong iLvl because i can't also apply 2, but it looks better
	},
});

maproot(ZANDALAR, ZULDAZAR, {
	timeline = { ADDED_8_0_1 },
	groups = {
		n(QUESTS, {
			-- TODO: shit that needs solving:
			-- what unlocks "productive pests"/"crabulous feast"?  the other two quests in the area (76.4, 48.7) are available with no prerequisites, not even starting the zuldazar/dazar'alor, but as soon as you land in the port of dazar'alor for the first time after the pre-BFA stuff.
			-- when does "keep them on task" (breadcrumb for area mentioned above) unlock?  could be as early as "terrace of the chosen" or as late as "mistress of lies," which is when i saw it.
			-- when are "sandscar breach" and "the bones of xibala" available?  i picked them up after "the king's gambit," but they may be available slightly earlier.
			-- when does "who seeks the seekers?" (in dazar'alor) become available?  seen as early as "the prophet's ploy," but may be available sooner.
			-- when does "king da'ka" become available?  didn't see it until after i picked up the breadcrumb for the area after turning in "the prophet's ploy," but may be available sooner. "kaja'mite ore dust" (in the same area) requires zero prereqs, not even the intro to dazar'alor, but this quest wasn't available then.
			-- when does "lil' tika" become available?  saw it after "the king's gambit" but not sure if that's the requirement to unlock. the other quests in the area are available prior to doing any quests in dazar'alor or zuldazar.
			-- possible that "hunting the hunter" only requires "predatory."  check!
			-- figure out if "prepare for a siege" is a breadcrumb for anything. there was no follow-up quest to take so i'm not sure if this quest is a requirement for something or just flavor.
			-- for "how to train your direhorn," i never got the version of "away from the herd" that is questID #55249, just #55244. figure out if 55249 is used/unused and if/when it appears.
			pvp(n(PVP, {
				n(AZERITE_ESSENCES, {
					i(169902, {	-- Finger-Bone Trophy of Battle (Rank 1)
						description = [[~L.REQUIRES_EARNING_CONQUEST_AND_OPENING_YOUR_WEEKLY_CHEST_DESCRIPTION]],
					}),
					i(169901, {	-- Etched Bone Trophy of the Vanquished (Rank 2)
						description = [[~L.REQUIRES_REACHING_RATING_IN_PVP_AND_OPENING_YOUR_DESCRIPTION]],
					}),
					i(169900, {	-- Rib-Bone Choker of Dominance (Rank 3)
						description = [[~L.THE_AMOUNT_OF_BURGEONING_BATTLEFIELD_FUROR_YOU_RECEIVE_DESCRIPTION]],
						cost = { { "i", 169590, 15 } },	-- 15x Burgeoning Battlefield Furor
					}),
					i(169899, {	-- Polished Skull Trophy (Rank 4)
						description = [[~L.REQUIRES_REACHING_ELITE_RATING_IN_PVP_AND_OPENING_DESCRIPTION]],
						cost = { { "i", 169590, 15 } },	-- 15x Burgeoning Battlefield Furor
						u = REMOVED_FROM_GAME,	-- PvP Elite/Gladiator
					}),
				}),
				q(52958, {	-- Call to Arms: Drustvar
					provider = { "n", 143536 },	-- High Warlord Volrath
					coord = { 51.5, 58.1, ZULDAZAR },
					races = HORDE_ONLY,
					isWeekly = true,
					groups = {
						ASPIRANTS_EQUIPMENT_CACHE,
						i(169614),	-- Call to Arms Distinction
					},
				}),
				q(56650, {	-- Call to Arms: Mechagon
					provider = { "n", 143536 },	-- High Warlord Volrath
					coord = { 51.5, 58.1, ZULDAZAR },
					races = HORDE_ONLY,
					isWeekly = true,
					groups = {
						ASPIRANTS_EQUIPMENT_CACHE,
						i(169614),	-- Call to Arms Distinction
					},
				}),
				q(56148, {	-- Call to Arms: Nazjatar
					sourceQuests = { 55500 },	-- Save a Friend
					provider = { "n", 143536 },	-- High Warlord Volrath
					coord = { 51.5, 58.1, ZULDAZAR },
					races = HORDE_ONLY,
					isWeekly = true,
					groups = {
						ASPIRANTS_EQUIPMENT_CACHE,
						i(169614),	-- Call to Arms Distinction
					},
				}),
				q(52954, {	-- Call to Arms: Nazmir
					provider = { "n", 143536 },	-- High Warlord Volrath
					coord = { 51.5, 58.1, ZULDAZAR },
					races = HORDE_ONLY,
					isWeekly = true,
					groups = {
						ASPIRANTS_EQUIPMENT_CACHE,
						i(169614),	-- Call to Arms Distinction
					},
				}),
				q(52957, {	-- Call to Arms: Stormsong Valley
					provider = { "n", 143536 },	-- High Warlord Volrath
					coord = { 51.5, 58.1, ZULDAZAR },
					races = HORDE_ONLY,
					isWeekly = true,
					groups = {
						ASPIRANTS_EQUIPMENT_CACHE,
						i(169614),	-- Call to Arms Distinction
					},
				}),
				q(52956, {	-- Call to Arms: Tiragarde Sound
					provider = { "n", 143536 },	-- High Warlord Volrath
					coord = { 51.5, 58.1, ZULDAZAR },
					races = HORDE_ONLY,
					isWeekly = true,
					groups = {
						ASPIRANTS_EQUIPMENT_CACHE,
						i(169614),	-- Call to Arms Distinction
					},
				}),
				q(59016, {	-- Call to Arms: Uldum
					provider = { "n", 143536 },	-- High Warlord Volrath
					coord = { 51.5, 58.1, ZULDAZAR },
					races = HORDE_ONLY,
					isWeekly = true,
					groups = {
						ASPIRANTS_EQUIPMENT_CACHE,
						i(169614),	-- Call to Arms Distinction
					},
				}),
				q(59017, {	-- Call to Arms: Vale of Eternal Blossoms
					provider = { "n", 143536 },	-- High Warlord Volrath
					coord = { 51.5, 58.1, ZULDAZAR },
					races = HORDE_ONLY,
					isWeekly = true,
					groups = {
						ASPIRANTS_EQUIPMENT_CACHE,
						i(169614),	-- Call to Arms Distinction
					},
				}),
				q(52953, {	-- Call to Arms: Vol'dun
					provider = { "n", 143536 },	-- High Warlord Volrath
					coord = { 51.5, 58.1, ZULDAZAR },
					races = HORDE_ONLY,
					isWeekly = true,
					groups = {
						ASPIRANTS_EQUIPMENT_CACHE,
						i(169614),	-- Call to Arms Distinction
					},
				}),
				q(52952, {	-- Call to Arms: Zuldazar
					provider = { "n", 143536 },	-- High Warlord Volrath
					coord = { 51.5, 58.1, ZULDAZAR },
					races = HORDE_ONLY,
					isWeekly = true,
					groups = {
						ASPIRANTS_EQUIPMENT_CACHE,
						i(169614),	-- Call to Arms Distinction
					},
				}),
				q(53338, {	-- Prove Your Worth
					provider = { "n", 143551 },	-- Centurion Firescream
					coord = { 51.56, 58.06, ZULDAZAR },
					races = HORDE_ONLY,
					groups = {
						i(163604, {	-- Net-o-Matic 5000
							filterID = CONSUMABLES,
						}),
					},
				}),
				q(56500, {	-- Storming the Battlefields!
					provider = { "n", 143555 },	-- Xander Silberman
					coord = { 51.6, 58.2, ZANDALAR },
					races = HORDE_ONLY,
					sym = {{ "select", "itemID",
						168920,	-- Azerite-Encrusted Timequartz (Rank 1)
						168442,	-- Roiling Blood of the Vanquished (Rank 1)
						168578,	-- Sphere of Suppressed Force (Rank 1)
					}},
				}),
				q(53053, {	-- To The Mugambala!
					description = YOU_HAVE_TO_ENABLE_WAR_MODE_TO_GET_DESCRIPTION,
					provider = { "n", 138708 },	-- Garona Halforcen
					coord = { 58.4, 62.6, DAZARALOR },
					races = HORDE_ONLY,
					lvl = 110,
				}),
				q(53054, {	-- Dueler's Guild
					sourceQuests = { 53053 },	-- To The Mugambala!
					provider = { "n", 143536 },	-- High Warlord Volrath
					coord = { 51.5, 58.2, ZULDAZAR },
					races = HORDE_ONLY,
					lvl = 110,
					groups = {
						objective(1, {	-- 0/1 Speak to a Rastari Guard at The Mugambala
							provider = { "n", 137719 },	-- Rastari Guard
							coord = { 51.6, 58.4, ZULDAZAR },
						}),
					},
				}),
			})),
			q(50393, {	-- A Child of Pa'ku
				qs = 157782,	-- Pterrordax Egg (QS!)
				races = HORDE_ONLY,
			}),
			q(48399, {	-- A Dark (Iron) Tide
				sourceQuests = { 48317 },	-- A Nose for Magic
				provider = { "n", 131580 },	-- Apprentice Telemancer Astrandis
				coord = { 40.0, 76.5, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/7 Dark Iron dwarves slain
						providers = {
							{ "n", 131814 },	-- Dark Iron Grenadier
							{ "n", 132188 },	-- Dark Iron Earthbreaker
						},
						coords = {
							{ 38.6, 72.6, ZULDAZAR },
							{ 39.4, 72.8, ZULDAZAR },
						},
					}),
				},
			}),
			q(55251, {	-- A Daughter of Torcali #1
				sourceQuests = { 55258 },	-- Sleep, Eat, Repeat
				provider = { "n", 151319 },	-- Li'zal
				coord = { 68.1, 41.7, ZULDAZAR },
				races = HORDE_ONLY,
				isDaily = true,
				groups = {
					objective(1, {	-- 0/1 Child of Torcali rescued
						providers = {
							{ "n", 135304 },	-- Territorial Razorwing
							{ "n", 151931 },	-- Child of Torcali
						},
						coords = {
							{ 62.0, 45.6, ZULDAZAR },
							{ 65.0, 42.0, ZULDAZAR },
						},
					}),
				},
			}),
			q(55243, {	-- A Daughter of Torcali #2
				sourceQuests = { 55507 },	-- Torcali's Blessing
				provider = { "n", 151319 },	-- Li'zal
				coord = { 68.1, 41.7, ZULDAZAR },
				races = HORDE_ONLY,
				isDaily = true,
				groups = {
					objective(1, {	-- 0/1 Child of Torcali rescued
						providers = {
							{ "n", 152296 },	-- Hungry Savagelands Juvenile
							{ "n", 152299 },	-- Child of Torcali
						},
						coord = { 71.0, 34.4, ZULDAZAR },
					}),
				},
			}),
			q(50331, {	-- A Different Outcome
				sourceQuests = { 51407 },	-- Find Their Words
				provider = { "n", 129717 },	-- Akru
				coord = { 70.6, 64.9, ZULDAZAR },
				isBreadcrumb = true,
			}),
			q(48581, {	-- A Good Spanking
				sourceQuests = { 47261 },	-- How to Train Your Direhorn
				provider = { "n", 122009 },	-- Kraal Master B'khor
				coord = { 67.6, 43.4, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					i(158411),	-- Jambani Girdle
					i(158434),	-- Jambani Legwraps
					i(158408),	-- Rastari Girdle
					i(158431),	-- Rastari Legplates
					i(158410),	-- Torcalin Chain
					i(158433),	-- Torcalin Greaves
					i(158409),	-- Zanchuli Cincture
					i(158432),	-- Zanchuli Trousers
				},
			}),
			q(55250, {	-- A Growing Appetite
				sourceQuests = { 55258 },	-- Sleep, Eat, Repeat
				provider = { "n", 151286 },	-- Child of Torcali
				coord = { 68.2, 41.8, ZULDAZAR },
				races = HORDE_ONLY,
				isDaily = true,
				groups = {
					objective(2, {	-- 0/1 Meatminder Teki slain
						provider = { "n", 135249 },	-- Meatminder Teki
						coord = { 66.8, 41.6, ZULDAZAR },
					}),
				},
			}),
			q(55252, {	-- A Loa Without a Temple
				sourceQuests = { 55254 },	-- An Unending Sleep
				provider = { "n", 121706 },	-- Beastlord L'kala
				coord = { 66.8, 42.5, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Visit the Shrine of Torcali
						provider = { "n", 148363 },	-- Torcali
					}),
					objective(2, {	-- 0/1 Follow the spirit
						provider = { "i", 167545 },	-- L'kala's Offering
					}),
					objective(3, {	-- 0/5 Torcali's Trail slain
						provider = { "n", 151253 },	-- Torcali's Trail
					}),
				},
			}),
			q(48317, {	-- A Nose for Magic
				sourceQuests = {
					47228,	-- Xibalan Ecology
					50043,	-- Archaeological Efficiency
					47235,	-- Scrying for the Eye
				},
				provider = { "n", 131580 },	-- Apprentice Telemancer Astrandis
				coord = { 43.9, 72.1, ZULDAZAR },
				races = HORDE_ONLY,
			}),
			q(50801, {	-- A Nose for Ptrouble #1
				sourceQuests = { 50402 },	-- SKREEEEE! (#1)
				provider = { "n", 135308 },	-- Wingminder Goja
				coord = { 70.8, 50.9, ZULDAZAR },
				races = HORDE_ONLY,
				isDaily = true,
				groups = {
					objective(1, {	-- 0/1 Kua'fon rescued
						providers = {
							{ "n", 135303 },	-- Kua'fon
							{ "n", 135304 },	-- Territorial Razorwing
						},
						coords = {
							{ 70.8, 50.8, ZULDAZAR },
							{ 62.0, 45.6, ZULDAZAR },
						},
					}),
				},
			}),
			q(50838, {	-- A Nose for Ptrouble #2
				sourceQuests = { 50412 },	-- Back to the Nest
				provider = { "n", 135308 },	-- Wingminder Goja
				coord = { 70.7, 50.8, ZULDAZAR },
				cost = { { "i", 158906, 8 } },	-- 8x Shimmerfin Flesh
				races = HORDE_ONLY,
				isDaily = true,
				groups = {
					objective(1, {	-- 0/1 Kua'fon rescued
						providers = {
							{ "n", 135464 },	-- Kua'fon
							{ "n", 135466 },	-- Dreadcoil Aggressor
						},
						coords = {
							{ 70.6, 51.0, ZULDAZAR },
							{ 79.6, 37.2, ZULDAZAR },
						},
					}),
				},
			}),
			q(50860, {	-- A Nose for Ptrouble #3
				sourceQuests = { 50900 },	-- Maybe When You're Older
				provider = { "n", 135308 },	-- Wingminder Goja
				coord = { 70.8, 50.7, ZULDAZAR },
				races = HORDE_ONLY,
				isDaily = true,
				groups = {
					objective(1, {	-- 0/1 Kua'fon rescued
						providers = {
							{ "n", 135504 },	-- Kua'fon
							{ "n", 135508 },	-- Kil'Tawan <Mate of Tia'Kawan>
							{ "n", 135510 },	-- Azuresail the Ancient
							{ "n", 135512 },	-- Thunderfoot
						},
						coords = {
							{ 70.8, 50.6, ZULDAZAR },
							{ 69.0, 30.8, ZULDAZAR },
							{ 67.0, 26.6, ZULDAZAR },
							{ 67.8, 29.0, ZULDAZAR },
						},
					}),
				},
			}),
			q(50396, {	-- A Pterrible Fate
				sourceQuests = { 52447 },	-- Room to Grow
				provider = { "n", 133679 },	-- Kua'fon
				coord = { 70.6, 51.0, ZULDAZAR },
				races = HORDE_ONLY,
			}),
			q(55253, {	-- A Show of Faith
				sourceQuests = { 55252 },	-- A Loa Without a Temple
				provider = { "n", 151257 },	-- Torcali
				coord = { 68.2, 29.7, ZULDAZAR },
				races = HORDE_ONLY,
				qi = 167546,	-- Blessed Offering (PQI!)
				groups = {
					objective(1, {	-- 0/1 Deliver Torcali's Blessing to your direhorn
						provider = { "n", 151283 },	-- Direhorn Hatchling
						coord = { 68.2, 41.8, ZULDAZAR },
					}),
				},
			}),
			q(49289, {	-- A Special Stone
				sourceQuests = {
					49287,	-- Lost Chelonians
					49288,	-- Scrollhunters
				},
				provider = { "n", 128925 },	-- Deyon
				coord = { 75.2, 61.5, ZULDAZAR },
				qi = 157539,	-- Scroll of Storm Control (PQI!)
				groups = {
					objective(1, {	-- 0/1 Orders from Nazjatar
						provider = { "i", 157543 },	-- Orders from Nazjatar
						coord = { 76.4, 61.2, ZULDAZAR },
						cr = 128712,	-- Tidemistress Nazesh
					}),
					objective(2, {	-- 0/1 Stone Fragment
						providers = {
							{ "i", 157554 },	-- Stone Fragment
							{ "o", 289519 },	-- Fractured Azerite
						},
						coord = { 76.6, 61.4, ZULDAZAR },
					}),
					i(159151),	-- Tidemistress Greatcloak
					i(158440),	-- Rastari Waistplate
					i(158441),	-- Zanchuli Cord
					i(158442),	-- Torcalin Belt
					i(158443),	-- Jambani Belt
				},
			}),
			q(51679, {	-- A Strange Port of Call
				sourceQuests = { 47738 },	-- The Will of the Loa
				provider = { "n", 124083 },	-- Zolani
				coord = { 76.6, 16.2, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Navigation chamber searched
						provider = { "o", 290996 },	-- Temple of Rezan Map
						coord = { 81.3, 19.8, ZULDAZAR },
					}),
				},
			}),
			q(47584, {	-- A Thorn in the Side
				sourceQuests = { 49768 },	-- Nesingwary's Trek
				provider = { "n", 123026 },	-- Erak the Aloof
				coord = { 67.4, 17.7, ZULDAZAR },
				groups = {
					objective(1, {	-- 0/12 Ankylodons slain
						providers = {
							{ "n", 123093 },	-- Ankylodon Bull
							{ "n", 123095 },	-- Ankylodon
						},
						coords = {
							{ 65.6, 22.6, ZULDAZAR },
							{ 68.2, 18.6, ZULDAZAR },
						},
					}),
				},
			}),
			q(50397, {	-- Aerial Aspirations
				sourceQuests = { 52748 },	-- Eyes on the Skies
				provider = { "n", 133682 },	-- Kua'fon
				coord = { 75.2, 49.4, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Survive the fall
						provider = { "n", 135788 },	-- Survive
					}),
				},
			}),
			q(49871, {	-- Against the Tide
				sourceQuests = { 49754 },	-- Not "Only Zul"
				provider = { "n", 130821 },	-- Wavemaster Lanfa
				coord = { 54.3, 87.0, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Warlord Xiar slain
						provider = { "n", 130742 },	-- Warlord Xiar
						coord = { 54.6, 90.2, ZULDAZAR },
					}),
					objective(2, {	-- 0/1 Signal Fire lit
						provider = { "i", 156473 },	-- Empowered Fire Mojo
					}),
				},
			}),
			q(49801, {	-- Aggressive Mating Strategy
				sourceQuests = { 49810 },	-- Monstrous Matchmaker
				provider = { "n", 130905 },	-- Cala Cruzpot
				coord = { 64.0, 35.4, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Razorwing Bile Sac
						provider = { "i", 155904 },	-- Razorwing Bile Sac
						crs = {
							131554,	-- Invasive Razorwing
							131558,	-- Invasive Razorwing
							133321,	-- Razorwing Defender
						},
					}),
				},
			}),
			q(52855, {	-- Alchemy is an Inexact Science
				sourceQuests = { 47260 },	-- Side Effects May Include...
				provider = { "n", 122129 },	-- Trader Alexxi Cruzpot
				coord = { 66.7, 42.7, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Crown of Torcali
						providers = {
							{ "i", 162586 },	-- Crown of Torcali
							{ "o", 293960 },	-- Crown of Torcali
						},
						coord = { 70.5, 34.6, ZULDAZAR },
					}),
					objective(2, {	-- 0/8 Incandescent Dustwing slain
						provider = { "n", 123012 },	-- Incandescent Dustwing
						coord = { 69.2, 35.6, ZULDAZAR },
					}),
					objective(3, {	-- 0/8 Dustwing Incandescence
						provider = { "i", 162587 },	-- Dustwing Incandescence
					}),
				},
			}),
			q(55254, {	-- An Unending Sleep
				sourceQuests = { 52857 },	-- Held For Observation
				provider = { "n", 151283 },	-- Direhorn Hatchling
				coord = { 68.2, 41.8, ZULDAZAR },
				races = HORDE_ONLY,
			}),
			q(47735, {	-- Ancient Tortollan Remedies
				sourceQuests = { 51680 },	-- In Bwonsamdi's Shadow
				provider = { "n", 124063 },	-- Jol the Ancient
				coord = { 76.4, 16.2, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Envenomed Puffer Spine
						provider = { "i", 156809 },	-- Envenomed Puffer Spine
						cr = 133159,	-- Spiny Puffer
					}),
					objective(2, {	-- 0/1 Brutosaur Scale
						provider = { "i", 156824 },	-- Brutosaur Scale
						coord = { 78.6, 13.2, ZULDAZAR },
						cr = 132681,	-- Laelani
					}),
					objective(3, {	-- 0/1 Aged Crab Foam
						provider = { "i", 156827 },	-- Aged Crab Foam
						coord = { 79.4, 21.6, ZULDAZAR },
						cr = 132650,	-- Ol' Bubbly
					}),
				},
			}),
			q(50043, {	-- Archaeological Efficiency (H)
				sourceQuests = { 47329 },	-- The Bloodwatcher Legacy
				provider = { "n", 131580 },	-- Apprentice Telemancer Astrandis
				coord = { 43.9, 72.1, ZULDAZAR },
				races = HORDE_ONLY,
				qi = 156596,	-- Sweeper Beacon (PQI!)
				groups = {
					objective(1, {	-- 0/50 Xibalan Fossil Fragment
						providers = {
							{ "i", 156597 },	-- Xibalan Fossil Fragment
							{ "o", 280490 },	-- Xibalan Fossil
							{ "o", 280491 },	-- Xibalan Fossil
							{ "o", 280493 },	-- Xibalan Fossil
							{ "o", 280495 },	-- Xibalan Fossil
							{ "o", 280496 },	-- Xibalan Fossil
							{ "o", 280497 },	-- Xibalan Fossil
							{ "o", 280500 },	-- Xibalan Fossil
							{ "o", 280501 },	-- Xibalan Fossil
							{ "o", 287048 },	-- Xibalan Fossil
							{ "o", 287049 },	-- Xibalan Fossil
							{ "o", 287050 },	-- Xibalan Fossil
							{ "o", 287051 },	-- Xibalan Fossil
							{ "o", 287052 },	-- Xibalan Fossil
							{ "o", 287053 },	-- Xibalan Fossil
							{ "o", 287054 },	-- Xibalan Fossil
							{ "o", 287055 },	-- Xibalan Fossil
						},
						coords = {
							{ 41.1, 75.0, ZULDAZAR },
							{ 41.3, 73.5, ZULDAZAR },
							{ 41.7, 72.8, ZULDAZAR },
							{ 41.7, 75.3, ZULDAZAR },
							{ 42.1, 74.9, ZULDAZAR },
							{ 42.5, 73.8, ZULDAZAR },
							{ 42.8, 72.9, ZULDAZAR },
							{ 42.9, 73.5, ZULDAZAR },
						},
					}),
				},
			}),
			q(49492, {	-- Arrogance of Vol'jamba
				sourceQuests = {
					49489,	-- Needs a Little Body
					49490,	-- The Urn of Voices
					49491,	-- Fuel for the Voodoo
				},
				provider = { "n", 129907 },	-- Zul the Prophet
				coord = { 62.9, 28.2, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Voice of Vol'jamba silenced
						provider = { "n", 130209 },	-- Voice of Vol'jamba
					}),
					objective(2, {	-- 0/1 Eyes of Vol'jamba blinded
						provider = { "n", 130208 },	-- Eyes of Vol'jamba
					}),
					objective(3, {	-- 0/1 Spite of Vol'jamba thwarted
						provider = { "n", 130197 },	-- Spite of Vol'jamba
						coord = { 64.0, 28.4, ZULDAZAR },
					}),
					i(155300),	-- Jambani Deflector
					i(159763),	-- Jambani Hex Focus
					i(155302),	-- Idol of Vol'jamba
				},
			}),
			q(49901, {	-- Atal'Dazar: Yazma the Fallen Priestess
				sourceQuests = { 49426 },	-- The King's Gambit
				provider = { "n", 129757 },	-- King Rastakhan
				coord = { 42.7, 37.7, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Yazma slain
						provider = { "n", 122968 },	-- Yazma
					}),
				},
			}),
			q(49969, {	-- Awaken a God
				sourceQuests = {
					48014,	-- Clear the Riffraff
					48015,	-- The Scrolls of Gral
				},
				provider = { "n", 125039 },	-- Trader Kro
				coord = { 79.2, 42.3, ZULDAZAR },
				groups = {
					objective(1, {	-- 0/12 Chunk of Naga Flesh
						provider = { "i", 156539 },	-- Chunk of Naga Flesh
						crs = {
							125037,	-- Dreadcoil Myrmidon
							125174,	-- Dreadcoil Seeker
						},
					}),
				},
			}),
			q(55244, {	-- Away From the Herd
				sourceQuests = { 55507 },	-- Torcali's Blessing [1 back from previous]
				provider = { "n", 152258 },	-- Child of Torcali
				coord = { 68.2, 41.8, ZULDAZAR },
				races = HORDE_ONLY,
				isDaily = true,
				qi = 168304,	-- Squeaky Raptor (PQI!)
				groups = {
					objective(1, {	-- 0/1 Play with Child of Torcali
						provider = { "n", 152258 },	-- Child of Torcali
						coord = { 68.2, 41.8, ZULDAZAR },
					}),
					objective(2, {	-- 0/5 Child of Torcali slain
						provider = { "n", 153002 },	-- Child of Torcali
						coord = { 68.2, 41.8, ZULDAZAR },
					}),
				},
			}),
			q(55249, {	-- Away From the Herd
				provider = { "n", 151286 },	-- Child of Torcali
				coord = { 68.2, 41.8, ZULDAZAR },
				races = HORDE_ONLY,
				isDaily = true,
				-- i never got this version of the quest, only 55244. is this version unused or is there a specific set of circumstances under which it appears?
				-- the quest directive is slightly different	-- this one says "help your direhorn cheer up" and the one i got repeatedly says "play with your direhorn."
				-- according to wowhead, this one comes from the NPC listed under "provider" here, and the one i got comes from 152258. so possibly from a different place in the storyline?
				groups = {
					objective(1, {	-- 0/1 Play with Child of Torcali
						providers = {
							{ "n", 151286 },	-- Child of Torcali
							{ "n", 152258 },	-- Child of Torcali
							{ "n", 153002 },	-- Child of Torcali
						},
						coord = { 68.2, 41.8, ZULDAZAR },
					}),
					objective(2, {	-- 0/5 Throw Toy
						provider = { "i", 168304 },	-- Squeaky Raptor
					}),
				},
			}),
			q(50412, {	-- Back to the Nest
				sourceQuests = { 50401 },	-- Fear of Falling
				provider = { "n", 133678 },	-- Kua'fon
				coord = { 74.3, 51.9, ZULDAZAR },
				races = HORDE_ONLY,
			}),
			q(48026, {	-- Beneath the Waves
				sourceQuests = { 49969 },	-- Awaken a God
				provider = { "n", 131475 },	-- Shrine of Gral
				coord = { 82.8, 42.3, ZULDAZAR },
				groups = {
					objective(1, {	-- 0/1 Summoner Siavass slain
						provider = { "n", 125087 },	-- Summoner Siavass
						coord = { 83.6, 44.2, ZULDAZAR },
					}),
					objective(2, {	-- 0/1 Whispering Horror slain
						provider = { "n", 131487 },	-- Whispering Horror
						coord = { 83.6, 44.2, ZULDAZAR },
					}),
					i(159765),	-- Empowered Shark's Tooth
					i(155308),	-- Whispering Seawitch's Ring
				},
			}),
			q(50332, {	-- Big Hunter Mon
				sourceQuests = {
					51145,	-- Curse of Jani (A)
					47442,	-- Curse of Jani (H)
				},
				provider = { "n", 133490 },	-- Jani
				coord = { 66.2, 16.6, ZULDAZAR },
				groups = {
					objective(2, {	-- 0/1 Stink Bombs planted
						provider = { "o", 281251 },	-- Bullet Box
						coord = { 67.5, 17.7, ZULDAZAR },
					}),
				},
			}),
			q(50074, {	-- Brutal Boost
				sourceQuests = {
					49801,	-- Aggressive Mating Strategy
				},
				provider = { "n", 130905 },	-- Cala Cruzpot
				coord = { 64.1, 35.3, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Aggression Formula administered
						provider = { "i", 156475 },	-- Aggression Formula
					}),
				},
			}),
			q(47229, {	-- Bulwark of Torcali
				sourceQuests = {
					47204,	-- The New Frontline
					47205,	-- Warmother
				},
				provider = { "n", 121601 },	-- Rokhan
				coord = { 56.9, 19.1, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Ride Old Rotana
						provider = { "n", 128521 },	-- Old Rotana <Bulwark of Torcali>
						coord = { 56.8, 19.8, ZULDAZAR },
					}),
					objective(2, {	-- 0/100% Blood Troll forces destroyed
						providers = {
							{ "n", 121744 },	-- Blood Troll
							{ "n", 128587 },	-- Risen Gargantuan
							{ "n", 121810 },	-- Blood Minion
						},
						coords = {
							{ 58.0, 20.0, ZULDAZAR },
							{ 57.2, 19.8, ZULDAZAR },
						},
					}),
				},
			}),
			q(49286, {	-- Caged Wisdom
				sourceQuests = {
					49284,	-- Perfect Tidings
					49285,	-- Tiny Treasures
				},
				provider = { "n", 128889 },	-- Deyon
				coord = { 73.7, 61.0, ZULDAZAR },
				groups = {
					objective(1, {	-- 0/1 Nazeshi Cage Key
						provider = { "i", 154708 },	-- Nazeshi Cage Key
						coord = { 74.4, 59.8, ZULDAZAR },
						cr = 128728,	-- Sli'thrus <Nazeshi Jailer>
					}),
				},
			}),
			q(49425, {	-- City of Gold
				sourceQuests = {
					49422,	-- Heretics
					49424,	-- The Full Prophecy
				},
				provider = { "n", 129703 },	-- Hexlord Raal
				coord = { 49.6, 38.0, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Ride Ata the Winglord
						provider = { "n", 129701 },	-- Ata the Winglord
						coord = { 49.6, 37.8, ZULDAZAR },
					}),
					objective(2, {	-- 0/75 Forces of Zul slain
						providers = {
							{ "n", 129704 },	-- Battlebeast
							{ "n", 129705 },	-- Disciple of Zul
						},
						coords = {
							{ 45.8, 36.0, ZULDAZAR },
							{ 48.6, 37.6, ZULDAZAR },
						},
					}),
				},
			}),
			q(48014, {	-- Clear the Riffraff
				sourceQuests = { 50331 },	-- A Different Outcome (breadcrumb)
				provider = { "n", 125047 },	-- Rokor
				coord = { 81.3, 45.8, ZULDAZAR },
				groups = {
					objective(1, {	-- 0/6 Brackfin Gilbins slain
						providers = {
							{ "n", 137710 },	-- Brackfin Scavenger
							{ "n", 137780 },	-- Brackfin Binder
						},
						coords = {
							{ 80.0, 44.4, ZULDAZAR },
							{ 80.2, 45.2, ZULDAZAR },
						},
					}),
				},
			}),
			q(51249, {	-- Crabulous Feast
				provider = { "n", 135803 },	-- J'eebi
				coord = { 76.4, 48.7, ZULDAZAR },
				races = HORDE_ONLY,
				-- "the wreckoning" and "the things they carried" are available with ZERO prereqs, before starting zuldazar. this + "productive pests" are not. unsure what unlocks them.
				-- could be literally anything from the dazar'alor intro through to "terrace of the chosen" or "mistress of lies," which unlock the breadcrumb that brings you to this area
				groups = {
					objective(1, {	-- 0/7 Large Lump of Crab Meat
						provider = { "i", 159934 },	-- Large Lump of Crab Meat
						coord = { 76.2, 52.6, ZULDAZAR },
						cr = 137255,	-- Derelict Hexapod
					}),
				},
			}),
			q(49148, {	-- Crumbling Apart
				sourceQuests = {
					49144,	-- Wrath of the Zandalari
					49145,	-- No Troll Left Behind
					49146,	-- Spirits' Belongings
				},
				provider = { "n", 127815 },	-- Zolani
				coord = { 47.9, 60.4, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Stormbound Conqueror slain
						provider = { "n", 128447 },	-- Stormbound Conqueror
						coord = { 47.8, 66.4, ZULDAZAR },
					}),
					objective(2, {	-- 0/1 Condensed Thunder
						provider = { "i", 153529 },	-- Condensed Thunder
						crs = {
							127778,	-- Kao-Tien Stormbinder
							128586,	-- Enthralled Tempest
							133865,	-- Kao-Tien Subjugator
						},
					}),
				},
			}),
			q(49785, {	-- Destroy the Weapon
				sourceQuests = { 49871 },	-- Against the Tide
				provider = { "n", 130750 },	-- Captain Grez'ko
				coord = { 54.7, 89.7, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Kill Reo'kah
						provider = { "n", 130725 },	-- Reo'kah
						coord = { 57.4, 75.8, ZULDAZAR },
					}),
				},
			}),
			q(51998, {	-- DGH: Now With Real Direhorn
				sourceQuests = {
					47311,	-- Headbutting 101
					47272,	-- Direhorn Growth Hormone
					47312,	-- Queenfeather
				},
				provider = { "n", 122129 },	-- Trader Alexxi Cruzpot
				coord = { 66.8, 42.6, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Partially Digested Direhorn Flesh
						provider = { "i", 160975 },	-- Partially Digested Direhorn Flesh
						crs = {
							122113,	-- Pterrordax Skyrender
							133854,	-- Wild Pterrorchick
						},
					}),
				},
			}),
			q(47583, {	-- Die, Die, Diemetradon
				sourceQuests = { 49768 },	-- Nesingwary's Trek
				provider = { "n", 123022 },	-- Tracker Burke
				coord = { 67.6, 17.7, ZULDAZAR },
				groups = {
					objective(1, {	-- 0/8 Venomous Diemetradon slain
						providers = {
							{ "n", 123098 },	-- Venomous Diemetradon
							{ "n", 144496 },	-- Venomous Diemetradon
						},
						coords = {
							{ 69.0, 19.6, ZULDAZAR },
							{ 68.6, 24.0, ZULDAZAR },
						},
					}),
				},
			}),
			q(47259, {	-- Direhorn Daycare
				sourceQuests = { 47226 },	-- The Orphaned Hatchling
				provider = { "n", 121706 },	-- Beastlord L'kala
				coord = { 66.8, 42.5, ZULDAZAR },
				races = HORDE_ONLY,
			}),
			q(47272, {	-- Direhorn Growth Hormone
				sourceQuests = {
					47259,	-- Direhorn Daycare
					48527,	-- Ravenous Landsharks
				},
				provider = { "n", 122129 },	-- Trader Alexxi Cruzpot
				coord = { 66.8, 42.6, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Steaming Fresh Carrion
						providers = {
							{ "i", 150347 },	-- Steaming Fresh Carrion
							{ "o", 291234 },	-- Steaming Fresh Carrion
							{ "o", 291235 },	-- Steaming Fresh Carrion
							{ "o", 291236 },	-- Steaming Fresh Carrion
						},
					}),
				},
			}),
			q(50944, {	-- Down, But Not Out
				sourceQuests = { 50943 },	-- The Joy of Flight
				qgs = {
					135744,	-- Kua'fon
					133680,	-- Kua'fon (both versions of the NPC are in the same place at the same time. i assume if you relog this is the only one there)
				},
				coord = { 70.6, 50.6, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					i(159146, {	-- Kua'fon (MOUNT!)
						cost = { { "i", 157782, 1 } },	-- Pterrordax Egg
						-- using cost here to show the quest chain starting item
					}),
				},
			}),
			q(50942, {	-- Dress for the Slide, Not the Ride
				sourceQuests = { 50940 },	-- Wisdom of the Wingless
				provider = { "n", 135801 },	-- Hexlord Raal
				coord = { 70.6, 50.6, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Berserker Skull
						provider = { "i", 159138 },	-- Berserker Skull
					}),
					objective(2, {	-- 0/1 Lightweight Skyterror Barding
						cost = {{ "i", 159139, 1 }},	-- Lightweight Skyterror Barding
					}),
					objective(3, {	-- 0/1 Kua'fon dressed for success
						provider = { "n", 141544 },	-- Kua'fon
						coord = { 75.2, 49.4, ZULDAZAR },
					}),
				},
			}),
			q(55245, {	-- Eat Like a Direhorn
				sourceQuests = { 55507 },	-- Torcali's Blessing [1 back from previous]
				provider = { "n", 152258 },	-- Child of Torcali
				coord = { 68.2, 41.8, ZULDAZAR },
				races = HORDE_ONLY,
				isDaily = true,
				groups = {
					objective(2, {	-- 0/1 Meatminder Teki slain
						provider = { "n", 135249 },	-- Meatminder Teki
						coord = { 66.8, 41.6, ZULDAZAR },
					}),
				},
			}),
			q(49149, {	-- Embrace the Voodoo
				sourceQuests = {
					49145,	-- No Troll Left Behind
					49146,	-- Spirits' Belongings
					49144,	-- Wrath of the Zandalari
				},
				provider = { "n", 127837 },	-- Kaza'jin the Wavebinder
				coord = { 48.1, 60.4, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Spirit Obelisk activated
						provider = { "n", 128468 },	-- Spirit Obelisk
					}),
				},
			}),
			q(49495, {	-- Enforcing Fate
				sourceQuests = {
					51663,	-- Preparing for the Fall
					49493,	-- Zul's Ethical Dilemma
					49494,	-- Zuvembi Brew
				},
				provider = { "n", 129907 },	-- Zul the Prophet
				coord = { 65.7, 30.2, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Urn of Voices Placed
						provider = { "n", 131217 },	-- Urn of Voices
					}),
					objective(3, {	-- 0/1 Urn of Voices Placed
						provider = { "n", 131232 },	-- Urn of Voices
					}),
					objective(4, {	-- 0/1 Urn of Voices Adjusted
						provider = { "n", 131218 },	-- Urn of Voices
					}),
					objective(5, {	-- 0/1 Potion swapped
						provider = { "n", 138407 },	-- Potion
					}),
					objective(6, {	-- 0/1 Zul's Ire
						provider = { "i", 160524 },	-- Zul's Ire
					}),
					objective(7, {	-- 0/1 Seal of Implacable Fate
						provider = { "i", 160523 },	-- Seal of Implacable Fate
					}),
				},
			}),
			q(55246, {	-- Even Greener Pastures
				-- sourceQuests = { 55258 },	--
				provider = { "n", 151319 },	-- Li'zal
				coord = { 68.1, 41.7, ZULDAZAR },
				races = HORDE_ONLY,
				isDaily = true,
				groups = {
					objective(1, {	-- 0/1 Child of Torcali found
						provider = { "n", 152280 },	-- Child of Torcali
						coord = { 62.0, 41.2, ZULDAZAR },
					}),
					objective(2, {	-- 0/1 Child of Torcali returned to pen
						provider = { "n", 151864 },	-- Hatchling returned to pen
					}),
				},
			}),
			q(52748, {	-- Eyes on the Skies
				sourceQuests = { 50900 },	-- Maybe When You're Older
				provider = { "n", 135308 },	-- Wingminder Goja
				coord = { 70.8, 51.0, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Pa'ku Move
						provider = { "n", 135595 },	-- Pa'ku <Lord of Winds>
						coord = { 72.4, 57.0, ZULDAZAR },
					}),
				},
			}),
			q(50930, {	-- Falling with Style
				sourceQuests = { 50900 },	-- Maybe When You're Older
				provider = { "n", 135308 },	-- Wingminder Goja
				coord = { 70.8, 50.7, ZULDAZAR },
				races = HORDE_ONLY,
				isDaily = true,
				groups = {
					objective(1, {	-- 0/1 Ride the Kite
						provider = { "n", 135753 },	-- Huge Dragon Kite
						coord = { 70.8, 50.8, ZULDAZAR },
					}),
				},
			}),
			q(49663, {	-- False Prophecies
				sourceQuests = { 49905 },	-- Plot Twist
				provider = { "n", 129907 },	-- Zul the Prophet
				coord = { 65.6, 30.5, ZULDAZAR },
				races = HORDE_ONLY,
			}),
			q(50401, {	-- Fear of Falling
				sourceQuests = { 50395 },	-- The Call of the Skies
				provider = { "n", 127377 },	-- Pa'ku
				coord = { 70.9, 50.8, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/8 Shimmerfin Flesh
						provider = { "i", 158885 },	-- Shimmerfin Flesh
						coord = { 77.0, 50.0, ZULDAZAR },
						cr = 135412,	-- Fatty Shimmerfin
					}),
				},
			}),
			q(51407, {	-- Find Their Words
				sourceQuests = { 49289 },	-- A Special Stone
				qgs = {
					128925,	-- Deyon
					129717,	-- Akru
				},
				coords = {
					{ 75.2, 61.5, ZULDAZAR },	-- Deyon
					{ 70.6, 64.9, ZULDAZAR },	-- Akru
				},
				qi = 157543,	-- Orders from Nazjatar (PQI!)
			}),
			q(50268, {	-- Give it a Little Juice
				sourceQuests = { 50252 },	-- Mating Season Halftime
				provider = { "n", 130905 },	-- Cala Cruzpot
				coord = { 64.0, 35.4, ZULDAZAR },
				races = HORDE_ONLY,
				qi = 156860,	-- Aggression Formula (PQI!)
				groups = {
					objective(1, {	-- 0/1 Voodoo'ed Aggression Formula
						provider = { "i", 160752 },	-- Voodoo'ed Aggression Formula
					}),
				},
			}),
			q(48400, {	-- Grand Theft Telemancy (H)
				sourceQuests = { 48317 },	-- A Nose for Magic
				provider = { "n", 131580 },	-- Apprentice Telemancer Astrandis
				coord = { 40.0, 76.5, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Urda Direflame slain
						provider = { "n", 132189 },	-- Urda Direflame
						coord = { 39.0, 72.6, ZULDAZAR },
					}),
					objective(2, {	-- 0/1 Telemancy beacon placed
						provider = { "o", 281422 },	-- Telemancy Beacon
						coord = { 39.1, 72.5, ZULDAZAR },
					}),
					i(158422),	-- Jambani Treads
					i(158419),	-- Rastari Treads
					i(155310),	-- Reliquary Explorer's Drape
					i(158421),	-- Torcalin Treads
					i(158420),	-- Zanchuli Footwraps
					--
					a(i(155091)),	-- Thovas-Explorer's Cape
				},
			}),
			q(55248, {	-- Greener Pastures
				sourceQuests = { 55258 },	-- Sleep, Eat, Repeat
				provider = { "n", 151319 },	-- Li'zal
				coord = { 68.1, 41.7, ZULDAZAR },
				races = HORDE_ONLY,
				isDaily = true,
				groups = {
					objective(2, {	-- 0/1 Hatchling returned to pen
						provider = { "n", 151864 },	-- Hatchling returned to pen
					}),
				},
			}),
			q(47418, {	-- Growing Pains
				sourceQuests = {
					51998,	-- DGH: Now With Real Direhorn
					51990,	-- Wings for the Kraal
				},
				provider = { "n", 122129 },	-- Trader Alexxi Cruzpot
				coord = { 66.8, 42.6, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Hatchling Fed DGH
						provider = { "i", 147897 },	-- Direhorn Growth Hormone
					}),
				},
			}),
			q(50466, {	-- He's Gone Mad!
				sourceQuests = { 49768 },	-- Nesingwary's Trek
				provider = { "n", 123005 },	-- Hemet Nesingwary
				coord = { 67.5, 17.7, ZULDAZAR },
				isBreadcrumb = true,
				groups = {
					objective(1, {	-- 0/1 Wildtusk slain
						provider = { "n", 123653 },	-- Wildtusk
						coord = { 70.8, 26.4, ZULDAZAR },
					}),
					i(158447),	-- Jambani Armguards
					i(158423),	-- Jambani Gloves
					i(158445),	-- Rastari Armguards
					i(158424),	-- Rastari Battlegloves
					i(158426),	-- Torcalin Gauntlets
					i(158446),	-- Torcalin Wristguards
					i(158444),	-- Zanchuli Bands
					i(158425),	-- Zanchuli Gloves
				},
			}),
			q(47311, {	-- Headbutting 101
				sourceQuests = {
					47259,	-- Direhorn Daycare
					48527,	-- Ravenous Landsharks
				},
				provider = { "n", 121706 },	-- Beastlord L'kala
				coord = { 66.8, 42.5, ZULDAZAR },
				races = HORDE_ONLY,
			}),
			q(47587, {	-- Headhunter Jo
				sourceQuests = { 47586 },	-- Hunting the Hunter
				provider = { "n", 138669 },	-- Hemet Nesingwary
				coord = { 63.5, 16.1, ZULDAZAR },
				groups = {	-- The rewards are Horde-only.
					objective(1, {	-- 0/1 Headhunter Jo slain
						provider = { "n", 123007 },	-- Headhunter Jo
						coord = { 63.0, 15.8, ZULDAZAR },
					}),
					i(159120, {	-- Great Hunt Warglaive
						races = HORDE_ONLY,
					}),
					i(159117, {	-- Great Hunt Skullcracker
						races = HORDE_ONLY,
					}),
					i(159121, {	-- Headhunter Jo's Longstaff
						races = HORDE_ONLY,
					}),
					i(159119, {	-- Headhunter Jo's Machete
						races = HORDE_ONLY,
					}),
					i(159115, {	-- K'tal Fang Blade
						races = HORDE_ONLY,
					}),
					i(159114, {	-- Rootway Safari Greatbow
						races = HORDE_ONLY,
					}),
					i(159118, {	-- Rootway Safari Magestaff
						races = HORDE_ONLY,
					}),
					i(159116, {	-- Wildtusk Ivory Cudgel
						races = HORDE_ONLY,
					}),
					i(159122, {	-- Wildtusk Ivory Headcracker
						races = HORDE_ONLY,
					}),
					-- Earned as Alliance Character
					-- along with i(15117)
					i(161291),	-- Grimestone Spellmace
				},
			}),
			q(47736, {	-- Heads Will Roll
				sourceQuests = { 47737 },	-- The Temple of Rezan
				provider = { "n", 124656 },	-- Zolani
				coord = { 72.1, 21.2, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Traitorous Zandalari Head
						provider = { "i", 151384 },	-- Traitorous Zandalari Head
						coord = { 71.8, 24.7, ZULDAZAR },
						crs = {
							124066,	-- Atal'zul Zealot
							124069,	-- Zanchuli Oathbreaker
						},
					}),
				},
			}),
			q(52857, {	-- Held For Observation
				sourceQuests = { 52855 },	-- Alchemy is an Inexact Science
				provider = { "n", 122129 },	-- Trader Alexxi Cruzpot
				coord = { 66.7, 42.7, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Alexxi's remedy administered
						provider = { "i", 162589 },	-- Alexxi's Foolproof Remedy
					}),
				},
			}),
			q(55796, {	-- Heresy at the Crossroad
				sourceQuests = { 55795 },	-- Mountain On the Move
				provider = { "n", 151257 },	-- Torcali <Loa of Wanderers>
				coord = { 68.5, 29.9, ZULDAZAR },
				races = HORDE_ONLY,
			}),
			q(49422, {	-- Heretics
				sourceQuests = { 49965 },	-- The Warpack
				provider = { "n", 129740 },	-- Gonk
				coord = { 49.3, 44.3, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Ruin wrought.
						providers = {
							{ "n", 129540 },	-- Skykiller Ballista
							{ "n", 129504 },	-- Disciple of Zul
							{ "n", 129515 },	-- Kao-Tien Battlemaster
						},
						coords = {
							{ 49.0, 40.8, ZULDAZAR },
							{ 49.0, 38.6, ZULDAZAR },
						},
					}),
				},
			}),
			q(49884, {	-- Hope's Blue Light
				sourceQuests = { 49785 },	-- Destroy the Weapon
				provider = { "n", 130833 },	-- Captain Grez'ko
				coord = { 57.8, 76.6, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Empowered Fire Mojo
						provider = { "i", 156473 },	-- Empowered Fire Mojo
					}),
					i(158667),	-- Blue Flame Spelltorch
					i(159124),	-- Golden Fleet Buckler
					i(159155),	-- Jambani Handguards
					i(159154),	-- Rastari Gloves
					i(159152),	-- Torcalin Grips
					i(159153),	-- Zanchuli Grips
					--
					h(i(160090)),	-- Outrigger Graspers
					h(i(160091)),	-- Sea Raider's Grips
				},
			}),
			q(47740, {	-- House of the King
				sourceQuests = { 47737 },	-- The Temple of Rezan
				provider = { "n", 124655 },	-- King Rastakhan
				coord = { 72.0, 21.0, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Rezan the Hunter cleansed
						provider = { "n", 124794 },	-- Rezan the Hunter
					}),
					objective(4, {	-- 0/1 Rezan the Conqueror cleansed
						provider = { "n", 124830 },	-- Rezan the Conqueror
					}),
					objective(6, {	-- 0/1 Rezan the King cleansed
						provider = { "n", 124831 },	-- Rezan the King
					}),
				},
			}),
			q(47261, {	-- How to Train Your Direhorn
				sourceQuests = { 47418 },	-- Growing Pains
				provider = { "n", 121706 },	-- Beastlord L'kala
				coord = { 66.8, 42.5, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Talk to Training Master B'khor
						provider = { "n", 122009 },	-- Kraal Master B'khor
						coord = { 67.6, 43.4, ZULDAZAR },
					}),
					objective(2, {	-- 0/1 Meet Pinky
						provider = { "n", 122311 },	-- Pinky
						coord = { 69.2, 45.0, ZULDAZAR },
					}),
				},
			}),
			q(47706, {	-- Hunt for King K'tal
				provider = { "o", 271706 },	-- Hunters' Board
				coord = { 67.4, 17.9, ZULDAZAR },
				groups = {
					objective(1, {	-- 0/1 Skull of K'tal
						provider = { "i", 151169 },	-- Skull of K'tal
						coord = { 71.2, 21.6, ZULDAZAR },
						cr = 123502,	-- King K'tal
					}),
				},
			}),
			q(47586, {	-- Hunting the Hunter
				sourceQuests = {
					50466,	-- He's Gone Mad!
					47583,	-- Die, Die, Diemetradon
					47584,	-- A Thorn in the Side
					47585,	-- Predatory
				},
				provider = { "n", 123019 },	-- Huntmaster Vol'ka
				coord = { 67.5, 17.7, ZULDAZAR },
				groups = {
					objective(1, {	-- 0/1 Nesingwary's last camp found
						provider = { "o", 271559 },	-- Nesingwary's Campfire
						coord = { 62.5, 19.3, ZULDAZAR },
					}),
					objective(2, {	-- 0/1 Suspicious trap found
						provider = { "o", 271561 },	-- Dwarf Trap
						coord = { 61.5, 18.0, ZULDAZAR },
					}),
					objective(3, {	-- 0/1 Prized possession found
						provider = { "o", 271558 },	-- Nesingwary's Favorite Rifle
						coord = { 62.3, 16.9, ZULDAZAR },
					}),
				},
			}),
			q(49678, {	-- I Spy a Spire
				sourceQuests = { 49940 },	-- Sandscar Breach (breadcrumb)
				provider = { "n", 130450 },	-- Bladeguard Sonji
				coord = { 47.3, 25.0, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/4 Sethrak Spire destroyed
						provider = { "o", 278583 },	-- Sethrak Spire
						coord = { 46.4, 24.2, ZULDAZAR },
					}),
				},
			}),
			q(51680, {	-- In Bwonsamdi's Shadow
				sourceQuests = { 51101 },	-- The Wounded King
				provider = { "n", 124083 },	-- Zolani
				coord = { 76.7, 16.3, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak to Jamil Abul'housin
						provider = { "n", 132637 },	-- Jamil Abul'housin <The Royal Physician>
						coord = { 76.4, 16.0, ZULDAZAR },
					}),
					objective(2, {	-- 0/1 Speak to Jol the Ancient
						provider = { "n", 124063 },	-- Jol the Ancient
						coord = { 76.4, 16.0, ZULDAZAR },
					}),
				},
			}),
			q(51539, {	-- Inform the Horde!
				sourceQuests = {
					48025,	-- Saving For Later
					51538,	-- Word from the Deep
				},
				provider = { "n", 125041 },	-- Scrollsage Goji
				coord = { 79.2, 42.1, ZULDAZAR },
				races = HORDE_ONLY,
			}),
			q(56205, {	-- Just Ptrust Me On This
				sourceQuests = { 50944 },	-- Down, But Not Out
				provider = { "n", 127377 },	-- Pa'ku
				coord = { 71.5, 49.4, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Hope For Rescue
						provider = { "n", 154348 },	-- Hope for Rescue
					}),
					ach(13573, {	-- How to Ptrain Your Pterrordax
						races = HORDE_ONLY,
					}),
				},
			}),
			q(49919, {	-- Kaja'mite Ore Bust
				sourceQuests = { 49917 },	-- Kaja'mite? Kaja'must!
				provider = { "n", 132267 },	-- Bently Greaseflare
				coord = { 51.6, 50.6, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Kaja'mite Steam Vent scanned
						provider = { "o", 279389 },	-- Kaja'mite Steam Vent
						coord = { 49.6, 54.7, ZULDAZAR },
					}),
				},
			}),
			q(49775, {	-- Key to the Brig
				sourceQuests = { 49758 },	-- Send the Signal!
				provider = { "n", 135576 },	-- Bo'tzun Maset
				coord = { 54.4, 87.0, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Brig Key
						provider = { "i", 155882 },	-- Brig Key
						coord = { 51.6, 86.8, ZULDAZAR },
						cr = 130795,	-- Quartermaster Garza
					}),
					i(159942),	-- Zul Adherent's Band
				},
			}),
			q(49922, {	-- King Da'ka (H)
				provider = { "n", 132267 },	-- Bently Greaseflare
				coord = { 51.6, 50.6, ZULDAZAR },
				races = HORDE_ONLY,
				-- kaja'mite ore dust was available before starting the intro to dazar'alor, but this quest wasn't. what unlocks it?
				groups = {
					objective(1, {	-- 0/1 King Da'ka slain
						provider = { "n", 130948 },	-- King Da'ka <Lord of the Mists>
						coord = { 46.8, 50.6, ZULDAZAR },
					}),
				},
			}),
			q(51111, {	-- King or Prey
				sourceQuests = {
					47528,	-- Mistress of Lies
					47741,	-- To Sacrifice a Loa
				},
				provider = { "n", 124915 },	-- King Rastakhan
				coord = { 71.0, 29.8, ZULDAZAR },
				races = HORDE_ONLY,
				isBreadcrumb = true,
			}),
			q(51146, {	-- Kua'fon's Day Off #1
				sourceQuests = { 50412 },	-- Back to the Nest
				provider = { "n", 135308 },	-- Wingminder Goja
				coord = { 70.7, 51.0, ZULDAZAR },
				races = HORDE_ONLY,
				isDaily = true,
				groups = {
					objective(1, {	-- 0/1 Kua'fon deterred
						provider = { "n", 136589 },	-- Kua'fon
						coord = { 70.6, 51.0, ZULDAZAR },
					}),
				},
			}),
			q(51147, {	-- Kua'fon's Day Off #2
				sourceQuests = { 50900 },	-- Maybe When You're Older
				provider = { "n", 135308 },	-- Wingminder Goja
				coord = { 70.8, 50.7, ZULDAZAR },
				races = HORDE_ONLY,
				isDaily = true,
				groups = {
					objective(1, {	-- 0/1 Kua'fon sent home
						provider = { "n", 136581 },	-- Kua'fon
						coord = { 70.8, 50.6, ZULDAZAR },
					}),
				},
			}),
			q(49681, {	-- Lil' Tika
				provider = { "n", 130468 },	-- Lil' Tika
				coord = { 46.2, 23.3, ZULDAZAR },
				races = HORDE_ONLY,
				-- unknown prereq, isn't available prior to starting dazar'alor like the other quests in the area
				groups = {
					objective(1, {	-- 0/1 Lil' Tika released
						provider = { "n", 130468 },	-- Lil' Tika
						coord = { 46.2, 23.4, ZULDAZAR },
					}),
				},
			}),
			q(49287, {	-- Lost Chelonians
				sourceQuests = { 49286 },	-- Caged Wisdom
				provider = { "n", 128889 },	-- Deyon
				coord = { 73.7, 61.0, ZULDAZAR },
				groups = {
					objective(1, {	-- 0/1 Kono freed
						provider = { "n", 129712 },	-- Kono <Tortollan Seekers>
						coord = { 73.8, 65.8, ZULDAZAR },
					}),
					objective(2, {	-- 0/1 Rauloo freed
						provider = { "n", 129708 },	-- Rauloo the Hardened <Tortollan Seekers>
						coord = { 75.0, 66.4, ZULDAZAR },
					}),
					objective(3, {	-- 0/1 Akru freed
						provider = { "n", 129710 },	-- Akru <Tortollan Seekers>
						coord = { 77.0, 66.4, ZULDAZAR },
					}),
					objective(4, {	-- 0/1 Crosh freed
						provider = { "n", 129709 },	-- Crosh <Tortollan Seekers>
						coord = { 77.2, 64.4, ZULDAZAR },
					}),
				},
			}),
			q(50842, {	-- Mast Effect
				sourceQuests = { 50412 },	-- Back to the Nest
				provider = { "n", 135308 },	-- Wingminder Goja
				coord = { 70.7, 50.8, ZULDAZAR },
				cost = { { "i", 158906, 8 } },	-- 8x Shimmerfin Flesh
				races = HORDE_ONLY,
				isDaily = true,
				groups = {
					objective(1, {	-- 0/1 Kua'fon rescued
						provider = { "n", 135481 },	-- Kua'fon
						coord = { 70.6, 51.0, ZULDAZAR },
					}),
				},
			}),
			q(50252, {	-- Mating Season Halftime
				sourceQuests = {
					50074,	-- Brutal Boost
					50150,	-- Setting the Mood
				},
				provider = { "n", 130929 },	-- Witch Doctor Jangalar
				coord = { 64.1, 35.3, ZULDAZAR },
				races = HORDE_ONLY,
			}),
			q(50900, {	-- Maybe When You're Older
				sourceQuests = { 50887 },	-- Ptrust Fall
				provider = { "n", 135595 },	-- Pa'ku
				coord = { 72.4, 57.0, ZULDAZAR },
				races = HORDE_ONLY,
			}),
			q(51677, {	-- Mending Body and Soul
				sourceQuests = {
					47735,	-- Ancient Tortollan Remedies
					50235,	-- No Safe Haven
					47733,	-- The Loa-Speaker's Betrayal
					47739,	-- The Scent of Vengeance
				},
				provider = { "n", 124063 },	-- Jol the Ancient
				coord = { 76.4, 16.2, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/100% Assist Jol
						provider = { "n", 138589 },	-- Help Jol
					}),
					objective(3, {	-- 0/1 Ancient Tortollan Scroll
						provider = { "i", 160568 },	-- Ancient Tortollan Scroll
					}),
					objective(4, {	-- 0/1 Astringent Spices
						provider = { "i", 160566 },	-- Astringent Spices
					}),
					objective(5, {	-- 0/1 Clotting Powder
						provider = { "i", 160569 },	-- Clotting Powder
					}),
					objective(6, {	-- 0/1 Sea Urchin Brine
						provider = { "i", 160567 },	-- Sea Urchin Brine
					}),
				},
			}),
			q(47528, {	-- Mistress of Lies
				sourceQuests = {
					47963,	-- The Ancient One
					47522,	-- The Hunter
				},
				provider = { "n", 124749 },	-- Acolyte Mali
				coords = {
					{ 48.4, 32.1, ZULDAZAR },
					{ 52.1, 32.8, ZULDAZAR },
				},
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Vol'kaal defeated
						provider = { "n", 122866 },	-- Vol'kaal <Zanchuli Council>
						coord = { 47.2, 28.0, ZULDAZAR },
					}),
					objective(2, {	-- 0/1 Yazma defeated
						provider = { "n", 122864 },	-- Yazma <Zanchuli Council>
						coord = { 47.2, 27.8, ZULDAZAR },
					}),
					i(159105),	-- Spy Mistress Chopper
					i(159106),	-- Venom Queen Longbow
					i(159107),	-- Shadra Disciple's Hexknife
					i(159108),	-- Hexlord's Polearm
					i(159109),	-- Loa-Defender's Battleaxe
					i(159110),	-- Fallen Spider Handaxe
					i(159111),	-- Loa-Defender's Longspear
					i(159112),	-- Shadra Disciple's Stabber
				},
			}),
			q(49810, {	-- Monstrous Matchmaker
				provider = { "n", 130929 },	-- Witch Doctor Jangalar
				coord = { 64.1, 35.3, ZULDAZAR },
				races = HORDE_ONLY,
				qi = 155911,	-- Jangalar's Voodoo Totem (PQI!)
				groups = {
					objective(1, {	-- 0/1 Gentle Ben'jin 'voodoo'-ed
						provider = { "n", 130921 },	-- Gentle Ben'jin <Endangered Species>
						coord = { 63.0, 37.0, ZULDAZAR },
					}),
					objective(2, {	-- 0/1 Irritable Maka'fon 'voodoo'-ed
						provider = { "n", 130922 },	-- Irritable Maka'fon <Endangered Species>
						coord = { 64.0, 39.2, ZULDAZAR },
					}),
				},
			}),
			q(55795, {	-- Mountain On the Move
				sourceQuests = { 55247 },	-- The Trust You've Earned
				qgs = {
					151319,	-- Li'zal <Priestess of Torcali>
					154673,	-- Li'zal <Priestess of Torcali>
				},
				coord = { 68.2, 41.9, ZULDAZAR },
				races = HORDE_ONLY,
			}),
			q(47310, {	-- Naptime
				sourceQuests = { 48581 },	-- A Good Spanking
				provider = { "n", 121706 },	-- Beastlord L'kala
				coord = { 66.8, 42.5, ZULDAZAR },
				races = HORDE_ONLY,
			}),
			q(52305, {	-- Nature Versus Nurture
				sourceQuests = { 50402 },	-- SKREEEEE!
				provider = { "n", 135308 },	-- Wingminder Goja
				coord = { 70.8, 50.9, ZULDAZAR },
				races = HORDE_ONLY,
			}),
			q(49489, {	-- Needs a Little Body
				sourceQuests = { 49488 },	-- Tal'gurub
				provider = { "n", 129907 },	-- Zul the Prophet
				coord = { 62.8, 32.5, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/2 Concoctions "Improved"
						providers = {
							{ "n", 129924 },	-- Atal'jamba Iri
							{ "n", 129720 },	-- Atal'jamba Ungo
						},
						coords = {
							{ 63.0, 29.0, ZULDAZAR },
							{ 65.0, 33.0, ZULDAZAR },
						},
					}),
					i(161139),	-- Spirit Twister's Band
					i(155255),	-- Rastari Legguards
					i(155257),	-- Zanchuli Legwraps
					i(155254),	-- Torcalin Legguards
					i(155256),	-- Jambani Breeches
				},
			}),
			q(50235, {	-- No Safe Haven
				sourceQuests = { 51680 },	-- In Bwonsamdi's Shadow
				provider = { "n", 124083 },	-- Zolani
				coord = { 76.7, 16.3, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Zeb'ahari villagers rescued
						providers = {
							{ "n", 132706 },	-- Zeb'ahari Fishermon
							{ "n", 132708 },	-- Zeb'ahari Mender
							{ "n", 132709 },	-- Zeb'ahari Villager
							{ "n", 132717 },	-- Zeb'ahari Beastkeeper
						},
						coords = {
							{ 80.8, 14.6, ZULDAZAR },
							{ 80.0, 13.2, ZULDAZAR },
							{ 79.4, 16.2, ZULDAZAR },
							{ 78.2, 14.4, ZULDAZAR },
						},
					}),
				},
			}),
			q(52317, {	-- No Ptake, Only Throw
				sourceQuests = { 50412 },	-- Back to the Nest
				provider = { "n", 141025 },	-- Kua'fon
				coord = { 70.7, 51.1, ZULDAZAR },
				races = HORDE_ONLY,
				isDaily = true,
				groups = {
					objective(1, {	-- 0/1 Play with Kua'fon
						provider = { "n", 141025 },	-- Kua'fon
						coord = { 70.6, 51.0, ZULDAZAR },
					}),
					objective(2, {	-- 0/5 Throw Skull
						provider = { "i", 162024 },	-- Kua'fon's Favorite Skull
					}),
				},
			}),
			q(49145, {	-- No Troll Left Behind
				sourceQuests = { 49122 },	-- A Port in Peril
				provider = { "n", 127814 },	-- Habutu
				coord = { 47.9, 60.4, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Rastari Defenders rallied
						providers = {
							{ "n", 128963 },	-- Rastari Defender
							{ "n", 129203 },	-- Rastari Defender
							{ "n", 129204 },	-- Rastari Defender
							{ "n", 129205 },	-- Rastari Defender
						},
						coords = {
							{ 45.8, 62.4, ZULDAZAR },
							{ 45.6, 60.4, ZULDAZAR },
							{ 46.8, 60.6, ZULDAZAR },
						},
					}),
					i(153524),	-- Rastari Skull Whistle (QI!)
				},
			}),
			q(49754, {	-- Not "Only Zul"
				sourceQuests = { 49775 },	-- Key to the Brig
				provider = { "n", 130821 },	-- Wavemaster Lanfa
				coord = { 45.3, 52.0, 1176 },	-- Upper Deck
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Purge Zul's forces
						providers = {
							{ "n", 130808 },	-- Zulian Crewman
							{ "n", 130840 },	-- Lei-zhi Oppressor
							{ "n", 131281 },	-- Lei-zhi Slaver
						},
						coords = {
							{ 51.6, 86.8, ZULDAZAR },
							{ 53.2, 87.2, ZULDAZAR },
						},
					}),
				},
			}),
			q(50963, {	-- Of Dark Deeds and Dark Days
				sourceQuests = { 49426 },	-- The King's Gambit
				provider = { "n", 129757 },	-- King Rastakhan
				coord = { 42.7, 37.7, ZULDAZAR },
				races = HORDE_ONLY,
				-- possibly a breadcrumb?
				groups = {
					i(245485, {	-- Golden Zandalari Bed (DECOR!)
						timeline = { ADDED_11_2_7 },
					}),
				},
			}),
			q(55506, {	-- One Road Ends
				sourceQuests = { 55503 },	-- The Direhorn and the Saurid
				provider = { "n", 154607 },	-- Image of Torcali
				coord = { 60.8, 0.9, DAZARALOR },	-- on the very edge
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Southern Wayshrine restored
						provider = { "n", 152021 },	-- Wanderer's Wayshrine
					}),
					objective(2, {	-- 0/1 Speak to Koo'li
						provider = { "n", 152115 },	-- Koo'li
						coord = { 62.0, 49.6, ZULDAZAR },
					}),
					objective(3, {	-- 0/1 Spinethrash slain
						provider = { "n", 152114 },	-- Spinethrash
						coord = { 62.2, 50.2, ZULDAZAR },
					}),
				},
			}),
			q(50798, {	-- Out on a Limb
				sourceQuests = { 50402 },	-- SKREEEEE! (#1, prior to Nature Versus Nurture, during which this quest is available)
				provider = { "n", 135308 },	-- Wingminder Goja
				coord = { 70.7, 50.8, ZULDAZAR },
				races = HORDE_ONLY,
				isDaily = true,
				groups = {
					objective(1, {	-- 0/1 Kua'fon rescued
						provider = { "n", 135296 },	-- Kua'fon
						coord = { 70.8, 50.8, ZULDAZAR },
					}),
				},
			}),
			q(47734, {	-- Partners in Heresy
				sourceQuests = {
					47736,	-- Heads Will Roll
					47740,	-- House of the King
				},
				provider = { "n", 124655 },	-- King Rastakhan
				coord = { 74.9, 24.9, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Darkweaver Ji'tan slain
						provider = { "n", 124085 },	-- Darkweaver Ji'tan <Zanchuli Loyalist>
						coord = { 75.2, 23.2, ZULDAZAR },
					}),
					objective(2, {	-- 0/1 Soulrender Gao'tan slain
						provider = { "n", 124088 },	-- Soulrender Gao'tan <Zanchuli Loyalist>
						coord = { 75.0, 26.4, ZULDAZAR },
					}),
				},
			}),
			q(49284, {	-- Perfect Tidings
				sourceQuests = { 49283 },	-- Who Seeks the Seekers?
				provider = { "n", 129586 },	-- Batu
				coord = { 70.5, 65.2, ZULDAZAR },
				qi = 154704,	-- Scroll of Seeking (PQI!)
				groups = {
					objective(1, {	-- 0/1 Clue 1 found
						provider = { "o", 278336 },	-- Tortollan Traveling Pack
						coord = { 71.2, 64.6, ZULDAZAR },
					}),
					objective(2, {	-- 0/1 Clue 2 found
						provider = { "o", 278348 },	-- Tortollan Scroll
						coord = { 72.6, 63.0, ZULDAZAR },
					}),
					objective(3, {	-- 0/1 Clue 3 found
						provider = { "o", 278349 },	-- Tortollan Scroll Case
						coord = { 74.0, 62.1, ZULDAZAR },
					}),
				},
			}),
			q(49905, {	-- Plot Twist
				sourceQuests = { 49495 },	-- Enforcing Fate
				provider = { "n", 129907 },	-- Zul the Prophet
				coord = { 65.7, 30.2, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Confront Vol'jamba
						provider = { "n", 130294 },	-- Vol'jamba
						coord = { 65.6, 30.6, ZULDAZAR },
					}),
					objective(2, {	-- 0/1 Vol'jamba slain
						provider = { "n", 131241 },	-- Vol'jamba
						coord = { 65.6, 30.8, ZULDAZAR },
					}),
				},
			}),
			q(47585, {	-- Predatory
				provider = { "n", 123118 },	-- Trapper Custer
				coord = { 68.9, 19.4, ZULDAZAR },
				groups = {
					objective(1, {	-- 0/1 Find Ranger Paalu
						provider = { "n", 123117 },	-- Ranger Paalu
						coord = { 70.6, 22.0, ZULDAZAR },
					}),
					objective(2, {	-- 0/1 Find Marksman Julyen
						provider = { "n", 123113 },	-- Marksman Julyen
						coord = { 67.8, 25.0, ZULDAZAR },
					}),
				},
			}),
			q(47258, {	-- Prepare for a Siege
				sourceQuests = { 47229 },	-- Bulwark of Torcali
				provider = { "n", 135890 },	-- King Rastakhan
				coord = { 60.0, 22.2, ZULDAZAR },
				races = HORDE_ONLY,
				-- is this a breadcrumb?
			}),
			q(51663, {	-- Preparing for the Fall
				sourceQuests = { 49492 },	-- Arrogance of Vol'jamba
				provider = { "o", 290750 },	-- Jambani Stockpile
				coord = { 65.3, 28.3, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Jambani stockpiles destroyed
						provider = { "n", 138399 },	-- Jambani stockpiles burned
					}),
				},
			}),
			q(51248, {	-- Productive Pests
				provider = { "n", 135855 },	-- Teekay Treadlebobbin
				coord = { 76.4, 48.7, ZULDAZAR },
				races = HORDE_ONLY,
				-- "the wreckoning" and "the things they carried" are available with ZERO prereqs, before starting zuldazar. this + "crabulous" are not. unsure what unlocks them.
				-- could be literally anything from the dazar'alor intro through to "terrace of the chosen" or "mistress of lies," which unlock the breadcrumb that brings you to this area
				groups = {
					objective(1, {	-- 0/5 Bugs collected
						providers = {
							{ "n", 137200 },	-- Mosquito
							{ "n", 137834 },	-- Sand Borer
						},
						coords = {
							{ 76.4, 51.0, ZULDAZAR },
							{ 74.6, 51.6, ZULDAZAR },
						},
					}),
				},
			}),
			q(50887, {	-- Ptrust Fall
				sourceQuests = { 50886 },	-- Surrogate Wings
				provider = { "n", 135308 },	-- Wingminder Goja
				coord = { 70.8, 51.0, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Ride the kite
						provider = { "n", 135550 },	-- Huge Dragon Kite
						coord = { 70.6, 51.0, ZULDAZAR },
					}),
					objective(2, {	-- 0/100% Confidence Built
						provider = { "n", 135577 },	-- Build Confidence
					}),
				},
			}),
			q(47312, {	-- Queenfeather
				sourceQuests = {	-- probably!  might be available as early as picking up "the orphaned hatchling" or turning in "the missing handler."
					47259,	-- Direhorn Daycare
					48527,	-- Ravenous Landsharks
				},
				provider = { "n", 125486 },	-- Wingrider Nivek
				coord = { 69.0, 40.7, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Queenfeather's Plume
						provider = { "i", 160945 },	-- Queenfeather's Plume
						coord = { 71.0, 40.2, ZULDAZAR },
						cr = 139365,	-- Queenfeather <Savagemane Matriarch>
					}),
				},
			}),
			q(51678, {	-- Rastakhan's Might
				sourceQuests = { 47738 },	-- The Will of the Loa
				provider = { "n", 124062 },	-- King Rastakhan
				coord = { 76.7, 16.1, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Skull of Windcaller Ula'jan
						provider = { "i", 156861 },	-- Skull of Windcaller Ula'jan
						coord = { 81.2, 19.6, ZULDAZAR },
						cr = 133140,	-- Windcaller Ula'jan
					}),
					i(155242),	-- Rastari Warboots
					i(155243),	-- Zanchuli Slippers
					i(155244),	-- Torcalin Boots
					i(155245),	-- Jambani Footpads
					i(158391),	-- Jambani Handwraps
					i(158392),	-- Rastari Handguards
					i(158393),	-- Zanchuli Grips
					i(158394),	-- Torcalin Handguards
				},
			}),
			q(48527, {	-- Ravenous Landsharks
				sourceQuests = { 47226 },	-- The Orphaned Hatchling
				provider = { "n", 121706 },	-- Beastlord L'kala
				coord = { 66.8, 42.5, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/9 Irritable Diemetradon slain
						provider = { "n", 126562 },	-- Irritable Diemetradon
						coord = { 69.0, 47.6, ZULDAZAR },
					}),
					i(159764),	-- Enraged Diemetradon Fin
					i(158390),	-- Jambani Striders
					i(158387),	-- Rastari Footguards
					i(158389),	-- Torcalin Sabatons
					i(158388),	-- Zanchuli Sandals
					--
					a(i(158233)),	-- Freebooter Treads
					a(i(158231)),	-- Navigator's Slippers
					a(i(158232)),	-- Outrigger Footguards
					a(i(158230)),	-- Sea Raider's Warboots
				},
			}),
			q(47201, {	-- Rokhan
				sourceQuests = {
					47198,	-- They Want Us Alive
					47200,	-- Ticks
				},
				provider = { "n", 121599 },	-- King Rastakhan
				coord = { 60.3, 22.0, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Ride the Old Rotana
						provider = { "n", 128309 },	-- Old Rotana <Bulwark of Torcali>
						coord = { 61.0, 20.6, ZULDAZAR },
					}),
				},
			}),
			q(55505, {	-- Roo'li's Memory
				sourceQuests = { 55506 },	-- One Road Ends
				provider = { "n", 152115 },	-- Koo'li
				coord = { 62.0, 49.6, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Collect Roo'li's Remains
						provider = { "n", 152117 },	-- Roo'li
						coord = { 62.0, 49.6, ZULDAZAR },
					}),
					objective(2, {	-- 0/1 Speak to Torcali
						provider = { "n", 151257 },	-- Torcali <Loa of Wanderers>
						coord = { 68.4, 29.4, ZULDAZAR },
					}),
				},
			}),
			q(52447, {	-- Room to Grow
				sourceQuests = { 50412 },	-- Back to the Nest
				provider = { "n", 135308 },	-- Wingminder Goja
				coord = { 70.8, 50.9, ZULDAZAR },
				races = HORDE_ONLY,
			}),
			q(48025, {	-- Saving for Later
				sourceQuests = {
					48014,	-- Clear the Riffraff
					48015,	-- The Scrolls of Gral
				},
				provider = { "n", 125041 },	-- Scrollsage Goji
				coord = { 79.2, 42.1, ZULDAZAR },
				qi = 151859,	-- Scroll of Illusion (PQI!)
				groups = {
					objective(1, {	-- 0/1 Fetishes of Gral disguised
						provider = { "n", 125171 },	-- Fetishes of Gral
					}),
					objective(2, {	-- 0/1 Chest of Pearls disguised
						provider = { "n", 125169 },	-- Chest of Pearls
					}),
					objective(3, {	-- 0/1 Cask of Blessed Water disguised
						provider = { "n", 125170 },	-- Cask of Blessed Water
					}),
					objective(4, {	-- 0/1 Gral's Tooth disguised
						provider = { "n", 125173 },	-- Gral's Tooth
					}),
					objective(5, {	-- 0/1 Voice of the Ocean disguised
						provider = { "n", 131406 },	-- Voice of the Ocean
					}),
				},
			}),
			q(49288, {	-- Scrollhunters
				sourceQuests = { 49286 },	-- Caged Wisdom
				provider = { "n", 128889 },	-- Deyon
				coord = { 73.7, 61.0, ZULDAZAR },
				groups = {
					objective(1, {	-- 0/5 Tortollan Scroll
						provider = { "i", 153022 },	-- Tortollan Scroll
						coords = {
							{ 77.1, 66.5, ZULDAZAR },
							{ 75.1, 66.5, ZULDAZAR },
						},
						cr = 128604,	-- Nazeshi Tempest-Wielder
					}),
				},
			}),
			q(47235, {	-- Scrying for the Eye
				sourceQuests = { 47329 },	-- The Bloodwatcher Legacy
				provider = { "n", 131580 },	-- Apprentice Telemancer Astrandis
				coord = { 43.9, 72.1, ZULDAZAR },
				races = HORDE_ONLY,
			}),
			q(50150, {	-- Setting the Mood
				sourceQuests = {
					49814,	-- The Scent for a Brutosaur
					50154,	-- They Say It's a Delicacy
				},
				provider = { "n", 130929 },	-- Witch Doctor Jangalar
				coord = { 64.1, 35.3, ZULDAZAR },
				races = HORDE_ONLY,
			}),
			q(53775, {	-- Shades of Disruption
				sourceQuests = { 53774 },	-- Wisdom of the Warchief
				provider = { "n", 145190 },	-- Princess Talanji
				coord = { 66.4, 70.8, ZANCHUL_HALL_OF_THE_HIGH_PRIESTS },
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/10 Shades destroyed
						providers = {
							{ "n", 145231 },	-- Shade
							{ "n", 149667 },	-- Shade
						},
						coord = { 50.4, 77.2, ORGRIMMAR },
					}),
				},
			}),
			q(49147, {	-- Show of Strength
				sourceQuests = {
					49144,	-- Wrath of the Zandalari
					49145,	-- No Troll Left Behind
					49146,	-- Spirits' Belongings
				},
				provider = { "n", 127814 },	-- Habutu
				coord = { 47.9, 60.4, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Jao-Ti the Thunderous slain
						provider = { "n", 128474 },	-- Jao-Ti the Thunderous
						coord = { 48.0, 64.4, ZULDAZAR },
					}),
					objective(2, {	-- 0/1 Subjugator Zheng slain
						provider = { "n", 128472 },	-- Subjugator Zheng
						coord = { 45.8, 66.4, ZULDAZAR },
					}),
					i(155304),	-- Stormbinder Signet Ring
					i(158412),	-- Zanchuli Cuffs
					i(158413),	-- Rastari Bracers
					i(158414),	-- Torcalin Bindings
					i(158415),	-- Jambani Wristwraps
				},
			}),
			q(47260, {	-- Side Effects May Include...
				sourceQuests = { 47310 },	-- Naptime
				provider = { "n", 141952 },	-- Direhorn Juvenile
				coord = { 68.2, 41.7, ZULDAZAR },
				races = HORDE_ONLY,
			}),
			q(49870, {	-- Size Matters
				sourceQuests = { 50268 },	-- Give it a Little Juice
				provider = { "n", 130905 },	-- Cala Cruzpot
				coord = { 64.0, 35.4, ZULDAZAR },
				races = HORDE_ONLY,
				qi = 156867,	-- Voodoo'ed Aggression Formula (PQI!)
				groups = {
					objective(3, {	-- 0/1 Gloomtail's Head
						provider = { "i", 156922 },	-- Gloomtail's Head
						coord = { 65.0, 42.0, ZULDAZAR },
						cr = 131555,	-- Gloomtail <Invasive Species Alpha>
					}),
				},
			}),
			q(50791, {	-- Skree...
				sourceQuests = { 50402 },	-- SKREEEEE! (#1)
				provider = { "n", 135272 },	-- Kua'fon
				coord = { 70.7, 50.8, ZULDAZAR },
				races = HORDE_ONLY,
				isDaily = true,
				groups = {
					objective(1, {	-- 0/1 Kua'fon soothed
						provider = { "n", 135272 },	-- Kua'fon
						coord = { 70.8, 50.8, ZULDAZAR },
					}),
				},
			}),
			q(50402, {	-- SKREEEEE! (#1)
				sourceQuests = { 50394 },	-- Your Problem Now
				provider = { "n", 133678 },	-- Kua'fon
				coord = { 70.8, 50.9, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Infant Dino Kibble
						provider = { "i", 157779 },	-- Infant Dino Kibble
					}),
					objective(3, {	-- 0/1 Meatminder Teki slain
						provider = { "n", 135249 },	-- Meatminder Teki
						coord = { 66.8, 41.6, ZULDAZAR },
					}),
				},
			}),
			q(50796, {	-- SKREEEEE! (#2)
				sourceQuests = { 50402 },	-- SKREEEEE!
				provider = { "n", 135279 },	-- Kua'fon
				coord = { 70.7, 50.8, ZULDAZAR },
				races = HORDE_ONLY,
				isDaily = true,
				groups = {
					objective(1, {	-- 0/1 Kua'fon fed
						provider = { "n", 135279 },	-- Kua'fon
						coord = { 70.8, 50.8, ZULDAZAR },
					}),
				},
			}),
			q(50839, {	-- SKREEEEE! (#3)
				sourceQuests = { 50412 },	-- Back to the Nest
				provider = { "n", 135455 },	-- Kua'fon
				coord = { 70.7, 50.8, ZULDAZAR },
				races = HORDE_ONLY,
				isDaily = true,
				groups = {
					objective(1, {	-- 0/1 Kua'fon fed
						provider = { "n", 135455 },	-- Kua'fon
						coord = { 70.6, 51.0, ZULDAZAR },
					}),
				},
			}),
			q(50841, {	-- SKREEEEE! (#4)
				sourceQuests = { 50900 },	-- Maybe When You're Older
				provider = { "n", 135502 },	-- Kua'fon
				coord = { 70.8, 50.6, ZULDAZAR },
				races = HORDE_ONLY,
				isDaily = true,
				groups = {
					objective(1, {	-- 0/1 Kua'fon fed
						provider = { "n", 135502 },	-- Kua'fon
						coord = { 70.8, 50.6, ZULDAZAR },
					}),
				},
			}),
			q(49680, {	-- Skycaller Soltok
				sourceQuests = { 49940 },	-- Sandscar Breach (breadcrumb)
				provider = { "n", 130450 },	-- Bladeguard Sonji
				coord = { 47.3, 25.0, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Skycaller Soltok slain
						provider = { "n", 130412 },	-- Skycaller Soltok
						coord = { 45.2, 26.2, ZULDAZAR },
					}),
					i(155311),	-- Soltok's Drape
					i(155309),	-- Lightning Caller's Band
				},
			}),
			q(55258, {	-- Sleep, Eat, Repeat
				sourceQuests = { 55253 },	-- A Show of Faith
				provider = { "n", 151286 },	-- Child of Torcali
				coord = { 68.1, 41.7, ZULDAZAR },
				cost = { { "i", 157779, 3 } },	-- 3x Infant Dino Kibble
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Meatminder Teki slain
						provider = { "n", 135249 },	-- Meatminder Teki
						coord = { 66.8, 41.6, ZULDAZAR },
					}),
				},
			}),
			q(49146, {	-- Spirits' Belongings
				sourceQuests = { 49122 },	-- A Port in Peril
				provider = { "n", 127837 },	-- Kaza'jin the Wavebinder
				coord = { 47.1, 60.5, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Reclaimed Bijous
						providers = {
							{ "i", 153525 },	-- Reclaimed Bijous
							{ "o", 277444 },	-- Reclaimed Bijous
						},
						coord = { 45.6, 60.4, ZULDAZAR },
					}),
					objective(2, {	-- 0/1 Grimoire of the Other Side
						providers = {
							{ "i", 153526 },	-- Grimoire of the Other Side
							{ "o", 277886 },	-- Grimoire of the Other Side
						},
						coord = { 46.8, 61.9, ZULDAZAR },
					}),
					objective(3, {	-- 0/1 Venerated Remains
						providers = {
							{ "i", 153527 },	-- Venerated Remains
							{ "o", 277447 },	-- Venerated Remains
						},
						coord = { 45.8, 62.4, ZULDAZAR },
					}),
				},
			}),
			q(51286, {	-- Stop the Evacuation
				sourceQuests = {
					51246,	-- The Wreckoning
					51247,	-- The Things They Carried
				},
				provider = { "n", 137075 },	-- Lieutenant Dennis Grimtale
				coord = { 76.6, 48.5, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Seaforium Bomb Placed
						provider = { "o", 288601 },	-- Inconspicuous Seaforium Bomb
						coord = { 80.1, 57.1, ZULDAZAR },
					}),
					objective(2, {	-- 0/1 Captain Sarai Naut slain
						provider = { "n", 141521 },	-- Captain Sarai Naut
						coord = { 80.0, 57.0, ZULDAZAR },
					}),
					objective(3, {	-- 0/1 Alliance Boat slain
						provider = { "n", 137418 },	-- Alliance Boat
					}),
				},
			}),
			q(50886, {	-- Surrogate Wings
				sourceQuests = { 50396 },	-- A Pterrible Fate
				provider = { "n", 127377 },	-- Pa'ku
				coord = { 71.4, 49.2, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Huge Dragon Kite
						provider = { "i", 158913 },	-- Huge Dragon Kite
					}),
				},
			}),
			q(47963, {	-- The Ancient One
				sourceQuests = { 47521 },	-- Midnight in the Garden of the Loa
				provider = { "n", 133653 },	-- Hexlord Raal
				coord = { 50.7, 29.6, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Pa'ku rescued
						provider = { "n", 124756 },	-- Pa'ku <Lord of Winds>
						coord = { 49.6, 26.6, ZULDAZAR },
					}),
				},
			}),
			q(47329, {	-- The Bloodwatcher Legacy
				sourceQuests = { 47257 },	-- The Bones of Xibala
				provider = { "n", 131582 },	-- Examiner Tae'shara Bloodwatcher
				coord = { 43.9, 72.1, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Fossil Revealed
						provider = { "n", 131707 },	-- Dirt Pile
					}),
					objective(2, {	-- 0/1 First Dirt Pile
						provider = { "n", 131799 },	-- Dirt Pile
					}),
				},
			}),
			q(50395, {	-- The Call of the Skies
				sourceQuests = { 52305 },	-- Nature Versus Nurture
				provider = { "n", 133678 },	-- Kua'fon
				coord = { 70.8, 50.9, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Watch the hatchling take the leap
						provider = { "n", 135392 },	-- Hatchling takes the leap
					}),
				},
			}),
			q(55503, {	-- The Direhorn and the Saurid
				sourceQuests = { 55504 },	-- Wayshrines of Zuldazar
				provider = { "n", 154607 },	-- Image of Torcali
				coord = { 52.4, 23.2, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Visit the central Wayshrine
						provider = { "n", 154609 },	-- Wanderer's Wayshrine
					}),
					objective(3, {	-- 0/1 Confront Jani
						provider = { "n", 154611 },	-- Jani <Loa of Scavengers>
						coord = { 58.0, 27.6, ZULDAZAR },
					}),
					objective(4, {	-- 0/1 Central Wayshrine restored
						provider = { "n", 152020 },	-- Wanderer's Wayshrine
					}),
				},
			}),
			q(55797, {	-- The Direhorn Mother's Fury
				sourceQuests = { 55796 },	-- Heresy at the Crossroad
				provider = { "n", 151999 },	-- Jo'nok, Bulwark of Torcali <Zanchuli Council>
				coord = { 28.6, 89.6, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/100% Path to Wayshrine cleared
						providers = {
							{ "n", 153137 },	-- Heretical Warmother
							{ "n", 153139 },	-- Irreverent Drudge
							{ "n", 153138 },	-- Profane Bloodspeaker
							{ "n", 153136 },	-- Defiling Spearthrower
						},
					}),
					objective(3, {	-- 0/1 Blaspheming Horror slain
						provider = { "n", 153225 },	-- Blaspheming Horror
						coord = { 23.0, 74.4, NAZMIR },
					}),
				},
			}),
			q(49424, {	-- The Full Prophecy
				sourceQuests = { 49965 },	-- The Warpack
				provider = { "n", 129561 },	-- Wardruid Loti
				coord = { 49.3, 44.4, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 The Word of Zul I read
						provider = { "o", 280348 },	-- The Word of Zul I
						coord = { 48.8, 39.4, ZULDAZAR },
					}),
					objective(2, {	-- 0/1 The Word of Zul II read
						provider = { "o", 280349 },	-- The Word of Zul II
						coord = { 49.0, 40.6, ZULDAZAR },
					}),
					objective(3, {	-- 0/1 The Word of Zul III read
						provider = { "o", 280350 },	-- The Word of Zul III
						coord = { 48.8, 42.8, ZULDAZAR },
					}),
				},
			}),
			q(50381, {	-- The Great Hat Robbery
				sourceQuests = {
					51145,	-- Curse of Jani (A)
					47442,	-- Curse of Jani (H)
				},
				provider = { "n", 133612 },	-- Jani
				coord = { 61.9, 46.9, ZULDAZAR },
				groups = {
					objective(1, {	-- 0/3 Caravan Brutosaur bitten
						provider = { "n", 133615 },	-- Caravan Brutosaur
						coord = { 63.4, 45.4, ZULDAZAR },
					}),
					objective(2, {	-- 0/1 Tik'su's Hat stolen
						provider = { "n", 133614 },	-- Tik'su <Big Mon Merchant>
						coord = { 63.2, 45.6, ZULDAZAR },
					}),
				},
			}),
			q(53476, {	-- The Great Sea Scrolls
				description = [[~L.YOU_RECEIVE_THE_ITEM_THAT_STARTS_THIS_QUEST_DESCRIPTION]],
				qs = 163856,	-- Ancient Pilgrimage Scrollcasing (QS!)
				maps = {
					NAZMIR,
					VOLDUN,
					TIRAGARDE_SOUND,
					STORMSONG_VALLEY,
					-- ZULDAZAR,
					DRUSTVAR,
				},
				_drop = { "g" },
				qi = 163853,	-- Pilgrimage Scroll (PQI!)
				groups = {
					i(163852),	-- Tortollan Pilgrimage Scroll (QI!)
					azeriteItem(163863),	-- Bartered Vrykul Cowl
					azeriteItem(163864),	-- Bartered Vrykul Facemask
					azeriteItem(163862),	-- Bartered Vrykul Hood
					azeriteItem(163865),	-- Bartered Vrykul Warhelm
					azewrongItem(180028),	-- Bartered Vrykul Cowl
					azewrongItem(180029),	-- Bartered Vrykul Facemask
					azewrongItem(180027),	-- Bartered Vrykul Hood
					azewrongItem(180030),	-- Bartered Vrykul Warhelm
				},
			}),
			q(50297, {	-- The Head of Her Enemy
				sourceQuests = { 49870 },	-- Size Matters
				provider = { "n", 130929 },	-- Witch Doctor Jangalar
				coord = { 64.1, 35.3, ZULDAZAR },
				races = HORDE_ONLY,
				qi = 156925,	-- Offering of Gloomtail's Head (PQI!)
				groups = {
					objective(1, {	-- 0/1 Jangalar and Cala followed
						provider = { "n", 133372 },	-- Questgivers Followed
					}),
					i(159123),	-- Jambani Barrier
					i(158666),	-- Jambani Voodoo Focus
					i(159147),	-- Jambani Walkers
					i(159150),	-- Rastari Stompers
					i(159148),	-- Torcalin Walkers
					i(159149),	-- Zanchuli Footies
				},
			}),
			q(47522, {	-- The Hunter
				sourceQuests = { 47521 },	-- Midnight in the Garden of the Loa
				provider = { "n", 122760 },	-- Wardruid Loti
				coord = { 50.7, 29.7, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Gonk rescued
						provider = { "n", 124827 },	-- Gonk
						coord = { 48.4, 32.0, ZULDAZAR },
					}),
				},
			}),
			q(50943, {	-- The Joy of Flight
				sourceQuests = { 50942 },	-- Dress for the Slide, Not the Ride
				provider = { "n", 135801 },	-- Hexlord Raal
				coord = { 75.2, 49.4, ZULDAZAR },
				races = HORDE_ONLY,
			}),
			q(47733, {	-- The Loa-Speaker's Betrayal
				sourceQuests = { 51680 },	-- In Bwonsamdi's Shadow
				provider = { "n", 138520 },	-- Zeb'ahari Villager
				coord = { 79.4, 16.8, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Loa-Speaker Kihara slain
						provider = { "n", 132979 },	-- Loa-Speaker Kihara
						coord = { 78.6, 20.2, ZULDAZAR },
					}),
				},
			}),
			q(47204, {	-- The New Frontline
				sourceQuests = { 47201 },	-- Rokhan
				provider = { "n", 121601 },	-- Rokhan
				coord = { 56.9, 19.1, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/15 Blood Troll forces slain
						providers = {
							{ "n", 121566 },	-- Blood Troll
							{ "n", 121581 },	-- Blood Troll
							{ "n", 122078 },	-- Savage Cursespitter
							{ "n", 121577 },	-- Reckless Cutter
							{ "n", 121584 },	-- Blood Hexxer
						},
					}),
				},
			}),
			q(47226, {	-- The Orphaned Hatchling
				sourceQuests = { 50538 },	-- The Missing Handler
				provider = { "n", 122939 },	-- Direhorn Hatchling
				coord = { 64.3, 44.6, ZULDAZAR },
				races = HORDE_ONLY,
			}),
			q(49310, {	-- The Prophet's Ploy
				sourceQuests = { 49309 },	-- Thunder's Fall
				provider = { "n", 127837 },	-- Kaza'jin the Wavebinder
				coord = { 49.6, 64.5, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Ride Scarbeak to King Rastakhan's throne
						provider = { "n", 129417 },	-- Scarbeak
						coord = { 48.2, 60.2, ZULDAZAR },
					}),
					azeriteItem(155250),	-- Rastari Helm
					azeriteItem(155260),	-- Rastari Pauldrons
					azeriteItem(155252),	-- Torcalin Coif
					azeriteItem(155262),	-- Torcalin Spaulders
					azeriteItem(155253),	-- Jambani Hood
					azeriteItem(155259),	-- Jambani Shoulderpads
					azeriteItem(155251),	-- Zanchuli Cowl
					azeriteItem(155261),	-- Zanchuli Mantle
					azewrongItem(175283),	-- Rastari Helm
					azewrongItem(175287),	-- Rastari Pauldrons
					azewrongItem(175284),	-- Torcalin Coif
					azewrongItem(175289),	-- Torcalin Spaulders
					azewrongItem(175285),	-- Jambani Hood
					azewrongItem(175286),	-- Jambani Shoulderpads
					azewrongItem(175278),	-- Zanchuli Cowl
					azewrongItem(175288),	-- Zanchuli Mantle
					-- i(175317),	-- Sea Raider's Helmet // Alliance appearance // Sourced under Proudmoore's Parley/Alliance Quest
					-- i(175319),	-- Sea Raider's Spaulders  // Alliance appearance // Sourced under Proudmoore's Parley/Alliance Quest
				},
			}),
			q(49814, {	-- The Scent for a Brutosaur
				sourceQuests = { 49810 },	-- Monstrous Matchmaker
				provider = { "n", 130929 },	-- Witch Doctor Jangalar
				coord = { 64.1, 35.3, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/7 Fragrant Rushes
						providers = {
							{ "i", 155916 },	-- Fragrant Rushes
							{ "o", 279044 },	-- Zandalari Rushes
						},
					}),
				},
			}),
			q(47739, {	-- The Scent of Vengeance
				sourceQuests = { 51680 },	-- In Bwonsamdi's Shadow
				provider = { "n", 132637 },	-- Jamil Abul'housin
				coord = { 76.5, 16.0, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Traitor's Blood
						provider = { "i", 156834 },	-- Traitor's Blood
						crs = {
							132618,	-- Atal'zul Assassin
							132722,	-- Atal'zul Executioner
							133175,	-- Atal'zul Executioner
							135493,	-- Shadowy Image
						},
					}),
				},
			}),
			q(48015, {	-- The Scrolls of Gral
				sourceQuests = {
					50331,	-- A Different Outcome
					49769,	-- Wreckage of the Cataclysm
				},
				provider = { "n", 125047 },	-- Rokor
				coord = { 81.3, 45.8, ZULDAZAR },
				groups = {
					objective(1, {	-- 0/1 Waves of Power
						providers = {
							{ "i", 151853 },	-- Waves of Power
							{ "o", 272562 },	-- Waves of Power
						},
						coord = { 80.5, 45.0, ZULDAZAR },
					}),
					objective(2, {	-- 0/1 Scroll of Purify
						providers = {
							{ "i", 151854 },	-- Scroll of Purify
							{ "o", 272561 },	-- Scroll of Purify
						},
						coord = { 80.0, 44.5, ZULDAZAR },
					}),
					objective(3, {	-- 0/1 Edicts of Gral
						providers = {
							{ "i", 151852 },	-- Edicts of Gral
							{ "o", 272563 },	-- Edicts of Gral
						},
						coord = { 80.8, 43.3, ZULDAZAR },
					}),
				},
			}),
			q(49679, {	-- The Sethrak Incursion
				sourceQuests = { 49940 },	-- Sandscar Breach (breadcrumb)
				provider = { "n", 131354 },	-- Beastmother Jabati
				coord = { 47.3, 25.1, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Sethrak Invader slain
						providers = {
							{ "n", 130411 },	-- Sethrak Invader
							{ "n", 130414 },	-- Sethrak Skycaller
							{ "n", 130415 },	-- Krolusk Warcrawler
						},
						coords = {
							{ 45.2, 26.2, ZULDAZAR },
							{ 45.2, 23.8, ZULDAZAR },
							{ 45.6, 23.6, ZULDAZAR },
						},
					}),
				},
			}),
			q(47737, {	-- The Temple of Rezan
				sourceQuests = {
					51679,	-- A Strange Port of Call
					51678,	-- Rastakhan's Might
					47742,	-- Zul's Mutiny
				},
				provider = { "n", 124062 },	-- King Rastakhan
				coord = { 76.7, 16.1, ZULDAZAR },
				races = HORDE_ONLY,
			}),
			q(51247, {	-- The Things They Carried
				sourceQuests = { 51555 },	-- Keep Them On Task
				provider = { "n", 137075 },	-- Lieutenant Dennis Grimtale
				coord = { 76.6, 48.5, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Unsent Letter
						provider = { "i", 159837 },	-- Unsent Letter
						coord = { 76.4, 52.6, ZULDAZAR },
						cr = 137082,	-- Medic Hunt
					}),
					objective(2, {	-- 0/1 Scouting Map
						provider = { "i", 159836 },	-- Scouting Map
						coord = { 76.6, 51.0, ZULDAZAR },
						cr = 137084,	-- Sailor Jaseon
					}),
					objective(3, {	-- 0/1 Ship's Manifest
						provider = { "i", 159835 },	-- Ship's Manifest
						coord = { 74.6, 51.6, ZULDAZAR },
						cr = 137089,	-- Sergeant Wayne
					}),
				},
			}),
			q(55247, {	-- The Trust You've Earned
				sourceQuests = { 55507 },	-- Torcali's Blessing
				provider = { "n", 151319 },	-- Li'zal <Priestess of Torcali>
				coord = { 68.3, 41.8, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Direhorn Saddle
						providers = {
							{ "i", 168325 },	-- Direhorn Saddle
							{ "o", 326127 },	-- Direhorn Saddle
						},
						coord = { 66.9, 42.4, ZULDAZAR },
					}),
				},
			}),
			q(55462, {	-- The Wanderer's Call
				sourceQuests = { 55258 },	-- Sleep, Eat, Repeat
				provider = { "n", 151999 },	-- Jo'nok, Bulwark of Torcali <Zanchuli Council>
				coord = { 68.2, 41.6, ZULDAZAR },
				races = HORDE_ONLY,
			}),
			q(47738, {	-- The Will of the Loa
				sourceQuests = { 51677 },	-- Mending Body and Soul
				provider = { "n", 132637 },	-- Jamil Abul'housin
				coord = { 76.5, 16.0, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Speak to Rezan
						provider = { "n", 133068 },	-- Rezan <Loa of Kings>
						coord = { 77.0, 13.2, ZULDAZAR },
					}),
					objective(3, {	-- 0/1 Retrieve Rastakhan's soul
						provider = { "n", 133107 },	-- King Rastakhan
						coord = { 76.8, 13.2, ZULDAZAR },
					}),
					objective(4, {	-- 0/1 Rastakhan's Spirit Visible slain
						provider = { "n", 138698 },	-- Rastakhan's Spirit Visible
					}),
					objective(5, {	-- 0/1 Restore Rastakhan's soul to his body
						provider = { "n", 132631 },	-- King Rastakhan
						coord = { 76.4, 16.0, ZULDAZAR },
					}),
				},
			}),
			q(51246, {	-- The Wreckoning
				sourceQuests = { 51555 },	-- Keep Them On Task
				provider = { "n", 137075 },	-- Lieutenant Dennis Grimtale
				coord = { 76.6, 48.5, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/10 7th Legion Sailor slain
						providers = {
							{ "n", 135858 },	-- 7th Legion Sailor
							{ "n", 136075 },	-- Injured Shipwrecked Sailor
							{ "n", 137849 },	-- 7th Legion Windfinder
							{ "n", 135863 },	-- 7th Legion Sailor
							{ "n", 136897 },	-- Injured Shipwrecked Sailor
						},
					}),
				},
			}),
			q(50154, {	-- They Say It's a Delicacy
				sourceQuests = { 49810 },	-- Monstrous Matchmaker
				provider = { "n", 130929 },	-- Witch Doctor Jangalar
				coord = { 64.1, 35.3, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/25 Partially Digested Pod
						provider = { "i", 155917 },	-- Partially Digested Pod
						coord = { 62.5, 38.9, ZULDAZAR },
						crs = {
							126722,	-- Diemetradon
							126725,	-- Elder Diemetradon
							126726,	-- Young Diemetradon
						},
					}),
				},
			}),
			q(47198, {	-- They Want Us Alive
				sourceQuests = { 47199 },	-- The Blood Gate
				provider = { "n", 121599 },	-- King Rastakhan
				coord = { 60.39, 22.03, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Wounded Captives rescued
						providers = {
							{ "n", 121596 },	-- Wounded Captive
							{ "n", 121898 },	-- Bloodbelly Flyer
						},
						coords = {
							{ 60.0, 21.0, ZULDAZAR },
							{ 59.8, 20.0, ZULDAZAR },
						},
					}),
					i(147833),	-- Antitoxin (QI!)
				},
			}),
			q(49309, {	-- Thunder's Fall
				sourceQuests = {
					49147,	-- Show of Strength
					49148,	-- Crumbling Apart
					49149,	-- Embrace the Voodoo
				},
				provider = { "n", 127837 },	-- Kaza'jin the Wavebinder
				coord = { 49.6, 64.5, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Warlord Kao slain
						provider = { "n", 127766 },	-- Warlord Kao
						coord = { 50.2, 65.2, ZULDAZAR },
					}),
				},
			}),
			q(47200, {	-- Ticks
				sourceQuests = { 47199 },	-- The Blood Gate
				provider = { "n", 121599 },	-- King Rastakhan
				coord = { 60.39, 22.03, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Bloodbelly Flyer slain
						providers = {
							{ "n", 121896 },	-- Bloodbelly Flyer
							{ "n", 121898 },	-- Bloodbelly Flyer
							{ "n", 128344 },	-- Bloodbelly Flyer
						},
						coords = {
							{ 57.8, 20.0, ZULDAZAR },
							{ 59.8, 20.0, ZULDAZAR },
							{ 60.0, 21.0, ZULDAZAR },
						},
					}),
				},
			}),
			q(49285, {	-- Tiny Treasures
				sourceQuests = { 49283 },	-- Who Seeks the Seekers?
				provider = { "n", 128888 },	-- Koba
				coord = { 70.2, 65.0, ZULDAZAR },
				groups = {
					objective(1, {	-- 0/1 Amphibious Lab Enclosure
						providers = {
							{ "i", 156865 },	-- Amphibious Lab Enclosure
							{ "o", 278231 },	-- Amphibious Lab Enclosure
						},
						coord = { 71.7, 64.1, ZULDAZAR },
					}),
					objective(2, {	-- 0/1 Hatchling's First Alchemy Stone
						providers = {
							{ "i", 156866 },	-- Hatchling's First Alchemy Stone
							{ "o", 278233 },	-- Hatchling's First Alchemy Stone
						},
						coord = { 73.2, 67.2, ZULDAZAR },
					}),
					objective(3, {	-- 0/1 Spitzy
						provider = { "i", 156869 },	-- Spitzy
						coord = { 73.0, 64.8, ZULDAZAR },
						cr = 133192,	-- Spitzy
					}),
					i(156871),	-- Spitzy (TOY!)
				},
			}),
			q(55507, {	-- Torcali's Blessing
				sourceQuests = { 55505 },	-- Roo'li's Memory
				provider = { "n", 151257 },	-- Torcali <Loa of Wanderers>
				coord = { 68.2, 29.4, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Child of Torcali returned to nest
						providers = {
							{ "n", 151286 },	-- Child of Torcali
							{ "n", 152258 },	-- Child of Torcali
							{ "n", 153002 },	-- Child of Torcali
						},
						coord = { 68.2, 41.8, ZULDAZAR },
					}),
				},
			}),
			q(47741, {	-- To Sacrifice a Loa
				sourceQuests = { 47734 },	-- Partners in Heresy
				provider = { "n", 124655 },	-- King Rastakhan
				coord = { 74.9, 24.9, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Vilnak'dor slain
						provider = { "n", 133570 },	-- Vilnak'dor
						coord = { 76.0, 24.8, ZULDAZAR },
					}),
					objective(2, {	-- 0/1 Loa Sacrifice Ritual distrupted
						provider = { "n", 94249 },	-- Disrupt the Ritual
					}),
					objective(3, {	-- 0/1 Escape the Temple of Rezan
						provider = { "n", 138933 },	-- Escape the Temple of Rezan
					}),
					i(245493, {	-- Idol of Rezan, Loa of Kings (DECOR!)
						timeline = { ADDED_11_2_7 },
					}),
				},
			}),
			q(53776, {	-- To the Broken Shore
				sourceQuests = { 53775 },	-- Shades of Disruption
				provider = { "n", 145225 },	-- Spirit of Vol'jin
				coord = { 67.6, 72.8, ZANCHUL_HALL_OF_THE_HIGH_PRIESTS },
				races = HORDE_ONLY,
				qi = 165401,	-- The Glaive of Vol'jin (PQI!)
			}),
			q(55798, {	-- Wander Not Alone
				sourceQuests = { 55797 },	-- The Direhorn Mother's Fury
				provider = { "n", 151999 },	-- Jo'nok, Bulwark of Torcali <Zanchuli Council>
				coord = { 23.3, 73.8, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					i(168408),	-- Child of Torcali (MOUNT!)
				},
			}),
			q(51087, {	-- WANTED: Dark Chronicler (H)
				provider = { "o", 287229 },	-- Wanted: Dark Chronicler
				coord = { 44.3, 72.2, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Dark Chronicler slain
						provider = { "n", 136428 },	-- Dark Chronicler <Voice of the Bones>
						coord = { 44.0, 76.4, ZULDAZAR },
					}),
				},
			}),
			q(51069, {	-- WANTED: Darkspeaker Jo'la
				provider = { "o", 287185 },	-- Wanted: Darkspeaker Jo'la
				coord = { 63.7, 10.2, ZULDAZAR },
				groups = {
					objective(1, {	-- 0/1 Darkspeaker Jo'la slain
						provider = { "n", 134760 },	-- Darkspeaker Jo'la <Adherent of Zul>
						coord = { 65.2, 10.2, ZULDAZAR },
					}),
				},
			}),
			q(51980, {	-- WANTED: Jabra'kan
				provider = { "o", 291291 },	-- Wanted: Poacher
				coord = { 69.0, 40.9, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Jabra'kan the Poacher slain
						provider = { "n", 139440 },	-- Jabra'kan the Poacher
						coord = { 67.2, 37.4, ZULDAZAR },
					}),
				},
			}),
			q(51072, {	-- WANTED: Prime Thumpknuckle (H)
				provider = { "o", 287189 },	-- Wanted: Dangerous Beasts
				coord = { 51.6, 45.4, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Prime Thumpknuckle slain
						provider = { "n", 136334 },	-- Prime Thumpknuckle
						coord = { 52.6, 45.0, ZULDAZAR },
					}),
				},
			}),
			q(51071, {	-- WANTED: Sabertusk Empress (H)
				provider = { "o", 287189 },	-- Wanted: Dangerous Beasts
				coord = { 51.6, 45.4, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Sabertusk Empress slain
						provider = { "n", 129323 },	-- Sabertusk Empress
						coord = { 52.2, 47.6, ZULDAZAR },
					}),
				},
			}),
			q(51091, {	-- WANTED: Ten'gor and Nol'ixwan
				provider = { "o", 271706 },	-- Hunters' Board
				coord = { 67.4, 17.9, ZULDAZAR },
				groups = {
					objective(1, {	-- 0/1 Nol'ixwan slain
						provider = { "n", 130741 },	-- Nol'ixwan <The Ancient>
						coord = { 61.6, 25.2, ZULDAZAR },
					}),
					objective(2, {	-- 0/1 Ten'gor slain
						provider = { "n", 130713 },	-- Ten'gor <The Insatiable>
						coord = { 61.8, 25.2, ZULDAZAR },
					}),
				},
			}),
			q(47205, {	-- Warmother
				sourceQuests = { 47201 },	-- Rokhan
				provider = { "n", 121601 },	-- Rokhan
				coord = { 56.9, 19.10, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Warmother Shazraka slain
						provider = { "n", 121585 },	-- Warmother Shazraka
						coord = { 58.0, 18.0, ZULDAZAR },
					}),
					i(158653),	-- Bloodsiege Drape
					i(162453),	-- Shazraka's Curse Ring
				},
			}),
			q(55504, {	-- Wayshrines of Zuldazar
				sourceQuests = { 55462 },	-- The Wanderer's Call
				provider = { "n", 151257 },	-- Torcali <Loa of Wanderers>
				coord = { 68.2, 29.6, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Northern Wayshrine restored
						provider = { "n", 152019 },	-- Wanderer's Wayshrine
					}),
					objective(2, {	-- 0/1 Speak to Kofu
						provider = { "n", 152041 },	-- Kofu <Wagoneer>
						coord = { 52.4, 23.2, ZULDAZAR },
					}),
					objective(3, {	-- 0/30 Mature Direbloom Petal
						providers = {
							{ "i", 168005 },	-- Mature Direbloom Petal
							{ "o", 325476 },	-- Direbloom
							{ "o", 325478 },	-- Direbloom
						},
					}),
					objective(4, {	-- 0/30 Mature Direbloom slain
						provider = { "n", 152044 },	-- Mature Direbloom
					}),
					objective(5, {	-- 0/30 Mature Direbloom slain
						provider = { "n", 152050 },	-- Mature Direbloom
					}),
				},
			}),
			q(51990, {	-- Wings for the Kraal
				sourceQuests = {
					47311,	-- Headbutting 101
					47272,	-- Direhorn Growth Hormone
					47312,	-- Queenfeather
				},
				provider = { "n", 121706 },	-- Beastlord L'kala
				coord = { 66.8, 42.5, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Nearly-hatching Pterrordax Egg
						providers = {
							{ "i", 150272 },	-- Nearly-hatching Pterrordax Egg
							{ "o", 270040 },	-- Nearly-hatching Pterrordax Egg
						},
					}),
				},
			}),
			q(53774, {	-- Wisdom of the Warchief
				sourceQuests = {
					51521,	-- The True Leader of Zandalar
					54165,	-- The Return of Derek Proudmoore
				},
				provider = { "n", 141555 },	-- Baine Bloodhoof
				coord = { 41.4, 72.2, HALL_OF_CHRONICLERS },
				minReputation = { FACTION_ZANDALARI_EMPIRE, EXALTED },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 The Bloodied Glaive of Vol'jin
						providers = {
							{ "i", 164944 },	-- The Bloodied Glaive of Vol'jin
							{ "o", 309488 },	-- The Bloodied Glaive of Vol'jin
						},
					}),
				},
			}),
			q(50940, {	-- Wisdom of the Wingless
				sourceQuests = { 50397 },	-- Aerial Aspirations
				provider = { "n", 133682 },	-- Kua'fon
				coord = { 75.2, 49.4, ZULDAZAR },
				races = HORDE_ONLY,
			}),
			q(51538, {	-- Word from the Deep
				sourceQuests = { 48026 },	-- Beneath the Waves
				provider = { "n", 131461 },	-- Spirit of Gral
				coord = { 83.5, 44.1, ZULDAZAR },
			}),
			q(49144, {	-- Wrath of the Zandalari
				sourceQuests = { 49122 },	-- A Port in Peril
				provider = { "n", 127815 },	-- Zolani
				coord = { 47.9, 60.4, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Mogu Invaders slain
						providers = {
							{ "n", 127762 },	-- Kao-Tien Marauder
							{ "n", 127805 },	-- Charged Sentinel
							{ "n", 133865 },	-- Kao-Tien Subjugator
						},
						coords = {
							{ 46.6, 60.4, ZULDAZAR },
							{ 46.4, 60.6, ZULDAZAR },
							{ 46.6, 62.0, ZULDAZAR },
						},
					}),
				},
			}),
			q(47228, {	-- Xibalan Ecology (H)
				sourceQuests = { 47329 },	-- The Bloodwatcher Legacy
				provider = { "n", 131582 },	-- Examiner Tae'shara Bloodwatcher
				coord = { 43.9, 72.1, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Xibalan predator slain
						providers = {
							{ "n", 131624 },	-- Xibalan Ravasaur
							{ "n", 131632 },	-- Xibalan Apex
							{ "n", 131672 },	-- Young Xibalan Apex
						},
						coords = {
							{ 42.4, 72.2, ZULDAZAR },
							{ 40.4, 75.4, ZULDAZAR },
							{ 41.2, 75.4, ZULDAZAR },
						},
					}),
				},
			}),
			q(50394, {	-- Your Problem Now
				sourceQuests = { 50393 },	-- A Child of Pa'ku
				provider = { "n", 127377 },	-- Pa'ku
				coord = { 71.4, 49.2, ZULDAZAR },
				races = HORDE_ONLY,
			}),
			q(50433, {	-- Zanchuli Disbanded
				sourceQuests = {
					47528,	-- Mistress of Lies
					47741,	-- To Sacrifice a Loa
				},
				provider = { "n", 122760 },	-- Wardruid Loti
				coord = { 48.6, 26.8, ZULDAZAR },
				races = HORDE_ONLY,
				isBreadcrumb = true,
			}),
			q(49493, {	-- Zul's Ethical Dilemma
				sourceQuests = { 49492 },	-- Arrogance of Vol'jamba
				provider = { "n", 129907 },	-- Zul the Prophet
				coord = { 64.4, 28.5, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/9 Mindslaves freed
						providers = {
							{ "n", 129752 },	-- Mindslaved Gurubashi
							{ "n", 130219 },	-- Mindslaved Berserker
						},
						coords = {
							{ 65.8, 30.6, ZULDAZAR },
							{ 64.6, 28.2, ZULDAZAR },
						},
					}),
					i(155458),	-- Mindbreaker Chant (QI!)
				},
			}),
			q(47742, {	-- Zul's Mutiny
				sourceQuests = { 47738 },	-- The Will of the Loa
				provider = { "n", 124062 },	-- King Rastakhan
				coord = { 76.7, 16.1, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Mutinous Zandalari slain
						providers = {
							{ "n", 132967 },	-- Atal'zul Chosen
							{ "n", 133135 },	-- Atal'zul Fatesinger
							{ "n", 133136 },	-- Rastakhan's Might Mutineer
						},
						coords = {
							{ 81.2, 19.6, ZULDAZAR },
							{ 81.2, 19.8, ZULDAZAR },
							{ 81.0, 20.6, ZULDAZAR },
						},
					}),
				},
			}),
			q(49494, {	-- Zuvembi Brew
				sourceQuests = { 49492 },	-- Arrogance of Vol'jamba
				provider = { "n", 129907 },	-- Zul the Prophet
				coord = { 64.4, 28.5, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Zuvembi Brewer Zekal slain
						provider = { "n", 130260 },	-- Zuvembi Brewer Zekal
						coord = { 64.8, 27.2, ZULDAZAR },
					}),
				},
			}),
			q(53449, {	-- Apes of Wrath
				provider = { "n", 129589 },	-- The Monkey King
				coords = {
					{ 47.0, 88.4, DAZARALOR },
					{ 57.0, 58.5, ZULDAZAR },
				},
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
			}),
			q(50044, {	-- Archaeological Efficiency (A)
				sourceQuests = { 49276 },	-- The Thrill of Exploration
				provider = { "n", 131763 },	-- Excavator Morgrum Emberflint
				coord = { 41.3, 71.5, ZULDAZAR },
				races = ALLIANCE_ONLY,
				qi = 159640,	-- Elemental Summoning Stone (PQI!)
				groups = {
					objective(1, {	-- 0/50 Xibalan Fossil Fragment
						providers = {
							{ "i", 156597 },	-- Xibalan Fossil Fragment
							{ "o", 280490 },	-- Xibalan Fossil
							{ "o", 280491 },	-- Xibalan Fossil
							{ "o", 280493 },	-- Xibalan Fossil
							{ "o", 280495 },	-- Xibalan Fossil
							{ "o", 280496 },	-- Xibalan Fossil
							{ "o", 280497 },	-- Xibalan Fossil
							{ "o", 280500 },	-- Xibalan Fossil
							{ "o", 280501 },	-- Xibalan Fossil
							{ "o", 287048 },	-- Xibalan Fossil
							{ "o", 287049 },	-- Xibalan Fossil
							{ "o", 287050 },	-- Xibalan Fossil
							{ "o", 287051 },	-- Xibalan Fossil
							{ "o", 287052 },	-- Xibalan Fossil
							{ "o", 287053 },	-- Xibalan Fossil
							{ "o", 287054 },	-- Xibalan Fossil
							{ "o", 287055 },	-- Xibalan Fossil
						},
						coords = {
							{ 41.1, 75.0, ZULDAZAR },
							{ 41.3, 73.5, ZULDAZAR },
							{ 41.7, 72.8, ZULDAZAR },
							{ 41.7, 75.3, ZULDAZAR },
							{ 42.1, 74.9, ZULDAZAR },
							{ 42.5, 73.8, ZULDAZAR },
							{ 42.8, 72.9, ZULDAZAR },
							{ 42.9, 73.5, ZULDAZAR },
						},
					}),
				},
			}),
			q(49491, {	-- Fuel for the Voodoo
				sourceQuests = { 49488 },	-- Tal'gurub
				provider = { "n", 130706 },	-- Izita's Spirit
				coord = { 63.5, 31.7, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Voodoo Totem
						providers = {
							{ "i", 154901 },	-- Voodoo Totem
							{ "o", 278453 },	-- Voodoo Totem
						},
						coords = {
							{ 62.5, 28.4, ZULDAZAR },
							{ 62.7, 29.1, ZULDAZAR },
							{ 63.1, 30.2, ZULDAZAR },
							{ 63.1, 31.3, ZULDAZAR },
							{ 63.7, 30.9, ZULDAZAR },
							{ 63.8, 30.2, ZULDAZAR },
							{ 63.9, 31.9, ZULDAZAR },
							{ 64.2, 32.8, ZULDAZAR },
							{ 64.4, 33.9, ZULDAZAR },
							{ 64.7, 33.0, ZULDAZAR },
						},
					}),
				},
			}),
			q(53452, {	-- Gorilla Warfare (A)
				provider = { "n", 143792 },	-- Tsunga
				coord = { 50.2, 54.6, ZULDAZAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Peace-Loving Gorillas released
						provider = { "o", 298868 },	-- Cage
						coord = { 49.4, 54.1, ZULDAZAR },
					}),
					objective(2, {	-- 0/1 Tsunga slain
						provider = { "n", 143792 },	-- Tsunga
						coord = { 50.2, 54.6, ZULDAZAR },
					}),
				},
			}),
			q(49920, {	-- Gorilla Warfare (H)
				provider = { "n", 130947 },	-- Tsunga
				coord = { 50.2, 54.6, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Peace-Loving Gorillas released
						provider = { "o", 280787 },	-- Cage
						coord = { 50.0, 54.8, ZULDAZAR },
					}),
				},
			}),
			q(49428, {	-- Grand Theft Telemancy (A)
				sourceQuests = { 49282 },	-- Morgrum's Extended Survey
				provider = { "n", 131763 },	-- Excavator Morgrum Emberflint
				coord = { 44.4, 73.4, ZULDAZAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Third Telemancer Syranel slain
						provider = { "n", 135866 },	-- Third Telemancer Syranel
						coord = { 47.2, 72.0, ZULDAZAR },
					}),
					objective(2, {	-- 0/1 Breath of Xibala
						provider = { "i", 159743 },	-- Breath of Xibala
					}),
					objective(3, {	-- 0/1 Breath of Xibala
						provider = { "n", 136440 },	-- Breath of Xibala
					}),
				},
			}),
			q(53450, {	-- King Da'ka (A)
				sourceQuests = { 53449 },	-- Apes of Wrath
				provider = { "n", 143787 },	-- Flap-Flap
				coord = { 51.4, 53.0, ZULDAZAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 King Da'ka slain
						provider = { "n", 130948 },	-- King Da'ka <Lord of the Mists>
						coord = { 46.8, 50.6, ZULDAZAR },
					}),
				},
			}),
			q(49282, {	-- Morgrum's Extended Survey
				sourceQuests = {
					49060,	-- Xibalan Ecology
					49274,	-- Morgrum's Survey
					50044,	-- Archaeological Efficiency
				},
				provider = { "n", 131763 },	-- Excavator Morgrum Emberflint
				coord = { 41.3, 71.5, ZULDAZAR },
				races = ALLIANCE_ONLY,
			}),
			q(49274, {	-- Morgrum's Survey
				sourceQuests = { 49276 },	-- The Thrill of Exploration
				provider = { "n", 131763 },	-- Excavator Morgrum Emberflint
				coord = { 41.3, 71.5, ZULDAZAR },
				races = ALLIANCE_ONLY,
			}),
			q(49427, {	-- Not Our Purple Elves
				sourceQuests = { 49282 },	-- Morgrum's Extended Survey
				provider = { "n", 131763 },	-- Excavator Morgrum Emberflint
				coord = { 44.4, 73.4, ZULDAZAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Horde forces slain
						providers = {
							{ "n", 135864 },	-- Nightborne Envoy
							{ "n", 135865 },	-- Zandalari Drudge
						},
						coords = {
							{ 46.8, 71.4, ZULDAZAR },
							{ 46.6, 72.0, ZULDAZAR },
						},
					}),
				},
			}),
			q(52210, {	-- Sending Out An SOS
				sourceQuests = {
					-- 47528,	-- Mistress of Lies (lq of inaccurate quest dialog / On Jan 9 2025 this was reported as not required)
					47741,	-- To Sacrifice a Loa (Based on wowhead comment section)
					49310,	-- The Prophet's Ploy (guessed)
				},
				provider = { "n", 141555 },	-- Baine Bloodhoof
				coord = { 41.4, 72.2, HALL_OF_CHRONICLERS },
				races = HORDE_ONLY,
				isBreadcrumb = true,
			}),
			q(49426, {	-- The King's Gambit
				sourceQuests = { 49425 },	-- City of Gold
				provider = { "n", 131049 },	-- Rezan
				coord = { 43.6, 39.2, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Speak with King Rastakhan
						provider = { "n", 129491 },	-- King Rastakhan
						coord = { 39.0, 27.0, DAZARALOR },
					}),
					objective(3, {	-- 0/1 Get Rastakhan to safety
						provider = { "n", 129757 },	-- King Rastakhan
						coord = { 42.6, 37.6, ZULDAZAR },
					}),
					azeriteItem(155239),	-- Rastari Breastplate
					azeriteItem(161143),	-- Rastari Helmet
					azeriteItem(161141),	-- Torcalin Headguard
					azeriteItem(155240),	-- Torcalin Chainmail
					azeriteItem(161140),	-- Jambani Mask
					azeriteItem(155241),	-- Jambani Jerkin
					azeriteItem(161142),	-- Zanchuli Crest
					azeriteItem(155258),	-- Zanchuli Raiment
					azewrongItem(175291),	-- Torcalin Headguard
					azewrongItem(175281),	-- Torcalin Chainmail
					azewrongItem(175290),	-- Jambani Mask
					azewrongItem(175282),	-- Jambani Jerkin
					azewrongItem(175292),	-- Zanchuli Crest
					azewrongItem(175366),	-- Zanchuli Raiment
					azewrongItem(175293),	-- Rastari Helmet
					azewrongItem(175280),	-- Rastari Breastplate
					-- i(175294),	-- Sea Raider's Greathelm // Alliance appearance // Listed under Tirisgarde Fairwind's "Friends" (Alliance Quest Reward)
					-- i(175354),	-- Sea Raider's Breastplate // Alliance appearance // Listed under Tirisgarde Fairwind's "Friends" (Alliance Quest Reward)
				},
			}),
			q(49276, {	-- The Thrill of Exploration
				provider = { "n", 131777 },	-- Acadia Chistlestone
				coord = { 41.2, 71.4, ZULDAZAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Excavation Elemental slain
						provider = { "n", 135879 },	-- Excavation Elemental
						coord = { 41.4, 71.6, ZULDAZAR },
					}),
					objective(3, {	-- 0/7 Generic Dirt Piles
						provider = { "n", 136097 },	-- Dirt Pile
					}),
					objective(4, {	-- 0/1 First Dirt Pile
						provider = { "n", 136099 },	-- Dirt Pile
					}),
				},
			}),
			q(49490, {	-- The Urn of Voices
				sourceQuests = { 49488 },	-- Tal'gurub
				provider = { "n", 129907 },	-- Zul the Prophet
				coord = { 62.8, 32.5, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/30 Ounces of Soul
						provider = { "n", 130072 },	-- Ounces of Soul
					}),
				},
			}),
			q(53453, {	-- To Stomp or Not To Stomp
				sourceQuests = { 53449 },	-- Apes of Wrath
				provider = { "n", 143787 },	-- Flap-Flap
				coord = { 51.4, 53.0, ZULDAZAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Kaja'mite Steam Vent collapsed
						provider = { "o", 298896 },	-- Kaja'mite Steam Vent
						coord = { 50.3, 54.8, ZULDAZAR },
					}),
				},
			}),
			q(51085, {	-- WANTED: Dark Chronicler (A)
				provider = { "o", 287228 },	-- Wanted: Dark Chronicler
				coord = { 40.7, 71.1, ZULDAZAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Dark Chronicler slain
						provider = { "n", 136428 },	-- Dark Chronicler <Voice of the Bones>
						coord = { 44.0, 76.4, ZULDAZAR },
					}),
				},
			}),
			q(53337, {	-- WANTED: Prime Thumpknuckle (A)
				provider = { "o", 287189 },	-- Wanted: Dangerous Beasts
				coord = { 51.6, 45.4, ZULDAZAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Prime Thumpknuckle slain
						provider = { "n", 136334 },	-- Prime Thumpknuckle
						coord = { 52.6, 45.0, ZULDAZAR },
					}),
				},
			}),
			q(53336, {	-- WANTED: Sabertusk Empress (A)
				provider = { "o", 287189 },	-- Wanted: Dangerous Beasts
				coord = { 51.6, 45.4, ZULDAZAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Sabertusk Empress slain
						provider = { "n", 129323 },	-- Sabertusk Empress
						coord = { 52.2, 47.6, ZULDAZAR },
					}),
				},
			}),
			q(49060, {	-- Xibalan Ecology (A)
				sourceQuests = { 49276 },	-- The Thrill of Exploration
				provider = { "n", 131777 },	-- Acadia Chistlestone
				coord = { 41.2, 71.4, ZULDAZAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Xibalan predator slain
						providers = {
							{ "n", 131624 },	-- Xibalan Ravasaur
							{ "n", 131632 },	-- Xibalan Apex
							{ "n", 131672 },	-- Young Xibalan Apex
						},
						coords = {
							{ 42.4, 72.2, ZULDAZAR },
							{ 40.4, 75.4, ZULDAZAR },
							{ 41.2, 75.4, ZULDAZAR },
						},
					}),
				},
			}),
			-- unsorted
			q(50954, {	-- Zandalar Forever!
				sourceQuests = {
					47229,	-- Bulwark of Torcali
					50087,	-- Ateena's Fall
					50702,	-- Defeat Jakra'zet
					49426,	-- The King's Gambit
				},
				provider = { "n", 135890 },	-- King Rastakhan
				coord = { 60.0, 22.2, ZULDAZAR },
				maps = { 1181 },	-- Zandalar Scenario
				races = HORDE_ONLY,
				groups = {
					ach(12481),	-- The Final Seal
				},
			}),
			q(54756, {	-- Garbage for the Garbage God
				qs = 166507,	-- Jani's First Offering (QS!)
				races = HORDE_ONLY,
			}),
			q(54757, {	-- The Loa of Scavengers
				sourceQuests = { 54756 },	-- Garbage for the Garbage God
				provider = { "n", 149006 },	-- Jani
				races = HORDE_ONLY,
			}),
			n(BONUS_OBJECTIVES, {
				-- #if AFTER MID
				description = [[~L.HOUSING_ENDEAVORS_E_G_THE_TORTOLLAN_ENDEAVOR_CAN_DESCRIPTION]],
				-- #endif
				groups = sharedData({
					lockCriteria = { 1, "lvl", 50 },
					races = HORDE_ONLY,
				},{
					-- TODO: Check SQ, also probably can't do after a certain level
					q(47527),	-- Rituals of Heresy
					q(47797, {	-- Occupation Hazard
						sourceQuest = 47737,	-- The Temple of Rezan
						coord = { 73.6, 26.3, ZULDAZAR },
						groups = {
							objective(1, {	-- 0/100% Liberate the Temple of Rezan.
								providers = {
									{ "n", 133499 },	-- Kao-Tien Pillager <Zanchuli Loyalist>
									{ "n", 124249 },	-- Priest of Rezan
									{ "o", 272388 },	-- Training Gate
								},
								coords = {
									{ 74.0, 28.2, ZULDAZAR },
									{ 71.6, 24.6, ZULDAZAR },
									{ 71.8, 24.7, ZULDAZAR },
								},
							}),
						},
					}),
					q(49918),	-- Gorilla Gorge
					q(50178),	-- Trouble in the Rootway
				}),
			}),
			n(BONUS_OBJECTIVES, {	-- Neither faction or level 50 restricted
				q(49315),	-- Dreadpearl Collusion
			}),
		}),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.BFA, {
	m(ZANDALAR, {
		m(ZULDAZAR, {
			n(QUESTS, {
				q(55259),	-- Triggers after turning 'Sleep, Eat, Repeat' (ID 55258) in to finish the achievement criteria 'Sleep, Eat, Repeat' (3) for How to Train Your Direhorn (ID 13542)
				q(52141),	-- after completing "SKREEEEE!" for How to Ptrain Your Pterrordax
				q(47436),	-- Picked Pa'ku for "Picking a Side"
				q(47443),	-- switched loa alignment in Zuldazar to Gonk by speaking to Chronicler Ash'tari
				q(54738),	-- Loa Changer Jani to Paku
				q(50844),	-- triggered when turning in #50900, "Maybe When You're Older," part of Kua'fon questline
				q(50828),	-- triggered when turning in #50412, Back to the Nest, part of Kua'fon questline.
				q(51992),	-- triggered when turning in "Of Dark Deeds and Dark Days"
				q(51993),	-- triggered when turning in "Of Dark Deeds and Dark Days"
				q(55257),	-- triggered after turning in "Held for Observation" in the "How to Train Your Direhorn" questline
				q(55536),	-- triggered after turning in "Torcali's Blessing" in the "How to Train Your Direhorn" questline
			}),
		}),
	}),
}));
