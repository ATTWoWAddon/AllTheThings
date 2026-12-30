-------------------------------------------
--     S E C R E T S     M O D U L E     --
-------------------------------------------

-- Descriptions used by this file.
local YOU_CAN_USE_ONE_CARTEL_DEAL_PER_WEEK_DESCRIPTION = createLocalizationString({
	readable = "You can use one Cartel Deal per week on your account, across three weeks, equip the gra...",
	constant = "YOU_CAN_USE_ONE_CARTEL_DEAL_PER_WEEK_DESCRIPTION",
	export = true,
	text = {
		en = "You can use one Cartel Deal per week on your account, across three weeks, equip the granted title then collect each dead drop within Manaforge Omega (Any difficulty) then return to the quartermaster for a new quest awarding your mount.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "你的账号每周可以使用一次财团交易，共需三周：先装备所授予的头衔，然后收集法力熔炉：欧米伽（任意难度）中的每一处秘密投放物，最后返回军需官处接取一个奖励该坐骑的新任务。",
		-- TODO: tw = "",
	},
});
local TO_THE_RIGHT_OF_THE_FIRST_MINIBOSS_AFTER_DESCRIPTION = createLocalizationString({
	readable = "To the right of the first miniboss after Plexus.",
	constant = "TO_THE_RIGHT_OF_THE_FIRST_MINIBOSS_AFTER_DESCRIPTION",
	export = true,
	text = {
		en = "To the right of the first miniboss after Plexus.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在普莱克苏斯之后的第一个小首领右侧。",
		-- TODO: tw = "",
	},
});
local ON_A_ROCK_PAST_FRACTILLUS_NEAR_THE_EDGE_DESCRIPTION = createLocalizationString({
	readable = "On a rock past Fractillus near the edge of the map.",
	constant = "ON_A_ROCK_PAST_FRACTILLUS_NEAR_THE_EDGE_DESCRIPTION",
	export = true,
	text = {
		en = "On a rock past Fractillus near the edge of the map.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在地图边缘附近，过了弗拉克提勒斯之后的一块岩石上。",
		-- TODO: tw = "",
	},
});
local ON_TOP_OF_A_PIPE_IN_MANA_VENT_DESCRIPTION = createLocalizationString({
	readable = "On top of a pipe in Mana-Vent Aphis before Forgeweaver Araz. This cannot be looted in a...",
	constant = "ON_TOP_OF_A_PIPE_IN_MANA_VENT_DESCRIPTION",
	export = true,
	text = {
		en = "On top of a pipe in Mana-Vent Aphis before Forgeweaver Araz.\n\nThis cannot be looted in a cleared instance!",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在铸炉编织者阿拉兹之前的法力喷口阿菲斯，一根管道的上方。\n\n该物品无法在已通关的副本中拾取！",
		-- TODO: tw = "",
	},
});

root(ROOTS.Secrets, header(HEADERS.Item, 186639, {	-- Xy Trustee's Gearglider
	description = YOU_CAN_USE_ONE_CARTEL_DEAL_PER_WEEK_DESCRIPTION,
	minReputation = { FACTION_MANAFORGE_VANDALS, 8 },
	timeline = { ADDED_11_2_0 },
	maps = {
		2460,	-- The Forge Core
		2461,	-- The Unbound Vault
		2462,	-- Cultivation Chambers
		2463,	-- Technomancers' Terrace
		2464,	-- Central Operations
		2465,	-- Wastes of Karesh
		2466,	-- The Shadow Docks
		2467,	-- Seat of the Devourer
		2468,	-- Remnants of Conquest
		2469,	-- Remnants of Entropy
		2470,	-- Devourer's Heart
		2471,	-- The Dark Heart
	},
	groups = {
		o(555609, {	-- Cartel Ba Dead Drop
			description = TO_THE_RIGHT_OF_THE_FIRST_MINIBOSS_AFTER_DESCRIPTION,
			maps = 2460,	-- The Forge Core
			cost = { { "i", 249702, 1 } },	-- Deal: Cartel Ba
			minReputation = { FACTION_MANAFORGE_VANDALS, 8 },
			questID = 92080,
			groups = { i(249711) },	-- Cartel Ba Cypher
		}),
		o(555611, {	-- Cartel Om Dead Drop
			description = ON_A_ROCK_PAST_FRACTILLUS_NEAR_THE_EDGE_DESCRIPTION,
			maps = 2465,	-- Wastes of Karesh
			cost = { { "i", 249704, 1 } },	-- Deal: Cartel Om
			minReputation = { FACTION_MANAFORGE_VANDALS, 8 },
			questID = 92081,
			groups = { i(249712) },	-- Cartel Om Cypher
		}),
		o(555610, {	-- Cartel Zo Dead Drop
			description = ON_TOP_OF_A_PIPE_IN_MANA_VENT_DESCRIPTION,
			maps = 2463,	-- Technomancers' Terrace
			cost = { { "i", 249700, 1 } },	-- Deal: Cartel Zo
			minReputation = { FACTION_MANAFORGE_VANDALS, 8 },
			questID = 92079,
			groups = { i(249710) },	-- Cartel Zo Cypher
		}),
		q(92082, {	-- Someone Like Me
			sourceQuests = {
				92080,	-- Cartel Ba Cypher
				92081,	-- Cartel Om Cypher
				92079,	-- Cartel Zo Cypher
			},
			qg = 245344,	-- Zo'turu <Renown Quartermaster>
			coords = { 42.0, 22.1, KARESH },
			groups = {
				i(249713),	-- Cartel Transmorpher (TOY!)
				i(186639),	-- Xy Trustee's Gearglider (MOUNT!)
			},
		}),
	},
}));
