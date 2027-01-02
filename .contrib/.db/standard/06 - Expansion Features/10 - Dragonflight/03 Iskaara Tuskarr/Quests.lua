-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local RUNS_AROUND_ISKAARA_DESCRIPTION = createLocalizationString({
	readable = "Runs around Iskaara.",
	constant = "RUNS_AROUND_ISKAARA_DESCRIPTION",
	export = true,
	text = {
		en = "Runs around Iskaara.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在伊斯卡拉周围奔跑。",
		-- TODO: tw = "",
	},
});
local CLICK_THE_SPELL_THAT_APPEARS_ON_YOUR_SCREEN_DESCRIPTION = createLocalizationString({
	readable = "Click the spell that appears on your screen to combine the fishing pole and the toy.",
	constant = "CLICK_THE_SPELL_THAT_APPEARS_ON_YOUR_SCREEN_DESCRIPTION",
	export = true,
	text = {
		en = "Click the spell that appears on your screen to combine the fishing pole and the toy.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "点击屏幕上出现的法术，将鱼竿和玩具组合在一起。",
		-- TODO: tw = "",
	},
});
local AUTOMATICALLY_GIVEN_AFTER_THE_PREVIOUS_QUEST_DESCRIPTION = createLocalizationString({
	readable = "Automatically given after the previous quest.",
	constant = "AUTOMATICALLY_GIVEN_AFTER_THE_PREVIOUS_QUEST_DESCRIPTION",
	export = true,
	text = {
		en = "Automatically given after the previous quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "完成上一个任务后自动给予。",
		-- TODO: tw = "",
	},
});

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.DF, {
	header(HEADERS.Faction, FACTION_ISKAARA_TUSKARR, {
		n(RENOWN, {
			n(QUESTS, bubbleDownRep(FACTION_ISKAARA_TUSKARR, {
				{		-- RENOWN 1 --
					q(72435, {	-- Orientation: Iskaara
						provider = { "n", 193006 },	-- Murik
						coord = { 13.1, 49.3, THE_AZURE_SPAN },
					}),
				}, {	-- RENOWN 2 --
					q(70936, {	-- Stolen Tuskarr Totems
						provider = { "n", 186448 },	-- Elder Poa
						coord = { 12.4, 49.3, THE_AZURE_SPAN },
					}),
					q(72279, {	-- Dragon Isles Supplies
						provider = { "n", 193006 },	-- Murik
						coord = { 13.1, 49.3, THE_AZURE_SPAN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198866),	-- Small Iskaaran Supply Pack
						},
					}),
					------ BoP Sacred Tuskarr Totem ------
					q(70926, {	-- Stolen Totems
						sourceQuests = { 70936 },	-- Stolen Tuskarr Totems
						provider = { "n", 186448 },	-- Elder Poa
						coord = { 12.4, 49.3, THE_AZURE_SPAN },
						maxReputation = { FACTION_ISKAARA_TUSKARR, 30 },
						repeatable = true,
						groups = {
							objective(1, {	-- 0/1 Sacred Tuskarr Totem
								cost = {{ "i", 200071, 1 }},	-- Sacred Tuskarr Totem
							}),
						},
					}),
					q(70927, {	-- More Stolen Totems
						sourceQuests = { 70936 },	-- Stolen Tuskarr Totems
						provider = { "n", 186448 },	-- Elder Poa
						coord = { 12.4, 49.3, THE_AZURE_SPAN },
						maxReputation = { FACTION_ISKAARA_TUSKARR, 30 },
						repeatable = true,
						groups = {
							objective(1, {	-- 0/5 Sacred Tuskarr Totem
								cost = {{ "i", 200071, 5 }},	-- 5x Sacred Tuskarr Totem
							}),
						},
					}),
					------ BoA Sacred Tuskarr Totem ------
					q(71040, {	-- Stolen Totems
						sourceQuests = { 70936 },	-- Stolen Tuskarr Totems
						provider = { "n", 186448 },	-- Elder Poa
						coord = { 12.4, 49.3, THE_AZURE_SPAN },
						maxReputation = { FACTION_ISKAARA_TUSKARR, 30 },
						repeatable = true,
						groups = {
							objective(1, {	-- 0/1 Sacred Tuskarr Totem
								cost = {{ "i", 200449, 1 }},	-- Sacred Tuskarr Totem
							}),
						},
					}),
					q(71041, {	-- More Stolen Totems
						sourceQuests = { 70936 },	-- Stolen Tuskarr Totems
						provider = { "n", 186448 },	-- Elder Poa
						coord = { 12.4, 49.3, THE_AZURE_SPAN },
						maxReputation = { FACTION_ISKAARA_TUSKARR, 30 },
						repeatable = true,
						groups = {
							objective(1, {	-- 0/5 Sacred Tuskarr Totem
								cost = {{ "i", 200449, 5 }},	-- 5x Sacred Tuskarr Totem
							}),
						},
					}),
				}, {	-- RENOWN 3 --
					q(70938, {	-- Community Feasts
						-- #if BEFORE 10.2.6
						description = [[~L.SPAWNS_ANYWHERE_ON_DRAGON_ISLES_DESCRIPTION]],
						-- #endif
						provider = { "n", 197631 },	-- Rowie
						-- #if AFTER 10.2.6
						coord = { 45.8, 55.2, VALDRAKKEN },
						-- #endif
						maps = {
							THE_AZURE_SPAN,
							-- #if BEFORE 10.2.6
							THE_WAKING_SHORES, OHNAHRAN_PLAINS, THALDRASZUS, VALDRAKKEN,
							-- #endif
						},
					}),
					q(72385, {	-- Dragon Isles Supplies
						provider = { "n", 193006 },	-- Murik
						coord = { 13.1, 49.3, THE_AZURE_SPAN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198866),	-- Small Iskaaran Supply Pack
						},
					}),
				}, {	-- RENOWN 4 --
					q(70939, {	-- Cooking Utensils
						provider = { "n", 186547 },	-- Lil Ki
						coord = { 13.5, 48.7, THE_AZURE_SPAN },
						groups = {
							i(200749),	-- Tuskarr Clobbering Board
							i(200748),	-- Tuskarr Ulu Knife
							i(199892),	-- Tuskarr Traveling Soup Pot
						},
					}),
					q(72386, {	-- Dragon Isles Supplies
						provider = { "n", 193006 },	-- Murik
						coord = { 13.1, 49.3, THE_AZURE_SPAN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198866),	-- Small Iskaaran Supply Pack
						},
					}),
				}, {	-- RENOWN 5 --
					q(70940, {	-- Tuskarr Champion's Tales
						provider = { "n", 186448 },	-- Elder Poa
						coord = { 12.4, 49.3, THE_AZURE_SPAN },
					}),
					q(72291, {	-- Story of a Memorable Victory
						-- sourceQuests = { 70940 },	-- Tuskarr Champion's Tales
						qs = 201470,	-- Story of a Memorable Victory (QS!)
						isWeekly = true,
						groups = {
							objective(1, {	-- 0/1 Derelict Sunglasses
								provider = { "i", 200586 },	-- Derelict Sunglasses
								coord = { 40.4, 45.2, THALDRASZUS },
								cr = 197346,	-- Mudgatu
							}),
						},
					}),
					q(72875, {	-- Dragon Isles Supplies
						provider = { "n", 193006 },	-- Murik
						coord = { 13.1, 49.3, THE_AZURE_SPAN },
						timeline = { REMOVED_11_0_0 },
						lockCriteria = { 1, "questID", 72387 },	-- Dragon Isles Supplies [Renown 6]
						DisablePartySync = true,
						-- technically not accurate, but no other way to lock this properly for first character
						groups = {
							i(198866),	-- Small Iskaaran Supply Pack
						},
					}),
				}, {	-- RENOWN 6 --
					q(70953, {	-- Tuskarr Headwear
						provider = { "n", 196018 },	-- Omapurita
						coord = { 14.0, 49.3, THE_AZURE_SPAN },
						groups = {
							i(199538),	-- Azure Ear Warmer
							i(199535),	-- Crimson Ear Warmer
							i(199537),	-- Forest Green Ear Warmer
							i(199536),	-- Ocean Grey Ear Warmer
						},
					}),
					q(72387, {	-- Dragon Isles Supplies
						provider = { "n", 193006 },	-- Murik
						coord = { 13.1, 49.3, THE_AZURE_SPAN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198866),	-- Small Iskaaran Supply Pack
						},
					}),
				}, {	-- RENOWN 7 --
					q(70954, {	-- Mounting Curiosity
						provider = { "n", 196544 },	-- Norukk
						coord = { 12.9, 48.6, THE_AZURE_SPAN },
						groups = {
							i(197101),	-- Highland Drake: Bushy Brow (MM!)
							i(197155, {	-- Highland Drake: Finned Neck (MM!)
								timeline = { ADDED_10_0_7 },
							}),
							i(197114),	-- Highland Drake: Multi-Horned Head (MM!)
							i(197132),	-- Highland Drake: Spiked Cheek (MM!)
						},
					}),
					q(72388, {	-- Dragon Isles Supplies
						provider = { "n", 193006 },	-- Murik
						coord = { 13.1, 49.3, THE_AZURE_SPAN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198866),	-- Small Iskaaran Supply Pack
						},
					}),
				}, {	-- RENOWN 8 --
					q(72389, {	-- Dragon Isles Supplies
						provider = { "n", 193006 },	-- Murik
						coord = { 13.1, 49.3, THE_AZURE_SPAN },
						timeline = { REMOVED_11_0_0 },
						lockCriteria = { 1, "questID", 72390 },	-- Dragon Isles Supplies [Renown 9]
						DisablePartySync = true,
						-- technically not accurate, but no other way to lock this properly for first character
						groups = {
							i(198866),	-- Small Iskaaran Supply Pack
						},
					}),
				}, {	-- RENOWN 9 --
					q(70959, {	-- Cute and Cuddly
						description = RUNS_AROUND_ISKAARA_DESCRIPTION,
						provider = { "n", 186564 },	-- Jiq
						coord = { 13.5, 49.2, THE_AZURE_SPAN },
						groups = {
							i(193837),	-- Backswimmer Timbertooth (PET!)
							i(193225),	-- Whiskuk (PET!)
						},
					}),
					q(72390, {	-- Dragon Isles Supplies
						provider = { "n", 193006 },	-- Murik
						coord = { 13.1, 49.3, THE_AZURE_SPAN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198866),	-- Small Iskaaran Supply Pack
						},
					}),
				}, {	-- RENOWN 10 --
					q(72391, {	-- Dragon Isles Supplies
						provider = { "n", 193006 },	-- Murik
						coord = { 13.1, 49.3, THE_AZURE_SPAN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198866),	-- Small Iskaaran Supply Pack
						},
					}),
				}, {	-- RENOWN 11 --
					q(68863, {	-- A Lost Tribe
						-- #if BEFORE 10.2.6
						description = [[~L.SPAWNS_ANYWHERE_ON_DRAGON_ISLES_DESCRIPTION]],
						-- #endif
						provider = { "n", 197631 },	-- Rowie
						-- #if AFTER 10.2.6
						coord = { 45.8, 55.2, VALDRAKKEN },
						-- #endif
						maps = {
							THE_AZURE_SPAN,
							-- #if BEFORE 10.2.6
							THE_WAKING_SHORES, OHNAHRAN_PLAINS, THALDRASZUS, VALDRAKKEN,
							-- #endif
						},
						isBreadcrumb = true,
					}),
					q(68640, {	-- Sudden Isolation
						sourceQuests = { 68863 },	-- A Lost Tribe
						provider = { "n", 193006 },	-- Murik
						coord = { 13.1, 49.3, THE_AZURE_SPAN },
					}),
					q(66409, {	-- Pressing Matters
						sourceQuests = { 68640 },	-- Sudden Isolation
						provider = { "n", 188301 },	-- Guard Hakota
						coord = { 55.1, 38.3, THE_WAKING_SHORES },
						groups = {
							objective(1, {	-- 0/1 Qalashi Trophy
								provider = { "i", 191855 },	-- Qalashi Trophy
								coord = { 65.4, 31.8, THE_WAKING_SHORES },
								cr = 197260,	-- Flameshaper Lorak
							}),
						},
					}),
					q(66410, {	-- Worst Impressions
						sourceQuests = { 66409 },	-- Pressing Matters
						provider = { "n", 188301 },	-- Guard Hakota
						coord = { 55.1, 38.3, THE_WAKING_SHORES },
					}),
					q(66411, {	-- Troubled Waters
						sourceQuests = { 66410 },	-- Worst Impressions
						provider = { "n", 188283 },	-- Elder Unujaak
						coord = { 53.7, 37.9, THE_WAKING_SHORES },
						qi = 192191,	-- Tuskarr Fishing Net (PQI!)
						groups = {
							objective(2, {	-- 0/6 Succulent Snapper Meat
								provider = { "i", 191858 },	-- Succulent Snapper Meat
								coord = { 52.8, 35.4, THE_WAKING_SHORES },
								cr = 188334,	-- Agitated Snapper
							}),
						},
					}),
					q(66417, {	-- Salvaging Supplies
						sourceQuests = { 66410 },	-- Worst Impressions
						provider = { "n", 188285 },	-- Crafter Kuliqa
						coord = { 53.6, 38.0, THE_WAKING_SHORES },
						groups = {
							objective(1, {	-- 0/8 Whalebone Fragment
								providers = {
									{ "i", 191862 },	-- Whalebone Fragment
									{ "o", 376805 },	-- Whalebone Fragment
								},
								coords = {
									{ 51.0, 36.2, THE_WAKING_SHORES },
									{ 51.4, 34.9, THE_WAKING_SHORES },
									{ 52.4, 36.0, THE_WAKING_SHORES },
									{ 52.8, 34.9, THE_WAKING_SHORES },
									{ 53.9, 35.7, THE_WAKING_SHORES },
								},
							}),
							objective(2, {	-- 0/30 Waterlogged Wood
								providers = {
									{ "i", 191863 },	-- Waterlogged Wood
									{ "o", 376802 },	-- Pile of Driftwood
									{ "o", 376801 },	-- Pile of Driftwood
								},
								coords = {
									{ 52.3, 34.4, THE_WAKING_SHORES },
									{ 52.7, 36.1, THE_WAKING_SHORES },
									{ 53.4, 34.3, THE_WAKING_SHORES },
									{ 51.2, 35.0, THE_WAKING_SHORES },
								},
							}),
						},
					}),
					q(66413, {	-- Encroaching Heat
						sourceQuests = { 66410 },	-- Worst Impressions
						provider = { "o", 384405 },	-- Half-Boiled Fish
						coord = { 53.1, 35.3, THE_WAKING_SHORES },
						groups = {
							objective(1, {	-- 0/1 Half-Boiled Fish
								provider = { "i", 191859 },	-- Half-Boiled Fish
							}),
							i(201787),	-- Recipe: Filet of Fangs (RECIPE!)
							i(201786),	-- Recipe: Salt-Baked Fishcake (RECIPE!)
							i(201785),	-- Recipe: Seamoth Surprise (RECIPE!)
							i(201784),	-- Recipe: Timely Demise (RECIPE!)
						},
					}),
					q(66418, {	-- Testing the Tuskarrsenal
						sourceQuests = { 66417 },	-- Salvaging Supplies
						provider = { "n", 188285 },	-- Crafter Kuliqa
						coord = { 54.3, 38.7, THE_WAKING_SHORES },
						groups = {
							objective(1, {	-- 0/1 Uktulut Bone Spear taken
								provider = { "o", 376884 },	-- Uktulut Bone Spear
								coord = { 54.2, 38.6, THE_WAKING_SHORES },
							}),
							objective(2, {	-- 0/4 Tuskarr Training Dummies destroyed
								provider = { "n", 188352 },	-- Tuskarr Training Dummy
								coord = { 54.0, 37.0, THE_WAKING_SHORES },
							}),
							i(199830),	-- Tuskarr Training Dummy (TOY!)
						},
					}),
					q(66414, {	-- All But One
						sourceQuests = {
							66418,	-- Testing the Tuskarrsenal
							66411,	-- Troubled Waters
						},
						provider = { "n", 187323 },	-- Tutaqan
						coord = { 53.7, 38.0, THE_WAKING_SHORES },
						groups = {
							objective(1, {	-- 0/1 Ipko found
								provider = { "n", 188639 },	-- Ipko
								coord = { 56.2, 35.5, THE_WAKING_SHORES },
							}),
							objective(2, {	-- 0/1 Ipko returned
								providers = {
									{ "n", 189808 },	-- Ipko
									{ "n", 187323 },	-- Tutaqan
								},
								coord = { 54.9, 36.4, THE_WAKING_SHORES },	-- Tutaqan
								cr = 197351,	-- Carrion Phoenix
							}),
						},
					}),
					q(66440, {	-- Closure
						sourceQuests = { 66414 },	-- All But One
						provider = { "n", 188283 },	-- Elder Unujaak
						coord = { 55.0, 36.5, THE_WAKING_SHORES },
						groups = {
							objective(1, {	-- 0/1 Speak to Tutaqan
								provider = { "n", 187323 },	-- Tutaqan <Uktulut Chieftain>
								coord = { 53.6, 39.2, THE_WAKING_SHORES },
							}),
							objective(2, {	-- 0/1 Incense burned
								provider = { "o", 381907 },	-- Tuskarr Incense
								coord = { 53.6, 39.2, THE_WAKING_SHORES },
							}),
							objective(3, {	-- 0/1 Offering placed
								provider = { "o", 381908 },	-- Fish Offering
								coord = { 53.6, 39.3, THE_WAKING_SHORES },
							}),
							objective(4, {	-- 0/1 Lantern taken
								provider = { "o", 376990 },	-- Lantern of Karkut
								coord = { 53.6, 39.2, THE_WAKING_SHORES },
							}),
							objective(5),	-- 0/1 Ritual completed
						},
					}),
					q(66431, {	-- In Mourning
						sourceQuests = { 66440 },	-- Closure
						provider = { "n", 188283 },	-- Elder Unujaak
						coord = { 53.6, 39.3, THE_WAKING_SHORES },
						groups = {
							objective(1, {	-- 0/1 Help offered to Tutaqan
								provider = { "n", 187323 },	-- Tutaqan <Uktulut Chieftain>
								coord = { 53.8, 41.2, THE_WAKING_SHORES },
							}),
						},
					}),
					q(66415, {	-- The Only Way Past Is Through
						sourceQuests = { 66431 },	-- In Mourning
						provider = { "n", 187323 },	-- Tutaqan
						coord = { 53.9, 41.3, THE_WAKING_SHORES },
						groups = {
							objective(1, {	-- 0/1 Peaceful Ottuk approached
								provider = { "n", 188816 },	-- Peaceful Ottuk
								coord = { 52.9, 41.0, THE_WAKING_SHORES },
							}),
							objective(2, {	-- 0/1 Peaceful Ottuk pet
								provider = { "n", 188816 },	-- Peaceful Ottuk
								coord = { 52.9, 41.0, THE_WAKING_SHORES },
							}),
							objective(3, {	-- 0/1 Peaceful Ottuk taken to Tutaqan
								providers = {
									{ "n", 190227 },	-- Peaceful Ottuk
									{ "n", 187323 },	-- Tutaqan <Uktulut Chieftain>
								},
								coord = { 53.8, 41.2, THE_WAKING_SHORES },	-- Tutaqan
							}),
							objective(4, {	-- 0/1 Territorial Ottuk approached
								provider = { "n", 188813 },	-- Territorial Ottuk
								coord = { 54.1, 40.3, THE_WAKING_SHORES },
							}),
							objective(5, {	-- 0/1 Broken Fishing Pole
								providers = {
									{ "i", 200188 },	-- Broken Fishing Pole
									{ "o", 381654 },	-- Broken Fishing Pole
								},
								coord = { 54.4, 41.0, THE_WAKING_SHORES },
							}),
							objective(6, {	-- 0/1 Stuffed Duckling Toy
								providers = {
									{ "i", 200190 },	-- Stuffed Duckling Toy
									{ "o", 381655 },	-- Stuffed Duckling Toy
								},
								coord = { 52.9, 39.3, THE_WAKING_SHORES },
							}),
							objective(7, {	-- 0/1 Ottuk Lure
								description = CLICK_THE_SPELL_THAT_APPEARS_ON_YOUR_SCREEN_DESCRIPTION,
								provider = { "i", 200191 },	-- Ottuk Lure
							}),
							objective(8, {	-- 0/1 Territorial Ottuk taken to Tutaqan
								providers = {
									{ "n", 190203 },	-- Territorial Ottuk
									{ "n", 187323 },	-- Tutaqan <Uktulut Chieftain>
								},
								coords = {
									{ 53.8, 41.2, THE_WAKING_SHORES },	-- Tutaqan
									{ 54.1, 40.3, THE_WAKING_SHORES },	-- Territorial Ottuk
								},
								cr = 188813,	-- Territorial Ottuk
							}),
							objective(9, {	-- 0/1 Dutiful Ottuk approached
								provider = { "n", 188817 },	-- Dutiful Ottuk
								coord = { 54.3, 42.0, THE_WAKING_SHORES },
							}),
							objective(10, {	-- 0/1 Meaty Crab collected
								provider = { "n", 196815 },	-- Meaty Crab
								coord = { 53.3, 41.4, THE_WAKING_SHORES },
							}),
							objective(11, {	-- 0/1 Meaty Crab offered
								provider = { "n", 188817 },	-- Dutiful Ottuk
								coord = { 54.3, 42.0, THE_WAKING_SHORES },
							}),
							objective(12, {	-- 0/1 Dutiful Ottuk taken to Tutaqan
								providers = {
									{ "n", 190228 },	-- Dutiful Ottuk
									{ "n", 187323 },	-- Tutaqan <Uktulut Chieftain>
								},
								coord = { 53.8, 41.2, THE_WAKING_SHORES },	-- Tutaqan
							}),
						},
					}),
					q(66443, {	-- Calling the Hunting Party
						description = AUTOMATICALLY_GIVEN_AFTER_THE_PREVIOUS_QUEST_DESCRIPTION,
						sourceQuests = { 66415 },	-- The Only Way Past Is Through
						coord = { 53.9, 41.3, THE_WAKING_SHORES },
						groups = {
							objective(1, {	-- 0/1 Hunting call investigated
								provider = { "n", 188301 },	-- Guard Hakota
								coord = { 53.8, 38.0, THE_WAKING_SHORES },
							}),
							objective(2, {	-- 0/1 Listen to the plan
								provider = { "n", 188301 },	-- Guard Hakota
								coord = { 53.8, 38.0, THE_WAKING_SHORES },
							}),
							-- (Wowhead's third one, Tutaqan spawned, is only used by the game itself)
						},
					}),
					q(66444, {	-- While the Iron Is Hot
						sourceQuests = { 66443 },	-- Calling the Hunting Party
						provider = { "n", 187323 },	-- Tutaqan
						coord = { 53.9, 38.1, THE_WAKING_SHORES },
						groups = {
							objective(1, {	-- 0/1 Zhurtan the Riverboiler slain
								provider = { "n", 188687 },	-- Zhurtan the Riverboiler
								coord = { 48.6, 46.0, THE_WAKING_SHORES },
							}),
							r(390631),	-- Ottuk Taming (CI!)
							i(201783),	-- Tutaqan's Commendation
						},
					}),
					q(72392, {	-- Dragon Isles Supplies
						provider = { "n", 193006 },	-- Murik
						coord = { 13.1, 49.3, THE_AZURE_SPAN },
						-- #IF BEFORE 10.2.7
						-- technically not accurate, but no other way to lock this properly for first character
						-- 2024-05-16: This quest was no longer locked, possibly with 10.2.7
						lockCriteria = { 1, "questID", 72393 },	-- Dragon Isles Supplies [Renown 12]
						DisablePartySync = true,
						-- timeline = { REMOVED_11_0_0 },	-- This one was not removed probably
						-- #ENDIF
						groups = {
							i(198866),	-- Small Iskaaran Supply Pack
						},
					}),
				}, {	-- RENOWN 12 --
					q(70960, {	-- Trader's Apparel
						provider = { "n", 196016 },	-- Lontupit
						coord = { 14.0, 49.4, THE_AZURE_SPAN },
						groups = {
							i(199872),	-- Tuskarr Trader's Cloak
						},
					}),
					q(72393 , {	-- Dragon Isles Supplies
						provider = { "n", 193006 },	-- Murik
						coord = { 13.1, 49.3, THE_AZURE_SPAN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198866),	-- Small Iskaaran Supply Pack
						},
					}),
				}, {	-- RENOWN 13 --
					q(70955, {	-- Fascinating Fliers
						provider = { "n", 196544 },	-- Norukk
						coord = { 12.9, 48.6, THE_AZURE_SPAN },
						groups = {
							i(197153),	-- Highland Drake: Bladed Tail (MM!)
							i(197139),	-- Highland Drake: Large Spotted Pattern (MM!)
							i(197123),	-- Highland Drake: Thorn Horns (MM!)
						},
					}),
					q(72394 , {	-- Dragon Isles Supplies
						provider = { "n", 193006 },	-- Murik
						coord = { 13.1, 49.3, THE_AZURE_SPAN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198866),	-- Small Iskaaran Supply Pack
						},
					}),
				}, {	-- RENOWN 14 --
					q(70963, {	-- Wrist Support
						provider = { "n", 186449 },	-- Arvik
						coord = { 12.9, 48.8, THE_AZURE_SPAN },
					}),
					q(72318, {	-- Iskaaran Crafter's Knowledge
						provider = { "n", 194059 },	-- Rokkutuk
						coord = { 13.8, 50.0, THE_AZURE_SPAN },
						requireSkill = ENCHANTING,
						groups = {
							i(201709),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72319, {	-- Iskaaran Crafter's Knowledge
						provider = { "n", 194059 },	-- Rokkutuk
						coord = { 13.8, 50.0, THE_AZURE_SPAN },
						requireSkill = HERBALISM,
						groups = {
							i(201705),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72320, {	-- Iskaaran Crafter's Knowledge
						provider = { "n", 194059 },	-- Rokkutuk
						coord = { 13.8, 50.0, THE_AZURE_SPAN },
						requireSkill = JEWELCRAFTING,
						groups = {
							i(201712),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72321, {	-- Iskaaran Crafter's Knowledge
						provider = { "n", 194059 },	-- Rokkutuk
						coord = { 13.8, 50.0, THE_AZURE_SPAN },
						requireSkill = LEATHERWORKING,
						groups = {
							i(201713),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72322, {	-- Iskaaran Crafter's Knowledge
						provider = { "n", 194059 },	-- Rokkutuk
						coord = { 13.8, 50.0, THE_AZURE_SPAN },
						requireSkill = SKINNING,
						groups = {
							i(201714),	-- Notebook of Crafting Knowledge
						},
					}),
				}, {	-- RENOWN 15 --
					q(70978, {	-- Dragon Isles Champion's Tales
						provider = { "n", 186448 },	-- Elder Poa
						coord = { 12.4, 49.3, THE_AZURE_SPAN },
					}),
					q(72292, {	-- Story of a Spectacular Victory
						-- sourceQuests = { 70978 },	-- Dragon Isles Champion's Tales (inaccurate)
						qs = 201471,	-- Story of a Spectacular Victory (QS!)
						isWeekly = true,
						groups = {
							objective(1, {	-- 0/1 Derelict Sunglasses
								provider = { "i", 200586 },	-- Derelict Sunglasses
								coord = { 40.4, 45.2, THALDRASZUS },
								cr = 197346,	-- Mudgatu
							}),
						},
					}),
					q(72280, {	-- Dragon Isles Supplies
						provider = { "n", 193006 },	-- Murik
						coord = { 13.1, 49.3, THE_AZURE_SPAN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198867),	-- Large Iskaaran Supply Pack
						},
					}),
				}, {	-- RENOWN 16 --
					q(70966, {	-- Trading Made Easier
						provider = { "n", 187869 },	-- Tikukk
						coord = { 12.6, 50.2, THE_AZURE_SPAN },
						groups = {
							i(199863),	-- Burgundy Tuskarr Backpack
							i(199862),	-- Dark Tuskarr Backpack
							i(199860),	-- Rustic Tuskarr Backpack
							i(199861),	-- Tan Tuskarr Backpack
						},
					}),
					q(72395, {	-- Dragon Isles Supplies
						provider = { "n", 193006 },	-- Murik
						coord = { 13.1, 49.3, THE_AZURE_SPAN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198867),	-- Large Iskaaran Supply Pack
						},
					}),
				}, {	-- RENOWN 17 --
					q(70967, {	-- Fishy Entertainment
						provider = { "n", 186554 },	-- Nunvuq
						coord = { 13.8, 49.2, THE_AZURE_SPAN },
						groups = {
							i(199894),	-- Fisherman's Folly Rack (TOY!)
							i(199896),	-- Rubbery Fish Head (TOY!)
						},
					}),
					q(72632, {	-- Dragon Isles Supplies
						provider = { "n", 193006 },	-- Murik
						coord = { 13.1, 49.3, THE_AZURE_SPAN },
						timeline = { REMOVED_11_0_0 },
						lockCriteria = { 1, "questID", 70967 },	-- Fishy Entertainment [Renown 17]
						DisablePartySync = true,
						groups = {
							i(198867),	-- Large Iskaaran Supply Pack
						},
					}),
				}, {	-- RENOWN 18 --
					q(72633, {	-- Dragon Isles Supplies
						provider = { "n", 193006 },	-- Murik
						coord = { 13.1, 49.3, THE_AZURE_SPAN },
						timeline = { REMOVED_11_0_0 },
						lockCriteria = { 1,
							"questID", 70956,	-- Of Azure Scales [Renown 19]
							"questID", 72634,	-- Dragon Isles Supplies [Renown 19]
						},
						DisablePartySync = true,
						-- technically not accurate, but no other way to lock this properly for first character
						groups = {
							i(198867),	-- Large Iskaaran Supply Pack
						},
					}),
				}, {	-- RENOWN 19 --
					q(70956, {	-- Of Azure Scales
						altQuests = { 72634 },	-- Dragon Isles Supplies [Renown 19]
						provider = { "n", 196544 },	-- Norukk
						coord = { 12.9, 48.6, THE_AZURE_SPAN },
						-- TODO: this has some source quest? otherwise 72634 is offerred instead
						groups = {
							i(197390),	-- Renewed Proto-Drake: Blue Scales (MM!)
							i(197612),	-- Windborne Velocidrake: Blue Scales (MM!)
							i(197012),	-- Cliffside Wylderdrake: Blue Scales (MM!)
							i(203350, {	-- Winding Slitherdrake: Blue Scales (MM!)
								timeline = { ADDED_10_1_0 },
							}),
						},
					}),
					q(72634, {	-- Dragon Isles Supplies
						altQuests = { 70956 },	-- Of Azure Scales [Renown 19]
						provider = { "n", 193006 },	-- Murik
						coord = { 13.1, 49.3, THE_AZURE_SPAN },
						timeline = { REMOVED_11_0_0 },
						DisablePartySync = true,
						groups = {
							i(198867),	-- Large Iskaaran Supply Pack
						},
					}),
				}, {	-- RENOWN 20 --
					q(72635, {	-- Dragon Isles Supplies
						provider = { "n", 193006 },	-- Murik
						coord = { 13.1, 49.3, THE_AZURE_SPAN },
						timeline = { REMOVED_11_0_0 },
						lockCriteria = { 1, "questID", 70968 },	-- Of the Cloth, of the Community [Renown 21]
						DisablePartySync = true,
						-- technically not accurate, but no other way to lock this properly for first character
						groups = {
							i(198867),	-- Large Iskaaran Supply Pack
						},
					}),
				}, {	-- RENOWN 21 --
					q(70968, {	-- Of the Cloth, of the Community
						provider = { "n", 193006 },	-- Murik
						coord = { 13.1, 49.1, THE_AZURE_SPAN },
						groups = {
							i(198731),	-- Iskaara Tuskarr Tabard
						},
					}),
					q(72636, {	-- Dragon Isles Supplies
						provider = { "n", 193006 },	-- Murik
						coord = { 13.1, 49.1, THE_AZURE_SPAN },
						timeline = { REMOVED_11_0_0 },
						lockCriteria = { 1, "questID", 70964 },	-- Shrug it On! [Renown 22]
						DisablePartySync = true,
						-- technically not accurate, but no other way to lock this properly for first character
						groups = {
							i(198867),	-- Large Iskaaran Supply Pack
						},
					}),
				}, {	-- RENOWN 22 --
					q(70964, {	-- Shrug it On!
						provider = { "n", 186449 },	-- Arvik
						coord = { 12.9, 48.8, THE_AZURE_SPAN },
					}),
				}, {	-- RENOWN 23 --
					q(70962, {	-- A Comfy Seat
						provider = { "n", 196016 },	-- Lontupit
						coord = { 14.0, 49.4, THE_AZURE_SPAN },
					}),
					q(72637, {	-- Dragon Isles Supplies
						provider = { "n", 193006 },	-- Murik
						coord = { 13.1, 49.1, THE_AZURE_SPAN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198867),	-- Large Iskaaran Supply Pack
						},
					}),
				}, {	-- RENOWN 24 --
					q(70971, {	-- Arms for Every Arm
						provider = { "n", 186186 },	-- Hanu
						coords = {
							{ 13.5, 48.2, THE_AZURE_SPAN },
							{ 12.9, 48.7, THE_AZURE_SPAN },
						},
						groups = {
							i(199879),	-- Tuskarr Fisherman's Dagger
							i(199881),	-- Tuskarr Fisherman's Harpoon
							i(199880),	-- Tuskarr Leviathan's Hook
							i(199882),	-- Tuskarr Mystic's Stave
							i(199883),	-- Tuskarr Sharktooth Bolt-Thrower
							i(199878),	-- Tuskarr Timber Splitter
						},
					}),
					q(72323, {	-- Iskaaran Crafting Mastery
						provider = { "n", 194059 },	-- Rokkutuk
						coord = { 13.8, 50.0, THE_AZURE_SPAN },
						requireSkill = ENCHANTING,
						groups = {
							i(201709),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72324, {	-- Iskaaran Crafting Mastery
						provider = { "n", 194059 },	-- Rokkutuk
						coord = { 13.8, 50.0, THE_AZURE_SPAN },
						requireSkill = HERBALISM,
						groups = {
							i(201717),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72325, {	-- Iskaaran Crafting Mastery
						provider = { "n", 194059 },	-- Rokkutuk
						coord = { 13.8, 50.0, THE_AZURE_SPAN },
						requireSkill = JEWELCRAFTING,
						groups = {
							i(201712),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72326, {	-- Iskaaran Crafting Mastery
						provider = { "n", 194059 },	-- Rokkutuk
						coord = { 13.8, 50.0, THE_AZURE_SPAN },
						requireSkill = LEATHERWORKING,
						groups = {
							i(201713),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72327, {	-- Iskaaran Crafting Mastery
						provider = { "n", 194059 },	-- Rokkutuk
						coord = { 13.8, 50.0, THE_AZURE_SPAN },
						requireSkill = SKINNING,
						groups = {
							i(201718),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72638, {	-- Dragon Isles Supplies
						provider = { "n", 193006 },	-- Murik
						coord = { 13.1, 49.1, THE_AZURE_SPAN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198867),	-- Large Iskaaran Supply Pack
						},
					}),
				}, {	-- RENOWN 25 --
					q(70972, {	-- Our Loyal, Lanky Steeds
						provider = { "n", 186462 },	-- Tatto
						coord = { 13.8, 49.7, THE_AZURE_SPAN },
						groups = {
							i(198872),	-- Brown Scouting Ottuk (MOUNT!)
							i(200118),	-- Yellow Scouting Ottuk (MOUNT!)
						},
					}),
					q(72639, {	-- Dragon Isles Supplies
						provider = { "n", 193006 },	-- Murik
						coord = { 13.1, 49.1, THE_AZURE_SPAN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198867),	-- Large Iskaaran Supply Pack
						},
					}),
				}, {	-- RENOWN 26 --
					q(70976, {	-- Slacking and Sledding
						provider = { "n", 193006 },	-- Murik
						coord = { 13.1, 49.1, THE_AZURE_SPAN },
						groups = {
							i(199899),	-- Iskaara Tug Sled (TOY!)
							i(198827),	-- Magical Snow Sled (TOY!)
						},
					}),
					q(72281, {	-- Dragon Isles Supplies
						provider = { "n", 193006 },	-- Murik
						coord = { 13.1, 49.1, THE_AZURE_SPAN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(199473),	-- Overflowing Iskaaran Supply Pack
						},
					}),
				}, {	-- RENOWN 27 --
					q(72640, {	-- Dragon Isles Supplies
						provider = { "n", 193006 },	-- Murik
						coord = { 13.1, 49.1, THE_AZURE_SPAN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(199473),	-- Overflowing Iskaaran Supply Pack
						},
					}),
				}, {	-- RENOWN 28 --
					q(70961, {	-- Shouldering the Needed Armor
						provider = { "n", 196016 },	-- Lontupit
						coord = { 14.0, 49.4, THE_AZURE_SPAN },
						groups = {
							i(199539),	-- Blue Tufted Shoulderpads
							i(199540),	-- Green Tufted Shoulderpads
							i(199541),	-- Grey Tufted Shoulderpads
							i(199542),	-- Red Tufted Shoulderpads
						},
					}),
					q(72641, {	-- Dragon Isles Supplies
						provider = { "n", 193006 },	-- Murik
						coord = { 13.1, 49.1, THE_AZURE_SPAN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(199473),	-- Overflowing Iskaaran Supply Pack
						},
					}),
				}, {	-- RENOWN 29 --
					q(70977, {	-- Scaps Packs
						sourceQuests = { 66223 },	-- Can We Keep It?
						provider = { "n", 187680 },	-- Scaps
						coord = { 12.9, 48.6, THE_AZURE_SPAN },
						groups = {
							i(198337),	-- Azure Paw Pack
							i(198338),	-- Black Paw Pack
							i(198339),	-- Dark Paw Pack
							i(198340),	-- Red Paw Pack
							i(198341),	-- Tan Paw Pack
						},
					}),
					q(72642, {	-- Dragon Isles Supplies
						provider = { "n", 193006 },	-- Murik
						coord = { 13.1, 49.1, THE_AZURE_SPAN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(199473),	-- Overflowing Iskaaran Supply Pack
						},
					}),
				}, {	-- RENOWN 30 --
					q(70969, {	-- Becoming One of Our Community
						provider = { "n", 193006 },	-- Murik
						coord = { 13.1, 49.1, THE_AZURE_SPAN },
						groups = {
							title(476),	-- <Name> of Iskaara
						},
					}),
					q(72328, {	-- Our Ferocious, Armored Steeds
						provider = { "n", 186462 },	-- Tatto
						coord = { 13.8, 49.7, THE_AZURE_SPAN },
						lockCriteria = {2,
							"spellID", 376910,	-- Brown War Ottuk (MOUNT!)
							"spellID", 376913,	-- Yellow War Ottuk (MOUNT!)
						},
						groups = {
							i(201426),	-- Brown War Ottuk (MOUNT!)
							i(201425),	-- Yellow War Ottuk (MOUNT!)
						},
					}),
					------ PARAGON ------
					q(66511, {	-- Renowned with the Iskaara Tuskarr
						provider = { "n", 193006 },	-- Murik
						coord = { 13.1, 49.1, THE_AZURE_SPAN },
						isRepeatable = true,
						groups = {
							i(204379, {	-- Brimming Iskaaran Supply Pack
								timeline = { ADDED_10_0_7 },
							}),
							i(199473, {	-- Overflowing Iskaaran Supply Pack
								timeline = { ADDED_10_0_2_LAUNCH, REMOVED_10_0_7 },
							}),
						},
					}),
				},
			})),
		}),
		i(200071),	-- Sacred Tuskarr Totem [BoP]
		i(200449),	-- Sacred Tuskarr Totem [BoA]
	}),
}));

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.DF, {
	header(HEADERS.Faction, FACTION_ISKAARA_TUSKARR, {
		n(QUESTS, {
			q(72781),	-- Triggered with 'Tuskarr Fishing Gear' (questID 71230) (spellID 397063)
			q(71184),	-- Triggered with 'While the Iron Is Hot' (questID 66444) (spellID 390818)
			q(72753),	-- Triggered with 'While the Iron Is Hot' (questID 66444) (spellID 397079)
			q(72400),	-- Triggered when hitting Renown 11
			q(72782),	-- Triggered with 'A Lost Tribe' (questID 68863) (spellID 397064)
		}),
	}),
}));
