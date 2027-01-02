---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local CAN_BE_OBTAINED_FROM_CREATURES_WITH_CORROSIVE_AURA_DESCRIPTION = createLocalizationString({
	readable = "Can be obtained from creatures with 'Corrosive' Aura after unlocking 'Slithering Secret...",
	constant = "CAN_BE_OBTAINED_FROM_CREATURES_WITH_CORROSIVE_AURA_DESCRIPTION",
	export = true,
	text = {
		en = "Can be obtained from creatures with 'Corrosive' Aura after unlocking 'Slithering Secrets' trait at |cFFFFD700Altar of Corrosion|r.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在|cFFFFD700腐蚀祭坛|r解锁“蜿蜒秘辛”特质后，可从带有“腐蚀性”光环的生物身上获得。",
		-- TODO: tw = "",
	},
});

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.THE_COILED_ISLE, MAP.MIDNIGHT.VAULTS_OF_ATALUTEK, {
	n(ZONE_DROPS, {
		currency(3448),	-- Corrosive Coin
		i(275048, {	-- Decrepit Key
			description = CAN_BE_OBTAINED_FROM_CREATURES_WITH_CORROSIVE_AURA_DESCRIPTION,
		}),
	}),
});
