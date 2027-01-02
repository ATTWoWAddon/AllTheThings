---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local THIS_QUEST_GETS_MARKED_AS_COMPLETED_WHEN_YOU_4D67F_DESCRIPTION = createLocalizationString({
	readable = "This quest gets marked as completed when you complete the quest 'Rest and Relaxation' (...",
	constant = "THIS_QUEST_GETS_MARKED_AS_COMPLETED_WHEN_YOU_4D67F_DESCRIPTION",
	export = true,
	text = {
		en = "This quest gets marked as completed when you complete the quest 'Rest and Relaxation' (37112).",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "当你完成“休息和放松”（37112）任务后，此任务会被标记为已完成。",
		-- TODO: tw = "",
	},
});
local FOUND_COMMONLY_AROUND_THE_SMALL_FARMHOUSE_SW_OF_DESCRIPTION = createLocalizationString({
	readable = "Found commonly around the small farmhouse SW of Northshire and on Sunstrider Isle.",
	constant = "FOUND_COMMONLY_AROUND_THE_SMALL_FARMHOUSE_SW_OF_DESCRIPTION",
	export = true,
	text = {
		en = "Found commonly around the small farmhouse SW of Northshire and on Sunstrider Isle.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "常见于北郡西南方的小农舍周围以及逐日岛。",
		-- TODO: tw = "",
	},
});
local THIS_QUEST_IS_AVAILABLE_TO_HUMANS_UPON_REACHING_DESCRIPTION = createLocalizationString({
	readable = "This quest is available to Humans upon reaching level 10.",
	constant = "THIS_QUEST_IS_AVAILABLE_TO_HUMANS_UPON_REACHING_DESCRIPTION",
	export = true,
	text = {
		en = "This quest is available to Humans upon reaching level 10.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "人类达到10级后可接取此任务。",
		-- TODO: tw = "",
	},
});
local THIS_QUEST_IS_AVAILABLE_TO_HUMANS_UPON_REACHING_9BFA0_DESCRIPTION = createLocalizationString({
	readable = "This quest is available to Humans upon reaching level 20.",
	constant = "THIS_QUEST_IS_AVAILABLE_TO_HUMANS_UPON_REACHING_9BFA0_DESCRIPTION",
	export = true,
	text = {
		en = "This quest is available to Humans upon reaching level 20.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "人类达到20级后可接取此任务。",
		-- TODO: tw = "",
	},
});
local THE_PAMPHLET_THAT_STARTS_THIS_QUEST_IS_SENT_C627F_DESCRIPTION = createLocalizationString({
	readable = "The pamphlet that starts this quest is sent to Humans in their Mailbox upon reaching th...",
	constant = "THE_PAMPHLET_THAT_STARTS_THIS_QUEST_IS_SENT_C627F_DESCRIPTION",
	export = true,
	text = {
		en = "The pamphlet that starts this quest is sent to Humans in their Mailbox upon reaching the specified level.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "开启此任务的小册子会在人类达到指定等级时发送到其邮箱。",
		-- TODO: tw = "",
	},
});

maproot(EASTERN_KINGDOMS, ELWYNN_FOREST, {
	lore = "Elwynn Forest is the starting zone for Human characters. It is a lush valley with farmers and loggers, with Stormwind City at its center. The mines are infested by kobolds and the farmlands have been taken over by the Defias.",
	icon =
		-- #if CLASSIC_ANNIVERSARY
		132261,	-- Ability_Mount_RidingHorse
		-- #else
		236761,
		-- #endif
	-- #if AFTER CATA
	maps = {
		38,	-- Fargodeep Mine Lv1
		39,	-- Fargodeep Mine Lv2
		40,	-- Jasperlode Mine
	},
	-- #endif
	groups = {
		m(NORTHSHIRE_VALLEY, {
			lore = "Northshire was the pride of Stormwind's vineyards until recently when Defias bandits drove off the farmers and occupied the farm and fields. This is where the human starting area is located, though the serene valley is visited by adventurers from all over the world.",
			icon =
				-- #if CLASSIC_ANNIVERSARY
				134167,	-- INV_Misc_Head_Human_02
				-- #else
				236447,
				-- #endif
			-- #if BEFORE MOP
			zoneTextAreaIDs = {
				9,	-- Northshire Valley
				59,	-- Northshire Vineyards
				24,	-- Northshire Abbey
				34,	-- Echo Ridge Mine
			},
			-- #endif
			groups = {
				n(QUESTS, {
					q(783, {	-- A Threat Within
						qg = 823,	-- Deputy Willem
						coord = { 48.1, 42.9, ELWYNN_FOREST },
						timeline = { REMOVED_4_0_3 },
						races = ALLIANCE_ONLY,
					}),
					q(28762, {	-- Beating Them Back!
						qg = 197,	-- Marshal McBride
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.1, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.2, 42.1, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { PALADIN },
						_drop = { "g" },	-- API returns all 4 armor classes, despite these quests being class-restricted
						groups = {
							objective(1, {	-- 0/6 Blackrock Worg slain
								provider = { "n", 49871 },	-- Blackrock Worg
							}),
							i(57255),	-- Worg Handler's Gloves
						},
					}),
					q(29078, {	-- Beating Them Back!
						qg = 197,	-- Marshal McBride
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.1, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.2, 42.1, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_6 },
						races = exclude({ DRACTHYR_ALLIANCE, HUMAN, MECHAGNOME }, ALLIANCE_ONLY),
						groups = {
							objective(1, {	-- 0/6 Blackrock Worg slain
								provider = { "n", 49871 },	-- Blackrock Worg
							}),
							i(131899, {	-- Chaser's Belt
								timeline = { ADDED_7_0_3 },
							}),
							i(57253, {	-- Northshire Abbot's Cinch
								timeline = { ADDED_4_0_3 },
							}),
							i(118532, {	-- Runner's Belt
								timeline = { ADDED_6_0_2 },
							}),
							i(57254, {	-- Runner's Boots
								timeline = { ADDED_4_0_3, REMOVED_4_0_3 },	-- They were available at some point, but not sure when removed.
							}),
							i(57255, {	-- Worg Handler's Gloves
								timeline = { ADDED_4_0_3 },
							}),
						},
					}),
					q(28767, {	-- Beating Them Back!
						qg = 197,	-- Marshal McBride
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.1, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.2, 42.1, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { HUNTER },
						_drop = { "g" },	-- API returns all 4 armor classes, despite these quests being class-restricted
						groups = {
							objective(1, {	-- 0/6 Blackrock Worg slain
								provider = { "n", 49871 },	-- Blackrock Worg
							}),
							i(131899, {	-- Chaser's Belt
								timeline = { ADDED_7_0_3 },
							}),
							i(57254, {	-- Runner's Boots
								timeline = { REMOVED_4_0_3 },	-- They were available at some point, but not sure when removed.
							}),
						},
					}),
					q(28766, {	-- Beating Them Back!
						qg = 197,	-- Marshal McBride
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.1, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.2, 42.1, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { WARRIOR },
						_drop = { "g" },	-- API returns all 4 armor classes, despite these quests being class-restricted
						groups = {
							objective(1, {	-- 0/6 Blackrock Worg slain
								provider = { "n", 49871 },	-- Blackrock Worg
							}),
							i(57255),	-- Worg Handler's Gloves
						},
					}),
					q(28763, {	-- Beating Them Back!
						qg = 197,	-- Marshal McBride
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.1, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.2, 42.1, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { PRIEST },
						_drop = { "g" },	-- API returns all 4 armor classes, despite these quests being class-restricted
						groups = {
							objective(1, {	-- 0/6 Blackrock Worg slain
								provider = { "n", 49871 },	-- Blackrock Worg
							}),
							i(57253),	-- Northshire Abbot's Cinch
						},
					}),
					q(28764, {	-- Beating Them Back!
						qg = 197,	-- Marshal McBride
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.1, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.2, 42.1, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { ROGUE },
						_drop = { "g" },	-- API returns all 4 armor classes, despite these quests being class-restricted
						groups = {
							objective(1, {	-- 0/6 Blackrock Worg slain
								provider = { "n", 49871 },	-- Blackrock Worg
							}),
							i(118532, {	-- Runner's Belt
								timeline = { ADDED_6_0_2 },
							}),
							i(57254, {	-- Runner's Boots
								timeline = { REMOVED_4_0_3 },	-- They were available at some point, but not sure when removed.
							}),
						},
					}),
					q(28757, {	-- Beating Them Back!
						qg = 197,	-- Marshal McBride
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.1, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.2, 42.1, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { MAGE },
						_drop = { "g" },	-- API returns all 4 armor classes, despite these quests being class-restricted
						groups = {
							objective(1, {	-- 0/6 Blackrock Worg slain
								provider = { "n", 49871 },	-- Blackrock Worg
							}),
							i(57253),	-- Northshire Abbot's Cinch
						},
					}),
					q(28765, {	-- Beating Them Back!
						qg = 197,	-- Marshal McBride
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.1, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.2, 42.1, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { WARLOCK },
						_drop = { "g" },	-- API returns all 4 armor classes, despite these quests being class-restricted
						groups = {
							objective(1, {	-- 0/6 Blackrock Worg slain
								provider = { "n", 49871 },	-- Blackrock Worg
							}),
							i(57253),	-- Northshire Abbot's Cinch
						},
					}),
					q(31139, {	-- Beating Them Back!
						qg = 197,	-- Marshal McBride
						coord = { 33.5, 53.0, NORTHSHIRE_VALLEY },
						timeline = { ADDED_5_0_4 },
						races = { HUMAN, KULTIRAN },
						classes = { DEATHKNIGHT, DRUID, MONK },
						_drop = { "g" },	-- API returns all 4 armor classes, despite these quests being class-restricted
						groups = {
							objective(1, {	-- 0/6 Blackrock Worg slain
								provider = { "n", 49871 },	-- Blackrock Worg
							}),
							i(118532, {	-- Runner's Belt
								timeline = { ADDED_6_0_2 },
							}),
							i(57254, {	-- Runner's Boots
								timeline = { ADDED_4_0_3, REMOVED_6_0_2 },	-- They were available at some point, but not sure when removed.
							}),
						},
					}),
					q(26389, {	-- Blackrock Invasion
						sourceQuests = {
							28819,	-- The Rear is Clear (human paladin)
							28822,	-- The Rear is Clear (human warlock)
							-- #if AFTER MOP
							31145,	-- The Rear is Clear (human monk)
							-- #endif
							28821,	-- The Rear is Clear (human rogue)
							28817,	-- The Rear is Clear (human hunter)
							28823,	-- The Rear is Clear (human warrior)
							28820,	-- The Rear is Clear (human priest)
							28818,	-- The Rear is Clear (human mage)
							29083,	-- The Rear is Clear (non-human)
						},
						qg = 197,	-- Marshal McBride
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.1, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.2, 42.1, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = exclude({ DRACTHYR_ALLIANCE, MECHAGNOME }, ALLIANCE_ONLY),
						groups = {
							objective(1, {	-- 0/8 Blackrock Orc Weapon
								provider = { "i", 58361 },	-- Blackrock Orc Weapon (QI!)
								cr = 42937,	-- Blackrock Invader
							}),
							-- #if BEFORE 5.0.4
							-- CRIEVE NOTE: Not sure at which patch, but these were moved to Ending the Invasion
							-- The shortsword was lost forever.
							i(133699, {	-- Militia Dagger
								timeline = { ADDED_7_0_3 },
							}),
							i(2224, {	-- Militia Dagger
								timeline = { REMOVED_7_0_3 },
								-- CRIEVE NOTE: Not sure at which patch, but the dagger was lost forever.
							}),
							i(5580),	-- Militia Hammer
							i(1161, {	-- Militia Shortsword
								timeline = { REMOVED_7_3_5 },
							}),
							i(5579),	-- Militia Warhammer
							i(1159, {	-- Militia Quarterstaff
								timeline = { REMOVED_7_3_5 },
							}),
							i(85575, {	-- Peacebringer's Staff
								timeline = { CREATED_5_0_4, ADDED_7_3_5 },
								-- At some point this staff replaced the other one.
							}),
							-- #endif
						},
					}),
					q(6, {	-- Bounty on Garrick Padfoot
						sourceQuest = 18,	-- Brotherhood of Thieves
						qg = 823,	-- Deputy Willem
						coord = { 48.1, 42.9, ELWYNN_FOREST },
						timeline = { REMOVED_4_0_3 },
						races = ALLIANCE_ONLY,
						lvl = 2,
						groups = {
							objective(1, {	-- 0/1 Garrick's Head
								provider = { "i", 182 },	-- Garrick's Head (QI!)
								coord = { 57.4, 48.6, ELWYNN_FOREST },
								cr = 103,	-- Garrick Padfoot
							}),
							i(6076),	-- Tapered Pants
							i(60),	-- Layered Tunic
							i(3070),	-- Ensign Cloak
						},
					}),
					q(18, {	-- Brotherhood of Thieves
						qg = 823,	-- Deputy Willem
						coord = { 48.2, 42.8, ELWYNN_FOREST },
						timeline = { REMOVED_4_0_3 },
						races = ALLIANCE_ONLY,
						lvl = 2,
						groups = {
							objective(1, {	-- 0/12 Red Burlap Bandana
								provider = { "i", 752 },	-- Red Burlap Bandana (QI!)
								cr = 38,	-- Defias Thug
							}),
							i(2224, {	-- Militia Dagger
								timeline = { REMOVED_7_3_5 },
								-- CRIEVE NOTE: Not sure at which patch, but the dagger was lost forever.
							}),
							i(5580),	-- Militia Hammer
							i(1161, {	-- Militia Shortsword
								timeline = { REMOVED_7_3_5 },
								-- CRIEVE NOTE: Not sure at which patch, but the shortsword was lost forever.
							}),
							i(5579),	-- Militia Warhammer
							i(1159),	-- Militia Quarterstaff
						},
					}),
					q(31141, {	-- Calligraphed Letter
						qg = 197,	-- Marshal McBride
						qi = 85160,	-- Calligraphed Letter (PQI!)
						coord = { 33.5, 53.0, NORTHSHIRE_VALLEY },
						timeline = { ADDED_5_0_4, REMOVED_7_0_3 },
						races = { HUMAN },
						classes = { MONK },
					}),
					q(26913, {	-- Charging into Battle (Human)
						sourceQuest = 3100,	-- Simple Letter
						qg = 911,	-- Llane Beshere <Warrior Trainer>
						coords = {
							-- #if AFTER MOP
							{ 40.9, 53.8, NORTHSHIRE_VALLEY },
							-- #else
							{ 50.2, 42.3, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3, REMOVED_7_0_3 },
						races = { HUMAN },
						classes = { WARRIOR },
						groups = {
							-- #if BEFORE MOP
							objective(1, {	-- Practice Charge
								provider = { "n", 44548 },	-- Training Dummy
							}),
							-- #else
							objective(2, {	-- 0/1 Practice Charge
								provider = { "n", 44548 },	-- Training Dummy
							}),
							-- #endif
						},
					}),
					q(3101, {	-- Consecrated Letter
						sourceQuest = 7,	-- Kobold Camp Cleanup
						qg = 197,	-- Marshal McBride
						qi = 9570,	-- Consecrated Letter (PQI!)
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.0, NORTHSHIRE_VALLEY },
							-- #elseif AFTER CATA
							{ 48.2, 42.1, ELWYNN_FOREST },
							-- #else
							{ 48.9, 41.6, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { REMOVED_7_0_3 },
						classes = { PALADIN },
						races = { HUMAN },
					}),
					q(5261, {	-- Eagan Peltskinner
						sourceQuest = 783,	-- A Threat Within
						qg = 823,	-- Deputy Willem
						coord = { 48.17, 42.94, ELWYNN_FOREST },
						timeline = { REMOVED_4_0_3 },
						races = ALLIANCE_ONLY,
						isBreadcrumb = true,
					}),
					q(3102, {	-- Encrypted Letter
						sourceQuest = 7,	-- Kobold Camp Cleanup
						qg = 197,	-- Marshal McBride
						qi = 9555,	-- Encrypted Letter (PQI!)
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.0, NORTHSHIRE_VALLEY },
							-- #elseif AFTER CATA
							{ 48.2, 42.1, ELWYNN_FOREST },
							-- #else
							{ 48.9, 41.6, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { REMOVED_7_0_3 },
						races = { HUMAN },
						classes = { ROGUE },
					}),
					q(26390, {	-- Ending the Invasion!
						sourceQuest = 26389,	-- Blackrock Invasion
						qg = 197,	-- Marshal McBride
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.1, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.0, 42.0, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = exclude({ DRACTHYR_ALLIANCE, MECHAGNOME }, ALLIANCE_ONLY),
						groups = {
							objective(1, {	-- 0/1 Kurtok the Slayer slain
								provider = { "n", 42938 },	-- Kurtok the Slayer
							}),
							i(57393),	-- Abbey Defender's Crossbow
							-- #if AFTER 5.0.4
							-- CRIEVE NOTE: Not sure at which patch, but these were moved from Blackrock Invasion.
							-- They ended up replacing the Mitts + Wand.
							i(133699, {	-- Militia Dagger
								timeline = { ADDED_7_0_3 },
							}),
							i(5580),	-- Militia Hammer
							i(5579),	-- Militia Warhammer
							i(85575, {	-- Peacebringer's Staff
								timeline = { ADDED_5_0_4 },
							}),
							-- #endif
							-- CRIEVE NOTE: The following two items were replaced with the above items.
							i(57394, {	-- Long Lost Wand
								timeline = { REMOVED_7_3_5 },
							}),
							i(248621, {	-- Stormwind Arched Trellis (DECOR!)
								timeline = { ADDED_11_2_7 },
							}),
							i(57392, {	-- Willem's Mitts
								timeline = { REMOVED_7_3_5 },
							}),
						},
					}),
					q(26910, {	-- Etched Letter
						sourceQuest = 7,	-- Kobold Camp Cleanup
						qg = 197,	-- Marshal McBride
						qi = 60677,	-- Etched Letter (PQI!)
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.0, NORTHSHIRE_VALLEY },
							-- #elseif AFTER CATA
							{ 48.2, 42.1, ELWYNN_FOREST },
							-- #else
							{ 48.9, 41.6, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3, REMOVED_7_0_3 },
						races = { HUMAN },
						classes = { HUNTER },
					}),
					q(26391, {	-- Extinguishing Hope
						sourceQuests = {
							28819,	-- The Rear is Clear (human paladin)
							28822,	-- The Rear is Clear (human warlock)
							-- #if AFTER MOP
							31145,	-- The Rear is Clear (human monk)
							-- #endif
							28821,	-- The Rear is Clear (human rogue)
							28817,	-- The Rear is Clear (human hunter)
							28823,	-- The Rear is Clear (human warrior)
							28820,	-- The Rear is Clear (human priest)
							28818,	-- The Rear is Clear (human mage)
							29083,	-- The Rear is Clear (non-human)
						},
						qg = 9296,	-- Milly Osworth
						coords = {
							-- #if AFTER MOP
							{ 33.4, 54.7, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.0, 42.6, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = exclude({ DRACTHYR_ALLIANCE, MECHAGNOME }, ALLIANCE_ONLY),
						groups = {
							objective(1, {	-- 0/8 Vineyard Fire Extinguished
								provider = { "i", 58362 },	-- Milly's Fire Extinguisher (PQI!)
							}),
							i(57247),	-- Grape-Picking Sack
							i(11475),	-- Wine-stained Cloak
						},
					}),
					q(28811, {	-- Fear No Evil
						sourceQuest = 28787,	-- Join the Battle!
						qg = 951,	-- Brother Paxton
						qi = 65733,	-- Paxton's Prayer Book (PQI!)
						coords = {
							-- #if AFTER MOP
							{ 34.8, 38.3, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.6, 38.0, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { ROGUE },
						_drop = { "g" },	-- API returns all 4 armor classes, despite these quests being class-restricted
						groups = {
							objective(1, {	-- 0/4 Injured Soldier Revived
								providers = {
									{ "n", 50047 },	-- Injured Stormwind Infantry
								},
							}),
							i(57257),	-- Borderlands Bracers
						},
					}),
					q(28812, {	-- Fear No Evil
						sourceQuest = 28788,	-- Join the Battle!
						qg = 951,	-- Brother Paxton
						qi = 65733,	-- Paxton's Prayer Book (PQI!)
						coords = {
							-- #if AFTER MOP
							{ 34.8, 38.3, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.6, 38.0, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { WARLOCK },
						_drop = { "g" },	-- API returns all 4 armor classes, despite these quests being class-restricted
						groups = {
							objective(1, {	-- 0/4 Injured Soldier Revived
								providers = {
									{ "n", 50047 },	-- Injured Stormwind Infantry
								},
							}),
							i(57256),	-- Northshire Abbot's Shoes
						},
					}),
					q(28810, {	-- Fear No Evil
						sourceQuest = 28786,	-- Join the Battle!
						qg = 951,	-- Brother Paxton
						qi = 65733,	-- Paxton's Prayer Book (PQI!)
						coords = {
							-- #if AFTER MOP
							{ 34.8, 38.3, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.6, 38.0, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { PRIEST },
						_drop = { "g" },	-- API returns all 4 armor classes, despite these quests being class-restricted
						groups = {
							objective(1, {	-- 0/4 Injured Soldier Revived
								providers = {
									{ "n", 50047 },	-- Injured Stormwind Infantry
								},
							}),
							i(57256),	-- Northshire Abbot's Shoes
						},
					}),
					q(28813, {	-- Fear No Evil
						sourceQuest = 28789,	-- Join the Battle!
						qg = 951,	-- Brother Paxton
						qi = 65733,	-- Paxton's Prayer Book (PQI!)
						coords = {
							-- #if AFTER MOP
							{ 34.8, 38.3, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.6, 38.0, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { WARRIOR },
						_drop = { "g" },	-- API returns all 4 armor classes, despite these quests being class-restricted
						groups = {
							objective(1, {	-- 0/4 Injured Soldier Revived
								providers = {
									{ "n", 50047 },	-- Injured Stormwind Infantry
								},
							}),
							i(57258),	-- Wolf Hunter's Vest
						},
					}),
					q(28806, {	-- Fear No Evil
						sourceQuest = 28780,	-- Join the Battle!
						qg = 951,	-- Brother Paxton
						qi = 65733,	-- Paxton's Prayer Book (PQI!)
						coords = {
							-- #if AFTER MOP
							{ 34.8, 38.3, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.6, 38.0, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { HUNTER },
						_drop = { "g" },	-- API returns all 4 armor classes, despite these quests being class-restricted
						groups = {
							objective(1, {	-- 0/4 Injured Soldier Revived
								providers = {
									{ "n", 50047 },	-- Injured Stormwind Infantry
								},
							}),
							i(131874, {	-- Light Gleaming Bracers
								timeline = { ADDED_7_0_3 },
							}),
						},
					}),
					q(28808, {	-- Fear No Evil
						sourceQuest = 28784,	-- Join the Battle!
						qg = 951,	-- Brother Paxton
						qi = 65733,	-- Paxton's Prayer Book (PQI!)
						coords = {
							-- #if AFTER MOP
							{ 34.8, 38.3, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.6, 38.0, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { MAGE },
						_drop = { "g" },	-- API returns all 4 armor classes, despite these quests being class-restricted
						groups = {
							objective(1, {	-- 0/4 Injured Soldier Revived
								providers = {
									{ "n", 50047 },	-- Injured Stormwind Infantry
								},
							}),
							i(57256),	-- Northshire Abbot's Shoes
						},
					}),
					q(28809, {	-- Fear No Evil
						sourceQuest = 28785,	-- Join the Battle!
						qg = 951,	-- Brother Paxton
						qi = 65733,	-- Paxton's Prayer Book (PQI!)
						coords = {
							-- #if AFTER MOP
							{ 34.8, 38.3, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.6, 38.0, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { PALADIN },
						_drop = { "g" },	-- API returns all 4 armor classes, despite these quests being class-restricted
						groups = {
							objective(1, {	-- 0/4 Injured Soldier Revived
								providers = {
									{ "n", 50047 },	-- Injured Stormwind Infantry
								},
							}),
							i(57258),	-- Wolf Hunter's Vest
						},
					}),
					q(29082, {	-- Fear No Evil
						sourceQuest = 29080,	-- Join the Battle!
						qg = 951,	-- Brother Paxton
						qi = 65733,	-- Paxton's Prayer Book (PQI!)
						coords = {
							-- #if AFTER MOP
							{ 34.8, 38.3, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.6, 38.0, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_6 },
						races = exclude({ DRACTHYR_ALLIANCE, HUMAN, KULTIRAN, MECHAGNOME }, ALLIANCE_ONLY),
						groups = {
							objective(1, {	-- 0/4 Injured Soldier Revived
								providers = {
									{ "n", 50047 },	-- Injured Stormwind Infantry
								},
							}),
							i(57257, {	-- Borderlands Bracers
								timeline = { ADDED_4_0_3 },
							}),
							i(131874, {	-- Light Gleaming Bracers
								timeline = { ADDED_7_0_3 },
							}),
							i(57256, {	-- Northshire Abbot's Shoes
								timeline = { ADDED_4_0_3 },
							}),
							i(57258, {	-- Wolf Hunter's Vest
								timeline = { ADDED_4_0_3 },
							}),
						},
					}),
					q(63447, {	-- Fear No Evil
						sourceQuest = 29080,	-- Join the Battle
						qg = 951,	-- Brother Paxton
						qi = 65733,	-- Paxton's Prayer Book (PQI!)
						coords = {
							-- #if AFTER MOP
							{ 34.8, 38.3, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.6, 38.0, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_9_0_5 },
						races = { KULTIRAN },
						groups = {
							objective(1, {	-- 0/4 Injured Soldier Revived
								providers = {
									{ "n", 50047 },	-- Injured Stormwind Infantry
								},
							}),
							i(57257, {	-- Borderlands Bracers
								timeline = { ADDED_4_0_3 },
							}),
							i(131874, {	-- Light Gleaming Bracers
								timeline = { ADDED_7_0_3 },
							}),
							i(57256, {	-- Northshire Abbot's Shoes
								timeline = { ADDED_4_0_3 },
							}),
							i(57258, {	-- Wolf Hunter's Vest
								timeline = { ADDED_4_0_3 },
							}),
						},
					}),
					q(3104, {	-- Glyphic Letter
						sourceQuest = 7,	-- Kobold Camp Cleanup
						qg = 197,	-- Marshal McBride
						qi = 9571,	-- Glyphic Letter (PQI!)
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.0, NORTHSHIRE_VALLEY },
							-- #elseif AFTER CATA
							{ 48.2, 42.1, ELWYNN_FOREST },
							-- #else
							{ 48.9, 41.6, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { REMOVED_7_0_3 },
						races = { HUMAN },
						classes = { MAGE },
					}),
					q(3905, {	-- Grape Manifest
						sourceQuest = 3904,	-- Milly's Harvest
						qg = 9296,	-- Milly Osworth
						qi = 11125,	-- Grape Manifest (PQI!)
						coord = { 50.7, 39.3, ELWYNN_FOREST },
						timeline = { REMOVED_4_0_3 },
						races = ALLIANCE_ONLY,
						lvl = 2,
						groups = {
							i(2690),	-- Latched Belt
							i(11475),	-- Wine-stained Cloak
						},
					}),
					q(3103, {	-- Hallowed Letter
						sourceQuest = 7,	-- Kobold Camp Cleanup
						qg = 197,	-- Marshal McBride
						qi = 9548,	-- Hallowed Letter (PQI!)
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.0, NORTHSHIRE_VALLEY },
							-- #elseif AFTER CATA
							{ 48.0, 42.0, ELWYNN_FOREST },
							-- #else
							{ 48.9, 41.6, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { REMOVED_7_0_3 },
						races = { HUMAN },
						classes = { PRIEST },
					}),
					q(26919, {	-- Healing the Wounded [Cata] / Learning the Word [MoP+] (Human)
						sourceQuest = 3103,	-- Hallowed Letter
						qg = 375,	-- Priestess Anetta <Priest Trainer>
						coords = {
							-- #if AFTER MOP
							{ 39.3, 43.8, NORTHSHIRE_VALLEY },
							-- #else
							{ 49.8, 39.5, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3, REMOVED_7_0_3 },
						races = { HUMAN },
						classes = { PRIEST },
						groups = {
							-- #if BEFORE MOP
							objective(1, {	-- Heal Wounded Trainee
								provider = { "n", 44564 },	-- Wounded Trainee
							}),
							-- #else
							objective(2, {	-- 0/5 Practice Shadow Word: Pain
								provider = { "n", 44548 },	-- Training Dummy
							}),
							-- #endif
						},
					}),
					q(26914, {	-- Immolation [Cata] / Corruption [MoP+] (Human)
						sourceQuest = 3105,	-- Tainted Letter
						qg = 459,	-- Drusilla La Salle <Warlock Trainer>
						coords = {
							-- #if AFTER MOP
							{ 39.5, 55.1, NORTHSHIRE_VALLEY },
							-- #else
							{ 49.9, 42.7, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3, REMOVED_7_0_3 },
						races = { HUMAN },
						classes = { WARLOCK },
						groups = {
							-- #if BEFORE MOP
							objective(1, {	-- Practice Immolation
								provider = { "n", 44548 },	-- Training Dummy
							}),
							-- #else
							objective(2, {	-- 0/5 Practice Corruption
								provider = { "n", 44548 },	-- Training Dummy
							}),
							-- #endif
						},
					}),
					q(5623, {	-- In Favor of the Light
						qg = 375,	-- Priestess Anetta <Priest Trainer>
						coord = { 49.8, 39.6, ELWYNN_FOREST },
						timeline = { REMOVED_4_0_3 },
						races = { HUMAN },
						classes = { PRIEST },
						isBreadcrumb = true,
						lvl = 5,
					}),
					q(345, {	-- Ink Supplies
						sourceQuest = 344,	-- Brother Paxton (quest in Stormwind)
						qg = 951,	-- Brother Paxton
						coord = { 49.6, 40.4, ELWYNN_FOREST },
						timeline = { REMOVED_4_0_3 },
						races = ALLIANCE_ONLY,
						lvl = 20,
					}),
					q(15, {	-- Investigate Echo Ridge
						sourceQuest = 7,	-- Kobold Camp Cleanup
						qg = 197,	-- Marshal McBride
						coord = { 48.9, 41.6, ELWYNN_FOREST },
						timeline = { REMOVED_4_0_3 },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/10 Kobold Worker
								provider = { "n", 257 },	-- Kobold Worker
							}),
						},
					}),
					q(29080, {	-- Join the Battle!
						sourceQuest = 29079,	-- Lions for Lambs
						qg = 197,	-- Marshal McBride
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.1, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.0, 42.0, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_6 },
						races = exclude({ DRACTHYR_ALLIANCE, HUMAN, MECHAGNOME }, ALLIANCE_ONLY),
					}),
					q(28789, {	-- Join the Battle!
						sourceQuest = 28774,	-- Lions for Lambs
						qg = 197,	-- Marshal McBride
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.1, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.0, 42.0, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { WARRIOR },
					}),
					q(28786, {	-- Join the Battle!
						sourceQuest = 28771,	-- Lions for Lambs
						qg = 197,	-- Marshal McBride
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.1, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.2, 42.1, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { PRIEST },
					}),
					q(28785, {	-- Join the Battle!
						sourceQuest = 28770,	-- Lions for Lambs
						qg = 197,	-- Marshal McBride
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.1, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.0, 42.0, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { PALADIN },
					}),
					q(28787, {	-- Join the Battle!
						sourceQuest = 28772,	-- Lions for Lambs
						qg = 197,	-- Marshal McBride
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.1, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.2, 42.1, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { ROGUE },
					}),
					q(28784, {	-- Join the Battle!
						sourceQuest = 28769,	-- Lions for Lambs
						qg = 197,	-- Marshal McBride
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.1, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.2, 42.1, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { MAGE },
					}),
					q(28780, {	-- Join the Battle!
						sourceQuest = 28759,	-- Lions for Lambs
						qg = 197,	-- Marshal McBride
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.1, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.2, 42.1, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { HUNTER },
					}),
					q(28788, {	-- Join the Battle!
						sourceQuest = 28773,	-- Lions for Lambs
						qg = 197,	-- Marshal McBride
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.1, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.2, 42.1, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { WARLOCK },
					}),
					q(31143, {	-- Join the Battle!
						sourceQuest = 31140,	-- Lions for Lambs
						qg = 197,	-- Marshal McBride
						coord = { 33.5, 53.1, NORTHSHIRE_VALLEY },
						timeline = { ADDED_5_0_4 },
						races = { HUMAN, KULTIRAN },
						classes = { DRUID, MONK },
					}),
					q(7, {	-- Kobold Camp Cleanup
						qg = 197,	-- Marshal McBride
						coord = { 48.9, 41.6, ELWYNN_FOREST },
						timeline = { REMOVED_4_0_3 },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/10 Kobold Vermin
								provider = { "n", 6 },	-- Kobold Vermin
							}),
						},
					}),

					q(28771, {	-- Lions for Lambs
						sourceQuest = 28763,	-- Beating Them Back!
						qg = 197,	-- Marshal McBride
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.1, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.0, 42.0, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { PRIEST },
						_drop = { "g" },	-- API returns all 4 armor classes, despite these quests being class-restricted
						groups = {
							objective(1, {	-- 0/8 Blackrock Spy slain
								provider = { "n", 49874 },	-- Blackrock Spy
							}),
							i(57386),	-- Northshire Abbot's Robe
						},
					}),
					q(28772, {	-- Lions for Lambs
						sourceQuest = 28764,	-- Beating Them Back!
						qg = 197,	-- Marshal McBride
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.1, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.0, 42.0, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { ROGUE },
						_drop = { "g" },	-- API returns all 4 armor classes, despite these quests being class-restricted
						groups = {
							objective(1, {	-- 0/8 Blackrock Spy slain
								provider = { "n", 49874 },	-- Blackrock Spy
							}),
							i(57387),	-- Spymaster's Legs
						},
					}),
					q(28773, {	-- Lions for Lambs
						sourceQuest = 28765,	-- Beating Them Back!
						qg = 197,	-- Marshal McBride
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.1, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.0, 42.0, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { WARLOCK },
						_drop = { "g" },	-- API returns all 4 armor classes, despite these quests being class-restricted
						groups = {
							objective(1, {	-- 0/8 Blackrock Spy slain
								provider = { "n", 49874 },	-- Blackrock Spy
							}),
							i(57386),	-- Northshire Abbot's Robe
						},
					}),
					q(28774, {	-- Lions for Lambs
						sourceQuest = 28766,	-- Beating Them Back!
						qg = 197,	-- Marshal McBride
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.1, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.2, 42.1, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { WARRIOR },
						_drop = { "g" },	-- API returns all 4 armor classes, despite these quests being class-restricted
						groups = {
							objective(1, {	-- 0/8 Blackrock Spy slain
								provider = { "n", 49874 },	-- Blackrock Spy
							}),
							i(57388),	-- Stormwind Infantry Belt
						},
					}),
					q(28759, {	-- Lions for Lambs
						sourceQuest = 28767,	-- Beating Them Back
						qg = 197,	-- Marshal McBride
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.1, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.2, 42.1, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { HUNTER },
						_drop = { "g" },	-- API returns all 4 armor classes, despite these quests being class-restricted
						groups = {
							objective(1, {	-- 0/8 Blackrock Spy slain
								provider = { "n", 49874 },	-- Blackrock Spy
							}),
							i(131875, {	-- Spy Dispatchers Greaves
								timeline = { ADDED_7_0_3 },
							}),
						},
					}),
					q(29079, {	-- Lions for Lambs
						sourceQuest = 29078,	-- Beating Them Back!
						qg = 197,	-- Marshal McBride
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.1, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.0, 42.0, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_6 },
						races = exclude({ DRACTHYR_ALLIANCE, HUMAN, MECHAGNOME }, ALLIANCE_ONLY),
						groups = {
							objective(1, {	-- 0/8 Blackrock Spy slain
								provider = { "n", 49874 },	-- Blackrock Spy
							}),
							i(57386, {	-- Northshire Abbot's Robe
								timeline = { ADDED_4_0_3 },
							}),
							i(131875, {	-- Spy Dispatchers Greaves
								timeline = { ADDED_7_0_3 },
							}),
							i(57387, {	-- Spymaster's Legs
								timeline = { ADDED_4_0_3 },
							}),
							i(57388, {	-- Stormwind Infantry Belt
								timeline = { ADDED_4_0_3 },
							}),
						},
					}),
					q(31140, {	-- Lions for Lambs
						sourceQuest = 31139,	-- Beating Them Back!
						qg = 197,	-- Marshal McBride
						coord = { 33.5, 53.0, NORTHSHIRE_VALLEY },
						timeline = { ADDED_5_0_4 },
						races = { HUMAN, KULTIRAN },
						classes = { DEATHKNIGHT, DRUID, MONK },
						_drop = { "g" },	-- API returns all 4 armor classes, despite these quests being class-restricted
						groups = {
							objective(1, {	-- 0/8 Blackrock Spy slain
								provider = { "n", 49874 },	-- Blackrock Spy
							}),
							i(57387),	-- Spymaster's Legs
						},
					}),
					q(28769, {	-- Lions for Lambs
						sourceQuest = 28757,	-- Beating Them Back!
						qg = 197,	-- Marshal McBride
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.1, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.2, 42.1, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { MAGE },
						_drop = { "g" },	-- API returns all 4 armor classes, despite these quests being class-restricted
						groups = {
							objective(1, {	-- 0/8 Blackrock Spy slain
								provider = { "n", 49874 },	-- Blackrock Spy
							}),
							i(57386),	-- Northshire Abbot's Robe
						},
					}),
					q(28770, {	-- Lions for Lambs
						sourceQuest = 28762,	-- Beating Them Back!
						qg = 197,	-- Marshal McBride
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.1, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.2, 42.1, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { PALADIN },
						_drop = { "g" },	-- API returns all 4 armor classes, despite these quests being class-restricted
						groups = {
							objective(1, {	-- 0/8 Blackrock Spy slain
								provider = { "n", 49874 },	-- Blackrock Spy
							}),
							i(57388),	-- Stormwind Infantry Belt
						},
					}),
					q(26916, {	-- Mastering the Arcane (Human)
						sourceQuest = 3104,	-- Glyphic Letter
						qg = 198,	-- Khelden Bremen <Mage Trainer>
						coords = {
							-- #if AFTER MOP
							{ 38.8, 43.5, NORTHSHIRE_VALLEY },
							-- #else
							{ 49.7, 39.4, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3, REMOVED_7_0_3 },
						races = { HUMAN },
						classes = { MAGE },
						groups = {
							-- #if BEFORE MOP
							objective(1, {	-- Practice Casting Arcane Missiles [Cata]
								provider = { "n", 44548 },	-- Training Dummy
							}),
							-- #else
							objective(2, {	-- 0/2 Practice Frost Nova [MoP+]
								provider = { "n", 44548 },	-- Training Dummy
							}),
							-- #endif
						},
					}),
					q(3903, {	-- Milly Osworth
						sourceQuest = 18,	-- Brotherhood of Thieves
						qg = 823,	-- Deputy Willem
						coord = { 48.2, 42.8, ELWYNN_FOREST },
						timeline = { REMOVED_4_0_3 },
						races = ALLIANCE_ONLY,
						lvl = 2,
					}),
					q(3904, {	-- Milly's Harvest
						sourceQuest = 3903,	-- Milly Osworth
						qg = 9296,	-- Milly Osworth
						coord = { 50.7, 39.3, ELWYNN_FOREST },
						timeline = { REMOVED_4_0_3 },
						races = ALLIANCE_ONLY,
						lvl = 2,
						groups = {
							objective(1, {	-- 0/8 Milly's Harvest
								providers = {
									{ "o", 161557 },	-- Milly's Harvest
									{ "i",  11119 },	-- Milly's Harvest (QI!)
								},
							}),
						},
					}),
					q(31142, {	-- Palm of the Tiger
						sourceQuest = 31141,	-- Calligraphed Letter
						qg = 63258,	-- Bao <Monk Trainer>
						coord = { 41.2, 52.1, NORTHSHIRE_VALLEY },
						timeline = { ADDED_5_0_4, REMOVED_7_0_3 },
						races = { HUMAN },
						classes = { MONK },
						groups = {
							objective(2, {	-- Practice Tiger Palm
								provider = { "n", 44548 },	-- Training Dummy
							}),
						},
					}),
					q(54, {	-- Report to Goldshire
						sourceQuests = {
							-- #if AFTER CATA
							26390,	-- Ending the Invasion
							-- #else
							21,		-- Skirmish at Echo Ridge
							-- #endif
						},
						qg = 197,	-- Marshal McBride
						qi = 745,	-- Marshal McBride's Documents (PQI!)
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.0, NORTHSHIRE_VALLEY },
							-- #elseif AFTER CATA
							{ 48.0, 42.0, ELWYNN_FOREST },
							-- #else
							{ 48.9, 41.6, ELWYNN_FOREST },
							-- #endif
						},
						races = exclude({ DRACTHYR_ALLIANCE, MECHAGNOME }, ALLIANCE_ONLY),
						groups = {
							i(131876, {	-- Deputy's Chainmail
								timeline = { ADDED_7_0_3 },
							}),
							i(57390, {	-- Goldshire Heavy Jacket
								timeline = { ADDED_4_0_3 },
							}),
							i(57389, {	-- Innkeeper's Longstockings
								timeline = { ADDED_4_0_3 },
							}),
							i(248798, {	-- Northshire Barrel (DECOR!)
								timeline = { ADDED_11_2_7 },
							}),
							i(6078),	-- Pikeman Shield
							i(57391, {	-- Pikeman Trousers
								timeline = { ADDED_4_0_3 },
							}),
						},
					}),
					q(2158, {	-- Rest and Relaxation
						-- #if AFTER 6.0.2
						description = THIS_QUEST_GETS_MARKED_AS_COMPLETED_WHEN_YOU_4D67F_DESCRIPTION,
						-- #endif
						qg = 6774,	-- Falkhaan Isenstrider
						coords = {
							-- #if AFTER MOP
							{ 24.2, 73.4, NORTHSHIRE_VALLEY },
							-- #else
							{ 45.6, 47.8, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { REMOVED_6_0_2 },
						races = ALLIANCE_ONLY,
						groups = {
							i(57395, {	-- Lion's Pride Bracer
								timeline = { ADDED_4_0_3 },
							}),
							i(57396, {	-- Innkeeper's Gloves
								timeline = { ADDED_4_0_3 },
							}),
							i(132094, {	-- Proprietor's Mitts
								-- this is the only source, but it's added to a quest after the quest was removed?? what
								-- timeline = { ADDED_7_0_3 },
							}),
							i(57397, {	-- Goldshire Iron Bracer
								timeline = { ADDED_4_0_3 },
							}),
						},
					}),
					q(37112, {	-- Rest and Relaxation
						qg = 6774,	-- Falkhaan Isenstrider
						coords = {
							-- #if AFTER MOP
							{ 45.4, 49.0, ELWYNN_FOREST },
							-- #else
							{ 45.6, 47.8, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_6_0_2 },
						races = ALLIANCE_ONLY,
						groups = {
							i(57395, {	-- Lion's Pride Bracer
								timeline = { ADDED_4_0_3 },
							}),
							i(57396, {	-- Innkeeper's Gloves
								timeline = { ADDED_4_0_3 },
							}),
							i(131715, {	-- Smith's Chain Gloves
								timeline = { ADDED_7_0_3 },
							}),
							i(57397, {	-- Goldshire Iron Bracer
								timeline = { ADDED_4_0_3 },
							}),
						},
					}),
					q(346, {	-- Return to Kristoff
						sourceQuest = 347,	-- Rethban Ore (quest in Redridge Mountains)
						qg = 951,	-- Brother Paxton
						qi = 2795,	-- Book: Stresses of Iron (PQI!)
						coord = { 49.6, 40.4, ELWYNN_FOREST },
						timeline = { REMOVED_4_0_3 },
						races = ALLIANCE_ONLY,
						lvl = 20,
						groups = {
							i(6095),	-- Wandering Boots
						},
					}),
					q(3100, {	-- Simple Letter
						sourceQuest = 7,	-- Kobold Camp Cleanup
						qg = 197,	-- Marshal McBride
						qi = 9542,	-- Simple Letter (PQI!)
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.0, NORTHSHIRE_VALLEY },
							-- #elseif AFTER CATA
							{ 48.2, 42.1, ELWYNN_FOREST },
							-- #else
							{ 48.8, 41.6, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { REMOVED_7_0_3 },
						races = { HUMAN },
						classes = { WARRIOR },
					}),
					q(21, {	-- Skirmish at Echo Ridge
						sourceQuest = 15,	-- Investigate Echo Ridge
						qg = 197,	-- Marshal McBride
						coord = { 48.9, 41.6, ELWYNN_FOREST },
						timeline = { REMOVED_4_0_3 },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/12 Kobold Laborer
								provider = { "n", 80 },	-- Kobold Laborer
							}),
							i(2186),	-- Outfitter Belt
							i(2691),	-- Outfitter Boots
							i(11192),	-- Outfitter Gloves
						},
					}),
					q(3105, {	-- Tainted Letter
						sourceQuest = 7,	-- Kobold Camp Cleanup
						qg = 197,	-- Marshal McBride
						qi = 9576,	-- Tainted Letter (PQI!)
						coords = {
							-- #if AFTER MOP
							{ 33.5, 53.0, NORTHSHIRE_VALLEY },
							-- #elseif AFTER CATA
							{ 48.2, 42.1, ELWYNN_FOREST },
							-- #else
							{ 48.8, 41.6, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { REMOVED_7_0_3 },
						races = { HUMAN },
						classes = { WARLOCK },
					}),
					q(26915, {	-- The Deepest Cut (Human)
						sourceQuest = 3102,	-- Encrypted Letter
						qg = 915,	-- Jorik Kerridan <Rogue Trainer>
						coords = {
							-- #if AFTER MOP
							{ 41.1, 45.3, NORTHSHIRE_VALLEY },
							-- #else
							{ 50.3, 39.9, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3, REMOVED_7_0_3 },
						races = { HUMAN },
						classes = { ROGUE },
						groups = {
							-- #if BEFORE MOP
							objective(1, {	-- 0/3 Practice Eviscerate
								provider = { "n", 44548 },	-- Training Dummy
							}),
							-- #else
							objective(2, {	-- 0/3 Practice Eviscerate
								provider = { "n", 44548 },	-- Training Dummy
							}),
							-- #endif
						},
					}),
					q(26917, {	-- The Hunter's Path
						sourceQuest = 26910,	-- Etched Letter
						qg = 43278,	-- Ashley Blank <Hunter Trainer>
						coords = {
							-- #if AFTER MOP
							{ 34.8, 54.8, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.6, 42.6, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3, REMOVED_7_0_3 },
						races = { HUMAN },
						classes = { HUNTER },
						groups = {
							objective(1, {	-- 0/5 Practice Steady Shot
								provider = { "n", 44548 },	-- Training Dummy
							}),
						},
					}),
					q(26918, {	-- The Power of the Light (Human)
						sourceQuest = 3101,	-- Consecrated Letter
						qg = 925,	-- Brother Sammuel <Paladin Trainer>
						coords = {
							-- #if AFTER MOP
							{ 41.6, 53.2, NORTHSHIRE_VALLEY },
							-- #else
							{ 50.4, 42.0, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3, REMOVED_7_0_3 },
						classes = { PALADIN },
						races = { HUMAN },
						groups = {
							-- #if BEFORE MOP
							objective(1, {	-- Practice using Judgement [Cata]
								provider = { "n", 44548 },	-- Training Dummy
							}),
							-- #else
							objective(2, {	-- 0/1 Use Seal of Command and Hit a Training Dummy [MoP+]
								provider = { "n", 44548 },	-- Training Dummy
							}),
							-- #endif
						},
					}),
					q(28819, {	-- The Rear is Clear
						sourceQuest = 28793,	-- They Sent Assassins
						qg = 823,	-- Sergeant Willem
						coords = {
							-- #if AFTER MOP
							{ 35.7, 39.8, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.8, 38.4, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { PALADIN },
					}),
					q(28822, {	-- The Rear is Clear
						sourceQuest = 28796,	-- They Sent Assassins
						qg = 823,	-- Sergeant Willem
						coords = {
							-- #if AFTER MOP
							{ 35.7, 39.8, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.8, 38.4, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { WARLOCK },
					}),
					q(31145, {	-- The Rear is Clear
						sourceQuest = 31144,	-- They Sent Assassins
						qg = 823,	-- Sergeant Willem
						coord = { 35.7, 39.8, NORTHSHIRE_VALLEY },
						timeline = { ADDED_5_0_4 },
						races = { HUMAN, KULTIRAN },
						classes = { DRUID, MONK },
					}),
					q(28821, {	-- The Rear is Clear
						sourceQuest = 28795,	-- They Sent Assassins
						qg = 823,	-- Sergeant Willem
						coords = {
							-- #if AFTER MOP
							{ 35.7, 39.8, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.8, 38.4, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { ROGUE },
					}),
					q(28817, {	-- The Rear is Clear
						sourceQuest = 28791,	-- They Sent Assassins
						qg = 823,	-- Sergeant Willem
						coords = {
							-- #if AFTER MOP
							{ 35.7, 39.8, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.8, 38.4, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { HUNTER },
					}),
					q(28823, {	-- The Rear is Clear
						sourceQuest = 28797,	-- They Sent Assassins
						qg = 823,	-- Sergeant Willem
						coords = {
							-- #if AFTER MOP
							{ 35.7, 39.8, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.8, 38.4, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { WARRIOR },
					}),
					q(28820, {	-- The Rear is Clear
						sourceQuest = 28794,	-- They Sent Assassins
						qg = 823,	-- Sergeant Willem
						coords = {
							-- #if AFTER MOP
							{ 35.7, 39.8, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.8, 38.4, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { PRIEST },
					}),
					q(28818, {	-- The Rear is Clear
						sourceQuest = 28792,	-- They Sent Assassins
						qg = 823,	-- Sergeant Willem
						coords = {
							-- #if AFTER MOP
							{ 35.7, 39.8, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.8, 38.4, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { MAGE },
					}),
					q(29083, {	-- The Rear is Clear
						sourceQuest = 29081,	-- They Sent Assassin
						qg = 823,	-- Sergeant Willem
						coords = {
							-- #if AFTER MOP
							{ 35.7, 39.8, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.8, 38.4, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_6 },
						races = exclude({ DRACTHYR_ALLIANCE, HUMAN, MECHAGNOME }, ALLIANCE_ONLY),
					}),
					q(1598, {	-- The Stolen Tome
						altQuests = { 1599 },	-- Beginnings
						qg = 459,	-- Drusilla La Salle <Warlock Trainer>
						coord = { 49.9, 42.6, ELWYNN_FOREST },
						timeline = { REMOVED_3_3_0 },
						races = ALLIANCE_ONLY,
						classes = { WARLOCK },
						-- #if BEFORE 3.3.0
						groups = {
							objective(1, {	-- 0/1 Powers of the Void
								providers = {
									{ "i",  6785 },	-- Powers of the Void (QI!)
									{ "o", 83763 },	-- Stolen Books
								},
								coord = { 56.7, 44.0, ELWYNN_FOREST },
							}),
							recipe(688),	-- Summon Imp
						},
						-- #endif
					}),
					q(28792, {	-- They Sent Assassins
						sourceQuest = 28784,	-- Join the Battle!
						qg = 823,	-- Sergeant Willem
						coords = {
							-- #if AFTER MOP
							{ 35.7, 39.8, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.8, 38.4, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { MAGE },
						_drop = { "g" },	-- API returns all 4 armor classes, despite these quests being class-restricted
						groups = {
							objective(1, {	-- 0/8 Goblin Assassin slain
								provider = { "n", 50039 },	-- Goblin Assassin
							}),
							i(11192),	-- Outfitter Gloves
						},
					}),
					q(31144, {	-- They Sent Assassins
						sourceQuest = 31143,	-- Join the Battle!
						qg = 823,	-- Sergeant Willem
						coord = { 35.7, 39.8, NORTHSHIRE_VALLEY },
						timeline = { ADDED_5_0_4 },
						races = { HUMAN, KULTIRAN },
						classes = { DRUID, MONK },
						_drop = { "g" },	-- API returns all 4 armor classes, despite these quests being class-restricted
						groups = {
							objective(1, {	-- 0/8 Goblin Assassin slain
								provider = { "n", 50039 },	-- Goblin Assassin
							}),
							i(2186),	-- Outfitter Gloves
						},
					}),
					q(28794, {	-- They Sent Assassins
						sourceQuest = 28786,	-- Join the Battle!
						qg = 823,	-- Sergeant Willem
						coords = {
							-- #if AFTER MOP
							{ 35.7, 39.8, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.8, 38.4, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { PRIEST },
						_drop = { "g" },	-- API returns all 4 armor classes, despite these quests being class-restricted
						groups = {
							objective(1, {	-- 0/8 Goblin Assassin slain
								provider = { "n", 50039 },	-- Goblin Assassin
							}),
							i(11192),	-- Outfitter Gloves
						},
					}),
					q(28793, {	-- They Sent Assassins
						sourceQuest = 28785,	-- Join the Battle!
						qg = 823,	-- Sergeant Willem
						coords = {
							-- #if AFTER MOP
							{ 35.7, 39.8, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.8, 38.4, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { PALADIN },
						_drop = { "g" },	-- API returns all 4 armor classes, despite these quests being class-restricted
						groups = {
							objective(1, {	-- 0/8 Goblin Assassin slain
								provider = { "n", 50039 },	-- Goblin Assassin
							}),
							i(2691),	-- Outfitter Boots
						},
					}),
					q(28795, {	-- They Sent Assassins
						sourceQuest = 28787,	-- Join the Battle!
						qg = 823,	-- Sergeant Willem
						coords = {
							-- #if AFTER MOP
							{ 35.7, 39.8, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.8, 38.4, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { ROGUE },
						_drop = { "g" },	-- API returns all 4 armor classes, despite these quests being class-restricted
						groups = {
							objective(1, {	-- 0/8 Goblin Assassin slain
								provider = { "n", 50039 },	-- Goblin Assassin
							}),
							i(2186),	-- Outfitter Gloves
						},
					}),
					q(28797, {	-- They Sent Assassins
						sourceQuest = 28789,	-- Join the Battle!
						qg = 823,	-- Sergeant Willem
						coords = {
							-- #if AFTER MOP
							{ 35.7, 39.8, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.8, 38.4, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { WARRIOR },
						_drop = { "g" },	-- API returns all 4 armor classes, despite these quests being class-restricted
						groups = {
							objective(1, {	-- 0/8 Goblin Assassin slain
								provider = { "n", 50039 },	-- Goblin Assassin
							}),
							i(2691),	-- Outfitter Boots
						},
					}),
					q(28791, {	-- They Sent Assassins
						sourceQuest = 28780,	-- Join the Battle!
						qg = 823,	-- Sergeant Willem
						coords = {
							-- #if AFTER MOP
							{ 35.7, 39.8, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.8, 38.4, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { HUNTER },
						_drop = { "g" },	-- API returns all 4 armor classes, despite these quests being class-restricted
						groups = {
							objective(1, {	-- 0/8 Goblin Assassin slain
								provider = { "n", 50039 },	-- Goblin Assassin
							}),
							i(131924, {	-- Outrider Belt
								timeline = { ADDED_7_0_3 },
							}),
						},
					}),
					q(28796, {	-- They Sent Assassins
						sourceQuest = 28788,	-- Join the Battle!
						qg = 823,	-- Sergeant Willem
						coords = {
							-- #if AFTER MOP
							{ 35.7, 39.8, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.8, 38.4, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_3 },
						races = { HUMAN },
						classes = { WARLOCK },
						_drop = { "g" },	-- API returns all 4 armor classes, despite these quests being class-restricted
						groups = {
							objective(1, {	-- 0/8 Goblin Assassin slain
								provider = { "n", 50039 },	-- Goblin Assassin
							}),
							i(11192),	-- Outfitter Gloves
						},
					}),
					q(29081, {	-- They Sent Assassins
						sourceQuest = 29080,	-- Join the Battle!
						qg = 823,	-- Sergeant Willem
						coords = {
							-- #if AFTER MOP
							{ 35.7, 39.8, NORTHSHIRE_VALLEY },
							-- #else
							{ 48.8, 38.4, ELWYNN_FOREST },
							-- #endif
						},
						timeline = { ADDED_4_0_6 },
						races = exclude({ DRACTHYR_ALLIANCE, HUMAN, MECHAGNOME }, ALLIANCE_ONLY),
						groups = {
							objective(1, {	-- 0/8 Goblin Assassin slain
								provider = { "n", 50039 },	-- Goblin Assassin
							}),
							i(2186),	-- Outfitter Belt
							i(2691),	-- Outfitter Boots
							i(11192),	-- Outfitter Gloves
							i(131924, {	-- Outrider Belt
								timeline = { ADDED_7_0_3 },
							}),
						},
					}),
					q(33, {	-- Wolves Across the Border
						sourceQuest = 5261,	-- Eagan Peltskinner
						qg = 196,	-- Eagan Peltskinner
						coord = { 48.9, 40.1, ELWYNN_FOREST },
						timeline = { REMOVED_4_0_3 },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/8 Tough Wolf Meat
								provider = { "i", 750 },	-- Tough Wolf Meat (QI!)
								crs = {
									299,	-- Young Wolf
									69,	-- Timber Wolf
								},
							}),
							i(80),	-- Soft Fur-lined Shoes
							i(6070),	-- Wolfskin Bracers
						},
					}),
				}),
				-- #if AFTER CATA
				n(RARES, {
					n(62, {	-- Gug Fatcandle
						coord = { 31.6, 16.7, NORTHSHIRE_VALLEY },
						timeline = { ADDED_4_0_3 },
						groups = {
							i(56147),	-- Fatcandle Bag
							i(2055, {	-- Small Wooden Hammer
								timeline = { ADDED_10_1_7 },
							}),
						},
					}),
				}),
				-- #endif
				n(VENDORS, {
					n(190, {	-- Dermot Johns <Cloth & Leather Armor Merchant>
						coords = {
							-- #if AFTER MOP
							{ 31.3, 50.6, NORTHSHIRE_VALLEY },
							-- #else
							{ 47.6, 41.4, ELWYNN_FOREST },	-- WoWhead data
							-- #endif
						},
						races = ALLIANCE_ONLY,
						sym = {
							{ "select", "symselector",
								SymSelector.VENDOR_CRACKED_LEATHER,	-- Cracked Leather
								SymSelector.VENDOR_THIN_CLOTH,	-- Thin Cloth
							},
							{ "pop" },
						},
					}),
					n(1213, {	-- Godric Rothgar <Armorer & Shieldcrafter>
						coords = {
							-- #if AFTER MOP
							{ 31.7, 50.7, NORTHSHIRE_VALLEY },
							-- #else
							{ 47.6, 41.4, ELWYNN_FOREST },	-- WoWhead data
							-- #endif
						},
						races = ALLIANCE_ONLY,
						sym = {
							SymSelector.select("VENDOR_TARNISHED_CHAIN"),	-- Tarnished Chain
							{ "pop" },
							{ "select", "itemID",
								2129,	-- Large Round Shield
								17184,	-- Small Shield
							},
						},
					}),
					n(78, {	-- Janos Hammerknuckle <Weaponsmith>
						coords = {
							-- #if AFTER MOP
							{ 30.1, 52.4, NORTHSHIRE_VALLEY },
							-- #else
							{ 47.2, 41.8, ELWYNN_FOREST },	-- WoWhead data
							-- #endif
						},
						races = ALLIANCE_ONLY,
						sym = {{"select","itemID",
							1194,	-- Bastard Sword
							2479,	-- Broad Axe
							2130,	-- Club
							2139,	-- Dirk
							2134,	-- Hand Axe
							2480,	-- Large Club
							2131,	-- Shortsword
							2132,	-- Short Staff
						}},
					}),
				}),
				n(ZONE_DROPS, {
					-- #if BEFORE 8.1.0.28724
					i(2057, {	-- Pitted Defias Shortsword
						timeline = { REMOVED_4_0_3 },	-- Moved to Waterlogged Chest
						cr = 38,	-- Defias Thug
					}),
					-- #endif
					i(2055, {	-- Small Wooden Hammer
						-- #if BEFORE CATA
						cr = 80,	-- Kobold Laborer
						coords = {
							{ 49.0, 29.0, ELWYNN_FOREST },
							{ 50.2, 26.6, ELWYNN_FOREST },
						},
						-- #endif
						timeline = { REMOVED_4_0_3 },	-- Moved to Gug Fatcandle
					}),
				}),
			},
		}),
		n(ACHIEVEMENTS, {
			ach(776),	-- Explore Elwynn Forest
		}),
		battlepets({
			sym = {{"select","speciesID",
				646,	-- Chicken (PET!)
			}},
			groups = {
				pet(374),	-- Black Lamb (PET!)
				pet(459, {	-- Cat (PET!)
					description = FOUND_COMMONLY_AROUND_THE_SMALL_FARMHOUSE_SW_OF_DESCRIPTION,
				}),
				pet(447),	-- Fawn (PET!)
				pet(378),	-- Rabbit (PET!)
				pet(419),	-- Small Frog (PET!)
				pet(379),	-- Squirrel (PET!)
				pet(675),	-- Stormwind Rat (PET!)
			},
		}),
		explorationHeader({
			exploration(62),	-- Brackwell Pumpkin Patch
			visit_exploration(18,{coord={47.4,62.2,ELWYNN_FOREST}}),	-- Crystal Lake
			exploration(88),	-- Eastvale Logging Camp
			exploration(57),	-- Fargodeep Mine
			exploration(60),	-- Forest's Edge
			exploration(87),	-- Goldshire
			-- #if AFTER CATA
			exploration(5176),	-- Goldtooth's Den
			-- #endif
			visit_exploration(56, {coord={74.5,54.0,ELWYNN_FOREST}}),	-- Heroes' Vigil
			visit_exploration(5174,{coord={24.9,94.2,ELWYNN_FOREST}}),	-- Hogger Hill
			exploration(54),	-- Jasperlode Mine
			exploration(797),	-- Jerod's Landing
			visit_exploration(5637,{coord={42.9,65.6,ELWYNN_FOREST}}),	-- Lion's Pride Inn
			visit_exploration(92, {coord={32.1,58.2,ELWYNN_FOREST}}),	-- Mirror Lake
			visit_exploration(89, {coord={31.6,64.8,ELWYNN_FOREST}}),	-- Mirror Lake Orchard
			visit_exploration(9,   {coord={45.5,48.7,ELWYNN_FOREST}}),	-- Northshire Valley
			exploration(798),	-- Ridgepoint Tower
			exploration(86),	-- Stone Cairn Lake
			exploration(1519),	-- Stormwind City
			visit_exploration(7486,{coord={33.7,50.8,ELWYNN_FOREST}}),	-- Stormwind Gate
			exploration(64),	-- The Maclure Vineyards
			exploration(63),	-- The Stonefield Farm
			exploration(91),	-- Tower of Azora
			exploration(120),	-- Westbrook Garrison
		}),
		-- #if AFTER 4.0.1.12984
		n(FLIGHT_PATHS, {
			fp(589, {	-- Eastvale Logging Camp, Elwynn
				coord = { 81.8, 66.6, ELWYNN_FOREST },
				timeline = { ADDED_4_0_1 },
				cr = 43000,	-- Goss the Swift <Gryphon Master>
				races = ALLIANCE_ONLY,
			}),
			fp(582, {	-- Goldshire, Elwynn
				coord = { 41.7, 64.6, ELWYNN_FOREST },
				timeline = { ADDED_4_0_1 },
				cr = 42983,	-- Bartlett the Brave <Gryphon Master>
				races = ALLIANCE_ONLY,
			}),
		}),
		-- #endif
		petbattles({
			n(64330, {	-- Julia Stevens <Aspiring Pet Tamer>
				coord = { 41.6, 83.6, ELWYNN_FOREST },
				timeline = { ADDED_5_0_4 },
				races = ALLIANCE_ONLY,
				petBattleLvl = 2,
				groups = {
					q(31693, {	-- Julia Stevens
						sourceAchievement = 6603,	-- Taming Eastern Kingdoms
						races = ALLIANCE_ONLY,
						isDaily = true,
						groups = {
							objective(1, {	-- 0/1 Defeat Julia Stevens
								provider = { "n", 64330 },	-- Julia Stevens <Aspiring Pet Tamer>
								coord = { 41.6, 83.6, ELWYNN_FOREST },
							}),
						},
					}),
				},
			}),
			q(31550, {	-- Got one! (Marcus)
				sourceQuest = 31785,	-- Level Up!
				qg = 63014,	-- Marcus Jensen
				coord = { 40.3, 66.0, ELWYNN_FOREST },
				timeline = { ADDED_5_0_4 },
				races = ALLIANCE_ONLY,
			}),
			q(31308, {	-- Learning the Ropes (Marcus)
				qg = 63014,	-- Marcus Jensen
				coord = { 40.3, 66.0, ELWYNN_FOREST },
				timeline = { ADDED_5_0_4 },
				races = ALLIANCE_ONLY,
			}),
			q(31785, {	-- Level Up! (Marcus)
				sourceQuest = 31309,	-- On The Mend
				qg = 63014,	-- Marcus Jensen
				coord = { 40.3, 66.0, ELWYNN_FOREST },
				timeline = { ADDED_5_0_4 },
				races = ALLIANCE_ONLY,
			}),
			q(31724, {	-- Old MacDonald
				sourceQuest = 31316,	-- Julia, The Pet Tamer
				qg = 64330,	-- Julia Stevens
				coord = { 41.6, 83.6, ELWYNN_FOREST },
				timeline = { ADDED_5_0_4 },
				maps = { WESTFALL },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- Defeat Old MacDonald
						provider = { "n", 65648 },	-- Old MacDonald
						coord = { 80.6, 18.4, WESTFALL },
					}),
					i(89125),	-- Sack of Pet Supplies
				},
			}),
			q(31309, {	-- On The Mend (Marcus)
				sourceQuest = 31308,	-- Learning the Ropes
				qg = 63014,	-- Marcus Jensen
				coord = { 40.3, 66.0, ELWYNN_FOREST },
				timeline = { ADDED_5_0_4 },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- Battle Pets Healed
						provider = { "n", 6749 },	-- Erma <Stable Master>
						coord = { 42.8, 65.8, ELWYNN_FOREST },
					}),
				},
			}),
		}),
		n(QUESTS, {
			q(5545, {	-- A Bundle of Trouble
				qg = 10616,	-- Supervisor Raelen
				coord = { 81.4, 66.1, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				lvl = lvlsquish(5, 5, 1),
				groups = {
					objective(1, {	-- 0/8 Bundle of Wood
						providers = {
							{ "i",  13872 },	-- Bundle of Wood (QI!)
							{ "o", 176793 },	-- Bundle of Wood
						},
					}),
				},
			}),
			q(40, {	-- A Fishy Peril
				qg = 241,	-- Remy "Two Times"
				coord = { 42.1, 67.3, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				lvl = lvlsquish(7, 7, 1),
			}),
			q(26393, {	-- A Swift Message
				qg = 514,	-- Smith Argus
				qi = 58364,	-- Argus' Note (PQI!)
				coord = { 41.7, 65.6, ELWYNN_FOREST },
				timeline = { ADDED_4_0_3 },
				races = { HUMAN, KULTIRAN },
			}),
			q(26150, {	-- A Visit With Maybell
				sourceQuest = 60,	-- Kobold Candles
				qg = 253,	-- William Pestle
				coord = { 43.3, 65.7, ELWYNN_FOREST },
				timeline = { ADDED_4_0_3 },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
			}),
			q(84, {	-- Back to Billy
				sourceQuest = 86,	-- Pie for Billy
				qg = 246,	-- "Auntie" Bernice Stonefield
				qi = 962,	-- Pork Belly Pie (PQI!)
				coord = { 34.5, 84.3, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				lvl = lvlsquish(5, 5, 1),
			}),
			q(46, {	-- Bounty on Murlocs
				-- #if BEFORE CATA
				sourceQuest = 39,	-- Deliver Thomas' Report
				-- #endif
				providers = {
					-- #if AFTER CATA
					{ "o", 203733 },	-- Bounty Board
					-- #else
					{ "n", 261 },	-- Guard Thomas
					-- #endif
				},
				coord = { 74.0, 72.3, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				lvl = lvlsquish(7, 7, 1),
				groups = {
					objective(1, {	-- 0/8 Torn Murloc Fin
						provider = { "i", 780 },	-- Torn Murloc Fin (QI!)
						crs = {
							46,		-- Murloc Forager
							732,	-- Murloc Lurker
						},
					}),
					i(4840),	-- Long Bayonet
					i(1158),	-- Solid Metal Club
					i(1008, {	-- Well-used Sword
						timeline = { REMOVED_4_0_3 },
					}),
					i(57248, {	-- Well-Used Greatsword
						timeline = { ADDED_4_0_3 },
					}),
					i(57521, {	-- Marshal's Light Crossbow
						timeline = { ADDED_4_0_3 },
					}),
					i(156980, {	-- Solid Wooden Club
						timeline = { ADDED_7_3_5 },
					}),
					i(156981, {	-- Field Tested Spear
						timeline = { ADDED_7_3_5 },
					}),
				},
			}),
			q(59, {	-- Cloth and Leather Armor
				sourceQuests = {
					-- #if AFTER CATA
					71,	-- Report to Thomas
					-- #else
					39,	-- Deliver Thomas' Report
					-- #endif
				},
				providers = {
					-- #if AFTER CATA
					{ "n", 261 },	-- Guard Thomas
					-- #else
					{ "n", 240 },	-- Marshal Dughan
					-- #endif
					{ "i", 748 },	-- Stormwind Armor Marker (PQI!)
				},
				coords = {
					-- #if AFTER CATA
					{ 74.0, 72.2, ELWYNN_FOREST },
					-- #else
					{ 42.2, 65.8, ELWYNN_FOREST },
					-- #endif
				},
				races = ALLIANCE_ONLY,
				lvl = lvlsquish(7, 7, 1),
				groups = {
					i(131194, {	-- Hand-Welded Leggings
						timeline = { ADDED_7_0_3 },
					}),
					i(2237),	-- Patched Pants
					i(57520, {	-- Studded Arm Protector
						timeline = { ADDED_4_0_3 },
					}),
					i(1171),	-- Well-stitched Robe
				},
			}),
			q(112, {	-- Collecting Kelp
				sourceQuest = 107,	-- Note to William
				qg = 253,	-- William Pestle
				coord = { 43.3, 65.7, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				lvl = lvlsquish(5, 5, 1),
				groups = {
					objective(1, {	-- 0/4 Crystal Kelp Frond
						provider = { "i", 1256 },	-- Crystal Kelp Frond (QI!)
						crs = {
							285,	-- Murloc
							735,	-- Murloc Streamrunner
						},
					}),
				},
			}),
			q(26394, {	-- Continue to Stormwind
				sourceQuest = 26393,	-- A Swift Message
				qg = 42983,	-- Bartlett the Brave
				qi = 58364,	-- Argus' Note (PQI!)
				coord = { 41.7, 64.6, ELWYNN_FOREST },
				timeline = { ADDED_4_0_3 },
				maps = { STORMWIND_CITY },
				races = { HUMAN, KULTIRAN },
			}),
			q(1667, {	-- Dead-tooth Jack
				sourceQuest = 1666,	-- Marshal Haggard
				qg = 294,	-- Marshal Haggard
				coord = { 84.6, 69.4, ELWYNN_FOREST },
				timeline = { REMOVED_4_0_3 },
				classes = { WARRIOR },
				races = ALLIANCE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Marshal Haggard's Badge
						providers = {
							{ "i",  6782 },	-- Marshal Haggard's Badge (QI!)
							{ "o", 85563 },	-- Dead-tooth's Strongbox
							{ "i", 6783 },	-- Dead-tooth's Key
						},
						coord = { 89.2, 80.6, ELWYNN_FOREST },
						cr = 6093,	-- Dead-Tooth Jack
					}),
					i(6979),	-- Haggard's Axe
					i(6980),	-- Haggard's Dagger
					i(6983),	-- Haggard's Hammer
					i(6985),	-- Haggard's Sword
				},
			}),
			q(39, {	-- Deliver Thomas' Report
				sourceQuest = 71,	-- Report to Thomas
				qg = 261,	-- Guard Thomas
				coord = { 74.0, 72.2, ELWYNN_FOREST },
				timeline = { REMOVED_4_0_3 },
				races = ALLIANCE_ONLY,
				lvl = 7,
			}),
			q(5635, {	-- Desperate Prayer
				altQuests = {
					5634,	-- Desperate Prayer [Stormwind City #1]
					5636,	-- Desperate Prayer [Teldrassil]
					5637,	-- Desperate Prayer [Dun Morogh]
					5638,	-- Desperate Prayer [Stormwind City #2]
					5639,	-- Desperate Prayer [Ironforge]
					5640,	-- Desperate Prayer [Darnassus]
				},
				qg = 377,	-- Priestess Josetta <Priest Trainer>
				coord = { 43.4, 65.6, ELWYNN_FOREST },
				timeline = { REMOVED_3_0_2 },
				races = { HUMAN, DWARF },
				classes = { PRIEST },
				lvl = 10,
				-- #if BEFORE WRATH
				groups = {
					{
						recipeID = 13908,	-- Desperate Prayer (Rank 1)
						rank = 1,
					},
				},
				-- #endif
			}),
			q(45, {	-- Discover Rolf's Fate
				sourceQuest = 37,	-- Find the Lost Guards
				provider = { "o", 55 },	-- A half-eaten body
				coord = { 72.7, 60.3, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				lvl = lvlsquish(7, 7, 1),
			}),
			q(1097, {	-- Elmore's Task
				qgs = {
					514,	-- Smith Argus
					-- #if BEFORE CATA
					415,	-- Verner Osgood
					-- #endif
				},
				coords = {
					{ 41.7, 65.6, ELWYNN_FOREST },	-- Smith Argus
					-- #if BEFORE CATA
					{ 31.0, 47.4, REDRIDGE_MOUNTAINS },	-- Verner Osgood
					-- #endif
				},
				maps = { STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,	-- for "Stormpike's Delivery" in Stormwind
				lvl = lvlsquish(9, 9, 1),
			}),
			q(37, {	-- Find the Lost Guards
				sourceQuest = 35,	-- Further Concerns
				qg = 261,	-- Guard Thomas
				coord = { 74.0, 72.2, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				lvl = lvlsquish(7, 7, 1),
			}),
			-- #if AFTER CATA
			q(83, {	-- Fine Linen Goods [CATA] / Red Linen Goods
				qg = 278,	-- Sara Timberlain
				coord = { 79.5, 68.7, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Linen Scrap
						provider = { "i", 1019 },	-- Linen Scrap (QI!)
						crs = {
							116,	-- Bandit
							6866,	-- Bodyguard
							6846,	-- Dockmaster
							6927,	-- Dockworker
							880,	-- Erlan Drudgemoor
							13159,	-- James Clark
							473,	-- Morgan the Collector
							474,	-- Rogue Wizard
							881,	-- Surena Caledon
						},
					}),
					i(57405, {	-- Fine Leather Sash
						timeline = { ADDED_4_0_3 },
					}),
					i(131195, {	-- Padded Chain Belt
						timeline = { ADDED_7_0_3 },
					}),
					i(983),		-- Red Linen Sash
					i(2575),	-- Red Linen Shirt
					i(57406, {	-- Reinforced Plate Belt
						timeline = { ADDED_4_0_3 },
					}),
				},
			}),
			-- #endif
			q(35, {	-- Further Concerns
				sourceQuest = 40,	-- A Fishy Peril
				qg = 240,	-- Marshal Dughan
				coord = { 42.1, 65.9, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				lvl = lvlsquish(7, 7, 1),
			}),
			q(5624, {	-- Garments of the Light
				sourceQuest = 5623,	-- In Favor of the Light
				qg = 377,	-- Priestess Josetta <Priest Trainer>
				coord = { 43.4, 65.6, ELWYNN_FOREST },
				timeline = { REMOVED_4_0_3 },
				races = { HUMAN },
				classes = { PRIEST },
				lvl = 5,
				groups = {
					objective(1, {	-- 0/1 Heal Guard Roberts
						provider = { "n", 12423 },	-- Guard Roberts
						coord = { 48.0, 67.6, ELWYNN_FOREST },
					}),
					i(16605),	-- Friar's Robes of the Light
				},
			}),
			q(16, {	-- Give Gerard a Drink
				qg = 255,	-- Gerard Tiller
				coord = { 43.0, 85.6, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				repeatable = true,
				sym = {{ "select", "itemID", 4536 }},	-- Shiny Red Apple
				groups = {
					objective(1, {	-- 0/1 Refreshing Spring Water
						cost = {{ "i", 159, 1 }},	-- Refreshing Spring Water
					}),
				},
			}),
			q(47, {	-- Gold Dust Exchange
				qg = 241,	-- Remy "Two Times"
				coord = { 42.1, 67.3, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				lvl = lvlsquish(4, 4, 1),
				groups = {
					objective(1, {	-- 0/10 Gold Dust
						provider = { "i", 773 },	-- Gold Dust (QI!)
						crs = {
							327,	-- Goldtooth
							476,	-- Kobold Geomancer
							40,		-- Kobold Miner
							475,	-- Kobold Tunneler
						},
					}),
					i(1191, {	-- Bag of Marbles
						-- #if BEFORE CATA
						description = [[~L.ONE_OF_THE_SINGLE_BEST_PVE_DEFENSIVE_COOLDOWNS_DESCRIPTION]],
						-- #endif
						timeline = { REMOVED_4_0_3 },
					}),
					i(57400, {	-- Gold Dust Belt
						timeline = { ADDED_4_0_3 },
					}),
					i(57401, {	-- Jasperlode Chestguard
						timeline = { ADDED_4_0_3 },
					}),
				},
			}),
			q(87, {	-- Goldtooth
				sourceQuest = 84,	-- Back to Billy
				qg = 247,	-- Billy Maclure
				coord = { 43.1, 85.7, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				lvl = 5,
				groups = {
					objective(1, {	-- 0/1 Bernice's Necklace
						provider = { "i", 981 },	-- Bernice's Necklace (QI!)
						coords = {
							-- #if AFTER CATA
							{ 40.1, 80.6, ELWYNN_FOREST },
							-- #else
							{ 41.6, 78.8, ELWYNN_FOREST },
							-- #endif
						},
						cr = 327,	-- Goldtooth
					}),
					i(1359),	-- Lion-stamped Gloves
					i(57402, {	-- Uncle Stonefield's Pants
						timeline = { ADDED_4_0_3 },
					}),
					i(131196, {	-- Auntie's Oven Mitts
						timeline = { ADDED_7_0_3 },
					}),
				},
			}),
			q(60, {	-- Kobold Candles
				qg = 253,	-- William Pestle
				coord = { 43.3, 65.7, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				lvl = lvlsquish(3, 3, 1),
				groups = {
					objective(1, {	-- 0/8 Large Candle
						provider = { "i", 772 },	-- Large Candle (QI!)
						crs = {
							327,	-- Goldtooth
							476,	-- Kobold Geomancer
							40,		-- Kobold Miner
							475,	-- Kobold Tunneler
						},
					}),
					i(57398, {	-- Candlewax Streaked Robe
						timeline = { ADDED_4_0_3 },
					}),
					i(1434, {	-- Glowing Wax Stick
						timeline = { REMOVED_4_0_3 },
					}),
					i(248938, {	-- Hooded Iron Lantern (DECOR!)
						timeline = { ADDED_11_2_7 },
					}),
					i(57399, {	-- Kobold Hunter's Trophy Belt
						timeline = { ADDED_4_0_3 },
					}),
				},
			}),
			q(32618, {	-- Learn To Ride
				-- #if BEFORE 10.1.5
					-- #if AFTER SL
					description = THIS_QUEST_IS_AVAILABLE_TO_HUMANS_UPON_REACHING_DESCRIPTION,
					-- #else
					description = THIS_QUEST_IS_AVAILABLE_TO_HUMANS_UPON_REACHING_9BFA0_DESCRIPTION,
					-- #endif
				-- #endif
				timeline = { ADDED_5_2_0, REMOVED_10_1_5 },
				races = { HUMAN },
				lockCriteria = { 1,
					"spellID", 33388,	-- Apprentice Riding
					"spellID", 33391,	-- Journeyman Riding
					"spellID", 34090,	-- Expert Riding
					"spellID", 34091,	-- Artisan Riding
					"spellID", 90265,	-- Master Riding
				},
				isBreadcrumb = true,
				DisablePartySync = true,
				lvl = 10,
			}),
			q(14079, {	-- Learn to Ride in Elwynn Forest
				description = THE_PAMPHLET_THAT_STARTS_THIS_QUEST_IS_SENT_C627F_DESCRIPTION,
				qs = 46875,	-- Riding Training Pamphlet (QS!)
				timeline = { ADDED_3_3_0, REMOVED_4_0_1 },
				races = { HUMAN },
				lockCriteria = { 1,
					"spellID", 33388,	-- Apprentice Riding
					"spellID", 33391,	-- Journeyman Riding
					"spellID", 34090,	-- Expert Riding
					"spellID", 34091,	-- Artisan Riding
					"spellID", 90265,	-- Master Riding
				},
				lvl = lvlsquish(20, 20, 10),
			}),
			q(85, {	-- Lost Necklace
				qg = 246,	-- "Auntie" Bernice Stonefield
				coord = { 34.5, 84.3, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				lvl = lvlsquish(5, 5, 1),
			}),
			q(147, {	-- Manhunt
				sourceQuest = 123,	-- The Collector
				qgs = {
					-- #if AFTER CATA
					42256,	-- Marshal Patterson
					-- #else
					240,	-- Marshal Dughan
					-- #endif
				},
				coords = {
					-- #if AFTER CATA
					{ 81.9, 66.0, ELWYNN_FOREST },
					-- #else
					{ 42.1, 65.9, ELWYNN_FOREST },
					-- #endif
				},
				races = ALLIANCE_ONLY,
				lvl = lvlsquish(7, 7, 1),
				groups = {
					objective(1, {	-- 0/1 The Collector's Ring
						provider = { "i", 2239 },	-- The Collector's Ring (QI!)
						coord = { 71.0, 80.8, ELWYNN_FOREST },
						cr = 473,	-- Morgan the Collector
					}),
					i(1183),	-- Elastic Wristguards
					i(57522, {	-- Patterson's Sparring Gloves
						timeline = { ADDED_4_0_3 },
					}),
					i(1360),	-- Stormwind Plate Gloves
					i(131198, {	-- Wrangling Grips
						timeline = { ADDED_7_0_3 },
					}),
					i(57251, {	-- "Collecting" Bag
						timeline = { ADDED_4_0_3 },
					}),
				},
			}),
			q(107, {	-- Note to William
				sourceQuest = 111,	-- Speak with Gramma
				qg = 248,	-- Gramma Stonefield
				qi = 1252,	-- Gramma Stonefield's Note (PQI!)
				coord = { 34.9, 83.9, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				lvl = lvlsquish(5, 5, 1),
			}),
			q(7678, {	-- Palomino Exchange
				description = [[~L.IF_YOU_ARE_ONE_OF_THE_POOR_UNFORTUNATE_EFC69_DESCRIPTION]],
				qg = 384,	-- Katie Hunter
				coord = { 84.0, 65.4, ELWYNN_FOREST },
				timeline = { REMOVED_1_4_0 },
				races = ALLIANCE_ONLY,
				repeatable = true,
				_drop = { "g" },
				sym = { { "select", "itemID", 18777, 18776, 18778 } },
				groups = {
					objective(1, {	-- 0/1 Palomino (MOUNT!)
						cost = {{ "i", 12354, 1 }},	-- Palomino (MOUNT!)
					}),
				},
			}),
			q(86, {	-- Pie for Billy
				sourceQuest = 85,	-- Lost Necklace
				qg = 247,	-- Billy Maclure
				coord = { 43.1, 85.7, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				lvl = lvlsquish(5, 5, 1),
				groups = {
					-- #if AFTER CATA
					objective(1, {	-- 0/4 Tender Boar Meat
						provider = { "i", 60401 },	-- Tender Board Meat (QI!)
						cr = 113,	-- Stonetusk Boar
					}),
					-- #else
					objective(1, {	-- 0/4 Chunk of Boar Meat
						cost = {{ "i", 769, 4 }},	-- 4x Chunk of Boar Meat
					}),
					-- #endif
				},
			}),
			q(88, {	-- Princess Must Die!
				qg = 244,	-- Ma Stonefield
				coord = { 34.7, 84.5, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				lvl = lvlsquish(6, 6, 1),
				groups = {
					objective(1, {	-- 0/1 Brass Collar
						provider = { "i", 1006 },	-- Brass Collar (QI!)
						coords = {
							-- #if AFTER CATA
							{ 32.7, 85.5, ELWYNN_FOREST },
							-- #else
							{ 69.8, 79.4, ELWYNN_FOREST },
							-- #endif
						},
						cr = 330,	-- Princess
					}),
					i(1173),	-- Weather-worn Boots
					i(1182),	-- Brass-studded Bracers
					i(11191),	-- Farmer's Boots
					i(131197, {	-- Rusty-Chain Galoshes
						timeline = { ADDED_7_0_3 },
					}),
				},
			}),
			q(52, {	-- Protect the Frontier
				qg = 261,	-- Guard Thomas
				coord = { 74.0, 72.2, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				lvl = lvlsquish(7, 7, 1),
				groups = {
					objective(1, {	-- 0/8 Prowler (or Gray Forest Wolf after Cata)
						providers = {
							-- #if AFTER CATA
							{ "n", 1922 },	-- Gray Forest Wolf
							-- #endif
							{ "n",  118 },	-- Prowler
						},
					}),
					objective(2, {	-- 0/5 Young Forest Bear
						provider = { "n", 822 },	-- Young Forest Bear
					}),
					i(57523, {	-- Wolf Fur Boots
						timeline = { ADDED_4_0_3 },
					}),
					i(57524, {	-- Frontier Bracer
						timeline = { ADDED_4_0_3 },
					}),
					i(57525, {	-- Shrouded Bearskin Breastplate
						timeline = { ADDED_4_0_3 },
					}),
					i(131193, {	-- Steel Reinforced Bracer
						timeline = { ADDED_7_0_3 },
					}),
				},
			}),
			q(5628, {	-- Returning Home [Elwynn Forest]
				altQuests = {
					5627,	-- Returning Home [Darnassus]
					5629,	-- Returning Home [Teldrassil]
					5630,	-- Returning Home [Dun Morogh]
					5631,	-- Returning Home [Stormwind City]
					5632,	-- Returning Home [Stormwind City]
					5633,	-- Returning Home [Ironforge]
				},
				qg = 377,	-- Priestess Josetta <Priest Trainer>
				coord = { 43.4, 65.6, ELWYNN_FOREST },
				timeline = { REMOVED_3_0_2 },
				classes = { PRIEST },
				races = { NIGHTELF },
				lvl = 10,
				-- #if BEFORE WRATH
				groups = {
					{
						recipeID = 10797,	-- Starshards (Rank 1)
						rank = 1,
					},
				},
				-- #endif
			}),
			-- #if BEFORE CATA
			q(83, {	-- Red Linen Goods / Fine Linen Goods [CATA]
				qg = 278,	-- Sara Timberlain
				coord = { 79.5, 68.7, ELWYNN_FOREST },
				timeline = { REMOVED_4_0_3 },
				races = ALLIANCE_ONLY,
				lvl = 4,
				groups = {
					objective(1, {	-- 0/6 Red Linen Bandana
						provider = { "i", 1019 },	-- Red Linen Bandana (QI!)
						crs = {
							583,	-- Defias Ambusher
							116,	-- Defias Bandit
							6866,	-- Defias Bodyguard
							6846,	-- Defias Dockmaster
							6927,	-- Defias Dockworker
							474,	-- Defias Rogue Wizard
							880,	-- Erlan Drudgemoor
							473,	-- Morgan the Collector
							881,	-- Surena Caledon
						},
					}),
					i(2575),	-- Red Linen Shirt
					i(983),		-- Red Linen Sash
				},
			}),
			-- #endif
			q(71, {	-- Report to Thomas
				sourceQuest = 45,	-- Discover Rolf's Fate
				provider = { "o", 56 },	-- Rolf's corpse
				qi = 735,	-- Rolf and Malakai's Medallions (PQI!)
				coord = { 79.8, 55.5, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				lvl = lvlsquish(7, 7, 1),
			}),
			q(11, {	-- Riverpaw Gnoll Bounty
				sourceQuest = 239,	-- Westbrook Garrison Needs Help!
				qg = 963,	-- Deputy Rainer
				coord = { 24.2, 74.5, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				lvl = lvlsquish(6, 6, 1),
				groups = {
					objective(1, {	-- 0/8 Painted Gnoll Armband
						provider = { "i", 782 },	-- Painted Gnoll Armband (QI!)
						crs = {
							478,	-- Riverpaw Outrunner
							97,		-- Riverpaw Runt
						},
					}),
					i(2249, {	-- Militia Buckler
						timeline = { REMOVED_4_0_3 },
					}),
					i(2238),	-- Urchin's Pants
					i(57527, {	-- Stone Cairne Boots
						timeline = { ADDED_4_0_3 },
					}),
					i(57526, {	-- Gnollbreaker's Boots
						timeline = { ADDED_4_0_3 },
					}),
					i(131192, {	-- Riverpaw Gnoll Boots
						timeline = { ADDED_7_0_3 },
					}),
				},
			}),
			q(2205, {	-- Seek out SI: 7
				qg = 917,	-- Keryn Sylvius
				qi = 7674,	-- Delivery to Mathias (PQI!)
				coord = { 43.9, 65.9, ELWYNN_FOREST },
				timeline = { REMOVED_4_0_3 },
				races = ALLIANCE_ONLY,
				classes = { ROGUE },
				isBreadcrumb = true,
				lvl = 10,
			}),
			q(61, {	-- Shipment to Stormwind
				sourceQuest = 47,	-- Gold Dust Exchange
				qg = 253,	-- William Pestle
				qi = 957,	-- William's Shipment (PQI!)
				coord = { 43.2, 65.8, ELWYNN_FOREST },
				timeline = { REMOVED_4_0_3 },
				maps = { STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				lvl = 3,
				-- #if BEFORE CATA
				groups = {
					i(2454),	-- Elixir of Lion's Strength
					i(1178),	-- Explosive Rocket
					i(1177),	-- Oil of Olaf
				},
				-- #endif
			}),
			q(2300, {	-- SI:7
				sourceQuest = 2205,	-- Seek out SI:7
				qg = 917,	-- Keryn Sylvius
				coord = { 43.8, 65.8, ELWYNN_FOREST },
				timeline = { REMOVED_4_0_3 },
				races = ALLIANCE_ONLY,
				classes = { ROGUE },
				isBreadcrumb = true,
				lvl = 16,
			}),
			q(111, {	-- Speak with Gramma
				sourceQuest = 106,	-- Young Lovers
				qg = 252,	-- Tommy Joe Stonefield
				coord = { 29.8, 86.0, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				lvl = lvlsquish(5, 5, 1),
			}),
			q(1860, {	-- Speak with Jennea
				altQuests = { 1879 },	-- Speak with Bink
				qg = 328,	-- Zaldimar Wefhellt <Mage Trainer>
				coord = { 43.3, 66.2, ELWYNN_FOREST },
				timeline = { REMOVED_4_0_3 },
				races = ALLIANCE_ONLY,
				classes = { MAGE },
				isBreadcrumb = true,
				lvl = 10,
			}),
			q(123, {	-- The Collector
				qs = 1307,	-- Gold Pickup Schedule (QS!)
				qi = 2223,	-- The Collector's Schedule (PQI!)
				races = ALLIANCE_ONLY,
				lvl = lvlsquish(7, 7, 1),
			}),
			q(114, {	-- The Escape
				sourceQuest = 112,	-- Collecting Kelp
				qg = 253,	-- William Pestle
				qi = 1257,	-- Invisibility Liquor (PQI!)
				coord = { 43.3, 65.7, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				lvl = lvlsquish(5, 5, 1),
				groups = {
					i(253527, {	-- Goldshire Wardrobe (DECOR!)
						timeline = { ADDED_11_2_7 },
					}),
				},
			}),
			q(62, {	-- The Fargodeep Mine
				qg = 240,	-- Marshal Dughan
				coord = { 42.1, 65.9, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				lvl = lvlsquish(4, 4, 1),
			}),
			q(76, {	-- The Jasperlode Mine
				sourceQuest = 62,	-- The Fargodeep Mine
				qg = 240,	-- Marshal Dughan
				coord = { 42.1, 65.9, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				lvl = lvlsquish(4, 4, 1),
			}),
			q(26152, {	-- Wanted: James Clark
				provider = { "o", 203733 },	-- Bounty Board
				coord = { 74.0, 72.3, ELWYNN_FOREST },
				timeline = { ADDED_4_0_3 },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 James Clark's Head
						provider = { "i", 57122 },	-- James Clark's Head (QI!)
						cr = 13159,	-- James Clark
					}),
				},
			}),
			q(176, {	-- Wanted: "Hogger"
				sourceQuest = 239,	-- Westbrook Garrison Needs Help!
				providers = {
					-- #if AFTER 8.1.0.28724
					{ "o", 307265 },	-- Wanted Poster
					{ "o", 307325 },	-- Wanted Poster
					-- #elseif AFTER 8.0.1.27326
					{ "o", 307068 },	-- Bounty Board
					-- #else
					{ "o", 68 },	-- Wanted Poster
					{ "o", 156561 },	-- Wanted Poster
					-- #endif
				},
				coords = {
					-- #if AFTER 8.1.0.28724
					{ 24.6, 78.2, ELWYNN_FOREST },
					{ 24.6, 74.7, ELWYNN_FOREST },
					-- #elseif AFTER 8.0.1.27326
					{ 24.6, 78.1, ELWYNN_FOREST },	-- Bounty Board
					-- #else
					{ 24.5, 74.7, ELWYNN_FOREST },
					{ 24.6, 78.2, ELWYNN_FOREST },
					-- #endif
				},
				races = ALLIANCE_ONLY,
				lvl = lvlsquish(5, 5, 1),
				groups = {
					-- #if AFTER CATA
					objective(1, {	-- 0/1 Dealt with "The Hogger Situation"
						provider = { "n", 448 },	-- Hogger
						coord = { 26.6, 89.8, ELWYNN_FOREST },
					}),
					-- #else
					objective(1, {	-- 0/1 Huge Gnoll Claw
						provider = { "i", 1931 },	-- Huge Gnoll Claw (QI!)
						coord = { 26.6, 89.8, ELWYNN_FOREST },
						cr = 448,	-- Hogger
					}),
					-- #endif
					i(6085),	-- Footman Tunic
					i(6084),	-- Stormwind Guard Leggings
					i(60219, {	-- Balanced Spell Staff
						timeline = { ADDED_4_0_3 },
					}),
					i(131199, {	-- Lion Guard Chainmail
						timeline = { ADDED_7_0_3 },
					}),
					i(6215, {	-- Balanced Fighting Stick
						timeline = { REMOVED_4_0_3 },
					}),
				},
			}),
			q(239, {	-- Westbrook Garrison Needs Help!
				sourceQuest = 76,	-- The Jasperlode Mine
				qg = 240,	-- Marshal Dughan
				coord = { 42.1, 65.9, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
				lvl = lvlsquish(6, 6, 1),
			}),
			q(7677, {	-- White Stallion Exchange
				description = [[~L.IF_YOU_ARE_ONE_OF_THE_POOR_UNFORTUNATE_EFC69_DESCRIPTION]],
				qg = 384,	-- Katie Hunter
				coord = { 84.0, 65.4, ELWYNN_FOREST },
				timeline = { REMOVED_1_4_0 },
				races = ALLIANCE_ONLY,
				repeatable = true,
				_drop = { "g" },
				sym = { { "select", "itemID", 18777, 18776, 18778 } },
				groups = {
					objective(1, {	-- 0/1 White Stallion (MOUNT!)
						cost = {{ "i", 12353, 1 }},	-- White Stallion (MOUNT!)
					}),
				},
			}),
			q(106, {	-- Young Lovers
				-- #if AFTER CATA
				sourceQuest = 26150,	-- A Visit With Maybell
				-- #endif
				qg = 251,	-- Maybell Maclure
				qi = 1208,	-- Maybell's Love Letter (PQI!)
				coord = { 43.2, 89.6, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				lvl = lvlsquish(5, 5, 1),
			}),
		}),
		n(RARES, {
			n(51077, {	-- Bushtail
				coords = {
					{ 83.8, 85.0, ELWYNN_FOREST },
					{ 83.0, 82.8, ELWYNN_FOREST },
					{ 81.6, 85.2, ELWYNN_FOREST },
				},
				timeline = { ADDED_5_1_0 },
			}),
			n(472, {	-- Fedfennel
				coords = {
					-- #if AFTER CATA
					{ 66.4, 40.4, ELWYNN_FOREST },
					{ 66.8, 41.6, ELWYNN_FOREST },
					{ 67.0, 39.2, ELWYNN_FOREST },
					{ 67.8, 39.4, ELWYNN_FOREST },
					{ 67.8, 47.0, ELWYNN_FOREST },
					{ 68.0, 44.4, ELWYNN_FOREST },
					{ 69.2, 38.6, ELWYNN_FOREST },
					{ 70.2, 40.0, ELWYNN_FOREST },
					-- #else
					{ 68.0, 40.6, ELWYNN_FOREST },
					-- #endif
				},
				groups = {
					i(3233),	-- Gnoll Hide Sack
					i(5744, {	-- Pale Skinner
						timeline = { REMOVED_4_0_1, ADDED_8_0_1 },
					}),
				},
			}),
			n(50926, {	-- Grizzled Ben
				coord = { 27.2, 67.5, ELWYNN_FOREST },
				timeline = { ADDED_5_1_0 },
			}),
			n(100, {	-- Gruff Swiftbite
				coords = {
					-- #if AFTER CATA
					{ 25.9, 92.0, ELWYNN_FOREST },
					-- #else
					{ 27.6, 88.4, ELWYNN_FOREST },
					-- #endif
				},
				groups = {
					i(38513, {	-- Boarhide Leggings
						timeline = { ADDED_3_0_2, REMOVED_4_0_3, ADDED_8_0_1 },
					}),
				},
			}),
			n(50916, {	-- Lamepaw the Whimperer
				coord = { 51.3, 64.6, ELWYNN_FOREST },
				timeline = { ADDED_5_1_0 },
			}),
			n(99, {	-- Morgaine the Sly
				coords = {
					-- #if AFTER CATA
					{ 30.8, 64.6, ELWYNN_FOREST },
					-- #else
					{ 31.8, 65.6, ELWYNN_FOREST },
					-- #endif
				},
				groups = {
					i(1917, {	-- Jeweled Dagger
						timeline = { REMOVED_4_0_1, ADDED_8_0_1 },
					}),
					i(6201, {	-- Lithe Boots
						timeline = { REMOVED_4_0_1, ADDED_8_0_1 },
					}),
					i(2091, {	-- Magic Dust
						timeline = { REMOVED_4_0_1 },
					}),
				},
			}),
			n(471, {	-- Mother Fang
				coords = {
					-- #if AFTER CATA
					{ 54.3, 31.1, 40 },
					-- #else
					{ 61.8, 47.8, ELWYNN_FOREST },
					-- #endif
				},
				groups = {
					i(3000, {	-- Brood Mother Carapace
						timeline = { REMOVED_4_0_1, ADDED_8_0_1 },
					}),
					i(6148, {	-- Web-covered Boots
						timeline = { REMOVED_4_0_3, ADDED_8_0_1 },
					}),
				},
			}),
			n(79, {	-- Narg the Taskmaster
				coords = {
					-- #if AFTER CATA
					{ 38.1, 83.3, ELWYNN_FOREST },
					-- #else
					{ 41.2, 78.8, ELWYNN_FOREST },
					-- #endif
				},
				groups = {
					i(6147, {	-- Ratty Old Belt
						timeline = { REMOVED_4_0_1, ADDED_10_1_7 },
					}),
					i(1913, {	-- Studded Blackjack
						timeline = { REMOVED_4_0_3, ADDED_10_1_7 },
					}),
				},
			}),
			n(50942, {	-- Snoot the Rooter
				coord = { 69.7, 80.0, ELWYNN_FOREST },
				timeline = { ADDED_5_1_0 },
			}),
			n(50752, {	-- Tarantis
				coords = {
					{ 65.8, 65.0, ELWYNN_FOREST },
					{ 67.6, 63.2, ELWYNN_FOREST },
				},
				timeline = { ADDED_5_1_0 },
			}),
			n(51014, {	-- Terrapis
				coords = {
					{ 73.5, 86.0, ELWYNN_FOREST },
					{ 70.2, 85.4, ELWYNN_FOREST },
					{ 67.4, 84.4, ELWYNN_FOREST },
					{ 62.6, 82.4, ELWYNN_FOREST },
					{ 59.6, 83.0, ELWYNN_FOREST },
					{ 56.2, 85.4, ELWYNN_FOREST },
					{ 53.8, 87.8, ELWYNN_FOREST },
					{ 50.6, 87.2, ELWYNN_FOREST },
				},
				timeline = { ADDED_5_1_0 },
			}),
			n(61, {	-- Thuros Lightfingers
				coords = {
					-- #if AFTER CATA
					{ 50.6, 83.0, ELWYNN_FOREST },
					-- #else
					{ 30.0, 59.6, ELWYNN_FOREST },
					{ 51.4, 60.8, ELWYNN_FOREST },
					{ 51.2, 85.0, ELWYNN_FOREST },
					{ 89.6, 78.6, ELWYNN_FOREST },
					-- #endif
				},
				groups = {
					i(6202, {	-- Fingerless Gloves
						timeline = { REMOVED_4_0_3, ADDED_10_1_7 },
					}),
					i(6203, {	-- Thuggish Shield
						timeline = { REMOVED_4_0_1, ADDED_10_1_7 },
					}),
				},
			}),
		}),
		-- #if BEFORE TBC
		n(RIDING_TRAINER, {
			n(4732, {	-- Randal Hunter <Horse Riding Instructor>
				coord = { 84.2, 65.0, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,

				-- Available to Humans without faction requirements.
				minReputation = { FACTION_STORMWIND, EXALTED },
				OnInit = [[function(t)
					if _.RaceIndex == ]] .. HUMAN .. [[ then
						t.minReputation = nil;
					end
					return t;
				end]],
				groups = {
					recipe(824, {	-- Horse Riding
						cost = 200000,
						lvl = 40,
					}),
				},
			}),
		}),
		-- #endif
		-- #if AFTER 8.1.0.28724
		n(TREASURES, {
			o(310709, {	-- Waterlogged Chest
				questID = 54131,
				coord = { 32.2, 63.4, ELWYNN_FOREST },
				timeline = { ADDED_8_1_0 },
				lvl = 110,
				groups = {
					i(3678),	-- Recipe: Crocolisk Steak (RECIPE!)
					i(7997),	-- Red Defias Mask
					i(2057),	-- Pitted Defias Shortsword
				},
			}),
		}),
		-- #endif
		n(VENDORS, {
			n(2046, {	-- Andrew Krighton <Armorer & Shieldcrafter>
				coord = { 41.7, 65.9, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				sym = {
					SymSelector.select("VENDOR_LIGHT_MAIL"),	-- Light Mail
					{ "pop" },
					{ "select", "itemID",
						1201,	-- Dull Heater Shield
						17186,	-- Small Targe
					},
				},
			}),
			n(844, {	-- Antonio Perelli <Traveling Salesman>
				description = [[~L.THIS_VENDOR_TRAVELS_IN_A_BIG_CIRCUIT_FROM_DESCRIPTION]],
				coords = {
					-- #if AFTER CATA
					{ 74.4, 41.2, DUSKWOOD },
					{ 75.0, 46.4, DUSKWOOD },
					{ 19.6, 60.6, DUSKWOOD },
					{ 42.6, 66.6, ELWYNN_FOREST },
					{ 75.0, 72.4, ELWYNN_FOREST },
					{ 27.8, 43.6, REDRIDGE_MOUNTAINS },
					{ 57.4, 52.2, WESTFALL },
					-- #else
					{ 19.6, 60.6, DUSKWOOD },
					{ 50.8, 66.6, DUSKWOOD },
					{ 75.0, 46.4, DUSKWOOD },
					{ 42.6, 66.6, ELWYNN_FOREST },
					{ 68.8, 71.6, ELWYNN_FOREST },
					{ 75.0, 72.4, ELWYNN_FOREST },
					{ 29.1, 47.4, REDRIDGE_MOUNTAINS },
					{ 57.4, 52.2, WESTFALL },
					{ 57.8, 65.0, WESTFALL },
					-- #endif
				},
				races = ALLIANCE_ONLY,
				groups = {
					-- #if BEFORE CATA
					i(4777, {	-- Ironwood Maul
						isLimited = true,
					}),
					i(4778, {	-- Heavy Spiked Mace
						isLimited = true,
					}),
					-- #endif
					i(4795, {	-- Bear Bracers
						isLimited = true,
					}),
					i(4796, {	-- Owl Bracers
						isLimited = true,
					}),
					i(4794, {	-- Wolf Bracers
						isLimited = true,
					}),
					-- #if BEFORE CATA
					i(4817, {	-- Blessed Claymore
						isLimited = true,
					}),
					i(4818, {	-- Executioner's Sword
						isLimited = true,
					}),
					-- #endif
				},
			}),
			n(465, {	-- Barkeep Dobbins <Bartender>
				coord = { 43.8, 65.8, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				groups = {
					i(1939),	-- Skin of Sweet Rum
				},
			}),
			n(54, {	-- Corina Steele <Weaponsmith>
				coord = { 41.4, 65.8, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				sym = {{"select","itemID",
					2492,	-- Cudgel
					2488,	-- Gladius
					2491,	-- Large Axe
					2494,	-- Stiletto
					2490,	-- Tomahawk
					2489,	-- Two-Handed Sword
					2495,	-- Walking Stick
					2493,	-- Wooden Mallet
				}},
			}),
			n(6367, {	-- Donni Anthania <Crazy Cat Lady>
				coord = { 44.2, 53.2, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				groups = {
					i(8485),	-- Bombay Cat (PET!)
					i(8486),	-- Cornish Rex Cat (PET!)
					i(8487),	-- Orange Tabby Cat (PET!)
					i(8488),	-- Silver Tabby Cat (PET!)
				},
			}),
			n(1250, {	-- Drake Lindgren <General & Trade Supplies>
				coord = { 83.2, 66.7, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				groups = {
					i(6272, {	-- Pattern: Blue Linen Robe (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(6749, {	-- Erma <Stable Master>
				coord = { 42.8, 65.8, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				groups = {
					i(12354, {	-- Palomino (MOUNT!)
						timeline = { REMOVED_1_4_0 },
					}),
					i(12353, {	-- White Stallion (MOUNT!)
						timeline = { REMOVED_1_4_0 },
					}),
				},
			}),
			n(384, {	-- Katie Hunter <Horse Breeder>
				coord = { 84.0, 65.4, ELWYNN_FOREST },
				-- Available to Humans without faction requirements.
				minReputation = { FACTION_STORMWIND, EXALTED },
				OnInit = [[function(t)
					if _.RaceIndex == ]] .. HUMAN .. [[ then
						t.minReputation = nil;
					end
					return t;
				end]],
				races = ALLIANCE_ONLY,
				groups = {
					i(5656),	-- Brown Horse (MOUNT!)
					i(5655),	-- Chestnut Mare (MOUNT!)
					i(2414),	-- Pinto (MOUNT!)
					i(18777),	-- Swift Brown Steed (MOUNT!)
					i(18776),	-- Swift Palomino (MOUNT!)
					i(18778),	-- Swift White Steed (MOUNT!)
				},
			}),
			n(74, {	-- Kurran Steele <Cloth & Leather Armor Merchant>
				coord = { 41.4, 65.6, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_KNITTED,	-- Knitted
						SymSelector.VENDOR_ROUGH_LEATHER,	-- Rough Leather
					},
					{ "pop" },
				},
			}),
			n(959, {	-- Morley Eberlein <Clothier>
				coord = { 64.7, 69.5, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				sym = {
					SymSelector.select("VENDOR_KNITTED"),	-- Knitted
					{ "pop" },
				},
			}),
			n(1198, {	-- Rallic Finn <Bowyer>
				coord = { 83.2, 66.0, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				groups = {
					i(11303, {	-- Fine Shortbow
						isLimited = true,
					}),
				},
			}),
			n(955, {	-- Sergeant De Vries <Morale Officer>
				coord = { 24.0, 73.0, ELWYNN_FOREST },
				-- #if AFTER 12.1.5
				sym = {{ "select", "itemID",
					284223,	-- "Pride of Stormwind" Statue (DECOR!)
				}},
				-- #endif
			}),
			n(66, {	-- Tharynn Bouden <Trade Supplies>
				coord = { 41.8, 67.0, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				groups = {
					i(6270, {	-- Pattern: Blue Linen Vest (RECIPE!)
						isLimited = true,
					}),
					i(6325),	-- Recipe: Brilliant Smallfish (RECIPE!)
					i(6328),	-- Recipe: Longjaw Mud Snapper (RECIPE!)
				},
			}),
		}),
		n(ZONE_DROPS, {
			i(1307, {	-- Gold Pickup Schedule (QS!)
				crs = {
					-- #if AFTER CATA
					13159,	-- James Clark
					-- #else
					100,	-- Gruff Swiftbite
					448,	-- Hogger
					478,	-- Riverpaw Outrunner
					97,		-- Riverpaw Runt
					-- #endif
				},
			}),
			i(778, {	-- Kobold Excavation Pick
				timeline = { REMOVED_4_0_3 },
				-- #if AFTER 10.1.7
				isBounty = true,
				-- #endif
				cr = 476,	-- Kobold Geomancer
			}),
			i(1389, {	-- Kobold Mining Mallet
				coords = {
					{ 61.4, 50.4, ELWYNN_FOREST },
					{ 64.6, 56.4, ELWYNN_FOREST },
					{ 41.6, 80.0, ELWYNN_FOREST },
				},
				timeline = { REMOVED_4_0_3, ADDED_10_1_7 },
				cr = 40,	-- Kobold Miner
			}),
			i(1195, {	-- Kobold Mining Shovel
				coords = {
					{ 41.6, 78.8, ELWYNN_FOREST },
					{ 40.0, 83.8, ELWYNN_FOREST },
					{ 38.0, 87.0, ELWYNN_FOREST },
				},
				timeline = { REMOVED_4_0_3, ADDED_10_1_7 },
				cr = 475,	-- Kobold Tunneler
			}),
			i(1399, {	-- Magic Candle
				timeline = { REMOVED_4_0_3 },
				cr = 476,	-- Kobold Geomancer
			}),
			i(781, {	-- Stone Gnoll Hammer
				coords = {
					{ 28.0, 86.8, ELWYNN_FOREST },
					{ 26.6, 89.6, ELWYNN_FOREST },
					{ 27.6, 95.4, ELWYNN_FOREST },
					{ 23.8, 91.6, ELWYNN_FOREST },
				},
				timeline = { REMOVED_4_0_3, ADDED_10_1_7 },
				crs = {
					478,	-- Riverpaw Outrunner
					97,		-- Riverpaw Runt
				},
			}),
			-- #if BEFORE CATA
			i(1972, {	-- Westfall Deed (QS!)
				crs = {
					116,	-- Defias Bandit
					6866,	-- Defias Bodyguard
					6846,	-- Defias Dockmaster
					6927,	-- Defias Dockworker
					474,	-- Defias Rogue Wizard
					880,	-- Erlan Drudgemoor
				},
			}),
			-- #endif
		}),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.LEGION, {
	m(EASTERN_KINGDOMS, {
		m(ELWYNN_FOREST, {
			n(QUESTS, {
				q(43464),	-- Ashes of a Fallen Crusader Tracking Quest 2	-- Talking to Alaina Hearthsong
				q(43465),	-- Ashes of a Fallen Crusader Tracking Quest	-- Looting Alaina's Bonnet
			}),
		}),
	}),
}));
