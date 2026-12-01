-- #if FOREVER
local discordErrorChannel = '#forever-reports';
-- #elseif ANYCLASSIC
local discordErrorChannel = '#classic-errors';
-- #else
local discordErrorChannel = '#retail-errors';
-- #endif

createLocalizationString({
	readable = "Please report this Item and where it was acquired to the ATT Discord in " .. discordErrorChannel .. "!",
	constant = "SOURCE_ID_MISSING",
	export = true,
	text = {
		en = "Please report this Item and where it was acquired to the ATT Discord in " .. discordErrorChannel .. "!",
		de = "Bitte meldet diesen Gegenstand und wo er erhalten wurde an das ATT Discord in " .. discordErrorChannel .. "!",
		es = "Por favor, reporta este objeto y dónde fue obtenido al Discord de ATT en " .. discordErrorChannel .. "!",
		mx = "Por favor, reporta este objeto y dónde fue obtenido al Discord de ATT en " .. discordErrorChannel .. "!",
		fr = "Veuillez signaler cet objet et le lieu où il a été acquis sur le Discord d’ATT, dans le salon " .. discordErrorChannel .. " !",
		it = "Segnala questo oggetto e dove è stato ottenuto sul Discord di ATT nel canale " .. discordErrorChannel .. "!",	-- TODO: verify it.
		pt = "Por favor, informe este item e onde ele foi obtido no Discord do ATT, no canal " .. discordErrorChannel .. "!",	-- TODO: verify it.
		ru = "Пожалуйста, сообщите в канале " .. discordErrorChannel .. " на нашем сервере Discord, где Вы нашли эту вещь!",
		ko = "이 아이템과 획득한 장소를 ATT 디스코드의 " .. discordErrorChannel .. " 채널에 제보해 주세요!",	-- TODO: verify it.
		cn = "请在 ATT Discord 的 " .. discordErrorChannel .. " 中报告此物品及其获取地点！",
		tw = "請在 ATT Discord 的 " .. discordErrorChannel .. " 中回報此物品及其獲得地點！",
	},
})
