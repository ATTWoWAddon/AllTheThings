---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local DIALOGUE_BECOMES_AVAILABLE_AFTER_COMPLETING_THE_ARCHIVE_DESCRIPTION = createLocalizationString({
	readable = "Dialogue becomes available after completing 'The Archive' (78468).",
	constant = "DIALOGUE_BECOMES_AVAILABLE_AFTER_COMPLETING_THE_ARCHIVE_DESCRIPTION",
	export = true,
	text = {
		en = "Dialogue becomes available after completing 'The Archive' (78468).",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "完成“档案馆”（78468）后对话可用。",
		-- TODO: tw = "",
	},
});
local AFTER_SPEAKING_WITH_INNKEEPER_RONESH_ENTER_THE_INN_DESCRIPTION = createLocalizationString({
	readable = "After speaking with Innkeeper Ronesh, enter The Inn and talk to Anduin Wrynn and Magni...",
	constant = "AFTER_SPEAKING_WITH_INNKEEPER_RONESH_ENTER_THE_INN_DESCRIPTION",
	export = true,
	text = {
		en = "After speaking with Innkeeper Ronesh, enter The Inn and talk to Anduin Wrynn and Magni Bronzebeard.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "与旅店老板罗内什交谈后，进入旅店并与安度因·乌瑞恩和麦格尼·铜须交谈。",
		-- TODO: tw = "",
	},
});
local DIALOGUE_BECOMES_AVAILABLE_AFTER_ACCEPTING_HYPOCENTER_DESCRIPTION = createLocalizationString({
	readable = "Dialogue becomes available after accepting 'Hypocenter' (78460).",
	constant = "DIALOGUE_BECOMES_AVAILABLE_AFTER_ACCEPTING_HYPOCENTER_DESCRIPTION",
	export = true,
	text = {
		en = "Dialogue becomes available after accepting 'Hypocenter' (78460).",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "接取“灾难之源”（78460）后对话可用。",
		-- TODO: tw = "",
	},
});
local DIALOGUE_BECOMES_AVAILABLE_AFTER_ACCEPTING_STONES_OF_DORNOGAL_DESCRIPTION = createLocalizationString({
	readable = "Dialogue becomes available after accepting 'Stones of Dornogal' (78457).",
	constant = "DIALOGUE_BECOMES_AVAILABLE_AFTER_ACCEPTING_STONES_OF_DORNOGAL_DESCRIPTION",
	export = true,
	text = {
		en = "Dialogue becomes available after accepting 'Stones of Dornogal' (78457).",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "接取“多恩诺嘉尔之石”（78457）后对话可用。",
		-- TODO: tw = "",
	},
});
local FOR_SOME_REASON_BLIZZARD_DECIDED_THAT_THIS_QUEST_DESCRIPTION = createLocalizationString({
	readable = "For some reason, Blizzard decided that this quest would have Spec-specific loot attache...",
	constant = "FOR_SOME_REASON_BLIZZARD_DECIDED_THAT_THIS_QUEST_DESCRIPTION",
	export = true,
	text = {
		en = "For some reason, Blizzard decided that this quest would have Spec-specific loot attached. You will NOT collect all available appearances for your class automatically - make sure you are in the correct spec.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "不知为何，暴雪决定让此任务附带专精特定的战利品。你并不会自动收集到本职业所有可用外观——请确保你处于正确的专精。",
		-- TODO: tw = "",
	},
});
local DIALOGUE_BECOMES_AVAILABLE_AFTER_ACCEPTING_INTO_THE_DEEPS_DESCRIPTION = createLocalizationString({
	readable = "Dialogue becomes available after accepting 'Into The Deeps' (80434) but vanishes once y...",
	constant = "DIALOGUE_BECOMES_AVAILABLE_AFTER_ACCEPTING_INTO_THE_DEEPS_DESCRIPTION",
	export = true,
	text = {
		en = "Dialogue becomes available after accepting 'Into The Deeps' (80434) but vanishes once you hand in 'Into The Deeps' (80434).",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "接取“深入地渊”（80434）后对话可用，但一旦上交“深入地渊”（80434）便会消失。",
		-- TODO: tw = "",
	},
});

maproot(KHAZ_ALGAR, ISLE_OF_DORN, {
	n(QUESTS, {
		header(HEADERS.Achievement, 20118, {	-- The Isle of Dorn
			q(81966, {	-- Slept like a Rock
				description = [[~L.REQUIRES_RE_LOGGING_TO_BE_ACCEPTED_DESCRIPTION]],
				sourceQuests = { 80500 },	-- The Bronzebeard Family
				maps = { LEGION_DALARAN },
				isBreadcrumb = true,
				DisablePartySync = true,
			}),
			q(78717, {	-- A Mysterious Warning
				sourceQuest = 81966,	-- Slept like a Rock
				qg = 213624,	-- Magni Bronzebeard
				coords = {
					{ 45.3, 57.4, LEGION_DALARAN },
					{ 45.7, 56.1, AEGWYNNS_GALLERY },
				},
			}),
			q(78719, {	-- Citizens of Dalaran
				sourceQuests = { 78717 },	-- A Mysterious Warning
				qg = 213627,	-- Archmage Khadgar
				coord = { 41.2, 62.3, LEGION_DALARAN },
			}),
			q(78721, {	-- Meet the Team
				sourceQuests = { 78717 },	-- A Mysterious Warning
				qg = 214669,	-- Brann Bronzebeard
				coord = { 47.0, 49.1, LEGION_DALARAN },
			}),
			q(78718, {	-- Strengthen the Wards
				sourceQuests = { 78717 },	-- A Mysterious Warning
				qg = 214665,	-- Archmage Drenden
				coord = { 56.4, 33.2, LEGION_DALARAN },
				qi = 220483,	-- Tuning Wand (PQI!)
				groups = {
					objective(1, {	-- 0/4 Wards strengthened
						provider = { "n", 214667 },	-- Ward of Dalaran
					}),
				},
			}),
			q(78722, {	-- To Khaz Algar!
				sourceQuests = {
					78719,	-- Citizens of Dalaran
					78721,	-- Meet the Team
					78718,	-- Strengthen the Wards
				},
				qg = 213627,	-- Archmage Khadgar
				coord = { 41.2, 62.3, LEGION_DALARAN },
			}),
			q(79105, {	-- Breach
				sourceQuests = { 78722 },	-- To Khaz Algar!
				qg = 214908,	-- Alleria Windrunner
				coord = { 50.4, 50.4, 2305 },	-- Quest Dalaran
				groups = {
					objective(2, {	-- 0/100% Nerubians slain
						providers = {
							{ "n", 219653 },	-- Pestilent Drone
							{ "n", 219662 },	-- Small Threadling
							{ "n", 219655 },	-- Drone Abductor
							{ "n", 222730 },	-- Rampaging Threadling
							{ "n", 219654 },	-- Drone Bomber
							{ "n", 219664 },	-- Rampaging Threadling
							{ "n", 226265 },	-- Drone Abductor
							{ "n", 219657 },	-- Nerubian War-Weaver
							{ "n", 222831 },	-- Nerubian Venomspitter
							{ "n", 219661 },	-- Nerubian Venomspitter
							{ "n", 222731 },	-- Nerubian War-Weaver
						},
					}),
				},
			}),
			q(79106, {	-- Rupture
				sourceQuests = { 79105 },	-- Breach
				qg = 214908,	-- Alleria Windrunner
				coord = { 35.7, 71.3, 2305 },	-- Quest Dalaran
				maps = { 2307, 2306, },	-- Dalaran
				groups = {
					objective(4, {	-- 0/5 Free webbed citizens
						provider = { "n", 219873 },	-- Webbed Victim
					}),
				},
			}),
			q(80321, {	-- Departure
				sourceQuests = { 79106 },	-- Rupture
				qg = 219885,	-- Anduin Wrynn
				coord = { 72.6, 57.7, 2307 },	-- Quest Dalaran
				groups = {
					objective(3, {	-- 0/1 Queensguard An'Jak Shabtir slain
						provider = { "n", 219665 },	-- Queensguard An'Jak Shabtir
					}),
					i(224455),	-- City Guard's Chainmail
					i(224453),	-- City Guard's Coronet
					i(224456),	-- City Guard's Greaves
					i(224454),	-- City Guard's Mask
				},
			}),
			------ Chapter 1 ------
			q(78529, {	-- Violent Impact
				sourceQuests = { 80321 },	-- Departure
				qg = 217930,	-- Pile of Rubble
				coord = { 28.8, 54.5, ISLE_OF_DORN },
			}),
			q(78530, {	-- Slay the Saboteurs
				sourceQuests = { 78529 },	-- Violent Impact
				provider = { "n", 211994 },	-- Lady Jaina Proudmoore
				coord = { 29.5, 55.0, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/12 Nerubians slain
						providers = {
							{ "n", 212715 },	-- Nerubian Saboteur
							{ "n", 212717 },	-- Nerubian Webspinner
							{ "n", 228057 },	-- Nerubian Saboteur
						},
						coords = {
							{ 31.2, 54.0, ISLE_OF_DORN },
							{ 31.8, 54.4, ISLE_OF_DORN },
							{ 31.0, 55.2, ISLE_OF_DORN },
						},
					}),
					objective(2, {	-- 0/1 First kill
						providers = {
							{ "n", 212715 },	-- Nerubian Saboteur
							{ "n", 212717 },	-- Nerubian Webspinner
							{ "n", 228057 },	-- Nerubian Saboteur
						},
						coords = {
							{ 31.2, 54.0, ISLE_OF_DORN },
							{ 31.8, 54.4, ISLE_OF_DORN },
							{ 31.0, 55.2, ISLE_OF_DORN },
						},
					}),
				},
			}),
			q(78531, {	-- Urgent Recovery
				sourceQuests = { 78529 },	-- Violent Impact
				provider = { "n", 211993 },	-- Thrall
				coord = { 29.5, 55.1, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/7 Crash survivors aided
						providers = {
							{ "n", 212693 },	-- Brann Bronzebeard <Explorers' League>
							{ "n", 211995 },	-- Moira Thaurissan <Queen of the Dark Iron>
							{ "n", 212457 },	-- Dagran Thaurissan II
							{ "n", 211996 },	-- Archmage Aethas Sunreaver <Kirin Tor>
							{ "n", 213063 },	-- Ritssyn Flamescowl <Council of the Black Harvest>
							{ "n", 214470 },	-- Marin Noggenfogger <Baron of Gadgetzan>
							{ "n", 214472 },	-- Meryl Felstorm
						},
					}),
				},
			}),
			q(80334, {	-- Shattered Spires
				sourceQuests = {
					78530,	-- Slay the Saboteurs
					78531,	-- Urgent Recovery
				},
				provider = { "n", 211994 },	-- Lady Jaina Proudmoore
				coord = { 29.5, 55.0, ISLE_OF_DORN },
				lockCriteria = { 1, "questID", 78532 },	-- Erratic Artifacts
				isBreadcrumb = true,
			}),
			q(78532, {	-- Erratic Artifacts
				sourceQuests = { 78529 },	-- Violent Impact
				provider = { "n", 223166 },	-- Archmage Aethas Sunreaver
				coord = { 30.1, 55.1, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/5 Damaged Arcane Relics destroyed
						provider = { "i", 211535 },	-- Scroll of Shattering
					}),
				},
			}),
			q(78533, {	-- Secure the Beach
				sourceQuests = {
					78532,	-- Erratic Artifacts
					78530,	-- Slay the Saboteurs
					78531,	-- Urgent Recovery
				},
				provider = { "n", 212450 },	-- Anduin Wrynn
				coord = { 29.5, 55.0, ISLE_OF_DORN },
				groups = {
					i(219754),	-- Remembrance of the Fallen City
				},
			}),
			q(78534, {	-- To Dornogal
				sourceQuests = { 78533 },	-- Secure the Beach
				provider = { "n", 211859 },	-- Baelgrim
				coord = { 30.4, 55.7, ISLE_OF_DORN },
			}),
			q(78535, {	-- They Come from Below
				sourceQuests = { 78534 },	-- To Dornogal
				provider = { "n", 216628 },	-- Baelgrim
				coord = { 33.6, 75.2, DORNOGAL },
			}),
			q(78536, {	-- Impossible Odds
				sourceQuests = { 78535 },	-- They Come from Below
				provider = { "n", 217852 },	-- Baelgrim
				coord = { 36.2, 64.2, DORNOGAL },
				groups = {
					i(219749),	-- Charred Nerubian Helm
					i(219747),	-- Charred Nerubian Leggings
					i(219746),	-- Charred Nerubian Robes
					i(219748),	-- Charred Nerubian Warplate
				},
			}),
			------ Chapter 2 ------
			q(78460, {	-- Hypocenter
				sourceQuests = { 78536 },	-- Impossible Odds
				provider = { "n", 217852 },	-- Baelgrim
				coord = { 36.2, 64.2, DORNOGAL },
				groups = {
					objective(5, {	-- 0/1 Earthen Memory Gem
						providers = {
							{ "i", 217610 },	-- Earthen Memory Gem
							{ "o", 433084 },	-- Dead Earthen
						},
						coords = {
							{ 33.4, 64.4, DORNOGAL },
							{ 33.4, 65.7, DORNOGAL },
						},
					}),
				},
			}),
			q(78468, {	-- The Archive
				sourceQuests = { 78460 },	-- Hypocenter
				provider = { "n", 217857 },	-- Speaker Brinthe
				coord = { 29.4, 59.9, DORNOGAL },
				groups = {
					objective(3, {	-- 0/1 DO NOT USE Prismatic Codex
						provider = { "i", 221751 },	-- DO NOT USE Prismatic Codex
					}),
				},
			}),
			------ Stay awhile and listen ------
			hqt(82461, {	-- Stay awhile and listen: Dagran Thaurissan II
				name = "Stay awhile and listen: Dagran Thaurissan II",
				description = DIALOGUE_BECOMES_AVAILABLE_AFTER_COMPLETING_THE_ARCHIVE_DESCRIPTION,
				sourceQuests = { 78468 },	-- The Archive (Completed)
				provider = { "n", 217859 },	-- Dagran Thaurissan II
				coord = { 29.8, 60.0, DORNOGAL },
			}),
			---
			q(78457, {	-- Stones of Dornogal
				description = AFTER_SPEAKING_WITH_INNKEEPER_RONESH_ENTER_THE_INN_DESCRIPTION,
				sourceQuests = { 78460 },	-- Hypocenter
				provider = { "n", 217854 },	-- Merrix
				coord = { 29.4, 59.4, DORNOGAL },
				qi = 216697,	-- Councilward's Signet (PQI!)
				groups = {
					objective(5, {	-- 0/1 Speak to Auditor Balwurz
						provider = { "n", 223728 },	-- Auditor Balwurz <Renown Quartermaster>
						coord = { 39.2, 24.2, DORNOGAL },
					}),
				},
			}),
			------ Stay awhile and listen ------
			hqt(82459, {	-- Stay awhile and Listen: Anduin Wrynn
				name = "Stay awhile and listen: Anduin Wrynn",
				description = DIALOGUE_BECOMES_AVAILABLE_AFTER_ACCEPTING_HYPOCENTER_DESCRIPTION,
				sourceQuests = { 78460 },	-- Hypocenter (Accepted)
				provider = { "n", 222558 },	-- Anduin Wrynn
				coord = { 44.8, 44.7, DORNOGAL },
				lockCriteria = { 1, "questID", 78462 },	-- Echoes of Compassion
			}),
			hqt(82460, {	-- Stay awhile and Listen: Magni Bronzebeard
				name = "Stay awhile and listen: Magni Bronzebeard",
				description = DIALOGUE_BECOMES_AVAILABLE_AFTER_ACCEPTING_STONES_OF_DORNOGAL_DESCRIPTION,
				sourceQuests = { 78457 },	-- Stones of Dornogal (Accepted)
				provider = { "n", 222557 },	-- Magni Bronzebeard
				coord = { 44.5, 44.5, DORNOGAL },
				lockCriteria = { 1, "questID", 78462 },	-- Echoes of Compassion
			}),
			--
			q(78459, {	-- State of the Union
				sourceQuests = {
					78457,	-- Stones of Dornogal
					78468,	-- The Archive
				},
				provider = { "n", 217861 },	-- Merrix
				coord = { 39.9, 26.0, DORNOGAL },
			}),
			q(78461, {	-- The Fourth Seat
				sourceQuests = { 78459 },	-- State of the Union
				provider = { "n", 217864 },	-- Moira Thaurissan
				coord = { 40.5, 25.8, DORNOGAL },
			}),
			------ Stay awhile and listen ------
			hqt(82462, {	-- Stay awhile and listen: Moira Thaurissan
				name = "Stay awhile and listen: Moira Thaurissan",
				sourceQuests = { 78461 },	-- The Fourth Seat
				provider = { "n", 217878 },	-- Moira Thaurissan
				coord = { 41.9, 72.7, ISLE_OF_DORN },
				lockCriteria = { 1, "questID", 78462 },	-- Echoes of Compassion
			}),
			--
			q(78464, {	-- Delve into the Earth
				description = FOR_SOME_REASON_BLIZZARD_DECIDED_THAT_THIS_QUEST_DESCRIPTION,
				sourceQuests = { 78461 },	-- The Fourth Seat
				provider = { "n", 217879 },	-- Adelgonn
				coord = { 41.8, 72.6, ISLE_OF_DORN },
				maps = { 2269 },	-- Earthcrawl Mines
				groups = {
					i(219785),	-- Arachnophobic Spelunker's Battleaxe
					i(219784),	-- Arachnophobic Spelunker's Battlestaff
					i(219783),	-- Arachnophobic Spelunker's Crossbow
					i(219789),	-- Arachnophobic Spelunker's Greatmace
					i(219788),	-- Arachnophobic Spelunker's Knife
					i(219786),	-- Arachnophobic Spelunker's Saber
					i(219792),	-- Arachnophobic Spelunker's Scepter
					i(219790),	-- Arachnophobic Spelunker's Spellsword
					i(219787),	-- Arachnophobic Spelunker's Striker
				},
			}),
			q(79553, {	-- A Natural Remedy
				sourceQuests = { 78464 },	-- Delve into the Earth
				provider = { "n", 217879 },	-- Adelgonn
				coord = { 41.8, 72.6, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/10 Fungarian Chunks
						provider = { "i", 213233 },	-- Fungarian Chunks
						coord = { 37.3, 74.3, ISLE_OF_DORN },
						crs = {
							212577,	-- Budling Morel
							212578,	-- Agaric Spreader
							212579,	-- Scarlet Stinkcap
							213115,	-- Rustul Titancap <King Mushroom>
						},
					}),
				},
			}),
			q(78463, {	-- Building Blocks
				sourceQuests = { 78464 },	-- Delve into the Earth
				provider = { "n", 217881 },	-- Baelgrim
				coord = { 41.8, 72.7, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/20 Glittering Ore
						providers = {
							{ "i", 211962 },	-- Glittering Ore
							{ "o", 416950 },	-- Unsorted Ore Pile
							{ "o", 416954 },	-- Ore Fragment
						},
					}),
				},
			}),
			q(78462, {	-- Echoes of Compassion
				description = FOR_SOME_REASON_BLIZZARD_DECIDED_THAT_THIS_QUEST_DESCRIPTION,
				sourceQuests = {
					79553,	-- A Natural Remedy
					78463,	-- Building Blocks
				},
				provider = { "n", 217879 },	-- Adelgonn
				coord = { 41.8, 72.7, ISLE_OF_DORN },
				groups = {
					i(219795),	-- Cured Terracotta Axe
					i(219799),	-- Cured Terracotta Firearm
					i(219796),	-- Cured Terracotta Lantern
					i(219797),	-- Cured Terracotta Pummeler
					i(219798),	-- Cured Terracotta Shield
					i(219800),	-- Cured Terracotta Stabber
					i(219794),	-- Cured Terracotta Staff
					i(219802),	-- Cured Terracotta Warglaive
				},
			}),
			q(78470, {	-- The Proscenium
				sourceQuests = { 78462 },	-- Echoes of Compassion
				provider = { "n", 217878 },	-- Moira Thaurissan
				coord = { 41.9, 72.7, ISLE_OF_DORN },
			}),
			q(79701, {	-- The Cavalry is Here
				sourceQuests = { 78470 },	-- The Proscenium
				provider = { "n", 217766 },	-- Baelgrim
				coord = { 56.5, 52.1, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/100% Nerubian invasion repelled
						providers = {
							{ "n", 216197 },	-- Nerubian Swarmer
							{ "n", 217784 },	-- Necrofang Reaper
							{ "n", 216194 },	-- Armored Scuttler
							{ "n", 216193 },	-- Clotweave Widow
							{ "n", 216192 },	-- Venombane Spitter
							{ "n", 216191 },	-- Necrofang Reaper
						},
					}),
				},
			}),
			q(79721, {	-- Fire in the Hole
				sourceQuests = { 78470 },	-- The Proscenium
				provider = { "n", 212295 },	-- Wenbrandt
				coord = { 56.6, 52.1, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/1 Cinderbrew Keg picked up
						provider = { "o", 423582 },	-- Cinderbrew Keg
						coord = { 56.6, 52.1, ISLE_OF_DORN },
					}),
					objective(2, {	-- 0/1 Cinderbrew thrown into burrow
						provider = { "n", 217788 },	-- Tutorial Burrow Collapse (DNT)
					}),
				},
			}),
			q(78471, {	-- Convergence
				sourceQuests = {
					79721,	-- Fire in the Hole
					79701,	-- The Cavalry is Here
				},
				provider = { "n", 217898 },	-- Moira Thaurissan
				coord = { 56.6, 48.8, ISLE_OF_DORN },
				groups = {
					i(219752),	-- Congealed Cinderbrew Battleboots
					i(219753),	-- Congealed Cinderbrew Cinch
					i(219750),	-- Congealed Cinderbrew Gloves
					i(219751),	-- Congealed Cinderbrew Pauldrons
				},
			}),
			------ Chapter 3 ------
			q(78538, {	-- Group Effort
				sourceQuests = { 78471 },	-- Convergence
				provider = { "n", 217904 },	-- Merrix
				coord = { 39.9, 26.0, DORNOGAL },
				groups = {
					objective(1, {	-- 0/10 Orders distributed
						provider = { "i", 213271 },	-- Work Orders
					}),
				},
			}),
			q(80022, {	-- Calling the Stormriders
				sourceQuests = { 78538 },	-- Group Effort
				provider = { "n", 212747 },	-- Baelgrim
				coord = { 36.0, 52.8, DORNOGAL },
				-- dungeon quest which queue you into follower dungeon
			}),
			q(78539, {	-- Lasting Repairs
				sourceQuests = { 80022 },	-- Calling the Stormriders
				provider = { "n", 222555 },	-- Baelgrim
				coord = { 35.9, 52.7, DORNOGAL },
			}),
			q(78540, {	-- To the Meadery
				sourceQuests = { 78539 },	-- Lasting Repairs
				provider = { "n", 222555 },	-- Baelgrim
				coord = { 35.9, 52.7, DORNOGAL },
			}),
			q(78541, {	-- Lay the Trap
				sourceQuests = { 78540 },	-- To the Meadery
				provider = { "n", 212749 },	-- Baelgrim
				coord = { 75.3, 43.1, ISLE_OF_DORN },
			}),
			q(78542, {	-- Evacuation Area
				sourceQuests = { 78540 },	-- To the Meadery
				provider = { "n", 212750 },	-- Wenbrandt
				coord = { 75.3, 43.2, ISLE_OF_DORN },
			}),
			q(78543, {	-- Poking the Spider Nest
				sourceQuests = {
					78542,	-- Evacuation Area
					78541,	-- Lay the Trap
				},
				provider = { "n", 212749 },	-- Baelgrim
				coord = { 75.3, 43.1, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/1 Keg of Cinderbrew Mead taken
						provider = { "o", 424439 },	-- Keg of Cinderbrew Mead
						coord = { 74.5, 41.1, ISLE_OF_DORN },
					}),
				},
			}),
			q(78544, {	-- Bring the Thunder
				sourceQuests = { 78543 },	-- Poking the Spider Nest
				provider = { "n", 212756 },	-- Baelgrim
				coord = { 74.8, 42.3, ISLE_OF_DORN },
				groups = {
					i(219757),	-- Mead-Speckled Full Helm
					i(219758),	-- Mead-Speckled Legguards
					i(219755),	-- Mead-Speckled Pantaloons
					i(219756),	-- Mead-Speckled Vest
				},
			}),
			------ Stay awhile and listen ------
			hqt(85680, {	-- Stay awhile and listen: Adelgonn
				name = "Stay awhile and listen: Adelgonn ",
				sourceQuests = { 78544 },	-- Bring the Thunder
				provider = { "n", 217849 },	-- Adelgonn
				coord = { 75.1, 43.7, ISLE_OF_DORN },
				lockCriteria = { 1, "questID", 78545 },	-- Return to the Coreway
			}),
			--
			q(78545, {	-- Return to the Coreway
				sourceQuests = { 78544 },	-- Bring the Thunder
				provider = { "n", 217849 },	-- Adelgonn
				coord = { 75.1, 43.8, ISLE_OF_DORN },
			}),
			q(78546, {	-- Recompense
				sourceQuests = { 78545 },	-- Return to the Coreway
				provider = { "n", 217880 },	-- Merrix
				coord = { 32.1, 59.7, DORNOGAL },
				groups = {
					i(219761),	-- Rubble-Salvaged Grips
					i(219763),	-- Rubble-Salvaged Shoulderpads
					i(219760),	-- Rubble-Salvaged Slippers
					i(219762),	-- Rubble-Salvaged Waistguard
				},
			}),
			------ Stay awhile and listen ------
			hqt(84335, {	-- Stay awhile and listen: Alleria Windrunner
				name = "Stay awhile and listen: Alleria Windrunner",
				sourceQuests = { 78546 },	-- Recompense
				provider = { "n", 228493 },	-- Alleria Windrunner
				coord = { 32.0, 60.5, DORNOGAL },
				lockCriteria = { 1, "questID", 80434 },	-- Into The Deeps
			}),
			hqt(84815, {	-- Stay awhile and listen: Merrix <Councilward>
				name = "Stay awhile and listen: Merrix <Councilward>",
				sourceQuests = { 78546 },	-- Recompense
				provider = { "n", 217880 },	-- Merrix <Councilward>
				coord = { 32.0, 59.6, DORNOGAL },
				lockCriteria = { 1, "questID", 80434 },	-- Into The Deeps
			}),
			hqt(85681, {	-- Stay awhile and listen: Moira Thaurissan
				name = "Stay awhile and listen: Moira Thaurissan",
				description = DIALOGUE_BECOMES_AVAILABLE_AFTER_ACCEPTING_INTO_THE_DEEPS_DESCRIPTION,
				sourceQuests = { 80434 },	-- Into The Deeps (After accepting but unavailable after completion)
				provider = { "n", 217887 },	-- Moira Thaurissan
				coord = { 32.4, 59.6, DORNOGAL },
				lockCriteria = { 1, "questID", 80434 },	-- Into The Deeps
			}),
		}),
		header(HEADERS.AchCriteria, 20595.01, {	-- Spores of Dread
			q(78570, {	-- Frayed Legacy
				sourceQuests = { 78536 },	-- Impossible Odds
				provider = { "n", 212708 },	-- Freysworn Cruton
				coord = { 41.6, 71.3, ISLE_OF_DORN },
				isBreadcrumb = true,
			}),
			q(78571, {	-- Mycomayhem
				sourceQuests = { 78570 },	-- Frayed Legacy
				provider = { "n", 212700 },	-- Woldtender Igris
				coord = { 53.5, 69.9, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/30 Boskroot Spores
						provider = { "i", 210845 },	-- Boskroot Spores
						crs = {
							212697,	-- Boskroot Guardener
							212698,	-- Boskroot Mycomancer
							212701,	-- Elder Shalehorn
							212702,	-- Mycotic Shalehorn
							212704,	-- Mycotic Shalehorn
							212710,	-- Infected Peafowl
							212736,	-- Boskroot Brute
							212766,	-- Boskroot Button
							213099,	-- Boskroot Mycomancer
							217648,	-- Boskroot Lashbane
							219267,	-- Plaguehart
						},
					}),
				},
			}),
			q(78572, {	-- Wold Memories
				sourceQuests = { 78571 },	-- Mycomayhem
				provider = { "n", 212700 },	-- Woldtender Igris
				coord = { 53.5, 69.9, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/1 Freydrin's Hovel investigated
						provider = { "o", 412078 },	-- Fine Earthen Urn
						coord = { 54.3, 65.4, ISLE_OF_DORN },
					}),
					objective(2, {	-- 0/1 Urn searched
						provider = { "o", 413812 },	-- Dusty Memory Gem
						coord = { 54.2, 65.3, ISLE_OF_DORN },
					}),
					objective(3, {	-- 0/1 Freydrin's memory heard
						provider = { "o", 413952 },	-- Oathbinder's Pledge
						coord = { 54.5, 65.2, ISLE_OF_DORN },
					}),
					objective(4, {	-- 0/1 Freydrin's Shillelagh
						providers = {
							{ "i", 216858 },	-- Freydrin's Shillelagh
							{ "o", 411571 },	-- Freydrin's Shillelagh
						},
					}),
				},
			}),
			q(78573, {	-- Keeper's Aid
				sourceQuests = { 78572 },	-- Wold Memories
				provider = { "n", 218333 },	-- Woldtender Igris
				coord = { 53.9, 69.4, ISLE_OF_DORN },
				qi = 215158,	-- Freydrin's Shillelagh (PQI!)
				groups = {
					objective(1, {	-- 0/4 Infected Wildlife cleansed
						provider = { "o", 423649 },	-- Ancient Stone Ward
						coord = { 53.9, 65.4, ISLE_OF_DORN },
					}),
					objective(2, {	-- 0/4 Stone Ward destroyed
						provider = { "o", 423649 },	-- Ancient Stone Ward
						coord = { 53.9, 65.4, ISLE_OF_DORN },
					}),
				},
			}),
			q(78574, {	-- Boss of the Bosk
				sourceQuests = { 78573 },	-- Keeper's Aid
				provider = { "n", 218333 },	-- Woldtender Igris
				coord = { 54.2, 65.3, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/1 Rotbark purified
						provider = { "i", 215142 },	-- Freydrin's Shillelagh
					}),
					objective(2, {	-- 0/1 Rotbark the Unfelled slain
						provider = { "n", 217670 },	-- Rotbark the Unfelled
						coord = { 52.8, 69.4, ISLE_OF_DORN },
					}),
					i(219769),	-- Sporefused Chainmail
					i(219767),	-- Sporefused Cowl
					i(219768),	-- Sporefused Greaves
					i(219766),	-- Sporefused Hood
				},
			}),
		}),
		header(HEADERS.AchCriteria, 20595.02, {	-- Behind Closed Doors
			q(80207, {	-- How Scandalous!
				sourceQuests = { 78536 },	-- Impossible Odds
				provider = { "n", 219393 },	-- Aldra
				coord = { 62.7, 21.7, DORNOGAL },
			}),
			q(79521, {	-- Seizing Evidence
				sourceQuests = { 80207 },	-- How Scandalous!
				provider = { "n", 219394 },	-- Peacekeeper Kragad
				coord = { 49.9, 49.3, DORNOGAL },
				groups = {
					objective(1, {	-- 0/3 Seized Shipment
						provider = { "i", 217498 },	-- Seized Shipment
					}),
					objective(2, {	-- 0/1 High-Quality Coal
						providers = {
							{ "i", 217500 },	-- High-Quality Coal
							{ "o", 429301 },	-- Shipment Crate
						},
					}),
					objective(3, {	-- 0/1 Moleskin Apron
						providers = {
							{ "i", 217501 },	-- Moleskin Apron
							{ "o", 432894 },	-- Shipment Crate
						},
					}),
					objective(4, {	-- 0/1 Assorted Chisels
						providers = {
							{ "i", 217499 },	-- Assorted Chisels
							{ "o", 432893 },	-- Shipment Crate
						},
					}),
				},
			}),
			q(79522, {	-- Withheld Information
				sourceQuests = { 79521 },	-- Seizing Evidence
				provider = { "n", 219394 },	-- Peacekeeper Kragad
				coord = { 49.9, 49.3, DORNOGAL },
			}),
			q(79523, {	-- Something Hidden
				sourceQuests = { 79522 },	-- Withheld Information
				provider = { "n", 219394 },	-- Peacekeeper Kragad
				coord = { 49.9, 49.3, DORNOGAL },
				groups = {
					objective(3, {	-- 0/1 Infused Underclay
						providers = {
							{ "i", 217502 },	-- Infused Underclay
							{ "o", 433090 },	-- Infused Underclay
						},
					}),
					objective(4, {	-- 0/1 Nerubian Silk Ropes
						providers = {
							{ "i", 217503 },	-- Nerubian Silk Ropes
							{ "o", 433109 },	-- Nerubian Silk Ropes
						},
					}),
					objective(5, {	-- 0/1 Bundle of Receipts
						providers = {
							{ "i", 217504 },	-- Bundle of Receipts
							{ "o", 433102 },	-- Bundle of Receipts
						},
					}),
					objective(6, {	-- 0/1 Bag of Glowing Shards
						providers = {
							{ "i", 217505 },	-- Bag of Glowing Shards
							{ "o", 433101 },	-- Bag of Glowing Shards
						},
					}),
					objective(7, {	-- 0/1 Crate 1
						provider = { "o", 432955 },	-- False-Bottomed Crate
						coord = { 50.9, 51.1, DORNOGAL },
					}),
					objective(8, {	-- 0/1 Crate 2
						provider = { "o", 432956 },	-- False-Bottomed Crate
						coord = { 51.1, 51.7, DORNOGAL },
					}),
					objective(9, {	-- 0/1 Crate 3
						provider = { "o", 432957 },	-- False-Bottomed Crate
						coord = { 51.3, 51.3, DORNOGAL },
					}),
				},
			}),
			q(79525, {	-- Report to the Councilward
				sourceQuests = { 79523 },	-- Something Hidden
				provider = { "n", 219394 },	-- Peacekeeper Kragad
				coord = { 49.9, 49.3, DORNOGAL },
			}),
			q(79542, {	-- The Councilward's Summons
				sourceQuests = {
					78838,	-- Cogs in the Machine
					79525,	-- Report to the Councilward
				},
				provider = { "n", 225426 },	-- Saradi
				coords = {
					{ 46.0, 47.2, DORNOGAL },
					{ 47.5, 32.7, THE_RINGING_DEEPS },	-- TODO: wrong?
				},
			}),
			q(79543, {	-- Dornogal's Benefactor
				sourceQuests = { 79542 },	-- The Councilward's Summons
				qgs = {
					217068,	-- Merrix
					217069,	-- Merrix
				},
				coord = { 55.2, 6.2, DORNOGAL },
			}),
			q(79544, {	-- Security Through Trade
				sourceQuests = { 79543 },	-- Dornogal's Benefactor
				provider = { "n", 217095 },	-- Merrix
				coord = { 49.3, 26.3, DORNOGAL },
			}),
			q(79545, {	-- The Market Reeve of the Forgegrounds
				sourceQuests = { 79544 },	-- Security Through Trade
				provider = { "n", 217072 },	-- Bevrusi
				coord = { 55.6, 50.2, DORNOGAL },
				groups = {
					objective(2, {	-- 0/1 Fresh Mug of Cinderbrew Mead
						provider = { "i", 219961 },	-- Fresh Mug of Cinderbrew Mead
					}),
					objective(7, {	-- 0/1 Loldren's Market Audit
						provider = { "i", 220115 },	-- Loldren's Market Audit
					}),
					objective(9, {	-- 0/1 Sizzling Magma Core
						providers = {
							{ "i", 211863 },	-- Sizzling Magma Core
							{ "o", 415584 },	-- Sizzling Magma Core
						},
						coord = { 50.2, 63.4, DORNOGAL },
					}),
					objective(11, {	-- 0/1 Completed Market Audit
						provider = { "i", 220116 },	-- Completed Market Audit
					}),
				},
			}),
			q(79176, {	-- Opals and Runes
				sourceQuests = { 79544 },	-- Security Through Trade
				provider = { "n", 217091 },	-- Vokgret
				coord = { 45.1, 48.9, DORNOGAL },
				qi = 218085,	-- Vial of Liquid Opal (PQI!)
				groups = {
					objective(1, {	-- 0/1 Speakeasy Passrune
						provider = { "i", 217414 },	-- Speakeasy Passrune
					}),
				},
			}),
			q(79546, {	-- The Machine Speakeasy
				sourceQuests = { 79176 },	-- Opals and Runes
				qgs = {
					219126,	-- Merrix
					217097,	-- Merrix
				},
				coord = { 60.5, 33.1, DORNOGAL },
			}),
			q(79526, {	-- Sedition
				sourceQuests = { 79546 },	-- The Machine Speakeasy
				provider = { "o", 429303 },	-- Angrily-Scrawled Poster
				coord = { 45.9, 47.2, DORNOGAL },
				groups = {
					i(223954),	-- Angrily-Scrawled Poster (QI!)
				},
			}),
			q(79527, {	-- Damage Mitigation
				sourceQuests = { 79526 },	-- Sedition
				provider = { "n", 219400 },	-- Merrix
				coord = { 55.6, 5.6, DORNOGAL },
				groups = {
					objective(1, {	-- 0/8 Seditious Posters torn down
						provider = { "o", 429345 },	-- Seditious Poster
						coord = { 55.6, 17.0, DORNOGAL },
					}),
				},
			}),
			q(79528, {	-- Dispelling Rumors
				sourceQuests = { 79526 },	-- Sedition
				provider = { "n", 219400 },	-- Merrix
				coord = { 55.6, 5.6, DORNOGAL },
			}),
			q(79529, {	-- Forcing My Hand
				sourceQuests = {
					79527,	-- Damage Mitigation
					79528,	-- Dispelling Rumors
				},
				provider = { "n", 219400 },	-- Merrix
				coord = { 55.6, 5.6, DORNOGAL },
			}),
			q(79530, {	-- Bad Business
				sourceQuests = { 79529 },	-- Forcing My Hand
				provider = { "n", 219475 },	-- Steelvein
				coord = { 55.6, 5.6, DORNOGAL },
				groups = {
					i(252756, {	-- Stonelight Countertop (DECOR!)
						timeline = { ADDED_11_2_7 },
					}),
				},
			}),
		}),
		header(HEADERS.AchCriteria, 20595.03, {	-- Seven Soldiers
			q(78996, {	-- Weapons and Warriors
				sourceQuests = { 78536 },	-- Impossible Odds
				provider = { "n", 214444 },	-- Aggartha
				coord = { 42.7, 71.7, ISLE_OF_DORN },
			}),
			q(78998, {	-- Frontline Farmers
				sourceQuests = { 78996 },	-- Weapons and Warriors
				provider = { "n", 215201 },	-- Aggartha
				coord = { 48.6, 83.0, ISLE_OF_DORN },
			}),
			q(78997, {	-- Pilfered Pearls
				sourceQuests = { 78996 },	-- Weapons and Warriors
				provider = { "n", 215201 },	-- Aggartha
				coord = { 48.6, 83.0, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/8 Pilfered Pearl
						provider = { "i", 212176 },	-- Pilfered Pearl
						coord = { 41.1, 73.0, ISLE_OF_DORN },
						crs = {
							214432,	-- Pearlfin Sparkleseeker
							214433,	-- Pearlfin Tiderunner
							214434,	-- Pearlfin Waterweaver
							214435,	-- Pearlfin Sea-Shaman
						},
					}),
				},
			}),
			q(78999, {	-- Heart of a Hero
				sourceQuests = {
					78998,	-- Frontline Farmers
					78997,	-- Pilfered Pearls
				},
				provider = { "n", 215327 },	-- Aggartha
				coord = { 48.3, 82.9, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/1 Burgle-Gurgle slain
						provider = { "n", 214545 },	-- Burgle-Gurgle
						coord = { 49.4, 83.8, ISLE_OF_DORN },
					}),
					objective(2, {	-- 0/1 Murgle-Whurgle slain
						provider = { "n", 214546 },	-- Murgle-Whurgle
						coord = { 51.0, 84.6, ISLE_OF_DORN },
					}),
					objective(3, {	-- 0/1 Purgle-Lurgle slain
						provider = { "n", 214544 },	-- Purgle-Lurgle
						coord = { 51.6, 82.4, ISLE_OF_DORN },
					}),
					i(219764),	-- Luminescent Pearl Band
					i(219765),	-- Sparkling Pearl Ring
				},
			}),
		}),
		header(HEADERS.AchCriteria, 20595.04, {	-- Lost Lord of the Storm
			q(78289, {	-- To Rambleshire
				sourceQuests = { 78536 },	-- Impossible Odds
				provider = { "n", 214352 },	-- Rooktender Otwin
				coord = { 32.8, 33.6, DORNOGAL },
			}),
			q(78291, {	-- Power Predators
				sourceQuests = { 78289 },	-- To Rambleshire
				provider = { "n", 211740 },	-- Rooktender Lufsela
				coord = { 61.4, 31.7, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/10 Mosswool predators slain
						providers = {
							{ "n", 212364 },	-- Stormtop Shalemaw
							{ "n", 214581 },	-- Stormtop Terralisk
							{ "n", 212335 },	-- Stormtop Rockeater
							{ "n", 212368 },	-- Stormtop Shalemaw Young
						},
						coords = {
							{ 58.2, 28.0, ISLE_OF_DORN },
							{ 62.2, 28.2, ISLE_OF_DORN },
							{ 57.0, 33.4, ISLE_OF_DORN },
						},
					}),
				},
			}),
			q(78290, {	-- Sleepy Sheep
				sourceQuests = { 78289 },	-- To Rambleshire
				provider = { "n", 211740 },	-- Rooktender Lufsela
				coord = { 61.4, 31.7, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/1 Lodestone
						providers = {
							{ "i", 210489 },	-- Lodestone
							{ "o", 410459 },	-- Highlands Lodestone
						},
					}),
					objective(2, {	-- 0/1 Lodestone charged by Shraubendre
						provider = { "n", 212363 },	-- Shraubendre
						coord = { 61.4, 31.6, ISLE_OF_DORN },
					}),
					objective(3, {	-- 0/1 Energized Lodestone
						provider = { "i", 211459 },	-- Energized Lodestone
					}),
				},
			}),
			q(78292, {	-- Lost Lord of the Storm
				sourceQuests = {
					78291,	-- Power Predators
					78290,	-- Sleepy Sheep
				},
				provider = { "n", 209918 },	-- Head Rancher Stenspor
				coord = { 59.7, 29.0, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/1 Durzan rescued
						provider = { "n", 212445 },	-- Durzan
						coord = { 55.6, 28.8, ISLE_OF_DORN },
					}),
					objective(2, {	-- 0/1 Rancher Tofstrun slain
						provider = { "n", 214560 },	-- Rancher Tofstrun
						coord = { 59.4, 29.2, ISLE_OF_DORN },
					}),
					objective(3, {	-- 0/1 Rancher Langan slain
						provider = { "n", 214561 },	-- Rancher Langan
						coord = { 59.8, 27.8, ISLE_OF_DORN },
					}),
					objective(4, {	-- 0/1 Rancher Silbarspra slain
						provider = { "n", 214559 },	-- Rancher Silbarspra
						coord = { 58.6, 28.0, ISLE_OF_DORN },
					}),
					objective(5, {	-- 0/1 Rancher Fuoleim slain
						provider = { "n", 214558 },	-- Rancher Fuoleim
						coord = { 59.6, 29.8, ISLE_OF_DORN },
					}),
					objective(6, {	-- 0/1 Rancher Kiespuch slain
						provider = { "n", 209901 },	-- Rancher Kiespuch
						coord = { 58.6, 30.2, ISLE_OF_DORN },
					}),
					objective(7, {	-- 0/1 Rancher Buhisan slain
						provider = { "n", 214557 },	-- Rancher Buhisan
						coord = { 58.6, 28.0, ISLE_OF_DORN },
					}),
					objective(8, {	-- 0/1 Rancher Kinnisant slain
						provider = { "n", 214556 },	-- Rancher Kinnisant
						coord = { 58.2, 30.0, ISLE_OF_DORN },
					}),
					objective(9, {	-- 0/3 Ranchers questioned
						providers = {
							{ "n", 209901 },	-- Rancher Kiespuch
							{ "n", 214556 },	-- Rancher Kinnisant
							{ "n", 214558 },	-- Rancher Fuoleim
							{ "n", 214560 },	-- Rancher Tofstrun
							{ "n", 226897 },	-- Rancher Ichabrud
							{ "n", 214557 },	-- Rancher Buhisan
							{ "n", 214559 },	-- Rancher Silbarspra
							{ "n", 214561 },	-- Rancher Langan
						},
					}),
					objective(10, {	-- 0/4 Durzan found
						provider = { "o", 411479 },	-- Nerubian Webbing
						coord = { 55.6, 28.9, ISLE_OF_DORN },
					}),
				},
			}),
			q(78293, {	-- Their Moss, Our Gain
				sourceQuests = { 78292 },	-- Lost Lord of the Storm
				provider = { "n", 209918 },	-- Head Rancher Stenspor
				coord = { 58.7, 30.3, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/8 Electrified Mosswool
						provider = { "i", 211858 },	-- Electrified Mosswool
					}),
					objective(3, {	-- 0/1 Durzan fed
						provider = { "o", 411747 },	-- Harvested Mosswool
						coord = { 58.7, 30.3, ISLE_OF_DORN },
					}),
				},
			}),
			q(78294, {	-- Thunderhead Butt
				sourceQuests = { 78293 },	-- Their Moss, Our Gain
				provider = { "n", 211740 },	-- Rooktender Lufsela
				coord = { 58.8, 30.2, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/1 Durzan slain
						provider = { "n", 213106 },	-- Durzan
					}),
				},
			}),
		}),
		header(HEADERS.AchCriteria, 20595.05, {	-- Hope, An Anomaly
			q(78469, {	-- Prairie Fever
				sourceQuests = { 78536 },	-- Impossible Odds
				provider = { "n", 217961 },	-- Hreka
				coord = { 41.8, 70.8, ISLE_OF_DORN },
			}),
			q(79692, {	-- Buried, Not Forgotten
				sourceQuests = { 78469 },	-- Prairie Fever
				provider = { "n", 216094 },	-- Kodun
				coord = { 42.3, 73.3, ISLE_OF_DORN },
				groups = {
					objective(2, {	-- 0/1 Modhina found
						provider = { "n", 219218 },	-- Modhina
						coord = { 34.6, 74.2, ISLE_OF_DORN },
					}),
					objective(3, {	-- 0/1 Modhina's Notes
						provider = { "i", 217107 },	-- Modhina's Notes
						crs = {
							217963,	-- Festering Sporemass
							218423,	-- Acute Blightspore
						},
					}),
					objective(4, {	-- 0/1 Modhina's Bag of Ore
						provider = { "i", 217108 },	-- Modhina's Bag of Ore
						crs = {
							217963,	-- Festering Sporemass
							218423,	-- Acute Blightspore
						},
					}),
					objective(5, {	-- 0/1 Memory Gem Fragment
						provider = { "i", 215464 },	-- Memory Gem Fragment
						crs = {
							217963,	-- Festering Sporemass
							218423,	-- Acute Blightspore
						},
					}),
				},
			}),
			q(79691, {	-- Monsters in the Dark
				sourceQuests = { 78469 },	-- Prairie Fever
				provider = { "n", 216094 },	-- Kodun
				coord = { 42.3, 73.3, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/1 Ashen Stonestalker slain
						provider = { "n", 217624 },	-- Ashen Stonestalker
						coord = { 34.8, 74.0, ISLE_OF_DORN },
					}),
				},
			}),
			q(79703, {	-- Hope, An Anomaly
				sourceQuests = {
					79692,	-- Buried, Not Forgotten
					79691,	-- Monsters in the Dark
				},
				provider = { "n", 217961 },	-- Hreka
				coord = { 39.7, 78.9, ISLE_OF_DORN },
				groups = {
					i(219920),	-- Hreka's Pot-Making Kit
					i(223843),	-- Personally Crafted Mug
				},
			}),
		}),
		header(HEADERS.AchCriteria, 20595.06, {	-- The Hermit
			q(78754, {	-- Lost Delivery
				sourceQuests = { 78536 },	-- Impossible Odds
				provider = { "o", 423987 },	-- Dropped Package
				coords = {
					{ 55.1, 59.3, ISLE_OF_DORN },
					{ 55.5, 56.5, ISLE_OF_DORN },
					{ 68.7, 52.5, ISLE_OF_DORN },
					{ 61.5, 33.2, ISLE_OF_DORN },
				},
			}),
			q(78757, {	-- Honey and Clay the Pain Away
				sourceQuests = { 78754 },	-- Lost Delivery
				provider = { "n", 213691 },	-- Harmot
				coord = { 67.0, 43.8, ISLE_OF_DORN },
			}),
			q(78758, {	-- Pulse within the Earth
				sourceQuests = { 78757 },	-- Honey and Clay the Pain Away
				provider = { "n", 213691 },	-- Harmot
				coord = { 67.0, 43.8, ISLE_OF_DORN },
			}),
			q(78755, {	-- Playing in the Mud
				sourceQuests = { 78758 },	-- Pulse within the Earth
				provider = { "n", 214921 },	-- Harmot
				coord = { 67.0, 47.3, ISLE_OF_DORN },
				groups = {
					o(413246, {	-- Elemental Silt Mound
						i(211485, {	-- Elementally Charged Silt (QI!)
							cost = {
								{ "i", 211483, 1 },	-- 1x Frenzied Sand Globule
								{ "i", 211484, 1 },	-- 1x Frenzied Water Globule
							},
						}),
					}),
					i(211483),	-- Frenzied Sand Globule (QI!)
					i(211484),	-- Frenzied Water Globule (QI!)
				},
			}),
			q(78756, {	-- Lots and Lots of FIre Honey
				sourceQuests = { 78758 },	-- Pulse within the Earth
				provider = { "n", 214922 },	-- Harvester Farnee
				coord = { 67.0, 47.3, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/1 Enormous Glob of Fire Honey
						provider = { "i", 211489 },	-- Enormous Glob of Fire Honey
						coord = { 70.4, 43.0, ISLE_OF_DORN },
						cr = 217833,	-- Coalesced Living Honey
					}),
				},
			}),
			q(78759, {	-- To Wake a Giant
				sourceQuests = {
					78756,	-- Lots and Lots of FIre Honey
					78755,	-- Playing in the Mud
				},
				provider = { "n", 214921 },	-- Harmot
				coord = { 67.0, 47.3, ISLE_OF_DORN },
				groups = {
					i(228380),	-- Earthmender's Signet
				},
			}),
		}),
		header(HEADERS.AchCriteria, 20595.07, {	-- A Titanic Expedition
			q(79724, {	-- A Titanic Expedition!
				sourceQuests = { 78536 },	-- Impossible Odds
				provider = { "n", 217763 },	-- Rannan Korren
				coord = { 58.8, 28.3, ISLE_OF_DORN },
			}),
			q(79726, {	-- "Cataloguing"
				sourceQuests = { 79724 },	-- A Titanic Expedition!
				provider = { "n", 217656 },	-- Tuberros
				coord = { 77.9, 30.3, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/7 Titan Artifact
						providers = {
							{ "i", 215233 },	-- Titan Artifact
							{ "o", 423612 },	-- Titan Artifacts
						},
					}),
				},
			}),
			q(79725, {	-- Not a Heating Pack
				sourceQuests = { 79724 },	-- A Titanic Expedition!
				provider = { "n", 217828 },	-- Rannan Korren
				coord = { 77.9, 30.3, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/12 Gorlocs slain
						providers = {
							{ "n", 220246 },	-- Shimmerfin Mender
							{ "n", 220249 },	-- Shimmerfin Oracle
							{ "n", 220252 },	-- Shimmerfin Scrapper
						},
						coords = {
							{ 79.8, 29.8, ISLE_OF_DORN },
							{ 80.6, 29.6, ISLE_OF_DORN },
							{ 79.0, 29.0, ISLE_OF_DORN },
						},
					}),
				},
			}),
			q(79727, {	-- Because It's Shiny
				sourceQuests = {
					79726,	-- "Cataloguing"
					79725,	-- Not a Heating Pack
				},
				provider = { "n", 217659 },	-- Tharessa Sunstrand
				coord = { 77.9, 30.3, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/1 Titan Artifact
						provider = { "i", 215234 },	-- Titan Artifact
						coord = { 80.4, 30.8, ISLE_OF_DORN },
						cr = 220308,	-- Gramwharl
					}),
				},
			}),
			q(79728, {	-- It's Probably Nothing
				sourceQuests = { 79727 },	-- Because It's Shiny
				provider = { "n", 217828 },	-- Rannan Korren
				coord = { 77.9, 30.3, ISLE_OF_DORN },
			}),
		}),
		header(HEADERS.AchCriteria, 20595.08, {	-- Remember Me, Earthen
			q(81661, {	-- To Mourning Rise
				sourceQuests = { 78536 },	-- Impossible Odds
				provider = { "n", 221355 },	-- Urtago
				coord = { 55.7, 56.0, ISLE_OF_DORN },
				isBreadcrumb = true,
			}),
			q(78743, {	-- Before I Depart
				sourceQuests = { 81661 },	-- To Mourning Rise
				provider = { "n", 213184 },	-- Korgran
				coord = { 57.4, 42.8, ISLE_OF_DORN },
			}),
			q(78744, {	-- Honor Their Memories
				sourceQuests = { 78743 },	-- Before I Depart
				provider = { "n", 213687 },	-- Urtago
				coord = { 61.7, 41.6, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/1 Deck of Cards placed
						provider = { "o", 413918 },	-- Deck of Cards
						coord = { 62.1, 41.5, ISLE_OF_DORN },
					}),
					objective(2, {	-- 0/1 Earthen Figurine placed
						provider = { "o", 413925 },	-- Earthen Figurine
						coord = { 62.0, 41.7, ISLE_OF_DORN },
					}),
					objective(3, {	-- 0/1 Precious Gem placed
						provider = { "o", 413924 },	-- Precious Gem
						coord = { 62.5, 41.0, ISLE_OF_DORN },
					}),
					objective(4, {	-- 0/100% Kobold Infestation dealt with
						providers = {
							{ "n", 215236 },	-- Candlelit Desecrator
							{ "n", 218658 },	-- Candlelit Pebblemaker
						},
						coord = { 62.0, 41.6, ISLE_OF_DORN },
					}),
				},
			}),
			q(78745, {	-- You No Take Plunder!
				sourceQuests = { 78744 },	-- Honor Their Memories
				provider = { "n", 213687 },	-- Urtago
				coord = { 61.7, 41.6, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/3 Earthen Belongings
						providers = {
							{ "i", 211428 },	-- Earthen Belongings
							{ "o", 414199 },	-- Pile of Earthen Belongings
						},
						coords = {
							{ 62.7, 44.3, ISLE_OF_DORN },
							{ 63.2, 43.3, ISLE_OF_DORN },
							{ 63.8, 42.3, ISLE_OF_DORN },
						},
					}),
				},
			}),
			q(78746, {	-- Laws Apply to All
				sourceQuests = { 78744 },	-- Honor Their Memories
				provider = { "n", 213687 },	-- Urtago
				coord = { 61.7, 41.6, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/12 Kobold Invader slain
						providers = {
							{ "n", 213197 },	-- Candlelit Lootsnatcher
							{ "n", 213683 },	-- Candlelit Boomer
							{ "n", 213685 },	-- Candlelit Hexthrower
						},
						coords = {
							{ 62.6, 44.2, ISLE_OF_DORN },
							{ 64.2, 41.4, ISLE_OF_DORN },
							{ 62.6, 43.2, ISLE_OF_DORN },
						},
					}),
				},
			}),
			q(78748, {	-- Cutting the Wick
				sourceQuests = {
					78745,	-- You No Take Plunder!
					78746,	-- Laws Apply to All
				},
				provider = { "n", 213688 },	-- Urtago
				coord = { 63.3, 42.6, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/1 Hairless the Menace Slain
						provider = { "n", 213550 },	-- Hairless the Menace
						coord = { 64.6, 42.4, ISLE_OF_DORN },
					}),
					objective(2, {	-- 0/1 Workmaster Earwax Slain
						provider = { "n", 213195 },	-- Workmaster Earwax
						coord = { 64.2, 44.0, ISLE_OF_DORN },
					}),
					objective(3, {	-- 0/1 Workmaster Nast Slain
						provider = { "n", 213200 },	-- Workmaster Nast
						coord = { 63.2, 44.8, ISLE_OF_DORN },
					}),
				},
			}),
			q(78747, {	-- The Great Collapse
				sourceQuests = {
					78745,	-- You No Take Plunder!
					78746,	-- Laws Apply to All
				},
				provider = { "n", 213688 },	-- Urtago
				coord = { 63.3, 42.6, ISLE_OF_DORN },
				qi = 211435,	-- Explosive Sticks (PQI!)
				groups = {
					objective(1, {	-- 0/3 Kobold Tunnels destroyed
						provider = { "n", 214279 },	-- Kobold Tunnel
						coord = { 62.8, 44.6, ISLE_OF_DORN },
					}),
				},
			}),
			q(78749, {	-- Who Runs this Fine Establishment?
				sourceQuests = {
					78748,	-- Cutting the Wick
					78747,	-- The Great Collapse
				},
				provider = { "n", 213688 },	-- Urtago
				coord = { 63.3, 42.6, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/1 Grand-Heister Bokk slain
						provider = { "n", 213679 },	-- Grand-Heister Bokk
						coord = { 62.4, 38.6, ISLE_OF_DORN },
					}),
				},
			}),
			q(79335, {	-- One More Tradition
				sourceQuests = { 78749 },	-- Who Runs this Fine Establishment?
				provider = { "n", 213184 },	-- Korgran
				coord = { 57.7, 42.7, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/5 Charged Core
						provider = { "i", 213002 },	-- Charged Core
						crs = {
							216017,	-- Great Stormfang
							218401,	-- Scavenging Stormfang
						},
					}),
					objective(2, {	-- 0/5 Clump of Ore
						providers = {
							{ "i", 213001 },	-- Clump of Ore
							{ "o", 420730 },	-- Vein of Ore
						},
						coords = {
							{ 58.3, 42.3, ISLE_OF_DORN },
							{ 59.4, 40.2, ISLE_OF_DORN },
							{ 59.4, 43.9, ISLE_OF_DORN },
							{ 59.5, 41.5, ISLE_OF_DORN },
							{ 59.7, 39.1, ISLE_OF_DORN },
							{ 60.4, 42.5, ISLE_OF_DORN },
							{ 60.5, 43.6, ISLE_OF_DORN },
							{ 60.6, 45.0, ISLE_OF_DORN },
							{ 60.7, 40.4, ISLE_OF_DORN },
							{ 60.7, 41.6, ISLE_OF_DORN },
						},
					}),
				},
			}),
			q(79336, {	-- The Forging of Memories
				sourceQuests = { 79335 },	-- One More Tradition
				provider = { "n", 216169 },	-- Korgran
				coord = { 57.3, 42.2, ISLE_OF_DORN },
				groups = {
					i(219413),	-- Schematic: Stonebound Lantern (RECIPE!)
				},
			}),
			q(79337, {	-- The Last Journey
				sourceQuests = { 79336 },	-- The Forging of Memories
				provider = { "n", 216169 },	-- Korgran
				coord = { 57.3, 42.2, ISLE_OF_DORN },
			}),
			q(79338, {	-- The Lost Earthen
				sourceQuests = { 79337 },	-- The Last Journey
				provider = { "n", 213187 },	-- Urtago
				coord = { 57.8, 42.7, ISLE_OF_DORN },
				groups = {
					objective(2, {	-- 0/1 Korgran's Lantern
						providers = {
							{ "i", 216677 },	-- Korgran's Lantern
							{ "o", 424253 },	-- Korgran's Lantern
						},
					}),
				},
			}),
			q(79339, {	-- A Change of Tradition
				sourceQuests = { 79338 },	-- The Lost Earthen
				provider = { "n", 216878 },	-- Urtago
				coord = { 62.0, 43.9, ISLE_OF_DORN },
			}),
			q(79341, {	-- Cleansing Ashes
				sourceQuests = { 79339 },	-- A Change of Tradition
				provider = { "n", 216173 },	-- Urtago
				coord = { 69.8, 56.8, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/6 Ashenfold
						providers = {
							{ "i", 213157 },	-- Ashenfold
							{ "o", 420734 },	-- Ashenfold
						},
					}),
				},
			}),
			q(79340, {	-- Tools of Declaration
				sourceQuests = { 79339 },	-- A Change of Tradition
				provider = { "n", 216173 },	-- Urtago
				coord = { 69.8, 56.8, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/4 Pristine Horn
						provider = { "i", 213171 },	-- Pristine Horn
						coord = { 66.4, 56.4, ISLE_OF_DORN },
						cr = 216970,	-- Shalehorn Impaler
					}),
				},
			}),
			q(79342, {	-- As He Departs
				sourceQuests = {
					79341,	-- Cleansing Ashes
					79340,	-- Tools of Declaration
				},
				provider = { "n", 216173 },	-- Urtago
				coord = { 69.8, 56.8, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/1 Incense placed
						provider = { "o", 420761 },	-- Incense
						coord = { 69.8, 56.8, ISLE_OF_DORN },
					}),
					i(217041),	-- Horn of Declaration
				},
			}),
			q(82895, {	-- The Weight of Duty
				sourceQuests = { 79342 },	-- As He Departs
				provider = { "n", 224930 },	-- Urtago
				coord = { 69.9, 57.0, ISLE_OF_DORN },
				groups = {
					objective(5, {	-- 0/1 Carved Placard
						provider = { "i", 224550 },	-- Carved Placard
					}),
					i(253034, {	-- Fallside Lantern (DECOR!)
						timeline = { ADDED_11_2_7 },
					}),
				},
			}),
		}),
		header(HEADERS.AchCriteria, 20595.09, {	-- Brotherhood in the Skolzgal Wood
			q(80456, {	-- A Sassy Arathi
				sourceQuests = { 78630 },	-- The Rise of the Reckoning
				provider = { "n", 219437 },	-- Dornogal Citizen
				coord = { 55.4, 55.8, ISLE_OF_DORN },
				isBreadcrumb = true,
			}),
			q(80209, {	-- An Oddball in Dornogal
				sourceQuests = { 80456 },	-- A Sassy Arathi
				provider = { "n", 222224 },	-- Peacekeeper Leif
				coord = { 54.4, 19.3, DORNOGAL },
			}),
			q(80210, {	-- Found Around the Unbound
				sourceQuests = { 80209 },	-- An Oddball in Dornogal
				provider = { "n", 222268 },	-- Peacekeeper Leif
				coord = { 67.2, 18.7, DORNOGAL },
			}),
			q(80211, {	-- The Pillage of Freywold Village
				sourceQuests = { 80210 },	-- Found Around the Unbound
				provider = { "n", 222314 },	-- Peacekeeper Leif
				coord = { 42.7, 71.0, ISLE_OF_DORN },
			}),
			q(80212, {	-- The Abductors' Obstructors
				sourceQuests = { 80211 },	-- The Pillage of Freywold Village
				provider = { "n", 222314 },	-- Peacekeeper Leif
				coord = { 42.7, 71.0, ISLE_OF_DORN },
			}),
			q(80213, {	-- Holy Fire in Rambleshire
				sourceQuests = { 80212 },	-- The Abductors' Obstructors
				provider = { "n", 222352 },	-- Lamplighter Kaerter
				coord = { 57.6, 30.1, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/1 Use a Flashfire Thurible to reveal a Nightshade Abductor
						provider = { "i", 224104 },	-- Flashfire Thurible
					}),
					objective(2, {	-- 0/6 Nightshade Abductor slain
						provider = { "n", 224372 },	-- Nightshade Abductor
						coord = { 59.6, 29.8, ISLE_OF_DORN },
					}),
					objective(3, {	-- 0/1 Nightshade Letter
						provider = { "i", 224118 },	-- Nightshade Letter
						coord = { 59.6, 29.8, ISLE_OF_DORN },
						cr = 224372,	-- Nightshade Abductor
					}),
				},
			}),
			q(80214, {	-- A Time to Kill at the Lumber Mill
				sourceQuests = { 80213 },	-- Holy Fire in Rambleshire
				provider = { "n", 222356 },	-- Lamplighter Kaerter
				coord = { 62.1, 30.7, ISLE_OF_DORN },
			}),
			q(80215, {	-- Ungirthin' the Earthen
				sourceQuests = { 80214 },	-- A Time to Kill at the Lumber Mill
				provider = { "n", 222360 },	-- Lamplighter Kaerter
				coord = { 67.0, 31.2, ISLE_OF_DORN },
			}),
			q(80216, {	-- Concealed in the Weald
				sourceQuests = { 80214 },	-- A Time to Kill at the Lumber Mill
				provider = { "n", 222358 },	-- Peacekeeper Leif
				coord = { 67.1, 31.3, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/100% Eliminate Shadowsilk forces at the Skolzgal Mill
						providers = {
							{ "n", 224844 },	-- Shadowsilk Wallclimber
							{ "n", 224845 },	-- Shadowsilk Woodwebber
							{ "n", 224846 },	-- Shadowsilk Burrower
							{ "n", 224843 },	-- Shadowsilk Taskmaster
							{ "n", 224842 },	-- Shadowsilk Jailer
						},
					}),
				},
			}),
			q(80217, {	-- A Lamplight for the Shipwright
				sourceQuests = {
					80216,	-- Concealed in the Weald
					80215,	-- Ungirthin' the Earthen
				},
				provider = { "n", 222362 },	-- Peacekeeper Leif
				coord = { 65.9, 24.7, ISLE_OF_DORN },
				groups = {
					objective(2, {	-- 0/2 Shipwright Bodyguards slain
						providers = {
							{ "n", 225218 },	-- Shipwright Bodyguard
							{ "n", 225219 },	-- Shipwright Bodyguard
						},
						coord = { 63.6, 22.8, ISLE_OF_DORN },
					}),
				},
			}),
			q(80218, {	-- Up to No Good Down in Silkwood
				sourceQuests = { 80217 },	-- A Lamplight for the Shipwright
				provider = { "n", 222364 },	-- Lamplighter Kaerter
				coord = { 66.0, 23.9, ISLE_OF_DORN },
			}),
			q(83181, {	-- Best Friends, Same Ends
				sourceQuests = { 80217 },	-- A Lamplight for the Shipwright
				provider = { "n", 222363 },	-- Peacekeeper Leif
				coord = { 66.0, 23.86, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/1 Shipwright Isaebela slain
						provider = { "n", 219801 },	-- Shipwright Isaebela
						coord = { 64.4, 21.2, ISLE_OF_DORN },
					}),
					objective(2, {	-- 0/1 Shadowspinner Azarak slain
						provider = { "n", 222612 },	-- Shadowspinner Azarak
						coord = { 64.4, 21.2, ISLE_OF_DORN },
					}),
					i(223456),	-- Algari Cinch
					i(223464),	-- Algari Heavy Gauntlets
					i(223441),	-- Algari Scouting Boots
					i(223424),	-- Algari-weave Cord
				},
			}),
		}),
		header(HEADERS.AchCriteria, 20595.10, {	-- All Ore Nothing
			q(82792, {	-- All Ore Nothing
				sourceQuests = {
					78536,	-- Impossible Odds
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 218535 },	-- Germira
				coord = { 41.1, 72.1, ISLE_OF_DORN },
			}),
			q(82796, {	-- Third Mine Blind
				sourceQuests = { 82792 },	-- All Ore Nothing
				provider = { "n", 224707 },	-- Alvegar
				coord = { 45.9, 62.9, ISLE_OF_DORN },
			}),
			q(82797, {	-- Hit Rock Bottom
				sourceQuests = { 82796 },	-- Third Mine Blind
				provider = { "n", 224707 },	-- Alvegar
				coord = { 47.3, 61.6, ISLE_OF_DORN },
			}),
			q(82798, {	-- An Opal of Mine
				sourceQuests = { 82797 },	-- Hit Rock Bottom
				provider = { "n", 224708 },	-- Cenderragg
				coord = { 48.6, 60.9, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/8 Opal Ore
						providers = {
							{ "i", 224808 },	-- Opal Ore
							{ "o", 454189 },	-- Opal Ore
						},
					}),
				},
			}),
			q(82799, {	-- Web Beats Rock
				sourceQuests = { 82797 },	-- Hit Rock Bottom
				provider = { "n", 224708 },	-- Cenderragg
				coord = { 48.6, 60.9, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/6 Opalcreg miners saved
						provider = { "n", 226292 },	-- Opalcreg Worker
						coord = { 47.0, 61.2, ISLE_OF_DORN },
					}),
				},
			}),
			q(82800, {	-- A Sedimental Moment
				sourceQuests = {
					82798,	-- An Opal of Mine
					82799,	-- Web Beats Rock
				},
				provider = { "n", 224708 },	-- Cenderragg
				coord = { 47.4, 60.9, ISLE_OF_DORN },
			}),
			q(82801, {	-- Beetlejeweled
				sourceQuests = { 82800 },	-- A Sedimental Moment
				provider = { "n", 224708 },	-- Cenderragg
				coord = { 47.4, 60.9, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/1 Kix'arak slain
						provider = { "n", 224710 },	-- Kix'arak <The Overseer>
						coord = { 45.6, 62.0, ISLE_OF_DORN },
					}),
					i(228375),	-- Belt of Kix'arak's Bane
					i(228376),	-- Boots of Kix'arak's Bane
					i(228377),	-- Gauntlets of Kix'arak's Bane
					i(228374),	-- Shoulders of Kix'arak's Bane
				},
			}),
		}),
		header(HEADERS.Item, 228217, {	-- Design: Solid Amber
			q(82441, {	-- For The Love of Gems
				-- sourceQuests = { x },	-- ?
				provider = { "n", 223637 },	-- Natalia Pearce
				coord = { 43.0, 70.0, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/1 Talk to Betta
						provider = { "n", 223648 },	-- Betta
						coord = { 41.6, 71.8, ISLE_OF_DORN },
					}),
					objective(2, {	-- 0/1 Talk to Kurron
						provider = { "n", 223652 },	-- Kurron
						coord = { 40.8, 71.8, ISLE_OF_DORN },
					}),
					objective(3, {	-- 0/1 Talk to Maluc
						provider = { "n", 223649 },	-- Maluc
						coord = { 41.6, 75.0, ISLE_OF_DORN },
					}),
				},
			}),
			q(82465, {	-- Precious Gems
				sourceQuests = { 82441 },	-- For The Love of Gems
				provider = { "n", 223637 },	-- Natalia Pearce
				coord = { 43.0, 70.0, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/1 Meet Natalia outside the cave
						provider = { "n", 223923 },	-- Natalia Pearce
						coord = { 33.4, 80.2, ISLE_OF_DORN },
					}),
				},
			}),
			q(82466, {	-- What We Do For Gems
				sourceQuests = { 82465 },	-- Precious Gems
				provider = { "n", 223924 },	-- Natalia Pearce
				coord = { 33.9, 79.6, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/4 Igneous Core
						provider = { "i", 223891 },	-- Igneous Core
						coord = { 33.0, 80.0, ISLE_OF_DORN },
						cr = 223657,	-- Igneous Elemental
					}),
				},
			}),
			q(82467, {	-- Gems Are Forever
				sourceQuests = { 82466 },	-- What We Do For Gems
				provider = { "n", 223924 },	-- Natalia Pearce
				coord = { 33.9, 79.6, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/1 First core placed
						provider = { "o", 447484 },	-- Igneous Core
						coord = { 33.8, 79.5, ISLE_OF_DORN },
					}),
					objective(2, {	-- 0/1 Second core placed
						provider = { "o", 447825 },	-- Igneous Core
						coord = { 33.9, 79.6, ISLE_OF_DORN },
					}),
					objective(3, {	-- 0/1 Third core placed
						provider = { "o", 447826 },	-- Igneous Core
						coord = { 33.9, 79.5, ISLE_OF_DORN },
					}),
					objective(4, {	-- 0/1 Fourth core placed
						provider = { "o", 447828 },	-- Igneous Core
						coord = { 33.9, 79.5, ISLE_OF_DORN },
					}),
					objective(6, {	-- 0/1 Defeat Basalteous
						provider = { "n", 223932 },	-- Basalteous
						coord = { 33.8, 79.4, ISLE_OF_DORN },
					}),
					i(228217),	-- Design: Solid Amber (RECIPE!)
				},
			}),
		}),
		------ Dagran & Brinthe ------
		q(83081, {	-- Not Enough Minerals
			sourceQuests = { 78536 },	-- Impossible Odds
			provider = { "n", 225451 },	-- Dagran Thaurissan II
			coord = { 44.8, 64.4, ISLE_OF_DORN },
			groups = {
				objective(1, {	-- 0/6 Opals collected
					provider = { "o", 454530 },	-- Loose Opal Mound
					coord = { 45.4, 64.0, ISLE_OF_DORN },
				}),
			},
		}),
		q(83082, {	-- The Opalfront
			sourceQuests = { 78536 },	-- Impossible Odds
			provider = { "n", 225454 },	-- Peacekeeper Hektare
			coord = { 44.8, 64.3, ISLE_OF_DORN },
			groups = {
				objective(1, {	-- 0/8 Nerubian Skirmisher slain
					provider = { "n", 224150 },	-- Nerubian Skirmisher
					coord = { 48.2, 61.8, ISLE_OF_DORN },
				}),
				objective(2, {	-- 0/6 Nerubian Webspinner slain
					provider = { "n", 224149 },	-- Nerubian Webspinner
					coord = { 48.2, 61.0, ISLE_OF_DORN },
				}),
			},
		}),
		q(78465, {	-- Golgrin's Reach
			sourceQuests = {
				83081,	-- Not Enough Minerals
				83082,	-- The Opalfront
			},
			provider = { "n", 225451 },	-- Dagran Thaurissan II
			coord = { 44.8, 64.4, ISLE_OF_DORN },
		}),
		q(78467, {	-- Charge for a Charge
			sourceQuests = { 78465 },	-- Golgrin's Reach
			provider = { "n", 225478 },	-- Speaker Brinthe
			coord = { 61.7, 70.2, ISLE_OF_DORN },
			groups = {
				objective(2, {	-- 0/1 Power Cell
					providers = {
						{ "i", 215177 },	-- Power Cell
						{ "o", 423596 },	-- Sand Pile
					},
				}),
				objective(3, {	-- 0/1 Power Cell
					providers = {
						{ "i", 215179 },	-- Power Cell
						{ "o", 423602 },	-- Sand Pile
					},
				}),
				objective(4, {	-- 0/1 Power Cell
					providers = {
						{ "i", 215180 },	-- Power Cell
						{ "o", 423603 },	-- Sand Pile
					},
				}),
			},
		}),
		q(79716, {	-- The History Beneath Us
			sourceQuests = { 78465 },	-- Golgrin's Reach
			provider = { "n", 225453 },	-- Dagran Thaurissan II
			coord = { 61.6, 70.2, ISLE_OF_DORN },
			groups = {
				objective(1, {	-- 0/20 Shattered Relic Fragments
					providers = {
						{ "i", 225886 },	-- Shattered Relic Fragments
						{ "o", 422701 },	-- Swirling Debris
					},
					coord = { 61.6, 70.1, ISLE_OF_DORN },
				}),
			},
		}),
		q(79213, {	-- The Anachronism
			sourceQuests = {
				78467,	-- Charge for a Charge
				79716,	-- The History Beneath Us
			},
			provider = { "n", 225478 },	-- Speaker Brinthe
			coord = { 61.7, 70.2, ISLE_OF_DORN },
			groups = {
				objective(1, {	-- 0/1 Power cells inserted
					provider = { "o", 423845 },	-- Excavated Console
					coord = { 61.7, 70.0, ISLE_OF_DORN },
				}),
				objective(2, {	-- 0/1 Titan Emitter
					providers = {
						{ "i", 212602 },	-- Titan Emitter
						{ "o", 423688 },	-- Titan Device
					},
				}),
				objective(4, {	-- 0/1 Sargassum Guardian slain
					provider = { "n", 212582 },	-- Sargassum Guardian
					coord = { 62.6, 72.0, ISLE_OF_DORN },
				}),
			},
		}),
		q(83083, {	-- A Place Forgotten
			sourceQuests = { 79213 },	-- The Anachronism
			provider = { "n", 225478 },	-- Speaker Brinthe
			coord = { 61.7, 70.2, ISLE_OF_DORN },
		}),
		q(83084, {	-- The Old Orders
			sourceQuests = { 83083 },	-- A Place Forgotten
			provider = { "n", 226841 },	-- Speaker Brinthe
			coord = { 44.9, 20.6, ISLE_OF_DORN },
			groups = {
				objective(1, {	-- 0/1 Forgotten Weapon Rack inspected
					provider = { "o", 455115 },	-- Forgotten Weapon Rack
					coord = { 44.7, 20.8, ISLE_OF_DORN },
				}),
				objective(2, {	-- 0/1 Petrified Ironwood Parchment
					providers = {
						{ "i", 226015 },	-- Petrified Ironwood Parchment
						{ "o", 455170 },	-- Crumbling Ironwood Parchment
					},
				}),
				objective(5, {	-- 0/1 Titan Emitter
					provider = { "i", 225887 },	-- Titan Emitter
				}),
			},
		}),
		q(83087, {	-- The Old Guard
			sourceQuests = { 83084 },	-- The Old Orders
			provider = { "n", 225472 },	-- Dagran Thaurissan II
			coord = { 44.9, 20.6, ISLE_OF_DORN },
			groups = {
				objective(3, {	-- 0/1 Titan Emitter
					provider = { "i", 225887 },	-- Titan Emitter
				}),
				i(225888),	-- Titan Emitter (QI!)
				i(228369),	-- Reconstructed Ledger
			},
		}),
		------ Birdman ------
		q(82680, {	-- Birdman of the Three Shields
			sourceQuests = { 78536 },	-- Impossible Odds
			provider = { "n", 224394 },	-- Harmot
			coord = { 60.2, 28.4, ISLE_OF_DORN },
			isBreadcrumb = true,
		}),
		q(82681, {	-- Cloudrook Down
			sourceQuests = { 82680 },	-- Birdman of the Three Shields
			provider = { "n", 224392 },	-- Olbarig
			coord = { 74.6, 19.7, ISLE_OF_DORN },
			groups = {
				objective(1, {	-- 0/12 Elementals slain
					providers = {
						{ "n", 225900 },	-- Riled Sandtwister
						{ "n", 225905 },	-- Riled Dirtdiver
						{ "n", 227388 },	-- Riled Dustdevil
						{ "n", 225901 },	-- Riled Kelpcoil
						{ "n", 225904 },	-- Riled Rockwalker
						{ "n", 225906 },	-- Riled Dustdevil
					},
				}),
			},
		}),
		q(82682, {	-- Elemental Hors D'Oeuvres
			sourceQuests = { 82681 },	-- Cloudrook Down
			provider = { "n", 224392 },	-- Olbarig
			coord = { 74.6, 19.7, ISLE_OF_DORN },
			groups = {
				objective(1, {	-- 0/10 Electric Eel
					provider = { "i", 232510 },	-- Electric Eel
				}),
				objective(2, {	-- 0/10 Electric Eel
					provider = { "n", 224572 },	-- Electric Eel
				}),
				i(224119),	-- Electric Eel (QI!)
			},
		}),
		q(82768, {	-- Cloud Fishing
			sourceQuests = { 82682 },	-- Elemental Hors D'Oeuvres
			provider = { "n", 224392 },	-- Olbarig
			coord = { 74.6, 19.7, ISLE_OF_DORN },
			groups = {
				objective(2, {	-- 0/1 Electric Eel
					provider = { "i", 224119 },	-- Electric Eel
					coord = { 77.2, 18.8, ISLE_OF_DORN },
					cr = 225889,	-- Angry Sandsnapper
				}),
				i(228371),	-- Olbarig's Old Bracers
				i(228372),	-- Olbarig's Old Cuffs
				i(228373),	-- Olbarig's Old Vambraces
				i(228370),	-- Olbarig's Old Wristwraps
			},
		}),
		------ Miscellaneous ------
		q(79686, {	-- Concerning Fungarians
			provider = { "o", 428135 },	-- Discarded Botanist Notes
			coord = { 35.8, 77.1, ISLE_OF_DORN },
			groups = {
				objective(2, {	-- 0/1 Log Entry 467-21-5
					providers = {
						{ "i", 216882 },	-- Log Entry 467-21-5
						{ "o", 428167 },	-- Discarded Research Notes
					},
					coord = { 35.8, 77.2, ISLE_OF_DORN },
				}),
				objective(3, {	-- 0/1 Log Entry 652-12-3
					providers = {
						{ "i", 216888 },	-- Log Entry 652-12-3
						{ "o", 428199 },	-- Discarded Research Notes
					},
					coord = { 35.6, 77.1, ISLE_OF_DORN },
				}),
				objective(4, {	-- 0/1 Log Entry 893-03-9
					provider = { "i", 216889 },	-- Log Entry 893-03-9
					coord = { 35.6, 77.0, ISLE_OF_DORN },
					cr = 219019,	-- Mossbloom Hazewalker
				}),
			},
		}),
		q(84220, {	-- Passage to the Ringing Deeps
			sourceQuests = { 78546 },	-- Recompense
			provider = { "n", 228304 },	-- Oathsworn Earthen
			coord = { 37.6, 72.6, ISLE_OF_DORN },
		}),
		q(83337, {	-- Stormscarred
			provider = { "n", 226792 },	-- Rancher Edidithet
			coord = { 58.4, 28.3, ISLE_OF_DORN },
			groups = {
				objective(1, {	-- 0/1 Stormscar slain
					provider = { "n", 226295 },	-- Stormscar <Pack Leader>
					coord = { 59.6, 34.4, ISLE_OF_DORN },
				}),
			},
		}),
		q(83336, {	-- The Earthwound
			provider = { "n", 226750 },	-- Freysworn Etterca
			coord = { 55.5, 55.9, ISLE_OF_DORN },
			groups = {
				objective(1, {	-- 0/1 Broken Stoneheart
					provider = { "i", 225674 },	-- Broken Stoneheart
					coord = { 60.2, 53.2, ISLE_OF_DORN },
					cr = 226300,	-- Roth the Earthwound
				}),
			},
		}),
		q(83338, {	-- The Mage Slayer
			provider = { "n", 226791 },	-- Violet Warden
			coord = { 58.3, 27.2, ISLE_OF_DORN },
			groups = {
				objective(1, {	-- 0/1 Mage Slayer Phytethil slain
					provider = { "n", 226298 },	-- Mage Slayer Phytethil
					coord = { 55.4, 32.2, ISLE_OF_DORN },
				}),
			},
		}),
		q(83339, {	-- The Spirebreaker
			provider = { "n", 226791 },	-- Violet Warden
			coord = { 58.3, 27.2, ISLE_OF_DORN },
			groups = {
				objective(1, {	-- 0/1 Anub'esska slain
					provider = { "n", 226299 },	-- Anub'esska <Bane of the Kirin Tor>
					coord = { 61.0, 37.8, ISLE_OF_DORN },
				}),
			},
		}),
		q(83335, {	-- Wanted: The Boroughbreaker
			provider = { "o", 454463 },	-- Wanted Poster
			coord = { 55.3, 55.9, ISLE_OF_DORN },
			groups = {
				objective(1, {	-- 0/1 Boroughbreaker Stik'kar slain
					provider = { "n", 226294 },	-- Boroughbreaker Stik'kar
					coord = { 45.4, 55.4, ISLE_OF_DORN },
				}),
				i(227917),	-- Boroughbreaker's Cuffs
				i(227916),	-- Chitinous Wristwraps
				i(227919),	-- Crypt Lord's Bracers
				i(227918),	-- Wanted Nerubian's Bands
			},
		}),
		n(BONUS_OBJECTIVES, sharedData({
			lockCriteria = { 1, "lvl", 80 },
		},{
			q(78618, {	-- Fungal Frenzy
				coord = { 53.5, 66.4, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/100% Defeat the Fungarians
						providers = {
							{ "n", 212697 },	-- Boskroot Guardener
							{ "n", 212736 },	-- Boskroot Brute
							{ "n", 213099 },	-- Boskroot Mycomancer
							{ "n", 217719 },	-- Murmuring Trapcap
							{ "n", 212698 },	-- Boskroot Mycomancer
							{ "n", 213098 },	-- Boskroot Mycomancer
							{ "n", 217647 },	-- Boskroot Lashbane
							{ "n", 217648 },	-- Boskroot Lashbane
							{ "n", 218208 },	-- Boskroot Lashbane
							{ "n", 212701 },	-- Elder Shalehorn
							{ "n", 212704 },	-- Mycotic Shalehorn
							{ "n", 212702 },	-- Mycotic Shalehorn
						},
					}),
				},
			}),
			q(79669, {	-- I Take Candle!
				coord = { 64.32, 44.27, ISLE_OF_DORN },
				lockCriteria = { 1, "lvl", 74 },
				groups = {
					objective(1, {	-- 0/100% Kobolds disrupted
						providers = {
							{ "n", 214252 },	-- Candlelit Ouchpatcher
							{ "n", 211546 },	-- Candlelit Big-Boomer
							{ "n", 213683 },	-- Candlelit Boomer
							{ "n", 213197 },	-- Candlelit Lootsnatcher
							{ "n", 213685 },	-- Candlelit Hexthrower
							{ "n", 218213 },	-- Candlelit Blind-Hound
						},
					}),
				},
			}),
			q(79667, {	-- It's Elementary
				coord = { 62.36, 72.13, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/100% Elementals stopped
						providers = {
							{ "n", 215359 },	-- Quaking Rager
							{ "n", 215362 },	-- Condensing Sprite
							{ "n", 215363 },	-- Unbound Pebblet
							{ "n", 215360 },	-- Swarming Sandwhisper
							{ "n", 212582 },	-- Sargassum Guardian
							{ "n", 215361 },	-- Rising Tidebound
							{ "o", 422701 },	-- Swirling Debris
						},
					}),
				},
			}),
			q(81614, {	-- One Fin, Two Fin, Pearlfin, Dead Fin
				coord = { 50.6, 79.5, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/100% Gorlocs repelled
						providers = {
							{ "n", 214435 },	-- Pearlfin Sea-Shaman
							{ "n", 214432 },	-- Pearlfin Sparkleseeker
							{ "n", 214436 },	-- Pearlfin Clawclacker
							{ "n", 214433 },	-- Pearlfin Tiderunner
							{ "n", 214437 },	-- Seaborne Colossus
							{ "n", 214434 },	-- Pearlfin Waterweaver
							{ "n", 214549 },	-- Seaborne Elemental
						},
					}),
				},
			}),
		})),
	}),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.TWW, {
	m(KHAZ_ALGAR, {
		m(ISLE_OF_DORN, {
			n(QUESTS, {
				-- Dalaran intro
				q(84698),	-- Fishing up Xalatath's Rusty Coin (Maybe should be collectible? //Braghe)
				-- During questing
				q(83622),	-- [DNT] Zone 1 Bread Crumb Completed Organically (spellID 456955), when you break free out of rocks during questID 78529 (Violet Impact)
				q(79629),	-- [DNT] Council of Dornogal Renown Unlock (spellID 446910)
				-- Side quests
				q(81571),	-- Keep Ending Scene Active [DNT] (spellID 442907), rp after turn in questID 78999 (Heart of a Hero)
				q(80539),	-- Completing The Machine Speakeasy (79546)
			}),
		}),
	}),
}));
