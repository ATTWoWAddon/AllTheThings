-----------------------------------------------------
--  D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

-- Descriptions used by this file.
local DOWN_THE_STAIRS_TO_THE_LEFT_WHERE_YOU_DESCRIPTION = createLocalizationString({
	readable = "Down the stairs to the left, where you first see the pool.",
	constant = "DOWN_THE_STAIRS_TO_THE_LEFT_WHERE_YOU_DESCRIPTION",
	export = true,
	text = {
		en = "Down the stairs to the left, where you first see the pool.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "沿左边的楼梯下去，在你第一次看到水池的地方。",
		-- TODO: tw = "",
	},
});
local TO_THE_LEFT_OF_VARTAKA_DESCRIPTION = createLocalizationString({
	readable = "To the left of Var'Taka.",
	constant = "TO_THE_LEFT_OF_VARTAKA_DESCRIPTION",
	export = true,
	text = {
		en = "To the left of Var'Taka.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在瓦塔卡左侧。",
		-- TODO: tw = "",
	},
});
local NEAR_CAPTAIN_DREADRISE_IN_THE_MOUTH_OF_A_DESCRIPTION = createLocalizationString({
	readable = "Near Captain Dreadrise, in the mouth of a skull.",
	constant = "NEAR_CAPTAIN_DREADRISE_IN_THE_MOUTH_OF_A_DESCRIPTION",
	export = true,
	text = {
		en = "Near Captain Dreadrise, in the mouth of a skull.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在德雷德里斯船长附近，一个骷髅的嘴里。",
		-- TODO: tw = "",
	},
});
local BEHIND_MINLOTH_THE_SERPENT_THE_LAST_BOSS_DESCRIPTION = createLocalizationString({
	readable = "Behind Min'loth the Serpent, the last boss.",
	constant = "BEHIND_MINLOTH_THE_SERPENT_THE_LAST_BOSS_DESCRIPTION",
	export = true,
	text = {
		en = "Behind Min'loth the Serpent, the last boss.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在最后一个首领，巨蛇明洛斯的身后。",
		-- TODO: tw = "",
	},
});
local ONE_OF_THE_RARES_CAN_APPEAR_RANDOMLY_AFTER_DESCRIPTION = createLocalizationString({
	readable = "One of the 3 rares can appear randomly after killing the first boss.",
	constant = "ONE_OF_THE_RARES_CAN_APPEAR_RANDOMLY_AFTER_DESCRIPTION",
	export = true,
	text = {
		en = "One of the 3 rares can appear randomly after killing the first boss.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "击杀第一个首领后，3个稀有怪物中的一个可能随机出现。",
		-- TODO: tw = "",
	},
});

instanceroot(2970, {	-- The Drowned City
	-- Blizzard lists it for levels 35-40.
	--lore = "",
	icon = 409547,
	zoneTextAreaID = 16550,	-- The Drowned City
	coord = { 21.5, 27.8, MAP.STRANGLETHORN_VALE },	-- Entrance in a cavern in the Vile Reef (see Locating the Lost City).
	timeline = { TIMELINE.ADDED_1_60_1 },
	lvl = 35,
	groups = {
		n(ZONE_DROPS, {
			i(287003, {	-- Corroded Handguards
				crs = {
					250187,	-- Bladetooth Frenzy
					258792,	-- Risen Sentry
					258797,	-- Champion of the Deep
					258799,	-- Brinescale Explorer
					258804,	-- Brinescale Sorceress
					258818,	-- Chasm Crawler
					258897,	-- Makrura Snapper
					259979,	-- Saltseer Murderer
					259981,	-- Saltseer Cultist
					259987,	-- Saltseer Manhunter
					263196,	-- Profane Necromancer
					263899,	-- Undying Offering
					268321,	-- Bound Elemental
				},
			}),
			i(286999, {	-- Deathcrawler's Chest
				crs = {
					250187,	-- Bladetooth Frenzy
					258792,	-- Risen Sentry
					258797,	-- Champion of the Deep
					258799,	-- Brinescale Explorer
					258804,	-- Brinescale Sorceress
					258818,	-- Chasm Crawler
					258897,	-- Makrura Snapper
					259979,	-- Saltseer Murderer
					259981,	-- Saltseer Cultist
					259987,	-- Saltseer Manhunter
					260353,	-- Saltseer Coroner
					263196,	-- Profane Necromancer
					263899,	-- Undying Offering
					268321,	-- Bound Elemental
				},
			}),
			i(286998, {	-- Deep Flora Bindings
				crs = {
					250187,	-- Bladetooth Frenzy
					258792,	-- Risen Sentry
					258797,	-- Champion of the Deep
					258799,	-- Brinescale Explorer
					258804,	-- Brinescale Sorceress
					258818,	-- Chasm Crawler
					258897,	-- Makrura Snapper
					259979,	-- Saltseer Murderer
					259981,	-- Saltseer Cultist
					259987,	-- Saltseer Manhunter
					263196,	-- Profane Necromancer
					263899,	-- Undying Offering
					268321,	-- Bound Elemental
				},
			}),
			i(286997),	-- Depth-Risen Leggings
			i(287002, {	-- Risen Sentry's Links
				cr = 258792,	-- Risen Sentry
			}),
			i(287000),	-- Skin-Flayed Footguards
			i(287005, {	-- Sword of Dismemberment
				crs = {
					250187,	-- Bladetooth Frenzy
					258792,	-- Risen Sentry
					258797,	-- Champion of the Deep
					258799,	-- Brinescale Explorer
					258804,	-- Brinescale Sorceress
					258818,	-- Chasm Crawler
					258897,	-- Makrura Snapper
					259979,	-- Saltseer Murderer
					259981,	-- Saltseer Cultist
					259987,	-- Saltseer Manhunter
					263196,	-- Profane Necromancer
					263899,	-- Undying Offering
					268321,	-- Bound Elemental
				},
			}),
			i(287004),	-- Touch of the Depths
			i(287006),	-- Resurged Axe
			i(287001, {	-- Waterlogged Shoulderpads
				crs = {
					250187,	-- Bladetooth Frenzy
					258792,	-- Risen Sentry
					258797,	-- Champion of the Deep
					258799,	-- Brinescale Explorer
					258804,	-- Brinescale Sorceress
					258818,	-- Chasm Crawler
					258897,	-- Makrura Snapper
					259979,	-- Saltseer Murderer
					259981,	-- Saltseer Cultist
					259987,	-- Saltseer Manhunter
					260353,	-- Saltseer Coroner
					263196,	-- Profane Necromancer
					263899,	-- Undying Offering
					268462,	-- Mana-Rich Frenzy
				},
			}),
		}),
		n(QUESTS, {
			q(96078, {	-- A Tale Spun Around the Fire
				sourceQuest = 95775,	-- The Drowned City
				qg = 2519,	-- Kin'weelay
				coord = { 32.2, 27.8, MAP.STRANGLETHORN_VALE },
				maps = { MAP.DUROTAR },
				races = HORDE_ONLY,
				lvl = 30,
				groups = {
					i(279885),	-- Ceremonial Mallet
					i(279887),	-- I'lalai Flayer
					i(279886),	-- Sacrificial Sword
					i(270313),	-- Tale of I'lalai in Zandali
					i(270312),	-- Translated Tale of I'lalai
				},
			}),
			q(96774, {	-- Ancient Gurubashi Idol
				qg = 264074,	-- Mazu'kon <Earthen Ring>
				coord = { 32.4, 20.6, MAP.MULGORE },
				races = HORDE_ONLY,
				lvl = 30,
				groups = {
					objective(1, {	-- 0/1 Ancient Gurubashi Idol
						provider = { "i", 276894 },	-- Ancient Gurubashi Idol
						crs = {
							260202,	-- Deathless Marrow
							269586,	-- Deathless Marrow
							273738,	-- Primeval Elemental
						},
					}),
				},
			}),
			q(97130, {	-- Ancient Gurubashi Secrets
				qg = 31439,	-- Archmage Timear
				coord = { 15.4, 74.0, MAP.ALTERAC_MOUNTAINS },
				races = ALLIANCE_ONLY,
				lvl = 34,
				groups = {
					objective(1, {	-- 0/1 Ancient Gurubashi Idol
						provider = { "i", 276894 },	-- Ancient Gurubashi Idol
						crs = {
							260202,	-- Deathless Marrow
							269586,	-- Deathless Marrow
							273738,	-- Primeval Elemental
						},
					}),
				},
			}),
			q(95799, {	-- Findings for the Explorer's League
				-- TODO: Prerequisite unconfirmed. A Contributor Report accepted it right after turning in Magics of the Drowned City (95788) and Take Two With Water (95787).
				qg = 2277,	-- Loremaster Dibbs
				coord = { 50.6, 57.1, MAP.HILLSBRAD_FOOTHILLS },
				races = ALLIANCE_ONLY,
				lvl = 30,
				groups = {
					i(279880),	-- Ancient Voodoo Pouch
					i(279881),	-- Intrepid Explorer's Chainmail
					i(272124),	-- Translated Tale of I'lalai
				},
			}),
			q(95788, {	-- Magics of the Drowned City
				sourceQuest = 95786,	-- An Acquaintance in Southshore
				qg = 2277,	-- Loremaster Dibbs
				coord = { 50.6, 57.1, MAP.HILLSBRAD_FOOTHILLS },
				races = ALLIANCE_ONLY,
				lvl = 30,
				groups = {
					objective(1, {	-- 0/5 I'lalai Fetish
						provider = { "i", 270343 },	-- I'lalai Fetish
					}),
				},
			}),
			q(95789, {	-- Shady Saltseers
				qg = 773,	-- Krazek
				coord = { 27.0, 77.2, MAP.STRANGLETHORN_VALE },
				lvl = 34,
				groups = {
					objective(1, {	-- 0/10 Voodoo-Infused Artifact
						provider = { "i", 270333 },	-- Voodoo-Infused Artifact
					}),
					i(279882),	-- Rusted Troll War Belt
					i(279930),	-- Saltseer's Helm
				},
			}),
			q(95787, {	-- Take Two With Water
				sourceQuest = 95786,	-- An Acquaintance in Southshore
				qg = 2277,	-- Loremaster Dibbs
				coord = { 50.6, 57.1, MAP.HILLSBRAD_FOOTHILLS },
				races = ALLIANCE_ONLY,
				lvl = 30,
				groups = {
					objective(1, {	-- 0/1 The First Tablet of I'lalai
						description = DOWN_THE_STAIRS_TO_THE_LEFT_WHERE_YOU_DESCRIPTION,
						providers = {
							{ "i", 270308 },	-- The First Tablet of I'lalai
							{ "o", 642943 },	-- The First Tablet of I'lalai
						},
					}),
					objective(2, {	-- 0/1 The Second Tablet of I'lalai
						description = TO_THE_LEFT_OF_VARTAKA_DESCRIPTION,
						providers = {
							{ "i", 270309 },	-- The Second Tablet of I'lalai
							{ "o", 642944 },	-- The Second Tablet of I'lalai
						},
					}),
					objective(3, {	-- 0/1 The Third Tablet of I'lalai
						description = NEAR_CAPTAIN_DREADRISE_IN_THE_MOUTH_OF_A_DESCRIPTION,
						providers = {
							{ "i", 270310 },	-- The Third Tablet of I'lalai
							{ "o", 642945 },	-- The Third Tablet of I'lalai
						},
					}),
					objective(4, {	-- 0/1 The Fourth Tablet of I'lalai
						description = BEHIND_MINLOTH_THE_SERPENT_THE_LAST_BOSS_DESCRIPTION,
						providers = {
							{ "i", 270311 },	-- The Fourth Tablet of I'lalai
							{ "o", 642946 },	-- The Fourth Tablet of I'lalai
						},
					}),
				},
			}),
			q(95775, {	-- The Drowned City
				sourceQuest = 95770,	-- Locating the Lost City
				qg = 2519,	-- Kin'weelay
				coord = { 32.2, 27.8, MAP.STRANGLETHORN_VALE },
				races = HORDE_ONLY,
				lvl = 30,
				groups = {
					objective(1, {	-- 0/1 The First Tablet of I'lalai
						description = DOWN_THE_STAIRS_TO_THE_LEFT_WHERE_YOU_DESCRIPTION,
						providers = {
							{ "i", 270308 },	-- The First Tablet of I'lalai
							{ "o", 642943 },	-- The First Tablet of I'lalai
						},
					}),
					objective(2, {	-- 0/1 The Second Tablet of I'lalai
						description = TO_THE_LEFT_OF_VARTAKA_DESCRIPTION,
						providers = {
							{ "i", 270309 },	-- The Second Tablet of I'lalai
							{ "o", 642944 },	-- The Second Tablet of I'lalai
						},
					}),
					objective(3, {	-- 0/1 The Third Tablet of I'lalai
						description = NEAR_CAPTAIN_DREADRISE_IN_THE_MOUTH_OF_A_DESCRIPTION,
						providers = {
							{ "i", 270310 },	-- The Third Tablet of I'lalai
							{ "o", 642945 },	-- The Third Tablet of I'lalai
						},
					}),
					objective(4, {	-- 0/1 The Fourth Tablet of I'lalai
						description = BEHIND_MINLOTH_THE_SERPENT_THE_LAST_BOSS_DESCRIPTION,
						providers = {
							{ "i", 270311 },	-- The Fourth Tablet of I'lalai
							{ "o", 642946 },	-- The Fourth Tablet of I'lalai
						},
					}),
				},
			}),
			q(95776, {	-- The Only Good Brinescale...
				qg = 2464,	-- Commander Aggro'gosh
				coord = { 32.2, 28.8, MAP.STRANGLETHORN_VALE },
				races = HORDE_ONLY,
				lvl = 30,
				groups = {
					objective(1, {	-- 0/1 Var'Taka slain
						provider = { "n", 258924 },	-- Var'Taka
					}),
					i(279889),	-- Naga Priestess's Mantle
					i(279888),	-- Tidesoaked Leggings
				},
			}),
			q(95791, {	-- The Saltseer Captain
				qg = 773,	-- Krazek
				coord = { 27.0, 77.2, MAP.STRANGLETHORN_VALE },
				lvl = 34,
				groups = {
					objective(1, {	-- 0/3 Saltseer Coroner slain
						provider = { "n", 260353 },	-- Saltseer Coroner
					}),
					objective(2, {	-- 0/1 Captain Dreadrise slain
						provider = { "n", 260042 },	-- Captain Dreadrise
					}),
					i(279883),	-- Mutinous Cuffs
					i(279884),	-- South Seas Shroud
				},
			}),
			q(95798, {	-- The Web of Magic
				-- TODO: Prerequisite unconfirmed. A Contributor Report accepted it right after turning in Magics of the Drowned City (95788) and Take Two With Water (95787).
				qg = 2277,	-- Loremaster Dibbs
				qi = 270339,	-- Bundle of I'lalai Findings (PQI!)
				coord = { 50.6, 57.1, MAP.HILLSBRAD_FOOTHILLS },
				races = ALLIANCE_ONLY,
				lvl = 30,
				groups = {
					i(279878),	-- Apprentice Sorcerer's Slacks
					i(279879),	-- Rune-Etched Epaulets
				},
			}),
		}),
		n(RARES, {
			n(260468, {	-- "Pyromancer" Braxton
				description = ONE_OF_THE_RARES_CAN_APPEAR_RANDOMLY_AFTER_DESCRIPTION,
				groups = {
					i(286650),	-- Pyromancer's Baton
					i(286651),	-- Flamestarter's Signet
				},
			}),
			n(264177, {	-- Gill
				description = ONE_OF_THE_RARES_CAN_APPEAR_RANDOMLY_AFTER_DESCRIPTION,
				groups = {
					i(286646),	-- Gill's Gills
					i(286649),	-- Tidebound Dagger
				},
			}),
			n(264172, {	-- Umbra
				description = ONE_OF_THE_RARES_CAN_APPEAR_RANDOMLY_AFTER_DESCRIPTION,
				groups = {
					i(286662),	-- Deep-Dweller's Grips
					i(286658),	-- Umbral Scaled Belt
				},
			}),
		}),
		n(COMMON_BOSS_DROPS, {
			crs = {
				258905,	-- Zul'Alai
				258924,	-- Var'Taka
				260042,	-- Captain Dreadrise
				260202,	-- Deathless Marrow
				263886,	-- Primeval Elemental
				260243,	-- Min'loth the Serpent
				260468,	-- "Pyromancer" Braxton
				264172,	-- Umbra
				264177,	-- Gill
			},
			groups = {
				i(271718),	-- Linken's Boots of Iron
			},
		}),
		e(3474, {	-- Zul'Alai
			creatureID = 258905,	-- Zul'Alai
			groups = {
				i(274600),	-- Berserker Shackles
				i(274598),	-- Bloodslash Axe
				i(274599),	-- Oathbound Bracers
			},
		}),
		e(3475, {	-- Var'Taka
			creatureID = 258924,	-- Var'Taka
			groups = {
				i(274602),	-- Brinebelly Leggings
				i(274601),	-- Harpoon of Command
				i(274613),	-- Priestess Cloak
			},
		}),
		e(3476, {	-- Captain Dreadrise
			creatureID = 260042,	-- Captain Dreadrise
			groups = {
				i(274605),	-- Briny Sash
				i(274603),	-- Dreadfrost Saber
				i(274604),	-- Frosty Blunderbuss
			},
		}),
		e(3478, {	-- Deathless Guardians
			crs = {
				260213,	-- Deathless Guardian
				268478,	-- Deathless Guardian
			},
		}),
		e(3511, {	-- Primeval Elemental
			crs = {
				263886,	-- Primeval Elemental
				273738,	-- Primeval Elemental
			},
			groups = {
				i(274615),	-- Heart of the Primeval
				i(274611),	-- Robe of the Drowned
				i(274612),	-- Waterlogged Burial Shroud
			},
		}),
		e(3479, {	-- Min'loth the Serpent
			crs = {
				260243,	-- Min'loth the Serpent
				260274,	-- Min'loth the Serpent
			},
			groups = {
				i(274608),	-- Maw of Min'loth
				i(274610),	-- Ritual-Binder's Gloves
				i(274609),	-- Serpentbane Crown
			},
		}),
		n(260202, {	-- Deathless Marrow
			i(274606),	-- Bloodspine Staff
			i(274614),	-- Knucklebone Ring
			i(274607),	-- Viscera Spaulders
		}),
	},
});
