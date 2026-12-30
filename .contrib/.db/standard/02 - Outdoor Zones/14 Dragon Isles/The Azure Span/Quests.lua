---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local YOU_WILL_FIND_THIS_IN_YOUR_MAILBOX_UPON_DESCRIPTION = createLocalizationString({
	readable = "You will find this in your mailbox upon completing this quest",
	constant = "YOU_WILL_FIND_THIS_IN_YOUR_MAILBOX_UPON_DESCRIPTION",
	export = true,
	text = {
		en = "You will find this in your mailbox upon completing this quest",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "完成此任务后，你会在邮箱中找到此物品",
		-- TODO: tw = "",
	},
});
local THIS_CAN_BE_COMPLETED_IN_PARTY_SYNC_WITH_DESCRIPTION = createLocalizationString({
	readable = "This can be completed in party-sync with a character who has not completed 'A Peaceful...",
	constant = "THIS_CAN_BE_COMPLETED_IN_PARTY_SYNC_WITH_DESCRIPTION",
	export = true,
	text = {
		en = "This can be completed in party-sync with a character who has not completed 'A Peaceful Farewell' (ID 72951).",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "此任务可与尚未完成“平静的告别”(编号72951)的角色通过小队同步来完成。",
		-- TODO: tw = "",
	},
});
local USE_BLINK_ABILITY_TO_ENTER_THE_CAVE_DESCRIPTION = createLocalizationString({
	readable = "Use Blink ability to enter the cave.",
	constant = "USE_BLINK_ABILITY_TO_ENTER_THE_CAVE_DESCRIPTION",
	export = true,
	text = {
		en = "Use Blink ability to enter the cave.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "使用闪现技能进入洞穴。",
		-- TODO: tw = "",
	},
});
local HEMET_NESINGWARY_DOES_A_CIRCLE_AROUND_THE_WHOLE_DESCRIPTION = createLocalizationString({
	readable = "Hemet Nesingwary does a circle around the whole zone and stops at the quest places one...",
	constant = "HEMET_NESINGWARY_DOES_A_CIRCLE_AROUND_THE_WHOLE_DESCRIPTION",
	export = true,
	text = {
		en = "Hemet Nesingwary does a circle around the whole zone and stops at the quest places one by one.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "赫米特·奈辛瓦里会绕整个区域转一圈，并逐一在任务地点停留。",
		-- TODO: tw = "",
	},
});
local REQUIRES_PLAYERS_OR_SOLO_IF_YOU_TIME_IT_DESCRIPTION = createLocalizationString({
	readable = "Requires 2 players (or solo if you time it perfectly). Kill the Lost Elemental, then ea...",
	constant = "REQUIRES_PLAYERS_OR_SOLO_IF_YOU_TIME_IT_DESCRIPTION",
	export = true,
	text = {
		en = "Requires 2 players (or solo if you time it perfectly). Kill the Lost Elemental, then each player needs to click on a different Lava Orb to open a nearby cave. Kill the Stranded Soul inside the cave and loot the quest item.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要2名玩家（如果时机完美也可以单人完成）。击杀迷失的元素，然后每名玩家需要分别点击一个不同的熔岩宝珠以打开附近的洞穴。击杀洞穴内的受困灵魂并拾取任务物品。",
		-- TODO: tw = "",
	},
});

maproot(DRAGON_ISLES, THE_AZURE_SPAN, {
	timeline = { ADDED_10_0_2_LAUNCH },
	groups = {
		n(QUESTS, {
			header(HEADERS.Achievement, 16336, {	-- Azure Spanner
				------ Chapter 1 ------
				q(66340, {	-- Into the Azure
					sourceQuests = { 66783 },	-- Renewal of Vows
					provider = { "n", 188181 },	-- Merithra
					coord = { 22.1, 50.9, OHNAHRAN_PLAINS },
				}),
				q(65686, {	-- To the Azure Span
					sourceQuests = {
						66340,	-- Into the Azure
						DF_ACCOUNT_CAMPAIGN_QUEST,
					},
					sourceQuestNumRequired = 1,
					provider = { "n", 185599 },	-- Masud the Wise
					coord = { 71.7, 80.6, OHNAHRAN_PLAINS },
				}),
				q(66228, {	-- Camp Antonidas
					sourceQuests = { 65686 },	-- To the Azure Span
					provider = { "n", 185603 },	-- Glania of the Blessed Ones
					coord = { 41.4, 35.6, THE_AZURE_SPAN },
					classes = exclude(EVOKER, ALL_CLASSES),
				}),
				q(70746, {	-- Shades of Blue
					sourceQuests = { 65686 },	-- To the Azure Span
					provider = { "n", 197023 },	-- Scalecommander Emberthal
					coord = { 41.5, 35.9, THE_AZURE_SPAN },
					classes = { EVOKER },
					races = { DRACTHYR_ALLIANCE, DRACTHYR_HORDE },
				}),
				q(70747, {	-- The Azure Wizard
					sourceQuests = { 70746 },	-- Shades of Blue
					provider = { "n", 197025 },	-- Telash Greywing
					coord = { 45.7, 41.3, THE_AZURE_SPAN },
					classes = { EVOKER },
					races = { DRACTHYR_ALLIANCE, DRACTHYR_HORDE },
					groups = {
						objective(1, {	-- 0/1 Talk to Khadgar
							provider = { "n", 192091 },	-- Archmage Khadgar
							coord = { 46.6, 40.2, THE_AZURE_SPAN },
						}),
					},
				}),
				q(67033, {	-- Assemble the Defenses
					sourceQuests = {
						66228,	-- Camp Antonidas
						70747,	-- The Azure Wizard
					},
					provider = { "n", 183543 },	-- Noriko the All-Remembering
					coord = { 46.6, 39.7, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/3 Broken Arcane Device
							providers = {
								{ "i", 194512 },	-- Broken Arcane Device
								{ "o", 377578 },	-- Broken Arcane Device
							},
							coord = { 45.9, 40.2, THE_AZURE_SPAN },
						}),
					},
				}),
				q(67035, {	-- Preservation of Knowledge
					sourceQuests = {
						66228,	-- Camp Antonidas
						70747,	-- The Azure Wizard
					},
					provider = { "n", 192222 },	-- Althanus
					coord = { 46.7, 39.7, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/4 Collection of Tomes
							provider = { "i", 194513 },	-- Collection of Tomes
						}),
						objective(2, {	-- 0/1 Antiquated Guest List
							providers = {
								{ "i", 194514 },	-- Antiquated Guest List
								{ "o", 377579 },	-- Discarded Book
							},
							coords = {
								{ 46.0, 38.4, THE_AZURE_SPAN },
								{ 46.0, 39.8, THE_AZURE_SPAN },
								{ 46.1, 40.9, THE_AZURE_SPAN },
							},
						}),
						objective(3, {	-- 0/1 Crumbling Event Planner
							providers = {
								{ "i", 194515 },	-- Crumbling Event Planner
								{ "o", 377579 },	-- Discarded Book
							},
							coords = {
								{ 46.0, 38.4, THE_AZURE_SPAN },
								{ 46.0, 39.8, THE_AZURE_SPAN },
								{ 46.1, 40.9, THE_AZURE_SPAN },
							},
						}),
						objective(4, {	-- 0/1 Aged Journal
							providers = {
								{ "i", 194516 },	-- Aged Journal
								{ "o", 377579 },	-- Discarded Book
							},
							coords = {
								{ 46.0, 38.4, THE_AZURE_SPAN },
								{ 46.0, 39.8, THE_AZURE_SPAN },
								{ 46.1, 40.9, THE_AZURE_SPAN },
							},
						}),
						objective(5, {	-- 0/1 Broken Texts
							providers = {
								{ "i", 194517 },	-- Broken Texts
								{ "o", 377579 },	-- Discarded Book
							},
							coords = {
								{ 46.0, 38.4, THE_AZURE_SPAN },
								{ 46.0, 39.8, THE_AZURE_SPAN },
								{ 46.1, 40.9, THE_AZURE_SPAN },
							},
						}),
					},
				}),
				q(67036, {	-- Wrath of the Kirin Tor
					sourceQuests = {
						67033,	-- Assemble the Defenses
						67035,	-- Preservation of Knowledge
					},
					provider = { "n", 183543 },	-- Noriko the All-Remembering
					coord = { 46.7, 39.8, THE_AZURE_SPAN },
					groups = {
						i(198021),	-- Bramble Chain Hauberk
						i(198032),	-- Sleet Shined Chestplate
						i(198010),	-- Twisted Leather Vest
						i(197994),	-- Windswept Vestments
					},
				}),
				q(65688, {	-- Meeting Kalecgos
					sourceQuests = { 67036 },	-- Wrath of the Kirin Tor
					provider = { "n", 192091 },	-- Archmage Khadgar
					coord = { 46.6, 40.2, THE_AZURE_SPAN },
					groups = {
						objective(2, {	-- 0/1 Bag of Helpful Goods
							providers = {
								{ "i", 191954 },	-- Bag of Helpful Goods
								{ "o", 376720 },	-- Bag of Helpful Goods
							},
							coord = { 46.0, 38.9, THE_AZURE_SPAN },
						}),
					},
				}),
				q(65689, {	-- The Many Images of Kalecgos
					sourceQuests = { 65688 },	-- Meeting Kalecgos
					provider = { "n", 185615 },	-- Kalecgos
					coord = { 40.9, 55.0, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Crystal Pylon used
							provider = { "o", 376570 },	-- Crystal Pylon
							coord = { 41.1, 55.2, THE_AZURE_SPAN },
						}),
					},
				}),
				q(65709, {	-- Arcane Pruning
					sourceQuests = { 65689 },	-- The Many Images of Kalecgos
					provider = { "n", 185623 },	-- Kalecgos
					coord = { 40.6, 59.1, THE_AZURE_SPAN },
					qi = 191953,	-- Bag of Helpful Goods (PQI!)
					groups = {
						objective(1, {	-- 0/1 Ley Scepter
							provider = { "i", 191952 },	-- Ley Scepter
						}),
						objective(2, {	-- 0/1 North arcane field repaired
							provider = { "n", 188858 },	-- Arcane Distortation
						}),
						objective(3, {	-- 0/1 East arcane field repaired
							provider = { "n", 192721 },	-- Eastern Arcane Distortation
						}),
						i(191953),	-- Bag of Helpful Goods
					},
				}),
				q(65702, {	-- Driven Mad
					sourceQuests = { 65689 },	-- The Many Images of Kalecgos
					provider = { "n", 185622 },	-- Kalecgos
					coord = { 40.7, 59.0, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/40 Unstable Arcana
							provider = { "i", 190769 },	-- Unstable Arcana
							crs = {
								181536,	-- Destabilized Elemental
								181537,	-- Enraged Wyrm (0.5/0.5)
								181775,	-- Uncontrolled Guardian
								187036,	-- Unbound Attendant
								189460,	-- Vel Tal IX
								192752,	-- Arcane Detector
								192754,	-- Arcane Detector
							},
						}),
						i(198037),	-- Brimming Arcanocrystal
						i(197622),	-- Windborne Velocidrake: Finned Tail (MM!)
					},
				}),
				q(65852, {	-- Straight to the Top
					sourceQuests = {
						65709,	-- Arcane Pruning
						65702,	-- Driven Mad
					},
					provider = { "n", 185622 },	-- Kalecgos
					coord = { 40.7, 59.0, THE_AZURE_SPAN },
					qi = 191978,	-- Bag of Helpful Goods (PQI!)
					groups = {
						objective(1, {	-- 0/1 Arcane Stepping Stone
							provider = { "i", 191979 },	-- Arcane Stepping Stone
						}),
					},
				}),
				q(65752, {	-- Arcane Annoyances
					sourceQuests = { 65852 },	-- Straight to the Top
					provider = { "n", 186184 },	-- Kalecgos
					coord = { 40.0, 61.5, THE_AZURE_SPAN },
					qi = 194891,	-- Arcane Hook (PQI!)
					groups = {
						objective(1, {	-- 0/6 Feasting Wyrm slain
							provider = { "n", 192739 },	-- Feasting Wyrm
							coord = { 39.8, 61.6, THE_AZURE_SPAN },
						}),
						i(198020),	-- Bramble Chain Helm
						i(198028),	-- Sleet Shined Skullguard
						i(198013),	-- Twisted Leather Hood
						i(197999),	-- Windswept Hood
						i(194891),	-- Arcane Hook
					},
				}),
				q(65751, {	-- Platform Adjustments
					sourceQuests = { 65852 },	-- Straight to the Top
					provider = { "n", 186184 },	-- Kalecgos
					coord = { 40.0, 61.5, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/3 Unstable arcane energy dispelled
							provider = { "n", 185775 },	-- Unstable Arcane Energy
						}),
					},
				}),
				q(65854, {	-- Reclaiming the Oathstone
					sourceQuests = {
						65752,	-- Arcane Annoyances
						65751,	-- Platform Adjustments
					},
					provider = { "n", 186184 },	-- Kalecgos
					coord = { 40.0, 61.5, THE_AZURE_SPAN },
				}),
				q(65855, {	-- Aiding Azure Span
					sourceQuests = { 65854 },	-- Reclaiming the Oathstone
					provider = { "n", 186188 },	-- Sindragosa
					coord = { 39.5, 63.1, THE_AZURE_SPAN },
					groups = {
						i(197989),	-- Water-Ordained Signet
					},
				}),
				------ Chapter 2 ------
				q(66699, {	-- Ask the Locals
					sourceQuests = { 65855 },	-- Aiding Azure Span
					provider = { "n", 183543 },	-- Noriko the All-Remembering
					coord = { 46.6, 40.2, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Korrikunit consulted
							provider = { "n", 190229 },	-- Korrikunit the Whalebringer
							coord = { 46.6, 38.6, THE_AZURE_SPAN },
						}),
						objective(2, {	-- 0/1 Jokomuupat consulted
							provider = { "n", 190226 },	-- Jokomuupat
							coord = { 46.2, 38.2, THE_AZURE_SPAN },
						}),
						objective(3, {	-- 0/1 Babunituk consulted
							provider = { "n", 190225 },	-- Babunituk
							coord = { 45.6, 38.8, THE_AZURE_SPAN },
						}),
					},
				}),
				q(65864, {	-- Catch the Caravan
					sourceQuests = { 66699 },	-- Ask the Locals
					provider = { "n", 190225 },	-- Babunituk
					coord = { 45.7, 38.8, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Brena found
							provider = { "n", 186224 },	-- Brena <Iskaara Chieftain>
							coord = { 35.2, 37.0, THE_AZURE_SPAN },
						}),
					},
				}),
				q(65867, {	-- Howling in the Big Tree Hills
					sourceQuests = { 65864 },	-- Catch the Caravan
					provider = { "n", 191810 },	-- Brena
					coord = { 35.3, 36.9, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Hyenamaster Durgun slain
							provider = { "n", 186515 },	-- Hyenamaster Durgun
							coord = { 35.6, 34.6, THE_AZURE_SPAN },
						}),
						objective(2, {	-- 0/1 Trap-Layer Kerwal slain
							provider = { "n", 186516 },	-- Trap-Layer Kerwal
							coord = { 35.0, 32.2, THE_AZURE_SPAN },
						}),
						objective(3, {	-- 0/1 Bakra the Bully slain
							provider = { "n", 186517 },	-- Bakra the Bully
							coord = { 34.0, 33.2, THE_AZURE_SPAN },
						}),
						i(198023),	-- Bramble Chain Breeches
						i(198030),	-- Sleet Shined Legplates
						i(198015),	-- Twisted Leather Breeches
						i(197998),	-- Windswept Leggings
						i(197388),	-- Renewed Proto-Drake: Finned Jaw (MM!)
					},
				}),
				q(65866, {	-- Snap the Traps
					sourceQuests = { 65864 },	-- Catch the Caravan
					provider = { "n", 191810 },	-- Brena
					coord = { 35.3, 36.9, THE_AZURE_SPAN },
				}),
				q(65868, {	-- Those Aren't for Chewing
					sourceQuests = { 65864 },	-- Catch the Caravan
					provider = { "n", 188809 },	-- Elder Poa
					coord = { 35.4, 36.9, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/8 Funerary Offering
							provider = { "i", 191107 },	-- Funerary Offering
						}),
						objective(2, {	-- 0/8 Gnoll / Hyena Proxy slain
							providers = {
								{ "n", 183340 },	-- Scavenging Hyena
								{ "n", 183343 },	-- Shadepaw Bruiser
								{ "n", 189356 },	-- Shadepaw Bruiser
								{ "n", 192351 },	-- Trained Hyena
								{ "n", 183341 },	-- Shadepaw Bandit
								{ "n", 186490 },	-- Shadepaw Hunter
								{ "n", 190188 },	-- Shadepaw Skulker
								{ "n", 192352 },	-- Shadepaw Trainer
							},
						}),
						i(191669),	-- Engraved Tusk (QI!)
						i(191671),	-- Fragmented Tuskarr Effigy (QI!)
						i(191673),	-- Grinning Dolphin Fetish (QI!)
						i(191672),	-- Mark of the Provider (QI!)
					},
				}),
				q(65871, {	-- Gnoll Way Out
					sourceQuests = {
						65867,	-- Howling in the Big Tree Hills
						65866,	-- Snap the Traps
						65868,	-- Those Aren't for Chewing
					},
					provider = { "n", 189642 },	-- Hanu
					coord = { 34.4, 31.1, THE_AZURE_SPAN },
					groups = {
						objective(2, {	-- 0/1 Norukk rescued
							provider = { "n", 186655 },	-- Norukk
						}),
					},
				}),
				q(65872, {	-- Ill Gnolls With Ill Intent
					sourceQuests = {
						65867,	-- Howling in the Big Tree Hills
						65866,	-- Snap the Traps
						65868,	-- Those Aren't for Chewing
					},
					provider = { "n", 186228 },	-- Brena
					coord = { 34.3, 31.0, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/16 Shadepaw gnolls slain
							providers = {
								{ "n", 186667 },	-- Sickly Shaman
								{ "n", 186768 },	-- Sickly Grunt
								{ "n", 189402 },	-- Sickly Ambusher
								{ "n", 186668 },	-- Sickly Brute
								{ "n", 193505 },	-- Sickly Pilferer
							},
						}),
					},
				}),
				q(65873, {	-- Leader of the Shadepaw Pack
					sourceQuests = {
						65867,	-- Howling in the Big Tree Hills
						65866,	-- Snap the Traps
						65868,	-- Those Aren't for Chewing
					},
					provider = { "n", 186228 },	-- Brena
					coord = { 34.3, 31.0, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Kargpaw's Totem
							provider = { "i", 191118 },	-- Kargpaw's Totem
							cr = 186660,	-- Kargpaw the Fetid
						}),
						i(198035),	-- Archer's Decorated Bow
						i(198007),	-- Large Brass Cleaver
						i(198003),	-- Ornate Steel Cleaver
						i(198006),	-- Sharpened Silver Sword
						i(198008),	-- Shined Iron Polearm
						i(198005),	-- Sleek Obsidian Kris
						i(198004),	-- Steel Draconic Gavel
					},
				}),
				q(65870, {	-- Supplies!
					sourceQuests = {
						65867,	-- Howling in the Big Tree Hills
						65866,	-- Snap the Traps
						65868,	-- Those Aren't for Chewing
					},
					provider = { "n", 189662 },	-- Elder Poa
					coord = { 34.3, 31.0, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Meat Curing Salts
							provider = { "i", 191111 },	-- Meat Curing Salts
						}),
						objective(2, {	-- 0/1 Skinning Tools
							provider = { "i", 192190 },	-- Skinning Tools
						}),
						objective(3, {	-- 0/1 Hunting Game Calls
							providers = {
								{ "i", 192189 },	-- Hunting Game Calls
								{ "o", 376811 },	-- Basket of Hunting Game Calls
							},
							coord = { 33.9, 30.4, THE_AZURE_SPAN },
						}),
					},
				}),
				q(66239, {	-- Spreading Decay
					sourceQuests = {
						65871,	-- Gnoll Way Out
						65872,	-- Ill Gnolls With Ill Intent
						65873,	-- Leader of the Shadepaw Pack
						65870,	-- Supplies!
					},
					provider = { "n", 186228 },	-- Brena
					coord = { 34.4, 31.0, THE_AZURE_SPAN },
				}),
				q(65869, {	-- Another Ambush
					sourceQuests = { 66239 },	-- Spreading Decay
					provider = { "n", 187721 },	-- Brena
					coord = { 28.7, 34.8, THE_AZURE_SPAN },
				}),
				q(66026, {	-- Urgent Action Required
					sourceQuests = { 65869 },	-- Another Ambush
					provider = { "n", 189708 },	-- Brena
					coord = { 28.8, 34.7, THE_AZURE_SPAN },
					groups = {
						i(198024),	-- Bramble Chain Bracers
						i(198033),	-- Sleet Shined Armguards
						i(198016),	-- Twisted Leather Bindings
						i(197993),	-- Windswept Wraps
					},
				}),
				------ Chapter 3 ------
				q(65838, {	-- Breaching the Brackenhide
					sourceQuests = { 66026 },	-- Urgent Action Required
					provider = { "n", 187873 },	-- Kalecgos
					coord = { 20.5, 35.7, THE_AZURE_SPAN },
				}),
				q(65844, {	-- Cut Out the Rot
					sourceQuests = { 65838 },	-- Breaching the Brackenhide
					provider = { "n", 186181 },	-- Norukk
					coord = { 16.7, 37.3, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/5 Rotting Treant slain
							provider = { "n", 186361 },	-- Rotting Treant
							coord = { 17.2, 36.8, THE_AZURE_SPAN },
						}),
						objective(2, {	-- 0/10 Brackenhide Rotflinger slain
							provider = { "n", 186362 },	-- Brackenhide Rotflinger
							coord = { 17.4, 38.6, THE_AZURE_SPAN },
						}),
					},
				}),
				q(65845, {	-- Echoes of the Fallen
					sourceQuests = { 65838 },	-- Breaching the Brackenhide
					provider = { "n", 186179 },	-- Brena
					coord = { 16.7, 37.2, THE_AZURE_SPAN },
					qi = 191928,	-- Brena's Totem (PQI!)
					groups = {
						objective(1, {	-- 0/5 Spirits contacted
							providers = {
								{ "n", 186197 },	-- Popoak
								{ "n", 188853 },	-- Lutokk
								{ "n", 188854 },	-- Kaqiata
								{ "n", 188855 },	-- Tuyuki
								{ "n", 188856 },	-- Nomurok
							},
						}),
						i(191928),	-- Brena's Totem
						i(198001),	-- Tuskarr Spirit Shawl
						i(197408),	-- Renewed Proto-Drake: Finned Throat (MM!)
					},
				}),
				q(65846, {	-- Ley Litter
					sourceQuests = { 65838 },	-- Breaching the Brackenhide
					provider = { "n", 187873 },	-- Kalecgos
					coord = { 16.7, 37.3, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/7 Ley Crystal
							providers = {
								{ "i", 194431 },	-- Ley Crystal
								{ "o", 377532 },	-- Gnawed Ley Crystal
							},
							coords = {
								{ 17.0, 36.7, THE_AZURE_SPAN },
								{ 17.3, 38.8, THE_AZURE_SPAN },
								{ 17.4, 37.8, THE_AZURE_SPAN },
								{ 18.7, 36.7, THE_AZURE_SPAN },
							},
						}),
					},
				}),
				q(65848, {	-- Tome-ward Bound
					sourceQuests = {
						65844,	-- Cut Out the Rot
						65845,	-- Echoes of the Fallen
						65846,	-- Ley Litter
					},
					provider = { "n", 187873 },	-- Kalecgos
					coord = { 16.7, 37.3, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Speak to Kalecgos
							provider = { "n", 187873 },	-- Kalecgos <Mirror Image>
							coord = { 15.2, 39.4, THE_AZURE_SPAN },
						}),
						objective(2, {	-- 0/1 Tome of Spellflinging ridden
							provider = { "n", 191636 },	-- Tome of Spellflinging
							coord = { 16.6, 37.2, THE_AZURE_SPAN },
						}),
						objective(3, {	-- 0/3 Brackenhide Putrifier slain
							provider = { "n", 196496 },	-- Brackenhide Putrifier
						}),
						objective(4, {	-- 0/1 Shaman 2 slain
							provider = { "n", 196492 },	-- Brackenhide Putrifier
						}),
						objective(5, {	-- 0/1 Shaman 3 slain
							provider = { "n", 196493 },	-- Brackenhide Putrifier
						}),
						objective(6, {	-- 0/1 Shaman 1 slain
							provider = { "n", 186363 },	-- Brackenhide Putrifier
							coord = { 16.0, 38.4, THE_AZURE_SPAN },
						}),
						objective(7, {	-- 0/1 Twisted Ancient slain
							provider = { "n", 186194 },	-- Twisted Ancient
							coord = { 15.4, 37.4, THE_AZURE_SPAN },
						}),
						i(198018),	-- Bramble Chain Sabatons
						i(198027),	-- Sleet Shined Stompers
						i(198012),	-- Twisted Leather Moccasins
						i(197995),	-- Windswept Slippers
					},
				}),
				q(65847, {	-- Realignment
					sourceQuests = { 65848 },	-- Tome-ward Bound
					provider = { "n", 187873 },	-- Kalecgos
					coord = { 15.3, 39.4, THE_AZURE_SPAN },
					groups = {
						objective(3, {	-- 0/1 Decay Infection 1
							provider = { "o", 377917 },	-- Decay Infection
							coord = { 15.4, 39.4, THE_AZURE_SPAN },
						}),
						objective(4, {	-- 0/1 Decay Infection 2
							provider = { "o", 377919 },	-- Decay Infection
							coord = { 15.3, 39.2, THE_AZURE_SPAN },
						}),
						objective(5, {	-- 0/1 Decay Infection 3
							provider = { "o", 377920 },	-- Decay Infection
							coord = { 15.1, 39.5, THE_AZURE_SPAN },
						}),
					},
				}),
				q(65849, {	-- To Iskaara
					sourceQuests = { 65847 },	-- Realignment
					provider = { "n", 186179 },	-- Brena
					coord = { 16.1, 41.5, THE_AZURE_SPAN },
				}),
				q(66210, {	-- Gather the Family
					sourceQuests = { 65849 },	-- To Iskaara
					provider = { "n", 186480 },	-- Brena
					coord = { 13.2, 49.6, THE_AZURE_SPAN },
					groups = {
						objective(2, {	-- 0/1 Stone Sculpture
							providers = {
								{ "i", 194115 },	-- Stone Sculpture
								{ "o", 377472 },	-- Stone Sculpture
							},
							coord = { 12.4, 49.4, THE_AZURE_SPAN },
						}),
						objective(3, {	-- 0/1 Ornamented Shield
							providers = {
								{ "i", 194119 },	-- Ornamented Shield
								{ "o", 377475 },	-- Ornamented Shield
							},
							coord = { 12.4, 50.3, THE_AZURE_SPAN },
						}),
						objective(4, {	-- 0/1 Decorated Teapot
							providers = {
								{ "i", 194120 },	-- Decorated Teapot
								{ "o", 377477 },	-- Decorated Teapot
							},
							coord = { 13.4, 48.6, THE_AZURE_SPAN },
						}),
						objective(5, {	-- 0/1 Handcrafted Boat
							providers = {
								{ "i", 194121 },	-- Handcrafted Boat
								{ "o", 377478 },	-- Handcrafted Boat
							},
							coord = { 13.9, 49.4, THE_AZURE_SPAN },
						}),
					},
				}),
				q(65850, {	-- The Cycle of the Sea
					sourceQuests = { 66210 },	-- Gather the Family
					provider = { "n", 189793 },	-- Kalecgos
					coord = { 13.3, 49.5, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Speak to Brena
							provider = { "n", 186480 },	-- Brena <Iskaara Chieftain>
							coord = { 13.2, 49.4, THE_AZURE_SPAN },
						}),
						objective(2, {	-- 0/1 Boat pushed out to sea
							provider = { "n", 189271 },	-- Funeral Boat
						}),
						i(197990),	-- Selamn Seashell String
					},
				}),
				q(65911, {	-- Azure Alignment
					sourceQuests = { 65850 },	-- The Cycle of the Sea
					provider = { "n", 186177 },	-- Kalecgos
					coord = { 12.9, 50.4, THE_AZURE_SPAN },
				}),
				------ Chapter 4 ------
				q(66027, {	-- Calling the Blue Dragons
					sourceQuests = { 65911 },	-- Azure Alignment
					provider = { "n", 186280 },	-- Kalecgos
					coord = { 39.5, 63.0, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Kalecgos spoken to
							provider = { "n", 186280 },	-- Kalecgos
							coord = { 39.4, 63.0, THE_AZURE_SPAN },
						}),
						i(194705),	-- Highland Drake (MOUNT!)
						ach(15797),	-- An Azure Ally
					},
				}),
				q(65886, {	-- To Rhonin's Shield
					sourceQuests = { 66027 },	-- Calling the Blue Dragons
					provider = { "n", 186280 },	-- Kalecgos
					coord = { 39.5, 63.0, THE_AZURE_SPAN },
				}),
				q(65887, {	-- To the Mountain
					sourceQuests = { 65886 },	-- To Rhonin's Shield
					provider = { "n", 189751 },	-- Drok Scrollstabber
					coord = { 65.8, 25.3, THE_AZURE_SPAN },
				}),
				q(66647, {	-- Elemental Unfocus
					sourceQuests = { 65887 },	-- To the Mountain
					provider = { "n", 186305 },	-- Khadgar
					coord = { 70.0, 35.3, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Elemental Focus
							provider = { "i", 192478 },	-- Elemental Focus
							coord = { 72.8, 38.6, THE_AZURE_SPAN },
							cr = 189939,	-- Ruvin Stonegrinder
						}),
						i(198025),	-- Bramble Chain Belt
						i(198026),	-- Sleet Shined Waistguard
						i(198017),	-- Twisted Leather Belt
						i(197996),	-- Windswept Sash
					},
				}),
				q(65944, {	-- Lava Burst
					sourceQuests = { 65887 },	-- To the Mountain
					provider = { "n", 186305 },	-- Khadgar
					coord = { 70.0, 35.3, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/3 Lava orbs destroyed
							provider = { "n", 186552 },	-- Lava Orb
						}),
					},
				}),
				q(65943, {	-- Primal Offensive
					sourceQuests = { 65887 },	-- To the Mountain
					provider = { "n", 186304 },	-- Kalecgos
					coord = { 70.0, 35.2, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/15 Primalist forces slain
							providers = {
								{ "n", 186328 },	-- Fiery Carver
								{ "n", 186329 },	-- Mountain Shaper
								{ "n", 186550 },	-- Primal Fire Elemental
							},
							coords = {
								{ 73.8, 38.2, THE_AZURE_SPAN },
								{ 72.4, 37.4, THE_AZURE_SPAN },
								{ 72.2, 37.2, THE_AZURE_SPAN },
							},
						}),
						objective(2, {	-- 0/2 Fiery Carver slain
							providers = {
								{ "n", 186328 },	-- Fiery Carver
								{ "n", 186329 },	-- Mountain Shaper
								{ "n", 186550 },	-- Primal Fire Elemental
							},
							coords = {
								{ 73.8, 38.2, THE_AZURE_SPAN },
								{ 72.4, 37.4, THE_AZURE_SPAN },
								{ 72.2, 37.2, THE_AZURE_SPAN },
							},
						}),
					},
				}),
				q(65977, {	-- Kirin Tor Recovery
					sourceQuests = {
						65943,	-- Primal Offensive
						65944,	-- Lava Burst
						66647,	-- Elemental Unfocus
					},
					provider = { "n", 186688 },	-- Archmage Khadgar
					coord = { 74.5, 37.8, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/6 Kirin Tor mages rescued
							provider = { "n", 189769 },	-- Dying Mage
							coord = { 75.2, 37.2, THE_AZURE_SPAN },
						}),
					},
				}),
				q(65958, {	-- Primal Power
					sourceQuests = {
						65943,	-- Primal Offensive
						65944,	-- Lava Burst
						66647,	-- Elemental Unfocus
					},
					provider = { "n", 186686 },	-- Kalecgos
					coord = { 74.5, 37.8, THE_AZURE_SPAN },
					groups = {
						i(192479),	-- Elemental Focus
					},
				}),
				q(66007, {	-- Free Air
					sourceQuests = {
						65977,	-- Kirin Tor Recovery
						65958,	-- Primal Power
					},
					provider = { "n", 186779 },	-- Archmage Khadgar
					coord = { 76.9, 39.4, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/4 Lava beacon destroyed
							provider = { "o", 376928 },	-- Lava Beacon
							coord = { 77.3, 39.8, THE_AZURE_SPAN },
						}),
					},
				}),
				q(66009, {	-- In Defense of Vakthros
					sourceQuests = { 66007 },	-- Free Air
					provider = { "n", 186862 },	-- Kalecgos
					coord = { 78.4, 40.0, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Korthrox the Destroyer slain
							provider = { "n", 183422 },	-- Korthrox the Destroyer
							coord = { 79.2, 36.4, THE_AZURE_SPAN },
						}),
						i(198022),	-- Bramble Chain Grips
						i(198031),	-- Sleet Shined Crushers
						i(198014),	-- Twisted Leather Gloves
						i(198000),	-- Windswept Gloves
						i(197603),	-- Windborne Velocidrake: Curved Horns (MM!)
					},
				}),
				q(70041, {	-- The Storm-Eater's Fury
					sourceQuests = { 66009 },	-- In Defense of Vakthros
					provider = { "n", 193837 },	-- Archmage Khadgar
					coord = { 78.0, 32.5, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Arcane Disc boarded
							provider = { "n", 193842 },	-- Arcane Disc
						}),
					},
				}),
				q(66015, {	-- The Blue Dragon Oathstone
					sourceQuests = { 70041 },	-- The Storm-Eater's Fury
					provider = { "n", 187034 },	-- Kalecgos
					coord = { 78.2, 33.3, THE_AZURE_SPAN },
					groups = {
						i(198019),	-- Bramble Chain Pauldrons
						i(198029),	-- Sleet Shined Shoulderguards
						i(198011),	-- Twisted Leather Spaulders
						i(197997),	-- Windswept Mantle
					},
				}),
				------ Continues in Thaldraszus ------
			}),
			header(HEADERS.AchCriteria, 16428.01, {	-- Grimtusk Hideaway
				q(71009, {	-- Elementary, My Dear Drakonid
					sourceQuests = { 66026 },	-- Urgent Action Required
					provider = { "n", 196816 },	-- Varsek
					coord = { 21.1, 35.1, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Instructional Crystal activated
							provider = { "n", 196837 },	-- Instructional Crystal
							coord = { 21.6, 35.4, THE_AZURE_SPAN },
						}),
					},
				}),
				q(71012, {	-- Varsek Recruited
					sourceQuests = { 71009 },	-- Elementary, My Dear Drakonid
					provider = { "n", 196838 },	-- Varsek
					coord = { 21.5, 35.5, THE_AZURE_SPAN },
				}),
				q(71013, {	-- No Vengeance on an Empty Stomach
					sourceQuests = { 66730 },	-- True Survivors
					provider = { "n", 196812 },	-- Old Grimtusk
					coord = { 58.8, 34.9, THE_AZURE_SPAN },
					requireSkill = FISHING,
					groups = {
						i(200220),	-- Frozen Tail Darter (QI!)
					},
				}),
				q(71014, {	-- A Far Furbolg Friend
					sourceQuests = { 71013 },	-- No Vengeance on an Empty Stomach
					provider = { "n", 196812 },	-- Old Grimtusk
					coord = { 58.8, 34.9, THE_AZURE_SPAN },
				}),
				q(70996, {	-- A Little Kelp for My Friends
					sourceQuests = { 71014 },	-- A Far Furbolg Friend
					provider = { "n", 196806 },	-- Barst
					coord = { 1.2, 39.2, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Wild Kelp Elemental slain
							provider = { "n", 196809 },	-- Wild Kelp Elemental
							coord = { 0.6, 39.0, THE_AZURE_SPAN },
						}),
					},
				}),
				q(71000, {	-- Barst Recruited
					sourceQuests = { 70996 },	-- A Little Kelp for My Friends
					provider = { "n", 196806 },	-- Barst
					coord = { 1.2, 39.2, THE_AZURE_SPAN },
				}),
				q(71015, {	-- All Brawn, No Brains [BUG QUEST CAN'T COMPLETE]
					sourceQuests = { 71013 },	-- No Vengeance on an Empty Stomach
					provider = { "n", 196812 },	-- Old Grimtusk
					coord = { 58.8, 34.9, THE_AZURE_SPAN },
				}),
				q(71016, {	-- Grimtusk's Sister
					sourceQuests = { 71013 },	-- No Vengeance on an Empty Stomach
					provider = { "n", 196812 },	-- Old Grimtusk
					coord = { 58.8, 34.9, THE_AZURE_SPAN },
				}),
				q(71017, {	-- Naluki's Letter
					sourceQuests = { 71016 },	-- Grimtusk's Sister
					provider = { "n", 196841 },	-- Naluki
					coord = { 12.5, 49.2, THE_AZURE_SPAN },
				}),
				q(71135, {	-- Loose Ends
					sourceQuests = {
						71000,	-- Barst Recruited
						71012,	-- Varsek Recruited
						71017,	-- Naluki's Letter
					},
					provider = { "n", 196812 },	-- Old Grimtusk
					coord = { 58.8, 34.9, THE_AZURE_SPAN },
					groups = {
						objective(3, {	-- 0/1 Frostbite slain
							provider = { "n", 197164 },	-- Frostbite
							coord = { 58.8, 44.2, THE_AZURE_SPAN },
						}),
						i(202201),	-- Tuskarr Spirit Shawl
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16428.02, {	-- Gorloc Shore
				q(71234, {	-- Nook News
					sourceQuests = { 65849 },	-- To Iskaara
					provider = { "n", 193877 },	-- Lukoturukk
					coord = { 14.1, 49.4, THE_AZURE_SPAN },
					isBreadcrumb = true,
				}),
				q(66781, {	-- A Matter of Taste
					sourceQuests = { 71234 },	-- Nook News
					provider = { "n", 190691 },	-- Mordigan Ironjaw
					coord = { 7.6, 44.3, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Large Stone
							providers = {
								{ "i", 193052 },	-- Large Stone
								{ "o", 377139 },	-- Large Stone
							},
							coord = { 7.2, 45.1, THE_AZURE_SPAN },
						}),
					},
				}),
				q(66147, {	-- Crystals in the Water
					sourceQuests = { 66781 },	-- A Matter of Taste
					provider = { "n", 187156 },	-- Aelnara
					coord = { 7.6, 44.2, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/4 Crystal Sample
							providers = {
								{ "i", 192203 },	-- Crystal Sample
								{ "o", 376335 },	-- Conspicuous Crystal
							},
							coords = {
								{ 9.9, 43.4, THE_AZURE_SPAN },
								{ 10.2, 42.3, THE_AZURE_SPAN },
							},
						}),
					},
				}),
				q(66164, {	-- Fishy Fingers
					sourceQuests = { 66781 },	-- A Matter of Taste
					provider = { "n", 187198 },	-- LOU-C Fitzcog
					coord = { 7.6, 44.3, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/5 Stolen Parts
							providers = {
								{ "i", 191680 },	-- Stolen Parts
								{ "o", 376350 },	-- Stolen Parts
							},
							coords = {
								{ 9.6, 43.7, THE_AZURE_SPAN },
								{ 10.3, 42.7, THE_AZURE_SPAN },
							},
						}),
					},
				}),
				q(66154, {	-- Salivatory Samples
					sourceQuests = { 66781 },	-- A Matter of Taste
					provider = { "n", 187136 },	-- Examiner Rowe
					coord = { 7.7, 44.3, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/12 Saliva Sample
							provider = { "i", 191202 },	-- Saliva Sample
							crs = {
								187271,	-- Brinetooth Gnasher
								187273,	-- Brinetooth Jabber
								187279,	-- Brinetooth Spawnwatcher
							},
						}),
					},
				}),
				q(66175, {	-- Field Experiment
					sourceQuests = {
						66147,	-- Crystals in the Water
						66164,	-- Fishy Fingers
						66154,	-- Salivatory Samples
					},
					provider = { "n", 187198 },	-- LOU-C Fitzcog
					coord = { 7.6, 44.3, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Activate the Geoscanner
							provider = { "o", 376316 },	-- Geoscanner 289-07
							coord = { 7.6, 44.3, THE_AZURE_SPAN },
						}),
					},
				}),
				q(66177, {	-- No Dwarf Left Behind
					sourceQuests = { 66175 },	-- Field Experiment
					provider = { "n", 187198 },	-- LOU-C Fitzcog
					coord = { 7.6, 44.3, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 First clue found
							provider = { "o", 376467 },	-- Mordigan's Field Notes
							coord = { 9.3, 42.6, THE_AZURE_SPAN },
						}),
						objective(2, {	-- 0/1 Second clue found
							provider = { "o", 376468 },	-- Mordigan's Flask
							coord = { 10.0, 41.4, THE_AZURE_SPAN },
						}),
						objective(3, {	-- 0/1 Third clue found
							provider = { "o", 376466 },	-- Mordigan's Boots
							coord = { 9.9, 39.8, THE_AZURE_SPAN },
						}),
						objective(4, {	-- 0/1 Fourth clue found
							provider = { "o", 376469 },	-- Mordigan's Pants
							coord = { 10.6, 41.2, THE_AZURE_SPAN },
						}),
					},
				}),
				q(66232, {	-- Afront 'Till A Salt
					sourceQuests = { 66175 },	-- Field Experiment
					provider = { "n", 186212 },	-- Wayun
					coord = { 7.5, 44.3, THE_AZURE_SPAN },
					groups = {
						i(191309),	-- Crystal Flakes (QI!)
					},
				}),
				q(66187, {	-- Mad Mordigan & The Crystal King
					sourceQuests = { 66177 },	-- No Dwarf Left Behind
					provider = { "n", 188030 },	-- Aelnara
					coord = { 10.8, 41.2, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Mordigan decrystallized
							provider = { "n", 187353 },	-- Mordigan Ironjaw <Dragonscale Expedition>
							coord = { 11.0, 41.2, THE_AZURE_SPAN },
						}),
						i(197381),	-- Renewed Proto-Drake: Gradient Horns (MM!)
						i(201294),	-- Salt Crystal Ring
					},
				}),
				q(66559, {	-- Back To Camp
					sourceQuests = { 66187 },	-- Mad Mordigan & The Crystal King
					provider = { "n", 188030 },	-- Aelnara
					coord = { 10.8, 41.2, THE_AZURE_SPAN },
				}),
			}),
			header(HEADERS.AchCriteria, 16428.03, {	-- Snowhide Camp
				q(66708, {	-- Riders in the Snow
					sourceQuests = {
						66340,	-- Into the Azure
						DF_ACCOUNT_CAMPAIGN_QUEST,
					},
					provider = { "n", 190300 },	-- Tuskarr Elder
					coord = { 65.9, 25.5, THE_AZURE_SPAN },
					isBreadcrumb = true,
				}),
				q(66709, {	-- Field Medic 101
					sourceQuests = { 66708 },	-- Riders in the Snow
					provider = { "n", 189963 },	-- Old Grimtusk
					coord = { 59.3, 39.7, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Spear removed
							provider = { "o", 377056 },	-- Gnoll Spear
							coord = { 59.3, 39.8, THE_AZURE_SPAN },
						}),
						objective(2, {	-- 0/5 Wood
							providers = {
								{ "i", 193372 },	-- Wood
								{ "o", 377197 },	-- Pile of Wood
							},
							coord = { 59.2, 39.8, THE_AZURE_SPAN },
						}),
						objective(3, {	-- 0/1 Campfire started
							provider = { "o", 377050 },	-- Campfire
							coord = { 59.2, 39.7, THE_AZURE_SPAN },
						}),
					},
				}),
				q(66715, {	-- The Extraction
					sourceQuests = { 66709 },	-- Field Medic 101
					provider = { "n", 189963 },	-- Old Grimtusk
					coord = { 59.3, 39.7, THE_AZURE_SPAN },
				}),
				q(66703, {	-- Snowball Effect
					sourceQuests = { 66715 },	-- The Extraction
					provider = { "n", 189625 },	-- Frostbite
					coord = { 58.4, 42.0, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/3 Snowhide Totem
							provider = { "i", 193617 },	-- Snowhide Totem
							coord = { 57.6, 41.6, THE_AZURE_SPAN },
							cr = 189654,	-- Snowhide Shaman
						}),
					},
				}),
				q(67050, {	-- Frostbite: Causes and Symptoms
					sourceQuests = { 66703 },	-- Snowball Effect
					provider = { "n", 189625 },	-- Frostbite
					coord = { 58.4, 42.0, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/3 Snowhide totems placed
							provider = { "o", 377251 },	-- Snowhide Totem
							coord = { 58.3, 41.9, THE_AZURE_SPAN },
						}),
						objective(2, {	-- 0/1 Return to Old Grimtusk
							provider = { "n", 189963 },	-- Old Grimtusk
							coord = { 59.2, 39.8, THE_AZURE_SPAN },
						}),
					},
				}),
				q(66730, {	-- True Survivors
					sourceQuests = { 67050 },	-- Frostbite: Causes and Symptoms
					provider = { "n", 189963 },	-- Old Grimtusk
					coord = { 58.5, 40.5, THE_AZURE_SPAN },
				}),
			}),
			header(HEADERS.AchCriteria, 16428.04, {	-- Slyvern Plunge
				q(67299, {	-- Drakes be Gone
					sourceQuests = { 65886 },	-- To Rhonin's Shield
					provider = { "n", 189751 },	-- Drok Scrollstabber
					coord = { 65.8, 25.3, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/5 Proto-Drake slain
							provider = { "n", 192873 },	-- Proto-Drake
							coord = { 66.0, 25.4, THE_AZURE_SPAN },
						}),
					},
				}),
				q(71235, {	-- Field Mages
					provider = { "n", 189751 },	-- Drok Scrollstabber
					coord = { 65.8, 25.3, THE_AZURE_SPAN },
					isBreadcrumb = true,
				}),
				q(68641, {	-- Mossing the Mark
					sourceQuests = { 71235 },	-- Field Mages
					provider = { "n", 192830 },	-- Steria Duskgrove
					coord = { 63.6, 28.8, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/5 Drakmoss Clump
							providers = {
								{ "i", 197983 },	-- Drakmoss Clump
								{ "o", 378176 },	-- Drakmoss
							},
							coord = { 63.2, 31.4, THE_AZURE_SPAN },
						}),
					},
				}),
				q(68639, {	-- Prowling Polar Predators
					sourceQuests = { 71235 },	-- Field Mages
					provider = { "n", 192825 },	-- Callisto Windsor
					coord = { 63.6, 28.9, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/6 Infected Frigidpelts Slain
							providers = {
								{ "n", 193062 },	-- Prowling Frigidpelt
								{ "n", 193063 },	-- Frigidpelt Matriarch
							},
							coords = {
								{ 63.4, 31.4, THE_AZURE_SPAN },
								{ 64.6, 30.2, THE_AZURE_SPAN },
							},
						}),
					},
				}),
				q(68642, {	-- Needles to Say
					sourceQuests = {
						68641,	-- Mossing the Mark
						68639,	-- Prowling Polar Predators
					},
					provider = { "n", 192830 },	-- Steria Duskgrove
					coord = { 63.6, 28.8, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/15 Arcane-Infused Quill
							provider = { "i", 198336 },	-- Arcane-Infused Quill
							crs = {
								193044,	-- Prickly Crystalspine
								193053,	-- Barbed Bakar
							},
						}),
					},
				}),
				q(68643, {	-- Vitamins and Minerals
					sourceQuests = {
						68641,	-- Mossing the Mark
						68639,	-- Prowling Polar Predators
					},
					provider = { "n", 192825 },	-- Callisto Windsor
					coord = { 63.6, 28.9, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/4 Vial of Mineral Water
							providers = {
								{ "i", 198797 },	-- Vial of Mineral Water
								{ "o", 378175 },	-- Strange Ice Crystal
							},
							coords = {
								{ 64.6, 29.6, THE_AZURE_SPAN },
								{ 65.2, 28.2, THE_AZURE_SPAN },
								{ 65.6, 30.2, THE_AZURE_SPAN },
							},
						}),
					},
				}),
				q(68644, {	-- Sugar, Spice, and Everything Nice
					sourceQuests = {
						68642,	-- Needles to Say
						68643,	-- Vitamins and Minerals
					},
					provider = { "n", 192830 },	-- Steria Duskgrove
					coord = { 63.6, 28.8, THE_AZURE_SPAN },
					groups = {
						objective(2, {	-- 0/1 Prepare Treatment
							provider = { "o", 379051 },	-- Steria's Mortar and Pestle
							coord = { 63.6, 28.9, THE_AZURE_SPAN },
						}),
						objective(4, {	-- 0/1 Treat Sylvie
							provider = { "n", 193068 },	-- Sylvie
							coord = { 63.6, 28.8, THE_AZURE_SPAN },
						}),
					},
				}),
				q(69862, {	-- Save a Slyvern
					sourceQuests = { 68644 },	-- Sugar, Spice, and Everything Nice
					provider = { "n", 192830 },	-- Steria Duskgrove
					coord = { 63.6, 28.8, THE_AZURE_SPAN },
				}),
				q(70338, {	-- They Took the Kits
					sourceQuests = { 69862 },	-- Save a Slyvern
					provider = { "n", 192830 },	-- Steria Duskgrove
					coord = { 65.7, 30.8, THE_AZURE_SPAN },
					groups = {
						i(200526),	-- Steria's Charm of Invisibility
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16428.05, {	-- Brackenhide Water Hole
				q(66261, {	-- A Minor Setback
					sourceQuests = { 66340 },	-- Into the Azure
					provider = { "n", 187764 },	-- Illusory Mage
					coord = { 21.0, 38.9, THE_AZURE_SPAN },
					isBreadcrumb = true,
				}),
				q(66262, {	-- Waste Water Cleanup
					sourceQuests = { 66261 },	-- A Minor Setback
					provider = { "n", 187463 },	-- Detry Hornswald
					coord = { 22.7, 41.7, THE_AZURE_SPAN },
				}),
				q(66263, {	-- A Precision Approach
					sourceQuests = { 66262 },	-- Waste Water Cleanup
					provider = { "n", 187463 },	-- Detry Hornswald
					coord = { 22.7, 41.7, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Flayfist slain
							provider = { "n", 187505 },	-- Flayfist <Gnawbone Warboss>
							coord = { 24.8, 39.0, THE_AZURE_SPAN },
						}),
					},
				}),
				q(66264, {	-- Disarmed and Docile
					sourceQuests = { 66262 },	-- Waste Water Cleanup
					provider = { "n", 187463 },	-- Detry Hornswald
					coord = { 22.7, 41.7, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/15 Gnawbone Armaments
							providers = {
								{ "i", 191424 },	-- Gnawbone Armaments
								{ "o", 376535 },	-- Gnawbone Weapon Rack
							},
							coord = { 23.8, 40.3, THE_AZURE_SPAN },
						}),
					},
				}),
				q(66266, {	-- Filthy Mongrels
					sourceQuests = {
						66263,	-- A Precision Approach
						66264,	-- Disarmed and Docile
					},
					provider = { "n", 187463 },	-- Detry Hornswald
					coord = { 22.7, 41.7, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/3 Hyena Matriarch slain
							provider = { "n", 187566 },	-- Hyena Matriarch
							coord = { 24.2, 43.0, THE_AZURE_SPAN },
						}),
						objective(2, {	-- 0/12 Hyena Mongrel slain
							provider = { "n", 187565 },	-- Hyena Mongrel
							coord = { 23.8, 42.2, THE_AZURE_SPAN },
						}),
					},
				}),
				q(66267, {	-- M.E.T.A
					sourceQuests = {
						66263,	-- A Precision Approach
						66264,	-- Disarmed and Docile
					},
					provider = { "n", 198202 },	-- Illusory Mage
					coord = { 23.5, 41.8, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/6 Abused animals freed
							providers = {
								{ "n", 187573 },	-- Trapped Mammoth
								{ "n", 187575 },	-- Trapped Vorquin
								{ "n", 187579 },	-- Trapped Beaver
								{ "n", 187574 },	-- Trapped Hornswog
								{ "n", 187578 },	-- Trapped Bruffalon
								{ "n", 187580 },	-- Trapped Ottuk
							},
						}),
						objective(2, {	-- 0/6 Duskpaw Key
							providers = {
								{ "i", 191736 },	-- Duskpaw Key
								{ "o", 376414 },	-- Gnawed Keys
							},
							coord = { 24.4, 41.3, THE_AZURE_SPAN },
						}),
					},
				}),
				q(66265, {	-- Who's Next?
					sourceQuests = {
						66263,	-- A Precision Approach
						66264,	-- Disarmed and Docile
					},
					provider = { "n", 187463 },	-- Detry Hornswald
					coord = { 22.7, 41.7, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Cracktooth slain
							provider = { "n", 187528 },	-- Cracktooth <Duskpaw Huntmaster>
							coord = { 24.2, 41.8, THE_AZURE_SPAN },
						}),
					},
				}),
				q(66269, {	-- Just To Be Sure
					sourceQuests = {
						66266,	-- Filthy Mongrels
						66267,	-- M.E.T.A
						66265,	-- Who's Next?
					},
					provider = { "n", 187463 },	-- Detry Hornswald
					coord = { 22.7, 41.7, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/12 Stormfang elementalists slain
							providers = {
								{ "n", 187551 },	-- Stormfang Dustcaller
								{ "n", 187553 },	-- Bloodclaw <Stormfang High Shaman>
								{ "n", 187931 },	-- Stormfang Bonecaster
								{ "n", 187552 },	-- Stormfang Shaman
								{ "n", 187930 },	-- Stormfang Hexspiter
							},
						}),
					},
				}),
				q(66268, {	-- Third Try's the Charm
					sourceQuests = {
						66266,	-- Filthy Mongrels
						66267,	-- M.E.T.A
						66265,	-- Who's Next?
					},
					provider = { "n", 187463 },	-- Detry Hornswald
					coord = { 22.7, 41.7, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Bloodclaw slain
							provider = { "n", 187553 },	-- Bloodclaw <Stormfang High Shaman>
							coord = { 22.2, 43.6, THE_AZURE_SPAN },
						}),
					},
				}),
				q(66270, {	-- Whack-a-Gnoll
					sourceQuests = {
						66269,	-- Just To Be Sure
						66268,	-- Third Try's the Charm
					},
					provider = { "n", 187463 },	-- Detry Hornswald
					coord = { 22.7, 41.7, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/100% Reach the challengers
							providers = {
								{ "n", 187750 },	-- Deathwind
								{ "n", 187749 },	-- Facebreaker
								{ "n", 187751 },	-- Charfang
								{ "n", 187752 },	-- Hacklung
							},
							coords = {
								{ 21.4, 41.2, THE_AZURE_SPAN },
								{ 21.4, 41.4, THE_AZURE_SPAN },
							},
						}),
						i(198432),	-- Crude Wind Charm
						i(198036),	-- Spineripper's Fang
						i(197385),	-- Renewed Proto-Drake: Horned Jaw (MM!)
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16428.06, {	-- Creektooth Den
				q(65279, {	-- By Royal Decree
					sourceQuests = {
						65686,	-- To the Azure Span
						DF_ACCOUNT_CAMPAIGN_QUEST,
					},
					sourceQuestNumRequired = 1,
					qgs = {
						183997,	-- Gnoll Mon-Ark
						185749,	-- Gnoll Mon-Ark [Follows you Around]
					},
					coord = { 16.2, 20.9, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/8 Brackenhide Warrior slain
							providers = {
								{ "n", 183956 },	-- Brackenhide Warrior
								{ "n", 184037 },	-- Brackenhide Rot Rancher
							},
							coord = { 16.0, 20.6, THE_AZURE_SPAN },
						}),
						objective(2, {	-- 0/4 Brackenhide Shaman slain
							provider = { "n", 183957 },	-- Brackenhide Shaman
							coord = { 14.4, 20.4, THE_AZURE_SPAN },
						}),
						objective(3, {	-- 0/1 Brackenhide Warrior slain
							providers = {
								{ "n", 183956 },	-- Brackenhide Warrior
								{ "n", 184037 },	-- Brackenhide Rot Rancher
							},
							coord = { 16.0, 20.6, THE_AZURE_SPAN },
						}),
						objective(4, {	-- 0/5 Brackenhide Warrior slain
							providers = {
								{ "n", 183956 },	-- Brackenhide Warrior
								{ "n", 184037 },	-- Brackenhide Rot Rancher
								{ "n", 183957 },	-- Brackenhide Shaman
								{ "n", 185325 },	-- Brackenhide Whelp
							},
							coords = {
								{ 16.0, 20.6, THE_AZURE_SPAN },
								{ 14.4, 20.4, THE_AZURE_SPAN },
								{ 14.2, 21.6, THE_AZURE_SPAN },
							},
						}),
					},
				}),
				q(65306, {	-- Rot Rancher
					sourceQuests = {
						65686,	-- To the Azure Span
						DF_ACCOUNT_CAMPAIGN_QUEST,
					},
					sourceQuestNumRequired = 1,
					qgs = {
						183997,	-- Gnoll Mon-Ark
						185749,	-- Gnoll Mon-Ark [Follows you Around]
					},
					coord = { 16.2, 20.9, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/20 Smelly Ooze
							providers = {
								{ "i", 189183 },	-- Smelly Ooze
								{ "o", 375266 },	-- Rotting Sap
							},
							coord = { 13.9, 21.2, THE_AZURE_SPAN },
							crs = {
								184011,	-- Errant Rot
								186141,	-- Errant Rot
							},
						}),
					},
				}),
				q(65302, {	-- Keys to the Kingdom
					sourceQuests = {
						65279,	-- By Royal Decree
						65306,	-- Rot Rancher
					},
					provider = { "n", 185749 },	-- Gnoll Mon-Ark [Follows you Around]
					coord = { 13.8, 21.2, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Sticky Gnoll Key
							providers = {
								{ "i", 188959 },	-- Sticky Gnoll Key
								{ "o", 375513 },	-- Royal Key
							},
							coord = { 13.8, 21.9, THE_AZURE_SPAN },
						}),
						objective(2, {	-- 0/1 Gnoll "Lances"
							providers = {
								{ "i", 189126 },	-- Gnoll "Lances"
								{ "o", 375024 },	-- Royal Coffers
							},
							coord = { 14.6, 20.5, THE_AZURE_SPAN },
						}),
					},
				}),
				q(65594, {	-- Making a Mountain Out of a Gnoll Hill
					sourceQuests = { 65302 },	-- Keys to the Kingdom
					provider = { "n", 183997 },	-- Gnoll Mon-Ark
					coord = { 15.7, 19.2, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Hop on your slime mount
							provider = { "n", 189840 },	-- Purified Slime
							coord = { 15.6, 19.2, THE_AZURE_SPAN },
						}),
					},
				}),
				q(65595, {	-- One Bad Apple
					sourceQuests = { 65594 },	-- Making a Mountain Out of a Gnoll Hill
					provider = { "n", 183997 },	-- Gnoll Mon-Ark
					coord = { 12.9, 22.0, THE_AZURE_SPAN },
					groups = {
						i(198671),	-- Mystic's String of Slime
						i(198090),	-- Jar of Excess Slime (TOY!)
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16428.07, {	-- Shiverweb Vale
				q(65750, {	-- Eight-Legged Menace
					sourceQuests = { 65686 },	-- To the Azure Span
					provider = { "n", 185778 },	-- Lilial Dawnburst
					coord = { 51.7, 62.0, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/10 Shiverweb Creepers or Shiverweb Crawlers slain
							providers = {
								{ "n", 185810 },	-- Shiverweb Crawler
								{ "n", 185811 },	-- Shiverweb Creeper
							},
							coords = {
								{ 50.2, 59.8, THE_AZURE_SPAN },
								{ 49.8, 61.8, THE_AZURE_SPAN },
							},
						}),
						objective(2, {	-- 0/3 Primalist Tenders slain
							provider = { "n", 186111 },	-- Primalist Tender
							coord = { 50.6, 59.2, THE_AZURE_SPAN },
						}),
					},
				}),
				q(65769, {	-- Icy Webs
					sourceQuests = { 65686 },	-- To the Azure Span
					provider = { "n", 185778 },	-- Lilial Dawnburst
					coord = { 51.7, 62.0, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/6 Cocooned Survivor freed
							provider = { "n", 186222 },	-- Cocooned Survivor
							coord = { 50.4, 61.4, THE_AZURE_SPAN },
						}),
					},
				}),
				q(65758, {	-- Grungir the Explorer
					sourceQuests = {
						65750,	-- Eight-Legged Menace
						65769,	-- Icy Webs
					},
					provider = { "n", 185778 },	-- Lilial Dawnburst
					coord = { 51.7, 62.0, THE_AZURE_SPAN },
				}),
				q(65832, {	-- Dwarven Antifreeze
					sourceQuests = { 65758 },	-- Grungir the Explorer
					provider = { "n", 185806 },	-- Grungir Ironspout
					coord = { 49.0, 64.2, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/6 Flask of Dwarven Antifreeze
							provider = { "i", 191042 },	-- Flask of Dwarven Antifreeze
							coord = { 50.9, 62.3, THE_AZURE_SPAN },
							crs = {
								185814,	-- Shiverweb Crusher
								186112,	-- Primalist Infuser
								195397,	-- Shiverweb Cloaker
							},
						}),
					},
				}),
				q(65833, {	-- Primalist Tampering
					sourceQuests = { 65758 },	-- Grungir the Explorer
					provider = { "n", 185806 },	-- Grungir Ironspout
					coord = { 49.0, 64.2, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Julh'ek's Runestone
							provider = { "i", 191137 },	-- Julh'ek's Runestone
							coord = { 47.6, 62.4, THE_AZURE_SPAN },
							cr = 186923,	-- Frostcaller Julh'ek
						}),
						objective(2, {	-- 0/1 Nai'jin's Runestone
							provider = { "i", 191135 },	-- Nai'jin's Runestone
							coord = { 47.6, 64.4, THE_AZURE_SPAN },
							cr = 186921,	-- Frostcaller Nai'jin
						}),
						objective(3, {	-- 0/1 Sin'tia's Runestone
							provider = { "i", 191136 },	-- Sin'tia's Runestone
							coord = { 49.0, 65.8, THE_AZURE_SPAN },
							cr = 186922,	-- Frostcaller Sin'tia
						}),
					},
				}),
				q(65834, {	-- Kill the Queen
					sourceQuests = {
						65832,	-- Dwarven Antifreeze
						65833,	-- Primalist Tampering
					},
					provider = { "n", 185806 },	-- Grungir Ironspout
					coord = { 49.0, 64.2, THE_AZURE_SPAN },
					qi = 191044,	-- Spider Squasher (PQI!)
					groups = {
						objective(1, {	-- 0/1 Shiverweb Queen slain
							provider = { "n", 186064 },	-- Shiverweb Queen
							coord = { 47.2, 65.6, THE_AZURE_SPAN },
						}),
						i(191044),	-- Spider Squasher
						i(198353),	-- Shiverweb Egg (PET!)
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16428.08, {	-- Kauriq Gleamlet
				q(65925, {	-- Culling the Cullers
					sourceQuests = { 67036 },	-- Wrath of the Kirin Tor
					provider = { "n", 186157 },	-- Ruriq
					coord = { 44.8, 50.6, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/10 Vicious Ice Slitherer slain
							provider = { "n", 186391 },	-- Vicious Ice Slitherer
							coord = { 45.4, 50.6, THE_AZURE_SPAN },
						}),
						objective(2, {	-- 0/3 Vicious Ice Borer slain
							provider = { "n", 186392 },	-- Vicious Ice Borer
							coord = { 45.8, 51.0, THE_AZURE_SPAN },
						}),
					},
				}),
				q(65914, {	-- Mammoths Matter
					sourceQuests = { 67036 },	-- Wrath of the Kirin Tor
					provider = { "n", 186157 },	-- Ruriq
					coord = { 44.8, 50.6, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/7 On'tuq Hide Scraps
							providers = {
								{ "i", 191091 },	-- On'tuq Hide Scraps
								{ "o", 376172 },	-- On'tuq Mammoth
							},
							coord = { 45.1, 50.8, THE_AZURE_SPAN },
						}),
						objective(2, {	-- 0/5 On'tuq Tusk
							providers = {
								{ "i", 191092 },	-- On'tuq Tusk
								{ "o", 376174 },	-- On'tuq Mammoth Matriarch
							},
							coord = { 46.0, 50.5, THE_AZURE_SPAN },
							cr = 190467,	-- Vorgan the Mangler
						}),
					},
				}),
				q(65926, {	-- Tackling the Falls
					sourceQuests = {
						65925,	-- Culling the Cullers
						65914,	-- Mammoths Matter
					},
					provider = { "n", 186157 },	-- Ruriq
					coord = { 45.4, 54.2, THE_AZURE_SPAN },
				}),
				q(66724, {	-- The Gleamfisher
					sourceQuests = { 65926 },	-- Tackling the Falls
					provider = { "n", 186386 },	-- Kauj
					coord = { 45.5, 54.2, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/3 Gleamfish slain
							provider = { "n", 187037 },	-- Gleamfish
							coord = { 45.0, 53.8, THE_AZURE_SPAN },
						}),
						objective(2, {	-- 0/3 Gleamfish
							provider = { "i", 194324 },	-- Gleamfish
						}),
					},
				}),
				q(65929, {	-- Ice Breakers
					sourceQuests = { 66724 },	-- The Gleamfisher
					provider = { "n", 186157 },	-- Ruriq
					coord = { 45.4, 54.2, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/5 Freezing Water thawed
							provider = { "n", 186398 },	-- Freezing Water
							coord = { 46.2, 57.0, THE_AZURE_SPAN },
						}),
					},
				}),
				q(65928, {	-- Wayward Winds
					sourceQuests = { 66724 },	-- The Gleamfisher
					provider = { "n", 186386 },	-- Kauj
					coord = { 45.5, 54.2, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/10 Restless Mote
							provider = { "i", 191199 },	-- Restless Mote
							crs = {
								186397,	-- Restless Wind
								186427,	-- Restless Gale
							},
						}),
					},
				}),
				q(65930, {	-- A Wrestle of Wind and Water
					sourceQuests = {
						65929,	-- Ice Breakers
						65928,	-- Wayward Winds
					},
					provider = { "n", 186386 },	-- Kauj
					coord = { 45.5, 54.2, THE_AZURE_SPAN },
				}),
				q(66155, {	-- Ruriq's River Rapids Ride
					sourceQuests = { 65930 },	-- A Wrestle of Wind and Water
					provider = { "n", 186157 },	-- Ruriq
					coord = { 45.0, 54.0, THE_AZURE_SPAN },
					groups = {
						i(199828),	-- Tuskarr Feet Buckets
						i(199826),	-- Tuskarr Puddle Steppers
						i(199829),	-- Tuskarr Wading Boots
						i(199827),	-- Tuskarr Water Kickers
						i(197607),	-- Windborne Velocidrake: Split Horns (MM!)
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16428.09, {	-- Lost Ruins
				q(66964, {	-- Artifacts in the Wrong Hands
					sourceQuests = {
						66340,	-- Into the Azure
						DF_ACCOUNT_CAMPAIGN_QUEST,
					},
					sourceQuestNumRequired = 1,
					provider = { "n", 196545 },	-- Polky Cogzapper
					coord = { 65.9, 25.3, THE_AZURE_SPAN },
					isBreadcrumb = true,
				}),
				q(70856, {	-- Kill It with Fire
					sourceQuests = { 66964 },	-- Artifacts in the Wrong Hands
					provider = { "n", 191715 },	-- To'tik
					coord = { 67.3, 44.3, THE_AZURE_SPAN },
					qi = 199928,	-- Flamethrower Torch (PQI!)
					groups = {
						objective(1, {	-- 0/10 Infected Plunderers burned
							provider = { "n", 196486 },	-- Infected Plunderer <The Sundered Flame>
							coord = { 68.0, 43.0, THE_AZURE_SPAN },
						}),
						i(199928),	-- Flamethrower Torch
					},
				}),
				q(67111, {	-- The Ailing Apprentice
					sourceQuests = { 66964 },	-- Artifacts in the Wrong Hands
					provider = { "n", 196254 },	-- Kattigat
					coord = { 67.2, 44.4, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/5 Frozen Venom Gland
							provider = { "i", 194747 },	-- Frozen Venom Gland
							coord = { 68.0, 43.2, THE_AZURE_SPAN },
							cr = 192591,	-- Shiverweb Crawler
						}),
						i(194747, {	-- Frozen Venom Gland (QI!)
							sourceID = 181045,
							collectible = false,
						}),
					},
				}),
				q(67724, {	-- The Fending Flames
					sourceQuests = { 66964 },	-- Artifacts in the Wrong Hands
					provider = { "n", 191715 },	-- To'tik
					coord = { 67.3, 44.3, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/4 Shiverweb Silk
							providers = {
								{ "i", 195468 },	-- Shiverweb Silk
								{ "o", 378052 },	-- Spider Silk Cocoon
							},
							coords = {
								{ 68.0, 43.1, THE_AZURE_SPAN },
								{ 68.4, 46.0, THE_AZURE_SPAN },
							},
						}),
					},
				}),
				q(70858, {	-- Back into the Action
					sourceQuests = {
						70856,	-- Kill It with Fire
						67111,	-- The Ailing Apprentice
						67724,	-- The Fending Flames
					},
					provider = { "n", 196254 },	-- Kattigat
					coord = { 67.2, 44.4, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Ice Cold Antidote administered
							provider = { "i", 199930 },	-- Ice Cold Antidote
						}),
					},
				}),
				q(70859, {	-- What the Guardian Beholds
					sourceQuests = { 70858 },	-- Back into the Action
					provider = { "n", 196501 },	-- Alia Sunsoar
					coord = { 67.3, 44.3, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Whispering Shard
							provider = { "i", 200067 },	-- Whispering Shard
							coord = { 69.4, 43.2, THE_AZURE_SPAN },
							cr = 196377,	-- Edavix <Corrupted Guardian>
						}),
					},
				}),
				q(70937, {	-- What Valthrux Once Was
					sourceQuests = { 70858 },	-- Back into the Action
					provider = { "n", 191715 },	-- To'tik
					coord = { 67.3, 44.3, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Crumbling Tablet found
							provider = { "o", 381570 },	-- Crumbling Tablet
							coord = { 70.2, 43.3, THE_AZURE_SPAN },
						}),
						objective(2, {	-- 0/1 Sundered Flame Journal found
							provider = { "o", 381572 },	-- Sundered Flame Journal
							coord = { 70.0, 46.1, THE_AZURE_SPAN },
						}),
						objective(3, {	-- 0/1 Discarded Journal Found
							provider = { "o", 381573 },	-- Discarded Journal
							coord = { 69.5, 44.2, THE_AZURE_SPAN },
						}),
					},
				}),
				q(70931, {	-- Whispered Fragments
					sourceQuests = { 70859 },	-- What the Guardian Beholds
					provider = { "n", 196501 },	-- Alia Sunsoar
					coord = { 67.3, 44.3, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/40 Whispering Fragments
							provider = { "i", 200110 },	-- Whispering Fragments
							coords = {
								{ 70.2, 43.3, THE_AZURE_SPAN },
								{ 70.2, 46.2, THE_AZURE_SPAN },
								{ 70.0, 46.1, THE_AZURE_SPAN },
								{ 69.5, 44.2, THE_AZURE_SPAN },
							},
							crs = {
								196383,	-- Unruly Plunderer <The Sundered Flame>
								196384,	-- Skulking Bruiser <The Sundered Flame>
								196388,	-- Thieving Conjurer <The Sundered Flame>
								196681,	-- Menov <The Sundered Flame>
							},
						}),
					},
				}),
				q(70946, {	-- No One May Wield It
					sourceQuests = {
						70937,	-- What Valthrux Once Was
						70931,	-- Whispered Fragments
					},
					provider = { "n", 191715 },	-- To'tik
					coord = { 67.3, 44.3, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Alia warned
							provider = { "n", 196501 },	-- Alia Sunsoar
							coord = { 67.2, 44.4, THE_AZURE_SPAN },
						}),
					},
				}),
				q(70970, {	-- Good Intentions
					sourceQuests = { 70946 },	-- No One May Wield It
					provider = { "n", 196520 },	-- Kattigat
					coord = { 67.3, 44.4, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Alia stopped
							provider = { "n", 196737 },	-- Alia Sunsoar
							coord = { 72.4, 42.8, THE_AZURE_SPAN },
						}),
						objective(2, {	-- 0/1 Valthrux Destroyed
							provider = { "n", 196773 },	-- Valthrux
						}),
						i(201292),	-- Bramble Chain Belt
						i(201293),	-- Sleet Shined Waistguard
						i(201291),	-- Twisted Leather Belt
						i(201290),	-- Windswept Sash
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16428.10, {	-- Ruins of Karnthar
				q(66391, {	-- To the Ruins!
					sourceQuests = { 66671 },	-- Path to Nowhere
					provider = { "n", 188144 },	-- Rannan Korren
					coord = { 63.4, 58.0, THE_AZURE_SPAN },
					isBreadcrumb = true,	-- Probably? Need checking
				}),
				q(66353, {	-- R.A.D Anomalies
					sourceQuests = { 66391 },	-- To the Ruins!
					provider = { "n", 189171 },	-- Rannan Korren
					coord = { 65.0, 58.6, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/3 Anomalies Recorded
							provider = { "i", 191909 },	-- R.A.D.
						}),
					},
				}),
				q(66352, {	-- What the Enemy Knows
					sourceQuests = { 66391 },	-- To the Ruins!
					provider = { "n", 189166 },	-- Lathos Sunband
					coord = { 65.0, 58.6, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/4 Sundered Flames Expedition Orders
							provider = { "i", 191265 },	-- Sundered Flames Expedition Orders
							crs = {
								187352,	-- Tarasek Warrior <The Sundered Flame>
								188172,	-- Arcane Manipulator <The Sundered Flame>
								188173,	-- Sundered Sentinel <The Sundered Flame>
							},
						}),
					},
				}),
				q(66422, {	-- The Expedition Continues!
					sourceQuests = {
						66353,	-- R.A.D Anomalies
						66352,	-- What the Enemy Knows
					},
					provider = { "n", 189166 },	-- Lathos Sunband
					coord = { 65.0, 58.6, THE_AZURE_SPAN },
				}),
				q(66423, {	-- Worries and Validations
					sourceQuests = { 66422 },	-- The Expedition Continues!
					provider = { "n", 189236 },	-- Lathos Sunband
					coord = { 65.6, 60.8, THE_AZURE_SPAN },
					groups = {
						objective(2, {	-- 0/1 Clue Found
							provider = { "o", 376542 },	-- Time-Worn Draconic Tablet
							coord = { 65.8, 60.6, THE_AZURE_SPAN },
						}),
						objective(3, {	-- 0/1 Clue Found
							provider = { "o", 376829 },	-- Ruined Draconic Tablet
							coord = { 65.3, 60.8, THE_AZURE_SPAN },
						}),
					},
				}),
				q(66425, {	-- Arcane Overload
					sourceQuests = { 66423 },	-- Worries and Validations
					provider = { "n", 188845 },	-- Rannan Korren
					coord = { 65.6, 60.8, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/3 Arcane bubbles dispelled
							provider = { "i", 192110 },	-- R.A.D.D.E.R.
						}),
						objective(2, {	-- 0/1 Lathos Sunband slain
							provider = { "n", 189236 },	-- Lathos Sunband
							coord = { 65.6, 60.8, THE_AZURE_SPAN },
						}),
					},
				}),
				q(66426, {	-- Running Out of Time
					sourceQuests = { 66425 },	-- Arcane Overload
					provider = { "n", 189236 },	-- Lathos Sunband
					coord = { 65.6, 60.8, THE_AZURE_SPAN },
				}),
				q(66427, {	-- A Looming Menace
					sourceQuests = { 66426 },	-- Running Out of Time
					provider = { "n", 189792 },	-- Lathos Sunband
					coord = { 68.5, 60.5, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Arcane Manipulator Tharohn Killed
							provider = { "n", 188171 },	-- Arcane Manipulator Tharohn
							coord = { 68.0, 61.4, THE_AZURE_SPAN },
						}),
					},
				}),
				q(66428, {	-- Friendship For Granted
					sourceQuests = { 66427 },	-- A Looming Menace
					provider = { "n", 189791 },	-- Rannan Korren
					coord = { 68.5, 60.4, THE_AZURE_SPAN },
					groups = {
						i(192475),	-- R.A.D.D.E.R.E.R
					},
				}),
				q(66429, {	-- I Will Remember
					sourceQuests = { 66428 },	-- Friendship For Granted
					provider = { "n", 189791 },	-- Rannan Korren
					coord = { 68.5, 60.4, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Talk to Rannan
							provider = { "n", 193337 },	-- Rannan Korren
							coord = { 63.6, 58.8, THE_AZURE_SPAN },
						}),
						i(202199),	-- Frozen Shard Ring
						i(202198),	-- Salt Crystal Ring
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16428.11, {	-- Rustpine Den
				q(66557, {	-- Academic Acquaintances
					sourceQuests = { 66556 },	-- Ice Cave Ya Got There
					provider = { "n", 189401 },	-- Sonova Snowden
					coord = { 65.4, 15.9, THE_AZURE_SPAN },
					isBreadcrumb = true,
				}),
				q(66671, {	-- Path to Nowhere
					sourceQuests = { 67036 },	-- Wrath of the Kirin Tor
					provider = { "n", 190001 },	-- Caddy Scattershot
					coord = { 45.7, 39.8, THE_AZURE_SPAN },
					isBreadcrumb = true,
				}),
				q(66141, {	-- Broken Traditions, Broken Bodies
					sourceQuests = {
						66671,	-- Path to Nowhere
						66557,	-- Academic Acquaintances
					},
					provider = { "n", 187301 },	-- Garz
					coord = { 63.2, 58.6, THE_AZURE_SPAN },
					isBreadcrumb = true,
				}),
				q(66149, {	-- Elemental Influence
					sourceQuests = { 66141 },	-- Broken Traditions, Broken Bodies
					provider = { "n", 187308 },	-- Garz
					coord = { 63.5, 53.0, THE_AZURE_SPAN },
				}),
				q(66148, {	-- Former Furbolg Family
					sourceQuests = { 66141 },	-- Broken Traditions, Broken Bodies
					provider = { "n", 187308 },	-- Garz
					coord = { 63.5, 53.0, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/15 Rustpine furbolg and elementals slain
							providers = {
								{ "n", 187506 },	-- Stonegrabber Shard <Rustpine Loamcrafter's Pet>
								{ "n", 188102 },	-- Khargall Fivefangs
								{ "n", 191152 },	-- Rustpine Fireflinger
								{ "n", 187396 },	-- Rustpine Immolator
								{ "n", 187539 },	-- Rustpine Loamcrafter
								{ "n", 188664 },	-- Rustpine Loamcrafter
								{ "n", 191155 },	-- Rustpine Loamcrafter
								{ "n", 187405 },	-- Rustpine Rager
								{ "n", 187625 },	-- Stonegrabber Fragment
								{ "n", 188803 },	-- Rustpine Rager
							},
						}),
					},
				}),
				q(66150, {	-- Rescuing Radza
					sourceQuests = { 66141 },	-- Broken Traditions, Broken Bodies
					provider = { "n", 187308 },	-- Garz
					coord = { 63.5, 53.0, THE_AZURE_SPAN },
					groups = {
						objective(2, {	-- 0/1 Radza Thunderclaw defended
							provider = { "n", 188102 },	-- Khargall Fivefangs
							coord = { 61.0, 51.4, THE_AZURE_SPAN },
						}),
					},
				}),
				q(66151, {	-- His Stone Heart
					sourceQuests = {
						66149,	-- Elemental Influence
						66148,	-- Former Furbolg Family
						66150,	-- Rescuing Radza
					},
					provider = { "n", 187616 },	-- Radza Thunderclaw
					coord = { 60.9, 50.5, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Stoneheart slain
							provider = { "n", 187387 },	-- Stoneheart
							coord = { 60.6, 49.6, THE_AZURE_SPAN },
						}),
						i(198002),	-- Draconic Compendium
						i(198009),	-- Gleaming Bronze Blade
						i(198003),	-- Ornate Steel Cleaver
						i(198034),	-- Rustic Barrier
						i(198006),	-- Sharpened Silver Sword
						i(198005),	-- Sleek Obsidian Kris
						i(198004),	-- Steel Draconic Gavel
					},
				}),
				q(66152, {	-- Nowhere to Go
					sourceQuests = { 66151 },	-- His Stone Heart
					provider = { "n", 187535 },	-- Garz
					coord = { 61.0, 50.6, THE_AZURE_SPAN },
				}),
			}),
			header(HEADERS.AchCriteria, 16428.12, {	-- Winterpelt Hollow
				q(70627, {	-- What of the Winterpelt Clan?
					sourceQuests = { 66152 },	-- Nowhere to Go
					provider = { "n", 191123 },	-- Radza Thunderclaw
					coord = { 63.2, 58.7, THE_AZURE_SPAN },
					isBreadcrumb = true,
				}),
				q(66554, {	-- Aggressive Self-Defence
					sourceQuests = { 70627 },	-- What of the Winterpelt Clan?
					provider = { "n", 189401 },	-- Sonova Snowden
					coord = { 65.4, 15.9, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/6 Winterpelt furbolgs defeated
							providers = {
								{ "n", 189372 },	-- Winterpelt Defender
								{ "n", 189381 },	-- Winterpelt Shaman
								{ "n", 189378 },	-- Winterpelt Snowspeaker
								{ "n", 189382 },	-- Winterpelt Guardian
							},
							coords = {
								{ 67.0, 13.0, THE_AZURE_SPAN },
								{ 65.6, 13.2, THE_AZURE_SPAN },
								{ 67.0, 12.8, THE_AZURE_SPAN },
								{ 67.0, 12.0, THE_AZURE_SPAN },
							},
						}),
					},
				}),
				q(66553, {	-- Hollow Up
					sourceQuests = { 70627 },	-- What of the Winterpelt Clan?
					provider = { "n", 189401 },	-- Sonova Snowden
					coord = { 65.4, 15.9, THE_AZURE_SPAN },
				}),
				q(66555, {	-- Bear With Me
					sourceQuests = {
						66554,	-- Aggressive Self-Defence
						66553,	-- Hollow Up
					},
					provider = { "n", 189401 },	-- Sonova Snowden
					coord = { 65.4, 15.9, THE_AZURE_SPAN },
				}),
				q(66556, {	-- Ice Cave Ya Got There
					sourceQuests = { 66555 },	-- Bear With Me
					provider = { "n", 189401 },	-- Sonova Snowden
					coord = { 65.4, 15.9, THE_AZURE_SPAN },
					groups = {
						i(197988),	-- Frozen Shard Ring
						i(197627),	-- Windborne Velocidrake: Finned Neck (MM!)
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16580.01, {	-- WANTED: Frigellus
				q(66488, {	-- WANTED: Frigellus
					sourceQuests = { 67036 },	-- Wrath of the Kirin Tor
					provider = { "o", 376757 },	-- WANTED: Frigellus
					coord = { 46.2, 39.6, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Frigellus slain
							provider = { "n", 189217 },	-- Frigellus
							coord = { 47.8, 38.0, THE_AZURE_SPAN },
						}),
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16580.02, {	-- Tending the Forge
				q(66523, {	-- Tending the Forge
					sourceQuests = { 67036 },	-- Wrath of the Kirin Tor
					provider = { "n", 189208 },	-- Custodian Vernagos
					coord = { 46.1, 41.0, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/4 Frozen Core
							provider = { "i", 192474 },	-- Frozen Core
							coord = { 47.2, 39.0, THE_AZURE_SPAN },
							cr = 189312,	-- Calving Elemental
						}),
						objective(2, {	-- 0/8 Hornswog Hide Scraps
							provider = { "i", 192473 },	-- Hornswog Hide Scraps
							coord = { 45.6, 40.6, THE_AZURE_SPAN },
							cr = 189314,	-- Encroaching Hornswog
						}),
						objective(3, {	-- 0/12 Dormant Embercone
							providers = {
								{ "i", 192776 },	-- Dormant Embercone
								{ "o", 376792 },	-- Dormant Embercone
							},
							coords = {
								{ 45.1, 39.7, THE_AZURE_SPAN },
								{ 45.9, 40.8, THE_AZURE_SPAN },
								{ 46.9, 41.3, THE_AZURE_SPAN },
								{ 47.1, 39.7, THE_AZURE_SPAN },
							},
						}),
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16580.03, {	-- Setting the Defense
				q(66489, {	-- Setting the Defense
					sourceQuests = { 66488 },	-- WANTED: Frigellus
					provider = { "n", 192335 },	-- Arch Enchanter Celeste
					coord = { 46.0, 38.4, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/6 Azure Defender Empowered
							provider = { "i", 192471 },	-- Arch Instructor's Wand
						}),
						objective(2, {	-- 0/1 Azure Defender slain
							provider = { "n", 192593 },	-- Azure Defender
							coord = { 46.0, 38.8, THE_AZURE_SPAN },
						}),
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16580.04, {	-- Send It!
				q(66493, {	-- Send It!
					sourceQuests = { 66523 },	-- Tending the Forge
					provider = { "n", 188915 },	-- Supply Portal
					coord = { 46.0, 38.8, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Talk to the Supply Portal
							provider = { "n", 188915 },	-- Supply Portal <Quartermaster>
							coord = { 46.0, 38.8, THE_AZURE_SPAN },
						}),
						i(197107),	-- Highland Drake: Triple Finned Head (MM!)
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16580.05, {	-- For The Love of Others
				q(69904, {	-- Suspiciously Quiet
					sourceQuests = { 65855 },	-- Aiding Azure Span
					provider = { "n", 183543 },	-- Noriko the All-Remembering
					coord = { 46.6, 40.2, THE_AZURE_SPAN },
					isBreadcrumb = true,
					groups = {
						objective(1, {	-- 0/1 Apprentices Found
							provider = { "n", 189198 },	-- Apprentice Scrumpy
							coord = { 47.6, 40.2, THE_AZURE_SPAN },
						}),
					},
				}),
				q(66500, {	-- Ways of Seeing
					sourceQuests = { 69904 },	-- Suspiciously Quiet
					provider = { "n", 189198 },	-- Apprentice Scrumpy
					coord = { 47.7, 40.2, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Mosaic Investigated
							provider = { "o", 376767 },	-- Lingering Image
							coord = { 47.7, 40.1, THE_AZURE_SPAN },
						}),
						objective(2, {	-- 0/1 Tower Investigated
							provider = { "o", 376971 },	-- Lingering Image
							coord = { 47.0, 40.3, THE_AZURE_SPAN },
						}),
						objective(3, {	-- 0/1 Workshop Investigated
							provider = { "o", 376972 },	-- Lingering Image
							coord = { 46.1, 40.9, THE_AZURE_SPAN },
						}),
						objective(4, {	-- 0/1 Pavilion Investigated
							provider = { "o", 376974 },	-- Lingering Image
							coord = { 46.0, 38.6, THE_AZURE_SPAN },
						}),
					},
				}),
				q(66503, {	-- For The Love of Others
					sourceQuests = { 66500 },	-- Ways of Seeing
					provider = { "n", 183543 },	-- Noriko the All-Remembering
					coord = { 46.6, 40.2, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Noriko the All-Remembering slain
							provider = { "n", 183543 },	-- Noriko the All-Remembering
							coord = { 46.6, 40.0, THE_AZURE_SPAN },
						}),
						objective(3, {	-- 0/1 Investigate the Ancient Remains
							provider = { "o", 376779 },	-- Ancient Remains
							coord = { 47.1, 40.3, THE_AZURE_SPAN },
						}),
						objective(4, {	-- 0/1 Echo of Loss Slain
							provider = { "n", 190259 },	-- Echo of Loss
							coord = { 47.0, 40.4, THE_AZURE_SPAN },
						}),
						i(198676),	-- Divo's Worn Cloth
						i(200926),	-- Compendium of Love (TOY!)
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16580.06, {	-- Fishing: Aileron Seamoth
				q(66212, {	-- Fishing: Aileron Seamoth
					sourceQuests = { 65849 },	-- To Iskaara
					provider = { "n", 193877 },	-- Lukoturukk
					coord = { 14.1, 49.4, THE_AZURE_SPAN },
					requireSkill = FISHING,
					groups = {
						objective(1, {	-- 0/5 Aileron Seamoth
							cost = {{ "i", 194967, 5 }},	-- 5x Aileron Seamoth
						}),
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16580.07, {	-- The Weave of a Tale
				q(66213, {	-- The Weave of a Tale
					sourceQuests = { 65849 },	-- To Iskaara
					provider = { "n", 186446 },	-- Elder Nappa
					coord = { 12.4, 49.4, THE_AZURE_SPAN },
				}),
			}),
			header(HEADERS.AchCriteria, 16580.08, {	-- WANTED: Krojek the Shoreprowler
				q(66217, {	-- WANTED: Krojek the Shoreprowler
					sourceQuests = { 65849 },	-- To Iskaara
					provider = { "n", 186568 },	-- Bukarakikk
					coord = { 13.2, 48.8, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Krojek The Shoreprowler slain
							provider = { "n", 187645 },	-- Krojek The Shoreprowler
							coord = { 10.4, 53.6, THE_AZURE_SPAN },
						}),
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16580.09, {	-- Can We Keep It?
				q(66218, {	-- Scampering Scamps
					sourceQuests = { 65849 },	-- To Iskaara
					provider = { "n", 186186 },	-- Hanu
					coords = {
						{ 13.5, 48.2, THE_AZURE_SPAN },
						{ 12.9, 48.7, THE_AZURE_SPAN },
					},
					groups = {
						objective(1, {	-- 0/1 Neelo and Nau found
							provider = { "n", 187674 },	-- Neelo
							coord = { 10.6, 46.8, THE_AZURE_SPAN },
						}),
					},
				}),
				q(66223, {	-- Can We Keep It?
					sourceQuests = { 66218 },	-- Scampering Scamps
					provider = { "n", 187674 },	-- Neelo
					coord = { 10.6, 46.9, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/7 Frigidfish
							cost = {{ "i", 192153, 7 }},	-- 7x Frigidfish
						}),
						i(201295),	-- Neelo's Spare Blanket
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16580.10, {	-- Toejam the Terrible
				q(66558, {	-- Rowie
					sourceQuests = { 65849 },	-- To Iskaara
					provider = { "n", 189533 },	-- Auntie Kaunnie
					coord = { 13.8, 47.6, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Rowie sent home
							provider = { "n", 186542 },	-- Rowie
							coord = { 16.0, 50.4, THE_AZURE_SPAN },
						}),
					},
				}),
				q(70129, {	-- Toejam the Terrible
					sourceQuests = { 66558 },	-- Rowie
					provider = { "n", 186542 },	-- Rowie
					coord = { 16.1, 50.4, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Toejam the Terrible slain
							provider = { "n", 193733 },	-- Toejam the Terrible
							coord = { 16.8, 49.2, THE_AZURE_SPAN },
						}),
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16580.11, {	-- Nothing for Breakfast
				q(71233, {	-- Falling Water
					provider = { "n", 194613 },	-- Unkimi
					coord = { 28.5, 35.1, THE_AZURE_SPAN },
					isBreadcrumb = true,
				}),
				q(66837, {	-- Nothing for Breakfast
					sourceQuests = { 71233 },	-- Falling Water [Might be the only true SQ here..]
					provider = { "n", 190315 },	-- Willa Stronghinge
					coord = { 18.7, 24.5, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/8 Vorquin Meat
							provider = { "i", 193219 },	-- Vorquin Meat
							crs = {
								190944,	-- Vorquin Strider
								194433,	-- Vorquin Foal
							},
						}),
						objective(2, {	-- 0/3 Moose Flank
							provider = { "i", 194030 },	-- Moose Flank
							crs = {
								190726,	-- Striped Bruffalon
								195375,	-- Red Furred Bull
								195376,	-- Red Furred Cow
								195378,	-- Red Furred Calf
								197930,	-- Red Furred Bull
								197948,	-- Red Furred Cow
								197949,	-- Red Furred Calf
							},
						}),
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16580.12, {	-- It's Cold Up Here
				q(66838, {	-- It's Cold Up Here
					sourceQuests = { 71233 },	-- Falling Water
					provider = { "n", 190315 },	-- Willa Stronghinge
					coord = { 18.7, 24.5, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/7 Thick Bear Pelt
							provider = { "i", 193220 },	-- Thick Bear Pelt
							crs = {
								190731,	-- Thickmane Bear
								194436,	-- Juvenile Thickmane Bear
								194439,	-- Thickmane Matriarch
							},
						}),
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16580.13, {	-- It's Brew Time
				q(66839, {	-- It's Brew Time
					sourceQuests = { 71233 },	-- Falling Water
					provider = { "n", 190672 },	-- Modurun Sixtoes
					coord = { 19.0, 23.3, THE_AZURE_SPAN },
				}),
			}),
			header(HEADERS.AchCriteria, 16580.14, {	-- Out of Lukh
				q(66843, {	-- Out of Lukh
					sourceQuests = { 71233 },	-- Falling Water
					provider = { "n", 190884 },	-- Branor Broadbraw
					coord = { 19.3, 26.9, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Lukh found.
							provider = { "n", 190887 },	-- Lukh Rockrunner
							coord = { 15.4, 27.6, THE_AZURE_SPAN },
						}),
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16580.15, {	-- The Great Shokhari
				q(66844, {	-- The Great Shokhari
					sourceQuests = { 71233 },	-- Falling Water
					provider = { "n", 190892 },	-- Zon'Wogi
					coord = { 19.0, 24.0, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Sky Vixen Shokhari slain
							provider = { "n", 190761 },	-- Sky Vixen Shokhari <Great Slyvern>
							coord = { 13.2, 26.4, THE_AZURE_SPAN },
						}),
						i(193619),	-- Yipper (PET!)
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16580.16, {	-- The Heart of the Deck
				q(66841, {	-- A Shard of the Past
					sourceQuests = {
						66839,	-- It's Brew Time
						66838,	-- It's Cold Up Here
						66837,	-- Nothing for Breakfast
						66844,	-- The Great Shokhari
					},
					provider = { "n", 190666 },	-- Gannar Fullpack
					coord = { 19.2, 24.7, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Ancient Artifact
							providers = {
								{ "i", 193382 },	-- Ancient Artifact
								{ "o", 377224 },	-- Ancient Artifact
							},
							coord = { 17.6, 28.2, THE_AZURE_SPAN },
						}),
					},
				}),
				q(66840, {	-- Water Safety
					sourceQuests = {
						66839,	-- It's Brew Time
						66838,	-- It's Cold Up Here
						66837,	-- Nothing for Breakfast
					},
					provider = { "n", 190679 },	-- Manny Read
					coord = { 18.5, 23.7, THE_AZURE_SPAN },
					qi = 193569,	-- Water Testing Flask (PQI!)
					groups = {
						objective(1, {	-- 0/3 Waterfall samples collected
							provider = { "n", 191137 },	-- Water Sample Location
						}),
						i(193569),	-- Water Testing Flask
					},
				}),
				q(66845, {	-- Legendary Foil
					sourceQuests = {
						66841,	-- A Shard of the Past
						66840,	-- Water Safety
					},
					provider = { "n", 190799 },	-- Manny Read
					coord = { 18.7, 24.4, THE_AZURE_SPAN },
				}),
				q(66846, {	-- The Heart of the Deck
					sourceQuests = { 66845 },	-- Legendary Foil
					provider = { "n", 191741 },	-- Mysterious Apparition
					coord = { 18.8, 24.4, THE_AZURE_SPAN },
				}),
			}),
			header(HEADERS.Achievement, 17773, {	-- A Blue Dawn
				timeline = { ADDED_10_1_0 },
				groups = {
					q(72900, {	-- Keeper of the Ossuary
						qgs = {
							187676,	-- Kalecgos
							190000,	-- Kalecgos
						},
						coords = {
							{ 61.4, 36.2, VALDRAKKEN },
							{ 39.4, 63.0, THE_AZURE_SPAN },
						},
						maps = { THALDRASZUS },
						groups = {
							objective(1, {	-- 0/1 Speak to Senegos within the Veiled Ossuary
								provider = { "n", 199923 },	-- Senegos
								coord = { 62.2, 17.8, THALDRASZUS },
							}),
						},
					}),
					q(72921, {	-- On the Trail Again
						sourceQuests = { 72900 },	-- Keeper of the Ossuary
						provider = { "n", 199923 },	-- Senegos
						coord = { 62.2, 17.9, THALDRASZUS },
						groups = {
							objective(1, {	-- 0/1 Speak to Senegos
								provider = { "n", 199923 },	-- Senegos
								coord = { 62.2, 17.8, THALDRASZUS },
							}),
							objective(2, {	-- 0/1 Speak to Stellagosa
								provider = { "n", 200099 },	-- Stellagosa
								coord = { 62.2, 17.8, THALDRASZUS },
							}),
							objective(3, {	-- 0/1 Tome of Fanciful Spheres
								providers = {
									{ "i", 202240 },	-- Tome of Fanciful Spheres
									{ "o", 385562 },	-- Hidden Tome
								},
								coord = { 60.9, 16.7, THALDRASZUS },
							}),
							objective(4, {	-- 0/1 Tome of Rolling
								providers = {
									{ "i", 202241 },	-- Tome of Rolling
									{ "o", 385563 },	-- Hidden Tome
								},
								coord = { 61.7, 12.8, THALDRASZUS },
							}),
							objective(5, {	-- 0/1 Tome of Sticking
								providers = {
									{ "i", 202242 },	-- Tome of Sticking
									{ "o", 385564 },	-- Hidden Tome
								},
								coord = { 64.4, 15.1, THALDRASZUS },
							}),
						},
					}),
					q(72933, {	-- Rolling Out
						sourceQuests = { 72921 },	-- On the Trail Again
						provider = { "n", 199961 },	-- Senegos
						coord = { 63.9, 12.3, THALDRASZUS },
					}),
					q(72934, {	-- Lest We Forget
						sourceQuests = { 72933 },	-- Rolling Out
						provider = { "n", 199969 },	-- Senegos
						coord = { 66.7, 12.0, THALDRASZUS },
						groups = {
							objective(3, {	-- 0/1 Gravestone 01
								provider = { "o", 385769 },	-- Fresh Gravestone
								coord = { 67.0, 12.0, THALDRASZUS },
							}),
							objective(4, {	-- 0/1 Gravestone 02
								provider = { "o", 385772 },	-- Fresh Gravestone
								coord = { 66.9, 11.8, THALDRASZUS },
							}),
							objective(5, {	-- 0/1 Gravestone 03
								provider = { "o", 385774 },	-- Fresh Gravestone
								coord = { 66.8, 11.9, THALDRASZUS },
							}),
							objective(6, {	-- 0/1 Gravestone 04
								provider = { "o", 385776 },	-- Fresh Gravestone
								coord = { 67.0, 12.0, THALDRASZUS },
							}),
							i(258990, {	-- Azure Guardian's Band
								timeline = { ADDED_11_2_7 },
							}),
						},
					}),
					q(73069, {	-- Sindragosa and Malygos's Rest
						sourceQuests = { 72934 },	-- Lest We Forget
						provider = { "n", 200447 },	-- Senegos
						coord = { 67.1, 11.8, THALDRASZUS },
						groups = {
							objective(1, {	-- 0/1 Speak with Senegos
								provider = { "n", 200447 },	-- Senegos
								coord = { 67.0, 11.8, THALDRASZUS },
							}),
						},
					}),
					q(75023, {	-- Memories of Sindragosa and Malygos
						sourceQuests = { 73069 },	-- Sindragosa and Malygos's Rest
						provider = { "n", 200447 },	-- Senegos
						coord = { 67.1, 11.8, THALDRASZUS },
						groups = {
							objective(1, {	-- 0/1 Memory of a Betrayer dispelled
								provider = { "n", 202943 },	-- Memory of a Betrayer
								coord = { 66.8, 11.8, THALDRASZUS },
							}),
							objective(2, {	-- 0/1 Memory of a Master dispelled
								provider = { "n", 202941 },	-- Memory of a Master
								coord = { 67.0, 12.0, THALDRASZUS },
							}),
							objective(3, {	-- 0/1 Memory of a Traitorous Sister dispelled
								provider = { "n", 202940 },	-- Memory of a Traitorous Sister
								coord = { 66.8, 11.6, THALDRASZUS },
							}),
						},
					}),
					q(72935, {	-- Archives Return
						sourceQuests = { 75023 },	-- Memories of Sindragosa and Malygos
						provider = { "n", 200447 },	-- Senegos
						coord = { 67.1, 11.8, THALDRASZUS },
						groups = {
							i(248651, {	-- Draconic Memorial Stone (DECOR!)
								timeline = { ADDED_11_2_7 },
							}),
						},
					}),
					q(72936, {	-- Azuregos's Support
						sourceQuests = { 72935 },	-- Archives Return
						provider = { "n", 190000 },	-- Kalecgos
						coord = { 39.5, 63.1, THE_AZURE_SPAN },
					}),
					q(72937, {	-- Unusual Disruptions
						sourceQuests = { 72936 },	-- Azuregos's Support
						provider = { "n", 199976 },	-- Azuregos
						coord = { 22.5, 23.8, BOREAN_TUNDRA },
						groups = {
							i(205931),	-- Azuregos's Staff (QI!)
							i(258998, {	-- Azure Guardian's Breeches
								timeline = { ADDED_11_2_7 },
							}),
							i(258996, {	-- Azure Guardian's Leggings
								timeline = { ADDED_11_2_7 },
							}),
							i(258995, {	-- Azure Guardian's Legguards
								timeline = { ADDED_11_2_7 },
							}),
							i(258997, {	-- Azure Guardian's Scales
								timeline = { ADDED_11_2_7 },
							}),
						},
					}),
					q(72938, {	-- Archival Arrival
						sourceQuests = { 72937 },	-- Unusual Disruptions
						provider = { "n", 199976 },	-- Azuregos
						coord = { 22.5, 23.8, BOREAN_TUNDRA },
					}),
						-- Quests to select next zone (Blizzard made them incompletable. They disappear once you choose any of the zones)
					q(72940, {	-- Where in the World is a Lost Blue Dragon?
						sourceQuests = {
							72938,	-- Archival Arrival [First questchain part]
						},
						provider = { "n", 190000 },	-- Kalecgos
						coord = { 39.5, 63.1, THE_AZURE_SPAN },
						collectible = false,	-- Blizzard....
					}),
					q(73399, {	-- The Search for Blue Dragons
						sourceQuests = {
							74335,	-- A Moment of Reflection [Theramore]
							74356,	-- Back with the Blues [Winterspring]
							74291,	-- Blue is My Favorite Color [The Jade Forest]
							74783,	-- The Sound of Silence [Crystalsong Forest]
							73181,	-- Zeroing Debt [Booty Bay]
						},
						sourceQuestNumRequired = 1,
						provider = { "n", 190000 },	-- Kalecgos
						coord = { 39.5, 63.1, THE_AZURE_SPAN },
						collectible = false,	-- Blizzard....
					}),
					q(73404, {	-- Lost Blue Dragons
						sourceQuests = {
							74335,	-- A Moment of Reflection [Theramore]
							74356,	-- Back with the Blues [Winterspring]
							74291,	-- Blue is My Favorite Color [The Jade Forest]
							74783,	-- The Sound of Silence [Crystalsong Forest]
							73181,	-- Zeroing Debt [Booty Bay]
						},
						sourceQuestNumRequired = 2,
						provider = { "n", 190000 },	-- Kalecgos
						coord = { 39.5, 63.1, THE_AZURE_SPAN },
						collectible = false,	-- Blizzard....
					}),
					q(73405, {	-- A Pair of Blue Dragons
						sourceQuests = {
							74335,	-- A Moment of Reflection [Theramore]
							74356,	-- Back with the Blues [Winterspring]
							74291,	-- Blue is My Favorite Color [The Jade Forest]
							74783,	-- The Sound of Silence [Crystalsong Forest]
							73181,	-- Zeroing Debt [Booty Bay]
						},
						sourceQuestNumRequired = 3,
						provider = { "n", 190000 },	-- Kalecgos
						coord = { 39.5, 63.1, THE_AZURE_SPAN },
						collectible = false,	-- Blizzard....
					}),
					q(73406, {	-- The Last Missing Blue Dragon
						sourceQuests = {
							74335,	-- A Moment of Reflection [Theramore]
							74356,	-- Back with the Blues [Winterspring]
							74291,	-- Blue is My Favorite Color [The Jade Forest]
							74783,	-- The Sound of Silence [Crystalsong Forest]
							73181,	-- Zeroing Debt [Booty Bay]
						},
						sourceQuestNumRequired = 4,
						provider = { "n", 190000 },	-- Kalecgos
						coord = { 39.5, 63.1, THE_AZURE_SPAN },
						collectible = false,	-- Blizzard....
					}),
					header(HEADERS.Quest, 73026, {	-- Booty Bay
						q(73026, {	-- Booty Bay
							sourceQuests = {
								72940,	-- Where in the World is a Lost Blue Dragon?
								73399,	-- The Search for Blue Dragons
								73404,	-- Lost Blue Dragons
								73405,	-- A Pair of Blue Dragons
								73406,	-- The Last Missing Blue Dragon
							},
							sourceQuestNumRequired = 0,	-- Source quest is never completed due to Blizzard design
							provider = { "n", 199991 },	-- Dragon Locator
							coord = { 39.5, 63.0, THE_AZURE_SPAN },
						}),
						q(72988, {	-- The Booty Bay Journal
							sourceQuests = { 73026 },	-- Booty Bay
							provider = { "n", 186240 },	-- Senegos
							coord = { 39.5, 63.0, THE_AZURE_SPAN },
						}),
						q(72527, {	-- No Such Thing as Bad Luck
							sourceQuests = { 72988 },	-- The Booty Bay Journal
							provider = { "n", 199185 },	-- Zeros
							coord = { 41.3, 73.1, THE_CAPE_OF_STRANGLETHORN },
							groups = {
								i(258982, {	-- Azure Guardian's Belt
									timeline = { ADDED_11_2_7 },
								}),
								i(258981, {	-- Azure Guardian's Girdle
									timeline = { ADDED_11_2_7 },
								}),
								i(258983, {	-- Azure Guardian's Sash
									timeline = { ADDED_11_2_7 },
								}),
								i(258980, {	-- Azure Guardian's Waistguard
									timeline = { ADDED_11_2_7 },
								}),
							},
						}),
						q(72529, {	-- Information is King
							sourceQuests = { 72527 },	-- No Such Thing as Bad Luck
							provider = { "n", 2846 },	-- Blixrez Goodstitch
							coord = { 42.8, 74.1, THE_CAPE_OF_STRANGLETHORN },
							groups = {
								objective(2, {	-- 0/3 Crocolisk Skin
									provider = { "i", 201986 },	-- Crocolisk Skin
									cr = 199196,	-- Sandy Crocolisk
								}),
							},
						}),
						q(72530, {	-- Anyway, I Started Bribing
							sourceQuests = { 72529 },	-- Information is King
							provider = { "n", 199185 },	-- Zeros
							coord = { 42.8, 74.0, THE_CAPE_OF_STRANGLETHORN },
							groups = {
								i(202271),	-- Pouch of Gold Coins (QI!)
								i(258999),	-- Arcane Stone
							},
						}),
						q(72532, {	-- Money, Money, Money!
							sourceQuests = { 72530 },	-- Anyway, I Started Bribing
							provider = { "n", 199185 },	-- Zeros
							coord = { 42.3, 77.4, THE_CAPE_OF_STRANGLETHORN },
							groups = {
								i(204705),	-- Gold Coins
							},
						}),
						q(72533, {	-- Crystals Shmystals
							sourceQuests = { 72530 },	-- Anyway, I Started Bribing
							provider = { "n", 199185 },	-- Zeros
							coord = { 42.3, 77.4, THE_CAPE_OF_STRANGLETHORN },
							groups = {
								objective(2, {	-- 0/1 Worn Brass Key
									provider = { "i", 202284 },	-- Worn Brass Key
									cr = 199351,	-- Captain Grub Redcut
								}),
								objective(3, {	-- 0/1 Gold Ingot
									providers = {
										{ "i", 202281 },	-- Gold Ingot
										{ "o", 385765 },	-- Treasure Chest
									},
									coord = { 33.8, 84.1, THE_CAPE_OF_STRANGLETHORN },
								}),
							},
						}),
						q(72534, {	-- Settled With the Baron
							sourceQuests = {
								72533,	-- Crystals Shmystals
								72532,	-- Money, Money, Money!
							},
							provider = { "n", 199185 },	-- Zeros
							coord = { 42.3, 77.4, THE_CAPE_OF_STRANGLETHORN },
							groups = {
								i(259014, {	-- Azure Guardian's Chestplate
									timeline = { ADDED_11_2_7 },
								}),
								i(259015, {	-- Azure Guardian's Hauberk
									timeline = { ADDED_11_2_7 },
								}),
								i(259016, {	-- Azure Guardian's Vest
									timeline = { ADDED_11_2_7 },
								}),
								i(259013, {	-- Azure Guardian's Vestments
									timeline = { ADDED_11_2_7 },
								}),
							},
						}),
						q(73181, {	-- Zeroing Debt
							sourceQuests = { 72534 },	-- Settled With the Baron
							provider = { "n", 200478 },	-- Senegos
							coord = { 42.0, 77.6, THE_CAPE_OF_STRANGLETHORN },
						}),
					}),
					header(HEADERS.Quest, 73091, {	-- Crystalsong Forest
						q(73091, {	-- Crystalsong Forest
							sourceQuests = {
								72940,	-- Where in the World is a Lost Blue Dragon?
								73399,	-- The Search for Blue Dragons
								73404,	-- Lost Blue Dragons
								73405,	-- A Pair of Blue Dragons
								73406,	-- The Last Missing Blue Dragon
							},
							sourceQuestNumRequired = 0,	-- Source quest is never completed due to Blizzard design
							provider = { "n", 200478 },	-- Senegos
							coord = { 39.5, 63.0, THE_AZURE_SPAN },
						}),
						q(73090, {	-- Regrets in Crystal
							sourceQuests = { 73091 },	-- Crystalsong Forest
							provider = { "n", 190000 },	-- Kalecgos
							coord = { 39.5, 63.1, THE_AZURE_SPAN },
						}),
						q(72670, {	-- Those We Left Behind
							sourceQuests = { 73090 },	-- Regrets in Crystal
							provider = { "n", 199184 },	-- Lanigosa
							coord = { 91.3, 57.2, CRYSTALSONG_FOREST },
						}),
						q(72674, {	-- A Shattered Legacy
							sourceQuests = { 73090 },	-- Regrets in Crystal
							provider = { "n", 199184 },	-- Lanigosa
							coord = { 91.3, 57.2, CRYSTALSONG_FOREST },
							groups = {
								objective(1, {	-- 0/6 Crystal Focus Fragment
									providers = {
										{ "i", 202044 },	-- Crystal Focus Fragment
										{ "o", 384960 },	-- Crystalline Remains
									},
									coords = {
										{ 84.1, 60.8, CRYSTALSONG_FOREST },
										{ 84.8, 58.6, CRYSTALSONG_FOREST },
										{ 85.3, 61.4, CRYSTALSONG_FOREST },
										{ 86.1, 59.4, CRYSTALSONG_FOREST },
										{ 86.9, 58.3, CRYSTALSONG_FOREST },
										{ 87.1, 65.2, CRYSTALSONG_FOREST },
										{ 87.4, 56.2, CRYSTALSONG_FOREST },
										{ 88.0, 62.7, CRYSTALSONG_FOREST },
										{ 88.4, 61.3, CRYSTALSONG_FOREST },
										{ 88.7, 56.4, CRYSTALSONG_FOREST },
									},
								}),
							},
						}),
						q(72679, {	-- An Arcane Requiem
							sourceQuests = {
								72674,	-- A Shattered Legacy
								72670,	-- Those We Left Behind
							},
							provider = { "n", 199184 },	-- Lanigosa
							coord = { 91.3, 57.2, CRYSTALSONG_FOREST },
							groups = {
								i(258989, {	-- Azure Guardian's Signet
									timeline = { ADDED_11_2_7 },
								}),
							},
						}),
						q(74783, {	-- The Sound of Silence
							sourceQuests = { 72679 },	-- An Arcane Requiem
							provider = { "n", 199184 },	-- Lanigosa
							coord = { 91.3, 57.2, CRYSTALSONG_FOREST },
						}),
					}),
					header(HEADERS.Quest, 73227, {	-- Jade Forest
						q(73227, {	-- Jade Forest
							sourceQuests = {
								72940,	-- Where in the World is a Lost Blue Dragon?
								73399,	-- The Search for Blue Dragons
								73404,	-- Lost Blue Dragons
								73405,	-- A Pair of Blue Dragons
								73406,	-- The Last Missing Blue Dragon
							},
							sourceQuestNumRequired = 0,	-- Source quest is never completed due to Blizzard design
							provider = { "n", 199991 },	-- Dragon Locator
							coord = { 39.5, 63.0, THE_AZURE_SPAN },
						}),
						q(72650, {	-- Warm Winds and Water
							sourceQuests = { 73227 },	-- Jade Forest
							provider = { "n", 190000 },	-- Kalecgos
							coord = { 39.5, 63.1, THE_AZURE_SPAN },
						}),
						q(72651, {	-- Carp Care
							sourceQuests = { 72650 },	-- Warm Winds and Water
							provider = { "n", 199361 },	-- Kirygosa
							coord = { 46.5, 44.5, THE_JADE_FOREST },
							qi = 203182,	-- Fish Food (PQI!)
							groups = {
								objective(1, {	-- 0/100% Carps fed and ponds cleaned
									providers = {
										{ "o", 386094 },	-- Pond Scum
										{ "o", 386118 },	-- Pond Scum
									},
								}),
								--
								i(258992, {	-- Azure Guardian's Gauntlets
									timeline = { ADDED_11_2_7 },
								}),
								i(258993, {	-- Azure Guardian's Gloves
									timeline = { ADDED_11_2_7 },
								}),
								i(258991, {	-- Azure Guardian's Grips
									timeline = { ADDED_11_2_7 },
								}),
								i(258994, {	-- Azure Guardian's Handguards
									timeline = { ADDED_11_2_7 },
								}),
							},
						}),
						q(72653, {	-- Local Deliveries
							sourceQuests = { 72650 },	-- Warm Winds and Water
							provider = { "n", 199361 },	-- Kirygosa
							coord = { 46.5, 44.5, THE_JADE_FOREST },
							groups = {
								i(203228),	-- Wild Blue Yonders (QI!)
							},
						}),
						q(72654, {	-- Up, Up, and Home
							sourceQuests = {
								72651,	-- Carp Care
								72653,	-- Local Deliveries
							},
							provider = { "n", 199361 },	-- Kirygosa
							coord = { 46.5, 44.5, THE_JADE_FOREST },
						}),
						q(72652, {	-- Self Care
							sourceQuests = { 72654 },	-- Up, Up, and Home
							provider = { "n", 201019 },	-- Kalecgos
							coord = { 49.2, 42.5, THE_JADE_FOREST },
							groups = {
								i(258988, {	-- Azure Guardian's Choker
									timeline = { ADDED_11_2_7 },
								}),
							},
						}),
						q(72655, {	-- A Drink With Kalecgos
							sourceQuests = { 72652 },	-- Self Care
							provider = { "n", 201019 },	-- Kalecgos
							coord = { 49.2, 42.5, THE_JADE_FOREST },
						}),
						q(74291, {	-- Blue is My Favorite Color
							sourceQuests = { 72655 },	-- A Drink With Kalecgos
							provider = { "n", 201019 },	-- Kalecgos
							coord = { 45.9, 43.6, THE_JADE_FOREST },
							groups = {
								i(258986, {	-- Azure Guardian's Cap
									timeline = { ADDED_11_2_7 },
								}),
								i(258987, {	-- Azure Guardian's Greathelm
									timeline = { ADDED_11_2_7 },
								}),
								i(258985, {	-- Azure Guardian's Helm
									timeline = { ADDED_11_2_7 },
								}),
								i(258984, {	-- Azure Guardian's Hood
									timeline = { ADDED_11_2_7 },
								}),
							},
						}),
					}),
					header(HEADERS.Quest, 72939, {	-- Theramore
						q(72939, {	-- Theramore
							sourceQuests = {
								72940,	-- Where in the World is a Lost Blue Dragon?
								73399,	-- The Search for Blue Dragons
								73404,	-- Lost Blue Dragons
								73405,	-- A Pair of Blue Dragons
								73406,	-- The Last Missing Blue Dragon
							},
							sourceQuestNumRequired = 0,	-- Source quest is never completed due to Blizzard design
							provider = { "n", 199991 },	-- Dragon Locator
							coord = { 39.5, 63.0, THE_AZURE_SPAN },
						}),
						q(73188, {	-- The Sullied Banner
							sourceQuests = { 72939 },	-- Theramore
							provider = { "n", 190000 },	-- Kalecgos
							coord = { 39.5, 63.1, THE_AZURE_SPAN },
						}),
						q(72832, {	-- Aftershocks
							sourceQuests = { 73188 },	-- The Sullied Banner
							provider = { "n", 199736 },	-- Surigosa
							coord = { 62.9, 49.7, DUSTWALLOW_MARSH },
							groups = {
								objective(1, {	-- 0/5 Prototype Mana Bombs Teleported
									provider = { "o", 385359 },	-- Prototype Mana Bomb
								}),
								i(259004, {	-- Azure Guardian's Bindings
									timeline = { ADDED_11_2_7 },
								}),
								i(259003, {	-- Azure Guardian's Bracers
									timeline = { ADDED_11_2_7 },
								}),
								i(259002, {	-- Azure Guardian's Vambraces
									timeline = { ADDED_11_2_7 },
								}),
								i(259001, {	-- Azure Guardian's Wraps
									timeline = { ADDED_11_2_7 },
								}),
							},
						}),
						q(72831, {	-- Creative Solutions
							sourceQuests = { 73188 },	-- The Sullied Banner
							provider = { "n", 199737 },	-- Kalecgos
							coord = { 62.8, 49.7, DUSTWALLOW_MARSH },
						}),
						q(72833, {	-- Breaking the Cycle
							sourceQuests = {
								72832,	-- Aftershocks
								72831,	-- Creative Solutions
							},
							provider = { "n", 199736 },	-- Surigosa
							coord = { 67.0, 54.6, DUSTWALLOW_MARSH },
						}),
						q(74335, {	-- A Moment of Reflection
							sourceQuests = { 72833 },	-- Breaking the Cycle
							provider = { "n", 199736 },	-- Surigosa
							coord = { 67.0, 54.6, DUSTWALLOW_MARSH },
							groups = {
								i(259007, {	-- Azure Guardian's Mantle
									timeline = { ADDED_11_2_7 },
								}),
								i(259008, {	-- Azure Guardian's Monnion
									timeline = { ADDED_11_2_7 },
								}),
								i(259006, {	-- Azure Guardian's Pauldrons
									timeline = { ADDED_11_2_7 },
								}),
								i(259005, {	-- Azure Guardian's Spaulders
									timeline = { ADDED_11_2_7 },
								}),
							},
						}),
					}),
					header(HEADERS.Quest, 72656, {	-- Winterspring
						q(72656, {	-- Winterspring
							sourceQuests = {
								72940,	-- Where in the World is a Lost Blue Dragon?
								73399,	-- The Search for Blue Dragons
								73404,	-- Lost Blue Dragons
								73405,	-- A Pair of Blue Dragons
								73406,	-- The Last Missing Blue Dragon
							},
							sourceQuestNumRequired = 0,	-- Source quest is never completed due to Blizzard design
							provider = { "n", 199991 },	-- Dragon Locator
							coord = { 39.5, 63.0, THE_AZURE_SPAN },
						}),
						q(72657, {	-- A Protector of Magic
							sourceQuests = { 72656 },	-- Winterspring
							provider = { "n", 186188 },	-- Sindragosa
							coord = { 39.5, 63.1, THE_AZURE_SPAN },
						}),
						q(74354, {	-- Artifacts Abound
							sourceQuests = { 72657 },	-- A Protector of Magic
							provider = { "n", 199370 },	-- Haleh
							coord = { 48.1, 59.1, WINTERSPRING },
							groups = {
								objective(1, {	-- 0/5 Totemic Ruins
									providers = {
										{ "i", 203459 },	-- Totemic Ruins
										{ "o", 387747 },	-- Owlkin Totem
									},
									coords = {
										{ 61.6, 26.4, WINTERSPRING },
										{ 61.8, 25.2, WINTERSPRING },
									},
								}),
							},
						}),
						q(72659, {	-- Test Subject
							sourceQuests = { 74354 },	-- Artifacts Abound
							provider = { "n", 199370 },	-- Haleh
							coord = { 48.1, 59.1, WINTERSPRING },
							groups = {
								i(259012, {	-- Azure Guardian's Boots
									timeline = { ADDED_11_2_7 },
								}),
								i(259011, {	-- Azure Guardian's Cover
									timeline = { ADDED_11_2_7 },
								}),
								i(259009, {	-- Azure Guardian's Sabatons
									timeline = { ADDED_11_2_7 },
								}),
								i(259010, {	-- Azure Guardian's Slippers
									timeline = { ADDED_11_2_7 },
								}),
							},
						}),
						q(72660, {	-- Owl of a Sudden
							sourceQuests = { 72659 },	-- Test Subject
							provider = { "n", 199370 },	-- Haleh
							coord = { 48.1, 59.1, WINTERSPRING },
						}),
						q(72661, {	-- A Wyrm Rest
							sourceQuests = { 72660 },	-- Owl of a Sudden
							provider = { "n", 199404 },	-- Sindragosa
							coord = { 47.5, 60.2, WINTERSPRING },
						}),
						q(74356, {	-- Back with the Blues
							sourceQuests = { 72661 },	-- A Wyrm Rest
							provider = { "n", 199404 },	-- Sindragosa
							coord = { 32.3, 49.1, WINTERSPRING },
							groups = {
								i(258979, {	-- Azure Guardian's Cloak
									timeline = { ADDED_11_2_7 },
								}),
							},
						}),
					}),
					header(HEADERS.Quest, 75244, {	-- Reunited Again
						q(75244, {	-- Reunited Again
							sourceQuests = {
								74335,	-- A Moment of Reflection [Theramore]
								74356,	-- Back with the Blues [Winterspring]
								74291,	-- Blue is My Favorite Color [The Jade Forest]
								74783,	-- The Sound of Silence [Crystalsong Forest]
								73181,	-- Zeroing Debt [Booty Bay]
							},
							provider = { "n", 190000 },	-- Kalecgos
							coord = { 39.5, 63.1, THE_AZURE_SPAN },
						}),
						q(72942, {	-- Veiled Trouble
							sourceQuests = { 75244 },	-- Reunited Again
							provider = { "n", 190000 },	-- Kalecgos
							coord = { 39.5, 63.1, THE_AZURE_SPAN },
						}),
						q(72946, {	-- Veiled Ossuary Chaos
							sourceQuests = { 72942 },	-- Veiled Trouble
							provider = { "n", 200019 },	-- Azuregos
							coord = { 66.2, 12.3, THALDRASZUS },
							groups = {
								objective(1, {	-- 0/100% Arcane invaders weakened
									providers = {
										{ "n", 200823 },	-- Memory of a Torturer
										{ "n", 200030 },	-- Memory of a Fiend
										{ "n", 200866 },	-- Bound Spirit
										{ "n", 200824 },	-- Memory of a Caster
										{ "n", 200825 },	-- Memory of an Attacker
										{ "n", 200816 },	-- Memory of a Defender
										{ "n", 200869 },	-- Memory of a Loyalist
									},
								}),
							},
						}),
						q(72947, {	-- Memories of Old
							sourceQuests = { 72942 },	-- Veiled Trouble
							provider = { "n", 200019 },	-- Azuregos
							coord = { 66.2, 12.3, THALDRASZUS },
							groups = {
								objective(1, {	-- 0/1 Memory of a Traitorous Sister slain
									provider = { "n", 200826 },	-- Memory of a Traitorous Sister
									coord = { 64.0, 16.2, THALDRASZUS },
								}),
								objective(2, {	-- 0/1 Memory of a Master slain
									provider = { "n", 200827 },	-- Memory of a Master
									coord = { 60.0, 15.0, THALDRASZUS },
								}),
								objective(3, {	-- 0/1 Memory of a Betrayer slain
									provider = { "n", 200828 },	-- Memory of a Betrayer
									coord = { 61.6, 12.8, THALDRASZUS },
								}),
							},
						}),
						q(72948, {	-- What Still Remains
							sourceQuests = {
								72947,	-- Memories of Old
								72946,	-- Veiled Ossuary Chaos
							},
							provider = { "n", 200019 },	-- Azuregos
							coord = { 66.2, 12.3, THALDRASZUS },
							groups = {
								objective(1, {	-- 0/1 Speak with Azuregos
									provider = { "n", 200019 },	-- Azuregos
									coord = { 66.2, 12.2, THALDRASZUS },
								}),
								objective(2, {	-- 0/1 Malygos's Lingering Essence
									providers = {
										{ "i", 203184 },	-- Malygos's Lingering Essence
										{ "o", 386117 },	-- Malygos's Lingering Essence
									},
									coord = { 67.1, 11.8, THALDRASZUS },
								}),
								objective(3, {	-- 0/1 Sindragosa's Lingering Essence
									providers = {
										{ "i", 203183 },	-- Sindragosa's Lingering Essence
										{ "o", 386116 },	-- Sindragosa's Lingering Essence
									},
									coord = { 67.1, 11.8, THALDRASZUS },
								}),
							},
						}),
						q(72949, {	-- Swiftly to the Archives
							sourceQuests = { 72948 },	-- What Still Remains
							provider = { "n", 201061 },	-- Azuregos
							coord = { 67.1, 11.8, THALDRASZUS },
						}),
						q(72950, {	-- The Last Conflict
							sourceQuests = { 72949 },	-- Swiftly to the Archives
							provider = { "n", 186188 },	-- Sindragosa
							coord = { 39.5, 63.1, THE_AZURE_SPAN },
							maps = { 2183 },	-- The Azure Vault
							groups = {
								i(197134),	-- Highland Drake: Spiked Legs (MM!)
								i(259000, {	-- Azure Runes
									timeline = { ADDED_11_2_7 },
								}),
							},
						}),
						q(72951, {	-- A Peaceful Farewell
							sourceQuests = { 72950 },	-- The Last Conflict
							provider = { "n", 201125 },	-- Senegos
							coord = { 39.3, 63.6, THE_AZURE_SPAN },
							groups = {
								objective(1, {	-- 0/1 Speak with Senegos one last time
									provider = { "n", 201125 },	-- Senegos
									coord = { 39.2, 63.6, THE_AZURE_SPAN },
								}),
								ach(17773, {	-- A Blue Dawn
									timeline = { ADDED_10_1_7 },
									groups = {
										i(248104, {	-- Pentagonal Stone Table (DECOR!)
											timeline = { ADDED_11_2_7 },
										}),
									},
								}),
								i(259019, {	-- Azure Guardian's Blade
									timeline = { ADDED_11_2_7 },
								}),
								i(259022, {	-- Azure Guardian's Bolter
									timeline = { ADDED_11_2_7 },
								}),
								i(259023, {	-- Azure Guardian's Chopper
									timeline = { ADDED_11_2_7 },
								}),
								i(259025, {	-- Azure Guardian's Claymore
									timeline = { ADDED_11_2_7 },
								}),
								i(259017, {	-- Azure Guardian's Defender
									timeline = { ADDED_11_2_7 },
								}),
								i(259024, {	-- Azure Guardian's Mace
									timeline = { ADDED_11_2_7 },
								}),
								i(259026, {	-- Azure Guardian's Polearm
									timeline = { ADDED_11_2_7 },
								}),
								i(259020, {	-- Azure Guardian's Stabber
									timeline = { ADDED_11_2_7 },
								}),
								i(259021, {	-- Azure Guardian's Staff
									timeline = { ADDED_11_2_7 },
								}),
								i(269985, {	-- Azure Guardian's Sword
									timeline = { ADDED_12_0_1 },
								}),
								i(259018, {	-- Azure Guardian's Treatise
									timeline = { ADDED_11_2_7 },
								}),
								iensemble(205958),	-- Ensemble: Azure Renewal Finery
								i(205908, {	-- Inherited Wisdom of Senegos (TOY!)
									description = YOU_WILL_FIND_THIS_IN_YOUR_MAILBOX_UPON_DESCRIPTION,
								}),
								i(205959),	-- Letter from Kirygosa
								i(205970),	-- Azure Flightstone
							},
						}),
						q(91467, {	-- Incarnates on the Move
							description = THIS_CAN_BE_COMPLETED_IN_PARTY_SYNC_WITH_DESCRIPTION,
							sourceQuests = { 72951 },	-- A Peaceful Farewell
							provider = { "n", 247407 },	-- Scalecommander Emberthal
							coord = { 39.4, 63.0, THE_AZURE_SPAN },
							timeline = { ADDED_11_2_7 },
							groups = {
								objective(1, {	-- 0/1 Speak with Emberthal to find out about the incarnates
									provider = { "n", 247407 },	-- Scalecommander Emberthal <The Ebon Scales>
									coord = { 39.4, 63.0, THE_AZURE_SPAN },
								}),
							},
						}),
						q(91466, {	-- Aiding the Green Dragons
							description = THIS_CAN_BE_COMPLETED_IN_PARTY_SYNC_WITH_DESCRIPTION,
							sourceQuests = { 91467 },	-- Incarnates on the Move
							provider = { "n", 247407 },	-- Scalecommander Emberthal
							coord = { 39.4, 63.0, THE_AZURE_SPAN },
							timeline = { ADDED_11_2_7 },
						}),
					}),
					header(HEADERS.Quest, 73196, sharedData({ classes = { DRUID, EVOKER, MAGE, PRIEST, SHAMAN, WARLOCK }, }, {	-- Tarecgosa's Rest
						q(73196, {	-- Tarecgosa's Rest
							sourceQuests = {
								72951,	-- A Peaceful Farewell
								29309,	-- The Stuff of Legends [H]
								29312,	-- The Stuff of Legends [A]
							},
							provider = { "n", 190000 },	-- Kalecgos
							coord = { 39.5, 63.1, THE_AZURE_SPAN },
						}),
						q(73197, {	-- Love Unending
							sourceQuests = { 73196 },	-- Tarecgosa's Rest
							provider = { "n", 190000 },	-- Kalecgos
							coord = { 39.5, 63.1, THE_AZURE_SPAN },
							groups = {
								objective(1, {	-- 0/20 Ephemeral Sand
									provider = { "i", 202703 },	-- Ephemeral Sand
								}),
							},
						}),
						q(73198, {	-- Forget Her Not
							sourceQuests = { 73196 },	-- Tarecgosa's Rest
							provider = { "n", 190000 },	-- Kalecgos
							coord = { 39.5, 63.1, THE_AZURE_SPAN },
							maps = { OHNAHRAN_PLAINS },
							groups = {
								objective(1, {	-- 0/1 Fragile Manaheart
									providers = {
										{ "i", 203855 },	-- Fragile Manaheart
										{ "o", 386046 },	-- Manaheart Bloom
									},
									coord = { 79.3, 38.0, THE_AZURE_SPAN },
								}),
								objective(2, {	-- 0/1 Plant the Fragile Manaheart
									provider = { "o", 387427 },	-- Manaheart Bloom
									coord = { 19.8, 47.9, OHNAHRAN_PLAINS },
								}),
								objective(3, {	-- 0/1 Blossoming Manaheart
									providers = {
										{ "i", 203913 },	-- Blossoming Manaheart
										{ "o", 387431 },	-- Verdant Manaheart
									},
									coord = { 19.8, 47.9, OHNAHRAN_PLAINS },
								}),
							},
						}),
						q(73199, {	-- Rhapsody in Blue
							sourceQuests = {
								73198,	-- Forget Her Not
								73197,	-- Love Unending
							},
							provider = { "n", 200979 },	-- Kalecgos
							coord = { 65.7, 12.6, THALDRASZUS },
							groups = {
								objective(1, {	-- 0/1 Prepare Tarecgosa's Grave
									provider = { "o", 388492 },	-- Manaheart Bloom
									coord = { 65.6, 12.6, THALDRASZUS },
								}),
								i(206162),	-- Tarecgosa's Visage (MOUNT!)
							},
						}),
					})),
				},
			}),
			header(HEADERS.Quest, 76592, {	-- A Single Wing
				icon = 4616673,
				timeline = { ADDED_10_1_7 },
				groups = {
					q(76592, {	-- A Single Wing
						provider = { "n", 207790 },	-- Scalecommander Emberthal
						coord = { 23.0, 37.2, VALDRAKKEN },
					}),
					q(77098, {	-- Getting to Ground
						sourceQuests = { 76592 },	-- A Single Wing
						provider = { "n", 208236 },	-- Amythora
						coord = { 74.0, 54.8, THE_AZURE_SPAN },
					}),
					q(76594, {	-- Dracthyr Down
						sourceQuests = { 77098 },	-- Getting to Ground
						provider = { "n", 207819 },	-- Amythora
						coord = { 74.8, 55.1, THE_AZURE_SPAN },
						groups = {
							objective(1, {	-- 0/6 Wingfoil
								provider = { "i", 208004 },	-- Wingfoil
							}),
							objective(2, {	-- 0/1 Heal Marithos
								provider = { "n", 207817 },	-- Marithos
								coord = { 74.8, 55.0, THE_AZURE_SPAN },
							}),
						},
					}),
					q(77163, {	-- Seeing Reason
						sourceQuests = { 77098 },	-- Getting to Ground
						provider = { "n", 207820 },	-- Scalecommander Emberthal
						coord = { 74.8, 55.0, THE_AZURE_SPAN },
						groups = {
							objective(1, {	-- 0/1 Quartermaster Doros Confronted
								provider = { "n", 207888 },	-- Quartermaster Doros <Sundered Flame Loyalist>
								coord = { 73.4, 53.6, THE_AZURE_SPAN },
							}),
						},
					}),
					q(76593, {	-- The Best Intentions
						sourceQuests = { 77098 },	-- Getting to Ground
						provider = { "n", 207819 },	-- Amythora
						coord = { 74.8, 55.1, THE_AZURE_SPAN },
						groups = {
							objective(1, {	-- 0/1 Sundered Shackles Key
								providers = {
									{ "i", 208014 },	-- Sundered Shackles Key
									{ "o", 405435 },	-- Sundered Shackles Key
								},
								coord = { 72.8, 54.1, THE_AZURE_SPAN },
								cr = 207857,	-- Sundered Survivalist <Sundered Flame Loyalist>
							}),
						},
					}),
					q(76595, {	-- Urgent Exfiltration
						sourceQuests = {
							76594,	-- Dracthyr Down
							77163,	-- Seeing Reason
							76593,	-- The Best Intentions
						},
						provider = { "n", 207820 },	-- Scalecommander Emberthal
						coord = { 74.8, 55.0, THE_AZURE_SPAN },
					}),
					q(76597, {	-- On New Wings
						sourceQuests = { 76595 },	-- Urgent Exfiltration
						provider = { "n", 207820 },	-- Scalecommander Emberthal
						coord = { 74.8, 55.0, THE_AZURE_SPAN },
					}),
				},
			}),
			header(HEADERS.Item, 198474, {	-- Artist's Easel
				q(70166, {	-- The Joy of Painting
					sourceQuests = { 66026 },	-- Urgent Action Required
					provider = { "n", 194415 },	-- Rauvros
					coord = { 22.1, 36.8, THE_AZURE_SPAN },
					isBreadcrumb = true,	-- Probably?
					groups = {
						i(198476),	-- Painting of Introduction
					},
				}),
				q(70168, {	-- Sad Little Accidents
					sourceQuests = { 70166 },	-- The Joy of Painting
					provider = { "n", 194425 },	-- Ranpiata
					coord = { 7.9, 53.5, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 The Resplendent Pools
							provider = { "i", 198480 },	-- The Resplendent Pools
							crs = {
								190484,	-- Kyrakka
								199790,	-- Kyrakka
							},
						}),
						objective(2, {	-- 0/1 The Spiral of the Kurgans
							provider = { "i", 198482 },	-- The Spiral of the Kurgans
							cr = 186151,	-- Balakar Khan
						}),
						objective(3, {	-- 0/1 Brackenhide's Decay
							providers = {
								{ "i", 198484 },	-- Brackenhide's Decay
								{ "o", 380834 },	-- Decay Tainted Chest
							},
							cr = 186121,	-- Decatriarch Wratheye
						}),
					},
				}),
				q(70169, {	-- Even Trees Need Friends
					sourceQuests = { 70168 },	-- Sad Little Accidents
					provider = { "n", 194323 },	-- Hudson
					coord = { 7.8, 53.4, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Speak to Rauvros
							provider = { "n", 194415 },	-- Rauvros
							coord = { 22.0, 36.8, THE_AZURE_SPAN },
						}),
					},
				}),
				q(70170, {	-- Beat the Demons Out of It
					sourceQuests = { 70169 },	-- Even Trees Need Friends
					provider = { "n", 194425 },	-- Ranpiata
					coord = { 7.8, 53.4, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 The Great Halls
							provider = { "i", 198512 },	-- The Great Halls
							cr = 189729,	-- Primal Tsunami
						}),
						objective(2, {	-- 0/1 The Academy
							provider = { "i", 198513 },	-- The Academy
							crs = {
								189670,	-- Headmaster
								190609,	-- Echo of Doragosa
							},
						}),
						objective(3, {	-- 0/1 The Sealed Vault
							provider = { "i", 198514 },	-- The Sealed Vault
							cr = 186738,	-- Umbrelskul
						}),
						objective(4, {	-- 0/1 The Fire Labs
							provider = { "i", 198515 },	-- The Fire Labs
							cr = 189901,	-- Warlord Sargha
						}),
					},
				}),
				q(70171, {	-- Happy Little Accidents
					sourceQuests = { 70170 },	-- Beat the Demons Out of It
					provider = { "n", 194425 },	-- Ranpiata
					coord = { 7.9, 53.3, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Hudson's Final Drawing
							providers = {
								{ "i", 198516 },	-- Hudson's Final Drawing
								{ "o", 379318 },	-- Ranpiata's Satchel
							},
							coord = { 7.7, 53.0, THE_AZURE_SPAN },
						}),
						objective(2, {	-- 0/1 Drawing shown to Hudson
							provider = { "n", 194323 },	-- Hudson
							coord = { 7.8, 53.4, THE_AZURE_SPAN },
						}),
						i(198474),	-- Artist's Easel (TOY!)
					},
				}),
			}),
			header(HEADERS.Achievement, 16323, {	-- Fragments of History
				q(70806, {	-- Chunk of Sculpture
					sourceQuests = { 70231 },	-- Dialogue with Emilia Bellocq
					qs = 199895,	-- Chunk of Sculpture (QS!)
					coord = { 66.1, 60.1, THE_AZURE_SPAN },
				}),
				q(70791, {	-- Coldwashed Dragonclaw
					sourceQuests = { 70231 },	-- Dialogue with Emilia Bellocq
					qs = 199843,	-- Coldwashed Dragonclaw (QS!)
					coord = { 47.8, 38.9, THE_AZURE_SPAN },
				}),
				q(70790, {	-- Stone Dragontooth
					sourceQuests = { 70231 },	-- Dialogue with Emilia Bellocq
					qs = 199842,	-- Stone Dragontooth (QS!)
					coord = { 69.2, 47.6, THE_AZURE_SPAN },
				}),
				q(70788, {	-- Wrapped Gold Band
					sourceQuests = { 70231 },	-- Dialogue with Emilia Bellocq
					qs = 199840,	-- Wrapped Gold Band (QS!)
					coord = { 47.3, 24.6, THE_AZURE_SPAN },
				}),
			}),
			header(HEADERS.Item, 200205, {	-- Tome of Polymorph: Duck
				q(71002, {	-- Best Spell Ever
					description = USE_BLINK_ABILITY_TO_ENTER_THE_CAVE_DESCRIPTION,
					provider = { "o", 381663 },	-- Manastorming For Beginners
					coord = { 66.4, 33.3, THE_AZURE_SPAN },
					classes = { MAGE },
					groups = {
						i(200205),	-- Tome of Polymorph: Duck (CI!)
					},
				}),
			}),
			cl(EVOKER, {
				q(70748, {	-- For Blue Eyes Only
					sourceQuests = { 71182 },	-- Wayward Archivists
					provider = { "n", 197378 },	-- Sindragosa
					coord = { 42.4, 63.8, THE_AZURE_SPAN },
					classes = { EVOKER },
					races = { DRACTHYR_ALLIANCE, DRACTHYR_HORDE },
					groups = {
						objective(1, {	-- 0/1 First journal read
							provider = { "o", 382055 },	-- Ancient Book
							coord = { 42.7, 64.1, THE_AZURE_SPAN },
						}),
						objective(2, {	-- 0/1 Second journal read
							provider = { "o", 382056 },	-- Ancient Book
							coord = { 42.8, 64.0, THE_AZURE_SPAN },
						}),
						objective(3, {	-- 0/1 Third journal read
							provider = { "o", 382057 },	-- Ancient Book
							coord = { 42.6, 64.3, THE_AZURE_SPAN },
						}),
						objective(4, {	-- 0/1 Fourth journal read
							provider = { "o", 382058 },	-- Ancient Book
							coord = { 42.5, 63.7, THE_AZURE_SPAN },
						}),
					},
				}),
				q(71182, {	-- Wayward Archivists
					sourceQuests = { 65854 },	-- Reclaiming the Oathstone
					provider = { "n", 186188 },	-- Sindragosa
					coord = { 39.5, 63.1, THE_AZURE_SPAN },
					classes = { EVOKER },
					races = { DRACTHYR_ALLIANCE, DRACTHYR_HORDE },
				}),
			}),
			------ Hemet Nesingwary ------
			-- TODO: perhaps verify these further...? either has no quest pre-req, or requires DF_ACCOUNT_CAMPAIGN_QUEST | 65686
			q(66972, {	-- Old Stonetusk
				description = HEMET_NESINGWARY_DOES_A_CIRCLE_AROUND_THE_WHOLE_DESCRIPTION,
				-- sourceQuests = { 65686 },	-- To the Azure Span
				provider = { "n", 191205 },	-- Hemet Nesingwary
				coord = { 45.0, 40.1, THE_AZURE_SPAN },
				groups = {
					objective(1, {	-- 0/1 Old Stonetusk's Tusk
						provider = { "i", 194432 },	-- Old Stonetusk's Tusk
						coord = { 47.4, 43.2, THE_AZURE_SPAN },
						cr = 191995,	-- Old Stonetusk
					}),
				},
			}),
			q(66958, {	-- Protect And Herd
				description = HEMET_NESINGWARY_DOES_A_CIRCLE_AROUND_THE_WHOLE_DESCRIPTION,
				-- sourceQuests = { 65686 },	-- To the Azure Span
				provider = { "n", 191205 },	-- Hemet Nesingwary
				coord = { 18.8, 49.2, THE_AZURE_SPAN },
				groups = {
					objective(1, {	-- 0/1 Bloodhorn's Horn
						provider = { "i", 194433 },	-- Bloodhorn's Horn
						coord = { 18.8, 49.2, THE_AZURE_SPAN },
						cr = 192003,	-- Bloodhorn
					}),
				},
			}),
			q(66968, {	-- Pruning The Pack
				description = HEMET_NESINGWARY_DOES_A_CIRCLE_AROUND_THE_WHOLE_DESCRIPTION,
				-- sourceQuests = { 65686 },	-- To the Azure Span
				provider = { "n", 191205 },	-- Hemet Nesingwary
				coord = { 65.5, 25.9, THE_AZURE_SPAN },
				groups = {
					objective(1, {	-- 0/1 Yetor's Head
						provider = { "i", 194440 },	-- Yetor's Head
						coord = { 70.6, 26.2, THE_AZURE_SPAN },
						cr = 192038,	-- Yetor
					}),
				},
			}),
			q(66957, {	-- A Shadow In The Ice
				description = HEMET_NESINGWARY_DOES_A_CIRCLE_AROUND_THE_WHOLE_DESCRIPTION,
				-- sourceQuests = { 65686 },	-- To the Azure Span
				provider = { "n", 191205 },	-- Hemet Nesingwary
				coord = { 46.7, 38.7, THE_AZURE_SPAN },
				groups = {
					objective(1, {	-- 0/1 Frostfist's Eye
						provider = { "i", 194439 },	-- Frostfist's Eye
						coord = { 49.0, 36.4, THE_AZURE_SPAN },
						cr = 192030,	-- Frostfist
					}),
				},
			}),
			q(66939, {	-- Hunting the Huntmaster
				description = HEMET_NESINGWARY_DOES_A_CIRCLE_AROUND_THE_WHOLE_DESCRIPTION,
				-- sourceQuests = { 65686 },	-- To the Azure Span
				provider = { "n", 191205 },	-- Hemet Nesingwary
				coord = { 62.7, 60.1, THE_AZURE_SPAN },
				groups = {
					objective(1, {	-- 0/1 Krakle's Trigger Paw
						provider = { "i", 194430 },	-- Krakle's Trigger Paw
						coord = { 57.0, 52.4, THE_AZURE_SPAN },
						cr = 191972,	-- Huntmaster Krakle
					}),
				},
			}),
			q(66971, {	-- The Face of Death
				description = HEMET_NESINGWARY_DOES_A_CIRCLE_AROUND_THE_WHOLE_DESCRIPTION,
				-- sourceQuests = { 65686 },	-- To the Azure Span
				provider = { "n", 191205 },	-- Hemet Nesingwary
				coord = { 63.5, 15.6, THE_AZURE_SPAN },
				groups = {
					objective(1, {	-- 0/1 Frostjaw's Jaw
						provider = { "i", 194444 },	-- Frostjaw's Jaw
						coord = { 70.0, 17.4, THE_AZURE_SPAN },
						cr = 192043,	-- Frostjaw
					}),
				},
			}),
			------ Captain Haab ------
			q(72083, {	-- Me Lucky Lure
				provider = { "n", 197979 },	-- Captain Haab
				coord = { 81.1, 57.3, THE_AZURE_SPAN },
				groups = {
					objective(1, {	-- 0/1 Captain Haab's Lucky Lure
						provider = { "i", 200908 },	-- Captain Haab's Lucky Lure
						crs = {
							197944,	-- Crusty Seawing
							197954,	-- Scavenging Snipshell
						},
					}),
				},
			}),
			q(72071, {	-- Round Two, Fish!
				sourceQuests = { 72083 },	-- Me Lucky Lure
				provider = { "n", 197979 },	-- Captain Haab
				coord = { 81.1, 57.3, THE_AZURE_SPAN },
				groups = {
					objective(2, {	-- 0/1 Mochoby slain
						provider = { "n", 198023 },	-- Mochoby
						coord = { 80.4, 57.6, THE_AZURE_SPAN },
					}),
					i(202200),	-- Solemn Seashell String
				},
			}),
			------ Miscellaneous ------
			q(67174, {	-- Arcane Detection
				sourceQuests = { 65686 },	-- To the Azure Span
				provider = { "n", 192750 },	-- Miva Star-Eye
				coord = { 41.2, 35.9, THE_AZURE_SPAN },
				groups = {
					objective(1, {	-- 0/1 Unassuming flask examined
						provider = { "o", 377970 },	-- Unassuming Flask
						coord = { 41.4, 35.8, THE_AZURE_SPAN },
					}),
					objective(2, {	-- 0/1 Dusty teapot examined
						provider = { "o", 377971 },	-- Dusty Teapot
						coord = { 41.4, 35.8, THE_AZURE_SPAN },
					}),
					objective(3, {	-- 0/1 Dispelling Wand
						provider = { "i", 194899 },	-- Dispelling Wand
					}),
				},
			}),
			q(71139, {	-- Glowing Arcane Jewel
				description = REQUIRES_PLAYERS_OR_SOLO_IF_YOU_TIME_IT_DESCRIPTION,
				qs = 200528,	-- Glowing Arcane Jewel (QS!)
				coord = { 75.8, 24.2, THE_AZURE_SPAN },
				groups = {
					i(197141),	-- Highland Drake: Scaled Pattern (MM!)
					i(197137),	-- Highland Drake: Spined Nose (MM!)
				},
			}),
			q(67175, {	-- How To Stop An Exploding Toy Boat
				sourceQuests = { 67174 },	-- Arcane Detection
				provider = { "n", 192750 },	-- Miva Star-Eye
				coord = { 41.2, 35.9, THE_AZURE_SPAN },
				groups = {
					objective(1, {	-- 0/1 Speak to Julk
						provider = { "n", 192751 },	-- Julk
						coord = { 41.2, 35.8, THE_AZURE_SPAN },
					}),
					objective(2, {	-- 0/1 Miva's Dispelling Wand
						providers = {
							{ "i", 194900 },	-- Miva's Dispelling Wand
							{ "o", 377973 },	-- Wand of Dispelling
						},
						coord = { 41.2, 35.9, THE_AZURE_SPAN },
					}),
					objective(3, {	-- 0/1 Arcane magic dispelled from toy boat
						provider = { "o", 377974 },	-- Unstable Toy Boat
						coord = { 40.6, 36.5, THE_AZURE_SPAN },
					}),
				},
			}),
			q(66227, {	-- Some Good Fishing
				sourceQuests = { 65686 },	-- To the Azure Span
				provider = { "n", 185608 },	-- Khuri
				coord = { 41.5, 35.6, THE_AZURE_SPAN },
				-- requireSkill = FISHING,	-- TODO: It doesn't require to pickup this quest but you cannot finish it without it
				groups = {
					objective(3, {	-- 0/3 Blue-Tailed Minnow
						provider = { "i", 191646 },	-- Blue-Tailed Minnow
					}),
				},
			}),
			q(67177, {	-- WANTED: Gorger
				sourceQuests = { 65686 },	-- To the Azure Span
				provider = { "n", 192760 },	-- Shala
				coord = { 41.4, 36.4, THE_AZURE_SPAN },
				groups = {
					objective(1, {	-- 0/1 Curved Horns
						provider = { "i", 194901 },	-- Curved Horns
						coord = { 39.8, 37.2, THE_AZURE_SPAN },
						cr = 192759,	-- Gorger
					}),
				},
			}),
			q(66622, {	-- Wayward Tools
				sourceQuests = { 70627 },	-- What of the Winterpelt Clan?
				provider = { "n", 186755 },	-- Tyrnokos Sunstrike
				coord = { 65.6, 16.2, THE_AZURE_SPAN },
				groups = {
					objective(1, {	-- 0/6 Wayward Tools rescued
						provider = { "n", 189817 },	-- Wayward Tool
						coord = { 65.8, 17.2, THE_AZURE_SPAN },
					}),
				},
			}),
			n(BONUS_OBJECTIVES, {
				q(72358, {	-- Cascade
					provider = { "n", 186962 },	-- Cascade
					coord = { 23.7, 33.7, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Cascade slain
							provider = { "n", 186962 },	-- Cascade
							coord = { 23.4, 32.8, THE_AZURE_SPAN },
						}),
					},
				}),
				q(72254, {	-- Fisherman Tinnak's Ghost
					provider = { "n", 193691 },	-- Fisherman Tinnak <Angered Ghost>
					coord = { 49.5, 36.1, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Fisherman Tinnak slain
							provider = { "n", 193691 },	-- Fisherman Tinnak <Angered Ghost>
							coord = { 49.2, 38.4, THE_AZURE_SPAN },
						}),
					},
				}),
				q(69864, {	-- Forgotten Creation
					provider = { "n", 193214 },	-- Forgotten Creation
					coord = { 38.2, 59.0, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Forgotten Creation slain
							provider = { "n", 193214 },	-- Forgotten Creation
							coord = { 38.2, 59.0, THE_AZURE_SPAN },
						}),
					},
				}),
				q(66718, {	-- Gnolls Must Die
					sourceQuests = { 66709 },	-- Field Medic 101
					coord = { 58.1, 42.3, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/100% Snowhide Gnolls disrupted
							providers = {
								{ "o", 377090 },	-- Snowhide Shrine
								{ "o", 377091 },	-- Snowhide Pennant
								{ "o", 377027 },	-- Weapon Rack
								{ "n", 189654 },	-- Snowhide Shaman
								{ "n", 189653 },	-- Snowhide Brute
								{ "n", 189656 },	-- Snowhide Mongrel
								{ "n", 190428 },	-- Snowhide Yeti Hunter
							},
						}),
						objective(2, {	-- 0/1 Snoll the Icebreaker slain
							provider = { "n", 190384 },	-- Snoll the Icebreaker
							coord = { 57.8, 44.4, THE_AZURE_SPAN },
						}),
					},
				}),
				q(65841, {	-- Stop the Spread
					sourceQuests = {
						66026,	-- Urgent Action Required
						DF_ACCOUNT_CAMPAIGN_QUEST,
					},
					sourceQuestNumRequired = 1,
					coord = { 19.1, 36.2, THE_AZURE_SPAN },
					lockCriteria = { 1, "lvl", LEVEL_DF_CURRENT_MAX },	-- not available at max DF lvl
					groups = {
						objective(1, {	-- 0/100% Brackenhide decay spread contained
							providers = {
								{ "n", 186359 },	-- Brackenhide Scrapper
								{ "n", 188689 },	-- Oozing Decay
								{ "n", 188542 },	-- Brackenhide Deadeye
								{ "n", 186362 },	-- Brackenhide Rotflinger
								{ "n", 186361 },	-- Rotting Treant
							},
						}),
					},
				}),
				q(69895, {	-- Summoned Destroyer
					provider = { "n", 193288 },	-- Summoned Destroyer
					coord = { 70.1, 33.2, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Summoned Destroyer slain
							provider = { "n", 193288 },	-- Summoned Destroyer
							coord = { 70.0, 33.2, THE_AZURE_SPAN },
						}),
					},
				}),
				q(67173, {	-- Thieving Gnolls
					qgs = {
						192747,	-- Larivi (vignette)
						192749,	-- Sharpfang
					},
					coord = { 36.8, 32.5, THE_AZURE_SPAN },
				}),
				q(69872, {	-- Vakril, the Strongest Tuskarr
					provider = { "n", 193223 },	-- Vakril
					coord = { 17.0, 41.3, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Vakril defeated
							provider = { "n", 193223 },	-- Vakril <The Strongest Tuskarr?>
							coord = { 17.0, 41.2, THE_AZURE_SPAN },
						}),
					},
				}),
			}),
		}),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.DF, {
	m(DRAGON_ISLES, {
		m(THE_AZURE_SPAN, {
			n(QUESTS, {
				q(66046),	-- Pop after killing/completing bonus objective (Cascade) ... or skinning knowledge proc possibly
				q(72779),	-- After completion of [70938]
				q(72516),	-- After completion of (72487)
				-- During The Weave of a Tale (66213)
				-- First Question
				q(66563, { name = "The Weave of a Tale: Rarest Fish",
					sourceQuest = 66213,	-- The Weave of a Tale
					altQuests = { 66562, 66561 },	-- Slaying / Handstand
				}),
				q(66562, { name = "The Weave of a Tale: Slaying",
					sourceQuest = 66213,	-- The Weave of a Tale
					altQuests = { 66563, 66561 },	-- Rarest Fish / Handstand
				}),	-- "Slaying"
				q(66561, { name = "The Weave of a Tale: Handstand",
					sourceQuest = 66213,	-- The Weave of a Tale
					altQuests = { 66563, 66562 },	-- Rarest Fish / Slaying
				}),	-- "Handstand"
				-- Second Question
				q(66566, { name = "The Weave of a Tale: Average",
					sourceQuest = 66213,	-- The Weave of a Tale
					altQuests = { 66565, 66564 },	-- Biggest / Half Squid
				}),	-- "Average"
				q(66565, { name = "The Weave of a Tale: Biggest",
					sourceQuest = 66213,	-- The Weave of a Tale
					altQuests = { 66566, 66564 },	-- Average / Half Squid
				}),	-- "Biggest"
				q(66564, { name = "The Weave of a Tale: Half Squid",
					sourceQuest = 66213,	-- The Weave of a Tale
					altQuests = { 66566, 66565 },	-- Average / Biggest
				}),	-- "Half Squid"
				-- Third Question
				q(66569, { name = "The Weave of a Tale: Slipped",
					sourceQuest = 66213,	-- The Weave of a Tale
					altQuests = { 66568, 66567 },	-- Sword / Whisper
				}),	-- "Slipped"
				q(66568, { name = "The Weave of a Tale: Sword",
					sourceQuest = 66213,	-- The Weave of a Tale
					altQuests = { 66569, 66567 },	-- Slipped / Whisper
				}),	-- "Sword"
				q(66567, { name = "The Weave of a Tale: Whisper",
					sourceQuest = 66213,	-- The Weave of a Tale
					altQuests = { 66569, 66568 },	-- Slipped / Sword
				}),	-- Whisper"
				-- Fourth Question
				q(66571, { name = "The Weave of a Tale: Ate",
					sourceQuest = 66213,	-- The Weave of a Tale
					altQuests = { 66570 },	-- Threw
				}),	-- "Ate"
				q(66570, { name = "The Weave of a Tale: Threw",
					sourceQuest = 66213,	-- The Weave of a Tale
					altQuests = { 66571 },	-- Ate
				}),	-- "Threw"
				-- During The Heart of the Deck (66846)
				-- First Question
				q(66992, { name = "The Heart of the Deck: Draconic Form",
					sourceQuest = 66846,	-- The Heart of the Deck
					altQuests = { 66993 },	-- My Form
				}),
				q(66993, { name = "The Heart of the Deck: My Form",
					sourceQuest = 66846,	-- The Heart of the Deck
					altQuests = { 66992 },	-- Draconic Form
				}),
				-- Second Question
				q(66984, { name = "The Heart of the Deck: Destroyer",
					sourceQuest = 66846,	-- The Heart of the Deck
					altQuests = { 66985, 66983 },	-- Guardian / Life-Giver
				}),
				q(66985, { name = "The Heart of the Deck: Guardian",
					sourceQuest = 66846,	-- The Heart of the Deck
					altQuests = { 66984, 66983 },	-- Destroyer / Life-Giver
				}),
				q(66983, { name = "The Heart of the Deck: Life-Giver",
					sourceQuest = 66846,	-- The Heart of the Deck
					altQuests = { 66985, 66984 },	-- Guardian / Destroyer
				}),
				-- Third Question
				q(66994, { name = "The Heart of the Deck: Motivation",
					sourceQuest = 66846,	-- The Heart of the Deck
					altQuests = { 66995, 66996 },	-- Adaptation / Reaction
				}),
				q(66995, { name = "The Heart of the Deck: Adaptation",
					sourceQuest = 66846,	-- The Heart of the Deck
					altQuests = { 66994, 66996 },	-- Motivation / Reaction
				}),
				q(66996, { name = "The Heart of the Deck: Reaction",
					sourceQuest = 66846,	-- The Heart of the Deck
					altQuests = { 66995, 66994 },	-- Adaptation / Motivation
				}),
				--
				q(73096, {timeline = {ADDED_10_1_0}}),	-- triggers when Booty Bay is chosen
				q(73097, {timeline = {ADDED_10_1_0}}),	-- triggers when Booty Bay is chosen (spell ID 398606)
				q(73098, {timeline = {ADDED_10_1_0}}),	-- triggers when Crystalsong Forest is chosen (spellID 398610)
				q(73400, {timeline = {ADDED_10_1_0}}),	-- triggers when Crystalsong Forest is chosen
				q(73228, {timeline = {ADDED_10_1_0}}),	-- triggers when The Jade Forst is chosen (spellID 399077)
				q(73401, {timeline = {ADDED_10_1_0}}),	-- triggers when The Jade Forst is chosen
				q(73402, {timeline = {ADDED_10_1_0}}),	-- triggers when Theramore is chosen
				q(74785, {timeline = {ADDED_10_1_0}}),	-- triggers when Theramore is chosen (spellID 403046)
				q(73403, {timeline = {ADDED_10_1_0}}),	-- triggers when Winterspring is chosen
				q(74353, {timeline = {ADDED_10_1_0}}),	-- triggers when Winterspring is chosen (spellID 400338)
			}),
		}),
	}),
}));
