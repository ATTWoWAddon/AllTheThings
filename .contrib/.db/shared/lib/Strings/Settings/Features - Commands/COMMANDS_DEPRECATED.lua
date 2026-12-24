-- Show the old command first and its replacement second. Both include the
-- player's ID in chat, or a sample ID on the Commands settings page.
createLocalizationString({
	readable = "%s is deprecated. Use %s instead.",
	constant = "COMMANDS_DEPRECATED",
	export = true,
	text = {
		en = "%s is deprecated. Use %s instead.",
		de = "%s ist veraltet. Verwendet stattdessen %s.",
		es = "%s está en desuso. Usa %s en su lugar.",
		mx = "%s está en desuso. Usa %s en su lugar.",
		fr = "%s est obsolète. Utilisez plutôt %s.",
		it = "%s è obsoleto. Usa %s al suo posto.",
		ko = "%s 명령어는 더 이상 권장되지 않습니다. 대신 %s 명령어를 사용하세요.",
		pt = "%s está obsoleto. Use %s em seu lugar.",
		ru = "Команда %s устарела. Используйте %s.",
		cn = "%s 已弃用，请改用 %s。",
		tw = "%s 已棄用，請改用 %s。",
	},
})
