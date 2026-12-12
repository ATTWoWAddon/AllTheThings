EMISSARY_QUESTS = createHeader({
	readable = "Emissary Quests",
	constant = "EMISSARY_QUESTS",
	-- #if NOT ANYCLASSIC
	export = true,	-- This is referenced in topHeaders
	-- #endif
	icon = [[~_.asset("Interface_Emissary_Callings")]],
	text = {
		en = [[~BOUNTY_BOARD_LOCKED_TITLE]],
	},
	description = {
		en = "These items can be obtained by doing Emissary Quests or gaining a paragon box.",
		-- TODO: de = "",
		es = "Estos objetos son obtenidos al completar misiones de emisario o cajas de paragón",
		mx = "Estos objetos son obtenidos al completar misiones de emisario o cajas de paragón",
		fr = "Ces objets peuvent être obtenus en effectuant des quêtes d’émissaire ou en l’obtaenant via un coffre de parangon.",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		ru = "Эти предметы можно получить в награду Заданий эмиссаров или из припасов.",
		cn = "这些物品可通过完成大使任务或领取典范声望奖励宝箱获得。",
		tw = "這些物品可透過完成特使任務或取得典範獎勵寶箱獲得。",	-- TODO: verify it.
	},
});
