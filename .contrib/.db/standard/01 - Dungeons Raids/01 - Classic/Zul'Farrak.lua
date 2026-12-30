-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

-- Descriptions used by this file.
local ONCE_YOU_HAVE_A_RIDING_CROP_YOU_MAY_DESCRIPTION = createLocalizationString({
	readable = "Once you have a Riding Crop, you may safely vendor this item as the two effects do not...",
	constant = "ONCE_YOU_HAVE_A_RIDING_CROP_YOU_MAY_DESCRIPTION",
	export = true,
	text = {
		en = "Once you have a Riding Crop, you may safely vendor this item as the two effects do not stack. Until then, use it to make mounted travel more efficient.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "一旦你有了马鞭，就可以放心地把此物品卖给商人，因为两种效果不会叠加。在那之前，用它来提高骑乘旅行的效率。",
		-- TODO: tw = "",
	},
});
local THIS_ITEM_IS_AVAILABLE_ONLY_IN_PERSONAL_LOOT_DESCRIPTION = createLocalizationString({
	readable = "This item is available only in personal loot, and requires a class with an Intellect-us...",
	constant = "THIS_ITEM_IS_AVAILABLE_ONLY_IN_PERSONAL_LOOT_DESCRIPTION",
	export = true,
	text = {
		en = "This item is available only in personal loot, and requires a class with an Intellect-using loot spec.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "该物品仅出现在个人拾取中，并且需要职业的拾取专精使用智力。",
		-- TODO: tw = "",
	},
});
local THIS_NPC_NO_LONGER_NEEDS_MANUALLY_TRIGGERED_TO_DESCRIPTION = createLocalizationString({
	readable = "This NPC no longer needs manually triggered to open the final boss door. You can move o...",
	constant = "THIS_NPC_NO_LONGER_NEEDS_MANUALLY_TRIGGERED_TO_DESCRIPTION",
	export = true,
	text = {
		en = "This NPC no longer needs manually triggered to open the final boss door. You can move out of his vicinity (and also fight the group), and he will run to the door.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "现在不再需要手动触发该非玩家角色来打开最终首领的大门。你可以离开他的附近（同时对付那群敌人），他会自己跑向大门。",
		-- TODO: tw = "",
	},
});

root(ROOTS.Instances, expansion(EXPANSION.CLASSIC, {
	inst(241, {	-- Zul'Farrak
		-- #if BEFORE MOP
		lore = "Troll legends tell of a powerful sword called Sul'thraze the Lasher, a weapon capable of instilling fear and weakness in even the most formidable of foes. Long ago, the weapon was split in half. However, rumors have circulated that the two halves may be found somewhere within Zul'Farrak's walls. Reports have also suggested that a band of mercenaries fleeing Gadgetzan wandered into the city and became trapped. Their fate remains unknown. But perhaps most disturbing of all are the hushed whispers of an ancient creature sleeping within a sacred pool at the city's heart - a mighty demigod who will wreak untold destruction upon any adventurer foolish enough to awaken him.",
		-- #endif
		zoneTextAreaID = 978,	-- Zul'Farrak
		mapID = ZULFARRAK,
		coords = {
			-- #if AFTER CATA
			{ 39.2, 21.3, TANARIS },
			-- #else
			{ 39.0, 19.0, TANARIS },
			-- #endif
		},
		lvl = lvlsquish(39, 39, 15),
		groups = {
			n(QUESTS, {
				q(27070, {	-- A Fool's Errand
					qg = 7407,	-- Chief Engineer Bilgewhizzle
					timeline = { ADDED_4_0_3 },
					lvl = lvlsquish(44, 44, 15),
					groups = {
						objective(1, {	-- 0/1 Tiara of the Deep
							provider = { "i", 9234 },	-- Tiara of the Deep
						}),
						objective(2, {	-- 0/1 Gahz'rilla's Electrified Scale
							provider = { "i", 8707 },	-- Gahz'rilla's Electrified Scale
						}),
						i(65954),	-- Belt of the Deep
						i(65929),	-- Bilgewhizzle's Armbands
						i(65978),	-- Electrified Leggings
						i(65999),	-- Pauldrons of Zul'Farrak
						-- #if BEFORE MOP
						i(66010, {	-- Star of the Fool
							timeline = { ADDED_4_0_3, DELETED_5_0_4 },
						}),
						-- #endif
					},
				}),
				q(27076, {	-- Breaking and Entering
					qg = 44929,	-- Tran'rek
					timeline = { ADDED_4_0_3 },
					lvl = lvlsquish(44, 44, 15),
					groups = {
						objective(1, {	-- 0/1 Nekrum Gutchewer slain
							provider = { "n", 7796 },	-- Nekrum Gutchewer
						}),
						objective(2, {	-- 0/1 Shadowpriest Sezz'ziz slain
							provider = { "n", 7275 },	-- Shadowpriest Sezz'ziz
						}),
					},
				}),
				q(27068, {	-- Chief Ukorz Sandscalp
					sourceQuest = 25556,	-- Into Zul'Farrak
					qg = 40712,	-- Mazoga's Spirit
					timeline = { ADDED_4_0_3 },
					lvl = lvlsquish(44, 44, 15),
					groups = {
						objective(1, {	-- 0/1 Chief Ukorz Sandscalp slain
							provider = { "n", 7267 },	-- Chief Ukorz Sandscalp
						}),
						i(65930),	-- Hands of Consequences
						i(65955),	-- Mazoga's Boots
						i(65979),	-- Staff of the Unknown Road
					},
				}),
				q(2768, {	-- Divino-matic Rod
					qg = 7407,	-- Chief Engineer Bilgewhizzle <Gadgetzan Water Co.>
					coord = { 52.5, 28.5, TANARIS },
					timeline = { REMOVED_4_0_3 },
					lvl = 40,
					groups = {
						objective(1, {	-- 0/1 Divino-matic Rod
							provider = { "i", 8548 },	-- Divino-matic Rod
						}),
						i(9534),	-- Engineer's Guild Headpiece
						i(9533),	-- Masons Fraternity Ring
					},
				}),
				q(2770, {	-- Gahz'rilla
					sourceQuest = 2769,	-- The Brassbolts Brothers
					qg = 4453,	-- Wizzle Brassbolts
					coord = { 78.0, 77.0, THOUSAND_NEEDLES },
					timeline = { REMOVED_4_0_3 },
					lvl = 40,
					groups = {
						objective(1, {	-- 0/1 Gahz'rilla's Electrified Scale
							provider = { "i", 8707 },	-- Gahz'rilla's Electrified Scale
						}),
						i(11122, {	-- Carrot on a Stick
							-- #if BEFORE WRATH
								-- #if AFTER TBC
								description = ONCE_YOU_HAVE_A_RIDING_CROP_YOU_MAY_DESCRIPTION,
								-- #else
								description = [[~L.DO_NOT_VENDOR_THIS_ITEM_KEEP_IT_WITH_DESCRIPTION]],
								-- #endif
							-- #endif
						}),
						i(9653, {	-- Speedy Racer Goggles
							timeline = { REMOVED_1_9_3 },
						}),
					},
				}),
				q(25556, {	-- Into Zul'Farrak
					sourceQuest = 25032,	-- Secrets in the Oasis
					qg = 7804,	-- Trenton Lighthammer
					coord = { 42.5, 24.0, TANARIS },
					timeline = { ADDED_4_0_3 },
					isBreadcrumb = true,
				}),
				q(2991, {	-- Nekrum's Medallion
					sourceQuest = 2990,	-- Thadius Grimshade
					qg = 8022,	-- Thadius Grimshade
					coord = { 67.0, 19.4, BLASTED_LANDS },
					timeline = { REMOVED_4_0_3 },
					races = ALLIANCE_ONLY,
					lvl = 40,
					groups = {
						objective(1, {	-- 0/1 Nekrum's Medallion
							provider = { "i", 9471 },	-- Nekrum's Medallion
						}),
					},
				}),
				q(2865, {	-- Scarab Shells
					sourceQuest = 2864,	-- Tran'rek
					qg = 7876,	-- Tran'rek
					coord = { 51.6, 26.8, TANARIS },
					timeline = { REMOVED_4_0_3 },
					lvl = 40,
					groups = {
						objective(1, {	-- 0/5 Uncracked Scarab Shell
							provider = { "i", 9238 },	-- Uncracked Scarab Shell
							cr = 7269,	-- Scarab
						}),
					},
				}),
				q(2861, {	-- Tabetha's Task
					allianceQuestData = {
						qgs = {
							5144,	-- Bink <Mage Trainer>
							5497,	-- Jennea Cannon <Mage Trainer>
						},
						coords = {
							{ 27.0, 8.2, IRONFORGE },
							{ 38.6, 79.4, STORMWIND_CITY },
						},
					},
					hordeQuestData = {
						qgs = {
							5885,	-- Deino <Mage Trainer>
							4568,	-- Anastasia Hartwell <Mage Trainer>
						},
						coords = {
							{ 38.4, 86.0, ORGRIMMAR },
							{ 85.0, 10.2, UNDERCITY },
						},
					},
					timeline = { REMOVED_4_0_3 },
					isBreadcrumb = true,
					lvl = 40,
				}),
				q(4787, {	-- The Ancient Egg
					sourceQuest = 3527,	-- The Prophecy of Mosh'aru
					qg = 8579,	-- Yeh'kinya
					coord = { 67.0, 22.4, TANARIS },
					timeline = { REMOVED_4_0_3 },
					maps = { THE_HINTERLANDS },
					lvl = 40,
					groups = {
						objective(1, {	-- 0/1 Ancient Egg
							providers = {
								{ "i",  12402 },	-- Ancient Egg
								{ "o", 175889 },	-- Ancient Egg
							},
							coord = { 57.5, 86.7, THE_HINTERLANDS },
						}),
					},
				}),
				q(2769, {	-- The Brassbolts Brothers
					qg = 6169,	-- Klockmort Spannerspan
					coord = { 68.2, 46.2, IRONFORGE },
					timeline = { REMOVED_4_0_3 },
					races = ALLIANCE_ONLY,
					isBreadcrumb = true,
					lvl = 40,
				}),
				q(3527, {	-- The Prophecy of Mosh'aru
					sourceQuest = 3520,	-- Screecher Spirits
					qg = 8579,	-- Yeh'kinya
					coord = { 67.0, 22.4, TANARIS },
					timeline = { REMOVED_4_0_3 },
					lvl = 40,
					groups = {
						objective(1, {	-- 0/1 First Mosh'aru Tablet
							provider = { "i", 10660 },	-- First Mosh'aru Tablet
						}),
						objective(2, {	-- 0/1 Second Mosh'aru Tablet
							provider = { "i", 10661 },	-- Second Mosh'aru Tablet
						}),
					},
				}),
				q(2936, {	-- The Spider God
					sourceQuest = 2935,	-- Consult Master Gadrin
					qg = 3188,	-- Master Gadrin
					coord = { 56.0, 74.6, DUROTAR },
					timeline = { REMOVED_4_0_3 },
					races = HORDE_ONLY,
					lvl = 40,
					groups = {
						objective(1, {	-- Find the Spider God's Name
							provider = { "o", 142715 },	-- Tablet of Theka
						}),
					},
				}),
				q(2846, {	-- Tiara of the Deep
					sourceQuest = 2861,	-- Tabetha's Task
					qg = 6546,	-- Tabetha
					coord = { 46.0, 57.0, DUSTWALLOW_MARSH },
					timeline = { REMOVED_4_0_3 },
					lvl = 40,
					groups = {
						objective(1, {	-- 0/1 Tiara of the Deep
							provider = { "i", 9234 },	-- Tiara of the Deep
						}),
						i(9527),	-- Spellshifter Rod
						i(9531),	-- Gemshale Pauldrons
					},
				}),
				q(3042, {	-- Troll Temper
					qg = 7804,	-- Trenton Lighthammer <The Mithril Order>
					coord = { 51.4, 28.8, TANARIS },
					timeline = { REMOVED_4_0_3 },
					lvl = 40,
					groups = {
						objective(1, {	-- 0/20 Troll Temper
							provider = { "i", 9523 },	-- Troll Temper
						}),
					},
				}),
				q(27071, {	-- Wrath of the Sandfury
					qg = 40712,	-- Mazoga's Spirit
					timeline = { ADDED_4_0_3 },
					lvl = lvlsquish(44, 44, 15),
					groups = {
						objective(1, {	-- 0/1 Theka the Martyr slain
							provider = { "n", 7272 },	-- Theka the Martyr
						}),
						objective(2, {	-- 0/1 Witch Doctor Zum'rah slain
							provider = { "n", 7271 },	-- Witch Doctor Zum'rah
						}),
						objective(3, {	-- 0/1 Antu'sul slain
							provider = { "n", 8127 },	-- Antu'sul <Overseer of Sul>
						}),
						objective(4, {	-- 0/1 Ruuzlu slain
							provider = { "n", 7797 },	-- Ruuzlu
						}),
					},
				}),
			}),
			n(SPECIAL, {
				-- #if BEFORE 3.0.8
				i(9240, {	-- Mallet of Zul'Farrak
					description = [[~L.THE_SACRED_MALLET_DROPS_FROM_QIAGA_THE_KEEPER_DESCRIPTION]],
					coord = { 59.0, 79.6, THE_HINTERLANDS },
					timeline = { REMOVED_4_0_3 },
					cost = { { "i", 9241, 1 } },	-- Sacred Mallet
					cr = 7995,	-- Vile Priestess Hexx
				}),
				i(9241, {	-- Sacred Mallet
					description = [[~L.BRING_THIS_TO_THE_TOP_OF_JINTHAALOR_AND_DESCRIPTION]],
					coord = { 49.2, 68.6, THE_HINTERLANDS },
					timeline = { REMOVED_4_0_3 },
					cr = 7996,	-- Qiaga the Keeper
				}),
				-- #endif
				i(9372, {	-- Sul'thraze the Lasher
					description = [[~L.YOU_MUST_TAKE_BOTH_OF_THE_SWORDS_AND_DESCRIPTION]],
					cost = {
						{ "i", 11086, 1 },	-- Jang'thraze the Protector
						{ "i", 9379, 1 },	-- Sang'thraze the Deflector
					},
					crs = {
						8127,	-- Antu'sul
						7267,	-- Chief Ukorz Sandscalp
					},
				}),
			}),
			n(ZONE_DROPS, {
				i(142402, {	-- Plans: Light Earthforged Blade (RECIPE!)
					timeline = { ADDED_7_1_5 },
				}),
				i(9243),	-- Shriveled Heart / Shriveled Troll Heart
				i(9523),	-- Troll Temper
			}),
			n(RARES, {
				n(10080, {	-- Sandarr Dunereaver
					description = [[~L.ITEMS_LISTED_FOR_THIS_NPC_TECHNICALLY_CAN_DROP_DESCRIPTION]],
					groups = {
						i(9512),	-- Blackmetal Cape
						i(9511),	-- Bloodletter Scalpel
						i(6440),	-- Brainlash
						i(9480),	-- Eyegouger
						i(9483),	-- Flaming Incinerator
						i(5616),	-- Gutwrencher
						i(862),	-- Runed Ring
						i(9484),	-- Spellshock Leggings
						i(9481),	-- The Minotaur
						i(2040),	-- Troll Protector (2022-02-07 confirmed from Sandfury Shadowcaster)
						i(9482),	-- Witch Doctor's Cane
					},
				}),
				n(10082, {	-- Zerillis
					i(12470),	-- Sandstalker Ankleguards
				}),
				n(10081, {	-- Dustwraith
					i(12471, {	-- Desertwalker Cane
						-- #if AFTER LEGION
						description = THIS_ITEM_IS_AVAILABLE_ONLY_IN_PERSONAL_LOOT_DESCRIPTION,
						-- #endif
					}),
				}),
			}),
			e(485, {	-- Theka the Martyr
				creatureID = 7272,
				groups = {
					i(10660),	-- First Mosh'aru Tablet
					i(151456, {	-- Theka's Seal of Vigilance
						timeline = { ADDED_7_3_0 },
					}),
				},
			}),
			e(484, {	-- Antu'sul
				creatureID = 8127,
				groups = {
					i(9379),	-- Sang'thraze the Deflector
					i(9639),	-- The Hand of Antu'sul
					i(9641),	-- Lifeblood Amulet
					i(9640),	-- Vice Grips
				},
			}),
			e(486, {	-- Witch Doctor Zum'rah
				creatureID = 7271,
				groups = {
					i(18082),	-- Zum'rah's Vexing Cane
					i(151457, {	-- Witch Doctor's Ritual Collar
						timeline = { ADDED_7_3_0 },
					}),
					i(18083),	-- Jumanza Grips
				},
			}),
			-- #if BEFORE MOP
			n(7796, {	-- Nekrum Gutchewer
				description = [[~L.HES_LINKED_TO_SHADOWPRIEST_SEZZZIZ_BOTH_WILL_AGGRO_DESCRIPTION]],
				groups = {
					i(9471, {	-- Nekrum's Medallion
						races = ALLIANCE_ONLY,
					}),
				},
			}),
			-- #endif
			e(487, {	-- Nekrum & Sezzi'ziz
				-- #if AFTER MOP
				crs = {
					7796,	-- Nekrum Gutchewer
					7275,	-- Shadowpriest Sezz'ziz
				},
				-- #else
				creatureID = 7275,	-- Shadowpriest Sezz'ziz
				-- #endif
				groups = {
					-- #if AFTER MOP
					i(9471, {	-- Nekrum's Medallion
						races = ALLIANCE_ONLY,
					}),
					-- #endif
					i(9475),	-- Diabolic Skiver
					i(9470),	-- Bad Mojo Mask
					i(9473),	-- Jinxed Hoodoo Skin
					i(151459, {	-- Nekrum's Witherguard
						timeline = { ADDED_7_3_0 },
					}),
					i(9474),	-- Jinxed Hoodoo Kilt
					i(151458, {	-- Sezz'ziz's Captive Kickers
						timeline = { ADDED_7_3_0 },
					}),
				},
			}),
			n(7607, {	-- Weegli Blastfuse
					-- #if AFTER 10.0.5
					description = THIS_NPC_NO_LONGER_NEEDS_MANUALLY_TRIGGERED_TO_DESCRIPTION,
					-- #else
					description = [[~L.YOU_MUST_TALK_TO_THIS_NPC_IN_ORDER_DESCRIPTION]],
					-- #endif
			}),
			n(7604, {	-- Sergeant Bly
				description = [[~L.THESE_ADVENTURERS_INITIALLY_HELP_YOU_CLEAR_THE_GAUNTLET_DESCRIPTION]],
				qgs = {
					7608,	-- Murta Grimgut
					7606,	-- Oro Eyegouge
					7605,	-- Raven
				},
				groups = {
					i(8548),	-- Divino-matic Rod
				},
			}),
			n(7797, {	-- Ruuzlu
				description = [[~L.HES_LINKED_TO_CHIEF_UKORZ_SANDSCALP_AND_BOTH_DESCRIPTION]],
			}),
			e(489, {	-- Chief Ukorz Sandscalp
				creatureID = 7267,
				groups = {
					ach(639),	-- Zul'Farrak
					ach(5048, {	-- Zul'Farrak Guild Run
						timeline = { ADDED_4_0_3 },
					}),
					i(11086),	-- Jang'thraze the Protector
					i(9478),	-- Ripsaw
					i(9477),	-- The Chief's Enforcer
					i(9479),	-- Embrace of the Lycan
					i(9476),	-- Big Bad Pauldrons
					i(151460, {	-- Farraki Ceremonial Robes
						timeline = { ADDED_7_3_0 },
					}),
					i(151461, {	-- Ukorz's Chain Leggings
						timeline = { ADDED_7_3_0 },
					}),
				},
			}),
			n(7795, {	-- Hydromancer Velratha
				i(9234),	-- Tiara of the Deep
				i(10661),	-- Second Mosh'aru Tablet
			}),
			e(483, {	-- Gahz'rilla
				creatureID = 7273,
				-- #if BEFORE 3.0.8
				description = [[~L.SOMEONE_IN_YOUR_PARTY_MUST_HAVE_THE_MALLET_DESCRIPTION]],
				provider = { "o", 141832 },	-- Gong of Zul'Farrak
				attunement = { { "i", 9240 } },	-- Mallet of Zul'Farrak
				-- #endif
				groups = {
					i(204406, {	-- Ancient Design: Square Holders (RECIPE!)
						timeline = { ADDED_10_0_7 },
					}),
					i(8707),	-- Gahz'rilla's Electrified Scale
					i(9467),	-- Gahz'rilla Fang
					i(151455, {	-- Gahz'rilla Scale Cloak
						timeline = { ADDED_7_3_0 },
					}),
					i(9469),	-- Gahz'rilla Scale Armor
				},
			}),
		},
	}),
}));

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.WOD, {
	inst(241, {
		q(35588),	-- Zul'Farrak Reward Quest - Normal completion
		q(35589),	-- Zul'Farrak Bonus Reward
	}),
}));
