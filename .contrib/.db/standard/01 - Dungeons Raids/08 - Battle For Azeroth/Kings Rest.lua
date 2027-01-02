-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

-- Descriptions used by this file.
local THE_FIRST_TRINKET_IS_IN_THE_FIRST_ROOM_DESCRIPTION = createLocalizationString({
	readable = "The first trinket is in the first room, on the pedestal in the center of the room.",
	constant = "THE_FIRST_TRINKET_IS_IN_THE_FIRST_ROOM_DESCRIPTION",
	export = true,
	text = {
		en = "The first trinket is in the first room, on the pedestal in the center of the room.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "第一个饰品在第一个房间内，位于房间中央的基座上。",
		-- TODO: tw = "",
	},
});
local THE_TRINKET_IS_LOCATED_ON_THE_INSIDE_OF_DESCRIPTION = createLocalizationString({
	readable = "The trinket is located on the inside of the stairwell that leads up to the closed door...",
	constant = "THE_TRINKET_IS_LOCATED_ON_THE_INSIDE_OF_DESCRIPTION",
	export = true,
	text = {
		en = "The trinket is located on the inside of the stairwell that leads up to the closed door in the room that is next to the pedestal for the rejected serpent followers.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "饰品位于楼梯间内侧，该楼梯向上通往一扇紧闭的门，所在房间紧邻遭排斥的蛇人追随者的基座。",
		-- TODO: tw = "",
	},
});
local AT_THE_BRUTE_SLAMS_THE_GROUND_AND_KNOCKS_DESCRIPTION = createLocalizationString({
	readable = "At 44.2 / 32.6, the brute slams the ground and knocks you up. The trinket is on the ledge.",
	constant = "AT_THE_BRUTE_SLAMS_THE_GROUND_AND_KNOCKS_DESCRIPTION",
	export = true,
	text = {
		en = "At 44.2 / 32.6, the brute slams the ground and knocks you up. The trinket is on the ledge.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在 44.2 / 32.6 处，蛮兵会猛砸地面并将你击飞。饰品在岩架上。",
		-- TODO: tw = "",
	},
});
local IT_IS_ON_THE_RIGHT_PILLAR_AFTER_COMING_DESCRIPTION = createLocalizationString({
	readable = "It is on the right pillar after coming down the stairs to the final boss.",
	constant = "IT_IS_ON_THE_RIGHT_PILLAR_AFTER_COMING_DESCRIPTION",
	export = true,
	text = {
		en = "It is on the right pillar after coming down the stairs to the final boss.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "走下通往最终首领的楼梯后，它在右侧的柱子上。",
		-- TODO: tw = "",
	},
});
local ON_THE_FINAL_BOSS_THERE_ARE_TWO_SARCOPHAGI_DESCRIPTION = createLocalizationString({
	readable = "On the final boss, there are two sarcophagi with 2 greenish stones in front of them. Si...",
	constant = "ON_THE_FINAL_BOSS_THERE_ARE_TWO_SARCOPHAGI_DESCRIPTION",
	export = true,
	text = {
		en = "On the final boss, there are two sarcophagi with 2 greenish stones in front of them. Simply pull the boss and have 1 party member stand on each stone. Lights will start filling up around the bottom. When they are full, it locks in and the rightmost sarcophagus will begin to shake. Simply kill the boss at this point and Miimii is yours!",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在最终首领处，有两具石棺，每具前面各有 1 块泛绿的石头。只需拉出首领，让每块石头上各站 1 名队员。底部周围的光会开始填充。充满后就会锁定，最右侧的石棺开始晃动。此时只需击杀首领，米咪咪就归你了！",
		-- TODO: tw = "",
	},
});

local InRetailSeason
-- #IF AFTER 12.1
InRetailSeason = {	-- MID S2
	DIFFICULTY.DUNGEON.MULTI.HEROIC_PLUS,
	DIFFICULTY.DUNGEON.MYTHIC,
}
-- #ENDIF

root(ROOTS.Instances, expansion(EXPANSION.BFA, {
	inst(1041, {	-- Kings' Rest
		InRetailSeason=InRetailSeason,
		coord = { 37.6, 39.4, ZULDAZAR },
		maps = {
			1004,	-- Kings' Rest
		},
		lvl = 120,
		groups = {
			n(WORLD_QUESTS, {
				q(51502, {	-- Kings' Rest: Kingsguard
					isWorldQuest = true,
					lvl = 120,
					groups = {
						objective(1, {	-- 0/1 Lord Azi slain
							provider = { "n", 141890 },	-- Lord Azi <Commander of the Kingsguard>
						}),
						objective(2, {	-- 0/1 Lady Ha'ti slain
							provider = { "n", 141896 },	-- Lady Ha'ti <Kingsguard Scout>
						}),
						objective(3, {	-- 0/1 Wise Tu'aka slain
							provider = { "n", 141929 },	-- Wise Tu'aka <Kingsguard Seer>
						}),
						objective(4, {	-- 0/1 King Dazar slain
							provider = { "n", 136160 },	-- King Dazar <The First>
						}),
					},
				}),
				q(51501, {	-- Kings' Rest: Malfunction Junction
					isWorldQuest = true,
					lvl = 120,
					groups = {
						objective(1, {	-- 0/1 Malfunctioning Construct slain
							provider = { "n", 141806 },	-- Malfunctioning Construct
						}),
						objective(2, {	-- 0/1 King Dazar slain
							provider = { "n", 136160 },	-- King Dazar <The First>
						}),
					},
				}),
				q(51500, {	-- Kings' Rest: The Weaponmaster Walks Again
					isWorldQuest = true,
					lvl = 120,
					groups = {
						objective(1, {	-- 0/1 Weaponmaster Halu slain
							provider = { "n", 140123 },	-- Weaponmaster Halu
						}),
						objective(2, {	-- 0/1 King Dazar slain
							provider = { "n", 136160 },	-- King Dazar <The First>
						}),
					},
				}),
			}),
			d(DIFFICULTY.DUNGEON.MULTI.HEROIC_PLUS, {
				e(2165, {	-- The Golden Serpent
					crs = { 135322 },	-- The Golden Serpent
					groups = {
						i(159137),	-- Gilded Serpent's Tooth
						i(159413),	-- Gauntlets of the Avian Sentinel
						i(159369),	-- Belt of the Consecrated Tomb
						i(159313),	-- Breeches of the Sacred Hall
						i(159234),	-- Down-Lined Breeches
						i(159412),	-- Auric Puddle Stompers
						i(159304),	-- Goldfeather Boots
						i(159617),	-- Lustrous Golden Plumage
						i(168168, {	-- Gilded Plume
							sourceQuest = 49882,	-- A Test of Quills (might require actually learning Recipe 256301)
						}),
					},
				}),
				e(2171, {	-- Mchimba the Embalmer
					crs = { 134993 },	-- Mchimba the Embalmer
					groups = {
						i(159642),	-- Royal Purifier's Spade
						i(159667),	-- Vessel of Last Rites
						i(159409),	-- Embalmer's Steadying Bracers
						i(159312),	-- Desiccator's Blessed Gloves
						i(160213),	-- Sepulchral Construct's Gloves
						i(159459),	-- Ritual Binder's Ring
						i(159618),	-- Mchimba's Ritual Bandages
					},
				}),
				e(2170, {	-- The Council of Tribes
					crs = {
						135470,	-- Aka'ali the Conqueror
						135475,	-- Kula the Butcher
						135472,	-- Zanazal the Wise
					},
					groups = {
						i(160216),	-- Crackling Jade Kilij
						i(159136),	-- Jeweled Dagger of Subjugation
						i(159643),	-- Crossbow of Forgotten Majesty
						i(159288),	-- Cloak of the Restless Tribes
						i(159300),	-- Kula's Butchering Wristwraps
						i(159418),	-- Girdle of Pestilent Purification
						i(159371),	-- Boots of the Headlong Conqueror
						i(159243),	-- Sandals of Wise Voodoo
					},
				}),
				e(2172, {	-- Dazar, The First King
					crs = { 136160 },	-- King Dazar <The First>
					groups = {
						ach(12848),	-- Kings' Rest
						i(159644),	-- Geti'ikku, Cut of Death
						i(159645),	-- Headcracker of Supplication
						i(159236),	-- Headdress of the First Empire
						i(159422),	-- Helm of the Raptor King
						i(158344),	-- Mantle of Ceremonial Ascension
						i(159423),	-- Pauldrons of the Great Unifier
						i(159368),	-- Spaulders of Prime Emperor
						i(158355),	-- Loa-Blessed Chestguard
						i(159303),	-- Vest of Reverent Adoration
						i(159301),	-- Primal Dinomancer's Belt
						i(168129),	-- Essence of the Troll Dynasty
						i(273649, {	timeline = { ADDED_12_1_0 } }),	-- Stormbound Emblem of Dazar
						i(278245, {	timeline = { ADDED_12_1_0 } }),	-- Royal Attendant's Coffin (DECOR!)
					},
				}),
			}),
			d(DIFFICULTY.DUNGEON.MYTHIC, {
				difficulties = { DIFFICULTY.DUNGEON.KEYSTONE, DIFFICULTY.DUNGEON.MYTHIC },
				groups = {
					ach(12722, {	-- It Belongs in a Mausoleum!
						crit(41269, {	-- First trinket found
							description = THE_FIRST_TRINKET_IS_IN_THE_FIRST_ROOM_DESCRIPTION,
						}),
						crit(41270, {	-- Second trinket found
							description = THE_TRINKET_IS_LOCATED_ON_THE_INSIDE_OF_DESCRIPTION,
						}),
						crit(41271, {	-- Third trinket found
							description = AT_THE_BRUTE_SLAMS_THE_GROUND_AND_KNOCKS_DESCRIPTION,
						}),
						crit(41272, {	-- Fourth trinket found
							description = IT_IS_ON_THE_RIGHT_PILLAR_AFTER_COMING_DESCRIPTION,
						}),
					}),
					e(2171, {	-- Mchimba the Embalmer
						crs = { 134993 },	-- Mchimba the Embalmer
						groups = {
							ach(12721),	-- Wrap God
						},
					}),
					e(2172, {	-- Dazar, The First King
						crs = { 136160 },	-- King Dazar <The First>
						groups = {
							ach(12848),	-- Kings' Rest
							ach(13008),	-- Kings' Rest Guild Run
							ach(12723, {	-- How to Keep a Mummy
								description = ON_THE_FINAL_BOSS_THERE_ARE_TWO_SARCOPHAGI_DESCRIPTION,
								groups = {
									i(161214),	-- Miimii (PET!)
								},
							}),
							i(159921),	-- Tomb Stalker (MOUNT!)
						},
					}),
				},
			}),
		},
	}),
}));
