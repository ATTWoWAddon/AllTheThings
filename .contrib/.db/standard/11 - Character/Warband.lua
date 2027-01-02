-------------------------------------------
--    C H A R A C T E R   M O D U L E    --
-------------------------------------------

-- Descriptions used by this file.
local GRANTED_TO_ALL_WARBANDS_AS_DEFAULT_DESCRIPTION = createLocalizationString({
	readable = "Granted to all warbands as default.",
	constant = "GRANTED_TO_ALL_WARBANDS_AS_DEFAULT_DESCRIPTION",
	export = true,
	text = {
		en = "Granted to all warbands as default.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "默认授予所有战团。",
		-- TODO: tw = "",
	},
});
local GRANTED_TO_ALL_WARBANDS_DESCRIPTION = createLocalizationString({
	readable = "Granted to all warbands.",
	constant = "GRANTED_TO_ALL_WARBANDS_DESCRIPTION",
	export = true,
	text = {
		en = "Granted to all warbands.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "授予所有战团。",
		-- TODO: tw = "",
	},
});

local WARBAND = createHeader({
	readable = "Warband",
	icon = 4203076,
	text = {
		en = [[~ACCOUNT_QUEST_LABEL]],
	},
});

root(ROOTS.Character, n(WARBAND, timelineSelf({ timeline = { ADDED_11_0_0 } }, {
	-- TWW
	n(ACHIEVEMENTS, timelineSelf({timeline = { ADDED_11_0_2 }},{
		ach(19470),	-- One Warband Mentor: The War Within
		ach(19460),	-- Two Warband Mentors: The War Within
		ach(19475),	-- Three Warband Mentors: The War Within
		ach(19476),	-- Four Warband Mentors: The War Within
		ach(19477),	-- Five Warband Mentors: The War Within
		ach(40142, {	-- Learning to Share
			timeline = { CREATED_11_0_0, ADDED_11_1_0 },
		}),
		ach(40145, {	-- So Much Sharing
			timeline = { CREATED_11_0_0, ADDED_11_1_0 },
		}),
	})),
	-- MID
	n(ACHIEVEMENTS, timelineSelf({timeline = { ADDED_12_0_1_LAUNCH }},{
		ach(42328),	-- One Warband Mentor: Midnight
		ach(42329),	-- Two Warband Mentors: Midnight
		ach(42330),	-- Three Warband Mentors: Midnight
		ach(42331),	-- Four Warband Mentors: Midnight
		ach(42332),	-- Five Warband Mentors: Midnight
	})),
	n(QUESTS, timelineSelf({ timeline = { ADDED_11_0_0 } }, {
		q(83492, {	-- Warbanding Together
			groups = {
				i(228623),	-- Blue's Request (QS!/QI!)
			},
		}),
		q(83493, {	-- Rift Reader
			sourceQuest = 83492,	-- Warbanding Together
			provider = { "n", 226658 },	-- Blue
			coord = { 52.5, 26.9, TANARIS },
		}),
		q(83494, {	-- Space Ghosts by the Coast
			sourceQuest = 83492,	-- Warbanding Together
			provider = { "n", 226658 },	-- Blue
			coord = { 52.5, 26.9, TANARIS },
			groups = {
				i(225783),	-- Spatial Residue
			},
		}),
		q(83495, {	-- Twinsposition
			sourceQuests = {
				83493,	-- Rift Reader
				83494,	-- Space Ghosts by the Coast
			},
			provider = { "n", 226658 },	-- Blue
			coord = { 52.5, 26.9, TANARIS },
		}),
		q(83496, {	-- Spacetime is Money
			sourceQuest = 83495,	-- Twinsposition
			provider = { "n", 226658 },	-- Blue
			coord = { 48.5, 31.6, TANARIS },
			groups = {
				spell(465226),	-- Warband Bank Distance Inhibitor
			},
		}),
	})),
	n(CAMPSITES, timelineSelf({ timeline = { ADDED_11_1_0 } }, {
		campsite(1, {	-- Adventurer's Rest (CS!)
			description = GRANTED_TO_ALL_WARBANDS_AS_DEFAULT_DESCRIPTION,
		}),
		campsite(4, {	-- Ohn'ahran Overlook (CS!)
			description = GRANTED_TO_ALL_WARBANDS_DESCRIPTION,
		}),
		campsite(29, {	-- Randomize From Favorites (CS!)
			description = GRANTED_TO_ALL_WARBANDS_DESCRIPTION,
		}),
	})),
})))
