-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local THE_WARLOCK_GREEN_FIRE_IS_A_SPECIAL_VISUAL_DESCRIPTION = createLocalizationString({
	readable = "The Warlock Green Fire is a special visual effect for Destruction Warlocks. To unlock i...",
	constant = "THE_WARLOCK_GREEN_FIRE_IS_A_SPECIAL_VISUAL_DESCRIPTION",
	export = true,
	text = {
		en = "The Warlock Green Fire is a special visual effect for Destruction Warlocks. To unlock it you will have to complete a series of warlock-exclusive quests related to the Council of the Black Harvest.\n\nTo start the quest you must first find a Sealed Tome of the Lost Legion from rares on the Isle of Thunder.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "术士绿火是毁灭专精术士的一种特殊视觉效果。要解锁它，你必须完成一系列与黑暗收割议会相关的术士专属任务。\n\n要开始任务，你必须先在雷神岛从稀有怪物身上找到一本失落军团的封印魔典。",
		-- TODO: tw = "",
	},
});

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.MOP, applyclassicphase(MOP_PHASE_RISE_OF_THE_THUNDER_KING, {
	cl(WARLOCK, {
		description = THE_WARLOCK_GREEN_FIRE_IS_A_SPECIAL_VISUAL_DESCRIPTION,
		timeline = { ADDED_5_2_0 },
		groups = bubbleDown({ classes = { WARLOCK }, lvl = lvlsquish(90, 35, 35) },{
			n(QUESTS, {
				i(92426, {	-- Sealed Tome of the Lost Legion
					maps = { ISLE_OF_THUNDER },
					crs = {
						70000,	-- Al'tabim the All-Seeing
						70001,	-- Backbreaker Uru
						69999,	-- God-Hulk Ramuk
						69998,	-- Goda
						50358,	-- Haywire Sunreaver Construct
						69996,	-- Ku'lai the Skyclaw
						70002,	-- Lu-Ban
						70003,	-- Molthor
						69664,	-- Mumta
						69997,	-- Progenitus
					},
				}),
				i(92441, {	-- The Codex of Xerrath
					maps = { ISLE_OF_THUNDER },
					cost = {
						{ "i", 92426, 1 },	-- Sealed Tome of the Lost Legion
						{ "i", 5512, 1 },	-- Healthstone
					},
				}),
				q(32295, {	-- An Unusual Tome
					qs = 92441,	-- The Codex of Xerrath (QS!)
					maps = { ISLE_OF_THUNDER },
				}),
				q(32307, {	-- Reader for the Dead Tongue
					sourceQuests = { 32295 },	-- An Unusual Tome
					qgs = {
						5496,	-- Sandahl
						88705,	-- Kranosh
					},
					coords = {
						{ 39.8, 85.4, STORMWIND_CITY },	-- Sandahl
						{ 53.8, 35.8, ORGRIMMAR },	-- Kranosh
					},
					isBreadcrumb = true,
					groups = {
						objective(1, {	-- 0/1 The Codex of Xerrath
							provider = { "i", 92441 },	-- The Codex of Xerrath
						}),
					},
				}),
				q(32310, {	-- A Tale of Six Masters (A)
					sourceQuests = { 32307 },	-- Reader for the Dead Tongue
					qgs = {
						5496,	-- Sandahl
						5173,	-- Alexander Calder
					},
					coords = {
						{ 39.8, 85.4, STORMWIND_CITY },
						{ 50.2, 6.8, IRONFORGE },
					},
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/1 Read Part 1 of Legacy of the Masters
							provider = { "o", 212212 },	-- Legacy of the Masters (Part 1)
							coord = { 40.2, 84.9, STORMWIND_CITY },
						}),
						i(83078),	-- Legacy of the Masters (Part 1)
					},
				}),
				q(32309, {	-- A Tale of Six Masters (H)
					sourceQuests = { 32307 },	-- Reader for the Dead Tongue
					qg = 88705,	-- Kranosh
					coord = { 53.8, 35.8, ORGRIMMAR },
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/1 Read Part 1 of Legacy of the Masters
							provider = { "o", 212212 },	-- Legacy of the Masters (Part 1)
						}),
						i(83078),	-- Legacy of the Masters (Part 1)
					},
				}),
				q(32317, {	-- Seeking the Soulstones
					sourceQuests = {
						32310,	-- A Tale of Six Masters (A)
						32309,	-- A Tale of Six Masters (H)
					},
					qgs = {
						5496,	-- Sandahl
						5173,	-- Alexander Calder
						88705,	-- Kranosh
					},
					coords = {
						{ 39.8, 85.4, STORMWIND_CITY },
						{ 50.2, 6.8, IRONFORGE },
						{ 53.8, 35.8, ORGRIMMAR },
					},
					qi = 92471,	-- Jubeka's Journal (PQI!)
					groups = {
						objective(1, {	-- 0/1 Hellfire Fragment
							providers = {
								{ "i", 92494 },	-- Hellfire Fragment
								{ "o", 216325 },	-- Soulstone Fragment
								{ "o", 216327 },	-- Soulstone Fragment
							},
						}),
						objective(2, {	-- 0/1 Netherstorm Fragment
							providers = {
								{ "i", 92495 },	-- Netherstorm Fragment
								{ "o", 216327 },	-- Soulstone Fragment
								{ "o", 216325 },	-- Soulstone Fragment
								{ "o", 216328 },	-- Soulstone Fragment
							},
						}),
						objective(3, {	-- 0/1 Blade's Edge Fragment
							providers = {
								{ "i", 92496 },	-- Blade's Edge Fragment
								{ "o", 216327 },	-- Soulstone Fragment
								{ "o", 216325 },	-- Soulstone Fragment
								{ "o", 216326 },	-- Soulstone Fragment
							},
						}),
						objective(4, {	-- 0/1 Shadowmoon Fragment
							providers = {
								{ "i", 92497 },	-- Shadowmoon Fragment
								{ "o", 216327 },	-- Soulstone Fragment
								{ "o", 216325 },	-- Soulstone Fragment
							},
						}),
					},
				}),
				q(32324, {	-- Seek the Signal
					sourceQuests = { 32317 },	-- Seeking the Soulstones
				}),
				q(32325, {	-- Infiltrating the Black Temple
					sourceQuests = { 32324 },	-- Seek the Signal
					maps = {
						490,	-- The Black Temple (Illidari Training Grounds)
						491,	-- The Black Temple (Karabor Sewers)
						492,	-- The Black Temple (Sanctuary of Shadows)
						493,	-- The Black Temple (Halls of Anguish)
						494,	-- The Black Temple (Gorefiend's Vigil)
						495,	-- The Black Temple (Den of Mortal Delights)
						496,	-- The Black Temple (Chamber of Command)
						497,	-- The Black Temple (Temple Summit)
					},
					cost = { { "i", 92556, 1 } },	-- Empowered Soulcore
					groups = {
						spell(101508),	-- The Codex of Xerrath (CI!)
						mount(148972),	-- Dreadsteed (MOUNT!)
						mount(148970),	-- Felsteed (MOUNT!)
					},
				}),
				q(32340, {	-- Plunder the Black Temple
					sourceQuests = { 32325 },	-- Infiltrating the Black Temple
					maps = {
						490,	-- The Black Temple (Illidari Training Grounds)
						491,	-- The Black Temple (Karabor Sewers)
						492,	-- The Black Temple (Sanctuary of Shadows)
						493,	-- The Black Temple (Halls of Anguish)
						494,	-- The Black Temple (Gorefiend's Vigil)
						495,	-- The Black Temple (Den of Mortal Delights)
						496,	-- The Black Temple (Chamber of Command)
						497,	-- The Black Temple (Temple Summit)
					},
					groups = {
						ach(9016, {		-- Breaker of the Black Harvest
							timeline = { ADDED_6_0_2, REMOVED_6_0_3_LAUNCH },
							groups = {
								title(256),	-- <Name> of the Black Harvest
							},
						}),
					},
				}),
			}),
		}),
	}),
})));

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.MOP, applyclassicphase(MOP_PHASE_RISE_OF_THE_THUNDER_KING, {
	cl(WARLOCK, bubbleDown({ classes = { WARLOCK } }, {
		n(QUESTS, {
			q(32725, { timeline = { ADDED_5_2_0 } }),	-- Warlock Green Fire Questline - Reached Kanrethad
			q(32666, { timeline = { ADDED_5_2_0 } }),	-- Warlock Green Fire Questline - Reached Kanrethad
		}),
	})),
})));
