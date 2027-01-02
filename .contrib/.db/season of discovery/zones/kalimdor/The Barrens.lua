---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local CLIMB_EACH_OF_THE_TOWERS_YOULL_LIKELY_NEED_DESCRIPTION = createLocalizationString({
	readable = "Climb each of the towers, you'll likely need a group or a friend capable of surviving l...",
	constant = "CLIMB_EACH_OF_THE_TOWERS_YOULL_LIKELY_NEED_DESCRIPTION",
	export = true,
	text = {
		en = "Climb each of the towers, you'll likely need a group or a friend capable of surviving long enough to give you about 3 seconds of uninterrupted looting time.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "爬上每一座塔楼，你很可能需要一支队伍或一位朋友，能够撑足够久，为你争取大约 3 秒不受干扰的拾取时间。",
		-- TODO: tw = "",
	},
});
local THIS_MAY_TAKE_A_MORE_THAN_SALVAGE_UNITS_DESCRIPTION = createLocalizationString({
	readable = "This may take a more than 25 salvage units. It's ~50% chance to salvage the right item.",
	constant = "THIS_MAY_TAKE_A_MORE_THAN_SALVAGE_UNITS_DESCRIPTION",
	export = true,
	text = {
		en = "This may take a more than 25 salvage units. It's ~50% chance to salvage the right item.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这可能需要消耗超过 25 个回收单位。回收到正确物品的几率约为 50%。",
		-- TODO: tw = "",
	},
});
local YOU_NEED_TO_LOOT_THE_HANDFUL_OF_SHIFTING_DESCRIPTION = createLocalizationString({
	readable = "You need to loot the Handful of Shifting Scales before this quest will be displayed to...",
	constant = "YOU_NEED_TO_LOOT_THE_HANDFUL_OF_SHIFTING_DESCRIPTION",
	export = true,
	text = {
		en = "You need to loot the Handful of Shifting Scales before this quest will be displayed to you.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "你需要先拾取一把变幻鳞片，此任务才会显示给你。",
		-- TODO: tw = "",
	},
});
local AFTER_OBTAINING_THE_BLOOD_INTERACT_WITH_THE_ALTAR_DESCRIPTION = createLocalizationString({
	readable = "After obtaining the blood, interact with the altar near the obelisk dedicated to Gromma...",
	constant = "AFTER_OBTAINING_THE_BLOOD_INTERACT_WITH_THE_ALTAR_DESCRIPTION",
	export = true,
	text = {
		en = "After obtaining the blood, interact with the altar near the obelisk dedicated to Grommash Hellscream to begin a ritual, summoning a few waves of demons that must be defeated using Drain Soul while standing inside the purple rune on the ground. Defeat the final Searing Infernal this way to cause the Mysterious Traveler to appear.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "获得血液后，与格罗玛什·地狱咆哮方尖碑附近的祭坛互动以开始仪式，召唤出几波恶魔。你必须站在地面的紫色符文内使用吸取灵魂来击败它们。以此方式击败最终的灼热地狱火，就会使神秘旅行者出现。",
		-- TODO: tw = "",
	},
});
local CAST_DISPEL_OR_PURGE_ON_IT_DESCRIPTION = createLocalizationString({
	readable = "Cast Dispel or Purge on it.",
	constant = "CAST_DISPEL_OR_PURGE_ON_IT_DESCRIPTION",
	export = true,
	text = {
		en = "Cast Dispel or Purge on it.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "对它施放驱散或净化术。",
		-- TODO: tw = "",
	},
});
local DROP_A_TRAP_IN_ITS_PATH_TO_REMOVE_DESCRIPTION = createLocalizationString({
	readable = "Drop a trap in its path to remove its speed buff.",
	constant = "DROP_A_TRAP_IN_ITS_PATH_TO_REMOVE_DESCRIPTION",
	export = true,
	text = {
		en = "Drop a trap in its path to remove its speed buff.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在它的行进路线上放置陷阱，以移除其加速增益。",
		-- TODO: tw = "",
	},
});
local STAND_ON_THE_GREEN_DOT_AND_READ_THE_DESCRIPTION = createLocalizationString({
	readable = "Stand on the green dot and read the inscription to activate the hidden path. Blink from...",
	constant = "STAND_ON_THE_GREEN_DOT_AND_READ_THE_DESCRIPTION",
	export = true,
	text = {
		en = "Stand on the green dot and read the inscription to activate the hidden path. Blink from green dot to green dot without taking any steps or losing the Path of no Steps debuff.\n\nOnce you've reached the last green dot, you'll see another large carving. Blink to it and quickly read the inscription before the buff falls off to earn the Rune.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "站在绿点上阅读铭文以激活隐藏路径。在绿点之间闪现，期间不能移动任何一步，也不能失去“无步之路”减益。\n\n到达最后一个绿点后，你会看到另一处大型雕刻。闪现过去，并在增益消失前迅速阅读铭文，即可获得符文。",
		-- TODO: tw = "",
	},
});
local CHANNEL_HEALTH_FUNNEL_TO_HEALTH_WHILE_STANDING_ON_DESCRIPTION = createLocalizationString({
	readable = "Channel Health Funnel to 0 health while standing on the Altar of Thorns. You will be he...",
	constant = "CHANNEL_HEALTH_FUNNEL_TO_HEALTH_WHILE_STANDING_ON_DESCRIPTION",
	export = true,
	text = {
		en = "Channel Health Funnel to 0 health while standing on the Altar of Thorns. You will be healed to full and granted the Rune.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "站在荆棘祭坛上引导生命通道，直到生命值降至 0。你将被治疗至满血并获得符文。",
		-- TODO: tw = "",
	},
});
local BRING_THE_ABANDONED_SNAPJAW_EGG_TO_AN_EMPTY_DESCRIPTION = createLocalizationString({
	readable = "Bring the Abandoned Snapjaw Egg to an empty nest and interact with the hatchling afterw...",
	constant = "BRING_THE_ABANDONED_SNAPJAW_EGG_TO_AN_EMPTY_DESCRIPTION",
	export = true,
	text = {
		en = "Bring the Abandoned Snapjaw Egg to an empty nest and interact with the hatchling afterward.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "把被遗弃的咬鳍龟蛋带到空巢中，然后与幼崽互动。",
		-- TODO: tw = "",
	},
});
local HEAD_TO_NORTHWATCH_HOLD_AS_YOU_PASS_THE_DESCRIPTION = createLocalizationString({
	readable = "Head to Northwatch Hold. As you pass the main gate look to your left, you'll see a stab...",
	constant = "HEAD_TO_NORTHWATCH_HOLD_AS_YOU_PASS_THE_DESCRIPTION",
	export = true,
	text = {
		en = "Head to Northwatch Hold. As you pass the main gate look to your left, you'll see a stable with a chest on the roof. Go up and around to the right and jump down onto the wall behind the stable. Once there you can jump to the roof and loot the chest for the Rune. You need lockpicking (80) to open this chest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "前往北方城堡。穿过正门时向左看，你会看到一座马厩，屋顶上放着一个箱子。向右绕上去，跳到马厩后面的墙上。到达那里后，你可以跳到屋顶，打开箱子拾取符文。你需要开锁技能（80）才能打开这个箱子。",
		-- TODO: tw = "",
	},
});
local THE_HAND_WILL_OPEN_WHEN_YOU_RESURRECT_ANOTHER_DESCRIPTION = createLocalizationString({
	readable = "The hand will open when you resurrect another player.",
	constant = "THE_HAND_WILL_OPEN_WHEN_YOU_RESURRECT_ANOTHER_DESCRIPTION",
	export = true,
	text = {
		en = "The hand will open when you resurrect another player.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "当你复活另一名玩家时，这只手就会打开。",
		-- TODO: tw = "",
	},
});
local USE_DRAIN_SOUL_ON_HIM_DESCRIPTION = createLocalizationString({
	readable = "Use Drain Soul on him.",
	constant = "USE_DRAIN_SOUL_ON_HIM_DESCRIPTION",
	export = true,
	text = {
		en = "Use Drain Soul on him.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "对他使用吸取灵魂。",
		-- TODO: tw = "",
	},
});

ExportDB.OnTooltipDB.ForRatchet = [[~function(t, tooltipInfo)
	local reputation = t.reputation;
	if reputation < 42000 then
		local addRepInfo = _.Modules.FactionData.AddReputationTooltipInfo;
		if reputation < 20999 then
			addRepInfo(tooltipInfo, reputation, "Kill Pirates in Ratchet (To 11999 Honored)", 5, 20999);
		end
		addRepInfo(tooltipInfo, reputation, "Kill Pirates in Tanaris", 2.5, 42000);
	end
end]];

maproot(KALIMDOR, THE_BARRENS, {
	lore = "The Barrens is a vast, arid savannah. Dust devils swirl across the dry land and canyons cut the earth. Despite its inhospitable nature, numerous trade routes, including the major Gold Road, cross the Barrens. Centaur raiding parties are a constant threat, as are lions and thunder lizards. The orcs and tauren drove the quilboar tribes out of their lands, and the creatures now lair in the Barrens.\n\nIronforge dwarves have discovered a great Titan ruin in this region, and an enormous dig site and settlement has sprung up around it. Called Bael Modan, this fortified city is a common stop for the caravans that trundle across the dusty landscape. The goblin city of Ratchet, full of clanging coins, shining lights and debauchery, sprawls on the Barrens' eastern coast.",
	icon = 236717,
	groups = {
		n(ACHIEVEMENTS, {
			ach(750),	-- Explore The Barrens
		}),
		explorationHeader({
			exploration(1700),	-- Agama'gor
			exploration(359),	-- Bael Modan
			exploration(1701),	-- Blackthorn Ridge
			exploration(381),	-- Boulder Lode Mine
			exploration(1698),	-- Bramblescar
			exploration(378),	-- Camp Taurajo
			exploration(384),	-- Dreadmist Peak
			exploration(379),	-- Far Watch Post
			exploration(390),	-- Field of Giants
			exploration(1704),	-- Grol'dom Farm
			exploration(1702),	-- Honor's Stand
			exploration(387),	-- Lushwater Oasis
			exploration(385),	-- Northwatch Hold
			exploration(1697),	-- Raptor Grounds
			exploration(392),	-- Ratchet
			exploration(1316),	-- Razorfen Downs
			exploration(1717),	-- Razorfen Kraul
			exploration(380),	-- The Crossroads
			exploration(383),	-- The Dry Hills
			exploration(386),	-- The Forgotten Pools
			exploration(391),	-- The Merchant Coast
			exploration(1703),	-- The Mor'shan Rampart
			exploration(382),	-- The Sludge Fen
			exploration(388),	-- The Stagnant Oasis
			exploration(1699),	-- Thorn Hill
		}),
		n(FACTIONS, {
			faction(FACTION_RATCHET, {	-- Ratchet
				icon = 133784,
				OnTooltip = [[_.OnTooltipDB.ForRatchet]],
				maps = { TANARIS },
			}),
		}),
		n(FLIGHT_PATHS, {
			fp(77, {	-- Camp Taurajo, The Barrens
				cr = 10378,	-- Omusa Thunderhorn <Wind Rider Master>
				coord = { 44.4, 59.0, THE_BARRENS },
				races = HORDE_ONLY,
			}),
			fp(25, {	-- Crossroads, The Barrens
				cr = 3615,	-- Devrak <Wind Rider Master>
				coords = {
					{ 51.4, 30.2, THE_BARRENS },
				},
				races = HORDE_ONLY,
			}),
			fp(80, {	-- Ratchet, The Barrens
				cr = 16227,	-- Bragok <Flight Master>
				coords = {
					{ 63.0, 37.0, THE_BARRENS },
				},
			}),
		}),
		prof(FISHING, {
			i(6651, {	-- Broken Wine Bottle
				description = [[~L.DROPS_FROM_FISHING_IN_THE_SLUDGE_FEN_DESCRIPTION]],
			}),
		}),
		lockpicking({
			o(3714, {	-- Alliance Strongbox
				coord = { 49.6, 83.6, THE_BARRENS },
				races = HORDE_ONLY,
				requireSkill = LOCKPICKING,
				learnedAt = 1,
			}),
			o(123330, {	-- Buccaneer's Strongbox
				coord = { 65.0, 45.4, THE_BARRENS },
				requireSkill = LOCKPICKING,
				learnedAt = 1,
			}),
			o(129127, {	-- Gallywix's Lockbox
				coord = { 54.7, 5.6, THE_BARRENS },
				cost = { { "i", 8072, 1 } },	-- Silixiz's Tower Key
				requireSkill = LOCKPICKING,
				learnedAt = 70,
				groups = {
					i(8073),	-- Cache of Zanzil's Altered Mixture (QI!)
				},
			}),
			o(123462, {	-- The Jewel of the Southsea
				coord = { 65.0, 45.4, THE_BARRENS },
				requireSkill = LOCKPICKING,
				learnedAt = 25,
				groups = {
					i(7968, {	-- Southsea Treasure
						description = [[~L.WHEN_YOU_OPEN_THE_CHEST_POLLY_WILL_SPAWN_DESCRIPTION]],
						cost = {{ "i", 7970, 1 }},	-- E.C.A.C.
						cr = 7168,	-- Polly
					}),
				},
			}),
			o(105176, {	-- Venture Co. Strongbox
				coord = { 61.8, 3.9, THE_BARRENS },
				requireSkill = LOCKPICKING,
				learnedAt = 1,
			}),
		}),
		pickpocketing({
			applyclassicphase(SOD_PHASE_ONE, i(208768, {	-- Buccaneer's Matchbox
				coord = { 63.6, 49.2, THE_BARRENS },
				classes = { ROGUE },
				crs = {
					3384,	-- Southsea Privateer
					3383,	-- Southsea Cutthroat
					3381,	-- Southsea Brigand
					3382,	-- Southsea Cannoneer
				},
			})),
		}),
		n(QUESTS, {
			applyclassicphase(SOD_PHASE_TWO, q(79007, {	-- ...and that note you found (H)
				providers = {
					{ "o", 415106 },	-- Burned-Out Remains
					{ "o", 424010 },	-- Nailed Plank
				},
				coords = {
					{ 46.4, 73.9, THE_BARRENS },
					{ 37.5, 50.8, WESTFALL },
				},
				timeline = { ADDED_1_15_1 },
				races = HORDE_ONLY,
				lvl = 14,
				groups = {
					i(2459),	-- Swiftness Potion
					i(3388),	-- Strong Troll's Blood Potion
				},
			})),
			q(1153, {	-- A New Ore Sample
				sourceQuest = 893,	-- Weapons of Choice
				qg = 3433,	-- Tatternack Steelforge
				coord = { 45.10, 57.69, THE_BARRENS },
				maps = { THOUSAND_NEEDLES },
				races = HORDE_ONLY,
				lvl = 25,
				groups = {
					objective(1, {	-- 0/1 Unrefined Ore Sample
						provider = { "i", 5842 },	-- Unrefined Ore Sample
						crs = {
							4116,	-- Gravelsnout Surveyor
							4113,	-- Gravelsnout Digger
							14427,	-- Gibblesnik
						},
					}),
					i(6741),	-- Orcish War Sword
				},
			}),
			q(5043, {	-- Agamaggan's Agility
				sourceQuest = 5052,	-- Blood Shards of Agamaggan
				qg = 3430,	-- Mangletooth
				coord = { 44.55, 59.26, THE_BARRENS },
				races = HORDE_ONLY,
				repeatable = true,
				lvl = 14,
				groups = {
					objective(1, {	-- 0/4 Blood Shard
						cost = {{ "i", 5075, 4 }},	-- 4x Blood Shard
					}),
				},
			}),
			q(5042, {	-- Agamaggan's Strength
				sourceQuest = 5052,	-- Blood Shards of Agamaggan
				qg = 3430,	-- Mangletooth
				coord = { 44.55, 59.26, THE_BARRENS },
				races = HORDE_ONLY,
				repeatable = true,
				lvl = 14,
				groups = {
					objective(1, {	-- 0/4 Blood Shard
						cost = {{ "i", 5075, 4 }},	-- 4x Blood Shard
					}),
				},
			}),
			q(880, {	-- Altered Beings
				sourceQuests = {
					877,	-- The Stagnant Oasis
				},
				qgs = {
					3448,	-- Tonga Runetotem
				},
				coords = {
					{ 52.26, 31.92, THE_BARRENS },
				},
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/8 Altered Snapjaw Shell
						provider = { "i", 5098 },	-- Altered Snapjaw Shell
						cr = 3461,	-- Oasis Snapjaw
					}),
				},
			}),
			q(853, {	-- Apothecary Zamah
				sourceQuest = 848,	-- Fungal Spores
				qg = 3390,	-- Apothecary Helbrim
				qi = 5027,	-- Rendered Spores
				coord = { 51.44, 30.15, THE_BARRENS },
				maps = { THUNDER_BLUFF },
				races = HORDE_ONLY,
				lvl = 10,
				sym = {{ "select", "itemID",
					2458,	-- Elixir of Minor Fortitude
					2457,	-- Elixir of Minor Agility
					2456,	-- Minor Rejuvenation Potion
					2459,	-- Swiftness Potion
				}},
				groups = {
					i(5340),	-- Cauldron Stirrer
				},
			}),
			q(879, {	-- Betrayal from Within (1/2)
				sourceQuest = 5052,	-- Blood Shards of Agamaggan
				qg = 3430,	-- Mangletooth
				coord = { 44.55, 59.26, THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 17,
				groups = {
					objective(1, {	-- 0/1 Kuz's Skull
						provider = { "i", 5074 },	-- Kuz's Skull
						coord = { 44.6, 79.8, THE_BARRENS },
						cr = 3436,	-- Kuz
					}),
					objective(2, {	-- 0/1 Nak's Skull
						provider = { "i", 5073 },	-- Nak's Skull
						coord = { 43.8, 83.6, THE_BARRENS },
						cr = 3434,	-- Nak
					}),
					objective(3, {	-- 0/1 Lok's Skull
						provider = { "i", 5072 },	-- Lok's Skull
						coord = { 40.2, 80.6, THE_BARRENS },
						cr = 3435,	-- Lok Orcbane
					}),
				},
			}),
			q(906, {	-- Betrayal from Within (2/2)
				sourceQuest = 879,	-- Betrayal from Within (1/2)
				qg = 3430,	-- Mangletooth
				qi = 5072,	-- Lok's Skull
				coord = { 44.55, 59.26, THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 17,
				groups = {
					i(5316),	-- Barkshell Tunic
					i(5317),	-- Dry Moss Tunic
				},
			}),
			q(5052, {	-- Blood Shards of Agamaggan
				sourceQuest = 878,	-- Tribes at War
				qg = 3430,	-- Mangletooth
				coord = { 44.55, 59.26, THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 14,
				groups = {
					objective(1, {	-- 0/1 Blood Shard
						cost = {{ "i", 5075, 1 }},	-- Blood Shard
					}),
				},
			}),
			q(1838, {	-- Brutal Armor
				sourceQuest = 1825,	-- Speak with Thun'grim
				qg = 5878,	-- Thun'grim Firegaze
				qi = 7587,	-- Thun'grim's Instructions
				coord = { 57.23, 30.34, THE_BARRENS },
				maps = { HILLSBRAD_FOOTHILLS, RAZORFEN_KRAUL, STONETALON_MOUNTAINS },
				classes = { WARRIOR },
				races = HORDE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/15 Smoky Iron Ingot
						provider = { "i", 7126 },	-- Smoky Iron Ingot
						crs = {
							3999,	-- Windshear Digger
							4003,	-- Windshear Geomancer
							4004,	-- Windshear Overlord
							4002,	-- Windshear Stonecutter
							4001,	-- Windshear Tunnel Rat
							3998,	-- Windshear Vermin
						},
					}),
					objective(2, {	-- 0/10 Powdered Azurite
						provider = { "i", 7127 },	-- Powdered Azurite
						cr = 2269,	-- Hillsbrad Miner
					}),
					objective(3, {	-- 0/10 Iron Bar
						cost = {{ "i", 3575, 10 }},	-- 10x Iron Bar
					}),
					objective(4, {	-- 0/1 Vial of Phlogiston
						provider = { "i", 6841 },	-- Vial of Phlogiston
						cr = 6168,	-- Roogug
					}),
				},
			}),
			q(1848, {	-- Brutal Hauberk
				sourceQuest = 1838,	-- Brutal Armor
				qg = 5878,	-- Thun'grim Firegaze
				coord = { 57.23, 30.34, THE_BARRENS },
				classes = { WARRIOR },
				races = HORDE_ONLY,
				lvl = 20,
				groups = {
					i(7133),	-- Brutal Hauberk
				},
			}),
			q(1522, {	-- Call of Fire (1/5) [Orgrimmar]
				qg = 5892,	-- Searn Firewarder
				coord = { 37.8, 37.4, ORGRIMMAR },
				classes = { SHAMAN },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 10,
			}),
			q(1523, {	-- Call of Fire (1/5) [Thunder Bluff]
				qg = 5906,	-- Xanis Flameweaver
				coord = { 25.2, 21.0, THUNDER_BLUFF },
				classes = { SHAMAN },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 10,
			}),
			q(2983, {	-- Call of Fire (1/5) [Durotar]
				qg = 3173,	-- Swart <Shaman Trainer>
				coord = { 54.4, 42.6, DUROTAR },
				classes = { SHAMAN },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 10,
			}),
			q(2984, {	-- Call of Fire (1/5) [Mulgore]
				qg = 3066,	-- Narm Skychaser <Shaman Trainer>
				coord = { 48.4, 59.2, MULGORE },
				races = HORDE_ONLY,
				classes = { SHAMAN },
				isBreadcrumb = true,
				lvl = 10,
			}),
			q(1524, {	-- Call of Fire (2/5)
				sourceQuests = {
					1522,	-- Call of Fire (1/5) [Orgrimmar]
					1523,	-- Call of Fire (1/5) [Thunder Bluff]
					2983,	-- Call of Fire (1/5) [Durotar]
					2984,	-- Call of Fire (1/5) [Mulgore]
				},
				qg = 5907,	-- Kranal Fiss
				qi = 6653,	-- Torch of the Dormant Flame
				coord = { 55.8, 20.0, THE_BARRENS },
				races = HORDE_ONLY,
				classes = { SHAMAN },
				lvl = 10,
			}),
			q(1525, {	-- Call of Fire (3/5)
				sourceQuest = 1524,	-- Call of Fire (2/5)
				qg = 5900,	-- Telf Joolam
				coord = { 38.6, 58.8, DUROTAR },
				races = HORDE_ONLY,
				classes = { SHAMAN },
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Fire Tar
						provider = { "i", 5026 },	-- Fire Tar
						crs = {
							3269,	-- Razormane Geomancer
							3271,	-- Razormane Mystic
							3268,	-- Razormane Thornweaver
							3267,	-- Razormane Water Seeker
						},
					}),
					objective(2, {	-- 0/1 Reagent Pouch
						provider = { "i", 6652 },	-- Reagent Pouch
						cr = 3199,	-- Burning Blade Cultist
					}),
					i(6636),	-- Fire Sapta
				},
			}),
			q(1526, {	-- Call of Fire (4/5)
				sourceQuest = 1525,	-- Call of Fire (3/5)
				qg = 5900,	-- Telf Joolam
				qi = 6653,	-- Torch of the Dormant Flame
				coord = { 38.6, 58.8, DUROTAR },
				races = HORDE_ONLY,
				classes = { SHAMAN },
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Glowing Ember
						providers = {
							{ "i", 6655 },	-- Glowing Ember
							{ "i", 6636 },	-- Fire Sapta
						},
						coord = { 38.6, 58.2, DUROTAR },
						cr = 5893,	-- Minor Manifestation of Fire
					}),
				},
			}),
			q(1527, {	-- Call of Fire (5/5)
				sourceQuest = 1526,	-- Call of Fire (4/5)
				provider = { "o", 61934 },	-- Brazier of the Dormant Flame
				qi = 6654,	-- Torch of the Eternal Flame (PQI!)
				coord = { 38.9, 58.2, DUROTAR },
				races = HORDE_ONLY,
				classes = { SHAMAN },
				lvl = 10,
				groups = {
					recipe(3599),	-- Searing Totem
					i(5176, {	-- Fire Totem
						description = [[~L.YOU_MUST_KEEP_THIS_IN_YOUR_BAGS_FOREVER_DESCRIPTION]],
					}),
				},
			}),
			q(2985, {	-- Call of Water (1/9) [Durotar]
				qg = 3173,	-- Swart <Shaman Trainer>
				coord = { 54.4, 42.6, DUROTAR },
				classes = { SHAMAN },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 20,
			}),
			q(2986, {	-- Call of Water (1/9) [Mulgore]
				qg = 3066,	-- Narm Skychaser <Shaman Trainer>
				coord = { 48.4, 59.2, MULGORE },
				classes = { SHAMAN },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 20,
			}),
			q(1528, {	-- Call of Water (1/9) [Orgrimmar]
				qg = 5892,	-- Searn Firewarder
				coord = { 38.0, 37.7, ORGRIMMAR },
				classes = { SHAMAN },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 20,
			}),
			q(1529, {	-- Call of Water (1/9) [Thunder Bluff]
				qg = 5906,	-- Xanis Flameweaver
				coord = { 25.2, 20.5, THUNDER_BLUFF },
				classes = { SHAMAN },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 20,
			}),
			q(1530, {	-- Call of Water (2/9)
				sourceQuests = {
					2985,	-- Call of Water (1/9) [Durotar]
					2986,	-- Call of Water (1/9) [Mulgore]
					1528,	-- Call of Water (1/9) [Orgrimmar]
					1529,	-- Call of Water (1/9) [Thunder Bluff]
				},
				qg = 5901,	-- Islen Waterseer
				coord = { 65.8, 43.8, THE_BARRENS },
				classes = { SHAMAN },
				races = HORDE_ONLY,
				lvl = 20,
			}),
			q(1535, {	-- Call of Water (3/9)
				sourceQuest = 1530,	-- Call of Water (2/9)
				qg = 5899,	-- Brine
				coord = { 43.4, 77.4, THE_BARRENS },
				classes = { SHAMAN },
				races = HORDE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Filled Brown Waterskin
						providers = {
							{ "i", 7766 },	-- Filled Brown Waterskin
							{ "i", 7766 },	-- Empty Brown Waterskin
						},
						coord = { 44.0, 77.0, THE_BARRENS },
					}),
				},
			}),
			q(1536, {	-- Call of Water (4/9)
				sourceQuest = 1535,	-- Call of Water (3/9)
				qg = 5899,	-- Brine
				coord = { 43.4, 77.4, THE_BARRENS },
				maps = { HILLSBRAD_FOOTHILLS },
				classes = { SHAMAN },
				races = HORDE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Filled Red Waterskin
						providers = {
							{ "i", 7771 },	-- Filled Red Waterskin
							{ "i", 7768 },	-- Empty Red Waterskin
						},
						coord = { 62.0, 20.0, HILLSBRAD_FOOTHILLS },
					}),
				},
			}),
			q(1534, {	-- Call of Water (5/9)
				sourceQuest = 1536,	-- Call of Water (4/9)
				qg = 5899,	-- Brine
				coord = { 43.4, 77.4, THE_BARRENS },
				maps = { ASHENVALE },
				classes = { SHAMAN },
				races = HORDE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Filled Blue Waterskin
						providers = {
							{ "i", 7770 },	-- Filled Blue Waterskin
							{ "i", 7767 },	-- Empty Blue Waterskin
						},
						coord = { 33.0, 67.0, ASHENVALE },
					}),
				},
			}),
			q(220, {	-- Call of Water (6/9)
				sourceQuest = 1534,	-- Call of Water (5/9)
				qg = 5899,	-- Brine
				qi = 7810,	-- Vial of Purest Water
				coord = { 43.4, 77.4, THE_BARRENS },
				classes = { SHAMAN },
				races = HORDE_ONLY,
				lvl = 20,
				groups = {
					i(6637),	-- Water Sapta
				},
			}),
			q(63, {		-- Call of Water (7/9)
				sourceQuest = 1534,	-- Call of Water (6/9)
				qg = 5901,	-- Islen Waterseer
				coord = { 65.8, 43.8, THE_BARRENS },
				maps = { SILVERPINE_FOREST },
				classes = { SHAMAN },
				races = HORDE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Corrupt Manifestation's Bracers
						providers = {
							{ "i", 7812 },	-- Corrupt Manifestation's Bracers
							{ "i", 7811 },	-- Remaining Drops of Purest Water
						},
						coord = { 38.8, 44.3, SILVERPINE_FOREST },
						cr = 5894,	-- Corrupt Minor Manifestation of Water
					}),
				},
			}),
			q(100, {	-- Call of Water (8/9)
				sourceQuest = 1534,	-- Call of Water (7/9)
				provider = { "o", 113791 },	-- Brazier of Everfount
				coord = { 38.3, 44.6, SILVERPINE_FOREST },
				classes = { SHAMAN },
				races = HORDE_ONLY,
				lvl = 20,
			}),
			q(96, {	-- Call of Water (9/9)
				sourceQuest = 100,	-- Call of Water (8/9)
				qg = 5895,	-- Minor Manifestation of Water
				qi = 7813,	-- Shard of Water
				coord = { 38.6, 44.6, SILVERPINE_FOREST },
				classes = { SHAMAN },
				races = HORDE_ONLY,
				lvl = 20,
				groups = {
					recipe(5394),	-- Healing Stream Totem
					i(5177, {	-- Water Totem
						description = [[~L.YOU_MUST_KEEP_THIS_IN_YOUR_BAGS_FOREVER_DESCRIPTION]],
					}),
				},
			}),
			q(1103, {	-- Call of Water (Water Sapta) [Silverpine Forest]
				sourceQuest = 100,	-- Call of Water (8/9)
				qg = 7007,	-- Tiev Mordune
				coord = { 37.3, 44.1, SILVERPINE_FOREST },
				classes = { SHAMAN },
				races = HORDE_ONLY,
				repeatable = true,
				lvl = 20,
				groups = {
					i(6637),	-- Water Sapta
				},
			}),
			q(855, {	-- Centaur Bracers
				qg = 3389,	-- Regthar Deathgate
				coords = {
					{ 45.34, 28.42, THE_BARRENS },
				},
				races = HORDE_ONLY,
				lvl = 9,
				groups = {
					objective(1, {	-- 0/15 Centaur Bracers
						provider = { "i", 5030 },	-- Centaur Bracers
						crs = {
							3394,	-- Barak Kodobane
							5838,	-- Brokespear
							3396,	-- Hezrul Bloodmark
							3397,	-- Kolkar Bloodcharger
							9524,	-- Kolkar Invader
							3275,	-- Kolkar Marauder
							3274,	-- Kolkar Pack Runner
							3273,	-- Kolkar Stormer
							9523,	-- Kolkar Stormseer
							3272,	-- Kolkar Wrangler
							5841,	-- Rocklance
							5837,	-- Stonearm
							3395,	-- Verog the Dervish
							9456,	-- Warlord Krom'zar
						},
					}),
					i(5346),	-- Orcish Battle Bow
					i(5344),	-- Pointed Axe
					i(5345),	-- Stonewood Hammer
				},
			}),
			q(819, {	-- Chen's Empty Keg (1/3)
				provider = { "o", 3238 },	-- Chen's Empty Keg
				qi = 4926,	-- Chen's Empty Keg (PQI!)
				coords = {
					{ 37.9, 16.1, THE_BARRENS },
					{ 43.8, 12.2, THE_BARRENS },
					{ 57.1, 9.0, THE_BARRENS },
					{ 55.8, 20.0, THE_BARRENS },
					{ 55.7, 27.3, THE_BARRENS },
					{ 54.7, 37.2, THE_BARRENS },
					{ 56.5, 43.6, THE_BARRENS },
					{ 41.8, 38.7, THE_BARRENS },
					{ 45.0, 62.2, THE_BARRENS },
				},
				races = HORDE_ONLY,
				lvl = 11,
			}),
			q(821, {	-- Chen's Empty Keg (2/3)
				sourceQuest = 819,	-- Chen's Empty Keg (1/3)
				qg = 3292,	-- Brewmaster Drohn
				coord = { 62.27, 38.39, THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 11,
				groups = {
					objective(1, {	-- 0/5 Savannah Lion Tusk
						provider = { "i", 4893 },	-- Savannah Lion Tusk
						crs = {
							3243,	-- Savannah Highmane
							3415,	-- Savannah Huntress
							3416,	-- Savannah Matriarch
							3425,	-- Savannah Prowler
							3241,	-- Savannah Patriarch
						},
					}),
					objective(2, {	-- 0/5 Plainstrider Kidney
						provider = { "i", 4894 },	-- Plainstrider Kidney
						crs = {
							3246,	-- Fleeting Plainstrider
							3244,	-- Greater Plainstrider
							3245,	-- Ornery Plainstrider
						},
					}),
					objective(3, {	-- 0/1 Thunder Lizard Horn
						provider = { "i", 4895 },	-- Thunder Lizard Horn
						crs = {
							3240,	-- Stormsnout
							5832,	-- Thunderstomp
							3239,	-- Thunderhead
						},
					}),
					i(4952),	-- Stormstout
				},
			}),
			q(822, {	-- Chen's Empty Keg (3/3)
				sourceQuest = 821,	-- Chen's Empty Keg (2/3)
				qg = 3292,	-- Brewmaster Drohn
				coord = { 62.27, 38.39, THE_BARRENS },
				races = HORDE_ONLY,
				repeatable = true,
				lvl = 11,
				groups = {
					objective(1, {	-- 0/5 Lightning Gland
						provider = { "i", 4898 },	-- Lightning Gland
						cr = 3238,	-- Stormhide
					}),
					objective(2, {	-- 0/1 Thunderhawk Saliva Gland
						provider = { "i", 4897 },	-- Thunderhawk Saliva Gland
						cr = 3249,	-- Greater Thunderhawk
					}),
					objective(3, {	-- 0/1 Kodo Liver
						provider = { "i", 4896 },	-- Kodo Liver
						crs = {
							3236,	-- Barrens Kodo
							3235,	-- Greater Barrens Kodo
							3234,	-- Lost Barrens Kodo
							3237,	-- Wooly Kodo
							3474,	-- Lakota'mani
						},
					}),
					i(4953),	-- Trogg Brew / Trogg Ale [CATA+]
				},
			}),
			q(4961, {	-- Cleansing of the Orb of Orahil
				sourceQuest = 1799,	-- Fragments of the Orb of Orahil
				qg = 6546,	-- Tabetha
				coord = { 46.0, 57.0, DUSTWALLOW_MARSH },
				classes = { WARLOCK },
				lvl = 35,
				groups = {
					objective(1, {	-- 0/1 Demon of the Orb slain
						provider = { "n", 6549 },	-- Demon of the Orb
					}),
				},
			}),
			q(1796, {	-- Components for the Enchanted Gold Bloodrobe (1/5)
				sourceQuests = {
					4736,	-- In Search of Menara Voidrender (Ironforge)
					4737,	-- In Search of Menara Voidrender (Orgrimmar)
					4738,	-- In Search of Menara Voidrender (Stormwind)
					4739,	-- In Search of Menara Voidrender (Undercity)
				},
				qg = 6266,	-- Menara Voidrender
				coord = { 62.4, 35.4, THE_BARRENS },
				classes = { WARLOCK },
				lvl = 31,
				groups = {
					objective(1, {	-- 0/1 Robes of Arcana
						cost = {{ "i", 5770, 1 }},	-- Robes of Arcana
					}),
				},
			}),
			q(4781, {	-- Components for the Enchanted Gold Bloodrobe (2/5)
				sourceQuest = 1796,	-- Components for the Enchanted Gold Bloodrobe (1/5)
				qg = 6266,	-- Menara Voidrender
				coord = { 62.4, 35.4, THE_BARRENS },
				classes = { WARLOCK },
				lvl = 31,
				groups = {
					objective(1, {	-- 0/1 Gold Bar
						cost = {{ "i", 3577, 1 }},	-- Gold Bar
					}),
				},
			}),
			q(4782, {	-- Components for the Enchanted Gold Bloodrobe (3/5)
				sourceQuest = 4781,	-- Components for the Enchanted Gold Bloodrobe (2/5)
				qg = 2670,	-- Xizk Goodstitch
				coord = { 28.6, 76.8, STRANGLETHORN_VALE },
				classes = { WARLOCK },
				lvl = 31,
			}),
			q(4783, {	-- Components for the Enchanted Gold Bloodrobe (4/5)
				sourceQuest = 4782,	-- Components for the Enchanted Gold Bloodrobe (3/5)
				qg = 6266,	-- Menara Voidrender
				coord = { 62.4, 35.4, THE_BARRENS },
				maps = { DESOLACE },
				classes = { WARLOCK },
				lvl = 31,
				groups = {
					objective(1, {	-- 0/10 Vial of Hatefury Blood
						provider = { "i", 6989 },	-- Vial of Hatefury Blood
						crs = {
							4673,	-- Hatefury Betrayer
							4672,	-- Hatefury Felsworn
							4675,	-- Hatefury Hellcaller
							4670,	-- Hatefury Rogue
							4674,	-- Hatefury Shadowstalker
							4671,	-- Hatefury Trickster
							14225,	-- Prince Kellen
						},
					}),
					objective(2, {	-- 0/1 Lesser Infernal Stone
						provider = { "i", 6990 },	-- Lesser Infernal Stone
						cr = 4676,	-- Lesser Infernal
					}),
				},
			}),
			q(4784, {	-- Components for the Enchanted Gold Bloodrobe (5/5)
				sourceQuest = 4783,	-- Components for the Enchanted Gold Bloodrobe (4/5)
				qg = 6266,	-- Menara Voidrender
				coord = { 62.4, 35.4, THE_BARRENS },
				maps = { ARATHI_HIGHLANDS },
				classes = { WARLOCK },
				lvl = 31,
				groups = {
					objective(1, {	-- 0/1 Fine Gold Thread
						provider = { "i", 12293 },	-- Fine Gold Thread
					}),
					objective(2, {	-- 0/2 Smoldering Coal
						provider = { "i", 6991 },	-- Smoldering Coal
						cr = 2760,	-- Burning Exile
					}),
					objective(3, {	-- 0/1 Soul Shard
						cost = {{ "i", 6265, 1 }},	-- Soul Shard
					}),
				},
			}),
			q(899, {	-- Consumed by Hatred
				qg = 3432,	-- Mankrik
				coords = {
					{ 51.95, 31.58, THE_BARRENS },
				},
				races = HORDE_ONLY,
				lvl = 14,
				groups = {
					objective(1, {	-- 0/60 Bristleback Quilboar Tusk
						provider = { "i", 5085 },	-- Bristleback Quilboar Tusk
						crs = {
							3263,	-- Bristleback Geomancer
							3258,	-- Bristleback Hunter
							3261,	-- Bristleback Thornweaver
							3260,	-- Bristleback Water Seeker
						},
					}),
					i(5314),	-- Boar Hunter's Cape
					i(6477),	-- Grassland Sash
				},
			}),
			q(4021, {	-- Counterattack!
				sourceQuest = 852,	-- Hezrul Bloodmark
				qg = 3389,	-- Regthar Deathgate
				coords = {
					{ 45.34, 28.42, THE_BARRENS },
				},
				races = HORDE_ONLY,
				lvl = 11,
				groups = {
					objective(1, {	-- 0/1 Piece of Krom'zar's Banner
						provider = { "i", 11227 },	-- Piece of Krom'zar's Banner
						cr = 9456,	-- Warlord Krom'zar
					}),
				},
			}),
			q(913, {	-- Cry of the Thunderhawk
				sourceQuest = 907,	-- Enraged Thunder Lizards
				qg = 3387,	-- Jorn Skyseer
				coord = { 44.86, 59.13, THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Thunderhawk Wings
						provider = { "i", 5164 },	-- Thunderhawk Wings
						crs = {
							3249,	-- Greater Thunderhawk
							3424,	-- Thunderhawk Cloudscraper
							3247,	-- Thunderhawk Hatchling
						},
					}),
					i(5302),	-- Cobalt Buckler
					i(5306),	-- Wind Rider Staff
					i(5299),	-- Gloves of the Moon
				},
			}),
			q(6129, {	-- Curing the Sick (H)
				sourceQuest = 6128,	-- Gathering the Cure
				qg = 3448,	-- Tonga Runetotem
				coord = { 52.2, 31.8, THE_BARRENS },
				races = HORDE_ONLY,
				classes = { DRUID },
				lvl = 14,
				groups = {
					objective(1, {	-- 0/10 Sickly Gazelle cured
						provider = { "i", 15826 },	-- Curative Animal Salve
						cr = 12296,	-- Sickly Gazelle
					}),
					i(15866),	-- Veildust Medicine Bag
				},
			}),
			applyclassicphase(SOD_PHASE_ONE, q(78266, {	-- Dark Iron Ordinance
				sourceQuest = 78284,	-- Grizzby HQT
				qg = 211653,	-- Grizzby
				coord = { 61.8, 39.4, THE_BARRENS },
				maps = { WETLANDS, ARATHI_HIGHLANDS },
				lvl = 20,
				groups = {
					objective(1, {	-- 0/20 Dark Iron Ordinance
						provider = { "i", 210138 },	-- Dark Iron Ordinance
						coord = { 61.4, 29.6, WETLANDS },
						crs = {
							1051,	-- Dark Iron Dwarf
							1052,	-- Dark Iron Saboteur
							1053,	-- Dark Iron Tunneler
							1054,	-- Dark Iron Demolitionist
						},
					}),
				},
			})),
			q(1069, {	-- Deepmoss Spider Eggs
				qg = 3446,	-- Mebok Mizzyrix
				coord = { 62.37, 37.32, THE_BARRENS },
				maps = { STONETALON_MOUNTAINS },
				lvl = 15,
				groups = {
					objective(1, {	-- 0/15 Deepmoss Egg
						providers = {
							{ "i", 5570 },	-- Deepmoss Egg
							{ "o", 19542 },	-- Deepmoss Eggs
						},
					}),
				},
			}),
			q(1716, {	-- Devourer of Souls [Stormwind City]
				sourceQuest = 1717,	-- Gakin's Summons (Succubus)
				qg = 6122,	-- Gakin the Darkbinder
				coords = {
					{ 25.4, 78.4, STORMWIND_CITY },
				},
				races = { HUMAN, GNOME },
				classes = { WARLOCK },
				isBreadcrumb = true,
				lvl = 20,
			}),
			q(862, {	-- Dig Rat Stew
				qg = 3443,	-- Grub
				coord = { 55.31, 31.79, THE_BARRENS },
				requireSkill = COOKING,
				races = HORDE_ONLY,
				lvl = 15,
				sym = {{ "select", "itemID", 5478 }},	-- Dig Rat Stew
				groups = {
					objective(1, {	-- 0/8 Dig Rat
						cost = {{ "i", 5051, 8 }},	-- 8x Dig Rat
					}),
					i(10919),	-- Apothecary Gloves
					i(5487),	-- Recipe: Dig Rat Stew (RECIPE!)
				},
			}),
			q(871, {	-- Disrupt the Attacks / In Defense of Far Watch [CATA+]
				sourceQuests = {
					854,	-- Journey to the Crossroads
				},
				qgs = {
					3429,	-- Thork
				},
				coords = {
					{ 51.50, 30.86, THE_BARRENS },
				},
				races = HORDE_ONLY,
				lvl = 9,
				groups = {
					objective(1, {	-- 0/8 Razormane Water Seeker slain
						provider = { "n", 3267 },	-- Razormane Water Seeker
					}),
					objective(2, {	-- 0/8 Razormane Thornweaver slain
						provider = { "n", 3268 },	-- Razormane Thornweaver
					}),
					objective(3, {	-- 0/3 Razormane Hunter slain
						provider = { "n", 3265 },	-- Razormane Hunter
					}),
				},
			}),
			q(1515, {	-- Dogran's Captivity
				sourceQuest = 1511,	-- Ken'zigla's Draught
				qg = 5911,	-- Grunt Logmar
				qi = 6624,	-- Ken'zigla's Draught
				coord = { 44.6, 59.2, THE_BARRENS },
				races = { ORC, UNDEAD },
				classes = { WARLOCK },
				lvl = 20,
			}),
			q(6385, {	-- Doras the Wind Rider Master
				sourceQuest = 6384,	-- Ride to Orgrimmar
				qg = 6929,	-- Innkeeper Gryshka
				qi = 16307,	-- Gryshka's Letter
				coord = { 54.09, 68.43, ORGRIMMAR },
				races = { ORC, TROLL },
				lvl = 10,
			}),
			q(881, {	-- Echeyakee
				sourceQuests = {
					903,	-- Prowlers of the Barrens
				},
				qg = 3338,	-- Sergra Darkthorn
				coords = {
					{ 52.23, 31.01, THE_BARRENS },
				},
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Echeyakee's Hide
						providers = {
							{ "i", 5100 },	-- Echeyakee's Hide
							{ "i", 10327 },	-- Horn of Echeyakee
						},
						coords = {
							{ 55.8, 17.2, THE_BARRENS },
						},
						cr = 3475,	-- Echeyakee
					}),
				},
			}),
			q(868, {	-- Egg Hunt
				qg = 3428,	-- Korran
				coord = { 51.07, 29.62, THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 17,
				groups = {
					objective(1, {	-- 0/12 Silithid Egg
						providers = {
							{ "i", 5058 },	-- Silithid Egg
							{ "o", 3685 },	-- Silithid Mound
							{ "i", 5059 },	-- Digging Claw
						},
					}),
					i(6503),	-- Harlequin Robes
					i(6502),	-- Violet Scale Armor
				},
			}),
			q(907, {	-- Enraged Thunder Lizards
				sourceQuest = 882,	-- Ishamuhale
				qg = 3387,	-- Jorn Skyseer
				coord = { 44.86, 59.13, THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/3 Thunder Lizard Blood
						provider = { "i", 5143 },	-- Thunder Lizard Blood
						crs = {
							3240,	-- Stormsnout
							3239,	-- Thunderhead
						},
					}),
				},
			}),
			applyclassicphase(SOD_PHASE_ONE, q(78265, {	-- Fish Oil
				sourceQuest = 78284,	-- Grizzby HQT
				qg = 211653,	-- Grizzby
				coord = { 61.8, 39.4, THE_BARRENS },
				maps = { ARATHI_HIGHLANDS, BLACKFATHOM_DEEPS, DESOLACE, DUSTWALLOW_MARSH, FERALAS, HILLSBRAD_FOOTHILLS, STRANGLETHORN_VALE, SWAMP_OF_SORROWS, WETLANDS },
				cost = { { "i", 17058, 24 } },	-- Fish Oil
				lvl = 20,
			})),
			q(1503, {	-- Forged Steel
				sourceQuest = 1502,	-- Thun'grim Firegaze
				qg = 5878,	-- Thun'grim Firegaze
				coord = { 57.23, 30.34, THE_BARRENS },
				races = HORDE_ONLY,
				classes = { WARRIOR },
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Forged Steel Bars
						providers = {
							{ "i", 6534 },	-- Forged Steel Bars
							{ "o", 58369 },	-- Stolen Iron Chest
						},
						coord = { 55.0, 26.6, THE_BARRENS },
					}),
					i(7326),	-- Thun'grim's Axe
					i(7327),	-- Thun'grim's Dagger
					i(7328),	-- Thun'grim's Mace
					i(7329),	-- Thun'grim's Sword
				},
			}),
			q(1799, {	-- Fragments of the Orb of Orahil
				sourceQuests = {
					4965,	-- Knowledge of the Orb of Orahil [Ironforge]
					4967,	-- Knowledge of the Orb of Orahil [Orgrimmar]
					4968,	-- Knowledge of the Orb of Orahil [Stormwind]
					4969,	-- Knowledge of the Orb of Orahil [Undercity]
				},
				qg = 6266,	-- Menara Voidrender
				coord = { 62.4, 35.4, THE_BARRENS },
				maps = { DESOLACE, DUSTWALLOW_MARSH },
				classes = { WARLOCK },
				lvl = 35,
				groups = {
					objective(1, {	-- 0/1 Infernal Orb
						provider = { "i", 7291 },	-- Infernal Orb
						coord = { 55.0, 77.8, DESOLACE },
						cr = 4668,	-- Burning Blade Summoner
					}),
				},
			}),
			q(898, {	-- Free From the Hold
				qg = 3465,	-- Gilthares Firebough
				coord = { 61.96, 54.97, THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 13,
				groups = {
					objective(1, {	-- Escort Gilthares Firebough back to Ratchet
						provider = { "n", 3465 },	-- Gilthares Firebough
					}),
					i(5311),	-- Buckled Boots
					i(5312),	-- Riveted Gauntlets
				},
			}),
			q(848, {	-- Fungal Spores
				qg = 3390,	-- Apothecary Helbrim
				coords = {
					{ 51.44, 30.15, THE_BARRENS },
				},
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/4 Fungal Spores
						providers = {
							{ "i", 5012 },	-- Fungal Spores
							{ "o", 3640 },	-- Laden Mushroom
						},
					}),
				},
			}),
			q(843, {	-- Gann's Reclamation
				qg = 3341,	-- Gann Stonespire
				coord = { 46.08, 76.37, THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 17,
				groups = {
					objective(1, {	-- 0/15 Bael'dun Excavator slain
						provider = { "n", 3374 },	-- Bael'dun Excavator
					}),
					objective(2, {	-- 0/5 Bael'dun Foreman slain
						provider = { "n", 3375 },	-- Bael'dun Foreman
					}),
					objective(3, {	-- 0/1 Khazgorm's Journal
						provider = { "i", 5006 },	-- Khazgorm's Journal
						coord = { 47.8, 85.6, THE_BARRENS },
						cr = 3392,	-- Prospector Khazgorm <Explorers' League>
					}),
				},
			}),
			q(6128, {	-- Gathering the Cure (H)
				sourceQuest = 6127,	-- The Principal Source [H]
				qg = 3448,	-- Tonga Runetotem
				coord = { 52.2, 31.8, THE_BARRENS },
				races = HORDE_ONLY,
				classes = { DRUID },
				lvl = 14,
				groups = {
					objective(1, {	-- 0/5 Earthroot
						cost = {{ "i", 2449, 5 }},	-- 5x Earthroot
					}),
					objective(2, {	-- 0/5 Kodo Horn
						provider = { "i", 15852 },	-- Kodo Horn
						crs = {
							3236,	-- Barrens Kodo
							3234,	-- Lost Barrens Kodo
						},
					}),
				},
			}),
			q(3634, {	-- Gnome Engineering [A]
				altQuests = {
					3526,	-- Goblin Engineering
					3629,	-- Goblin Engineering
					3630,	-- Gnome Engineering
					3632,	-- Gnome Engineering
					3633,	-- Goblin Engineering
					-- 3634,	-- Gnome Engineering
					3635,	-- Gnome Engineering
					3637,	-- Gnome Engineering
					4181,	-- Goblin Engineering
				},
				qg = 3494,	-- Tinkerwiz <Journeyman Engineer>
				qi = 10789,	-- Manual of Engineering Disciplines
				coord = { 62.6, 36.2, THE_BARRENS },
				races = ALLIANCE_ONLY,
				requireSkill = ENGINEERING,
				learnedAt = 200,
				lvl = 30,
			}),
			q(3637, {	-- Gnome Engineering [H]
				altQuests = {
					3526,	-- Goblin Engineering
					3629,	-- Goblin Engineering
					3630,	-- Gnome Engineering
					3632,	-- Gnome Engineering
					3633,	-- Goblin Engineering
					3634,	-- Gnome Engineering
					3635,	-- Gnome Engineering
					-- 3637,	-- Gnome Engineering
					4181,	-- Goblin Engineering
				},
				qg = 3494,	-- Tinkerwiz <Journeyman Engineer>
				qi = 10789,	-- Manual of Engineering Disciplines
				coord = { 62.6, 36.2, THE_BARRENS },
				races = HORDE_ONLY,
				requireSkill = ENGINEERING,
				learnedAt = 200,
				lvl = 30,
			}),
			q(3633, {	-- Goblin Engineering [H]
				altQuests = {
					3526,	-- Goblin Engineering
					3629,	-- Goblin Engineering
					3630,	-- Gnome Engineering
					3632,	-- Gnome Engineering
					-- 3633,	-- Goblin Engineering
					3634,	-- Gnome Engineering
					3635,	-- Gnome Engineering
					3637,	-- Gnome Engineering
					4181,	-- Goblin Engineering
				},
				qg = 3494,	-- Tinkerwiz <Journeyman Engineer>
				qi = 10789,	-- Manual of Engineering Disciplines
				coord = { 62.6, 36.2, THE_BARRENS },
				races = HORDE_ONLY,
				requireSkill = ENGINEERING,
				learnedAt = 200,
				lvl = 30,
			}),
			q(875, {	-- Harpy Lieutenants
				sourceQuest = 867,	-- Harpy Raiders
				qg = 3449,	-- Darsok Swiftdagger
				coords = {
					{ 51.62, 30.90, THE_BARRENS },
				},
				races = HORDE_ONLY,
				lvl = 12,
				groups = {
					objective(1, {	-- 0/6 Harpy Lieutenant Ring
						provider = { "i", 5065 },	-- Harpy Lieutenant Ring
						cr = 3278,	-- Witchwing Slayer
					}),
				},
			}),
			q(867, {	-- Harpy Raiders
				qg = 3449,	-- Darsok Swiftdagger
				coords = {
					{ 51.6, 30.9, THE_BARRENS },
				},
				races = HORDE_ONLY,
				lvl = 12,
				groups = {
					objective(1, {	-- 0/8 Witchwing Talon
						provider = { "i", 5064 },	-- Witchwing Talon
						crs = {
							3452,	-- Serena Bloodfeather
							3279,	-- Witchwing Ambusher
							3276,	-- Witchwing Harpy
							3277,	-- Witchwing Roguefeather
							3278,	-- Witchwing Slayer
							3280,	-- Witchwing Windcaller
						},
					}),
				},
			}),
			q(1738, {	-- Heartswood
				sourceQuest = 1716,	-- Devourer of Souls [Stormwind City]
				qg = 6244,	-- Takar the Seer
				coord = { 49.2, 57.0, THE_BARRENS },
				maps = { ASHENVALE },
				races = { HUMAN, GNOME },
				classes = { WARLOCK },
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Heartswood
						providers = {
							{ "i", 6912 },	-- Heartswood
							{ "o", 93192 },	-- Heartswood
						},
						coord = { 31.0, 31.0, ASHENVALE },
					}),
				},
			}),
			q(852, {	-- Hezrul Bloodmark
				sourceQuests = {
					851,	-- Verog the Dervish
				},
				qg = 3389,	-- Regthar Deathgate
				coords = {
					{ 45.34, 28.42, THE_BARRENS },
				},
				races = HORDE_ONLY,
				lvl = 11,
				groups = {
					objective(1, {	-- 0/1 Hezrul's Head
						provider = { "i", 5025 },	-- Hezrul's Head
						coords = {
							{ 46.8, 38.6, THE_BARRENS },
						},
						cr = 3396,	-- Hezrul Bloodmark
					}),
					i(5351),	-- Bounty Hunter's Ring
				},
			}),
			q(3514, {	-- Horde Presence
				sourceQuest = 3513,	-- The Runed Scroll
				qg = 8582,	-- Kadrak
				coord = { 48.12, 5.42, THE_BARRENS },
				maps = { STONETALON_MOUNTAINS },
				races = HORDE_ONLY,
				lvl = 15,
				groups = {
					objective(1, {	-- Rynthariel the Keymaster slain
						providers = {
							{ "n", 8518 },	-- Rynthariel the Keymaster
							{ "i", 10622 },	-- Kadrak's Flag
						},
						coord = { 29.8, 17.6, STONETALON_MOUNTAINS },
					}),
					i(10653),	-- Trailblazer Boots
					i(10654),	-- Jutebraid Gloves
				},
			}),
			q(4736, {	-- In Search of Menara Voidrender (Ironforge)
				qg = 5172,	-- Briarthorn
				coord = { 50.2, 6.0, IRONFORGE },
				classes = { WARLOCK },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
				lvl = 31,
			}),
			q(4737, {	-- In Search of Menara Voidrender (Orgrimmar)
				qg = 3326,	-- Zevrost
				coord = { 48.4, 45.6, ORGRIMMAR },
				classes = { WARLOCK },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 31,
			}),
			q(4738, {	-- In Search of Menara Voidrender (Stormwind)
				qg = 461,	-- Demisette Cloyce <Warlock Trainer>
				coords = {
					{ 25.4, 78.2, STORMWIND_CITY },
				},
				classes = { WARLOCK },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
				lvl = 31,
			}),
			q(4739, {	-- In Search of Menara Voidrender (Undercity)
				qg = 4563,	-- Kaal Soulreaper
				coord = { 86.0, 15.6, UNDERCITY },
				classes = { WARLOCK },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 31,
			}),
			q(858, {	-- Ignition
				qg = 3439,	-- Wizzlecrank's Shredder
				coords = {
					{ 56.52, 7.45, THE_BARRENS },
				},
				lvl = 13,
				groups = {
					objective(1, {	-- 0/1 Ignition Key
						provider = { "i", 5050 },	-- Ignition Key
						coords = {
							{ 56.2, 8.6, THE_BARRENS },
						},
						cr = 3445,	-- Supervisor Lugwizzle
					}),
				},
			}),
			q(873, {	-- Isha Awak
				sourceQuest = 874,	-- Mahren Skyseer
				qg = 3388,	-- Mahren Skyseer
				coord = { 65.83, 43.85, THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Heart of Isha Awak
						provider = { "i", 5104 },	-- Heart of Isha Awak
						coords = {
							{ 65.6, 47.0, THE_BARRENS },
							{ 64.2, 50.6, THE_BARRENS },
							{ 63.6, 53.6, THE_BARRENS },
						},
						cr = 3476,	-- Isha Awak
					}),
					i(5356),	-- Branding Rod
					i(5357),	-- Ward of the Vale
					i(5355),	-- Beastmaster's Girdle
				},
			}),
			q(882, {	-- Ishamuhale
				sourceQuest = 3261,	-- Jorn Skyseer
				qg = 3387,	-- Jorn Skyseer
				coord = { 44.86, 59.13, THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Ishamuhale's Fang
						providers = {
							{ "i", 5101 },	-- Ishamuhale's Fang
							{ "i", 10338 },	-- Fresh Zhevra Carcass
						},
						coord = { 59.8, 30.6, THE_BARRENS },
						cr = 3257,	-- Ishamuhale
					}),
					i(10338, {	-- Fresh Zhevra Carcass
						crs = {
							3426,	-- Zhevra Charger
							3466,	-- Zhevra Courser
							3242,	-- Zhevra Runner
						},
					}),
				},
			}),
			q(3261, {	-- Jorn Skyseer
				sourceQuest = 905,	-- The Angry Scytheclaws
				qg = 3338,	-- Sergra Darkthorn
				coord = { 52.23, 31.01, THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 10,
			}),
			q(854, {	-- Journey to the Crossroads
				qg = 3418,	-- Kirge Sternhorn
				coord = { 44.8, 58.6, THE_BARRENS },
				races = { TAUREN },
				isBreadcrumb = true,
				lvl = 9,
			}),
			q(4967, {	-- Knowledge of the Orb of Orahil [Orgrimmar]
				qg = 3326,	-- Zevrost
				coord = { 48.4, 45.6, ORGRIMMAR },
				classes = { WARLOCK },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 35,
			}),
			q(4965, {	-- Knowledge of the Orb of Orahil [Ironforge]
				qg = 5172,	-- Briarthorn
				coord = { 50.2, 6.0, IRONFORGE },
				classes = { WARLOCK },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
				lvl = 35,
			}),
			q(4968, {	-- Knowledge of the Orb of Orahil [Stormwind]
				qg = 461,	-- Demisette Cloyce <Warlock Trainer>
				coords = {
					{ 25.4, 78.2, STORMWIND_CITY },
				},
				classes = { WARLOCK },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
				lvl = 35,
			}),
			q(4969, {	-- Knowledge of the Orb of Orahil [Undercity]
				qg = 4563,	-- Kaal Soulreaper
				coord = { 86.0, 15.6, UNDERCITY },
				classes = { WARLOCK },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 35,
			}),
			q(850, {	-- Kolkar Leaders
				qgs = {
					3389,	-- Regthar Deathgate
				},
				coords = {
					{ 45.34, 28.42, THE_BARRENS },
				},
				races = HORDE_ONLY,
				lvl = 11,
				groups = {
					objective(1, {	-- 0/1 Kodobane's Head
						provider = { "i", 5022 },	-- Kodobane's Head
						coords = {
							{ 42.8, 23.6, THE_BARRENS },
						},
						cr = 3394,	-- Barak Kodobane
					}),
				},
			}),
			q(883, {	-- Lakota'mani
				qs = 5099,	-- Hoof of Lakota'mani (QS!)
				races = HORDE_ONLY,
				lvl = 10,
			}),
			applyclassicphase(SOD_PHASE_ONE, q(78287, {	-- Let Me Make You An Offer [A]
				sourceQuests = {
					78265,	-- Fish Oil
					78266,	-- Dark Iron Ordinance
					78267,	-- Shredder Turbochargers
				},
				qg = 211653,	-- Grizzby
				qi = 211447,	-- Arms Shipment
				coord = { 61.8, 39.4, THE_BARRENS },
				maps = { STORMWIND_CITY },
				races = ALLIANCE_ONLY,
				lvl = 20,
			})),
			applyclassicphase(SOD_PHASE_ONE, q(78288, {	-- Let Me Make You An Offer [H]
				sourceQuests = {
					78265,	-- Fish Oil
					78266,	-- Dark Iron Ordinance
					78267,	-- Shredder Turbochargers
				},
				qg = 211653,	-- Grizzby
				qi = 211447,	-- Arms Shipment
				coord = { 61.8, 39.4, THE_BARRENS },
				maps = { ORGRIMMAR },
				races = HORDE_ONLY,
				lvl = 20,
			})),
			q(1060, {	-- Letter to Jin'Zil
				sourceQuest = 876,	-- Serena Bloodfeather
				qg = 3449,	-- Darsok Swiftdagger
				qi = 5594,	-- Letter to Jin'Zil
				coord = { 51.62, 30.90, THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 15,
			}),
			q(4921, {	-- Lost in Battle
				qg = 3432,	-- Mankrik
				coord = { 51.95, 31.58, THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 14,
				groups = {
					objective(1, {	-- Find Mankrik's Wife
						provider = { "n", 10668 },	-- Beaten Corpse
						coord = { 49.2, 50.4, THE_BARRENS },
					}),
				},
			}),
			q(1512, {	-- Love's Gift
				sourceQuest = 1515,	-- Dogran's Captivity
				qg = 5908,	-- Grunt Dogran
				qi = 6625,	-- Dirt-caked Pendant
				coord = { 43.2, 47.8, THE_BARRENS },
				races = { ORC, UNDEAD },
				classes = { WARLOCK },
				lvl = 20,
			}),
			q(874, {	-- Mahren Skyseer
				sourceQuest = 913,	-- Cry of the Thunderhawk
				qg = 3387,	-- Jorn Skyseer
				coord = { 44.86, 59.13, THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 9,
			}),
			q(6365, {	-- Meats to Orgrimmar
				qg = 3489,	-- Zargh
				qi = 16306,	-- Zargh's Meats
				coord = { 52.62, 29.84, THE_BARRENS },
				races = { ORC, TROLL },
				lvl = 10,
			}),
			q(3646, {	-- Membership Card Renewal
				sourceQuest = 3639,	-- Show Your Work
				qg = 8738,	-- Vazario Linkgrease <Goblin Engineering Trainer>
				coord = { 62.6, 36.2, THE_BARRENS },
				cost = { { "g", 20000 } },	-- 2g
				requireSkill = ENGINEERING,
				learnedAt = 200,
				repeatable = true,
				lvl = 30,
				groups = {
					i(10791),	-- Goblin Engineer Membership Card
				},
			}),
			q(9267, {	-- Mending Old Wounds
				qg = 16418,	-- Mupsi Shacklefridd
				coord = { 61.22, 37.86, THE_BARRENS },
				lockCriteria = { 1, "factionID", 470.4 },	-- Ratchet, Neutral
				repeatable = true,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/40 Linen Cloth
						cost = {{ "i", 2589, 40 }},	-- 40x Linen Cloth
					}),
					objective(2, {	-- 0/4 Empty Vial
						cost = {{ "i", 3371, 4 }},	-- 4x Empty Vial
					}),
				},
			}),
			q(896, {	-- Miner's Fortune
				qg = 3453,	-- Wharfmaster Dizzywig
				coord = { 63.35, 38.45, THE_BARRENS },
				lvl = 13,
				groups = {
					objective(1, {	-- 0/1 Cats Eye Emerald
						provider = { "i", 5097 },	-- Cats Eye Emerald
						coord = { 60.4, 3.8, THE_BARRENS },
						crs = {
							9336,	-- Boss Copperplug
							3283,	-- Venture Co. Enforcer
							3286,	-- Venture Co. Overseer
						},
					}),
					i(5335, {	-- A Sack of Coins
						i(4957),	-- Old Moneybag
					}),
				},
			}),
			q(2478, {	-- Mission: Possible But Not Probable
				sourceQuest = 2458,	-- Deep Cover
				qg = 7233,	-- Taskmaster Fizzule
				coord = { 55.4, 5.6, THE_BARRENS },
				classes = { ROGUE },
				races = HORDE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/2 Mutated Venture Co. Drone slain
						provider = { "n", 7310 },	-- Mutated Venture Co. Drone
					}),
					objective(2, {	-- 0/2 Venture Co. Lookout slain
						provider = { "n", 7307 },	-- Venture Co. Lookout
					}),
					objective(3, {	-- 0/2 Venture Co. Patroller slain
						provider = { "n", 7308 },	-- Venture Co. Patroller
					}),
					objective(4, {	-- 0/1 Gallywix's Head
						provider = { "i", 8074 },	-- Gallywix's Head
						cr = 7288,	-- Grand Foreman Puzik Gallywix
					}),
					objective(5, {	-- 0/1 Silixiz's Tower Key
						provider = { "i", 8072 },	-- Silixiz's Tower Key
						cr = 7287,	-- Foreman Silixiz
					}),
					objective(6, {	-- 0/1 Cache of Zanzil's Altered Mixture
						provider = { "i", 8073 },	-- Cache of Zanzil's Altered Mixture
					}),
					i(7678,	{	-- Recipe: Thistle Tea (RECIPE!)
						timeline = { REMOVED_1_3_0 },
					}),
					i(18160, {	-- Recipe: Thistle Tea (RECIPE!)
						timeline = { ADDED_1_3_0 },
					}),
				},
			}),
			q(3301, {	-- Mura Runetotem
				sourceQuest = 880,	-- Altered Beings
				qg = 3448,	-- Tonga Runetotem
				coord = { 52.26, 31.92, THE_BARRENS },
				maps = { SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					i(10820),	-- Jackseed Belt
					i(10821),	-- Sower's Cloak
				},
			}),
			q(1946, {	-- Nether-lace Garment
				sourceQuest = 1945,	-- Laughing Sisters
				qg = 3484,	-- Kil'hala <Journeyman Tailor>
				coord = { 52.2, 31.6, THE_BARRENS },
				races = { UNDEAD, TROLL },
				classes = { MAGE },
				lvl = 26,
				groups = {
					i(7512),	-- Nether-lace Robe
					i(9515),	-- Nether-lace Tunic
				},
			}),
			q(1510, {	-- News of Dogran (2/2)
				sourceQuest = 1509,	-- News of Dogran (1/2)
				qg = 3464,	-- Gazrog
				coord = { 51.8, 30.2, THE_BARRENS },
				classes = { WARLOCK },
				races = { ORC, UNDEAD },
				lvl = 20,
			}),
			q(3922, {	-- Nugget Slugs
				sourceQuest = 3921,	-- Wenikee Boltbucket
				qg = 9316,	-- Wenikee Boltbucket
				coord = { 49.05, 11.17, THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/15 Nugget Slug
						providers = {
							{ "i",  11143 },	-- Nugget Slug
							{ "o", 161752 },	-- Tool Bucket
						},
					}),
				},
			}),
			q(1840, {	-- Orm Stonehoof and the Brutal Helm
				sourceQuest = 1838,	-- Brutal Armor
				qg = 5878,	-- Thun'grim Firegaze
				coord = { 57.2, 30.2, THE_BARRENS },
				maps = { THUNDER_BLUFF },
				races = HORDE_ONLY,
				classes = { WARRIOR },
				lvl = 20,
			}),
			q(884, {	-- Owatanka
				qs = 5102,	-- Owatanka's Tailspike (QS!)
				races = HORDE_ONLY,
				lvl = 10,
			}),
			q(1040, {	-- Passage to Booty Bay
				sourceQuest = 1039,	-- The Barrens Port(Darnassus)
				qg = 3453,	-- Wharfmaster Dizzywig
				coord = { 63.35, 38.45, THE_BARRENS },
				maps = { STRANGLETHORN_VALE },
				races = ALLIANCE_ONLY,
				lvl = 25,
			}),
			q(1498, {	-- Path of Defense
				description = [[~L.COMPLETING_THIS_QUEST_PREVENTS_YOU_FROM_ACCEPTING_SPEAK_DESCRIPTION]],
				sourceQuest = 1505,	-- Veteran Uzzek
				qg = 5810,	-- Uzzek
				coord = { 61.38, 21.11, THE_BARRENS },
				maps = { DUROTAR },
				races = HORDE_ONLY,
				classes = { WARRIOR },
				lvl = 10,
				groups = {
					objective(1, {	-- 0/5 Singed Scale
						provider = { "i", 6486 },	-- Singed Scale
						crs = {
							3131,	-- Lightning Hide
							3130,	-- Thunder Lizard
						},
					}),
				},
			}),
			q(844, {	-- Plainstrider Menace
				sourceQuest = 860,	-- Sergra Darkthorn
				qgs = {
					3338,	-- Sergra Darkthorn
				},
				coords = {
					{ 52.23, 31.01, THE_BARRENS },
				},
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/7 Plainstrider Beak
						provider = { "i", 5087 },	-- Plainstrider Beak
						crs = {
							3244,	-- Greater Plainstrider
							3246,	-- Fleeting Plainstrider
							3245,	-- Ornery Plainstrider
						},
					}),
				},
			}),
			q(2381, {	-- Plundering the Plunderers
				sourceQuest = 2382,	-- Wrenix of Ratchet
				qg = 7161,	-- Wrenix the Wretched
				coord = { 63.0, 36.4, THE_BARRENS },
				races = HORDE_ONLY,
				classes = { ROGUE },
				lvl = 16,
				sym = {{ "select", "itemID", 7676 }},	-- Thistle Tea
				groups = {
					objective(1, {	-- 0/1 Southsea Treasure
						provider = { "i", 7968 },	-- Southsea Treasure
					}),
					i(7970),	-- E.C.A.C.
				},
			}),
			q(903, {	-- Prowlers of the Barrens / Hunting the Huntress [CATA+]
				sourceQuest = 845,	-- The Zhevra
				qg = 3338,	-- Sergra Darkthorn
				coords = {
					{ 52.23, 31.01, THE_BARRENS },
				},
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/7 Prowler Claws
						provider = { "i", 5096 },	-- Prowler Claws
						cr = 3425,	-- Savannah Prowler
					}),
				},
			}),
			q(865, {	-- Raptor Horns / It's Gotta be the Horn [CATA+]
				qg = 3446,	-- Mebok Mizzyrix
				coords = {
					{ 62.37, 37.32, THE_BARRENS },
				},
				lvl = 13,
				groups = {
					objective(1, {	-- 0/5 Intact Raptor Horn
						provider = { "i", 5055 },	-- Intact Raptor Horn
						crs = {
							3257,	-- Ishamuhale
							3256,	-- Sunscale Scytheclaw
							5842,	-- Takk the Leaper
						},
					}),
					i(5343),	-- Barkeeper's Cloak
					i(5342),	-- Raptor Punch
				},
			}),
			q(869, {	-- Raptor Thieves / To Track a Thief [CATA+]
				qg = 3464,	-- Gazrog
				coords = {
					{ 51.93, 30.32, THE_BARRENS },
				},
				races = HORDE_ONLY,
				lvl = 9,
				groups = {
					objective(1, {	-- 0/12 Raptor Head
						provider = { "i", 5062 },	-- Raptor Head
						crs = {
							3254,	-- Sunscale Lashtail
							3255,	-- Sunscale Screecher
							3256,	-- Sunscale Scytheclaw
						},
					}),
				},
			}),
			applyclassicphase(SOD_PHASE_ONE, q(78702, {	-- Raszel Ander
				sourceQuest = 78684,	-- Mysterious Traveler
				qg = 6247,	-- Doan Karhan
				coord = { 49.2, 57.2, THE_BARRENS },
				classes = { WARLOCK },
				lvl = 20,
				groups = {
					i(210980, {	-- Rune of Metamorphosis
						classes = { WARLOCK },
						groups = {
							recipe(403938),	-- Engrave Gloves - Metamorphosis
						},
					}),
				},
			})),
			q(5046, {	-- Razorhide
				sourceQuest = 5052,	-- Blood Shards of Agamaggan
				qg = 3430,	-- Mangletooth
				coord = { 44.55, 59.26, THE_BARRENS },
				races = HORDE_ONLY,
				repeatable = true,
				lvl = 14,
				groups = {
					objective(1, {	-- 0/4 Blood Shard
						cost = {{ "i", 5075, 4 }},	-- 4x Blood Shard
					}),
				},
			}),
			q(6541, {	-- Report to Kadrak (The Barrens)
				qg = 3429,	-- Thork
				coord = { 51.50, 30.86, THE_BARRENS },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 17,
			}),
			q(6542, {	-- Report to Kadrak (Stonetalon Mountains)
				qg = 11821,	-- Darn Talongrip
				coord = { 73.23, 94.91, STONETALON_MOUNTAINS },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 17,
			}),
			q(6386, {	-- Return to the Crossroads.
				sourceQuest = 6385,	-- Doras the Wind Rider Master
				qg = 3310,	-- Doras
				qi = 16307,	-- Gryshka's Letter
				coord = { 45.21, 63.58, ORGRIMMAR },
				races = { ORC, TROLL },
				lvl = 10,
			}),
			q(4976, {	-- Returning the Cleansed Orb
				sourceQuest = 4961,	-- Cleansing of the Orb of Orahil
				qg = 6546,	-- Tabetha
				qi = 12642,	-- Cleansed Infernal Orb
				coord = { 46.0, 57.0, DUSTWALLOW_MARSH },
				classes = { WARLOCK },
				lvl = 35,
			}),
			q(846, {	-- Revenge of Gann (1/2)
				sourceQuest = 843,	-- Gann's Reclamation
				qg = 3341,	-- Gann Stonespire
				coord = { 46.08, 76.37, THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 17,
				groups = {
					objective(1, {	-- 0/6 Nitroglycerin
						provider = { "i", 5017 },	-- Nitroglycerin
						crs = {
							3378,	-- Bael'dun Officer
							3377,	-- Bael'dun Rifleman
							3376,	-- Bael'dun Soldier
						},
					}),
					objective(2, {	-- 0/6 Wood Pulp
						provider = { "i", 5018 },	-- Wood Pulp
						crs = {
							3378,	-- Bael'dun Officer
							3377,	-- Bael'dun Rifleman
							3376,	-- Bael'dun Soldier
						},
					}),
					objective(3, {	-- 0/6 Sodium Nitrate
						provider = { "i", 5019 },	-- Sodium Nitrate
						crs = {
							3378,	-- Bael'dun Officer
							3377,	-- Bael'dun Rifleman
							3376,	-- Bael'dun Soldier
						},
					}),
				},
			}),
			q(849, {	-- Revenge of Gann (2/2)
				sourceQuest = 846,	-- Revenge of Gann (1/2)
				qg = 3341,	-- Gann Stonespire
				coord = { 46.08, 76.37, THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 17,
				groups = {
					objective(1, {	-- Bael Modan Flying Machine destroyed
						providers = {
							{ "o", 3644 },	-- Bael Modan Flying Machine
							{ "i", 5021 },	-- Explosive Stick of Gann
						},
						coord = { 46.0, 85.0, THE_BARRENS },
					}),
					i(5313),	-- Totemic Clan Ring
				},
			}),
			q(6384, {	-- Ride to Orgrimmar
				sourceQuest = 6365,	-- Meats to Orgrimmar
				qg = 3615,	-- Devrak
				qi = 16306,	-- Zargh's Meats
				coord = { 51.50, 30.34, THE_BARRENS },
				races = { ORC, TROLL },
				lvl = 10,
			}),
			q(3923, {	-- Rilli Greasygob
				sourceQuest = 3922,	-- Nugget Slugs
				qg = 9316,	-- Wenikee Boltbucket
				qi = 11146,	-- Broken and Battered Samophlange
				coord = { 49.05, 11.17, THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 10,
			}),
			q(5045, {	-- Rising Spirit
				sourceQuest = 5052,	-- Blood Shards of Agamaggan
				qg = 3430,	-- Mangletooth
				coord = { 44.55, 59.26, THE_BARRENS },
				races = HORDE_ONLY,
				repeatable = true,
				lvl = 14,
				groups = {
					objective(1, {	-- 0/4 Blood Shard
						cost = {{ "i", 5075, 4 }},	-- 4x Blood Shard
					}),
				},
			}),
			q(866,	{	-- Root Samples
				description = [[~L.TO_ACCESS_THIS_QUEST_YOU_MUST_HAVE_AT_DESCRIPTION]],
				qg = 3446,	-- Mebok Mizzyrix
				coords = {
					{ 62.4, 37.6, THE_BARRENS },
				},
				requireSkill = HERBALISM,
				lvl = 9,
				groups = {
					objective(1, {	-- 0/8 Root Sample
						providers = {
							{ "i", 5056 },	-- Root Sample
							{ "o", 3724 },	-- Peacebloom
							{ "o", 3725 },	-- Silverleaf
							{ "o", 3726 },	-- Earthroot
							{ "o", 3727 },	-- Mageroyal
							{ "o", 3729 },	-- Briarthorn
							{ "o", 3730 },	-- Bruiseweed
						},
					}),
					i(5341),	-- Spore-Covered Tunic
				},
			}),
			applyclassicphase(SOD_PHASE_ONE, q(78680, {	-- Rumors Abound
				description = CLIMB_EACH_OF_THE_TOWERS_YOULL_LIKELY_NEED_DESCRIPTION,
				sourceQuest = 1740,	-- The Orb of Soran'ruk
				qg = 6247,	-- Doan Karhan
				coord = { 49.2, 57.2, THE_BARRENS },
				maps = { REDRIDGE_MOUNTAINS, DARKSHORE },
				classes = { WARLOCK },
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Orb of Des
						providers = {
							{ "i", 210765 },	-- Orb of Des
							{ "o", 411710 },	-- Orb of Des
						},
						coord = { 80.2, 49.5, REDRIDGE_MOUNTAINS },
					}),
					objective(2, {	-- 0/1 Bough of Altek
						providers = {
							{ "i", 210763 },	-- Bough of Altek
							{ "o", 411715 },	-- Bough of Altek
						},
						coord = { 56.3, 26.4, DARKSHORE },
					}),
				},
			})),
			q(894, {	-- Samophlange (1/4)
				qg = 3442,	-- Sputtervalve
				qi = 5088,	-- Control Console Operating Manual
				coord = { 62.98, 37.21, THE_BARRENS },
				lvl = 10,
			}),
			q(900, {	-- Samophlange (2/4)
				sourceQuest = 894,	-- Samophlange (1/4)
				provider = { "o", 4141 },	-- Control Console
				coord = { 52.41, 11.60, THE_BARRENS },
				lvl = 10,
				groups = {
					objective(1, {	-- Shut off Main Control Valve
						provider = { "o", 4072 },	-- Main Control Valve
						coord = { 52.3, 11.6, THE_BARRENS },
					}),
					objective(2, {	-- Shut off Fuel Control Valve
						provider = { "o", 61936 },	-- Fuel Control Valve
						coord = { 52.4, 11.5, THE_BARRENS },
					}),
					objective(3, {	-- Shut off Regulator Valve
						provider = { "o", 61935 },	-- Regulator Valve
						coord = { 52.3, 11.4, THE_BARRENS },
					}),
				},
			}),
			q(901, {	-- Samophlange (3/4)
				sourceQuest = 900,	-- Samophlange (2/4)
				provider = { "o", 4141 },	-- Control Console
				coord = { 52.41, 11.60, THE_BARRENS },
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Console Key
						provider = { "i", 5089 },	-- Console Key
						coord = { 53.0, 10.6, THE_BARRENS },
						cr = 3471,	-- Tinkerer Sniggles
					}),
				},
			}),
			q(902, {	-- Samophlange (4/4)
				sourceQuest = 901,	-- Samophlange (3/4)
				provider = { "o", 4141 },	-- Control Console
				qi = 5054,	-- Samophlange (PQI!)
				coord = { 52.41, 11.60, THE_BARRENS },
				lvl = 10,
				groups = {
					i(5324),	-- Engineer's Hammer
					i(5325),	-- Welding Shield
				},
			}),
			q(3924, {	-- Samophlange Manual
				sourceQuest = 3923,	-- Rilli Greasygob
				qg = 9317,	-- Rilli Greasygob
				coord = { 76.49, 24.47, ORGRIMMAR },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Samophlange Manual
						provider = { "i", 11149 },	-- Samophlange Manual
					}),
					i(11854),	-- Samophlange Screwdriver
					i(11855),	-- Tork Wrench
					i(11147, {	-- Samophlange Manual Cover
						coord = { 60.0, 4.0, THE_BARRENS },
						cr = 9336,	-- Boss Copperplug
					}),
					i(11148, {	-- Samophlange Manual Page
						crs = {
							3283,	-- Venture Co. Enforcer
							3286,	-- Venture Co. Overseer
						},
					}),
				},
			}),
			q(2996, {	-- Seeking Strahad (Orgrimmar)
				qg = 5875,	-- Gan'rul Bloodeye
				coord = { 48.2, 45.6, ORGRIMMAR },
				races = { ORC, UNDEAD },
				classes = { WARLOCK },
				isBreadcrumb = true,
				lvl = 30,
			}),
			q(1798, {	-- Seeking Strahad (Stormwind)
				qg = 6122,	-- Gakin the Darkbinder
				coords = {
					{ 25.4, 78.4, STORMWIND_CITY },
				},
				races = ALLIANCE_ONLY,
				classes = { WARLOCK },
				isBreadcrumb = true,
				lvl = 30,
			}),
			q(3001, {	-- Seeking Strahad (Undercity)
				qg = 5675,	-- Carendin Halgar
				coord = { 85.0, 25.6, UNDERCITY },
				races = { ORC, UNDEAD },
				classes = { WARLOCK },
				isBreadcrumb = true,
				lvl = 30,
			}),
			q(876, {	-- Serena Bloodfeather
				sourceQuests = {
					875,	-- Harpy Lieutenants
				},
				qg = 3449,	-- Darsok Swiftdagger
				coords = {
					{ 51.62, 30.90, THE_BARRENS },
				},
				races = HORDE_ONLY,
				lvl = 12,
				groups = {
					objective(1, {	-- 0/1 Serena's Head
						provider = { "i", 5067 },	-- Serena's Head
						coords = {
							{ 39.4, 12.4, THE_BARRENS },
						},
						cr = 3452,	-- Serena Bloodfeather
					}),
					i(5321),	-- Elegant Shortsword
					i(5279),	-- Harpy Skinner
					i(5318),	-- Zhovur Axe
				},
			}),
			q(860, {	-- Sergra Darkthorn
				sourceQuest = 861,	-- The Hunter's Way
				qg = 3441,	-- Melor Stonehoof
				coord = { 61.52, 80.91, THUNDER_BLUFF },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 10,
			}),
			q(4962, {	-- Shard of a Felhound
				altQuests = { 4963 },	-- Shard of an Infernal
				qg = 6254,	-- Acolyte Wytula
				coord = { 62.5, 35.5, THE_BARRENS },
				maps = { DESOLACE },
				classes = { WARLOCK },
				lvl = 35,
				groups = {
					objective(1, {	-- 0/1 Imprisoned Felhound Spirit
						providers = {
							{ "i", 12648 },	-- Imprisoned Felhound Spirit
							{ "i", 12647 },	-- Felhas Ruby
						},
						coords = {
							{ 56.6, 75.6, DESOLACE },
							{ 50.6, 81.6, DESOLACE },
						},
						crs = {
							4685,	-- Ley Hunter
							4681,	-- Mage Hunter
						},
					}),
				},
			}),
			q(4963, {	-- Shard of an Infernal
				altQuests = { 4962 },	-- Shard of a Felhound
				qg = 6252,	-- Acolyte Magaz
				coord = { 62.6, 35.2, THE_BARRENS },
				maps = { DESOLACE },
				classes = { WARLOCK },
				lvl = 35,
				groups = {
					objective(1, {	-- 0/1 Imprisoned Infernal Spirit
						providers = {
							{ "i", 12649 },	-- Imprisoned Infernal Spirit
							{ "i", 12646 },	-- Infus Emerald
						},
						coord = { 50.0, 73.0, DESOLACE },
						cr = 4676,	-- Lesser Infernal
					}),
				},
			}),
			applyclassicphase(SOD_PHASE_ONE, q(78909, {	-- Shifting Scale Talisman
				sourceQuest = 78908,	-- Speak to N'ora
				qg = 214208,	-- N'ora Anyheart <Scholar of Exotic Fauna>
				coord = { 62.0, 39.4, THE_BARRENS },
				cost = {
					{ "i", 10940, 40 },	-- Strange Dust
					{ "i", 10939, 5 },	-- Greater Magic Essence
					{ "i", 10978, 2 },	-- Small Glimmering Shard
					{ "i", 211419, 1 },	-- Handful of Shifting Scales
					{ "g", 50000 },	-- 5g
				},
				OnUpdate = [[_.OnUpdateDB.SOD_FOR_CRAFTER]],
				groups = {
					i(211420),	-- Shifting Scale Talisman
				},
			})),
			applyclassicphase(SOD_PHASE_ONE, q(78267, {	-- Shredder Turbochargers
				sourceQuest = 78284,	-- Grizzby HQT
				qg = 211653,	-- Grizzby
				coord = { 61.8, 39.4, THE_BARRENS },
				maps = { STONETALON_MOUNTAINS },
				lvl = 20,
				groups = {
					objective(1, {	-- 0/16 Shredder Turbocharger
						providers = {
							{ "i", 210146 },	-- Shredder Turbocharger
							{ "i", 210147 },	-- Shredder Autosalvage Unit
						},
						coord = { 62.6, 52.8, STONETALON_MOUNTAINS },
						description = THIS_MAY_TAKE_A_MORE_THAN_SALVAGE_UNITS_DESCRIPTION,
						cr = 214129,	-- Venture Co. Light Shredder
					}),
				},
			})),
			q(887, {	-- Southsea Freebooters
				qgs = {
					3391,	-- Gazlowe
				},
				coords = {
					{ 62.68, 36.24, THE_BARRENS },
				},
				lvl = 9,
				groups = {
					objective(1, {	-- 0/12 Southsea Brigand slain
						provider = { "n", 3381 },	-- Southsea Brigand
					}),
					objective(2, {	-- 0/6 Southsea Cannoneer slain
						provider = { "n", 3382 },	-- Southsea Cannoneer
					}),
				},
			}),
			applyclassicphase(SOD_PHASE_ONE, n(createHeader({	-- Speak to Grizzby
				readable = "Speak to Grizzby",
				icon = 131038,
				text = {
					en = "Speak to Grizzby",
					de = "Sprich mit Grizzby",
					es = "Habla con el Grizzby",
					-- TODO: mx = "",
					fr = "Parlez à Grizzby",
					it = "Parla con Grizzby",
					ko = "그리즈비와 대화",
					pt = "Fale com o Grizzby",
					ru = "Поговорите с Grizzby",
					cn = "与灰熊交谈",
					tw = "與 Grizzby 交談",	-- TODO: verify it.
				},
			}), {
				questID = 78284,	-- Grizzby HQT
				qg = 211653,	-- Grizzby
				coord = { 61.8, 39.4, THE_BARRENS },
				lvl = 20,
			})),
			applyclassicphase(SOD_PHASE_ONE, n(createHeader({	-- Speak to N'ora
				readable = "Speak to N'ora",
				icon = 131038,
				text = {
					en = "Speak to N'ora",
					de = "Sprich mit N'ora",
					es = "Habla con el N'ora",
					-- TODO: mx = "",
					fr = "Parlez à N'ora",
					it = "Parla con N'ora",
					ko = "노라와 대화",
					pt = "Fale com o N'ora",
					ru = "Поговорите с Н'ора",
					cn = "与奈奥拉谈",
					tw = "與 N'ora 交談",	-- TODO: verify it.
				},
			}), {
				providers = {
					{ "i", 211419 },	-- Handful of Shifting Scales
					{ "n", 214208 },	-- N'ora Anyheart <Scholar of Exotic Fauna>
				},
				questID = 78908,	-- N'ora HQT
				coord = { 62.0, 39.4, THE_BARRENS },
				description = YOU_NEED_TO_LOOT_THE_HANDFUL_OF_SHIFTING_DESCRIPTION,
				OnUpdate = [[_.OnUpdateDB.SOD_FOR_CRAFTER]],
				lvl = 20,
			})),
			q(1823, {	-- Speak with Ruga
				qgs = {
					3354,	-- Sorek
					3041,	-- Torm Ragetotem
					4595,	-- Baltus Fowler <Warrior Trainer>
				},
				coords = {
					{ 80.2, 32.4, ORGRIMMAR },
					{ 57.4, 87.2, THUNDER_BLUFF },
					{ 47.2, 17.0, UNDERCITY },
				},
				races = HORDE_ONLY,
				classes = { WARRIOR },
				lvl = 20,
			}),
			q(1825, {	-- Speak with Thun'grim
				sourceQuest = 1824,	-- Trial at the Field of Giants
				qg = 6394,	-- Ruga Ragetotem
				coord = { 44.68, 59.42, THE_BARRENS },
				races = HORDE_ONLY,
				classes = { WARRIOR },
				lvl = 20,
			}),
			q(889, {	-- Spirit of the Wind
				sourceQuest = 5052,	-- Blood Shards of Agamaggan
				qg = 3430,	-- Mangletooth
				coord = { 44.55, 59.26, THE_BARRENS },
				races = HORDE_ONLY,
				repeatable = true,
				lvl = 14,
				groups = {
					objective(1, {	-- 0/10 Blood Shard
						cost = {{ "i", 5075, 10 }},	-- 10x Blood Shard
					}),
				},
			}),
			applyclassicphase(SOD_PHASE_TWO, q(79192, {	-- Stepping Stones
				sourceQuests = {
					79008,	-- ...and that note you found (A)
					79007,	-- ...and that note you found (H)
				},
				providers = {
					{ "o", 417072 },	-- Nailed Plank
					{ "o", 424010 },	-- Nailed Plank
				},
				coords = {
					{ 46.4, 73.8, THE_BARRENS },
					{ 37.5, 50.8, WESTFALL },
				},
				timeline = { ADDED_1_15_1 },
				maps = { STONETALON_MOUNTAINS },
				lvl = 14,
				groups = {
					i(3334),	-- Farmer's Shovel
					i(221498),	-- Sturdy Lunchbox
				},
			})),
			q(888, {	-- Stolen Booty
				sourceQuest = 892,	-- The Missing Shipment (2/2)
				qg = 3391,	-- Gazlowe
				coord = { 62.68, 36.24, THE_BARRENS },
				lvl = 9,
				groups = {
					objective(1, {	-- 0/1 Shipment of Boots
						providers = {
							{ "i", 5076 },	-- Shipment of Boots
							{ "o", 3767 },	-- Drizzlik's Emporium
						},
						coord = { 62.6, 49.7, THE_BARRENS },
					}),
					objective(2, {	-- 0/1 Telescopic Lens
						providers = {
							{ "i", 5077 },	-- Telescopic Lens
							{ "o", 3768 },	-- Fragile - Do Not Drop
						},
						coord = { 63.6, 49.2, THE_BARRENS },
					}),
					i(5337),	-- Wayfaring Gloves
					i(5320),	-- Padded Lamellar Boots
				},
			}),
			q(3281, {	-- Stolen Silver
				sourceQuest = 869,	-- Raptor Thieves
				qg = 3464,	-- Gazrog
				coord = { 51.93, 30.32, THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 9,
				groups = {
					objective(1, {	-- 0/1 Stolen Silver
						providers = {
							{ "i",   5061 },	-- Stolen Silver
							{ "o", 147557 },	-- Stolen Silver
						},
						coord = { 58.0, 53.9, THE_BARRENS },
					}),
					i(11853),	-- Rambling Boots
					i(2694),	-- Settler's Leggings
				},
			}),
			q(4487, {	-- Summon Felsteed (1/2) (Ironforge)
				qg = 5172,	-- Briarthorn
				coord = { 50.2, 6.0, IRONFORGE },
				classes = { WARLOCK },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
				lvl = 40,
			}),
			q(3631, {	-- Summon Felsteed (1/2) (Orgrimmar)
				qg = 3326,	-- Zevrost
				coord = { 48.4, 45.6, ORGRIMMAR },
				classes = { WARLOCK },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 40,
			}),
			q(4488, {	-- Summon Felsteed (1/2) (Stormwind)
				qg = 461,	-- Demisette Cloyce <Warlock Trainer>
				coords = {
					{ 25.4, 78.2, STORMWIND_CITY },
				},
				classes = { WARLOCK },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
				lvl = 40,
			}),
			q(4489, {	-- Summon Felsteed (1/2) (Undercity)
				qg = 4563,	-- Kaal Soulreaper
				coord = { 86.0, 15.6, UNDERCITY },
				classes = { WARLOCK },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 40,
			}),
			q(4490, {	-- Summon Felsteed (2/2)
				sourceQuests = {
					4487,	-- Summon Felsteed (1/2) (Ironforge)
					3631,	-- Summon Felsteed (1/2) (Orgrimmar)
					4488,	-- Summon Felsteed (1/2) (Stormwind)
					4489,	-- Summon Felsteed (1/2) (Undercity)
				},
				qg = 6251,	-- Strahad Farsan
				coord = { 62.6, 35.4, THE_BARRENS },
				classes = { WARLOCK },
				lvl = 40,
				groups = {
					mount(5784),	-- Summon Felsteed
				},
			}),
			q(5041, {	-- Supplies for the Crossroads
				qgs = {
					3429,	-- Thork
				},
				coords = {
					{ 51.50, 30.86, THE_BARRENS },
				},
				races = HORDE_ONLY,
				lvl = 9,
				groups = {
					objective(1, {	-- 0/1 Crossroads' Supply Crates
						providers = {
							{ "i",  12708 },	-- Crossroads' Supply Crates
							{ "o", 175708 },	-- Crossroads' Supply Crates
						},
						coord = { 59.5, 24.6, THE_BARRENS },
					}),
				},
			}),
			q(1719, {	-- The Affray
				sourceQuest = 1718,	-- The Islander
				qg = 6236,	-- Klannoc Macleod
				coord = { 66.6, 49.0, THE_BARRENS },
				classes = { WARRIOR },
				lvl = 30,
				groups = {
					objective(1, {	-- 0/1 Big Will slain
						provider = { "n", 6238 },	-- Big Will
						coord = { 68.6, 48.6, THE_BARRENS },
					}),
				},
			}),
			q(905, {	-- The Angry Scytheclaws / Into the Raptor's Den [CATA+]
				sourceQuest = 881,	-- Echeyakee
				qg = 3338,	-- Sergra Darkthorn
				coords = {
					{ 52.23, 31.01, THE_BARRENS },
				},
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- Visit Blue Raptor Nest
						providers = {
							{ "o", 6907 },	-- Blue Raptor Nest
							{ "i", 5165 },	-- Sunscale Feather
						},
						coord = { 52.59, 46.10, THE_BARRENS },
					}),
					objective(2, {	-- Visit Yellow Raptor Nest
						providers = {
							{ "o", 6908 },	-- Yellow Raptor Nest
							{ "i", 5165 },	-- Sunscale Feather
						},
						coord = { 52.46, 46.57, THE_BARRENS },
					}),
					objective(3, {	-- Visit Red Raptor Nest
						providers = {
							{ "o", 6906 },	-- Red Raptor Nest
							{ "i", 5165 },	-- Sunscale Feather
						},
						coord = { 52.03, 46.48, THE_BARRENS },
					}),
					i(5165, {	-- Sunscale Feather
						crs = {
							3254,	-- Sunscale Lashtail
							3255,	-- Sunscale Screecher
							3256,	-- Sunscale Scytheclaw
						},
					}),
				},
			}),
			q(886, {	-- The Barrens Oases
				qg = 5769,	-- Arch Druid Hamuul Runetotem
				coord = { 78.63, 28.56, THUNDER_BLUFF },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 10,
			}),
			q(1795, {	-- The Binding (Felhunter)
				allianceQuestData = {
					sourceQuest = 1804,	-- Tome of the Cabal (3/3) (A)
				},
				hordeQuestData = {
					sourceQuest = 1805,	-- Tome of the Cabal (3/3) (H)
				},
				qg = 6251,	-- Strahad Farsan
				coord = { 62.6, 35.4, THE_BARRENS },
				classes = { WARLOCK },
				lvl = 30,
				groups = {
					objective(1, {	-- Summoned Felhunter slain
						providers = {
							{ "n", 6268 },	-- Summoned Felhunter
							{ "i", 6999 },	-- Tome of the Cabal
						},
					}),
					recipe(691),	-- Summon Felhunter
					i(22244),	-- Box of Souls
				},
			}),
			q(4964, {	-- The Completed Orb of Dar'Orahil
				sourceQuests = {
					4976,	-- Returning the Cleansed Orb
					4962,	-- Shard of a Felhound
				},
				qg = 6266,	-- Menara Voidrender
				coord = { 62.4, 35.4, THE_BARRENS },
				classes = { WARLOCK },
				lockCriteria = { 1, "questID", 4975 },	-- The Completed Orb of Noh'Orahil (mutually exclusive)
				lvl = 35,
				groups = {
					i(15108),	-- Orb of Dar'Orahil
					i(15106),	-- Staff of Dar'Orahil
				},
			}),
			q(4975, {	-- The Completed Orb of Noh'Orahil
				sourceQuests = {
					4976,	-- Returning the Cleansed Orb
					4963,	-- Shard of an Infernal
				},
				qg = 6266,	-- Menara Voidrender
				coord = { 62.4, 35.4, THE_BARRENS },
				classes = { WARLOCK },
				lockCriteria = { 1, "questID", 4964 },	-- The Completed Orb of Dar'Orahil (mutually exclusive)
				lvl = 35,
				groups = {
					i(15107),	-- Orb of Noh'Orahil
					i(15105),	-- Staff of Noh'Orahil
				},
			}),
			q(4786, {	-- The Completed Robe
				sourceQuest = 4784,	-- Components for the Enchanted Gold Bloodrobe (5/5)
				qg = 6266,	-- Menara Voidrender
				coord = { 62.4, 35.4, THE_BARRENS },
				classes = { WARLOCK },
				lvl = 31,
				groups = {
					i(6900),	-- Enchanted Gold Bloodrobe
				},
			}),
			applyclassicphase(SOD_PHASE_ONE, q(78681, {	-- The Conjuring
				description = AFTER_OBTAINING_THE_BLOOD_INTERACT_WITH_THE_ALTAR_DESCRIPTION,
				sourceQuest = 78680,	-- Rumors Abound
				providers = {
					{ "n",   6247 },	-- Doan Karhan
					{ "o", 412224 },	-- Dark Ritual Stone
				},
				coords = {
					{ 49.2, 57.2, THE_BARRENS },
					{ 79.0, 80.3, ASHENVALE },
				},
				classes = { WARLOCK },
				lvl = 20,
				groups = {
					objective(1, {	-- 0/10 Blood of the Legion
						provider = { "i", 210966 },	-- Blood of the Legion
						coord = { 84.2, 71.6, ASHENVALE },
						crs = {
							11697,	-- Mannoroc Lasher
							6115,	-- Felguard
							6073,	-- Searing Infernal
							6071,	-- Legion Hound
						},
					}),
				},
			})),
			q(872, {	-- The Disruption Ends / The Far Watch Offensive [CATA+]
				sourceQuest = 871,	-- Disrupt the Attacks / In Defense of Far Watch [CATA+]
				qgs = {
					3429,	-- Thork
				},
				coords = {
					{ 51.50, 30.86, THE_BARRENS },
				},
				races = HORDE_ONLY,
				lvl = 9,
				groups = {
					objective(1, {	-- 0/8 Razormane Geomancer slain
						provider = { "n", 3269 },	-- Razormane Geomancer
					}),
					objective(2, {	-- 0/8 Razormane Defender slain
						provider = { "n", 3266 },	-- Razormane Defender
					}),
					objective(3, {	-- 0/1 Kreenig Snarlsnout's Tusk
						provider = { "i", 5063 },	-- Kreenig Snarlsnout's Tusk
						coord = { 58.6, 27.2, THE_BARRENS },
						cr = 3438,	-- Kreenig Snarlsnout
					}),
					i(5275),	-- Binding Girdle
					i(5328),	-- Cinched Belt
				},
			}),
			q(863, {	-- The Escape
				sourceQuest = 858,	-- Ignition
				qg = 3439,	-- Wizzlecrank's Shredder
				coords = {
					{ 56.52, 7.45, THE_BARRENS },
				},
				lvl = 13,
				groups = {
					objective(1, {	-- Escort Wizzlecrank out of the Venture Co. drill site
						provider = { "n", 3439 },	-- Wizzlecrank's Shredder
					}),
					i(5326),	-- Flaring Baton
					i(5327),	-- Greasy Tinker's Pants
				},
			}),
			q(870, {	-- The Forgotten Pools
				sourceQuest = 886,	-- The Barrens Oases
				qg = 3448,	-- Tonga Runetotem
				coords = {
					{ 52.26, 31.92, THE_BARRENS },
				},
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- Explore the waters of the Forgotten Pools
						coord = { 45.0, 22.6, THE_BARRENS },
					}),
				},
			}),
			q(891, {	-- The Guns of Northwatch / A Captain's Vengeance [CATA+]
				qg = 3339,	-- Captain Thalo'thas Brightsun
				coords = {
					{ 62.29, 39.03, THE_BARRENS },
				},
				races = HORDE_ONLY,
				lvl = 13,
				groups = {
					objective(1, {	-- 0/1 Captain Fairmount slain
						provider = { "n", 3393 },	-- Captain Fairmount
						coord = { 61.8, 54.8, THE_BARRENS },
					}),
					objective(2, {	-- 0/1 Cannoneer Whessan slain
						provider = { "n", 3455 },	-- Cannoneer Whessan
						coord = { 60.4, 54.8, THE_BARRENS },
					}),
					objective(3, {	-- 0/1 Cannoneer Smythe slain
						provider = { "n", 3454 },	-- Cannoneer Smythe
						coord = { 63.0, 56.6, THE_BARRENS },
					}),
					objective(4, {	-- 0/10 Theramore Medal
						provider = { "i", 5078 },	-- Theramore Medal
						crs = {
							3385,	-- Theramore Marine
							3386,	-- Theramore Preserver
							3393,	-- Captain Fairmount
							3454,	-- Cannoneer Smythe
							3455,	-- Cannoneer Whessan
						},
					}),
					i(5309),	-- Privateer Musket
					i(5310),	-- Sea Dog Britches
				},
			}),
			q(897, {	-- The Harvester
				qs = 5138,	-- Harvester's Head (QS!)
				races = HORDE_ONLY,
				lvl = 10,
			}),
			q(1718, {	-- The Islander
				allianceQuestData = {
					qgs = {
						5113,	-- Kelv Sternhammer <Warrior Trainer>
						5479,	-- Wu Shen <Warrior Trainer>
					},
					coords = {
						{ 70.6, 90.6, IRONFORGE },
						{ 78.8, 45.6, STORMWIND_CITY },
					},
				},
				hordeQuestData = {
					qgs = {
						4595,	-- Baltus Fowler <Warrior Trainer>
						3354,	-- Sorek <Warrior Trainer>
						3041,	-- Torm Ragetotem <Warrior Trainer>
					},
					coords = {
						{ 47.6, 16.8, UNDERCITY },
						{ 80.2, 32.4, ORGRIMMAR },
						{ 57.6, 87.2, THUNDER_BLUFF },
					},
				},
				classes = { WARRIOR },
				lvl = 30,
			}),
			q(890, {	-- The Missing Shipment (1/2)
				sourceQuest = 887,	-- Southsea Freebooters
				qg = 3391,	-- Gazlowe
				qi = 5080,	-- Gazlowe's Ledger
				coord = { 62.68, 36.24, THE_BARRENS },
				lvl = 9,
			}),
			q(892, {	-- The Missing Shipment (2/2)
				sourceQuest = 890,	-- The Missing Shipment (1/2)
				qg = 3453,	-- Wharfmaster Dizzywig
				qi = 5080,	-- Gazlowe's Ledger
				coord = { 63.35, 38.45, THE_BARRENS },
				lvl = 9,
			}),
			q(3513, {	-- The Runed Scroll
				qs = 10621,	-- Runed Scroll (QS!)
				races = HORDE_ONLY,
				lvl = 15,
			}),
			q(877, {	-- The Stagnant Oasis
				sourceQuests = {
					870,	-- The Forgotten Pools
				},
				qgs = {
					3448,	-- Tonga Runetotem
				},
				coords = {
					{ 52.26, 31.92, THE_BARRENS },
				},
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- Test the Dried Seeds
						providers = {
							{ "i", 5068 },	-- Dried Seeds
							{ "o", 3737 },	-- Bubbling Fissure
						},
						coords = {
							{ 55.0, 42.0, THE_BARRENS },
						},
					}),
				},
			}),
			q(857, {	-- The Tear of the Moons
				qg = 3421,	-- Feegly the Exiled
				coord = { 48.95, 86.32, THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 22,
				groups = {
					objective(1, {	-- 0/1 Tear of the Moons
						providers = {
							{ "i", 5038 },	-- Tear of the Moons
							{ "o", 3646 },	-- General Twinbraid's Strongbox
						},
						coord = { 49.1, 84.2, THE_BARRENS },
					}),
				},
			}),
			q(1791, {	-- The Windwatcher
				sourceQuest = 1719,	-- The Affray
				qg = 6236,	-- Klannoc Macleod
				coord = { 68.6, 49.0, THE_BARRENS },
				maps = { ALTERAC_MOUNTAINS },
				classes = { WARRIOR },
				isBreadcrumb = true,
				lvl = 30,
			}),
			q(845, {	-- The Zhevra
				sourceQuest = 844,	-- Plainstrider Menace
				qg = 3338,	-- Sergra Darkthorn
				coords = {
					{ 52.23, 31.01, THE_BARRENS },
				},
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/4 Zhevra Hooves
						provider = { "i", 5086 },	-- Zhevra Hooves
						crs = {
							5831,	-- Swiftmane
							3426,	-- Zhevra Charger
							3466,	-- Zhevra Courser
							3242,	-- Zhevra Runner
						},
					}),
				},
			}),
			q(1502, {	-- Thun'grim Firegaze
				sourceQuest = 1498,	-- Path of Defense
				qg = 5810,	-- Uzzek
				coord = { 61.38, 21.11, THE_BARRENS },
				maps = { DUROTAR },
				races = HORDE_ONLY,
				classes = { WARRIOR },
				lvl = 10,
			}),
			{	-- Tome of the Cabal (1/3)
				allianceQuestData = q(1758, {	-- Tome of the Cabal (1/3) (A)
					sourceQuest = 1798,	-- Seeking Strahad (Stormwind)
				}),
				hordeQuestData = q(1801, {	-- Tome of the Cabal (1/3) (H)
					sourceQuests = {
						2996,	-- Seeking Strahad (Orgrimmar)
						3001,	-- Seeking Strahad (Undercity)
					},
				}),
				qg = 6251,	-- Strahad Farsan
				coord = { 62.6, 35.4, THE_BARRENS },
				classes = { WARLOCK },
				lvl = 30,
			},
			{	-- Tome of the Cabal (2/3)
				allianceQuestData = q(1802, {	-- Tome of the Cabal (2/3) (A)
					sourceQuest = 1758,	-- Tome of the Cabal (1/3) (A)
					qg = 6294,	-- Krom Stoutarm
					coord = { 74.4, 9.4, IRONFORGE },
				}),
				hordeQuestData = q(1803, {	-- Tome of the Cabal (2/3) (H)
					sourceQuest = 1801,	-- Tome of the Cabal (1/3) (H)
					qg = 6293,	-- Jorah Annison
					coord = { 76.6, 36.8, UNDERCITY },
				}),
				maps = { HILLSBRAD_FOOTHILLS, THOUSAND_NEEDLES },
				classes = { WARLOCK },
				lvl = 30,
				groups = {
					objective(1, {	-- 0/1 Moldy Tome
						providers = {
							{ "i", 6931 },	-- Moldy Tome
							{ "o", 92013 },	-- Tome of the Cabal
						},
						coord = { 27.8, 72.9, HILLSBRAD_FOOTHILLS },
					}),
					objective(2, {	-- 0/1 Tattered Manuscript
						providers = {
							{ "i", 6997 },	-- Tattered Manuscript
							{ "o", 92423 },	-- Damaged Chest
						},
						coord = { 43.5, 32.7, THOUSAND_NEEDLES },
					}),
				},
			},
			{	-- Tome of the Cabal (3/3)
				allianceQuestData = q(1804, {	-- Tome of the Cabal (3/3) (A)
					sourceQuest = 1802,	-- Tome of the Cabal (2/3) (A)
					qg = 6294,	-- Krom Stoutarm
					qi = 7006,	-- Reconstructed Tome
					coord = { 74.4, 9.4, IRONFORGE },
				}),
				hordeQuestData = q(1805, {	-- Tome of the Cabal (3/3) (H)
					sourceQuest = 1803,	-- Tome of the Cabal (2/3) (H)
					qg = 6293,	-- Jorah Annison
					qi = 7006,	-- Reconstructed Tome
					coord = { 76.6, 36.8, UNDERCITY },
				}),
				maps = { WETLANDS },
				classes = { WARLOCK },
				lvl = 30,
				groups = {
					objective(1, {	-- 0/3 Rod of Channeling
						provider = { "i", 6930 },	-- Rod of Channeling
						crs = {
							1057,	-- Dragonmaw Bonewarder
							1038,	-- Dragonmaw Shadowwarder
						},
					}),
				},
			},
			q(1824, {	-- Trial at the Field of Giants
				sourceQuest = 1823,	-- Speak with Ruga
				qg = 6394,	-- Ruga Ragetotem
				coord = { 44.68, 59.42, THE_BARRENS },
				races = HORDE_ONLY,
				classes = { WARRIOR },
				lvl = 20,
				groups = {
					objective(1, {	-- 0/5 Twitching Antenna
						provider = { "i", 7119 },	-- Twitching Antenna
						crs = {
							3250,	-- Silithid Creeper
							3251,	-- Silithid Grub
							3253,	-- Silithid Harvester
							3503,	-- Silithid Protector
							3252,	-- Silithid Swarmer
						},
					}),
					i(7120),	-- Ruga's Bulwark
				},
			}),
			q(878, {	-- Tribes at War
				qg = 3430,	-- Mangletooth
				coord = { 44.55, 59.26, THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 14,
				groups = {
					objective(1, {	-- 0/6 Bristleback Water Seeker slain
						provider = { "n", 3260 },	-- Bristleback Water Seeker
					}),
					objective(2, {	-- 0/12 Bristleback Thornweaver slain
						provider = { "n", 3261 },	-- Bristleback Thornweaver
					}),
					objective(3, {	-- 0/12 Bristleback Geomancer slain
						provider = { "n", 3263 },	-- Bristleback Geomancer
					}),
				},
			}),
			q(959, {	-- Trouble at the Docks
				qg = 3665,	-- Crane Operator Bigglefuzz
				coord = { 63.1, 37.6, THE_BARRENS },
				maps = { WAILING_CAVERNS },
				lvl = 14,
				groups = {
					objective(1, {	-- 0/1 99-Year-Old Port
						provider = { "i", 5334 },	-- 99-Year-Old Port
						coord = { 45.0, 35.2, THE_BARRENS },
						cr = 3655,	-- Mad Magglish
					}),
				},
			}),
			q(1839, {	-- Ula'elek and the Brutal Gauntlets
				sourceQuest = 1838,	-- Brutal Armor
				qg = 5878,	-- Thun'grim Firegaze
				coord = { 57.2, 30.2, THE_BARRENS },
				maps = { DUROTAR },
				races = HORDE_ONLY,
				classes = { WARRIOR },
				lvl = 20,
			}),
			q(851, {	-- Verog the Dervish
				sourceQuests = {
					850,	-- Kolkar Leaders
				},
				qgs = {
					3389,	-- Regthar Deathgate
				},
				coords = {
					{ 45.34, 28.42, THE_BARRENS },
				},
				races = HORDE_ONLY,
				lvl = 11,
				groups = {
					objective(1, {	-- 0/1 Verog's Head
						provider = { "i", 5023 },	-- Verog's Head
						coords = {
							{ 53.0, 41.6, THE_BARRENS },
						},
						cr = 3395,	-- Verog the Dervish
					}),
				},
			}),
			q(1505, {	-- Veteran Uzzek
				altQuests = { 1502, 1819 },	-- Thun'grim Firegaze / Ulag the Cleaver
				qgs = {
					3170,	-- Tarshaw Jaggedscar
					3354,	-- Sorek
					3063,	-- Krang Stonehoof
				},
				coords = {
					{ 54.18, 42.47, DUROTAR },
					{ 49.4, 60.4, MULGORE },
					{ 80.3, 32.4, ORGRIMMAR },
				},
				races = HORDE_ONLY,
				classes = { WARRIOR },
				lvl = 10,
			}),
			q(895, {	-- WANTED: Baron Longshore / WANTED: Cap'n Garvey [CATA+]
				provider = { "o", 3972 },	-- WANTED
				coords = {
					{ 62.59, 37.47, THE_BARRENS },
				},
				lvl = 11,
				groups = {
					objective(1, {	-- 0/1 Baron Longshore's Head
						provider = { "i", 5084 },	-- Baron Longshore's Head
						coord = { 62.6, 49.8, THE_BARRENS },
						cr = 3467,	-- Baron Longshore <Southsea Freebooters>
					}),
				},
			}),
			q(885, {	-- Washte Pawne
				qs = 5103,	-- Washte Pawne's Feather (QS!)
				races = HORDE_ONLY,
				lvl = 10,
			}),
			q(972, {	-- Water Sapta [The Barrens]
				sourceQuest = 220,	-- Call of Water (6/9)
				qg = 5901,	-- Islen Waterseer
				coord = { 65.8, 43.8, THE_BARRENS },
				classes = { SHAMAN },
				races = HORDE_ONLY,
				repeatable = true,
				lvl = 20,
				groups = {
					i(6637),	-- Water Sapta
				},
			}),
			q(893, {	-- Weapons of Choice
				qg = 3433,	-- Tatternack Steelforge
				coord = { 45.10, 57.69, THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 17,
				groups = {
					objective(1, {	-- 0/1 Razormane Backstabber
						provider = { "i", 5093 },	-- Razormane Backstabber
					}),
					objective(2, {	-- 0/1 Charred Razormane Wand
						provider = { "i", 5092 },	-- Charred Razormane Wand
					}),
					objective(3, {	-- 0/1 Razormane War Shield
						provider = { "i", 5094 },	-- Razormane War Shield
					}),
					i(5322),	-- Demolition Hammer
					i(5323),	-- Everglow Lantern
				},
			}),
			q(3921, {	-- Wenikee Boltbucket
				sourceQuest = 902,	-- Samophlange (4/4)
				qg = 3442,	-- Sputtervalve
				qi = 11142,	-- Broken Samophlange
				coord = { 62.98, 37.21, THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 10,
			}),
			q(1492, {	-- Wharfmaster Dizzywig
				qg = 3390,	-- Apothecary Helbrim
				qi = 6462,	-- Secure Crate
				coord = { 51.44, 30.15, THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 9,
			}),
			q(5044, {	-- Wisdom of Agamaggan
				sourceQuest = 5052,	-- Blood Shards of Agamaggan
				qg = 3430,	-- Mangletooth
				coord = { 44.55, 59.26, THE_BARRENS },
				races = HORDE_ONLY,
				repeatable = true,
				lvl = 14,
				groups = {
					objective(1, {	-- 0/4 Blood Shard
						cost = {{ "i", 5075, 4 }},	-- 4x Blood Shard
					}),
				},
			}),
		}),
		n(RARES, {
			n(THE_BARRENS_ALLIANCE_OUTRUNNERS, {	-- Alliance Outrunners
				coords = {
					{ 45.6, 41.2, THE_BARRENS },
					{ 48.8, 42.6, THE_BARRENS },
					{ 50.4, 43.8, THE_BARRENS },
					{ 50.2, 46.8, THE_BARRENS },
					{ 48.8, 52.4, THE_BARRENS },
					{ 47.6, 55.8, THE_BARRENS },
					{ 45.6, 61.0, THE_BARRENS },
					{ 45.4, 66.8, THE_BARRENS },
					{ 46.6, 72.6, THE_BARRENS },
					{ 48.6, 77.6, THE_BARRENS },
					{ 48.6, 79.6, THE_BARRENS },
					{ 46.4, 81.6, THE_BARRENS },
					{ 46.6, 78.2, THE_BARRENS },
					{ 47.8, 64.2, THE_BARRENS },
					{ 49.4, 61.2, THE_BARRENS },
					{ 46.6, 46.8, THE_BARRENS },
					{ 46.0, 45.6, THE_BARRENS },
				},
				races = HORDE_ONLY,
				groups = {
					n(5797, {	-- Aean Swiftriver <Alliance Outrunner>
						i(10621),	-- Runed Scroll (QS!)
					}),
					n(5799),	-- Hannah Bladeleaf <Alliance Outrunner>
					n(5800),	-- Marcus Bel <Alliance Outrunner>
					n(5798),	-- Thora Feathermoon <Alliance Outrunner>
				},
			}),
			n(5834, {	-- Azzere the Skyblade
				coords = {
					{ 44.6, 62.2, THE_BARRENS },
					{ 46.6, 63.0, THE_BARRENS },
					{ 44.8, 64.0, THE_BARRENS },
				},
			}),
			n(3672, {	-- Boahn <Druid of the Fang>
				coords = {
					{ 49.1, 33.9, THE_BARRENS },
				},
				description = [[~L.ROAMS_AROUND_THE_WATERFALL_JUST_OUTSIDE_THE_WAILING_DESCRIPTION]],
				groups = {
					i(5423),	-- Boahn's Fang
					i(5422),	-- Brambleweed Leggings
				},
			}),
			n(5838, {	-- Brokespear
				coords = {
					{ 53.6, 40.0, THE_BARRENS },
					{ 53.0, 44.6, THE_BARRENS },
					{ 54.6, 46.2, THE_BARRENS },
					{ 56.6, 43.6, THE_BARRENS },
					{ 57.2, 41.6, THE_BARRENS },
				},
				groups = {
					i(7559),	-- Runic Cane
				},
			}),
			n(5827, {	-- Brontus
				coords = {
					{ 49.6, 58.0, THE_BARRENS },
					{ 49.0, 60.8, THE_BARRENS },
					{ 48.6, 63.0, THE_BARRENS },
					{ 47.6, 58.8, THE_BARRENS },
					{ 47.4, 65.6, THE_BARRENS },
					{ 46.6, 67.4, THE_BARRENS },
					{ 46.6, 71.6, THE_BARRENS },
					{ 46.0, 75.8, THE_BARRENS },
					{ 44.8, 79.4, THE_BARRENS },
					{ 44.4, 75.6, THE_BARRENS },
				},
			}),
			applyclassicphase(SOD_PHASE_ONE, n(209797, {	-- Bruuz
				coord = { 64.8, 39.8, THE_BARRENS },
				cost = { { "i", 208773, 1 } },	-- Fishing Harpoon
				classes = { WARRIOR, HUNTER },
				groups = {
					i(208777, {	-- Rune of the Sniper
						classes = { HUNTER },
						groups = {
							recipe(416091),	-- Engrave Pants - Sniper Training
						},
					}),
					i(208778, {	-- Rune of Quick Strike
						classes = { WARRIOR },
						groups = {
							recipe(425443),	-- Engrave Gloves - Quick Strike
						},
					}),
				},
			})),
			n(5851, {	-- Captain Gerogg Hammertoe <Bael'dun Captain of the Guard>
				coords = {
					{ 49.6, 83.8, THE_BARRENS },
				},
				races = HORDE_ONLY,
			}),
			applyclassicphase(SOD_PHASE_TWO, n(218931, {	-- Dark Rider
				provider = { "i", 216941 },	-- Ariden's Sigil
				coord = { 52.0, 36.0, THE_BARRENS },
				groups = {
					i(216949),	-- Heavy Dalaran Relic
				},
			})),
			applyclassicphase(SOD_PHASE_ONE, n(209742, {	-- Desert Mirage
				description = CAST_DISPEL_OR_PURGE_ON_IT_DESCRIPTION,
				coord = { 55.0, 35.4, THE_BARRENS },
				classes = { PRIEST, SHAMAN },
				groups = {
					i(208758, {	-- Earthen Rune
						classes = { SHAMAN },
						groups = {
							recipe(410107),	-- Engrave Pants - Way of Earth
						},
					}),
					i(205932, {	-- Prophecy of a King's Demise
						classes = { PRIEST },
						groups = {
							recipe(402849),	-- Engrave Gloves - Shadow Word - Death
						},
					}),
				},
			})),
			n(5849, {	-- Digger Flameforge <Excavation Specialist>
				coords = {
					{ 47.6, 85.6, THE_BARRENS },
				},
				races = HORDE_ONLY,
				groups = {
					i(4785, {	-- Brimstone Belt
						description = [[~L.THIS_ITEM_IS_ONLY_NATURALLY_ACCESSIBLE_TO_HORDE_56377_DESCRIPTION]],
					}),
				},
			}),
			n(5865, {	-- Dishu
				coords = {
					{ 49.6, 15.8, THE_BARRENS },
					{ 51.0, 20.6, THE_BARRENS },
					{ 49.8, 27.6, THE_BARRENS },
					{ 51.6, 26.8, THE_BARRENS },
				},
			}),
			n(3270, {	-- Elder Mystic Razorsnout
				coords = {
					{ 58.6, 26.8, THE_BARRENS },
					{ 59.0, 24.6, THE_BARRENS },
				},
				groups = {
					i(4768),	-- Adept's Gloves
					i(4771),	-- Harvest Cloak
				},
			}),
			n(5836, {	-- Engineer Whirleygig
				coords = {
					{ 56.2, 8.6, THE_BARRENS },
				},
			}),
			n(5835, {	-- Foreman Grills
				coords = {
					{ 56.6, 8.6, THE_BARRENS },
				},
			}),
			n(5863, {	-- Geopriest Gukk'rok
				coords = {
					{ 41.2, 45.6, THE_BARRENS },
					{ 42.6, 47.2, THE_BARRENS },
					{ 43.8, 48.4, THE_BARRENS },
					{ 43.6, 52.2, THE_BARRENS },
					{ 45.6, 52.4, THE_BARRENS },
				},
				groups = {
					i(1539),	-- Gnarled Hermit's Staff
				},
			}),
			n(3398, {	-- Gesharahan
				coords = {
					{ 46.6, 39.6, THE_BARRENS },
				},
				groups = {
					i(5183),	-- Pulsating Hydra Heart
					i(5182),	-- Shiver Blade
				},
			}),
			n(5859, {	-- Hagg Taurenbane <Razormane Champion>
				coords = {
					{ 41.6, 78.8, THE_BARRENS },
					{ 42.0, 81.6, THE_BARRENS },
					{ 43.4, 84.0, THE_BARRENS },
					{ 45.0, 84.6, THE_BARRENS },
					{ 44.8, 79.6, THE_BARRENS },
				},
			}),
			n(5847, {	-- Heggin Stonewhisker <Bael'dun Chief Engineer>
				coords = {
					{ 47.0, 83.8, THE_BARRENS },
				},
				races = HORDE_ONLY,
				groups = {
					i(2035, {	-- Sword of the Night Sky
						description = [[~L.THIS_ITEM_IS_ONLY_NATURALLY_ACCESSIBLE_TO_HORDE_56377_DESCRIPTION]],
					}),
				},
			}),
			n(5828, {	-- Humar the Pridelord
				coords = {
					{ 62.0, 33.6, THE_BARRENS },
				},
			}),
			applyclassicphase(SOD_PHASE_ONE, n(209607, {	-- Lieutenant Stonebrew
				providers = {
					{ "i", 208739 },	-- Horde Warbanner
					{ "o", 407291 },	-- Alliance Warbanner
				},
				coord = { 62.6, 56.2, THE_BARRENS },
				races = HORDE_ONLY,
				groups = {
					i(208741, {	-- Rune of Endless Rage
						classes = { WARRIOR },
						groups = {
							recipe(403489),	-- Engrave Gloves - Endless Rage
						},
					}),
				},
			})),
			n(5848, {	-- Malgin Barleybrew <Bael'dun Morale Officer>
				coords = {
					{ 49.4, 84.4, THE_BARRENS },
				},
				races = HORDE_ONLY,
			}),
			applyclassicphase(SOD_PHASE_ONE, n(209524, {	-- Patrolling Cheetah
				description = DROP_A_TRAP_IN_ITS_PATH_TO_REMOVE_DESCRIPTION,
				coord = { 44.4, 55.4, THE_BARRENS },
				classes = { HUNTER },
				groups = {
					i(208701, {	-- Rune of Beast Mastery
						classes = { HUNTER },
						groups = {
							recipe(410110),	-- Engrave Gloves - Beast Mastery
						},
					}),
				},
			})),
			n(3470, {	-- Rathorian
				coords = {
					{ 47.6, 19.2, THE_BARRENS },
				},
				groups = {
					i(5111),	-- Rathorian's Cape
					i(5112),	-- Ritual Blade
				},
			}),
			n(5841, {	-- Rocklance
				coords = {
					{ 53.4, 37.4, THE_BARRENS },
					{ 53.8, 41.2, THE_BARRENS },
					{ 53.0, 44.6, THE_BARRENS },
					{ 54.6, 48.0, THE_BARRENS },
					{ 55.4, 45.6, THE_BARRENS },
					{ 56.8, 41.8, THE_BARRENS },
					{ 55.6, 39.0, THE_BARRENS },
				},
			}),
			n(3253, {	-- Silithid Harvester
				coords = {
					{ 42.6, 70.6, THE_BARRENS },
					{ 44.6, 70.0, THE_BARRENS },
					{ 44.4, 74.0, THE_BARRENS },
					{ 47.8, 70.2, THE_BARRENS },
				},
				groups = {
					i(5138, {	-- Harvester's Head
						races = HORDE_ONLY,
					}),
				},
			}),
			n(5830, {	-- Sister Rathtalon
				coords = {
					{ 39.6, 12.8, THE_BARRENS },
					{ 39.0, 16.2, THE_BARRENS },
					{ 40.6, 17.8, THE_BARRENS },
				},
			}),
			n(3295, {	-- Sludge Anomaly [CATA+] / Sludge Beast
				coords = {
					{ 56.6, 7.4, THE_BARRENS },
					{ 56.2, 9.6, THE_BARRENS },
				},
			}),
			n(5829, {	-- Snort the Heckler
				coords = {
					{ 41.8, 20.4, THE_BARRENS },
					{ 40.8, 23.4, THE_BARRENS },
					{ 41.4, 27.2, THE_BARRENS },
				},
			}),
			n(5837, {	-- Stonearm
				coords = {
					{ 46.6, 23.0, THE_BARRENS },
					{ 42.2, 24.6, THE_BARRENS },
				},
				groups = {
					i(1355),	-- Buckskin Cape
				},
			}),
			n(5831, {	-- Swiftmane
				coords = {
					{ 60.6, 30.4, THE_BARRENS },
					{ 59.2, 32.6, THE_BARRENS },
					{ 61.8, 33.8, THE_BARRENS },
				},
			}),
			n(5864, {	-- Swinegart Spearhide
				coords = {
					{ 41.4, 45.6, THE_BARRENS },
					{ 42.2, 48.0, THE_BARRENS },
					{ 45.2, 49.0, THE_BARRENS },
				},
			}),
			n(5842, {	-- Takk the Leaper
				coords = {
					{ 58.2, 7.6, THE_BARRENS },
					{ 60.6, 10.0, THE_BARRENS },
					{ 61.0, 13.6, THE_BARRENS },
				},
			}),
			n(5832, {	-- Thunderstomp
				coords = {
					{ 47.0, 77.2, THE_BARRENS },
					{ 46.4, 78.6, THE_BARRENS },
					{ 48.0, 80.8, THE_BARRENS },
				},
			}),
			n(3652, {	-- Trigore the Lasher
				description = [[~L.INSIDE_THE_POOL_OF_WATER_OUTSIDE_THE_WAILING_DESCRIPTION]],
				coords = {
					{ 52.0, 54.0, THE_BARRENS },
				},
				groups = {
					i(5425),	-- RuneChain Girdle [7.0.3+] / Runescale Girdle
					i(5426),	-- Serpent's Kiss
				},
			}),
		}),
		n(TREASURES, {
			applyclassicphase(SOD_PHASE_ONE, i(208682, {	-- Abandoned Snapjaw Egg
				provider = { "o", 407117 },	-- Abandoned Snapjaw Nest
				coord = { 44.0, 22.0, THE_BARRENS },
				classes = { DRUID },
			})),
			applyclassicphase(SOD_PHASE_ONE, i(209847, {	-- Arcanic Systems Manual
				provider = { "o", 409700 },	-- Manual
				coord = { 56.3, 8.8, THE_BARRENS },
			})),
			applyclassicphase(SOD_PHASE_ONE, i(208800, {	-- Baxtan: On Destructive Magics
				provider = { "o", 407566 },	-- Goblin Tome
				coord = { 62.7, 36.3, THE_BARRENS },
			})),
			applyclassicphase(SOD_PHASE_ONE, o(407510, {	-- Etched Carving
				provider = { "o", 407505 },	-- Etched Carving
				description = STAND_ON_THE_GREEN_DOT_AND_READ_THE_DESCRIPTION,
				coord = { 45.5, 80.0, THE_BARRENS },
				classes = { MAGE },
				groups = {
					i(208799, {	-- Spell Notes: Living Bomb
						classes = { MAGE },
						groups = {
							recipe(415936),	-- Engrave Gloves - Living Bomb
						},
					}),
				},
			})),
			applyclassicphase(SOD_PHASE_ONE, i(208739, {	-- Horde Warbanner
				provider = { "o", 407289 },	-- Horde Warbanner
				coord = { 52.2, 31.1, THE_BARRENS },
				races = HORDE_ONLY,
			})),
			applyclassicphase(SOD_PHASE_ONE, i(208771, {	-- Rune of Blade Dance
				providers = {
					{ "o", 407454 },	-- Gunpowder Keg
					{ "i", 208768 },	-- Buccaneer's Matchbox
					{ "o", 407453 },	-- Southsea Loot Stash
				},
				coord = { 62.0, 45.0, THE_BARRENS },
				classes = { ROGUE },
				groups = {
					recipe(400099),	-- Engrave Pants - Blade Dance
				},
			})),
			applyclassicphase(SOD_PHASE_ONE, i(208750, {	-- Rune of Channeling
				provider = { "o", 407347 },	-- Altar of Thorns
				description = CHANNEL_HEALTH_FUNNEL_TO_HEALTH_WHILE_STANDING_ON_DESCRIPTION,
				coord = { 58.2, 26.7, THE_BARRENS },
				classes = { WARLOCK },
				groups = {
					recipe(403932),	-- Engrave Chest - Master Channeler
				},
			})),
			applyclassicphase(SOD_PHASE_ONE, i(208687, {	-- Rune of Lacerate
				providers = {
					{ "i", 208682 },	-- Abandoned Snapjaw Egg
					{ "o", 407120 },	-- Empty Snapjaw Nest
					{ "n", 209511 },	-- Oasis Snapjaw Hatchling
				},
				description = BRING_THE_ABANDONED_SNAPJAW_EGG_TO_AN_EMPTY_DESCRIPTION,
				coord = { 48.0, 40.0, THE_BARRENS },
				classes = { DRUID },
				groups = {
					recipe(416049),	-- Engrave Gloves - Lacerate
				},
			})),
			applyclassicphase(SOD_PHASE_ONE, i(208772, {	-- Rune of Saber Slash
				provider = { "o", 407457 },	-- Stable Hand's Trunk
				description = HEAD_TO_NORTHWATCH_HOLD_AS_YOU_PASS_THE_DESCRIPTION,
				-- coord = { , THE_BARRENS },
				classes = { ROGUE },
				groups = {
					recipe(424984),	-- Engrave Gloves - Saber Slash
				},
			})),
			applyclassicphase(SOD_PHASE_ONE, i(208744, {	-- Rune of Shadowbolts
				providers = {
					{ "i", 208743 },	-- Soul of Greed
					{ "o", 407312 },	-- Hungry Idol
				},
				coord = { 57.08, 9.73, THE_BARRENS },
				classes = { WARLOCK },
				groups = {
					recipe(403936),	-- Engrave Gloves - Shadow Bolt Volley
				},
			})),
		}),
		n(TREASURES, {
			o(3743, {	-- Fissure Plant
				description = [[~L.APPEARS_FOR_ABOUT_TWO_MINUTES_AFTER_THE_DRIED_DESCRIPTION]],
				coord = { 55.6, 42.7, THE_BARRENS },
				groups = {
					i(5066),	-- Fissure Plant
				},
			}),
			o(3642, {	-- Kolkars' Booty
				providers = {
					{ "o", 152618 },	-- Kolkar's Booty
					{ "o", 152608 },	-- Kolkar's Booty
				},
				description = [[~L.CONTAINS_RANDOM_LOW_LEVEL_GREENS_DESCRIPTION]],
				coords = {
					{ 43.0, 23.5, THE_BARRENS },
					{ 52.8, 41.8, THE_BARRENS },
					{ 44.3, 37.7, THE_BARRENS },
				},
				cost = { { "i", 5020, 1 } },	-- Kolkar Booty Key
				groups = {
					applyclassicphase(SOD_PHASE_ONE, i(208689, {	-- Ferocious Idol
						classes = { DRUID },
						groups = {
							recipe(410023),	-- Engrave Pants - Savage Roar
						},
					})),
					applyclassicphase(SOD_PHASE_ONE, i(208754, {	-- Spell Notes: TENGI RONEERA
						classes = { MAGE },
					})),
					applyclassicphase(SOD_PHASE_ONE, i(206382, {	-- Tempest Icon
						classes = { SHAMAN },
						groups = {
							recipe(410097),	-- Engrave Gloves - Water Shield
						},
					})),
				},
			}),
		}),
		n(VENDORS, {
			n(3495, {	-- Gagsprocket <Engineering Goods>
				coords = {
					{ 62.7, 36.3, THE_BARRENS },
				},
				groups = {
					i(18648, {	-- Schematic: Green Firework (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(3493, {	-- Grazlix <Armorer & Shieldcrafter>
				coords = {
					{ 62.2, 38.4, THE_BARRENS },
				},
				groups = {
					i(4799, {	-- Antiquated Cloak
						isLimited = true,
					}),
					i(4821, {	-- Bear Buckler
						isLimited = true,
					}),
					i(4797, {	-- Fiery Cloak
						isLimited = true,
					}),
					i(4820, {	-- Guardian Buckler
						isLimited = true,
					}),
					i(4798, {	-- Heavy Runed CLoak
						isLimited = true,
					}),
					i(4816, {	-- Legionnaire's Leggings
						isLimited = true,
					}),
					i(4800, {	-- Mighty Chain Pants
						isLimited = true,
					}),
					i(4822, {	-- Owl's Disk
						isLimited = true,
					}),
				},
			}),
			applyclassicphase(SOD_PHASE_ONE, n(211653, {	-- Grizzby
				sourceQuests = {
					78297,	-- You've Got Yourself A Deal [A]
					78304,	-- You've Got Yourself A Deal [H]
				},
				coord = { 61.8, 39.4, THE_BARRENS },
				lvl = 20,
				groups = {
					i(210822, {	-- Harmonious Epiphany
						classes = { PRIEST },
						cost = 50000,	-- 5g
						groups = {
							recipe(415995),	-- Engrave Chest - Serendipity
						},
					}),
					i(210820, {	-- Rune of Sacrifice
						cost = 50000,	-- 5g
						classes = { PALADIN },
						groups = {
							recipe(410010),	-- Engrave Pants - Divine Sacrifice
						},
					}),
					i(210654, {	-- Spell Notes: Rewind Time
						classes = { MAGE },
						cost = 50000,	-- 5g
						groups = {
							recipe(401761),	-- Engrave Gloves - Rewind Time
						},
					}),
					i(210818, {	-- Rune of Lone Wolf
						classes = { HUNTER },
						cost = 50000,	-- 5g
						groups = {
							recipe(410122),	-- Engrave Chest - Lone Wolf
						},
					}),
					i(210817, {	-- Rune of Survival
						classes = { DRUID },
						cost = 50000,	-- 5g
						groups = {
							recipe(416042),	-- Engrave Chest - Survival of the Fittest
						},
					}),
					i(210825, {	-- Rune of the Warbringer
						classes = { WARRIOR },
						cost = 50000,	-- 5g
						groups = {
							recipe(425445),	-- Engrave Chest - Warbringer
						},
					}),
					i(210824, {	-- Rune of the Pact
						classes = { WARLOCK },
						cost = 50000,	-- 5g
						groups = {
							recipe(425476),	-- Engrave Pants - Demonic Pact
						},
					}),
					i(210653, {	-- Rune of Main Gauche
						classes = { ROGUE },
						cost = 50000,	-- 5g
						groups = {
							recipe(424990),	-- Engrave Gloves - Main Gauche
						},
					}),
					i(210823, {	-- Rune of Dual Wield Specialization
						classes = { SHAMAN },
						cost = 50000,	-- 5g
						groups = {
							recipe(410096),	-- Engrave Chest - Dual Wield Specialization
						},
					}),
				},
			})),
			n(3486, {	-- Halija Whitestrider <Clothier>
				coords = {
					{ 52.2, 31.8, THE_BARRENS },
				},
				races = HORDE_ONLY,
				sym = {{"select","itemID",
					16059,	-- Common Brown Shirt
					3428,	-- Common Grey Shirt
					16060,	-- Common White Shirt
				}},
				groups = {
					i(4790, {	-- Inferno Cloak
						isLimited = true,
					}),
					i(4782, {	-- Solstice Robe
						isLimited = true,
					}),
					i(4792, {	-- Spirit Cloak
						isLimited = true,
					}),
					i(4793, {	-- Sylvan Cloak
						isLimited = true,
					}),
					i(4781, {	-- Whispering Cloak
						isLimited = true,
					}),
					i(4786, {	-- Wise Man's Belt
						isLimited = true,
					}),
				},
			}),
			n(3490, {	-- Hula'mahi <Reagents, Herbs & Poison Supplies> [TBC+] / Hula'mahi <Reagents and Herbs>
				coords = {
					{ 51.4, 30.2, THE_BARRENS },
				},
				races = HORDE_ONLY,
				groups = {
					i(6053, {	-- Recipe: Holy Protection Potion (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(3683, {	-- Kiknikle <Stylish Clothier>
				coord = { 41.8, 38.6, THE_BARRENS },
				races = HORDE_ONLY,
				groups = {
					i(5772, {	-- Pattern: Red Woolen Bag (RECIPE!)
						isLimited = true,
					}),
					i(4782, {	-- Solstice Robe
						isLimited = true,
					}),
					i(4781, {	-- Whispering Vest
						isLimited = true,
					}),
					i(4786, {	-- Wise Man's Belt
						isLimited = true,
					}),
				},
			}),
			n(3497, {	-- Kilxx <Fisherman>
				coords = {
					{ 62.8, 38.2, THE_BARRENS },
				},
				sym = {
					SymSelector.select("VENDOR_FOOD_FISH"),	-- Fish
					{ "pop" },
				},
				groups = {
					applyclassicphase(SOD_PHASE_ONE, i(208773, {	-- Fishing Harpoon
						classes = { WARRIOR, HUNTER },
						cost = 526,	-- 5s 26c
					})),
					i(6330),	-- Recipe: Bristle Whisker Catfish (RECIPE!)
					i(6368),	-- Recipe: Rainbow Fin Albacore (RECIPE!)
				},
			}),
			n(3658, {	-- Lizzarik <Weapon Dealer>
				coords = {
					{ 52.4, 30.6, THE_BARRENS },
					{ 61.8, 38.2, THE_BARRENS },
				},
				description = [[~L.TRAVELS_ON_THE_ROAD_BETWEEN_RATCHET_AND_THE_DESCRIPTION]],
				groups = {
					i(4765, {	-- Enamelled Broadsword
						isLimited = true,
					}),
					i(4766, {	-- Feral Blade
						isLimited = true,
					}),
					i(4778, {	-- Heavy Spiked Mace
						isLimited = true,
					}),
					i(4777, {	-- Ironwood Maul
						isLimited = true,
					}),
				},
			}),
			n(3479, {	-- Nargal Deatheye <Weaponsmith>
				coords = {
					{ 51.2, 29.2, THE_BARRENS },
				},
				races = HORDE_ONLY,
				groups = {
					i(4765, {	-- Enamelled Broadsword
						isLimited = true,
					}),
					i(4766, {	-- Feral Blade
						isLimited = true,
					}),
				},
			}),
			n(3684, {	-- Pizznukle <Leather Armor Merchant>
				coord = { 41.8, 38.6, THE_BARRENS },
				races = HORDE_ONLY,
				groups = {
					i(4788, {	-- Agile Boots
						isLimited = true,
					}),
					i(4789, {	-- Stable Boots
						isLimited = true,
					}),
				},
			}),
			n(3499, {	-- Ranik <Trade Supplies>
				coords = {
					{ 61.9, 38.7, THE_BARRENS },
				},
				groups = {
					i(6272, {	-- Pattern: Blue Linen Robe (RECIPE!)
						isLimited = true,
					}),
					i(6275, {	-- Pattern: Greater Adept's Robe (RECIPE!)
						isLimited = true,
					}),
					i(5640, {	-- Recipe: Rage Potion (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(8307, {	-- Tarban Hearthgrain <Baker>
				coords = {
					{ 55.0, 32.0, THE_BARRENS },
				},
				races = HORDE_ONLY,
				groups = {
					i(21219),	-- Recipe: Sagefish Delight (RECIPE!)
					i(21099),	-- Recipe: Smoked Sagefish (RECIPE!)
				},
			}),
			n(3482, {	-- Tari'qa <Trade Supplies>
				coords = {
					{ 51.6, 30.0, THE_BARRENS },
				},
				races = HORDE_ONLY,
				groups = {
					i(5488),	-- Recipe: Crispy Lizard Tail (RECIPE!)
					i(5486),	-- Recipe: Strider Stew (RECIPE!)
				},
			}),
			n(3488, {	-- Uthrok <Bowyer & Gunsmith>
				coords = {
					{ 51.0, 29.0, THE_BARRENS },
				},
				races = HORDE_ONLY,
				groups = {
					i(11304, {	-- Fine Longbow
						isLimited = true,
					}),
				},
			}),
			n(3492, {	-- Vexspindle <Cloth & Leather Armor Merchant>
				coords = {
					{ 62.2, 38.4, THE_BARRENS },
				},
				groups = {
					i(4795, {	-- Bear Bracers
						isLimited = true,
					}),
					i(4796, {	-- Owl Bracers
						isLimited = true,
					}),
					i(4794, {	-- Wolf Bracers
						isLimited = true,
					}),
				},
			}),
			n(3682, {	-- Vrang Wildgore <Weaponsmith & Armorcrafter>
				coords = {
					{ 43.8, 12.2, THE_BARRENS },
				},
				races = HORDE_ONLY,
				groups = {
					i(4799, {	-- Antiquated Cloak
						isLimited = true,
					}),
					i(4765, {	-- Enamelled Broadsword
						isLimited = true,
					}),
					i(4766, {	-- Feral Blade
						isLimited = true,
					}),
					i(4797, {	-- Fiery Cloak
						isLimited = true,
					}),
					i(4798, {	-- Heavy Runed CLoak
						isLimited = true,
					}),
					i(4778, {	-- Heavy Spiked Mace
						isLimited = true,
					}),
					i(4777, {	-- Ironwood Maul
						isLimited = true,
					}),
					i(4816, {	-- Legionnaire's Leggings
						isLimited = true,
					}),
					i(4800, {	-- Mighty Chain Pants
						isLimited = true,
					}),
				},
			}),
			n(3485, {	-- Wrahk <Tailoring Supplies>
				coords = {
					{ 52.2, 31.6, THE_BARRENS },
				},
				races = HORDE_ONLY,
				groups = {
					i(6272, {	-- Pattern: Blue Linen Robe (RECIPE!)
						isLimited = true,
					}),
					i(6270, {	-- Pattern: Blue Linen Vest (RECIPE!)
						isLimited = true,
					}),
					i(5772, {	-- Pattern: Red Woolen Bag (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(5944, {	-- Yonada <Tailoring & Leatherworking Supplies>
				coord = { 45.0, 59.2, THE_BARRENS },
				races = HORDE_ONLY,
				groups = {
					i(6274, {	-- Pattern: Blue Overalls (RECIPE!)
						isLimited = true,
					}),
					i(5772, {	-- Pattern: Red Woolen Bag (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(3489, {	-- Zargh <Butcher>
				coords = {
					{ 52.6, 29.8, THE_BARRENS },
				},
				races = HORDE_ONLY,
				groups = {
					i(3735),	-- Recipe: Hot Lion Chops (RECIPE!)
				},
			}),
		}),
		n(ZONE_DROPS, {
			i(5075, {	-- Blood Shard
				providers = {
					{ "n", 3261 },	-- Bristleback Thornweaver
					{ "n", 3263 },	-- Bristleback Geomancer
					{ "n", 3260 },	-- Bristleback Water Seeker
					{ "n", 3258 },	-- Bristleback Hunter
					{ "o", 3763 },	-- Copper Vein (The Barrens - Blood Shard)
					{ "o", 3764 },	-- Tin Vein (The Barrens - Blood Shard)
				},
			}),
			i(5092, {	-- Charred Razormane Wand
				crs = {
					3458,	-- Razormane Seer
				},
				coords = {
					{ 42.6, 79.0, THE_BARRENS },
					{ 43.0, 83.2, THE_BARRENS },
				},
			}),
			i(5107, {	-- Deckhand's Shirt
				description = [[~L.WHILE_TECHNICALLY_THIS_SHIRT_DOES_STILL_DROP_IN_DESCRIPTION]],
													-- If somebody gets it, we can remove the timeline & set a note here since people are asking every couple months
				crs = {
					3381,	-- Southsea Brigand
					3382,	-- Southsea Cannoneer
					3383,	-- Southsea Cutthroat
					3384,	-- Southsea Privateer
				},
			}),
			i(5051, {	-- Dig Rat
				coord = { 48.8, 84.8, THE_BARRENS },	-- Bael Modan Excavation
				cr = 3444,	-- Dig Rat
				description = [[~L.ONLY_DROPS_FROM_DIG_RATS_IN_THE_BARRENS_DESCRIPTION]]
			}),
			i(5099, {	-- Hoof of Lakota'mani (QS!)
				coord = { 47.6, 51.6, THE_BARRENS },
				races = HORDE_ONLY,
				cr = 3474,	-- Lakota'mani
			}),
			i(5020, {	-- Kolkar Booty Key
				coords = {
					{ 44.4, 23.6, THE_BARRENS },
					{ 47.4, 41.8, THE_BARRENS },
					{ 53.6, 40.0, THE_BARRENS },
				},
				crs = {
					3272,	-- Kolkar Wrangler
					3273,	-- Kolkar Stormer
					3394,	-- Barak Kodobane
				},
			}),
			applyclassicphase(SOD_PHASE_ONE, i(208765, {	-- Helping Hand (Closed)
				provider = { "i", 208766 },	-- Helping Hand (Open)
				description = THE_HAND_WILL_OPEN_WHEN_YOU_RESURRECT_ANOTHER_DESCRIPTION,
				coord = { 55.6, 27.2, THE_BARRENS },
				classes = { PRIEST },
				crs = {
					3268,	-- Razormane Thornweaver
					3267,	-- Razormane Water Seeker
					3266,	-- Razormane Defender
					3265,	-- Razormane Hunter
				},
				groups = {
					i(205905, {	-- Memory of a Devout Champion
						classes = { PRIEST },
						groups = {
							recipe(425215),	-- Engrave Chest - Twisted Faith
						},
					}),
				},
			})),
			i(5102, {	-- Owatanka's Tailspike (QS!)
				coords = {
					{ 45.4, 62.8, THE_BARRENS },
					{ 49.6, 59.6, THE_BARRENS },
				},
				races = HORDE_ONLY,
				cr = 3473,	-- Owatanka
			}),
			i(5093, {	-- Razormane Backstabber
				crs = {
					3457,	-- Razormane Stalker
					3456,	-- Razormane Pathfinder
				},
				coords = {
					{ 41.8, 79.6, THE_BARRENS },
					{ 43.8, 83.2, THE_BARRENS },
				},
			}),
			i(5094, {	-- Razormane War Shield
				crs = {
					3459,	-- Razormane Warfrenzy
				},
				coords = {
					{ 41.6, 79.0, THE_BARRENS },
					{ 42.2, 81.6, THE_BARRENS },
				},
			}),
			i(6663, {	-- Recipe: Elixir of Giant Growth (RECIPE!)
				description = [[~L.CAN_DROP_FROM_ANY_MOB_IN_THE_BARRENS_DESCRIPTION]],
			}),
			i(6661, {	-- Recipe: Savory Deviate Delight (RECIPE!)
				description = [[~L.CAN_DROP_FROM_ANY_MOB_IN_THE_BARRENS_DESCRIPTION]],
			}),
			applyclassicphase(SOD_PHASE_ONE, i(208743, {	-- Soul of Greed
				description = USE_DRAIN_SOUL_ON_HIM_DESCRIPTION,
				coord = { 56.2, 8.6, THE_BARRENS },
				classes = { WARLOCK },
				cr = 3445,	-- Supervisor Lugwizzle
			})),
			i(5052, {	-- Unconscious Dig Rat
				cr = 3444,	-- Dig Rat
			}),
			i(5103, {	-- Washte Pawne's Feather (QS!)
				coord = { 44.8, 78.8, THE_BARRENS },
				races = HORDE_ONLY,
				cr = 3472,	-- Washte Pawne
			}),
		}),
	},
});

root(ROOTS.HiddenQuestTriggers, {
	m(KALIMDOR, {
		m(THE_BARRENS, {
			q(55296),	-- Triggered after complete 'Chen's Empty Keg' (822)
		}),
	}),
});
