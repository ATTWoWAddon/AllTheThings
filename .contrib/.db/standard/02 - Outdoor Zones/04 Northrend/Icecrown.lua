---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local ON_THE_SKYBREAKER_DESCRIPTION = createLocalizationString({
	readable = "On the Skybreaker.",
	constant = "ON_THE_SKYBREAKER_DESCRIPTION",
	export = true,
	text = {
		en = "On the Skybreaker.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在破天号上。",
		-- TODO: tw = "",
	},
});
local FOR_THOSE_THAT_DIDNT_KNOW_THIS_QUEST_LINE_DESCRIPTION = createLocalizationString({
	readable = "For those that didn't know, this quest line was a dedication to a one Brad Bridenbecker...",
	constant = "FOR_THOSE_THAT_DIDNT_KNOW_THIS_QUEST_LINE_DESCRIPTION",
	export = true,
	text = {
		en = "For those that didn't know, this quest line was a dedication to a one Brad Bridenbecker, brother to Rob Bridenbecker VP of Online Technologies. Brad had suffered from cancer and was an avid WoW player. His brother requested some memorial be set up for his brother and Chris Metzen, along with others, thought up this quest line to immortalize his battle with cancer within our beloved fantasy realm.\n\nHats off to you, Blizzard, Chris Metzen, and the whole Bridenbecker family. As a childhood cancer survivor myself, you have my utmost respect and loyalty to your honor and vision. You've truly epitomized the struggle of one going through the sickness, the battle, in the most accurate way possible, and bring honor to all of us who have suffered, and have watched those who have suffered, the same battle.\n\nLok'tar, brother Brad. Lok'tar.\n\n—Fellwing on Wowhead",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "或许还有人不知道，这条任务线是为了纪念一位名叫布拉德·布里登贝克尔的人，他是暴雪在线技术副总裁罗布·布里登贝克尔的兄弟。布拉德罹患癌症，也是一位狂热的《魔兽世界》玩家。他的兄弟请求为他设立某种纪念，于是克里斯·梅森等人构思了这条任务线，让他在我们深爱的奇幻世界中与癌症抗争的故事永垂不朽。\n\n向你们致敬，暴雪、克里斯·梅森以及整个布里登贝克尔家族。作为一个童年癌症幸存者，我对你们的荣誉与愿景致以最崇高的敬意和忠诚。你们以最准确的方式，真切刻画了一个人经历病痛、与之抗争的过程，为所有曾遭受过这场苦难、以及目睹过他人遭受同样苦难的人带来了荣耀。\n\n为了胜利，布拉德兄弟。为了胜利。\n\n——费尔温，来自 Wowhead",
		-- TODO: tw = "",
	},
});
local ON_ORGRIMS_HAMMER_DESCRIPTION = createLocalizationString({
	readable = "On Orgrim's Hammer.",
	constant = "ON_ORGRIMS_HAMMER_DESCRIPTION",
	export = true,
	text = {
		en = "On Orgrim's Hammer.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在奥格瑞玛之锤上。",
		-- TODO: tw = "",
	},
});
local MUST_BE_IN_INTELLIGENCE_GATHERING_TO_LOOT_THE_DESCRIPTION = createLocalizationString({
	readable = "Must be in Intelligence Gathering to loot the quest item from a chest.",
	constant = "MUST_BE_IN_INTELLIGENCE_GATHERING_TO_LOOT_THE_DESCRIPTION",
	export = true,
	text = {
		en = "Must be in |cFFFFD700Intelligence Gathering|r to loot the quest item from a chest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "必须正在做|cFFFFD700情报收集|r，才能从箱子中拾取任务物品。",
		-- TODO: tw = "",
	},
});

maproot(NORTHREND, applyclassicphase(WRATH_PHASE_ONE, {
	m(ICECROWN, {
		lore = "Icecrown is a zone intended for level 25+ players to quest in, as well as return to at max level for the Argent Tournament, a daily quest hub that has many vanity rewards. Icecrown, composed literally of solid ice, is home to the Frozen Throne and Icecrown Citadel. The Lich King's presence can be felt across the zone, with the Argent Crusade and Ebon Blade battling all sorts of Scourge horrors. There are also quest chains covering the Scarlet Onslaught's final outpost, as well as the presence of the corrupted Vrykul.",
		icon = 236793,
		maps = { 170 },	-- Hrothgar's Landing
		groups = {
			n(ACHIEVEMENTS, {
				ach(1270),	-- Explore Icecrown
				ach(40, {	-- Icecrown: The Final Goal
					-- #if AFTER 7.3.5
					_doautomation = true,
					-- #else
					sourceQuests = {
						13083,	-- Light Within the Darkness
						13219,	-- Battle at Valhalas: Final Challenge
						13235,	-- The Flesh Giant Champion
						13403,	-- Tirion's Gambit (A)
						13364,	-- Tirion's Gambit (H)
						12898,	-- The Shadow Vault (A)
						12899,	-- The Shadow Vault (H)
						13174,	-- Amidst the Confusion
						-- TODO: verify below:
						13172,	-- Seeds of Chaos
						13164,	-- The Fate of Bloodbane
						13157,	-- The Crusaders' Pinnacle
						13346,	-- No Rest For The Wicked (A)
						13367,	-- No Rest For The Wicked (H)
					},
					-- #endif
				}),
				achWithReps(945, { FACTION_ARGENT_DAWN, FACTION_ARGENT_CRUSADE }, {	-- The Argent Champion
					maps = { WESTERN_PLAGUELANDS, EASTERN_PLAGUELANDS },
					groups = {
						title(99),	-- <Name> the Argent Champion
					},
				}),
				achWithRep(947, FACTION_ARGENT_CRUSADE),	-- The Argent Crusade
				achWithRep(1009, FACTION_EBON_BLADE),	-- Knights of the Ebon Blade
			}),
			battlepets({
				sym = {{"select","speciesID",
					635,	-- Adder (PET!)
					641,	-- Arctic Hare (PET!)
					633,	-- Mountain Skunk (PET!)
				}},
				groups = {
					pet(393),	-- Cockroach (PET!)
					pet(538),	-- Scourged Whelpling (PET!)
				},
			}),
			explorationHeader({
				exploration(4510),	-- Aldur'thar: The Desolation Gate
				applyclassicphase(WRATH_PHASE_TWO, exploration(4658)),	-- Argent Tournament Grounds
				exploration(4527),	-- Balargarde Fortress
				visit_exploration(4594,{coord={28.3,50.5,ICECROWN}}),	-- Battlescar Spire
				visit_exploration(4588,{coord={35.5,66.3,ICECROWN}}),	-- Blackwatch
				exploration(4521),	-- Cathedral of Darkness
				exploration(4518),	-- Corp'rethar: The Horror Gate
				visit_exploration(4580,{coord={79.6,72.3,ICECROWN}}),	-- Crusaders' Pinnacle
				visit_exploration(4467,{coord={21.1,47.8,ICECROWN}}),	-- Death's Rise
				visit_exploration(4743,{coord={60.7,21.9,ICECROWN}}),	-- Deathspeaker's Watch
				visit_exploration(4622,{coord={64.1,43.2,ICECROWN}}),	-- First Legion Forward Camp
				visit_exploration(4498,{coord={27.6,47.2,ICECROWN}}),	-- Halls of the Ancestors
				exploration(4522),	-- Icecrown Citadel
				visit_exploration(4523,{coord={45.8,51.0,ICECROWN}}),	-- Icecrown Glacier
				exploration(4503),	-- Ironwall Dam
				exploration(4516),	-- Ironwall Rampart
				exploration(4496),	-- Jotunheim
				exploration(4528),	-- Kul'galar Keep
				exploration(4520),	-- Malykriss: The Vile Hold
				exploration(4508),	-- Mord'rethar: The Death Gate
				exploration(4526),	-- Njorndar Village
				exploration(4417),	-- Onslaught Harbor
				visit_exploration(4692,{coord={74.0,30.9,ICECROWN}}),	-- Quel'Delar's Rest
				visit_exploration(4597,{coord={54.4,70.2,ICECROWN}}),	-- Rise of Suffering
				visit_exploration(4530,{coord={34.4,68.4,ICECROWN}}),	-- Sanctum of Reanimation
				visit_exploration(4514,{coord={56.5,57.4,ICECROWN}}),	-- Saronite Mines
				exploration(4497),	-- Savage Ledge
				exploration(4506),	-- Scourgeholme
				visit_exploration(4591,{coord={74.8,39.3,ICECROWN}}),	-- Silent Vigil
				exploration(4533),	-- Sindragosa's Fall
				visit_exploration(4676,{coord={76.2,24.1,ICECROWN}}),	-- Sunreaver Pavilion
				visit_exploration(4672,{coord={75.3,18.3,ICECROWN}}),	-- The Alliance Valiants' Ring
				visit_exploration(4671,{coord={68.9,20.3,ICECROWN}}),	-- The Argent Valiants' Ring
				exploration(4501),	-- The Argent Vanguard
				visit_exploration(4670,{coord={70.9,19.8,ICECROWN}}),	-- The Aspirants' Ring
				visit_exploration(4509,{coord={57.4,42.1,ICECROWN}}),	-- The Bombardment
				exploration(4505),	-- The Breach
				exploration(4507),	-- The Broken Front
				visit_exploration(4515,{coord={47.7,63.2,ICECROWN}}),	-- The Conflagration
				exploration(4519),	-- The Court of Bones
				visit_exploration(4529,{coord={9.7,46.6,ICECROWN}}),	-- The Crimson Cathedral
				exploration(4531),	-- The Fleshwerks
				visit_exploration(4862,{coord={54.2,90.6,ICECROWN}}),	-- The Frozen Halls
				visit_exploration(4673,{coord={75.6,25.7,ICECROWN}}),	-- The Horde Valiants' Ring
				visit_exploration(4593,{coord={76.4,52.6,ICECROWN}}),	-- The Pit of Fiends
				visit_exploration(4669,{coord={72.0,24.0,ICECROWN}}),	-- The Ring of Champions
				exploration(4477),	-- The Shadow Vault
				exploration(4540),	-- The Valley of Fallen Heroes
				visit_exploration(4537,{coord={64.3,49.2,ICECROWN}}),	-- The Valley of Lost Hope
				exploration(4492),	-- Ufrang's Hall
				exploration(4524),	-- Valhalas
				exploration(4504),	-- Valley of Echoes
				exploration(4517),	-- Weeping Quarry
				visit_exploration(4513,{coord={53.0,53.7,ICECROWN}}),	-- Ymirheim
			}),
			n(FACTIONS, {
				faction(FACTION_ARGENT_CRUSADE, {	-- Argent Crusade
					provider = { "i", 43154 },	-- Tabard of the Argent Crusade
					maps = { ZULDRAK },
				}),
				faction(FACTION_EBON_BLADE, {	-- Knights of the Ebon Blade
					provider = { "i", 43155 },	-- Tabard of the Ebon Blade
					maps = { ZULDRAK },
				}),
			}),
			n(FLIGHT_PATHS, {
				fp(335, {	-- Crusaders' Pinnacle
					cr = 31069,	-- Penumbrius <Flight Master>
					coord = { 79.4, 72.2, ICECROWN },
					sourceQuest = 13157,	-- The Crusaders' Pinnacle
				}),
				fp(325, {	-- Death's Rise
					cr = 31078,	-- Dreadwind <Flight Master>
					coord = { 19.4, 47.8, ICECROWN },
				}),
				fp(334, {	-- The Argent Vanguard
					cr = 30433,	-- Aedan Moran <Flight Master>
					coord = { 87.8, 78.0, ICECROWN },
				}),
				fp(333, {	-- The Shadow Vault
					cr = 30314,	-- Morlia Doomwing <Flight Master>
					coord = { 43.6, 24.4, ICECROWN },
				}),
			}),
			petbattles({
				n(71438, {	-- Doopy
					coord = { 47.8, 14.3, ICECROWN },
					timeline = { ADDED_5_3_0 },
					groups = {
						applyclassicphase(MOP_PHASE_ESCALATION, i(97984, {	-- Frost-Tipped Eggshell (QI!)
							timeline = { REMOVED_7_0_3_LAUNCH },
							-- Wouter NOTE: in MoP Classic, this started dropping in Phase 2 (Landfall) already
							-- #if BEFORE 5.5.3
							description = [[~L.THIS_IS_NOT_SUPPOSED_TO_BE_IN_THE_DESCRIPTION]],
							-- #endif
						})),
					},
				}),
				n(66675, {	-- Major Payne <Grand Master Pet Tamer>
					coord = { 77.4, 19.6, ICECROWN },
					timeline = { ADDED_5_0_4 },
					petBattleLvl = 25,
					groups = {
						q(31935, {	-- Grand Master Payne
							sourceAchievement = 6605,	-- Taming Northrend
							isDaily = true,
							groups = {
								i(89125),	-- Sack of Pet Supplies
							},
						}),
					},
				}),
				q(31928, {	-- Grand Master Payne
					sourceQuests = {
						31927,	-- Battle Pet Tamers: Northrend (A)
						31929,	-- Battle Pet Tamers: Northrend (H)
					},
					qg = 66675,	-- Major Payne
					coord = { 77.4, 19.6, ICECROWN },
					timeline = { ADDED_5_0_4 },
					groups = {
						objective(1, {	-- Defeat Major Payne
							provider = { "n", 66675 },	-- Major Payne
							coord = { 77.4, 19.6, ICECROWN },
						}),
						i(89125),	-- Sack of Pet Supplies
					},
				}),
				q(31984, {	-- A Brief Reprieve (A)
					sourceQuest = 31928,	-- Grand Master Payne
					qg = 66675,	-- Major Payne
					coord = { 77.4, 19.6, ICECROWN },
					timeline = { ADDED_5_0_4 },
					maps = { STORMWIND_CITY },
					races = ALLIANCE_ONLY,
					isBreadcrumb = true,
				}),
				q(31983, {	-- A Brief Reprieve (H)
					sourceQuest = 31928,	-- Grand Master Payne
					qg = 66675,	-- Major Payne
					coord = { 77.4, 19.6, ICECROWN },
					timeline = { ADDED_5_0_4 },
					maps = { ORGRIMMAR },
					races = HORDE_ONLY,
					isBreadcrumb = true,
				}),
			}),
			n(QUESTS, {
				q(13286, {	-- ...All the Help We Can Get.
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13231,	-- The Broken Front
					qg = 30344,	-- High Captain Justin Bartlett
					races = ALLIANCE_ONLY,
				}),
				q(13070, {	-- A Cold Front Approaches
					sourceQuest = 13045,	-- Into The Wild Green Yonder
					qg = 28179,	-- Highlord Tirion Fordring
					coord = { 87.4, 75.8, ICECROWN },
				}),
				q(13072, {	-- A Hero Remains
					sourceQuest = 13068,	-- A Tale of Valor
					qg = 30562,	-- Crusader Bridenbrad
					coord = { 79.8, 30.8, ICECROWN },
					lvl = 67,
				}),
				q(13389, {	-- A Short Fuse (A)
					sourceQuest = 13388,	-- Set It Off!
					provider = { "o", 193400 },	-- Saronite Bomb Stack
					coord = { 54.3, 86.3, ICECROWN },
					races = ALLIANCE_ONLY,
				}),
				q(13263, {	-- A Short Fuse (H)
					sourceQuest = 13262,	-- Blow it Up!
					provider = { "o", 193400 },	-- Saronite Bomb Stack
					coord = { 54.3, 86.2, ICECROWN },
					races = HORDE_ONLY,
				}),
				q(13068, {	-- A Tale of Valor
					description = FOR_THOSE_THAT_DIDNT_KNOW_THIS_QUEST_LINE_DESCRIPTION,
					sourceQuest = 13141,	-- The Battle For Crusaders' Pinnacle
					qg = 31044,	-- Highlord Tirion Fordring
					coord = { 79.7, 71.7, ICECROWN },
					lvl = 67,
				}),
				q(13152, {	-- A Visit to the Doctor
					sourceQuests = {
						13138,	-- I'm Smelting... Smelting!
						13134,	-- Spilling Their Blood
						13140,	-- The Runesmiths of Malykriss
					},
					qg = 30631,	-- Darkrider Arly
					coord = { 35.3, 66.3, ICECROWN },
					groups = {
						objective(1, {	-- 0/1 Patches freed
							provider = { "o", 193025 },	-- Metal Stake
							coord = { 35.8, 67.0, ICECROWN },
						}),
					},
				}),
				q(13390, {	-- A Voice in the Dark (A)
					sourceQuest = 13389,	-- A Short Fuse
					provider = { "o", 193195 },	-- Pulsing Crystal
					coord = { 53.9, 87.2, ICECROWN },
					races = ALLIANCE_ONLY,
				}),
				q(13271, {	-- A Voice in the Dark (H)
					sourceQuest = 13263,	-- A Short Fuse
					provider = { "o", 193195 },	-- Pulsing Crystal
					coord = { 53.9, 87.2, ICECROWN },
					races = HORDE_ONLY,
				}),
				q(13294, {	-- Against the Giants (A)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13287,	-- Poke and Prod
					qg = 29799,	-- Thassarian
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/5 Pustulant Spine
							provider = { "i", 43997 },	-- Pustulant Spine
							crs = {
								31139,	-- Pustulent Horror
								32482,	-- Pustulent Colossus
							},
						}),
					},
				}),
				q(13277, {	-- Against the Giants (H)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13237,	-- Poke and Prod
					qg = 29795,	-- Koltira Deathweaver
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/5 Pustulant Spine
							provider = { "i", 43997 },	-- Pustulant Spine
							crs = {
								31139,	-- Pustulent Horror
								32482,	-- Pustulent Colossus
							},
						}),
					},
				}),
				q(13174, {	-- Amidst the Confusion
					sourceQuests = {
						13169,	-- An Undead's Best Friend
						13171,	-- From Whence They Came
						13170,	-- Honor is for the Weak
					},
					qg = 30946,	-- Keritose Bloodblade
					coord = { 44.0, 24.5, ICECROWN },
					groups = {
						objective(1, {	-- 0/1 Weeping Quarry Document
							providers = {
								{ "i", 43688 },	-- Weeping Quarry Document
								{ "o", 193403 },	-- Weeping Quarry Document
							},
							coord = { 39.1, 33.7, ICECROWN },
						}),
						objective(2, {	-- 0/1 Weeping Quarry Ledger
							providers = {
								{ "i", 43689 },	-- Weeping Quarry Ledger
								{ "o", 193404 },	-- Weeping Quarry Ledger
							},
							coord = { 39.2, 36.7, ICECROWN },
						}),
						objective(3, {	-- 0/1 Weeping Quarry Map
							providers = {
								{ "i", 43691 },	-- Weeping Quarry Map
								{ "o", 193405 },	-- Weeping Quarry Map
							},
							coord = { 38.7, 39.4, ICECROWN },
						}),
						objective(4, {	-- 0/1 Weeping Quarry Schedule
							providers = {
								{ "i", 43690 },	-- Weeping Quarry Schedule
								{ "o", 193406 },	-- Weeping Quarry Schedule
							},
							coord = { 37.2, 41.7, ICECROWN },
						}),
					},
				}),
				q(13374, {	-- Amped for Revolt!
					qg = 32430,	-- Fringe Engineer Tezzla
					coord = { 54.0, 36.9, ICECROWN },
					timeline = { CREATED_3_3_0 },	-- This wasn't seen during Wrath Classic
					races = HORDE_ONLY,
					groups = {
						objective(2, {	-- 0/20 Gargoyle Ambusher slain
							provider = { "n", 32188 },	-- Gargoyle Ambusher
						}),
						objective(3, {	-- 0/10 Scourge War Machine slain
							provider = { "n", 32154 },	-- Scourge War Machine
						}),
						objective(4, {	-- 0/10 Frostbrood Sentry slain
							provider = { "n", 31721 },	-- Frostbrood Sentry
						}),
					},
				}),
				q(13169, {	-- An Undead's Best Friend
					sourceQuest = 13168,	-- Parting Gifts
					qg = 30946,	-- Keritose Bloodblade
					coord = { 44.0, 24.5, ICECROWN },
				}),
				q(13363, {	-- Argent Aid
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13362,	-- Knowledge is a Terrible Burden
					qg = 29795,	-- Koltira Deathweaver
					races = HORDE_ONLY,
				}),
				q(13395, {	-- Army of the Damned (A)
					sourceQuest = 13394,	-- Do Your Worst
					qg = 32404,	-- Matthias Lehner
					coord = { 64.5, 43.9, ICECROWN },
					races = ALLIANCE_ONLY,
				}),
				q(13236, {	-- Army of the Damned (H)
					sourceQuest = 13305,	-- Do Your Worst
					qg = 32404,	-- Matthias Lehner
					coord = { 64.5, 43.9, ICECROWN },
					races = HORDE_ONLY,
				}),
				q(13309, {	-- Assault by Air (A)
					sourceQuest = 13341,	-- Joining the Assault
					qg = 31808,	-- Ground Commander Koup
					coord = { 62.5, 51.3, ICECROWN },
					maxReputation = { FACTION_VALIANCE_EXPEDITION, EXALTED },
					races = ALLIANCE_ONLY,
					isDaily = true,
				}),
				q(13310, {	-- Assault by Air (H)
					sourceQuest = 13340,	-- Joining the Assault
					qg = 31834,	-- Ground Commander Xutjja
					coord = { 58.3, 45.9, ICECROWN },
					maxReputation = { FACTION_WARSONG_OFFENSIVE, EXALTED },
					races = HORDE_ONLY,
					isDaily = true,
				}),
				q(13284, {	-- Assault by Ground (A)
					sourceQuest = 13341,	-- Joining the Assault
					qg = 31737,	-- Skybreaker Squad Leader
					coord = { 62.5, 51.1, ICECROWN },
					maxReputation = { FACTION_VALIANCE_EXPEDITION, EXALTED },
					races = ALLIANCE_ONLY,
					isDaily = true,
				}),
				q(13301, {	-- Assault by Ground (H)
					sourceQuest = 13340,	-- Joining the Assault
					qg = 31833,	-- Kor'kron Squad Leader
					coord = { 58.3, 46.1, ICECROWN },
					maxReputation = { FACTION_WARSONG_OFFENSIVE, EXALTED },
					races = HORDE_ONLY,
					isDaily = true,
				}),
				q(13230, {	-- Avenge Me!
					sourceQuest = 13228,	-- The Broken Front
					qg = 31273,	-- Dying Berserker
					coord = { 68.3, 67.5, ICECROWN },
					races = HORDE_ONLY,
				}),
				q(13142, {	-- Banshee's Revenge
					sourceQuest = 13137,	-- Not-So-Honorable Combat
					qg = 30232,	-- The Bone Witch
					coord = { 32.4, 42.9, ICECROWN },
					groups = {
						objective(1, {	-- 0/1 Overthane Balargarde slain
							provider = { "n", 31016 },	-- Overthane Balargarde
							coord = { 17.6, 56.2, ICECROWN },
						}),
						i(44028),	-- Vengance Shiv
						i(44029),	-- Quickblade of Cold Return
						i(44022),	-- The Witching Grimoire
						i(44023),	-- Bonecaster's Endgame
						i(44032),	-- Bulwark of Redemption
					},
				}),
				q(13295, {	-- Basic Chemistry (A)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13294,	-- Against the Giants
					qg = 29799,	-- Thassarian
					races = ALLIANCE_ONLY,
					groups = {
						i(44386),	-- Newt-Eye Ring
						i(44387),	-- Bat-Wool Signet
						i(44388),	-- Frog-Toe Band
					},
				}),
				q(13279, {	-- Basic Chemistry (H)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13277,	-- Against the Giants
					qg = 29795,	-- Koltira Deathweaver
					races = HORDE_ONLY,
					groups = {
						i(44386),	-- Newt-Eye Ring
						i(44387),	-- Bat-Wool Signet
						i(44388),	-- Frog-Toe Band
					},
				}),
				q(13213, {	-- Battle at Valhalas
					sourceQuest = 13142,	-- Banshee's Revenge
					qg = 30232,	-- The Bone Witch
					coord = { 32.4, 42.9, ICECROWN },
				}),
				q(13217, {	-- Battle at Valhalas: Carnage!
					sourceQuest = 13216,	-- Battle at Valhalas: The Return of Sigrid Iceborn
					qg = 31135,	-- Geirrvif
					coord = { 30.7, 28.9, ICECROWN },
				}),
				q(13214, {	-- Battle at Valhalas: Fallen Heroes
					sourceQuest = 13213,	-- Battle at Valhalas
					qg = 31135,	-- Geirrvif
					coord = { 30.7, 28.9, ICECROWN },
				}),
				q(13219, {	-- Battle at Valhalas: Final Challenge
					sourceQuest = 13218,	-- Battle at Valhalas: Thane Deathblow
					qg = 31135,	-- Geirrvif
					coord = { 30.7, 28.9, ICECROWN },
					groups = {
						i(44382),	-- Robes of Refrained Celebration
						i(44383),	-- Battleplate of Unheard Ovation
						i(44384),	-- Chestguard of Unwanted Success
						i(44385),	-- Tunic of the Unduly Victorious
					},
				}),
				q(13215, {	-- Battle at Valhalas: Khit'rix the Dark Master
					sourceQuest = 13214,	-- Battle at Valhalas: Fallen Heroes
					qg = 31135,	-- Geirrvif
					coord = { 30.7, 28.9, ICECROWN },
				}),
				q(13218, {	-- Battle at Valhalas: Thane Deathblow
					sourceQuest = 13217,	-- Battle at Valhalas: Carnage!
					qg = 31135,	-- Geirrvif
					coord = { 30.7, 28.9, ICECROWN },
				}),
				q(13216, {	-- Battle at Valhalas: The Return of Sigrid Iceborn
					sourceQuest = 13215,	-- Battle at Valhalas: Khit'rix the Dark Master
					qg = 31135,	-- Geirrvif
					coord = { 30.7, 28.9, ICECROWN },
					_drop = { "g" },	-- Runic Healing Potion
				}),
				q(13335, {	-- Before the Gate of Horror (A)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13337,	-- The Ironwall Rampart
					qg = 29799,	-- Thassarian
					races = ALLIANCE_ONLY,
				}),
				q(13329, {	-- Before the Gate of Horror (H)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13312,	-- The Ironwall Rampart
					qg = 29795,	-- Koltira Deathweaver
					races = HORDE_ONLY,
				}),
				q(13106, {	-- Blackwatch
					sourceQuest = 12897,	-- If He Cannot Be Turned
					qg = 29343,	-- Baron Sliver
					coord = { 42.8, 24.9, ICECROWN },
					isBreadcrumb = true,
				}),
				q(13313, {	-- Blinding the Eyes in the Sky
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13306,	-- Raise the Barricades
					qg = 30824,	-- Sky-Reaver Korm Blackscar
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/6 Skybreaker Recon Fighters shot down
							provider = { "i", 44212 },	-- SGM-3
						}),
					},
				}),
				q(12810, {	-- Blood in the Water
					sourceQuest = 12807,	-- The Story Thus Far...
					qg = 29344,	-- Lord-Commander Arete
					coord = { 19.5, 48.1, ICECROWN },
					groups = {
						objective(1, {	-- 0/10 Blood collected from Ravenous Jaws
							provider = { "i", 40551 },	-- Gore Bladder
						}),
					},
				}),
				q(13336, {	-- Blood of the Chosen (A)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13225,	-- The Skybreaker
					qg = 32302,	-- Knight-Captain Drosche
					maxReputation = { FACTION_VALIANCE_EXPEDITION, EXALTED },
					races = ALLIANCE_ONLY,
					isDaily = true,
				}),
				q(13330, {	-- Blood of the Chosen (H)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13224,	-- Orgrim's Hammer
					qg = 32301,	-- Warbringer Davos Rioht
					maxReputation = { FACTION_WARSONG_OFFENSIVE, EXALTED },
					races = HORDE_ONLY,
					isDaily = true,
				}),
				q(13334, {	-- Bloodspattered Banners (A)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13332,	-- Raise the Barricades
					qg = 29799,	-- Thassarian
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/5 Scourge Banner-Bearer slain
							provider = { "n", 31900 },	-- Scourge Banner-Bearer
							coord = { 46.4, 48.8, ICECROWN },
						}),
						objective(2, {	-- 0/20 Converted Hero slain
							provider = { "n", 32255 },	-- Converted Hero
							coord = { 42.4, 45.0, ICECROWN },
						}),
						objective(3, {	-- 0/5 Scourge Converter slain
							provider = { "n", 32257 },	-- Scourge Converter
							coord = { 47.4, 38.8, ICECROWN },
						}),
					},
				}),
				q(13307, {	-- Bloodspattered Banners (H)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13306,	-- Raise the Barricades
					qg = 29795,	-- Koltira Deathweaver
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/5 Scourge Banner-Bearer slain
							provider = { "n", 31900 },	-- Scourge Banner-Bearer
							coord = { 46.4, 48.8, ICECROWN },
						}),
						objective(2, {	-- 0/20 Converted Hero slain
							provider = { "n", 32255 },	-- Converted Hero
							coord = { 42.4, 45.0, ICECROWN },
						}),
						objective(3, {	-- 0/5 Scourge Converter slain
							provider = { "n", 32257 },	-- Scourge Converter
							coord = { 47.4, 38.8, ICECROWN },
						}),
					},
				}),
				q(13262, {	-- Blow it Up!
					sourceQuest = 13259,	-- Establishing Superiority
					qg = 31440,	-- Sergeant Kregga
					coord = { 54.9, 84.1, ICECROWN },
					races = HORDE_ONLY,
				}),
				q(13291, {	-- Borrowed Technology
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13290,	-- Your Attention, Please
					qg = 30345,	-- Chief Engineer Boltwrench
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/3 Field Tests Conducted
							provider = { "i", 44048 },	-- Smuggled Solution
						}),
						objective(2, {	-- 0/3 Abandoned Armor
							providers = {
								{ "i", 43616 },	-- Abandoned Armor
								{ "o", 193201 },	-- Abandoned Armor
							},
						}),
						objective(3, {	-- 0/3 Abandoned Helm
							providers = {
								{ "i", 43610 },	-- Abandoned Helm
								{ "o", 193200 },	-- Abandoned Helm
							},
						}),
						objective(4, {	-- 0/3 Pile of Bones
							providers = {
								{ "i", 43609 },	-- Pile of Bones
								{ "o", 193199 },	-- Pile of Bones
								{ "o", 179914 },	-- Pile of Bones
							},
						}),
						i(38736),	-- Smuggler's Bracers
						i(39035),	-- Glacier-Walker's Mukluks
						i(39065),	-- Skycaptain's Belt
						i(39100),	-- Plated Bracelet of the Skies
					},
				}),
				q(13211, {	-- By Fire Be Purged
					sourceQuests = {
						13138,	-- I'm Smelting... Smelting!
						13134,	-- Spill Their BLood
						13140,	-- The Runesmiths of Malykriss
					},
					qg = 30708,	-- Crusader Olakin Sainrith
					coord = { 35.4, 66.4, ICECROWN },
					groups = {
						objective(1, {	-- 0/7 Festering Corpse burned
							provider = { "i", 43524 },	-- Olakin's Torch
						}),
						i(43880),	-- Fair Touch of the Crusader
						i(43893),	-- Olakin's Enchanted Torch
						i(43900, {	-- Fleshwerk Throwing Glaive
							timeline = { REMOVED_5_0_4 },
						}),
					},
				}),
				q(13320, {	-- Cannot Reproduce (A)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13315,	-- Sneak Preview
					qg = 29799,	-- Thassarian
					races = ALLIANCE_ONLY,
					qi = 44251,	-- Partitioned Flask (PQI!)
				}),
				q(13355, {	-- Cannot Reproduce (H)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13351,	-- Sneak Preview
					qg = 29795,	-- Koltira Deathweaver
					races = HORDE_ONLY,
					qi = 44251,	-- Partitioned Flask (PQI!)
				}),
				q(13333, {	-- Capture More Dispatches
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13314,	-- Get the Message
					qg = 29799,	-- Thassarian
					maxReputation = { FACTION_VALIANCE_EXPEDITION, EXALTED },
					races = ALLIANCE_ONLY,
					isDaily = true,
					qi = 44222,	-- Dart Gun (PQI!)
					groups = {
						objective(1, {	-- 0/6 Orgrim's Hammer Dispatch
							provider = { "i", 44220 },	-- Orgrim's Hammer Dispatch
							coord = { 43.6, 51.0, ICECROWN },
							cr = 32201,	-- Orgrim's Hammer Scout
						}),
					},
				}),
				q(13319, {	-- Chain of Command (A)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13315,	-- Sneak Preview
					qg = 29799,	-- Thassarian
					races = ALLIANCE_ONLY,
					groups = {
						i(43882),	-- Cultist's Cowl
						i(43891),	-- Jhaeqon's Tunic
						i(43931),	-- Savryn's Muddy Boots
						i(39458),	-- Cultbreaker's Chestguard
					},
				}),
				q(13354, {	-- Chain of Command (H)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuests = {
						13351,	-- Sneak Preview
						-- TODO:  confirm below:
						13278,	-- Coprous the Defiled
					},
					qg = 29795,	-- Koltira Deathweaver
					races = HORDE_ONLY,
					groups = {
						i(43882),	-- Cultist's Cowl
						i(43891),	-- Jhaeqon's Tunic
						i(43931),	-- Savryn's Muddy Boots
						i(39458),	-- Cultbreaker's Chestguard
					},
				}),
				q(13298, {	-- Coprous the Defiled (A)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13294,	-- Against the Giants
					qg = 29799,	-- Thassarian
					races = ALLIANCE_ONLY,
				}),
				q(13278, {	-- Coprous the Defiled (H)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13277,	-- Against the Giants
					qg = 29795,	-- Koltira Deathweaver
					races = HORDE_ONLY,
				}),
				q(13349, {	-- Cradle of the Frostbrood
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13348,	-- Futility
					qg = 29795,	-- Koltira Deathweaver
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/5 Wyrm Reanimator slain
							provider = { "n", 31731 },	-- Wyrm Reanimator
							coord = { 73.4, 43.2, ICECROWN },
						}),
						objective(2, {	-- 0/8 Cultist Corrupter slain
							provider = { "n", 31738 },	-- Cultist Corrupter
							coord = { 69.4, 37.8, ICECROWN },
						}),
						objective(3, {	-- 0/3 Vrykul Necrolord slain
							provider = { "n", 31783 },	-- Vrykul Necrolord
							coord = { 71.2, 38.4, ICECROWN },
						}),
						i(39115),	-- Axe of Bloodstained Ice
						i(39135),	-- Wyrmstalker's Bow
						i(39136),	-- Reanimator's Hacker
						i(39130),	-- Corrupter's Shanker
						i(39133),	-- Necrolord's Sacrificial Dagger
					},
				}),
				q(12992, {	-- Crush Dem Vrykuls!
					sourceQuest = 12951,	-- Let the Baron Know
					qg = 30216,	-- Vile
					coord = { 43.4, 24.5, ICECROWN },
					groups = {
						i(43928),	-- Bow of Bone and Sinew
						i(43911),	-- Vile's Poker
						i(43929),	-- Vile's Uglystick
						i(43858),	-- Vrykul Crusher
						i(43927),	-- Wrought-Iron Staff
					},
				}),
				q(13040, {	-- Curing The Incurable
					sourceQuest = 13036,	-- Honor Above All Else
					qg = 30226,	-- Father Gustav
					coord = { 86.8, 76.6, ICECROWN },
					_drop = { "g" },	-- Runic Healing Potion
					groups = {
						objective(1, {	-- 0/10 Forgotten Depths Venom Sac
							provider = { "i", 42770 },	-- Forgotten Depths Venom Sac
							crs = {
								30204,	-- Forgotten Depths Ambusher
								30205,	-- Forgotten Depths Acolyte
								30206,	-- Carrion Fleshstripper
								30333,	-- Forgotten Depths Slayer
								224932,	-- Recalled Forgotten Depths Ambusher
							},
						}),
					},
				}),
				q(13078, {	-- Dahlia's Tears
					sourceQuest = 13077,	-- The Touch of an Aspect
					qg = 26917,	-- Alexstrasza the Life-Binder
					coord = { 59.8, 54.7, DRAGONBLIGHT },
					groups = {
						objective(1, {	-- 0/1 Dahlia's Tears
							providers = {
								{ "i", 43084 },	-- Dahlia's Tears
								{ "o", 192773 },	-- Dahlia's Tears
							},
							coords = {
								{ 43.3, 52.0, DRAGONBLIGHT },
								{ 44.4, 52.0, DRAGONBLIGHT },
								{ 49.2, 50.8, DRAGONBLIGHT },
								{ 50.2, 48.7, DRAGONBLIGHT },
								{ 50.2, 51.7, DRAGONBLIGHT },
								{ 51.9, 47.6, DRAGONBLIGHT },
								{ 52.1, 46.6, DRAGONBLIGHT },
							},
						}),
					},
				}),
				q(13120, {	-- Death's Gaze
					sourceQuest = 13117,	-- Where Are They Coming From?
					qg = 30631,	-- Darkrider Arly
					coord = { 35.3, 66.3, ICECROWN },
					qi = 43229,	-- Death's Gaze Orb (PQI!)
					groups = {
						objective(1, {	-- 0/1 Orb placed in abomination lab
							provider = { "o", 192914 },	-- Abomination Lab Orb Stand
							coord = { 32.6, 70.5, ICECROWN },
						}),
						objective(2, {	-- 0/1 Orb placed in flesh giant lab
							provider = { "o", 192915 },	-- Flesh Giant Lab Orb Stand
							coord = { 34.6, 69.5, ICECROWN },
						}),
						objective(3, {	-- 0/1 Orb placed in cauldron area
							provider = { "o", 192916 },	-- Cauldron Area Orb Stand
							coord = { 30.6, 65.2, ICECROWN },
						}),
					},
				}),
				q(13042, {	-- Deep in the Bowels of The Underhalls
					sourceQuest = 12999,	-- The Bone Witch
					qg = 30232,	-- The Bone Witch
					coord = { 32.5, 42.9, ICECROWN },
					groups = {
						objective(2, {	-- 0/1 Apprentice Osterkilgr slain
							provider = { "n", 30409 },	-- Apprentice Osterkilgr
							coord = { 34.0, 36.2, ICECROWN },
						}),
					},
				}),
				q(13039, {	-- Defending The Vanguard
					sourceQuest = 13036,	-- Honor Above All Else
					qg = 30224,	-- Crusader Lord Dalfors
					coord = { 86.0, 75.7, ICECROWN },
					groups = {
						i(43828),	-- Touch of Light
						i(43841),	-- Argent Girdle
						i(43829),	-- Crusader's Locket
						i(43831),	-- Enchanted Plate Waistguard
					},
				}),
				q(13119, {	-- Destroying the Altars
					sourceQuest = 13117,	-- Where Are They Coming From?
					qg = 30631,	-- Darkrider Arly
					coord = { 35.3, 66.3, ICECROWN },
					groups = {
						objective(5, {	-- 0/1 Master Summoner's Staff
							provider = { "i", 43159 },	-- Master Summoner's Staff
							crs = {
								30746,	-- Master Summoner Zarod
								30960,	-- Risen Soldier
							},
						}),
					},
				}),
				q(13394, {	-- Do Your Worst (A)
					sourceQuest = 13393,	-- Field Repairs
					qg = 32408,	-- Matthias Lehner
					coord = { 68.0, 51.5, ICECROWN },
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/20 Frostskull Magus slain
							provider = { "n", 31813 },	-- Frostskull Magus
							coord = { 64.6, 41.6, ICECROWN },
						}),
						objective(2, {	-- 0/2 Bone Giant slain
							provider = { "n", 31815 },	-- Bone Giant
							coord = { 63.0, 43.4, ICECROWN },
						}),
						i(43881),	-- Demolisher Driver's Dustcoat
						i(43892),	-- Refurbished Demolisher Gear Belt
						i(43932),	-- Drivetrain Chain Leggings
						i(43930),	-- Accelerator Stompers
						i(43847),	-- Demolisher's Grips
					},
				}),
				q(13305, {	-- Do Your Worst (H)
					sourceQuest = 13304,	-- Field Repairs
					qg = 32408,	-- Matthias Lehner
					coord = { 68.0, 51.5, ICECROWN },
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/20 Frostskull Magus slain
							provider = { "n", 31813 },	-- Frostskull Magus
							coord = { 64.6, 41.6, ICECROWN },
						}),
						objective(2, {	-- 0/2 Bone Giant slain
							provider = { "n", 31815 },	-- Bone Giant
							coord = { 63.0, 43.4, ICECROWN },
						}),
						i(43881),	-- Demolisher Driver's Dustcoat
						i(43892),	-- Refurbished Demolisher Gear Belt
						i(43932),	-- Drivetrain Chain Leggings
						i(43930),	-- Accelerator Stompers
						i(43847),	-- Demolisher's Grips
					},
				}),
				q(13318, {	-- Drag and Drop (A)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13315,	-- Sneak Preview
					qg = 29799,	-- Thassarian
					races = ALLIANCE_ONLY,
					groups = {
						objective(2, {	-- 0/3 Orb of Illusion
							provider = { "i", 44246 },	-- Orb of Illusion
							crs = {
								32236,	-- Dark Subjugator
								32238,	-- Bitter Initiate
							},
						}),
					},
				}),
				q(13323, {	-- Drag and Drop (A) (daily)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13318,	-- Drag and Drop
					qg = 29799,	-- Thassarian
					races = ALLIANCE_ONLY,
					isDaily = true,
					groups = {
						objective(2, {	-- 0/3 Orb of Illusion
							provider = { "i", 44246 },	-- Orb of Illusion
							crs = {
								32236,	-- Dark Subjugator
								32238,	-- Bitter Initiate
							},
						}),
					},
				}),
				q(13352, {	-- Drag and Drop (H)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13351,	-- Sneak Preview
					qg = 29795,	-- Koltira Deathweaver
					races = HORDE_ONLY,
					groups = {
						objective(2, {	-- 0/3 Orb of Illusion
							provider = { "i", 44246 },	-- Orb of Illusion
							crs = {
								32236,	-- Dark Subjugator
								32238,	-- Bitter Initiate
							},
						}),
					},
				}),
				q(13353, {	-- Drag and Drop (H) (daily)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13352,	-- Drag and Drop
					qg = 29795,	-- Koltira Deathweaver
					races = HORDE_ONLY,
					isDaily = true,
					groups = {
						objective(2, {	-- 0/3 Orb of Illusion
							provider = { "i", 44246 },	-- Orb of Illusion
							crs = {
								32236,	-- Dark Subjugator
								32238,	-- Bitter Initiate
							},
						}),
					},
				}),
				q(12982, {	-- Ebon Blade Prisoners
					sourceQuest = 13085,	-- Vaelen Has Returned
					qg = 30218,	-- Vaelen the Flayed
					coord = { 43.1, 21.0, ICECROWN },
					groups = {
						objective(2, {	-- 0/8 Jotunheim Cage Key
							provider = { "i", 42422 },	-- Jotunheim Cage Key
							crs = {
								29880,	-- Jotunheim Warrior
								29915,	-- Instructor Hroegar
								30037,	-- Mjordin Combatant
								30243,	-- Njorndar Spear-Sister
								30250,	-- Valhalas Vargul
								30409,	-- Apprentice Osterkilgr
								30430,	-- Sentry Worg
								30632,	-- Mjordin Water Magus
								30725,	-- Jotunheim Sleep-Watcher
								30751,	-- Kul'galar Oracle
							},
						}),
						i(43859),	-- Shadow Vault Cowl
						i(43844),	-- Ebon Pauldrons
						i(43935),	-- Links of the Battlemender
						i(43910),	-- Gloves of the Flayed
					},
				}),
				q(12955, {	-- Eliminate the Competition
					sourceQuest = 12938,	-- The Duke
					qg = 30074,	-- The Leaper
					coord = { 43.4, 25.0, ICECROWN },
					groups = {
						i(43843),	-- Iron Coffin Lid
						i(43946),	-- Chestplate of the Glacial Crusader
						i(43913),	-- Efrem's Bracers
						i(43981),	-- Gauntlets of Onu'zun
						i(43856),	-- Sigrid's Mittens
					},
				}),
				q(13259, {	-- Establishing Superiority
					sourceQuest = 13258,	-- Opportunity
					qg = 31440,	-- Sergeant Kregga
					coord = { 54.9, 84.1, ICECROWN },
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/10 Hulking Horror slain
							provider = { "n", 31413 },	-- Hulking Horror
							coord = { 54.8, 85.0, ICECROWN },
						}),
						i(38737),	-- Shock-Proof Head Protector
						i(39036),	-- Hulking Horror Tunic
						i(39070),	-- Gloves of the Mad Bomber
						i(39102),	-- Icewalker's Spikes
					},
				}),
				q(13386, {	-- Exploiting an Opening
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13225,	-- The Skybreaker
					qg = 29799,	-- Thassarian
					races = ALLIANCE_ONLY,
				}),
				q(13393, {	-- Field Repairs (A)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13392,	-- Return to the Surface
					qg = 29799,	-- Thassarian
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/5 Demolisher Parts
							provider = { "i", 44529 },	-- Demolisher Parts
							coord = { 67.8, 50.6, ICECROWN },
							cr = 31847,	-- Scavenging Geist
						}),
					},
				}),
				q(13304, {	-- Field Repairs (H)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13282,	-- Return to the Surface
					qg = 29795,	-- Koltira Deathweaver
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/5 Demolisher Parts
							provider = { "i", 44529 },	-- Demolisher Parts
							coord = { 67.8, 50.6, ICECROWN },
							cr = 31847,	-- Scavenging Geist
						}),
					},
				}),
				q(13133, {	-- Find the Ancient Hero
					sourceQuest = 13121,	-- Through the Eye
					qg = 30232,	-- The Bone Witch
					coord = { 32.4, 42.9, ICECROWN },
					groups = {
						objective(1, {	-- 0/1 Iskalder delivered to The Bone Witch
							provider = { "i", 43166 },	-- The Bone Witch's Amulet
						}),
					},
				}),
				q(13232, {	-- Finish Me!
					sourceQuest = 13231,	-- The Broken Front
					qg = 31304,	-- Dying Soldier
					coord = { 68.7, 64.5, ICECROWN },
					races = ALLIANCE_ONLY,
				}),
				q(12893, {	-- Free Your Mind
					sourceQuest = 12891,	-- I Have an Idea, But First...
					qg = 29804,	-- Baron Sliver
					coord = { 44.1, 24.6, ICECROWN },
					groups = {
						i(43849),	-- Chain of the Sovereign
						i(43925),	-- Shadow Vault Shawl
						i(43874),	-- Lady Nightswood's Engagement Ring
						i(43926),	-- Signet of Baron Sliver
					},
				}),
				q(13373, {	-- Fringe Science Benefits
					qg = 32430,	-- Fringe Engineer Tezzla
					timeline = { REMOVED_4_1_0 },
					races = HORDE_ONLY,
					groups = {
						objective(2, {	-- 0/8 Bombardment Captain slain
							provider = { "n", 32410 },	-- Bombardment Captain
						}),
						objective(3, {	-- 0/15 Gargoyle Ambusher slain
							provider = { "n", 32188 },	-- Gargoyle Ambusher
						}),
					},
				}),
				q(12813, {	-- From Their Corpses, Rise!
					sourceQuest = 12807,	-- The Story Thus Far...
					qg = 29396,	-- Setaal Darkmender
					coord = { 19.6, 48.3, ICECROWN },
					maxReputation = { FACTION_EBON_BLADE, EXALTED },
					isDaily = true,
					groups = {
						objective(1, {	-- 0/10 Scarlet Onslaught corpse transformed
							provider = { "i", 40587 },	-- Darkmender's Tincture
						}),
					},
				}),
				q(13171, {	-- From Whence They Came
					sourceQuest = 13168,	-- Parting Gifts
					qg = 30946,	-- Keritose Bloodblade
					coord = { 44.0, 24.5, ICECROWN },
				}),
				q(13396, {	-- Futility (A)
					sourceQuest = 13395,	-- Army of the Damned
					qg = 32404,	-- Matthias Lehner
					coord = { 64.5, 43.9, ICECROWN },
					races = ALLIANCE_ONLY,
				}),
				q(13348, {	-- Futility (H)
					sourceQuest = 13236,	-- Army of the Damned
					qg = 32404,	-- Matthias Lehner
					coord = { 64.5, 43.9, ICECROWN },
					races = HORDE_ONLY,
				}),
				q(13146, {	-- Generosity Abounds
					sourceQuest = 13145,	-- The Vile Hold
					qg = 30944,	-- Vereth the Cunning
					coord = { 54.1, 71.1, ICECROWN },
				}),
				q(12949, {	-- Get the Key
					sourceQuest = 12939,	-- Honor Challenge
					qg = 30056,	-- Vaelen the Flayed
					coord = { 41.0, 23.8, ICECROWN },
					groups = {
						objective(1, {	-- 0/1 Key to Vaelen's Chains
							provider = { "i", 41843 },	-- Key to Vaelen's Chains
							crs = {
								29880,	-- Jotunheim Warrior
								29915,	-- Instructor Hroegar
								30037,	-- Mjordin Combatant
							},
						}),
					},
				}),
				q(13314, {	-- Get the Message
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13332,	-- Raise the Barricades
					qg = 30344,	-- High Captain Justin Bartlett
					races = ALLIANCE_ONLY,
					qi = 44222,	-- Dart Gun (PQI!)
					groups = {
						objective(1, {	-- 0/6 Orgrim's Hammer Dispatch
							provider = { "i", 44220 },	-- Orgrim's Hammer Dispatch
							coord = { 43.6, 51.0, ICECROWN },
							cr = 32201,	-- Orgrim's Hammer Scout
						}),
					},
				}),
				q(13296, {	-- Get to Ymirheim! (A)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13225,	-- The Skybreaker
					qg = 30345,	-- Chief Engineer Boltwrench
					races = ALLIANCE_ONLY,
				}),
				q(13293, {	-- Get to Ymirheim! (H)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13224,	-- Orgrim's Hammer
					qg = 30825,	-- Chief Engineer Copperclaw
					races = HORDE_ONLY,
				}),
				q(13238, {	-- Good For Something?
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuests = {
						13230,	-- Avenge Me!
						13228,	-- The Broken Front
					},
					qg = 30824,	-- Sky-Reaver Korm Blackscar
					races = HORDE_ONLY,
				}),
				q(13379, {	-- Green Technology
					qg = 30825,	-- Chief Engineer Copperclaw
					timeline = { REMOVED_4_1_0 },
					races = HORDE_ONLY,
				}),
				q(13212, {	-- He's Gone to Pieces
					sourceQuest = 13144,	-- Killing Two Scourge With One Skeleton
					qg = 30631,	-- Darkrider Arly
					coord = { 35.3, 66.3, ICECROWN },
					groups = {
						objective(1, {	-- 0/1 Olakin's Torso
							provider = { "i", 43526 },	-- Olakin's Torso
							coord = { 33.8, 68.6, ICECROWN },
							cr = 30697,	-- Putrid Colossus
						}),
						objective(2, {	-- 0/1 Olakin's Legs
							provider = { "i", 43527 },	-- Olakin's Legs
							cr = 30696,	-- Corpulent Horror
						}),
						objective(3, {	-- 0/1 Olakin's Left Arm
							provider = { "i", 43528 },	-- Olakin's Left Arm
							crs = {
								30696,	-- Corpulent Horror
								31015,	-- Intrepid Ghoul
							},
						}),
						objective(4, {	-- 0/1 Olakin's Right Arm
							provider = { "i", 43529 },	-- Olakin's Right Arm
							crs = {
								30696,	-- Corpulent Horror
								31015,	-- Intrepid Ghoul
							},
						}),
					},
				}),
				heroscall(q(49555, {	-- Hero's Call: Icecrown!
					timeline = { ADDED_7_3_5 },
					isBreadcrumb = true,
					lvl = 67,
				})),
				q(13036, {	-- Honor Above All Else
					sourceQuests = {
						13226,	-- Judgment Day Comes (A)
						13227,	-- Judgment Day Comes (H)
					},
					qg = 28179,	-- Highlord Tirion Fordring
					coord = { 87.5, 75.8, ICECROWN },
				}),
				q(12939, {	-- Honor Challenge
					sourceQuest = 12938,	-- The Duke
					qg = 30002,	-- Duke Lankral
					coord = { 44.6, 20.3, ICECROWN },
					groups = {
						objective(1, {	-- 0/6 Mjordin Combatants challenged and defeated
							provider = { "i", 41372 },	-- Challenge Flag
						}),
					},
				}),
				q(13170, {	-- Honor is for the Weak
					sourceQuest = 13168,	-- Parting Gifts
					qg = 30946,	-- Keritose Bloodblade
					coord = { 44.0, 24.5, ICECROWN },
				}),
				q(13074, {	-- Hope Within the Emerald Nightmare
					sourceQuest = 13073,	-- The Keeper's Favor
					qg = 11832,	-- Keeper Remulos
					coord = { 36.2, 41.8, MOONGLADE },
					groups = {
						objective(1, {	-- 0/3 Emerald Acorn
							providers = {
								{ "i", 44790 },	-- Emerald Acorn
								{ "o", 192676 },	-- Emerald Acorn
							},
							coords = {
								{ 32.1, 40.5, MOONGLADE },
								{ 32.4, 43.6, MOONGLADE },
								{ 33.8, 44.0, MOONGLADE },
								{ 34.1, 39.2, MOONGLADE },
								{ 34.4, 41.4, MOONGLADE },
								{ 34.9, 43.4, MOONGLADE },
								{ 35.4, 38.4, MOONGLADE },
								{ 36.4, 41.0, MOONGLADE },
								{ 37.3, 43.4, MOONGLADE },
							},
						}),
					},
				}),
				q(13080, {	-- Hope Yet Remains
					sourceQuest = 13079,	-- The Boon of Alexstrasza
					qg = 30562,	-- Crusader Bridenbrad
					coord = { 79.8, 30.8, ICECROWN },
				}),
				q(12891, {	-- I Have an Idea, But First...
					sourceQuests = {
						12887,	-- It's All Fun and Games (A)
						12892,	-- It's All Fun and Games (H)
					},
					qg = 29804,	-- Baron Sliver
					coord = { 44.1, 24.6, ICECROWN },
					groups = {
						objective(1, {	-- 0/1 Cultist Rod
							provider = { "i", 41359 },	-- Cultist Rod
							crs = {
								29717,	-- Shadow Cultist <Cult of the Damned>
								29720,	-- Vault Geist
								29722,	-- Rabid Cannibal
								29738,	-- Death Knight Master
							},
						}),
						objective(2, {	-- 0/1 Abomination Hook
							provider = { "i", 41361 },	-- Abomination Hook
							crs = {
								29717,	-- Shadow Cultist <Cult of the Damned>
								29719,	-- Morbid Carcass
								29720,	-- Vault Geist
								29738,	-- Death Knight Master
							},
						}),
						objective(3, {	-- 0/1 Geist Rope
							provider = { "i", 41362 },	-- Geist Rope
							crs = {
								29717,	-- Shadow Cultist <Cult of the Damned>
								29719,	-- Morbid Carcass
								29720,	-- Vault Geist
								29722,	-- Rabid Cannibal
								29738,	-- Death Knight Master
							},
						}),
						objective(4, {	-- 0/5 Scourge Essence
							provider = { "i", 41363 },	-- Scourge Essence
							crs = {
								29717,	-- Shadow Cultist <Cult of the Damned>
								29719,	-- Morbid Carcass
								29720,	-- Vault Geist
								29722,	-- Rabid Cannibal
								29738,	-- Death Knight Master
							},
						}),
					},
				}),
				q(13221, {	-- I'm Not Dead Yet! (A)
					sourceQuests = {
						13120,	-- Death's Gaze
						13119,	-- Destroying the Altars
					},
					qg = 31279,	-- Father Kamaros
					coord = { 31.7, 64.7, ICECROWN },
					races = ALLIANCE_ONLY,
				}),
				q(13229, {	-- I'm Not Dead Yet! (H)
					sourceQuests = {
						13120,	-- Death's Gaze
						13119,	-- Destroying the Altars
					},
					qg = 31279,	-- Father Kamaros
					coord = { 31.7, 64.7, ICECROWN },
					races = HORDE_ONLY,
				}),
				q(13138, {	-- I'm Smelting... Smelting!
					sourceQuest = 13136,	-- Jagged Shards
					qg = 30708,	-- Crusader Olakin Sainrith
					coord = { 35.4, 66.4, ICECROWN },
					qi = 43289,	-- Bag of Jagged Shards (PQI!)
					groups = {
						objective(1, {	-- 0/1 Smelted Metal Bar
							provider = { "i", 43288 },	-- Smelted Metal Bar
						}),
					},
				}),
				q(12896, {	-- If He Cannot Be Turned (A)
					sourceQuest = 12893,	-- Free Your Mind
					qg = 29804,	-- Baron Sliver
					coord = { 44.1, 24.6, ICECROWN },
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/1 General Lightsbane slain
							provider = { "n", 29851 },	-- General Lightsbane
							coord = { 44.6, 19.8, ICECROWN },
						}),
					},
				}),
				q(12897, {	-- If He Cannot Be Turned (H)
					sourceQuest = 12893,	-- Free Your Mind
					qg = 29804,	-- Baron Sliver
					coord = { 44.1, 24.6, ICECROWN },
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/1 General Lightsbane slain
							provider = { "n", 29851 },	-- General Lightsbane
							coord = { 44.6, 19.8, ICECROWN },
						}),
					},
				}),
				q(13044, {	-- If There Are Survivors...
					sourceQuests = {
						13040,	-- Curing The Incurable
						13039,	-- Defending The Vanguard
						13008,	-- Scourge Tactics
					},
					qg = 30223,	-- Crusade Commander Entari
					coord = { 87.0, 75.8, ICECROWN },
				}),
				q(12840, {	-- In Strict Confidence
					sourceQuest = 12839,	-- The Grand (Admiral's) Plan
					qg = 29344,	-- Lord-Commander Arete
					coord = { 19.5, 48.1, ICECROWN },
					groups = {
						i(43883),	-- Arete's Command
						i(43920),	-- Growler's Intimidation
						i(43919),	-- Curved Assassin's Dagger
						i(43890),	-- Interrogator's Flaming Knuckles
						i(43921),	-- Staff of Interrogation
					},
				}),
				q(12838, {	-- Intelligence Gathering
					sourceQuest = 12807,	-- The Story Thus Far...
					qg = 29456,	-- Aurochs Grimbane
					coord = { 20.0, 47.9, ICECROWN },
					maxReputation = { FACTION_EBON_BLADE, EXALTED },
					isDaily = true,
					groups = {
						objective(1, {	-- 0/5 Onslaught Intel Documents
							providers = {
								{ "i", 40640 },	-- Onslaught Intel Documents
								{ "o", 191543 },	-- Scarlet Onslaught Trunk
							},
							coords = {
								{ 5.1, 37.8, ICECROWN },
								{ 5.2, 43.4, ICECROWN },
								{ 5.4, 39.2, ICECROWN },
								{ 5.6, 40.9, ICECROWN },
								{ 6.1, 44.5, ICECROWN },
								{ 6.5, 37.6, ICECROWN },
								{ 7.0, 38.7, ICECROWN },
								{ 7.0, 40.9, ICECROWN },
								{ 7.3, 36.4, ICECROWN },
								{ 7.4, 43.8, ICECROWN },
							},
						}),
						objective(2, {	-- 0/5 Scarlet Onslaught Trunk Key
							provider = { "i", 40652 },	-- Scarlet Onslaught Trunk Key
							crs = {
								29329,	-- Onslaught Paladin
								29330,	-- Onslaught Harbor Guard
								29333,	-- Onslaught Gryphon Rider
								29338,	-- Onslaught Raven Bishop
								29489,	-- Captain Welsington
								29490,	-- Captain Hartford
							},
						}),
					},
				}),
				q(13139, {	-- Into The Frozen Heart Of Northrend
					sourceQuests = {
						13125,	-- The Air Stands Still
						13135,	-- It Could Kill Us All
						13110,	-- The Restless Dead
						13130,	-- The Stone That Started A Revolution
					},
					qg = 30683,	-- Father Gustav
					coord = { 82.8, 72.7, ICECROWN },
					qi = 43290,	-- Father Gustav's Report (PQI!)
				}),
				q(13045, {	-- Into The Wild Green Yonder
					sourceQuest = 13044,	-- If There Are Survivors...
					qg = 30227,	-- Penumbrius
					coord = { 87.0, 79.0, ICECROWN },
				}),
				q(13135, {	-- It Could Kill Us All
					sourceQuests = {
						13104,	-- Once More Unto The Breach, Hero (Non-DK)
						13105,	-- Once More Unto The Breach, Hero (DK)
					},
					qg = 30714,	-- Crusade Engineer Spitzpatrick
					coord = { 82.9, 73.0, ICECROWN },
					maps = { CRYSTALSONG_FOREST },
					groups = {
						objective(1, {	-- 0/8 Crystallized Energy
							provider = { "i", 43225 },	-- Crystallized Energy
						}),
					},
				}),
				q(12887, {	-- It's All Fun and Games (A)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					qg = 29799,	-- Thassarian
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/1 The Ocular has been destroyed
							provider = { "i", 41265 },	-- Eyesore Blaster
						}),
					},
				}),
				q(12892, {	-- It's All Fun and Games (H)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					qg = 29795,	-- Koltira Deathweaver
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/1 The Ocular has been destroyed
							provider = { "i", 41265 },	-- Eyesore Blaster
						}),
					},
				}),
				q(13136, {	-- Jagged Shards
					sourceQuests = {
						13120,	-- Death's Gaze
						13119,	-- Destroying the Altars
					},
					qs = 43242,	-- Jagged Shard (QS!)
					cr = 30597,	-- Spiked Ghoul
					qi = 43259,	-- Jagged Shard (PQI!)
				}),
				q(13341, {	-- Joining the Assault (A)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13225,	-- The Skybreaker
					qg = 32302,	-- Knight-Captain Drosche
					races = ALLIANCE_ONLY,
				}),
				q(13340, {	-- Joining the Assault (H)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13224,	-- Orgrim's Hammer
					qg = 31240,	-- Warbringer Davos Rioht
					races = HORDE_ONLY,
				}),
				q(13226, {	-- Judgment Day Comes! (A)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					qg = 31259,	-- Absalan the Pious
					races = ALLIANCE_ONLY,
					isBreadcrumb = true,
				}),
				q(13227, {	-- Judgment Day Comes! (H)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					qg = 31261,	-- Brother Keltan
					races = HORDE_ONLY,
					isBreadcrumb = true,
				}),
				q(13331, {	-- Keeping the Alliance Blind
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13313,	-- Blinding the Eyes in the Sky
					qg = 30824,	-- Sky-Reaver Korm Blackscar
					maxReputation = { FACTION_WARSONG_OFFENSIVE, EXALTED },
					races = HORDE_ONLY,
					isDaily = true,
					groups = {
						objective(1, {	-- 0/6 Skybreaker Recon Fighters shot down
							provider = { "i", 44212 },	-- SGM-3
						}),
					},
				}),
				q(13144, {	-- Killing Two Scourge With One Skeleton
					sourceQuests = {
						13152,	-- A Visit to the Doctor
						13211,	-- By Fire Be Purged
					},
					qg = 30631,	-- Darkrider Arly
					coord = { 35.3, 66.3, ICECROWN },
					groups = {
						i(38739),	-- Fleshwerk Shackles
						i(39038),	-- Fleshwerk Wristguards
						i(39068),	-- Flesh-Scaled Bracers
						i(39104),	-- Hardened Bone Wrist Protectors
					},
				}),
				q(13383, {	-- Killohertz
					qg = 30345,	-- Chief Engineer Boltwrench
					timeline = { REMOVED_4_1_0 },
					races = ALLIANCE_ONLY,
				}),
				q(13280, {	-- King of the Mountain (A)
					sourceQuest = 13296,	-- Get to Ymirheim!
					qg = 30345,	-- Chief Engineer Boltwrench
					coord = { 62.8, 50.5, ICECROWN },
					maxReputation = { FACTION_VALIANCE_EXPEDITION, EXALTED },
					races = ALLIANCE_ONLY,
					isDaily = true,
				}),
				q(13283, {	-- King of the Mountain (H)
					sourceQuest = 13293,	-- Get to Ymirheim!
					qg = 31781,	-- Blast Thunderbomb
					coord = { 51.9, 57.5, ICECROWN },
					maxReputation = { FACTION_WARSONG_OFFENSIVE, EXALTED },
					races = HORDE_ONLY,
					isDaily = true,
				}),
				q(13401, {	-- Knowledge is a Terrible Burden (A)
					sourceQuest = 13400,	-- The Hunter and the Prince
					qg = 32497,	-- Matthias Lehner
					coord = { 49.1, 73.1, ICECROWN },
					races = ALLIANCE_ONLY,
				}),
				q(13362, {	-- Knowledge is a Terrible Burden (H)
					sourceQuest = 13361,	-- The Hunter and the Prince
					qg = 32497,	-- Matthias Lehner
					coord = { 49.1, 73.1, ICECROWN },
					races = HORDE_ONLY,
				}),
				q(13380, {	-- Leading the Charge
					qg = 32444,	-- Kibli Killohertz
					timeline = { REMOVED_4_1_0 },
					races = ALLIANCE_ONLY,
					groups = {
						objective(2, {	-- 0/8 Bombardment Captain slain
							provider = { "n", 32410 },	-- Bombardment Captain
						}),
						objective(3, {	-- 0/15 Gargoyle Ambusher slain
							provider = { "n", 32188 },	-- Gargoyle Ambusher
						}),
					},
				}),
				q(12995, {	-- Leave Our Mark
					sourceQuest = 12951,	-- Let the Baron Know
					qg = 29343,	-- Baron Sliver
					coord = { 42.8, 25.0, ICECROWN },
					maxReputation = { FACTION_EBON_BLADE, EXALTED },
					isDaily = true,
					groups = {
						objective(1, {	-- 0/15 Ebon Blade Banner planted near vrykul corpse
							provider = { "i", 42480 },	-- Ebon Blade Banner
						}),
					},
				}),
				q(12951, {	-- Let the Baron Know
					sourceQuest = 12949,	-- Get the Key
					qg = 30056,	-- Vaelen the Flayed
					coord = { 41.0, 23.8, ICECROWN },
				}),
				q(13482, {	-- Let's Get Out of Here! (A)
					sourceQuests = {
						13120,	-- Death's Gaze
						13119,	-- Destroying the Altars
					},
					qg = 31279,	-- Father Kamaros
					coord = { 31.7, 64.7, ICECROWN },
					races = ALLIANCE_ONLY,
				}),
				q(13481, {	-- Let's Get Out of Here! (H)
					sourceQuests = {
						13120,	-- Death's Gaze
						13119,	-- Destroying the Altars
					},
					qg = 32800,	-- Father Kamaros
					coord = { 31.8, 64.8, ICECROWN },
					races = HORDE_ONLY,
				}),
				q(13083, {	-- Light Within the Darkness
					sourceQuest = 13082,	-- The Boon of A'dal
					provider = { "o", 192833 },	-- Bridenbrad's Possessions
					coord = { 79.7, 30.8, ICECROWN },
					qi = 44789,	-- Crusader Bridenbrad's Tabard (PQI!)
					groups = {
						i(44018),	-- Bridenbrad's Sash
						i(44041),	-- Belt of the Never-Forgotten
						i(44042),	-- Chained Belt of Remembrance
						i(44043),	-- Girdle of Eternal Memory
						i(44039),	-- Signet of Bridenbrad
					},
				}),
				q(13234, {	-- Make Them Pay!
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuests = {
						13230,	-- Avenge Me!
						13228,	-- The Broken Front
					},
					qg = 30824,	-- Sky-Reaver Korm Blackscar
					races = HORDE_ONLY,
					isDaily = true,
				}),
				q(13147, {	-- Matchmaker
					sourceQuest = 13145,	-- The Vile Hold
					qg = 30944,	-- Vereth the Cunning
					coord = { 54.1, 71.1, ICECROWN },
				}),
				q(13308, {	-- Mind Tricks
					sourceQuests = {
						13224,	-- Orgrim's Hammer (H)
						13225,	-- The Skybreaker (A)
					},
					qg = 31892,	-- Darkspeaker R'khem
					coord = { 54.4, 59.2, ICECROWN },
					groups = {
						objective(1, {	-- 0/1 Foreman's Key
							provider = { "i", 44153 },	-- Foreman's Key
							coord = { 55.0, 59.2, ICECROWN },
							cr = 31399,	-- Foreman Thaldrin
						}),
						i(44021),	-- The Darkspeaker's Footpads
						i(44024),	-- The Darkspeaker's Treads
						i(44030),	-- The Darkspeaker's Sabatons
						i(44031),	-- The Darkspeaker's Iron Walkers
					},
				}),
				q(13345, {	-- Need More Info (A)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13318,	-- Drag and Drop
					qg = 29799,	-- Thassarian
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/1 Cult of the Damned Thesis
							provider = { "i", 44462 },	-- Cult of the Damned Thesis
						}),
						objective(2, {	-- 0/1 Cult of the Damned Research - Page 1
							provider = { "i", 44459 },	-- Cult of the Damned Research - Page 1
							crs = {
								32262,	-- Shadow Channeler <Cult of the Damned>
								32297,	-- Cult Researcher <Cult of the Damned>
							},
						}),
						objective(3, {	-- 0/1 Cult of the Damned Research - Page 2
							provider = { "i", 44460 },	-- Cult of the Damned Research - Page 2
							coord = { 54.0, 29.2, ICECROWN },
							cr = 32262,	-- Shadow Channeler
						}),
						objective(4, {	-- 0/1 Cult of the Damned Research - Page 3
							provider = { "i", 44461 },	-- Cult of the Damned Research - Page 3
							coord = { 52.8, 29.2, ICECROWN },
							cr = 32297,	-- Cult Researcher
						}),
					},
				}),
				q(13366, {	-- Need More Info (H)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13352,	-- Drag and Drop
					qg = 29795,	-- Koltira Deathweaver
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/1 Cult of the Damned Thesis
							provider = { "i", 44462 },	-- Cult of the Damned Thesis
						}),
						objective(2, {	-- 0/1 Cult of the Damned Research - Page 1
							provider = { "i", 44459 },	-- Cult of the Damned Research - Page 1
							crs = {
								32262,	-- Shadow Channeler <Cult of the Damned>
								32297,	-- Cult Researcher <Cult of the Damned>
							},
						}),
						objective(3, {	-- 0/1 Cult of the Damned Research - Page 2
							provider = { "i", 44460 },	-- Cult of the Damned Research - Page 2
							coord = { 54.0, 29.2, ICECROWN },
							cr = 32262,	-- Shadow Channeler
						}),
						objective(4, {	-- 0/1 Cult of the Damned Research - Page 3
							provider = { "i", 44461 },	-- Cult of the Damned Research - Page 3
							coord = { 52.8, 29.2, ICECROWN },
							cr = 32297,	-- Cult Researcher
						}),
					},
				}),
				q(13297, {	-- Neutralizing the Plague (A)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13295,	-- Basic Chemistry
					qg = 29799,	-- Thassarian
					races = ALLIANCE_ONLY,
					isDaily = true,
					groups = {
						objective(2, {	-- 0/1 Flesh Giant Spine
							provider = { "i", 44009 },	-- Flesh Giant Spine
							crs = {
								31139,	-- Pustulent Horror
								32482,	-- Pustulent Colossus
							},
						}),
						objective(3, {	-- 0/1 Pustulant Spinal Fluid
							provider = { "i", 44010 },	-- Pustulant Spinal Fluid
						}),
					},
				}),
				q(13281, {	-- Neutralizing the Plague (H)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13279,	-- Basic Chemistry
					qg = 29795,	-- Koltira Deathweaver
					races = HORDE_ONLY,
					isDaily = true,
					groups = {
						objective(2, {	-- 0/1 Flesh Giant Spine
							provider = { "i", 44009 },	-- Flesh Giant Spine
							crs = {
								31139,	-- Pustulent Horror
								32482,	-- Pustulent Colossus
							},
						}),
						objective(3, {	-- 0/1 Pustulant Spinal Fluid
							provider = { "i", 44010 },	-- Pustulant Spinal Fluid
						}),
					},
				}),
				q(13143, {	-- New Recruit
					sourceQuest = 13155,	-- Vereth the Cunning
					qg = 30944,	-- Vereth the Cunning
					coord = { 54.1, 71.1, ICECROWN },
					groups = {
						objective(1, {	-- 0/1 Subdued Lithe Stalker Returned
							provider = { "i", 43315 },	-- Sigil of the Ebon Blade
						}),
					},
				}),
				q(12815, {	-- No Fly Zone
					sourceQuest = 12814,	-- You'll Need a Gryphon
					qg = 29405,	-- Uzo Deathcaller
					coord = { 19.6, 47.7, ICECROWN },
					maxReputation = { FACTION_EBON_BLADE, EXALTED },
					isDaily = true,
					qi = 40600,	-- Bone Gryphon (PQI!)
					groups = {
						objective(1, {	-- 0/10 Onslaught Gryphon Rider slain
							provider = { "n", 29333 },	-- Onslaught Gryphon Rider
							coord = { 10.4, 44.2, ICECROWN },
						}),
					},
				}),
				pvp(q(13233, {	-- No Mercy!
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					qg = 30344,	-- High Captain Justin Bartlett
					races = ALLIANCE_ONLY,
					isDaily = true,
				})),
				q(13346, {	-- No Rest For The Wicked (A)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13345,	-- Need More Info
					qg = 29799,	-- Thassarian
					races = ALLIANCE_ONLY,
					groups = {
						objective(2, {	-- 0/1 Alumeth's Heart
							providers = {
								{ "i", 44477 },	-- Alumeth's Heart
								{ "o", 193944 },	-- Alumeth's Heart
							},
						}),
						objective(3, {	-- 0/1 Alumeth's Robes
							providers = {
								{ "i", 44479 },	-- Alumeth's Robes
								{ "o", 193946 },	-- Alumeth's Robes
							},
						}),
						objective(4, {	-- 0/1 Alumeth's Scepter
							providers = {
								{ "i", 44478 },	-- Alumeth's Scepter
								{ "o", 193945 },	-- Alumeth's Scepter
							},
						}),
						objective(5, {	-- 0/1 Alumeth's Skull
							providers = {
								{ "i", 44476 },	-- Alumeth's Skull
								{ "o", 193943 },	-- Alumeth's Skull
							},
						}),
						i(44480),	-- Alumeth's Remains
						i(44394),	-- Encrusted Zombie Finger
						i(44393),	-- Polished Zombie Exterminator
						i(44395),	-- Touch of Unlife
					},
				}),
				q(13350, {	-- No Rest For The Wicked (A) (daily)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13346,	-- No Rest For The Wicked
					qg = 29799,	-- Thassarian
					races = ALLIANCE_ONLY,
					isDaily = true,
					groups = {
						objective(2, {	-- 0/1 Alumeth's Heart
							providers = {
								{ "i", 44477 },	-- Alumeth's Heart
								{ "o", 193944 },	-- Alumeth's Heart
							},
						}),
						objective(3, {	-- 0/1 Alumeth's Robes
							providers = {
								{ "i", 44479 },	-- Alumeth's Robes
								{ "o", 193946 },	-- Alumeth's Robes
							},
						}),
						objective(4, {	-- 0/1 Alumeth's Scepter
							providers = {
								{ "i", 44478 },	-- Alumeth's Scepter
								{ "o", 193945 },	-- Alumeth's Scepter
							},
						}),
						objective(5, {	-- 0/1 Alumeth's Skull
							providers = {
								{ "i", 44476 },	-- Alumeth's Skull
								{ "o", 193943 },	-- Alumeth's Skull
							},
						}),
					},
				}),
				q(13367, {	-- No Rest For The Wicked (H)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13366,	-- Need More Info
					qg = 29795,	-- Koltira Deathweaver
					races = HORDE_ONLY,
					groups = {
						objective(2, {	-- 0/1 Alumeth's Heart
							providers = {
								{ "i", 44477 },	-- Alumeth's Heart
								{ "o", 193944 },	-- Alumeth's Heart
							},
						}),
						objective(3, {	-- 0/1 Alumeth's Robes
							providers = {
								{ "i", 44479 },	-- Alumeth's Robes
								{ "o", 193946 },	-- Alumeth's Robes
							},
						}),
						objective(4, {	-- 0/1 Alumeth's Scepter
							providers = {
								{ "i", 44478 },	-- Alumeth's Scepter
								{ "o", 193945 },	-- Alumeth's Scepter
							},
						}),
						objective(5, {	-- 0/1 Alumeth's Skull
							providers = {
								{ "i", 44476 },	-- Alumeth's Skull
								{ "o", 193943 },	-- Alumeth's Skull
							},
						}),
						i(44480),	-- Alumeth's Remains
						i(44393),	-- Polished Zombie Exterminator
						i(44394),	-- Encrusted Zombie Finger
						i(44395),	-- Touch of Unlife
					},
				}),
				q(13368, {	-- No Rest For The Wicked (H) (daily)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13367,	-- No Rest For The Wicked
					qg = 29795,	-- Koltira Deathweaver
					races = HORDE_ONLY,
					isDaily = true,
					groups = {
						objective(2, {	-- 0/1 Alumeth's Heart
							providers = {
								{ "i", 44477 },	-- Alumeth's Heart
								{ "o", 193944 },	-- Alumeth's Heart
							},
						}),
						objective(3, {	-- 0/1 Alumeth's Robes
							providers = {
								{ "i", 44479 },	-- Alumeth's Robes
								{ "o", 193946 },	-- Alumeth's Robes
							},
						}),
						objective(4, {	-- 0/1 Alumeth's Scepter
							providers = {
								{ "i", 44478 },	-- Alumeth's Scepter
								{ "o", 193945 },	-- Alumeth's Scepter
							},
						}),
						objective(5, {	-- 0/1 Alumeth's Skull
							providers = {
								{ "i", 44476 },	-- Alumeth's Skull
								{ "o", 193943 },	-- Alumeth's Skull
							},
						}),
					},
				}),
				q(13342, {	-- Not a Bug (A)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13318,	-- Drag and Drop
					qg = 29799,	-- Thassarian
					races = ALLIANCE_ONLY,
					groups = {
						i(39372),	-- Mantle of the Dark Messenger
						i(39414),	-- Gilly's Strangulation Gauntlets
						i(39443),	-- Chain Gloves of the Demonic Minion
						i(39462),	-- Legplates of the Northern Expedition
						i(39471),	-- Gutbuster of Aldur'thar
					},
				}),
				q(13344, {	-- Not a Bug (A) (daily)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13342,	-- Not a Bug
					qg = 29799,	-- Thassarian
					races = ALLIANCE_ONLY,
					isDaily = true,
				}),
				q(13358, {	-- Not a Bug (H)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13352,	-- Drag and Drop
					qg = 29795,	-- Koltira Deathweaver
					races = HORDE_ONLY,
					groups = {
						i(39372),	-- Mantle of the Dark Messenger
						i(39414),	-- Gilly's Strangulation Gauntlets
						i(39443),	-- Chain Gloves of the Demonic Minion
						i(39462),	-- Legplates of the Northern Expedition
						i(39471),	-- Gutbuster of Aldur'thar
					},
				}),
				q(13365, {	-- Not a Bug (H) (daily)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13358,	-- Not a Bug
					qg = 29795,	-- Koltira Deathweaver
					races = HORDE_ONLY,
					isDaily = true,
				}),
				q(13137, {	-- Not-So-Honorable Combat
					sourceQuest = 13133,	-- Find the Ancient Hero
					qg = 30232,	-- The Bone Witch
					coord = { 32.4, 42.9, ICECROWN },
					groups = {
						i(44016),	-- Wristguard of the Bone Witch
						i(44036),	-- Njorndar Furywraps
						i(44037),	-- Iskalder's Fate
						i(44038),	-- Battlescar Spirebands
					},
				}),
				q(13104, {	-- Once More Unto The Breach, Hero (non-DK)
					sourceQuest = 13086,	-- The Last Line Of Defense
					qg = 30677,	-- Highlord Tirion Fordring
					coord = { 86.0, 75.7, ICECROWN },
					classes = exclude(DEATHKNIGHT, ALL_CLASSES),
				}),
				q(13105, {	-- Once More Unto The Breach, Hero (DK)
					sourceQuest = 13086,	-- The Last Line of Defense
					qg = 30677,	-- Highlord Tirion Fordring
					coord = { 86.0, 75.7, ICECROWN },
					classes = { DEATHKNIGHT },
				}),
				q(13258, {	-- Opportunity
					sourceQuest = 12899,	-- The Shadow Vault
					qg = 29795,	-- Koltira Deathweaver
					coord = { 65.9, 49.8, ICECROWN },
					races = HORDE_ONLY,
				}),
				q(13224, {	-- Orgrim's Hammer
					sourceQuest = 13157,	-- The Crusaders' Pinnacle
					qg = 31240,	-- Warlord Hork Strongbrow
					coord = { 79.4, 72.7, ICECROWN },
					races = HORDE_ONLY,
				}),
				q(13168, {	-- Parting Gifts
					allianceQuestData = {
						sourceQuests = {
							-- TODO: need to verify this. May also require some progress in the shadow vault
							13392,	-- Return to the Surface (A)
							13389,	-- A Short Fuse (A)
						},
					},
					hordeQuestData = {
						sourceQuests = {
							-- TODO: need to verify this. May also require some progress in the shadow vault
							13282,	-- Return to the Surface (H)
							13263,	-- A Short Fuse (H)
						},
					},
					qg = 30946,	-- Keritose Bloodblade
					coord = { 44.0, 24.5, ICECROWN },
				}),
				q(13287, {	-- Poke and Prod (A)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13286,	-- All the Help We Can Get.
					qg = 29799,	-- Thassarian
					races = ALLIANCE_ONLY,
					groups = {
						i(43903),	-- Ring of the Fallen Shadow Adept
						i(43889),	-- Hulking Abomination Hide Cloak
						i(43884),	-- Amulet of the Malefic Necromancer
					},
				}),
				q(13237, {	-- Poke and Prod (H)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13260,	-- Takes One to Know One
					qg = 29795,	-- Koltira Deathweaver
					races = HORDE_ONLY,
					groups = {
						i(43903),	-- Ring of the Fallen Shadow Adept
						i(43889),	-- Hulking Abomination Hide Cloak
						i(43884),	-- Amulet of the Malefic Necromancer
					},
				}),
				q(13418, {	-- Preparations for War [A]
					-- #if AFTER 7.3.5.25632
					sourceQuest = 49555,	-- Hero's Call: Icecrown!
					-- #endif
					qg = 31081,	-- Officer Van Rossem
					coord = { 67.7, 47.2, NORTHREND_DALARAN },
					races = ALLIANCE_ONLY,
				}),
				q(13419, {	-- Preparations for War [H]
					-- #if AFTER 7.3.5.25632
					sourceQuest = 49537,	-- Warchief's Command: Icecrown!
					-- #endif
					qg = 31085,	-- Sky-Reaver Klum
					coord = { 69.4, 40.7, NORTHREND_DALARAN },
					races = HORDE_ONLY,
				}),
				q(13220, {	-- Putting Olakin Back Together Again
					sourceQuest = 13212,	-- He's Gone to Pieces
					qg = 30631,	-- Darkrider Arly
					coord = { 35.3, 66.3, ICECROWN },
					groups = {
						objective(1, {	-- 0/1 Crusader Olakin Sainrith revived
							provider = { "i", 43564 },	-- Crusader Olakin's Remains
						}),
						objective(2, {	-- 0/1 The Doctor's Cleaver
							providers = {
								{ "i", 43568 },	-- The Doctor's Cleaver
								{ "o", 193092 },	-- The Doctor's Cleaver
							},
							coord = { 36.6, 67.4, ICECROWN },
						}),
						objective(3, {	-- 0/1 Spool of Thread
							providers = {
								{ "i", 43567 },	-- Spool of Thread
								{ "o", 193091 },	-- Spool of Thread
							},
							coord = { 34.7, 66.0, ICECROWN },
						}),
					},
				}),
				q(13382, {	-- Putting the Hertz: The Valley of Lost Hope
					sourceQuest = 13381,	-- Watts My Target
					qg = 32444,	-- Kibli Killohertz
					coord = { 54.0, 42.8, ICECROWN },
					timeline = { REMOVED_4_1_0 },
					races = ALLIANCE_ONLY,
					isDaily = true,
					groups = {
						objective(2, {	-- 0/20 Gargoyle Ambusher slain
							provider = { "n", 32188 },	-- Gargoyle Ambusher
						}),
						objective(3, {	-- 0/12 Scourge War Machine slain
							provider = { "n", 32154 },	-- Scourge War Machine
						}),
						objective(4, {	-- 0/12 Frostbrood Sentry slain
							provider = { "n", 31721 },	-- Frostbrood Sentry
						}),
					},
				}),
				q(13332, {	-- Raise the Barricades (A)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13345,	-- Need More Info
					qg = 29799,	-- Thassarian
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/8 Barricades constructed
							provider = { "i", 44127 },	-- Barricade Construction Kit
						}),
					},
				}),
				q(13306, {	-- Raise the Barricades (H)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13366,	-- Need More Info
					qg = 29795,	-- Koltira Deathweaver
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/8 Barricades constructed
							provider = { "i", 44127 },	-- Barricade Construction Kit
						}),
					},
				}),
				q(13092, {	-- Reading the Bones
					sourceQuest = 12999,	-- The Bone Witch
					qg = 30232,	-- The Bone Witch
					coord = { 32.5, 42.9, ICECROWN },
					groups = {
						objective(1, {	-- 0/15 Vrykul Bones
							provider = { "i", 43089 },	-- Vrykul Bones
						}),
						i(43090),	-- Fate Rune of Baneful Intent
						i(43094),	-- Fate Rune of Night Invicibility
						i(43134),	-- Fate Rune of Primal Energy
						i(43135),	-- Fate Rune of Fleet Feet
						i(43141),	-- Fate Rune of Unsurpassed Vigor
					},
				}),
				q(13093, {	-- Reading the Bones (repeatable)
					sourceQuest = 13092,	-- Reading the Bones
					qg = 30232,	-- The Bone Witch
					coord = { 32.5, 42.9, ICECROWN },
					repeatable = true,
					sym = {{"select","itemID",
						43090,	-- Fate Rune of Baneful Intent
						43094,	-- Fate Rune of Night Invicibility
						43134,	-- Fate Rune of Primal Energy
						43135,	-- Fate Rune of Fleet Feet
						43141,	-- Fate Rune of Unsurpassed Vigor
					}},
					groups = {
						objective(1, {	-- 0/15 Vrykul Bones
							provider = { "i", 43089 },	-- Vrykul Bones
						}),
					},
				}),
				q(13321, {	-- Retest Now (A)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13320,	-- Cannot Reproduce
					qg = 30345,	-- Chief Engineer Boltwrench
					races = ALLIANCE_ONLY,
					qi = 44307,	-- Diluted Cult Tonic (PQI!)
					groups = {
						objective(2, {	-- 0/1 Writhing Mass
							provider = { "i", 44304 },	-- Writhing Mass
						}),
						i(39134),	-- Bow of Regression
						i(39144),	-- Twisted Hooligan Whacker
						i(39143),	-- Writhing Mace
						i(39121),	-- Cultist's Cauldron Stirrer
						i(39138, {	-- Deadly Razordarts
							timeline = { REMOVED_5_0_4 },
						}),
					},
				}),
				q(13322, {	-- Retest Now (A) (daily)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13321,	-- Retest Now
					qg = 30345,	-- Chief Engineer Boltwrench
					races = ALLIANCE_ONLY,
					isDaily = true,
					qi = 44307,	-- Diluted Cult Tonic (PQI!)
					groups = {
						objective(2, {	-- 0/1 Writhing Mass
							provider = { "i", 44304 },	-- Writhing Mass
						}),
					},
				}),
				q(13356, {	-- Retest Now (H)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13355,	-- Cannot Reproduce
					qg = 30825,	-- Chief Engineer Copperclaw
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/1 Writhing Mass Banished
							provider = { "i", 44307 },	-- Diluted Cult Tonic
						}),
						objective(2, {	-- 0/1 Writhing Mass
							provider = { "i", 44304 },	-- Writhing Mass
						}),
						objective(3, {	-- 0/10 Tainted Essence
							provider = { "i", 44301 },	-- Tainted Essence
							crs = {
								32236,	-- Dark Subjugator
								32259,	-- Void Summoner
								32260,	-- Enslaved Minion
								32262,	-- Shadow Channeler
								32268,	-- Cult Taskmaster
								32276,	-- Cult Blackguard
								32279,	-- Vile Torturer
								32289,	-- Damned Apothecary
								32290,	-- Cult Alchemist
								32297,	-- Cult Researcher
								32349,	-- Cultist Shard Watcher
							},
						}),
						i(39134),	-- Bow of Regression
						i(39144),	-- Twisted Hooligan Whacker
						i(39143),	-- Writhing Mace
						i(39121),	-- Cultist's Cauldron Stirrer
						i(39138, {	-- Deadly Razordarts
							timeline = { REMOVED_5_0_4 },
						}),
					},
				}),
				q(13357, {	-- Retest Now (H) (daily)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13356,	-- Retest Now
					qg = 30825,	-- Chief Engineer Copperclaw
					races = HORDE_ONLY,
					isDaily = true,
					groups = {
						objective(1, {	-- 0/1 Writhing Mass Banished
							provider = { "i", 44307 },	-- Diluted Cult Tonic
						}),
						objective(2, {	-- 0/1 Writhing Mass
							provider = { "i", 44304 },	-- Writhing Mass
						}),
						objective(3, {	-- 0/10 Tainted Essence
							provider = { "i", 44301 },	-- Tainted Essence
							crs = {
								32236,	-- Dark Subjugator
								32259,	-- Void Summoner
								32260,	-- Enslaved Minion
								32262,	-- Shadow Channeler
								32268,	-- Cult Taskmaster
								32276,	-- Cult Blackguard
								32279,	-- Vile Torturer
								32289,	-- Damned Apothecary
								32290,	-- Cult Alchemist
								32297,	-- Cult Researcher
								32349,	-- Cultist Shard Watcher
							},
						}),
					},
				}),
				q(13392, {	-- Return to the Surface (A)
					sourceQuest = 13391,	-- Time to Hide
					qg = 31237,	-- Matthias Lehner
					coord = { 53.8, 86.9, ICECROWN },
					races = ALLIANCE_ONLY,
				}),
				q(13282, {	-- Return to the Surface (H)
					sourceQuest = 13275,	-- Time to Hide
					qg = 31237,	-- Matthias Lehner
					coord = { 53.8, 86.9, ICECROWN },
					races = HORDE_ONLY,
				}),
				q(13059, {	-- Revenge for the Vargul
					sourceQuest = 12999,	-- The Bone Witch
					qg = 30406,	-- Bethod Feigr
					coord = { 36.1, 33.0, ICECROWN },
					groups = {
						objective(1, {	-- 0/1 Challenge issued using Bethod's Sword
							provider = { "i", 42928 },	-- Bethod's Sword
						}),
						objective(2, {	-- 0/1 Thane Illskar slain
							provider = { "n", 30475 },	-- Thane Illskar
							coord = { 32.8, 38.0, ICECROWN },
						}),
						i(43862),	-- Mantle of the Underhalls
						i(43908),	-- Boots of the Fallen Thane
						i(43978),	-- Circlet of Suffering
						i(43943),	-- Gauntlets of the Holy Gladiator
						i(43924),	-- Illskar's Greatcloak
					},
				}),
				q(13406, {	-- Riding the Wavelength: The Bombardment
					sourceQuest = 13376,	-- Total Ohmage: The Valley of Lost Hope!
					qg = 32430,	-- Fringe Engineer Tezzla
					coord = { 54.0, 36.9, ICECROWN },
					timeline = { REMOVED_4_1_0 },
					races = HORDE_ONLY,
					isDaily = true,
					groups = {
						objective(1, {	-- 0/50 Bombardment Infantry slain
							provider = { "n", 32399 },	-- Bombardment Infantry
						}),
						objective(2, {	-- 0/10 Bombardment Captain slain
							provider = { "n", 32410 },	-- Bombardment Captain
						}),
						objective(3, {	-- 0/20 Gargoyle Ambusher slain
							provider = { "n", 32188 },	-- Gargoyle Ambusher
						}),
					},
				}),
				q(13008, {	-- Scourge Tactics
					sourceQuest = 13036,	-- Honor Above All Else
					qg = 30223,	-- Crusade Commander Entari
					coord = { 87.0, 75.8, ICECROWN },
				}),
				q(12847, {	-- Second Chances
					sourceQuest = 12840,	-- In Strict Confidence
					qg = 29344,	-- Lord-Commander Arete
					coord = { 19.5, 48.1, ICECROWN },
					qi = 40730,	-- Arete's Gate (PQI!)
					groups = {
						objective(1, {	-- 0/1 Archbishop Landgren slain
							provider = { "n", 29542 },	-- Archbishop Landgren
							coord = { 9.4, 47.0, ICECROWN },
						}),
					},
				}),
				q(13387, {	-- Securing the Perimeter
					sourceQuest = 13386,	-- Exploiting an Opening
					qg = 31444,	-- Captain Kendall
					coord = { 51.7, 86.6, ICECROWN },
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/10 Hulking Horror slain
							provider = { "n", 31411 },	-- Hulking Horror
							coord = { 53.8, 90.2, ICECROWN },
						}),
						i(38737),	-- Shock-Proof Head Protector
						i(39036),	-- Hulking Horror Tunic
						i(39070),	-- Gloves of the Mad Bomber
						i(39102),	-- Icewalker's Spikes
					},
				}),
				q(13172, {	-- Seeds of Chaos
					sourceQuests = {
						13169,	-- An Undead's Best Friend
						13171,	-- From Whence They Came
						13170,	-- Honor is for the Weak
					},
					qg = 30946,	-- Keritose Bloodblade
					coord = { 44.0, 24.5, ICECROWN },
					groups = {
						i(43872),	-- Weeping Mantle
						i(43905),	-- Fur-Lined Helm
						i(43976),	-- Chain Gloves of the Quarry
						i(43941),	-- Grimy Saronite Pauldrons
						i(43923),	-- Bloodblade
					},
				}),
				q(13388, {	-- Set it Off!
					sourceQuest = 13387,	-- Securing the Perimeter
					qg = 31444,	-- Captain Kendall
					coord = { 51.7, 86.6, ICECROWN },
					races = ALLIANCE_ONLY,
				}),
				q(12943, {	-- Shadow Vault Decree
					sourceQuest = 12939,	-- Honor Challenge
					qg = 30002,	-- Duke Lankral
					coord = { 44.6, 20.3, ICECROWN },
					qi = 41776,	-- Shadow Vault Decree (PQI!)
					groups = {
						objective(1, {	-- 0/1 Thane Ufrang the Mighty slain
							provider = { "n", 29919 },	-- Thane Ufrang the Mighty
							coord = { 40.2, 23.8, ICECROWN },
						}),
						i(43945),	-- Blackened Breastplate of the Vault
						i(43912),	-- Vest of Jotunheim
						i(43980),	-- Thane's Restraints
						i(43857),	-- Duke Lankral's Velvet Slippers
					},
				}),
				q(13339, {	-- Shatter the Shards (A)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13335,	-- Before the Gate of Horror
					qg = 29799,	-- Thassarian
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/1 Broken Shard of Horror
							providers = {
								{ "i", 44319 },	-- Broken Shard of Horror
								{ "o", 193767 },	-- Shard of Horror
							},
						}),
						objective(2, {	-- 0/1 Broken Shard of Despair
							providers = {
								{ "i", 44320 },	-- Broken Shard of Despair
								{ "o", 193792 },	-- Shard of Despair
							},
						}),
						objective(3, {	-- 0/1 Broken Shard of Suffering
							providers = {
								{ "i", 44321 },	-- Broken Shard of Suffering
								{ "o", 193793 },	-- Shard of Suffering
							},
						}),
					},
				}),
				q(13328, {	-- Shatter the Shards (H)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13329,	-- Before the Gate of Horror
					qg = 29795,	-- Koltira Deathweaver
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/1 Broken Shard of Horror
							providers = {
								{ "i", 44319 },	-- Broken Shard of Horror
								{ "o", 193767 },	-- Shard of Horror
							},
						}),
						objective(2, {	-- 0/1 Broken Shard of Despair
							providers = {
								{ "i", 44320 },	-- Broken Shard of Despair
								{ "o", 193792 },	-- Shard of Despair
							},
						}),
						objective(3, {	-- 0/1 Broken Shard of Suffering
							providers = {
								{ "i", 44321 },	-- Broken Shard of Suffering
								{ "o", 193793 },	-- Shard of Suffering
							},
						}),
					},
				}),
				q(13069, {	-- Shoot 'Em Up
					sourceQuest = 12982,	-- Ebon Blade Prisoners
					qg = 30074,	-- The Leaper
					coord = { 43.5, 25.1, ICECROWN },
					maxReputation = { FACTION_EBON_BLADE, EXALTED },
					isDaily = true,
				}),
				q(13397, {	-- Sindragosa's Fall
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13396,	-- Futility
					qg = 29799,	-- Thassarian
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/5 Wyrm Reanimator slain
							provider = { "n", 31731 },	-- Wyrm Reanimator
							coord = { 73.4, 43.2, ICECROWN },
						}),
						objective(2, {	-- 0/8 Cultist Corrupter slain
							provider = { "n", 31738 },	-- Cultist Corrupter
							coord = { 69.4, 37.8, ICECROWN },
						}),
						objective(3, {	-- 0/3 Vrykul Necrolord slain
							provider = { "n", 31783 },	-- Vrykul Necrolord
							coord = { 71.2, 38.4, ICECROWN },
						}),
						i(39115),	-- Axe of Bloodstained Ice
						i(39135),	-- Wyrmstalker's Bow
						i(39136),	-- Reanimator's Hacker
						i(39130),	-- Corrupter's Shanker
						i(39133),	-- Necrolord's Sacrificial Dagger
					},
				}),
				q(13300, {	-- Slaves to Saronite (A)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13225,	-- The Skybreaker
					qg = 31259,	-- Absalan the Pious
					maxReputation = { FACTION_ARGENT_CRUSADE, EXALTED },
					races = ALLIANCE_ONLY,
					isDaily = true,
				}),
				q(13302, {	-- Slaves to Saronite (H)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13224,	-- Orgrim's Hammer
					qg = 31261,	-- Brother Keltan
					maxReputation = { FACTION_ARGENT_CRUSADE, EXALTED },
					races = HORDE_ONLY,
					isDaily = true,
				}),
				q(13315, {	-- Sneak Preview (A)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13288,	-- That's Abominable!
					qg = 29799,	-- Thassarian
					races = ALLIANCE_ONLY,
				}),
				q(13351, {	-- Sneak Preview (H)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13264,	-- That's Abominable!
					qg = 29795,	-- Koltira Deathweaver
					races = HORDE_ONLY,
				}),
				q(13134, {	-- Spill Their Blood
					sourceQuests = {
						13120,	-- Death's Gaze
						13119,	-- Destroying the Altars
					},
					qg = 30631,	-- Darkrider Arly
					coord = { 35.3, 66.3, ICECROWN },
					groups = {
						objective(1, {	-- 0/5 Blood Orbs shattered
							provider = { "o", 192933 },	-- Blood Orb
							coord = { 33.9, 69.9, ICECROWN },
						}),
						objective(2, {	-- 0/5 Vats of Embalming Fluid destroyed
							provider = { "o", 192932 },	-- Embalming Fluid
							coord = { 32.1, 64.7, ICECROWN },
						}),
					},
				}),
				q(13160, {	-- Stunning View
					sourceQuest = 13145,	-- The Vile Hold
					qg = 30944,	-- Vereth the Cunning
					coord = { 54.1, 71.1, ICECROWN },
				}),
				q(13260, {	-- Takes One to Know One
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuests = {
						13230,	-- Avenge Me!
						13228,	-- The Broken Front
					},
					qg = 30824,	-- Sky-Reaver Korm Blackscar
					races = HORDE_ONLY,
				}),
				q(13288, {	-- That's Abominable! (A)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13287,	-- Poke and Prod
					qg = 29799,	-- Thassarian
					races = ALLIANCE_ONLY,
					qi = 43968,	-- Abomination Reanimation Kit (PQI!)
					groups = {
						objective(4, {	-- 0/1 Chilled Abomination Guts
							provider = { "i", 43966 },	-- Chilled Abomination Guts
							crs = {
								31140,	-- Hulking Abomination
								31152,	-- Undying Minion
								31155,	-- Malefic Necromancer
							},
						}),
						i(39814),	-- Slippers of the Broken Front
						i(39881),	-- Mantle of Reanimation
						i(39887),	-- Geist Stalker Leggings
						i(39888),	-- Scourgebane Pauldrons
					},
				}),
				q(13289, {	-- That's Abominable! (A) (daily)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13288,	-- That's Abominable!
					qg = 29799,	-- Thassarian
					timeline = { REMOVED_4_1_0 },
					races = ALLIANCE_ONLY,
					isDaily = true,
					-- NOTE:: Oddly enough, this doesn't exist for alliance despite the horde version being available
					qi = 43968,	-- Abomination Reanimation Kit (PQI!)
					groups = {
						objective(4, {	-- 0/1 Chilled Abomination Guts
							provider = { "i", 43966 },	-- Chilled Abomination Guts
							crs = {
								31140,	-- Hulking Abomination
								31152,	-- Undying Minion
								31155,	-- Malefic Necromancer
							},
						}),
					},
				}),
				q(13264, {	-- That's Abominable! (H)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13237,	-- Poke and Prod
					qg = 29795,	-- Koltira Deathweaver
					races = HORDE_ONLY,
					qi = 43968,	-- Abomination Reanimation Kit (PQI!)
					groups = {
						objective(4, {	-- 0/1 Chilled Abomination Guts
							provider = { "i", 43966 },	-- Chilled Abomination Guts
							crs = {
								31140,	-- Hulking Abomination
								31152,	-- Undying Minion
								31155,	-- Malefic Necromancer
							},
						}),
						i(39814),	-- Slippers of the Broken Front
						i(39881),	-- Mantle of Reanimation
						i(39887),	-- Geist Stalker Leggings
						i(39888),	-- Scourgebane Pauldrons
					},
				}),
				q(13276, {	-- That's Abominable! (H) (daily)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13264,	-- That's Abominable!
					qg = 29795,	-- Koltira Deathweaver
					races = HORDE_ONLY,
					isDaily = true,
					-- NOTE:: Oddly enough, this exists for horde despite the alliance version being unavailable
					qi = 43968,	-- Abomination Reanimation Kit (PQI!)
					groups = {
						objective(4, {	-- 0/1 Chilled Abomination Guts
							provider = { "i", 43966 },	-- Chilled Abomination Guts
							crs = {
								31140,	-- Hulking Abomination
								31152,	-- Undying Minion
								31155,	-- Malefic Necromancer
							},
						}),
					},
				}),
				q(12852, {	-- The Admiral Revealed
					sourceQuest = 12847,	-- Second Chances
					qg = 29560,	-- Lord-Commander Arete
					coord = { 9.5, 47.3, ICECROWN },
					groups = {
						i(44034),	-- Amulet of the Crusade
						i(44017),	-- Emeline's Locket
						i(44035),	-- Reinforced Titanium Neckguard
						i(44033),	-- The Severed Noose of Westwind
					},
				}),
				q(13125, {	-- The Air Stands Still
					sourceQuests = {
						13118,	-- The Purging Of Scourgeholme
						13122,	-- The Scourgestone
					},
					qg = 30596,	-- The Ebon Watcher
					coord = { 83.0, 72.9, ICECROWN },
					qi = 43206,	-- War Horn of Acherus (PQI!)
					groups = {
						objective(1, {	-- 0/1 Salranax the Flesh Render slain
							provider = { "n", 30829 },	-- Salranax the Flesh Render
							coord = { 77.4, 62.0, ICECROWN },
						}),
						objective(2, {	-- 0/1 Underking Talonox slain
							provider = { "n", 30830 },	-- Underking Talonox
							coord = { 76.6, 53.6, ICECROWN },
						}),
						objective(3, {	-- 0/1 High Priest Yath'amon slain
							provider = { "n", 30831 },	-- High Priest Yath'amon
							coord = { 79.8, 61.0, ICECROWN },
						}),
						i(43839),	-- Leiah's Footpads
						i(43840),	-- Sixen's Skullcap
						i(43830),	-- Cobalt's Shoulderguards
						i(43842),	-- Jayde's Reinforced Handguards
					},
				}),
				q(13091, {	-- The Art of Being a Water Terror
					sourceQuest = 13043,	-- The Sum is Greater than the Parts
					qg = 30232,	-- The Bone Witch
					coord = { 32.4, 42.9, ICECROWN },
					groups = {
						i(43863),	-- Pantaloons of the Water Magi
						i(43907),	-- Spear-Sisters Mantle
						i(43977),	-- Links of the Sleep-Watcher
						i(43942),	-- Jotunheim Shackles
					},
				}),
				q(13141, {	-- The Battle For Crusaders' Pinnacle
					sourceQuest = 13139,	-- Into The Frozen Heart of Northrend
					qg = 30677,	-- Highlord Tirion Fordring
					coord = { 86.0, 75.7, ICECROWN },
					groups = {
						objective(1, {	-- 0/1 Battle for Crusaders' Pinnacle
							provider = { "i", 43243 },	-- Blessed Banner of the Crusade
						}),
					},
				}),
				q(12999, {	-- The Bone Witch
					sourceQuest = 12955,	-- Eliminate the Competition
					qg = 30074,	-- The Leaper
					coord = { 43.4, 25.0, ICECROWN },
				}),
				q(13082, {	-- The Boon of A'dal
					sourceQuest = 13081,	-- The Will of the Naaru
					qg = 18481,	-- A'dal
					coord = { 53.9, 44.7, ICECROWN },
					maps = { SHATTRATH_CITY },
				}),
				q(13079, {	-- The Boon of Alexstrasza
					sourceQuest = 13078,	-- Dahlia's Tears
					qg = 26917,	-- Alexstrasza the Life-Binder
					coord = { 59.8, 54.7, DRAGONBLIGHT },
					qi = 43096,	-- The Breath of Alexstrasza (PQI!)
				}),
				q(13075, {	-- The Boon of Remulos
					sourceQuest = 13074,	-- Hope Within the Emerald Nightmare
					qg = 11832,	-- Keeper Remulos
					coord = { 36.2, 41.8, MOONGLADE },
					qi = 44790,	-- Emerald Acorn (PQI!)
				}),
				q(13231, {	-- The Broken Front (A)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13225,	-- The Skybreaker
					qg = 30344,	-- High Captain Justin Bartlett
					races = ALLIANCE_ONLY,
				}),
				q(13228, {	-- The Broken Front (H)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13224,	-- Orgrim's Hammer
					qg = 30824,	-- Sky-Reaver Korm Blackscar
					races = HORDE_ONLY,
				}),
				q(13157, {	-- The Crusaders' Pinnacle
					sourceQuest = 13141,	-- The Battle For Crusaders' Pinnacle
					qg = 30683,	-- Father Gustav
					coord = { 82.8, 72.7, ICECROWN },
					groups = {
						i(44019),	-- The Argent Skullcap
						i(44044),	-- Tirion's Headwrap
						i(44045),	-- Crusader's Coif
						i(44046),	-- The Argent Crown
						i(44040),	-- The Crusader's Resolution
					},
				}),
				q(12938, {	-- The Duke
					sourceQuests = {
						12898,	-- The Shadow Vault (alliance)
						12899,	-- The Shadow Vault (horde)
					},
					qg = 29343,	-- Baron Sliver
					coord = { 44.1, 24.7, ICECROWN },
				}),
				q(13164, {	-- The Fate of Bloodbane
					sourceQuests = {
						13163,	-- The Rider of Blood
						13162,	-- The Rider of Frost
						13161,	-- The Rider of the Unholy
					},
					qg = 30944,	-- Vereth the Cunning
					coord = { 54.1, 71.1, ICECROWN },
					groups = {
						objective(1, {	-- 0/1 Orbaz Bloodbane slain
							provider = { "n", 31283 },	-- Orbaz Bloodbane
							coord = { 54.4, 85.8, ICECROWN },
						}),
						i(44027),	-- Bloodbane Shroud
						i(44025),	-- Bloodbane Cloak
						i(44020),	-- Bloodbane's Fall
						i(44026),	-- Bloodbane's Resolve
					},
				}),
				q(13235, {	-- The Flesh Giant Champion
					sourceQuest = 13220,	-- Putting Olakin Back Together Again
					qg = 30631,	-- Darkrider Arly
					coord = { 35.3, 66.3, ICECROWN },
					groups = {
						objective(1, {	-- 0/1 Morbidus slain
							provider = { "n", 30698 },	-- Morbidus
							coord = { 29.8, 61.4, ICECROWN },
						}),
						i(44378),	-- Mantle of the Flesh Giant
						i(44379),	-- Shoulderpads of Fleshwerks
						i(44380),	-- Giant Champion's Spaulders
						i(44381),	-- Pauldrons of Morbidus
					},
				}),
				q(12839, {	-- The Grand (Admiral's) Plan
					description = MUST_BE_IN_INTELLIGENCE_GATHERING_TO_LOOT_THE_DESCRIPTION,
					sourceQuest = 12838,	-- Intelligence Gathering	-- NOTE: this isn't actually a sourceQuest, but you must have it to start this one
					qs = 40666,	-- Note from the Grand Admiral (QS!)
					coord = { 9.2, 41.0, ICECROWN },
				}),
				q(13338, {	-- The Guardians of Corp'rethar (A)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13335,	-- Before the Gate of Horror
					qg = 29799,	-- Thassarian
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/5 Harbinger of Horror slain
							provider = { "n", 32278 },	-- Harbinger of Horror
							coord = { 51.8, 62.6, ICECROWN },
						}),
						objective(2, {	-- 0/5 Corp'rethar Guardian slain
							provider = { "n", 32280 },	-- Corp'rethar Guardian
							coord = { 50.6, 64.6, ICECROWN },
						}),
					},
				}),
				q(13316, {	-- The Guardians of Corp'rethar (H)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13329,	-- Before the Gate of Horror
					qg = 29795,	-- Koltira Deathweaver
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/5 Harbinger of Horror slain
							provider = { "n", 32278 },	-- Harbinger of Horror
							coord = { 51.8, 62.6, ICECROWN },
						}),
						objective(2, {	-- 0/5 Corp'rethar Guardian slain
							provider = { "n", 32280 },	-- Corp'rethar Guardian
							coord = { 50.6, 64.6, ICECROWN },
						}),
					},
				}),
				q(13400, {	-- The Hunter and the Prince (A)
					sourceQuest = 13399,	-- Time for Answers
					qg = 32497,	-- Matthias Lehner
					coord = { 49.1, 73.1, ICECROWN },
					races = ALLIANCE_ONLY,
					groups = {
						i(38741),	-- Gloves of Tormented Recollection
						i(39040),	-- Gloves of Troubled Memory
						i(39066),	-- Leggings of the Turning Point
						i(39108),	-- Bloodstained Helmet
					},
				}),
				q(13361, {	-- The Hunter and the Prince (H)
					sourceQuest = 13360,	-- Time for Answers
					qg = 32497,	-- Matthias Lehner
					coord = { 49.1, 73.1, ICECROWN },
					races = HORDE_ONLY,
					groups = {
						i(38741),	-- Gloves of Tormented Recollection
						i(39040),	-- Gloves of Troubled Memory
						i(39066),	-- Leggings of the Turning Point
						i(39108),	-- Bloodstained Helmet
					},
				}),
				q(13337, {	-- The Ironwall Rampart (A)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13332,	-- Raise the Barricades
					qg = 29799,	-- Thassarian
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/1 Grimkor the Wicked slain
							provider = { "n", 32162 },	-- Grimkor the Wicked
							coord = { 45.4, 46.2, ICECROWN },
						}),
					},
				}),
				q(13312, {	-- The Ironwall Rampart (H)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13306,	-- Raise the Barricades
					qg = 29795,	-- Koltira Deathweaver
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/1 Grimkor the Wicked slain
							provider = { "n", 32162 },	-- Grimkor the Wicked
							coord = { 45.4, 46.2, ICECROWN },
						}),
					},
				}),
				q(13073, {	-- The Keeper's Favor
					sourceQuest = 13072,	-- A Hero Remains
					qg = 31044,	-- Highlord Tirion Fordring
					coord = { 79.7, 71.7, ICECROWN },
					maps = { MOONGLADE },
				}),
				q(13086, {	-- The Last Line Of Defense
					sourceQuest = 13070,	-- A Cold Front Approaches
					qg = 30657,	-- Siegemaster Fezzik
					coord = { 85.6, 76.0, ICECROWN },
					groups = {
						objective(2, {	-- 0/3 Frostbrood Destroyer slain
							provider = { "n", 30575 },	-- Frostbrood Destroyer
							coord = { 84.4, 76.4, ICECROWN },
						}),
						i(44013),	-- Cannoneer's Fuselighter
						i(44015),	-- Cannoneer's Morale
						i(44014),	-- Fezzik's Pocketwatch
					},
				}),
				q(13118, {	-- The Purging Of Scourgeholme
					sourceQuests = {
						13104,	-- Once More Unto The Breach, Hero (Non-DK)
						13105,	-- Once More Unto The Breach, Hero (DK)
					},
					qg = 30596,	-- The Ebon Watcher
					coord = { 83.0, 72.9, ICECROWN },
					groups = {
						objective(1, {	-- 0/3 Forgotten Depths High Priest slain
							provider = { "n", 30543 },	-- Forgotten Depths High Priest
							coord = { 79.4, 64.0, ICECROWN },
						}),
						objective(2, {	-- 0/3 Forgotten Depths Underking slain
							provider = { "n", 30541 },	-- Forgotten Depths Underking
							coord = { 80.4, 68.0, ICECROWN },
						}),
						objective(3, {	-- 0/8 Reanimated Crusader slain
							provider = { "n", 30202 },	-- Reanimated Crusader
							coord = { 80.4, 68.0, ICECROWN },
						}),
					},
				}),
				q(13110, {	-- The Restless Dead
					sourceQuests = {
						13104,	-- Once More Unto The Breach, Hero (Non-DK)
						13105,	-- Once More Unto The Breach, Hero (DK)
					},
					qg = 30683,	-- Father Gustav
					coord = { 82.8, 72.7, ICECROWN },
					groups = {
						objective(1, {	-- 0/10 Restless Soul Freed
							provider = { "i", 43153 },	-- Holy Water
						}),
						i(43833),	-- Blade of Echoes
						i(43832),	-- The Argent Resolve
						i(43835),	-- Hand of Gustav
						i(43834),	-- Staff of Redeemed Souls
					},
				}),
				q(13163, {	-- The Rider of Blood
					sourceQuests = {
						13146,	-- Generosity Abounds
						13147,	-- Matchmaker
						13160,	-- Stunning View
					},
					qg = 30944,	-- Vereth the Cunning
					coord = { 54.1, 71.1, ICECROWN },
					groups = {
						objective(1, {	-- 0/1 Baelok slain
							provider = { "n", 31159 },	-- Baelok
							coord = { 59.0, 71.6, ICECROWN },
						}),
						i(43877),	-- Blood-Forged Circle
						i(43896),	-- Grotesque Butcher's Pants
						i(43937),	-- Blood-Stalker's Cover
						i(43939),	-- Breastplate of Splattered Blood
					},
				}),
				q(13162, {	-- The Rider of Frost
					sourceQuests = {
						13146,	-- Generosity Abounds
						13147,	-- Matchmaker
						13160,	-- Stunning View
					},
					qg = 30944,	-- Vereth the Cunning
					coord = { 54.1, 71.1, ICECROWN },
					groups = {
						objective(1, {	-- 0/1 Sapph slain
							provider = { "n", 31161 },	-- Sapph
							coord = { 61.6, 68.6, ICECROWN },
						}),
						i(43899),	-- Sapph's Cleaver
						i(43897),	-- Frost Climber's Hatchet
						i(43898),	-- Icy Quick Edge
						i(43875),	-- Axe of the Cunning
					},
				}),
				q(13161, {	-- The Rider of the Unholy
					sourceQuests = {
						13146,	-- Generosity Abounds
						13147,	-- Matchmaker
						13160,	-- Stunning View
					},
					qg = 30944,	-- Vereth the Cunning
					coord = { 54.1, 71.1, ICECROWN },
					groups = {
						objective(1, {	-- 0/1 Rokir slain
							provider = { "n", 31160 },	-- Rokir
							coord = { 56.2, 80.0, ICECROWN },
						}),
						i(43904),	-- Discarded Slaughterhouse Gloves
						i(43948),	-- Blood-Encrusted Boots
						i(43940),	-- Plated Legs of the Unholy
						i(43873),	-- Frail Bone Wand
					},
				}),
				q(13140, {	-- The Runesmiths of Malykriss
					sourceQuest = 13136,	-- Jagged Shards
					qg = 30708,	-- Crusader Olakin Sainrith
					coord = { 35.4, 66.4, ICECROWN },
					groups = {
						objective(1, {	-- 0/5 Runed Saronite Plate
							provider = { "i", 43291 },	-- Runed Saronite Plate
							crs = {
								30921,	-- Skeletal Runesmith
								30922,	-- Umbral Brute
								31321,	-- Skeletal Runesmith
							},
						}),
					},
				}),
				q(13122, {	-- The Scourgestone
					sourceQuests = {
						13104,	-- Once More Unto The Breach, Hero (Non-DK)
						13105,	-- Once More Unto The Breach, Hero (DK)
					},
					qg = 30596,	-- The Ebon Watcher
					coord = { 83.0, 72.9, ICECROWN },
					groups = {
						objective(1, {	-- 0/15 Scourgestone
							provider = { "i", 43169 },	-- Scourgestone
							crs = {
								30202,	-- Reanimated Crusader
								30482,	-- Wrathstrike Gargoyle
								30541,	-- Forgotten Depths Underking
								30543,	-- Forgotten Depths High Priest
								30829,	-- Salranax the Flesh Render
							},
						}),
					},
				}),
				q(12898, {	-- The Shadow Vault (A)
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 12896,	-- If He Cannot Be Turned
					qg = 29799,	-- Thassarian
					races = ALLIANCE_ONLY,
					groups = {
						i(43838),	-- Chuchu's Tiny Box of Horrors
						i(43837),	-- Softly Glowing Orb
						i(43836),	-- Thorny Rose Brooch
					},
				}),
				q(12899, {	-- The Shadow Vault (H)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 12897,	-- If He Cannot Be Turned
					qg = 29795,	-- Koltira Deathweaver
					races = HORDE_ONLY,
					groups = {
						i(43838),	-- Chuchu's Tiny Box of Horrors
						i(43837),	-- Softly Glowing Orb
						i(43836),	-- Thorny Rose Brooch
					},
				}),
				q(13225, {	-- The Skybreaker
					sourceQuest = 13157,	-- The Crusaders' Pinnacle
					qg = 31241,	-- Marshal Ivalius
					coord = { 79.3, 72.8, ICECROWN },
					races = ALLIANCE_ONLY,
				}),
				q(13292, {	-- The Solution Solution
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13291,	-- Borrowed Technology
					qg = 30345,	-- Chief Engineer Boltwrench
					races = ALLIANCE_ONLY,
					isDaily = true,
					groups = {
						objective(1, {	-- 0/3 Frostbrood Skytalons Destroyed
							provider = { "i", 44048 },	-- Smuggled Solution
						}),
						objective(2, {	-- 0/3 Pile of Bones
							providers = {
								{ "i", 43609 },	-- Pile of Bones
								{ "o", 193199 },	-- Pile of Bones
								{ "o", 179914 },	-- Pile of Bones
							},
						}),
						objective(3, {	-- 0/3 Abandoned Armor
							providers = {
								{ "i", 43616 },	-- Abandoned Armor
								{ "o", 193201 },	-- Abandoned Armor
							},
						}),
						objective(4, {	-- 0/3 Abandoned Helm
							providers = {
								{ "i", 43610 },	-- Abandoned Helm
								{ "o", 193200 },	-- Abandoned Helm
							},
						}),
					},
				}),
				q(13130, {	-- The Stone That Started A Revolution
					sourceQuests = {
						13104,	-- Once More Unto The Breach, Hero (Non-DK)
						13105,	-- Once More Unto The Breach, Hero (DK)
					},
					qg = 30686,	-- Crusade Architect Silas
					coord = { 83.0, 73.0, ICECROWN },
					maps = { CRYSTALSONG_FOREST },
					groups = {
						objective(1, {	-- 0/10 Crystalline Heartwood
							providers = {
								{ "i", 43217 },	-- Crystalline Heartwood
								{ "o", 192908 },	-- Crystalline Heartwood
							},
						}),
						objective(2, {	-- 0/10 Ancient Elven Masonry
							providers = {
								{ "i", 43218 },	-- Ancient Elven Masonry
								{ "o", 192911 },	-- Ancient Elven Masonry
								{ "o", 192912 },	-- Ancient Elven Masonry
								{ "o", 192910 },	-- Ancient Elven Masonry
								{ "o", 192909 },	-- Ancient Elven Masonry
							},
						}),
						i(43855),	-- Adepts Wristwraps
						i(43914),	-- Girdle of Reprieve
						i(43982),	-- Architect's Spaulders
						i(43947),	-- Stability Girdle
					},
				}),
				q(12807, {	-- The Story Thus Far...
					sourceQuest = 12806,	-- To the Rise with all Due haste!
					qg = 29344,	-- Lord-Commander Arete
					coord = { 19.5, 48.1, ICECROWN },
				}),
				q(13043, {	-- The Sum is Greater than the Parts
					sourceQuest = 12999,	-- The Bone Witch
					qs = 42772,	-- Dr. Terrible's "Building a Better Flesh Giant" (QS!)
					coord = { 34.0, 36.3, ICECROWN },
					cr = 30409,	-- Apprentice Osterkilgr
					groups = {
						objective(1, {	-- 0/1 Dr. Terrible slain
							provider = { "n", 30404 },	-- Dr. Terrible
							coord = { 33.4, 33.2, ICECROWN },
						}),
						i(43861),	-- Bone Witch's Drape
						i(43909),	-- Belt of Njorndar
						i(43979),	-- Glaciel Ranger's Leggings
						i(43944),	-- Rings of Nergeld
					},
				}),
				q(13077, {	-- The Touch of an Aspect
					sourceQuest = 13076,	-- Time Yet Remains
					qg = 31044,	-- Highlord Tirion Fordring
					coord = { 79.7, 71.7, ICECROWN },
				}),
				q(13145, {	-- The Vile Hold
					sourceQuest = 13143,	-- New Recruit
					qg = 30944,	-- Vereth the Cunning
					coord = { 54.1, 71.1, ICECROWN },
					groups = {
						i(43866),	-- Lithe Stalker's Cord
						i(43906),	-- Cunning Leather Tunic
						i(43934),	-- Enchanted Bracelets of the Scout
						i(43845),	-- Legplates of Dominion
					},
				}),
				q(13081, {	-- The Will of the Naaru
					sourceQuest = 13080,	-- Hope Yet Remains
					qg = 31044,	-- Highlord Tirion Fordring
					coord = { 79.7, 71.7, ICECROWN },
				}),
				q(13121, {	-- Through the Eye
					sourceQuest = 13091,	-- The Art of Being a Water Terror
					qg = 30232,	-- The Bone Witch
					coord = { 32.5, 42.9, ICECROWN },
				}),
				q(13399, {	-- Time for Answers (A)
					sourceQuest = 13398,	-- Where Dragons Fell
					qg = 32423,	-- Matthias Lehner
					coord = { 71.5, 37.6, ICECROWN },
					races = ALLIANCE_ONLY,
				}),
				q(13360, {	-- Time for Answers (H)
					sourceQuest = 13359,	-- Where Dragons Fell
					qg = 32423,	-- Matthias Lehner
					coord = { 71.5, 37.6, ICECROWN },
					races = HORDE_ONLY,
				}),
				q(13391, {	-- Time to Hide (A)
					sourceQuest = 13390,	-- A Voice in the Dark
					qg = 31237,	-- Matthias Lehner
					coord = { 53.8, 86.9, ICECROWN },
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/3 Faceless One's Blood
							provider = { "i", 44001 },	-- Faceless One's Blood
							cr = 31691,	-- Faceless Lurker
						}),
						i(43885),	-- Scourgehammer
						i(43918),	-- Shooter's Glory
						i(43915),	-- Pilot's Knife
						i(43916),	-- Mace of the Final Command
						i(43888),	-- Blunt Brainwasher
						i(43917),	-- Ritualist's Bloodletter
					},
				}),
				q(13275, {	-- Time to Hide (H)
					sourceQuest = 13271,	-- A Voice in the Dark
					qg = 31237,	-- Matthias Lehner
					coord = { 53.8, 86.9, ICECROWN },
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/3 Faceless One's Blood
							provider = { "i", 44001 },	-- Faceless One's Blood
							cr = 31691,	-- Faceless Lurker
						}),
						i(43885),	-- Scourgehammer
						i(43918),	-- Shooter's Glory
						i(43915),	-- Pilot's Knife
						i(43916),	-- Mace of the Final Command
						i(43888),	-- Blunt Brainwasher
						i(43917),	-- Ritualist's Bloodletter
					},
				}),
				q(13076, {	-- Time Yet Remains
					sourceQuest = 13075,	-- The Boon of Remulos
					qg = 30562,	-- Crusader Bridenbrad
					coord = { 79.8, 30.8, ICECROWN },
				}),
				q(13403, {	-- Tirion's Gambit (A)
					sourceQuest = 13402,	-- Tirion's Help
					qg = 31044,	-- Highlord Tirion Fordring
					coord = { 79.7, 71.7, ICECROWN },
					races = ALLIANCE_ONLY,
					groups = {
						objective(2, {	-- 0/1 Cultist Acolyte's Hood
							provider = { "i", 44784 },	-- Cultist Acolyte's Hood
							coord = { 45.2, 78.4, ICECROWN },
							cr = 32507,	-- Cultist Acolyte
						}),
						i(44745),	-- Blade of the Empty Void
						i(44746),	-- Knife of the Tarnished Soul
						i(44747),	-- Hammer of Wrenching Change
						i(44748),	-- Stave of Youthful Sorrow
					},
				}),
				q(13364, {	-- Tirion's Gambit (H)
					sourceQuest = 13363,	-- Argent Aid
					qg = 31044,	-- Highlord Tirion Fordring
					coord = { 79.7, 71.7, ICECROWN },
					races = HORDE_ONLY,
					groups = {
						objective(2, {	-- 0/1 Cultist Acolyte's Hood
							provider = { "i", 44784 },	-- Cultist Acolyte's Hood
							coord = { 45.2, 78.4, ICECROWN },
							cr = 32507,	-- Cultist Acolyte
						}),
						i(44745),	-- Blade of the Empty Void
						i(44747),	-- Hammer of Wrenching Change
						i(44746),	-- Knife of the Tarnished Soul
						i(44748),	-- Stave of Youthful Sorrow
					},
				}),
				q(13402, {	-- Tirion's Help
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13401,	-- Knowledge is a Terrible Burden
					qg = 29799,	-- Thassarian
					races = ALLIANCE_ONLY,
				}),
				q(12806, {	-- To the Rise with all Due Haste!
					sourceQuest = 12982,	-- Ebon Blade Prisoners
					qg = 29343,	-- Baron Sliver
					coord = { 42.8, 24.9, ICECROWN },
					isBreadcrumb = true,
				}),
				q(13376, {	-- Total Ohmage: The Valley of Lost Hope!
					sourceQuest = 13374,	-- Amped for Revolt!
					qg = 32430,	-- Fringe Engineer Tezzla
					coord = { 54.0, 36.9, ICECROWN },
					timeline = { REMOVED_4_1_0 },
					races = HORDE_ONLY,
					isDaily = true,
					groups = {
						objective(1, {	-- 0/50 Bombardment Infantry slain
							provider = { "n", 32399 },	-- Bombardment Infantry
						}),
						objective(2, {	-- 0/20 Gargoyle Ambusher slain
							provider = { "n", 32188 },	-- Gargoyle Ambusher
						}),
						objective(3, {	-- 0/12 Scourge War Machine slain
							provider = { "n", 32154 },	-- Scourge War Machine
						}),
						objective(4, {	-- 0/12 Frostbrood Sentry slain
							provider = { "n", 31721 },	-- Frostbrood Sentry
						}),
					},
				}),
				q(13085, {	-- Vaelen Has Returned
					sourceQuest = 12951,	-- Let the Baron Know
					qg = 29343,	-- Baron Sliver
					coord = { 42.8, 25.0, ICECROWN },
					isBreadcrumb = true,
				}),
				q(13084, {	-- Vandalizing Jotunheim
					sourceQuest = 12951,	-- Let the Baron Know
					qg = 30002,	-- Duke Lankral
					coord = { 44.6, 20.4, ICECROWN },
					groups = {
						objective(1, {	-- 0/10 Vrykul banners burned
							provider = { "o", 191820 },	-- Vrykul Banner
							coord = { 32.1, 29.4, ICECROWN },
						}),
					},
				}),
				q(13155, {	-- Vereth the Cunning
					sourceQuests = {
						13174,	-- Amidst the Confusion
						13172,	-- Seeds of Chaos
					},
					qg = 30946,	-- Keritose Bloodblade
					coord = { 44.0, 24.5, ICECROWN },
				}),
				q(13071, {	-- Vile Like Fire!
					sourceQuest = 12992,	-- Crush Dem Vrykuls!
					qg = 30216,	-- Vile
					coord = { 42.9, 25.5, ICECROWN },
					maxReputation = { FACTION_EBON_BLADE, EXALTED },
					isDaily = true,
				}),
				q(13239, {	-- Volatility
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13238,	-- Sky-Reaver Korm Blackscar
					qg = 30825,	-- Chief Engineer Copperclaw
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/3 Field Tests Conducted
							provider = { "i", 43608 },	-- Copperclaw's Volatile Oil
						}),
						objective(2, {	-- 0/3 Abandoned Armor
							providers = {
								{ "i", 43616 },	-- Abandoned Armor
								{ "o", 193201 },	-- Abandoned Armor
							},
						}),
						objective(3, {	-- 0/3 Abandoned Helm
							providers = {
								{ "i", 43610 },	-- Abandoned Helm
								{ "o", 193200 },	-- Abandoned Helm
							},
						}),
						objective(4, {	-- 0/3 Pile of Bones
							providers = {
								{ "i", 43609 },	-- Pile of Bones
								{ "o", 193199 },	-- Pile of Bones
								{ "o", 179914 },	-- Pile of Bones
							},
						}),
						i(38736),	-- Smuggler's Bracers
						i(39035),	-- Glacier-Walker's Mukluks
						i(39065),	-- Skycaptain's Belt
						i(39100),	-- Plated Bracelet of the Skies
					},
				}),
				q(13261, {	-- Volatility (daily)
					description = ON_ORGRIMS_HAMMER_DESCRIPTION,
					sourceQuest = 13239,	-- Volatility
					qg = 30825,	-- Chief Engineer Copperclaw
					races = HORDE_ONLY,
					isDaily = true,
					groups = {
						objective(1, {	-- 0/3 Field Tests Conducted
							provider = { "i", 43608 },	-- Copperclaw's Volatile Oil
						}),
						objective(2, {	-- 0/3 Abandoned Helm
							providers = {
								{ "i", 43610 },	-- Abandoned Helm
								{ "o", 193200 },	-- Abandoned Helm
							},
						}),
						objective(3, {	-- 0/3 Abandoned Armor
							providers = {
								{ "i", 43616 },	-- Abandoned Armor
								{ "o", 193201 },	-- Abandoned Armor
							},
						}),
						objective(4, {	-- 0/3 Pile of Bones
							providers = {
								{ "i", 43609 },	-- Pile of Bones
								{ "o", 193199 },	-- Pile of Bones
								{ "o", 179914 },	-- Pile of Bones
							},
						}),
					},
				}),
				warchiefscommand(q(49537, {	-- Warchief's Command: Icecrown!
					timeline = { ADDED_7_3_5 },
					races = HORDE_ONLY,
					isBreadcrumb = true,
				})),
				q(13381, {	-- Watts My Target
					qg = 32444,	-- Kibli Killohertz
					coord = { 54.0, 42.8, ICECROWN },
					timeline = { CREATED_3_3_0 },	-- This wasn't seen in Wrath Classic.
					races = ALLIANCE_ONLY,
					groups = {
						objective(2, {	-- 0/20 Gargoyle Ambusher slain
							provider = { "n", 32188 },	-- Gargoyle Ambusher
						}),
						objective(3, {	-- 0/10 Scourge War Machine slain
							provider = { "n", 32154 },	-- Scourge War Machine
						}),
						objective(4, {	-- 0/10 Frostbrood Sentry slain
							provider = { "n", 31721 },	-- Frostbrood Sentry
						}),
					},
				}),
				q(13117, {	-- Where Are They Coming From?
					sourceQuests = {
						13106,	-- Blackwatch
						12899,	-- The Shadow Vault
					},
					qg = 30631,	-- Darkrider Arly
					coord = { 35.3, 66.3, ICECROWN },
					groups = {
						objective(1, {	-- 0/1 Summoning Altar investigated
							provider = { "o", 192858 },	-- Summoning Altar
							coord = { 37.9, 70.8, ICECROWN },
						}),
					},
				}),
				q(13398, {	-- Where Dragons Fell (A)
					sourceQuest = 13396,	-- Futility
					qg = 32423,	-- Matthias Lehner
					coord = { 71.5, 37.6, ICECROWN },
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/6 Whelp Bone Dust
							provider = { "i", 44631 },	-- Whelp Bone Dust
							crs = {
								31718,	-- Frostbrood Whelp
								31738,	-- Cultist Corrupter
								31783,	-- Vrykul Necrolord
							},
						}),
					},
				}),
				q(13359, {	-- Where Dragons Fell (H)
					sourceQuest = 13348,	-- Futility
					qg = 32423,	-- Matthias Lehner
					coord = { 71.5, 37.6, ICECROWN },
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/6 Whelp Bone Dust
							provider = { "i", 44631 },	-- Whelp Bone Dust
							crs = {
								31718,	-- Frostbrood Whelp
								31738,	-- Cultist Corrupter
								31783,	-- Vrykul Necrolord
							},
						}),
					},
				}),
				q(12814, {	-- You'll Need a Gryphon
					sourceQuest = 12810,	-- Blood in the Water
					qg = 29344,	-- Lord-Commander Arete
					coord = { 19.5, 48.1, ICECROWN },
					groups = {
						objective(2, {	-- 0/1 Onslaught Gryphon Reins
							provider = { "i", 40970 },	-- Onslaught Gryphon Reins
							coord = { 10.4, 44.2, ICECROWN },
							cr = 29333,	-- Onslaught Gryphon Rider
						}),
						i(43879),	-- Gryphon Rider's Bracers
						i(43894),	-- Gryphon Hide Moccasins
						i(43933),	-- Gauntlets of Urgency
						i(43846),	-- Helmet of the Dedicated
					},
				}),
				q(13290, {	-- Your Attention, Please
					description = ON_THE_SKYBREAKER_DESCRIPTION,
					sourceQuest = 13231,	-- The Broken Front
					qg = 30344,	-- High Captain Justin Bartlett
					races = ALLIANCE_ONLY,
				}),
			}),
			n(RARES, {
				n(32501, {	-- High Thane Jorfus
					coords = {
						{ 32.0, 69.8, ICECROWN },
						{ 48.6, 80.2, ICECROWN },
						{ 71.8, 37.8, ICECROWN },
					},
					groups = {
						i(44695),	-- Corroded Faceguard
					},
				}),
				n(32495, {	-- Hildana Deathstealer
					coords = {
						{ 31.4, 39.6, ICECROWN },
						{ 56.0, 53.2, ICECROWN },
						{ 59.6, 59.2, ICECROWN },
					},
					groups = {
						i(44697),	-- Val'kyr Vestments
					},
				}),
				n(32487, {	-- Putridus the Ancient
					coords = {
						{ 69.0, 67.2, ICECROWN },
						{ 67.4, 58.0, ICECROWN },
						{ 64.4, 45.8, ICECROWN },
						{ 54.0, 41.2, ICECROWN },
						{ 49.0, 42.8, ICECROWN },
						{ 45.4, 49.8, ICECROWN },
						{ 43.8, 57.8, ICECROWN },
						{ 46.8, 65.2, ICECROWN },
					},
					groups = {
						i(44696),	-- Giant's Toewrap
					},
				}),
			}),
			n(VENDORS, {
				n(32538, {	-- Duchess Mynx <Ebon Blade Quartermaster>
					coord = { 43.4, 20.6, ICECROWN },
					groups = bubbleDownClassicRep(FACTION_EBON_BLADE, {
						{		-- Neutral
						}, {	-- Friendly
							i(41562),	-- Design: Deadly Huge Citrine (RECIPE!)
							i(43155),	-- Tabard of the Ebon Blade
						}, {	-- Honored
							i(44138, {	-- Arcanum of Toxic Warding
								timeline = { REMOVED_5_0_4 },
								filterID = CONSUMABLES,
							}),
							i(44242),	-- Dark Soldier Cape
							i(44512, {	-- Pattern: Nerubian Reinforced Quiver (RECIPE!)
								timeline = { REMOVED_4_0_1 },
							}),
							i(44243),	-- Toxin-Tempered Sabatons
							i(44241),	-- Unholy Persuader
						}, {	-- Revered
							i(44149, {	-- Arcanum of Torment
								timeline = { REMOVED_5_0_4 },
								filterID = CONSUMABLES,
							}),
							i(41721),	-- Design: Deadly Monarch Topaz [CATA+] / Design: Wicked Monarch Topaz [WRATH] (RECIPE!)
							i(42183),	-- Pattern: Abyssal Bag (RECIPE!)
							i(44250),	-- Reaper of Dark Souls
							i(44249),	-- Runeblade of Demonstrable Power
							i(44257),	-- Spaulders of the Black Arrow
							i(44256),	-- Sterile Flesh-Handling Gloves
							i(44258),	-- Wound-Binder Wristguards
						}, {	-- Exalted
							i(44302),	-- Belt of Dark Mending
							i(44303),	-- Darkheart Chestguard
							i(44306),	-- Death-Inured Sabatons
							i(41725),	-- Design: Timeless Twilight Opal [CATA+] / Design: Glowing Twilight Opal [WRATH] (RECIPE!)
							i(44305),	-- Kilt of Dark Mercy
						},
					}),
				}),
				n(30067, {	-- Initiate Claget <Blades>
					coord = { 20.4, 47.8, ICECROWN },
					groups = {
						i(40005),	-- Forsaken Blade
						i(40004),	-- Forsaken Greatsword
						i(40006),	-- Forsaken Sword
						i(40007, {	-- Forsaken Throwing Knife
							timeline = { REMOVED_5_0_4 },
						}),
					},
				}),
				n(30431, {	-- Veteran Crusader Aliocha Segard <Argent Crusade Quartermaster>
					coord = { 87.6, 75.6, ICECROWN },
					groups = bubbleDownClassicRep(FACTION_ARGENT_CRUSADE, {
						{		-- Neutral
						}, {	-- Friendly
							i(43154),	-- Tabard of the Argent Crusade
						}, {	-- Honored
							i(44139, {	-- Arcanum of the Fleeing Shadow
								timeline = { REMOVED_5_0_4 },
								filterID = CONSUMABLES,
							}),
							i(44216),	-- Cloak of Holy Extermination
							i(44240),	-- Special Issue Legplates
							i(44239),	-- Standard Issue Legplates
						}, {	-- Revered
							i(44150, {	-- Arcanum of the Stalwart Protector
								timeline = { REMOVED_5_0_4 },
								filterID = CONSUMABLES,
							}),
							i(44244),	-- Argent Skeleton Crusher
							i(44248),	-- Battle Mender's Helm
							i(41726),	-- Design: Guardian's Twilight Opal (RECIPE!)
							i(44247),	-- Fang-Deflecting Faceguard
							i(44214),	-- Purifying Torch
							i(44245),	-- Zombie Sweeper Shotgun
						}, {	-- Exalted
							i(44297),	-- Boots of the Neverending Path
							i(44296),	-- Helm of Purified Thoughts
							i(42187),	-- Pattern: Brilliant Spellthread (RECIPE!)
							i(44295),	-- Polished Regimental Hauberk
							i(44283),	-- Signet of Hopeful Light
						},
					}),
				}),
			}),
			n(ZONE_DROPS, {
				-- #if AFTER SL
				i(50379),	-- Battered Hilt (Alliance) - These are dropping zone-wide during Shadowlands Prepatch Event; remains to be seen whether they will permanently drop from here.
				i(50380),	-- Battered Hilt (Horde)
				-- #endif
				i(37330, {	-- Formula: Enchant Cloak - Superior Arcane Resistance (RECIPE!)
					timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					crs = {
						32297,	-- Cult Researcher
						31702,	-- Frostbrood Spawn
					},
				}),
				i(37331, {	-- Formula: Enchant Cloak - Superior Fire Resistance (RECIPE!)
					timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					crs = {
						31321,	-- Skeletal Runesmith
						30921,	-- Skeletal Runesmith
					},
				}),
				i(37332, {	-- Formula: Enchant Cloak - Superior Frost Resistance (RECIPE!)
					timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					cr = 32289,	-- Damned Apothecary
				}),
				i(37333, {	-- Formula: Enchant Cloak - Superior Nature Resistance (RECIPE!)
					timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					cr = 32290,	-- Cult Alchemist
				}),
				i(37334, {	-- Formula: Enchant Cloak - Superior Shadow Resistance (RECIPE!)
					timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					cr = 32349,	-- Cultist Shard Watcher
				}),
				i(44563, {	-- Pattern: Fur Lining - Arcane Resist (RECIPE!)
					timeline = { ADDED_3_0_3, REMOVED_5_0_4 },
					crs = {
						32297,	-- Cult Researcher
						31702,	-- Frostbrood Spawn
					},
				}),
				i(44559, {	-- Pattern: Fur Lining - Fire Resist (RECIPE!)
					timeline = { ADDED_3_0_3, REMOVED_5_0_4 },
					crs = {
						31321,	-- Skeletal Runesmith
						30921,	-- Skeletal Runesmith
					},
				}),
				i(44560, {	-- Pattern: Fur Lining - Frost Resist (RECIPE!)
					timeline = { ADDED_3_0_3, REMOVED_5_0_4 },
					cr = 32289,	-- Damned Apothecary
				}),
				i(44562, {	-- Pattern: Fur Lining - Nature Resist (RECIPE!)
					timeline = { ADDED_3_0_3, REMOVED_5_0_4 },
					cr = 32290,	-- Cult Alchemist <Cult of the Damned>
				}),
				i(44561, {	-- Pattern: Fur Lining - Shadow Resist (RECIPE!)
					timeline = { ADDED_3_0_3, REMOVED_5_0_4 },
					cr = 32349,	-- Cultist Shard Watcher
				}),
				i(44564, {	-- Recipe: Mighty Arcane Protection Potion (RECIPE!)
					coord = { 50.1, 31.8, ICECROWN },
					crs = {
						32297,	-- Cult Researcher
						31702,	-- Frostbrood Spawn
					},
				}),
				i(44565, {	-- Recipe: Mighty Fire Protection Potion (RECIPE!)
					coord = { 58.5, 73.1, ICECROWN },
					crs = {
						31321,	-- Skeletal Runesmith
						30921,	-- Skeletal Runesmith
						31320,	-- Umbral Brute
						30922,	-- Umbral Brute
					},
				}),
				i(44566, {	-- Recipe: Mighty Frost Protection Potion (RECIPE!)
					coord = { 52.1, 32.0, ICECROWN },
					cr = 32289,	-- Damned Apothecary
				}),
				i(44567, {	-- Recipe: Mighty Nature Protection Potion (RECIPE!)
					coord = { 50.1, 31.8, ICECROWN },
					cr = 32290,	-- Cult Alchemist <Cult of the Damned>
				}),
				i(44568, {	-- Recipe: Mighty Shadow Protection Potion (RECIPE!)
					coord = { 48.0, 67.8, ICECROWN },
					cr = 32349,	-- Cultist Shard Watcher
				}),
				i(43089),	-- Vrykul Bones
			}),
		},
	}),
}));
