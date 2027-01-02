---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local DROPS_FROM_MOBS_AROUND_THE_TYRHOLD_AREA_TITAN_DESCRIPTION = createLocalizationString({
	readable = "Drops from mobs around the Tyrhold Area, Titan Chests or the Valdrakken Accord Weekly.",
	constant = "DROPS_FROM_MOBS_AROUND_THE_TYRHOLD_AREA_TITAN_DESCRIPTION",
	export = true,
	text = {
		en = "Drops from mobs around the Tyrhold Area, Titan Chests or the Valdrakken Accord Weekly.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "由提尔要塞区域周围的怪物、泰坦宝箱或瓦德拉肯联军周常掉落。",
		-- TODO: tw = "",
	},
});

maproot(DRAGON_ISLES, THALDRASZUS, {
	timeline = { ADDED_10_0_2_LAUNCH },
	groups = {
		n(ZONE_DROPS, {
			i(201458, {	-- Aegis of Tyrhold
				description = DROPS_FROM_MOBS_AROUND_THE_TYRHOLD_AREA_TITAN_DESCRIPTION,
			}),
			i(200586, {	-- Derelict Sunglasses
				cr = 197346,	-- Mudgatu
				coord = { 40.6, 45.6, THALDRASZUS },
			}),
			i(201460, {	-- Gavel of Tyrhold
				description = DROPS_FROM_MOBS_AROUND_THE_TYRHOLD_AREA_TITAN_DESCRIPTION,
			}),
			i(194562),	-- Occasional Sand
			i(194262),	-- Pattern: Temporal Spellthread (RECIPE!)
			i(198906),	-- Technique: Illusion Parchment: Arcane Burst (RECIPE!)
			i(189361, {	-- Screechflight Scroll
				cr = 184592,	-- Hawthia Roc-Muncher
				coord = { 48.8, 75.1, THALDRASZUS },
			}),
			i(201734),	-- Technique: Cliffside Wylderdrake: Silver and Blue Armor (RECIPE!)
			i(198893),	-- Technique: Cliffside Wylderdrake: Triple Head Horns (RECIPE!)
			i(201055, {	-- Tyrhold Bindings
				description = DROPS_FROM_MOBS_AROUND_THE_TYRHOLD_AREA_TITAN_DESCRIPTION,
			}),
			i(201455, {	-- Tyrhold Broadsword
				description = DROPS_FROM_MOBS_AROUND_THE_TYRHOLD_AREA_TITAN_DESCRIPTION,
			}),
			i(201456, {	-- Tyrhold Carbine
				description = DROPS_FROM_MOBS_AROUND_THE_TYRHOLD_AREA_TITAN_DESCRIPTION,
			}),
			i(201054, {	-- Tyrhold Drape
				description = DROPS_FROM_MOBS_AROUND_THE_TYRHOLD_AREA_TITAN_DESCRIPTION,
			}),
			i(201048, {	-- Tyrhold Epaulets
				description = DROPS_FROM_MOBS_AROUND_THE_TYRHOLD_AREA_TITAN_DESCRIPTION,
			}),
			i(201053, {	-- Tyrhold Gloves
				description = DROPS_FROM_MOBS_AROUND_THE_TYRHOLD_AREA_TITAN_DESCRIPTION,
			}),
			i(201050, {	-- Tyrhold Leggings
				description = DROPS_FROM_MOBS_AROUND_THE_TYRHOLD_AREA_TITAN_DESCRIPTION,
			}),
			i(201461, {	-- Tyrhold Pinnacle
				description = DROPS_FROM_MOBS_AROUND_THE_TYRHOLD_AREA_TITAN_DESCRIPTION,
			}),
			i(201457, {	-- Tyrhold Relic
				description = DROPS_FROM_MOBS_AROUND_THE_TYRHOLD_AREA_TITAN_DESCRIPTION,
			}),
			i(201049, {	-- Tyrhold Robe
				description = DROPS_FROM_MOBS_AROUND_THE_TYRHOLD_AREA_TITAN_DESCRIPTION,
			}),
			i(201056, {	-- Tyrhold Sash
				description = DROPS_FROM_MOBS_AROUND_THE_TYRHOLD_AREA_TITAN_DESCRIPTION,
			}),
			i(201459, {	-- Tyrhold Shortsword
				description = DROPS_FROM_MOBS_AROUND_THE_TYRHOLD_AREA_TITAN_DESCRIPTION,
			}),
			i(201051, {	-- Tyrhold Slippers
				description = DROPS_FROM_MOBS_AROUND_THE_TYRHOLD_AREA_TITAN_DESCRIPTION,
			}),
			i(201052, {	-- Tyrhold Visage
				description = DROPS_FROM_MOBS_AROUND_THE_TYRHOLD_AREA_TITAN_DESCRIPTION,
			}),
			i(197708, {	-- Unstable Matrix Core
				crs = {
					198385,	-- Fragmented Energy
					193244,	-- Titan Defense Matrix
				},
			}),
			i(197733, {	-- Unsustainable Containment Core
				cost = { { "i", 197708, 5 } },	-- 5x Unstable Matrix Core
			}),
		}),
	},
});
