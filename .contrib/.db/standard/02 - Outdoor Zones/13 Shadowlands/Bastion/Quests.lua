---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local ONLY_AVAILABLE_IF_YOU_COMPLETE_ALL_OF_PELODISS_DESCRIPTION = createLocalizationString({
	readable = "Only available if you complete all of Pelodis's quests before any of Nemea's quests.",
	constant = "ONLY_AVAILABLE_IF_YOU_COMPLETE_ALL_OF_PELODISS_DESCRIPTION",
	export = true,
	text = {
		en = "Only available if you complete all of Pelodis's quests before any of Nemea's quests.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "只有在你完成涅墨亚的任何任务之前先完成佩洛迪斯的全部任务时才能获得。",
		-- TODO: tw = "",
	},
});
local ONLY_AVAILABLE_IF_YOU_COMPLETE_ALL_OF_NEMEAS_DESCRIPTION = createLocalizationString({
	readable = "Only available if you complete all of Nemea's quests before any of Pelodis's quests.",
	constant = "ONLY_AVAILABLE_IF_YOU_COMPLETE_ALL_OF_NEMEAS_DESCRIPTION",
	export = true,
	text = {
		en = "Only available if you complete all of Nemea's quests before any of Pelodis's quests.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "只有在你完成佩洛迪斯的任何任务之前先完成涅墨亚的全部任务时才能获得。",
		-- TODO: tw = "",
	},
});

maproot(SHADOWLANDS, BASTION, {
	timeline = { ADDED_9_0_2_LAUNCH },
	groups = {
		n(QUESTS, {
			header(HEADERS.Achievement, 14281, {	-- The Path to Ascension
				------ Chapter 1 ------
				q(59774, {	-- Welcome to Eternity
					sourceQuests = { 59773 },	-- Seek the Ascended
					provider = { "n", 166227 },	-- Kleia
					coord = { 37.3, 76.4, BASTION },
					groups = {
						objective(1, {	-- 0/1 Speak to Kleia
							provider = { "n", 166227 },	-- Kleia
							coord = { 37.4, 76.4, BASTION },
						}),
						objective(2, {	-- 0/1 Follow Kleia
							provider = { "n", 165107 },	-- Kleia
							coord = { 48.2, 72.6, BASTION },
						}),
					},
				}),
				q(57102, {	-- Pardon Our Dust
					sourceQuests = { 59774 },	-- Welcome to Eternity
					provider = { "n", 165107 },	-- Kleia
					coord = { 41.8, 78.1, BASTION },
					groups = {
						objective(1, {	-- 0/1 Pick up an Anima Canister
							provider = { "n", 166223 },	-- Anima Canister
						}),
						objective(2, {	-- 0/100% Anima recovered
							providers = {
								{ "n", 166161 },	-- Anima
								{ "n", 166163 },	-- Centurion Goliath
								{ "n", 156398 },	-- Centurion Goliath
								{ "n", 166164 },	-- Centurion Colossus
							},
							coords = {
								{ 42.4, 78.8, BASTION },
								{ 42.6, 78.0, BASTION },
								{ 42.6, 78.4, BASTION },
							},
						}),
					},
				}),
				q(57584, {	-- A Fate Most Noble
					sourceQuests = { 57102 },	-- Pardon Our Dust
					provider = { "n", 158281 },	-- Greeter Mnemis
					coord = { 41.9, 78.0, BASTION },
					groups = {
						objective(1, {	-- 0/1 Speak to Greeter Mnemis
							provider = { "n", 158281 },	-- Greeter Mnemis
							coord = { 42.2, 78.2, BASTION },
						}),
					},
				}),
				q(60735, {	-- Trouble in Paradise
					sourceQuests = { 57584 },	-- A Fate Most Noble
					provider = { "n", 165107 },	-- Kleia
					coord = { 41.8, 78.1, BASTION },
					groups = {
						objective(1, {	-- 0/1 Speak to Kleia
							provider = { "n", 165107 },	-- Kleia
							coord = { 48.2, 72.6, BASTION },
						}),
					},
				}),
				q(57261, {	-- Walk the Path, Aspirant
					sourceQuests = { 60735 },	-- Trouble in Paradise
					provider = { "n", 166306 },	-- Kalisthene
					coord = { 42.2, 78.1, BASTION },
					groups = {
						objective(1, {	-- 0/1 Travel with Kleia
							provider = { "n", 170415 },	-- Travel with Kleia
						}),
						objective(2, {	-- 0/1 See Bastion through Kleia's eyes
							provider = { "n", 170416 },	-- See Bastion through Kleia's eyes
						}),
					},
				}),
				q(57676, {	-- The Things That Haunt Us
					sourceQuests = { 57261 },	-- Walk the Path, Aspirant
					provider = { "n", 165107 },	-- Kleia
					coord = { 48.3, 72.7, BASTION },
					groups = {
						objective(1, {	-- 0/1 Enter the cave
							provider = { "n", 158662 },	-- Cave Entrance
						}),
						objective(2, {	-- 0/12 Memories slain
							providers = {
								{ "n", 158628 },	-- Clinging Memory
								{ "n", 158629 },	-- Bitter Memory
							},
							coords = {
								{ 47.8, 72.0, BASTION },
								{ 47.8, 71.8, BASTION },
							},
						}),
					},
				}),
				q(57677, {	-- A Soulbind In Need
					sourceQuests = { 57261 },	-- Walk the Path, Aspirant
					provider = { "n", 165107 },	-- Kleia
					coord = { 48.3, 72.7, BASTION },
					groups = {
						objective(1, {	-- 0/1 Enter the cave
							provider = { "n", 158662 },	-- Cave Entrance
						}),
						objective(2, {	-- 0/1 Find Pelagos
							provider = { "n", 166323 },	-- Pelagos
						}),
						objective(3, {	-- 0/1 Excruciating Memory slain
							provider = { "n", 158630 },	-- Excruciating Memory
						}),
						i(175626),	-- Courageous Aspirant's Breeches
						i(175625),	-- Humble Aspirant's Leggings
						i(175623),	-- Judicious Aspirant's Legguards
						i(175624),	-- Pure Aspirant's Leggings
					},
				}),
				------ Chapter 2 ------
				q(57709, {	-- The Aspirant's Crucible
					sourceQuests = {
						57677,	-- A Soulbind In Need
						57676,	-- The Things That Haunt Us
					},
					provider = { "n", 165107 },	-- Kleia
					coord = { 48.3, 72.7, BASTION },
					groups = {
						objective(1, {	-- 0/1 Ride Theonara
							provider = { "n", 158686 },	-- Theonara
							coord = { 48.0, 74.0, BASTION },
						}),
					},
				}),
				q(57710, {	-- A Life of Service
					sourceQuests = { 57709 },	-- The Aspirant's Crucible
					provider = { "n", 158807 },	-- Forgelite Sophone
					coord = { 56.1, 81.7, BASTION },
					groups = {
						i(173797),	-- Amulet of Heroic Accomplishment
						i(173344),	-- Band of Chronicled Deeds
					},
				}),
				q(57711, {	-- A Forge Gone Cold
					sourceQuests = { 57710 },	-- A Life of Service
					provider = { "n", 158807 },	-- Forgelite Sophone
					coord = { 56.1, 81.7, BASTION },
				}),
				q(57265, {	-- The Cycle of Anima: Drought Conditions
					sourceQuests = { 57711 },	-- A Forge Gone Cold
					provider = { "n", 158807 },	-- Forgelite Sophone
					coord = { 52.5, 82.7, BASTION },
					groups = {
						objective(1, {	-- 0/1 Activate the Anima Extractor
							provider = { "n", 166599 },	-- Anima Extractor
						}),
						objective(3, {	-- 0/1 Condensed Anima Mote
							providers = {
								{ "i", 177954 },	-- Condensed Anima Mote
								{ "o", 349706 },	-- Anima Canister
							},
							coord = { 54.9, 79.4, BASTION },
						}),
					},
				}),
				q(57263, {	-- The Cycle of Anima: Etherwyrms
					sourceQuests = { 57711 },	-- A Forge Gone Cold
					provider = { "n", 166577 },	-- Sika
					coord = { 52.7, 82.5, BASTION },
					groups = {
						objective(1, {	-- 0/25 Glowing Viscera
							provider = { "i", 172516 },	-- Glowing Viscera
							crs = {
								157274,	-- Languishing Etherwyrm
								157277,	-- Starved Etherwyrm
							},
						}),
					},
				}),
				q(57267, {	-- The Cycle of Anima: Flower Power
					sourceQuests = { 57711 },	-- A Forge Gone Cold
					provider = { "n", 166577 },	-- Sika
					coord = { 52.7, 82.5, BASTION },
					groups = {
						objective(1, {	-- 0/6 Adrima's Lily
							provider = { "i", 172518 },	-- Adrima's Lily
						}),
					},
				}),
				q(59920, {	-- Light the Forge, Forgelite
					sourceQuests = {
						57263,	-- The Cycle of Anima: Etherwyrms
						57267,	-- The Cycle of Anima: Flower Power
						57265,	-- The Cycle of Anima: Drought Conditions
					},
					provider = { "n", 158807 },	-- Forgelite Sophone
					coord = { 52.5, 82.7, BASTION },
					groups = {
						objective(1, {	-- 0/1 Carry raw materials
							provider = { "n", 166743 },	-- Carry Raw Materials
						}),
						objective(2, {	-- 0/2 Clear the vents
							provider = { "n", 166744 },	-- Anima Forge Vent
							coord = { 52.8, 83.4, BASTION },
						}),
					},
				}),
				q(57713, {	-- The Work of One's Hands
					sourceQuests = { 59920 },	-- Light the Forge, Forgelite
					provider = { "n", 158807 },	-- Forgelite Sophone
					coord = { 52.9, 83.4, BASTION },
					groups = {
						objective(3, {	-- 0/1 Open a vent
							provider = { "n", 159391 },	-- Anima Forge Vent
							coord = { 52.8, 83.4, BASTION },
						}),
						objective(4, {	-- 0/1 Hold the heat steady
							provider = { "n", 159338 },	-- Hold the heat steady
						}),
						i(173318),	-- Waylight Breastplate
						i(173319),	-- Waylight Chainmail
						i(173320),	-- Waylight Tunic
						i(173317),	-- Waylight Vestment
					},
				}),
				q(57908, {	-- The True Crucible Awaits
					sourceQuests = { 57713 },	-- The Work of One's Hands
					provider = { "n", 158807 },	-- Forgelite Sophone
					coord = { 52.9, 83.4, BASTION },
				}),
				q(57909, {	-- Assessing Your Stamina
					sourceQuests = { 57908 },	-- The True Crucible Awaits
					provider = { "n", 158861 },	-- Pelagos
					coord = { 51.7, 80.9, BASTION },
					groups = {
						objective(1, {	-- 0/8 Combat meditations completed
							providers = {
								{ "n", 159504 },	-- Sparring Aspirant
								{ "n", 159505 },	-- Sparring Aspirant
							},
							coord = { 50.4, 80.4, BASTION },
						}),
					},
				}),
				q(57288, {	-- Assessing Your Strength
					sourceQuests = { 57908 },	-- The True Crucible Awaits
					provider = { "n", 158862 },	-- Kleia
					coord = { 51.7, 81.0, BASTION },
					groups = {
						objective(1, {	-- 0/1 Archilon defeated
							provider = { "n", 158867 },	-- Archilon
							coord = { 50.6, 82.0, BASTION },
						}),
						objective(2, {	-- 0/1 Epilon defeated
							provider = { "n", 158869 },	-- Epilon
							coord = { 50.6, 79.0, BASTION },
						}),
						objective(3, {	-- 0/1 Straticus defeated
							provider = { "n", 158870 },	-- Straticus
							coord = { 50.2, 80.4, BASTION },
						}),
					},
				}),
				q(57714, {	-- Assessing Your Spirit
					sourceQuests = {
						57909,	-- Assessing Your Stamina
						57288,	-- Assessing Your Strength
					},
					provider = { "n", 158862 },	-- Kleia
					coord = { 81.6, 80.9, BASTION },
					groups = {
						objective(1, {	-- 0/1 Athanos challenged
							provider = { "n", 158891 },	-- Athanos <Overtuned Sparring Assistant>
							coord = { 51.2, 80.6, BASTION },
						}),
						i(173326),	-- Sparring Trainer's Gauntlets
						i(173328),	-- Sparring Trainer's Gloves
						i(173325),	-- Sparring Trainer's Grips
						i(173327),	-- Sparring Trainer's Handwraps
					},
				}),
				q(57291, {	-- The Chamber of First Reflection
					sourceQuests = { 57714 },	-- Assessing Your Spirit
					provider = { "n", 158807 },	-- Forgelite Sophone
					coord = { 51.6, 80.9, BASTION },
				}),
				q(57266, {	-- The First Cleansing
					sourceQuests = { 57291 },	-- The Chamber of First Reflection
					provider = { "n", 159583 },	-- Kleia
					coord = { 57.2, 86.5, BASTION },
					groups = {
						objective(1, {	-- 0/1 Don the vestments
							provider = { "n", 159588 },	-- Don the Vestments
						}),
						objective(2, {	-- 0/1 Bathe in the pool
							provider = { "n", 158330 },	-- Bathe in the Pool
						}),
						objective(3, {	-- 0/1 Ring the Vespers of Clarity
							provider = { "n", 159590 },	-- Ring Bell
						}),
						objective(4, {	-- 0/1 Speak to Kleia
							provider = { "n", 159583 },	-- Kleia
							coord = { 57.2, 86.4, BASTION },
						}),
						objective(5, {	-- 0/3 Peer into Soul Mirror
							provider = { "n", 159592 },	-- Soul Mirror
						}),
						i(173324),	-- Boots of Inner Calm
						i(173323),	-- Contemplative Striders
						i(173321),	-- Footguards of Self-Reflection
						i(173322),	-- Sandals of Soul's Clarity
					},
				}),
				q(57715, {	-- The Archon's Answer (Death Knight)
					sourceQuests = { 57266 },	-- The First Cleansing
					provider = { "n", 158862 },	-- Kleia
					coord = { 55.6, 86.4, BASTION },
					classes = { DEATHKNIGHT },
					groups = {
						objective(1, {	-- 0/1 Speak to Kalisthene
							provider = { "n", 156217 },	-- Kalisthene
							coord = { 53.4, 87.0, BASTION },
						}),
						objective(2, {	-- 0/1 Kleia Arrives
							provider = { "n", 158862 },	-- Kleia
							coord = { 55.6, 86.4, BASTION },
						}),
						objective(3, {	-- 0/1 Accept Kalisthene's gift
							provider = { "n", 159749 },	-- Accept Kalisthene's gift
						}),
					},
				}),
				q(60217, {	-- The Archon's Answer (Demon Hunter)
					sourceQuests = { 57266 },	-- The First Cleansing
					provider = { "n", 158862 },	-- Kleia
					coord = { 55.6, 86.4, BASTION },
					classes = { DEMONHUNTER },
					groups = {
						objective(1, {	-- 0/1 Speak to Kalisthene
							provider = { "n", 156217 },	-- Kalisthene
							coord = { 53.4, 87.0, BASTION },
						}),
						objective(2, {	-- 0/1 Kleia Arrives
							provider = { "n", 158862 },	-- Kleia
							coord = { 55.6, 86.4, BASTION },
						}),
						objective(3, {	-- 0/1 Accept Kalisthene's gift
							provider = { "n", 159749 },	-- Accept Kalisthene's gift
						}),
					},
				}),
				q(60218, {	-- The Archon's Answer (Druid)
					sourceQuests = { 57266 },	-- The First Cleansing
					provider = { "n", 158862 },	-- Kleia
					coord = { 55.6, 86.4, BASTION },
					classes = { DRUID },
					groups = {
						objective(1, {	-- 0/1 Speak to Kalisthene
							provider = { "n", 156217 },	-- Kalisthene
							coord = { 53.4, 87.0, BASTION },
						}),
						objective(2, {	-- 0/1 Kleia Arrives
							provider = { "n", 158862 },	-- Kleia
							coord = { 55.6, 86.4, BASTION },
						}),
						objective(3, {	-- 0/1 Accept Kalisthene's gift
							provider = { "n", 159749 },	-- Accept Kalisthene's gift
						}),
					},
				}),
				q(60219, {	-- The Archon's Answer (Hunter)
					sourceQuests = { 57266 },	-- The First Cleansing
					provider = { "n", 158862 },	-- Kleia
					coord = { 55.6, 86.4, BASTION },
					classes = { HUNTER },
					groups = {
						objective(1, {	-- 0/1 Speak to Kalisthene
							provider = { "n", 156217 },	-- Kalisthene
							coord = { 53.4, 87.0, BASTION },
						}),
						objective(2, {	-- 0/1 Kleia Arrives
							provider = { "n", 158862 },	-- Kleia
							coord = { 55.6, 86.4, BASTION },
						}),
						objective(3, {	-- 0/1 Accept Kalisthene's gift
							provider = { "n", 159749 },	-- Accept Kalisthene's gift
						}),
					},
				}),
				q(60220, {	-- The Archon's Answer (Mage)
					sourceQuests = { 57266 },	-- The First Cleansing
					provider = { "n", 158862 },	-- Kleia
					coord = { 55.6, 86.4, BASTION },
					classes = { MAGE },
					groups = {
						objective(1, {	-- 0/1 Speak to Kalisthene
							provider = { "n", 156217 },	-- Kalisthene
							coord = { 53.4, 87.0, BASTION },
						}),
						objective(2, {	-- 0/1 Kleia Arrives
							provider = { "n", 158862 },	-- Kleia
							coord = { 55.6, 86.4, BASTION },
						}),
						objective(3, {	-- 0/1 Accept Kalisthene's gift
							provider = { "n", 159749 },	-- Accept Kalisthene's gift
						}),
					},
				}),
				q(60221, {	-- The Archon's Answer (Monk)
					sourceQuests = { 57266 },	-- The First Cleansing
					provider = { "n", 158862 },	-- Kleia
					coord = { 55.6, 86.4, BASTION },
					classes = { MONK },
					groups = {
						objective(1, {	-- 0/1 Speak to Kalisthene
							provider = { "n", 156217 },	-- Kalisthene
							coord = { 53.4, 87.0, BASTION },
						}),
						objective(2, {	-- 0/1 Kleia Arrives
							provider = { "n", 158862 },	-- Kleia
							coord = { 55.6, 86.4, BASTION },
						}),
						objective(3, {	-- 0/1 Accept Kalisthene's gift
							provider = { "n", 159749 },	-- Accept Kalisthene's gift
						}),
					},
				}),
				q(60222, {	-- The Archon's Answer (Paladin)
					sourceQuests = { 57266 },	-- The First Cleansing
					provider = { "n", 158862 },	-- Kleia
					coord = { 55.6, 86.4, BASTION },
					classes = { PALADIN },
					groups = {
						objective(1, {	-- 0/1 Speak to Kalisthene
							provider = { "n", 156217 },	-- Kalisthene
							coord = { 53.4, 87.0, BASTION },
						}),
						objective(2, {	-- 0/1 Kleia Arrives
							provider = { "n", 158862 },	-- Kleia
							coord = { 55.6, 86.4, BASTION },
						}),
						objective(3, {	-- 0/1 Accept Kalisthene's gift
							provider = { "n", 159749 },	-- Accept Kalisthene's gift
						}),
					},
				}),
				q(60223, {	-- The Archon's Answer (Priest)
					sourceQuests = { 57266 },	-- The First Cleansing
					provider = { "n", 158862 },	-- Kleia
					coord = { 55.6, 86.4, BASTION },
					classes = { PRIEST },
					groups = {
						objective(1, {	-- 0/1 Speak to Kalisthene
							provider = { "n", 156217 },	-- Kalisthene
							coord = { 53.4, 87.0, BASTION },
						}),
						objective(2, {	-- 0/1 Kleia Arrives
							provider = { "n", 158862 },	-- Kleia
							coord = { 55.6, 86.4, BASTION },
						}),
						objective(3, {	-- 0/1 Accept Kalisthene's gift
							provider = { "n", 159749 },	-- Accept Kalisthene's gift
						}),
					},
				}),
				q(60224, {	-- The Archon's Answer (Rogue)
					sourceQuests = { 57266 },	-- The First Cleansing
					provider = { "n", 158862 },	-- Kleia
					coord = { 55.6, 86.4, BASTION },
					classes = { ROGUE },
					groups = {
						objective(1, {	-- 0/1 Speak to Kalisthene
							provider = { "n", 156217 },	-- Kalisthene
							coord = { 53.4, 87.0, BASTION },
						}),
						objective(2, {	-- 0/1 Kleia Arrives
							provider = { "n", 158862 },	-- Kleia
							coord = { 55.6, 86.4, BASTION },
						}),
						objective(3, {	-- 0/1 Accept Kalisthene's gift
							provider = { "n", 159749 },	-- Accept Kalisthene's gift
						}),
					},
				}),
				q(60225, {	-- The Archon's Answer (Shaman)
					sourceQuests = { 57266 },	-- The First Cleansing
					provider = { "n", 158862 },	-- Kleia
					coord = { 55.6, 86.4, BASTION },
					classes = { SHAMAN },
					groups = {
						objective(1, {	-- 0/1 Speak to Kalisthene
							provider = { "n", 156217 },	-- Kalisthene
							coord = { 53.4, 87.0, BASTION },
						}),
						objective(2, {	-- 0/1 Kleia Arrives
							provider = { "n", 158862 },	-- Kleia
							coord = { 55.6, 86.4, BASTION },
						}),
						objective(3, {	-- 0/1 Accept Kalisthene's gift
							provider = { "n", 159749 },	-- Accept Kalisthene's gift
						}),
					},
				}),
				q(60226, {	-- The Archon's Answer (Warlock)
					sourceQuests = { 57266 },	-- The First Cleansing
					provider = { "n", 158862 },	-- Kleia
					coord = { 55.6, 86.4, BASTION },
					classes = { WARLOCK },
					groups = {
						objective(1, {	-- 0/1 Speak to Kalisthene
							provider = { "n", 156217 },	-- Kalisthene
							coord = { 53.4, 87.0, BASTION },
						}),
						objective(2, {	-- 0/1 Kleia Arrives
							provider = { "n", 158862 },	-- Kleia
							coord = { 55.6, 86.4, BASTION },
						}),
						objective(3, {	-- 0/1 Accept Kalisthene's gift
							provider = { "n", 159749 },	-- Accept Kalisthene's gift
						}),
					},
				}),
				q(60229, {	-- The Archon's Answer (Warrior)
					sourceQuests = { 57266 },	-- The First Cleansing
					provider = { "n", 158862 },	-- Kleia
					coord = { 55.6, 86.4, BASTION },
					classes = { WARRIOR },
					groups = {
						objective(1, {	-- 0/1 Speak to Kalisthene
							provider = { "n", 156217 },	-- Kalisthene
							coord = { 53.4, 87.0, BASTION },
						}),
						objective(2, {	-- 0/1 Kleia Arrives
							provider = { "n", 158862 },	-- Kleia
							coord = { 55.6, 86.4, BASTION },
						}),
						objective(3, {	-- 0/1 Accept Kalisthene's gift
							provider = { "n", 159749 },	-- Accept Kalisthene's gift
						}),
					},
				}),
				q(58174, {	-- All An Aspirant Can Do
					sourceQuests = {
						57715,	-- The Archon's Answer (Deathknight)
						60217,	-- The Archon's Answer (Demonhunter)
						60218,	-- The Archon's Answer (Druid)
						60219,	-- The Archon's Answer (Hunter)
						60220,	-- The Archon's Answer (Mage)
						60221,	-- The Archon's Answer (Monk)
						60222,	-- The Archon's Answer (Paladin)
						60223,	-- The Archon's Answer (Priest)
						60224,	-- The Archon's Answer (Rogue)
						60225,	-- The Archon's Answer (Shaman)
						60226,	-- The Archon's Answer (Warlock)
						60229,	-- The Archon's Answer (Warror)
					},
					provider = { "n", 158862 },	-- Kleia
					coord = { 53.5, 87.3, BASTION },
				}),
				------ Chapter 3 ------
				q(57270, {	-- The Temple of Purity
					sourceQuests = { 58174 },	-- All An Aspirant Can Do
					provider = { "n", 157673 },	-- Disciple Kosmas
					coord = { 55.6, 86.4, BASTION },
				}),
				q(57977, {	-- A Temple in Need
					sourceQuests = { 57270 },	-- The Temple of Purity
					provider = { "n", 159762 },	-- Eridia
					coord = { 54.1, 73.6, BASTION },
					groups = {
						objective(1, {	-- 0/1 Aid Disciple Fotima
							providers = {
								{ "n", 159840 },	-- Disciple Fotima
								{ "n", 160654 },	-- Danysia's Burden
							},
							coord = { 57.2, 71.4, BASTION },
						}),
						objective(2, {	-- 0/1 Aid Disciple Helene
							provider = { "n", 160636 },	-- Disciple Helene
							coord = { 58.0, 75.8, BASTION },
						}),
						objective(3, {	-- 0/1 Aid Disciple Lykaste
							provider = { "n", 159841 },	-- Disciple Lykaste
							coord = { 60.0, 73.6, BASTION },
						}),
						objective(4, {	-- 0/16 Galistos' Burden slain
							provider = { "n", 160694 },	-- Galistos' Burden
							coord = { 58.0, 75.6, BASTION },
						}),
						objective(5, {	-- 0/4 Galistos' Burden slain
							provider = { "n", 176620 },	-- Galistos' Burden
						}),
						objective(6, {	-- 0/3 Galistos' Burden slain
							provider = { "n", 176619 },	-- Galistos' Burden
						}),
						objective(7, {	-- 0/2 Galistos' Burden slain
							provider = { "n", 176621 },	-- Galistos' Burden
						}),
					},
				}),
				q(57264, {	-- On The Edge of a Revelation
					sourceQuests = { 57270 },	-- The Temple of Purity
					provider = { "n", 157673 },	-- Disciple Kosmas
					coord = { 56.7, 74.4, BASTION },
					groups = {
						objective(1, {	-- 0/11 Aspirants inspired to action
							provider = { "n", 157242 },	-- Vulnerable Aspirant
							coord = { 57.2, 70.8, BASTION },
						}),
					},
				}),
				q(57716, {	-- A Wayward Disciple?
					sourceQuests = {
						57977,	-- A Temple in Need
						57264,	-- On The Edge of a Revelation
					},
					provider = { "n", 159762 },	-- Eridia
					coord = { 59.4, 78.0, BASTION },
					groups = {
						objective(2, {	-- 0/1 Find the missing disciple
							provider = { "n", 159896 },	-- Disciple Nikolon
							coord = { 59.8, 69.2, BASTION },
						}),
						objective(3, {	-- 0/1 Escort Disciple Nikolon to Eridia
							provider = { "n", 159762 },	-- Eridia <Hand of Purity>
							coord = { 54.0, 73.6, BASTION },
						}),
						i(173343),	-- Belt of Uncertain Devotion
						i(173342),	-- Cinch of Uncertain Devotion
						i(173340),	-- Cincture of Uncertain Devotion
						i(173341),	-- Cord of Uncertain Devotion
					},
				}),
				q(57717, {	-- Step Back From That Ledge, My Friend
					sourceQuests = { 57716 },	-- A Wayward Disciple?
					provider = { "n", 159762 },	-- Eridia
					coord = { 54.1, 73.6, BASTION },
					groups = {
						objective(1, {	-- 0/1 Assist Eridia
							providers = {
								{ "n", 159906 },	-- Eridia <Hand of Purity>
								{ "n", 159911 },	-- Nikolon's Despair
							},
							coords = {
								{ 60.2, 78.0, BASTION },
								{ 60.0, 77.8, BASTION },
							},
						}),
						objective(2, {	-- 0/1 Speak to Fallen Disciple Nikolon
							provider = { "n", 159900 },	-- Fallen Disciple Nikolon
							coord = { 60.0, 77.8, BASTION },
						}),
						objective(3, {	-- 0/1 Speak to Eridia
							provider = { "n", 159762 },	-- Eridia <Hand of Purity>
							coord = { 54.0, 73.6, BASTION },
						}),
					},
				}),
				q(57037, {	-- A Once Sweet Sound
					sourceQuests = { 57717 },	-- Step Back From That Ledge, My Friend
					provider = { "n", 159762 },	-- Eridia
					coord = { 59.3, 77.0, BASTION },
					groups = {
						objective(1, {	-- 0/1 Vesper of Purity cleansed
							provider = { "n", 157622 },	-- Vesper of Purity
						}),
						objective(2, {	-- 0/1 Vesper of Harmony cleansed
							provider = { "n", 157625 },	-- Vesper of Harmony
						}),
						i(176335),	-- Chime of Melodic Reflection
						i(176333),	-- Melody Defender's Bulwark
					},
				}),
				q(57719, {	-- Dangerous Discourse
					sourceQuests = { 57717 },	-- Step Back From That Ledge, My Friend
					altQuests = { 60292 },	-- Dangerous Discourse
					provider = { "o", 344726  },	-- Dark Sermon
					coord = { 57.2, 71.8, BASTION },
					qi = 171215,	-- Dark Sermon (PQI!)
				}),
				q(60292, {	-- Dangerous Discourse
					sourceQuests = { 57717 },	-- Step Back From That Ledge, My Friend
					altQuests = { 57719 },	-- Dangerous Discourse
					provider = { "n", 159762 },	-- Eridia
					coord = { 61.2, 74.3, BASTION },
					qi = 171215,	-- Dark Sermon (PQI!)
				}),
				q(59147, {	-- The Hand of Purification
					sourceQuests = { 57717 },	-- Step Back From That Ledge, My Friend
					provider = { "n", 159762 },	-- Eridia
					coord = { 59.3, 77.0, BASTION },
					groups = {
						objective(1, {	-- 0/100% Temple "cleansed"
							providers = {
								{ "n", 157558 },	-- Rising Despair
								{ "n", 157560 },	-- Congealed Doubt
								{ "n", 157599 },	-- Forsworn Acolyte
								{ "n", 157557 },	-- Forsworn Recruit
								{ "n", 168119 },	-- Terrified Steward
								{ "n", 157660 },	-- Forsworn Ascended
							},
						}),
					},
				}),
				q(57446, {	-- The Enemy You Know
					sourceQuests = {
						57037,	-- A Once Sweet Sound
						57719,	-- Dangerous Discourse
						60292,	-- Dangerous Discourse
						59147,	-- The Hand of Purification
					},
					provider = { "n", 159762 },	-- Kleia
					coord = { 61.3, 74.4, BASTION },
					groups = {
						objective(1, {	-- 0/1 Follow Eridia
							provider = { "n", 164377 },	-- Eridia <Hand of Purity>
							coord = { 61.2, 74.4, BASTION },
						}),
						objective(2, {	-- 0/1 Speak to Kosmas
							provider = { "n", 164378 },	-- Disciple Kosmas
							coord = { 63.4, 72.0, BASTION },
						}),
						objective(4, {	-- 0/1 Central Vesper struck
							provider = { "n", 164256 },	-- Purity Vesper
						}),
						objective(5, {	-- 0/1 South Vesper struck
							provider = { "n", 164257 },	-- Purity Vesper
						}),
						objective(6, {	-- 0/1 North Vesper struck
							provider = { "n", 164254 },	-- Purity Vesper
						}),
					},
				}),
				q(57269, {	-- The Hand of Doubt
					sourceQuests = { 57446 },	-- The Enemy You Know
					provider = { "n", 157673 },	-- Disciple Kosmas
					coord = { 64.2, 71.4, BASTION },
					groups = {
						objective(1, {	-- 0/1 Speak to Disciple Kosmas
							provider = { "n", 157673 },	-- Disciple Kosmas
							coord = { 56.6, 74.4, BASTION },
						}),
						objective(2, {	-- 0/1 Defeat Lysonia
							provider = { "n", 168299 },	-- Lysonia <Hand of Doubt>
							coord = { 64.4, 71.2, BASTION },
						}),
						i(176337),	-- Skytone Quickblade
						i(176388),	-- Guidenote Dagger
						i(176390),	-- Silverchime Gavel
						i(176339),	-- Skytone Mallet
						i(176330),	-- Guidenote Crossbow
						i(176334),	-- Silverchime Longspear
						i(176338),	-- Skytone Greatsword
						i(176336),	-- Guidenote Grip
						i(176332),	-- Silverchime Warglaive
					},
				}),
				q(57447, {	-- Purity's Prerogative
					sourceQuests = { 57269 },	-- The Hand of Doubt
					provider = { "n", 157687 },	-- Vesiphone
					coord = { 64.4, 71.0, BASTION },
					groups = {
						objective(1, {	-- 0/1 Fly with Vesiphone
							provider = { "n", 157687 },	-- Vesiphone <Paragon of Purity>
							coord = { 64.6, 71.0, BASTION },
						}),
					},
				}),
				------ Chapter 4 ------
				q(58976, {	-- Chasing a Memory
					sourceQuests = { 57447 },	-- Purity's Prerogative
					provider = { "n", 156238 },	-- Kleia
					coord = { 53.8, 73.6, BASTION },
					groups = {
						objective(1, {	-- 0/1 Kleia arrives
							provider = { "n", 167038 },	-- Kleia
							coord = { 54.4, 64.2, BASTION },
						}),
					},
				}),
				q(58771, {	-- Directions Not Included
					sourceQuests = { 58976 },	-- Chasing a Memory
					provider = { "n", 167034 },	-- Mikanikos
					coord = { 54.7, 64.1, BASTION },
					groups = {
						objective(1, {	-- 0/1 Locus Manual
							providers = {
								{ "i", 178046 },	-- Locus Manual
								{ "o", 350064 },	-- Battered Scrollcase
								{ "o", 350065 },	-- Creased Scroll
								{ "o", 350066 },	-- Dusty Scroll Bundle
								{ "o", 350067 },	-- Tattered Scroll
							},
						}),
						objective(2, {	-- 0/12 Battered Scroll
							provider = { "i", 178092 },	-- Battered Scroll
						}),
					},
				}),
				q(58799, {	-- The Prime's Directive
					sourceQuests = { 58976 },	-- Chasing a Memory
					provider = { "n", 167034 },	-- Mikanikos
					coord = { 54.7, 64.1, BASTION },
					groups = {
						objective(1, {	-- 0/12 Centurion Core
							provider = { "i", 178094 },	-- Centurion Core
							crs = {
								166867,	-- Converted Praetor
								166869,	-- Dark Goliath
							},
						}),
					},
				}),
				q(58800, {	-- The Mnemonic Locus
					sourceQuests = {
						58771,	-- Directions Not Included
						58799,	-- The Prime's Directive
					},
					provider = { "n", 167034 },	-- Mikanikos
					coord = { 57.1, 61.6, BASTION },
					groups = {
						objective(1, {	-- 0/7 Conduits activated
							provider = { "n", 167039 },	-- Anima Conduit
						}),
						i(175704),	-- Reverberating Silver Band
					},
				}),
				q(58977, {	-- What's In a Memory?
					sourceQuests = { 58800 },	-- The Mnemonic Locus
					provider = { "n", 167034 },	-- Mikanikos
					coord = { 57.5, 61.8, BASTION },
					groups = {
						objective(1, {	-- 0/1 Speak to Mikanikos
							provider = { "n", 167034 },	-- Mikanikos <Forgelite Prime>
							coord = { 57.2, 55.2, BASTION },
						}),
						objective(2, {	-- 0/10 Memory of the Forsworn
							provider = { "i", 183802 },	-- Memory of the Forsworn
							coord = { 57.4, 61.8, BASTION },
							cr = 162492,	-- Forsworn Memory Fragment
						}),
						objective(3, {	-- 0/1 Imbue the Fragment of Lysonia
							provider = { "n", 167551 },	-- Fragment of Lysonia
							coord = { 57.6, 61.6, BASTION },
						}),
					},
				}),
				q(58978, {	-- Lysonia's Truth
					sourceQuests = { 58977 },	-- What's In a Memory?
					provider = { "n", 167038 },	-- Kleia
					coord = { 57.5, 61.7, BASTION },
				}),
				q(58979, {	-- I MADE You!
					sourceQuests = { 58978 },	-- Lysonia's Truth
					provider = { "n", 167034 },	-- Mikanikos
					coord = { 57.2, 55.3, BASTION },
					groups = {
						objective(1, {	-- 0/1 Speak to Mikanikos
							provider = { "n", 167034 },	-- Mikanikos <Forgelite Prime>
							coord = { 57.2, 55.2, BASTION },
						}),
						objective(2, {	-- 0/1 Locus-Keeper Mnemis defeated
							provider = { "n", 167036 },	-- Locus-Keeper Mnemis
							coord = { 57.2, 55.2, BASTION },
						}),
						i(173331),	-- Courageous Aspirant's Helm
						i(173330),	-- Humble Aspirant's Helm
						i(173315),	-- Judicious Aspirant's Helm
						i(173329),	-- Pure Aspirant's Hood
					},
				}),
				q(58980, {	-- Mnemis, At Your Service
					sourceQuests = { 58979 },	-- I MADE You!
					provider = { "n", 167035 },	-- Locus-Keeper Mnemis
					coord = { 57.2, 55.2, BASTION },
					groups = {
						objective(2, {	-- 0/1 Ceremonial Offering
							providers = {
								{ "i", 178145 },	-- Ceremonial Offering
								{ "o", 350888 },	-- Cache of the Paragons
							},
							coord = { 59.9, 58.2, BASTION },
						}),
						objective(4, {	-- 0/1 Carved Kyrian Idol
							providers = {
								{ "i", 178146 },	-- Carved Kyrian Idol
								{ "o", 350889 },	-- Cache of the Archon
							},
							coord = { 60.6, 61.9, BASTION },
						}),
					},
				}),
				q(58843, {	-- The Vault of the Archon
					sourceQuests = { 58980 },	-- Mnemis, At Your Service
					provider = { "n", 167035 },	-- Locus-Keeper Mnemis
					coord = { 58.8, 65.2, BASTION },
					groups = {
						objective(1, {	-- 0/1 Gain entry to the Vault of the Archon
							provider = { "n", 167367 },	-- Gain Entry
						}),
						objective(4, {	-- 0/1 Follow Mikanikos
							provider = { "n", 167498 },	-- Mikanikos <Forgelite Prime>
							coord = { 57.8, 68.4, BASTION },
						}),
						objective(5, {	-- 0/1 Help Kleia
							provider = { "n", 167499 },	-- Kleia
							coord = { 57.8, 66.8, BASTION },
						}),
						objective(6, {	-- 0/5 Forsworn slain
							providers = {
								{ "n", 167508 },	-- Umbral Phalynx
								{ "n", 167509 },	-- Forsworn Researcher
								{ "n", 167510 },	-- Dark Vault-Seeker
							},
							coord = { 57.8, 66.8, BASTION },
						}),
					},
				}),
				q(60180, {	-- A Paragon's Reflection
					sourceQuests = { 58843 },	-- The Vault of the Archon
					provider = { "n", 167504 },	-- Vault-Keeper Mnemis
					coord = { 56.1, 67.6, BASTION },
					groups = {
						objective(1, {	-- 0/1 Final Memory Revealed
							provider = { "n", 167379 },	-- Final Memory Revealed
						}),
						objective(2, {	-- 0/1 The Archon
							provider = { "n", 167514 },	-- Eye of the Archon
						}),
						objective(3, {	-- 0/1 Paragon of Purity
							provider = { "n", 167516 },	-- Eye of Purity
						}),
						objective(4, {	-- 0/1 Paragon of Wisdom
							provider = { "n", 167513 },	-- Eye of Wisdom
						}),
						objective(5, {	-- 0/1 Paragon of Courage
							provider = { "n", 167511 },	-- Eye of Courage
						}),
						objective(6, {	-- 0/1 Paragon of Humility
							provider = { "n", 167515 },	-- Eye of Humility
						}),
						objective(7, {	-- 0/1 Paragon of Loyalty
							provider = { "n", 174542 },	-- Eye of Loyalty
						}),
					},
				}),
				q(60013, {	-- Leave it to Mnemis
					sourceQuests = { 60180 },	-- A Paragon's Reflection
					provider = { "n", 167504 },	-- Vault-Keeper Mnemis
					coord = { 56.1, 67.6, BASTION },
				}),
				------ Chapter 5 ------
				q(59196, {	-- Go in Service
					sourceQuests = { 60013 },	-- Leave it to Mnemis
					provider = { "n", 167038 },	-- Kleia
					coord = { 54.4, 64.2, BASTION },
				}),
				q(59426, {	-- Your Personal Assistant
					sourceQuests = {
						59196,	-- Go in Service
						62718,	-- Hero's Rest
					},
					provider = { "n", 165045 },	-- Kalisthene
					coord = { 52.8, 47.8, BASTION },
				}),
				------ Chapter 6 ------
				q(59197, {	-- Steward at Work
					sourceQuests = { 59426 },	-- Your Personal Assistant
					provider = { "n", 165045 },	-- Kalisthene
					coord = { 52.8, 47.8, BASTION },
				}),
				q(59198, {	-- On Swift Wings
					sourceQuests = { 59197 },	-- Steward at Work
					provider = { "n", 165048 },	-- Polemarch Adrestes
					coord = { 52.8, 45.6, BASTION },
					groups = {
						i(175703),	-- Silverspire Signet
						i(173316),	-- Skyloom Cloak
					},
				}),
				q(59199, {	-- Kyrestia, the Firstborne
					sourceQuests = { 59198 },	-- On Swift Wings
					provider = { "n", 160037 },	-- Polemarch Adrestes
					coord = { 55.5, 42.0, BASTION },
				}),
				q(59200, {	-- The Wards of Bastion
					sourceQuests = { 59199 },	-- Kyrestia, the Firstborne
					provider = { "n", 160037 },	-- Polemarch Adrestes
					coord = { 55.5, 42.0, BASTION },
				}),
				q(60005, {	-- Imminent Danger
					sourceQuests = { 59200 },	-- The Wards of Bastion
					provider = { "n", 160037 },	-- Polemarch Adrestes
					coord = { 55.5, 42.0, BASTION },
				}),
				q(60006, {	-- Now or Never
					sourceQuests = { 60005 },	-- Imminent Danger
					provider = { "n", 167873 },	-- Thanikos
					coord = { 41.7, 55.1, BASTION },
					groups = {
						objective(1, {	-- 0/1 Speak to Thanikos
							provider = { "n", 167873 },	-- Thanikos <Hand of Courage>
							coord = { 41.8, 55.2, BASTION },
						}),
					},
				}),
				q(60009, {	-- Fight Another Day
					sourceQuests = { 60006 },	-- Now or Never
					provider = { "n", 167269 },	-- Disciple Apolon
					coord = { 41.2, 54.2, BASTION },
					groups = {
						i(175718),	-- Ascended Defender's Crest
					},
				}),
				q(60008, {	-- Rip and Tear
					sourceQuests = { 60006 },	-- Now or Never
					provider = { "n", 167134 },	-- Thanikos
					coord = { 40.5, 55.2, BASTION },
					groups = {
						objective(1, {	-- 0/100% House of Constructs forces slain
							providers = {
								{ "n", 166925 },	-- Rotting Discard
								{ "n", 166930 },	-- Skullboar Spinebreaker
								{ "n", 166928 },	-- Decrepit Bilespawn
								{ "n", 166931 },	-- Bonewrought Thrasher
								{ "n", 166932 },	-- Hulking Warflesh
								{ "n", 167151 },	-- Frail Spotter
							},
						}),
					},
				}),
				q(60007, {	-- Stay Scrappy
					sourceQuests = { 60006 },	-- Now or Never
					provider = { "n", 167135 },	-- Mikanikos
					coord = { 40.7, 55.5, BASTION },
					groups = {
						objective(1, {	-- 0/1 Anima Conflux
							providers = {
								{ "i", 178043 },	-- Anima Conflux
								{ "o", 349976 },	-- Anima Conflux
							},
							coord = { 40.8, 52.3, BASTION },
						}),
						objective(2, {	-- 0/1 Eternity Plating
							providers = {
								{ "i", 178042 },	-- Eternity Plating
								{ "o", 349975 },	-- Eternity Plating
							},
							coord = { 39.7, 52.6, BASTION },
						}),
						objective(3, {	-- 0/1 Archonic Resonator
							providers = {
								{ "i", 178041 },	-- Archonic Resonator
								{ "o", 349974 },	-- Archonic Resonator
							},
							coord = { 39.4, 49.0, BASTION },
						}),
					},
				}),
				q(60053, {	-- Clear as Crystal
					sourceQuests = {
						60009,	-- Fight Another Day
						60008,	-- Rip and Tear
						60007,	-- Stay Scrappy
					},
					provider = { "n", 167135 },	-- Mikanikos
					coord = { 40.7, 55.5, BASTION },
				}),
				q(60052, {	-- Double Tap
					sourceQuests = {
						60009,	-- Fight Another Day
						60008,	-- Rip and Tear
						60007,	-- Stay Scrappy
					},
					provider = { "n", 167164 },	-- Thanikos
					groups = {
						objective(2, {	-- 0/1 Necrotic Summoner slain
							providers = {
								{ "n", 166926 },	-- Necrotic Summoner
								{ "n", 166936 },	-- Keeneye Bowman
								{ "n", 166941 },	-- War Wraith
								{ "n", 168593 },	-- Undying Soldier
								{ "n", 166935 },	-- Undying Soldier
								{ "n", 166937 },	-- Dauntless Champion
								{ "n", 167404 },	-- Dauntless Champion
							},
						}),
						i(178140),	-- Archonic Resonator (QI!)
					},
				}),
				q(60054, {	-- The Final Countdown
					sourceQuests = {
						60052,	-- Double Tap
						60053,	-- Clear as Crystal
					},
					provider = { "n", 167423 },	-- Thanikos
					coord = { 39.4, 55.2, BASTION },
					groups = {
						objective(1, {	-- 0/1 Speak to Thanikos
							provider = { "n", 167423 },	-- Thanikos <Hand of Courage>
							coord = { 39.4, 55.2, BASTION },
						}),
						i(173338),	-- Waylight Shoulderpads
						i(173336),	-- Waylight Epaulets
						i(173339),	-- Waylight Shoulderguards
						i(173337),	-- Waylight Pauldrons
					},
				}),
				q(60055, {	-- A Time for Courage
					sourceQuests = { 60054 },	-- The Final Countdown
					provider = { "n", 167460 },	-- Thanikos
					coord = { 38.9, 55.2, BASTION },
					groups = {
						objective(1, {	-- 0/1 Speak to Thanikos
							provider = { "n", 167460 },	-- Thanikos <Hand of Courage>
							coord = { 39.0, 55.2, BASTION },
						}),
					},
				}),
				------ Chapter 7 ------
				q(60056, {	-- Follow the Path
					sourceQuests = { 60055 },	-- A Time for Courage
					provider = { "n", 167583 },	-- Disciple Apolon
					coord = { 40.9, 55.1, BASTION },
					groups = {
						objective(3, {	-- 0/1 Navarros slain
							provider = { "n", 159423 },	-- Navarros <Flight Master>
							coord = { 51.4, 46.8, BASTION },
						}),
					},
				}),
				q(61096, {	-- The Arbiter's Will
					sourceQuests = { 60056 },	-- Follow the Path
					provider = { "n", 159478 },	-- Tal-Inara
					coord = { 38.9, 69.9, ORIBOS },
				}),
				q(61107, {	-- A Land of Strife
					sourceQuests = { 61096 },	-- The Arbiter's Will
					provider = { "n", 171338 },	-- Overseer Kah-Sher
					coord = {61.1, 36.9, ORIBOS },
				}),
				------ Continues in Maldraxxus ------
			}),
			header(HEADERS.AchCriteria, 14801.01, {	-- In Agthia's Memory
				q(59554, {	-- A Fine Journey
					sourceQuests = { 60735 },	-- Trouble in Paradise
					provider = { "o", 348558 },	-- Notice
					coords = {
						{ 51.9, 47.7, BASTION },
						{ 45.3, 59.8, BASTION },
					},
					isBreadcrumb = true,
				}),
				q(57549, {	-- In Agthia's Memory
					sourceQuests = { 59554 },	-- A Fine Journey
					provider = { "n", 158078 },	-- Keeper Mnemis
					coord = { 46.9, 63.4, BASTION },
					groups = {
						objective(1, {	-- 0/1 Meditate on first scroll
							provider = { "n", 158612 },	-- Scroll of Remembrance
						}),
						objective(2, {	-- 0/1 Meditate on second scroll
							provider = { "n", 164752 },	-- Scroll of Remembrance
						}),
						objective(3, {	-- 0/1 Meditate on third scroll
							provider = { "n", 164762 },	-- Scroll of Remembrance
						}),
					},
				}),
				q(57551, {	-- Agthia's Path
					sourceQuests = { 57549 },	-- In Agthia's Memory
					provider = { "n", 158078 },	-- Keeper Mnemis
					coord = { 46.9, 63.4, BASTION },
				}),
				q(57553, {	-- On Wounded Wings
					sourceQuests = { 57551 },	-- Agthia's Path
					provider = { "n", 158178 },	-- Agthian Defender
					coord = { 46.4, 63.6, BASTION },
					groups = {
						objective(1, {	-- 0/5 Wounded Kyrian healed
							provider = { "n", 158319 },	-- Wounded Defender
							coord = { 44.4, 65.6, BASTION },
						}),
					},
				}),
				q(57552, {	-- Warriors of the Void
					sourceQuests = { 57551 },	-- Agthia's Path
					provider = { "n", 158181 },	-- Agthia
					coord = { 46.5, 63.4, BASTION },
					groups = {
						objective(1, {	-- 0/15 Void forces slain
							providers = {
								{ "n", 158160 },	-- Seething Voidripper
								{ "n", 158177 },	-- Void Lasher
								{ "n", 166317 },	-- Voidbound Commander
								{ "n", 167204 },	-- Seething Voidripper
								{ "n", 173966 },	-- Seething Voidripper
								{ "n", 158161 },	-- Voidguard Invader
								{ "n", 158256 },	-- Corrupted Cloudfeather
								{ "n", 166319 },	-- Twisted Voidcaller
								{ "n", 173963 },	-- Vile Oozeling
								{ "n", 250245 },	-- Seething Voidripper
								{ "n", 158162 },	-- Vile Oozeling
								{ "n", 167203 },	-- Void Lasher
							},
						}),
					},
				}),
				q(57554, {	-- Wicked Gateways
					sourceQuests = { 57551 },	-- Agthia's Path
					provider = { "n", 158181 },	-- Agthia
					coord = { 46.5, 63.4, BASTION },
					groups = {
						objective(1, {	-- 0/3 Void Portal destroyed
							provider = { "n", 158238 },	-- Void Portal
						}),
					},
				}),
				q(57555, {	-- Shadow's Fall
					sourceQuests = {
						57553,	-- On Wounded Wings
						57552,	-- Warriors of the Void
						57554,	-- Wicked Gateways
					},
					provider = { "n", 158181 },	-- Agthia
					coord = { 46.5, 63.4, BASTION },
					groups = {
						objective(1, {	-- 0/1 Tezulat the Annihilator slain
							provider = { "n", 158290 },	-- Tezulat the Annihilator
							coord = { 44.8, 68.6, BASTION },
						}),
						i(175719),	-- Agitha's Void-Tinged Speartip
					},
				}),
			}),
			header(HEADERS.AchCriteria, 14801.02, {	-- Wings of Freedom
				q(59262, {	-- Broken Wings
					sourceQuests = { 59773 },	-- Seek the Ascended
					provider = { "n", 164640 },	-- Kowalskos
					coord = { 42.8, 42.7, BASTION },
					groups = {
						objective(1, {	-- 0/1 Ariella's Wing
							provider = { "i", 175791 },	-- Ariella's Wing
							coord = { 47.6, 36.2, BASTION },
							cr = 164819,	-- Ariella
						}),
					},
				}),
				q(59263, {	-- Feathers of Flight
					sourceQuests = { 59262 },	-- Broken Wings
					provider = { "n", 164640 },	-- Kowalskos
					coord = { 42.8, 42.7, BASTION },
					groups = {
						i(175792),	-- Larion Flight Feather (QI!)
					},
				}),
				q(60660, {	-- Flight Test
					sourceQuests = { 59263 },	-- Feathers of Flight
					provider = { "n", 164640 },	-- Kowalskos
					coord = { 42.8, 42.7, BASTION },
				}),
				q(59348, {	-- More Wings!
					sourceQuests = { 60660 },	-- Flight Test
					provider = { "n", 164640 },	-- Kowalskos
					coord = { 42.8, 42.7, BASTION },
					groups = {
						objective(1, {	-- 0/10 Animyllis Bloom
							providers = {
								{ "i", 175968 },	-- Animyllis Bloom
								{ "o", 346108 },	-- Animyllis Bloom
							},
							coords = {
								{ 40.8, 43.0, BASTION },
								{ 41.5, 45.9, BASTION },
								{ 41.6, 44.1, BASTION },
								{ 43.6, 47.0, BASTION },
								{ 45.2, 47.1, BASTION },
								{ 47.7, 47.7, BASTION },
								{ 49.4, 46.1, BASTION },
								{ 49.7, 53.8, BASTION },
								{ 50.1, 48.8, BASTION },
								{ 50.3, 50.4, BASTION },
							},
						}),
					},
				}),
				q(59351, {	-- Strings and Things
					sourceQuests = { 60660 },	-- Flight Test
					provider = { "n", 164640 },	-- Kowalskos
					coord = { 42.8, 42.7, BASTION },
					groups = {
						objective(1, {	-- 0/10 Etherwyrm Filament
							provider = { "i", 175967 },	-- Etherwyrm Filament
						}),
					},
				}),
				q(59311, {	-- How to Catch a Glimmerfly
					sourceQuests = {
						59348,	-- More Wings!
						59351,	-- Strings and Things
					},
					provider = { "n", 164640 },	-- Kowalskos
					coord = { 42.8, 42.7, BASTION },
					groups = {
						objective(1, {	-- 0/5 Glimmerflies captured
							provider = { "i", 176812 },	-- Animyllis Bloom
						}),
						i(180839),	-- Helpful Glimmerfly (PET!)
					},
				}),
				q(59865, {	-- Glimmerflight
					sourceQuests = { 59311 },	-- How to Catch a Glimmerfly
					provider = { "n", 164640 },	-- Kowalskos
					coord = { 42.82, 42.73, BASTION },
					groups = {
						i(177951),	-- Glimmerflies on Strings (TOY!)
					},
				}),
			}),
			header(HEADERS.AchCriteria, 14801.03, {	-- In the Garden of Respite
				q(57529, {	-- Garden in Turmoil
					sourceQuests = { 60735 },	-- Trouble in Paradise
					provider = { "n", 158005 },	-- Tamesis
					coord = { 52.3, 61.3, BASTION },
					isBreadcrumb = true,
				}),
				q(57545, {	-- Distractions for Kala
					sourceQuests = { 57529 },	-- Garden in Turmoil
					provider = { "n", 158004 },	-- Zosime
					coord = { 51.3, 59.6, BASTION },
					groups = {
						objective(1, {	-- 0/1 Kala's Slobber Ball
							providers = {
								{ "i", 172036 },	-- Kala's Slobber Ball
								{ "o", 335610 },	-- Kala's Slobber Ball
							},
							coord = { 51.1, 58.7, BASTION },
						}),
						objective(2, {	-- 0/1 Mister Mikanikos
							providers = {
								{ "i", 172037 },	-- Mister Mikanikos
								{ "o", 335611 },	-- Mister Mikanikos
							},
							coord = { 49.6, 60.0, BASTION },
						}),
						objective(3, {	-- 0/1 Comfy Comfort Pillow
							providers = {
								{ "i", 172039 },	-- Comfy Comfort Pillow
								{ "o", 335612 },	-- Comfy Comfort Pillow
							},
							coord = { 52.9, 58.1, BASTION },
						}),
					},
				}),
				q(57538, {	-- Disturbing the Peace
					sourceQuests = { 57529 },	-- Garden in Turmoil
					provider = { "n", 158004 },	-- Zosime
					coord = { 51.3, 59.6, BASTION },
					groups = {
						objective(1, {	-- 0/10 Anima-Starved creatures slain
							providers = {
								{ "n", 158054 },	-- Anima-Starved Wyrm
								{ "n", 175039 },	-- Anima-Starved Cloudfeather
								{ "n", 158110 },	-- Anima-Starved Cloudfeather
								{ "n", 175038 },	-- Anima-Starved Wyrm
							},
							coords = {
								{ 49.6, 59.8, BASTION },
								{ 51.8, 54.8, BASTION },
							},
						}),
					},
				}),
				q(57547, {	-- A Test of Courage
					sourceQuests = {
						57545,	-- Distractions for Kala
						57538,	-- Disturbing the Peace
					},
					provider = { "n", 158004 },	-- Zosime
					coord = { 51.3, 59.6, BASTION },
					groups = {
						objective(1, {	-- 0/1 Bell of Remembrance rung
							provider = { "o", 335614 },	-- Vesper of Remembrance
							coord = { 51.8, 54.8, BASTION },
						}),
					},
				}),
				q(57568, {	-- Tough Love
					sourceQuests = { 57547 },	-- A Test of Courage
					provider = { "n", 158004 },	-- Zosime
					coord = { 51.2, 56.8, BASTION },
					groups = {
						objective(1, {	-- 0/1 Kala slain
							provider = { "n", 158254 },	-- Kala
							coord = { 46.0, 56.8, BASTION },
						}),
						objective(2, {	-- 0/1 Korinna's Allaying Crook
							providers = {
								{ "i", 172141 },	-- Korinna's Allaying Crook
								{ "o", 335637 },	-- Korinna's Allaying Crook
							},
							coord = { 45.9, 56.7, BASTION },
						}),
						i(175616),	-- Courageous Aspirant's Gloves
						i(175619),	-- Humble Aspirant's Gauntlets
						i(175617),	-- Judicious Aspirant's Gauntlets
						i(175618),	-- Pure Aspirant's Gloves
					},
				}),
			}),
			header(HEADERS.AchCriteria, 14801.04, {	-- The Spear of Kalliope
				q(57860, {	-- How to Become Forsworn
					provider = { "n", 159248 },	-- Haetio
					coord = { 36.6, 37.6, BASTION },
					groups = {
						objective(1, {	-- 0/3 Forsworn Uniform Piece
							provider = { "i", 175277 },	-- Forsworn Uniform Piece
							crs = {
								164371,	-- Forsworn Looter
								164380,	-- Forsworn Vandal
							},
						}),
						objective(2, {	-- 0/1 Quartermaster's Insignia
							provider = { "i", 173029 },	-- Quartermaster's Insignia
							coord = { 40.4, 40.8, BASTION },
							cr = 159319,	-- Quartermaster Taelica
						}),
					},
				}),
				q(59207, {	-- Unshackled Knowledge
					provider = { "n", 159248 },	-- Haetio
					coord = { 36.6, 37.6, BASTION },
					groups = {
						objective(1, {	-- 0/1 Curator Lano freed
							provider = { "n", 165961 },	-- Curator Lano
							coord = { 39.0, 40.2, BASTION },
						}),
						objective(2, {	-- 0/1 Librarian Eratus freed
							provider = { "n", 165962 },	-- Librarian Eratus
							coord = { 40.0, 40.4, BASTION },
						}),
						objective(3, {	-- 0/1 Historian Tyrana freed
							provider = { "n", 165963 },	-- Historian Tyrana
							coord = { 38.8, 38.8, BASTION },
						}),
					},
				}),
				q(57861, {	-- Just Act Natural
					sourceQuests = {
						57860,	-- How to Become Forsworn
						59207,	-- Unshackled Knowledge
					},
					provider = { "n", 159248 },
					coord = { 36.6, 37.6, BASTION },
				}),
				q(57875, {	-- Mark of Humility
					sourceQuests = { 57861 },	-- Just Act Natural
					provider = { "n", 159272 },	-- Artificer Ligiea
					coord = { 42.7, 39.3, BASTION },
					groups = {
						objective(1, {	-- 0/1 Mark of Humility
							providers = {
								{ "i", 175754 },	-- Mark of Humility
								{ "o", 345453 },	-- Kalliope's Cache
							},
							coord = { 40.4, 36.6, BASTION },
						}),
					},
				}),
				q(57914, {	-- Mark of Knowledge
					sourceQuests = { 57861 },	-- Just Act Natural
					provider = { "n", 159272 },	-- Artificer Ligiea
					coord = { 42.7, 39.3, BASTION },
					groups = {
						objective(1, {	-- 0/1 Forsworn Interrogator questioned
							provider = { "n", 164543 },	-- Forsworn Interrogator
							coord = { 41.8, 37.6, BASTION },
						}),
						objective(2, {	-- 0/1 Forsworn Researcher questioned
							provider = { "n", 164505 },	-- Forsworn Researcher
							coord = { 42.0, 37.0, BASTION },
						}),
						objective(4, {	-- 0/1 Mark of Knowledge
							providers = {
								{ "i", 175755 },	-- Mark of Knowledge
								{ "o", 345454 },	-- Kalliope's Cache
							},
							coord = { 42.6, 34.7, BASTION },
						}),
					},
				}),
				q(57966, {	-- You Go First
					sourceQuests = {
						57875,	-- Mark of Humility
						57914,	-- Mark of Knowledge
					},
					provider = { "n", 159272 },	-- Artificer Ligiea
					coord = { 43.1, 38.4, BASTION },
					groups = {
						objective(2, {	-- 0/1 First Guardian of Kalliope slain
							provider = { "n", 160110 },	-- First Guardian of Kalliope
							coord = { 43.4, 38.6, BASTION },
						}),
						objective(3, {	-- 0/1 Disarm the first set of traps
							provider = { "n", 159802 },	-- Trap Switch
						}),
						objective(4, {	-- 0/1 Disarm the second set of traps
							provider = { "n", 159809 },	-- Trap Switch
						}),
						objective(5, {	-- 0/1 Disarm the third set of traps
							provider = { "n", 159810 },	-- Trap Switch
						}),
					},
				}),
				q(57989, {	-- The Spear of Kalliope
					sourceQuests = { 57966 },	-- You Go First
					provider = { "n", 159272 },	-- Artificer Ligiea
					coord = { 61.8, 50.3, 1714 },	-- Third Chamber of Kalliope
					groups = {
						objective(1, {	-- 0/1 Artificer Ligiea slain
							provider = { "n", 164604 },	-- Artificer Ligiea
						}),
						objective(2, {	-- 0/1 Spear of Kalliope
							provider = { "i", 173354 },	-- Spear of Kalliope
						}),
					},
				}),
				q(60906, {	-- Rightful Resting Place [Non-Kyrian]
					sourceQuests = { 57989 },	-- The Spear of Kalliope
					provider = { "n", 159248 },	-- Haetio
					coord = { 43.2, 38.5, BASTION },
					qi = 180452,	-- Spear of Kalliope (PQI!)
				}),
				q(57967, {	-- Rightful Resting Place [Kyrian]
					sourceQuests = { 57989 },	-- The Spear of Kalliope
					provider = { "n", 159248 },	-- Haetio
					coord = { 43.2, 38.5, BASTION },
					customCollect = "SL_COV_KYR",
					qi = 180452,	-- Spear of Kalliope (PQI!)
				}),
			}),
			header(HEADERS.AchCriteria, 14801.05, {	-- Pride or Unit
				q(59674, {	-- A Friendly Rivalry
					sourceQuests = { 60735 },	-- Trouble in Paradise
					altQuests = { 63068 },	-- Settling Disputes
					provider = { "n", 158765 },	-- Pelodis
					coord = { 57.4, 54.2, BASTION },
					isBreadcrumb = true,
				}),
				-- Nemea
				q(58184, {	-- Antiquated Methodology
					description = ONLY_AVAILABLE_IF_YOU_COMPLETE_ALL_OF_PELODISS_DESCRIPTION,
					sourceQuests = { 57937 },	-- Tactical Formation
					altQuests = { 58185 },	-- Success Without Soul
					provider = { "n", 158765 },	-- Pelodis
					coord = { 54.7, 41.1, BASTION },
					isBreadcrumb = true,
				}),
				q(58037, {	-- Part of the Pride
					sourceQuests = {
						59674,	-- A Friendly Rivalry
						63068,	-- Settling Disputes [Kyrian Only]
						58184,	-- Antiquated Methodology
					},
					provider = { "n", 157696 },	-- Nemea
					coord = { 57.2, 39.2, BASTION },
					groups = {
						objective(1, {	-- 0/5 Tamed Larion met
							provider = { "n", 158767 },	-- Tamed Larion
							coord = { 56.8, 39.2, BASTION },
						}),
					},
				}),
				q(58038, {	-- All Natural Chews
					sourceQuests = { 58037 },	-- Part of the Pride
					provider = { "n", 157696 },	-- Nemea
					coord = { 57.2, 39.2, BASTION },
					groups = {
						objective(1, {	-- 0/5 Cloudstrider Antler
							provider = { "i", 173690 },	-- Cloudstrider Antler
							coord = { 56.8, 44.0, BASTION },
							cr = 159298,	-- Gilded Cloudstrider
						}),
					},
				}),
				q(58039, {	-- Larion at Large
					sourceQuests = { 58037 },	-- Part of the Pride
					provider = { "n", 157696 },	-- Nemea
					coord = { 57.2, 39.2, BASTION },
					groups = {
						objective(1, {	-- 0/1 Andira retrieved
							provider = { "n", 160189 },	-- Andira
							coord = { 55.2, 44.2, BASTION },
						}),
					},
				}),
				q(58040, {	-- With Lance and Larion
					sourceQuests = {
						58038,	-- All Natural Chews
						58039,	-- Larion at Large
					},
					provider = { "n", 157696 },	-- Nemea
					coord = { 57.2, 39.2, BASTION },
					qi = 173692,	-- Nemea's Javelin (PQI!)
					groups = {
						objective(1, {	-- 0/5 Cloudfeather Greatwing slain
							provider = { "n", 159192 },	-- Cloudfeather Greatwing
							coord = { 56.4, 47.6, BASTION },
						}),
					},
				}),
				q(58041, {	-- Providing for the Pack
					sourceQuests = {
						58038,	-- All Natural Chews
						58039,	-- Larion at Large
					},
					provider = { "n", 157696 },	-- Nemea
					coord = { 57.2, 39.2, BASTION },
					groups = {
						objective(1, {	-- 0/10 Cloudfeather Essence
							provider = { "i", 173702 },	-- Cloudfeather Essence
							coord = { 56.2, 48.0, BASTION },
							cr = 159289,	-- Juvenile Cloudfeather
						}),
					},
				}),
				q(58042, {	-- On Larion Wings
					sourceQuests = {
						58040,	-- With Lance and Larion
						58041,	-- Providing for the Pack
					},
					provider = { "n", 157696 },	-- Nemea
					coord = { 57.2, 39.2, BASTION },
					groups = {
						objective(1, {	-- 0/1 Andira mounted
							provider = { "n", 160255 },	-- Andira
							coord = { 56.8, 39.4, BASTION },
						}),
						objective(2, {	-- 0/100% Fly through the rings
							provider = { "n", 160184 },	-- Flight Training Ring
						}),
						i(173335),	-- Courageous Aspirant's Breeches
						i(173334),	-- Humble Aspirant's Leggings
						i(173332),	-- Judicious Aspirant's Legguards
						i(173333),	-- Pure Aspirant's Leggings
					},
				}),
				-- Pelodis
				q(58185, {	-- Success Without Soul
					description = ONLY_AVAILABLE_IF_YOU_COMPLETE_ALL_OF_NEMEAS_DESCRIPTION,
					sourceQuests = { 58042 },	-- On Larion Wings
					altQuests = { 58184 },	-- Antiquated Methodology
					provider = { "n", 157696 },	-- Nemea
					coord = { 57.2, 39.2, BASTION },
					isBreadcrumb = true,
				}),
				q(57931, {	-- Phalynx Malfunction
					sourceQuests = {
						59674,	-- A Friendly Rivalry
						63068,	-- Settling Disputes [Kyrian Only]
						58185,	-- Success Without Soul
					},
					provider = { "n", 158765 },	-- Pelodis
					coord = { 54.7, 41.1, BASTION },
					groups = {
						objective(1, {	-- 0/1 Gatamatos found
							provider = { "n", 159641 },	-- Gatamatos
							coord = { 54.8, 43.6, BASTION },
						}),
					},
				}),
				q(57932, {	-- Resource Drain
					sourceQuests = {
						59674,	-- A Friendly Rivalry
						58185,	-- Success Without Soul
					},
					provider = { "n", 159609 },	-- Hopo
					coord = { 54.7, 41.2, BASTION },
					groups = {
						objective(1, {	-- 0/5 Cloudstrider anima drained
							provider = { "i", 173691 },	-- Anima Drainer
						}),
					},
				}),
				q(57933, {	-- We Can Rebuild Him
					sourceQuests = {
						57931,	-- Phalynx Malfunction
						57932,	-- Resource Drain
					},
					provider = { "n", 158765 },	-- Pelodis
					coord = { 54.7, 41.1, BASTION },
					groups = {
						objective(2, {	-- 0/1 Gatamatos brought to build rig
							provider = { "n", 159835 },	-- Gatamatos
							coord = { 54.6, 40.4, BASTION },
						}),
						objective(3, {	-- 0/3 Forgefire Engineers escorted
							provider = { "n", 159793 },	-- Forgefire Engineer
						}),
						objective(4, {	-- 0/9 Forgefire Engineer slain
							provider = { "n", 159410 },	-- Forgefire Engineer
							coord = { 54.4, 41.0, BASTION },
						}),
						objective(6, {	-- 0/5 Reinforced Armor
							providers = {
								{ "i", 173307 },	-- Reinforced Armor
								{ "o", 338631 },	-- Reinforced Armor
							},
							coord = { 54.4, 41.0, BASTION },
						}),
					},
				}),
				q(57934, {	-- Combat Drills
					sourceQuests = { 57933 },	-- We Can Rebuild Him
					provider = { "n", 158765 },	-- Pelodis
					coord = { 54.7, 41.1, BASTION },
				}),
				q(57935, {	-- Laser Location
					sourceQuests = { 57933 },	-- We Can Rebuild Him
					provider = { "n", 158765 },	-- Pelodis
					coord = { 54.7, 41.1, BASTION },
					groups = {
						objective(1, {	-- 0/100% Gatamatos retrieved
							provider = { "n", 160022 },	-- Training Gem
						}),
						i(173269),	-- Training Gem (QI!)
					},
				}),
				q(57936, {	-- Superior Programming
					sourceQuests = { 57933 },	-- We Can Rebuild Him
					provider = { "n", 159609 },	-- Hopo
					coord = { 54.7, 41.2, BASTION },
					groups = {
						objective(1, {	-- 0/1 Leonid slain
							provider = { "n", 159612 },	-- Leonid
							coord = { 56.0, 40.0, BASTION },
						}),
						i(175615),	-- Courageous Aspirant's Boots
						i(175638),	-- Courageous Aspirant's Wristwraps
						i(175614),	-- Humble Aspirant's Sabatons
						i(175637),	-- Humble Aspirant's Wristwraps
						i(175612),	-- Judicious Aspirant's Warboots
						i(175636),	-- Judicious Aspirant's Wristwraps
						i(175613),	-- Pure Aspirant's Treads
						i(175635),	-- Pure Aspirant's Wristwraps
					},
				}),
				q(57937, {	-- Tactical Formation
					sourceQuests = {
						57934,	-- Combat Drills
						57935,	-- Laser Location
						57936,	-- Superior Programming
					},
					provider = { "n", 158765 },	-- Pelodis
					coord = { 54.7, 41.1, BASTION },
				}),
				q(60296, {	-- Pride or Unit (Nemea - Larion)
					sourceQuests = {	-- requires completion of both chains. both quests are available, it's just which NPC you want to pick it up from/which one you're nearest
						58042,	-- On Larion Wings
						57937,	-- Tactical Formation
					},
					provider = { "n", 157696 },	-- Nemea
					coord = { 57.2, 39.2, BASTION },
					groups = {
						objective(2, {	-- 0/1 Speak to Pelodis
							provider = { "n", 158765 },	-- Pelodis <Phalynx Master>
							coord = { 54.8, 41.2, BASTION },
						}),
						objective(3, {	-- 0/1 Speak to Nemea
							provider = { "n", 157696 },	-- Nemea <Larion Master>
							coord = { 57.2, 39.2, BASTION },
						}),
					},
				}),
				q(58103, {	-- Pride or Unit (Pelodis - Phalynx)
					sourceQuests = {	-- requires completion of both chains. both quests are available, it's just which NPC you want to pick it up from/which one you're nearest
						58042,	-- On Larion Wings
						57937,	-- Tactical Formation
					},
					provider = { "n", 158765 },	-- Pelodis
					coord = { 54.7, 41.1, BASTION },
					groups = {
						objective(2, {	-- 0/1 Speak to Pelodis
							provider = { "n", 158765 },	-- Pelodis <Phalynx Master>
							coord = { 54.8, 41.2, BASTION },
						}),
						objective(3, {	-- 0/1 Speak to Nemea
							provider = { "n", 157696 },	-- Nemea <Larion Master>
							coord = { 57.2, 39.2, BASTION },
						}),
					},
				}),
			}),
			------ Gift Storyline ------
			q(60466, {	-- The Old Ways
				sourceQuests = {
					57677,	-- A Soulbind in Need
					57676,	-- The Things That Haunt Us
				},
				provider = { "n", 160598 },	-- Klystere
				coord = { 47.8, 73.2, BASTION },
				groups = {
					objective(1, {	-- 0/1 Elysian Thread
						provider = { "i", 178891 },	-- Elysian Thread
					}),
					objective(2, {	-- 0/4 Cloudstrider Pelt
						provider = { "i", 178885 },	-- Cloudstrider Pelt
						coord = { 49.4, 73.6, BASTION },
						cr = 168442,	-- Cloudstrider Grazer
					}),
					objective(3, {	-- 0/12 Larion Plume
						provider = { "i", 178890 },	-- Larion Plume
						coord = { 50.2, 74.6, BASTION },
						cr = 157761,	-- Larion Sire
					}),
				},
			}),
			q(62714, {	-- A Gift for An Acolyte
				sourceQuests = { 60466 },	-- The Old Ways
				provider = { "n", 160598 },	-- Klystere
				coord = { 47.8, 73.2, BASTION },
				qi = 183966,	-- Klystere's Gift (PQI!)
			}),
			q(62715, {	-- More Than A Gift
				sourceQuests = { 62714 },	-- A Gift for An Acolyte
				provider = { "n", 174900 },	-- Acolyte Amalthina
				coord = { 53.8, 73.8, BASTION },
				groups = {
					objective(1, {	-- 0/1 Cultivated Windblossom
						providers = {
							{ "i", 183967 },	-- Cultivated Windblossom
							{ "o", 361387 },	-- Cultivated Windblossom
						},
					}),
				},
			}),
			------ Miscellaneous ------
			q(57444, {	-- An Inspired Moral Inventory
				sourceQuests = { 57717 },	-- Step Back From That Ledge, My Friend
				provider = { "n", 160647 },	-- Acolyte Galistos
				coords = {
					{ 54.0, 73.8, BASTION },
					{ 58.0, 75.8, BASTION },
					{ 61.0, 74.4, BASTION },
				},
				groups = {
					objective(1, {	-- 0/3 Forsworn Ascended slain
						provider = { "n", 157660 },	-- Forsworn Ascended
						coord = { 60.6, 72.8, BASTION },
					}),
				},
			}),
			q(62730, {	-- Fruit of the Gods
				provider = { "n", 170284 },	-- Elios
				coord = { 53.2, 46.4, BASTION },
				groups = {
					objective(1, {	-- 0/1 Ripe Purian
						providers = {
							{ "i", 178915 },	-- Ripe Purian
							{ "o", 352239 },	-- Ripe Purian
						},
						coords = {
							{ 22.5, 25.0, BASTION },
							{ 23.6, 25.6, BASTION },
							{ 24.7, 17.9, BASTION },
							{ 25.6, 23.0, BASTION },
							{ 25.7, 34.3, BASTION },
							{ 26.3, 30.4, BASTION },
							{ 27.6, 21.0, BASTION },
							{ 31.6, 33.2, BASTION },
							{ 32.1, 21.3, BASTION },
							{ 32.1, 23.0, BASTION },
						},
					}),
				},
			}),
			q(62200, {	-- Functioning Anima Core
				qs = 182759,	-- Functioning Anima Core (QS!)
				repeatable = true,
				groups = {
					objective(1, {	-- 0/1 Functioning Anima Core
						providers = {
							{ "i", 182759 },	-- Functioning Anima Core
							{ "o", 336428 },	-- Aspirant's Chest
						},
						coord = { 42.9, 83.0, BASTION },
						crs = {
							171009,	-- Enforcer Aegeon
							171300,	-- Malfunctioning Clawguard
						},
					}),
				},
			}),
			q(62718, {	-- Hero's Rest
				sourceQuests = { 57266 },	-- The First Cleansing
				provider = { "o", 362489 },	-- Elysian Decree
				coord = { 48.8, 73.3, BASTION },
				isBreadcrumb = true,
			}),
			q(57712, {	-- Suggested Reading
				sourceQuests = { 57711 },	-- A Forge Gone Cold
				provider = { "n", 157138 },	-- Aspirant Akimos
				coord = { 55.3, 83.4, BASTION },
				groups = {
					objective(1, {	-- 0/1 The Infinite Treatises
						provider = { "i", 173025 },	-- The Infinite Treatises
						coord = { 53.0, 82.4, BASTION },
						cr = 159278,	-- Aspirant Ikaran
					}),
					objective(2, {	-- 0/1 Worlds Beyond Counting
						provider = { "i", 173024 },	-- Worlds Beyond Counting
						coord = { 56.0, 82.8, BASTION },
						cr = 159277,	-- Aspirant Leda
					}),
					objective(3, {	-- 0/1 Bear Witness: The Watcher's Code
						provider = { "i", 173023 },	-- Bear Witness: The Watcher's Code
						crs = {
							157274,	-- Languishing Etherwyrm
							157277,	-- Starved Etherwyrm
						},
					}),
				},
			}),
			q(62733, {	-- The Sweetest Tribute
				sourceQuests = { 62730 },	-- Fruit of the Gods
				provider = { "n", 170284 },	-- Elios
				coord = { 53.2, 46.4, BASTION },
				groups = {
					objective(1, {	-- 0/1 Silver Strongbox Opened
						providers = {
							{ "i", 178915 },	-- Ripe Purian
							{ "o", 352239 },	-- Ripe Purian
						},
						coords = {
							{ 22.5, 25.0, BASTION },
							{ 23.6, 25.6, BASTION },
							{ 24.7, 17.9, BASTION },
							{ 25.6, 23.0, BASTION },
							{ 25.7, 34.3, BASTION },
							{ 26.3, 30.4, BASTION },
							{ 27.6, 21.0, BASTION },
							{ 31.6, 33.2, BASTION },
							{ 32.1, 21.3, BASTION },
							{ 32.1, 23.0, BASTION },
						},
					}),
				},
			}),
			q(60316, {	-- WANTED: Altered Sentinel
				sourceQuests = {
					57715,	-- The Archon's Answer (Deathknight)
					60217,	-- The Archon's Answer (Demonhunter)
					60218,	-- The Archon's Answer (Druid)
					60219,	-- The Archon's Answer (Hunter)
					60220,	-- The Archon's Answer (Mage)
					60221,	-- The Archon's Answer (Monk)
					60222,	-- The Archon's Answer (Paladin)
					60223,	-- The Archon's Answer (Priest)
					60224,	-- The Archon's Answer (Rogue)
					60225,	-- The Archon's Answer (Shaman)
					60226,	-- The Archon's Answer (Warlock)
					60229,	-- The Archon's Answer (Warror)
				},
				provider = { "o", 352028 },	-- Wanted Scroll
				coord = { 49.1, 72.8, BASTION },
				groups = {
					objective(1, {	-- 0/1 Altered Sentinel slain
						provider = { "n", 168244 },	-- Altered Sentinel
						coord = { 51.0, 75.2, BASTION },
					}),
					i(173349),	-- Misfiring Centurion Controller
				},
			}),
			q(60366, {	-- WANTED: Darkwing
				sourceQuests = { 60735 },	-- Trouble in Paradise
				provider = { "o", 352027 },	-- Wanted Scroll
				coord = { 53.2, 46.4, BASTION },
				qi = 178791,	-- Carved Cloudfeather Call (PQI!)
				groups = {
					objective(1, {	-- 0/1 Umbral Plume
						provider = { "i", 178790 },	-- Umbral Plume
						coord = { 56.2, 48.0, BASTION },
						cr = 168402,	-- Darkwing
					}),
					i(175762),	-- Larion Tamer's Cloak
				},
			}),
			q(60315, {	-- WANTED: Gorgebeak
				sourceQuests = { 60735 },	-- Trouble in Paradise
				provider = { "o", 352027 },	-- Wanted Scroll
				coord = { 53.2, 46.4, BASTION },
				groups = {
					objective(1, {	-- 0/1 Gorgebeak's Bill
						provider = { "i", 178683 },	-- Gorgebeak's Bill
						coord = { 49.0, 46.6, BASTION },
						cr = 168240,	-- Gorgebeak
					}),
					i(173345),	-- Cranefeather Bracers
					i(173346),	-- Beakblockers
					i(173347),	-- Down-Lined Wristguards
					i(173348),	-- Gluttonous Wristwraps
				},
			}),
			q(62170, {	-- You'll Never Walk Alone
				qs = 182693,	-- Lost Disciple's Notes (QS!)
				coord = { 59.3, 60.9, BASTION },
				groups = {
					objective(1, {	-- 0/1 'Misplaced' Anima Tolls
						provider = { "i", 179363 },	-- 'Misplaced' Anima Tolls
						coord = { 66.4, 71.2, REVENDRETH },
						cr = 165253,	-- Tollkeeper Varaboss
					}),
				},
			}),
			q(62916, {	-- Your Next Best Friend
				sourceQuests = { 59196 },	-- Go in Service
				provider = { "n", 175426 },	-- Sika
				coord = { 53.0, 47.6, BASTION },
				isWeekly = true,
			}),
			n(BONUS_OBJECTIVES, {
				q(59015, {	-- Hostile Recollection
					coord = { 56.9, 59.9, BASTION },
					groups = {
						objective(1, {	-- 0/100% Repel the Forsworn threat
							providers = {
								{ "n", 166863 },	-- Forsworn Investigator
								{ "n", 166875 },	-- Dark Vault-Seeker
								{ "n", 166872 },	-- Umbral Phalynx
								{ "n", 166866 },	-- Misled Steward
								{ "n", 166873 },	-- Forsworn Researcher
								{ "n", 167387 },	-- Depleted Clawguard
								{ "n", 167366 },	-- Feed Steward
							},
						}),
					},
				}),
			}),
			n(BONUS_OBJECTIVES, sharedData({
				customCollect = "SL_SKIP",	-- SL Skip Character
				sourceQuests = { 62159 },	-- Aiding the Shadowlands
				lockCriteria = { 1, "lvl", 60 },
			}, {
				q(62737, {	-- Aspirant For a Day [Pre-60]
					coord = { 54.1, 80.4, BASTION },
					groups = {
						objective(1, {	-- 0/100% Aid the aspirants
							providers = {
								{ "n", 157274 },	-- Languishing Etherwyrm
								{ "n", 157277 },	-- Starved Etherwyrm
								{ "n", 159504 },	-- Sparring Aspirant
								{ "n", 159505 },	-- Sparring Aspirant
								{ "n", 161279 },	-- Sparring Aspirant
								{ "n", 158867 },	-- Archilon
								{ "n", 158869 },	-- Epilon
								{ "n", 158870 },	-- Straticus
								{ "n", 174958 },	-- Tidy the Sparring Area
								{ "n", 161530 },	-- Cloudtail
								{ "n", 161527 },	-- Sigilback
								{ "n", 161529 },	-- Nemaeus
							},
						}),
						o(363993, {	-- Lost Library Scroll
							coords = {
								{ 52.9, 78.4, BASTION },
								{ 53.0, 78.8, BASTION },
								{ 53.2, 82.7, BASTION },
								{ 53.4, 80.3, BASTION },
								{ 53.6, 80.3, BASTION },
								{ 54.1, 81.9, BASTION },
								{ 54.4, 82.6, BASTION },
								{ 54.5, 79.4, BASTION },
								{ 54.5, 79.5, BASTION },
								{ 54.5, 82.3, BASTION },
								{ 54.5, 82.5, BASTION },
								{ 54.5, 83.8, BASTION },
								{ 55.6, 81.0, BASTION },
								{ 56.1, 82.8, BASTION },
							},
							groups = { i(184043) },	-- Lost Scroll (QI!)
						}),
						i(172518),	-- Adrima's Lily (QI!)
						i(181596),	-- Forgehand's Handguards
						i(181608),	-- Shieldguard's Gauntlets
						i(181580),	-- Soulbearer's Gloves
						i(181571),	-- Spiritmender's Handwraps
					},
				}),
				q(62735, {	-- Hostile Recollection [Pre-60]
					coord = { 56.9, 59.9, BASTION },
					groups = {
						objective(1, {	-- 0/100% Repel the Forsworn threat
							providers = {
								{ "n", 166863 },	-- Forsworn Investigator
								{ "n", 166875 },	-- Dark Vault-Seeker
								{ "n", 166872 },	-- Umbral Phalynx
								{ "n", 166866 },	-- Misled Steward
								{ "n", 166873 },	-- Forsworn Researcher
								{ "n", 176380 },	-- Depleted Clawguard
								{ "n", 167366 },	-- Feed Steward
							},
						}),
						i(181703),	-- Skychime Necklace
					},
				}),
				q(62732, {	-- Locus Focus [Pre-60]
					coord = { 54.7, 64.1, BASTION },
					groups = {
						objective(1, {	-- 0/100% Defend the Mnemonic Locus
							providers = {
								{ "n", 166863 },	-- Forsworn Investigator
								{ "n", 166866 },	-- Misled Steward
								{ "n", 166867 },	-- Converted Praetor
								{ "n", 166869 },	-- Dark Goliath
								{ "n", 174934 },	-- Orphaned Memory
								{ "n", 174935 },	-- Soul Mirror Repaired
							},
						}),
						i(181575),	-- Spiritmender's Cord
						i(181587),	-- Soulbearer's Belt
						i(181603),	-- Forgehand's Chain
						i(181612),	-- Shieldguard's Girdle
					},
				}),
				q(62736, {	-- Maldraxxi Eviction Notice [Pre-60]
					coord = { 40.4, 53.6, BASTION },
					groups = {
						objective(1, {	-- 0/100% Repel the Maldraxxi threat
							providers = {
								{ "n", 166941 },	-- War Wraith
								{ "n", 167151 },	-- Frail Spotter
								{ "n", 166925 },	-- Rotting Discard
								{ "n", 166930 },	-- Skullboar Spinebreaker
								{ "n", 166928 },	-- Decrepit Bilespawn
								{ "n", 166931 },	-- Bonewrought Thrasher
								{ "n", 166932 },	-- Hulking Warflesh
								{ "o", 364041 },	-- Banner
								{ "o", 363995 },	-- Banner
								{ "o", 363994 },	-- Noxious Barrel
								{ "o", 363996 },	-- Bone Spike
								{ "o", 363997 },	-- Bone Spike
							},
						}),
						i(181569),	-- Spiritmender's Robe
						i(181577),	-- Soulbearer's Vest
						i(181591),	-- Forgehand's Hauberk
						i(181605),	-- Shieldguard's Breastplate
					},
				}),
				q(62705, {	-- Scour the Temple [Pre-60]
					coord = { 58.4, 75.2, BASTION },
					groups = {
						objective(1, {	-- 0/100% Defend the temple
							providers = {
								{ "n", 157558 },	-- Rising Despair
								{ "n", 157560 },	-- Congealed Doubt
								{ "n", 157599 },	-- Forsworn Acolyte
								{ "n", 157557 },	-- Forsworn Recruit
								{ "n", 174875 },	-- Terrified Steward
								{ "n", 157660 },	-- Forsworn Ascended
								{ "n", 157622 },	-- Vesper of Purity
								{ "n", 157625 },	-- Vesper of Harmony
								{ "n", 160721 },	-- Fallen Acolyte Erisne
								{ "n", 174876 },	-- Forsworn Axiom
							},
						}),
						i(181721),	-- Ascendent Valor Signet
					},
				}),
			})),
		}),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.SL, {
	m(SHADOWLANDS, {
		m(BASTION, {
			n(QUESTS, {
				q(57574),	-- landing in Bastion for the first time during Seek the Ascended
				q(58117),	-- Triggered after turning in The Aspirant's Crucible (57709)
				q(60294),	-- Triggered after choosing Larion from Nemea during Pride Or Unit quest
				q(60293),	-- Triggered after choosing Phalynx from Pelodis during Pride Or Unit quest
				q(60259),	-- Your Personal Assistant - choosing Akiris
				q(60260),	-- Your Personal Assistant - choosing Ipa — shares appearance with Dintos + Minta, so possible each steward has its own questID and you get credit for all the ones that share its appearance?
				q(60261),	-- Your Personal Assistant - this one has triggered when choosing Thima and Syla so far
				q(60262),	-- Your Personal Assistant - choosing Ipa/Akiris
				q(60263),	-- Your Personal Assistant - choosing Ipa/Akiris
				-- more steward info: https://imgur.com/0tLgE13
				-- if each one has its own questID but grants credit for all in the same shared appearances set, these are the sets that are missing:
				-- Bumos / Ilapos / Asellia / Syla / Zenza
				-- Abalus / Thima
				-- Bola / Pico / Ipadipos / Chaermi
				-- Gramilos / Apa / Dafi
				-- Haka
				-- Mupu / Deka / Laratis
				-- Kimos / Toulis / Korinthe
				-- Akiris / Isilios / Koukis / Tibo / Farra / Arathane
			}),
		}),
	}),
}));
