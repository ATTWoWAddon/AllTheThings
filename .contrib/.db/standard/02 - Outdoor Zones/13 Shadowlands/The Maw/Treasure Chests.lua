---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local START_CLIMBING_UP_AT_DESCRIPTION = createLocalizationString({
	readable = "Start climbing up at 18.6, 39.0.",
	constant = "START_CLIMBING_UP_AT_DESCRIPTION",
	export = true,
	text = {
		en = "Start climbing up at |cFFFFFFFF18.6, 39.0|r.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "从|cFFFFFFFF18.6, 39.0|r处开始向上攀爬。",
		-- TODO: tw = "",
	},
});
local THIS_CHEST_DOES_NOT_GLOW_OR_SPARKLE_AFTER_DESCRIPTION = createLocalizationString({
	readable = "This chest does not glow or sparkle. After the first loot of these chests, which will d...",
	constant = "THIS_CHEST_DOES_NOT_GLOW_OR_SPARKLE_AFTER_DESCRIPTION",
	export = true,
	text = {
		en = "This chest does not glow or sparkle. After the first loot of these chests, which will drop the key, they are repeatable and appear to just drop Stygia.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这个宝箱不会发光或闪烁。首次拾取这些宝箱时会掉落钥匙，此后它们可以重复拾取，但看起来只会掉落冥殇。",
		-- TODO: tw = "",
	},
});
local IN_A_SMALL_CAVE_DESCRIPTION = createLocalizationString({
	readable = "In a small cave.",
	constant = "IN_A_SMALL_CAVE_DESCRIPTION",
	export = true,
	text = {
		en = "In a small cave.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在一个小洞穴里。",
		-- TODO: tw = "",
	},
});
local A_TINY_PAPER_SCRAP_ON_SOME_ROCKS_DESCRIPTION = createLocalizationString({
	readable = "A tiny Paper Scrap on some rocks.",
	constant = "A_TINY_PAPER_SCRAP_ON_SOME_ROCKS_DESCRIPTION",
	export = true,
	text = {
		en = "A tiny |cFFFFFFFFPaper Scrap|r on some rocks.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "岩石上的一小片|cFFFFFFFF碎纸片|r。",
		-- TODO: tw = "",
	},
});
local ENTRANCE_AT_KEY_RING_IS_HANGING_ON_THE_DESCRIPTION = createLocalizationString({
	readable = "Entrance at 66.9, 55.9. Key Ring is hanging on the right side wall.",
	constant = "ENTRANCE_AT_KEY_RING_IS_HANGING_ON_THE_DESCRIPTION",
	export = true,
	text = {
		en = "Entrance at 66.9, 55.9.\n\nKey Ring is hanging on the right side wall.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "入口位于66.9, 55.9。\n\n钥匙环挂在右侧的墙壁上。",
		-- TODO: tw = "",
	},
});
local ONCE_YOU_ARE_INSIDE_THE_CAVE_YOU_CAN_DESCRIPTION = createLocalizationString({
	readable = "Once you are inside the cave, you can find the box of Torture Implements at the back, a...",
	constant = "ONCE_YOU_ARE_INSIDE_THE_CAVE_YOU_CAN_DESCRIPTION",
	export = true,
	text = {
		en = "Once you are inside the cave, you can find the box of |cFFFFFFFFTorture Implements|r at the back, around |cFFFFFFFF72.8, 16.9|r.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "进入洞穴后，你可以在深处大约|cFFFFFFFF72.8, 16.9|r处找到装有|cFFFFFFFF拷问器具|r的箱子。",
		-- TODO: tw = "",
	},
});
local AT_THE_BACK_OF_THE_CAVE_BEHIND_A_DESCRIPTION = createLocalizationString({
	readable = "At the back of the cave, behind a rock on the left side.",
	constant = "AT_THE_BACK_OF_THE_CAVE_BEHIND_A_DESCRIPTION",
	export = true,
	text = {
		en = "At the back of the cave, behind a rock on the left side.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在洞穴深处，左侧一块岩石后面。",
		-- TODO: tw = "",
	},
});

maproot(SHADOWLANDS, THE_MAW, {
	timeline = { ADDED_9_0_2_LAUNCH },
	groups = {
		n(TREASURES, {	-- Treasure Chest
			o(369132, {	-- Domination Sealed Chest
				coord = { 66.0, 57.4, THE_MAW },
				questID = 64207,
				timeline = { ADDED_9_1_0 },
				cost = { { "i", 186727, 4 } },	-- 4x Seal Breaker Key
				lockCriteria = { 1, "spellID", 354354 },	-- Learning Hand of Nilganihmaht prevents being able to do the quests again
				groups = {
					o(369133, {	-- Domination Seal #1
						questID = 64204,
						lockCriteria = { 1, "spellID", 354354 },	-- Learning Hand of Nilganihmaht prevents being able to do the quests again
					}),
					o(369135, {	-- Domination Seal #2
						questID = 64205,
						lockCriteria = { 1, "spellID", 354354 },	-- Learning Hand of Nilganihmaht prevents being able to do the quests again
					}),
					o(369134, {	-- Domination Sealed Cage
						questID = 64208,
						lockCriteria = { 1, "spellID", 354354 },	-- Learning Hand of Nilganihmaht prevents being able to do the quests again
					}),
					o(369138, {	-- Domination Chest Seal
						questID = 64206,
						lockCriteria = { 1, "spellID", 354354 },	-- Learning Hand of Nilganihmaht prevents being able to do the quests again
					}),
					i(186607),	-- Nilganihmaht's Silver Ring
				},
			}),
			o(369129, {	-- Nilganihmaht's Gold Band
				description = START_CLIMBING_UP_AT_DESCRIPTION,
				coord = { 19.2, 32.3, THE_MAW },
				timeline = { ADDED_9_1_0 },
				groups = {
					i(186608),	-- Nilganihmaht's Gold Band
				},
			}),
			o(369602, {	-- Hands of Defiance
				coord = { 25.5, 36.8, THE_MAW },
				timeline = { ADDED_9_1_0 },
				groups = {
					i(187255),	-- Hands of Defiance: A Chronicle of Woe
				},
			}),
			o(369145, {	-- Helgarde Supply Cache
				description = THIS_CHEST_DOES_NOT_GLOW_OR_SPARKLE_AFTER_DESCRIPTION,
				coords = {
					{ 62.2, 51.6, THE_MAW },
					{ 65.7, 61.2, THE_MAW },
					{ 67.3, 49.0, THE_MAW },
					{ 67.7, 53.1, THE_MAW },
					{ 68.2, 48.1, THE_MAW },
					{ 68.7, 42.6, THE_MAW },
				},
				questID = 62682,
				timeline = { ADDED_9_1_0 },
				groups = {
					i(186727),	-- Seal Breaker Key
				},
			}),
			o(369216, {	-- Helsworn Chest
				coord = { 69.2, 45.2, THE_MAW },
				questID = 64256,
				isDaily = true,
				groups = {
					-- Epics
					i(187017),	-- Brutalizer's Mantle
					i(187240),	-- Field Warden's Watchful Eye
					i(187026),	-- Field Warden's Torture Kit
					i(187019),	-- Infiltrator's Shoulderguards
					i(187024),	-- Necromancer's Mantle
					i(187014),	-- Shackler's Spiked Shoulders
					-- Consumable (pale blue/special)
					i(187351, {	-- Stygic Cluster
						currency(1767),	-- Stygia
					}),
					-- Blues
					i(185902),	-- Iron Maiden's Toolkit
				},
			}),
			o(369224, {	-- Jeweled Heart of Ezekiel
				description = IN_A_SMALL_CAVE_DESCRIPTION,
				coord = { 66.5, 62.2, THE_MAW },
				questID = 64261,
				timeline = { ADDED_9_1_0 },
				groups = {
					i(187352),	-- Jeweled Heart of Ezekiel
				},
			}),
			n(173841, {	-- Paper Scrap
				description = A_TINY_PAPER_SCRAP_ON_SOME_ROCKS_DESCRIPTION,
				coord = { 19.3, 33.5, THE_MAW },
				groups = {
					i(183063),	-- Words of the Warden
				},
			}),
			o(364560, {	-- Stygian Cache
				coords = {
					{ 15.7, 50.5, THE_MAW },
					{ 19.4, 33.0, THE_MAW },
					{ 19.7, 44.6, THE_MAW },
					{ 19.8, 55.0, THE_MAW },
					{ 24.2, 16.4, THE_MAW },
					{ 25.5, 36.6, THE_MAW },
					{ 26.7, 29.2, THE_MAW },
					{ 27.6, 45.7, THE_MAW },
					{ 27.6, 71.9, THE_MAW },
					{ 28.4, 25.4, THE_MAW },
					{ 29.6, 12.8, THE_MAW },
					{ 34.2, 61.9, THE_MAW },
					{ 35.2, 16.3, THE_MAW },
					{ 35.9, 23.6, THE_MAW },
					{ 39.7, 25.1, THE_MAW },
					{ 40.3, 61.4, THE_MAW },
					{ 44.3, 18.7, THE_MAW },
					{ 44.8, 48.5, THE_MAW },
					{ 45.2, 47.4, THE_MAW },
					{ 47.4, 76.2, THE_MAW },
					{ 50.8, 84.0, THE_MAW },
					{ 56.2, 63.2, THE_MAW },
					{ 61.4, 50.7, THE_MAW },
					{ 40.1, 80.6, 1820 },	-- Pit of Anguish
				},
			}),
			n(173811, {	-- Subject 638
				coord = { 35.8, 45.5, THE_MAW },
				groups = {
					i(183069),	-- Tormentor's Notes
				},
			}),
			o(369144, {	-- The Harrower's Key Ring
				description = ENTRANCE_AT_KEY_RING_IS_HANGING_ON_THE_DESCRIPTION,
				coords = {
					{ 65.6, 60.0, THE_MAW },	-- Key Ring
					{ 66.9, 55.9, THE_MAW },	-- Entrance
				},
				questID = 62680,
				timeline = { ADDED_9_1_0 },
				groups = {
					i(186727),	-- Seal Breaker Key
				},
			}),
			n(173837, {	-- Torture Implements
				description = ONCE_YOU_ARE_INSIDE_THE_CAVE_YOU_CAN_DESCRIPTION,
				coord = { 27.7, 20.2, THE_MAW },
				groups = {
					i(183060),	-- Box of Torments
				},
			}),
			o(368666, {	-- Lil'Abom's Head
				coords = {
					{ 27.4, 56.6, THE_MAW },
					{ 30.3, 63.3, THE_MAW },
					{ 32.1, 56.0, THE_MAW },
				},
				questID = 64010,
				timeline = { ADDED_9_1_0 },
				isDaily = true,
				groups = {
					i(186183),	-- Lil' Abom Head
				},
			}),
			o(368663, {	-- Lil'Abom's Right Hand
				description = AT_THE_BACK_OF_THE_CAVE_BEHIND_A_DESCRIPTION,
				coord = { 38.5, 58.5, THE_MAW },
				questID = 64008,
				timeline = { ADDED_9_1_0 },
				isDaily = true,
				groups = {
					i(186186),	-- Lil' Abom Right Hand
				},
			}),
			o(368665, {	-- Lil'Abom's Spare Arm
				coords = {
					{ 33.3, 65.8, THE_MAW },
					{ 39.2, 66.5, THE_MAW },
				},
				questID = 64009,
				timeline = { ADDED_9_1_0 },
				isDaily = true,
				groups = {
					i(186187),	-- Lil' Abom Spare Arm
				},
			}),
			o(368667, {	-- Lil'Abom's Torso
				coords = {
					{ 36.4, 64.4, THE_MAW },
					{ 36.9, 67.4, THE_MAW },
					{ 39.9, 62.6, THE_MAW },
				},
				questID = 64011,
				timeline = { ADDED_9_1_0 },
				isDaily = true,
				groups = {
					i(186184),	-- Lil' Abom Torso
				},
			}),
			o(368668, {	-- Lil'Abom's Trunk
				coord = { 29.4, 67.2, THE_MAW },
				questID = 64013,
				timeline = { ADDED_9_1_0 },
				isDaily = true,
				groups = {
					i(186185),	-- Lil' Abom Legs
				},
			}),
		}),
	},
});
