--------------------------------------------
--     H O L I D A Y S  M O D U L E       --
--------------------------------------------

-- Descriptions used by this file.
local THE_DARKSPEAR_DASH_IS_A_WEEKEND_HORDE_ONLY_DESCRIPTION = createLocalizationString({
	readable = "The Darkspear Dash is a weekend Horde-only micro-holiday taking place at the end of Jun...",
	constant = "THE_DARKSPEAR_DASH_IS_A_WEEKEND_HORDE_ONLY_DESCRIPTION",
	export = true,
	text = {
		en = "The Darkspear Dash is a weekend Horde-only micro-holiday taking place at the end of June. Players will join in on a 'dash' from Echo Isles to Silvermoon City.\n\nThe event is inspired by the 'Running of the Trolls' community charity event.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "暗矛冲刺是在六月末举行的周末限定部落微型节日。玩家们将参加一场从回音群岛到银月城的“冲刺”。\n\n该活动灵感来自社区慈善活动“巨魔奔跑”。",
		-- TODO: tw = "",
	},
});

local DARKSPEAR_DASH = createHeader({
	readable = "Darkspear Dash",
	constant = "DARKSPEAR_DASH",
	icon = 461790,	-- [[~_.asset("Holiday_DarkspearDash")]]
	eventID = EVENTS.DARKSPEAR_DASH,
	text = {
		en = "Darkspear Dash",
		de = "Dunkelspeerrennen",
		es = "Carrera Lanza Negra",
		mx = "Carrera Lanza Negra",
		fr = "Marathon des Sombrelances",
		it = "Slancio dei Lanciascura",
		ko = "검은창 대질주",
		pt = "Arremetida Lançanegra",
		ru = "Забег Черного Копья",
		cn = "暗矛冲刺赛",
		tw = "暗矛衝刺賽",
	},
});

root(ROOTS.Holidays, applyevent(EVENTS.DARKSPEAR_DASH, n(DARKSPEAR_DASH, {
	description = THE_DARKSPEAR_DASH_IS_A_WEEKEND_HORDE_ONLY_DESCRIPTION,
	timeline = { ADDED_12_0_7 },
	groups = {
		n(QUESTS, {
			q(95009, {	-- Doing the Dash
				qgs = {
					220307,	-- Holiday Enthusiast
				},
				-- isYearly = true,	-- expected but obviously not confirmed
				coords = {
					{ 46.0, 55.0, DORNOGAL },
					{ 51.1, 76.4, MAP.MIDNIGHT.SILVERMOON_CITY },
				},
				races = HORDE_ONLY,	-- Currently horde only
				isBreadcrumb = true,
			}),
			q(94954, {	-- Darkspear Dash
				sourceQuest = 95009,	-- Doing the Dash
				provider = { "n", 259191 },	-- Kalaya
				-- isYearly = true,	-- expected but obviously not confirmed
				coords = {
					{ 46.7, 47.4, ECHO_ISLES },
				},
				races = HORDE_ONLY,
				groups = {
					title(749, {	-- Darkspear Dasher <Name>
						collectible = false,	-- Only for 1 day
					}),
					i(267323),	-- Troll Scroll of Rainbow Roll (TOY!)
				},
			}),
		}),
		n(VENDORS, {
			n(259188, {	-- Naz'do
				coord = { 47.5, 46.6, ECHO_ISLES },
				groups = {
					i(267280),	-- Darkspear Dash Tabard
					i(267352),	-- Pocket Rainbow
					i(267353),	-- Pocket Sand
					i(268694),	-- Rainbow Runners
					i(226127),	-- Recruit's Shirt
				},
				sym = {{"select","itemID",
					210469,	-- Personal Tabard
					140309,	-- Prismatic Bauble
				}},
			}),
		}),
	},
})))
