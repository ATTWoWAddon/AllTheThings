-----------------------------------------------------
--       P R O F E S S I O N S   M O D U L E       --
-----------------------------------------------------

-- Descriptions used by this file.
local THESE_MOBS_ARE_ONLY_AVAILABLE_DURING_A_WORLD_DESCRIPTION = createLocalizationString({
	readable = "These mobs are only available during a World Quest. They can only be skinned one time,...",
	constant = "THESE_MOBS_ARE_ONLY_AVAILABLE_DURING_A_WORLD_DESCRIPTION",
	export = true,
	text = {
		en = "These mobs are only available during a World Quest. They can only be skinned one time, similarly to the Slice of Bacon cooking quests.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这些怪物仅在世界任务期间出现。它们只能被剥皮一次，与“培根片”烹饪任务类似。",
		-- TODO: tw = "",
	},
});
local REQUIRES_KUL_TIRAN_SKINNING_DESCRIPTION = createLocalizationString({
	readable = "Requires 50 Kul Tiran Skinning.",
	constant = "REQUIRES_KUL_TIRAN_SKINNING_DESCRIPTION",
	export = true,
	text = {
		en = "Requires 50 Kul Tiran Skinning.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要 50 点库尔提拉斯剥皮。",
		-- TODO: tw = "",
	},
});
local REQUIRES_ZANDALARI_SKINNING_DESCRIPTION = createLocalizationString({
	readable = "Requires 50 Zandalari Skinning",
	constant = "REQUIRES_ZANDALARI_SKINNING_DESCRIPTION",
	export = true,
	text = {
		en = "Requires 50 Zandalari Skinning",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要 50 点赞达拉剥皮",
		-- TODO: tw = "",
	},
});
local REQUIRES_KUL_TIRAN_SKINNING_1F246_DESCRIPTION = createLocalizationString({
	readable = "Requires 150 Kul Tiran Skinning.",
	constant = "REQUIRES_KUL_TIRAN_SKINNING_1F246_DESCRIPTION",
	export = true,
	text = {
		en = "Requires 150 Kul Tiran Skinning.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要 150 点库尔提拉斯剥皮。",
		-- TODO: tw = "",
	},
});
local REQUIRES_ZANDALARI_SKINNING_2E888_DESCRIPTION = createLocalizationString({
	readable = "Requires 150 Zandalari Skinning",
	constant = "REQUIRES_ZANDALARI_SKINNING_2E888_DESCRIPTION",
	export = true,
	text = {
		en = "Requires 150 Zandalari Skinning",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要 150 点赞达拉剥皮",
		-- TODO: tw = "",
	},
});
local REQUIRES_ZANDALARI_SKINNING_TO_GET_THE_ITEM_DESCRIPTION = createLocalizationString({
	readable = "Requires 150 Zandalari Skinning to get the item.",
	constant = "REQUIRES_ZANDALARI_SKINNING_TO_GET_THE_ITEM_DESCRIPTION",
	export = true,
	text = {
		en = "Requires 150 Zandalari Skinning to get the item.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要 150 点赞达拉剥皮才能获得该物品。",
		-- TODO: tw = "",
	},
});
local REQUIRES_KUL_TIRAN_SKINNING_TO_GET_THE_ITEM_DESCRIPTION = createLocalizationString({
	readable = "Requires 150 Kul Tiran Skinning to get the item.",
	constant = "REQUIRES_KUL_TIRAN_SKINNING_TO_GET_THE_ITEM_DESCRIPTION",
	export = true,
	text = {
		en = "Requires 150 Kul Tiran Skinning to get the item.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要 150 点库尔提拉斯剥皮才能获得该物品。",
		-- TODO: tw = "",
	},
});
local DO_NOT_SKIN_ANY_DRAGON_ISLES_CREATURES_THIS_DESCRIPTION = createLocalizationString({
	readable = "Do NOT skin any Dragon Isles creatures. This quest can only be picked up PRIOR to learn...",
	constant = "DO_NOT_SKIN_ANY_DRAGON_ISLES_CREATURES_THIS_DESCRIPTION",
	export = true,
	text = {
		en = "Do NOT skin any Dragon Isles creatures. This quest can only be picked up PRIOR to learning Dragon Isles Skinning.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "不要剥任何巨龙群岛生物。此任务只能在学会巨龙群岛剥皮之前接取。",
		-- TODO: tw = "",
	},
});

root(ROOTS.Professions, prof(SKINNING, bubbleDownSelf({ requireSkill = SKINNING }, {
	expansion(EXPANSION.LEGION, {
		n(ACHIEVEMENTS, {
			ach(18834, {	-- Broken Isles Skinning Techniques
				timeline = { ADDED_10_1_7 },
				groups = {
					crit(61485, {	-- Felhide
						sourceQuests = { 40159 },	-- The Emerald Nightmare: The Pestilential Hide of Nythendra
					}),
					crit(61486, {	-- Fiendish Leather
						sourceQuests = { 48042 },	-- Order of Operations
						provider = { "i", 151868 },	-- Corrupted Tooth
					}),
					crit(61487, {	-- Legion Butchery
						provider = { "i", 139895 },	-- Skinning Technique: Legion Butchery
					}),
					crit(61488, {	-- Legion Gutting
						provider = { "i", 139896 },	-- Skinning Technique: Legion Gutting
					}),
					crit(61489, {	-- Stonehide Leather
						sourceQuests = { 40140 },	-- Ske'rit's Leather Handbook
					}),
					crit(61490, {	-- Stormscale
						sourceQuests = { 40155 },	-- Ske'rit's Scale-Skinning Suggestions
					}),
					crit(61491, {	-- Unbroken Claw
						provider = { "i", 139894 },	-- Skinning Technique: Unbroken Claw
					}),
					crit(61492, {	-- Unbroken Tooth
						provider = { "i", 139893 },	-- Skinning Technique: Unbroken Tooth
					}),
				},
			}),
		}),
		header(HEADERS.Spell, 247842, {	-- Fiendish Leather [Rank 1]
			timeline = { ADDED_7_3_0 },
			groups = {
				q(48040, {	-- Tainted Scraps
					qs = 151866,	-- Tainted Scraps (QS!)
					maps = {
						ANTORAN_WASTES,
						KROKUUN,
						EREDATH,
					},
					groups = {
						r(247842),	-- Fiendish Leather [Rank 1]
					},
				}),
			},
		}),
		header(HEADERS.Spell, 247843, {	-- Fiendish Leather [Rank 2]
			timeline = { ADDED_7_3_0 },
			groups = {
				q(48041, {	-- A Larger Cut
					sourceQuest = 48040,	-- Tainted Scraps
					qs = 151867,	-- Spoiled Fiendish Leather (QS!)
					maps = {
						ANTORAN_WASTES,
						KROKUUN,
						EREDATH,
					},
					groups = {
						r(247843),	-- Fiendish Leather [Rank 2]
					},
				}),
			},
		}),
		header(HEADERS.Spell, 247844, {	-- Fiendish Leather [Rank 3]
			timeline = { ADDED_7_3_0 },
			groups = {
				q(48042, {	-- Order of Operations
					sourceQuest = 48041,	-- A Larger Cut
					qs = 151868,	-- Corrupted Tooth (QS!)
					maps = {
						ANTORAN_WASTES,
						KROKUUN,
						EREDATH,
					},
					groups = {
						r(247844),	-- Fiendish Leather [Rank 3]
					},
				}),
			},
		}),
		header(HEADERS.Spell, 194161, {	-- Stonehide Leather [Rank 1]
			q(40131, {	-- Stonehide Leather Sample
				qs = 129860,	-- Stonehide Leather Sample (QS!)
				maps = {
					AZSUNA,
					HIGHMOUNTAIN,
					STORMHEIM,
					VALSHARAH,
					SURAMAR,
				},
			}),
			q(40132, {	-- In One Piece
				sourceQuest = 40131,	-- Stonehide Leather Sample
				qg = 93541,	-- Kondal Huntsworn <Skinning Trainer>
				coord = { 35.9, 28.6, LEGION_DALARAN },
				groups = {
					r(194161),	-- Stonehide Leather [Rank 1]
				},
			}),
		}),
		header(HEADERS.Spell, 194162, {	-- Stonehide Leather [Rank 2]
			q(40133, {	-- Scrap of Pants
				sourceQuest = 40132,	-- In One Piece
				qs = 129864,	-- Scrap of Pants (QS!)
				maps = {
					AZSUNA,
					HIGHMOUNTAIN,
					STORMHEIM,
					VALSHARAH,
					SURAMAR,
				},
			}),
			q(40134, {	-- Highmountain Hides
				sourceQuest = 40133,	-- Scrap of Pants
				qg = 94409,	-- Hemet Nesingwary <Hemet's Hunting Party>
				groups = {
					i(129900),	-- Bear Hide (QI!)
					i(129901),	-- Elderhorn Hide (QI!)
					i(129903),	-- Saber Hide (QI!)
					i(130064),	-- Deadeye Monocle
				},
			}),
			q(40135, {	-- The Freedom to Roam
				sourceQuest = 40133,	-- Scrap of Pants
				qg = 94409,	-- Hemet Nesingwary <Hemet's Hunting Party>
				groups = {
					r(194162),	-- Stonehide Leather [Rank 2]
				},
			}),
		}),
		header(HEADERS.Spell, 194163, {	-- Stonehide Leather [Rank 3]
			q(40136, {	-- Immaculate Stonehide Leather
				sourceQuest = 40135,	-- In One Piece
				qs = 129866,	-- Immaculate Stonehide Leather (QS!)
				maps = {
					AZSUNA,
					HIGHMOUNTAIN,
					STORMHEIM,
					VALSHARAH,
					SURAMAR,
				},
			}),
			q(40137, {	-- Leather for Ske'rit
				sourceQuest = 40136,	-- Immaculate Stonehide Leather
				qg = 93541,	-- Kondal Huntsworn <Skinning Trainer>
				maps = { SURAMAR },
			}),
			q(40138, {	-- Trial of the Crusader: Hides of Legend
				sourceQuest = 40137,	-- Leather for Ske'rit
				qg = 98720,	-- Ske'rit <Skinning Trainer>
			}),
			q(40139, {	-- Halls of Valor: The Hide of Fenryr
				sourceQuest = 40137,	-- Leather for Ske'rit
				qg = 98720,	-- Ske'rit <Skinning Trainer>
				maps = { 703, 704, 705 },	-- Halls of Valor
			}),
			q(40140, {	-- Ske'rit's Leather Handbook
				sourceQuests = {
					40138,	-- Trial of the Crusader: Hides of Legend
					40139	-- Halls of Valor: The Hide of Fenryr
				},
				qg = 98720,	-- Ske'rit <Skinning Trainer>
				groups = {
					r(194163),	-- Stonehide Leather [Rank 3]
				},
			}),
		}),
		header(HEADERS.Spell, 194164, {	-- Stormscale [Rank 1]
			q(40141, {	-- Stormscale Sample
				qs = 129862,	-- Stormscale Sample (QS!)
				maps = {
					AZSUNA,
					HIGHMOUNTAIN,
					STORMHEIM,
					VALSHARAH,
					SURAMAR,
				},
			}),
			q(40142, {	-- The Core of the Stormscale
				sourceQuest = 40141,	-- Stormscale Sample
				qg = 93541,	-- Kondal Huntsworn <Skinning Trainer>
				coord = { 35.8, 28.6, LEGION_DALARAN },
				groups = { r(194164) },	-- Stormscale [Rank 1]
			}),
		}),
		header(HEADERS.Spell, 194165, {	-- Stormscale [Rank 2]
			q(40143, {	-- Unfinished Treatise on the Properties of Stormscale
				sourceQuest = 40142,	-- The Core of the Stormscale
				qs = 129865,	-- Unfinished Treatise on the Properties of Stormscale (QS!)
				maps = {
					AZSUNA,
					HIGHMOUNTAIN,
					STORMHEIM,
					VALSHARAH,
					SURAMAR,
				},
			}),
			q(40144, {	-- Glielle
				sourceQuest = 40143,	-- Unfinished Treatise on the Properties of Stormscale
				qg = 93541,	-- Kondal Huntsworn <Skinning Trainer>
				coord = { 35.9, 28.5, LEGION_DALARAN },
			}),
			q(40145, {	-- Under Down
				sourceQuest = 40144,	-- Glielle
				qg = 98791,	-- Glielle <Skinning Trainer>
				coord = { 47.0, 45.2, AZSUNA },
				groups = {
					r(194165),	-- Stormscale [Rank 2]
				},
			}),
		}),
		header(HEADERS.Spell, 194166, {	-- Stormscale [Rank 3]
			q(40146, {	-- Seymour and Agnes
				sourceQuest = 40143,	-- Unfinished Treatise on the Properties of Stormscale
				qg = 93541,	-- Kondal Huntsworn <Skinning Trainer>
				coord = { 35.9, 28.5, LEGION_DALARAN },
			}),
			q(40147, {	-- Mother's Prized Knife
				sourceQuest = 40146,	-- Seymour and Agnes
				qg = 98721,	-- Seymour <Skinning Trainer>
				coord = { 45.7, 25.6, STORMHEIM },
				groups = {
					i(129910),	-- Agnes' Skinning Knife (QI!)
				},
			}),
			q(40148, {	-- Red-Eyed Revenge
				sourceQuest = 40146,	-- Seymour and Agnes
				qg = 98721,	-- Seymour <Skinning Trainer>
				coord = { 45.7, 25.6, STORMHEIM },
			}),
			q(40149, {	-- Drakol'nir Must Die
				sourceQuests = {
					40147,	-- Mother's Prized Knife
					40148	-- Seymour and Agnes
				},
				qg = 98721,	-- Seymour <Skinning Trainer>
				coord = { 45.7, 25.6, STORMHEIM },
				sym = {{ "select", "itemID", 130102 }},	-- Mother's Skinning Knife (TOY!)
			}),
			q(40151, {	-- Immaculate Stormscale
				sourceQuest = 40145,	-- Under Down
				qs = 129867,	-- Immaculate Stormscale (QS!)
				maps = {
					AZSUNA,
					HIGHMOUNTAIN,
					STORMHEIM,
					VALSHARAH,
					SURAMAR,
				},
			}),
			q(40152, {	-- Scales for Ske'rit
				sourceQuest = 40151,	-- Immaculate Stormscale
				qg = 93541,	-- Kondal Huntsworn <Skinning Trainer>
				maps = { LEGION_DALARAN },	-- TODO replace with coord
			}),
			q(40153, {	-- Return to Karazhan: Scales of Legend
				sourceQuest = 40152,	-- Scales for Ske'rit
				qg = 98720,	-- Ske'rit <Skinning Trainer>
				maps = { KARAZHAN, 474, THE_OBSIDIAN_SANCTUM },
			}),
			q(40154, {	-- Eye of Azshara: The Scales of Serpentrix
				sourceQuest = 40152,	-- Scales for Ske'rit
				qg = 98720,	-- Ske'rit <Skinning Trainer>
			}),
			q(40155, {	-- Eye of Azshara: The Scales of Serpentrix
				sourceQuests = {
					40153,	-- Return to Karazhan: Scales of Legend
					40154	-- Eye of Azshara: The Scales of Serpentrix
				},
				qg = 98720,	-- Ske'rit <Skinning Trainer>
				groups = {
					r(194166),	-- Stormscale [Rank 3]
				},
			}),
		}),
		n(103675, {	-- Felhide Gargantuan
			description = THESE_MOBS_ARE_ONLY_AVAILABLE_DURING_A_WORLD_DESCRIPTION,
			groups = {
				i(124116),	-- Felhide
				header(HEADERS.Spell, 194167, {	-- Felhide [Rank 1]
					q(40156, {	-- Felhide Sample
						qs = 129863,	-- Felhide Sample (QS!)
						maps = {
							AZSUNA,
							HIGHMOUNTAIN,
							STORMHEIM,
							VALSHARAH,
						},
						groups = {
							r(194167),	-- Felhide [Rank 1]
						},
					}),
				}),
				header(HEADERS.Spell, 194168, {	-- Felhide [Rank 2]
					q(40157, {	-- An Unseemly Task
						sourceQuest = 40156,	-- Felhide Sample
						qg = 93541,	-- Kondal Huntsworn <Skinning Trainer>
					}),
					q(40158, {	-- Darkheart Thicket: Demons Be Different
						sourceQuest = 40157,	-- An Unseemly Task
						qg = 98720,	-- Ske'rit <Skinning Trainer>
						groups = {
							r(194168),	-- Felhide [Rank 2]
						},
					}),
				}),
				header(HEADERS.Spell, 194169, {	-- Felhide [Rank 3]
					q(40159, {	-- The Emerald Nightmare: The Pestilential Hide of Nythendra
						sourceQuest = 40158,	-- Darkheart Thicket: Demons Be Different
						qg = 93541,	-- Kondal Huntsworn <Skinning Trainer>
						groups = {
							r(194169),	-- Felhide [Rank 3]
						},
					}),
				}),
			},
		}),
	}),
	expansion(EXPANSION.BFA, {
		n(ACHIEVEMENTS, {
			ach(18835, {	-- Fourth War Skinning Techniques
				timeline = { ADDED_10_1_7 },
				groups = {
					crit(61493, {	-- Cragscale
						sourceQuests = {
							56565,	-- Hanging by a Thread [A]
							56566 ,	-- Hanging by a Thread [H]
						},
						sourceQuestNumRequired = 1,
					}),
					crit(61494, {	-- Dredged Leather
						sourceQuests = {
							56562,	-- The Problem with Shrinkage [A]
							56563 ,	-- The Problem with Shrinkage [H]
						},
						sourceQuestNumRequired = 1,
					}),
					crit(61495, {	-- Bone Gathering
						sourceQuests = { 52228 },	-- Atal'Dazar: An Unbreakable Bone Needle
					}),
					crit(61496, {	-- Leather Gathering
						sourceQuests = { 52224 },	-- Ivory Handled Dagger
					}),
					crit(61497, {	-- Scale Gathering
						sourceQuests = { 52226 },	-- Turtle Soup
					}),
				},
			}),
		}),
		header(HEADERS.Spell, 257153, {	-- Bone Gathering [Rank 2]
			q(52227, {	-- Bone Needle
				description = REQUIRES_KUL_TIRAN_SKINNING_DESCRIPTION,
				provider = { "n", 136061 },	-- Camilla Darksky
				coord = { 75.8, 13.1, BORALUS },
				requireSkill = SKINNING,
				races = ALLIANCE_ONLY,
				groups = {
					r(257153),	-- Bone Gathering [Rank 2]
					i(161427),	-- Immaculate Quill (QI!)
				},
			}),
			q(52216, {	-- Hexoskeleton
				description = REQUIRES_ZANDALARI_SKINNING_DESCRIPTION,
				provider = { "n", 122699 },	-- Rana the Cutta
				coord = { 43.8, 34.7, DAZARALOR },
				requireSkill = SKINNING,
				races = HORDE_ONLY,
				groups = {
					r(257153),	-- Bone Gathering [Rank 2]
					i(161434),	-- Unbroken Makrura Carapace (QI!)
				},
			}),
		}),
		header(HEADERS.Spell, 257154, {	-- Bone Gathering [Rank 3]
			q(52228, {	-- Atal'Dazar: An Unbreakable Bone Needle
				description = REQUIRES_KUL_TIRAN_SKINNING_1F246_DESCRIPTION,
				provider = { "n", 136061 },	-- Camilla Darksky
				coord = { 75.8, 13.1, BORALUS },
				requireSkill = SKINNING,
				races = ALLIANCE_ONLY,
				groups = {
					r(257154),	-- Bone Gathering [Rank 3]
					i(161429),	-- Rezan's Bone Splinter (QI!)
				},
			}),
			q(52217, {	-- Loa Fit For A King
				description = REQUIRES_ZANDALARI_SKINNING_2E888_DESCRIPTION,
				sourceQuest = 52216,	-- Hexoskeleton
				provider = { "n", 122699 },	-- Rana the Cutta
				coord = { 43.8, 34.7, DAZARALOR },
				races = HORDE_ONLY,
				groups = {
					r(257154),	-- Bone Gathering [Rank 3]
					i(161435),	-- Rezan's Bone Splinter (QI!)
				},
			}),
		}),
		header(HEADERS.Spell, 302016, {	-- Cragscale [Rank 3]
			timeline = { ADDED_8_2_0 },
			groups = {
				q(56565, {	-- Hanging by a Thread [A]
					qs = 169767,	-- Deteriorating Cragscales (QS!)
					races = ALLIANCE_ONLY,
					groups = {
						r(302016),	-- Cragscale [Rank 3]
					},
				}),
				q(56566, {	-- Hanging by a Thread [H]
					qs = 169779,	-- Deteriorating Cragscales (QS!)
					races = HORDE_ONLY,
					groups = {
						r(302016),	-- Cragscale [Rank 3]
					},
				}),
			},
		}),
		header(HEADERS.Spell, 302011, {	-- Dredged Leather [Rank 3]
			timeline = { ADDED_8_2_0 },
			groups = {
				q(56562, {	-- The Problem with Shrinkage [A]
					qs = 169775,	-- Shriveled Leather Hide (QS!)
					races = ALLIANCE_ONLY,
					groups = {
						r(302011),	-- Dredged Leather [Rank 3]
					},
				}),
				q(56563, {	-- The Problem with Shrinkage [H]
					qs = 169772,	-- Shriveled Leather Hide (QS!)
					races = HORDE_ONLY,
					groups = {
						r(302011),	-- Dredged Leather [Rank 3]
					},
				}),
			},
		}),
		header(HEADERS.Spell, 257147, {	-- Leather Gathering [Rank 2]
			q(52223, {	-- Brinepinch
				description = REQUIRES_KUL_TIRAN_SKINNING_DESCRIPTION,
				provider = { "n", 136061 },	-- Camilla Darksky
				coord = { 75.8, 13.1, BORALUS },
				requireSkill = SKINNING,
				races = ALLIANCE_ONLY,
				groups = {
					r(257147),	-- Leather Gathering [Rank 2]
					i(161423),	-- Brinepinch's "Head" (QI!)
				},
			}),
			q(51575, {	-- Lost But Not Forgotten
				description = REQUIRES_ZANDALARI_SKINNING_DESCRIPTION,
				provider = { "n", 122699 },	-- Rana the Cutta
				coord = { 43.8, 34.7, DAZARALOR },
				requireSkill = SKINNING,
				races = HORDE_ONLY,
				groups = {
					r(257147),	-- Leather Gathering [Rank 2]
					i(161430),	-- Rana's 'Ancient Artifact' (QI!)
				},
			}),
		}),
		header(HEADERS.Spell, 257148, {	-- Leather Gathering [Rank 3]
			q(52213, {	-- Ancient Skinning Knife
				description = REQUIRES_ZANDALARI_SKINNING_TO_GET_THE_ITEM_DESCRIPTION,
				sourceQuest = 51575,	-- Lost But Not Forgotten
				qs = 161431,	-- Ancient Skinning Knife (QS!)
				races = HORDE_ONLY,
				groups = {
					r(257148),	-- Leather Gathering [Rank 3]
				},
			}),
			q(52224, {	-- Ivory Handled Dagger
				description = REQUIRES_KUL_TIRAN_SKINNING_TO_GET_THE_ITEM_DESCRIPTION,
				sourceQuest = 52223,	-- Brinepinch
				qs = 161424,	-- Ivory Handled Dagger (QS!)
				races = ALLIANCE_ONLY,
				groups = {
					r(257148),	-- Leather Gathering [Rank 3]
				},
			}),
		}),
		header(HEADERS.Spell, 257150, {	-- Scale Gathering [Rank 2]
			q(52225, {	-- In Pursuit of Fashion
				description = REQUIRES_KUL_TIRAN_SKINNING_DESCRIPTION,
				provider = { "n", 136061 },	-- Camilla Darksky
				coord = { 75.8, 13.1, BORALUS },
				requireSkill = SKINNING,
				races = ALLIANCE_ONLY,
				groups = {
					r(257150),	-- Scale Gathering [Rank 2]
					i(161425),	-- Pristine Saurlisk Skin (QI!)
				},
			}),
			q(52214, {	-- Ceremonial Vestments
				description = REQUIRES_ZANDALARI_SKINNING_DESCRIPTION,
				provider = { "n", 122699 },	-- Rana the Cutta
				coord = { 43.8, 34.7, DAZARALOR },
				requireSkill = SKINNING,
				races = HORDE_ONLY,
				groups = {
					r(257150),	-- Scale Gathering [Rank 2]
					i(161432),	-- Pristine Crocolisk Skin (QI!)
				},
			}),
		}),
		header(HEADERS.Spell, 257151, {	-- Scale Gathering [Rank 3]
			q(52226, {	-- Turtle Soup
				description = REQUIRES_KUL_TIRAN_SKINNING_1F246_DESCRIPTION,
				provider = { "n", 136061 },	-- Camilla Darksky
				coord = { 75.8, 13.1, BORALUS },
				requireSkill = SKINNING,
				races = ALLIANCE_ONLY,
				groups = {
					r(257151),	-- Scale Gathering [Rank 3]
					i(161426),	-- Sulphur Speckled Turtle Skin (QI!)
				},
			}),
			q(52215, {	-- A Thicker Thread
				description = REQUIRES_ZANDALARI_SKINNING_2E888_DESCRIPTION,
				sourceQuest = 52214,	-- Ceremonial Vestments
				provider = { "n", 122699 },	-- Rana the Cutta
				coord = { 43.8, 34.7, DAZARALOR },
				requireSkill = SKINNING,
				races = HORDE_ONLY,
				groups = {
					r(257151),	-- Scale Gathering [Rank 3]
					i(161433),	-- Thick Webbing (QI!)
				},
			}),
		}),
	}),
	expansion(EXPANSION.DF, bubbleDownSelf({ requireSkill = SKINNING }, {
		n(ACHIEVEMENTS, {
			timeline = { ADDED_10_1_7 },
			groups = {
				ach(18831, sharedData({	-- Elusive Beasts of the Dragon Isles (15)
					cost = {{"i",193906,1}},	-- Elusive Creature Bait
				},{
					crit(61435, {	-- Elusive Salamanther
						crs = { 193854 },	-- Elusive Salamanther
					}),
					crit(61437, {	-- Elusive Vorquin
						crs = { 193855 },	-- Elusive Vorquin
					}),
					crit(61438, {	-- Elusive Proto Dragon
						crs = { 193857 },	-- Elusive Proto-Dragon
					}),
					crit(61439, {	-- Elusive Thunder Lizard
						crs = { 193859 },	-- Elusive Thunder Lizard
					}),
					crit(61440, {	-- Elusive Lava Phoenix
						crs = { 193860 },	-- Elusive Lava Phoenix
					}),
					crit(61441, {	-- Elusive Magmammoth
						crs = { 193861 },	-- Elusive Magmammoth
					}),
					crit(61442, {	-- Elusive Fiery Dreadsquall
						crs = { 193862 },	-- Elusive Fiery Dreadsquall
					}),
					crit(61443, {	-- Elusive Snapdragon
						crs = { 193873 },	-- Elusive Snapdragon
					}),
					crit(61443, {	-- Elusive Rockfang
						crs = { 193881 },	-- Elusive Rockfang
					}),
					crit(61445, {	-- Elusive Feral Bakar
						crs = { 193882 },	-- Elusive Feral Bakar
					}),
					crit(61447, {	-- Elusive Hornstrider
						crs = { 193884 },	-- Elusive Hornstrider
					}),
					crit(61448, {	-- Elusive Crystalspine
						crs = { 193891 },	-- Elusive Crystalspine
					}),
					crit(61449, {	-- Elusive Bull
						crs = { 193892 },	-- Elusive Bull
					}),
					crit(61450, {	-- Elusive Stonegazer
						crs = { 193893 },	-- Elusive Stonegazer
					}),
					crit(61451, {	-- Elusive Ottuk
						crs = { 193894 },	-- Elusive Ottuk
					}),
					crit(61452, {	-- Elusive Slyvern
						crs = { 193986 },	-- Elusive Slyvern
					}),
					crit(61453, {	-- Elusive Magmammoth Bull
						crs = { 194060 },	-- Elusive Magmammoth Bull
					}),
					crit(61454, {	-- Elusive Prime Salamanther
						crs = { 194062 },	-- Elusive Prime Salamanther
					}),
					crit(61455, {	-- Elusive Prime Proto Dragon
						crs = { 194063 },	-- Elusive Prime Proto-Dragon
					}),
					crit(61456, {	-- Elusive Storm Lizard
						crs = { 194082 },	-- Elusive Storm Lizard
					}),
					crit(61457, {	-- Elusive Elder Rockfang
						crs = { 194085 },	-- Elusive Elder Rockfang
					}),
					crit(61458, {	-- Elusive Elder Slyvern
						crs = { 194102 },	-- Elusive Elder Slyvern
					}),
					crit(61459, {	-- Elusive Rimeclaw Bear
						crs = { 194103 },	-- Elusive Rimeclaw Bear
					}),
					crit(61460, {	-- Elusive Elder Armoredon
						crs = { 194105 },	-- Elusive Elder Armoredon
					}),
					crit(61461, {	-- Elusive Argali
						crs = { 202506 },	-- Elusive Argali
					}),
					crit(61462, {	-- Elusive Elder Argali
						crs = { 202510 },	-- Elusive Elder Argali
					}),
					crit(61463, {	-- Elusive Deepflayer
						crs = { 204819 },	-- Elusive Deepflayer
					}),
					crit(61464, {	-- Elusive Stoneclaw
						crs = { 204820 },	-- Elusive Stoneclaw
					}),
					crit(61465, {	-- Elusive Viper (Lava)
						crs = { 204825 },	-- Elusive Viper (Lava)
					}),
					crit(61466, {	-- Elusive Lavafang
						crs = { 204828 },	-- Elusive Lavafang
					}),
					crit(61467, {	-- Elusive Deepstrider
						crs = { 204833 },	-- Elusive Deepstrider
					}),
					crit(61468, {	-- Elusive Colossal Deepstrider
						crs = { 204834 },	-- Elusive Colossal Deepstrider
					}),
					crit(61469, {	-- Elusive Viper (Rock)
						crs = { 204837 },	-- Elusive Viper (Rock)
					}),
					crit(61470, {	-- Elusive Shalefang
						crs = { 204839 },	-- Elusive Shalefang
					}),
					crit(61471, {	-- Elusive Sulfurstrider
						crs = { 204840 },	-- Elusive Sulfurstrider
					}),
					crit(61472, {	-- Elusive Colossal Sulfurstrider
						crs = { 204841 },	-- Elusive Colossal Sulfurstrider
					}),
				})),
				achpart(18832, 18833),	-- Elusive Legend of the Dragon Isles (1)
				ach(18833, sharedData({	-- Elusive Legends of the Dragon Isles
					cost = {{"i",193906,1}},	-- Elusive Creature Bait
				},{
					crit(61473, {	-- Elusive Elder Drake
						crs = { 194489 },	-- Elusive Elder Drake
						coord = { 23.2, 33.8, THE_AZURE_SPAN },
					}),
					crit(61474, {	-- Elusive Elder Frigidpelt
						crs = { 194491 },	-- Elusive Elder Frigidpelt
						coord = { 64.7, 30.7, THE_AZURE_SPAN },
					}),
					crit(61475, {	-- Elusive Tempest Lizard
						crs = { 195465 },	-- Elusive Tempest Lizard
						coord = { 55.0, 55.2, OHNAHRAN_PLAINS },
					}),
					crit(61476, {	-- Elusive Ferocious Titanfang
						crs = { 195472 },	-- Elusive Ferocious Titanfang
						coord = { 48.2, 50.7, THALDRASZUS },
					}),
					crit(61477, {	-- Elusive Deepwater Salamanther
						crs = { 195492 },	-- Elusive Deepwater Salamanther
						coord = { 54.7, 58.8, THE_WAKING_SHORES },
					}),
					crit(61478, {	-- Elusive Proto Skyterror
						crs = { 195509 },	-- Elusive Proto Skyterror
						coord = { 44.8, 78.2, THE_WAKING_SHORES },
					}),
					crit(61479, {	-- Elusive Cliffdweller Vorquin
						crs = { 195518 },	-- Elusive Cliffdweller Vorquin
						coord = { 56.2, 70.6, THALDRASZUS },
					}),
					crit(61480, {	-- Elusive Flourishing Quillbloom
						crs = { 195541 },	-- Elusive Flourishing Quillbloom
						coord = { 24.7, 58.7, OHNAHRAN_PLAINS },
					}),
					crit(61481, {	-- Elusive Frenzied Amberfur
						crs = { 202436 },	-- Elusive Frenzied Amberfur
						coord = { 40.8, 60.7, THE_FORBIDDEN_REACH },
					}),
					crit(61482, {	-- Elusive Auric Argali
						crs = { 202441 },	-- Elusive Auric Argali
						coord = { 44.7, 40.0, THE_FORBIDDEN_REACH },
					}),
					crit(61483, {	-- Elusive Crystalscale Stonecleaver
						crs = { 204821 },	-- Elusive Crystalscale Stonecleaver
						coord = { 59.6, 39.5, ZARALEK_CAVERN },
					}),
					crit(61484, {	-- Elusive Magma Cobra
						crs = { 204831 },	-- Elusive Magma Cobra
						coord = { 43.8, 48.0, ZARALEK_CAVERN },
					}),
				})),
			},
		}),
		n(PROFESSION_NODES_HEADER, sharedData({
			cost = {{ "c", PROFESSION_KNOWLEDGE.DF.SKINNING, 1 }}
		},{
			pn(34759),	-- Bait Crafter
			pn(34757),	-- Elemental Infusion
			pn(34729),	-- Harvesting
			pn(34688),	-- Leather Mastery
			pn(34728),	-- Lure Crafter
			pn(34758),	-- Mastery
			pn(34727),	-- Meat Carver
			pn(34687),	-- Scale Mastery
			pn(34689),	-- Tanning
			pn(34726),	-- Trophy Collector
		})),
		n(QUESTS, {
			q(70363, {	-- Dragon Isles Skinning
				description = DO_NOT_SKIN_ANY_DRAGON_ISLES_CREATURES_THIS_DESCRIPTION,
				provider = { "n", 192558 },	-- Toninaar
				coord = { 76.7, 34.8, THE_WAKING_SHORES },
				lockCriteria = { 1, "spellID", 366263},	-- Dragon Isles Skinning
			}),
			q(70034, {	-- Artisan's Supply: Salamanther Scales
				provider = { "n", 192558 },	-- Toninaar
				coord = { 76.6, 34.8, THE_WAKING_SHORES },
				_drop = { "g" },
				groups = {
					objective(1, {	-- 0/3 Salamanther Scales
						cost = {{ "i", 193252, 3 }},	-- 3x Salamanther Scales
					}),
				},
			}),
			q(70259, {	-- Hidden Profession Master Skinning
				name = "Hidden Profession Master: Skinning",
				provider = { "n", 194844 },	-- Zenzi
				coord = { 73.3, 69.7, THE_WAKING_SHORES },
			}),
			q(70193, {	-- Specialized Secrets: Skinning
				sourceQuests = { 69979 },	-- A Worthy Hunt
				provider = { "n", 193110 },	-- Khadin
				coord = { 51.8, 33.0, OHNAHRAN_PLAINS },
				isRepeatable = true,
				groups = {
					objective(1, {	-- 0/1 Dragon Shard of Knowledge
						cost = {{ "i", 191784, 1 }},	-- Dragon Shard of Knowledge
					}),
					i(190456),	-- Artisan's Mettle
				},
			}),
		}),
		n(QUESTS, sharedData({
			sharedDescription = "Requires 25 Skill.",
			provider = { "n", 193846 },	-- Ralathor the Rugged
			coord = { 28.8, 60.4, VALDRAKKEN },
			maxReputation = { FACTION_ARTISANS_CONSORTIUM_DRAGON_ISLES_BRANCH, 5 },
			isWeekly = true,
			groups = {
				i(199128),	-- Skinning Field Notes
			},
		},{
			q(72158),	-- A Dense Delivery
			q(70619),	-- A Study of Leather
			q(72159),	-- Scaling Down
			q(70620),	-- Scaling Up
		})),
		filter(RECIPES, {
			description = [[~L.THESE_ARE_LEARNED_BY_SPECIALIZATION_DESCRIPTION]],
			groups = sharedData({ cost = { { "c", PROFESSION_KNOWLEDGE.DF.SKINNING, 1 } }, }, {
				r(383090),	-- Aileron Seamoth Lure
				r(383128),	-- Bottled Pheromones
				r(375787),	-- Cerulean Spinefish Lure
				r(383132),	-- Elusive Creature Bait
				r(385984),	-- Infusion: Decay
				r(385982),	-- Infusion: Earth
				r(385972),	-- Infusion: Frost
				r(385985),	-- Infusion: Titan
				r(383094),	-- Islefin Dorado Lure
				r(375731),	-- Refine Hides++
				r(375763),	-- Refine Hides+++
				r(376611),	-- Refine Leather++
				r(376612),	-- Refine Leather+++
				r(376613),	-- Refine Scales++
				r(376614),	-- Refine Scales+++
				r(375773),	-- Scalebelly Mackerel Lure
				r(375786),	-- Temporal Dragonhead Lure
				r(375782),	-- Thousandbite Piranha Lure
			}),
		}),
		n(WEEKLY_PROFESSION_KNOWLEDGE, sharedData({
			isWeekly = true,
			groups = {
				currency(PROFESSION_KNOWLEDGE.DF.SKINNING),
			},
		},{
			i(199128),	-- Skinning Field Notes
			q(74114, {	-- DF Inscription Order: Skinning
				name = "DF Inscription Order: Skinning",
				description = [[~L.REQUIRES_A_CRAFTING_ORDER_FROM_INSCRIPTION_DESCRIPTION]],
				provider = { "i", 201023 },	-- Draconic Treatise on Skinning
			}),
			q(70381, {	-- DF Weekly Skinning Knowledgepoint #1
				name = "DF Weekly Skinning Knowledgepoint #1",
				provider = { "i", 198837 },	-- Curious Hide Scraps
			}),
			q(70383, {	-- DF Weekly Skinning Knowledgepoint #2
				name = "DF Weekly Skinning Knowledgepoint #2",
				provider = { "i", 198837 },	-- Curious Hide Scraps
			}),
			q(70384, {	-- DF Weekly Skinning Knowledgepoint #3
				name = "DF Weekly Skinning Knowledgepoint #3",
				provider = { "i", 198837 },	-- Curious Hide Scraps
			}),
			q(70385, {	-- DF Weekly Skinning Knowledgepoint #4
				name = "DF Weekly Skinning Knowledgepoint #4",
				provider = { "i", 198837 },	-- Curious Hide Scraps
			}),
			q(70386, {	-- DF Weekly Skinning Knowledgepoint #5
				name = "DF Weekly Skinning Knowledgepoint #5",
				provider = { "i", 198837 },	-- Curious Hide Scraps
			}),
			q(70389, {	-- DF Weekly Skinning Knowledgepoint #6
				name = "DF Weekly Skinning Knowledgepoint #6",
				provider = { "i", 198841 },	-- Large Sample of Curious Hide
			}),
		})),
	})),
	expansion(EXPANSION.TWW, bubbleDownSelf({ requireSkill = SKINNING }, {
		n(PROFESSION_NODES_HEADER, sharedData({
			cost = {{ "c", PROFESSION_KNOWLEDGE.TWW.SKINNING, 1 }}
		},{
			pn(96828),	-- Concrete Chitin
			pn(96769),	-- Fishing Friend
			pn(96770),	-- Harvesting
			pn(96798),	-- Impressive Infuser
			pn(96800),	-- Luring
			pn(96829),	-- Luxurious Leathers
			pn(96768),	-- Meat Carver
			pn(96830),	-- Tanning
			pn(96799),	-- Trained Tracker
			pn(96767),	-- Trophy Taker
		})),
		n(QUESTS, sharedData({
			-- description = "Requires 50 Skill.",
			provider = { "n", 219083 },	-- Ginnad <Skinning Trainer>
			coord = { 54.5, 57.6, DORNOGAL },
			isWeekly = true,
			groups = {
				i(224807),	-- Algari Skinner's Notes
			},
		},{
			q(83097),	-- Cinder and Storm
			q(83100),	-- Cracking the Shell
			q(82993),	-- From Shadows
			q(83098),	-- Snap and Crackle
			q(82992),	-- Stormcharged Goods
		})),
		filter(RECIPES, {
			description = [[~L.THESE_ARE_LEARNED_BY_SPECIALIZATION_DESCRIPTION]],
			groups = sharedData({ cost = {{ "c", PROFESSION_KNOWLEDGE.TWW.SKINNING, 1 }} }, {
				r(442647),	-- Arathor Hammerfish Lure
				r(442654),	-- Beast Lure Scent
				r(442615),	-- Carve Meat
				r(442646),	-- Dornish Pike Lure
				r(442652),	-- Elusive Creature Lure
				r(442649),	-- Infusion: Crystal
				r(442650),	-- Infusion: Spores
				r(442651),	-- Infusion: Writhing
				r(442645),	-- Quiet River Bass Lure
				r(440942),	-- Refine Chitin++
				r(440943),	-- Refine Chitin+++
				r(440929),	-- Refine Hides++
				r(440934),	-- Refine Hides+++
				r(440937),	-- Refine Leather++
				r(440938),	-- Refine Leather+++
				r(442648),	-- Roaring Anglerseeker Lure
				r(440977),	-- Sharpen Your Knife
				r(442644),	-- Specular Rainbowfish Lure
				r(442655),	-- Supreme Beast Lure
			}),
		}),
		n(TREASURES, {
			o(455948, {	-- Arathi Craftsman's Spokeshave
				coord = { 42.2, 53.9, HALLOWFALL },
				questID = 83919,
				groups = {
					i(226345),	-- Arathi Craftsman's Spokeshave
				},
			}),
			o(455949, {	-- Arathi Tanning Agent
				coord = { 49.3, 62.1, HALLOWFALL },
				questID = 83918,
				groups = {
					i(226344),	-- Arathi Tanning Agent
				},
			}),
			o(455951, {	-- Artisan's Drawing Knife
				coord = { 47.3, 28.3, THE_RINGING_DEEPS },
				questID = 83916,
				groups = {
					i(226342),	-- Artisan's Drawing Knife
				},
			}),
			o(455946, {	-- Carapace Shiner
				coord = { 56.5, 55.2, AZJ_KAHET },
				questID = 83921,
				groups = {
					i(226347),	-- Carapace Shiner
				},
			}),
			o(455953, {	-- Dornogal Carving Knife
				coord = { 28.7, 51.7, DORNOGAL },
				questID = 83914,
				groups = {
					i(226340),	-- Dornogal Carving Knife
				},
			}),
			o(455952, {	-- Earthen Worker's Beam
				coord = { 60.0, 28.0, ISLE_OF_DORN },
				questID = 83915,
				groups = {
					i(226341),	-- Earthen Worker's Beams
				},
			}),
			o(455950, {	-- Fungarian's Rich Tannin
				coord = { 65.7, 61.9, THE_RINGING_DEEPS },
				questID = 83917,
				groups = {
					i(226343),	-- Fungarian's Rich Tannin
				},
			}),
			o(455947, {	-- Nerubian's Slicking Iron
				coord = { 45.5, 49.4, NERUBAR },
				questID = 83920,
				groups = {
					i(226346),	-- Nerubian's Slicking Iron
				},
			}),
		}),
		n(WEEKLY_PROFESSION_KNOWLEDGE, sharedData({
			isWeekly = true,
			groups = {
				currency(PROFESSION_KNOWLEDGE.TWW.SKINNING),
			},
		},{
			q(83734, {	-- TWW Inscription Order: Skinning
				name = "TWW Inscription Order: Skinning",
				description = [[~L.REQUIRES_A_CRAFTING_ORDER_FROM_INSCRIPTION_DESCRIPTION]],
				provider = { "i", 222649 },	-- Algari Treatise on Skinning
			}),
			q(81459, {	-- TWW Weekly Skinning Knowledgepoint #1
				name = "TWW Weekly Skinning Knowledgepoint #1",
				provider = { "i", 224780 },	-- Toughened Thunderous Hide
			}),
			q(81460, {	-- TWW Weekly Skinning Knowledgepoint #2
				name = "TWW Weekly Skinning Knowledgepoint #2",
				provider = { "i", 224780 },	-- Toughened Thunderous Hide
			}),
			q(81461, {	-- TWW Weekly Skinning Knowledgepoint #3
				name = "TWW Weekly Skinning Knowledgepoint #3",
				provider = { "i", 224780 },	-- Toughened Thunderous Hide
			}),
			q(81462, {	-- TWW Weekly Skinning Knowledgepoint #4
				name = "TWW Weekly Skinning Knowledgepoint #4",
				provider = { "i", 224780 },	-- Toughened Thunderous Hide
			}),
			q(81463, {	-- TWW Weekly Skinning Knowledgepoint #5
				name = "TWW Weekly Skinning Knowledgepoint #5",
				provider = { "i", 224780 },	-- Toughened Thunderous Hide
			}),
			q(81464, {	-- TWW Weekly Skinning Knowledgepoint #6
				name = "TWW Weekly Skinning Knowledgepoint #6",
				provider = { "i", 224781 },	-- Abyssal Fur
			}),
		})),
	})),
	expansion(EXPANSION.MID, {
		n(ACHIEVEMENTS, {
			ach(42790, {	-- Skinning at Midnight
				i(264173),	-- Midnight Skinner's Shop Sign (DECOR!)
			}),
			ach(62249),	-- Skinning-on-Demand
			ach(62252, {	-- Dedicated to the Craft: Skinning
				-- Meta Achievement
				sym = {{"meta_achievement",
					42790,	-- Skinning at Midnight
					62249,	-- Skinning-on-Demand
				}},
				groups = {
					title(752),	-- Thalassian Skinner <Name>
				},
			}),
		}),
		n(PROFESSION_NODES_HEADER, sharedData({
			cost = {{ "c", PROFESSION_KNOWLEDGE.MID.SKINNING, 1 }}
		},{
			pn(106058),	-- Careful Carving
			pn(106117),	-- Component Collector
			pn(106056),	-- Dedicated Diffuser
			pn(106059),	-- Gainful Gathering
			pn(106088),	-- Lasting Leather
			pn(106118),	-- Majestic Materials
			pn(106087),	-- Superb Scales
			pn(106119),	-- Talented Tracker
			pn(106089),	-- Thorough Tanning
			pn(106057),	-- Trophy Taker
		})),
		n(QUESTS, sharedData({
			-- description = "Requires 50 Skill.",
			provider = { "n", 243527 },	-- Tyn <Skinning Trainer>
			coord = { 43.2, 55.6, MAP.MIDNIGHT.SILVERMOON_CITY },
			isWeekly = true,
			groups = {
				i(263461),	-- Thalassian Skinner's Notes
			},
		},{
			q(93713),	-- Essential Materials
			q(93714),	-- Minor Scales
			q(93712),	-- Style and Skill
			q(93710),	-- Tempered in Darkness
			q(93711),	-- The Chill of the Void
		})),
		filter(RECIPES, {
			description = [[~L.THESE_ARE_LEARNED_BY_SPECIALIZATION_DESCRIPTION]],
			groups = sharedData({ cost = {{ "c", PROFESSION_KNOWLEDGE.MID.SKINNING, 1 }} }, {
				r(1226037),	-- Carve Meat
				r(1225948),	-- Grand Beast Lure
				r(1225939),	-- Lightbloom Diffuser
				r(1225943),	-- Majestic Eversong Lure
				r(1225945),	-- Majestic Harandar Lure
				r(1225946),	-- Majestic Voidstorm Lure
				r(1225944),	-- Majestic Zul'Aman Lure
				r(1225940),	-- Primal Diffuser
				r(1223388),	-- Sharpen Your Knife
				r(1225942),	-- Void Diffuser
				r(1225941),	-- Wild Diffuser
			}),
		}),
		n(TREASURES, {
			o(525891, {	-- Amani Skinning Knife
				coord = { 33.1, 79.1, MAP.MIDNIGHT.ZULAMAN },
				questID = 89172,
				groups = { i(238634) },	-- Amani Skinning Knife
			}),
			o(525893, {	-- Amani Tanning Oil
				coord = { 40.4, 36.0, MAP.MIDNIGHT.ZULAMAN },
				questID = 89170,
				groups = { i(238632) },	-- Amani Tanning Oil
			}),
			o(525896, {	-- Cadre Skinning Knife
				coord = { 44.9, 45.2, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
				questID = 89167,
				groups = { i(238629) },	-- Cadre Skinning Knife
			}),
			o(525897, {	-- Lightbloom Afflicted Hide
				coord = { 76.0, 51.1, MAP.MIDNIGHT.HARANDAR },
				questID = 89166,
				groups = { i(238628) },	-- Lightbloom-Afflicted Hide
			}),
			o(525895, {	-- Primal Hide
				coord = { 69.5, 49.2, MAP.MIDNIGHT.HARANDAR },
				questID = 89168,
				groups = { i(238630) },	-- Primal Hide
			}),
			o(525892, {	-- Sin'dorei Tanning Oil
				coord = { 43.2, 55.7, MAP.MIDNIGHT.SILVERMOON_CITY },
				questID = 89171,
				groups = { i(238633) },	-- Sin'dorei Tanning Oil
			}),
			o(525890, {	-- Thalassian Skinning Knife
				coord = { 48.4, 76.3, MAP.MIDNIGHT.EVERSONG_WOODS },
				questID = 89173,
				groups = { i(238635) },	-- Thalassian Skinning Knife
			}),
			o(525894, {	-- Voidstorm Leather Sample
				coord = { 45.5, 42.4, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
				questID = 89169,
				groups = { i(238631) },	-- Voidstorm Leather Sample
			}),
		}),
		n(WEEKLY_PROFESSION_KNOWLEDGE, sharedData({
			isWeekly = true,
			groups = {
				currency(PROFESSION_KNOWLEDGE.MID.SKINNING),
			},
		},{
			q(95136, {	-- MID Inscription Order: Skinning
				name = "MID Inscription Order: Skinning",
				description = [[~L.REQUIRES_A_CRAFTING_ORDER_FROM_INSCRIPTION_DESCRIPTION]],
				provider = { "i", 245828 },	-- Thalassian Treatise on Skinning
			}),
			q(88534, {	-- MID Weekly Skinning Knowledgepoint #1
				name = "MID Weekly Skinning Knowledgepoint #1",
				provider = { "i", 238625 },	-- Fine Void-Tempered Hide
			}),
			q(88549, {	-- MID Weekly Skinning Knowledgepoint #2
				name = "MID Weekly Skinning Knowledgepoint #2",
				provider = { "i", 238625 },	-- Fine Void-Tempered Hide
			}),
			q(88537, {	-- MID Weekly Skinning Knowledgepoint #3
				name = "MID Weekly Skinning Knowledgepoint #3",
				provider = { "i", 238625 },	-- Fine Void-Tempered Hide
			}),
			q(88536, {	-- MID Weekly Skinning Knowledgepoint #4
				name = "MID Weekly Skinning Knowledgepoint #4",
				provider = { "i", 238625 },	-- Fine Void-Tempered Hide
			}),
			q(88530, {	-- MID Weekly Skinning Knowledgepoint #5
				name = "MID Weekly Skinning Knowledgepoint #5",
				provider = { "i", 238625 },	-- Fine Void-Tempered Hide
			}),
			q(88529, {	-- MID Weekly Skinning Knowledgepoint #6
				name = "MID Weekly Skinning Knowledgepoint #6",
				provider = { "i", 238626 },	-- Mana-Infused Bone
			}),
		})),
	}),
})));
