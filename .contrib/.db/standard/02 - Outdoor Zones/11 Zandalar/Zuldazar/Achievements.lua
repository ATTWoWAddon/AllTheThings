---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local MUST_COMPLETE_DAILY_QUESTS_TO_FILL_KUAFONS_EXPERIENCE_DESCRIPTION = createLocalizationString({
	readable = "Must complete ~7 daily quests to fill Kua'fon's experience bar.",
	constant = "MUST_COMPLETE_DAILY_QUESTS_TO_FILL_KUAFONS_EXPERIENCE_DESCRIPTION",
	export = true,
	text = {
		en = "Must complete ~7 daily quests to fill Kua'fon's experience bar.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "必须完成约 7 个每日任务才能填满库阿冯的经验条。",
		-- TODO: tw = "",
	},
});
local MUST_COMPLETE_DAILY_QUESTS_TO_FILL_KUAFONS_EXPERIENCE_AFA6D_DESCRIPTION = createLocalizationString({
	readable = "Must complete ~14 daily quests to fill Kua'fon's experience bar.",
	constant = "MUST_COMPLETE_DAILY_QUESTS_TO_FILL_KUAFONS_EXPERIENCE_AFA6D_DESCRIPTION",
	export = true,
	text = {
		en = "Must complete ~14 daily quests to fill Kua'fon's experience bar.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "必须完成约 14 个每日任务才能填满库阿冯的经验条。",
		-- TODO: tw = "",
	},
});
local MUST_COMPLETE_TO_DAILY_QUESTS_TO_FILL_KUAFONS_DESCRIPTION = createLocalizationString({
	readable = "Must complete 4 to 7 daily quests to fill Kua'fon's experience bar.",
	constant = "MUST_COMPLETE_TO_DAILY_QUESTS_TO_FILL_KUAFONS_DESCRIPTION",
	export = true,
	text = {
		en = "Must complete 4 to 7 daily quests to fill Kua'fon's experience bar.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "必须完成 4 到 7 个每日任务才能填满库阿冯的经验条。",
		-- TODO: tw = "",
	},
});

maproot(ZANDALAR, ZULDAZAR, {
	timeline = { ADDED_8_0_1 },
	groups = {
		n(ACHIEVEMENTS, {
			ach(12480, {	-- A Bargain of Blood
				sourceQuests = { 47229 },	-- Bulwark of Torcali
				races = HORDE_ONLY,
			}),
			ach(12944, {	-- Adventurer of Zuldazar
				sym = {{ "achievement_criteria" }},
			}),
			ach(12559),	-- Explore Zuldazar
			ach(13542, {	-- How to Train Your Direhorn
				races = HORDE_ONLY,
				groups = {
					crit(45147, {	-- Naptime
						sourceQuests = { 47310 },	-- Naptime
					}),
					crit(45148, {	-- Held for Observation
						sourceQuests = { 52857 },	-- Held for Observation
					}),
					crit(45149, {	-- Sleep, Eat, Repeat
						sourceQuests = { 55258 },	-- Sleep, Eat, Repeat
					}),
					crit(45150, {	-- Torcali's Blessing
						sourceQuests = { 55507 },	-- Torcali's Blessing
					}),
					crit(45151, {	-- Wander Not Alone
						sourceQuests = { 55798 },	-- Wander Not Alone
					}),
				},
			}),
			ach(13030, {	-- How to Ptrain Your Pterrordax
				races = HORDE_ONLY,
				groups = {
					crit(41773, {	-- Nature Versus Nurture
						sourceQuests = { 52305 },	-- Nature Versus Nurture
						description = MUST_COMPLETE_DAILY_QUESTS_TO_FILL_KUAFONS_EXPERIENCE_DESCRIPTION,
					}),
					crit(41771, {	-- Room to Grow
						sourceQuests = { 52447 },	-- Room to Grow
						description = MUST_COMPLETE_DAILY_QUESTS_TO_FILL_KUAFONS_EXPERIENCE_AFA6D_DESCRIPTION,
					}),
					crit(41770, {	-- Eyes on the Skies
						sourceQuests = { 52748 },	-- Eyes on the Skies
						description = MUST_COMPLETE_TO_DAILY_QUESTS_TO_FILL_KUAFONS_DESCRIPTION,
					}),
					crit(41767, {	-- Down, But Not Out
						sourceQuests = { 50944 },	-- Down, But Not Out
					}),
				},
			}),
			ach(41202, {	-- Hot Tropic
				timeline = { ADDED_11_0_7 },
				-- Meta Achievement
				sym = {{"meta_achievement",
					12944,	-- Adventurer of Zuldazar
					13020,	-- Bow to Your Masters
					13029,	-- Eating Out of the Palm of My Tiny Hand
					12482,	-- Get Hek'd
					12614,	-- Loa Expectations
					13038,	-- Raptari Rider
					12851,	-- Treasures of Zuldazar
				}},
			}),
			ach(12481, {	-- The Final Seal
				sourceQuests = { 50954 },	-- Zandalar Forever!
				races = HORDE_ONLY,
			}),
			ach(12956),	-- Tortollan Seekers
			pvp(ach(12575)),	-- Tour of Duty: Zuldazar
			ach(12851),	-- Treasures of Zuldazar
		}),
	},
});
