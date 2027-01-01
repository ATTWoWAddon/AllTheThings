---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local GO_FISHING_FOR_A_BIT_IN_THE_POOLS_DESCRIPTION = createLocalizationString({
	readable = "Go fishing for a bit in the Pools of Vision beneath the Spirit Rise.",
	constant = "GO_FISHING_FOR_A_BIT_IN_THE_POOLS_DESCRIPTION",
	export = true,
	text = {
		en = "Go fishing for a bit in the Pools of Vision beneath the Spirit Rise.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在灵魂高地下的预见之池钓一会儿鱼。",
		-- TODO: tw = "",
	},
});
local THIS_QUEST_BECOMES_AVAILABLE_AT_CLASSIC_SKINNING_SKILL_DESCRIPTION = createLocalizationString({
	readable = "This quest becomes available at Classic Skinning skill level 1 when the character level...",
	constant = "THIS_QUEST_BECOMES_AVAILABLE_AT_CLASSIC_SKINNING_SKILL_DESCRIPTION",
	export = true,
	text = {
		en = "This quest becomes available at Classic Skinning skill level 1 when the character level requirement is met.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "满足角色等级要求后，经典剥皮技能达到1级时即可接取此任务。",
		-- TODO: tw = "",
	},
});
local THIS_QUEST_BECOMES_AVAILABLE_AT_CLASSIC_LEATHERWORKING_SKILL_DESCRIPTION = createLocalizationString({
	readable = "This quest becomes available at Classic Leatherworking skill level 10 when the characte...",
	constant = "THIS_QUEST_BECOMES_AVAILABLE_AT_CLASSIC_LEATHERWORKING_SKILL_DESCRIPTION",
	export = true,
	text = {
		en = "This quest becomes available at Classic Leatherworking skill level 10 when the character level requirement is met.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "满足角色等级要求后，经典制皮技能达到10级时即可接取此任务。",
		-- TODO: tw = "",
	},
});
local THIS_RECIPE_IS_NOT_SOULBOUND_AND_CAN_BE_8DEBE_DESCRIPTION = createLocalizationString({
	readable = "This recipe is not soulbound and can be mailed to both Alliance and Horde alts.",
	constant = "THIS_RECIPE_IS_NOT_SOULBOUND_AND_CAN_BE_8DEBE_DESCRIPTION",
	export = true,
	text = {
		en = "This recipe is not soulbound and can be mailed to both Alliance and Horde alts.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "此配方不绑定，可以邮寄给联盟和部落的小号。",
		-- TODO: tw = "",
	},
});

maproot(KALIMDOR, THUNDER_BLUFF, {
	lore = "Thunder Bluff is the Tauren capital city located in the northern part of the region of Mulgore. The whole of the city is built on bluffs several hundred feet above the surrounding landscape, and is accessible by elevators on the southwestern and northeastern sides.",
	icon =
		-- #if CLASSIC_ANNIVERSARY
		135765,	-- Spell_Arcane_TeleportThunderBluff
		-- #else
		255144,
		-- #endif
	isRaid = true,
	groups = {
		-- #if AFTER 4.2.0
		n(ACHIEVEMENTS, {
			applyclassicphase(CATA_PHASE_ONE, ach(5849, {	-- Fish or Cut Bait: Thunder Bluff
				timeline = { ADDED_4_2_0 },
				requireSkill = FISHING,
				races = HORDE_ONLY,
				groups = {
					crit(17759, {	-- Pond Predators
						_quests = { 29345 },
					}),
					crit(17760, {	-- The Ring's the Thing
						_quests = { 29346 },
					}),
					crit(17761, {	-- The Race to Restock
						_quests = { 29348 },
					}),
					crit(17762, {	-- Craving Crayfish
						_quests = { 29349 },
					}),
					crit(17763, {	-- Shiny Baubles
						_quests = { 29354 },
					}),
				},
			})),
			applyclassicphase(CATA_PHASE_ONE, ach(5843, {	-- Let's Do Lunch: Thunder Bluff
				timeline = { ADDED_4_2_0 },
				requireSkill = COOKING,
				races = HORDE_ONLY,
				groups = {
					crit(17734, {	-- "Magic" Mushrooms
						_quests = { 29362 },
					}),
					crit(17736, {	-- Corn Mash
						_quests = { 29364 },
					}),
					crit(17735, {	-- Mulgore Spice Bread
						_quests = { 29363 },
					}),
					crit(17737, {	-- Perfectly Picked Portions
						_quests = { 29365 },
					}),
					crit(17733, {	-- Pining for Nuts
						_quests = { 29358 },
					}),
				},
			})),
		}),
		-- #endif
		battlepets({
			sym = {{"select","speciesID",
				477,	-- Gazelle Fawn (PET!)
				385,	-- Mouse  (PET!)
				386,	-- Prairie Dog (PET!)
				378,	-- Rabbit (PET!)
			}},
		}),
		n(FACTIONS, {
			faction(FACTION_THUNDER_BLUFF, {	-- Thunder Bluff
				-- #if AFTER CATA
				provider = { "i", 45584 },	-- Thunder Bluff Tabard
				-- #else
				icon =
					-- #if CLASSIC_ANNIVERSARY
					134174,	-- INV_Misc_Head_Tauren_01
					-- #else
					236454,
					-- #endif
				-- #endif
				OnTooltip = [[_.OnTooltipDB.RuneclothTurnIns]],
				races = HORDE_ONLY,
			}),
		}),
		n(FLIGHT_PATHS, {
			fp(22, {	-- Thunder Bluff, Mulgore
				cr = 2995,	-- Tal <Wind Rider Master>
				coord = { 46.8, 50.0, THUNDER_BLUFF },
				races = HORDE_ONLY,
			}),
		}),
		n(PROFESSIONS, {
			prof(FISHING, {
				i(122214, {	-- Music Roll: Mulgore Plains
					description = GO_FISHING_FOR_A_BIT_IN_THE_POOLS_DESCRIPTION,
					coord = { 28.61, 24.61, THUNDER_BLUFF },
					timeline = { ADDED_6_1_0 },
					races = HORDE_ONLY,
				}),
			}),
		}),
		n(QUESTS, {
			q(29362, {	-- "Magic" Mushrooms
				qg = 3026,	-- Aska Mistrunner
				coord = { 51.2, 52.2, THUNDER_BLUFF },
				timeline = { ADDED_4_1_0 },
				requireSkill = COOKING,
				races = HORDE_ONLY,
				isDaily = true,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/6 "Magic" Mushroom
						provider = { "i", 69994 },	-- "Magic" Mushroom
					}),
					COOKING_AWARD,
				},
			}),
			q(6361, {	-- A Bundle of Hides
				providers = {
					-- #if AFTER CATA
					{ "n", 3079 },	-- Varg Windwhisper
					-- #else
					{ "n", 3483 },	-- Jahan Hawkwing <Leather & Mail Armor Merchant>
					-- #endif
					{ "i", 16282 },	-- Bundle of Hides
				},
				coords = {
					-- #if AFTER CATA
					{ 46.0, 58.2, MULGORE },
					-- #else
					{ 51.2, 29.0, THE_BARRENS },
					-- #endif
				},
				races = { TAUREN },
				lvl = lvlsquish(10, 10, 1),
			}),
			q(7822, {	-- A Donation of Mageweave
				qg = 14728,	-- Rumstag Proudstrider
				coord = { 43.2, 42.8, THUNDER_BLUFF },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				lvl = 40,
				groups = {
					objective(1, {	-- 0/60 Mageweave Cloth
						cost = {{ "i", 4338, 60 }},	-- 60x Mageweave Cloth
					}),
				},
			}),
			q(7823, {	-- A Donation of Runecloth
				qg = 14728,	-- Rumstag Proudstrider
				coord = { 43.2, 42.8, THUNDER_BLUFF },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				lvl = 50,
				groups = {
					objective(1, {	-- 0/60 Runecloth
						cost = {{ "i", 14047, 60 }},	-- 60x Runecloth
					}),
				},
			}),
			q(7821, {	-- A Donation of Silk
				qg = 14728,	-- Rumstag Proudstrider
				coord = { 43.2, 42.8, THUNDER_BLUFF },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				lvl = 26,
				groups = {
					objective(1, {	-- 0/60 Silk Cloth
						cost = {{ "i", 4306, 60 }},	-- 60x Silk Cloth
					}),
				},
			}),
			q(7820, {	-- A Donation of Wool
				qg = 14728,	-- Rumstag Proudstrider
				coord = { 43.2, 42.8, THUNDER_BLUFF },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				lvl = 12,
				groups = {
					objective(1, {	-- 0/60 Wool Cloth
						cost = {{ "i", 2592, 60 }},	-- 60x Wool Cloth
					}),
				},
			}),
			q(7825, {	-- Additional Runecloth [Thunder Bluff]
				sourceQuest = 7823,	-- A Donation of Runecloth
				qg = 14728,	-- Rumstag Proudstrider
				coord = { 43.2, 42.8, THUNDER_BLUFF },
				maxReputation = { FACTION_THUNDER_BLUFF, EXALTED },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				repeatable = true,
				lvl = 50,
				groups = {
					objective(1, {	-- 0/20 Runecloth
						cost = {{ "i", 14047, 20 }},	-- 20x Runecloth
					}),
				},
			}),
			q(936, {	-- Assisting Arch Druid Runetotem [Orgrimmar]
				qg = 6929,	-- Innkeeper Gryshka
				coord = { 54.2, 68.4, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 47,
			}),
			q(3762, {	-- Assisting Arch Druid Runetotem [Thunder Bluff]
				qg = 6746,	-- Innkeeper Pala
				coord = { 45.8, 64.4, THUNDER_BLUFF },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 47,
			}),
			q(3784, {	-- Assisting Arch Druid Runetotem [Undercity]
				qg = 6741,	-- Innkeeper Norman
				coord = { 67.6, 38.2, UNDERCITY },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 47,
			}),
			q(1845, {	-- Brutal Helm
				sourceQuest = 1844,	-- Chimaeric Horn
				qg = 6410,	-- Orm Stonehoof
				coord = { 39.0, 55.8, THUNDER_BLUFF },
				timeline = { REMOVED_4_0_3 },
				classes = { WARRIOR },
				races = HORDE_ONLY,
				lvl = 20,
				groups = {
					i(7130),	-- Brutal Helm
				},
			}),
			q(1844, {	-- Chimaeric Horn
				sourceQuest = 1840,	-- Orm Stonehoof and the Brutal Helm
				qg = 6410,	-- Orm Stonehoof
				coord = { 39.0, 55.8, THUNDER_BLUFF },
				timeline = { REMOVED_4_0_3 },
				maps = { STONETALON_MOUNTAINS },
				classes = { WARRIOR },
				races = HORDE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Galvanized Horn
						provider = { "i", 6840 },	-- Galvanized Horn
						cr = 6167,	-- Chimaera Matriarch
					}),
				},
			}),
			q(29364, {	-- Corn Mash
				qg = 3026,	-- Aska Mistrunner
				coord = { 51.2, 52.2, THUNDER_BLUFF },
				timeline = { ADDED_4_1_0 },
				requireSkill = COOKING,
				races = HORDE_ONLY,
				isDaily = true,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/6 Grind Corn Kernels
						provider = { "o", 208880 },	-- Grind Corn Kernels
						coord = { 49.6, 48.7, THUNDER_BLUFF },
					}),
					COOKING_AWARD,
				},
			}),
			q(29349, {	-- Craving Crayfish
				qg = 3028,	-- Kah Mistrunner
				coord = { 56.12, 46.34, THUNDER_BLUFF },
				timeline = { ADDED_4_1_0 },
				requireSkill = FISHING,
				races = HORDE_ONLY,
				isDaily = true,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/10 Stonebull Crayfish
						provider = { "i", 69977 },	-- Stonebull Crayfish
					}),
					i(67414),	-- Bag of Shiny Things
				},
			}),
			q(1205, {	-- Deadmire
				qg = 3441,	-- Melor Stonehoof
				coord = { 61.52, 80.88, THUNDER_BLUFF },
				maps = { DUSTWALLOW_MARSH },
				races = HORDE_ONLY,
				lvl = 35,
				groups = {
					objective(1, {	-- 0/1 Deadmire's Tooth
						provider = { "i", 5945 },	-- Deadmire's Tooth
						coord = { 47.6, 56.6, DUSTWALLOW_MARSH },
						cr = 4841,	-- Deadmire
					}),
				},
			}),
			q(5644, {	-- Devouring Plague [Thunder Bluff]
				altQuests = {
					5646,	-- Devouring Plague [Orgrimmar]
					5679,	-- Devouring Plague [Undercity]
				},
				qg = 3044,	-- Miles Welsh <Priest Trainer>
				coord = { 26.0, 15.8, THUNDER_BLUFF },
				timeline = { REMOVED_3_0_2 },
				classes = { PRIEST },
				races = { UNDEAD },
				lvl = 20,
				-- #if BEFORE 3.0.2
				groups = {
					{
						recipeID = 2944,	-- Devouring Plague (Rank 1)
						rank = 1,
					},
				},
				-- #endif
			}),
			q(1064, {	-- Forsaken Aid
				sourceQuest = 1063,	-- The Elder Crone
				qg = 4046,	-- Magatha Grimtotem
				coord = { 69.85, 30.91, THUNDER_BLUFF },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				lvl = 13,
			}),
			q(1136, {	-- Frostmaw
				sourceQuest = 1131,	-- Steelsnap
				qg = 3441,	-- Melor Stonehoof
				qi = 5838,	-- Kodo Skin Scroll
				coord = { 61.52, 80.88, THUNDER_BLUFF },
				timeline = { REMOVED_4_0_3 },
				maps = { ALTERAC_MOUNTAINS },
				races = HORDE_ONLY,
				lvl = 26,
				groups = {
					objective(1, {	-- 0/1 Frostmaw's Mane
						providers = {
							{ "i", 5811 },	-- Frostmaw's Mane
							{ "o", 1770 },	-- Flame of Uzel
							{ "i", 5810 },	-- Fresh Carcass
						},
						coord = { 37.0, 68.0, ALTERAC_MOUNTAINS },
						cr = 4504,	-- Frostmaw
					}),
					-- #if BEFORE 4.0.3
					i(5810, {	-- Fresh Carcass
						crs = {
							2385,	-- Feral Mountain Lion
							2407,	-- Hulking Mountain Lion
							2406,	-- Mountain Lion
							2384,	-- Starving Mountain Lion
						},
					}),
					-- #endif
					i(6720),	-- Spirit Hunter Headdress
				},
			}),
			q(768, {	-- Gathering Leather
					-- #if AFTER 8.0.1
					description = THIS_QUEST_BECOMES_AVAILABLE_AT_CLASSIC_SKINNING_SKILL_DESCRIPTION,
					-- #else
					description = [[~L.THIS_QUEST_BECOMES_AVAILABLE_AT_SKINNING_SKILL_LEVEL_DESCRIPTION]],
					-- #endif
				qg = 3050,	-- Veren Tallstrider
				coord = { 44.0, 44.6, THUNDER_BLUFF },
				requireSkill = SKINNING,
				races = HORDE_ONLY,
				lvl = 4,
				groups = {
					objective(1, {	-- 0/12 Light Leather
						cost = {{ "i", 2318, 12 }},	-- 12x Light Leather
					}),
					i(131214, {	-- Animal Scale Belt
						timeline = { ADDED_7_0_3 },
					}),
					i(5936),	-- Animal Skin Belt
					i(4962),	-- Double-layered Gloves
					i(131215, {	-- Mulit-Scaled Gloves
						timeline = { ADDED_7_0_3 },
					}),
				},
			}),
			q(5656, {	-- Hex of Weakness [Thunder Bluff]
				altQuests = {
					5652,	-- Hex of Weakness [Orgrimmar]
					5654,	-- Hex of Weakness [Durotar]
					5655,	-- Hex of Weakness [Mulgore]
					5657,	-- Hex of Weakness [Undercity]
				},
				qg = 3044,	-- Miles Welsh <Priest Trainer>
				coord = { 26.0, 15.8, THUNDER_BLUFF },
				timeline = { REMOVED_2_4_1 },
				classes = { PRIEST },
				races = { TROLL },
				lvl = 10,
				-- #if BEFORE 3.0.2
				groups = {
					{
						recipeID = 9035,	-- Hex of Weakness (Rank 1)
						rank = 1,
					},
				},
				-- #endif
			}),
			q(769, {	-- Kodo Hide Bag
					-- #if AFTER 8.0.1
					description = THIS_QUEST_BECOMES_AVAILABLE_AT_CLASSIC_LEATHERWORKING_SKILL_DESCRIPTION,
					-- #else
					description = [[~L.THIS_QUEST_BECOMES_AVAILABLE_AT_LEATHERWORKING_SKILL_LEVEL_DESCRIPTION]],
					-- #endif
				qg = 3050,	-- Veren Tallstrider
				coord = { 44.0, 44.6, THUNDER_BLUFF },
				requireSkill = LEATHERWORKING,
				races = HORDE_ONLY,
				lvl = 5,
				groups = {
					objective(1, {	-- 0/4 Light Leather
						provider = { "i", 2318 },	-- Light Leather
					}),
					objective(2, {	-- 0/4 Coarse Thread
						provider = { "i", 2320 },	-- Coarse Thread
					}),
					i(5083, {	-- Pattern: Kodo Hide Bag (RECIPE!)
							-- #if AFTER 9.2.5
							description = THIS_RECIPE_IS_NOT_SOULBOUND_AND_CAN_BE_8DEBE_DESCRIPTION,
							-- #else
							description = [[~L.THIS_RECIPE_IS_NOT_SOULBOUND_AND_CAN_BE_DESCRIPTION]],
							-- #endif
					}),
				},
			}),
			q(1130, {	-- Melor Sends Word
				qg = 3387,	-- Jorn Skyseer
				coord = { 44.8, 59.0, THE_BARRENS },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 20,
			}),
			q(3782, {	-- Morrowgrain Research (1/2)
				sourceQuest = 3761,	-- Un'Goro Soil
				qg = 5769,	-- Arch Druid Hamuul Runetotem
				qi = 11103,	-- Seed Voucher
				coord = { 78.4, 28.4, THUNDER_BLUFF },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				lvl = 47,
			}),
			q(3786, {	-- Morrowgrain Research (2/2)
				sourceQuest = 3782,	-- Morrowgrain Research (1/2)
				qg = 9087,	-- Bashana Runetotem
				qi = 11020,	-- Evergreen Pouch (PQI!)
				coord = { 70.8, 33.8, THUNDER_BLUFF },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				lvl = 47,
				groups = {
					objective(1, {	-- 0/10 Morrowgrain
						cost = {{ "i", 11040, 10 }},	-- 10x Morrowgrain
					}),
					i(11887),	-- Cenarion Circle Cache
				},
			}),
			q(3804, {	-- Morrowgrain to Thunder Bluff
				sourceQuest = 3786,	-- Morrowgrain Research (2/2)
				qg = 9087,	-- Bashana Runetotem
				coord = { 70.8, 33.8, THUNDER_BLUFF },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				repeatable = true,
				lvl = 47,
				groups = {
					objective(1, {	-- 0/10 Morrowgrain
						cost = {{ "i", 11040, 10 }},	-- 10x Morrowgrain
					}),
					i(11887),	-- Cenarion Circle Cache
				},
			}),
			q(29363, {	-- Mulgore Spice Bread
				qg = 3026,	-- Aska Mistrunner
				coord = { 51.2, 52.2, THUNDER_BLUFF },
				timeline = { ADDED_4_1_0 },
				requireSkill = COOKING,
				races = HORDE_ONLY,
				isDaily = true,
				lvl = 10,
				qi = 69997,	-- Mulgore Spices (PQI!)
				groups = {
					objective(1, {	-- 0/5 Fresh Mulgore Spice Bread
						provider = { "i", 69996 },	-- Fresh Mulgore Spice Bread
					}),
					COOKING_AWARD,
				},
			}),
			q(29365, {	-- Perfectly Picked Portions
				qg = 3026,	-- Aska Mistrunner
				coord = { 51.2, 52.2, THUNDER_BLUFF },
				timeline = { ADDED_4_1_0 },
				requireSkill = COOKING,
				races = HORDE_ONLY,
				isDaily = true,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Succulent Sweet Potatoes
						provider = { "i", 70000 },	-- Succulent Sweet Potatoes
					}),
					objective(2, {	-- 0/1 Savory Spices
						provider = { "i", 70001 },	-- Savory Spices
					}),
					objective(3, {	-- 0/1 Fresh-Caught Fish
						provider = { "i", 70002 },	-- Fresh-Caught Fish
					}),
					objective(4, {	-- 0/1 Fresh-Hunted Fowl
						provider = { "i", 70003 },	-- Fresh-Hunted Fowl
					}),
					COOKING_AWARD,
				},
			}),
			q(29358, {	-- Pining for Nuts
				qg = 3026,	-- Aska Mistrunner
				coord = { 51.2, 52.2, THUNDER_BLUFF },
				timeline = { ADDED_4_1_0 },
				requireSkill = COOKING,
				races = HORDE_ONLY,
				isDaily = true,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/30 Pine Nut
						provider = { "i", 69988 },	-- Pine Nut
					}),
					objective(2, {	-- 0/10 Mulgore Pine Cone
						provider = { "i", 69990 },	-- Mulgore Pine Cone
					}),
					COOKING_AWARD,
				},
			}),
			q(29345, {	-- Pond Predators
				qg = 3028,	-- Kah Mistrunner
				coord = { 56.12, 46.34, THUNDER_BLUFF },
				timeline = { ADDED_4_1_0 },
				requireSkill = FISHING,
				races = HORDE_ONLY,
				isDaily = true,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/8 Azshara Snakehead
						provider = { "i", 69934 },	-- Azshara Snakehead
					}),
					i(67414),	-- Bag of Shiny Things
				},
			}),
			q(14100, {	-- Relic of the Earthen Ring
				qgs = {
					35068,	-- Gotura Fourwinds <The Earthen Ring>
					13417,	-- Sagorne Creststrider <Shaman Trainer>
					3030,	-- Siln Skychaser <Shaman Trainer>
				},
				coords = {
					{ 32.6, 38.8, ORGRIMMAR },
					{ 38.7, 35.9, ORGRIMMAR },
					{ 23.0, 20.8, THUNDER_BLUFF },
				},
				timeline = { ADDED_3_3_0, REMOVED_4_0_3 },
				cost = {
					{ "i", 5178, 1 },	-- 1x Air Totem
					{ "i", 5175, 1 },	-- 1x Earth Totem
					{ "i", 5176, 1 },	-- 1x Fire Totem
					{ "i", 5177, 1 },	-- 1x Water Totem
				},
				classes = { SHAMAN },
				races = HORDE_ONLY,
				lvl = 30,
				groups = {
					i(46978),	-- Totem of the Earthen Ring
				},
			}),
			q(6364, {	-- Return to Jahan / Return to Varg [CATA+]
				sourceQuest = 6363,	-- Tal the Wind Rider Master
				qg = 2995,	-- Tal
				qi = 16283,	-- Ahanu's Leather Goods
				coord = { 46.8, 50.0, THUNDER_BLUFF },
				maps = {
					-- #if AFTER CATA
					MULGORE,
					-- #else
					THE_BARRENS,
					-- #endif
				},
				races = { TAUREN },
				lvl = lvlsquish(10, 10, 1),
			}),
			q(6362, {	-- Ride to Thunder Bluff
				sourceQuest = 6361,	-- A Bundle of Hides
				providers = {
					-- #if AFTER CATA
					{ "n", 40809 },	-- Tak
					-- #else
					{ "n", 3615 },	-- Devrak
					-- #endif
					{ "i", 16282 },	-- Bundle of Hides
				},
				coords = {
					-- #if AFTER CATA
					{ 47.4, 58.6, MULGORE },
					-- #else
					{ 51.50, 30.34, THE_BARRENS },
					-- #endif
				},
				races = { TAUREN },
				lvl = lvlsquish(10, 10, 1),
			}),
			q(5642, {	-- Shadowguard [Thunder Bluff]
				altQuests = {
					5643,	-- Shadowguard [Undercity]
					5680,	-- Shadowguard [Orgrimmar]
				},
				qg = 3044,	-- Miles Welsh <Priest Trainer>
				coord = { 26.0, 15.8, THUNDER_BLUFF },
				timeline = { REMOVED_2_4_1 },
				classes = { PRIEST },
				races = { TROLL },
				lvl = 20,
				-- #if BEFORE 2.4.1
				groups = {
					{
						recipeID = 18137,	-- Shadowguard (Rank 1)
						rank = 1,
					},
				},
				-- #endif
			}),
			q(29354, {	-- Shiny Baubles
				qg = 3028,	-- Kah Mistrunner
				coord = { 56.12, 46.34, THUNDER_BLUFF },
				timeline = { ADDED_4_1_0 },
				requireSkill = FISHING,
				races = HORDE_ONLY,
				isDaily = true,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/20 Shiny Stone
						providers = {
							{ "i", 69983 },	-- Shiny Stone
							{ "o", 208867 },	-- Shiny Stones
						},
					}),
					--
					i(67414),	-- Bag of Shiny Things
				},
			}),
			q(1131, {	-- Steelsnap
				sourceQuest = 1130,	-- Melor Sends Word
				qg = 3441,	-- Melor Stonehoof
				coord = { 61.51, 80.88, THUNDER_BLUFF },
				timeline = { REMOVED_4_0_3 },
				maps = { THOUSAND_NEEDLES },
				races = HORDE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Steelsnap's Rib
						provider = { "i", 5837 },	-- Steelsnap's Rib
						coord = { 13.6, 28.0, THOUSAND_NEEDLES },
						cr = 4548,	-- Steelsnap
					}),
				},
			}),
			q(6363, {	-- Tal the Wind Rider Master
				sourceQuest = 6362,	-- Ride to Thunder Bluff
				qg = 8359,	-- Ahanu
				qi = 16283,	-- Ahanu's Leather Goods
				coord = { 45.74, 55.86, THUNDER_BLUFF },
				maps = {
					-- #if AFTER CATA
					MULGORE,
					-- #else
					THE_BARRENS,
					-- #endif
				},
				races = { TAUREN },
				lvl = lvlsquish(10, 10, 1),
			}),
			q(1086, {	-- The Flying Machine Airport
				sourceQuest = 1067,	-- Return to Thunder Bluff
				qg = 3419,	-- Apothecary Zamah
				coord = { 22.85, 20.90, THUNDER_BLUFF },
				timeline = { REMOVED_4_0_3 },
				maps = { STONETALON_MOUNTAINS },
				races = HORDE_ONLY,
				lvl = 13,
				groups = {
					objective(1, {	-- Place the Toxic Fogger
						provider = { "i", 5638 },	-- Toxic Fogger
						coord = { 66.0, 45.0, STONETALON_MOUNTAINS },
					}),
				},
			}),
			q(29348, {	-- The Race to Restock
				qg = 3028,	-- Kah Mistrunner
				coord = { 56.12, 46.34, THUNDER_BLUFF },
				timeline = { ADDED_4_1_0 },
				requireSkill = FISHING,
				races = HORDE_ONLY,
				isDaily = true,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/2 Randy Smallfish
						provider = { "i", 69964 },	-- Randy Smallfish
					}),
					objective(2, {	-- 0/2 Amorous Mud Snapper
						provider = { "i", 69967 },	-- Amorous Mud Snapper
					}),
					i(67414),	-- Bag of Shiny Things
				},
			}),
			q(29346, {	-- The Ring's the Thing
				qg = 3028,	-- Kah Mistrunner
				coord = { 56.12, 46.34, THUNDER_BLUFF },
				timeline = { ADDED_4_1_0 },
				requireSkill = FISHING,
				races = HORDE_ONLY,
				isDaily = true,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Poshken's Ring
						provider = { "i", 69935 },	-- Poshken's Ring
					}),
					objective(2, {	-- 0/1 Blind Cavefish
						provider = { "i", 69956 },	-- Blind Cavefish
					}),
					i(67414),	-- Bag of Shiny Things
				},
			}),
			q(1195, {	-- The Sacred Flame (1/3)
				qg = 4721,	-- Zangen Stonehoof
				coord = { 54.97, 51.32, THUNDER_BLUFF },
				timeline = { REMOVED_4_0_3 },
				maps = { ASHENVALE },
				races = HORDE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Filled Etched Phial
						providers = {
							{ "i", 5868 },	-- Filled Etched Phial
							{ "i", 5867 },	-- Etched Phial
						},
						coord = { 60.0, 72.0, ASHENVALE },
					}),
					-- #if BEFORE 4.0.3
					i(5867, {	-- Etched Phial
						cr = 4054,	-- Laughing Sister
					}),
					-- #endif
				},
			}),
			q(1196, {	-- The Sacred Flame (2/3)
				sourceQuest = 1195,	-- The Sacred Flame (1/3)
				qg = 4721,	-- Zangen Stonehoof
				qi = 5868,	-- Filled Etched Phial
				coord = { 54.97, 51.32, THUNDER_BLUFF },
				timeline = { REMOVED_4_0_3 },
				maps = { THOUSAND_NEEDLES },
				races = HORDE_ONLY,
				lvl = 20,
			}),
			q(1197, {	-- The Sacred Flame (3/3)
				sourceQuest = 1196,	-- The Sacred Flame (2/3)
				qg = 4722,	-- Rau Cliffrunner
				qi = 5868,	-- Filled Etched Phial
				coord = { 46.13, 51.69, THOUSAND_NEEDLES },
				timeline = { REMOVED_4_0_3 },
				cost = { { "i", 5869, 1 } },	-- 1x Cloven Hoof
				races = HORDE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Cloven Hoof
						providers = {
							{ "i", 5869 },	-- Cloven Hoof
							{ "o", 20807 },	-- Ancient Brazier
						},
						coord = { 42.0, 35.0, THOUSAND_NEEDLES },
					}),
					i(6739),	-- Cliffrunner's Aim
					i(6740),	-- Azure Sash
				},
			}),
			q(5663, {	-- Touch of Weakness [Thunder Bluff]
				altQuests = {
					5658,	-- Touch of Weakness [Undercity]
					5660,	-- Touch of Weakness [Durotar]
					5661,	-- Touch of Weakness [Mulgore]
					5662,	-- Touch of Weakness [Orgrimmar]
				},
				qg = 3044,	-- Miles Welsh <Priest Trainer>
				coord = { 26.0, 15.8, THUNDER_BLUFF },
				timeline = { REMOVED_3_0_2 },
				classes = { PRIEST },
				races = { UNDEAD },
				lvl = 10,
				-- #if BEFORE 3.0.2
				groups = {
					{
						recipeID = 2652,	-- Touch of Weakness (Rank 1)
						rank = 1,
					},
				},
				-- #endif
			}),
			q(3761, {	-- Un'Goro Soil
				sourceQuests = {
					936,	-- Assisting Arch Druid Runetotem [Orgrimmar]
					3762,	-- Assisting Arch Druid Runetotem [Thunder Bluff]
					3784,	-- Assisting Arch Druid Runetotem [Undercity]
				},
				qg = 5769,	-- Arch Druid Hamuul Runetotem
				coord = { 78.4, 28.4, THUNDER_BLUFF },
				timeline = { REMOVED_4_0_3 },
				maps = { UNGORO_CRATER },
				races = HORDE_ONLY,
				lvl = 47,
				groups = {
					objective(1, {	-- 0/20 Un'Goro Soil
						cost = {{ "i", 11018, 20 }},	-- 20x Un'Goro Soil
					}),
				},
			}),
			q(264, {	-- Until Death Do Us Part
				qg = 5543,	-- Clarice Foster
				qi = 6145,	-- Clarice's Pendant
				coord = { 28.19, 25.31, THUNDER_BLUFF },
				maps = { SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 12,
			}),
			q(26397, {	-- Walk With The Earth Mother
				sourceQuest = 24540,	-- War Dance
				altQuests = { 26398 },	-- Walk With The Earth Mother
				qg = 36648,	-- Baine Bloodhoof <High Chieftain>
				coord = { 60.3, 51.7, THUNDER_BLUFF },
				timeline = { ADDED_4_0_3 },
				races = { TAUREN },
				qi = 58366,	-- Mark of Bloodhoof (PQI!)
				groups = {
					i(243335, {	-- Tauren Bluff Rug (DECOR!)
						timeline = { ADDED_11_2_7 },
					}),
				},
			}),
			q(24540, {	-- War Dance
				sourceQuest = 24550,	-- Journey into Thunder Bluff
				qg = 36648,	-- Baine Bloodhoof
				coord = { 60.3, 51.7, THUNDER_BLUFF },
				timeline = { ADDED_4_0_3 },
				races = { TAUREN },
				groups = {
					objective(1, {	-- 0/1 Orno Grimtotem slain
						provider = { "n", 36931 },	-- Orno Grimtotem
						coord = { 37.0, 12.2, MULGORE },
					}),
					i(57241),	-- Dreamwalking Staff
					i(57230),	-- Kodo Mallet
					i(57214),	-- Stunted Tree Root
					i(57239),	-- Sunwalker's Stunner
					i(156986, {	-- Kodo Gavel
						timeline = { ADDED_7_3_5 },
					}),
					i(57793),	-- Kodo Saddlebag
				},
			}),
		}),
		n(VENDORS, {
			n(8359, {	-- Ahanu <Leather Armor Merchant>
				coord = { 45.6, 55.8, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_CURED_LEATHER,	-- Cured Leather
						SymSelector.VENDOR_TANNED_LEATHER,	-- Tanned Leather
					},
					{ "pop" },
				},
			}),
			n(9087, {	-- Bashana Runetotem
				sourceQuest = 3786,	-- Morrowgrain Research
				coord = { 70.8, 33.8, THUNDER_BLUFF },
				races = HORDE_ONLY,
				timeline = { REMOVED_5_0_4 },
				groups = {
					i(11020, {	-- Evergreen Pouch
						groups = {
							i(11024, {	-- Evergreen Herb Casing
								cost = {
									{ "i", 11020, 1 },	-- Evergreen Pouch
									{ "i", 11018, 2 },	-- Un'Goro Soil
									{ "i", 11022, 1 },	-- Packet of Tharlendris Seeds
								},
								groups = {
									i(11040),	-- Morrowgrain
								},
							}),
						},
					}),
					i(11022),	-- Packet of Tharlendris Seeds
				},
			}),
			n(50483, {	-- Brave Tuho <Thunder Bluff Quartermaster>
				coord = { 47.05, 50.23, THUNDER_BLUFF },
				timeline = { ADDED_4_0_3 },
				races = HORDE_ONLY,
				groups = bubbleDownClassicRep(FACTION_THUNDER_BLUFF, {
					{		-- Neutral
						i(167860, {	-- Ancient Tauren Talisman
							timeline = { ADDED_8_2_0 },
							races = { TAUREN },
						}),
						i(243335, {	-- Tauren Bluff Rug (DECOR!)
							timeline = { ADDED_11_2_7 },
						}),
						i(45584, {	-- Thunder Bluff Tabard
							timeline = { ADDED_3_1_0 },
						}),
					}, {	-- Friendly
					}, {	-- Honored
					}, {	-- Revered
						i(67534, {	-- Thunder Bluff Satchel
							timeline = { ADDED_4_0_3 },
						}),
					}, {	-- Exalted
						i(64917, {	-- Cape of Thunder Bluff
							timeline = { ADDED_4_0_3 },
						}),
						i(64918, {	-- Mantle of Thunder Bluff
							timeline = { ADDED_4_0_3 },
						}),
						i(64919, {	-- Shroud of Thunder Bluff
							timeline = { ADDED_4_0_3 },
						}),
					},
				}),
			}),
			n(3019, {	-- Delgo Ragetotem <Axe Merchant>
				coord = { 53.8, 57.2, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {{"select","itemID",
					926,	-- Battle Axe
					2025,	-- Bearded Axe
					2523,	-- Bullova
					2029,	-- Cleaver
					2522,	-- Crescent Axe
					927,	-- Double Axe
					2530,	-- Francisca
					2531,	-- Great Axe
					853,	-- Hatchet
					12249,	-- Merciless Axe
					1196,	-- Tabar
					37,	-- Worn Axe
				}},
				groups = {
					i(12249, {	-- Merciless Axe
						isLimited = true,
					}),
				},
			}),
			n(8360, {	-- Elki <Mail Armor Merchant>
				coord = { 45.2, 56.6, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_CHAINMAIL,	-- Chainmail
						SymSelector.VENDOR_SCALEMAIL,	-- Scalemail
					},
					{ "pop" },
					{ "select", "itemID",
						17187,	-- Banded Buckler
						2445,	-- Large Metal Shield
						17188,	-- Ringed Buckler
						1202,	-- Wall Shield
					},
				},
			}),
			n(3020, {	-- Etu Ragetotem <Mace & Staff Merchant>
				coord = { 58.2, 52.0, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {{"select","itemID",
					925,	-- Flail
					1197,	-- Giant Mace
					2030,	-- Gnarled Staff
					2028,	-- Hammer
					928,	-- Long Staff
					852,	-- Mace
					924,	-- Maul
					20981,	-- Neophyte's Mace
					854,	-- Quarter Staff
					2026,	-- Rock Hammer
				}},
			}),
			-- #if AFTER CATA
			n(3095, {	-- Fela <Heavy Armor Merchant>
				coord = { 42.8, 44.6, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_AUGMENTED_CHAIN,	-- Augmented Chain
						SymSelector.VENDOR_GRUNTS_CHAIN,	-- Grunts Chain
						SymSelector.VENDOR_GRUNTS_PLATE,	-- Grunts Plate
						SymSelector.VENDOR_POLISHED_SCALE,	-- Polished Scale
					},
					{ "pop" },
					{ "select", "itemID",
						2451,	-- Crested Heater Shield
						2448,	-- Heavy Pavise
						2446,	-- Kite Shield
						17189,	-- Metal Buckler
						17190,	-- Ornate Buckler
						17192,	-- Reinforced Targe
					},
				},
			}),
			-- #endif
			n(3003, {	-- Fyr Mistrunner <Bread Vendor>
				coord = { 41.4, 53.2, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {
					SymSelector.select("VENDOR_FOOD_BREAD"),	-- Bread
					{ "pop" },
				},
			}),
			n(3093, {	-- Grod <Leather Armor Merchant>
				coord = { 42.4, 43.2, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_BATTERED_LEATHER,	-- Battered Leather
						SymSelector.VENDOR_CURED_LEATHER,	-- Cured Leather
						SymSelector.VENDOR_TANNED_LEATHER,	-- Tanned Leather
					},
					{ "pop" },
					{ "select", "itemID",
						2370,	-- Battered Leather Harness
					},
				},
			}),
			n(8401, {	-- Halpa <Prairie Dog Vendor>
				coord = { 62.2, 58.6, THUNDER_BLUFF },
				races = HORDE_ONLY,
				groups = {
					i(10394),	-- Brown Prairie Dog (PET!)
				},
			}),
			n(8358, {	-- Hewa <Cloth Armor Merchant>
				coord = { 45.6, 56.7, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_HEAVY_WEAVE,	-- Heavy Weave
						SymSelector.VENDOR_THICK_CLOTH,	-- Thick Cloth
					},
					{ "pop" },
					{ "select", "itemID",
						16059,	-- Common Brown Shirt
						3428,	-- Common Gray Shirt
						16060,	-- Common White Shirt
					},
				},
			}),
			n(3018, {	-- Hogor Thunderhoof <Guns Merchant>
				coord = { 55.6, 56.6, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {{"select","itemID",
					3024,	-- Bkp 2700 Enforcer
					2511,	-- Hunter's Boomstick
					3023,	-- Large Bore Blunderbuss
					2509,	-- Ornate Blunderbuss
				}},
				groups = {
					i(2510),	-- Solid Blunderbuss
				},
			}),
			n(2997, {	-- Jyn Stonehoof <Weapons Merchant>
				coord = { 41.6, 62.0, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {{"select","itemID",
					2025,	-- Bearded Axe
					1194,	-- Bastard Sword
					2479,	-- Broad Axe
					1198,	-- Claymore
					2130,	-- Club
					2029,	-- Cleaver
					2492,	-- Cudgel
					851,	-- Cutlass
					2139,	-- Dirk
					2024,	-- Espadon
					2488,	-- Gladius
					2030,	-- Gnarled Staff
					1197,	-- Giant Mace
					2028,	-- Hammer
					2134,	-- Hand Axe
					853,	-- Hatchet
					2511,	-- Hunter's Boomstick
					2207,	-- Jambiya
					2491,	-- Large Axe
					2480,	-- Large Club
					852,	-- Mace
					2509,	-- Ornate Blunderbuss
					2208,	-- Poniard
					854,	-- Quarter Staff
					2026,	-- Rock Hammer
					2027,	-- Scimitar
					2132,	-- Short Staff
					2131,	-- Shortsword
					2494,	-- Stiletto
					1196,	-- Tabar
					2490,	-- Tomahawk
					2489,	-- Two-Handed Sword
					2495,	-- Walking Stick
					2493,	-- Wooden Mallet
				}},
			}),
			n(3021, {	-- Kard Ragetotem <Sword & Dagger Merchant>
				coord = { 53.6, 56.6, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {{"select","itemID",
					2520,	-- Broadsword
					1198,	-- Claymore
					851,	-- Cutlass
					922,	-- Dacian Falx
					2024,	-- Espadon
					2528,	-- Falchion
					2207,	-- Jambiya
					2209,	-- Kris
					923,	-- Longsword
					2526,	-- Main Gauche
					2208,	-- Poniard
					20977,	-- Recruit's Shortsword
					2534,	-- Rondel
					2027,	-- Scimitar
					20982,	-- Sharp Dagger
				}},
			}),
			n(3025, {	-- Kaga Mistrunner <Meat Vendor>
				coord = { 52.3, 47.8, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {
					SymSelector.select("VENDOR_FOOD_MEAT"),	-- Meat
					{ "pop" },
				},
			}),
			n(3015, {	-- Kuna Thunderhorn <Bowyer & Fletching Goods>
				coord = { 46.8, 45.8, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {{"select","itemID",
					3027,	-- Heavy Recurve Bow
					3026,	-- Reinforced Bow
				}},
				groups = {
					i(11303, {	-- Fine Shortbow
						isLimited = true,
					}),
					i(11307, {	-- Massive Longbow
						isLimited = true,
					}),
					i(11306, {	-- Sturdy Recurve
						isLimited = true,
					}),
				},
			}),
			n(3002, {	-- Kurm Stonehoof <Mining Supplies>
				coord = { 34.35, 56.58, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {{ "sub", "common_vendor", 4599 }},	-- Sarah Killan <Mining Supplies>
			}),
			n(8362, {	-- Kuruk <General Goods>
				coord = { 39.0, 64.4, THUNDER_BLUFF },	-- Wayfarer's Rest
				races = HORDE_ONLY,
				sym = {{ "select","itemID",
					4498,	-- Brown Leather Satchel
					4497,	-- Heavy Brown Bag
					4499,	-- Huge Brown Sack
					1179,	-- Ice Cold Milk
					4496,	-- Small Brown Pouch
				}},
			}),
			n(3005, {	-- Mahu <Tailoring Supplies> [CATA+] / <Leatherworking & Tailoring Supplies>
				coord = { 43.8, 45.1, THUNDER_BLUFF },
				-- #if BEFORE CATA
				sym = { {"sub", "common_vendor", 5565} },	-- Jillian Tanner <Leatherworking Supplies>
				-- #endif
				races = HORDE_ONLY,
				groups = appendGroups(
					-- #if AFTER CATA
					COMMON_CATACLYSM_TAILORING_RECIPES,
					-- #endif
					{
					i(10311, {	-- Pattern: Orange Martial Shirt (RECIPE!)
						isLimited = true,
					}),
					i(5771, {	-- Pattern: Red Linen Bag (RECIPE!)
						isLimited = true,
					}),
					i(5772, {	-- Pattern: Red Woolen Bag (RECIPE!)
						isLimited = true,
					}),
					i(10325, {	-- Pattern: White Wedding Dress (RECIPE!)
						isLimited = true,
					}),
				}),
			}),
			-- #if AFTER CATA
			n(3008, {	-- Mak <Leatherworking Supplies> [CATA+] / <Journeyman Leatherworker>
				coord = { 42.08, 43.46, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = { {"sub", "common_vendor", 5565} },	-- Jillian Tanner <Leatherworking Supplies>
			}),
			-- #endif
			n(3027, {	-- Naal Mistrunner <Cooking Supplies>
				coord = { 51.0, 52.5, THUNDER_BLUFF },
				races = HORDE_ONLY,
				-- #if AFTER CATA
				sym = {{"sub", "common_vendor", 49737}},	-- Shazdar <Sous Chef>
				-- #endif
				groups = {
					i(6330),	-- Recipe: Bristle Whisker Catfish (RECIPE!)
					i(6328),	-- Recipe: Longjaw Mud Snapper (RECIPE!)
					i(21219),	-- Recipe: Sagefish Delight (RECIPE!)
					i(21099),	-- Recipe: Smoked Sagefish (RECIPE!)
				},
			}),
			n(3017, {	-- Nan Mistrunner <Fruit Vendor>
				coord = { 47.3, 42.4, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {
					SymSelector.select("VENDOR_FOOD_FRUIT"),	-- Fruit
					{ "pop" },
				},
			}),
			n(3012, {	-- Nata Dawnstrider <Enchanting Supplies>
				coord = { 44.9, 37.7, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {
					-- #if AFTER CATA
					{"sub", "common_recipes_vendor", 3346},	-- Kithas <Enchanting Supplies>
					-- #endif
					{ "select","itemID",
						20753,	-- Formula: Lesser Wizard Oil (RECIPE!)
						20752,	-- Formula: Minor Mana Oil (RECIPE!)
						20758,	-- Formula: Minor Wizard Oil (RECIPE!)
						-- #if BEFORE CATA
						6342,	-- Formula: Enchant Chest - Minor Mana (RECIPE!)
						-- #endif
						22307,	-- Pattern: Enchanted Mageweave Pouch (RECIPE!)
					},
				},
				groups = {
					i(6349, {	-- Formula: Enchant 2H Weapon - Lesser Intellect (RECIPE!)
						isLimited = true,
					}),
					i(6377, {	-- Formula: Enchant Boots - Minor Agility (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(3014, {	-- Nida Winterhoof <Herbalism Supplies>
				coord = { 49.2, 39.6, THUNDER_BLUFF },
				races = HORDE_ONLY,
				groups = {
					i(3422),	-- Beautiful Wildflowers
					i(3420),	-- Black Rose
					i(3424),	-- Bouquet of Black Roses
					i(3423),	-- Bouquet of White Roses
					i(3419),	-- Red Rose
					i(3421),	-- Simple Wildflowers
				},
			}),
			n(8398, {	-- Ohanko <Two Handed Weapon Merchant>
				coord = { 53.6, 56.8, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {{"select","itemID",
					23346,	-- Battleworn Claymore
					52557,	-- Battleworn Hammer
					2523,	-- Bullova
					2531,	-- Great Axe
					2521,	-- Flamberge
					73210,	-- Trainee's Sword
					2525,	-- War Hammer
					2533,	-- War Maul
					57244,	-- Warder's Spear
					12282,	-- Worn Battleaxe
					49778,	-- Worn Greatsword
					57243,	-- Worn Spear
					52532,	-- Worn Wood Chopper
					2529,	-- Zweihander
				}},
			}),
			n(52658, {	-- Paku Cloudchaser <Jewelcrafting Supplies>
				coord = { 34.75, 53.45, THUNDER_BLUFF },
				timeline = { ADDED_4_1_0 },
				races = HORDE_ONLY,
				sym = {{ "sub", "common_recipes_vendor", 50482 }},	-- Marith Lazuria <Jewelcrafting Supplies>
			}),
			n(8364, {	-- Pakwa <Bag Vendor>
				coord = { 39.31, 64.28, THUNDER_BLUFF },
				races = HORDE_ONLY,
				-- #if AFTER CATA
				sym = {{"select","itemID", 30746}},	-- Mining Sack
				-- #endif
				groups = {
					i(4498),	-- Brown Leather Satchel
					-- #if AFTER CATA
					i(30748),	-- Enchanter's Satchel
					i(30747),	-- Gem Pouch
					-- #endif
					i(4497),	-- Heavy Brown Bag
					-- #if AFTER CATA
					i(30745),	-- Heavy Toolbox
					-- #endif
					i(4499),	-- Huge Brown Sack
					i(4496),	-- Small Brown Pouch
					-- #if AFTER CATA
					-- i(60335),	-- Thick Hide Pack	// blacklisted as its a common vendor good since cata
					-- #endif
				},
			}),
			n(52655, {	-- Palehoof's Big Bag of Parts <Engineering Supplies>
				coord = { 36.22, 60.21, THUNDER_BLUFF },
				timeline = { ADDED_4_1_0 },
				races = HORDE_ONLY,
				groups = {
					i(18647, {	-- Schematic: Red Firework (RECIPE!)
						isLimited = true,
					}),
					i(22729, {	-- Schematic: Steam Tonk Controller (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(3029, {	-- Sewa Mistrunner <Fishing Supplies>
				coord = { 55.8, 47.0, THUNDER_BLUFF },
				races = HORDE_ONLY,
				groups = {
					i(6325),	-- Recipe: Brilliant Smallfish (RECIPE!)
					i(6330),	-- Recipe: Bristle Whisker Catfish (RECIPE!)
				},
			}),
			n(8363, {	-- Shadi Mistrunner <Trade Supplies>
				coord = { 40.6, 64.0, THUNDER_BLUFF },
				races = HORDE_ONLY,
				groups = {
					applyclassicphase(TBC_PHASE_ONE, i(21948, {	-- Design: Opal Necklace of Impact (RECIPE!)
						timeline = { ADDED_2_0_5 },
						isLimited = true,
					})),
				},
			}),
			n(3022, {	-- Sunn Ragetotem <Staff Merchant>
				coord = { 49.6, 49.8, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {{"select","itemID",
					2527,	-- Battle Staff
					2535,	-- War Staff
				}},
			}),
			n(3023, {	-- Sura Wildmane <War Harness Vendor>
				coord = { 51.8, 54.6, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {{"select","itemID",
					6526,	-- Battle Harness
					6523,	-- Buckled Harness
					6525,	-- Grunt's Harness
					6524,	-- Studded Leather Harness
				}},
			}),
			n(3092, {	-- Tagain <Cloth Armor Merchant>
				coord = { 43.4, 43.8, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_EMBROIDERED,	-- Embroidered
						SymSelector.VENDOR_HEAVY_WEAVE,	-- Heavy Weave
						SymSelector.VENDOR_KNITTED,	-- Knitted
						SymSelector.VENDOR_PADDED,	-- Padded
						SymSelector.VENDOR_ROBES,	-- Robes
						SymSelector.VENDOR_RUSSET,	-- Russet
						SymSelector.VENDOR_THICK_CLOTH,	-- Thick Cloth
					},
					{ "pop" },
				},
			}),
			n(3016, {	-- Tand <Basket Weaver>
				coord = { 49.1, 34.2, THUNDER_BLUFF },
				races = HORDE_ONLY,
				sym = {{ "select","itemID",
					4498,	-- Brown Leather Satchel
					4497,	-- Heavy Brown Bag
					4496,	-- Small Brown Pouch
				}},
			}),
			n(2999, {	-- Taur Stonehoof <Blacksmithing Supplies>
				coord = { 39.8, 55.6, THUNDER_BLUFF },
				races = HORDE_ONLY,
				-- #if AFTER CATA
				sym = {{"sub", "common_recipes_vendor", 46359}},	-- Punra <Blacksmithing Supplies>
				-- #endif
			}),
			n(5189, {	-- Thrumn <Tabard Vendor>
				coord = { 38.0, 63.0, THUNDER_BLUFF },
				sym = { {"sub", "common_vendor", 5188} },	-- Garyl <Tabard Vendor>
				races = HORDE_ONLY,
			}),
		}),
		-- #if NOT ANYCLASSIC
		-- CRIEVE NOTE: I'm going to solve this a different way eventually.
		o(207323, {	-- Warchief's Command Board
			coord = { 42.6, 57.4, THUNDER_BLUFF },
			timeline = { ADDED_4_0_1 },
			sym = WARCHIEFS_COMMAND_BOARD_SYMLINK,
			races = HORDE_ONLY,
			skipFill = true,
		}),
		-- #endif
	},
});
