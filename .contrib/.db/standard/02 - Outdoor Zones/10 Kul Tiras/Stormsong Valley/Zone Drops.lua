---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local VERY_LOW_DROP_RATE_DESCRIPTION = createLocalizationString({
	readable = "Very low drop rate",
	constant = "VERY_LOW_DROP_RATE_DESCRIPTION",
	export = true,
	text = {
		en = "Very low drop rate",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "掉率非常低",
		-- TODO: tw = "",
	},
});

maproot(KUL_TIRAS, STORMSONG_VALLEY, {
	timeline = { ADDED_8_0_1 },
	groups = {
		n(ZONE_DROPS, {
			i(163699, {	-- Annealed Honey Amulet
				coord = { 69.2, 68.8, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				crs = {
					134147,	-- Beehemoth
					133429,	-- Bubbling Mead
					141901,	-- Bumbling Bee
					134155,	-- Enraged Swarmer
					131663,	-- Flowing Honey
				},
			}),
			i(155838),	-- Briarback Quills
			i(163573, {	-- Goldenmane (MOUNT!)
				crs = {
					132226,	-- Briarback Kraultender
					129750,	-- Briarback Skirmisher
					130039,	-- Brinebrawn Cannoneer
					135585,	-- Drowned Ascendant
					131404,	-- Foreman Scripps
					138170,	-- Irontide Cutthroat
					138167,	-- Irontide Trickshot
					131646,	-- Panicked Tunneler
					130531,	-- Shipwright Turncoat
					141143,	-- Sister Absinthe
					137893,	-- Storm's Wake Footman
					136158,	-- Tidesage Archivist
					138332,	-- Tidesage Morris
					138340,	-- Tidesage Ritualist
				},
			}),
			i(168152, {	-- Miniaturized Power Core
				coord = { 34.2, 32.0, STORMSONG_VALLEY },
				crs = {
					-- All Sabertron colors
					139356,
					139328,
					139359,
					139335,
					139336,
				},
			}),
		}),
		n(ZONE_DROPS, {
			i(159217),	-- Sagehold Circlet
			i(159222),	-- Sagehold Mantle
			i(159199),	-- Sagehold Cloak
			i(159220),	-- Sagehold Vestments
			i(159223),	-- Sagehold Bracers
			i(159218),	-- Sagehold Gloves
			i(159219),	-- Sagehold Legwraps
			i(159204),	-- Briarback Hood
			i(159206),	-- Briarback Shoulderpads
			i(159260),	-- Briarback Greatcloak
			i(159205),	-- Briarback Vest
			i(159200),	-- Briarback Bracers
			i(159207),	-- Briarback Cinch
			i(159202),	-- Briarback Pants
			i(159212),	-- Eventide Coif
			i(159214),	-- Eventide Pauldrons
			i(159264),	-- Eventide Cape
			i(159215),	-- Eventide Breastplate
			i(159202),	-- Briarback Pants
			i(159211),	-- Eventide Boots
			i(159194),	-- Brineworks Helmet
			i(159196),	-- Brineworks Pauldrons
			i(159265),	-- Brineworks Drape
			i(159191),	-- Brineworks Breastplate
			i(159198),	-- Brineworks Vambraces
			i(159192),	-- Brineworks Gauntlets
			i(159193),	-- Brineworks Girdle
			i(158180, {	-- The Glazer
				description = VERY_LOW_DROP_RATE_DESCRIPTION,
				coord = { 67.0, 70.0, MAP.BFA.STORMSONG_VALLEY },
				crs = {
					131663,	-- Flowing Honey
					133429,	-- Bubbling Mead
					132341,	-- Hive Mother
				},
			}),
		}),
	},
});
