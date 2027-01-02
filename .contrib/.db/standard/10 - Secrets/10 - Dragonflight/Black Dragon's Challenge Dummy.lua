-------------------------------------------
--     S E C R E T S     M O D U L E     --
-------------------------------------------

-- Descriptions used by this file.
local DEBUG_MODE_MUST_BE_ENABLED_TO_SEE_ALL_DESCRIPTION = createLocalizationString({
	readable = "***Debug Mode must be enabled to see all the steps.*** Follow the steps as ordered in t...",
	constant = "DEBUG_MODE_MUST_BE_ENABLED_TO_SEE_ALL_DESCRIPTION",
	export = true,
	text = {
		en = "***Debug Mode must be enabled to see all the steps.***\n\nFollow the steps as ordered in the descriptions.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "***必须开启调试模式才能看到所有步骤。***\n\n请按照描述中列出的顺序依次完成步骤。",
		-- TODO: tw = "",
	},
});
local STEP_GET_A_SOUR_APPLE_DESCRIPTION = createLocalizationString({
	readable = "Step 1: Get a Sour Apple.",
	constant = "STEP_GET_A_SOUR_APPLE_DESCRIPTION",
	export = true,
	text = {
		en = "Step 1: Get a Sour Apple.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "第 1 步：获得一个酸苹果。",
		-- TODO: tw = "",
	},
});
local STEP_USE_THE_SOUR_APPLE_ON_THE_BLACKTALON_DESCRIPTION = createLocalizationString({
	readable = "Step 2: Use the Sour Apple on the Blacktalon Shadowclaw and then, mount up on it.",
	constant = "STEP_USE_THE_SOUR_APPLE_ON_THE_BLACKTALON_DESCRIPTION",
	export = true,
	text = {
		en = "Step 2: Use the Sour Apple on the Blacktalon Shadowclaw and then, mount up on it.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "第 2 步：对黑爪影掌者使用酸苹果，然后骑上它。",
		-- TODO: tw = "",
	},
});
local STEP_LOOT_THE_LOST_CACHE_KEY_DESCRIPTION = createLocalizationString({
	readable = "Step 3: Loot the 'Lost Cache Key'.",
	constant = "STEP_LOOT_THE_LOST_CACHE_KEY_DESCRIPTION",
	export = true,
	text = {
		en = "Step 3: Loot the 'Lost Cache Key'.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "第 3 步：拾取“失落的宝箱钥匙”。",
		-- TODO: tw = "",
	},
});
local STEP_VENTURE_INTO_THE_CAVE_TO_LOCATE_THE_DESCRIPTION = createLocalizationString({
	readable = "Step 4: Venture into the cave to locate the 'Lost Obsidian Cache'.",
	constant = "STEP_VENTURE_INTO_THE_CAVE_TO_LOCATE_THE_DESCRIPTION",
	export = true,
	text = {
		en = "Step 4: Venture into the cave to locate the 'Lost Obsidian Cache'.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "第 4 步：深入洞穴，找到“失落的黑曜石宝箱”。",
		-- TODO: tw = "",
	},
});

root(ROOTS.Secrets, expansion(EXPANSION.DF, {
	header(HEADERS.Item, 201933, {	-- Black Dragon's Challenge Dummy
		description = DEBUG_MODE_MUST_BE_ENABLED_TO_SEE_ALL_DESCRIPTION,
		modelScale = 1.6,
		displayID = 110513,
		timeline = { ADDED_10_0_2_LAUNCH },
		groups = {
			o(377485, {	-- Sour Apple
				description = STEP_GET_A_SOUR_APPLE_DESCRIPTION,
				modelScale = .1,
				coord = { 43.7, 71.7, THE_WAKING_SHORES },
				groups = { i(194122) },	-- Sour Apple
			}),
			n(191851, {	-- Blacktalon Shadowclaw
				description = STEP_USE_THE_SOUR_APPLE_ON_THE_BLACKTALON_DESCRIPTION,
				modelScale = .8,
				coord = { 43.2, 67.3, THE_WAKING_SHORES },
				cost = { { "i", 194122, 1 } },	-- 1x Sour Apple
			}),
			o(379168, {	-- Lost Cache Key
				description = STEP_LOOT_THE_LOST_CACHE_KEY_DESCRIPTION,
				modelScale = .2,
				coord = { 43.7, 69.6, THE_WAKING_SHORES },
				groups = { i(198085) },	-- Lost Obsidian Cache Key
			}),
			o(378857, {	-- Lost Obsidian Cache
				description = STEP_VENTURE_INTO_THE_CAVE_TO_LOCATE_THE_DESCRIPTION,
				modelScale = 1.6,
				coord = { 44.6, 70.1, THE_WAKING_SHORES },
				questID = 70018,
				cost = { { "i", 198085, 1 } },	-- 1x Lost Obsidian Cache Key
				groups = { i(201933) },	-- Black Dragon's Challenge Dummy (TOY!)
			}),
		},
	}),
}));
