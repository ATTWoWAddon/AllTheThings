---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local PATROLS_INSIDE_OF_GREYWATCH_HORDE_PLAYERS_CAN_STILL_DESCRIPTION = createLocalizationString({
	readable = "Patrols inside of Greywatch. Horde players can still interact with him, but be aware th...",
	constant = "PATROLS_INSIDE_OF_GREYWATCH_HORDE_PLAYERS_CAN_STILL_DESCRIPTION",
	export = true,
	text = {
		en = "Patrols inside of Greywatch. Horde players can still interact with him, but be aware the rest of the camp will be hostile. Shares completion with |cffffff00Batmaster Claud|r. \n\nCan be made hostile by Demon Hunters using 'Spectral Sight' or Paladins wielding 'Truthguard' allowing anyone to get credit.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在灰卫营地内巡逻。部落玩家仍然可以与他互动，但要注意营地里的其他人都会与你敌对。与|cffffff00蝙蝠大师克劳德|r共享完成状态。 \n\n恶魔猎手使用“幽灵视觉”或圣骑士手持“真理守护者”可以使他变为敌对，从而让任何人都能获得击杀进度。",
		-- TODO: tw = "",
	},
});
local PATROLS_INSIDE_OF_DREADWAKES_LANDING_ALLIANCE_PLAYERS_CAN_DESCRIPTION = createLocalizationString({
	readable = "Patrols inside of Dreadwake's Landing. Alliance players can still interact with him, bu...",
	constant = "PATROLS_INSIDE_OF_DREADWAKES_LANDING_ALLIANCE_PLAYERS_CAN_DESCRIPTION",
	export = true,
	text = {
		en = "Patrols inside of Dreadwake's Landing. Alliance players can still interact with him, but be aware the rest of the camp will be hostile. Shares completion with |cffffff00Houndmaster Payne|r. \n\nCan be made hostile by Demon Hunters using 'Spectral Sight' or Paladins wielding 'Truthguard' allowing anyone to get credit.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在恐浪登陆点内巡逻。联盟玩家仍然可以与他互动，但要注意营地里的其他人都会与你敌对。与|cffffff00猎犬大师佩恩|r共享完成状态。 \n\n恶魔猎手使用“幽灵视觉”或圣骑士手持“真理守护者”可以使他变为敌对，从而让任何人都能获得击杀进度。",
		-- TODO: tw = "",
	},
});

maproot(BROKEN_ISLES, STORMHEIM, {
	timeline = { ADDED_7_0_3_LAUNCH },
	groups = {
		n(SPECIAL, {
			hqt(42858, {	-- Houndmaster Payne / Batmaster Claud
				allianceQuestData = name(HEADERS.NPC, 109083, {
					crs = { 109083, 109089 },	-- Houndmaster Payne
					coord = { 54.6, 71.6, STORMHEIM },
					description = PATROLS_INSIDE_OF_GREYWATCH_HORDE_PLAYERS_CAN_STILL_DESCRIPTION,
				}),
				hordeQuestData = name(HEADERS.NPC, 109133, {
					crs = { 109133 },	-- Batmaster Claud
					coord = { 72.0, 59.8, STORMHEIM },
					description = PATROLS_INSIDE_OF_DREADWAKES_LANDING_ALLIANCE_PLAYERS_CAN_DESCRIPTION,
				}),
			}),
		}),
	},
});
