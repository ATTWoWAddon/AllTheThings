---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local COORDS_REPRESENT_RELATIVE_BOUNDS_OF_THE_AREA_DESCRIPTION = createLocalizationString({
	readable = "Coords represent relative bounds of the area.",
	constant = "COORDS_REPRESENT_RELATIVE_BOUNDS_OF_THE_AREA_DESCRIPTION",
	export = true,
	text = {
		en = "Coords represent relative bounds of the area.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "坐标表示该区域的相对边界范围。",
		-- TODO: tw = "",
	},
});

maproot(KUL_TIRAS, DRUSTVAR, {
	timeline = { ADDED_8_0_1 },
	groups = {
		n(ZONE_DROPS, {
			i(160027, {	-- Ashenwood Relic (QS!)
				coord = { 26.0, 41.0, DRUSTVAR },
				crs = {
					135902,	-- Bloodbough Fungalmancer
					135901,	-- Bloodbough Funggarian
				},
			}),
			i(158918, {	-- Bilgewater Patented Flamethrower (QS!)
				coord = { 38.4, 36.6, DRUSTVAR },
				cr = 135541,	-- Bilgewater Incinerator
			}),
			n(137468, {	-- Gorging Raven
				description = COORDS_REPRESENT_RELATIVE_BOUNDS_OF_THE_AREA_DESCRIPTION,
				coords = {
					{ 25.8, 19.8, DRUSTVAR },
					{ 24.2, 30.4, DRUSTVAR },
					{ 26.6, 29.2, DRUSTVAR },
					{ 30.0, 22.6, DRUSTVAR },
					{ 30.2, 29.0, DRUSTVAR },
				},
				groups = {
					i(163710),	-- Merchant's Key
				},
			}),
			i(168126, {	-- Grasping Wicker Arm
				requireSkill = ENCHANTING,
				crs = {
					138244,	-- Briarwood Bulwark
					133118,	-- Gnarled Hulk
					137133,	-- Wicker Golem
				},
			}),
			i(156517, {	-- Hastily Drawn Map (QS!)
				coord = { 39.2, 50.4, DRUSTVAR },
				crs = {
					129575,	-- Corlain Refugee
					129641,	-- Corlain Refugee
				},
			}),
			i(159748, {	-- Rune-Etched Bone (QS!)
				coord = { 44.8, 32.6, DRUSTVAR },	-- General area where Awakened Dead can be found
				cr = 136490,	-- Awakened Dead
			}),
			i(163574, {	-- Terrified Pack Mule (MOUNT!)
				crs = {
					133892,	-- Hexthralled Crossbowman
					131534,	-- Hexthralled Guardsman
					131530,	-- Hexthralled Guardsman
					141642,	-- Hexthralled Halberdier
					133889,	-- Hexthralled Halberdier
					131519,	-- Hexthralled Falconer
					133736,	-- Hexthralled Falconer
					137134,	-- Hexthralled Soldier
				},
			}),
		}),
		n(ZONE_DROPS, {
			i(168127),	-- Lingering Drust Essence
			i(154848),	-- Heartsbane Greatcloak
			i(154853),	-- Crimsonwood Cowl
			i(154855),	-- Crimsonwood Mantle
			i(159280),	-- Crimsonwood Drape
			i(154854),	-- Crimsonwood Jerkin
			i(154851),	-- Crimsonwood Breeches
			i(154850),	-- Crimsonwood Boots
			i(154862),	-- Barrowknoll Coif
			i(154864),	-- Barrowknoll Pauldrons
			i(159283),	-- Barrowknoll Cloak
			i(154865),	-- Barrowknoll Chainmail
			i(154859),	-- Barrowknoll Bracers
			i(154860),	-- Barrowknoll Gloves
			i(154858),	-- Barrowknoll Cinch
			i(154863),	-- Barrowknoll Legguards
			i(154843),	-- Corlain Greathelm
			i(154845),	-- Corlain Spaulders
			i(159284),	-- Corlain Cape
			i(154840),	-- Corlain Breastplate
			i(154847),	-- Corlain Vambraces
			i(154842),	-- Corlain Girdle
			i(154844),	-- Corlain Greaves
		}),
	},
});
