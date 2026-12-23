--------------------------------------------
--     H O L I D A Y S  M O D U L E       --
--------------------------------------------

local THOUSAND_BOAT_BASH_HEADER = createHeader({
	readable = "Thousand Boat Bash",
	constant = "THOUSAND_BOAT_BASH_HEADER",
	-- icon = ,
	eventID = EVENTS.THOUSAND_BOAT_BASH,
	text = {
		en = "Thousand Boat Bash",
		-- TODO: de = "",
		es = "Azote de los Mil Barcos",
		mx = "Fiesta de los mil barcos",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		ru = "Вечеринка тысячи лодок",
		cn = "赛艇大会",
		tw = "鬥船節",
	},
});

root(ROOTS.Holidays, applyevent(EVENTS.THOUSAND_BOAT_BASH, n(THOUSAND_BOAT_BASH_HEADER, {
	timeline = { ADDED_7_1_5 },
	groups = {
		n(WORLD_QUESTS, sharedData({
			sharedDescription = "Thousand Boat Bash must be available for this World Quest to display.",
			isWorldQuest = true,
			maps = { THOUSAND_NEEDLES },
		}, {
			q(45808, {	-- Beach Ball Bash
				groups = {
					i(144074),	-- Mainsail
				},
			}),
			q(45806),	-- Boat Tour
			q(45807, {	-- Garbage Fishing
				groups = {
					i(144075),	-- Waxy Reeds
				},
			}),
			q(45809, {	-- Grog, Rum, and Ale
				groups = {
					i(143932),	-- Flagon of Doublerum (QI!)
					i(143934),	-- Keg of Pirate Ale (QI!)
					i(143933),	-- Tankard of Grog (QI!)
					i(144076),	-- Rigging Rope
				},
			}),
			q(45810, {	-- The Gnomes Stole Our Bombs!
				races = HORDE_ONLY,
				qis = {
					143952,	-- Celebratory Shrapnel Mine (QI!)
					143951,	-- Crate of Giant Fireworks (QI!)
					143950,	-- The Kablamminator (QI!)
				},
				groups = { i(144073) },	-- Ship Mast
			}),
			q(45811, {	-- The Goblins Stole Our Bombs!
				races = ALLIANCE_ONLY,
				qis = {
					144033,	-- Enormous Crate of Tiny Bombs (QI!)
					144034,	-- Nagrand Cherry-Bomb (QI!)
					144032,	-- Party Dynamite (QI!)
				},
				groups = { i(144073) },	-- Ship Mast
			}),
		})),
		i(143931, {	-- Small Boat
			cost = {
				{ "i", 144073, 1 },	-- 1x Ship Mast
				{ "i", 144074, 1 },	-- 1x Mainsail
				{ "i", 144075, 1 },	-- 1x Waxy Reeds
				{ "i", 144076, 1 },	-- 1x Rigging Rope
				{ "i", 144077, 20 },	-- 20x Submarine Tar
			},
		}),
		i(144077),	-- Submarine Tar -- TODO: where it is found
	},
})));
