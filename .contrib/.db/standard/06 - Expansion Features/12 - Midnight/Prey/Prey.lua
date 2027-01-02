-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local REPEATABLE_SPECIAL_PREY_MOB_ON_THE_COILED_ISLE_DESCRIPTION = createLocalizationString({
	readable = "Repeatable special Prey Mob on The Coiled Isle. Spawned as a public event by burning 98...",
	constant = "REPEATABLE_SPECIAL_PREY_MOB_ON_THE_COILED_ISLE_DESCRIPTION",
	export = true,
	text = {
		en = "Repeatable special Prey Mob on The Coiled Isle.\nSpawned as a public event by burning 98x Ossified Relic at a Haunted Brazier. Has Delayed Demise (immune 15s on spawn), keep attacking or he despawns and the Relics are lost.\n\nRequires Preyhunter's Journey Rank 1 unlocked and Prey: Curse of the Isle, activated by Astalor Bloodsworn, npc 266481.\nTo see/fight him and to get loot you must personally burn at least 1x Ossified Relic at the brazier.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "盘卷蛇岛上可重复出现的特殊猎物生物。\n在闹鬼火盆中焚烧 98 个骨化遗物，即可将其作为公共事件生成。拥有“延迟死亡”（生成后免疫 15 秒），持续攻击，否则他会消失，遗物也会丢失。\n\n需要已解锁“猎手之旅”等级 1，以及由非玩家角色阿斯塔洛·血誓（266481）激活的“猎物：岛屿诅咒”。\n要看到他、与他战斗并获取战利品，你必须亲自在火盆中焚烧至少 1 个骨化遗物。",
		-- TODO: tw = "",
	},
});

local PREYSEEKER_BOX_SYM = {
	SymSelector.select("MIDNIGHT_PREY_EVENT_COMPLETION"),{"pop"},
	{"where","headerID",ARMOR},{"finalize"},

	SymSelector.select("MIDNIGHT_PREY_EVENT_COMPLETION"),{"pop"},
	{"where","headerID",WEAPONS},{"finalize"},

	{"select","mapID",MAP.MIDNIGHT.QUELTHALAS},{"pop"},
	{"where","headerID",ZONE_REWARDS},{"pop"},
	{"where","headerID",ARMOR},{"pop"},
	{"where","filterID",TRINKET_F},
}

local TrapNPCs = {	-- probably a ton of these, it seems unique per target & difficulty
	247053,	-- Electrified Trap
	268072,	-- Envenomed Trap
	247070,	-- Gloomy Trap
	247071,	-- Shimmering Trap
	247072,	-- Vicious Trap
	247073,	-- Loa-Blessed Trap
	247074,	-- Ranger's Trap
	247075,	-- Entangled Trap
	247076,	-- Anointed Trap
	247077,	-- Void-Cursed Trap
	247078,	-- Void-Warped Trap
	247079,	-- Icy Trap
	247080,	-- Mana-Laden Trap
	247081,	-- Thorny Trap
	247082,	-- Twilight Trap
}

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.MID, {
	n(PREY, {
		n(ACHIEVEMENTS, {
			ach(62403),	-- 'Tis But A Scratch
			ach(63452, {	-- Fangs for the Memories
				timeline = { ADDED_12_1_0 },
				groups = { i(278372) },	-- Preyhunter's Fanged Effigy (DECOR!)
			}),
			ach(62383),	-- Gotta Hunt Them All
			ach(62142),	-- I Didn't Hear No Bell
			pvp(ach(62136)),	-- I'm Good At What I Do
			ach(62137),	-- I'm Not Trapped In Here With You
			ach(63644, {	-- Kill Me Now
				timeline = { ADDED_12_1_0 },
			}),
			ach(62140),	-- Kitchen Nightmare
			ach(63457, {	-- Let Sleeping Skulls Lie
				timeline = { ADDED_12_1_0 },
			}),
			ach(62141),	-- Look, I'm Just Trying To Fish Here
			ach(62139),	-- Midnight Hunter
			ach(62135),	-- Now It's A Party
			ach(63453, {	-- One, Two, Ral'kala's Coming for You (1/50)
				timeline = { ADDED_12_1_0 },
				groups = { i(278380) },	-- Preyhunter's Terror Bust (DECOR!)
			}),
			ach(63454, {	-- Nine, Ten, Never Sleep Again (50/50)
				timeline = { ADDED_12_1_0 },
				groups = { i(278376) },	-- Preyhunter's Terror Effigy (DECOR!)
			}),
			ach(62154, {	-- Prey: A Different Kind of Void (Hard)
				i(265798),	-- Preyseeker's Ren'dorei Bust (DECOR!)
			}),
			ach(62169, {	-- Prey: A Different Kind of Void (Nightmare)
				i(265796),	-- Preyseeker's Ren'dorei Effigy (DECOR!)
			}),
			ach(62165, {	-- Prey: A Thorn in the Side (Hard)
				i(265707),	-- Preyseeker's Thornspeaker Bust (DECOR!)
			}),
			ach(62183, {	-- Prey: A Thorn in the Side (Nightmare)
				i(265692),	-- Preyseeker's Thornspeaker Effigy (DECOR!)
			}),
			ach(62156, {	-- Prey: Anger Management (Hard)
				i(265699),	-- Preyseeker's Breaker Bust (DECOR!)
			}),
			ach(62174, {	-- Prey: Anger Management (Nightmare)
				i(265684),	-- Preyseeker's Breaker Effigy (DECOR!)
			}),
			ach(62160, {	-- Prey: Blinded By The Light (Hard)
				i(265702),	-- Preyseeker's Vindicator Bust (DECOR!)
			}),
			ach(62178, {	-- Prey: Blinded By The Light (Nightmare)
				i(265687),	-- Preyseeker's Vindicator Effigy (DECOR!)
			}),
			ach(62159, {	-- Prey: Bloody Green Thumbs (Hard)
				i(265701),	-- Preyseeker's Rutaani Bust (DECOR!)
			}),
			ach(62177, {	-- Prey: Bloody Green Thumbs (Nightmare)
				i(265686),	-- Preyseeker's Rutaani Effigy (DECOR!)
			}),
			ach(62166, {	-- Prey: Breaking the Blade (Hard)
				i(265708),	-- Preyseeker's Twilight Bust (DECOR!)
			}),
			ach(62184, {	-- Prey: Breaking the Blade (Nightmare)
				i(265694),	-- Preyseeker's Twilight Effigy (DECOR!)
			}),
			ach(62163, {	-- Prey: Chasing Death (Hard)
				i(265705),	-- Preyseeker's Knight-Errant Bust (DECOR!)
			}),
			ach(62181, {	-- Prey: Chasing Death (Nightmare)
				i(265690),	-- Preyseeker's Knight-Errant Effigy (DECOR!)
			}),
			ach(63415, {	-- Prey: Coiled Nightmares
				timeline = { ADDED_12_1_0 },
			}),
			ach(62162, {	-- Prey: Dominating the Void (Hard)
				i(265704),	-- Preyseeker's Executor Bust (DECOR!)
			}),
			ach(62180, {	-- Prey: Dominating the Void (Nightmare)
				i(265689),	-- Preyseeker's Executor Effigy (DECOR!)
			}),
			ach(62155, {	-- Prey: Ethereal Assassins (Hard)
				i(265698),	-- Preyseeker's Ethereal Bust (DECOR!)
			}),
			ach(62173, {	-- Prey: Ethereal Assassins (Nightmare)
				i(265683),	-- Preyseeker's Ethereal Effigy (DECOR!)
			}),
			achpart(61389, 42702),	-- Prey: Hard Mode I
			achpart(61388, 42702),	-- Prey: Hard Mode II
			ach(42702),	-- Prey: Hard Mode III
			ach(62153, {	-- Prey: Insane Inventors (Hard)
				i(265697),	-- Preyseeker's Tinker Bust (DECOR!)
			}),
			ach(62168, {	-- Prey: Insane Inventors (Nightmare)
				i(265682),	-- Preyseeker's Tinker Effigy (DECOR!)
			}),
			ach(62144, {	-- Prey: Mad Magisters (Hard)
				i(265696),	-- Preyseeker's Magister Bust (DECOR!)
			}),
			ach(62167, {	-- Prey: Mad Magisters (Nightmare)
				i(265681),	-- Preyseeker's Magister Effigy (DECOR!)
			}),
			achpart(61392, 42703),	-- Prey: Nightmare Mode I
			achpart(61391, 42703),	-- Prey: Nightmare Mode II
			ach(42703, {	-- Prey: Nightmare Mode III
				i(257193),	-- Preyseeker's Nightmare (MOUNT!)
			}),
			ach(62164, {	-- Prey: No Rest for the Wretched (Hard)
				i(265706),	-- Preyseeker's Wretched Bust (DECOR!)
			}),
			ach(62182, {	-- Prey: No Rest for the Wretched (Nightmare)
				i(265691),	-- Preyseeker's Wretched Effigy (DECOR!)
			}),
			achpart(61387, 42701),	-- Prey: Normal Mode I
			achpart(61386, 42701),	-- Prey: Normal Mode II
			ach(42701),	-- Prey: Normal Mode III
			ach(62161, {	-- Prey: Outsmarting the Schemers (Hard)
				i(265703),	-- Preyseeker's Consul Bust (DECOR!)
			}),
			ach(62179, {	-- Prey: Outsmarting the Schemers (Nightmare)
				i(265688),	-- Preyseeker's Consul Effigy (DECOR!)
			}),
			ach(62157, {	-- Prey: Sadistic Shamans (Hard)
				i(265700),	-- Preyseeker's Amani Bust (DECOR!)
			}),
			ach(62175, {	-- Prey: Sadistic Shamans (Nightmare)
				i(265685),	-- Preyseeker's Amani Effigy (DECOR!)
			}),
			ach(62158, {	-- Prey: The Fallen Farstriders (Hard)
				i(265799),	-- Preyseeker's Farstrider Bust (DECOR!)
			}),
			ach(62176, {	-- Prey: The Fallen Farstriders (Nightmare)
				i(265797),	-- Preyseeker's Farstrider Effigy (DECOR!)
			}),
			ach(62351, {	-- Preying For Midnight
				title(755),	-- Preyseeker <Name>
			}),
			ach(63642, {	-- Sashay Away
				timeline = { ADDED_12_1_0 },
			}),
			ach(63451, {	-- Scales for Days
				timeline = { ADDED_12_1_0 },
				groups = { i(278369) },	-- Preyhunter's Scaled Effigy (DECOR!)
			}),
			ach(63416, {	-- That's a Wrap
				timeline = { ADDED_12_1_0 },
			}),
			ach(62134),	-- The Deadliest of Prey
			ach(62143, {crs=TrapNPCs}),	-- Trapped In The Middle With You
			ach(62138),	-- You're Trapped In Here With Me
			ach(63643, {	-- You Guys, Again?
				cr = 261796,	-- Pack Scout
				timeline = { ADDED_12_1_0 },
			}),
		}),
		n(EVENT_COMPLETION, {symselector=SymSelector.MIDNIGHT_PREY_EVENT_COMPLETION}),
		n(EVENT_COMPLETION, {
			filter(MISC, {
				i(269005),	-- Preyseeker's Glinting Coin Pouch
				i(255825, {crs=TrapNPCs}),	-- Disarmed Trap
			}),
			filter(REAGENTS, {
				i(251283),	-- Tormented Tantalum
			}),
			i(273000, { timeline = { ADDED_12_1_0 } }),	-- Corrosive Soul
			i(269006),	-- Preyseeker's Gleaming Coin Pouch
			i(269007),	-- Preyseeker's Glittering Coin Pouch
			i(279574, { timeline = { ADDED_12_1_0 } }),	-- Preyhunter's Hero Chest
		}),
		n(QUESTS, {
			q(95114, {	-- Prey: A Crimson Summons
				--sourceQuests = { ??? },	-- ??
				provider = { "n", 259865 },	-- Image of Astalor Bloodsworn
				coords = {
					{ 47.6, 71.1, MAP.MIDNIGHT.SILVERMOON_CITY },
					{ 51.6, 70.1, MAP.MIDNIGHT.VOIDSTORM },
				},
				isBreadcrumb = true,
				lvl = 90,
			}),
			q(92926, {	-- Astalor's Initiative
				sourceQuests = { 95114 },	-- Prey: A Crimson Summons
				provider = { "n", 246231 },	-- Astalor Bloodsworn
				coord = { 56.7, 65.4, MAP.MIDNIGHT.SILVERMOON_CITY },
			}),
			q(92945, {	-- The Power of Anguish
				sourceQuests = { 92926 },	-- Astalor's Initiative
				provider = { "n", 253513 },	-- Astalor Bloodsworn
				coord = { 42.8, 10.3, MAP.MIDNIGHT.EVERSONG_WOODS },
				groups = {
					objective(1, {	-- 0/1 Crystalline Vessel inspected
						provider = { "o", 602732 },	-- Crystalline Vessel
						coord = { 42.8, 10.4, MAP.MIDNIGHT.EVERSONG_WOODS },
					}),
				},
			}),
			q(93043, {	-- When Predator Becomes Prey
				sourceQuests = { 92945 },	-- The Power of Anguish
				provider = { "n", 253513 },	-- Astalor Bloodsworn
				coord = { 42.8, 10.3, MAP.MIDNIGHT.EVERSONG_WOODS },
				groups = {
					objective(1, {	-- 0/1 Captured Gnarldin released
						provider = { "o", 584776 },	-- Bloodsworn Cage
						coord = { 43.0, 10.4, MAP.MIDNIGHT.EVERSONG_WOODS },
					}),
				},
			}),
			q(93086, {	-- To the Sanctum!
				sourceQuests = { 93043 },	-- When Predator Becomes Prey
				provider = { "n", 253513 },	-- Astalor Bloodsworn
				coord = { 42.8, 10.3, MAP.MIDNIGHT.EVERSONG_WOODS },
			}),
			q(92177, {	-- One Hero's Prey
				sourceQuests = { 93086 },	-- To the Sanctum! (TODO: unsure if it is still same quest chain, but up after this quest)
				provider = { "n", 246231 },	-- Astalor Bloodsworn
				coord = { 56.7, 65.4, MAP.MIDNIGHT.SILVERMOON_CITY },
				groups = {
					objective(4, {	-- 0/1 Void Splinter
						provider = { "i", 249433 },	-- Void Splinter
					}),
				},
			}),
			q(92178, {	-- Practical Magic
				sourceQuests = { 92177 },	-- One Hero's Prey
				provider = { "n", 246231 },	-- Astalor Bloodsworn
				coord = { 56.7, 65.4, MAP.MIDNIGHT.SILVERMOON_CITY },
				groups = {
					objective(1, {	-- 0/1 Meet Astalor below his chambers
						provider = { "i", 264513 },	-- Crystalline Vessel
					}),
					objective(2, {	-- 0/1 Weaponry imbued
						provider = { "o", 570952 },	-- Sin'dorei Weaponry
						coord = { 56.1, 59.4, MAP.MIDNIGHT.SILVERMOON_CITY },
					}),
					objective(3, {	-- 0/1 Arcane Construct imbued
						provider = { "n", 250256 },	-- Arcane Construct
						coord = { 55.4, 59.2, MAP.MIDNIGHT.SILVERMOON_CITY },
					}),
					objective(4, {	-- 0/1 Mana Wyrms imbued
						provider = { "n", 250869 },	-- Docile Mana Wyrm
						coord = { 56.2, 61.0, MAP.MIDNIGHT.SILVERMOON_CITY },
					}),
					--spell(1270744),	-- Prey: Hard Difficulty
				},
			}),
			-- Renown 3 (but it "technically" just one big chain but unsure if there will be kind of rep boost and it could be skipped, gonna figure out)
			q(92179, {	-- Dark Mending
				sourceQuests = { 92178 },	-- Practical Magic
				provider = { "n", 246231 },	-- Astalor Bloodsworn
				coord = { 56.7, 65.4, MAP.MIDNIGHT.SILVERMOON_CITY },
			}),
			q(92180, {	-- Precious Jewels
				sourceQuests = { 92179 },	-- Dark Mending
				provider = { "n", 246231 },	-- Astalor Bloodsworn
				coord = { 56.7, 65.4, MAP.MIDNIGHT.SILVERMOON_CITY },
				groups = {
					i(258023),	-- Skilled Preyseeker's Knapsack (COSMETIC!)
				},
			}),
			-- Renown 4 / Nightmare mode
			q(92181, {	-- Garden Variety Sacrifices
				sourceQuests = { 92180 },	-- Precious Jewels
				provider = { "n", 246231 },	-- Astalor Bloodsworn
				coord = { 56.7, 65.4, MAP.MIDNIGHT.SILVERMOON_CITY },
				groups = {
					objective(1, {	-- 0/10 Elves rescued from anguish
						providers = {
							{ "n", 250284 },	-- Silvermoon Resident
							{ "n", 258010 },	-- Blood Knight Adept
						},
						coords = {
							{ 32.6, 69.2, MAP.MIDNIGHT.SILVERMOON_CITY },
							{ 33.8, 67.4, MAP.MIDNIGHT.SILVERMOON_CITY },
						},
					}),
					objective(2, {	-- 0/8 Silvermoon Resident slain
						provider = { "n", 250284 },	-- Silvermoon Resident
						coord = { 32.6, 69.2, MAP.MIDNIGHT.SILVERMOON_CITY },
					}),
					objective(3, {	-- 0/8 Blood Knight Adept slain
						provider = { "n", 258010 },	-- Blood Knight Adept
						coord = { 33.8, 67.4, MAP.MIDNIGHT.SILVERMOON_CITY },
					}),
					objective(4, {	-- 0/4 Coalesced Anguish reclaimed
						provider = { "n", 258417 },	-- Coalesced Anguish
						coord = { 35.0, 73.8, MAP.MIDNIGHT.SILVERMOON_CITY },
					}),
				},
			}),
			q(92182, {	-- The Sheep or the Wolf
				sourceQuests = { 92181 },	-- Garden Variety Sacrifices
				provider = { "n", 246231 },	-- Astalor Bloodsworn
				coord = { 56.7, 65.4, MAP.MIDNIGHT.SILVERMOON_CITY },
			}),
			-- Weekly, up after r4 chain
			q(94446, {	-- A Nightmarish Task
				sourceQuests = { 92182 },	-- The Sheep or the Wolf
				-- #if AFTER 12.0.5
				sourceQuestNumRequired = 0,
				-- #endif
				provider = { "n", 246231 },	-- Astalor Bloodsworn
				coord = { 56.7, 65.4, MAP.MIDNIGHT.SILVERMOON_CITY },
				isWeekly = true,
				groups = {
					i(253342, { timeline = { REMOVED_12_1_0 } }),	-- Beacon of Hope
					i(275910, { timeline = { ADDED_12_1_0 } }),	-- Scalebound Herald's Flute
				},
			}),
			q(91277, {	-- Preferential Killing
				provider = { "n", 246231 },	-- Astalor Bloodsworn
				coord = { 56.7, 65.4, MAP.MIDNIGHT.SILVERMOON_CITY },
				minReputation = { 2764, 10 },	-- Prey Season 1, 10
				isWeekly = true,
			}),
			-- Season 2
			q(96004, {	-- Prey: A Slithering Threat
				--sourceQuests = { ??? },	-- ??
				qg = 246231,	-- Astalor Bloodsworn
				coord = { 56.7, 65.4, MAP.MIDNIGHT.SILVERMOON_CITY },
				timeline = { ADDED_12_1_0 },
				groups = {
					objective(1, {	-- 0/1 Batani, Kadani, Janoa or Kursak slain in Nightmare Mode
						providers = {
							{ "n", 261346 },	-- Janoa the Fang
							{ "n", 268430 },	-- Kursak the Coiled
							{ "n", 261349 },	-- Batani the Scaled
							{ "n", 268431 },	-- Kadani the Claw
						},
						coords = {
							{ 30.6, 59.6, MAP.MIDNIGHT.HARANDAR },
							{ 50.8, 67.8, MAP.MIDNIGHT.THE_COILED_ISLE },
							{ 31.6, 16.2, MAP.MIDNIGHT.ZULAMAN },
						},
					}),
				},
			}),
			q(96466, {	-- Prey: Anguish Island
				sourceQuests = { 96004 },	-- Prey: A Slithering Threat
				qg = 246231,	-- Astalor Bloodsworn
				coord = { 56.7, 65.4, MAP.MIDNIGHT.SILVERMOON_CITY },
				timeline = { ADDED_12_1_0 },
				groups = {
					objective(2, {	-- 0/1 Locate Astalor's servant in the Coiled Isle
						provider = { "n", 265506 },	-- Portal to the Coiled Isle
					}),
				},
			}),
			q(96474, {	-- Prey: Something for Astalor
				sourceQuests = { 96466 },	-- Prey: Anguish Island
				qg = 265267,	-- Sanctum Attendant Ethrandil
				coord = { 58.2, 48.7, MAP.MIDNIGHT.THE_COILED_ISLE },
				timeline = { ADDED_12_1_0 },
			}),
			q(96525, {	-- Prey: Out of Our Depth
				sourceQuests = { 96474 },	-- Prey: Something for Astalor
				qg = 265267,	-- Sanctum Attendant Ethrandil
				coord = { 58.2, 48.7, MAP.MIDNIGHT.THE_COILED_ISLE },
				timeline = { ADDED_12_1_0 },
			}),
			q(96503, {	-- Prey: A Ghostly Nightmare
				sourceQuests = { 96525 },	-- Prey: Out of Our Depth
				qg = 246231,	-- Astalor Bloodsworn
				coord = { 56.7, 65.4, MAP.MIDNIGHT.SILVERMOON_CITY },
				timeline = { ADDED_12_1_0 },
				groups = {
					objective(2, {	-- 0/1 Haunted Brazier investigated while Cursed
						provider = { "n", 265151 },	-- Haunted Brazier
					}),
					objective(4, {	-- 0/1 Terror of the Isle summoned at a Haunted Brazier and slain
						provider = { "n", 258928 },	-- Ral'kala <Terror of the Isle>
						coord = { 52.9, 42.2, MAP.MIDNIGHT.THE_COILED_ISLE },
					}),
				},
			}),
			q(96532, {	-- Prey: Attending the Attendant
				sourceQuests = { 96525 },	-- Prey: Out of Our Depth
				qg = 246231,	-- Astalor Bloodsworn
				coord = { 56.7, 65.4, MAP.MIDNIGHT.SILVERMOON_CITY },
				timeline = { ADDED_12_1_0 },
				groups = {
					objective(1, {	-- 0/1 Take the portal from Astalor's Sanctum to the Coiled Isle
						provider = { "n", 265506 },	-- Portal to the Coiled Isle
					}),
				},
			}),
			q(96528, {	-- Prey: Anguish from Beyond
				sourceQuests = { 96532 },	-- Prey: Attending the Attendant
				qg = 265529,	-- Sanctum Attendant Ethrandil
				coord = { 57.0, 33.3, MAP.MIDNIGHT.THE_COILED_ISLE },
				isDaily = true,
				timeline = { ADDED_12_1_0 },
				groups = {
					objective(1, {	-- 0/25 Revenant Prey slain
						provider = { "n", 265515 },	-- Revenant Prey
						coord = { 57.0, 33.3, MAP.MIDNIGHT.THE_COILED_ISLE },
					}),
					objective(2, {	-- 0/50 Cursed tomb explored:
						provider = { "o", 653484 },	-- Potent Ossified Relic
						coord = { 53.0, 32.0, MAP.MIDNIGHT.THE_COILED_ISLE },
					}),
					objective(3, {	-- 0/17 Servant of Ral'kala slain
						provider = { "n", 265566 },	-- Servant of Ral'kala
						coord = { 56.3, 31.7, MAP.MIDNIGHT.THE_COILED_ISLE },
					}),
					i(274422),	-- 100x Ossified Relic
				},
			}),
		}),
		n(QUESTS, sharedData({
			provider = { "n", 245824 },	-- Hunt Table
			coord = { 56.8, 65.3, MAP.MIDNIGHT.SILVERMOON_CITY },
			maxReputation = {
				-- #if AFTER 12.1.0
				2808, 10,	-- Prey Season 2, 10
				-- #else
				2764, 10,	-- Prey Season 1, 10
				-- #endif
			},
			isWeekly = true,
		}, {
			q(95023, { timeline = { ADDED_12_1_0 } }),	-- Prey: Batani the Scaled (Nightmare)
			q(91114),	-- Prey: Consul Nebulor (Normal)
			q(91245),	-- Prey: Consul Nebulor (Hard)
			q(91259),	-- Prey: Consul Nebulor (Nightmare)
			q(91112),	-- Prey: Crusader Luxia Maxwell (Normal)
			q(91243),	-- Prey: Crusader Luxia Maxwell (Hard)
			q(91257),	-- Prey: Crusader Luxia Maxwell (Nightmare)
			q(91100),	-- Prey: Deliah Gloomsong (Normal)
			q(91220),	-- Prey: Deliah Gloomsong (Hard)
			q(91221),	-- Prey: Deliah Gloomsong (Nightmare)
			q(91124),	-- Prey: Dengzag, the Darkened Blaze (Normal)
			q(91255),	-- Prey: Dengzag, the Darkened Blaze (Hard)
			q(91269),	-- Prey: Dengzag, the Darkened Blaze (Nightmare)
			q(91115),	-- Prey: Executor Kaenius (Normal)
			q(91246),	-- Prey: Executor Kaenius (Hard)
			q(91260),	-- Prey: Executor Kaenius (Nightmare)
			q(91123),	-- Prey: Grothoz, the Burning Shadow (Normal)
			q(91254),	-- Prey: Grothoz, the Burning Shadow (Hard)
			q(91268),	-- Prey: Grothoz, the Burning Shadow (Nightmare)
			q(91111),	-- Prey: High Vindicator Vureem (Normal)
			q(91242),	-- Prey: High Vindicator Vureem (Hard)
			q(91256),	-- Prey: High Vindicator Vureem (Nightmare)
			q(91116),	-- Prey: Imperator Enigmalia (Normal)
			q(91247),	-- Prey: Imperator Enigmalia (Hard)
			q(91261),	-- Prey: Imperator Enigmalia (Nightmare)
			q(95021, { timeline = { ADDED_12_1_0 } }),	-- Prey: Janoa the Fang (Nightmare)
			q(91103),	-- Prey: Jo'zolo the Breaker (Normal)
			q(91226),	-- Prey: Jo'zolo the Breaker (Hard)
			q(91227),	-- Prey: Jo'zolo the Breaker (Nightmare)
			q(95024, { timeline = { ADDED_12_1_0 } }),	-- Prey: Kadani the Claw (Nightmare)
			q(91117),	-- Prey: Knight-Errant Bloodshatter (Normal)
			q(91248),	-- Prey: Knight-Errant Bloodshatter (Hard)
			q(91262),	-- Prey: Knight-Errant Bloodshatter (Nightmare)
			q(95022, { timeline = { ADDED_12_1_0 } }),	-- Prey: Kursak the Coiled
			q(91098),	-- Prey: L-N-0R the Recycler (Normal)
			q(91216),	-- Prey: L-N-0R the Recycler (Hard)
			q(91217),	-- Prey: L-N-0R the Recycler (Nightmare)
			q(91110),	-- Prey: Lamyne of the Undercroft (Normal)
			q(91240),	-- Prey: Lamyne of the Undercroft (Hard)
			q(91241),	-- Prey: Lamyne of the Undercroft (Nightmare)
			q(91108),	-- Prey: Lieutenant Blazewing (Normal)
			q(91236),	-- Prey: Lieutenant Blazewing (Hard)
			q(91237),	-- Prey: Lieutenant Blazewing (Nightmare)
			q(91119),	-- Prey: Lost Theldrin (Normal)
			q(91250),	-- Prey: Lost Theldrin (Hard)
			q(91264),	-- Prey: Lost Theldrin (Nightmare)
			q(91095),	-- Prey: Magister Sunbreaker (Normal)
			q(91210),	-- Prey: Magister Sunbreaker (Hard)
			q(91211),	-- Prey: Magister Sunbreaker (Nightmare)
			q(91096),	-- Prey: Magistrix Emberlash (Normal)
			q(91212),	-- Prey: Magistrix Emberlash (Hard)
			q(91213),	-- Prey: Magistrix Emberlash (Nightmare)
			q(91099),	-- Prey: Mordril Shadowfell (Normal)
			q(91218),	-- Prey: Mordril Shadowfell (Hard)
			q(91219),	-- Prey: Mordril Shadowfell (Nightmare)
			q(91102),	-- Prey: Nexus-Edge Hadim (Normal)
			q(91224),	-- Prey: Nexus-Edge Hadim (Hard)
			q(91225),	-- Prey: Nexus-Edge Hadim (Nightmare)
			q(91120),	-- Prey: Neydra the Starving (Normal)
			q(91251),	-- Prey: Neydra the Starving (Hard)
			q(91265),	-- Prey: Neydra the Starving (Nightmare)
			q(91109),	-- Prey: Petyoll the Razorleaf (Normal)
			q(91238),	-- Prey: Petyoll the Razorleaf (Hard)
			q(91239),	-- Prey: Petyoll the Razorleaf (Nightmare)
			q(91101),	-- Prey: Phaseblade Talasha (Normal)
			q(91222),	-- Prey: Phaseblade Talasha (Hard)
			q(91223),	-- Prey: Phaseblade Talasha (Nightmare)
			q(91113),	-- Prey: Praetor Singularis (Normal)
			q(91244),	-- Prey: Praetor Singularis (Hard)
			q(91258),	-- Prey: Praetor Singularis (Nightmare)
			q(91107),	-- Prey: Ranger Swiftglade (Normal)
			q(91234),	-- Prey: Ranger Swiftglade (Hard)
			q(91235),	-- Prey: Ranger Swiftglade (Nightmare)
			q(91097),	-- Prey: Senior Tinker Ozwold (Normal)
			q(91214),	-- Prey: Senior Tinker Ozwold (Hard)
			q(91215),	-- Prey: Senior Tinker Ozwold (Nightmare)
			q(91105),	-- Prey: The Talon of Jan'alai (Normal)
			q(91230),	-- Prey: The Talon of Jan'alai (Hard)
			q(91231),	-- Prey: The Talon of Jan'alai (Nightmare)
			q(91106),	-- Prey: The Wing of Akil'zon (Normal)
			q(91232),	-- Prey: The Wing of Akil'zon (Hard)
			q(91233),	-- Prey: The Wing of Akil'zon (Nightmare)
			q(91122),	-- Prey: Thorn-Witch Liset (Normal)
			q(91253),	-- Prey: Thorn-Witch Liset (Hard)
			q(91267),	-- Prey: Thorn-Witch Liset (Nightmare)
			q(91121),	-- Prey: Thornspeaker Edgath (Normal)
			q(91252),	-- Prey: Thornspeaker Edgath (Hard)
			q(91266),	-- Prey: Thornspeaker Edgath (Nightmare)
			q(91118),	-- Prey: Vylenna the Defector (Normal)
			q(91249),	-- Prey: Vylenna the Defector (Hard)
			q(91263),	-- Prey: Vylenna the Defector (Nightmare)
			q(91104),	-- Prey: Zadu, Fist of Nalorakk (Normal)
			q(91228),	-- Prey: Zadu, Fist of Nalorakk (Hard)
			q(91229),	-- Prey: Zadu, Fist of Nalorakk (Nightmare)
		})),
		n(258928, {	-- Ral'kala <Terror of the Isle>
			description = REPEATABLE_SPECIAL_PREY_MOB_ON_THE_COILED_ISLE_DESCRIPTION,
			coords = {
				{ 29.5, 64.9, MAP.MIDNIGHT.THE_COILED_ISLE },
				{ 52.9, 42.2, MAP.MIDNIGHT.THE_COILED_ISLE },
				{ 68.4, 45.0, MAP.MIDNIGHT.THE_COILED_ISLE },
			},
			cr = 265151,	-- Haunted Brazier
			questID = 98551,
			cost = { { "i", 274422, 1 } },	-- Ossified Relic
			isWeekly = true,
			timeline = { ADDED_12_1_0 },
			groups = {
				i(263874),	-- Emerald-Encrusted Amani Ritual Skull (DECOR!)
				i(275659),	-- Hexflame Reaver (MOUNT!)
				i(278154),	-- Hooked Net Trap (DECOR!)
				i(278572),	-- Pale Hexscale (PET!)
				i(278374),	-- Preyhunter's Fanged Bust (DECOR!)
				i(276207),	-- Preyhunter's Masquerade (TOY!)
				i(278378),	-- Preyhunter's Scaled Bust (DECOR!)
			},
		}),
		n(REWARDS, {
			currency(3392),	-- Remnant of Anguish
		}),
		n(VENDORS, {
			n(258181, {	-- Construct Ali'a <Decor Specialist>
				coord = { 55.8, 66.0, MAP.MIDNIGHT.SILVERMOON_CITY },
				groups = {
					n(DECOR, {
						-- Season 1 Rewards
						anguish(400, i(265794)),	-- Preyseeker's Plinth (DECOR!)
						anguish(600, i(265795)),	-- Preyseeker's Ornate Plinth (DECOR!)
						anguish(400, i(265700)),	-- Preyseeker's Amani Bust (DECOR!)
						anguish(600, i(265685)),	-- Preyseeker's Amani Effigy (DECOR!)
						anguish(400, i(265699)),	-- Preyseeker's Breaker Bust (DECOR!)
						anguish(600, i(265684)),	-- Preyseeker's Breaker Effigy (DECOR!)
						anguish(400, i(265703)),	-- Preyseeker's Consul Bust (DECOR!)
						anguish(600, i(265688)),	-- Preyseeker's Consul Effigy (DECOR!)
						anguish(400, i(265704)),	-- Preyseeker's Executor Bust (DECOR!)
						anguish(600, i(265689)),	-- Preyseeker's Executor Effigy (DECOR!)
						anguish(400, i(265698)),	-- Preyseeker's Ethereal Bust (DECOR!)
						anguish(600, i(265683)),	-- Preyseeker's Ethereal Effigy (DECOR!)
						anguish(400, i(265799)),	-- Preyseeker's Farstrider Bust (DECOR!)
						anguish(600, i(265797)),	-- Preyseeker's Farstrider Effigy (DECOR!)
						anguish(400, i(265705)),	-- Preyseeker's Knight-Errant Bust (DECOR!)
						anguish(600, i(265690)),	-- Preyseeker's Knight-Errant Effigy (DECOR!)
						anguish(400, i(265696)),	-- Preyseeker's Magister Bust (DECOR!)
						anguish(600, i(265681)),	-- Preyseeker's Magister Effigy (DECOR!)
						anguish(400, i(265798)),	-- Preyseeker's Ren'dorei Bust (DECOR!)
						anguish(600, i(265796)),	-- Preyseeker's Ren'dorei Effigy (DECOR!)
						anguish(400, i(265701)),	-- Preyseeker's Rutaani Bust (DECOR!)
						anguish(600, i(265686)),	-- Preyseeker's Rutaani Effigy (DECOR!)
						anguish(400, i(265707)),	-- Preyseeker's Thornspeaker Bust (DECOR!)
						anguish(600, i(265692)),	-- Preyseeker's Thornspeaker Effigy (DECOR!)
						anguish(400, i(265697)),	-- Preyseeker's Tinker Bust (DECOR!)
						anguish(600, i(265682)),	-- Preyseeker's Tinker Effigy (DECOR!)
						anguish(400, i(265708)),	-- Preyseeker's Twilight Bust (DECOR!)
						anguish(600, i(265694)),	-- Preyseeker's Twilight Effigy (DECOR!)
						anguish(400, i(265702)),	-- Preyseeker's Vindicator Bust (DECOR!)
						anguish(600, i(265687)),	-- Preyseeker's Vindicator Effigy (DECOR!)
						anguish(400, i(265706)),	-- Preyseeker's Wretched Bust (DECOR!)
						anguish(600, i(265691)),	-- Preyseeker's Wretched Effigy (DECOR!)
						-- Season 2 Rewards
						anguish(100, i(278123, { timeline = { ADDED_12_1_0 } })),	-- Sturdy Silvermoon Crate Lid (DECOR!)
						anguish(100, i(278126, { timeline = { ADDED_12_1_0 } })),	-- Mysterious Sin'dorei Candlestick (DECOR!)
						anguish(100, i(278130, { timeline = { ADDED_12_1_0 } })),	-- Gilded Silvermoon Compass (DECOR!)
						anguish(100, i(278134, { timeline = { ADDED_12_1_0 } })),	-- Sturdy Silvermoon Crate (DECOR!)
						anguish(200, i(250870, { timeline = { ADDED_12_1_0 } })),	-- Crimson Crystal Fragment (DECOR!)
						anguish(200, i(253449, { timeline = { ADDED_12_1_0 } })),	-- Bound Silvermoon Drapes (DECOR!)
						anguish(200, i(278145, { timeline = { ADDED_12_1_0 } })),	-- Stonecarved Sin'dorei Jar (DECOR!)
						anguish(100, i(278148, { timeline = { ADDED_12_1_0 } })),	-- Adorned Sin'dorei Satchel (DECOR!)
						anguish(350, i(278151, { timeline = { ADDED_12_1_0 } })),	-- Blood Knight's Decorative Shield (DECOR!)
						anguish(350, i(250868, { timeline = { ADDED_12_1_0 } })),	-- Crimson Crystal Column (DECOR!)
						anguish(600, i(278369, { timeline = { ADDED_12_1_0 } })),	-- Preyhunter's Scaled Effigy (DECOR!)
						anguish(600, i(278372, { timeline = { ADDED_12_1_0 } })),	-- Preyhunter's Fanged Effigy (DECOR!)
						anguish(400, i(278380, { timeline = { ADDED_12_1_0 } })),	-- Preyhunter's Terror Bust (DECOR!)
						anguish(600, i(278376, { timeline = { ADDED_12_1_0 } })),	-- Preyhunter's Terror Effigy (DECOR!)
					}),
				},
			}),
			-- #if AFTER 12.1.0
			n(259939, {	-- Construct E'nui <Rewards>
				coord = { 56.9, 67.0, MAP.MIDNIGHT.SILVERMOON_CITY },
				timeline = { ADDED_12_1_0 },
				groups = {
					anguish(1200, i(259991)),	-- Lil' Preyseeker (PET!)
					anguish(800, i(264434)),	-- Voldy (PET!)
					anguish(2000, i(257191)),	-- Preyseeker's Hubris (MOUNT!)
					anguish(2550, i(257192)),	-- Preyseeker's Wrath (MOUNT!)
					anguish(400, i(258022)),	-- Skilled Preyseeker's Plumed Helm (COSMETIC!)
					anguish(400, i(258024)),	-- Skilled Preyseeker's Shoulder-spikes (COSMETIC!)
					anguish(500, i(258028)),	-- Famed Preyseeker's Plumed Helm (COSMETIC!)
					anguish(500, i(258026)),	-- Famed Preyseeker's Shoulder-spikes (COSMETIC!)
					anguish(500, i(258030)),	-- Famed Preyseeker's Knapsack (COSMETIC!)
					anguish(1600, iensemble(266196)),	-- Ensemble: Preyseeker's Refined Armor
					anguish(1600, iensemble(266197)),	-- Ensemble: Preyseeker's Sleek Armor
					anguish(1600, iensemble(266198)),	-- Ensemble: Preyseeker's Rugged Armor
					anguish(1600, iensemble(266199)),	-- Ensemble: Preyseeker's Polished Armor
					anguish(1600, iensemble(278241)),	-- Arsenal: Preyseeker's Lost Armaments
					anguish(800, i(263933)),	-- Preyseeker's Hearthstone (TOY!)
					anguish(600, i(264666)),	-- Rod of Exanguishation (TOY!)
					i(256754, {	-- Formula: Enchant Shoulders - Nature's Embrace (RECIPE!)
						cost = {
							{ "c", ARTISAN_MOXIE.ENCHANTING, 150 },
							{ "c", 3392, 500 },	-- Remnant of Anguish
						},
					}),
					i(256756, {	-- Formula: Enchant Boots - Farstrider's Hunt (RECIPE!)
						cost = {
							{ "c", ARTISAN_MOXIE.ENCHANTING, 150 },
							{ "c", 3392, 500 },	-- Remnant of Anguish
						},
					}),
					i(267399, {	-- Technique: Sturdy Ren'dorei Cask (RECIPE!)
						cost = {
							{ "c", ARTISAN_MOXIE.INSCRIPTION, 150 },
							{ "c", 3392, 500 },	-- Remnant of Anguish
						},
					}),
					i(267400, {	-- Technique: Wild Hanging Scroll (RECIPE!)
						cost = {
							{ "c", ARTISAN_MOXIE.INSCRIPTION, 150 },
							{ "c", 3392, 500 },	-- Remnant of Anguish
						},
					}),
				},
			}),
			-- #endif
			n(252956, {	-- Construct V'anore <Rewards>
				coord = { 55.7, 65.8, MAP.MIDNIGHT.SILVERMOON_CITY },
				groups = {
					-- #IF AFTER 12.1.0
					-- Season 2 Rewards
					anguish(800, i(276229, { timeline = { ADDED_12_1_0 } })),	-- Preyhunter's Trophy Stand (TOY!)
					anguish(600, i(276258, { timeline = { ADDED_12_1_0 } })),	-- Companion Command Crystal (TOY!)
					i(275312, {	-- Formula: Furious Tiki Mask (RECIPE!)
						timeline = { ADDED_12_1_0 },
						cost = {
							{ "c", ARTISAN_MOXIE.ENCHANTING, 150 },
							{ "c", 3392, 500 },	-- Remnant of Anguish
						},
					}),
					i(273061, {	-- Plans: Hunter's Ritual Stone (RECIPE!)
						timeline = { ADDED_12_1_0 },
						cost = {
							{ "c", ARTISAN_MOXIE.BLACKSMITHING, 150 },
							{ "c", 3392, 500 },	-- Remnant of Anguish
						},
					}),
					i(275275, {	-- Recipe: Concocted Poisonous Residue (RECIPE!)
						timeline = { ADDED_12_1_0 },
						cost = {
							{ "c", ARTISAN_MOXIE.ALCHEMY, 150 },
							{ "c", 3392, 500 },	-- Remnant of Anguish
						},
					}),
					anguish(500, i(258029, { timeline = { ADDED_12_1_0 } })),	-- Vaunted Preyhunter's Plumed Helm (COSMETIC!)
					anguish(500, i(258027, { timeline = { ADDED_12_1_0 } })),	-- Vaunted Preyhunter's Shoulder-Spikes (COSMETIC!)
					anguish(500, i(258031, { timeline = { ADDED_12_1_0 } })),	-- Vaunted Preyhunter's Knapsack (COSMETIC!)
					anguish(1600, iensemble(278101, { timeline = { ADDED_12_1_0 } })),	-- Ensemble: Preyhunter's Polished Armor
					anguish(1600, iensemble(278103, { timeline = { ADDED_12_1_0 } })),	-- Ensemble: Preyhunter's Rugged Armor
					anguish(1600, iensemble(278104, { timeline = { ADDED_12_1_0 } })),	-- Ensemble: Preyhunter's Sleek Armor
					anguish(1600, iensemble(278105, { timeline = { ADDED_12_1_0 } })),	-- Ensemble: Preyhunter's Refined Armor
					anguish(1600, iensemble(278261, { timeline = { ADDED_12_1_0 } })),	-- Arsenal: Preyhunter's Lost Armaments
					anguish(1200, i(275704, { timeline = { ADDED_12_1_0 } })),	-- Preyhunter's Riftbreaker (PET!)
					anguish(1200, i(275702, { timeline = { ADDED_12_1_0 } })),	-- Preyhunter's Prismguard (PET!)
					anguish(1000, i(279092, { timeline = { ADDED_12_1_0 } })),	-- Anguish-Touched Pouch
					anguish(2250, i(275660, { timeline = { ADDED_12_1_0 } })),	-- Preyhunter's Courser (MOUNT!)
					-- #else
					-- Season 1 Rewards. Moved to Construct E'nui at the start of Season 2
					anguish(1200, i(259991)),	-- Lil' Preyseeker (PET!)
					anguish(800, i(264434)),	-- Voldy (PET!)
					anguish(2000, i(257191)),	-- Preyseeker's Hubris (MOUNT!)
					anguish(2550, i(257192)),	-- Preyseeker's Wrath (MOUNT!)
					anguish(400, i(258022)),	-- Skilled Preyseeker's Plumed Helm (COSMETIC!)
					anguish(400, i(258024)),	-- Skilled Preyseeker's Shoulder-spikes (COSMETIC!)
					anguish(500, i(258028)),	-- Famed Preyseeker's Plumed Helm (COSMETIC!)
					anguish(500, i(258026)),	-- Famed Preyseeker's Shoulder-spikes (COSMETIC!)
					anguish(500, i(258030)),	-- Famed Preyseeker's Knapsack (COSMETIC!)
					anguish(1600, iensemble(266196)),	-- Ensemble: Preyseeker's Refined Armor
					anguish(1600, iensemble(266197)),	-- Ensemble: Preyseeker's Sleek Armor
					anguish(1600, iensemble(266198)),	-- Ensemble: Preyseeker's Rugged Armor
					anguish(1600, iensemble(266199)),	-- Ensemble: Preyseeker's Polished Armor
					anguish(800, i(263933)),	-- Preyseeker's Hearthstone (TOY!)
					anguish(600, i(264666)),	-- Rod of Exanguishation (TOY!)
					i(256754, {	-- Formula: Enchant Shoulders - Nature's Embrace (RECIPE!)
						cost = {
							{ "c", ARTISAN_MOXIE.ENCHANTING, 150 },
							{ "c", 3392, 500 },	-- Remnant of Anguish
						},
					}),
					i(256756, {	-- Formula: Enchant Boots - Farstrider's Hunt (RECIPE!)
						cost = {
							{ "c", ARTISAN_MOXIE.ENCHANTING, 150 },
							{ "c", 3392, 500 },	-- Remnant of Anguish
						},
					}),
					i(267399, {	-- Technique: Sturdy Ren'dorei Cask (RECIPE!)
						cost = {
							{ "c", ARTISAN_MOXIE.INSCRIPTION, 150 },
							{ "c", 3392, 500 },	-- Remnant of Anguish
						},
					}),
					i(267400, {	-- Technique: Wild Hanging Scroll (RECIPE!)
						cost = {
							{ "c", ARTISAN_MOXIE.INSCRIPTION, 150 },
							{ "c", 3392, 500 },	-- Remnant of Anguish
						},
					}),
					-- #endif
				},
			}),
		}),
		n(WORLD_QUESTS, sharedData({
			isWorldQuest = true,
		}, {
			-- Season 1
			q(91601, {	-- Prey: Apex Predator
				coord = { 42.7, 56.0, MAP.MIDNIGHT.EVERSONG_WOODS },
			}),
			q(91602, {	-- Prey: Apex Predator (TODO: (un)flagged after filling up bar in Zul'Aman zone)
				--coord = { X, Y, MAP.MIDNIGHT.EVERSONG_WOODS },
			}),
			q(91604, {	-- Prey: Apex Predator (TODO: fired after filling up progress during hard mode in Zul'Aman)
				--coord = { X, Y, MAP.MIDNIGHT.ZULAMAN },
			}),
			q(91207, {	-- Prey: Apex Predator (TODO: probably could be wrongly flagged after fill up bar during hard mode)
				coord = { 42.7, 56.0, MAP.MIDNIGHT.EVERSONG_WOODS },
			}),
			q(91523, {	-- Prey: Concealed Threat (TODO: (un)flagged after picked up Deliah Gloomsong (Hard))
				coord = { 33.3, 45.5, MAP.MIDNIGHT.VOIDSTORM },
				groups = {
					objective(1, {	-- 0/5 Empowering Voidsphere destroyed
						provider = { "o", 556464 },	-- Empowering Voidsphere
						coord = { 34.8, 47.3, MAP.MIDNIGHT.VOIDSTORM },
					}),
				},
			}),
			q(91590, {	-- Prey: Concealed Threat
				coord = { 38.8, 70.5, MAP.MIDNIGHT.EVERSONG_WOODS },
				groups = {
					objective(1, {	-- 0/5 Empowering Focus destroyed
						provider = { "o", 557575 },	-- Empowering Focus
						coord = { 39.1, 71.2, MAP.MIDNIGHT.EVERSONG_WOODS },
					}),
				},
			}),
			q(91591, {	-- Prey: Concealed Threat (TODO: probably could be wrongly flagged after fill up bar during hard mode)
				coord = { 38.8, 70.5, MAP.MIDNIGHT.EVERSONG_WOODS },
				groups = {
					objective(1, {	-- 0/5 Empowering Urn destroyed
						provider = { "o", 557578 },	-- Empowering Urn
						coord = { 23.8, 64.1, MAP.MIDNIGHT.ZULAMAN },
					}),
				},
			}),
			q(91592, {	-- Prey: Concealed Threat (TODO: probably could be wrongly flagged after fill up bar during nightmare mode)
				coord = { 38.8, 70.5, MAP.MIDNIGHT.EVERSONG_WOODS },
				groups = {
					objective(1, {	-- 0/5 Empowering Bloom destroyed
						provider = { "o", 557576 },	-- Empowering Bloom
						coord = { 55.5, 59.9, MAP.MIDNIGHT.HARANDAR },
					}),
				},
			}),
			q(91458, {	-- Prey: Endurance Hunter (TODO: fired after filling up progress during normal mode)
				--coord = { X, Y, MAP.MIDNIGHT.EVERSONG_WOODS },
			}),
			q(91594, {	-- Prey: Endurance Hunter
				coord = { 60.1, 71.7, MAP.MIDNIGHT.EVERSONG_WOODS },
			}),
			q(91595, {	-- Prey: Endurance Hunter (TODO: rng marked completed while was gathering ore/herb)
				coord = { 41.2, 30.0, MAP.MIDNIGHT.ZULAMAN },
			}),
			q(91596, {	-- Prey: Endurance Hunter (TODO: (un)flagged after picked up L-N-0R the Recycler (Hard))
				--coord = { X, Y, MAP.MIDNIGHT.EVERSONG_WOODS },
			}),
			-- Season 2
			q(95974, {	-- Prey: Abandoned Camp
				coord = { 54.2, 43.2, MAP.MIDNIGHT.THE_COILED_ISLE },
				timeline = { ADDED_12_1_0 },
				groups = {
					objective(1, {	-- 0/8 Tracks Found
						provider = { "n", 263254 },	-- Prey Track
						coord = { 53.0, 43.0, MAP.MIDNIGHT.THE_COILED_ISLE },
					}),
				},
			}),
			-- Exo Note: Following trigger on Quest Accept/Completion/Abandonment. I don't know which one is an actual World Quest (such as 95974) or HQTs or what ever
			q(96596, {	-- Prey: Abandoned Camp
				--coord = { X, Y, MAP.MIDNIGHT.THE_COILED_ISLE },
				timeline = { ADDED_12_1_0 },
				groups = {
					objective(1, {	-- 0/8 Tracks Found
						provider = { "n", 265767 },	-- Prey Track
						coord = { 42.0, 67.2, MAP.MIDNIGHT.VOIDSTORM },
					}),
				},
			}),
			q(96597, {	-- Prey: Abandoned Camp
				--coord = { X, Y, MAP.MIDNIGHT.THE_COILED_ISLE },
				timeline = { ADDED_12_1_0 },
				groups = {
					objective(1, {	-- 0/8 Tracks Found
						provider = { "n", 266103 },	-- Prey Track
						coord = { 54.0, 36.0, MAP.MIDNIGHT.HARANDAR },
					}),
				},
			}),
			q(96598, {	-- Prey: Abandoned Camp
				--coord = { X, Y, MAP.MIDNIGHT.THE_COILED_ISLE },
				timeline = { ADDED_12_1_0 },
				groups = {
					objective(1, {	-- 0/8 Tracks Found
						provider = { "n", 266187 },	-- Prey Track
						coord = { 41.4, 32.8, MAP.MIDNIGHT.ZULAMAN },
					}),
				},
			}),
			q(96599, {	-- Prey: Abandoned Camp
				--coord = { X, Y, MAP.MIDNIGHT.THE_COILED_ISLE },
				timeline = { ADDED_12_1_0 },
				groups = {
					objective(1, {	-- 0/8 Tracks Found
						provider = { "n", 266341 },	-- Prey Track
						coord = { 43.0, 56.4, MAP.MIDNIGHT.EVERSONG_WOODS },
					}),
				},
			}),
			q(95942, {	-- Prey: Venom Ambush
				--coord = { X, Y, MAP.MIDNIGHT.THE_COILED_ISLE },
				timeline = { ADDED_12_1_0 },
				groups = {
					objective(2, {	-- 0/100% Ambush Foiled
						providers = {
							{ "n", 263086 },	-- Preystalker Ambusher
							{ "n", 263127 },	-- Venom Shrouded Net
							{ "n", 263056 },	-- Fresh Blood
						},
						coords = {
							{ 69.4, 43.6, MAP.MIDNIGHT.THE_COILED_ISLE },
							{ 69.1, 43.7, MAP.MIDNIGHT.THE_COILED_ISLE },
						},
					}),
				},
			}),
			q(96588, {	-- Prey: Venom Ambush
				--coord = { X, Y, MAP.MIDNIGHT.THE_COILED_ISLE },
				timeline = { ADDED_12_1_0 },
				groups = {
					objective(2, {	-- 0/100% Ambush Foiled
						providers = {
							{ "n", 265807 },	-- Preystalker Ambusher
							{ "n", 265808 },	-- Venom Shrouded Net
							{ "n", 265806 },	-- Fresh Blood
						},
						coords = {
							{ 33.3, 45.7, MAP.MIDNIGHT.VOIDSTORM },
							{ 33.7, 46.8, MAP.MIDNIGHT.VOIDSTORM },
						},
					}),
				},
			}),
			q(96589, {	-- Prey: Venom Ambush
				--coord = { X, Y, MAP.MIDNIGHT.THE_COILED_ISLE },
				timeline = { ADDED_12_1_0 },
				groups = {
					objective(2, {	-- 0/100% Ambush Foiled
						providers = {
							{ "n", 266160 },	-- Preystalker Ambusher
							{ "n", 266161 },	-- Venom Shrouded Net
							{ "n", 266159 },	-- Fresh Blood
						},
						coords = {
							{ 65.5, 35.7, MAP.MIDNIGHT.HARANDAR },
							{ 66.5, 37.1, MAP.MIDNIGHT.HARANDAR },
						},
					}),
				},
			}),
			q(96590, {	-- Prey: Venom Ambush
				--coord = { X, Y, MAP.MIDNIGHT.THE_COILED_ISLE },
				timeline = { ADDED_12_1_0 },
				groups = {
					objective(2, {	-- 0/100% Ambush Foiled
						providers = {
							{ "n", 266239 },	-- Preystalker Ambusher
							{ "n", 266240 },	-- Venom Shrouded Net
							{ "n", 266238 },	-- Fresh Blood
						},
						coords = {
							{ 34.0, 83.0, MAP.MIDNIGHT.ZULAMAN },
							{ 34.4, 82.1, MAP.MIDNIGHT.ZULAMAN },
						},
					}),
				},
			}),
			q(96591, {	-- Prey: Venom Ambush
				--coord = { X, Y, MAP.MIDNIGHT.THE_COILED_ISLE },
				timeline = { ADDED_12_1_0 },
				groups = {
					objective(2, {	-- 0/100% Ambush Foiled
						providers = {
							{ "n", 266444 },	-- Preystalker Ambusher
							{ "n", 266445 },	-- Venom Shrouded Net
							{ "n", 266443 },	-- Fresh Blood
						},
						coords = {
							{ 61.2, 70.2, MAP.MIDNIGHT.EVERSONG_WOODS },
							{ 61.5, 69.0, MAP.MIDNIGHT.EVERSONG_WOODS },
						},
					}),
				},
			}),
			q(95989, {	-- Prey: Venomblade Burrows
				--coord = { X, Y, MAP.MIDNIGHT.THE_COILED_ISLE },
				timeline = { ADDED_12_1_0 },
				groups = {
					objective(1, {	-- 0/8 Hunting Burrows destroyed
						provider = { "n", 263365 },	-- Ula'tek Hunting Burrow
					}),
				},
			}),
			q(96592, {	-- Prey: Venomblade Burrows
				--coord = { X, Y, MAP.MIDNIGHT.THE_COILED_ISLE },
				timeline = { ADDED_12_1_0 },
				groups = {
					objective(1, {	-- 0/8 Hunting Burrows destroyed
						provider = { "n", 265780 },	-- Ula'tek Hunting Burrow
					}),
				},
			}),
			q(96593, {	-- Prey: Venomblade Burrows
				--coord = { X, Y, MAP.MIDNIGHT.THE_COILED_ISLE },
				timeline = { ADDED_12_1_0 },
				groups = {
					objective(1, {	-- 0/8 Hunting Burrows destroyed
						provider = { "n", 265830 },	-- Ula'tek Hunting Burrow
					}),
				},
			}),
			q(96594, {	-- Prey: Venomblade Burrows
				--coord = { X, Y, MAP.MIDNIGHT.THE_COILED_ISLE },
				timeline = { ADDED_12_1_0 },
				groups = {
					objective(1, {	-- 0/8 Hunting Burrows destroyed
						provider = { "n", 266232 },	-- Ula'tek Hunting Burrow
					}),
				},
			}),
			q(96595, {	-- Prey: Venomblade Burrows
				--coord = { X, Y, MAP.MIDNIGHT.THE_COILED_ISLE },
				timeline = { ADDED_12_1_0 },
				groups = {
					objective(1, {	-- 0/8 Hunting Burrows destroyed
						provider = { "n", 266437 },	-- Ula'tek Hunting Burrow
					}),
				},
			}),
		})),
	}),
}));

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.MID, {
	n(PREY, {
		-- Weekly
		n(QUESTS, sharedData({
			isWeekly = true,
		},{
			q(93872),	-- Prey completed, 1st per week
			q(93873),	-- Prey completed, 2nd per week
			q(93874),	-- Prey completed, 3rd per week
			q(93875),	-- Prey completed, 4th per week

			q(93168),	-- Prey Complete - Normal #1
			q(93853),	-- Prey Complete - Normal #2
			q(93855),	-- Prey Complete - Normal #3
			q(93856),	-- Prey Complete - Normal #4
			q(93169),	-- Prey Complete - Hard #1
			q(93857),	-- Prey Complete - Hard #2
			q(93858),	-- Prey Complete - Hard #3
			q(93860),	-- Prey Complete - Hard #4
			q(93170),	-- Prey Complete - Nightmare #1
			q(93861),	-- Prey Complete - Nightmare #2
			q(93863),	-- Prey Complete - Nightmare #3
			q(93864),	-- Prey Complete - Nightmare #4
			q(97115),	-- First Preference Killing of the week

			-- 12.1
			q(97809, { timeline = { ADDED_12_1_0 } }),	-- Related to killing Ral'kala
			q(97810, { timeline = { ADDED_12_1_0 } }),	-- Related to killing Ral'kala
		})),
		-- Prey Completion Reward HQTs (Season 2)
		-- One of these seems to flag when the reward chest of a prey holds a Corrosive Soul (273000): it was in all 7 reports that show the loot.
		-- What picks the ID is unknown: prey, zone, class, difficulty and hunt of the week all vary. Weekly is assumed.
		n(QUESTS, sharedData({
			isWeekly = true,
			timeline = { ADDED_12_1_0 },
		},{
			q(97761),	-- Prey reward with a Corrosive Soul
			q(97763),	-- Prey reward with a Corrosive Soul
			q(97764),	-- Prey reward with a Corrosive Soul
			q(97765),	-- Prey reward with a Corrosive Soul
			q(98502),	-- Prey reward with a Corrosive Soul
			q(98503),	-- Prey reward with a Corrosive Soul
			q(98504),	-- Prey reward with a Corrosive Soul
			q(98505),	-- Prey reward with a Corrosive Soul
			q(98506),	-- Prey reward with a Corrosive Soul
			q(98507),	-- Prey reward with a Corrosive Soul
			q(98508),	-- Prey reward with a Corrosive Soul
			q(98509),	-- Prey reward with a Corrosive Soul
		})),
		-- One-Time
		n(QUESTS, {
			--whatever that rng things are happen
			--q(95485),	-- after zone (Eversong Woods) rare kill during Prey (and unflagged at same frame)
			--q(95535),	-- completed/unflagged/completed/unflagged/completed (yes, 3 times), after Lost Guardian was killied during Prey in zone (hard mode)
			--q(95536),	-- unflagged after looting Minor Coalesced Anguish
			--q(95537),	-- same as above, but after Banuran was kiiled during Prey in zone (hard mode)
			--q(95538),	-- unflagged when looted some ore in zone during prey (hard mode)
			--q(95539),	-- unflagged when looted some ore in zone (Zul'Aman) during prey (hard mode)
			q(91414),	-- Flags and unflags after accepting and completing Random Prey contracts
			q(91415),	-- After choosing a Preference Killing
			q(98337, { timeline = { ADDED_12_1_0 } }),	-- First Prey completed in MID:S2
			q(98456, name(HEADERS.Item, 274422, { timeline = { ADDED_12_1_0 } })),	-- Appears to be looting a specific Ossified relic object @ 58.4, 48.9 on Coiled Isle
		}),
	}),
}))
