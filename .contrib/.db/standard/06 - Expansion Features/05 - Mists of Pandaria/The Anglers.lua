-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local THE_ANGLERS_ARE_A_GROUP_OF_PANDAREN_FISHERMEN_DESCRIPTION = createLocalizationString({
	readable = "The Anglers are a group of Pandaren fishermen that hope to feed their people and grow t...",
	constant = "THE_ANGLERS_ARE_A_GROUP_OF_PANDAREN_FISHERMEN_DESCRIPTION",
	export = true,
	text = {
		en = "The Anglers are a group of Pandaren fishermen that hope to feed their people and grow their knowledge of fishing.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "垂钓翁是一群熊猫人渔夫，他们希望能养活自己的族人，并不断提升钓鱼知识。",
		-- TODO: tw = "",
	},
});
local FOUND_WHILE_FISHING_IN_ANY_INLAND_BODY_OF_DESCRIPTION = createLocalizationString({
	readable = "Found while fishing in any inland body of water on Pandaria.",
	constant = "FOUND_WHILE_FISHING_IN_ANY_INLAND_BODY_OF_DESCRIPTION",
	export = true,
	text = {
		en = "Found while fishing in any inland body of water on Pandaria.\n\n",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在潘达利亚任意内陆水域钓鱼时获得。\n\n",
		-- TODO: tw = "",
	},
});
local FOUND_WHILE_FISHING_IN_ANY_INLAND_BODY_OF_A9A8A_DESCRIPTION = createLocalizationString({
	readable = "Found while fishing in any inland body of water on Pandaria.",
	constant = "FOUND_WHILE_FISHING_IN_ANY_INLAND_BODY_OF_A9A8A_DESCRIPTION",
	export = true,
	text = {
		en = "Found while fishing in any inland body of water on Pandaria.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在潘达利亚任意内陆水域钓鱼时获得。",
		-- TODO: tw = "",
	},
});
local FOUND_WHILE_FISHING_IN_INLAND_WATER_NEAR_SHA_DESCRIPTION = createLocalizationString({
	readable = "Found while fishing in inland water near Sha-touched land.",
	constant = "FOUND_WHILE_FISHING_IN_INLAND_WATER_NEAR_SHA_DESCRIPTION",
	export = true,
	text = {
		en = "Found while fishing in inland water near Sha-touched land.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在煞能侵蚀的陆地附近的内陆水域钓鱼时获得。",
		-- TODO: tw = "",
	},
});
local FISHED_OUT_OF_THE_DAILY_PANDARIA_FISHING_HOLES_DESCRIPTION = createLocalizationString({
	readable = "Fished out of the daily Pandaria fishing holes.",
	constant = "FISHED_OUT_OF_THE_DAILY_PANDARIA_FISHING_HOLES_DESCRIPTION",
	export = true,
	text = {
		en = "Fished out of the daily Pandaria fishing holes.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "从潘达利亚的日常钓鱼点钓获。",
		-- TODO: tw = "",
	},
});

root(ROOTS.ExpansionFeatures, applyclassicphase(MOP_PHASE_ONE, expansion(EXPANSION.MOP, {
	header(HEADERS.Faction, FACTION_THE_ANGLERS, {
		description = THE_ANGLERS_ARE_A_GROUP_OF_PANDAREN_FISHERMEN_DESCRIPTION,
		maps = { KRASARANG_WILDS },
		icon = 643874,
		lvl = lvlsquish(85, 85, 10),
		groups = {
			n(ACHIEVEMENTS, {
				ach(7274, {	-- Learning from the Best
					i(86596),	-- Nat's Fishing Chair (TOY!)
				}),
				ach(7614),	-- Locking Down the Docks (automated)
				ach(6547),	-- The Anglers
			}),
			n(FACTIONS, {
				faction(FACTION_THE_ANGLERS, {	-- The Anglers
					icon = 643874,
				}),
				faction(FACTION_NAT_PAGLE, {	-- Nat Pagle
					provider = { "n", 63721 },	-- Nat Pagle <The Anglers Quartermaster>
					coord = { 68.4, 43.5, KRASARANG_WILDS },
					icon = 88710,
				}),
			}),
			n(QUESTS, {	-- Daily Quests
				q(30613, {	-- Armored Carp
					qg = 60135,	-- Trawler Yotimo
					coord = { 70.9, 39.0, KRASARANG_WILDS },
					requireSkill = FISHING,
					isDaily = true,
					qi = 80403,	-- Angler's Fishing Spear (PQI!)
					groups = {
						objective(1, {	-- 0/5 Armored Carp
							provider = { "i", 80437 },	-- Armored Carp
							coord = { 68.4, 47.8, KRASARANG_WILDS },
							cr = 59936,	-- Armored Carp
						}),
					},
				}),
				q(30754, {	-- Bright Bait
					qg = 60674,	-- John "Big Hook" Marsock
					coord = { 71.6, 40.0, KRASARANG_WILDS },
					requireSkill = FISHING,
					isDaily = true,
					groups = {
						objective(1, {	-- 0/7 Suncrawler
							provider = { "i", 81116 },	-- Suncrawler
						}),
					},
				}),
				q(30588, {	-- Fishing for a Bruising
					qg = 59586,	-- Angler Shen
					coord = { 70.8, 40.1, KRASARANG_WILDS },
					requireSkill = FISHING,
					isDaily = true,
					groups = {
						objective(1, {	-- 0/8 Riverblade Raider slain
							provider = { "n", 59714 },	-- Riverblade Raider
							coord = { 63.0, 40.4, KRASARANG_WILDS },
						}),
					},
				}),
				q(30658, {	-- Huff & Puff
					qg = 60135,	-- Trawler Yotimo
					coord = { 70.9, 39.0, KRASARANG_WILDS },
					requireSkill = FISHING,
					isDaily = true,
					qi = 80403,	-- Angler's Fishing Spear (PQI!)
					groups = {
						objective(1, {	-- 0/5 Prickly Puffer Spine
							provider = { "i", 80529 },	-- Prickly Puffer Spine
							coord = { 51.0, 60.6, KRASARANG_WILDS },
							cr = 60037,	-- Prickly Puffer
						}),
					},
				}),
				q(30586, {	-- Jagged Abalone
					qg = 59584,	-- Fisherman Haito
					coord = { 71.2, 41.9, KRASARANG_WILDS },
					requireSkill = FISHING,
					isDaily = true,
					groups = {
						objective(1, {	-- 0/9 Jagged Abalone Meat
							providers = {
								{ "i", 80277 },	-- Jagged Abalone Meat
								{ "o", 211118 },	-- Jagged Abalone
							},
							coords = {
								{ 68.4, 40.1, KRASARANG_WILDS },
								{ 68.9, 36.4, KRASARANG_WILDS },
								{ 69.4, 37.9, KRASARANG_WILDS },
								{ 69.5, 39.5, KRASARANG_WILDS },
								{ 70.1, 41.1, KRASARANG_WILDS },
								{ 70.5, 36.4, KRASARANG_WILDS },
								{ 70.6, 38.8, KRASARANG_WILDS },
								{ 71.6, 36.5, KRASARANG_WILDS },
								{ 71.7, 39.4, KRASARANG_WILDS },
								{ 71.7, 40.5, KRASARANG_WILDS },
							},
						}),
					},
				}),
				q(30753, {	-- Jumping the Shark
					qg = 60674,	-- John "Big Hook" Marsock
					coord = { 71.6, 40.0, KRASARANG_WILDS },
					requireSkill = FISHING,
					isDaily = true,
					groups = {
						objective(1, {	-- 0/1 Frenzied Reef Shark slain
							provider = { "n", 60408 },	-- Frenzied Reef Shark
							coord = { 68.2, 43.2, KRASARANG_WILDS },
						}),
					},
				}),
				q(30678, {	-- Like Bombing Fish In A Barrel
					qg = 60136,	-- Fiznix
					coord = { 70.8, 41.3, KRASARANG_WILDS },
					requireSkill = FISHING,
					isDaily = true,
					qi = 80599,	-- Goblin Fishing Bomb (PQI!)
					groups = {
						objective(1, {	-- 0/3 Stinger
							provider = { "i", 80600 },	-- Stinger
							coord = { 61.0, 50.2, KRASARANG_WILDS },
							cr = 60278,	-- Sting Ray
						}),
					},
				}),
				q(30763, {	-- Piranha!
					qg = 60675,	-- Fo Fook
					coord = { 70.5, 37.5, KRASARANG_WILDS },
					requireSkill = FISHING,
					isDaily = true,
					groups = {
						objective(1, {	-- 0/5 Wolf Piranha
							provider = { "i", 81122 },	-- Wolf Piranha
						}),
					},
				}),
				q(30698, {	-- Scavenger Hunt
					qg = 60136,	-- Fiznix
					coord = { 70.8, 41.3, KRASARANG_WILDS },
					requireSkill = FISHING,
					isDaily = true,
					groups = {
						objective(1, {	-- 0/15 Rusty Shipwreck Debris
							providers = {
								{ "i", 80830 },	-- Rusty Shipwreck Debris
								{ "o", 214547 },	-- Shipwreck Debris
							},
							coords = {
								{ 56.4, 53.9, KRASARANG_WILDS },
								{ 63.3, 48.7, KRASARANG_WILDS },
							},
						}),
					},
				}),
				q(30584, {	-- Shocking!
					qg = 59584,	-- Fisherman Haito
					coord = { 71.2, 41.8, KRASARANG_WILDS },
					requireSkill = FISHING,
					isDaily = true,
					groups = {
						objective(1, {	-- 0/7 Dojani Eel
							provider = { "i", 80260 },	-- Dojani Eel
						}),
						i(81175),	-- Crispy Dojani Eel
					},
				}),
				q(30700, {	-- Snapclaw
					qg = 59586,	-- Angler Shen
					coord = { 70.8, 40.2, KRASARANG_WILDS },
					requireSkill = FISHING,
					isDaily = true,
					groups = {
						objective(1, {	-- 0/1 Snapclaw's Claw
							provider = { "i", 80831 },	-- Snapclaw's Claw
							coord = { 73.6, 38.2, KRASARANG_WILDS },
							cr = 60401,	-- Snapclaw
						}),
					},
				}),
				q(30701, {	-- Viseclaw Soup
					qg = 60675,	-- Fo Fook
					coord = { 70.5, 37.5, KRASARANG_WILDS },
					requireSkill = FISHING,
					isDaily = true,
					groups = {
						objective(1, {	-- 0/16 Viseclaw Fisher Eye
							provider = { "i", 80832 },	-- Viseclaw Fisher Eye
							crs = {
								58880,	-- Viseclaw Fisher
								58881,	-- Viseclaw Scuttler
								61090,	-- Viseclaw Fry
								61091,	-- Elder Viseclaw
								66748,	-- Venerable Viseclaw
							},
						}),
					},
				}),
				q(30585, {	-- What Lurks Below
					qg = 60673,	-- Elder Fisherman Rassan
					coord = { 71.7, 38.7, KRASARANG_WILDS },
					requireSkill = FISHING,
					isDaily = true,
					groups = {
						objective(1, {	-- 0/1 Narjon the Gulper slain
							provider = { "n", 59689 },	-- Narjon the Gulper
							coord = { 34.2, 31.6, KRASARANG_WILDS },
						}),
						objective(2, {	-- 0/1 Beloved Ring
							provider = { "i", 80262 },	-- Beloved Ring
							coord = { 34.2, 31.6, KRASARANG_WILDS },
							cr = 59689,	-- Narjon the Gulper
						}),
					},
				}),
				q(30598, {	-- Who Knew Fish Liked Eggs?
					qg = 60673,	-- Elder Fisherman Rassan
					coord = { 71.6, 38.6, KRASARANG_WILDS },
					requireSkill = FISHING,
					isDaily = true,
					groups = {
						objective(2, {	-- 0/1 Silver Goby
							providers = {
								{ "i", 80310 },	-- Silver Goby
								{ "o", 211169 },	-- Crane Yolk Pool
							},
						}),
						objective(3, {	-- 0/1 Pristine Crane Egg
							provider = { "i", 80303 },	-- Pristine Crane Egg
							crs = {
								59765,	-- Boar
								79344,	-- Boar Armored
							},
						}),
					},
				}),
			}),
			n(QUESTS, {	-- Nat Pagle Repeatable Quests
				q(31664, {	-- An Angler's Quest
					qs = 88563,	-- Nat's Fishing Journal (QS!)
					collectible = false,
					repeatable = true,
					groups = {
						objective(1, {	-- 0/1 Read Nat's Journal
							provider = { "i", 88604 },	-- Nat's Fishing Journal
						}),
					},
				}),
				q(31443, {	-- Flying Tiger Gourami
					description = FOUND_WHILE_FISHING_IN_ANY_INLAND_BODY_OF_DESCRIPTION,
					qs = 86542,	-- Flying Tiger Gourami (QS!)
					requireSkill = FISHING,
					isDaily = true,
					groups = {
						objective(1, {	-- 0/1 Flying Tiger Gourami
							providers = {
								{ "i", 86542 },	-- Flying Tiger Gourami
								{ "o", 212171 },	-- Jade Lungfish School
								{ "o", 218629 },	-- Glowing Jade Lungfish
								{ "o", 218630 },	-- Large Pool of Glowing Jade Lungfish
							},
							coords = {
								{ 22.9, 33.3, THE_JADE_FOREST },
								{ 50.7, 21.3, THE_JADE_FOREST },
							},
							cr = 70323,	-- Krakkanon
						}),
					},
				}),
				q(31446, {	-- Mimic Octopus
					description = FOUND_WHILE_FISHING_IN_ANY_INLAND_BODY_OF_A9A8A_DESCRIPTION,
					qs = 86545,	-- Mimic Octopus (QS!)
					requireSkill = FISHING,
					isDaily = true,
					groups = {
						objective(1, {	-- 0/1 Mimic Octopus
							providers = {
								{ "i", 86545 },	-- Mimic Octopus
								{ "o", 212169 },	-- Giant Mantis Shrimp Swarm
								{ "o", 212174 },	-- Reef Octopus Swarm
								{ "o", 218539 },	-- Large Swarm of Migrated Reef Octopus
							},
							coords = {
								{ 38.2, 77.0, THE_JADE_FOREST },
								{ 56.0, 20.3, THE_JADE_FOREST },
							},
							cr = 70323,	-- Krakkanon
						}),
					},
				}),
				q(31444, {	-- Spinefish Alpha
					description = FOUND_WHILE_FISHING_IN_INLAND_WATER_NEAR_SHA_DESCRIPTION,
					qs = 86544,	-- Spinefish Alpha (QS!)
					requireSkill = FISHING,
					isDaily = true,
					groups = {
						objective(1, {	-- 0/1 Spinefish Alpha
							providers = {
								{ "i", 86544 },	-- Spinefish Alpha
								{ "o", 212177 },	-- Spinefish School
								{ "o", 218650 },	-- Sha-Touched Spinefish
								{ "o", 218651 },	-- Large Pool of Sha-Touched Spinefish
							},
							coords = {
								{ 41.4, 84.8, KUN_LAI_SUMMIT },
								{ 69.3, 85.4, KUN_LAI_SUMMIT },
								{ 70.7, 85.6, KUN_LAI_SUMMIT },
							},
							cr = 70323,	-- Krakkanon
						}),
					},
				}),
			}),
			n(RARES, {
				n(70323, {	-- Krakkanon
					description = FISHED_OUT_OF_THE_DAILY_PANDARIA_FISHING_HOLES_DESCRIPTION,
					coords = {
						{ 26.4, 16.0, DREAD_WASTES },
						{ 33.2, 33.2, KRASARANG_WILDS },
						{ 34.2, 44.2, KUN_LAI_SUMMIT },
						{ 73.4, 86.4, KUN_LAI_SUMMIT },
						{ 50.8, 20.8, THE_JADE_FOREST },
						{ 55.8, 21.4, THE_JADE_FOREST },
						{ 47.6, 54.8, TIMELESS_ISLE },
						{ 35.6, 53.0, TOWNLONG_STEPPES },
						{ 37.2, 70.6, VALLEY_OF_THE_FOUR_WINDS },
					},
					groups = {
						i(88563),	-- Nat's Fishing Journal
					},
				}),
			}),
			n(VENDORS, {
				n(63721, {	-- Nat Pagle <The Anglers Quartermaster>
					coord = { 68.4, 43.5, KRASARANG_WILDS },
					groups = appendGroups(MOP_FISHING, {
						i(86596, {	-- Nat's Fishing Chair (TOY!)
							minReputation = { FACTION_NAT_PAGLE, 6 },	-- Nat Pagle, Best Friend.
						}),
						i(88710, {	-- Nat's Hat
							minReputation = { FACTION_NAT_PAGLE, 6 },	-- Nat Pagle, Best Friend.
						}),
					}, bubbleDownClassicRep(FACTION_THE_ANGLERS, {
						{		-- Neutral
							i(168416, {	-- Anglers' Water Striders
								timeline = { ADDED_8_2_0 },
							}),
						}, {	-- Friendly
							i(85505),	-- Recipe: Krasarang Fritters (RECIPE!)
							i(85502),	-- Recipe: Viseclaw Soup (RECIPE!)
						}, {	-- Honored
							i(84660),	-- Pandaren Fishing Pole
							i(85447),	-- Tiny Goldfish (PET!)
						}, {	-- Revered
							i(85500, {	-- Angler's Fishing Raft (TOY!)
								cost = 8500000,	-- 850g
							}),
							i(107950, {	-- Bipsi's Bobbing Berg
								classes = { MAGE },
								cost = 10000000,	-- 1,000g
							}),
							i(84661),	-- Dragon Fishing Pole
							i(93225),	-- Grand Commendation of the Anglers
							i(88535, {	-- Sharpened Tuskarr Pole
								cost = 12750000,	-- 1,275g
							}),
						}, {	-- Exalted
							i(89401),	-- Anglers Tabard
							i(81354, {	-- Azure Water Strider (MOUNT!)
								cost = 9500000,	-- 950g
							}),
						},
					})),
				}),
			}),
		},
	}),
})));

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.MOP, {
	header(HEADERS.Faction, FACTION_THE_ANGLERS, {
		n(QUESTS, {
			q(31371),	-- Tracking Event: Player Has Completed One Anglers Daily
		}),
	}),
}));
