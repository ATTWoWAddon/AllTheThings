---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local ZULFARRAK_CLEAR_ANY_BOSSES_TO_SPAWN_DELIRIOUS_ANCIENT_DESCRIPTION = createLocalizationString({
	readable = "Zul'Farrak - Clear any 3 bosses to spawn Delirious Ancient Maraudon - Kill Princess The...",
	constant = "ZULFARRAK_CLEAR_ANY_BOSSES_TO_SPAWN_DELIRIOUS_ANCIENT_DESCRIPTION",
	export = true,
	text = {
		en = "Zul'Farrak - Clear any 3 bosses to spawn Delirious Ancient\nMaraudon - Kill Princess Theradras to spawn Delirious Ancient\nBlackrock Depths - Kill all three boss encounters - High Interrogator Gerstahn, Houndmaster Grebmar & High Justice Grimstone - to spawn Delirious Ancient\n\nUse Agamaggan's Roar Agamaggan's Roar on any of the ghostly spawns to summon dungeon-respective Delirious Ancient.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "祖尔法拉克——击败任意 3 个首领，以刷新癫狂远古卫士\n玛拉顿——击杀瑟莱德丝公主，以刷新癫狂远古卫士\n黑石深渊——击败全部三场首领战——大审讯官格斯塔恩、驯犬者格雷布玛尔和大法官格里姆斯通——以刷新癫狂远古卫士\n\n对任意幽灵刷新点使用阿迦玛甘之吼阿迦玛甘之吼，以召唤对应副本的癫狂远古卫士。",
		-- TODO: tw = "",
	},
});
local RANDOM_NON_ACE_CARD_FROM_THE_NEW_DMF_DESCRIPTION = createLocalizationString({
	readable = "Random non-Ace card from the new DMF decks.",
	constant = "RANDOM_NON_ACE_CARD_FROM_THE_NEW_DMF_DESCRIPTION",
	export = true,
	text = {
		en = "Random non-Ace card from the new DMF decks.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "来自新暗月马戏团牌组的随机非王牌卡牌。",
		-- TODO: tw = "",
	},
});

maproot(KALIMDOR, FELWOOD, {
	lore = "Once a wooded paradise, Felwood bears a ten-thousand-year-old curse. The trees, land and creatures are twisted and evil, violent and wild. Cursed ancients and furbolg maul any who come close, and satyrs hold depraved court near tainted moonwells. The animals within are mad and brutal and have no fear of humanoids. The undead and demons that survived the Third War fled here as well, and hide in the deep tangles. Felwood is a chaos of battling creatures, and blood soaks the ground. The infamous Shadow Council, a group of orc warlocks loyal to the Burning Legion, hides somewhere within.\n\nAlliance heroes, particularly druids, make forays into the cursed wood in attempts to destroy some of the larger menaces, root out the Shadow Council, and perhaps, some day, restore the land to its former legacy.",
	icon = 236763,
	groups = {
		n(ACHIEVEMENTS, {
			ach(853),	-- Explore Felwood
		}),
		explorationHeader({
			exploration(1765),	-- Bloodvenom Falls
			exploration(1761),	-- Deadwood Village
			exploration(2479),	-- Emerald Sanctuary
			exploration(1762),	-- Felpaw Village
			exploration(1767),	-- Irontree Woods
			exploration(2480),	-- Jadefire Glen
			exploration(2618),	-- Jadefire Run
			exploration(1763),	-- Jaedenar
			exploration(2478),	-- Morlos'Aran
			exploration(2481),	-- Ruins of Constellas
			exploration(1766),	-- Shatter Scar Vale
			exploration(1998),	-- Talonbranch Glade
			exploration(1769),	-- Timbermaw Hold
		}),
		n(FLIGHT_PATHS, {
			fp(48, {	-- Bloodvenom Post, Felwood
				cr = 11900,	-- Brakkar <Wind Rider Master>
				coord = { 34.4, 53.8, FELWOOD },
				races = HORDE_ONLY,
			}),
			fp(65, {	-- Talonbranch Glade, Felwood
				cr = 12578,	-- Mishellena <Hippogryph Master>
				coords = {
					{ 62.6, 24.2, FELWOOD },
				},
				races = ALLIANCE_ONLY,
			}),
		}),
		prof(HERBALISM, {
			i(11514, {	-- Fel Creep
				description = [[~L.IN_ORDER_FOR_THIS_TO_DROP_WHILE_HERBING_DESCRIPTION]],
				provider = { "i", 11511 },	-- Cenarion Beacon
			}),
		}),
		prof(MINING, {
			i(11513, {	-- Tainted Vitriol
				description = [[~L.IN_ORDER_FOR_THIS_TO_DROP_WHILE_MINING_DESCRIPTION]],
				provider = { "i", 11511 },	-- Cenarion Beacon
			}),
		}),
		n(QUESTS, {
			q(5242, {	-- A Final Blow
				sourceQuest = 5165,	-- Dousing the Flames of Protection
				qg = 10922,	-- Greta Mosshoof
				coord = { 51.2, 82.2, FELWOOD },
				lvl = 48,
				groups = {
					objective(1, {	-- 0/1 Moora slain
						provider = { "n", 9861 },	-- Moora
						coord = { 38.8, 46.8, FELWOOD },
					}),
					objective(2, {	-- 0/1 Salia slain
						provider = { "n", 9860 },	-- Salia
						coord = { 39.6, 47.0, FELWOOD },
					}),
					objective(3, {	-- 0/1 Shadow Lord Fel'dan's Head
						provider = { "i", 13207 },	-- Shadow Lord Fel'dan's Head
						coord = { 38.8, 46.8, FELWOOD },
						cr = 9517,	-- Shadow Lord Fel'dan
					}),
					i(15707),	-- Brantwood Sash
					i(15708),	-- Blight Leather Gloves
					i(15709),	-- Gearforge Girdle
				},
			}),
			q(6162, {	-- A Husband's Last Battle
				qg = 9620,	-- Dreka'Sur
				coord = { 34.8, 52.6, FELWOOD },
				races = HORDE_ONLY,
				lvl = 46,
				groups = {
					objective(1, {	-- 0/1 Overlord Ror's Claw
						provider = { "i", 15879 },	-- Overlord Ror's Claw
						coord = { 48.6, 93.6, FELWOOD },
						cr = 9464,	-- Overlord Ror
					}),
				},
			}),
			q(5202, {	-- A Strange Red Key
				qs = 13140,	-- Blood Red Key (QS!)
				crs = {
					7118,	-- Jaedenar Darkweaver
					7114,	-- Jaedenar Enforcer
					9862,	-- Jaedenar Legionnaire
					7120,	-- Jaedenar Warlock
					14523,	-- Ulathek
					14522,	-- Ur'dan
				},
				lvl = 49,
			}),
			applyclassicphase(SOD_PHASE_THREE, n(createHeader({	-- Aeonas: Journey to Felwood
				readable = "SOD - Aeonas: Journey to Felwood",
				icon = 131039,
				text = {
					en = "Aeonas: Journey to Felwood",
				},
			}), {
				qg = 218160,	-- Aeonas the Vindicated <Former Paladin of the Silver Hand>
				questID = 81879,	-- Aeonas: Journey to Felwood HQT
				sourceQuest = 81764,	-- The Mysterious Merchant
				coord = { 37.6, 31.6, STORMWIND_CITY },
				classes = { PALADIN },
				races = ALLIANCE_ONLY,
				lvl = 44,
			})),
			applyclassicphase(SOD_PHASE_THREE, n(createHeader({	-- Aeonas: Trust in a Friend
				readable = "SOD - Aeonas: Trust in a Friend",
				icon = 131038,
				text = {
					en = "Aeonas: Trust in a Friend",
				},
			}), {
				qg = 221587,	-- Aeonas the Vindicated <Former Paladin of the Silver Hand>
				questID = 81883,	-- Aeonas: Trust in a Friend HQT
				sourceQuest = 81879,	-- Aeonas: Journey to Felwood HQT
				coord = { 45.0, 52.0, FELWOOD },
				classes = { PALADIN },
				races = ALLIANCE_ONLY,
				lvl = 44,
			})),
			applyclassicphase(PHASE_FOUR_SUNKEN_TEMPLE_CLASS_QUESTS, q(8419, {	-- An Imp's Request
				altQuests = { 8420 },	-- Hot and Itchy
				qgs = {
					3326,	-- Zevrost <Warlock Trainer>
					5172,	-- Briarthorn <Warlock Trainer>
					461,	-- Demisette Cloyce <Warlock Trainer>
					4563,	-- Kaal Soulreaper <Warlock Trainer>
				},
				coords = {
					{ 48.4, 45.6, ORGRIMMAR },
					{ 50.2, 6.0, IRONFORGE },
					{ 28.4, 78.2, STORMWIND_CITY },
					{ 86.0, 15.6, UNDERCITY },
				},
				cost = { { "i", 14256, 1 } },	-- Felcloth
				races = HORDE_ONLY,
				classes = { WARLOCK },
				lvl = 50,
			})),
			q(4261, {	-- Ancient Spirit
				sourceQuest = 4442,	-- Purified!
				qg = 9598,	-- Arei
				qi = 11445,	-- Flute of the Ancients
				coord = { 49.4, 14.4, FELWOOD },
				maps = { ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 49,
				groups = {
					objective(1, {	-- Help Arei get to Safety
						provider = { "n", 9598 },	-- Arei
					}),
					i(11873),	-- Ethereal Mist Cape
					i(11874),	-- Clouddrift Mantle
				},
			}),
			q(4005, {	-- Aquementas
				sourceQuest = 4084,	-- Silver Heart
				qg = 9116,	-- Eridan Bluewind <Emerald Circle>
				coord = { 51.2, 81.6, FELWOOD },
				maps = { TANARIS, UNGORO_CRATER },
				lvl = 47,
				groups = {
					objective(1, {	-- 0/1 Silver Totem of Aquementas
						provider = { "i", 11522 },	-- Silver Totem of Aquementas
					}),
					i(11617, {	-- Eridan's Supplies
						i(11169),	-- Book of Aquor
					}),
					i(11522, {	-- Silver Totem of Aquementas
						providers = { "i", 11169 },	-- Book of Aquor
						coord = { 70.0, 49.0, TANARIS },
						cr = 9453,	-- Aquementas
					}),
				},
			}),
			q(5159, {	-- Cleansed Water Returns to Felwood
				sourceQuest = 5158,	-- Seeking Spiritual Aid
				qg = 5901,	-- Islen Waterseer
				qi = 12906,	-- Purified Moonwell Water
				coord = { 65.8, 43.8, THE_BARRENS },
				lvl = 48,
			}),
			{	-- Cleansing Felwood
				allianceQuestData = q(4101, {	-- Cleansing Felwood (A)
					qg = 9528,	-- Arathandris Silversky
					coord = { 54.2, 86.7, FELWOOD },
				}),
				hordeQuestData = q(4102, {	-- Cleansing Felwood (H)
					qg = 9529,	-- Maybess Riverbreeze
					coord = { 46.8, 83.0, FELWOOD },
				}),
				lvl = 48,
				groups = {
					objective(1, {	-- 0/15 Blood Amber
						provider = { "i", 11503 },	-- Blood Amber
						crs = {
							7104,	-- Dessecus
							7100,	-- Warpwood Moss Flayer
							7101,	-- Warpwood Shredder
						},
					}),
					i(11511, {	-- Cenarion Beacon
						description = [[~L.YOU_MUST_KEEP_THIS_IN_YOUR_BAGS_FOR_CBE14_DESCRIPTION]],
					}),
				},
			},
			q(5157, {	-- Collection of the Corrupt Water
				sourceQuest = 5155,	-- Forces of Jaedenar
				qg = 10922,	-- Greta Mosshoof
				coord = { 51.2, 82.2, FELWOOD },
				lvl = 48,
				groups = {
					objective(1, {	-- 0/1 Corrupt Moonwell Water
						providers = {
							{ "i", 12907 },	-- Corrupt Moonwell Water
							{ "i", 12922 },	-- Empty Canteen
						},
						coord = { 35.2, 59.8, FELWOOD },
					}),
				},
			}),
			q(4119, {	-- Corrupted Night Dragon
				provider = { "o", 164885 },	-- Corrupted Night Dragon
				coord = { 40.7, 78.3, FELWOOD },
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/4 Cenarion Plant Salve
						cost = {{ "i", 11516, 4 }},	-- 4x Cenarion Plant Salve
					}),
					i(11952),	-- Night Dragon's Breath
				},
			}),
			q(4447, {	-- Corrupted Night Dragon
				provider = { "o", 173324 },	-- Corrupted Night Dragon
				coord = { 50.6, 30.4, FELWOOD },
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/4 Cenarion Plant Salve
						cost = {{ "i", 11516, 4 }},	-- 4x Cenarion Plant Salve
					}),
					i(11952),	-- Night Dragon's Breath
				},
			}),
			q(4448, {	-- Corrupted Night Dragon
				provider = { "o", 174608 },	-- Corrupted Night Dragon
				coord = { 42.5, 13.9, FELWOOD },
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/4 Cenarion Plant Salve
						cost = {{ "i", 11516, 4 }},	-- 4x Cenarion Plant Salve
					}),
					i(11952),	-- Night Dragon's Breath
				},
			}),
			q(4462, {	-- Corrupted Night Dragon
				provider = { "o", 174684 },	-- Corrupted Night Dragon
				coord = { 35.1, 59.0, FELWOOD },
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/4 Cenarion Plant Salve
						cost = {{ "i", 11516, 4 }},	-- 4x Cenarion Plant Salve
					}),
					i(11952),	-- Night Dragon's Breath
				},
			}),
			q(4506, {	-- Corrupted Sabers
				sourceQuest = 4504,	-- Well of Corruption
				qg = 9996,	-- Winna Hazzard
				coord = { 34.2, 52.4, FELWOOD },
				races = HORDE_ONLY,
				lvl = 49,
				groups = {
					objective(1, {	-- Return the corrupted cat to Winna Hazzard
						providers = {
							{ "n", 10042 },	-- Corrupted Saber
							{ "i", 12565 },	-- Winna's Kitten Carrier
						},
						coord = { 32.0, 66.0, FELWOOD },
						description = [[~L.WHEN_YOU_GET_BACK_TO_WINNA_THE_CAT_DESCRIPTION]],
					}),
				},
			}),
			q(2523, {	-- Corrupted Songflower
				provider = { "o", 171942 },	-- Corrupted Songflower
				coord = { 48.3, 75.6, FELWOOD },
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/2 Cenarion Plant Salve
						cost = {{ "i", 11516, 2 }},	-- 2x Cenarion Plant Salve
					}),
				},
			}),
			q(2878, {	-- Corrupted Songflower
				provider = { "o", 174594 },	-- Corrupted Songflower
				coord = { 63.3, 22.6, FELWOOD },
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/2 Cenarion Plant Salve
						cost = {{ "i", 11516, 2 }},	-- 2x Cenarion Plant Salve
					}),
				},
			}),
			q(3363, {	-- Corrupted Songflower
				provider = { "o", 174595 },	-- Corrupted Songflower
				coord = { 63.9, 6.1, FELWOOD },
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/2 Cenarion Plant Salve
						cost = {{ "i", 11516, 2 }},	-- 2x Cenarion Plant Salve
					}),
				},
			}),
			q(4113, {	-- Corrupted Songflower
				provider = { "o", 164886 },	-- Corrupted Songflower
				coord = { 52.9, 87.8, FELWOOD },
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/2 Cenarion Plant Salve
						cost = {{ "i", 11516, 2 }},	-- 2x Cenarion Plant Salve
					}),
				},
			}),
			q(4114, {	-- Corrupted Songflower
				provider = { "o", 174596 },	-- Corrupted Songflower
				coord = { 55.8, 10.5, FELWOOD },
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/2 Cenarion Plant Salve
						cost = {{ "i", 11516, 2 }},	-- 2x Cenarion Plant Salve
					}),
				},
			}),
			q(4116, {	-- Corrupted Songflower
				provider = { "o", 174597 },	-- Corrupted Songflower
				coord = { 50.6, 13.9, FELWOOD },
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/2 Cenarion Plant Salve
						cost = {{ "i", 11516, 2 }},	-- 2x Cenarion Plant Salve
					}),
				},
			}),
			q(4118, {	-- Corrupted Songflower
				provider = { "o", 174598 },	-- Corrupted Songflower
				coord = { 34.4, 52.2, FELWOOD },
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/2 Cenarion Plant Salve
						cost = {{ "i", 11516, 2 }},	-- 2x Cenarion Plant Salve
					}),
				},
			}),
			q(4401, {	-- Corrupted Songflower
				provider = { "o", 171939 },	-- Corrupted Songflower
				coord = { 46.0, 85.2, FELWOOD },
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/2 Cenarion Plant Salve
						cost = {{ "i", 11516, 2 }},	-- 2x Cenarion Plant Salve
					}),
				},
			}),
			q(4464, {	-- Corrupted Songflower
				provider = { "o", 174712 },	-- Corrupted Songflower
				coord = { 40.2, 56.6, FELWOOD },
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/2 Cenarion Plant Salve
						cost = {{ "i", 11516, 2 }},	-- 2x Cenarion Plant Salve
					}),
				},
			}),
			q(4465, {	-- Corrupted Songflower
				provider = { "o", 174713 },	-- Corrupted Songflower
				coord = { 40.1, 44.4, FELWOOD },
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/2 Cenarion Plant Salve
						cost = {{ "i", 11516, 2 }},	-- 2x Cenarion Plant Salve
					}),
				},
			}),
			q(4117, {	-- Corrupted Whipper Root
				provider = { "o", 164888 },	-- Corrupted Whipper Root
				coord = { 40.2, 85.2, FELWOOD },
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/3 Cenarion Plant Salve
						cost = {{ "i", 11516, 3 }},	-- 3x Cenarion Plant Salve
					}),
					i(11951),	-- Whipper Root Tuber
				},
			}),
			q(4443, {	-- Corrupted Whipper Root
				provider = { "o", 173284 },	-- Corrupted Whipper Root
				coord = { 50.6, 18.2, FELWOOD },
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/3 Cenarion Plant Salve
						cost = {{ "i", 11516, 3 }},	-- 3x Cenarion Plant Salve
					}),
					i(11951),	-- Whipper Root Tuber
				},
			}),
			q(4444, {	-- Corrupted Whipper Root
				provider = { "o", 174605 },	-- Corrupted Whipper Root
				coord = { 49.4, 12.2, FELWOOD },
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/3 Cenarion Plant Salve
						cost = {{ "i", 11516, 3 }},	-- 3x Cenarion Plant Salve
					}),
					i(11951),	-- Whipper Root Tuber
				},
			}),
			q(4445, {	-- Corrupted Whipper Root
				provider = { "o", 174606 },	-- Corrupted Whipper Root
				coord = { 40.7, 19.2, FELWOOD },
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/3 Cenarion Plant Salve
						cost = {{ "i", 11516, 3 }},	-- 3x Cenarion Plant Salve
					}),
					i(11951),	-- Whipper Root Tuber
				},
			}),
			q(4446, {	-- Corrupted Whipper Root
				provider = { "o", 174607 },	-- Corrupted Whipper Root
				coord = { 43.0, 46.9, FELWOOD },
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/3 Cenarion Plant Salve
						cost = {{ "i", 11516, 3 }},	-- 3x Cenarion Plant Salve
					}),
					i(11951),	-- Whipper Root Tuber
				},
			}),
			q(4461, {	-- Corrupted Whipper Root
				provider = { "o", 174686 },	-- Corrupted Whipper Root
				coord = { 34.1, 60.3, FELWOOD },
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/3 Cenarion Plant Salve
						cost = {{ "i", 11516, 3 }},	-- 3x Cenarion Plant Salve
					}),
					i(11951),	-- Whipper Root Tuber
				},
			}),
			q(996, {	-- Corrupted Windblossom
				provider = { "o", 174600 },	-- Corrupted Windblossom
				coord = { 57.5, 20.0, FELWOOD },
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/2 Cenarion Plant Salve
						cost = {{ "i", 11516, 2 }},	-- 2x Cenarion Plant Salve
					}),
					i(11950),	-- Windblossom Berries
				},
			}),
			q(998, {	-- Corrupted Windblossom
				provider = { "o", 174599 },	-- Corrupted Windblossom
				coord = { 55.8, 7.0, FELWOOD },
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/2 Cenarion Plant Salve
						cost = {{ "i", 11516, 2 }},	-- 2x Cenarion Plant Salve
					}),
					i(11950),	-- Windblossom Berries
				},
			}),
			q(1514, {	-- Corrupted Windblossom
				provider = { "o", 173327 },	-- Corrupted Windblossom
				coord = { 55.2, 23.5, FELWOOD },
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/2 Cenarion Plant Salve
						cost = {{ "i", 11516, 2 }},	-- 2x Cenarion Plant Salve
					}),
					i(11950),	-- Windblossom Berries
				},
			}),
			q(4115, {	-- Corrupted Windblossom
				provider = { "o", 164887 },	-- Corrupted Windblossom
				coord = { 50.0, 80.0, FELWOOD },
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/2 Cenarion Plant Salve
						cost = {{ "i", 11516, 2 }},	-- 2x Cenarion Plant Salve
					}),
					i(11950),	-- Windblossom Berries
				},
			}),
			q(4221, {	-- Corrupted Windblossom
				provider = { "o", 174604 },	-- Corrupted Windblossom
				coord = { 39.0, 59.1, FELWOOD },
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/2 Cenarion Plant Salve
						cost = {{ "i", 11516, 2 }},	-- 2x Cenarion Plant Salve
					}),
					i(11950),	-- Windblossom Berries
				},
			}),
			q(4222, {	-- Corrupted Windblossom
				provider = { "o", 174603 },	-- Corrupted Windblossom
				coord = { 34.4, 48.8, FELWOOD },
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/2 Cenarion Plant Salve
						cost = {{ "i", 11516, 2 }},	-- 2x Cenarion Plant Salve
					}),
					i(11950),	-- Windblossom Berries
				},
			}),
			q(4343, {	-- Corrupted Windblossom
				provider = { "o", 174602 },	-- Corrupted Windblossom
				coord = { 38.8, 21.9, FELWOOD },
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/2 Cenarion Plant Salve
						cost = {{ "i", 11516, 2 }},	-- 2x Cenarion Plant Salve
					}),
					i(11950),	-- Windblossom Berries
				},
			}),
			q(4403, {	-- Corrupted Windblossom
				provider = { "o", 174601 },	-- Corrupted Windblossom
				coord = { 45.4, 18.3, FELWOOD },
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/2 Cenarion Plant Salve
						cost = {{ "i", 11516, 2 }},	-- 2x Cenarion Plant Salve
					}),
					i(11950),	-- Windblossom Berries
				},
			}),
			q(4466, {	-- Corrupted Windblossom
				provider = { "o", 174708 },	-- Corrupted Windblossom
				coord = { 36.5, 61.9, FELWOOD },
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/2 Cenarion Plant Salve
						cost = {{ "i", 11516, 2 }},	-- 2x Cenarion Plant Salve
					}),
					i(11950),	-- Windblossom Berries
				},
			}),
			q(4467, {	-- Corrupted Windblossom
				provider = { "o", 174709 },	-- Corrupted Windblossom
				coord = { 44.8, 41.7, FELWOOD },
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/2 Cenarion Plant Salve
						cost = {{ "i", 11516, 2 }},	-- 2x Cenarion Plant Salve
					}),
					i(11950),	-- Windblossom Berries
				},
			}),
			applyclassicphase(SOD_PHASE_FOUR, q(84384, {	-- Demonic Deceptions
				qg =  222408,	-- Shadowtooth Emissary
				coord = { 51.6, 82.0, FELWOOD },
				timeline = { ADDED_1_15_3 },
				maps = { WINTERSPRING },
				lvl = 55,
				groups = {
					objective(1, {	-- 0/6 Owlbeast Pineal Gland
						provider = { "i", 227914 },	-- Owlbeast Pineal Gland
						coord = { 65.6, 21.4, WINTERSPRING },
						crs = {
							7454,	-- Berserk Owlbeast
							7452,	-- Crazed Owlbeast
							7453,	-- Moontouched Owlbeast
							7450,	-- Ragged Owlbeast
							7451,	-- Raging Owlbeast
						},
					}),
					i(228172),	-- Shadowtooth Illusion Ward
				},
			})),
			q(5165, {	-- Dousing the Flames of Protection
				sourceQuest = 5159,	-- Cleansed Water Returns to Felwood
				qg = 10922,	-- Greta Mosshoof
				coord = { 51.2, 82.2, FELWOOD },
				lvl = 48,
				groups = {
					objective(1, {	-- Extinguish the Brazier of Pain
						providers = {
							{ "i", 12906 },	-- Purified Moonwell Water
							{ "o", 176158 },	-- Brazier of Pain
						},
						coord = { 36.3, 56.3, FELWOOD },
					}),
					objective(2, {	-- Extinguish the Brazier of Malice
						providers = {
							{ "i", 12906 },	-- Purified Moonwell Water
							{ "o", 176159 },	-- Brazier of Malice
						},
						coord = { 37.7, 52.7, FELWOOD },
					}),
					objective(3, {	-- Extinguish the Brazier of Suffering
						providers = {
							{ "i", 12906 },	-- Purified Moonwell Water
							{ "o", 176160 },	-- Brazier of Suffering
						},
						coord = { 36.7, 53.3, FELWOOD },
					}),
					objective(4, {	-- Extinguish the Brazier of Hatred
						providers = {
							{ "i", 12906 },	-- Purified Moonwell Water
							{ "o", 176161 },	-- Brazier of Hatred
						},
						coord = { 36.5, 55.2, FELWOOD },
					}),
				},
			}),
			q(4441, {	-- Felbound Ancients
				sourceQuest = 939,	-- Flute of Xavaric
				qg = 9116,	-- Eridan Bluewind
				coord = { 51.4, 81.5, FELWOOD },
				maps = { DARNASSUS },
				races = ALLIANCE_ONLY,
				lvl = 49,
				groups = {
					objective(1, {	-- 0/1 Vial of Blessed Water
						providers = {
							{ "i", 5646 },	-- Vial of Blessed Water
							{ "i", 11682 },	-- Eridan's Vial
						},
						coord = { 39.0, 84.0, DARNASSUS },
					}),
				},
			}),
			q(7602, {	-- Flawless Fel Essence
				sourceQuest = 7601,	-- What Niby Commands
				qg = 14470,	-- Impsy <Niby's Minion>
				coord = { 41.6, 44.8, FELWOOD },
				maps = { AZSHARA, BLASTED_LANDS },
				classes = { WARLOCK },
				lvl = 50,
				groups = {
					objective(1, {	-- 0/1 Flawless Fel Essence (Azshara)
						provider = { "i", 18624 },	-- Flawless Fel Essence (Azshara)
						crs = {
							6202,	-- Legashi Hellcaller
							6201,	-- Legashi Rogue
							6200,	-- Legashi Satyr
						},
					}),
					objective(2, {	-- 0/1 Flawless Fel Essence (Jaedenar)
						provider = { "i", 18622 },	-- Flawless Fel Essence (Jaedenar)
						cr = 9862,	-- Jaedenar Legionnaire
					}),
					objective(3, {	-- 0/1 Flawless Fel Essence (Dark Portal)
						provider = { "i", 18623 },	-- Flawless Fel Essence (Dark Portal)
						cr = 6011,	-- Felguard Sentry
					}),
				},
			}),
			q(939, {	-- Flute of Xavaric
				sourceQuest = 4906,	-- Further Corruption
				qs = 11668,	-- Flute of Xavaric (QS!)
				races = ALLIANCE_ONLY,
				lvl = 49,
				groups = {
					objective(1, {	-- 0/5 Jadefire Felbind
						provider = { "i", 11674 },	-- Jadefire Felbind
						crs = {
							14340,	-- Alshirr Banebreath
							7108,	-- Jadefire Betrayer
							7109,	-- Jadefire Felsworn
							7111,	-- Jadefire Hellcaller
							7106,	-- Jadefire Rogue
							7105,	-- Jadefire Satyr
							7110,	-- Jadefire Shadowstalker
							7107,	-- Jadefire Trickster
						},
					}),
				},
			}),
			q(5155, {	-- Forces of Jaedenar
				qg = 10922,	-- Greta Mosshoof
				coord = { 51.2, 82.2, FELWOOD },
				lvl = 48,
				groups = {
					objective(1, {	-- 0/4 Jaedenar Hound slain
						provider = { "n", 7125 },	-- Jaedenar Hound
					}),
					objective(2, {	-- 0/4 Jaedenar Guardian slain
						provider = { "n", 7113 },	-- Jaedenar Guardian
					}),
					objective(3, {	-- 0/6 Jaedenar Adept slain
						provider = { "n", 7115 },	-- Jaedenar Adept
					}),
					objective(4, {	-- 0/6 Jaedenar Cultist slain
						provider = { "n", 7112 },	-- Jaedenar Cultist
					}),
				},
			}),
			q(4906, {	-- Further Corruption
				sourceQuest = 4421,	-- Corruption of the Jadefire
				qg = 9116,	-- Eridan Bluewind
				coord = { 51.4, 81.5, FELWOOD },
				races = ALLIANCE_ONLY,
				lvl = 49,
				groups = {
					objective(1, {	-- 0/8 Jadefire Hellcaller slain
						provider = { "n", 7111 },	-- Jadefire Hellcaller
					}),
					objective(2, {	-- 0/8 Jadefire Betrayer slain
						provider = { "n", 7108 },	-- Jadefire Betrayer
					}),
					objective(3, {	-- 0/8 Jadefire Trickster slain
						provider = { "n", 7107 },	-- Jadefire Trickster
					}),
					objective(4, {	-- 0/1 Xavaric slain
						provider = { "n", 10648 },	-- Xavaric
					}),
					i(11875),	-- Breezecloud Bracers
				},
			}),
			applyclassicphase(SOD_PHASE_THREE, n(createHeader({	-- Gregory: You Can Trust Me... Probably.
				readable = "SOD - Gregory: You Can Trust Me... Probably.",
				icon = 131038,
				text = {
					en = "Gregory: You Can Trust Me... Probably.",
				},
			}), {
				qg = 221636,	-- Gregory <Truthbearer>
				questID = 81884,	-- Gregory: You Can Trust Me... Probably. HQT
				sourceQuest = 81883,	-- Aeonas: Trust in a Friend HQT
				coord = { 44.6, 52.0, FELWOOD },
				classes = { PALADIN },
				races = ALLIANCE_ONLY,
				lvl = 44,
			})),
			q(4883, {	-- Guarding Secrets (2/2)
				sourceQuest = 4882,	-- Guarding Secrets (1/2)
				qs = 12558,	-- Blue-feathered Necklace
				coord = { 34.6, 52.6, FELWOOD },
				cr = 10306,	-- Trull Failbane
				maps = { THUNDER_BLUFF },
				races = HORDE_ONLY,
				lvl = 52,
				groups = {
					i(15796),	-- Seaspray Bracers
					i(15797),	-- Shining Armplates
				},
			}),
			q(8420, {	-- Hot and Itchy
				altQuests = { 8419 },	-- An Imp's Request
				qg = 14470,	-- Impsy <Niby's Minion>
				coord = { 41.6, 45.0, FELWOOD },
				classes = { WARLOCK },
				lvl = 50,
				groups = {
					objective(1, {	-- 0/1 Felcloth
						cost = {{ "i", 14256, 1 }},	-- Felcloth
					}),
				},
			}),
			q(7603, {	-- Kroshius' Infernal Core
				sourceQuest = 7602,	-- Flawless Fel Essence
				qg = 14470,	-- Impsy <Niby's Minion>
				coord = { 41.6, 45.0, FELWOOD },
				classes = { WARLOCK },
				lvl = 50,
				groups = {
					objective(1, {	-- 0/1 Kroshius' Infernal Core
						providers = {
							{ "i", 18625 },	-- Kroshius' Infernal Core
							{ "i", 18626 },	-- Fel Fire
						},
						coord = { 45.4, 35.4, FELWOOD },
						cr = 14467,	-- Kroshius
					}),
					recipe(1122),	-- Inferno / Summon Infernal
					i(18762),	-- Shard of the Green Flame
				},
			}),
			applyclassicphase(SOD_PHASE_THREE, q(81790, {	-- Materials of Significance
				sourceQuest = 81884,	-- Gregory: You Can Trust Me... Probably. HQT
				qg =  221636,	-- Gregory <Truthbearer>
				coord = { 44.6, 52.0, FELWOOD },
				maps = { MARAUDON, HILLSBRAD_FOOTHILLS, BLACKROCK_DEPTHS },
				classes = { PALADIN },
				races = ALLIANCE_ONLY,
				lvl = 44,
				groups = {
					objective(1, {	-- 0/3 Fiery Infernal Core
						provider = { "i", 220166 },	-- Fiery Infernal Core
						coord = { 42.8, 43.6, FELWOOD },
						crs = {
							7135,	-- Infernal Bodyguard
							7136,	-- Infernal Sentry
							9878,	-- Entropic Beast
							9879,	-- Entropic Horror
						},
					}),
					objective(2, {	-- 0/1 Shimmering Grave Dust
						providers = {
							{ "i", 220167 },	-- Shimmering Grave Dust
							{ "o", 441222 },	-- Grave Mound
						},
						description = [[~L.YOU_CAN_FIND_THIS_AFTER_KILLING_PRINCESS_IN_DESCRIPTION]],
					}),
					objective(3, {	-- 0/1 Triple-Brewed Molten Lager
						provider = { "i", 220168 },	-- Triple-Brewed Molten Lager
						description = [[~L.SOLD_BY_PLUGGER_SPAZZRING_IN_BLACKROCK_DEPTHS_DESCRIPTION]],
					}),
					q(81944, {	-- A Newly Discovered Purpose...
						qg = 214529,	-- Brave Stonetorch
						coord = { 67.4, 14.8, HILLSBRAD_FOOTHILLS },
						classes = { PALADIN },
						races = ALLIANCE_ONLY,
						lvl = 44,
						groups = {
							objective(4, {	-- 0/1 Symbol of Faith
								questID = 81790,	-- Materials of Significance
								provider = { "i", 220169 },	-- Symbol of Faith
							}),
						},
					}),
				},
			})),
			q(5085, {	-- Mystery Goo
				sourceQuest = 5084,	-- Falling to Corruption
				provider = { "o", 176091 },	-- Deadwood Cauldron
				qi = 12813,	-- Flask of Mystery Goo (PQI!)
				coord = { 60.2, 5.9, FELWOOD },
				lvl = 52,
			}),
			q(4442, {	-- Purified!
				sourceQuest = 4441,	-- Felbound Ancients
				qg = 9116,	-- Eridan Bluewind <Emerald Circle>
				coord = { 51.2, 81.6, FELWOOD },
				races = ALLIANCE_ONLY,
				lvl = 49,
				groups = {
					{
						itemID = 11445,	-- Flute of the Ancients
						description = [[~L.YOU_NEED_TO_SAVE_THIS_FLUTE_FOR_THE_DESCRIPTION]],
					},
				},
			}),
			q(5203, {	-- Rescue From Jaedenar
				sourceQuest = 5202,	-- A Strange Red Key
				qg = 11016,	-- Captured Arko'narin
				coord = { 36.2, 55.4, FELWOOD },
				lvl = 49,
				groups = {
					objective(1, {	-- Protect Arko'narin out of Shadow Hold
						provider = { "n", 11016 },	-- Captured Arko'narin
					}),
				},
			}),
			q(5204, {	-- Retribution of the Light
				sourceQuest = 5203,	-- Rescue from Jaedenar
				qg = 11019,	-- Jessir Moonbow
				coord = { 51.3, 82.0, FELWOOD },
				lvl = 49,
				groups = {
					objective(1, {	-- 0/1 Rakaiah slain
						provider = { "n", 9518 },	-- Rakaiah
						coord = { 38.2, 50.4, FELWOOD },
					}),
				},
			}),
			q(5886, {	-- Salve via Disenchanting (1/2)
				sourceQuest = 4101,	-- Cleansing Felwood (A)
				qg = 9528,	-- Arathandris Silversky
				coord = { 54.2, 86.7, FELWOOD },
				cost = { { "i", 11174, 1 } },	-- Lesser Nether Essence
				requireSkill = ENCHANTING,
				learnedAt = 225,
				races = ALLIANCE_ONLY,
				lvl = 48,
				groups = {
					i(11516),	-- Cenarion Plant Salve
				},
			}),
			q(4107, {	-- Salve via Disenchanting (2/2)
				sourceQuest = 5886,	-- Salve via Disenchanting (1/2)
				qg = 9528,	-- Arathandris Silversky
				coord = { 54.2, 86.7, FELWOOD },
				cost = { { "i", 11174, 1 } },	-- Lesser Nether Essence
				requireSkill = ENCHANTING,
				learnedAt = 225,
				races = ALLIANCE_ONLY,
				repeatable = true,
				lvl = 48,
				groups = {
					i(11516),	-- Cenarion Plant Salve
				},
			}),
			q(5891, {	-- Salve via Disenchanting (1/2)
				sourceQuest = 4102,	-- Cleansing Felwood (H)
				qg = 9529,	-- Maybess Riverbreeze
				coord = { 46.8, 83.0, FELWOOD },
				cost = { { "i", 11174, 1 } },	-- Lesser Nether Essence
				requireSkill = ENCHANTING,
				learnedAt = 225,
				races = HORDE_ONLY,
				lvl = 48,
				groups = {
					i(11516),	-- Cenarion Plant Salve
				},
			}),
			q(4112, {	-- Salve via Disenchanting (2/2)
				sourceQuest = 5891,	-- Salve via Disenchanting (1/2)
				qg = 9529,	-- Maybess Riverbreeze
				coord = { 46.8, 83.0, FELWOOD },
				cost = { { "i", 11174, 1 } },	-- Lesser Nether Essence
				requireSkill = ENCHANTING,
				learnedAt = 225,
				races = HORDE_ONLY,
				repeatable = true,
				lvl = 48,
				groups = {
					i(11516),	-- Cenarion Plant Salve
				},
			}),
			q(5884, {	-- Salve via Gathering (1/2)
				sourceQuest = 4101,	-- Cleansing Felwood (A)
				qg = 9528,	-- Arathandris Silversky
				coord = { 54.2, 86.7, FELWOOD },
				requireSkill = HERBALISM,
				learnedAt = 225,
				races = ALLIANCE_ONLY,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/4 Fel Creep
						cost = {{ "i", 11514, 4 }},	-- 4x Fel Creep
					}),
					i(11516),	-- Cenarion Plant Salve
				},
			}),
			q(4105, {	-- Salve via Gathering (2/2)
				sourceQuest = 5884,	-- Salve via Gathering (1/2)
				qg = 9528,	-- Arathandris Silversky
				coord = { 54.2, 86.7, FELWOOD },
				requireSkill = HERBALISM,
				learnedAt = 225,
				races = ALLIANCE_ONLY,
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/4 Fel Creep
						cost = {{ "i", 11514, 4 }},	-- 4x Fel Creep
					}),
					i(11516),	-- Cenarion Plant Salve
				},
			}),
			q(5889, {	-- Salve via Gathering (1/2)
				sourceQuest = 4102,	-- Cleansing Felwood (H)
				qg = 9529,	-- Maybess Riverbreeze
				coord = { 46.8, 83.0, FELWOOD },
				requireSkill = HERBALISM,
				learnedAt = 225,
				races = HORDE_ONLY,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/4 Fel Creep
						cost = {{ "i", 11514, 4 }},	-- 4x Fel Creep
					}),
					i(11516),	-- Cenarion Plant Salve
				},
			}),
			q(4110, {	-- Salve via Gathering (2/2)
				sourceQuest = 5889,	-- Salve via Gathering (1/2)
				qg = 9529,	-- Maybess Riverbreeze
				coord = { 46.8, 83.0, FELWOOD },
				requireSkill = HERBALISM,
				learnedAt = 225,
				races = HORDE_ONLY,
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/4 Fel Creep
						cost = {{ "i", 11514, 4 }},	-- 4x Fel Creep
					}),
					i(11516),	-- Cenarion Plant Salve
				},
			}),
			q(5882, {	-- Salve via Hunting (1/2)
				sourceQuest = 4101,	-- Cleansing Felwood (A)
				qg = 9528,	-- Arathandris Silversky
				coord = { 54.2, 86.7, FELWOOD },
				races = ALLIANCE_ONLY,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/6 Corrupted Soul Shard
						cost = {{ "i", 11515, 6 }},	-- 6x Corrupted Soul Shard
					}),
					i(11516),	-- Cenarion Plant Salve
				},
			}),
			q(4103, {	-- Salve via Hunting (2/2)
				sourceQuest = 5882,	-- Salve via Hunting (1/2)
				qg = 9528,	-- Arathandris Silversky
				coord = { 54.2, 86.7, FELWOOD },
				races = ALLIANCE_ONLY,
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/6 Corrupted Soul Shard
						cost = {{ "i", 11515, 6 }},	-- 6x Corrupted Soul Shard
					}),
					i(11516),	-- Cenarion Plant Salve
				},
			}),
			q(5887, {	-- Salve via Hunting (1/2)
				sourceQuest = 4102,	-- Cleansing Felwood (H)
				qg = 9529,	-- Maybess Riverbreeze
				coord = { 46.8, 83.0, FELWOOD },
				races = HORDE_ONLY,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/6 Corrupted Soul Shard
						cost = {{ "i", 11515, 6 }},	-- 6x Corrupted Soul Shard
					}),
					i(11516),	-- Cenarion Plant Salve
				},
			}),
			q(4108, {	-- Salve via Hunting (2/2)
				sourceQuest = 5887,	-- Salve via Hunting (1/2)
				qg = 9529,	-- Maybess Riverbreeze
				coord = { 46.8, 83.0, FELWOOD },
				races = HORDE_ONLY,
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/6 Corrupted Soul Shard
						cost = {{ "i", 11515, 6 }},	-- 6x Corrupted Soul Shard
					}),
					i(11516),	-- Cenarion Plant Salve
				},
			}),
			q(5883, {	-- Salve via Mining (1/2)
				sourceQuest = 4101,	-- Cleansing Felwood (A)
				qg = 9528,	-- Arathandris Silversky
				coord = { 54.2, 86.7, FELWOOD },
				requireSkill = MINING,
				learnedAt = 225,
				races = ALLIANCE_ONLY,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/4 Tainted Vitriol
						cost = {{ "i", 11513, 4 }},	-- 4x Tainted Vitriol
					}),
					i(11516),	-- Cenarion Plant Salve
				},
			}),
			q(4104, {	-- Salve via Mining (2/2)
				sourceQuest = 5883,	-- Salve via Mining (1/2)
				qg = 9528,	-- Arathandris Silversky
				coord = { 54.2, 86.7, FELWOOD },
				requireSkill = MINING,
				learnedAt = 225,
				races = ALLIANCE_ONLY,
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/4 Tainted Vitriol
						cost = {{ "i", 11513, 4 }},	-- 4x Tainted Vitriol
					}),
					i(11516),	-- Cenarion Plant Salve
				},
			}),
			q(5888, {	-- Salve via Mining (1/2)
				sourceQuest = 4102,	-- Cleansing Felwood (H)
				qg = 9529,	-- Maybess Riverbreeze
				coord = { 46.8, 83.0, FELWOOD },
				requireSkill = MINING,
				learnedAt = 225,
				races = HORDE_ONLY,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/4 Tainted Vitriol
						cost = {{ "i", 11513, 4 }},	-- 4x Tainted Vitriol
					}),
					i(11516),	-- Cenarion Plant Salve
				},
			}),
			q(4109, {	-- Salve via Mining (2/2)
				sourceQuest = 5888,	-- Salve via Mining (1/2)
				qg = 9529,	-- Maybess Riverbreeze
				coord = { 46.8, 83.0, FELWOOD },
				requireSkill = MINING,
				learnedAt = 225,
				races = HORDE_ONLY,
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/4 Tainted Vitriol
						cost = {{ "i", 11513, 4 }},	-- 4x Tainted Vitriol
					}),
					i(11516),	-- Cenarion Plant Salve
				},
			}),
			q(5885, {	-- Salve via Skinning (1/2)
				sourceQuest = 4101,	-- Cleansing Felwood (A)
				qg = 9528,	-- Arathandris Silversky
				coord = { 54.2, 86.7, FELWOOD },
				requireSkill = SKINNING,
				learnedAt = 225,
				races = ALLIANCE_ONLY,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/5 Patch of Tainted Skin
						cost = {{ "i", 11512, 5 }},	-- 5x Patch of Tainted Skin
					}),
					i(11516),	-- Cenarion Plant Salve
				},
			}),
			q(4106, {	-- Salve via Skinning (2/2)
				sourceQuest = 5885,	-- Salve via Skinning (1/2)
				qg = 9528,	-- Arathandris Silversky
				coord = { 54.2, 86.7, FELWOOD },
				requireSkill = SKINNING,
				learnedAt = 225,
				races = ALLIANCE_ONLY,
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/5 Patch of Tainted Skin
						cost = {{ "i", 11512, 5 }},	-- 5x Patch of Tainted Skin
					}),
					i(11516),	-- Cenarion Plant Salve
				},
			}),
			q(5890, {	-- Salve via Skinning (1/2)
				sourceQuest = 4102,	-- Cleansing Felwood (H)
				qg = 9529,	-- Maybess Riverbreeze
				coord = { 46.8, 83.0, FELWOOD },
				requireSkill = SKINNING,
				learnedAt = 225,
				races = HORDE_ONLY,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/5 Patch of Tainted Skin
						cost = {{ "i", 11512, 5 }},	-- 5x Patch of Tainted Skin
					}),
					i(11516),	-- Cenarion Plant Salve
				},
			}),
			q(4111, {	-- Salve via Skinning (2/2)
				sourceQuest = 5890,	-- Salve via Skinning (1/2)
				qg = 9529,	-- Maybess Riverbreeze
				coord = { 46.8, 83.0, FELWOOD },
				requireSkill = SKINNING,
				learnedAt = 225,
				races = HORDE_ONLY,
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/5 Patch of Tainted Skin
						cost = {{ "i", 11512, 5 }},	-- 5x Patch of Tainted Skin
					}),
					i(11516),	-- Cenarion Plant Salve
				},
			}),
			q(5158, {	-- Seeking Spiritual Aid
				sourceQuest = 5157,	-- Collection of the Corrupt Water
				qg = 10922,	-- Greta Mosshoof
				qi = 12907,	-- Corrupt Moonwell Water
				coord = { 51.2, 82.2, FELWOOD },
				maps = { THE_BARRENS },
				lvl = 48,
			}),
			q(4084, {	-- Silver Heart
				sourceQuest = 3942,	-- Linken's Memory
				qg = 9116,	-- Eridan Bluewind <Emerald Circle>
				coord = { 51.2, 81.6, FELWOOD },
				lvl = 47,
				groups = {
					objective(1, {	-- 0/11 Silvery Claws
						provider = { "i", 11172 },	-- Silvery Claws
						crs = {
							8956,	-- Angerclaw Bear
							8957,	-- Angerclaw Grizzly
							8958,	-- Angerclaw Mauler
							14339,	-- Death Howl
							8961,	-- Felpaw Ravager
							8960,	-- Felpaw Scavenger
							8959,	-- Felpaw Wolf
							14344,	-- Mongress
						},
					}),
					objective(2, {	-- 0/1 Irontree Heart
						provider = { "i", 11173 },	-- Irontree Heart
						crs = {
							7139,	-- Irontree Stomper
							7138,	-- Irontree Wanderer
						},
					}),
				},
			}),
			q(4421, {	-- The Corruption of the Jadefire
				qg = 9116,	-- Eridan Bluewind
				coord = { 51.4, 81.5, FELWOOD },
				races = ALLIANCE_ONLY,
				lvl = 49,
				groups = {
					objective(4, {	-- 0/1 Xavathras slain
						provider = { "n", 9454 },	-- Xavathras
					}),
					objective(1, {	-- 0/11 Jadefire Felsworn slain
						provider = { "n", 7109 },	-- Jadefire Felsworn
					}),
					objective(2, {	-- 0/9 Jadefire Shadowstalker slain
						provider = { "n", 7110 },	-- Jadefire Shadowstalker
					}),
					objective(3, {	-- 0/9 Jadefire Rogue slain
						provider = { "n", 7106 },	-- Jadefire Rogue
					}),
					objective(4, {	-- 0/1 Xavathras slain
						provider = { "n", 9454 },	-- Xavathras
					}),
				},
			}),
			applyclassicphase(SOD_PHASE_THREE, q(82135, {	-- The Price of Hope
				sourceQuest = 81885,	-- The Ritual
				qg = 221587,	-- Aeonas the Vindicated <Former Paladin of the Silver Hand>
				qi = 221519,	-- Mannoroc Orb
				coord = { 45.0, 52.0, FELWOOD },
				maps = { STORMWIND_CITY },
				classes = { PALADIN },
				races = ALLIANCE_ONLY,
				lvl = 44,
				groups = {
					objective(1, {	-- 0/1 Withered Protector slain
						provider = { "n", 7149 },	-- Withered Protector
					}),
					i(221518),	-- Whisper
				},
			})),
			q(5385, {	-- The Remains of Trey Lightforge
				sourceQuest = 5204,	-- Retribution of the Light
				qg = 11020,	-- Remains of Trey Lightforge
				qi = 13562,	-- Remains of Trey Lightforge
				coord = { 38.4, 50.4, FELWOOD },
				lvl = 49,
				groups = {
					i(15706),	-- Hunt Tracker Blade
					i(15705),	-- Tidecrest Blade
				},
			}),
			applyclassicphase(SOD_PHASE_THREE, q(81885, {	-- The Ritual
				sourceQuest = 81790,	-- Materials of Significance
				qg =  221587,	-- Aeonas the Vindicated <Former Paladin of the Silver Hand>
				coord = { 45.0, 52.0, FELWOOD },
				classes = { PALADIN },
				races = ALLIANCE_ONLY,
				lvl = 44,
				groups = {
					objective(1, {	-- Complete the Ritual
						provider = { "n", 221636 },	-- Gregory
						coord = { 44.6, 52.0, FELWOOD },
					}),
					recipe(410013),	-- Engrave Bracers - Hammer of the Righteous
				},
			})),
			applyclassicphase(SOD_PHASE_THREE, q(82043, {	-- The Wild Gods (1/2)
				qg = 222408,	-- Shadowtooth Emissary
				coord = { 51.4, 82.0, FELWOOD },
				timeline = { ADDED_1_15_2 },
				maps = { THE_HINTERLANDS, RAZORFEN_DOWNS },
				cost = { { "i", 221261, 1 } },	-- Wildwhisper Draught
				lvl = 40,
				groups = {
					i(221418),	-- Agamaggan's Roar
				},
			})),
			applyclassicphase(SOD_PHASE_THREE, q(82044, {	-- The Wild Gods (2/2)
				sourceQuest = 82043,	-- The Wild Gods (1/2)
				qg = 222522,	-- Spirit of Agamaggan
				timeline = { ADDED_1_15_2 },
				maps = { RAZORFEN_DOWNS, ZULFARRAK, MARAUDON, BLACKROCK_DEPTHS },
				lvl = 40,
				groups = {
					objective(1, {	-- 0/3 Wild Offering
						provider = { "i", 221262 },	-- Wild Offering
						description = ZULFARRAK_CLEAR_ANY_BOSSES_TO_SPAWN_DELIRIOUS_ANCIENT_DESCRIPTION,
					}),
					i(222962, {	-- Hyjal's Wisdom
						recipe(429247, {	-- Engrave Helm - Improved Sanctuary
							classes = { PALADIN },
						}),
						i(221488, {	-- Resolute Epiphany
							classes = { PRIEST },
							groups = {
								recipe(431650),	-- Engrave Helm - Divine Aegis
							},
						}),
						i(221514, {	-- Rune of Firepower
							classes = { HUNTER },
							groups = {
								recipe(416085),	-- Engrave Helm - Lock and Load
							},
						}),
						i(221513, {	-- Rune of Potency
							classes = { ROGUE },
							groups = {
								recipe(432293),	-- Engrave Helm - Combat Potency
							},
						}),
						i(221516, {	-- Rune of Primal Energy
							classes = { DRUID },
							groups = {
								recipe(431461),	-- Engrave Bracers - Improved Frenzied Regeneration
							},
						}),
						i(221490, {	-- Rune of Riptide
							classes = { SHAMAN },
							groups = {
								recipe(410105),	-- Engrave Bracers - Riptide
							},
						}),
						i(221510, {	-- Rune of the Knight
							classes = { WARRIOR },
							groups = {
								recipe(427082),	-- Engrave Bracers - Sword and Board
							},
						}),
						i(221489, {	-- Rune of Vengeance
							classes = { WARLOCK },
							groups = {
								recipe(426470),	-- Engrave Helm - Vengeance
							},
						}),
						i(221487, {	-- Spell Notes: Advanced Warding
							classes = { MAGE },
							groups = {
								recipe(401754),	-- Engrave Helm - Advanced Warding
							},
						}),
					}),
				},
			})),
			applyclassicphase(PHASE_FOUR_SUNKEN_TEMPLE_CLASS_QUESTS, q(8421, {	-- The Wrong Stuff
				sourceQuests = {
					8419,	-- An Imp's Request
					8420,	-- Hot and Itchy
				},
				qg = 14470,	-- Impsy <Niby's Minion>
				coord = { 41.6, 45.0, FELWOOD },
				classes = { WARLOCK },
				lvl = 50,
				groups = {
					objective(1, {	-- 0/10 Rotting Wood
						provider = { "i", 20613 },	-- Rotting Wood
						crs = {
							7139,	-- Irontree Stomper
							7138,	-- Irontree Wanderer
							7149,	-- Withered Protector
						},
					}),
					objective(2, {	-- 0/4 Bloodvenom Essence
						provider = { "i", 20614 },	-- Bloodvenom Essence
						cr = 7092,	-- Tainted Ooze
					}),
				},
			})),
			q(7624, {	-- Ulathek the Traitor
				sourceQuest = 7623,	-- Lord Banehollow
				qg = 9516,	-- Lord Banehollow
				coord = { 36.0, 44.6, FELWOOD },
				cost = { { "i", 18802, 1 } },	-- Shadowy Potion
				classes = { WARLOCK },
				lvl = 60,
				groups = {
					objective(1, {	-- 0/1 The Traitor's Heart
						provider = { "i", 18719 },	-- The Traitor's Heart
						coord = { 40.6, 48.4, FELWOOD },
						cr = 14523,	-- Ulathek
					}),
				},
			}),
			q(5156, {	-- Verifying the Corruption
				qg = 10921,	-- Taronn Redfeather
				coord = { 50.9, 81.6, FELWOOD },
				lvl = 48,
				groups = {
					objective(1, {	-- 0/2 Entropic Beast slain
						provider = { "n", 9878 },	-- Entropic Beast
					}),
					objective(2, {	-- 0/2 Entropic Horror slain
						provider = { "n", 9879 },	-- Entropic Horror
					}),
				},
			}),
			q(4505, {	-- Well of Corruption
				sourceQuest = 6605,	-- A Strange One
				qg = 9996,	-- Winna Hazzard
				coord = { 34.2, 52.4, FELWOOD },
				races = HORDE_ONLY,
				lvl = 49,
				groups = {
					objective(1, {	-- 0/1 Filled Flasket
						providers = {
							{ "i", 12567 },	-- Filled Flasket
							{ "i", 12566 },	-- Hardened Flasket
						},
						coord = { 32.0, 66.0, FELWOOD },
					}),
				},
			}),
			q(7601, {	-- What Niby Commands
				qg = 14469,	-- Niby the Almighty
				coord = { 41.4, 44.8, FELWOOD },
				classes = { WARLOCK },
				lvl = 50,
			}),
			q(4521, {	-- Wild Guardians (1/3)
				qg = 10306,	-- Trull Failbane
				coord = { 34.6, 52.6, FELWOOD },
				maps = { WINTERSPRING },
				races = HORDE_ONLY,
				lvl = 52,
				groups = {
					objective(1, {	-- 0/15 Raging Owlbeast slain
						provider = { "n", 7451 },	-- Raging Owlbeast
					}),
					objective(2, {	-- 0/15 Ragged Owlbeast slain
						provider = { "n", 7450 },	-- Ragged Owlbeast
					}),
				},
			}),
			q(4741, {	-- Wild Guardians (2/3)
				sourceQuest = 4521,	-- Wild Guardians (1/3)
				qg = 10306,	-- Trull Failbane
				coord = { 34.6, 52.6, FELWOOD },
				maps = { WINTERSPRING },
				races = HORDE_ONLY,
				lvl = 52,
				groups = {
					objective(1, {	-- 0/13 Moontouched Owlbeast slain
						provider = { "n", 7453 },	-- Moontouched Owlbeast
					}),
				},
			}),
			q(4721, {	-- Wild Guardians (3/3)
				sourceQuest = 4741,	-- Wild Guardians (2/3)
				qg = 10306,	-- Trull Failbane
				coord = { 34.6, 52.6, FELWOOD },
				maps = { WINTERSPRING },
				races = HORDE_ONLY,
				lvl = 52,
				groups = {
					objective(1, {	-- 0/10 Berserk Owlbeast slain
						provider = { "n", 7454 },	-- Berserk Owlbeast
					}),
				},
			}),
			q(7625, {	-- Xorothian Stardust
				sourceQuest = 7624,	-- Ulathek the Traitor
				qg = 9516,	-- Lord Banehollow
				coord = { 36.0, 44.6, FELWOOD },
				cost = {
					{ "i", 18802, 1 },	-- Shadowy Potion
				},
				classes = { WARLOCK },
				lvl = 60,
				groups = {
					objective(1, {	-- 0/1 Xorothian Stardust
						cost = {{ "i", 18687, 1 }},	-- Xorothian Stardust
					}),
				},
			}),
		}),
		n(RARES, {
			n(14340, {	-- Alshirr Banebreath
				coords = {
					{ 39.0, 83.0, FELWOOD },
					{ 40.2, 86.0, FELWOOD },
					{ 43.0, 88.0, FELWOOD },
				},
			}),
			n(14339, {	-- Death Howl
				coords = {
					{ 48.2, 79.0, FELWOOD },
					{ 49.8, 77.2, FELWOOD },
					{ 56.8, 90.0, FELWOOD },
				},
			}),
			n(7104, {	-- Dessecus
				coords = {
					{ 57.4, 22.4, FELWOOD },
					{ 58.0, 17.4, FELWOOD },
					{ 58.6, 19.6, FELWOOD },
				},
			}),
			n(7137, {	-- Immolatus
				coords = {
					{ 41.8, 39.4, FELWOOD },
					{ 46.0, 39.2, FELWOOD },
					{ 44.6, 42.2, FELWOOD },
					{ 41.2, 42.6, FELWOOD },
				},
			}),
			n(14344, {	-- Mongress
				coords = {
					{ 43.6, 77.6, FELWOOD },
					{ 46.8, 83.0, FELWOOD },
				},
			}),
			n(14343, {	-- Olm the Wise
				coords = {
					{ 54.6, 26.6, FELWOOD },
					{ 57.2, 21.4, FELWOOD },
					{ 58.6, 18.6, FELWOOD },
					{ 56.6, 9.2, FELWOOD },
				},
			}),
			n(14342, {	-- Ragepaw
				coords = {
					{ 47.6, 93.6, FELWOOD },
					{ 49.0, 92.8, FELWOOD },
					{ 48.4, 91.2, FELWOOD },
				},
			}),
			n(14345, {	-- The Ongar
				coords = {
					{ 39.0, 48.4, FELWOOD },
					{ 42.8, 47.6, FELWOOD },
					{ 43.8, 49.6, FELWOOD },
				},
			}),
		}),
		prof(SKINNING, {
			i(11512, {	-- Patch of Tainted Skin
				description = [[~L.IN_ORDER_FOR_THIS_TO_DROP_WHILE_SKINNING_DESCRIPTION]],
				provider = { "i", 11511 },	-- Cenarion Beacon
				crs = {
					8956,	-- Angerclaw Bear
					8957,	-- Angerclaw Grizzly
					8958,	-- Angerclaw Mauler
					8961,	-- Felpaw Ravager
					8960,	-- Felpaw Scavenger
					8959,	-- Felpaw Wolf
					7125,	-- Jaedenar Hound
					7126,	-- Jaedenar Hunter
				},
			}),
		}),
		n(TREASURES, {
			applyclassicphase(SOD_PHASE_FOUR, i(226416, {	-- Rune of Nature Specialization
				provider = { "o", 457092 },	-- The Fury of Stormrage
				coord = { 62.8, 7.5, FELWOOD },
				timeline = { ADDED_1_15_3 },
				classes = { HUNTER, ROGUE, SHAMAN, DRUID },
				groups = {
					recipe(453698, {	-- Engrave Ring - Nature Specialization
						classes = { HUNTER, ROGUE, SHAMAN, DRUID },
					}),
				},
			})),
		}),
		n(VENDORS, {
			n(2806, {	-- Bale <General Goods>
				coord = { 34.8, 53.2, FELWOOD },
				races = HORDE_ONLY,
				groups = {
					i(16110),	-- Recipe: Monster Omelet (RECIPE!)
				},
			}),
			n(2803, {	-- Malygen <General Goods>
				coords = {
					{ 62.2, 25.6, FELWOOD },
				},
				races = ALLIANCE_ONLY,
				groups = {
					i(16110),	-- Recipe: Monster Omelet (RECIPE!)
				},
			}),
			applyclassicphase(SOD_PHASE_THREE, n(222408, {	-- Shadowtooth Emissary
				sourceQuest = 82044,	-- The Wild Gods (2/2)
				coord = { 51.4, 82.0, FELWOOD },
				timeline = { ADDED_1_15_2 },
				lvl = 40,
				groups = {
					i(221491, {	-- Shadowtooth Bag
						description = RANDOM_NON_ACE_CARD_FROM_THE_NEW_DMF_DESCRIPTION,
						cost = { { "i", 221262, 10 } },	-- 10x Wild Offering
						sym = {{ "select", "itemID",
							221291,	-- Two of Dunes
							221292,	-- Three of Dunes
							221293,	-- Four of Dunes
							221294,	-- Five of Dunes
							221295,	-- Six of Dunes
							221296,	-- Seven of Dunes
							221297,	-- Eight of Dunes
							221300,	-- Two of Nightmares
							221301,	-- Three of Nightmares
							221302,	-- Four of Nightmares
							221303,	-- Five of Nightmares
							221304,	-- Six of Nightmares
							221305,	-- Seven of Nightmares
							221306,	-- Eight of Nightmares
							221282,	-- Two of Plagues
							221283,	-- Three of Plagues
							221284,	-- Four of Plagues
							221285,	-- Five of Plagues
							221286,	-- Six of Plagues
							221287,	-- Seven of Plagues
							221288,	-- Eight of Plagues
							221273,	-- Two of Wilds
							221274,	-- Three of Wilds
							221275,	-- Four of Wilds
							221276,	-- Five of Wilds
							221277,	-- Six of Wilds
							221278,	-- Seven of Wilds
							221279,	-- Eight of Wilds
						}},
					}),
					i(223197, {	-- Defender of the Wilds
						cost = { { "i", 221262, 15 } },	-- 15x Wild Offering
					}),
					i(223193, {	-- Crown of the Dreamweaver
						cost = { { "i", 221262, 15 } },	-- 15x Wild Offering
					}),
					i(223192, {	-- Cord of the Untamed
						cost = { { "i", 221262, 15 } },	-- 15x Wild Offering
					}),
					i(223196, {	-- Godslayer's Greaves
						cost = { { "i", 221262, 15 } },	-- 15x Wild Offering
					}),
					i(223194, {	-- Band of the Wilds
						cost = { { "i", 221262, 12 } },	-- 12x Wild Offering
					}),
					i(223195, {	-- Breadth of the Beast
						cost = { { "i", 221262, 12 } },	-- 12x Wild Offering
					}),
				},
			})),
			n(14522, {	-- Ur'dan
				sourceQuest = 7625,	-- Xorothian Stardust
				coord = { 36.2, 44.6, FELWOOD },
				classes = { WARLOCK },
				groups = {
					i(18687, {	-- Xorothian Stardust
						cost = 1500000,	-- 150g
					}),
				},
			}),
		}),
		n(ZONE_DROPS, {
			i(13140, {	-- Blood Red Key
				crs = {
					7118,	-- Jaedenar Darkweaver
					7114,	-- Jaedenar Enforcer
					9862,	-- Jaedenar Legionnaire
					7120,	-- Jaedenar Warlock
				},
			}),
			i(11515, {	-- Corrupted Soul Shard
				description = [[~L.IN_ORDER_FOR_THIS_TO_DROP_BY_KILLING_DESCRIPTION]],
				provider = { "i", 11511 },	-- Cenarion Beacon
			}),
			i(21377, {	-- Deadwood Headdress Feather
				description = [[~L.DROPS_COMMONLY_FROM_ALL_DEADWOOD_FURBOLGS_AND_CAN_DESCRIPTION]],
				crs = {
					9462,	-- Chieftain Bloodmaw
					7157,	-- Deadwood Avenger
					7156,	-- Deadwood Den Watcher
					7154,	-- Deadwood Gardener
					7155,	-- Deadwood Pathfinder
					7158,	-- Deadwood Shaman
					7153,	-- Deadwood Warrior
					9464,	-- Overlord Ror
					14342,	-- Ragepaw
				},
			}),
			i(11668, {	-- Flute of Xavaric
				coord = { 39.6, 22.2, FELWOOD },
				races = ALLIANCE_ONLY,
				cr = 10648,	-- Xavaric
			}),
			i(20768, {	-- Oozing Bag
				crs = {
					7092,	-- Tainted Ooze
					14345,	-- The Ongar
					7093,	-- Vile Ooze
				},
				sym = {{"select","itemID", 20769}},	-- Disgusting Oozeling (PET!)
			}),
			i(15752, {	-- Pattern: Living Leggings (RECIPE!)
				coords = {
					{ 62.6, 12.6, FELWOOD },
					{ 61.6, 7.4, FELWOOD },
				},
				cr = 7158,	-- Deadwood Shaman
			}),
			i(15739, {	-- Pattern: Runic Leather Bracers
				cr = 7112,	-- Jaedenar Cultist
			}),
			i(15754, {	-- Pattern: Warbear Woolies (RECIPE!)
				timeline = { REMOVED_1_11_1 },
				crs = {
					7158,	-- Deadwood Shaman
					7156,	-- Deadwood Den Watcher
				},
			}),
			i(15744, {	-- Pattern: Wicked Leather Headband (RECIPE!)
				cr = 7107,	-- Jadefire Trickster
			}),
			i(13491, {	-- Recipe: Elixir of the Mongoose (RECIPE!)
				coords = {
					{ 38.6, 69.6, FELWOOD },
					{ 33.8, 66.6, FELWOOD },
				},
				timeline = { ADDED_1_11_1 },	-- ATT Discord 05.09.2023
				cr = 7106,	-- Jadefire Rogue
			}),
		}),
	},
});
