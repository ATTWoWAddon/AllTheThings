--------------------------------------------
--     H O L I D A Y S  M O D U L E       --
--------------------------------------------

-- Descriptions used by this file.
local THIS_NPC_WANDERS_AROUND_IN_OGRIMMAR_AND_SHOOTS_DESCRIPTION = createLocalizationString({
	readable = "This NPC wanders around in Ogrimmar and shoots T-Shirts on the ground where you can pic...",
	constant = "THIS_NPC_WANDERS_AROUND_IN_OGRIMMAR_AND_SHOOTS_DESCRIPTION",
	export = true,
	text = {
		en = "This NPC wanders around in Ogrimmar and shoots T-Shirts on the ground where you can pick them up.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这名非玩家角色会在奥格瑞玛四处游荡，并将T恤射到地上供你拾取。",
		-- TODO: tw = "",
	},
});
local THIS_NPC_WANDERS_AROUND_IN_STORMWIND_AND_SHOOTS_DESCRIPTION = createLocalizationString({
	readable = "This NPC wanders around in Stormwind and shoots T-Shirts on the ground where you can pi...",
	constant = "THIS_NPC_WANDERS_AROUND_IN_STORMWIND_AND_SHOOTS_DESCRIPTION",
	export = true,
	text = {
		en = "This NPC wanders around in Stormwind and shoots T-Shirts on the ground where you can pick them up.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这名非玩家角色会在暴风城四处游荡，并将T恤射到地上供你拾取。",
		-- TODO: tw = "",
	},
});

local FREE_T_SHIRT_DAY_HEADER = createHeader({
	readable = "Free T-Shirt Day",
	constant = "FREE_T_SHIRT_DAY_HEADER",
	icon = [[~_.asset("Holiday_Tshirt")]],
	eventID = EVENTS.FREE_T_SHIRT_DAY,
	text = {
		en = "Free T-Shirt Day",
		-- TODO: de = "",
		es = "Día de las Camisetas Gratis",
		mx = "Día de camisetas gratis",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		ru = "День бесплатных футболок",
		cn = "免费T恤日",
		tw = "免費T恤日",
	},
});

root(ROOTS.Holidays, applyevent(EVENTS.FREE_T_SHIRT_DAY, n(FREE_T_SHIRT_DAY_HEADER, {
	timeline = { ADDED_8_1_5 },
	groups = {
		n(SPECIAL, {
			n(145826, {	-- Orgrimmar Entertainer
				description = THIS_NPC_WANDERS_AROUND_IN_OGRIMMAR_AND_SHOOTS_DESCRIPTION,
				races = HORDE_ONLY,
				coords = {
					{ 69.1, 33.9, ORGRIMMAR },
					{ 57.3, 52.6, ORGRIMMAR },
				},
			}),
			n(150942, {	-- Stormwind Entertainer
				description = THIS_NPC_WANDERS_AROUND_IN_STORMWIND_AND_SHOOTS_DESCRIPTION,
				races = ALLIANCE_ONLY,
				coords = {
					{ 62.6, 30.7, STORMWIND_CITY },
					{ 63.1, 41.4, STORMWIND_CITY },
				},
			}),
			o(310737, {	-- Free T-Shirt
				providers = {
					{ "n", 145826 },	-- Orgrimmar Entertainer
					{ "n", 150942 },	-- Stormwind Entertainer
				},
				groups = {
					i(167183),	-- Amber Filigreed Doublet
					i(167187),	-- Amber Filigreed Shirt
					i(167197),	-- Antiseptic-Soaked Dressing
					i(167190),	-- Blue Martial Shirt
					i(167081),	-- Bold Yellow Shirt
					i(167182),	-- Cerulean Filigreed Doublet
					i(167186),	-- Cerulean Filigreed Shirt
					i(167178),	-- Common Brown Shirt
					i(167177),	-- Common Gray Shirt
					i(167179),	-- Common White Shirt
					i(167180),	-- Ebon Filigreed Doublet
					i(167185),	-- Ebon Filigreed Shirt
					i(167192),	-- Embroidered Shirt
					i(165657, {	-- Free T-Shirt
						title(399, {	-- the T-Shirt Enthusiast
							collectible = false,
						}),
					}),
					i(167181),	-- Golden Filigreed Doublet
					i(167189),	-- Golden Filigreed Shirt
					i(167191),	-- Green Martial Shirt
					i(167194),	-- Purple Martial Shirt
					i(167195),	-- Red Martial Shirt
					i(167184),	-- Scarlet Filigreed Doublet
					i(167188),	-- Scarlet Filigreed Shirt
					i(167082),	-- Stylish Black Shirt
					i(167196),	-- Wound Dressing
					i(167193),	-- Yellow Martial Shirt
				},
			}),
		}),
		n(VENDORS, {
			n(150948, {	-- Gild Crewneck
				coord = { 60.3, 52.5, STORMHEIM },
				groups = {
					i(167226),	-- Gild's Crewneck
				},
			}),
			n(146961, {	-- Jade Lovelyshirts
				coord = { 61.9, 58.8, VALLEY_OF_THE_FOUR_WINDS },
				groups = {
					i(167207),	-- Jade's Lovely Shirt
				},
			}),
			n(150904, {	-- Melvin Shirtson
				coord = { 74.3, 53.0, EASTERN_PLAGUELANDS },
				groups = {
					i(167220),	-- Threads of Tirion
				},
			}),
			n(150945, {	-- Selis Silksong
				coord = { 67.7, 27.7, SHATTRATH_CITY },
				groups = {
					i(167222),	-- Selis' Silk Shirt
				},
			}),
			n(150905, {	-- Shirtsi Clothpatch
				coord = { 59.6, 50.3, WINTERSPRING },
				groups = {
					i(167229),	-- Shirtsi's Cloth Shirt
				},
			}),
			n(150946, {	-- Shuurt the Clothripper
				coord = { 49.8, 51.5, GRIZZLY_HILLS },
				groups = {
					i(167212),	-- Shuurt's Precious
				},
			}),
			n(150950, {	-- Tia Shortsleeve
				coord = { 84.4, 30.9, TALADOR },
				groups = {
					i(167215),	-- Tia Shortsleeve's Short Sleeve Shirt
				},
			}),
		}),
	},
})));
