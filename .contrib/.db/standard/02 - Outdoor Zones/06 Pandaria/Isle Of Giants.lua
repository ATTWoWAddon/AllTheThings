---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local THESE_BONES_CAN_BE_GATHERED_AND_TURNED_INTO_DESCRIPTION = createLocalizationString({
	readable = "These bones can be gathered and turned into Ku'ma on the Isle of Giants.",
	constant = "THESE_BONES_CAN_BE_GATHERED_AND_TURNED_INTO_DESCRIPTION",
	export = true,
	text = {
		en = "These bones can be gathered and turned into Ku'ma on the Isle of Giants.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这些骨头可以采集，并在巨兽岛上交给库玛。",
		-- TODO: tw = "",
	},
});

maproot(PANDARIA, {
	applyclassicphase(MOP_PHASE_RISE_OF_THE_THUNDER_KING, m(ISLE_OF_GIANTS, {
		lore = "The Isle of Giants is an island that has been lost in time, home to primal devilsaurs, direhorns, and skyscreamers raised by the Zandalar tribe on the isle since the loss of Zandalar.",
		timeline = { ADDED_5_2_0 },
		icon = 236192,
		groups = {
			n(FLIGHT_PATHS, {
				fp(1221, {	-- Beeble's Wreck, Isle Of Giants
					cr = 69359,	-- Beeble Sockwrench <Jurassic Expedition>
					coord = { 41.8, 79.2, ISLE_OF_GIANTS },
					races = ALLIANCE_ONLY,
				}),
				fp(1222, {	-- Bozzle's Wreck, Isle Of Giants
					cr = 69360,	-- Bozzle Blastinfuse <Jurassic Expedition>
					coord = { 51.8, 75.4, ISLE_OF_GIANTS },
					races = HORDE_ONLY,
				}),
			}),
			n(RARES, {
				n(70096, {	-- War-God Dokah <Ward of Beasts>
					coords = {
						{ 77.6, 82.6, ISLE_OF_GIANTS },
						{ 78.6, 80.6, ISLE_OF_GIANTS },
						{ 76.4, 83.8, ISLE_OF_GIANTS },
					},
					groups = {
						i(94158, {	-- Big Bag of Zandalari Supplies
							description = [[~L.CAN_CONTAIN_ALL_SORTS_OF_CRAFTING_REAGENTS_GEMS_DESCRIPTION]],
							sym = {{"select","itemID",87218},{"groupfill"}},	-- Big Bag of Arms
						}),
						i(94159, {	-- Small Bag of Zandalari Supplies
							description = [[~L.CAN_CONTAIN_ALL_SORTS_OF_HERBS_ORE_AND_DESCRIPTION]],
						}),
						i(94225),	-- Stolen Celestial Insignia
						i(94227),	-- Stolen Golden Lotus Insignia
						i(94226),	-- Stolen Klaxxi Insignia
					},
				}),
			}),
			n(QUESTS, {
				q(32613, {	-- Giant Dinosaur Bone
					qg = 70022,	-- Ku'ma <The Bone Collector>
					repeatable = true,
					groups = {
						objective(1, {	-- 0/1 Giant Dinosaur Bone
							cost = {{ "i", 94288, 1 }},	-- Giant Dinosaur Bone
						}),
					},
				}),
				q(32614, {	-- More Giant Dinosaur Bones
					qg = 70022,	-- Ku'ma <The Bone Collector>
					repeatable = true,
					_drop = { "g" },
					groups = {
						objective(1, {	-- 0/9 Giant Dinosaur Bone
							cost = {{ "i", 94288, 9 }},	-- 9x Giant Dinosaur Bone
						}),
					},
				}),
				q(32615, {	-- Many More Giant Dinosaur Bones
					qg = 70022,	-- Ku'ma <The Bone Collector>
					repeatable = true,
					_drop = { "g" },
					groups = {
						objective(1, {	-- 0/99 Giant Dinosaur Bone
							cost = {{ "i", 94288, 99 }},	-- 99x Giant Dinosaur Bone
						}),
					},
				}),
				q(32616, {	-- A Large Pile of Dinosaur Bones
					qg = 70022,	-- Ku'ma <The Bone Collector>
					repeatable = true,
					groups = {
						objective(1, {	-- 0/999 Giant Dinosaur Bone
							cost = {{ "i", 94288, 999 }},	-- 999x Giant Dinosaur Bone
						}),
						i(94190),	-- Spectral Porcupette (PET!)
					},
				}),
				q(32617, {	-- A Mountain of Dinosaur Bones
					qg = 70022,	-- Ku'ma <The Bone Collector>
					repeatable = true,
					groups = {
						objective(1, {	-- 0/9999 Giant Dinosaur Bone
							cost = {{ "i", 94288, 9999 }},	-- 9999x Giant Dinosaur Bone
						}),
						ach(8092, {	-- I've Got 9999 Problems but a Bone-White Primal Raptor Ain't One
							provider = { "i", 94290 },	-- Bone-White Primal Raptor
							f = MOUNTS,
						}),
						i(94290),	-- Bone-White Primal Raptor (MOUNT!)
					},
				}),
			}),
			n(ZONE_DROPS, {
				i(94573, {	-- Direhorn Runt (PET!)
					timeline = { ADDED_5_3_0 },
					crs = { 69983 },	-- Primal Direhorn
				}),
				i(94288, {	-- Giant Dinosaur Bone
					description = THESE_BONES_CAN_BE_GATHERED_AND_TURNED_INTO_DESCRIPTION,
					coords = {
						{ 27.32, 58.07, ISLE_OF_GIANTS },	-- Cave Entrance
						{ 32.72, 54.26, ISLE_OF_GIANTS },	-- Ku'ma
					},
					crs = {
						70096,	-- War-God Dokah <Ward of Beasts>
						69925,	-- Zandalari Dinomancer
						69991,	-- Primal Devilsaur [East - Blue]
						70010,	-- Primal Devilsaur [East - Tan]
						70008,	-- Primal Devilsaur [Center - Brown + Gold]
						70009,	-- Primal Devilsaur [West - Gold]
						70011,	-- Primal Devilsaur [West - Red]
						70018,	-- Primal Direhorn [East - Red]
						70019,	-- Primal Direhorn [West - Tan]
						69983,	-- Primal Direhorn [West - Blue]
						70016,	-- Primal Direhorn [Southeast - Green]
						70017,	-- Primal Direhorn [South - Brown + Tan]
						70014,	-- Primal Direhorn Hatchling [East - Red]
						70015,	-- Primal Direhorn Hatchling [West - Tan]
						69992,	-- Primal Direhorn Hatchling [West - Blue]
						70012,	-- Primal Direhorn Hatchling [Southeast - Green]
						70013,	-- Primal Direhorn Hatchling [South - Brown + Tan]
						70020,	-- Pterrorwing Skyscreamer [Red]
						70021,	-- Pterrorwing Skyscreamer [Green]
						70004,	-- Young Primal Devilsaur [East - Blue]
						70007,	-- Young Primal Devilsaur [East - Tan]
						70005,	-- Young Primal Devilsaur [Center - Brown + Gold]
						70006,	-- Young Primal Devilsaur [West - Gold]
						69993,	-- Young Primal Devilsaur [West - Red]
					},
				}),
				i(94295, {	-- Primal Egg
					crs = {
						69991,	-- Primal Devilsaur [East - Blue]
						70010,	-- Primal Devilsaur [East - Tan]
						70008,	-- Primal Devilsaur [Center - Brown + Gold]
						70009,	-- Primal Devilsaur [West - Gold]
						70011,	-- Primal Devilsaur [West - Red]
						70018,	-- Primal Direhorn [East - Red]
						70019,	-- Primal Direhorn [West - Tan]
						69983,	-- Primal Direhorn [West - Blue]
						70016,	-- Primal Direhorn [Southeast - Green]
						70017,	-- Primal Direhorn [South - Brown + Tan]
						70014,	-- Primal Direhorn Hatchling [East - Red]
						70015,	-- Primal Direhorn Hatchling [West - Tan]
						69992,	-- Primal Direhorn Hatchling [West - Blue]
						70012,	-- Primal Direhorn Hatchling [Southeast - Green]
						70013,	-- Primal Direhorn Hatchling [South - Brown + Tan]
						70020,	-- Pterrorwing Skyscreamer [Red]
						70021,	-- Pterrorwing Skyscreamer [Green]
						70004,	-- Young Primal Devilsaur [East - Blue]
						70007,	-- Young Primal Devilsaur [East - Tan]
						70005,	-- Young Primal Devilsaur [Center - Brown + Gold]
						70006,	-- Young Primal Devilsaur [West - Gold]
						69993,	-- Young Primal Devilsaur [West - Red]
						69099,	-- Nalak, the Storm Lord
						69161,	-- Oondasta
						62346,	-- Galleon
						60491,	-- Sha of Anger
					},
				}),
				i(94296, {	-- Cracked Primal Egg
					provider = { "i", 94295 },	-- Primal Egg
					groups = {
						i(94292),	-- Black Primal Raptor (MOUNT!)
						i(94293),	-- Green Primal Raptor  (MOUNT!)
						i(94291),	-- Red Primal Raptor (MOUNT!)
					},
				}),
				n(69925, {	-- Zandalari Dinomancer
					i(95422),	-- Zandalari Anklerender (PET!)
					i(95424),	-- Zandalari Toenibbler (PET!)
					i(95423),	-- Zandalari Footslasher (PET!)
					i(94126),	-- Zandalari Kneebiter (PET!)
					i(94232),	-- Ancient Tome of Dinomancy (CI!)
				}),
			}),
		},
	})),
});
