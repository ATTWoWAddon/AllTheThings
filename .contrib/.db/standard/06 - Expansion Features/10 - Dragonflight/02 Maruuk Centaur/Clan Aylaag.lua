-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

local CLAN_AYLAAG = createHeader({
	readable = "Clan Aylaag",
	icon = 3193420,
	text = {
		en = "Clan Aylaag",
		de = "Klan Aylaag",
		es = "Clan Aylaag",
		-- TODO: mx = "",
		fr = "Clan des Aylaags",
		it = "Clan Aylaag",
		ko = "아일라그 부족",
		pt = "Clã Aylaag",
		ru = "Клан Айлааг",
		cn = "艾拉格氏族",
		tw = "Clan Aylaag",	-- TODO: verify it.
	},
});

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.DF, {
	header(HEADERS.Faction, FACTION_MARUUK_CENTAUR, {
		n(CLAN_AYLAAG, bubbleDownSelf({ minReputation = { FACTION_MARUUK_CENTAUR, 4 } }, {
			n(ACHIEVEMENTS, {
				ach(16462, {	-- The Ohn'ahran Trail
					crit(55480, {	-- Aylaag Outpost to river camp
						coords = {
							{ 71.4, 31.8, OHNAHRAN_PLAINS },	-- Begins Here
							{ 70.6, 63.0, OHNAHRAN_PLAINS },	-- Ends Here
						}}),
					crit(55481, {	-- River camp to Eaglewatch Outpost
						coords = {
							{ 70.6, 63.0, OHNAHRAN_PLAINS },	-- Begins Here
							{ 55.4, 52.4, OHNAHRAN_PLAINS },	-- Ends Here
					}}),
					crit(55482, {	-- Eaglewatch Outpost to Aylaag Outpost
						coords = {
							{ 55.4, 52.4, OHNAHRAN_PLAINS },	-- Begins Here
							{ 71.4, 31.8, OHNAHRAN_PLAINS },	-- Ends Here
					}}),
				}),
			}),
			n(QUESTS, sharedData({
				maxReputation = { FACTION_MARUUK_CENTAUR, 25 },
				isDaily = true
			}, {
				------ River Camp ------
				q(67039, {	-- An Amazing Journey
					provider = { "n", 185881 },	-- Toluiqi
					coord = { 70.7, 62.9, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Sassa saved
							provider = { "n", 192275 },	-- Sassa
							coord = { 73.2, 80.4, OHNAHRAN_PLAINS },
						}),
						objective(2, {	-- 0/1 Zaya saved
							provider = { "n", 192272 },	-- Zaya
							coord = { 74.0, 77.8, OHNAHRAN_PLAINS },
						}),
						objective(3, {	-- 0/1 Suder saved
							provider = { "n", 192271 },	-- Suder
							coord = { 70.6, 79.0, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(70279, {	-- Blood of Dragons
					provider = { "n", 185870 },	-- Huntmaster Malkik
					coord = { 70.7, 63.6, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Karkidan slain
							provider = { "n", 193725 },	-- Karkidan
							coord = { 61.6, 79.2, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(67222, {	-- Darkened Clouds
					provider = { "n", 185853 },	-- Hadari Khan
					coord = { 70.9, 62.6, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/12 Windsong Rise forces slain
							providers = {
								{ "n", 187817 },	-- Stormcaller Initiate
								{ "n", 187842 },	-- Nokhud Goliath
								{ "n", 187916 },	-- Primalist Stormsmith
								{ "n", 195742 },	-- Primalist Instructor
							},
							coords = {
								{ 59.8, 66.8, OHNAHRAN_PLAINS },
								{ 58.6, 64.0, OHNAHRAN_PLAINS },
								{ 58.0, 67.4, OHNAHRAN_PLAINS },
								{ 59.6, 64.0, OHNAHRAN_PLAINS },
							},
						}),
						objective(2, {	-- 0/6 Storm Scepters destroyed
							provider = { "o", 377988 },	-- Storm Scepter
							coord = { 59.8, 66.9, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(70990, {	-- If There's Wool There's a Way
					provider = { "n", 185870 },	-- Huntmaster Malkik
					coord = { 70.7, 63.6, OHNAHRAN_PLAINS },
					qi = 200153,	-- Aylaag Skinning Shear (PQI!)
					groups = {
						objective(1, {	-- 0/8 Wild Argali Wool
							provider = { "i", 200149 },	-- Wild Argali Wool
						}),
					},
				}),
				q(67034, {	-- Of Wind and Water
					provider = { "n", 185867 },	-- Barnak of the Reeds
					coord = { 70.9, 62.6, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/8 Springborn Core
							provider = { "i", 194509 },	-- Springborn Core
							crs = {
								191682,	-- Sulfuric Rager
								191712,	-- Hissing Springsoul
							},
						}),
						objective(2, {	-- 0/5 Windtossed Feather
							providers = {
								{ "i", 194452 },	-- Windtossed Feather
								{ "o", 377560 },	-- Windtossed Feather
							},
							coords = {
								{ 76.8, 79.6, OHNAHRAN_PLAINS },
								{ 78.0, 77.4, OHNAHRAN_PLAINS },
								{ 78.3, 73.8, OHNAHRAN_PLAINS },
								{ 78.4, 80.1, OHNAHRAN_PLAINS },
								{ 78.8, 75.2, OHNAHRAN_PLAINS },
								{ 79.0, 76.2, OHNAHRAN_PLAINS },
								{ 79.4, 73.9, OHNAHRAN_PLAINS },
								{ 79.4, 79.7, OHNAHRAN_PLAINS },
								{ 79.5, 77.4, OHNAHRAN_PLAINS },
							},
						}),
					},
				}),
				q(70352, {	-- Scaling Ever Higher
					provider = { "n", 185881 },	-- Toluiqi
					coord = { 70.5, 62.8, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/10 Hornswogs slain
							providers = {
								{ "n", 191604 },	-- Brackish Hornswog
								{ "n", 191606 },	-- Gargantuan Hornswog
							},
							coords = {
								{ 79.4, 75.0, OHNAHRAN_PLAINS },
								{ 80.0, 78.8, OHNAHRAN_PLAINS },
							},
						}),
						objective(2, {	-- 0/5 Territorial Proto Drake slain
							provider = { "n", 191778 },	-- Territorial Proto Drake
							coord = { 80.8, 76.2, OHNAHRAN_PLAINS },
						}),
					},
				}),
				------ Eaglewatch Outpost ------
				q(65798, {	-- An Opportunistic Approach
					provider = { "n", 185853 },	-- Hadari Khan
					coord = { 55.8, 51.8, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/10 Nokhud forces slain
							providers = {
								{ "n", 195753 },	-- Bloodcrazed Warhound
								{ "n", 195758 },	-- Nokhud Harrier
								{ "n", 195761 },	-- Nokhud Commander
							},
							coords = {
								{ 41.6, 41.0, OHNAHRAN_PLAINS },
								{ 41.4, 39.2, OHNAHRAN_PLAINS },
								{ 41.4, 40.0, OHNAHRAN_PLAINS },
							},
						}),
						objective(2, {	-- 0/8 Nokhud Armament
							providers = {
								{ "i", 199477 },	-- Nokhud Armament
								{ "o", 381190 },	-- Nokhud Spear
								{ "o", 381192 },	-- Nokhud Axe
								{ "o", 381191 },	-- Nokhud Shield
							},
							coords = {
								{ 41.3, 39.4, OHNAHRAN_PLAINS },
								{ 41.6, 40.6, OHNAHRAN_PLAINS },
								{ 40.4, 40.8, OHNAHRAN_PLAINS },
							},
						}),
					},
				}),
				q(70701, {	-- Bakar Dream of Lost Argali
					provider = { "n", 185870 },	-- Huntmaster Malkik
					coord = { 55.6, 52.5, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Aylaag Shepherd spoken with
							provider = { "n", 196041 },	-- Aylaag Shepherd
							coord = { 54.6, 52.0, OHNAHRAN_PLAINS },
						}),
						objective(2, {	-- 0/1 Wandering Argali returned to the herd
							provider = { "n", 196040 },	-- Wandering Argali
						}),
						objective(3, {	-- 0/1 Wandering Argali slain
							provider = { "n", 199872 },	-- Wandering Argali
							coord = { 55.2, 49.8, OHNAHRAN_PLAINS },
						}),
						objective(4, {	-- 0/1 Wandering Argali slain
							provider = { "n", 199873 },	-- Wandering Argali
							coord = { 56.6, 54.6, OHNAHRAN_PLAINS },
						}),
						objective(5, {	-- 0/1 Wandering Argali slain
							provider = { "n", 199874 },	-- Wandering Argali
							coord = { 53.0, 50.2, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(70299, {	-- Draconic Defensive
					provider = { "n", 185867 },	-- Barnak of the Reeds
					coord = { 55.9, 51.9, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/8 Howling Heart
							providers = {
								{ "i", 198691 },	-- Howling Heart
								{ "o", 385033 },	-- Unstable Storm Totem
							},
							coord = { 80.1, 62.7, OHNAHRAN_PLAINS },
							crs = {
								187843,	-- Stormbound Colossus
								191233,	-- Invading Stormling
								191235,	-- Invading Storm Elemental
							},
						}),
						objective(2, {	-- 0/6 Primalist forces slain
							providers = {
								{ "n", 188343 },	-- Primalist Stormsurger
								{ "n", 191229 },	-- Primalist Stormfury
								{ "n", 191259 },	-- Primalist Storm-Summoner
							},
							coords = {
								{ 25.2, 33.8, OHNAHRAN_PLAINS },
								{ 25.6, 34.2, OHNAHRAN_PLAINS },
								{ 24.8, 35.0, OHNAHRAN_PLAINS },
							},
						}),
						i(198691),	-- Howling Heart
					},
				}),
				q(71241, {	-- Duck, Duck, Trap
					provider = { "n", 185870 },	-- Huntmaster Malkik
					coord = { 55.6, 52.5, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/6 Traps reset
							provider = { "o", 382177 },	-- Sprung Trap
							coord = { 42.8, 44.0, OHNAHRAN_PLAINS },
						}),
						i(200674),	-- Bluebill Meat (QI!)
					},
				}),
				q(70210, {	-- Tradition Not Forgotten
					provider = { "n", 185867 },	-- Barnak of the Reeds
					coord = { 55.8, 51.8, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/6 Aylaag Incense placed
							provider = { "o", 380442 },	-- Aylaag Incense
							coord = { 34.0, 69.8, OHNAHRAN_PLAINS },
						}),
						objective(2, {	-- 0/8 Risen beasts slain
							providers = {
								{ "n", 188510 },	-- Risen Bakar
								{ "n", 189087 },	-- Risen Ohuna
							},
							coords = {
								{ 35.2, 65.8, OHNAHRAN_PLAINS },
								{ 35.8, 67.8, OHNAHRAN_PLAINS },
							},
						}),
					},
				}),
				q(67605, {	-- Thundering Plains
					provider = { "n", 185870 },	-- Huntmaster Malkik
					coord = { 55.6, 52.5, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Ayanga's Horn
							provider = { "i", 195386 },	-- Ayanga's Horn
							coord = { 52.2, 49.6, OHNAHRAN_PLAINS },
							cr = 192961,	-- Ayanga
						}),
					},
				}),
				------ Aylaag Outpost ------
				q(66711, {	-- Delicacy in the Dark
					provider = { "n", 185853 },	-- Hadari Khan
					coord = { 71.4, 31.0, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/12 River Whelk
							providers = {
								{ "i", 192603 },	-- River Whelk
								{ "o", 377055 },	-- Submerged Basket
							},
							coords = {
								{ 74.0, 26.3, OHNAHRAN_PLAINS },
								{ 74.1, 25.3, OHNAHRAN_PLAINS },
								{ 75.3, 24.3, OHNAHRAN_PLAINS },
								{ 76.0, 26.2, OHNAHRAN_PLAINS },
							},
						}),
					},
				}),
				q(66698, {	-- Counting Argali
					provider = { "n", 185870 },	-- Huntmaster Malkik
					coord = { 71.2, 31.5, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Aylaag Shepherd spoken with
							provider = { "n", 190260 },	-- Aylaag Shepherd
							coord = { 73.8, 31.2, OHNAHRAN_PLAINS },
						}),
						objective(2, {	-- 0/1 Wandering Argali returned to the herd
							provider = { "n", 186298 },	-- Wandering Argali
						}),
						objective(3, {	-- 0/1 Wandering Argali slain
							provider = { "n", 199869 },	-- Wandering Argali
							coord = { 75.2, 34.0, OHNAHRAN_PLAINS },
						}),
						objective(4, {	-- 0/1 Wandering Argali slain
							provider = { "n", 199870 },	-- Wandering Argali
							coord = { 76.4, 31.8, OHNAHRAN_PLAINS },
						}),
						objective(5, {	-- 0/1 Wandering Argali slain
							provider = { "n", 199871 },	-- Wandering Argali
							coord = { 76.0, 29.0, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(65792, {	-- Teeth for a Tooth
					provider = { "n", 185880 },	-- Toluijin
					coord = { 71.1, 31.3, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/10 Ravenous Rockfang slain
							provider = { "n", 185903 },	-- Ravenous Rockfang
							coord = { 85.0, 15.0, OHNAHRAN_PLAINS },
						}),
						objective(2, {	-- 0/1 Sutaan slain
							provider = { "n", 188274 },	-- Sutaan <Rockfang Patriarch>
							coord = { 85.6, 16.0, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(65796, {	-- The Best Defense...
					provider = { "n", 185853 },	-- Hadari Khan
					coord = { 71.4, 31.0, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Sirena the Fangbreaker slain
							provider = { "n", 185907 },	-- Sirena the Fangbreaker
							coord = { 76.8, 39.8, OHNAHRAN_PLAINS },
						}),
					},
				}),
				q(65784, {	-- The Otter Side
					provider = { "n", 185870 },	-- Huntmaster Malkik
					coord = { 71.2, 31.5, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/3 Gargantuan River Otter brought to the Huntmaster
							provider = { "n", 187859 },	-- Gargantuan River Otter
						}),
					},
				}),
				q(65789, {	-- Where Rivers Sleep
					provider = { "n", 185867 },	-- Barnak of the Reeds
					coord = { 71.4, 31.0, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/8 Fragrant Bloom
							providers = {
								{ "i", 191839 },	-- Fragrant Bloom
								{ "o", 376034 },	-- Fragrant Bloom
							},
							coords = {
								{ 81.4, 25.8, OHNAHRAN_PLAINS },
								{ 81.4, 30.4, OHNAHRAN_PLAINS },
								{ 81.8, 27.0, OHNAHRAN_PLAINS },
								{ 81.8, 28.2, OHNAHRAN_PLAINS },
								{ 83.2, 28.7, OHNAHRAN_PLAINS },
								{ 83.4, 24.0, OHNAHRAN_PLAINS },
								{ 83.4, 25.0, OHNAHRAN_PLAINS },
							},
						}),
						objective(2, {	-- 0/6 Mudfin Pouch
							provider = { "i", 191840 },	-- Mudfin Pouch
							crs = {
								186669,	-- Mudfin Salamancer
								186679,	-- Mudfin Shaman
								186690,	-- Mudfin Mudrunner
							},
						}),
					},
				}),
			})),
			n(EVENT_COMPLETION, {
				i(200094),	-- Caravan Strongbox
			}),
		})),
	}),
}));

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.DF, {
	header(HEADERS.Faction, FACTION_MARUUK_CENTAUR, {
		n(CLAN_AYLAAG, {
			q(70922),	-- A > B Reward Test (Mini Boss Steps)
			q(66578),	-- A > B Reward Test (Low Health)
			q(70921),	-- A > B Reward Test (High Health)
			q(70920),	-- A > B Reward Test (Med Health)
		}),
	}),
}));
