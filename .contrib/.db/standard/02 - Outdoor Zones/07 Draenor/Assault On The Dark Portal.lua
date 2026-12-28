---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

local ASSAULT_ON_THE_DARK_PORTAL = createHeader({
	readable = "Assault on the Dark Portal",
	icon = 255348,
	text = {
		en = "Assault on the Dark Portal",
		de = "Angriff auf das Dunkle Portal",
		es = "Asalto en el Portal Oscuro",
		-- TODO: mx = "",
		fr = "Prise D'assaut de la Porte des Ténèbres",
		it = "Assalto al Portale Oscuro",
		ko = "어둠의 문 공격 작",
		pt = "Ataque ao Portal Negro",
		ru = "Атака на Темный портал",
		cn = "进攻黑暗之门",
		tw = "襲擊黑暗之門",
	},
	description = {
		en = "The Assault on the Dark Portal is the instanced version of Tanaan Valley, which is the subzone of Tanaan Jungle and a location of Warlords of Draenor introductory experience. Once the intro is completed, players have no means of returning to the area, similar to Plaguelands: The Scarlet Enclave for death knights.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "进攻黑暗之门是塔纳安谷的副本版本，塔纳安谷是塔纳安丛林的子区域，也是《德拉诺之王》开场体验的场景之一。开场完成后，玩家将无法再返回该区域，这与死亡骑士的瘟疫之地：血色领地类似。",
		tw = "「襲擊黑暗之門」是塔南山谷的副本版本；塔南山谷是塔南森林的子區域，也是《德拉諾之霸》開場內容的地點。完成開場任務後，玩家便無法再回到該區，情況類似死亡騎士專屬的瘟疫之地：血色領區。",
	},
});

maproot(DRAENOR, {
	n(ASSAULT_ON_THE_DARK_PORTAL, {
		maps = {
			577,	-- Tanaan Jungle (instanced)
			578,	-- Umbral Halls
		},
		lvl = 90,
		groups = {
			n(ACHIEVEMENTS, {
				ach(8921, {	-- Welcome to Draenor (A)
					races = ALLIANCE_ONLY,
					sourceQuest = 35884,
				}),
				ach(8922, {	-- Welcome to Draenor (H)
					races = HORDE_ONLY,
					sourceQuest = 35884,
				}),
			}),
			n(QUESTS, {
				q(34478, {	-- A Potential Ally (A)
					sourceQuest = 34425,	-- The Kargathar Proving Grounds
					qg = 78560,	-- Archmage Khadgar
					coord = { 73.0, 38.1, 577 },
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/1 Exarch Maladaar freed
							provider = { "i", 110799 },	-- Frostflurry Focus
						}),
						i(112442),	-- Slavebreaker Chainmail
						i(112443),	-- Slavebreaker Chestguard
						i(112440),	-- Slavebreaker Robes
						i(112441),	-- Slavebreaker Tunic
					},
				}),
				q(34427, {	-- A Potential Ally (H)
					sourceQuest = 34425,	-- The Kargathar Proving Grounds
					qg = 78560,	-- Archmage Khadgar
					coord = { 73.0, 38.1, 577 },
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/1 Farseer Drek'Thar freed
							provider = { "i", 110799 },	-- Frostflurry Focus
						}),
						i(112442),	-- Slavebreaker Chainmail
						i(112443),	-- Slavebreaker Chestguard
						i(112440),	-- Slavebreaker Robes
						i(112441),	-- Slavebreaker Tunic
					},
				}),
				q(34445, {	-- A Taste of Iron
					sourceQuest = 35747,	-- Taking a Trip to the Top of the Tank
					qg = 80521,	-- Thaelin Darkanvil
					coord = { 40.1, 48.4, 577 },
					groups = {
						objective(1, {	-- 0/1 Enter the Worldbreaker Side Turret
							provider = { "o", 232538 },	-- Main Cannon Trigger
							coord = { 40.2, 48.7, 577 },
						}),
					},
				}),
				q(34423, {	-- Altar Altercation
					sourceQuests = {
						34422,	-- Blaze of Glory
						34421,	-- Bled Dry
						35240,	-- Bled Dry
						35242,	-- Vengeance for the Fallen (A)
						35241,	-- Vengeance for the Fallen	(H)
					},
					qg = 78559,	-- Archmage Khadgar
					coord = { 71.5, 62.3, 577 },
				}),
				q(35933, {	-- Azeroth's Last Stand
					sourceQuests = {
						36881,	-- The Dark Portal (A)
						34398,	-- The Dark Portal (H)
					},
					qg = 78558,	-- Archmage Khadgar
					coord = { 54.7, 48.2, 577 },
					groups = {
						objective(1, {	-- 0/1 Iron Horde Missive
							provider = { "i", 113579 },	-- Iron Horde Missive
							crs = {
								78883,	-- Iron Grunt
								81711,	-- Shadowmoon Ritualist
								83538,	-- Warsong Commander
							},
						}),
					},
				}),
				q(34422, {	-- Blaze of Glory
					sourceQuest = 34420,	-- The Cost of War
					qg = 78559,	-- Archmage Khadgar
					coord = { 60.2, 56.3, 577 },
					groups = {
						objective(1, {	-- 0/8 Bleeding Hollow huts burned
							provider = { "i", 113191 },	-- Lucifrium Bead
						}),
						i(112432),	-- Hollowheart Chain Leggings
						i(112431),	-- Hollowheart Legguards
						i(112434),	-- Hollowheart Pantaloons
						i(112433),	-- Hollowheart Trousers
					},
				}),
				q(35240, {	-- Bled Dry (A)
					sourceQuest = 34420,	-- The Cost of War
					qg = 81762,	-- Taag
					coord = { 62.2, 52.9, 577 },
					races = ALLIANCE_ONLY,
				}),
				q(34421, {	-- Bled Dry (H)
					sourceQuest = 34420,	-- The Cost of War
					qg = 78573,	-- Korag
					coord = { 62.2, 52.9, 577 },
					races = HORDE_ONLY,
				}),
				q(34442, {	-- Ga'nar of the Frostwolf
					sourceQuest = 34439,	-- The Battle of the Forge
					qg = 78996,	-- Farseer Drek'Thar
					coord = { 43.0, 26.4, 577 },
				}),
				q(34436, {	-- Keli'dan the Breaker (A)
					sourceQuests = {
						34431,	-- Masters of Shadow
						34432,	-- The Shadowmoon Clan
						34740,	-- Yrel
					},
					qg = 79537,	-- Exarch Maladaar
					coord = { 50.0, 48.1, 578 },
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/1 Keli'dan the Breaker slain
							provider = { "n", 79702 },	-- Keli'dan the Breaker
							coord = { 57.2, 20.6, 577 },
						}),
					},
				}),
				q(34741, {	-- Keli'dan the Breaker (H)
					sourceQuests = {
						34737,	-- Masters of Shadow
						34739,	-- The Shadowmoon Clan
						34740,	-- Yrel
					},
					qg = 79675,	-- Lady Liadrin
					coord = { 50.0, 48.1, 578 },
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/1 Keli'dan the Breaker slain
							provider = { "n", 79702 },	-- Keli'dan the Breaker
							coord = { 57.2, 20.6, 577 },
						}),
					},
				}),
				q(34429, {	-- Kill Your Hundred
					sourceQuest = 34427,	-- A Potential Ally
					qg = 78560,	-- Archmage Khadgar
					coord = { 73.0, 38.0, 577 },
				}),
				q(34431, {	-- Masters of Shadow (A)
					sourceQuest = 34429,	-- Kill Your Hundred
					qg = 79661,	-- Luuka
					coord = { 82.8, 44.2, 578 },
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/1 Ungra slain
							provider = { "n", 79583 },	-- Ungra
							coord = { 58.6, 25.2, 577 },
						}),
						objective(2, {	-- 0/1 Taskmaster Gurran slain
							provider = { "n", 79585 },	-- Taskmaster Gurran
							coord = { 60.0, 16.0, 577 },
						}),
						objective(3, {	-- 0/1 Ankova the Fallen slain
							provider = { "n", 79593 },	-- Ankova the Fallen
							coord = { 58.8, 14.0, 577 },
						}),
					},
				}),
				q(34737, {	-- Masters of Shadow (H)
					sourceQuest = 34429,	-- Kill Your Hundred
					qg = 79661,	-- Luuka
					coord = { 82.8, 44.2, 578 },
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/1 Ungra slain
							provider = { "n", 79583 },	-- Ungra
							coord = { 58.6, 25.2, 577 },
						}),
						objective(2, {	-- 0/1 Taskmaster Gurran slain
							provider = { "n", 79585 },	-- Taskmaster Gurran
							coord = { 60.0, 16.0, 577 },
						}),
						objective(3, {	-- 0/1 Ankova the Fallen slain
							provider = { "n", 79593 },	-- Ankova the Fallen
							coord = { 58.8, 14.0, 577 },
						}),
					},
				}),
				q(34392, {	-- Onslaught's End
					sourceQuest = 35933,	-- Azeroth's Last Stand
					qg = 78558,	-- Archmage Khadgar
					coord = { 54.7, 48.2, 577 },
				}),
				q(34925, {	-- Polishing the Iron Throne
					sourceQuest = 34442,	-- Ga'nar of the Frostwolf
					qg = 79917,	-- Ga'nar
					coord = { 41.8, 41.6, 577 },
					groups = {
						objective(1, {	-- 0/1 Ga'nar's Shackle Key
							provider = { "i", 112243 },	-- Ga'nar's Shackle Key
							coord = { 45.6, 39.2, 577 },
							cr = 80574,	-- Overseer Gotrigg
						}),
					},
				}),
				q(35019, {	-- Prepare for Battle (A)
					sourceQuest = 34436,	-- Keli'dan the Breaker
					qg = 78554,	-- Vindicator Maraad
					coord = { 48.6, 14.2, 577 },
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/30 Blackrock Weapon
							providers = {
								{ "i", 112337 },	-- Blackrock Weapon
								{ "o", 231160 },	-- Iron Horde Weapon Rack
								{ "o", 231163 },	-- Iron Horde Weapon Rack
								{ "o", 231164 },	-- Iron Horde Weapon Rack
								{ "o", 231166 },	-- Iron Horde Weapon
								{ "o", 231167 },	-- Iron Horde Weapon
								{ "o", 231168 },	-- Iron Horde Weapon
								{ "o", 231815 },	-- Iron Horde Weapon Rack
								{ "o", 231816 },	-- Iron Horde Weapon Rack
								{ "o", 231817 },	-- Iron Horde Weapon Rack
								{ "o", 231818 },	-- Iron Horde Weapon
								{ "o", 231819 },	-- Iron Horde Weapon
								{ "o", 231820 },	-- Iron Horde Weapon
							},
						}),
						--
						i(112670),	-- Quarrier's Mantle
						i(112671),	-- Quarrier's Pauldrons
						i(112669),	-- Quarrier's Shoulderplates
						i(112668),	-- Quarrier's Spaulders
					},
				}),
				q(35005, {	-- Prepare for Battle (H)
					sourceQuest = 34741,	-- Keli'dan the Breaker
					qg = 78553,	-- Thrall
					coord = { 50.0, 13.3, 577 },
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/30 Blackrock Weapon
							providers = {
								{ "i", 112337 },	-- Blackrock Weapon
								{ "o", 231160 },	-- Iron Horde Weapon Rack
								{ "o", 231163 },	-- Iron Horde Weapon Rack
								{ "o", 231164 },	-- Iron Horde Weapon Rack
								{ "o", 231166 },	-- Iron Horde Weapon
								{ "o", 231167 },	-- Iron Horde Weapon
								{ "o", 231168 },	-- Iron Horde Weapon
								{ "o", 231815 },	-- Iron Horde Weapon Rack
								{ "o", 231816 },	-- Iron Horde Weapon Rack
								{ "o", 231817 },	-- Iron Horde Weapon Rack
								{ "o", 231818 },	-- Iron Horde Weapon
								{ "o", 231819 },	-- Iron Horde Weapon
								{ "o", 231820 },	-- Iron Horde Weapon
							},
						}),
						--
						i(112670),	-- Quarrier's Mantle
						i(112671),	-- Quarrier's Pauldrons
						i(112669),	-- Quarrier's Shoulderplates
						i(112668),	-- Quarrier's Spaulders
					},
				}),
				q(35747, {	-- Taking a Trip to the Top of the Tank
					sourceQuests = {
						34987,	-- The Gunpowder Plot (is this really needed?)
						34437,	-- The Prodigal Frostwolf
						34958,	-- The Shadow of the Worldbreaker
					},
					qg = 78563,	-- Archmage Khadgar
					coord = { 43.1, 28.7, 577 },
					groups = {
						objective(2, {	-- 0/1 Gogluk slain
							provider = { "n", 86039 },	-- Gogluk
							coord = { 37.2, 47.8, 577 },
						}),
					},
				}),
				q(34439, {	-- The Battle of the Forge
					sourceQuests = {
						35005,	-- Prepare for Battle
						35019,	-- Prepare for Battle
					},
					qg = 78430,	-- Cordana Felsong
					coord = { 49.5, 14.2, 577 },
					groups = {
						objective(1, {	-- 0/15 Blackrock Grunt slain
							provider = { "n", 80786 },	-- Blackrock Grunt
							coord = { 47.4, 14.0, 577 },
						}),
					},
				}),
				q(34420, {	-- The Cost of War
					sourceQuest = 34393,	-- The Portal's Power
					qg = 78558,	-- Archmage Khadgar
					coord = { 54.7, 48.2, 577 },
				}),
				q(34987, {	-- The Gunpowder Plot
					sourceQuest = 34439,	-- The Battle of the Forge
					qg = 78569,	-- Hansel Heavyhands
					coord = { 44.0, 29.5, 577 },
					groups = {
						objective(1, {	-- 0/1 Blackrock Powder Keg
							providers = {
								{ "i", 112323 },	-- Blackrock Powder Keg
								{ "o", 231119 },	-- Blackrock Powder Keg
							},
							coord = { 46.9, 32.0, 577 },
						}),
					},
				}),
				q(35884, {	-- The Home Stretch (A)
					sourceQuest = 34445,	-- A Taste of Iron
					qg = 80521,	-- Thaelin Darkanvil
					coord = { 40.1, 48.4, 577 },
					races = ALLIANCE_ONLY,
				}),
				q(34446, {	-- The Home Stretch (H)
					sourceQuest = 34445,	-- A Taste of Iron
					qg = 80521,	-- Thaelin Darkanvil
					coord = { 40.1, 48.4, 577 },
					races = HORDE_ONLY,
				}),
				q(34425, {	-- The Kargathar Proving Grounds
					sourceQuest = 34423,	-- Altar Altercation
					qg = 78560,	-- Archmage Khadgar
					coord = { 71.9, 40.4, 577 },
				}),
				q(34393, {	-- The Portal's Power
					sourceQuest = 34392,	-- Onslaught's End
					qg = 78558,	-- Archmage Khadgar
					coord = { 54.6, 48.2, 577 },
					groups = {
						i(112387),	-- Iron Horde Bolt-Thrower
						i(112395),	-- Iron Horde Bramblestaff
						i(120304),	-- Iron Horde Carving Knife
						i(112391),	-- Iron Horde Hatchet
						i(112392),	-- Iron Horde Ritual Staff
						i(112388),	-- Iron Horde Tomahawk
						i(112393),	-- Iron Horde Waraxe
						i(112389),	-- Iron Horde Warcudgel
					},
				}),
				q(34437, {	-- The Prodigal Frostwolf
					sourceQuest = 34925,	-- Polishing the Iron Throne
					qg = 79917,	-- Ga'nar
					coord = { 41.8, 42.0, 577 },
				}),
				q(34958, {	-- The Shadow of the Worldbreaker
					sourceQuest = 34439,	-- The Battle of the Forge
					qg = 78568,	-- Thaelin Darkanvil
					coord = { 44.0, 29.6, 577 },
					groups = {
						objective(1, {	-- 0/1 Worldbreaker Schematics
							provider = { "i", 117978 },	-- Worldbreaker Schematics
							crs = {
								80468,	-- Blackrock Machinist
								81063,	-- Blackrock Laborer
							},
						}),
					},
				}),
				q(34432, {	-- The Shadowmoon Clan (A)
					sourceQuest = 34429,	-- Kill Your Hundred
					qg = 78554,	-- Vindicator Maraad
					coord = { 80.7, 45.3, 578 },
					races = ALLIANCE_ONLY,
					groups = {
						i(112664),	-- Voidgazer Cap
						i(112665),	-- Voidgazer Chain Hood
						i(112666),	-- Voidgazer Headcover
						i(112663),	-- Voidgazer Headguard
					},
				}),
				q(34739, {	-- The Shadowmoon Clan (H)
					sourceQuest = 34429,	-- Kill Your Hundred
					qg = 78553,	-- Thrall
					coord = { 81.5, 44.7, 578 },
					races = HORDE_ONLY,
					groups = {
						i(112664),	-- Voidgazer Cap
						i(112665),	-- Voidgazer Chain Hood
						i(112666),	-- Voidgazer Headcover
						i(112663),	-- Voidgazer Headguard
					},
				}),
				q(35242, {	-- Vengeance for the Fallen (A)
					sourceQuest = 34420,	-- The Cost of War
					qg = 81763,	-- Rephuura
					coord = { 62.2, 52.9, 577 },
					races = ALLIANCE_ONLY,
				}),
				q(35241, {	-- Vengeance for the Fallen (H)
					sourceQuest = 34420,	-- The Cost of War
					qg = 81761,	-- Ashka
					coord = { 62.2, 52.9, 577 },
					races = HORDE_ONLY,
				}),
				q(34434, {	-- Yrel (A)
					sourceQuest = 34429,	-- Kill Your Hundred
					qg = 78994,	-- Yrel
					coord = { 45.1, 15.9, 578 },
					races = ALLIANCE_ONLY,
				}),
				q(34740, {	-- Yrel (H)
					sourceQuest = 34429,	-- Kill Your Hundred
					qg = 78994,	-- Yrel
					coord = { 45.1, 15.9, 578 },
					races = HORDE_ONLY,
				}),
			}),
			n(ZONE_DROPS, sharedData({timeline = { ADDED_6_0_2, REMOVED_7_0_3 } },{
				i(112436, {	-- Mismatched Cloth Gloves
					cr = 78651,	-- Shattered Hand Bonechopper
				}),
				i(112438, {	-- Mismatched Leather Gloves
					cr = 78651,	-- Shattered Hand Bonechopper
				}),
				i(112435, {	-- Mismatched Mail Gloves
					cr = 78651,	-- Shattered Hand Bonechopper
				}),
				i(112437, {	-- Mismatched Plate Gauntlets
					crs = {
						78651,	-- Shattered Hand Bonechopper
						78650,	-- Shattered Hand Torturer
					},
				}),
				i(112471, {	-- Jungle-Chopper Bracers
					crs = {
						78507,	-- Bleeding Hollow Savage
						78510,	-- Bleeding Hollow Hatchet
					},
				}),
				i(112468, {	-- Jungle-Chopper Manacles
					crs = {
						78507,	-- Bleeding Hollow Savage
						78510,	-- Bleeding Hollow Hatchet
					},
				}),
				i(112470, {	-- Jungle-Chopper Wristcovers
					crs = {
						78507,	-- Bleeding Hollow Savage
						78509,	-- Bleeding Hollow Berserker
					},
				}),
				i(112469, {	-- Jungle-Chopper Wristplates
					crs = {
						78507,	-- Bleeding Hollow Savage
						78510,	-- Bleeding Hollow Hatchet
					},
				}),
				i(112660, {	-- Blackrock Slippers
					cr = 81357,	-- Blackrock Slaghauler
				}),
				i(112662, {	-- Blackrock Moccasins
					cr = 81357,	-- Blackrock Slaghauler
				}),
				i(112661, {	-- Blackrock Chain Boots
					cr = 81357,	-- Blackrock Slaghauler
				}),
				i(112659, {	-- Blackrock Infantry Warboots
					crs = {
						81357,	-- Blackrock Slaghauler
						81367,	-- Blackrock Forgeworker
					},
				}),
				-- added based on Quest trigger linkage
				i(112472),	-- Shadowmoon Cultist Ring
				i(112473),	-- Shadowmoon Summoning Ring
				i(112474),	-- Shadowmoon Subjugator Ring
			})),
		},
	}),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.WOD, {
	m(DRAENOR, {
		n(ASSAULT_ON_THE_DARK_PORTAL, {
			timeline = { ADDED_6_0_2 },
			groups = {
				n(QUESTS, {
					q(35297),	-- FLAG: Army Pushed - triggers during "Blaze of Glory" when you approach Khadgar around 67.6,60.5
					q(35983),	-- FLAG: Hansel Event Complete - triggers during "Onslaught's End" when door to Cho'gal is opened
					q(34440),	-- FLAG: Khadgar out of Portal - triggers just before turning in "Ga'nar of the Frostwolf" (questID 34442) or "Polishing the Iron Throne" (questID 34925)
					q(35253),	-- FLAG: Thaelin Event Complete - triggers during "Onslaught's End" when door to Teron'gor is opened
					q(36211, {	-- 6.0 Tanaan - Boots Bootstrap
						name = "6.0 Tanaan - Boots Bootstrap",
						timeline = { REMOVED_7_0_3 },
					}),
					q(36214, {	-- 6.0 Tanaan - Hands Bootstrap
						name = "6.0 Tanaan - Hands Bootstrap",
						timeline = { REMOVED_7_0_3 },
					}),
					q(36212, {	-- 6.0 Tanaan - Wrist Bootstrap
						name = "6.0 Tanaan - Wrist Bootstrap",
						timeline = { REMOVED_7_0_3 },
					}),
					q(36213, {	-- 6.0 Tanaan - Ring Bootstrap
						name = "6.0 Tanaan - Ring Bootstrap",
						timeline = { REMOVED_7_0_3 },
					}),
				}),
			},
		}),
	}),
}));
