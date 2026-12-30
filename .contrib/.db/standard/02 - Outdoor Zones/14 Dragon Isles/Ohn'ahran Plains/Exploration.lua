---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local THIS_NODE_CAN_ONLY_BE_UNCOVERED_BY_CHARACTERS_DESCRIPTION = createLocalizationString({
	readable = "This node can only be uncovered by characters who have not yet unlocked the Emerald Dream.",
	constant = "THIS_NODE_CAN_ONLY_BE_UNCOVERED_BY_CHARACTERS_DESCRIPTION",
	export = true,
	text = {
		en = "This node can only be uncovered by characters who have not yet unlocked the Emerald Dream.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "只有尚未解锁翡翠梦境的角色才能发现此节点。",
		-- TODO: tw = "",
	},
});

maproot(DRAGON_ISLES, OHNAHRAN_PLAINS, {
	timeline = { ADDED_10_0_2_LAUNCH },
	groups = {
		explorationHeader({
			exploration(13921),	-- Ancient Bough
			visit_exploration(13747,{coord={70.7,29.0,OHNAHRAN_PLAINS}}),	-- Aylaag Outpost
			exploration(13772),	-- Broadhoof Outpost
			visit_exploration(14690,{coord={87.0,31.8,OHNAHRAN_PLAINS}}),	-- Cascades Canyon
			visit_exploration(14100,{coord={72.3,22.2,OHNAHRAN_PLAINS}}),	-- Clearwater Basin
			visit_exploration(13763,{coord={61.1,53.8,OHNAHRAN_PLAINS}}),	-- Cloverwood Hollow
			visit_exploration(14977,{coord={17.1,80.2,OHNAHRAN_PLAINS}}),	-- Craggy Reef
			visit_exploration(13771,{coord={51.4,27.9,OHNAHRAN_PLAINS}}),	-- Daruukhan
			visit_exploration(14447,{coord={44.0,48.4,OHNAHRAN_PLAINS}}),	-- Deadsnare Caverns
			visit_exploration(14349,{coord={84.2,73.1,OHNAHRAN_PLAINS}}),	-- Dragonsprings Summit
			visit_exploration(14463,{coord={56.6,49.9,OHNAHRAN_PLAINS}}),	-- Eaglewatch Outpost
			exploration(13767),	-- Emberwatch
			exploration(13669),	-- Emerald Gardens
			visit_exploration(13770,{coord={53.2,37.6,OHNAHRAN_PLAINS}}),	-- Field of Ferocity
			exploration(13755),	-- Forkriver Crossing
			visit_exploration(14452,{coord={28.8,59.4,OHNAHRAN_PLAINS}}),	-- Greenscale Inn
			visit_exploration(14075,{coord={23.7,66.9,OHNAHRAN_PLAINS}}),	-- Hopper Hills
			exploration(13746),	-- Horn of Drusahl
			visit_exploration(14695,{coord={88.8,29.1,OHNAHRAN_PLAINS}}),	-- Iridikron's Gambit
			visit_exploration(13774,{coord={49.0,57.5,OHNAHRAN_PLAINS}}),	-- Kaighan Camp
			visit_exploration(14438,{coord={52.6,32.9,OHNAHRAN_PLAINS}}),	-- Khadin's Cave
			visit_exploration(14018,{coord={32.6,53.4,OHNAHRAN_PLAINS}}),	-- Leafy Repose
			exploration(14079),	-- Lilac Ramble
			visit_exploration(14020,{coord={23.0,73.5,OHNAHRAN_PLAINS}}),	-- Lunedane
			visit_exploration(13764,{coord={60.2,38.0,OHNAHRAN_PLAINS}}),	-- Maruukai
			visit_exploration(14019,{coord={30.6,60.3,OHNAHRAN_PLAINS}}),	-- Merithra's Watch
			visit_exploration(13745,{coord={83.2,22.9,OHNAHRAN_PLAINS}}),	-- Mirewood Fen
			exploration(13778),	-- Mirror of the Sky
			visit_exploration(14347,{coord={80.8,49.9,OHNAHRAN_PLAINS}}),	-- Mountainview Post
			visit_exploration(13749,{coord={82.2,32.4,OHNAHRAN_PLAINS}}),	-- Mudfin Village
			exploration(13766),	-- Nelthazan Ruins
			exploration(13782),	-- Nokhudon Hold
			exploration(13645, {	-- Ohn'ahran Plains
				description = THIS_NODE_CAN_ONLY_BE_UNCOVERED_BY_CHARACTERS_DESCRIPTION,
			}),
			visit_exploration(13765,{coord={58.3,33.3,OHNAHRAN_PLAINS}}),	-- Ohn'ahra's Roost
			exploration(13776),	-- Ohn'ir Geysers
			exploration(13775),	-- Ohn'iri Springs
			visit_exploration(14743,{coord={36.1,59.6,OHNAHRAN_PLAINS}}),	-- Old Loamm Road
			exploration(14147),	-- Pinewood Post
			visit_exploration(13918,{coord={43.7,44.0,OHNAHRAN_PLAINS}}),	-- Primordial Vale
			exploration(13748),	-- Reedwhistle Bay
			visit_exploration(13777,{coord={50.5,67.2,OHNAHRAN_PLAINS}}),	-- Ridgewater Retreat
			exploration(13922),	-- Roaring Dragonsprings
			visit_exploration(13741,{coord={83.4,15.8,OHNAHRAN_PLAINS}}),	-- Rockfang Ravine
			exploration(13750),	-- Rusza'thar Reach
			exploration(14101),	-- Sagecrest Pines
			exploration(14010),	-- Shady Sanctuary
			exploration(13751),	-- Shikaar Highlands
			visit_exploration(14050,{coord={47.3,32.5,OHNAHRAN_PLAINS}}),	-- Stonefray Falls
			exploration(14097),	-- Sundapple Copse
			visit_exploration(13762,{coord={57.4,50.7,OHNAHRAN_PLAINS}}),	-- Sylvan Glade
			exploration(13779),	-- Szar Skeleth
			exploration(13780),	-- Teerakai
			visit_exploration(13754,{coord={75.2,67.1,OHNAHRAN_PLAINS}}),	-- The Carving Winds
			exploration(13781),	-- The Eternal Kurgans
			visit_exploration(14468,{coord={38.9,48.7,OHNAHRAN_PLAINS}}),	-- The Mane Squeeze
			exploration(14054),	-- The Nokhud Approach
			exploration(14105),	-- The Storm Scar
			exploration(14355),	-- The Watering Hole
			exploration(14356),	-- The Mallakh
			exploration(13804),	-- Thunderspine Thicket
			exploration(14462),	-- Thunderspine Ridge
			visit_exploration(13743,{coord={83.5,23.4,OHNAHRAN_PLAINS}}),	-- Timberstep Outpost
			visit_exploration(14104,{coord={71.1,56.0,OHNAHRAN_PLAINS}}),	-- Toghusuq Village
			exploration(14094),	-- Wanderer's Steppe
			exploration(13761),	-- Windsong Rise
		}),
	},
});
