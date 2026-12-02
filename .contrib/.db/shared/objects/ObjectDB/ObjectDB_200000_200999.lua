local ObjectDB = ObjectDB; for objectID,objectData in pairs({
[200298] = {
		readable = "Heart of Arkkoroc",
		model = 192714,
		text = {
			en = "Heart of Arkkoroc",
			de = "Herz von Arkkoroc",
			es = "Corazón de Arkkoroc",
			mx = "Corazón de Arkkoroc",
			fr = "Cœur d'Arkkoroc",
			it = "Cuore di Arkkoroc",
			ko = "아크코로크의 심장",
			pt = "Coração de Arkkoroc",
			ru = "Сердце Арккорока",
			cn = "亚考罗克的精华",
			tw = "亞考羅克之心",
		},
	},
[200301] = {
		readable = "Impaling Spine",
		model = 201076,
		text = {
			en = "Impaling Spine",
			de = "Pfählstachel",
			es = "Espinazo empalador",
			mx = "Espinazo empalador",
			fr = "Epine de perforation",
			it = "Spina Impalante",
			ko = "꿰뚫는 돌기",
			pt = "Espinho Empalador",
			ru = "Пронзающий шип",
			-- TODO: cn = "",
			-- TODO: tw = "",
		},
	},
})
do ObjectDB[objectID] = objectData; end
