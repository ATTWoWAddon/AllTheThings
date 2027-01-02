-------------------------------------------
--    C H A R A C T E R   M O D U L E    --
-------------------------------------------

-- Descriptions used by this file.
local TO_UNLOCK_THIS_QUESTLINE_YOU_NEED_TO_BE_5790C_DESCRIPTION = createLocalizationString({
	readable = "To unlock this questline you need to be logged in on a level 60 Blood Elf.",
	constant = "TO_UNLOCK_THIS_QUESTLINE_YOU_NEED_TO_BE_5790C_DESCRIPTION",
	export = true,
	text = {
		en = "To unlock this questline you need to be logged in on a |cFFa335eelevel 60 Blood Elf|r.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "要解锁此任务线，你需要登录一名|cFFa335ee60级血精灵|r。",
		-- TODO: tw = "",
	},
});
local TO_UNLOCK_THIS_QUESTLINE_YOU_NEED_TO_BE_2A0C5_DESCRIPTION = createLocalizationString({
	readable = "To unlock this questline you need to be logged in on a level 50 Dark Iron Dwarf and com...",
	constant = "TO_UNLOCK_THIS_QUESTLINE_YOU_NEED_TO_BE_2A0C5_DESCRIPTION",
	export = true,
	text = {
		en = "To unlock this questline you need to be logged in on a |cFFa335eelevel 50 Dark Iron Dwarf|r and completed |cFFFFD700 Heritage o' the Dark Iron|r, The Dark Iron Dwarf Heritage Quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "要解锁此任务线，你需要登录一名|cFFa335ee50级黑铁矮人|r，并已完成|cFFFFD700黑铁传承|r，即黑铁矮人传承任务。",
		-- TODO: tw = "",
	},
});

root(ROOTS.Character, n(LORE, {
	timeline = { ADDED_9_2_5 },
	groups = {
		race(BLOODELF, bubbleDown({ races = { BLOODELF } }, {
			description = TO_UNLOCK_THIS_QUESTLINE_YOU_NEED_TO_BE_5790C_DESCRIPTION,
			groups = bubbleDown({
				minReputation = { FACTION_SILVERMOON_CITY, EXALTED }
			}, {
				q(65652, {	-- Summons from the Matriarch (non-Paladin)
					-- sourceQuests = { },
					provider = { "n", 176789 },	-- Lady Liadrin
					coord = { 25.4, 52.1, ORIBOS },
					classes = exclude({ PALADIN, SHAMAN, DRUID, EVOKER }, ALL_CLASSES),
				}),
				q(63479, {	-- Summons from the Matriarch (Paladin)
					-- sourceQuests = { },
					provider = { "n", 176789 },	-- Lady Liadrin
					coord = { 25.4, 52.1, ORIBOS },
					classes = { PALADIN },
				}),
				q(63480, {	-- Briefing
					sourceQuests = { 65652, 63479 },	-- Summons from the Matriarch
					provider = { "n", 176796 },	-- Lady Liadrin
					coord = { 90.0, 37.5, SILVERMOON_CITY },
				}),
				q(63481, {	-- Tranquillien Besieged
					sourceQuests = { 63480 },	-- Briefing
					provider = { "n", 176796 },	-- Lady Liadrin
					coord = { 90.0, 37.5, SILVERMOON_CITY },
				}),
				q(63482, {	-- Death to the Scourge
					sourceQuests = { 63481 },	-- Tranquillien Besieged
					provider = { "n", 176826 },	-- Lady Liadrin
					coord = { 48.5, 32.1, GHOSTLANDS },
				}),
				q(63483, {	-- Magus Installation
					sourceQuests = { 63481 },	-- Tranquillien Besieged
					provider = { "n", 176829 },	-- Archmage Aethas Sunreaver
					coord = { 48.6, 32.1, GHOSTLANDS },
				}),
				q(63484, {	-- A Knight's Weapon
					sourceQuests = {
						63482,	-- Death to the Scourge
						63483,	-- Magus Installation
					},
					provider = { "n", 176826 },	-- Lady Liadrin
					coord = { 48.5, 32.1, GHOSTLANDS },
					groups = {
						o(366592, {
							coord = { 48.6, 32.5, GHOSTLANDS },
							groups = { i(184895) },	-- Forged Ranseur (QI!)
						}),
					},
				}),
				q(63485, {	-- An Honest Heart
					sourceQuests = { 63484 },	-- A Knight's Weapon
					provider = { "n", 176826 },	-- Lady Liadrin
					coord = { 48.5, 32.1, GHOSTLANDS },
				}),
				q(63486, {	-- An Unbreakable Will
					sourceQuests = { 63484 },	-- A Knight's Weapon
					provider = { "n", 176826 },	-- Lady Liadrin
					coord = { 48.5, 32.1, GHOSTLANDS },
				}),
				q(63522, {	-- A Fair Race
					sourceQuests = { 63485 },	-- An Honest Heart
					provider = { "n", 176932 },	-- Vandellor
					coord = { 45.0, 68.9, BASTION },
				}),
				q(63519, {	-- Unfair Fight
					sourceQuests = { 63486 },	-- An Unbreakable Will
					provider = { "n", 176915 },	-- Fightlord San
					coord = { 46.7, 45.8, MALDRAXXUS },
				}),
				q(63487, {	-- Return to the Ghostlands
					sourceQuests = {
						63522,	-- A Fair Race
						63519,	-- Unfair Fight
					},
					qgs = {
						176914,	-- Salandria
						176930,	-- Salandria
					},	-- Salandria
					coords = {
						{ 45.0, 68.9, BASTION },
						{ 46.7, 45.8, MALDRAXXUS },
					},
				}),
				q(63488, {	-- I Am the Blade of the Light
					sourceQuests = { 63487 },	-- Return to the Ghostlands
					provider = { "n", 176826 },	-- Lady Liadrin
					coord = { 48.5, 32.1, GHOSTLANDS },
				}),
				q(63489, {	-- Justice Long Overdue
					sourceQuests = { 63488 },	-- I Am the Blade of the Light
					provider = { "n", 176882 },	-- Lady Liadrin
					coord = { 35.6, 73.0, GHOSTLANDS },
					groups = {
						i(191604, {	-- Veil-Touched Ranseur
							classes = { WARRIOR, PALADIN, HUNTER, DEATHKNIGHT, MONK },	-- Only given to classes which can equip polearms
						}),
					},
				}),
				q(65653, {	-- Victory for the Sin'dorei
					sourceQuests = { 63489 },	-- Justice Long Overdue
					provider = { "n", 176882 },	-- Lady Liadrin
					coord = { 34.2, 77.4, GHOSTLANDS },
					classes = exclude({PALADIN}, BLOOD_ELF_CLASSES),
					groups = { i(191566) },	-- Elusive Emerald Hawkstrider (MOUNT!)
				}),
				q(63490, {	-- Blood Knight
					sourceQuests = { 63489 },	-- Justice Long Overdue
					provider = { "n", 176882 },	-- Lady Liadrin
					coords = { 34.0, 77.4, GHOSTLANDS },
					classes = { PALADIN },
					groups = {
						i(191566),	-- Elusive Emerald Hawkstrider (MOUNT!)
						iensemble(191565),	-- Ensemble: Blood Knight's Dedication
					},
				}),
				n(189038, {	-- Fallen Knight's Ranseur
					sourceQuests = { 63490 },	-- Blood Knight
					coord = { 34.8, 81.9, GHOSTLANDS },
					questID = 66480,
					classes = { PALADIN },
					groups = { i(191957) },	-- Fallen Knight's Ranseur
				}),
			}),
		})),
		race(DARKIRON, bubbleDown({ races = { DARKIRON } }, {
			description = TO_UNLOCK_THIS_QUESTLINE_YOU_NEED_TO_BE_2A0C5_DESCRIPTION,
			groups = {
				q(63494, {	-- The Anvil-Thane's Designs
					sourceQuests = { 51483 },	-- Heritage o' the Dark Iron
					provider = { "n", 144154 },	-- Anvil-Thane Thurgaden
					coord = { 57.2, 31.9, 1186 },
				}),
				q(63498, {	-- Brawl or Brew
					sourceQuests = { 63494 },	-- The Anvil-Thane's Designs
					provider = { "n", 176828 },	-- Strongarm Jarden
					coord = { 51.7, 33.1, 1186 },
					groups = {
						i(184894),	-- Thurgaden's Designs
					},
				}),
				q(63501, {	-- It's Called Borrowing
					sourceQuests = { 63498 },	-- Brawl or Brew
					qs = 184894,	-- Thurgaden's Designs (QS!)
					qis = {
						184916,	-- Boiling Flamecore (QI!)
						184917,	-- Flamepoint Engraver (QI!)
					},
					groups = {
						o(367037, {	-- Darkforged Ingot
							coords = {
								{ 54.4, 27.0, 1186 },
								{ 59.6, 28.8, 1186 },
								{ 60.8, 22.4, 1186 },
								{ 62.2, 19.4, 1186 },
								{ 64.0, 20.4, 1186 },
								{ 66.2, 30.7, 1186 },
								{ 67.4, 28.2, 1186 },
							},
							groups = { i(184915) },	-- Darkforged Ingot (QI!)
						}),
					},
				}),
				q(63502, {	-- Weapons o' the Dark Iron
					sourceQuests = { 63501 },	-- It's Called Borrowing
					provider = { "n", 144154 },	-- Anvil-Thane Thurgaden
					coord = { 57.2, 31.9, 1186 },
					groups = { iensemble(184922) },	-- Arsenal: Lavaforge Armaments (COSMETIC!)
				}),
				q(65563, {	-- Delivery for Kasea
					sourceQuests = { 63502 },	-- Weapons o' the Dark Iron
					provider = { "n", 144154 },	-- Anvil-Thane Thurgaden
					coord = { 57.2, 31.9, 1186 },
				}),
				q(65564, {	-- Good Fiery Boy
					sourceQuests = { 65563 },	-- Delivery for Kasea
					provider = { "n", 144119 },	-- Kasea Angerforge
					coord = { 47.7, 47.0, 1186 },
					groups = {
						o(375827, {	-- Crate of Provisions
							coords = {
								{ 46.3, 49.8, 1186 },
								{ 47.4, 42.7, 1186 },
								{ 47.5, 42.4, 1186 },
								{ 50.1, 43.0, 1186 },
							},
							groups = { i(190606) },	-- Charred Steak (QI!)
						}),
						--
						i(191123),	-- Grimhowl (MOUNT!)
					},
				}),
			},
		})),
	},
}));
