---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local WHEN_A_ZONE_HAS_THE_WEEK_LONG_DREAMSURGE_DESCRIPTION = createLocalizationString({
	readable = "When a zone has the week long Dreamsurge Event active, the 'Mob Timing Rules' for that...",
	constant = "WHEN_A_ZONE_HAS_THE_WEEK_LONG_DREAMSURGE_DESCRIPTION",
	export = true,
	text = {
		en = "When a zone has the week long Dreamsurge Event active, the 'Mob Timing Rules' for that specific zone are no longer valid & any rare for that zone can spawn at any given time.\n\nEvery 30 minutes 1 rare will spawn, based on a fixed 14h rotation, and they will be marked with a skull on the map if you are in the respective zone.\n\nRotation: |cFFFFFFFF1. |rPhleep |cFFFFFFFF2. |rMagmaton |cFFFFFFFF3. |rGruffy |cFFFFFFFF4. |rRonsak |cFFFFFFFF5. |rRiverwalker Tamopo |cFFFFFFFF6. |rAmethyzar |cFFFFFFFF7. |rEldoren the Reborn\n\n|cFFFFFFFF8. |rPenumbrus |cFFFFFFFF9. |rSkag the Thrower |cFFFFFFFF10. |rMikrin |cFFFFFFFF11. |rRokmur |cFFFFFFFF12. |rSmogswog |cFFFFFFFF13. |rMatriarch Remalla |cFFFFFFFF14. |rO'nank Shorescour\n\n|cFFFFFFFF15. |rResearcher Sneakwing |cFFFFFFFF16. |rTreasure-Mad Trambladd |cFFFFFFFF17. |rHarkyn Grymstone |cFFFFFFFF18. |rFulgurb |cFFFFFFFF19. |rSandana the Tempest |cFFFFFFFF20. |rGorjo the Crab Shackler |cFFFFFFFF21. |rSteamgill\n\n|cFFFFFFFF22. |rTempestrian |cFFFFFFFF23. |rMassive Magmashell |cFFFFFFFF24. |rGrumbletrunk |cFFFFFFFF25. |rOshigol |cFFFFFFFF26. |rBroodweaver Araznae |cFFFFFFFF27. |rAzra's Prized Peony |cFFFFFFFF28. |rMalsegan\n\nExample: Phleep spawned at 8am. Rokmur would spawn at 1pm. Phleep's next spawn would be at 10pm.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "当某个区域有持续整周的梦境涌动事件激活时，该区域特定的“怪物时间规则”将不再适用，该区域的任意稀有怪都可能在任意时间刷新。\n\n每30分钟会刷新1只稀有怪，基于固定的14小时轮换，如果你身处对应区域，它们会在地图上以骷髅标记。\n\n轮换：|cFFFFFFFF1. |r弗利普 |cFFFFFFFF2. |r玛格玛顿 |cFFFFFFFF3. |r格拉菲 |cFFFFFFFF4. |r朗萨克 |cFFFFFFFF5. |r踏河者塔莫波 |cFFFFFFFF6. |r阿梅西扎 |cFFFFFFFF7. |r重生的艾尔多伦\n\n|cFFFFFFFF8. |r佩努布鲁斯 |cFFFFFFFF9. |r投掷者斯卡格 |cFFFFFFFF10. |r米克林 |cFFFFFFFF11. |r洛克穆尔 |cFFFFFFFF12. |r斯莫格斯沃格 |cFFFFFFFF13. |r蕾玛拉女族长 |cFFFFFFFF14. |r奥南克·涤岸者\n\n|cFFFFFFFF15. |r研究员潜翼 |cFFFFFFFF16. |r寻宝狂特拉姆布拉德 |cFFFFFFFF17. |r哈金·灰石 |cFFFFFFFF18. |r富尔格布 |cFFFFFFFF19. |r风暴桑达娜 |cFFFFFFFF20. |r缚蟹者戈乔 |cFFFFFFFF21. |r蒸汽鳃\n\n|cFFFFFFFF22. |r坦佩斯特里安 |cFFFFFFFF23. |r巨型熔岩壳 |cFFFFFFFF24. |r咕哝树干 |cFFFFFFFF25. |r奥希戈尔 |cFFFFFFFF26. |r育巢编织者阿拉兹奈 |cFFFFFFFF27. |r阿兹拉的珍爱牡丹 |cFFFFFFFF28. |r马尔塞甘\n\n示例：弗利普在上午8点刷新。洛克穆尔将在下午1点刷新。弗利普的下次刷新将在晚上10点。",
		-- TODO: tw = "",
	},
});
local EVERY_MINUTES_RARE_WILL_SPAWN_BASED_ON_A_DESCRIPTION = createLocalizationString({
	readable = "Every 30 minutes 1 rare will spawn, based on a fixed 14h rotation, and they will be mar...",
	constant = "EVERY_MINUTES_RARE_WILL_SPAWN_BASED_ON_A_DESCRIPTION",
	export = true,
	text = {
		en = "Every 30 minutes 1 rare will spawn, based on a fixed 14h rotation, and they will be marked with a skull on the map if you are in the respective zone.\n\nRotation: |cFFFFFFFF1. |rPhleep |cFFFFFFFF2. |rMagmaton |cFFFFFFFF3. |rGruffy |cFFFFFFFF4. |rRonsak |cFFFFFFFF5. |rRiverwalker Tamopo |cFFFFFFFF6. |rAmethyzar |cFFFFFFFF7. |rEldoren the Reborn\n\n|cFFFFFFFF8. |rPenumbrus |cFFFFFFFF9. |rSkag the Thrower |cFFFFFFFF10. |rMikrin |cFFFFFFFF11. |rRokmur |cFFFFFFFF12. |rSmogswog |cFFFFFFFF13. |rMatriarch Remalla |cFFFFFFFF14. |rO'nank Shorescour\n\n|cFFFFFFFF15. |rResearcher Sneakwing |cFFFFFFFF16. |rTreasure-Mad Trambladd |cFFFFFFFF17. |rHarkyn Grymstone |cFFFFFFFF18. |rFulgurb |cFFFFFFFF19. |rSandana the Tempest |cFFFFFFFF20. |rGorjo the Crab Shackler |cFFFFFFFF21. |rSteamgill\n\n|cFFFFFFFF22. |rTempestrian |cFFFFFFFF23. |rMassive Magmashell |cFFFFFFFF24. |rGrumbletrunk |cFFFFFFFF25. |rOshigol |cFFFFFFFF26. |rBroodweaver Araznae |cFFFFFFFF27. |rAzra's Prized Peony |cFFFFFFFF28. |rMalsegan\n\nExample: Phleep spawned at 8am. Rokmur would spawn at 1pm. Phleep's next spawn would be at 10pm.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "每30分钟会刷新1只稀有怪，基于固定的14小时轮换，如果你身处对应区域，它们会在地图上以骷髅标记。\n\n轮换：|cFFFFFFFF1. |r弗利普 |cFFFFFFFF2. |r玛格玛顿 |cFFFFFFFF3. |r格拉菲 |cFFFFFFFF4. |r朗萨克 |cFFFFFFFF5. |r踏河者塔莫波 |cFFFFFFFF6. |r阿梅西扎 |cFFFFFFFF7. |r重生的艾尔多伦\n\n|cFFFFFFFF8. |r佩努布鲁斯 |cFFFFFFFF9. |r投掷者斯卡格 |cFFFFFFFF10. |r米克林 |cFFFFFFFF11. |r洛克穆尔 |cFFFFFFFF12. |r斯莫格斯沃格 |cFFFFFFFF13. |r蕾玛拉女族长 |cFFFFFFFF14. |r奥南克·涤岸者\n\n|cFFFFFFFF15. |r研究员潜翼 |cFFFFFFFF16. |r寻宝狂特拉姆布拉德 |cFFFFFFFF17. |r哈金·灰石 |cFFFFFFFF18. |r富尔格布 |cFFFFFFFF19. |r风暴桑达娜 |cFFFFFFFF20. |r缚蟹者戈乔 |cFFFFFFFF21. |r蒸汽鳃\n\n|cFFFFFFFF22. |r坦佩斯特里安 |cFFFFFFFF23. |r巨型熔岩壳 |cFFFFFFFF24. |r咕哝树干 |cFFFFFFFF25. |r奥希戈尔 |cFFFFFFFF26. |r育巢编织者阿拉兹奈 |cFFFFFFFF27. |r阿兹拉的珍爱牡丹 |cFFFFFFFF28. |r马尔塞甘\n\n示例：弗利普在上午8点刷新。洛克穆尔将在下午1点刷新。弗利普的下次刷新将在晚上10点。",
		-- TODO: tw = "",
	},
});
local SPAWNS_UNDERGROUND_DESCRIPTION = createLocalizationString({
	readable = "Spawns underground.",
	constant = "SPAWNS_UNDERGROUND_DESCRIPTION",
	export = true,
	text = {
		en = "Spawns underground.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在地下刷新。",
		-- TODO: tw = "",
	},
});

local DF_RARE_ROTATION = createHeader({
	readable = "DF Rare Rotation",
	icon = 237274,
	text = {
		en = "DF Rare Rotation",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		fr = "Rotation Rare de DF",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		ru = "Редкие DF по расписанию",
		cn = "巨龙时代稀有轮换",
		tw = "《巨龍崛起》稀有怪物輪替",
	},
});

maproot(DRAGON_ISLES, {
	n(RARES, {
		timeline = { ADDED_10_0_2_LAUNCH },
		groups = {
			n(DF_RARE_ROTATION, {
					-- #if AFTER 10.1.7
					description = WHEN_A_ZONE_HAS_THE_WEEK_LONG_DREAMSURGE_DESCRIPTION,
					-- #else
					description = EVERY_MINUTES_RARE_WILL_SPAWN_BASED_ON_A_DESCRIPTION,
					-- #endif
				groups = sharedData({
					isDaily = true,
				}, {
					-- Ohn ahran Plains
					n(193170, {	-- Fulgurb
						coord = { 74.4, 47.6, OHNAHRAN_PLAINS },
						questID = 73994,
						groups = {
							bo(69856, true),
							i(200433),	-- Footwraps of Subjugation
						},
					}),
					n(193212, {	-- Malsegan
						coord = { 72.2, 44.8, OHNAHRAN_PLAINS },
						questID = 74011,
						groups = {
							bo(69871, true),
							i(200197),	-- Armoredon Herding Crook
						},
					}),
					n(193173, {	-- Mikrin of the Raging Winds
						coord = { 62.8, 79.8, OHNAHRAN_PLAINS },
						questID = 74015,
						groups = {
							bo(69857, true),
							i(200542),	-- Breezy Companion
						},
					}),
					n(193235, {	-- Oshigol
						coord = { 60.8, 26.8, OHNAHRAN_PLAINS },
						questID = 74018,
						groups = {
							bo(69877, true),
						},
					}),
					n(196010, {	-- Researcher Sneakwing <The Sundered Flame>
						coord = { 37.3, 53.9, OHNAHRAN_PLAINS },
						questID = 74023,
						groups = {
							bo(70698, true),
						},
					}),
					n(193227, {	-- Ronsak the Decimator
						coord = { 43.3, 55.2, OHNAHRAN_PLAINS },
						questID = 74026,
						groups = {
							bo(69878, true),
						},
					}),
					n(193123, {	-- Steamgill
						coord = { 53.6, 72.8, OHNAHRAN_PLAINS },
						questID = 74034,
						groups = {
							bo(69667, true),
							i(200216),	-- Water Heating Cord
						},
					}),
					-- Thaldraszus
					n(193220, {	-- Broodweaver Araznae <Mother of Spiders>
						coord = { 59.6, 70.1, THALDRASZUS },
						questID = 73987,
						groups = {
							bo(69868, true),
							i(200147),	-- Web-Woven Robe
						},
					}),
					n(193234, {	-- Eldoren the Reborn <Jewel of the Skies>
						coord = { 49.0, 51.0, THALDRASZUS },
						questID = 73990,
						groups = {
							bo(69875, true),
							i(200284),	-- Phoenix Feather Pendant
						},
					}),
					n(193246, {	-- Matriarch Remalla <Temple Menace>
						coord = { 52.6, 59.2, THALDRASZUS },
						questID = 74013,
						groups = {
							bo(69883, true),
							i(200257),	-- Decay-Infused Branch
						},
					}),
					n(193210, {	-- Phleep <Time-Lost, Mind-Lost>
						coord = { 57.2, 84.2, THALDRASZUS },
						questID = 74021,
						groups = {
							bo(69866, true),
						},
					}),
					n(193240, {	-- Riverwalker Tamopo <Terror of the Shallows>
						coord = { 39.8, 70.0, THALDRASZUS },
						questID = 74024,
						groups = {
							bo(69880, true),
						},
					}),
					n(193666, {	-- Rokmur
						coord = { 50.0, 51.8, THALDRASZUS },
						questID = 74025,
						groups = {
							bo(69966, true),
						},
					}),
					n(193176, {	-- Sandana the Tempest <Timesand Thief>
						coord = { 37.4, 77.9, THALDRASZUS },
						questID = 74029,
						groups = {
							bo(69859, true),
						},
					}),
					n(193258, {	-- Tempestrian <Stormbringer>
						coord = { 48.8, 79.4, THALDRASZUS },
						questID = 74035,
						groups = {
							bo(69886, true),
							i(200139),	-- Tempest Arc
						},
					}),
					n(193146, {	-- Treasure-Mad Trambladd
						coord = { 35.0, 70.0, THALDRASZUS },
						questID = 74036,
						groups = {
							bo(70947, true),
							i(196994),	-- Cliffside Wylderdrake: Short Horns (MM!)
							i(200300),	-- Sack of Looted Treasures
							i(200291),	-- Waterlogged Racing Grips
						},
					}),
					-- The Azure Spawn
					n(193251, {	-- Gruffy
						coord = { 32.7, 29.2, THE_AZURE_SPAN },
						questID = 69885,
						groups = {
							bo(74001, true),
							i(200755),	-- Gruffy's Dented Horn
						},
					}),
					n(193269, {	-- Grumbletrunk
						coord = { 19.3, 43.1, THE_AZURE_SPAN },
						questID = 74002,
						groups = {
							bo(69892, true),
							i(200206),	-- Behemoth Slayer Greatbow
						},
					}),
					n(193149, {	-- Skag the Thrower
						coord = { 26.7, 49.0, THE_AZURE_SPAN },
						questID = 74030,
						groups = {
							bo(72154, true),
							i(200279),	-- Competitive Throwing Gauntlets
						},
					}),
					-- The Waking Shores
					n(193132, {	-- Amethyzar the Glittering
						coord = { 63.4, 54.8, THE_WAKING_SHORES },
						questID = 73981,
						groups = {
							bo(69838, true),
							i(200156),	-- Amethyzarite Geode
						},
					}),
					n(193135, {	-- Azra's Prized Peony
						coord = { 54.9, 71.1, THE_WAKING_SHORES },
						questID = 73984,
						groups = {
							bo(69839, true),
							i(200229),	-- Slightly Digested Leggings
						},
					}),
					n(193226, {	-- Gorjo the Crab Shackler
						crs = { 193228 },	-- Snappy
						coord = { 78.6, 50.0, THE_WAKING_SHORES },
						questID = 73997,
						groups = {
							bo(69874, true),
							i(200281),	-- Gorjo's Riding Crop
						},
					}),
					n(186200, {	-- Harkyn Grymstone
						crs = {
							186201,	-- Groth
							186203,	-- Snee
							186202,	-- Voll
						},
						coord = { 42.1, 39.5, THE_WAKING_SHORES },
						questID = 74003,
						groups = {
							i(200171),	-- Grymheart Blade
							i(197131),	-- Highland Drake: Hairy Cheek (MM!)
							i(200175),	-- Repurposed Anvil
							i(200243),	-- Titanic Scholar's Finery
						},
					}),
					n(186827, {	-- Magmaton
						coord = { 40.0, 64.5, THE_WAKING_SHORES },
						questID = 74010,
						groups = {
							bo(70979, true),
						},
					}),
					n(193152, {	-- Massive Magmashell
						coord = { 21.7, 76.2, THE_WAKING_SHORES },
						questID = 74012,
						groups = {
							bo(69848, true),
							i(200192),	-- Handheld Geyser
						},
					}),
					n(193118, {	-- O'nank Shorescour
						coord = { 82.2, 49.4, THE_WAKING_SHORES },
						questID = 74017,
						groups = {
							bo(70983, true),
						},
					}),
					n(189289, {	-- Penumbrus
						description = SPAWNS_UNDERGROUND_DESCRIPTION,
						coord = { 24.4, 54.5, THE_WAKING_SHORES },
						questID = 74019,
						groups = {
							bo(70212, true),
							i(200144),	-- Band of the Unscalable
						},
					}),
					n(193120, {	-- Smogswog the Firebreather
						coord = { 69.0, 64.8, THE_WAKING_SHORES },
						questID = 74031,
						groups = {
							bo(69668, true),
							i(200209),	-- Firebreather's Cowl
						},
					}),
				}),
			}),
		},
	}),
});
