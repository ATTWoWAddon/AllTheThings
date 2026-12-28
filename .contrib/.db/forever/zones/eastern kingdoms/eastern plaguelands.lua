---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

local CRAFTSMANS_WRIT_QUEST = function(id, itemID, cost)
	return q(id, {	-- Craftsman's Writ - Quest
		provider = { "i", itemID },	-- Craftsman's Writ - Item
		cost = { cost },
		repeatable = true,
		lvl = 55,
		groups = {
			i(22524),	-- Insignia of the Crusade
			i(22523),	-- Insignia of the Dawn
		},
	});
end

maproot(MAP.EASTERN_KINGDOMS, MAP.EASTERN_PLAGUELANDS, {
	lore = "Eastern Plaguelands is heavily-ravaged from the Scourge. The Argent Dawn has made some progress after The Lich King's defeat, but the zone is still full of Undead. Players explore Eastern Plaguelands primarily through escorting a Worgen merchant, Fiona, and her band of merry travelers she picks up along the way. The Plaguelands are the site for some of the most gripping storylines, including the Battle for Darrowshire and the fate of the Stratholme residents.",
	icon = 236760,
	groups = {
		n(ACHIEVEMENTS, {
			ach(771),	-- Explore Eastern Plaguelands
		}),
		explorationHeader({
			exploration(2624),	-- Blackwood Lake
			exploration(2264),	-- Corin's Crossing
			exploration(2263),	-- Crown Guard Tower
			exploration(2262),	-- Darrowshire
			exploration(2271),	-- Eastwall Tower
			exploration(2621),	-- Lake Mereldar
			exploration(2268),	-- Light's Hope Chapel
			exploration(16335, {	-- New Avalon
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			exploration(2272),	-- Northdale
			exploration(2275),	-- Northpass Tower
			exploration(2622),	-- Pestilent Scar
			exploration(2277),	-- Plaguewood
			exploration(2276),	-- Quel'Lithien Lodge
			exploration(2279),	-- Stratholme
			exploration(2627),	-- Terrordale
			exploration(2258),	-- The Fungal Vale
			exploration(2623),	-- The Infectis Scar
			exploration(2260),	-- The Marris Stead
			exploration(2270),	-- The Noxious Glade
			exploration(2261),	-- The Undercroft
			exploration(2619),	-- Thondroril River
			exploration(2266),	-- Tyr's Hand
			exploration(2273),	-- Zul'Mashar
		}),
		n(FACTIONS, {
			faction(FACTION_ARGENT_DAWN, {	-- Argent Dawn
				icon = 134501,
				maps = {
					MAP.WESTERN_PLAGUELANDS,
					MAP.SCHOLOMANCE,
					MAP.STRATHOLME,
					MAP.NAXXRAMAS,
				},
			}),
		}),
		n(FLIGHT_PATHS, {
			fp(87, {	-- Crown Guard Tower, Eastern Plaguelands
				description = "If Plaguewood Tower is controlled by your faction, you can fly to this tower.",
				collectible = false,
			}),
			fp(86, {	-- Eastwall Tower, Eastern Plaguelands
				description = "If Plaguewood Tower is controlled by your faction, you can fly to this tower.",
				collectible = false,
			}),
			fp(67, {	-- Light's Hope Chapel, Eastern Plaguelands
				cr = 12617,	-- Khaelyn Steelwing <Gryphon Master>
				coord = { 71.8, 49.5, MAP.EASTERN_PLAGUELANDS },
				races = ALLIANCE_ONLY,
			}),
			fp(68, {	-- Light's Hope Chapel, Eastern Plaguelands
				cr = 12636,	-- Georgia <Bat Handler>
				coord = { 70.5, 47.5, MAP.EASTERN_PLAGUELANDS },
				races = HORDE_ONLY,
			}),
			fp(85, {	-- Northpass Tower, Eastern Plaguelands
				description = "If Plaguewood Tower is controlled by your faction, you can fly to this tower.",
				collectible = false,
			}),
			fp(84, {	-- Plaguewood Tower, Eastern Plaguelands
				crs = {
					17209,	-- William Kielar <Spectral Gryphon Master>
				},
				coord = { 18.3, 24.5, MAP.EASTERN_PLAGUELANDS },
				description = "If this tower is controlled by your faction, you can fly from this tower to the other towers your faction controls.",
				collectible = false,
			}),
		}),
		lockpicking({
			o(179498, {	-- Scarlet Footlocker
				coords = {
					{ 71.1, 72.9, MAP.EASTERN_PLAGUELANDS },
					{ 73.8, 68.3, MAP.EASTERN_PLAGUELANDS },
					{ 77.4, 70.3, MAP.EASTERN_PLAGUELANDS },
				},
				requireSkill = LOCKPICKING,
				learnedAt = 250,
			}),
		}),
		n(QUESTS, {
			q(84332, {	-- A Thane's Gratitude
				sourceQuest = 84414,	-- Send Me On Me Way
				provider = { "o", 462236 },	-- Mysterious Chest
				coord = { 23.0, 73.5, MAP.EASTERN_PLAGUELANDS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				classes = { PALADIN },
				lvl = 54,
				groups = {
					i(227935),	-- Hammer of the Fallen Thane
				},
			}),
			--[[ Requires The Eye of Divinity (18646) from Molten Core
			q(7621, {	-- A Warning
				qg = 14494,	-- Eris Havenfire
				coord = { 17.1, 12.8, MAP.EASTERN_PLAGUELANDS },
				classes = { PRIEST },
				lvl = 60,
			}),
			--]]
			q(84330, {	-- A Wee Bit O' Necromancy
				sourceQuest = 84319,	-- Oh No Ye Don't!
				qg = 228619,	-- Orthas <Dwarven Spirit>
				-- TODO: coord
				timeline = { TIMELINE.ADDED_1_60_1 },
				maps = { MAP.STRATHOLME },
				classes = { PALADIN },
				lvl = 54,
				groups = {
					objective(1, {	-- 0/1 Necrotic Runestone
						provider = { "i", 227690 },	-- Necrotic Runestone
						cr = 10438,	-- Maleki the Pallid
					}),
				},
			}),
			q(97986, {	-- Argent Arbiter
				sourceQuest = 8152,	-- Rapid Escape
				qg = 16284,	-- Argent Medic
				coord = { 70.9, 48.3, MAP.EASTERN_PLAGUELANDS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 53,
			}),
			q(5503, {	-- Argent Dawn Commission
				qg = 11039,	-- Duke Nicholas Zverenhoff <The Argent Dawn>
				coord = { 71.6, 50.1, MAP.EASTERN_PLAGUELANDS },
				lvl = 50,
				groups = {
					i(12846),	-- Argent Dawn Commission
				},
			}),
			q(6164, {	-- Augustus' Receipt Book
				qg = 12384,	-- Augustus the Touched
				coord = { 11.3, 26.5, MAP.EASTERN_PLAGUELANDS },
				lvl = 50,
				groups = {
					objective(1, {	-- 0/1 Augustus' Receipt Book
						providers = {
							{ "i",  15884 },	-- Augustus' Receipt Book
							{ "o", 177789 },	-- Augustus' Receipt Book
						},
						coord = { 14.1, 24.3, MAP.EASTERN_PLAGUELANDS },
					}),
				},
			}),
			q(5152, {	-- Auntie Marlene
				sourceQuest = 5149,	-- Pamela's Doll
				qg = 10926,	-- Pamela Redpath
				coord = { 31.1, 78.0, MAP.EASTERN_PLAGUELANDS },
				lvl = 50,
			}),
			--[=[ Naxxramas patch, not in Forever yet
			q(9131, {	-- Binding the Dreadnaught
				qg = 16112,	-- Korfax, Champion of the Light
				coord = { 72.0, 48.5, MAP.EASTERN_PLAGUELANDS },
				lvl = 55,
				groups = {
					objective(1, {	-- 0/30 Dark Iron Scraps
						cost = {{ "i", 22528, 30 }},	-- 30x Dark Iron Scraps
					}),
					i(22523),	-- Insignia of the Dawn
				},
			}),
			--]=]
			q(98109, {	-- Bleeding Edge
				sourceQuest = 97986,	-- Argent Arbiter
				qg = 2614,	-- Argent Medic
				coord = { 40.6, 35.4, MAP.EASTERN_PLAGUELANDS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 53,
			}),
			q(5543, {	-- Blood Tinged Skies
				qg = 1855,	-- Tirion Fordring
				coord = { 5.2, 35.5, MAP.EASTERN_PLAGUELANDS },
				lvl = 52,
				groups = {
					objective(1, {	-- 0/30 Plaguebat slain
						provider = { "n", 8600 },	-- Plaguebat
					}),
				},
			}),
			q(9665, {	-- Bolstering Our Defenses
				qg = 17072,	-- Emmisary Gormok
				coord = { 70.3, 47.9, MAP.EASTERN_PLAGUELANDS },
				races = HORDE_ONLY,
				lvl = 55,
				timeline = { TIMELINE.CREATED_1_60_1 },	-- not in the game yet
				groups = {
					objective(1, {	-- Capture Crown Guard Tower
						coord = { 34.1, 64.1, MAP.EASTERN_PLAGUELANDS },
					}),
					objective(2, {	-- Capture Eastwall Tower
						coord = { 59.0, 39.4, MAP.EASTERN_PLAGUELANDS },
					}),
					objective(3, {	-- Capture Northpass Tower
						coord = { 49.3, 18.2, MAP.EASTERN_PLAGUELANDS },
					}),
					objective(4, {	-- Capture Plaguewood Tower
						coord = { 18.1, 25.0, MAP.EASTERN_PLAGUELANDS },
					}),
				},
			}),
			--[=[ Naxxramas patch, not in Forever yet
			q(9127, {	-- Bone Fragments
				sourceQuest = 9126,	-- Bonescythe Digs
				qg = 16131,	-- Rohan the Assassin
				coord = { 71.6, 48.9, MAP.EASTERN_PLAGUELANDS },
				repeatable = true,
				lvl = 55,
				groups = {
					objective(1, {	-- 0/30 Bone Fragments
						cost = {{ "i", 22526, 30 }},	-- 30x Bone Fragments
					}),
					i(22524),	-- Insignia of the Crusade
				},
			}),
			--]=]
			--[=[ Naxxramas patch, not in Forever yet
			q(9126, {	-- Bonescythe Digs
				qg = 16131,	-- Rohan the Assassin
				coord = { 71.6, 48.9, MAP.EASTERN_PLAGUELANDS },
				lvl = 55,
				groups = {
					objective(1, {	-- 0/30 Bone Fragments
						cost = {{ "i", 22526, 30 }},	-- 30x Bone Fragments
					}),
					i(22524),	-- Insignia of the Crusade
				},
			}),
			--]=]
			q(5544, {	-- Carrion Grubbage
				qg = 1855,	-- Tirion Fordring
				coord = { 5.2, 35.5, MAP.EASTERN_PLAGUELANDS },
				lvl = 52,
				groups = {
					objective(1, {	-- 0/15 Slab of Carrion Worm Meat
						provider = { "i", 13853 },	-- Slab of Carrion Worm Meat
						crs = {
							8605,	-- Carrion Devourer
							8603,	-- Carrion Grub
						},
					}),
				},
			}),
			q(5517, {	-- Chromatic Mantle of the Dawn
				sourceQuest = 5513,	-- Mantles of the Dawn
				altQuests = {
					5517,	-- Chromatic Mantle of the Dawn
					5521,	-- Chromatic Mantle of the Dawn
					5524,	-- Chromatic Mantle of the Dawn
				},
				qg = 11536,	-- Quartermaster Miranda Breechlock <The Argent Dawn>
				coord = { 71.8, 50.2, MAP.EASTERN_PLAGUELANDS },
				minReputation = { FACTION_ARGENT_DAWN, EXALTED },	-- Argent Dawn
				lvl = 55,
				groups = {
					objective(1, {	-- 0/25 Argent Dawn Valor Token
						cost = {{ "i", 12844, 25 }},	-- 25x Argent Dawn Valor Token
					}),
					i(18182),	-- Chromatic Mantle of the Dawn
				},
			}),
			--[=[ Naxxramas patch, not in Forever yet
			q(9129, {	-- Core of Elements
				sourceQuest = 9128,	-- The Elemental Equation
				qg = 16116,	-- Archmage Angela Dosantos <Brotherhood of the Light>
				coord = { 71.7, 48.7, MAP.EASTERN_PLAGUELANDS },
				repeatable = true,
				lvl = 55,
				groups = {
					objective(1, {	-- 0/30 Core of Elements
						cost = {{ "i", 22527, 30 }},	-- 30x Core of Elements
					}),
					i(22523),	-- Insignia of the Dawn
				},
			}),
			--]=]
			q(5508, {	-- Corruptor's Scourgestones
				qg = 11039,	-- Duke Nicholas Zverenhoff <The Argent Dawn>
				coord = { 71.6, 50.1, MAP.EASTERN_PLAGUELANDS },
				repeatable = true,
				lvl = 50,
				groups = {
					objective(1, {	-- 0/1 Corruptor's Scourgestone
						cost = {{ "i", 12843, 1 }},	-- Corruptor's Scourgestone
					}),
					i(12844),	-- Argent Dawn Valor Token
				},
			}),
			--[=[ Naxxramas patch, not in Forever yet
			q(9142, {	-- Craftsman's Writ
				sourceQuest = 9141,	-- They Call Me "The Rooster"
				qg = 16212,	-- Dispatch Commander Metz <The Argent Dawn>
				coord = { 71.3, 48.0, MAP.EASTERN_PLAGUELANDS },
				repeatable = true,
				lvl = 55,
				groups = {
					objective(1, {	-- 0/1 Argent Dawn Valor Token
						cost = {{ "i", 12844, 1 }},	-- Argent Dawn Valor Token
					}),
					i(22568),	-- Sealed Craftsman's Writ
				},
			}),
			--]=]
			--[=[ Naxxramas patch, not in Forever yet
			q(9125, {	-- Crypt Fiend Parts
				sourceQuest = 9124,	-- Cryptstalker Armor Doesn't Make Itself...
				qg = 16132,	-- Huntsman Leopold <The Scarlet Crusade>
				coord = { 72.6, 49.0, MAP.EASTERN_PLAGUELANDS },
				repeatable = true,
				lvl = 55,
				groups = {
					objective(1, {	-- 0/30 Crypt Fiend Parts
						cost = {{ "i", 22525, 30 }},	-- 30x Crypt Fiend Parts
					}),
					i(22524),	-- Insignia of the Crusade
				},
			}),
			--]=]
			--[=[ Naxxramas patch, not in Forever yet
			q(9124, {	-- Cryptstalker Armor Doesn't Make Itself...
				qg = 16132,	-- Huntsman Leopold <The Scarlet Crusade>
				coord = { 72.6, 49.0, MAP.EASTERN_PLAGUELANDS },
				lvl = 55,
				groups = {
					objective(1, {	-- 0/30 Crypt Fiend Parts
						cost = {{ "i", 22525, 30 }},	-- 30x Crypt Fiend Parts
					}),
					i(22524),	-- Insignia of the Crusade
				},
			}),
			--]=]
			--[=[ Naxxramas patch, not in Forever yet
			q(9132, {	-- Dark Iron Scraps
				sourceQuest = 9131,	-- Binding the Dreadnaught
				qg = 16112,	-- Korfax, Champion of the Light
				coord = { 72.0, 48.5, MAP.EASTERN_PLAGUELANDS },
				repeatable = true,
				lvl = 55,
				groups = {
					objective(1, {	-- 0/30 Dark Iron Scraps
						cost = {{ "i", 22528, 30 }},	-- 30x Dark Iron Scraps
					}),
					i(22523),	-- Insignia of the Dawn
				},
			}),
			--]=]
			q(5211, {	-- Defenders of Darrowshire
				sourceQuest = 5241,	-- Uncle Carlin
				qg = 11063,	-- Carlin Redpath
				coord = { 71.6, 50.1, MAP.EASTERN_PLAGUELANDS },
				lvl = 50,
				groups = {
					objective(1, {	-- 0/15 Darrowshire Spirits Freed
						provider = { "n", 11064 },	-- Darrowshire Spirit
						crs = {
							8530,	-- Cannibal Ghoul
							8531,	-- Gibbering Ghoul
							8532,	-- Diseased Flayer
						},
					}),
				},
			}),
			q(5542, {	-- Demon Dogs
				qg = 1855,	-- Tirion Fordring
				coord = { 5.2, 35.5, MAP.EASTERN_PLAGUELANDS },
				lvl = 52,
				groups = {
					objective(1, {	-- 0/20 Plaguehound Runt slain
						provider = { "n", 8596 },	-- Plaguehound Runt
					}),
					objective(2, {	-- 0/5 Plaguehound slain
						provider = { "n", 8597 },	-- Plaguehound
					}),
					objective(3, {	-- 0/5 Frenzied Plaguehound slain
						provider = { "n", 8598 },	-- Frenzied Plaguehound
					}),
				},
			}),
			q(6135, {	-- Duskwing, Oh How I Hate Thee...
				sourceQuests = {
					6133,	-- The Ranger Lord's Behest
					6022,	-- To Kill With Purpose
					6042,	-- Un-Life's Little Annoyances
				},
				qg = 11878,	-- Nathanos Blightcaller <Champion of the Banshee Queen>
				coord = { 22.3, 63.6, MAP.EASTERN_PLAGUELANDS },
				races = HORDE_ONLY,
				lvl = 56,
				groups = {
					objective(1, {	-- 0/1 Patch of Duskwing's Fur
						provider = { "i", 15850 },	-- Patch of Duskwing's Fur
						cr = 11897,	-- Duskwing
					}),
					i(16994),	-- Duskwing Gloves
					i(16995),	-- Duskwing Mantle
				},
			}),
			--[=[ Naxxramas patch, not in Forever yet
			q(9228, {	-- Epic Armaments of Battle - Exalted Amongst the Dawn
				qg = 11536,	-- Quartermaster Miranda Breechlock <The Argent Dawn>
				coord = { 71.8, 50.2, MAP.EASTERN_PLAGUELANDS },
				minReputation = { FACTION_ARGENT_DAWN, EXALTED },	-- Argent Dawn
				repeatable = true,
				lvl = 55,
				groups = {
					objective(1, {	-- 0/27 Insignia of the Dawn
						cost = {{ "i", 22523, 27 }},	-- 27x Insignia of the Dawn
					}),
					objective(2, {	-- 0/27 Insignia of the Crusade
						cost = {{ "i", 22524, 27 }},	-- 27x Insignia of the Crusade
					}),
					i(22657),	-- Amulet of the Dawn
					i(22667),	-- Bracers of Hope
					i(22668),	-- Bracers of Subterfuge
					i(22659),	-- Medallion of the Dawn
					i(22678),	-- Talisman of Ascendance
					i(22656),	-- The Purifier
				},
			}),
			--]=]
			--[=[ Naxxramas patch, not in Forever yet
			q(9222, {	-- Epic Armaments of Battle - Friend of the Dawn
				qg = 11536,	-- Quartermaster Miranda Breechlock <The Argent Dawn>
				coord = { 71.8, 50.2, MAP.EASTERN_PLAGUELANDS },
				minReputation = { FACTION_ARGENT_DAWN, FRIENDLY },	-- Argent Dawn
				maxReputation = { FACTION_ARGENT_DAWN, HONORED },	-- Argent Dawn
				repeatable = true,
				lvl = 55,
				groups = {
					objective(1, {	-- 0/110 Insignia of the Dawn
						cost = {{ "i", 22523, 110 }},	-- 110x Insignia of the Dawn
					}),
					objective(2, {	-- 0/110 Insignia of the Crusade
						cost = {{ "i", 22524, 110 }},	-- 110x Insignia of the Crusade
					}),
					i(22657),	-- Amulet of the Dawn
					i(22667),	-- Bracers of Hope
					i(22668),	-- Bracers of Subterfuge
					i(22659),	-- Medallion of the Dawn
					i(22678),	-- Talisman of Ascendance
					i(22656),	-- The Purifier
				},
			}),
			--]=]
			--[=[ Naxxramas patch, not in Forever yet
			q(9224, {	-- Epic Armaments of Battle - Honored Amongst the Dawn
				qg = 11536,	-- Quartermaster Miranda Breechlock <The Argent Dawn>
				coord = { 71.8, 50.2, MAP.EASTERN_PLAGUELANDS },
				minReputation = { FACTION_ARGENT_DAWN, HONORED },	-- Argent Dawn
				maxReputation = { FACTION_ARGENT_DAWN, REVERED },	-- Argent Dawn
				repeatable = true,
				lvl = 55,
				groups = {
					objective(1, {	-- 0/75 Insignia of the Dawn
						cost = {{ "i", 22523, 75 }},	-- 75x Insignia of the Dawn
					}),
					objective(2, {	-- 0/75 Insignia of the Crusade
						cost = {{ "i", 22524, 75 }},	-- 75x Insignia of the Crusade
					}),
					i(22657),	-- Amulet of the Dawn
					i(22667),	-- Bracers of Hope
					i(22668),	-- Bracers of Subterfuge
					i(22659),	-- Medallion of the Dawn
					i(22678),	-- Talisman of Ascendance
					i(22656),	-- The Purifier
				},
			}),
			--]=]
			--[=[ Naxxramas patch, not in Forever yet
			q(9225, {	-- Epic Armaments of Battle - Revered Amongst the Dawn
				qg = 11536,	-- Quartermaster Miranda Breechlock <The Argent Dawn>
				coord = { 71.8, 50.2, MAP.EASTERN_PLAGUELANDS },
				minReputation = { FACTION_ARGENT_DAWN, REVERED },	-- Argent Dawn
				maxReputation = { FACTION_ARGENT_DAWN, EXALTED },	-- Argent Dawn
				repeatable = true,
				lvl = 55,
				groups = {
					objective(1, {	-- 0/45 Insignia of the Dawn
						cost = {{ "i", 22523, 45 }},	-- 45x Insignia of the Dawn
					}),
					objective(2, {	-- 0/45 Insignia of the Crusade
						cost = {{ "i", 22524, 45 }},	-- 45x Insignia of the Crusade
					}),
					i(22657),	-- Amulet of the Dawn
					i(22667),	-- Bracers of Hope
					i(22668),	-- Bracers of Subterfuge
					i(22659),	-- Medallion of the Dawn
					i(22678),	-- Talisman of Ascendance
					i(22656),	-- The Purifier
				},
			}),
			--]=]
			q(9664, {	-- Establishing New Outposts
				qg = 17069,	-- Emissary Whitebeard
				coord = { 71.5, 49.7, MAP.EASTERN_PLAGUELANDS },
				races = ALLIANCE_ONLY,
				lvl = 55,
				timeline = { TIMELINE.CREATED_1_60_1 },	-- not in the game yet
				groups = {
					objective(1, {	-- Capture Crown Guard Tower
						coord = { 34.1, 64.1, MAP.EASTERN_PLAGUELANDS },
					}),
					objective(2, {	-- Capture Eastwall Tower
						coord = { 59.0, 39.4, MAP.EASTERN_PLAGUELANDS },
					}),
					objective(3, {	-- Capture Northpass Tower
						coord = { 49.3, 18.2, MAP.EASTERN_PLAGUELANDS },
					}),
					objective(4, {	-- Capture Plaguewood Tower
						coord = { 18.1, 25.0, MAP.EASTERN_PLAGUELANDS },
					}),
				},
			}),
			q(5246, {	-- Fragments of the Past (1/2)
				sourceQuest = 5245,	-- Troubled Spirits of Kel'Theril
				qg = 10304,	-- Aurora Skycaller
				coord = { 46.4, 16.0, MAP.EASTERN_PLAGUELANDS },
				maps = { MAP.AZSHARA },
				races = ALLIANCE_ONLY,
				lvl = 53,
				groups = {
					objective(1, {	-- 0/1 Sacred Highborne Writings
						providers = {
							{ "i",  13313 },	-- Sacred Highborne Writings
							{ "o", 176356 },	-- Sacred Highborne Writings
						},
						coord = { 41.4, 52.5, MAP.AZSHARA },
					}),
				},
			}),
			q(5247, {	-- Fragments of the Past (2/2)
				sourceQuest = 5246,	-- Fragments of the Past (1/2)
				qg = 10304,	-- Aurora Skycaller
				coord = { 46.4, 16.0, MAP.EASTERN_PLAGUELANDS },
				maps = { MAP.DIRE_MAUL, MAP.FERALAS, MAP.UNGORO_CRATER },
				races = ALLIANCE_ONLY,
				lvl = 53,
				groups = {
					objective(1, {	-- 0/1 Enchanted Thorium Bar
						cost = {{ "i", 12655, 1 }},	-- Enchanted Thorium Bar
					}),
					objective(2, {	-- 0/5 Crystal Restore
						cost = {{ "i", 11562, 5 }},	-- 5x Crystal Restore
					}),
					objective(3, {	-- 0/1 Vial of Dire Water
						providers = {
							{ "i",  16973 },	-- Vial of Dire Water
							{ "o", 178224 },	-- Dire Pool
							{ "i",  16974 },	-- Empty Water Vial
						},
						coord = { 42.70, 68.63, MAP.FERALAS },
					}),
				},
			}),
			q(6024, {	-- Hameya's Plea
				providers = {
					{ "o", 177667 },	-- Torn Scroll
					{ "o", 177675 },	-- Mound of Dirt
				},
				coords = {
					{ 22.9, 73.0, MAP.EASTERN_PLAGUELANDS },
					{ 23.6, 73.7, MAP.EASTERN_PLAGUELANDS },
				},
				lvl = 54,
				groups = {
					objective(1, {	-- 0/1 Hameya's Key
						provider = { "i", 15767 },	-- Hameya's Key
						coord = { 61.9, 13.1, MAP.EASTERN_PLAGUELANDS },
						cr = 12248,	-- Infiltrator Hameya
					}),
					i(15814),	-- Hameya's Slayer
					i(15815),	-- Hameya's Cloak
				},
			}),
			q(5168, {	-- Heroes of Darrowshire
				sourceQuest = 5210,	-- Brother Carlin
				qg = 11063,	-- Carlin Redpath
				coord = { 71.6, 50.1, MAP.EASTERN_PLAGUELANDS },
				maps = { MAP.WESTERN_PLAGUELANDS },
				lvl = 50,
				groups = {
					objective(1, {	-- 0/1 Davil's Libram
						providers = {
							{ "i",  12954 },	-- Davil's Libram
							{ "o", 176206 },	-- Davil's Libram
						},
						coord = { 42.4, 18.9, MAP.WESTERN_PLAGUELANDS },
					}),
					objective(2, {	-- 0/1 Redpath's Shield
						providers = {
							{ "i",  12955 },	-- Redpath's Shield
							{ "o", 176207 },	-- Redpath's Shield
						},
						coord = { 63.7, 57.2, MAP.WESTERN_PLAGUELANDS },
					}),
				},
			}),
			q(5942, {	-- Hidden Treasures
				sourceQuest = 5721,	-- The Battle of Darrowshire
				qg = 10926,	-- Pamela Redpath
				provider = { "o", 177544 },	-- Joseph's Chest
				qi = 15328,	-- Joseph's Key (PQI!)
				coord = { 31.1, 78.0, MAP.EASTERN_PLAGUELANDS },
				lvl = 50,
				groups = {
					i(15855),	-- Ring of Protection
					i(15856),	-- Archlight Talisman
					i(15857),	-- Magebane Scion
				},
			}),
			q(5509, {	-- Invader's Scourgestones
				qg = 11039,	-- Duke Nicholas Zverenhoff <The Argent Dawn>
				coord = { 71.6, 50.1, MAP.EASTERN_PLAGUELANDS },
				repeatable = true,
				lvl = 50,
				groups = {
					objective(1, {	-- 0/10 Invader's Scourgestone
						cost = {{ "i", 12841, 10 }},	-- 10x Invader's Scourgestone
					}),
					i(12844),	-- Argent Dawn Valor Token
				},
			}),
			q(5513, {	-- Mantles of the Dawn
				qg = 11536,	-- Quartermaster Miranda Breechlock <The Argent Dawn>
				coord = { 71.8, 50.2, MAP.EASTERN_PLAGUELANDS },
				minReputation = { FACTION_ARGENT_DAWN, REVERED },	-- Argent Dawn
				lvl = 55,
				groups = {
					objective(1, {	-- 0/10 Argent Dawn Valor Token
						cost = {{ "i", 12844, 10 }},	-- 10x Argent Dawn Valor Token
					}),
				},
			}),
			q(5206, {	-- Marauders of Darrowshire
				sourceQuests = {
					5181,	-- Villains of Darrowshire
					5168,	-- Heroes of Darrowshire
					5154,	-- The Annals of Darrowshire
				},
				qg = 11063,	-- Carlin Redpath
				coord = { 71.6, 50.1, MAP.EASTERN_PLAGUELANDS },
				lvl = 50,
				groups = {
					objective(1, {	-- 0/5 Resonating Skull
						providers = {
							{ "i", 13155 },	-- Resonating Skull
							{ "i", 13156 },	-- Mystic Crystal
							{ "i", 13157 },	-- Fetid Skull
						},
						cr = 8529,	-- Scourge Champion
					}),
					i(13159),	-- Bone Dust
				},
			}),
			q(5510, {	-- Minion's Scourgestones
				qg = 11039,	-- Duke Nicholas Zverenhoff <The Argent Dawn>
				coord = { 71.6, 50.1, MAP.EASTERN_PLAGUELANDS },
				repeatable = true,
				lvl = 50,
				groups = {
					objective(1, {	-- 0/20 Minion's Scourgestone
						cost = {{ "i", 12840, 20 }},	-- 20x Minion's Scourgestone
					}),
					i(12844),	-- Argent Dawn Valor Token
				},
			}),
			q(6146, {	-- Nathanos' Ruse
				sourceQuests = {
					6145,	-- The Crimson Courier
				},
				qg = 11878,	-- Nathanos Blightcaller <Champion of the Banshee Queen>
				coord = { 22.3, 63.6, MAP.EASTERN_PLAGUELANDS },
				races = HORDE_ONLY,
				lvl = 56,
				groups = {
					objective(1, {	-- 0/1 The Grand Crusader's Command
						provider = { "i", 13852 },	-- The Grand Crusader's Command
					}),
					i(15876, {	-- Nathanos' Chest
						groups = {
							i(15875),	-- Rotten Apple
							i(13852),	-- The Grand Crusader's Command
						},
					}),
				},
			}),
			q(84319, {	-- Oh No Ye Don't!
				sourceQuest = 84318,	-- Oi!
				qg = 228619,	-- Orthas <Dwarven Spirit>
				coord = { 53.5, 58.5, MAP.EASTERN_PLAGUELANDS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				classes = { PALADIN },
				lvl = 54,
				groups = {
					objective(1, {	-- 0/1 Partially-Digested Plate Armor
						provider = { "i", 227689 },	-- Partially-Digested Plate Armor
						crs = {
							8543,	-- Stitched Horror
							8545,	-- Abomination
						},
					}),
				},
			}),
			q(84318, {	-- Oi!
				description = "Orthas appears after you kill a Slack-Jawed Ghoul, a dwarf-sized ghoul that wanders the zone.",
				qg = 228619,	-- Orthas <Dwarven Spirit>
				qi = 227687,	-- Orthas' Favorite Gold Tooth (PQI!)
				coord = { 34.0, 55.9, MAP.EASTERN_PLAGUELANDS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				classes = { PALADIN },
				lvl = 54,
				groups = {
					objective(1, {	-- 0/1 Ornate Warhammer
						providers = {
							{ "i", 227686 },	-- Ornate Warhammer
							{ "o", 461639 },	-- Orthas' Hammer
						},
						coord = { 53.5, 58.5, MAP.EASTERN_PLAGUELANDS },
					}),
				},
			}),
			q(97988, {	-- Orgrimmar's Windshapers
				qg = 11706,	-- Adon
				coord = { 50.9, 11.7, MAP.EASTERN_PLAGUELANDS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_ONLY,
				lvl = 53,
				groups = {
					i(281287),	-- Windshaper Pendant
					i(281288),	-- Shen'dorei Signet
				},
			}),
			q(5149, {	-- Pamela's Doll
				sourceQuests = {
					5142,	-- Little Pamela
					5601,	-- Sister Pamela
				},
				qg = 10926,	-- Pamela Redpath
				coord = { 31.1, 78.0, MAP.EASTERN_PLAGUELANDS },
				lvl = 50,
				groups = {
					objective(1, {	-- 0/1 Pamela's Doll
						provider = { "i", 12885 },	-- Pamela's Doll
					}),
					i(12885, {	-- Pamela's Doll (QI!)
						cost = {
							{ "i", 12886, 1 },	-- 1x Pamela's Doll's Head
							{ "i", 12887, 1 },	-- 1x Pamela's Doll's Left Side
							{ "i", 12888, 1 },	-- 1x Pamela's Doll's Right Side
						},
					}),
				},
			}),
			q(8152, {	-- Rapid Escape
				sourceQuest = 7790,	-- River Ends
				provider = { "o", 668183 },	-- Argent Wayfinder
				qi = 280504,	-- Mudsoaked Scrap (PQI!)
				coord = { 4.0, 33.1, MAP.EASTERN_PLAGUELANDS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 53,
			}),
			q(5941, {	-- Return to Chromie
				sourceQuest = 5206,	-- Marauders of Darrowshire
				qg = 11063,	-- Carlin Redpath
				qi = 15314,	-- Bundle of Relics
				coord = { 71.6, 50.1, MAP.EASTERN_PLAGUELANDS },
				lvl = 50,
			}),
			q(6147, {	-- Return to Nathanos
				sourceQuest = 6146,	-- Nathanos' Ruse
				qg = 11898,	-- Crusader Lord Valdelmar
				coord = { 77.7, 73.8, MAP.EASTERN_PLAGUELANDS },
				races = HORDE_ONLY,
				lvl = 56,
			}),
			--[=[ Naxxramas patch, not in Forever yet
			q(9136, {	-- Savage Flora
				qg = 16135,	-- Rayne <Cenarion Circle>
				coord = { 71.4, 49.3, MAP.EASTERN_PLAGUELANDS },
				lvl = 55,
				groups = {
					objective(1, {	-- 0/30 Savage Frond
						cost = {{ "i", 22529, 30 }},	-- 30x Savage Frond
					}),
					i(22524),	-- Insignia of the Crusade
					i(22523),	-- Insignia of the Dawn
				},
			}),
			--]=]
			--[=[ Naxxramas patch, not in Forever yet
			q(9137, {	-- Savage Fronds
				sourceQuest = 9136,	-- Savage Flora
				qg = 16135,	-- Rayne <Cenarion Circle>
				coord = { 71.4, 49.3, MAP.EASTERN_PLAGUELANDS },
				repeatable = true,
				lvl = 55,
				groups = {
					objective(1, {	-- 0/30 Savage Frond
						cost = {{ "i", 22529, 30 }},	-- 30x Savage Frond
					}),
					i(22524),	-- Insignia of the Crusade
					i(22523),	-- Insignia of the Dawn
				},
			}),
			--]=]
			q(84414, {	-- Send Me On Me Way
				sourceQuest = 84330,	-- A Wee Bit O' Necromancy
				qg = 229018,	-- Rotting Dwarf Corpse
				coord = { 23.0, 73.5, MAP.EASTERN_PLAGUELANDS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				classes = { PALADIN },
				lvl = 54,
				groups = {
					objective(1, {	-- 0/1 Send Orthas' Spirit On His Way
						provider = { "o", 462236 },	-- Mysterious Chest
						coord = { 23.0, 73.5, MAP.EASTERN_PLAGUELANDS },
					}),
				},
			}),
			q(97987, {	-- Stormwind's High Order
				sourceQuest = 98109,	-- Bleeding Edge
				qg = 11706,	-- Adon
				coord = { 50.9, 11.7, MAP.EASTERN_PLAGUELANDS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 53,
				groups = {
					i(281286),	-- High Order Pendant
					i(281288),	-- Shen'dorei Signet
				},
			}),
			--[=[ Naxxramas patch, not in Forever yet
			q(9227, {	-- Superior Armaments of Battle - Exalted Amongst the Dawn
				qg = 11536,	-- Quartermaster Miranda Breechlock <The Argent Dawn>
				coord = { 71.8, 50.2, MAP.EASTERN_PLAGUELANDS },
				minReputation = { FACTION_ARGENT_DAWN, EXALTED },	-- Argent Dawn
				repeatable = true,
				lvl = 55,
				groups = {
					objective(1, {	-- 0/6 Insignia of the Dawn
						cost = {{ "i", 22523, 6 }},	-- 6x Insignia of the Dawn
					}),
					objective(2, {	-- 0/6 Insignia of the Crusade
						cost = {{ "i", 22524, 6 }},	-- 6x Insignia of the Crusade
					}),
					i(22681),	-- Band of Piety
					i(22680),	-- Band of Resolution
					i(22688),	-- Verimonde's Last Resort
					i(22679),	-- Supply Bag
					i(22690),	-- Leggings of the Plague Hunter
					i(22689),	-- Sanctified Leather Helm
				},
			}),
			--]=]
			--[=[ Naxxramas patch, not in Forever yet
			q(9221, {	-- Superior Armaments of Battle - Friend of the Dawn
				qg = 11536,	-- Quartermaster Miranda Breechlock <The Argent Dawn>
				coord = { 71.8, 50.2, MAP.EASTERN_PLAGUELANDS },
				minReputation = { FACTION_ARGENT_DAWN, FRIENDLY },	-- Argent Dawn
				maxReputation = { FACTION_ARGENT_DAWN, HONORED },	-- Argent Dawn
				repeatable = true,
				lvl = 55,
				groups = {
					objective(1, {	-- 0/30 Insignia of the Dawn
						cost = {{ "i", 22523, 30 }},	-- 30x Insignia of the Dawn
					}),
					objective(2, {	-- 0/30 Insignia of the Crusade
						cost = {{ "i", 22524, 30 }},	-- 30x Insignia of the Crusade
					}),
					i(22681),	-- Band of Piety
					i(22680),	-- Band of Resolution
					i(22688),	-- Verimonde's Last Resort
					i(22679),	-- Supply Bag
					i(22690),	-- Leggings of the Plague Hunter
					i(22689),	-- Sanctified Leather Helm
				},
			}),
			--]=]
			--[=[ Naxxramas patch, not in Forever yet
			q(9223, {	-- Superior Armaments of Battle - Honored Amongst the Dawn
				qg = 11536,	-- Quartermaster Miranda Breechlock <The Argent Dawn>
				coord = { 71.8, 50.2, MAP.EASTERN_PLAGUELANDS },
				minReputation = { FACTION_ARGENT_DAWN, HONORED },	-- Argent Dawn
				maxReputation = { FACTION_ARGENT_DAWN, REVERED },	-- Argent Dawn
				repeatable = true,
				lvl = 55,
				groups = {
					objective(1, {	-- 0/20 Insignia of the Dawn
						cost = {{ "i", 22523, 20 }},	-- 20x Insignia of the Dawn
					}),
					objective(2, {	-- 0/20 Insignia of the Crusade
						cost = {{ "i", 22524, 20 }},	-- 20x Insignia of the Crusade
					}),
					i(22681),	-- Band of Piety
					i(22680),	-- Band of Resolution
					i(22688),	-- Verimonde's Last Resort
					i(22679),	-- Supply Bag
					i(22690),	-- Leggings of the Plague Hunter
					i(22689),	-- Sanctified Leather Helm
				},
			}),
			--]=]
			--[=[ Naxxramas patch, not in Forever yet
			q(9226, {	-- Superior Armaments of Battle - Revered Amongst the Dawn
				qg = 11536,	-- Quartermaster Miranda Breechlock <The Argent Dawn>
				coord = { 71.8, 50.2, MAP.EASTERN_PLAGUELANDS },
				minReputation = { FACTION_ARGENT_DAWN, REVERED },	-- Argent Dawn
				maxReputation = { FACTION_ARGENT_DAWN, EXALTED },	-- Argent Dawn
				repeatable = true,
				lvl = 55,
				groups = {
					objective(1, {	-- 0/7 Insignia of the Dawn
						cost = {{ "i", 22523, 7 }},	-- 7x Insignia of the Dawn
					}),
					objective(2, {	-- 0/7 Insignia of the Crusade
						cost = {{ "i", 22524, 7 }},	-- 7x Insignia of the Crusade
					}),
					i(22681),	-- Band of Piety
					i(22680),	-- Band of Resolution
					i(22688),	-- Verimonde's Last Resort
					i(22679),	-- Supply Bag
					i(22690),	-- Leggings of the Plague Hunter
					i(22689),	-- Sanctified Leather Helm
				},
			}),
			--]=]
			q(6026, {	-- That's Asking A Lot
				qg = 11033,	-- Smokey LaRue
				coord = { 70.9, 48.4, MAP.EASTERN_PLAGUELANDS },
				lvl = 54,
				groups = {
					objective(1, {	-- 0/2 Thorium Bar
						cost = {{ "i", 12359, 2 }},	-- 2x Thorium Bar
					}),
					objective(2, {	-- 0/1 Golden Rod
						cost = {{ "i", 11128, 1 }},	-- Golden Rod
					}),
					objective(3, {	-- 0/8 Hi-Explosive Bomb
						cost = {{ "i", 10562, 8 }},	-- 8x Hi-Explosive Bomb
					}),
					objective(4, {	-- 0/8 Unstable Trigger
						cost = {{ "i", 10560, 8 }},	-- 8x Unstable Trigger
					}),
				},
			}),
			--[[ Requires The Eye of Divinity (18646) from Molten Core
			q(7622, {	-- The Balance of Light and Shadow
				sourceQuest = 7621,	-- A Warning
				qg = 14494,	-- Eris Havenfire
				qi = 18659,	-- Splinter of Nordrassil
				coord = { 17.1, 12.8, MAP.EASTERN_PLAGUELANDS },
				cost = {
					{ "i", 18646, 1 },	-- The Eye of Divinity
					{ "i", 18665, 1 },	-- The Eye of Shadow
				},
				classes = { PRIEST },
				lvl = 60,
				groups = {
					i(18609),	-- Anathema
					i(18608),	-- Benediction
				},
			}),
			--]]
			q(5721, {	-- The Battle of Darrowshire
				sourceQuest = 5941,	-- Return to Chromie
				qg = 10667,	-- Chromie
				coord = { 39.4, 66.8, MAP.WESTERN_PLAGUELANDS },
				lvl = 55,
				groups = {
					objective(1, {	-- Accept Redpath's Forgiveness
						providers = {
							{ "n", 10936 },	-- Joseph Redpath
							{ "i", 15209 },	-- Relic Bundle
						},
						coord = { 33.4, 78.3, MAP.EASTERN_PLAGUELANDS },
					}),
					i(15723),	-- Tea with Sugar
				},
			}),
			q(6144, {	-- The Call to Command
				sourceQuests = {
					6135,	-- Duskwing, Oh How I Hate Thee...
					6136,	-- The Corpulent One
				},
				qg = 11878,	-- Nathanos Blightcaller <Champion of the Banshee Queen>
				coord = { 22.3, 63.6, MAP.EASTERN_PLAGUELANDS },
				maps = { MAP.UNDERCITY },
				races = HORDE_ONLY,
				lvl = 56,
			}),
			q(5961, {	-- The Champion of the Banshee Queen
				qg = 10181,	-- Lady Sylvanas Windrunner <Banshee Queen>
				coord = { 57.8, 91.8, MAP.UNDERCITY },
				races = HORDE_ONLY,
				lvl = 54,
			}),
			q(6136, {	-- The Corpulent One
				qg = 11878,	-- Nathanos Blightcaller <Champion of the Banshee Queen>
				sourceQuest = 6133,	-- The Ranger Lord's Behest
				coord = { 22.3, 63.6, MAP.EASTERN_PLAGUELANDS },
				races = HORDE_ONLY,
				lvl = 56,
				groups = {
					objective(1, {	-- 0/1 Borelgore slain
						provider = { "n", 11896 },	-- Borelgore
					}),
					i(17002),	-- Ichor Spitter
					i(17003),	-- Skullstone Hammer
					i(17004),	-- Sarah's Guide
				},
			}),
			q(6145, {	-- The Crimson Courier
				sourceQuest = 6144,	-- The Call to Command
				qgs = {
					2425,	-- Varimathras
				},
				coord = { 56.2, 92.6, MAP.UNDERCITY },
				races = HORDE_ONLY,
				lvl = 56,
				groups = {
					objective(1, {	-- 0/1 The Grand Crusader's Command
						provider = { "i", 15868 },	-- The Grand Crusader's Command
						cr = 12337,	-- Crimson Courier
					}),
				},
			}),
			--[=[ Naxxramas patch, not in Forever yet
			q(9128, {	-- The Elemental Equation
				qg = 16116,	-- Archmage Angela Dosantos <Brotherhood of the Light>
				coord = { 71.7, 48.7, MAP.EASTERN_PLAGUELANDS },
				lvl = 55,
				groups = {
					objective(1, {	-- 0/30 Core of Elements
						cost = {{ "i", 22527, 30 }},	-- 30x Core of Elements
					}),
					i(22523),	-- Insignia of the Dawn
				},
			}),
			--]=]
			--[=[ Naxxramas patch, not in Forever yet
			q(9211, {	-- The Ice Guard
				qg = 16133,	-- Mataus the Wrathcaster <The Scarlet Crusade>
				coord = { 71.6, 48.6, MAP.EASTERN_PLAGUELANDS },
				cost = {
					{ "g", 300000 },	-- 30g
				},
				repeatable = true,
				lvl = 60,
				groups = {
					objective(1, {	-- 0/10 Insignia of the Crusade
						cost = {{ "i", 22524, 10 }},	-- 10x Insignia of the Crusade
					}),
					i(22636),	-- Ice Guard
				},
			}),
			--]=]
			q(6133, {	-- The Ranger Lord's Behest
				qg = 11878,	-- Nathanos Blightcaller <Champion of the Banshee Queen>
				coord = { 22.3, 63.6, MAP.EASTERN_PLAGUELANDS },
				races = HORDE_ONLY,
				lvl = 54,
				groups = {
					objective(1, {	-- 0/8 Pathstrider slain
						provider = { "n", 8565 },	-- Pathstrider
					}),
					objective(2, {	-- 0/8 Ranger slain
						provider = { "n", 8564 },	-- Ranger
					}),
					objective(3, {	-- 0/8 Woodsman slain
						provider = { "n", 8563 },	-- Woodsman
					}),
					objective(4, {	-- 0/1 Quel'Thalas Registry
						providers = {
							{ "i",  15847 },	-- Quel'Thalas Registry
							{ "o", 177747 },	-- Quel'Thalas Registry
						},
						coord = { 45.2, 12.9, MAP.EASTERN_PLAGUELANDS },
					}),
				},
			}),
			q(6148, {	-- The Scarlet Oracle, Demetria
				sourceQuest = 6147,	-- Return to Nathanos
				qg = 11878,	-- Nathanos Blightcaller <Champion of the Banshee Queen>
				coord = { 22.3, 63.6, MAP.EASTERN_PLAGUELANDS },
				races = HORDE_ONLY,
				lvl = 56,
				groups = {
					objective(1, {	-- 0/1 Demetria slain
						provider = { "n", 12339 },	-- Demetria <The Scarlet Oracle>
					}),
					i(16996),	-- Gorewood Bow
					i(16997),	-- Stormrager
					i(16998),	-- Sacred Protector
				},
			}),
			--[=[ Naxxramas patch, not in Forever yet
			q(9213, {	-- The Shadow Guard
				qg = 16133,	-- Mataus the Wrathcaster <The Scarlet Crusade>
				coord = { 71.6, 48.6, MAP.EASTERN_PLAGUELANDS },
				cost = {
					{ "g", 300000 },	-- 30g
				},
				repeatable = true,
				lvl = 60,
				groups = {
					objective(1, {	-- 0/10 Insignia of the Crusade
						cost = {{ "i", 22524, 10 }},	-- 10x Insignia of the Crusade
					}),
					i(22638),	-- Shadow Guard
				},
			}),
			--]=]
			--[=[ Naxxramas patch, not in Forever yet
			q(9141, {	-- They Call Me "The Rooster"
				qg = 16212,	-- Dispatch Commander Metz <The Argent Dawn>
				coord = { 71.3, 48.0, MAP.EASTERN_PLAGUELANDS },
				lvl = 55,
				groups = {
					objective(1, {	-- 0/1 Argent Dawn Valor Token
						cost = {{ "i", 12844, 1 }},	-- Argent Dawn Valor Token
					}),
					i(22568),	-- Sealed Craftsman's Writ
				},
			}),
			--]=]
			q(6022, {	-- To Kill With Purpose
				qg = 11878,	-- Nathanos Blightcaller <Champion of the Banshee Queen>
				coord = { 22.3, 63.6, MAP.EASTERN_PLAGUELANDS },
				races = HORDE_ONLY,
				lvl = 54,
				groups = {
					objective(1, {	-- 0/1 Coagulated Rot
						providers = {
							{ "i", 15448 },	-- Coagulated Rot
						},
						crs = {
							8526,	-- Dark Caster
							8531,	-- Gibbering Ghoul
							8541,	-- Hate Shrieker
							8525,	-- Scourge Warder
							8543,	-- Stitched Horror
							8538,	-- Unseen Servant
							12262,	-- Ziggurat Protector
						},
					}),
					i(15448, {	-- Coagulated Rot
						provider = { "i", 15454 },	-- Mortar and Pestle
						cost = { { "i", 15447, 7 } },	-- Living Rot
					}),
					i(15454),	-- Mortar and Pestle
					i(15447, {	-- Living Rot
						description = "PROTIP: Do NOT loot these until you have a couple of creatures killed nearby. The timer starts the second you pick it up.",
					}),
				},
			}),
			q(5248, {	-- Tormented By the Past
				sourceQuest = 5247,	-- Fragments of the Past
				qg = 10304,	-- Aurora Skycaller
				qi = 13347,	-- Crystal of Zin-Malor
				coord = { 46.4, 16.0, MAP.EASTERN_PLAGUELANDS },
				races = ALLIANCE_ONLY,
				lvl = 53,
			}),
			q(6042, {	-- Un-Life's Little Annoyances
				qg = 11878,	-- Nathanos Blightcaller <Champion of the Banshee Queen>
				coord = { 22.3, 63.6, MAP.EASTERN_PLAGUELANDS },
				races = HORDE_ONLY,
				lvl = 54,
				groups = {
					objective(1, {	-- 0/20 Noxious Plaguebat slain
						provider = { "n", 8601 },	-- Noxious Plaguebat
					}),
					objective(2, {	-- 0/20 Monstrous Plaguebat slain
						provider = { "n", 8602 },	-- Monstrous Plaguebat
					}),
				},
			}),
			q(5241, {	-- Uncle Carlin
				sourceQuest = 5149,	-- Pamela's Doll
				qg = 10926,	-- Pamela Redpath
				coord = { 31.1, 78.0, MAP.EASTERN_PLAGUELANDS },
				lvl = 50,
				isBreadcrumb = true,
			}),
			q(5181, {	-- Villains of Darrowshire
				sourceQuest = 5210,	-- Brother Carlin
				qg = 11063,	-- Carlin Redpath
				coord = { 71.6, 50.1, MAP.EASTERN_PLAGUELANDS },
				lvl = 50,
				groups = {
					objective(1, {	-- 0/1 Skull of Horgus
						providers = {
							{ "i",  12956 },	-- Skull of Horgus
							{ "o", 176208 },	-- Horgus' Skull
						},
						coord = { 44.3, 41.2, MAP.EASTERN_PLAGUELANDS },
					}),
					objective(2, {	-- 0/1 Shattered Sword of Marduk
						providers = {
							{ "i",  12957 },	-- Shattered Sword of Marduk
							{ "o", 176209 },	-- Shattered Sword of Marduk
						},
						coord = { 46.9, 55.5, MAP.EASTERN_PLAGUELANDS },
					}),
				},
			}),
			q(6041, {	-- When Smokey Sings, I Get Violent
				sourceQuest = 6026,	-- That's Asking A Lot
				qg = 11033,	-- Smokey LaRue
				coord = { 70.9, 48.4, MAP.EASTERN_PLAGUELANDS },
				lvl = 54,
				groups = {
					objective(1, {	-- 0/8 Scourge Structures Destroyed
						providers = {
							{ "i", 15736 },	-- Smokey's Special Compound
							{ "n", 12247 },	-- Scourge Structure
						},
					}),
					i(16992),	-- Smokey's Explosive Launcher
					i(16993),	-- Smokey's Fireshooter
					i(17523),	-- Smokey's Drape
					i(5951),	-- Moist Towelette
				},
			}),
			--[=[ Naxxramas patch, not in Forever yet
			q(9165, {	-- Writ of Safe Passage
				description = "Twice per day, Guard Didier starts a caravan westward. Simply protect him and the mules, but if any of them die, it's over. After the caravan arrives at its destination, he will offer this quest.",
				qg = 16226,	-- Guard Didier <Brotherhood of the Light>
				coord = { 70.3, 48.4, MAP.EASTERN_PLAGUELANDS },
				repeatable = true,
				lvl = 55,
				groups = {
					objective(1, {	-- Writ of Safe Passage Signed
						provider = { "i", 22593 },	-- Writ of Safe Passage
					}),
					i(22524),	-- Insignia of the Crusade
					i(22523),	-- Insignia of the Dawn
				},
			}),
			--]=]
			q(6021, {	-- Zaeldarr the Outcast
				qg = 11038,	-- Caretaker Alen <The Argent Dawn>
				coord = { 69.8, 53.7, MAP.EASTERN_PLAGUELANDS },
				lvl = 50,
				groups = {
					objective(1, {	-- 0/1 Zaeldarr's Head
						provider = { "i", 15785 },	-- Zaeldarr's Head
						coord = { 23.2, 72.9, MAP.EASTERN_PLAGUELANDS },
						cr = 12250,	-- Zaeldarr the Outcast
					}),
				},
			}),
		}),
		n(RARES, {
			n(10819, {	-- Baron Bloodbane
				coords = {
					{ 32.4, 20.1, MAP.EASTERN_PLAGUELANDS },
					{ 33.6, 18.8, MAP.EASTERN_PLAGUELANDS },
					{ 34.0, 21.6, MAP.EASTERN_PLAGUELANDS },
					{ 34.4, 17.8, MAP.EASTERN_PLAGUELANDS },
					{ 35.0, 18.6, MAP.EASTERN_PLAGUELANDS },
				},
				groups = {
					i(284100, {	-- Horseman's Unyielding Shroud
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(10818, {	-- Death Knight Soulbearer
				coords = {
					{ 32.6, 19.8, MAP.EASTERN_PLAGUELANDS },
					{ 33.6, 20.5, MAP.EASTERN_PLAGUELANDS },
					{ 34.4, 17.8, MAP.EASTERN_PLAGUELANDS },
					{ 34.4, 22.8, MAP.EASTERN_PLAGUELANDS },
					{ 35.2, 20.0, MAP.EASTERN_PLAGUELANDS },
				},
				groups = {
					i(284102, {	-- Signet of the Soulless Rider
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(10824, {	-- Death-Hunter Hawkspear [CATA+] / Ranger Lord Hawkspear
				coord = { 46.4, 10.6, MAP.EASTERN_PLAGUELANDS },
				groups = {
					i(284157, {	-- Ranger Lord's Longsword
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(10827, {	-- Deathspeaker Selendre <Cult of the Damned>
				coords = {
					{ 35.6, 40.5, MAP.EASTERN_PLAGUELANDS },
					{ 72.9, 32.2, MAP.EASTERN_PLAGUELANDS },
					{ 75.6, 37.8, MAP.EASTERN_PLAGUELANDS },
				},
				groups = {
					i(284104, {	-- Cultist's Cuffs
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(10817, {	-- Duggan Wildhammer
				coords = {
					{ 42.8, 53.1, MAP.EASTERN_PLAGUELANDS },
					{ 36.0, 59.1, MAP.EASTERN_PLAGUELANDS },
					{ 27.9, 71.0, MAP.EASTERN_PLAGUELANDS },
					{ 21.6, 76.0, MAP.EASTERN_PLAGUELANDS },
					{ 16.2, 54.2, MAP.EASTERN_PLAGUELANDS },
					{ 12.6, 67.5, MAP.EASTERN_PLAGUELANDS },
				},
				races = HORDE_ONLY,
				groups = {
					i(284105, {	-- Wildhammer Soldier's Spaulders
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(10820, {	-- Duke Ragereaver
				coords = {
					{ 33.2, 19.2, MAP.EASTERN_PLAGUELANDS },
					{ 34.2, 21.6, MAP.EASTERN_PLAGUELANDS },
					{ 34.4, 17.8, MAP.EASTERN_PLAGUELANDS },
					{ 36.0, 23.2, MAP.EASTERN_PLAGUELANDS },
					{ 40.6, 20.2, MAP.EASTERN_PLAGUELANDS },
				},
				groups = {
					i(284101, {	-- Blade of Senseless Slaughter
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(10825, {	-- Gish the Unmoving
				coords = {
					{ 44.8, 35.7, MAP.EASTERN_PLAGUELANDS },
					{ 46.6, 36.4, MAP.EASTERN_PLAGUELANDS },
					{ 47.7, 41.8, MAP.EASTERN_PLAGUELANDS },
					{ 49.6, 44.7, MAP.EASTERN_PLAGUELANDS },
					{ 55.0, 46.3, MAP.EASTERN_PLAGUELANDS },
					{ 58.6, 47.5, MAP.EASTERN_PLAGUELANDS },
					{ 63.7, 47.4, MAP.EASTERN_PLAGUELANDS },
				},
				groups = {
					i(284154, {	-- Unmovable Sabatons
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(10821, {	-- Hed'mush the Rotting
				coords = {
					{ 48.4, 19.1, MAP.EASTERN_PLAGUELANDS },
					{ 59.0, 41.4, MAP.EASTERN_PLAGUELANDS },
					{ 33.4, 63.4, MAP.EASTERN_PLAGUELANDS },
				},
				groups = {
					i(284161, {	-- Treads of Rotting Flesh
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(10828, {	-- Lynnia Abbendis <The Fallen Hope> [CATA+] / High General Abbendis
				coords = {
					{ 70.9, 73.3, MAP.EASTERN_PLAGUELANDS },
					{ 77.9, 74.2, MAP.EASTERN_PLAGUELANDS },
				},
				groups = {
					i(284164, {	-- Scarlet Hearthstone (TOY!)
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(10826, {	-- Lord Darkscythe
				coords = {
					{ 21.7, 26.3, MAP.EASTERN_PLAGUELANDS },
					{ 29.8, 18.6, MAP.EASTERN_PLAGUELANDS },
					{ 33.6, 20.5, MAP.EASTERN_PLAGUELANDS },
					{ 37.6, 22.2, MAP.EASTERN_PLAGUELANDS },
					{ 34.3, 29.0, MAP.EASTERN_PLAGUELANDS },
				},
				groups = {
					i(16039),	-- Ta'Kierthan Songblade
				},
			}),
			--[=[ Naxxramas patch, not in Forever yet
			n(16184, {	-- Nerubian Overseer
				isBounty = true,
				coords = {
					{ 5.0, 35.5, MAP.EASTERN_PLAGUELANDS },
					{ 7.0, 30.3, MAP.EASTERN_PLAGUELANDS },
					{ 12.0, 25.6, MAP.EASTERN_PLAGUELANDS },
					{ 16.5, 24.7, MAP.EASTERN_PLAGUELANDS },
				},
			}),
			--]=]
			n(10822, {	-- Warlord Thresh'jin
				coords = {
					{ 57.4, 15.9, MAP.EASTERN_PLAGUELANDS },
					{ 60.3, 15.0, MAP.EASTERN_PLAGUELANDS },
					{ 62.1, 14.0, MAP.EASTERN_PLAGUELANDS },
					{ 63.5, 7.9, MAP.EASTERN_PLAGUELANDS },
				},
				groups = {
					i(284158, {	-- Mossflayer Warlord's Girdle
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(10823, {	-- Zul'Brin Warpbranch
				coords = {
					{ 59.7, 15.3, MAP.EASTERN_PLAGUELANDS },
					{ 60.8, 11.0, MAP.EASTERN_PLAGUELANDS },
					{ 63.7, 13.1, MAP.EASTERN_PLAGUELANDS },
					{ 63.7, 8.3, MAP.EASTERN_PLAGUELANDS },
				},
				groups = {
					i(284162, {	-- Mossflayer Witchdoctor's Robe
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
		}),
		--[=[ Naxxramas patch, not in Forever yet
		n(REWARDS, {
			description = "These are rewarded from multiple quests in the zone. Refer to the individual item tooltips for more information.",
			groups = {
				CRAFTSMANS_WRIT_QUEST(9188, 22609, { "i", 14104, 6 }),	-- Craftsman's Writ - Brightcloth Pants
				CRAFTSMANS_WRIT_QUEST(9178, 22600, { "i", 12643, 120 }),	-- Craftsman's Writ - Dense Weightstone
				CRAFTSMANS_WRIT_QUEST(9203, 22621, { "i", 13506, 1 }),	-- Craftsman's Writ - Flask of Petrification
				CRAFTSMANS_WRIT_QUEST(9197, 22615, { "i", 10725, 4 }),	-- Craftsman's Writ - Gnomish Battle Chicken
				CRAFTSMANS_WRIT_QUEST(9195, 22613, { "i", 10646, 20 }),	-- Craftsman's Writ - Goblin Sapper Charge
				CRAFTSMANS_WRIT_QUEST(9201, 22620, { "i", 13461, 15 }),	-- Craftsman's Writ - Greater Arcane Protection Potion
				CRAFTSMANS_WRIT_QUEST(9182, 22603, { "i", 12775, 3 }),	-- Craftsman's Writ - Huge Thorium Battleaxe
				CRAFTSMANS_WRIT_QUEST(9179, 22601, { "i", 12422, 3 }),	-- Craftsman's Writ - Imperial Plate Chest
				CRAFTSMANS_WRIT_QUEST(9206, 22624, { "i", 13757, 30 }),	-- Craftsman's Writ - Lightning Eel
				CRAFTSMANS_WRIT_QUEST(9202, 22618, { "i", 13446, 20 }),	-- Craftsman's Writ - Major Healing Potion
				CRAFTSMANS_WRIT_QUEST(9200, 22617, { "i", 13444, 10 }),	-- Craftsman's Writ - Major Mana Potion
				CRAFTSMANS_WRIT_QUEST(9205, 22623, { "i", 13890, 30 }),	-- Craftsman's Writ - Plated Armorfish
				CRAFTSMANS_WRIT_QUEST(9183, 22604, { "i", 12417, 3 }),	-- Craftsman's Writ - Radiant Circlet
				CRAFTSMANS_WRIT_QUEST(9185, 22606, { "i", 15564, 25 }),	-- Craftsman's Writ - Rugged Armor Kit
				CRAFTSMANS_WRIT_QUEST(9191, 22611, { "i", 14046, 8 }),	-- Craftsman's Writ - Runecloth Bag
				CRAFTSMANS_WRIT_QUEST(9190, 22610, { "i", 13864, 8 }),	-- Craftsman's Writ - Runecloth Boots
				CRAFTSMANS_WRIT_QUEST(9194, 22612, { "i", 13858, 8 }),	-- Craftsman's Writ - Runecloth Robe
				CRAFTSMANS_WRIT_QUEST(9187, 22608, { "i", 15095, 4 }),	-- Craftsman's Writ - Runic Leather Pants
				CRAFTSMANS_WRIT_QUEST(9204, 22622, { "i", 13422, 40 }),	-- Craftsman's Writ - Stonescale Eel
				CRAFTSMANS_WRIT_QUEST(9196, 22614, { "i", 15993, 20 }),	-- Craftsman's Writ - Thorium Grenade
				CRAFTSMANS_WRIT_QUEST(9198, 22616, { "i", 16000, 14 }),	-- Craftsman's Writ - Thorium Tube
				CRAFTSMANS_WRIT_QUEST(9181, 22602, { "i", 12792, 3 }),	-- Craftsman's Writ - Volcanic Hammer
				CRAFTSMANS_WRIT_QUEST(9186, 22607, { "i", 15088, 9 }),	-- Craftsman's Writ - Wicked Leather Belt
				CRAFTSMANS_WRIT_QUEST(9184, 22605, { "i", 15086, 10 }),	-- Craftsman's Writ - Wicked Leather Headband
				i(22568, {	-- Sealed Craftsman's Writ
					i(22609),	-- Craftsman's Writ - Brightcloth Pants
					i(22600),	-- Craftsman's Writ - Dense Weightstone
					i(22621),	-- Craftsman's Writ - Flask of Petrification
					i(22615),	-- Craftsman's Writ - Gnomish Battle Chicken
					i(22613),	-- Craftsman's Writ - Goblin Sapper Charge
					i(22620),	-- Craftsman's Writ - Greater Arcane Protection Potion
					i(22603),	-- Craftsman's Writ - Huge Thorium Battleaxe
					i(22601),	-- Craftsman's Writ - Imperial Plate Chest
					i(22624),	-- Craftsman's Writ - Lightning Eel
					i(22618),	-- Craftsman's Writ - Major Healing Potion
					i(22617),	-- Craftsman's Writ - Major Mana Potion
					i(22623),	-- Craftsman's Writ - Plated Armorfish
					i(22604),	-- Craftsman's Writ - Radiant Circlet
					i(22606),	-- Craftsman's Writ - Rugged Armor Kit
					i(22611),	-- Craftsman's Writ - Runecloth Bag
					i(22610),	-- Craftsman's Writ - Runecloth Boots
					i(22612),	-- Craftsman's Writ - Runecloth Robe
					i(22608),	-- Craftsman's Writ - Runic Leather Pants
					i(22622),	-- Craftsman's Writ - Stonescale Eel
					i(22614),	-- Craftsman's Writ - Thorium Grenade
					i(22616),	-- Craftsman's Writ - Thorium Tube
					i(22602),	-- Craftsman's Writ - Volcanic Hammer
					i(22607),	-- Craftsman's Writ - Wicked Leather Belt
					i(22605),	-- Craftsman's Writ - Wicked Leather Headband
				}),
			},
		}),
		--]=]
		n(TREASURES, {
			o(176213, {	-- Blood of Heroes
				description = "This item can be found sporatically on the ground in the Plaguelands.",
				coords = {
					-- Plaguewood
					{ 29.4, 19.5, MAP.EASTERN_PLAGUELANDS },
					{ 33.3, 20.3, MAP.EASTERN_PLAGUELANDS },
					{ 28.6, 25.6, MAP.EASTERN_PLAGUELANDS },
					{ 33.0, 24.2, MAP.EASTERN_PLAGUELANDS },
					{ 31.4, 30.5, MAP.EASTERN_PLAGUELANDS },
					{ 33.4, 28.7, MAP.EASTERN_PLAGUELANDS },
					{ 38.8, 25.8, MAP.EASTERN_PLAGUELANDS },
					{ 42.5, 28.2, MAP.EASTERN_PLAGUELANDS },

					-- Blackwood Lake
					{ 41.1, 33.0, MAP.EASTERN_PLAGUELANDS },
					{ 43.6, 37.2, MAP.EASTERN_PLAGUELANDS },
					{ 46.5, 41.9, MAP.EASTERN_PLAGUELANDS },

					-- Light's Hope
					{ 57.8, 44.0, MAP.EASTERN_PLAGUELANDS },
					{ 64.8, 42.2, MAP.EASTERN_PLAGUELANDS },
					{ 66.9, 41.9, MAP.EASTERN_PLAGUELANDS },
					{ 66.4, 46.0, MAP.EASTERN_PLAGUELANDS },
					{ 65.6, 49.1, MAP.EASTERN_PLAGUELANDS },
					{ 69.0, 48.0, MAP.EASTERN_PLAGUELANDS },
					{ 70.8, 49.9, MAP.EASTERN_PLAGUELANDS },
					{ 69.2, 56.8, MAP.EASTERN_PLAGUELANDS },

					-- Tirion's House
					{ 4.7, 41.9, MAP.EASTERN_PLAGUELANDS },
					{ 5.6, 45.2, MAP.EASTERN_PLAGUELANDS },
					{ 11.1, 54.5, MAP.EASTERN_PLAGUELANDS },
					{ 16.3, 51.1, MAP.EASTERN_PLAGUELANDS },
					{ 16.8, 56.5, MAP.EASTERN_PLAGUELANDS },

					-- Crypt
					{ 18.2, 72.8, MAP.EASTERN_PLAGUELANDS },
					{ 20.2, 75.6, MAP.EASTERN_PLAGUELANDS },
					{ 24.3, 73.6, MAP.EASTERN_PLAGUELANDS },

					-- Nathanos's House
					{ 26.7, 62.8, MAP.EASTERN_PLAGUELANDS },
					{ 22.9, 53.8, MAP.EASTERN_PLAGUELANDS },
					{ 26.2, 55.2, MAP.EASTERN_PLAGUELANDS },
					{ 22.4, 58.8, MAP.EASTERN_PLAGUELANDS },
					{ 22.0, 59.7, MAP.EASTERN_PLAGUELANDS },
					{ 21.7, 63.5, MAP.EASTERN_PLAGUELANDS },
					{ 22.7, 64.2, MAP.EASTERN_PLAGUELANDS },
					{ 27.1, 60.2, MAP.EASTERN_PLAGUELANDS },
					{ 29.2, 57.3, MAP.EASTERN_PLAGUELANDS },
					{ 24.6, 67.2, MAP.EASTERN_PLAGUELANDS },
					{ 31.7, 55.4, MAP.EASTERN_PLAGUELANDS },
					{ 32.2, 57.9, MAP.EASTERN_PLAGUELANDS },
					{ 31.6, 59.8, MAP.EASTERN_PLAGUELANDS },
					{ 30.7, 64.5, MAP.EASTERN_PLAGUELANDS },
					{ 20.4, 65.5, MAP.EASTERN_PLAGUELANDS },
					{ 28.9, 68.4, MAP.EASTERN_PLAGUELANDS },

					-- Mushroom Kingdom
					{ 34.3, 41.2, MAP.EASTERN_PLAGUELANDS },
					{ 33.0, 44.8, MAP.EASTERN_PLAGUELANDS },

					-- The Infectis Scar
					{ 35.7, 55.4, MAP.EASTERN_PLAGUELANDS },
					{ 40.0, 53.8, MAP.EASTERN_PLAGUELANDS },
					{ 48.3, 49.1, MAP.EASTERN_PLAGUELANDS },
					{ 35.7, 68.0, MAP.EASTERN_PLAGUELANDS },
					{ 36.6, 64.4, MAP.EASTERN_PLAGUELANDS },
					{ 42.4, 56.7, MAP.EASTERN_PLAGUELANDS },
					{ 39.9, 60.0, MAP.EASTERN_PLAGUELANDS },
					{ 40.2, 63.6, MAP.EASTERN_PLAGUELANDS },
					{ 41.5, 68.3, MAP.EASTERN_PLAGUELANDS },
					{ 43.8, 65.8, MAP.EASTERN_PLAGUELANDS },
					{ 45.0, 59.5, MAP.EASTERN_PLAGUELANDS },
					{ 48.9, 53.8, MAP.EASTERN_PLAGUELANDS },
					{ 51.7, 52.2, MAP.EASTERN_PLAGUELANDS },
					{ 51.0, 54.7, MAP.EASTERN_PLAGUELANDS },
					{ 52.2, 57.0, MAP.EASTERN_PLAGUELANDS },
					{ 50.1, 61.1, MAP.EASTERN_PLAGUELANDS },
					{ 54.0, 59.4, MAP.EASTERN_PLAGUELANDS },
					{ 55.6, 57.2, MAP.EASTERN_PLAGUELANDS },
					{ 59.2, 56.4, MAP.EASTERN_PLAGUELANDS },

					-- Lake Mereldar
					{ 49.2, 64.7, MAP.EASTERN_PLAGUELANDS },
					{ 50.4, 64.8, MAP.EASTERN_PLAGUELANDS },
					{ 51.9, 64.7, MAP.EASTERN_PLAGUELANDS },
					{ 51.6, 69.0, MAP.EASTERN_PLAGUELANDS },
					{ 49.7, 70.0, MAP.EASTERN_PLAGUELANDS },
					{ 51.6, 69.0, MAP.EASTERN_PLAGUELANDS },
					{ 56.6, 69.2, MAP.EASTERN_PLAGUELANDS },

					-- Tyr's Hand
					{ 59.7, 59.8, MAP.EASTERN_PLAGUELANDS },
					{ 62.0, 58.8, MAP.EASTERN_PLAGUELANDS },
					{ 64.4, 59.1, MAP.EASTERN_PLAGUELANDS },
					{ 67.3, 61.5, MAP.EASTERN_PLAGUELANDS },
					{ 60.4, 60.6, MAP.EASTERN_PLAGUELANDS },
					{ 59.8, 63.4, MAP.EASTERN_PLAGUELANDS },
					{ 60.1, 66.9, MAP.EASTERN_PLAGUELANDS },
					{ 60.3, 68.8, MAP.EASTERN_PLAGUELANDS },
					{ 60.4, 71.4, MAP.EASTERN_PLAGUELANDS },
					{ 61.9, 69.0, MAP.EASTERN_PLAGUELANDS },
					{ 62.3, 64.0, MAP.EASTERN_PLAGUELANDS },
					{ 64.6, 65.5, MAP.EASTERN_PLAGUELANDS },
					{ 63.4, 66.9, MAP.EASTERN_PLAGUELANDS },
					{ 66.8, 66.6, MAP.EASTERN_PLAGUELANDS },
					{ 64.3, 70.2, MAP.EASTERN_PLAGUELANDS },
					{ 65.0, 71.7, MAP.EASTERN_PLAGUELANDS },
					{ 65.7, 71.4, MAP.EASTERN_PLAGUELANDS },
				},
				groups = {
					i(12938),	-- Blood of Heroes
				},
			}),
			o(463207, {	-- Book
				coord = { 71.8, 48.3, MAP.EASTERN_PLAGUELANDS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = {
					i(228135),	-- A Study of the Light
				},
			}),
			o(463212, {	-- Book
				coord = { 26.4, 15.1, MAP.EASTERN_PLAGUELANDS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = {
					i(228140),	-- Scourge: Undead Menace or Misunderstood?
				},
			}),
			o(463208, {	-- Book
				coord = { 47.2, 42.3, MAP.EASTERN_PLAGUELANDS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = {
					i(228138),	-- The Knight and the Lady
				},
			}),
			o(176116, {	-- Pamela's Doll's Head
				sourceQuests = {
					5149,	-- Pamela's Doll
				},
				coords = {
					{ 34.0, 77.4, MAP.EASTERN_PLAGUELANDS },
					{ 32.6, 79.5, MAP.EASTERN_PLAGUELANDS },
					{ 34.0, 79.5, MAP.EASTERN_PLAGUELANDS },
				},
				groups = { i(12886) },	-- Pamela's Doll's Head (QI!)
			}),
			o(176142, {	-- Pamela's Doll's Left Side
				sourceQuests = {
					5149,	-- Pamela's Doll
				},
				coords = {
					{ 32.7, 79.2, MAP.EASTERN_PLAGUELANDS },
					{ 25.0, 77.4, MAP.EASTERN_PLAGUELANDS },
					{ 34.0, 79.7, MAP.EASTERN_PLAGUELANDS },
				},
				groups = { i(12887) },	-- Pamela's Doll's Left Side (QI!)
			}),
			o(176143, {	-- Pamela's Doll's Right Side
				sourceQuests = {
					5149,	-- Pamela's Doll
				},
				coords = {
					{ 33.1, 79.7, MAP.EASTERN_PLAGUELANDS },
					{ 33.9, 79.5, MAP.EASTERN_PLAGUELANDS },
					{ 34.0, 77.3, MAP.EASTERN_PLAGUELANDS },
				},
				groups = { i(12888) },	-- Pamela's Doll's Right Side (QI!)
			}),
		}),
		n(VENDORS, {
			n(12384, {	-- Agustus the Touched
				description = "Vendor will not sell anything until you complete his quest.",
				sourceQuests = {
					6164,	-- Augustus' Receipt Book
				},
				coord = { 11.3, 26.5, MAP.EASTERN_PLAGUELANDS },
				sym = {
					SymSelector.select("VENDOR_FOOD_MUSHROOM"),	-- Mushroom
					{ "pop" },
				},
				groups = {
					i(15902, {	-- A Crazy Grab Bag
						description = "Contains a random green item. In later expansions due to gold inflation, this might not be a bad purchase, but if you're trying to buy it before say Legion, don't bother.",
						cost = { { "g", 80000 } },	-- 8g
						isLimited = true,
					}),
				},
			}),
			n(11038, {	-- Caretaker Alen <The Argent Dawn>
				coords = {
					{ 69.8, 53.6, MAP.EASTERN_PLAGUELANDS },
					{ 79.4, 63.8, MAP.EASTERN_PLAGUELANDS },
				},
				sym = {{ "select", "itemID",
					3137,	-- Deadly Throwing Axe
					15326,	-- Gleaming Throwing Axe
					3108,	-- Heavy Throwing Dagger
					3107,	-- Keen Throwing Knife
					3135,	-- Sharp Throwing Axe
					15327,	-- Wicked Throwing Dagger
				}},
			}),
			n(240604, {	-- Carrie Hearthfire <Head Chef>
				coord = { 95.2, 78.4, MAP.EASTERN_PLAGUELANDS },
				sym = {{ "select", "itemID",
					21219,	-- Recipe: Sagefish Delight (RECIPE!)
					21099,	-- Recipe: Smoked Sagefish (RECIPE!)
				}},
			}),
			n(12941, {	-- Jase Farlane <Trade Supplies>
				coord = { 70.9, 48.1, MAP.EASTERN_PLAGUELANDS },
				groups = {
					i(15756, {	-- Pattern: Runic Leather Headband (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(11536, {	-- Quartermaster Miranda Breechlock <The Argent Crusade>
				coord = { 71.8, 50.2, MAP.EASTERN_PLAGUELANDS },
				groups = bubbleDownClassicRep(FACTION_ARGENT_DAWN, {
					{	-- Neutral
					},
					{	-- Friendly
						i(13724),	-- Enriched Manna Biscuit
					},
					{	-- Honored
						i(19446),	-- Formula: Enchant Bracer - Mana Regeneration (RECIPE!)
						i(19216),	-- Pattern: Argent Boots (RECIPE!)
						i(19203),	-- Plans: Girdle of the Dawn (RECIPE!)
						i(19442),	-- Recipe: Powerful Anti-Venom (RECIPE!)
						i(19328),	-- Pattern: Dawn Treaders (RECIPE!)
						i(13482),	-- Recipe: Transmute Air to Fire (RECIPE!)
						i(22014, {	-- Hallowed Brazier
							cost = { { "g", 1500000 } },	-- 150g
						}),

					},
					{	-- Revered
						i(18171, {	-- Arcane Mantle of the Dawn
							description = "You must have first completed 'Mantles of the Dawn' in order to purchase this.",
							sourceQuests = {
								5504,	-- Mantles of the Dawn
								5507,	-- Mantles of the Dawn
								5513,	-- Mantles of the Dawn
							},
						}),
						i(18169, {	-- Flame Mantle of the Dawn
							description = "You must have first completed 'Mantles of the Dawn' in order to purchase this.",
							sourceQuests = {
								5504,	-- Mantles of the Dawn
								5507,	-- Mantles of the Dawn
								5513,	-- Mantles of the Dawn
							},
						}),
						i(18170, {	-- Frost Mantle of the Dawn
							description = "You must have first completed 'Mantles of the Dawn' in order to purchase this.",
							sourceQuests = {
								5504,	-- Mantles of the Dawn
								5507,	-- Mantles of the Dawn
								5513,	-- Mantles of the Dawn
							},
						}),
						i(18172, {	-- Nature Mantle of the Dawn
							description = "You must have first completed 'Mantles of the Dawn' in order to purchase this.",
							sourceQuests = {
								5504,	-- Mantles of the Dawn
								5507,	-- Mantles of the Dawn
								5513,	-- Mantles of the Dawn
							},
						}),
						i(18173, {	-- Shadow Mantle of the Dawn
							description = "You must have first completed 'Mantles of the Dawn' in order to purchase this.",
							sourceQuests = {
								5504,	-- Mantles of the Dawn
								5507,	-- Mantles of the Dawn
								5513,	-- Mantles of the Dawn
							},
						}),
						i(19447),	-- Formula: Enchant Bracer - Healing (RECIPE!)
						i(19217),	-- Pattern: Argent Shoulders (RECIPE!)
						i(19329),	-- Pattern: Golden Mantle of the Dawn (RECIPE!)
						i(19205),	-- Plans: Gloves of the Dawn (RECIPE!)
						i(13810),	-- Blessed Sunfruit
						i(13813),	-- Blessed Sunfruit Juice
					},
					{	-- Exalted
						i(18182, {	-- Chromatic Mantle of the Dawn
							description = "You must have first completed 'Chromatic Mantle of the Dawn' in order to purchase this.",
							sourceQuests = {
								5517,	-- Chromatic Mantle of the Dawn
								5521,	-- Chromatic Mantle of the Dawn
								5524,	-- Chromatic Mantle of the Dawn
							},
						}),
					},
				}),
			}),
		}),
		n(ZONE_DROPS, {
			--i(22526),	-- Bone Fragments (Naxxramas patch, not in Forever yet)
			i(12843, {	-- Corruptor's Scourgestone / Inert Corruptor's Scourgestone
				description = "Can drop from any Undead creature in the Plaguelands and associated dungeons so long as you are equipped with one of the Argent Dawn trinkets.",
			}),
			i(12841, {	-- Invader's Scourgestone / Inert Invader's Scourgestone
				description = "Can drop from any Undead creature in the Plaguelands and associated dungeons so long as you are equipped with one of the Argent Dawn trinkets.",
			}),
			i(12840, {	-- Minion's Scourgestone / Inert Minion's Scourgestone
				description = "Can drop from weak Undead creature in the Plaguelands and associated dungeons so long as you are equipped with one of the Argent Dawn trinkets.",
			}),
			i(16242, {	-- Formula: Enchant Chest - Major Intellect (RECIPE!)
				cr = 9452,	-- Scarlet Enchanter
			}),
			i(16222, {	-- Formula: Enchant Shield - Superior Spirit (RECIPE!)
				cr = 9447,	-- Scarlet Warder
			}),
			i(18512, {	-- Larval Acid
				crs = {
					8605,	-- Carrion Devourer
					8603,	-- Carrion Grub
				},
			}),
			i(20768, {	-- Oozing Bag
				crs = {
					8603,	-- Carrion Grub
					8605,	-- Carrion Devourer
				},
				groups = {
					i(20769),	-- Disgusting Oozeling (PET!)
				},
			}),
			i(252934, {	-- Pattern: Charged Scorpid Leggings (RECIPE!)
				cr = 11291,	-- Unliving Mossflayer
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(254130, {	-- Pattern: Ghostweave Boots (RECIPE!)
				cr = 8520,	-- Plague Ravager
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(14477, {	-- Pattern: Ghostweave Gloves (RECIPE!)
				cr = 8538,	-- Unseen Servant
			}),
			i(14480, {	-- Pattern: Ghostweave Vest (RECIPE!)
				cr = 8538,	-- Unseen Servant
			}),
			i(252935, {	-- Pattern: Supple Scorpid Sabatons (RECIPE!)
				cr = 8597,	-- Plaguehound
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(252885, {	-- Pattern: Tooled Leather Bracers (RECIPE!)
				cr = 8534,	-- Putrid Gargoyle
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(252884, {	-- Pattern: Wicked Leather Shoulders (RECIPE!)
				cr = 8523,	-- Scourge Soldier
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(14485, {	-- Pattern: Wizardweave Leggings (RECIPE!)
				cr = 8551,	-- Dark Summoner
			}),
			i(14500, {	-- Pattern: Wizardweave Robe (RECIPE!)
				cr = 8526,	-- Dark Caster
			}),
			i(14505, {	-- Pattern: Wizardweave Turban (RECIPE!)
				cr = 8526,	-- Dark Caster
			}),
			i(251444, {	-- Plans: Blessed Plate Belt (RECIPE!)
				cr = 8600,	-- Plaguebat
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(250175, {	-- Recipe: Bat Hachee (RECIPE!)
				cr = 8602,	-- Monstrous Plaguebat
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(13479, {	-- Recipe: Elixir of the Sages (RECIPE!)
				crs = {
					9451,	-- Scarlet Archmage
					9449,	-- Scarlet Cleric
					9450,	-- Scarlet Curate
					9452,	-- Scarlet Enchanter
				},
			}),
			i(13499, {	-- Recipe: Greater Shadow Protection Potion (RECIPE!)
				coords = {
					{ 35.2, 41.4, MAP.EASTERN_PLAGUELANDS },
					{ 59.4, 32.1, MAP.EASTERN_PLAGUELANDS },
					{ 73.6, 35.8, MAP.EASTERN_PLAGUELANDS },
				},
				crs = {
					8546,	-- Dark Adept <Cult of the Damned>
					8550,	-- Shadowmage <Cult of the Damned>
				},
			}),
			i(12811, {	-- Righteous Orb
				description = "Can drop from any Scarlet Crusade member in Stratholme in addition to the Scarlet Oracle and the Crimson Elite in the Plaguelands.",
				cr = 12339,	-- Demetria <The Scarlet Oracle>
			}),
			i(264227, {	-- Schematic: EZ-Thro Dark Bomb (RECIPE!)
				cr = 8545,	-- Abomination
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(264226, {	-- Schematic: EZ-Thro Thorium Grenade (RECIPE!)
				cr = 8527,	-- Scourge Guard
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(16056, {	-- Schematic: Flawless Arcanite Rifle (RECIPE!)
				description = "Can kill Mossflayer Scout and Mossflayer Cannibal to get Shadowhunters.",
				coords = {
					{ 63.9, 9.9, MAP.EASTERN_PLAGUELANDS },
					{ 60.3, 14.8, MAP.EASTERN_PLAGUELANDS },
					{ 57.2, 16.6, MAP.EASTERN_PLAGUELANDS },
				},
				cr = 8561,	-- Mossflayer Shadowhunter
			}),
		}),
	},
});
