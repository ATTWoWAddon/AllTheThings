-------------------------------------------
--     S E C R E T S     M O D U L E     --
-------------------------------------------

-- Descriptions used by this file.
local IF_YOU_TALK_TO_VENARI_AT_HER_USUAL_DESCRIPTION = createLocalizationString({
	readable = "If you talk to Ve'nari at her usual location in her hideout in the Maw, you'll see that...",
	constant = "IF_YOU_TALK_TO_VENARI_AT_HER_USUAL_DESCRIPTION",
	export = true,
	text = {
		en = "If you talk to Ve'nari at her usual location in her hideout in the Maw, you'll see that she is an echo and no longer physically present. Talking to her reveals an extra dialogue option, where she will mention that she has finally found Zereth Mortis.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果你在噬渊的藏身处中与位于老地方的威·娜莉交谈，你会发现她只是一个回响，真身已经不在那里了。与她交谈会出现一个额外的对话选项，她会提到自己终于找到了扎雷殁提斯。",
		-- TODO: tw = "",
	},
});
local AFTER_TALKING_TO_VENARIS_ECHO_IN_HER_HIDEOUT_DESCRIPTION = createLocalizationString({
	readable = "After talking to Ve'nari's echo in her hideout, head to the Creation Catalyst in Zereth...",
	constant = "AFTER_TALKING_TO_VENARIS_ECHO_IN_HER_HIDEOUT_DESCRIPTION",
	export = true,
	text = {
		en = "After talking to Ve'nari's echo in her hideout, head to the Creation Catalyst in Zereth Mortis. There, you will find Ve'nari's charred corpse in the center of the room. Interact with it, and select the dialogue option to take a closer look.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "与威·娜莉的回响在她的藏身处交谈后，前往扎雷殁提斯的造物化生台。在那里，你会在房间中央找到威·娜莉烧焦的尸体。与它互动，并选择“凑近看看”这个对话选项。",
		-- TODO: tw = "",
	},
});
local YOU_SHOULD_RECEIVE_A_LETTER_FROM_VENARI_WITH_DESCRIPTION = createLocalizationString({
	readable = "You should receive a letter from Ve'nari with the toy attached 5 days after interacting...",
	constant = "YOU_SHOULD_RECEIVE_A_LETTER_FROM_VENARI_WITH_DESCRIPTION",
	export = true,
	text = {
		en = "You should receive a letter from Ve'nari with the toy attached 5 days after interacting with her decoy corpse in Zereth Mortis.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在与扎雷殁提斯中威·娜莉的假尸体互动 5 天后，你应该会收到一封威·娜莉的来信，信中附有该玩具。",
		-- TODO: tw = "",
	},
});

root(ROOTS.Secrets, expansion(EXPANSION.SL, {
	header(HEADERS.Item, 192485, {	-- Stored Wisdom Device
		timeline = { ADDED_9_2_5 },
		groups = {
			n(162804, {	-- Ve'nari
				description = IF_YOU_TALK_TO_VENARI_AT_HER_USUAL_DESCRIPTION,
				coord = { 46.9, 41.7, THE_MAW },
				questID = 65470,
			}),
			n(185083, {	-- Ve'nari
				description = AFTER_TALKING_TO_VENARIS_ECHO_IN_HER_HIDEOUT_DESCRIPTION,
				sourceQuests = { 65470 },
				coord = { 47.4, 88.6, ZERETH_MORTIS },
				questID = 65488,
			}),
			n(MAILBOX, {
				description = YOU_SHOULD_RECEIVE_A_LETTER_FROM_VENARI_WITH_DESCRIPTION,
				sourceQuests = { 65488 },
				groups = {
					i(192485),	-- Stored Wisdom Device (TOY!)
				},
			}),
		},
	}),
}));
