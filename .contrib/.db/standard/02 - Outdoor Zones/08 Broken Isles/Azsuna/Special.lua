---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local CAN_BE_MADE_HOSTILE_BY_DEMON_HUNTERS_USING_DESCRIPTION = createLocalizationString({
	readable = "Can be made hostile by Demon Hunters using 'Spectral Sight' or Paladins wielding 'Truth...",
	constant = "CAN_BE_MADE_HOSTILE_BY_DEMON_HUNTERS_USING_DESCRIPTION",
	export = true,
	text = {
		en = "Can be made hostile by Demon Hunters using 'Spectral Sight' or Paladins wielding 'Truthguard' allowing anyone to get credit.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "使用“幽灵视觉”的恶魔猎手或手持“真理守护者”的圣骑士可以使其变为敌对状态，从而让任何人都能获得击杀记录。",
		-- TODO: tw = "",
	},
});
local FINDING_EPHEMERAL_CRYSTALS_SCATTERED_ACROSS_AZSUNA_WILL_AWARD_DESCRIPTION = createLocalizationString({
	readable = "Finding 5 Ephemeral Crystals, scattered across Azsuna, will award this mount, but find...",
	constant = "FINDING_EPHEMERAL_CRYSTALS_SCATTERED_ACROSS_AZSUNA_WILL_AWARD_DESCRIPTION",
	export = true,
	text = {
		en = "Finding 5 Ephemeral Crystals, scattered across Azsuna, will award this mount, but find them quickly - after someone clicks on 5 crystals, the event will end, and you'll have to wait at least 8 hours (possibly up to 24) for the event to reappear. Remember to play cautiously while you're hunting, because if you die you'll have to restart.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "找到散布在阿苏纳各处的5颗短暂水晶即可获得这个坐骑，但要尽快找到——一旦有人点击了5颗水晶，事件就会结束，而你必须等待至少8小时（可能长达24小时），事件才会再次出现。狩猎时记得谨慎行动，因为一旦死亡就必须重新开始。",
		-- TODO: tw = "",
	},
});

maproot(BROKEN_ISLES, AZSUNA, {
	n(SPECIAL, {
		hqt(42825, name(HEADERS.NPC, 109028, {	-- Horkus
			description = CAN_BE_MADE_HOSTILE_BY_DEMON_HUNTERS_USING_DESCRIPTION,
			coord = { 56.2, 59.6, AZSUNA },
			crs = { 109028, 109029 },	-- Horkus
		})),
		o(251168, {	-- Ephemeral Crystal
			description = FINDING_EPHEMERAL_CRYSTALS_SCATTERED_ACROSS_AZSUNA_WILL_AWARD_DESCRIPTION,
			groups = { i(138258) },	-- Long-Forgotten Hippogryph (MOUNT!)
		}),
	}),
});
