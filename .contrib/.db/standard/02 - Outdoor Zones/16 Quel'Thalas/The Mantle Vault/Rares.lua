---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.THE_MANTLE_VAULT, {
	n(RARES, sharedData({ isDaily = true }, {
		--[[n(COMMON_BOSS_DROPS, {
			isDaily = IGNORED_VALUE,
			crs = {
			},
			groups = {
			},
		}),--]]
		n(262567, {	-- Lenticle, the Manifest Abyss
			coord = { 81.1, 50.1, MAP.MIDNIGHT.THE_MANTLE_VAULT },
			questID = 98207,
			groups = {
				i(288648),	-- Lenticle's Right Hand
				hqt_bonusRenown(99716, FACTION_THE_RADIANT_CORE),	-- Bonus Rep: Lenticle
			},
		}),
		n(262575, {	-- Riftwatcher Chorlius
			coord = { 66.9, 30.5, MAP.MIDNIGHT.THE_MANTLE_VAULT },
			questID = 99297,
			groups = {
				i(288643),	-- Riftwatcher's Mail Spaulders
				hqt_bonusRenown(99763, FACTION_THE_RADIANT_CORE),	-- Bonus Rep: Riftwatcher Chorlius
			},
		}),
	})),
});
