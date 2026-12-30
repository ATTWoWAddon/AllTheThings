---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local DROPS_FROM_S_C_R_A_P_TREASURES_DESCRIPTION = createLocalizationString({
	readable = "Drops from S.C.R.A.P. treasures, and as a zone drop.",
	constant = "DROPS_FROM_S_C_R_A_P_TREASURES_DESCRIPTION",
	export = true,
	text = {
		en = "Drops from S.C.R.A.P. treasures, and as a zone drop.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "由 S.C.R.A.P. 宝藏掉落，也可作为区域掉落获得。",
		-- TODO: tw = "",
	},
});
local DROPS_VERY_OFTEN_IN_SIDESTREET_SLUICE_COMMONLY_FROM_DESCRIPTION = createLocalizationString({
	readable = "Drops very often in Sidestreet Sluice, commonly from enemies in Undermine. Will NOT dro...",
	constant = "DROPS_VERY_OFTEN_IN_SIDESTREET_SLUICE_COMMONLY_FROM_DESCRIPTION",
	export = true,
	text = {
		en = "Drops very often in Sidestreet Sluice, commonly from enemies in Undermine.\n\nWill |cffff0000NOT|r drop if you have an active C.H.E.T.T. List in your bags.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在闸板陋巷中掉落非常频繁，安德麦的敌人也常会掉落。\n\n如果你的背包里有生效中的 C.H.E.T.T. 清单，将|cffff0000不会|r掉落。",
		-- TODO: tw = "",
	},
});

maproot(KHAZ_ALGAR, UNDERMINE, {
	n(ZONE_DROPS, {
		currency(3226, {	-- Market Research
			description = DROPS_FROM_S_C_R_A_P_TREASURES_DESCRIPTION,
			sourceQuest = 86961,	-- Diversified Investments
		}),
		i(236668, {	-- C.H.E.T.T. Card
			description = DROPS_VERY_OFTEN_IN_SIDESTREET_SLUICE_COMMONLY_FROM_DESCRIPTION,
			crs = {
				234905,	-- Aggressively Lost Hobgoblin <Underpin's Fan>
				231925,	-- Drill Sergeant
				234900,	-- Underpin's Adoring Fan
				234904,	-- Underpin's Bodyguard's Intern
				234902,	-- Underpin's Explosive Ally
				234901,	-- Underpin's Well-Connected Friend
			},
			minReputation = { FACTION_CARTELS_OF_UNDERMINE, 13 },
		}),
		i(232984, {	-- Handcrank (MM!)
			-- Included in ReagentDB
			-- cost = {
			-- 	{ "i", 234415, 1 },	-- Handcrank Casing
			-- 	{ "i", 234386, 1 },	-- Handcrank Fuel Injector
			-- 	{ "i", 234381, 1 },	-- Handcrank Fuel Tank
			-- 	{ "i", 234417, 1 },	-- Handcrank Gears
			-- 	{ "i", 234420, 1 },	-- Handcrank Mounting System
			-- },
		}),
		i(232983, {	-- Steamboil (MM!)
			-- Included in ReagentDB
			-- cost = {
			-- 	{ "i", 234416, 1 },	-- Steamboil Casing
			-- 	{ "i", 234387, 1 },	-- Steamboil Fuel Injector
			-- 	{ "i", 234380, 1 },	-- Steamboil Fuel Tank
			-- 	{ "i", 234418, 1 },	-- Steamboil Gears
			-- 	{ "i", 234419, 1 },	-- Steamboil Mounting System
			-- },
		}),
	}),
});
