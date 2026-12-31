-----------------------------------------------------
--  D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------


-- Descriptions used by this file.
local THIS_QUEST_IS_NO_LONGER_REQUIRED_TO_ENTER_DESCRIPTION = createLocalizationString({
	readable = "This quest is no longer required to enter Molten Core - you can now speak to Lothos and...",
	constant = "THIS_QUEST_IS_NO_LONGER_REQUIRED_TO_ENTER_DESCRIPTION",
	export = true,
	text = {
		en = "This quest is no longer required to enter Molten Core - you can now speak to Lothos and have him transport you inside without doing the attunement.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "现在进入熔火之心不再需要完成此任务——你可以直接与洛索斯交谈，让他在你未完成开门任务的情况下将你传送进去。",
		-- TODO: tw = "",
	},
});
-- #if AFTER TWW
local THIS_ARMOUR_WAS_A_BINDS_WHEN_EQUIPPED_PRIOR_DESCRIPTION = createLocalizationString({
	readable = "This armour was a 'Binds when equipped' prior to TWW.",
	constant = "THIS_ARMOUR_WAS_A_BINDS_WHEN_EQUIPPED_PRIOR_DESCRIPTION",
	export = true,
	text = {
		en = "This armour was a 'Binds when equipped' prior to TWW.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在《地心之战》之前，这件护甲是“装备后绑定”。",
		-- TODO: tw = "",
	},
});
-- #elseif AFTER DF
local THIS_ITEM_WILL_LIKELY_BECOME_SOULBOUND_WITH_THE_DESCRIPTION = createLocalizationString({
	readable = "This item will likely become soulbound with The War Within, you might want an appropria...",
	constant = "THIS_ITEM_WILL_LIKELY_BECOME_SOULBOUND_WITH_THE_DESCRIPTION",
	export = true,
	text = {
		en = "This item will likely become soulbound with The War Within, you might want an appropriate character to hold on to it.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "此物品在《地心之战》中很可能会变为灵魂绑定，你可能想让一个合适的角色保留它。",
		-- TODO: tw = "",
	},
});
-- #endif
local FOR_BLIZZARD_TO_CONSIDER_THE_TIER_PRIEST_SET_DESCRIPTION = createLocalizationString({
	readable = "For Blizzard to consider the Tier 1 Priest set as collected in the Transmog Preview, yo...",
	constant = "FOR_BLIZZARD_TO_CONSIDER_THE_TIER_PRIEST_SET_DESCRIPTION",
	export = true,
	text = {
		en = "For Blizzard to consider the Tier 1 Priest set as collected in the Transmog Preview, you need to loot these exact pants.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "要让暴雪在幻化预览中认定牧师 T1 套装已收集，你需要拾取这条特定的裤子。",
		-- TODO: tw = "",
	},
});

root(ROOTS.Instances, expansion(EXPANSION.CLASSIC, {
	inst(741, {	-- Molten Core
		lore = "The Molten Core was created during the War of the Three Hammers more than 300 years ago. Near the end of the war, Thaurissan, the leader of the Dark Iron Dwarves, sought to summon a powerful fire elemental to defeat the combined forces of the Bronzebeard and Wildhammer clans. He was more successful than he could have imagined, as he released Ragnaros the Firelord from millennia of captivity under the Redridge Mountains.\n\nRagnaros destroyed the city of Thaurissan and created the volcano of Blackrock Mountain. He dwells there to this day with his elemental servants and the enslaved remnants of the Dark Iron dwarf clan. The burning lake where Ragnaros lies sleeping acts as a rift connecting to the plane of fire, allowing the malicious elementals to pass through.",
		-- #if BEFORE WRATH
		zoneTextAreaID = 2717,	-- Molten Core
		-- #endif
		-- #if BEFORE 5.4.0
		attunement = { { "q", 7848 } },	-- Attunement to the Core
		-- #endif
		mapID = MOLTEN_CORE,
		coord = { 54.18, 83.25, BLACKROCK_MOUNTAIN },
		sharedLockout = 1,
		isRaid = true,
		cr = 14387,	-- Lothos Riftwaker
		lvl = lvlsquish(50, 50, 25),
		timeline = { EXPANSION_DEFAULT_TIMELINES[EXPANSION.CLASSIC] },
		groups = {
			header(HEADERS.Item, 17182, {	-- Sulfuras, Hand of Ragnaros
				isRaid = true,
				groups = {
					ach(429, {	-- Sulfuras, Hand of Ragnaros
						provider = { "i",
							17182,	-- Sulfuras, Hand of Ragnaros (Original)
						},
						classes = { DEATHKNIGHT, DRUID, EVOKER, PALADIN, SHAMAN, WARRIOR },
					}),
					i(17182, {	-- Sulfuras, Hand of Ragnaros
						cost = {
							{ "i", 17204, 1 },	-- Eye of Sulfuras
							{ "i", 17193, 1 },	-- Sulfuron Hammer
						},
						classes = { DEATHKNIGHT, DRUID, EVOKER, PALADIN, SHAMAN, WARRIOR },
					}),
				},
			}),
			header(HEADERS.Item, 19019, {	-- Thunderfury, Blessed Blade of the Windseeker
				isRaid = true,
				groups = {
					applyclassicphase(PHASE_THREE, n(14347, {	-- Highlord Demitrian
						coords = {
							-- #if AFTER LEGION
							{ 29.6, 10.6, SILITHUS },
							-- #else
							{ 21.7, 8.6, SILITHUS },
							-- #endif
						},
						lvl = 60,
						groups = {
							i(19016, {	-- Vessel of Rebirth
								providers = {
									{ "i", 18563 },	-- Bindings of the Windseeker [Left]
									{ "i", 18564 },	-- Bindings of the Windseeker [Right]
								},
							}),
						},
					})),
					applyclassicphase(PHASE_THREE, q(7785, {	-- Examine the Vessel
						description = [[~L.THIS_QUEST_BECOMES_AVAILABLE_ONCE_YOU_HAVE_LOOTED_DESCRIPTION]],
						qs = 19016,	-- Vessel of Rebirth
						coords = {
							-- #if AFTER LEGION
							{ 29.6, 10.6, SILITHUS },
							-- #else
							{ 21.7, 8.6, SILITHUS },
							-- #endif
						},
						-- #if BEFORE CATA
						-- Completable by any class in Retail... confirm for Classic
						-- Crieve NOTE: Even if it were... We don't want to create degenerates.
						classes = SWORD_CLASSES,
						-- #endif
						lvl = 60,
					})),
					applyclassicphase(PHASE_THREE, q(7786, {	-- Thunderaan the Windseeker
						sourceQuest = 7785,	-- Examine the Vessel
						altQuests = { 7521 },	-- Thunderaan the Windseeker [Original?]
						qg = 14347,	-- Highlord Demitrian
						coords = {
							-- #if AFTER LEGION
							{ 29.6, 10.6, SILITHUS },
							-- #else
							{ 21.7, 8.6, SILITHUS },
							-- #endif
						},
						-- #if NOT OBJECTIVES
						cost = {
							{ "i", 17771, 10 },	-- Elementium Bar x10
							{ "i", 18563, 1 },	-- Bindings of the Windseeker [Left]
							{ "i", 18564, 1 },	-- Bindings of the Windseeker [Right]
						},
						-- #endif
						-- #if BEFORE CATA
						-- Completable by any class in Retail... confirm for Classic
						-- Crieve NOTE: Even if it were... We don't want to create degenerates.
						classes = SWORD_CLASSES,
						-- #endif
						lvl = 60,
						groups = {
							objective(1, {	-- 0/10 Elementium Bar
								provider = { "i", 17771 },	-- Elementium Bar
							}),
							objective(2, {	-- 0/1 Essence of the Firelord
								provider = { "i", 19017 },	-- Essence of the Firelord
							}),
							objective(3, {	-- 0/1 Bindings of the Windseeker [Left]
								provider = { "i", 18563 },	-- Bindings of the Windseeker [Left]
							}),
							objective(4, {	-- 0/1 Bindings of the Windseeker [Right]
								provider = { "i", 18564 },	-- Bindings of the Windseeker [Right]
							}),
							n(14435, {	-- Prince Thunderaan <The Wind Seeker>
								description = [[~L.THIS_IS_A_MAN_RAID_BOSS_DESCRIPTION]],
								-- #if BEFORE MOP
								modelScale = 20,
								-- #endif
								groups = { i(19018) },	-- Dormant Wind Kissed Blade
							}),
						},
					})),
					applyclassicphase(PHASE_THREE, q(7787, {	-- Rise, Thunderfury!
						sourceQuest = 7786,	-- Thunderaan the Windseeker
						qg = 14347,	-- Highlord Demitrian
						provider = { "i", 19018 },	-- Dormant Wind Kissed Blade
						coord = { 21.7, 8.6, SILITHUS },
						-- #if BEFORE CATA
						-- Completable by any class in Retail... confirm for Classic
						-- Crieve NOTE: Even if it were... We don't want to create degenerates.
						classes = SWORD_CLASSES,
						-- #endif
						lvl = 60,
						groups = {
							ach(428, {	-- Thunderfury, Blessed Blade of the Windseeker
								provider = { "i", 19019 },	-- Thunderfury, Blessed Blade of the Windseeker
								classes = SWORD_CLASSES,
							}),
							i(19019),	-- Thunderfury, Blessed Blade of the Windseeker
						},
					})),
				},
			}),
			n(ACHIEVEMENTS, {
				achWithRep(955, FACTION_HYDRAXIAN_WATERLORDS, {	-- Hydraxian Waterlords
					maps = {
						AZSHARA,
					},
				}),
				ach(11741, {timeline = {ADDED_7_2_0}}),	-- So Hot Right Now (Molten Core)
			}),
			n(FACTIONS, {
				faction(FACTION_HYDRAXIAN_WATERLORDS, {	-- Hydraxian Waterlords
					icon = 135861,
					cr = 13278,	-- Duke Hydraxis
					coord = { 79.2, 73.6, AZSHARA },
				}),
			}),
			n(QUESTS, {
				q(7486, {	-- A Hero's Reward
					providers = {
						{ "n",  13278 },	-- Duke Hydraxis
						{ "o", 179551 },	-- Hydraxis' Coffer
					},
					sourceQuest = 6824,	-- Hands of the Enemy
					coord = { 79.2, 73.6, AZSHARA },
					timeline = { REMOVED_3_0_8 },
					lvl = 55,
					groups = {
						i(18399),	-- Ocean's Breeze
						i(18398),	-- Tidal Loop
					},
				}),
				q(6823, {	-- Agent of Hydraxis
					sourceQuest = 6822,	-- The Molten Core
					qg = 13278,	-- Duke Hydraxis
					coord = { 79.2, 73.6, AZSHARA },
					minReputation = { FACTION_HYDRAXIAN_WATERLORDS, HONORED },
					timeline = { REMOVED_3_0_8 },
					lvl = 55,
				}),
				q(7633, {	-- An Introduction
					sourceQuest = 7632,	-- The Ancient Leaf
					qg = 14524,	-- Vartrus the Ancient
					coord = { 47.0, 24.48, FELWOOD },
					timeline = { REMOVED_4_0_3 },
					classes = { HUNTER },
					lvl = 60,
				}),
				q(7487, {	-- Attunement to the Core [Old]
					description = [[~L.COMPLETE_THIS_QUEST_TO_BE_ABLE_TO_QUICKLY_DESCRIPTION]],
					qg = 14387,	-- Lothos Riftwaker
					coord = { 54.2, 83.3, BLACKROCK_MOUNTAIN },
					timeline = { ADDED_1_1_0, REMOVED_1_3_0 },
					maps = { BLACKROCK_DEPTHS },
					lvl = 55,
					groups = {
						objective(1, {	-- 0/1 Core Fragment
							providers = {
								{ "o", 179553 },	-- Core Fragment
								{ "i",  18412 },	-- Core Fragment
							},
						}),
					},
				}),
				q(7848, {	-- Attunement to the Core
						-- #if AFTER 5.4.0
						description = THIS_QUEST_IS_NO_LONGER_REQUIRED_TO_ENTER_DESCRIPTION,
						-- #else
						description = [[~L.COMPLETE_THIS_QUEST_TO_BE_ABLE_TO_QUICKLY_DESCRIPTION]],
						-- #endif
					qg = 14387,	-- Lothos Riftwaker
					coord = { 54.2, 83.3, BLACKROCK_MOUNTAIN_LEVEL3 },
					timeline = { ADDED_1_3_0 },
					maps = { BLACKROCK_DEPTHS },
					lvl = 55,
					groups = {
						objective(1, {	-- 0/1 Core Fragment
							providers = {
								{ "o", 179553 },	-- Core Fragment
								{ "i",  18412 },	-- Core Fragment
							},
						}),
					},
				}),
				q(6821, {	-- Eye of the Emberseer
					sourceQuests = {
						6804,	-- Poisoned Water
						6805,	-- Stormers and Rumblers
					},
					qg = 13278,	-- Duke Hydraxis
					coord = { 79.2, 73.6, AZSHARA },
					timeline = { REMOVED_3_0_8 },
					maps = {
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
					},
					lvl = 55,
					groups = {
						objective(1, {	-- 0/1 Eye of the Emberseer
							provider = { "i", 17322 },	-- Eye of the Emberseer
						}),
					},
				}),
				q(6824, {	-- Hands of the Enemy
					sourceQuest = 6823,	-- Agent of Hydraxis
					qg = 13278,	-- Duke Hydraxis
					coord = { 79.2, 73.6, AZSHARA },
					timeline = { REMOVED_3_0_8 },
					lvl = 55,
					groups = {
						objective(1, {	-- 0/1 Hand of Shazzrah
							provider = { "i", 17332 },	-- Hand of Shazzrah
						}),
						objective(2, {	-- 0/1 Hand of Lucifron
							provider = { "i", 17329 },	-- Hand of Lucifron
						}),
						objective(3, {	-- 0/1 Hand of Gehennas
							provider = { "i", 17331 },	-- Hand of Gehennas
						}),
						objective(4, {	-- 0/1 Hand of Sulfuron
							provider = { "i", 17330 },	-- Hand of Sulfuron
						}),
						ach(2496),	-- The Fifth Element
					},
				}),
				q(6804, {	-- Poisoned Water
					qg = 13278,	-- Duke Hydraxis
					coord = { 79.2, 73.6, AZSHARA },
					timeline = { REMOVED_3_0_8 },
					maps = { EASTERN_PLAGUELANDS },
					lvl = 55,
					groups = {
						objective(1, {	-- 0/12 Discordant Bracers
							providers = {
								{ "i", 17309 },	-- Discordant Bracers
								{ "i", 17310 },	-- Aspect of Neptulon
							},
							crs = {
								8521,	-- Blighted Horror
								8519,	-- Blighted Surge
								8522,	-- Plague Monstrosity
								8520,	-- Plague Ravager
							},
						}),
					},
				}),
				q(6805, {	-- Stormers and Rumblers
					qg = 13278,	-- Duke Hydraxis
					coord = { 79.2, 73.6, AZSHARA },
					timeline = { REMOVED_4_0_3 },
					maps = { SILITHUS },
					lvl = 55,
					groups = {
						objective(1, {	-- 0/15 Dust Stormer slain
							provider = { "n", 11744 },	-- Dust Stormer
						}),
						objective(2, {	-- 0/15 Desert Rumbler slain
							provider = { "n", 11746 },	-- Desert Rumbler
						}),
					},
				}),
				q(7632, {	-- The Ancient Leaf
					description = [[~L.TO_FIND_VARTRUS_GO_TO_THE_IRONTREE_WOODS_DESCRIPTION]],
					qg = 14524,	-- Vartrus the Ancient
					coord = { 47.0, 24.48, FELWOOD },
					timeline = { REMOVED_4_0_3 },
					cost = { { "i", 18703, 1 } },	-- Ancient Petrified Leaf
					classes = { HUNTER },
					lvl = 60,
				}),
				q(6822, {	-- The Molten Core
					sourceQuest = 6821,	-- Eye of the Emberseer
					qg = 13278,	-- Duke Hydraxis
					coord = { 79.2, 73.6, AZSHARA },
					timeline = { REMOVED_3_0_8 },
					lvl = 55,
					groups = {
						objective(1, {	-- 0/1 Molten Giant slain
							provider = { "n", 11658 },	-- Molten Giant
						}),
						objective(2, {	-- 0/1 Firelord slain
							provider = { "n", 11668 },	-- Firelord
						}),
						objective(3, {	-- 0/1 Ancient Core Hound slain
							provider = { "n", 11673 },	-- Ancient Core Hound
						}),
						objective(4, {	-- 0/1 Lava Surger slain
							provider = { "n", 12101 },	-- Lava Surger
						}),
					},
				}),
			}),
			n(REWARDS, {
				i(17333, {	-- Aqual Quintessence
					description = [[~L.RETURN_TO_THE_DUKE_AT_HONORED_REPUTATION_AFTER_DESCRIPTION]],
					sourceQuest = 6824,	-- Hands of the Enemy
					minReputation = { FACTION_HYDRAXIAN_WATERLORDS, HONORED },
					timeline = { REMOVED_3_0_8 },
				}),
				applyclassicphase(PHASE_THREE, i(22754, {	-- Eternal Quintessence
					description = [[~L.RETURN_TO_THE_DUKE_AT_REVERED_REPUTATION_TO_DESCRIPTION]],
					sourceQuest = 6824,	-- Hands of the Enemy
					minReputation = { FACTION_HYDRAXIAN_WATERLORDS, REVERED },
					timeline = { REMOVED_3_0_8 },
				})),
			}),
			n(ZONE_DROPS, {
				applyclassicphase(PHASE_FIVE, i(20951, {	-- Narain's Scrying Goggles
					-- #if BEFORE CATA
					description = [[~L.FOR_THIS_TO_DROP_YOU_MUST_BE_ON_DESCRIPTION]],
					-- #endif
					timeline = { REMOVED_4_0_3 },
				})),
				i(17010),	-- Fiery Core
				i(17011),	-- Lava Core
			}),
			n(COMMON_BOSS_DROPS, {
				crs = {
					12118,	-- Lucifron
					11982,	-- Magmadar
					12259,	-- Gehennas
					12057,	-- Garr
					12264,	-- Shazzrah
					12056,	-- Baron Geddon
					11988,	-- Golemagg the Incinerator
				},
				groups = {
					i(18260),	-- Formula: Enchant Weapon - Healing Power (RECIPE!)
					i(18259),	-- Formula: Enchant Weapon - Spellpower (RECIPE!)
					i(18252),	-- Pattern: Core Armor Kit (RECIPE!)
					i(21371),	-- Pattern: Core Felcloth Bag (RECIPE!)
					i(18265),	-- Pattern: Flarecore Wraps (RECIPE!)
					i(18264),	-- Plans: Elemental Sharpening Stone (RECIPE!)
					i(18257),	-- Recipe: Major Rejuvenation Potion (RECIPE!)
					i(18290),	-- Schematic: Biznicks 247x128 Accurascope (RECIPE!)
					i(18292),	-- Schematic: Core Marksman Rifle (RECIPE!)
					i(18291),	-- Schematic: Force Reactive Disk (RECIPE!)
				},
			}),
			prof(MINING, {
				i(11382),	-- Blood of the Mountain
			}),
			n(ZONE_DROPS, sharedData({
					-- #if AFTER TWW
					description = THIS_ARMOUR_WAS_A_BINDS_WHEN_EQUIPPED_PRIOR_DESCRIPTION,
					-- #elseif AFTER DF
					description = THIS_ITEM_WILL_LIKELY_BECOME_SOULBOUND_WITH_THE_DESCRIPTION,
					-- #else
					description = nil,
					-- #endif
			}, {
				i(16802),	-- Arcanist Belt (Mage)
				i(16799),	-- Arcanist Bindings (Mage)
				i(16864),	-- Belt of Might (Warrior)
				i(16861),	-- Bracers of Might (Warrior)
				i(16828),	-- Cenarion Belt (Druid)
				i(16830),	-- Cenarion Bracers (Druid)
				i(16838),	-- Earthfury Belt (Shaman)
				i(16840),	-- Earthfury Bracers (Shaman)
				i(16806),	-- Felheart Belt (Warlock)
				i(16804),	-- Felheart Bracers (Warlock)
				i(16851),	-- Giantstalker's Belt (Hunter)
				i(16850),	-- Giantstalker's Bracers (Hunter)
				i(16817),	-- Girdle of Prophecy (Priest)
				i(16858),	-- Lawbringer Belt (Paladin)
				i(16857),	-- Lawbringer Bracers (Paladin)
				i(16827),	-- Nightslayer Belt (Rogue)
				i(16825),	-- Nightslayer Bracelets (Rogue)
				i(16819),	-- Vambraces of Prophecy (Priest)
			})),
			e(1519, {	-- Lucifron
				creatureID = 12118,
				groups = {
					i(17329),	-- Hand of Lucifron
					i(18878),	-- Sorcerous Dagger
					i(17077),	-- Crimson Shocker
					i(18870),	-- Helm of the Lifegiver
					i(17109),	-- Choker of Enlightenment
					i(19145),	-- Robe of Volatile Power
					i(19146),	-- Wristguards of Stability
					i(16805),	-- Felheart Gloves (Warlock)
					i(16863),	-- Gauntlets of Might (Warrior)
					i(18861),	-- Flamewaker Legplates
					i(18872),	-- Manastorm Leggings
					i(18875),	-- Salamander Scale Pants
					i(16800),	-- Arcanist Boots (Mage)
					i(16829),	-- Cenarion Boots (Druid)
					i(16837),	-- Earthfury Boots (Shaman)
					i(16859),	-- Lawbringer Boots (Paladin)
					i(18879),	-- Heavy Dark Iron Ring
					i(19147),	-- Ring of Spell Power
					i(16665, {	-- Tome of Tranquilizing Shot
						timeline = { REMOVED_3_0_8 },
						classes = { HUNTER },
						-- #if BEFORE WRATH
						recipeID = 19801,	-- Tranquilizing Shot
						-- #endif
					}),
				},
			}),
			e(1520, {	-- Magmadar
				creatureID = 11982,
				groups = {
					i(93034, {	-- Corefire Imp (PET!)
						timeline = { ADDED_5_1_0 },
					}),
					i(17073),	-- Earthshaker
					i(18822),	-- Obsidian Edged Blade
					-- #if AFTER CATA
					i(18202),	-- Eskhandar's Left Claw
					-- #endif
					i(18203),	-- Eskhandar's Right Claw
					i(17069),	-- Striker's Mark
					i(19142),	-- Fire Runed Grimoire
					i(17065),	-- Medallion of Steadfast Might
					i(18829),	-- Deep Earth Spaulders
					i(18823),	-- Aged Core Leather Gloves
					i(19143),	-- Flameguard Gauntlets
					i(19136),	-- Mana Igniting Cord
					i(16796),	-- Arcanist's Leggings (Mage)
					i(16835),	-- Cenarion Leggings (Druid)
					i(16843),	-- Earthfury Leggings (Shaman)
					i(16810),	-- Felheart Pants (Warlock)
					i(18861),	-- Flamewaker Legplates
					i(16847),	-- Giantstalker's Leggings (Hunter)
					i(16855),	-- Lawbringer Legplates (Paladin)
					i(16867),	-- Legplates of Might (Warrior)
					i(16822),	-- Nightslayer Pants (Rogue)
					i(16814, {	-- Pants of Prophecy (Priest)
						-- #if AFTER 7.3.5
						description = FOR_BLIZZARD_TO_CONSIDER_THE_TIER_PRIEST_SET_DESCRIPTION,
						-- #endif
					}),
					i(18824),	-- Magma Tempered Boots
					i(19144),	-- Sabatons of the Flamewalker
					i(18821),	-- Quick Strike Ring
					i(18820),	-- Talisman of Ephemeral Power
				},
			}),
			e(1521, {	-- Gehennas
				creatureID = 12259,
				groups = {
					i(17331),	-- Hand of Gehennas
					i(18878),	-- Sorcerous Dagger
					i(17077),	-- Crimson Shocker
					i(18870),	-- Helm of the Lifegiver
					i(19145),	-- Robe of Volatile Power
					i(19146),	-- Wristguards of Stability
					i(16839),	-- Earthfury Gauntlets (Shaman)
					i(16812),	-- Gloves of Prophecy (Priest)
					i(16860),	-- Lawbringer Gauntlets (Paladin)
					i(16826),	-- Nightslayer Gloves (Rogue)
					i(18861),	-- Flamewaker Legplates
					i(18872),	-- Manastorm Leggings
					i(18875),	-- Salamander Scale Pants
					i(16849),	-- Giantstalker's Boots (Hunter)
					i(16862),	-- Sabatons of Might (Warrior)
					i(18879),	-- Heavy Dark Iron Ring
					i(19147),	-- Ring of Spell Power
				},
			}),
			e(1522, {	-- Garr
				creatureID = 12057,
				groups = {
					i(18564, {	-- Bindings of the Windseeker (Right)
						classes = ALL_CLASSES,
					}),
					i(18822),	-- Obsidian Edged Blade
					i(17105),	-- Aurastone Hammer
					i(18832),	-- Brutality Blade
					i(17071),	-- Gutgore Ripper
					i(17066),	-- Drillborer Disk
					i(19142),	-- Fire Runed Grimoire
					i(16795),	-- Arcanist Crown (Mage)
					i(16834),	-- Cenarion Helm (Druid)
					i(16813),	-- Circlet of Prophecy (Priest)
					i(16842),	-- Earthfury Helmet (Shaman)
					i(16808),	-- Felheart Horns (Warlock)
					i(16846),	-- Giantstalker's Helmet (Hunter)
					i(16866),	-- Helm of Might (Warrior)
					i(16854),	-- Lawbringer Helm (Paladin)
					i(16821),	-- Nightslayer Cover (Rogue)
					i(18829),	-- Deep Earth Spaulders
					i(18823),	-- Aged Core Leather Gloves
					i(19143),	-- Flameguard Gauntlets
					i(19136),	-- Mana Igniting Cord
					i(18861),	-- Flamewaker Legplates
					i(18824),	-- Magma Tempered Boots
					i(19144),	-- Sabatons of the Flamewalker
					i(18821),	-- Quick Strike Ring
					i(18820),	-- Talisman of Ephemeral Power
				},
			}),
			e(1524, {	-- Baron Geddon
				creatureID = 12056,
				groups = {
					i(18563, {	-- Bindings of the Windseeker (Left)
						classes = ALL_CLASSES,
					}),
					i(18822),	-- Obsidian Edged Blade
					i(19142),	-- Fire Runed Grimoire
					i(16797),	-- Arcanist Mantle (Mage)
					i(16836),	-- Cenarion Spaulders (Druid)
					i(18829),	-- Deep Earth Spaulders
					i(16844),	-- Earthfury Epaulets (Shaman)
					i(16807),	-- Felheart Shoulder Pads (Warlock)
					i(16856),	-- Lawbringer Spaulders (Paladin)
					i(18823),	-- Aged Core Leather Gloves
					i(19143),	-- Flameguard Gauntlets
					i(19136),	-- Mana Igniting Cord
					i(18861),	-- Flamewaker Legplates
					i(18824),	-- Magma Tempered Boots
					i(19144),	-- Sabatons of the Flamewalker
					i(18821),	-- Quick Strike Ring
					i(17110),	-- Seal of the Archmagus
					i(18820),	-- Talisman of Ephemeral Power
					i(17782, {	-- Talisman of Binding Shard
						lore = "According to Travis Day, this item was used by Blizzard in a test version of the Thunderfury quest line. The quest was removed and was not publicly released, but Blizzard initially forgot to remove the item from the loot table. It was only ever looted by Noktyn-Archimonde US of the guild Nurfed on March 23, 2005",
						timeline = { ADDED_1_11_1, REMOVED_1_11_2 },
					}),
				},
			}),
			e(1523, {	-- Shazzrah
				creatureID = 12264,
				groups = {
					i(17332),	-- Hand of Shazzrah
					i(18878),	-- Sorcerous Dagger
					i(17077),	-- Crimson Shocker
					i(18870),	-- Helm of the Lifegiver
					i(19145),	-- Robe of Volatile Power
					i(19146),	-- Wristguards of Stability
					i(16801),	-- Arcanist Gloves (Mage)
					i(16831),	-- Cenarion Gloves (Druid)
					i(16852),	-- Giantstalker's Gloves (Hunter)
					i(18861),	-- Flamewaker Legplates
					i(18872),	-- Manastorm Leggings
					i(18875),	-- Salamander Scale Pants
					i(16811),	-- Boots of Prophecy (Priest)
					i(16803),	-- Felheart Slippers (Warlock)
					i(16824),	-- Nightslayer Boots (Rogue)
					i(18879),	-- Heavy Dark Iron Ring
					i(19147),	-- Ring of Spell Power
				},
			}),
			e(1525, {	-- Sulfuron Harbinger
				creatureID = 12098,
				groups = {
					i(17330),	-- Hand of Sulfuron
					i(93033, {	-- Harbinger of Flame (PET!)
						timeline = { ADDED_5_1_0 },
					}),
					i(17074),	-- Shadowstrike
					i(17223, {	-- Thunderstrike
						description = [[~L.USE_SHADOWSTRIKE_TO_CREATE_THIS_ITEM_DESCRIPTION]],
						provider = { "i", 17074 },	-- Shadowstrike
					}),
					i(18878),	-- Sorcerous Dagger
					i(17077),	-- Crimson Shocker
					i(18870),	-- Helm of the Lifegiver
					i(16848),	-- Giantstalker's Epaulets (Hunter)
					i(16816),	-- Mantle of Prophecy (Priest)
					i(16823),	-- Nightslayer Shoulder Pads (Rogue)
					i(16868),	-- Pauldrons of Might (Warrior)
					i(19145),	-- Robe of Volatile Power
					i(19146),	-- Wristguards of Stability
					i(18861),	-- Flamewaker Legplates
					i(18872),	-- Manastorm Leggings
					i(18875),	-- Salamander Scale Pants
					i(18879),	-- Heavy Dark Iron Ring
					i(19147),	-- Ring of Spell Power
				},
			}),
			e(1526, {	-- Golemagg the Incinerator
				creatureID = 11988,
				groups = {
					i(93035, {	-- Ashstone Core (PET!)
						timeline = { ADDED_5_1_0 },
					}),
					i(17203),	-- Sulfuron Ingot
					i(18822),	-- Obsidian Edged Blade
					i(18842),	-- Staff of Dominance
					i(17103),	-- Azuresong Mageblade
					i(17072),	-- Blastershot Launcher
					i(19142),	-- Fire Runed Grimoire
					i(18829),	-- Deep Earth Spaulders
					i(16798),	-- Arcanist Robes (Mage)
					i(16865),	-- Breastplate of Might (Warrior)
					i(16833),	-- Cenarion Vestments (Druid)
					i(16841),	-- Earthfury Vestments (Shaman)
					i(16809),	-- Felheart Robes (Warlock)
					i(16845),	-- Giantstalker's Breastplate (Hunter)
					i(16853),	-- Lawbringer Chestguard (Paladin)
					i(16820),	-- Nightslayer Chestpiece (Rogue)
					i(16815),	-- Robes of Prophecy (Priest)
					i(18823),	-- Aged Core Leather Gloves
					i(19143),	-- Flameguard Gauntlets
					i(19136),	-- Mana Igniting Cord
					i(18861),	-- Flamewaker Legplates
					i(18824),	-- Magma Tempered Boots
					i(19144),	-- Sabatons of the Flamewalker
					i(18821),	-- Quick Strike Ring
					i(18820),	-- Talisman of Ephemeral Power
				},
			}),
			e(1527, {	-- Majordomo Executus
				creatureID = 12018,
				provider = { "o", 179703 },	-- Cache of the Firelord
				groups = {
					i(18703, {	-- Ancient Petrified Leaf
						timeline = { REMOVED_4_0_3 },
						classes = { HUNTER },
						lvl = 60,
					}),
					i(18646, {	-- The Eye of Divinity
						description = [[~L.REAGENT_FOR_THE_SPLINTER_OF_NORDRASSIL_USED_BY_DESCRIPTION]],
						timeline = { REMOVED_4_0_3 },
						classes = { PRIEST },
					}),
					i(18803),	-- Hyperthermically Insulated Lava Dredger / Finkle's Lava Dredger
					i(18805),	-- Core Hound Tooth
					i(19139),	-- Fireguard Shoulders
					i(18810),	-- Wild Growth Spaulders
					i(18811),	-- Fireproof Cloak
					i(18812),	-- Wristguards of True Flight
					i(18808),	-- Gloves of the Hypnotic Flame
					i(18809),	-- Sash of Whispered Secrets
					i(18806),	-- Core Forged Greaves
					i(19140),	-- Cauterizing Band
				},
			}),
			e(1528, {	-- Ragnaros
				creatureID = 11502,
				groups = {
					ach(686),	-- Molten Core
					ach(5056, {	-- Molten Core Guild Run
						timeline = { ADDED_4_0_3 },
					}),
					-- #if ANYCLASSIC
					ach(15330, {	-- Survivor of the Firelord (Season of Mastery)
						timeline = { ADDED_1_14_1, REMOVED_1_15_0 },	-- Was only available in Season of Mastery
					}),
					-- #endif
					i(17204),	-- Eye of Sulfuras
					i(19017, {	-- Essence of the Firelord
						description = [[~L.FOR_THIS_TO_DROP_YOU_MUST_BE_ON_39DF1_DESCRIPTION]],
						classes = SWORD_CLASSES,
						b = 1,
					}),
					i(138018, {	-- Clothes Chest Pattern: Molten Core (RECIPE!)
						timeline = { ADDED_7_0_3 },
					}),
					i(138833, {	-- Illusion: Flametongue (ILLUSION!)
						timeline = { ADDED_7_0_3 },
						classes = { SHAMAN },
					}),
					i(17076),	-- Bonereaver's Edge
					i(17104),	-- Spinal Reaper
					i(18816),	-- Perdition's Blade
					i(17106),	-- Malistar's Defender
					i(18817),	-- Crown of Destruction
					i(18814),	-- Choker of the Fire Lord
					i(17102),	-- Cloak of the Shrouded Mists
					i(17107),	-- Dragon Blood's Cloak
					i(19137),	-- Onslaught Girdle
					i(16909),	-- Bloodfang Pants (Rogue)
					i(16938),	-- Dragonstalker's Legguards (Hunter)
					i(16954),	-- Judgment Legplates (Paladin)
					i(16922),	-- Leggings of Transcendence (Priest)
					i(16946),	-- Legplates of Ten Storms (Shaman)
					i(16962),	-- Legplates of Wrath (Warrior)
					i(16930),	-- Nemesis Leggings (Warlock)
					i(16915),	-- Netherwind Pants (Mage)
					i(16901),	-- Stormrage Legguards (Druid)
					i(17063),	-- Band of Accuria
					i(19138),	-- Band of Sulfuras
					i(18815),	-- Essence of the Pure Flame
					i(17082),	-- Shard of the Flame
					i(17982, {	-- Ragnaros Core
						timeline = { ADDED_1_1_0, REMOVED_1_4_0 },
					}),
					applyclassicphase(PHASE_FIVE, i(21110, {	-- Draconic for Dummies [Chapter VIII]
						timeline = { ADDED_1_9_0, REMOVED_4_0_3 },
					})),
				},
			}),
		},
	}),
}));
