---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local REQUIRES_HAVING_OBTAINED_THE_TRASHMASTER_TITLE_FROM_THE_DESCRIPTION = createLocalizationString({
	readable = "Requires having obtained the Trashmaster title from the equipable cloak or from having...",
	constant = "REQUIRES_HAVING_OBTAINED_THE_TRASHMASTER_TITLE_FROM_THE_DESCRIPTION",
	export = true,
	text = {
		en = "Requires having obtained the Trashmaster title from the equipable cloak or from having it unlocked permanently from q:56250/q:56249 I am the Trashmaster. You don't need to actually use the title. Talk to Gazix Fusegrease in the main camp.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要通过可装备的披风获得“垃圾大师”头衔，或通过 q:56250/q:56249“我是垃圾大师”永久解锁该头衔。无需实际使用该头衔。与主营地的加兹克斯·熔脂交谈。",
		-- TODO: tw = "",
	},
});

maproot(KHAZ_ALGAR, SIREN_ISLE, {
	n(ZONE_REWARDS, {
		currency(3090),	-- Flame-Blessed Iron
		i(233495, {	-- Inky Snapdragon Treat (CI!)
			description = REQUIRES_HAVING_OBTAINED_THE_TRASHMASTER_TITLE_FROM_THE_DESCRIPTION,
			providers = {
				{ "n", 229928 },	-- Gazix Fusegrease <Gazlowe's Greasemonkeys>
				{ "i", 168970 },	-- Trashmaster's Mantle
			},
		}),
	}),
});
