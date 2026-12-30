---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local MARINERS_ROW_TIRAGARDE_SOUND_DESCRIPTION = createLocalizationString({
	readable = "Mariner's Row, Tiragarde Sound",
	constant = "MARINERS_ROW_TIRAGARDE_SOUND_DESCRIPTION",
	export = true,
	text = {
		en = "Mariner's Row, Tiragarde Sound",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "提拉加德海峡，水手街",
		-- TODO: tw = "",
	},
});
local PROUDMOORE_KEEP_TIRAGARDE_SOUND_DESCRIPTION = createLocalizationString({
	readable = "Proudmoore Keep, Tiragarde Sound",
	constant = "PROUDMOORE_KEEP_TIRAGARDE_SOUND_DESCRIPTION",
	export = true,
	text = {
		en = "Proudmoore Keep, Tiragarde Sound",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "提拉加德海峡，普罗德摩尔要塞",
		-- TODO: tw = "",
	},
});
local TRADEWINDS_MARKET_TIRAGARDE_SOUND_FERRY_DESCRIPTION = createLocalizationString({
	readable = "Tradewinds Market, Tiragarde Sound (Ferry)",
	constant = "TRADEWINDS_MARKET_TIRAGARDE_SOUND_FERRY_DESCRIPTION",
	export = true,
	text = {
		en = "Tradewinds Market, Tiragarde Sound (Ferry)",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "提拉加德海峡，贸易风市场（渡船）",
		-- TODO: tw = "",
	},
});
local TRADEWINDS_MARKET_TIRAGARDE_SOUND_DESCRIPTION = createLocalizationString({
	readable = "Tradewinds Market, Tiragarde Sound",
	constant = "TRADEWINDS_MARKET_TIRAGARDE_SOUND_DESCRIPTION",
	export = true,
	text = {
		en = "Tradewinds Market, Tiragarde Sound",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "提拉加德海峡，贸易风市场",
		-- TODO: tw = "",
	},
});

maproot(KUL_TIRAS, BORALUS, {
	timeline = { ADDED_8_0_1 },
	groups = {
		n(FLIGHT_PATHS, {
			fp(2278, {	-- Mariner's Row, Tiragarde Sound [Alliance]
				description = MARINERS_ROW_TIRAGARDE_SOUND_DESCRIPTION,
				coord = { 76.6, 72.6, BORALUS },
				races = ALLIANCE_ONLY,
			}),
			fp(2277, {	-- Proudmoore Keep, Tiragarde Sound [Alliance]
				description = PROUDMOORE_KEEP_TIRAGARDE_SOUND_DESCRIPTION,
				coord = { 47.7, 65.4, BORALUS },
				races = ALLIANCE_ONLY,
			}),
			fp(2105, {	-- Tradewinds Market, Tiragarde Sound (Ferry) [Alliance]
				description = TRADEWINDS_MARKET_TIRAGARDE_SOUND_FERRY_DESCRIPTION,
				coord = { 74.2, 24.6, BORALUS },
				races = ALLIANCE_ONLY,
			}),
			fp(2083, {	-- Tradewinds Market, Tiragarde Sound [Alliance]
				description = TRADEWINDS_MARKET_TIRAGARDE_SOUND_DESCRIPTION,
				coord = { 66.9, 15.0, BORALUS },
				races = ALLIANCE_ONLY,
			}),
		}),
	},
});
