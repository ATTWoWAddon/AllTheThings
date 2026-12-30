---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local HEAD_TO_THE_SOUTH_END_OF_SEARING_GORGE_DESCRIPTION = createLocalizationString({
	readable = "1. Head to the South end of Searing Gorge and enter Blackrock Mountain. 2. As you enter...",
	constant = "HEAD_TO_THE_SOUTH_END_OF_SEARING_GORGE_DESCRIPTION",
	export = true,
	text = {
		en = "1. Head to the South end of Searing Gorge and enter Blackrock Mountain.\n2. As you enter the main chamber, head left down the circular pathway.\n3. When you come to the meeting stone for Lower Blackrock Spire, turn left and head up the hallway.\n4. Watch out for level 54-ish creatures and take the first right in to a small room.\n5. You will see two copies of the book laying on the floor.\n*One is next to a pair of creatures. Another is in a small nook where you may safely loot the book without pulling aggro.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "1. 前往灼热峡谷南端，进入黑石山。\n2. 进入主厅后，沿环形通道向左走。\n3. 走到黑石塔下层的集合石处时，左转沿走廊向上走。\n4. 注意54级左右的生物，在第一个路口右转进入一间小房间。\n5. 你会看到两本相同的书放在地上。\n*一本在一对怪物旁边。另一本在一个小角落里，你可以在那里安全地拾取书本而不会引来仇恨。",
		-- TODO: tw = "",
	},
});

maproot(EASTERN_KINGDOMS, BLACKROCK_MOUNTAIN, {
	lore = "Blackrock Mountain is a zone between the Burning Steppes and the Searing Gorge, linking the two regions. This zone is deceptively small and appears empty when first entered - however, it is among the most dangerous places in Azeroth. It was hotly contested between the forces of Ragnaros and his Dark Iron servants on one side and the black dragon Nefarian and his orc minions on the other. This is one of the most important areas in World of Warcraft lore.",
	zoneTextAreaID = 25,	-- Blackrock Mountain (mapID doesn't exist for a couple expansions)
	icon = 254649,
	maps = {
		BLACKROCK_MOUNTAIN_LEVEL2,	-- Blackrock Caverns
		BLACKROCK_MOUNTAIN_LEVEL3,	-- Blackrock Depths
	},
	lvl = 40,
	groups = {
		n(RARES, {
			n(9026, {	-- Overmaster Pyron
				coords = {
					{ 36.2, 36.2, BLACKROCK_MOUNTAIN_LEVEL3 },
					{ 40.6, 37.8, BLACKROCK_MOUNTAIN_LEVEL3 },
					{ 37.0, 28.2, BLACKROCK_MOUNTAIN_LEVEL3 },
				},
				groups = {
					i(14486),	-- Pattern: Cloak of Fire (RECIPE!)
				},
			}),
			n(9046, {	-- Scarshield Quartermaster <Scarshield Legion>
				description = [[~L.THIS_USED_TO_BE_A_SIMPLE_RARE_CREATURE_DESCRIPTION]],
				groups = {
					i(18987),	-- Blackhand's Command
				},
			}),
			n(8924, {	-- The Behemoth
				coords = {
					{ 37.8, 61.3, BLACKROCK_MOUNTAIN_LEVEL3 },
					{ 47.6, 62.0, BLACKROCK_MOUNTAIN_LEVEL3 },
				},
				groups = {
					applyclassicphase(PHASE_THREE_DMF_CARDS, i(19259)),	-- Two of Warlords
					i(11603),	-- Vilerend Slicer
				},
			}),
		}),
		n(SPECIAL, {
			n(16033, {	-- Bodley
				coord = { 63.1, 44.4, BLACKROCK_MOUNTAIN },
				provider = { "i", 22115 },	-- Extra-Dimensional Ghost Revealer
				groups = {
					n(SPECIAL, {
						description = [[~L.AVAILABLE_IF_A_SPECIFIC_QUEST_HAS_BEEN_COMPLETED_E9567_DESCRIPTION]],
						sourceQuest = 8996,	-- Return to Bodley
						timeline = { ADDED_1_11_1 },
						u_sqs = true,	-- remove the u flag if sourcequests are completed
						groups = {
							i(22057),	-- Brazier of Invocation
						},
					}),
				},
			}),
		}),
		n(TREASURES, {
			applyclassicphase(SOD_PHASE_FOUR, i(226694, {	-- Rune of Defense Specialization
				description = HEAD_TO_THE_SOUTH_END_OF_SEARING_GORGE_DESCRIPTION,
				provider = { "o", 457099 },	-- Zirene's Guide to Getting Punched
				timeline = { ADDED_1_15_3 },
				classes = { WARRIOR, PALADIN, ROGUE, SHAMAN, WARLOCK, DRUID },
				groups = {
					recipe(459313, {	-- Engrave Ring - Defense Specialization
						classes = { WARRIOR, PALADIN, ROGUE, SHAMAN, WARLOCK, DRUID },
					}),
				},
			})),
		}),
	},
});
