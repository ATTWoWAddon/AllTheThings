-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

-- Descriptions used by this file.
local DROPS_IN_M_DESCRIPTION = createLocalizationString({
	readable = "Drops in M+ 11-15",
	constant = "DROPS_IN_M_DESCRIPTION",
	export = true,
	text = {
		en = "Drops in M+ 11-15",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在史诗钥石 11-15 层掉落。",
		-- TODO: tw = "",
	},
});
local DROPS_IN_M_EA254_DESCRIPTION = createLocalizationString({
	readable = "Drops in M+ 16+",
	constant = "DROPS_IN_M_EA254_DESCRIPTION",
	export = true,
	text = {
		en = "Drops in M+ 16+",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在史诗钥石 16+ 层掉落。",
		-- TODO: tw = "",
	},
});
local DROPS_IN_M_1F4A2_DESCRIPTION = createLocalizationString({
	readable = "Drops in M+ 0-5",
	constant = "DROPS_IN_M_1F4A2_DESCRIPTION",
	export = true,
	text = {
		en = "Drops in M+ 0-5",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在史诗钥石 0-5 层掉落。",
		-- TODO: tw = "",
	},
});
local DROPS_IN_M_78D0A_DESCRIPTION = createLocalizationString({
	readable = "Drops in M+ 6-10",
	constant = "DROPS_IN_M_78D0A_DESCRIPTION",
	export = true,
	text = {
		en = "Drops in M+ 6-10",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在史诗钥石 6-10 层掉落。",
		-- TODO: tw = "",
	},
});

root(ROOTS.Instances, expansion(EXPANSION.DF, {
	n(MYTHIC_PLUS, {
		i(201471),	-- Story of a Spectacular Victory
		i(200686, {	-- Primal Focus
			-- #if BEFORE 10.1
			description = DROPS_IN_M_DESCRIPTION,
			-- #endif
			timeline = { ADDED_10_0_2_LAUNCH, REMOVED_10_1_0 },
		}),
		i(190455, {	-- Concentrated Primal Focus
			-- #if BEFORE 10.1
			description = DROPS_IN_M_EA254_DESCRIPTION,
			-- #endif
			timeline = { ADDED_10_0_2_LAUNCH, REMOVED_10_1_0 },
		}),
		i(204075, {	-- Whelpling's Shadowflame Crest Fragment
			description = DROPS_IN_M_1F4A2_DESCRIPTION,
			timeline = { ADDED_10_1_0, REMOVED_10_2_0 },
		}),
		i(204076, {	-- Drake's Shadowflame Crest Fragment
			description = DROPS_IN_M_78D0A_DESCRIPTION,
			timeline = { ADDED_10_1_0, REMOVED_10_2_0 },
		}),
		i(204077, {	-- Wyrm's Shadowflame Crest Fragment
			description = DROPS_IN_M_DESCRIPTION,
			timeline = { ADDED_10_1_0, REMOVED_10_2_0 },
		}),
		i(204078, {	-- Aspect's Shadowflame Crest Fragment
			description = DROPS_IN_M_EA254_DESCRIPTION,
			timeline = { ADDED_10_1_0, REMOVED_10_2_0 },
		}),
		currency(WHELPLINGS_DREAMING_CREST, {
			timeline = { ADDED_10_2_0, REMOVED_10_2_6_SEASON_FOUR },
		}),
		currency(DRAKES_DREAMING_CREST, {
			timeline = { ADDED_10_2_0, REMOVED_10_2_6_SEASON_FOUR },
		}),
		currency(WYRMS_DREAMING_CREST, {
			timeline = { ADDED_10_2_0, REMOVED_10_2_6_SEASON_FOUR },
		}),
		currency(ASPECTS_DREAMING_CREST, {
			timeline = { ADDED_10_2_0, REMOVED_10_2_6_SEASON_FOUR },
		}),
		currency(WHELPLINGS_AWAKENED_CREST, {
			timeline = { ADDED_10_2_6_SEASON_FOUR, REMOVED_11_0_0 },
		}),
		currency(DRAKES_AWAKENED_CREST, {
			timeline = { ADDED_10_2_6_SEASON_FOUR, REMOVED_11_0_0 },
		}),
		currency(WYRMS_AWAKENED_CREST, {
			timeline = { ADDED_10_2_6_SEASON_FOUR, REMOVED_11_0_0 },
		}),
		currency(ASPECTS_AWAKENED_CREST, {
			timeline = { ADDED_10_2_6_SEASON_FOUR, REMOVED_11_0_0 },
		}),
		header(HEADERS.Achievement, SEASON_THUNDERING, {
			timeline = { ADDED_10_0_2_LAUNCH, REMOVED_10_1_0 },
			groups = {
				ach(16801, {	-- Realm First! Dragonflight Keystone Hero
					u = REMOVED_FROM_GAME,
				}),
				ach(16647),	-- Dragonflight Keystone Explorer: Season One
				ach(16648, {	-- Dragonflight Keystone Conqueror: Season One
					title(477),	-- <Name> the Thundering
				}),
				ach(16649, {	-- Dragonflight Keystone Master: Season One
					i(199412),	-- Hailstorm Armoredon (MOUNT!)
				}),
				ach(16650),	-- Dragonflight Keystone Hero: Season One
				ach(16429, {	-- Thundering Hero: Dragonflight Season 1
					title(470),	-- <Name> the Thundering Hero
				}),
				ach(16643, {	-- Keystone Hero: Algeth'ar Academy
					spell(393273),	-- Path of the Draconic Diploma
				}),
				ach(16658, {	-- Keystone Hero: Court of Stars
					timeline = { ADDED_10_0_2_LAUNCH, REMOVED_10_1_0, ADDED_LEGION_REMIX, REMOVED_LEGION_REMIX_END },
					maps = { 761 },	-- Court of Stars
					groups = { spell(393766) },	-- Path of the Grand Magistrix
				}),
				ach(16659, {	-- Keystone Hero: Halls of Valor
					timeline = { ADDED_10_0_2_LAUNCH, REMOVED_10_1_0, ADDED_LEGION_REMIX, REMOVED_LEGION_REMIX_END },
					maps = { 703 },	-- Halls of Valor
					groups = { spell(393764) },	-- Path of Proven Worth
				}),
				ach(16640, {	-- Keystone Hero: Ruby Life Pools
					spell(393256),	-- Path of the Clutch Defender
				}),
				ach(16660, {	-- Keystone Hero: Shadowmoon Burial Grounds
					spell(159899),	-- Path of the Crescent Moon
				}),
				ach(16661, {	-- Keystone Hero: Temple of the Jade Serpent
					spell(131204),	-- Path of the Jade Serpent
				}),
				ach(16645, {	-- Keystone Hero: The Azure Vault
					spell(393279),	-- Path of Arcane Secrets
				}),
				ach(16641, {	-- Keystone Hero: The Nokhud Offensive
					spell(393262),	-- Path of the Windswept Plains
				}),
			},
		}),
		header(HEADERS.Achievement, SEASON_SMOLDERING, {
			timeline = { ADDED_10_1_0, REMOVED_10_2_0 },
			groups = {
				ach(17842),	-- Dragonflight Keystone Explorer: Season Two
				ach(17843, {	-- Dragonflight Keystone Conqueror: Season Two
					title(503),	-- <Name> the Smoldering
				}),
				ach(17844, {	-- Dragonflight Keystone Master: Season Two
					i(204798),	-- Inferno Armoredon (MOUNT!)
				}),
				ach(18542),	-- Dragonflight Keystone Master: Season Two	-- this version is also rewarded
				ach(17845),	-- Dragonflight Keystone Hero: Season Two
				ach(17846, {	-- Smoldering Hero: Dragonflight Season 2
					title(504),	-- <Name> the Smoldering Hero
				}),
				ach(16642, {	-- Keystone Hero: Brackenhide Hollow
					spell(393267),	-- Path of the Rotting Woods
				}),
				ach(17848, {	-- Keystone Hero: Freehold
					spell(410071),	-- Path of the Freebooter
				}),
				ach(16646, {	-- Keystone Hero: Halls of Infusion
					spell(393283),	-- Path of the Titanic Reservoir
				}),
				ach(17850, {	-- Keystone Hero: Neltharion's Lair
					timeline = { ADDED_10_1_0, REMOVED_10_2_0, ADDED_LEGION_REMIX, REMOVED_LEGION_REMIX_END },
					maps = { 731 },	-- Neltharion's Lair
					groups = { spell(410078) },	-- Path of the Earth-Warder
				}),
				ach(16644, {	-- Keystone Hero: Neltharus
					spell(393276),	-- Path of the Obsidian Hoard
				}),
				ach(16639, {	-- Keystone Hero: Uldaman: Legacy of Tyr
					spell(393222),	-- Path of the Watcher's Legacy
				}),
				ach(17849, {	-- Keystone Hero: The Underrot
					spell(410074),	-- Path of Festering Rot
				}),
				ach(17847, {	-- Keystone Hero: The Vortex Pinnacle
					spell(410080),	-- Path of Wind's Domain
				}),
			},
		}),
		header(HEADERS.Achievement, SEASON_DREAMING, {
			timeline = { ADDED_10_2_0, REMOVED_10_2_6_SEASON_FOUR },
			groups = {
				ach(19009),	-- Dragonflight Keystone Explorer: Season Three
				ach(19010, {	-- Dragonflight Keystone Conqueror: Season Three
					title(517),	-- <Name> the Dreaming
				}),
				ach(19011, {	-- Dragonflight Keystone Master: Season Three
					i(209060),	-- Verdant Armoredon (MOUNT!)
				}),
				ach(19012),	-- Dragonflight Keystone Hero: Season Three
				ach(19449, {	-- Dreaming Hero: Dragonflight Season 3
					title(531),	-- <Name> the Dreaming Hero
				}),
				ach(19087, {	-- Keystone Hero: Atal'Dazar
					spell(424187),	-- Path of the Golden Tomb
				}),
				ach(19084, {	-- Keystone Hero: Black Rook Hold
					timeline = { ADDED_10_2_0, REMOVED_10_2_6_SEASON_FOUR, ADDED_LEGION_REMIX, REMOVED_LEGION_REMIX_END },
					maps = { 751 },	-- Black Rook Hold
					groups = { spell(424153) },	-- Path of Ancient Horrors
				}),
				ach(19085, {	-- Keystone Hero: Darkheart Thicket
					timeline = { ADDED_10_2_0, REMOVED_10_2_6_SEASON_FOUR, ADDED_LEGION_REMIX, REMOVED_LEGION_REMIX_END },
					maps = { 733 },	-- Darkheart Thicket
					groups = { spell(424163) },	-- Path of the Nightmare Lord
				}),
				ach(19088, {	-- Keystone Hero: Dawn of the Infinite
					spell(424197),	-- Path of Twisted Time
					crit(62375),	-- Dawn of the Infinite: Galakrond's Fall
					crit(62376),	-- Dawn of the Infinite: Murozond's Rise
				}),
				ach(19083, {	-- Keystone Hero: The Everbloom
					spell(159901),	-- Path of the Verdant
				}),
				ach(19082, {	-- Keystone Hero: Throne of the Tides
					spell(424142),	-- Path of the Tidehunter
				}),
				ach(19086, {	-- Keystone Hero: Waycrest Manor
					spell(424167),	-- Path of Heart's Bane
				}),
			},
		}),
		header(HEADERS.Achievement, SEASON_DRACONIC_PVE, {
			timeline = { ADDED_10_2_6_SEASON_FOUR, REMOVED_TWW_LAUNCH },
			groups = {
				ach(19780),	-- Dragonflight Keystone Explorer: Season Four
				ach(19781, {	-- Dragonflight Keystone Conqueror: Season Four
					title(537),	-- <Name> the Draconic
				}),
				ach(19782, {	-- Dragonflight Keystone Master: Season Four
					i(213438),	-- Infinite Armoredon (MOUNT!)
				}),
				ach(19783),	-- Dragonflight Keystone Hero: Season Four
				ach(19785, {	-- Draconic Hero: Dragonflight Season 4
					timeline = { REMOVED_11_0_0 },
					groups = {
						title(538),	-- <Name> the Draconic Hero
					},
				}),
				ach(16643, {	-- Keystone Hero: Algeth'ar Academy
					spell(393273),	-- Path of the Draconic Diploma
				}),
				ach(16642, {	-- Keystone Hero: Brackenhide Hollow
					spell(393267),	-- Path of the Rotting Woods
				}),
				ach(16644, {	-- Keystone Hero: Neltharus
					spell(393276),	-- Path of the Obsidian Hoard
				}),
				ach(16646, {	-- Keystone Hero: Halls of Infusion
					spell(393283),	-- Path of the Titanic Reservoir
				}),
				ach(16640, {	-- Keystone Hero: Ruby Life Pools
					spell(393256),	-- Path of the Clutch Defender
				}),
				ach(16645, {	-- Keystone Hero: The Azure Vault
					spell(393279),	-- Path of Arcane Secrets
				}),
				ach(16641, {	-- Keystone Hero: The Nokhud Offensive
					spell(393262),	-- Path of the Windswept Plains
				}),
				ach(16639, {	-- Keystone Hero: Uldaman: Legacy of Tyr
					spell(393222),	-- Path of the Watcher's Legacy
				}),
			},
		}),
		m(2266),	-- Millenia's Threshold
	}),
}));
