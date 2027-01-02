-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local LOOK_FOR_GLOWING_OBJECTS_ON_THE_FLOOR_DURING_DESCRIPTION = createLocalizationString({
	readable = "Look for glowing objects on the floor during Research World Quests, or find them at The...",
	constant = "LOOK_FOR_GLOWING_OBJECTS_ON_THE_FLOOR_DURING_DESCRIPTION",
	export = true,
	text = {
		en = "Look for glowing objects on the floor during Research World Quests, or find them at The Big Dig when someone has the relevant task.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在研究世界任务期间留意地面上的发光物体，或者在有人接到相关任务时前往大挖掘处寻找。",
		-- TODO: tw = "",
	},
});
local EACH_RELATED_RESEARCH_WORLD_QUEST_NEEDS_TO_BE_DESCRIPTION = createLocalizationString({
	readable = "Each related Research World Quest needs to be completed 3 times to get credit for one c...",
	constant = "EACH_RELATED_RESEARCH_WORLD_QUEST_NEEDS_TO_BE_DESCRIPTION",
	export = true,
	text = {
		en = "Each related Research World Quest needs to be completed 3 times to get credit for one criteria.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "每个相关的研究世界任务都需要完成3次，才能计入其中一项条件。",
		-- TODO: tw = "",
	},
});
local CAN_BE_FOUND_DURING_EXCAVATION_WORLD_QUESTS_LOOK_DESCRIPTION = createLocalizationString({
	readable = "Can be found during Excavation World Quests, look for a rock near dirt piles or geysers.",
	constant = "CAN_BE_FOUND_DURING_EXCAVATION_WORLD_QUESTS_LOOK_DESCRIPTION",
	export = true,
	text = {
		en = "Can be found during Excavation World Quests, look for a rock near dirt piles or geysers.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可在挖掘世界任务期间找到，留意土堆或间歇泉附近的一块石头。",
		-- TODO: tw = "",
	},
});
local WITH_KAIANA_FOLLOWING_YOU_USE_THE_EXTRA_ACTION_DESCRIPTION = createLocalizationString({
	readable = "With Kaiana following you, use the extra action button near the Clue Seekers. You can...",
	constant = "WITH_KAIANA_FOLLOWING_YOU_USE_THE_EXTRA_ACTION_DESCRIPTION",
	export = true,
	text = {
		en = "With Kaiana following you, use the extra action button near the Clue Seekers. You can also click a Juicy Clue. Clicking one of the objects summons an Information-Stuffed Clue to kill.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在凯亚娜跟随你时，在线索探寻者附近使用额外动作按钮。你也可以点击多汁的线索。点击其中一个物体将召唤出一个塞满信息的线索，将其击杀。",
		-- TODO: tw = "",
	},
});

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.DF, {
	header(HEADERS.Faction, FACTION_AZEROTHIAN_ARCHIVES, {
		timeline = { ADDED_10_2_5 },
		maps = {
			THE_AZURE_SPAN,
			THALDRASZUS,
			2262,	-- Traitor's Rest
		},
		groups = {
			faction(FACTION_AZEROTHIAN_ARCHIVES, {
				icon = 441139,
			}),
			n(ACHIEVEMENTS, {
				ach(19790, {	-- The Archives Called, You Answered
					sym = {{"meta_achievement",
						19685,	-- Tenured Archivist
						19786,	-- When a Rock is Just a Rock
						19791,	-- Goggle Wobble
						19787,	-- Clued In
						19789,	-- Relic Rescuer
						19788,	-- Tome Comber
						19793,	-- Finally At Rest
						19792,	-- Just One More Thing
					}},
					groups = { title(536) },	-- Isles Archivist
				}),
				ach(19787, {	-- Clued In
					description = LOOK_FOR_GLOWING_OBJECTS_ON_THE_FLOOR_DURING_DESCRIPTION,
					providers = {
						{ "n", 210079 },	-- Information-Stuffed Clue
						{ "n", 206816 },	-- Information-Stuffed Clue
						{ "n", 208938 },	-- Information-Stuffed Clue
						{ "n", 207983 },	-- Information-Stuffed Clue
						{ "n", 208082 },	-- Information-Stuffed Clue
						{ "n", 208105 },	-- Information-Stuffed Clue
						{ "n", 208132 },	-- Information-Stuffed Clue
						{ "n", 208766 },	-- Information-Stuffed Clue
					},
				}),
				ach(19793, {	-- Finally At Rest
					i(213134),	-- Hap'he (PET!)
				}),
				ach(19791, {	-- Goggle Wobble
					crit(65404, {	-- Zenata danced with at Igira's Watch
						coord = { 38.1, 49.8, ZARALEK_CAVERN },
						provider = { "n", 207763 },	-- Zenata
						_quests = { 78820 },	-- Technoscrying: The Mysteries of Igira's Watch
						_noautomation = true,	-- points to a fake NPC
					}),
					crit(65405, {	-- Zenata danced with at Dragonskull Island
						coord = { 77.1, 38.4, THE_FORBIDDEN_REACH },
						provider = { "n", 207311 },	-- Zenata
						_quests = { 78931 },	-- Technoscrying: The Mysteries of Dragonskull Island
						_noautomation = true,	-- points to a fake NPC
					}),
					crit(65406, {	-- Zenata danced with at Concord Observatory
						coord = { 56.3, 43.9, THE_WAKING_SHORES },
						provider = { "n", 204835 },	-- Zenata
						_quests = { 78616 },	-- Technoscrying: The Mysteries of the Concord Observatory
						_noautomation = true,	-- points to a fake NPC
					}),
				}),
				ach(19792, {	-- Just One More Thing
					description = EACH_RELATED_RESEARCH_WORLD_QUEST_NEEDS_TO_BE_DESCRIPTION,
					groups = {
						i(213133),	-- Reese (PET!)
						crit(65408, {	-- Lost Atheneum
							-- coord = {},
						}),
						crit(65409, {	-- The Riverbed
							coord = { 69.0, 34.3, OHNAHRAN_PLAINS },
						}),
						crit(65410, {	-- Igira's Watch
							_quests = { 76734 },	-- Research: Djaradin of Zaralek Cavern
						}),
						crit(65411, {	-- Gaze of Neltharion
							coord = { 47.6, 48.6, ZARALEK_CAVERN },
						}),
						crit(65412, {	-- Concord Observatory
							-- coord = {},
						}),
						crit(65413, {	-- Winglord's Perch
							-- coord = {},
						}),
					},
				}),
				ach(19789),	-- Relic Rescuer
				ach(19685, {	-- Tenured Archivist
					minReputation = { FACTION_AZEROTHIAN_ARCHIVES, 5 },
				}),
				ach(19788),	-- Tome Comber
				ach(19786, {	-- When a Rock is Just a Rock
					description = CAN_BE_FOUND_DURING_EXCAVATION_WORLD_QUESTS_LOOK_DESCRIPTION
				}),
			}),
			n(DROPS, {
				i(213185, { sym = {{ "select", "npcID", 208029 },{"pop"}} }),	-- Dusty Centaur Tome
				i(213175, { sym = {{ "select", "npcID", 208029 },{"pop"}} }),	-- Dusty Djaradin Tome
				i(213188, { sym = {{ "select", "npcID", 208029 },{"pop"}} }),	-- Dusty Dracthyr Tome
				i(213187, { sym = {{ "select", "npcID", 208029 },{"pop"}} }),	-- Dusty Drakonid Tome
				i(213186, { sym = {{ "select", "npcID", 208029 },{"pop"}} }),	-- Dusty Niffen Tome
				i(213190, { sym = {{ "select", "npcID", 208029 },{"pop"}} }),	-- Preserved Djaradin Tome
				i(213189, { sym = {{ "select", "npcID", 208029 },{"pop"}} }),	-- Preserved Dragonkin Tome
				i(213176, { sym = {{ "select", "npcID", 208029 },{"pop"}} }),	-- Preserved Isles Tome
				i(213177, { sym = {{ "select", "npcID", 208029 },{"pop"}} }),	-- Immaculate Tome
				---
				i(213389),	-- Ancient Centaur Diary
				i(213025),	-- Ancient Djaradin Bolt
				i(213020),	-- Ancient Drakonid Shovel
				i(213024),	-- Bloody Djaradin Mug
				i(213200),	-- Book of Horoscopes
				i(213365),	-- Carved Cave Crystal
				i(213215),	-- Carved Votive Stone
				i(213021),	-- Corked Drakonid Vial
				i(213359),	-- Cracked Drakonid Staff
				i(212687),	-- Crude Toy Ducky
				i(213357),	-- Crystal Scrying Bowl
				i(212978),	-- Dragon Painter's Palette
				i(213022),	-- Drakonid Blacksmith Hammer
				i(212976),	-- Drakonid Duck Carving
				i(212977),	-- Drakonid Sign Placard
				i(213183),	-- Makeshift Beaded Bracelet
				i(213429),	-- Meticulous Archivist's Appendix
				i(213023),	-- Oil-Drenched Djaradin Torch
				i(205223),	-- Ornamented Centaur Axe
				i(213382),	-- Partial Centaur Hunting Map
				i(212782),	-- Poorly Preserved Relic
				i(213208),	-- Pot of Pickled Ancheevies
				i(212650),	-- Pot of Tattooing Ink
				i(213204),	-- Ruby-Studded Locket
				i(212773),	-- Rusted Locket
				i(213375),	-- Satchel of Buried Valuables
				i(213192),	-- Scratched-Out List of Names
				i(212762),	-- Tarnished Horn Signet
				i(212769),	-- Tattered Wanted Poster
			}),
			n(QUESTS, {
				q(77325, {	-- To the Archives!
					provider = { "o", 405593 },	-- Azerothian Archives!
					coord = { 46.6, 47.5, VALDRAKKEN },
				}),
				q(77231, {	-- Technoscrying 101
					sourceQuests = { 77325 },	-- To the Archives!
					provider = { "n", 208355 },	-- Zenata
					coord = { 61.6, 31.1, THALDRASZUS },
					qi = 208084,	-- Technoscryers (QI!)
				}),
				q(77166, {	-- A Practical Test
					sourceQuests = { 77231 },	-- Technoscrying 101
					provider = { "n", 208355 },	-- Zenata
					coord = { 61.2, 30.7, THALDRASZUS },
					qi = 202247,	-- Technoscryers (QI!)
				}),
				q(77176, {	-- I Can See Through Time!
					sourceQuests = { 77166 },	-- A Practical Test
					provider = { "n", 208355 },	-- Zenata
					coord = { 61.7, 29.8, THALDRASZUS },
					qi = 202247,	-- Technoscryers (QI!)
				}),
				q(77434, {	-- Technoscrying: Observatory
					sourceQuests = { 77176 },	-- I Can See Through Time!
					provider = { "n", 208355 },	-- Zenata
					coord = { 61.7, 29.8, THALDRASZUS },
				}),
				q(75729, {	-- Attune to the Observer
					sourceQuests = { 77434 },	-- Technoscrying: Observatory
					provider = { "n", 204835 },	-- Zenata
					coord = { 56.3, 43.9, THE_WAKING_SHORES },
					qi = 202247,	-- Technoscryers (QI!)
				}),
				q(75867, {	-- A Link to the Past
					sourceQuests = { 75729 },	-- Attune to the Observer
					provider = { "n", 204835 },	-- Zenata
					coord = { 56.3, 43.9, THE_WAKING_SHORES },
					groups = {
						-- i(202247),	-- Technoscryers (QI!) (TODO: seems like qi didn't get removed from previous quest?)
					},
				}),
				q(75868, {	-- A Window into the Future
					sourceQuests = { 75867 },	-- A Link to the Past
					provider = { "n", 204835 },	-- Zenata
					coord = { 56.3, 43.9, THE_WAKING_SHORES },
					groups = {
						objective(1, {	-- 0/1 Telescope Lens
							providers = {
								{ "i", 205455 },	-- Telescope Lens
								{ "o", 404849 },	-- Dreadsquall Nest
							},
						}),
					},
				}),
				q(77267, {	-- Excavation 101
					sourceQuests = { 77325 },	-- To the Archives!
					provider = { "n", 208614 },	-- Roska Rocktooth
					coord = { 61.5, 31.1, THALDRASZUS },
					qi = 210956,	-- Archivist's Fire Totem (PQI!)
					groups = {
						objective(1, {	-- 0/1 Meet Roska outside
							provider = { "n", 208853 },	-- Roska's Fire Totem
							coord = { 61.2, 30.4, THALDRASZUS },
						}),
						i(205224),	-- Just a Rock
					},
				}),
				q(78762, {	-- Your First Find
					sourceQuests = { 77267 },	-- Excavation 101
					provider = { "n", 208614 },	-- Roska Rocktooth
					coord = { 61.3, 30.2, THALDRASZUS },
				}),
				q(77268, {	-- Hands-On Experience
					sourceQuests = { 78762 },	-- Your First Find
					provider = { "n", 208614 },	-- Roska Rocktooth
					coord = { 61.3, 30.2, THALDRASZUS },
				}),
				q(77433, {	-- Excavation: Riverbed
					sourceQuests = { 77268 },	-- Hands-On Experience
					provider = { "n", 208614 },	-- Roska Rocktooth
					coord = { 61.5, 30.0, THALDRASZUS },
				}),
				q(75493, {	-- Surveying the Riverbed
					sourceQuests = { 77433 },	-- Excavation: Riverbed
					provider = { "n", 204094 },	-- Roska Rocktooth
					coord = { 67.3, 47.5, OHNAHRAN_PLAINS },
					groups = {
						i(210435),	-- Archivist's Water Totem
					},
				}),
				q(75518, {	-- The Body on the Banks
					sourceQuests = { 75493 },	-- Surveying the Riverbed
					provider = { "n", 204245 },	-- Ancient Centaur Corpse
					coord = { 67.3, 47.5, OHNAHRAN_PLAINS },
				}),
				q(75603, {	-- Do Rites by Her
					sourceQuests = { 75518 },	-- The Body on the Banks
					provider = { "n", 204643 },	-- Roska Rocktooth
					coord = { 66.4, 46.0, OHNAHRAN_PLAINS },
				}),
				q(77327, {	-- Nirobin and the Office
					sourceQuests = {
						75603,	-- Do Rites by Her
						75868,	-- A Window into the Future
					},
					qgs = {
						204643,	-- Roska Rocktooth
						204835,	-- Zenata
					},
					coords = {
						{ 66.4, 46.0, OHNAHRAN_PLAINS },
						{ 56.3, 43.9, THE_WAKING_SHORES },
					},
				}),
				q(76217, {	-- Living History
					sourceQuests = { 77327 },	-- Nirobin and the Office
					provider = { "n", 205967 },	-- Nirobin
					coord = { 58.4, 36.8, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/1 Analyze Relic's Time Era
							provider = { "o", 403895 },	-- Hourglass of Time
							coord = { 58.5, 36.8, THALDRASZUS },
						}),
						objective(2, {	-- 0/1 Analyze Relic's Origin
							provider = { "o", 403896 },	-- Compass of Placement
							coord = { 58.5, 36.8, THALDRASZUS },
						}),
						objective(3, {	-- 0/1 Analyze Relic's Context
							provider = { "o", 403897 },	-- Specimens of Inspiration
							coord = { 58.5, 36.8, THALDRASZUS },
						}),
					},
				}),
				q(76241, {	-- Lab Partners with a Squirrel
					sourceQuests = { 76217 },	-- Living History
					provider = { "n", 205967 },	-- Nirobin
					coord = { 58.4, 36.8, THALDRASZUS },
				}),
				q(76242, {	-- A Research Thesis Worth Publishing
					sourceQuests = { 76241 },	-- Lab Partners with a Squirrel
					provider = { "n", 205975 },	-- Reese
					coord = { 53.5, 47.5, THE_FORBIDDEN_REACH },
					groups = {
						objective(3, {	-- 0/34 Clue Morsel slain
							provider = { "n", 207012 },	-- Clue Morsel
							coord = { 53.6, 36.8, THE_FORBIDDEN_REACH },
						}),
						objective(4, {	-- 0/1 Return to Nirobin's Office at the Algeth'ar Academy
							provider = { "o", 406321 },	-- Tome of Archived Isles Research
							coord = { 58.5, 36.8, THALDRASZUS },
						}),
					},
				}),
				q(77328, {	-- Back to Headquarters!
					sourceQuests = { 76242 },	-- A Research Thesis Worth Publishing
					provider = { "n", 205967 },	-- Nirobin
					coord = { 58.4, 36.8, THALDRASZUS },
				}),
				q(79223, {	-- Finally, An Archivist!
					sourceQuests = { 77328 },	-- Back to Headquarters!
					provider = { "n", 206107 },	-- Eadweard Dalyngrigge
					coord = { 61.5, 31.2, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/1 Purchase Archivist's Buckled Cap
							provider = { "i", 212371 },	-- Azerothian Archivist Initiation Token
						}),
						-- spell(431591),	-- Azerothian Archives: Riverbed, Concord Observatory, and Lost Anethenum Sites (WQ unlock)
						i(208451, {	-- Archivist's Buckled Cap
							provider = { "i", 212371 },	-- Azerothian Archivist Initiation Token
						}),
					},
				}),
				q(77483, {	-- Technoscrying: Dragonskull Island
					sourceQuests = { 79223 },	-- Finally, An Archivist!
					provider = { "n", 208355 },	-- Zenata
					coord = { 61.5, 31.1, THALDRASZUS },
				}),
				q(76448, {	-- The Fate of Scalecommander Abereth
					sourceQuests = { 77483 },	-- Technoscrying: Dragonskull Island
					provider = { "n", 207311 },	-- Zenata
					coord = { 77.1, 38.4, THE_FORBIDDEN_REACH },
				}),
				q(76557, {	-- Without Honor
					sourceQuests = { 76448 },	-- The Fate of Scalecommander Abereth
					provider = { "n", 207311 },	-- Zenata
					coord = { 77.1, 38.4, THE_FORBIDDEN_REACH },
				}),
				q(77415, {	-- The Hidden Hand
					sourceQuests = { 76557 },	-- Without Honor
					provider = { "n", 207311 },	-- Zenata
					coord = { 77.1, 38.4, THE_FORBIDDEN_REACH },
					groups = {
						objective(1, {	-- 0/1 Neltharion Agent Instructions
							providers = {
								{ "i", 208202 },	-- Neltharion Agent Instructions
								{ "o", 405943 },	-- Drakonid Scroll Case
							},
						}),
						-- spell(431593),	-- Azerothian Archives: Dragonskull Island, Forbidden Reach Site (WQ unlock)
					},
				}),
				q(77484, {	-- Technoscrying: Igira's Watch
					sourceQuests = { 79223 },	-- Finally, An Archivist!
					provider = { "n", 208355 },	-- Zenata
					coord = { 61.5, 31.1, THALDRASZUS },
				}),
				q(76564, {	-- The Tools of the Dragonkillers
					sourceQuests = { 77484 },	-- Technoscrying: Igira's Watch
					provider = { "n", 207763 },	-- Zenata
					coord = { 38.1, 49.8, ZARALEK_CAVERN },
				}),
				q(76576, {	-- An Unlikely Proposal
					sourceQuests = { 76564 },	-- The Tools of the Dragonkillers
					provider = { "n", 207763 },	-- Zenata
					coord = { 38.1, 49.8, ZARALEK_CAVERN },
				}),
				q(77425, {	-- The Scale of it All
					sourceQuests = { 76576 },	-- An Unlikely Proposal
					provider = { "n", 207763 },	-- Zenata
					coord = { 38.1, 49.8, ZARALEK_CAVERN },
					groups = {
						-- spell(431594),	-- Azerothian Archives: Igira's Watch, Zaralek Cavern Site (WQ unlock)
						objective(1, {	-- 0/1 Ancient Trade-bonded Tablet
							providers = {
								{ "i", 208228 },	-- Ancient Trade-bonded Tablet
								{ "o", 405996 },	-- Ancient Zaqali Trade-bond Tablet
							},
							coord = { 42.0, 35.0, ZARALEK_CAVERN },
						}),
						-- spell(431594),	-- Azerothian Archives: Igira's Watch, Zaralek Cavern Site (WQ unlock)
					},
				}),
				q(77486, {	-- Excavation: Gaze of Neltharion
					sourceQuests = { 79223 },	-- Finally, An Archivist!
					provider = { "n", 208614 },	-- Roska Rocktooth
					coord = { 61.5, 31.1, THALDRASZUS },
				}),
				q(76026, {	-- Surveying the Tower
					sourceQuests = { 77486 },	-- Excavation: Gaze of Neltharion
					provider = { "n", 205413 },	-- Roska Rocktooth
					coord = { 48.6, 48.3, ZARALEK_CAVERN },
					qi = 210834,	-- Archivist's Earth Totem (QI!)
				}),
				q(76032, {	-- Hidden in the Midden
					sourceQuests = { 76026 },	-- Surveying the Tower
					provider = { "n", 207931 },	-- Defaced Dragon Statue
					coord = { 47.5, 48.5, ZARALEK_CAVERN },
					groups = {
						objective(1, {	-- 0/1 Speak to Roska to start the excavation
							provider = { "i", 210834 },	-- Archivist's Earth Totem
						}),
						objective(2, {	-- 0/1 Statue Excavated
							provider = { "n", 207931 },	-- Defaced Dragon Statue
							coord = { 47.6, 48.6, ZARALEK_CAVERN },
						}),
					},
				}),
				q(75604, {	-- Antiquated Antics
					sourceQuests = { 76032 },	-- Hidden in the Midden
					provider = { "n", 205413 },	-- Roska Rocktooth (TODO: unsure, need to recheck npcID)
					coord = { 47.6, 48.6, ZARALEK_CAVERN },
					-- groups = {
					-- 	spell(431595),	-- Azerothian Archives: Gaze of Neltharion, Zaralek Cavern Site (WQ unlock)
					-- },
				}),
				q(77487, {	-- Excavation: Winglord's Perch
					sourceQuests = { 79223 },	-- Finally, An Archivist!
					provider = { "n", 208614 },	-- Roska Rocktooth
					coord = { 61.5, 31.1, THALDRASZUS },
				}),
				q(77100, {	-- Surveying the Cliffside
					sourceQuests = { 77487 },	-- Excavation: Winglord's Perch
					provider = { "n", 208362 },	-- Roska Rocktooth
					coord = { 17.2, 16.3, THE_FORBIDDEN_REACH },
					qi = 210778,	-- Archivist's Wind Totem (QI!)
				}),
				q(77151, {	-- The Cache in the Crag
					sourceQuests = { 77100 },	-- Surveying the Cliffside
					provider = { "n", 208402 },	-- Intact Dragonkin Cache
					coord = { 14.0, 14.7, THE_FORBIDDEN_REACH },
					groups = {
						objective(1, {	-- 0/1 Speak to Roska to start the excavation
							provider = { "i", 210778 },	-- Archivist's Wind Totem
						}),
						objective(2, {	-- 0/1 Cache Excavated
							provider = { "n", 208402 },	-- Intact Dragonkin Cache
						}),
					},
				}),
				q(77154, {	-- A Taste of the Past
					sourceQuests = { 77151 },	-- The Cache in the Crag
					provider = { "n", 208362 },	-- Roska Rocktooth
					coord = { 14.0, 14.7, THE_FORBIDDEN_REACH },
					-- groups = {
					-- 	spell(431592),	-- Azerothian Archives: Winglord's Perch, Forbidden Reach Site (WQ unlock)
					-- },
					groups = {
						objective(2, {	-- 0/1 Intact Dragonkin Cache opened
							provider = { "n", 208985 },	-- Intact Dragonkin Cache
						}),
					},
				}),
				q(79231, {	-- Back to Headquarters! Again!
					sourceQuests = { 75604 },	-- Antiquated Antics (TODO: may be it require all 4 quests chain completed, so he can spawn with different coords? Or different qID?)
					provider = { "n", 208055 },	-- Roska Rocktooth
					coord = { 48.6, 48.3, ZARALEK_CAVERN },
				}),
				q(77331, {	-- Graduation Day
					sourceQuests = { 79231 },	-- Back to Headquarters! Again!
					provider = { "n", 206107 },	-- Eadweard Dalyngrigge
					coord = { 61.5, 31.2, THALDRASZUS },
				}),
				--
				q(79226, {	-- The Big Dig: Traitor's Rest
					qgs = {
						206107,	-- Eadweard Dalyngrigge
						209134,	-- Eadweard Dalyngrigge
					},
					coords = {
						{ 61.6, 31.3, THALDRASZUS },
						{ 27.0, 46.5, THE_AZURE_SPAN },
						{ 55.3, 51.4, 2262 },	-- Traitor's Rest
					},
					isWeekly = true,
					groups = {
						objective(1, {	-- 0/1 Complete The Big Dig: Traitor's Rest
							provider = { "n", 208029 },	-- Doomshadow <Traitor's Ambition>
							coord = { 27.8, 46.0, THE_AZURE_SPAN },
						}),
						currency(2819),	-- Archivist Knowledge
					},
				}),
				q(77760, {	-- Curious Find: Dragonhorn Flute
					qs = 208733,	-- Dragonhorn Flute (QS!)
					groups = {
						objective(1, {	-- 0/1 Dragonhorn Flute
							provider = { "i", 208733 },	-- Dragonhorn Flute
							cr = 208029,	-- Doomshadow <Traitor's Ambition>
						}),
					},
				}),
				q(77766, {	-- Curious Find: Hole-Punched Bakar Tooth
					qs = 208737,	-- Hole-Punched Bakar Tooth (QS!)
					groups = {
						objective(1, {	-- 0/1 Hole-Punched Bakar Tooth
							provider = { "i", 208737 },	-- Hole-Punched Bakar Tooth
							cr = 208029,	-- Doomshadow <Traitor's Ambition>
						}),
					},
				}),
				q(77763, {	-- Curious Find: Waterlogged Ledger
					qs = 208734,	-- Waterlogged Ledger (QS!)
					groups = {
						objective(1, {	-- 0/1 Waterlogged Ledger
							provider = { "i", 208734 },	-- Waterlogged Ledger
							cr = 208029,	-- Doomshadow <Traitor's Ambition>
						}),
					},
				}),
			}),
			n(RARES, {
				n(208029, {	-- Doomshadow
					coord = { 27.75, 46.20, THE_AZURE_SPAN },
					qis = {
						208733,	-- Dragonhorn Flute (QI!)
						208737,	-- Hole-Punched Bakar Tooth (QI!)
						208734,	-- Waterlogged Ledger (QI!)
					},	-- Name
					groups = {
						i(212645),	-- Clayscale Hornstrider (MOUNT!)
						i(212642),	-- Excavator's Boots
						i(212692),	-- Excavator's Dusky Fedora
						i(212639),	-- Excavator's Glovelettes
						i(212793),	-- Excavator's Pack of Findings
						i(212641),	-- Excavator's Rugged Pants
						i(212640),	-- Excavator's Trusty Satchel
						i(212640),	-- Excavator's Utility Belt
						i(212638),	-- Excavator's Work Shirt
					},
				}),
			}),
			n(REWARDS, {
				currency(2657),	-- Mysterious Fragment
			}),
			n(VENDORS, {
				n(209192, {	-- Provisioner Aristta
					coord = { 61.4, 31.4, THALDRASZUS },
					groups = {
						i(212941, { cost = { { "c", MYSTERIOUS_FRAGMENT, 10000 } } }),	-- Archivist's "Light Touch" (COSMETIC!)
						i(208456, { cost = { { "c", MYSTERIOUS_FRAGMENT, 15000 } } }),	-- Archivist's Elegant Bag (COSMETIC!)
						i(208458, { cost = { { "c", MYSTERIOUS_FRAGMENT, 10000 } } }),	-- Archivist's Extravagant Lantern (COSMETIC!)
						i(208459, { cost = { { "c", MYSTERIOUS_FRAGMENT, 10000 } } }),	-- Archivist's Improvised Cudgetl (COSMETIC!)
						i(213276, { cost = { { "c", MYSTERIOUS_FRAGMENT, 10000 } } }),	-- Archivist's Magnifying Mace (COSMETIC!)
						i(208454, { cost = { { "c", MYSTERIOUS_FRAGMENT, 10000 } } }),	-- Archivist's Mining Pick (COSMETIC!)
						i(213274, { cost = { { "c", MYSTERIOUS_FRAGMENT, 10000 } } }),	-- Archivist's Pathfinder (COSMETIC!)
						i(208547, { cost = { { "c", MYSTERIOUS_FRAGMENT, 12000 } } }),	-- Archivist's Reading Spectacles (COSMETIC!)
						i(213275, { cost = { { "c", MYSTERIOUS_FRAGMENT, 10000 } } }),	-- Archivist's Rockpuller (COSMETIC!)
						i(208546, { cost = { { "c", MYSTERIOUS_FRAGMENT, 12000 } } }),	-- Archivist's Rose-Tinted Glasses (COSMETIC!)
						i(208457, { cost = { { "c", MYSTERIOUS_FRAGMENT, 10000 } } }),	-- Archivist's Spelunking Torch (COSMETIC!)
						i(212870, { cost = { { "c", MYSTERIOUS_FRAGMENT, 10000 } } }),	-- Archivist's Stone Chisel (COSMETIC!)
						i(208455, { cost = { { "c", MYSTERIOUS_FRAGMENT, 10000 } } }),	-- Archivist's Sturdy Hook (COSMETIC!)
						i(208453, { cost = { { "c", MYSTERIOUS_FRAGMENT, 10000 } } }),	-- Archivist's Super Scooper (COSMETIC!)
						i(208450, { cost = { { "c", MYSTERIOUS_FRAGMENT, 10000 } } }),	-- Coiled Archivist's Rope (COSMETIC!)
						i(192796, { cost = { { "c", MYSTERIOUS_FRAGMENT, 20000 } } }),	-- Explorer's Stonehide Packbeast (MOUNT!)
						i(208452, { cost = { { "c", MYSTERIOUS_FRAGMENT, 15000 } } }),	-- Historian's Dapper Cap (COSMETIC!)
						i(212634, { cost = { { "c", MYSTERIOUS_FRAGMENT, 5000 } } }),	-- Historian's Fingerless Gloves (COSMETIC!)
						i(212633, { cost = { { "c", MYSTERIOUS_FRAGMENT, 7000 } } }),	-- Historian's Fitted Vest (COSMETIC!)
						i(212794, { cost = { { "c", MYSTERIOUS_FRAGMENT, 15000 } } }),	-- Historian's Hefty Habersack (COSMETIC!)
						i(212637, { cost = { { "c", MYSTERIOUS_FRAGMENT, 5000 } } }),	-- Historian's Striders (COSMETIC!)
						i(212636, { cost = { { "c", MYSTERIOUS_FRAGMENT, 7000 } } }),	-- Historian's Trousers (COSMETIC!)
						i(212635, { cost = { { "c", MYSTERIOUS_FRAGMENT, 5000 } } }),	-- Historian's Utility Belt (COSMETIC!)
						i(213536, { cost = { { "c", MYSTERIOUS_FRAGMENT, 1000 } } }),	-- Priceless Artifact
						i(248117, {	-- Studious Dracthyr's Tomes (DECOR!)
							cost = { { "c", MYSTERIOUS_FRAGMENT, 4000 } },
							timeline = { ADDED_11_2_7 }
						}),
						i(284402, {	-- Valdrakken Resupply Coin
							cost = { { "c", MYSTERIOUS_FRAGMENT, 2000 } },
							timeline = { ADDED_12_1_5 },
							groups = { currency(DRAGON_SUPPLIES) }
						}),
					},
				}),
			}),
			n(WORLD_QUESTS, {
				sourceQuests = {
					71232,	-- Renown of the Dragon Isles
					DF_ACCOUNT_CAMPAIGN_QUEST,
					-- 79996,	-- Dragonskull Island, Forbidden Reach Site
					-- 79995,	-- Winglord's Perch, Forbidden Reach Site
					-- 79992,	-- Riverbed, Concord Observatory, and Lost Anethenum Sites
					-- 79997,	-- Igira's Watch, Zaralek Cavern Site
					-- 79994,	-- Gaze of Neltharion, Zaralek Cavern Site
				},
				groups = sharedData({ isWorldQuest = true, }, {
					q(78662, {	-- Excavation: A Cliffside Full of Caches
						coord = { 14.9, 18.2, THE_FORBIDDEN_REACH },
						groups = {
							objective(1, {	-- 0/1 Major Find Unearthed
								provider = { "i", 210778 },	-- Archivist's Wind Totem
							}),
							i(205224),	-- Just a Rock
						},
					}),
					q(78645, {	-- Excavation: Buried in the Riverbed
						coord = { 65.9, 45.7, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/2 Finds Unearthed
								provider = { "i", 210435 },	-- Archivist's Water Totem
							}),
							i(205224),	-- Just a Rock
						},
					}),
					q(78663, {	-- Excavation: Scattered Around the Tower
						coord = { 47.9, 48.7, ZARALEK_CAVERN },
						groups = {
							objective(1, {	-- 0/2 Finds Unearthed
								provider = { "i", 210834 },	-- Archivist's Earth Totem
							}),
							i(205224),	-- Just a Rock
						},
					}),
					q(78649, {	-- Excavation: Something Big Beneath the Riverbed
						coord = { 66.4, 46.1, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/1 Major Find Unearthed
								provider = { "i", 210435 },	-- Archivist's Water Totem
							}),
							i(205224),	-- Just a Rock
						},
					}),
					q(78739, {	-- Excavation: The Trove in the Tower
						coord = { 46.9, 48.8, ZARALEK_CAVERN },
						groups = {
							objective(1, {	-- 0/1 Major Find Unearthed
								provider = { "i", 210834 },	-- Archivist's Earth Totem
							}),
							i(205224),	-- Just a Rock
						},
					}),
					q(78661, {	-- Excavation: Treasures in the Cliffside
						coord = { 17.1, 16.4, THE_FORBIDDEN_REACH },
						groups = {
							objective(1, {	-- 0/2 Finds Unearthed
								provider = { "i", 210778 },	-- Archivist's Wind Totem
							}),
							i(205224),	-- Just a Rock
						},
					}),
					q(76587, {	-- Research: Centaur of Ohn'ahran Plains
						coord = { 69.0, 34.3, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/1 Speak with Kaiana
								provider = { "n", 207960 },	-- Kaiana <Personified Relic>
								coord = { 66.8, 43.0, OHNAHRAN_PLAINS },
							}),
							objective(2, {	-- 0/100% Information Collected
								description = WITH_KAIANA_FOLLOWING_YOU_USE_THE_EXTRA_ACTION_DESCRIPTION,
								providers = {
									{ "n", 208088 },	-- Juicy Clue
									{ "n", 207979 },	-- Clue Seeker
									{ "n", 207983 },	-- Information-Stuffed Clue
									{ "o", 404725 },	-- Aylaag Spear
									{ "o", 416431 },	-- Long-Frayed Jar
									{ "o", 416432 },	-- Dedication Plaquard
								},
								coords = {
									{ 64.7, 48.4, OHNAHRAN_PLAINS },	-- Aylaag Spear
									{ 65.2, 44.6, OHNAHRAN_PLAINS },	-- Long-Frayed Jar
									{ 70.2, 41.0, OHNAHRAN_PLAINS },	-- Dedication Plaquard
								},
								cr = 207972,	-- Kaiana <Personified Relic>
							}),
						},
					}),
					q(76734, {	-- Research: Djaradin of Zaralek Cavern
						coord = { 44.1, 54.1, ZARALEK_CAVERN },
						groups = {
							objective(2, {	-- 0/100% Information Collected
								provider = { "n", 208080 },	-- Clue Morsel
								coord = { 41.0, 50.4, ZARALEK_CAVERN },
							}),
						},
					}),
					q(76911, {	-- Research: Drakonid of the Waking Shores
						coord = { 56.8, 45.4, THE_WAKING_SHORES },
						groups = {
							objective(2, {	-- 0/100% Information Collected
								provider = { "n", 208134 },	-- Clue Morsel
								coord = { 56.4, 43.0, THE_WAKING_SHORES },
							}),
						},
					}),
					q(76739, {	-- Research: Niffen of Zaralek Cavern
						coord = { 47.6, 48.6, ZARALEK_CAVERN },
						groups = {
							objective(2, {	-- 0/100% Information Collected
								provider = { "n", 208107 },	-- Clue Morsel
								coord = { 46.0, 51.4, ZARALEK_CAVERN },
							}),
						},
					}),
					q(77424, {	-- Research: Dracthyr of Forbidden Reach
						coord = { 53.9, 36.7, THE_FORBIDDEN_REACH },
						groups = {
							objective(2, {	-- 0/100% Information Collected
								provider = { "n", 208941 },	-- Clue Morsel
								coord = { 55.4, 46.4, THE_FORBIDDEN_REACH },
							}),
						},
					}),
					q(77362, {	-- Research: Drakonid of Forbidden Reach
						coord = { 18.2, 13.2, THE_FORBIDDEN_REACH },
						groups = {
							objective(2, {	-- 0/100% Information Collected
								provider = { "n", 208768 },	-- Clue Morsel
								coord = { 18.2, 13.2, THE_FORBIDDEN_REACH },
							}),
						},
					}),
					q(78931, {	-- Technoscrying: The Mysteries of Dragonskull Island
						coord = { 76.8, 38.0, THE_FORBIDDEN_REACH },
					}),
					q(78616, {	-- Technoscrying: The Mysteries of the Concord Observatory
						coord = { 55.0, 46.2, THE_WAKING_SHORES },
					}),
					q(78820, {	-- Technoscrying: The Mysteries of Igira's Watch
						coord = { 38.1, 49.8, ZARALEK_CAVERN },
					}),
				}),
			}),
		},
	}),
}));

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.DF, {
	header(HEADERS.Faction, FACTION_AZEROTHIAN_ARCHIVES, {
		n(ACHIEVEMENTS, {
			timeline = { ADDED_10_2_5 },
			groups = {
				-- "Just One More Thing" trackers
				q(79601),	-- Lost Atheneum first completion
				q(79600),	-- Lost Atheneum second completion
				-- q(79599),	-- Lost Atheneum third completion
				q(79596),	-- The Riverbed first completion
				q(79597),	-- The Riverbed second completion
				-- q(79598),	-- The Riverbed third completion
				q(79604),	-- Igira's Watch first completion
				q(79603),	-- Igira's Watch second completion
				-- q(79602),	-- Igira's Watch third completion
				q(79607),	-- Gaze of Neltharion first completion
				q(79606),	-- Gaze of Neltharion second completion
				-- q(79605),	-- Gaze of Neltharion third completion
				q(79610),	-- Concord Observatory first completion
				q(79609),	-- Concord Observatory second completion
				-- q(79608),	-- Concord Observatory third completion
				q(79613),	-- Winglord's Perch first completion
				q(79612),	-- Winglord's Perch second completion
				-- q(79611),	-- Winglord's Perch third completion
			},
		}),
		n(QUESTS, {
			timeline = { ADDED_10_2_5 },
			groups = {
				q(79992),	-- After completing 'Finally, An Archivist' (questID 79223) (spellID 436735) (WQ unlock - Riverbed, Concord Observatory, and Lost Anethenum Sites)
				q(79996),	-- After completing 'The Hidden Hand' (questID 77415) (spellID 436777) (WQ unlock - Dragonskull Island, Forbidden Reach Site)
				q(79995),	-- After completing 'A Taste of the Past' (questID 77154) (spellID 436768) (WQ unlock - Winglord's Perch, Forbidden Reach Site)
				q(79997),	-- After completing 'The Scale of it All' (questID 77425) (spellID 436778) (WQ unlock - Igira's Watch, Zaralek Cavern Site)
				q(79994),	-- After completing 'Antiquated Antics' (questID 75604) (spellID 436766) (WQ unlock - Gaze of Neltharion, Zaralek Cavern Site)
				-- didn't pop on 2nd week, probably removed or attached only for certain WQs?
				q(79661),	-- After completing ZC world quest for Azerothian Archive
				q(79662),	-- After completing Ohn'ahran Plains world quest for Azerothian Archive
				q(79663),	-- After completing 2nd ZC world quest for Azerothian Archive
				-- weekly 'wrapper'
				-- seems like constantly fire, but other two is different per week?
				q(79664),	-- Completes alongside the weekly Azerothian Archive quest (spellID 434203)
				-- a (spellID 434934 (434928 & 434198))
				q(79616),	-- Completes alongside the weekly Azerothian Archive quest (spellID 434198)
				q(79670),	-- Completes alongside the weekly Azerothian Archive quest (spellID 434928)
				-- b (spellID 434936 (434929 & 434197))
				q(79617),	-- Completes alongside the weekly Azerothian Archive quest (spellID 434197)
				q(79671),	-- Completes alongside the weekly Azerothian Archive quest (spellID 434929) (fire same quest 2 times?)
				-- c (spellID 434937 (434930 & 434199))
				q(79618),	-- Completes alongside the weekly Azerothian Archive quest (spellID 434199)
				q(79672),	-- Completes alongside the weekly Azerothian Archive quest (spellID 434930)
				-- d (spellID 434938 (434931 & 434200))
				q(79619),	-- Completes alongside the weekly Azerothian Archive quest (spellID 434200)
				q(79674),	-- Completes alongside the weekly Azerothian Archive quest (spellID 434931)
				-- e (spellID 434939 (434932 & 434201))
				q(79620),	-- Completes alongside the weekly Azerothian Archive quest (spellID 434201)
				q(79675),	-- Completes alongside the weekly Azerothian Archive quest (spellID 434932)
				-- f (spellID 434940 (434750 (this spellID abandon qIDs 79616 - 79621) & 434933))
				-- q(79621),	-- Completes alongside the weekly Azerothian Archive quest (spellID 434750)
				q(79684),	-- Completes alongside the weekly Azerothian Archive quest (spellID 434750)
				-- q(79676),	-- Completes alongside the weekly Azerothian Archive quest (spellID 434933)
				-- TODO: figure out what 2nd qids are for and what this 2 spells is doing (rotation, may be?)
				-- 434945 (434203 & 434944 (this spellID didn't have any attached qid to it atm))
				-- odd 434203 (434196 (missing in wowhead db?) & 434198 & 434197 & 434199 & 434200 & 434201 & 434202 (this spellID didn't have any attached qid to it atm))
			},
		}),
	}),
}));
