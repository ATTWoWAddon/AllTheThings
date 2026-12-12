EXPANSION_FEATURES = createHeader({
	readable = "Expansion Features",
	icon = [[~_.asset("Category_ExpansionFeatures")]],
	constant = "EXPANSION_FEATURES",
	text = {
		-- #if AFTER BFA
		-- CRIEVE NOTE: Not actually sure when this was added
		en = [[~GetCategoryInfo(15301)]],
		-- #else
		en = [[~EXPANSION_FILTER_TEXT]],
		-- #endif
	},
	description = {
		en = "This section is for systems introduced during an expansion that involve several zones.\nIf an expansion feature is exclusive to a single zone, then it can be found within that zone in ATT, otherwise for the sake of reducing database duplication and bloat, it can be found below.",
		-- TODO: de = "",
		es = "Esta sección está destinada a sistemas introducidos durante una expansión que involucre varias zonas.\nSi una función de expansión es exclusiva de una sola zona, se puede encontrar dentro de esa zona en ATT; de lo contrario, para reducir la duplicación y el tamaño excesivo de la base de datos, se puede encontrar a continuación.",
		mx = "Esta sección está destinada a sistemas introducidos durante una expansión que involucre varias zonas.\nSi una función de expansión es exclusiva de una sola zona, se puede encontrar dentro de esa zona en ATT; de lo contrario, para reducir la duplicación y el tamaño excesivo de la base de datos, se puede encontrar a continuación.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这里列出在资料片中引入、涉及多个区域的系统。\n只涉及一个区域的功能收录在 ATT 的对应区域下。其余功能集中列在这里，避免重复收录。",
		tw = "本區段介紹於資料片期間推出、影響多個區域的系統。\n若某項資料片功能只適用於單一區域，就會收錄在 ATT 對應區域的資料中；其他功能則列於下方，以減少資料庫重複與膨脹。",
	},
});
