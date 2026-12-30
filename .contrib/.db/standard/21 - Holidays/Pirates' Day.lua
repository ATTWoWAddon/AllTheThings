--------------------------------------------
--     H O L I D A Y S  M O D U L E       --
--------------------------------------------

-- Descriptions used by this file.
local WHEN_YOU_SPEAK_WITH_HER_SHE_GIVES_YOU_DESCRIPTION = createLocalizationString({
	readable = "When you speak with her, she gives you a Pirate Costume buff that lasts for 12 hours.",
	constant = "WHEN_YOU_SPEAK_WITH_HER_SHE_GIVES_YOU_DESCRIPTION",
	export = true,
	text = {
		en = "When you speak with her, she gives you a Pirate Costume buff that lasts for 12 hours.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "与她交谈时，她会给予你持续12小时的'海盗装束'增益。",
		-- TODO: tw = "",
	},
});
local HARLAN_SWEETE_CAN_BE_FOUND_IN_FREEHOLD_ON_DESCRIPTION = createLocalizationString({
	readable = "Harlan Sweete can be found in Freehold on Tiragarde Sound, Kul Tiras.",
	constant = "HARLAN_SWEETE_CAN_BE_FOUND_IN_FREEHOLD_ON_DESCRIPTION",
	export = true,
	text = {
		en = "Harlan Sweete can be found in Freehold on Tiragarde Sound, Kul Tiras.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "哈兰·斯威提位于库尔提拉斯提拉加德海峡的自由镇。",
		-- TODO: tw = "",
	},
});
local TO_PURCHASE_THIS_TOY_YOU_MUST_HAVE_EARNED_DESCRIPTION = createLocalizationString({
	readable = "To purchase this toy, you must have earned the achievement Avast Ye, Admiral.",
	constant = "TO_PURCHASE_THIS_TOY_YOU_MUST_HAVE_EARNED_DESCRIPTION",
	export = true,
	text = {
		en = "To purchase this toy, you must have earned the achievement |cFFFFD700Avast Ye, Admiral|r.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "要购买这个玩具，你必须先获得|cFFFFD700嘿，海军上将！|r成就。",
		-- TODO: tw = "",
	},
});

local PIRATES_DAY_HEADER = createHeader({
	readable = "Pirates' Day",
	constant = "PIRATES_DAY_HEADER",
	icon = [[~_.asset("Holiday_Pirate")]],
	eventID = EVENTS.PIRATES_DAY,
	-- #if BEFORE WRATH
	eventSchedule = {
		1,	-- Recurring
		9, 19, 0, 0,	-- 09/19 at 12:00 AM
		9, 20, 0, 0		-- 09/20 at 12:00 AM
	},
	-- #endif
	text = {
		en = "Pirates' Day",
		de = "Piratentag",
		es = "Día de los Piratas",
		mx = "Día de los Piratas",
		fr = "Jour des pirates",
		it = "Giorno dei Pirati",
		ko = "해적의 날",
		pt = "Dia dos Piratas",
		ru = "День пирата",
		cn = "海盗日",
		tw = "海盜節",
	},
});

root(ROOTS.Holidays, applyevent(EVENTS.PIRATES_DAY, n(PIRATES_DAY_HEADER, {
	timeline = { ADDED_2_4_3 },
	groups = {
		-- #if BEFORE 6.0.2.18816
		n(28048, {	-- Dread Captain DeMeza <Scourge of the South Seas>
			description = WHEN_YOU_SPEAK_WITH_HER_SHE_GIVES_YOU_DESCRIPTION,
			coords = {
				-- #if AFTER CATA
				{ 40.0, 72.6, THE_CAPE_OF_STRANGLETHORN },
				-- #else
				{ 26.6, 76.6, STRANGLETHORN_VALE },
				-- #endif
			},
			groups = {
				ach(3457, {	-- The Captain's Booty
					timeline = { ADDED_3_0_2 },
				}),
			},
		}),
		-- #endif
		-- #if AFTER 7.0.3.21570
		n(QUESTS, {
			q(42758, {	-- You're Gonna Need A Bigger Boat!
				qg = 28048,	-- Dread Captain DeMeza <Scourge of the South Seas>
				coord = { 40.0, 72.6, THE_CAPE_OF_STRANGLETHORN },
				timeline = { ADDED_7_0_3 },
				isYearly = true,
				groups = {
					i(138411),	-- Razor-Sharp Shark Tooth (QI!)
					--
					i(138414),	-- Emergency Pirate Outfit
				},
			}),
		}),
		n(RARES, {
			n(108715, {	-- Ol' Eary
				coord = { 37.8, 66.2, THE_CAPE_OF_STRANGLETHORN },
				timeline = { ADDED_7_0_3 },
				groups = {
					i(138415),	-- Slightly-Chewed Insult Book (TOY!)
				},
			}),
		}),
		-- #endif
		-- #if AFTER 6.0.2.18816
		n(VENDORS, {
			n(28048, {	-- Dread Captain DeMeza <Scourge of the South Seas>
				description = WHEN_YOU_SPEAK_WITH_HER_SHE_GIVES_YOU_DESCRIPTION,
				coord = { 40.0, 72.6, THE_CAPE_OF_STRANGLETHORN },
				groups = {
					ach(3457, {	-- The Captain's Booty
						timeline = { ADDED_3_0_2 },
					}),
					i(116392, {	-- Big Bag of Booty
						timeline = { ADDED_6_0_2 },
						filterID = CONSUMABLES,	-- Changed from "Toy"
					}),
					i(217373, {	-- Frenzied Hat of the Dark Depths
						timeline = { ADDED_11_2_0 },
						cost = 10000000,	-- 1k
					}),
					i(208858, {	-- Highland Drake: Pirates' Day Armor (MM!)
						timeline = { ADDED_10_1_7 },
						cost = 500000000,	-- 50k
					}),
					i(138400, {	-- Petey
						-- #if AFTER TWW
						description = HARLAN_SWEETE_CAN_BE_FOUND_IN_FREEHOLD_ON_DESCRIPTION,
						-- #endif
						timeline = { ADDED_7_0_3 },
						filterID = CONSUMABLES,	-- Changed from nothing
					}),
					i(280333, {	-- Pirate's Eyepatch
						timeline = { ADDED_12_1_0 },
						cost = 10000000,	-- 1k
					}),
				},
			}),
			n(122396, {	-- Edward Techt <Keeper of the Black>
				coord = { 39.6, 84.2, THE_CAPE_OF_STRANGLETHORN },
				timeline = { ADDED_7_2_5 },
				groups = {
					i(150547, {	-- Jolly Roger (TOY!)
						description = TO_PURCHASE_THIS_TOY_YOU_MUST_HAVE_EARNED_DESCRIPTION,
					}),
				},
			}),
		}),
		-- #endif
	},
})));
