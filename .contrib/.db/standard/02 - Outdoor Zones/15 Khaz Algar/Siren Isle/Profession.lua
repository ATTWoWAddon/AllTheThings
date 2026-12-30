---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local CAN_BE_FISHED_WITH_ANY_SKILL_AND_ALSO_DESCRIPTION = createLocalizationString({
	readable = "Can be fished with any skill and also drops from the rare Zek'ul. Recommened to fish wh...",
	constant = "CAN_BE_FISHED_WITH_ANY_SKILL_AND_ALSO_DESCRIPTION",
	export = true,
	text = {
		en = "Can be fished with any skill and also drops from the rare Zek'ul.\n\nRecommened to fish while waiting for Zek'ul respawn.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "任意钓鱼技能等级均可钓到，稀有生物泽库尔也会掉落。\n\n建议在等待泽库尔刷新时钓鱼。",
		-- TODO: tw = "",
	},
});

maproot(KHAZ_ALGAR, SIREN_ISLE, {
	n(PROFESSIONS, {
		prof(FISHING, {
			i(232569, {	-- Cyclonic Runekey
				description = CAN_BE_FISHED_WITH_ANY_SKILL_AND_ALSO_DESCRIPTION,
			}),
		}),
	}),
});
