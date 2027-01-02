---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local WILL_ONLY_SHOW_UP_ONCE_YOU_HAVE_LOOTED_DESCRIPTION = createLocalizationString({
	readable = "Will only show up once you have looted the Corroded Key, in one of 5 random locations",
	constant = "WILL_ONLY_SHOW_UP_ONCE_YOU_HAVE_LOOTED_DESCRIPTION",
	export = true,
	text = {
		en = "Will only show up once you have looted the Corroded Key, in one of 5 random locations",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "只有拾取腐蚀的钥匙后才会出现，位于5个随机地点之一。",
		-- TODO: tw = "",
	},
});
local CAN_BE_FOUND_RANDOMLY_THROUGHOUT_THE_VAULTS_DESCRIPTION = createLocalizationString({
	readable = "Can be found randomly throughout the Vaults.",
	constant = "CAN_BE_FOUND_RANDOMLY_THROUGHOUT_THE_VAULTS_DESCRIPTION",
	export = true,
	text = {
		en = "Can be found randomly throughout the Vaults.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可在宝库各处随机找到。",
		-- TODO: tw = "",
	},
});

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.THE_COILED_ISLE, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK, {
	n(TREASURES, {
		header(HEADERS.Achievement, 63610, {	-- The Honored Dead
			-- Exo Note: Quest Notes are Criteria Names of the Achievement
			o(668589, {	-- Funerary Inscription
				coord = { 49.5, 56.6, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
				questID = 98029,	-- To a daughter.
			}),
			o(668590, {	-- Funerary Inscription
				coord = { 52.2, 45.2, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
				questID = 98030,	-- To a lover.
			}),
			o(668591, {	-- Funerary Inscription
				coord = { 13.0, 64.2, 2638 },	-- Profaned Mausoleum
				questID = 98031,	-- To parents.
			}),
			o(668593, {	-- Funerary Inscription
				coord = { 55.6, 40.6, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
				questID = 98032,	-- To a dream.
			}),
			o(668594, {	-- Funerary Inscription
				coord = { 52.9, 33.9, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
				questID = 98033,	-- To a captain.
			}),
			o(668596, {	-- Funerary Inscription
				coord = { 42.9, 39.9, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
				questID = 98034,	-- To sons.
			}),
			o(668597, {	-- Funerary Inscription
				coord = { 45.8, 61.8, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
				questID = 98035,	-- To failure.
			}),
			o(668598, {	-- Funerary Inscription
				coord = { 47.3, 28.8, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
				questID = 98036,	-- To a father.
			}),
			o(668599, {	-- Funerary Inscription
				coord = { 46.8, 7.6, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
				questID = 98037,	-- To a sister.
			}),
			o(668600, {	-- Funerary Inscription
				coord = { 76.7, 35.1, 2636 },	-- Vault of Restless Bones
				questID = 98038,	-- To comrades.
			}),
			o(668601, {	-- Funerary Inscription
				coord = { 42.5, 33.1, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
				questID = 98039,	-- To a stranger.
			}),
			o(668602, {	-- Funerary Inscription
				coord = { 56.5, 22.9, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
				questID = 98040,	-- To a shield-bearer.
			}),
		}),
		-- Altar of Corrosion unlocks
		o(649651, {	-- Eye of Szarith
			coords = {
				-- #if AFTER 12.1.5
				{ 67.9, 30.0, MAP.MIDNIGHT.VAULTS_UNDERBELLY },
				-- #else
				{ 68.6, 15.7, MAP.MIDNIGHT.VAULTS_UNDERBELLY },
				-- #endif
			},
			cost = { { "i", 280003, 1 } },	-- 1x Excising Knife
			groups = { i(278534) },	-- Eye of Szarith (QS!/QI!)
		}),
		o(671500, {	-- Feather of Tok'jara
			coord = { 48.50, 25.76, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
			cost = { { "i", 280006, 1 } },	-- 1x Spirit Loupe
			groups = { i(278523) },	-- Feather of Tok'jara (QS!/QI!)
		}),
		o(671508, {	-- Jin'tal's Reliquary
			coord = { 36.9, 22.8, 2638 },	-- Profaned Mausoleum
			cost = { { "i", 280005, 1 } },	-- 1x Dispelling Charm
			groups = { i(278517) },	-- Lost Med'jai Amulet (QS!/QI!)
		}),
		o(671498, {	-- Venom-Worn Coffer
			description = WILL_ONLY_SHOW_UP_ONCE_YOU_HAVE_LOOTED_DESCRIPTION,
			coords = {
				{ 41.7, 53.6, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
				{ 52.5, 53.9, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
				{ 47.5, 38.5, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
				{ 53.5, 18.5, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
				{ 42.7, 12.5, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK },
			},
			cost = { { "i", 280004, 1 } },	-- 1x Corroded Key
			groups = { i(278536) },	-- Mummified Lynx's Paw (QS!/QI!)
		}),
		-- Repeatables
		o(649640, {	-- Soulcoiler's Cache
			description = CAN_BE_FOUND_RANDOMLY_THROUGHOUT_THE_VAULTS_DESCRIPTION,
			groups = {
				i(279550),	-- Potion of Venomous Return
			},
		}),
		o(649687, {	-- Soulcoiler's Trove
			description = CAN_BE_FOUND_RANDOMLY_THROUGHOUT_THE_VAULTS_DESCRIPTION,
		}),
		o(653456, {	-- Venom Ward
			i(274437),	-- Venom Ward
		}),
	}),
});
