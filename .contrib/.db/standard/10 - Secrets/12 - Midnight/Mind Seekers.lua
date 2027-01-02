-------------------------------------------
--     S E C R E T S     M O D U L E     --
-------------------------------------------

-- Descriptions used by this file.
local SWIM_OUT_TO_THE_COORDINATES_THEN_FURTHER_OUT_DESCRIPTION = createLocalizationString({
	readable = "Swim out to the coordinates then further out south just until fatigue kicks in, then re...",
	constant = "SWIM_OUT_TO_THE_COORDINATES_THEN_FURTHER_OUT_DESCRIPTION",
	export = true,
	text = {
		en = "Swim out to the coordinates then further out south just until fatigue kicks in, then retreat.\nSwim down until fatigue kicks in again then mad dash towards the glowing orb by the skeleton.\n\nYou will want the Vash'jir seahorse and water breathing to make it in time.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "游到指定坐标，然后继续向南游，直到疲劳开始生效，再往回游。\n向下游，直到疲劳再次生效，然后全力冲向骷髅旁的发光宝珠。\n\n你需要瓦斯琪尔的海马和水中呼吸能力才能及时到达。",
		-- TODO: tw = "",
	},
});
local AROUND_THE_ROOM_ARE_DISPLAYS_TRACKING_VARIOUS_SECRET_DESCRIPTION = createLocalizationString({
	readable = "Around the room are displays tracking various 'secret' activities you may or may not ha...",
	constant = "AROUND_THE_ROOM_ARE_DISPLAYS_TRACKING_VARIOUS_SECRET_DESCRIPTION",
	export = true,
	text = {
		en = "Around the room are displays tracking various 'secret' activities you may or may not have completed. If you've completed enough (17+), speak to Anakron to become a Mind Seeker.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "房间四周陈列着各种展示品，记录着你可能完成或尚未完成的各项“秘密”活动。如果你完成了足够多（17 项以上），与阿纳克隆交谈即可成为探心者。",
		-- TODO: tw = "",
	},
});

root(ROOTS.Secrets, expansion(EXPANSION.MID, {
	header(HEADERS.Achievement, 62189, {	-- Mind-Seeker
		description = SWIM_OUT_TO_THE_COORDINATES_THEN_FURTHER_OUT_DESCRIPTION,
		coord = { 15.0, 90.0, VASHJIR_ABYSSAL_DEPTHS },
		timeline = { ADDED_12_0_0 },
		groups = {	-- Everything here is in a mapless place.
			n(256536, {	-- Anakron <Mind-Seeker>
				description = AROUND_THE_ROOM_ARE_DISPLAYS_TRACKING_VARIOUS_SECRET_DESCRIPTION,
				groups = {
					hqt(94828, {	-- Become a Mind Seeker
						name = "Become a Mind Seeker",
					}),
					ach(62189, {	-- Mind-Seeker
						sourceQuest = 94828,	-- Become a Mind Seeker
						groups = { title(671) },	-- Mind-Seeker <Name>
					}),
				},
			}),
			n(256667, {	-- Mistress Nagmara
				groups = {
					i(166545),	-- Befuddlin' Brew
					i(232005),	-- Cryptic Crostini
					i(232006),	-- Detective's Delight
					i(232009),	-- Riddle Wraps
					i(232007),	-- Sleuth's Sip
					i(262880),	-- Vintage Purple Stuff
				},
			}),
		},
	}),
}));
