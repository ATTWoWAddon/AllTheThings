---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local WITHOUT_USING_THE_PARTY_SYNC_FEATURE_YOU_CANNOT_DESCRIPTION = createLocalizationString({
	readable = "Without using the Party Sync feature, you cannot complete both this quest and Rating Ra...",
	constant = "WITHOUT_USING_THE_PARTY_SYNC_FEATURE_YOU_CANNOT_DESCRIPTION",
	export = true,
	text = {
		en = "Without using the Party Sync feature, you cannot complete both this quest and |cffffff00Rating Razik|r on the same character.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果不使用小队同步功能，你无法在同一个角色上同时完成此任务和|cffffff00评估拉齐克|r。",
		-- TODO: tw = "",
	},
});
local WITHOUT_USING_THE_PARTY_SYNC_FEATURE_YOU_CANNOT_93AA3_DESCRIPTION = createLocalizationString({
	readable = "Without using the Party Sync feature, you cannot complete both this quest and Procuring...",
	constant = "WITHOUT_USING_THE_PARTY_SYNC_FEATURE_YOU_CANNOT_93AA3_DESCRIPTION",
	export = true,
	text = {
		en = "Without using the Party Sync feature, you cannot complete both this quest and |cffffff00Procuring a Prototype|r on the same character.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果不使用小队同步功能，你无法在同一个角色上同时完成此任务和|cffffff00获取原型机|r。",
		-- TODO: tw = "",
	},
});

maproot(BROKEN_ISLES, HIGHMOUNTAIN, {
	n(QUESTS, {
		q(40216, {	-- A Hunter at Heart
			sourceQuests = {
				40170,	-- Amateur Hour
				39859,	-- Note-Eating Goats
			},
			provider = { "n", 94409 },	-- Hemet Nesingwary
			coord = { 40.0, 52.2, HIGHMOUNTAIN },
		}),
		q(40170, {	-- Amateur Hour
			sourceQuests = {
				40217,	-- An Offering of Ammo
				39417,	-- Rating Razik
			},
			provider = { "n", 94409 },	-- Hemet Nesingwary
			coord = { 40.0, 52.2, HIGHMOUNTAIN },
		}),
		q(39577, {	-- An Ancient Secret
			sourceQuests = { 39578 },	-- Titanic Showdown
			provider = { "n", 99190 },	-- Spiritwalker Ebonhorn
			coord = { 49.0, 72.5, 657 },	-- Path of Huln
			groups = {
				objective(1, {	-- 0/1 Vision of Ebon Wings witnessed
					provider = { "o", 251031 },	-- Highmountain Brazier
				}),
			},
		}),
		q(39374, {	-- An Audience with Torok
			sourceQuests = {
				39373,	-- Hags of a Feather
				39873,	-- I Have a Bad Feeling About This
				39372,	-- Witch of the Wood
			},
			provider = { "n", 95256 },	-- Oakin Ironbull
			coord = { 39.3, 37.0, HIGHMOUNTAIN },
		}),
		q(40217, {	-- An Offering of Ammo
			sourceQuests = {	-- either quest
				39387,	-- The Skies of Highmountain
				39456,	-- Unexpected Allies
			},
			sourceQuestNumRequired = 1,
			qg = 99905,	-- Shale Greyfeather
			coord = { 42.4, 46.9, 750 },	-- Thunder Totem
			isBreadcrumb = true,
			groups = { i(127769) },	-- Quiver of Arrows (PQI!)
		}),
		q(39429, {	-- Assaulting the Haglands
			sourceQuests = { 38910 },	-- Rocs vs Eagles
			provider = { "n", 95410 },	-- Lasan Skyhorn
			coord = { 52.3, 36.5, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/8 Crawliac Hagfeathers or Deathscreamers slain
					providers = {
						{ "n", 95265 },	-- Crawliac Deathscreamer
						{ "n", 95266 },	-- Crawliac Hagfeather
					},
					coords = {
						{ 50.6, 32.6, HIGHMOUNTAIN },
						{ 52.2, 33.4, HIGHMOUNTAIN },
					},
				}),
				objective(2, {	-- 0/6 Skywhisker Loyalist slain
					provider = { "n", 95277 },	-- Skywhisker Loyalist
					coord = { 49.6, 37.6, HIGHMOUNTAIN },
				}),
			},
		}),
		q(45841, {	-- A Triumphant Report
			sourceQuests = { 45796 },	-- Destroying the Nest
			provider = { "n", 117361 },	-- Navarrogg
			coord = { 31.3, 25.1, HIGHMOUNTAIN },
			classes = {
				HUNTER,		-- Beast Mastery
				MONK,		-- Windwalker
				PRIEST,		-- Discipline
				WARLOCK,	-- Destruction
			},
			_drop = { "classes", "c" },	-- Hide classes Blizz API insists can get the quest
		}),
		q(40000, {	-- A True Hunter
			provider = { "n", 97974 },	-- Lorna Stoutfoot
			coord = { 57.5, 56.4, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/6 Bonebeak Hawk slain
					providers = {
						{ "n", 97976 },	-- Bonebeak Hawk
						{ "n", 103592 },	-- Bonebeak Hawk
					},
					coords = {
						{ 57.2, 60.0, HIGHMOUNTAIN },
						{ 56.6, 59.6, HIGHMOUNTAIN },
					},
				}),
			},
		}),
		q(40515, {	-- A Walk With the Spirits
			sourceQuests = { 38909 },	-- Get to High Ground
			provider = { "n", 93826 },	-- Mayla Highmountain
			coord = { 55.0, 63.0, 652 },	-- Thunder Totem
		}),
		q(39488, {	-- Balance of Elements
			sourceQuests = { 39661 },	-- Lifespring Cavern
			qgs = {
				96520,	-- Jale Rivermane
				96038,	-- Jale Rivermane
			},
			coord = { 38.4, 61.3, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/10 Empowered Crystal
					providers = {
						{ "i", 128393 },	-- Empowered Crystal
						{ "o", 243639 },	-- Siphoning Crystal
					},
				}),
			},
		}),
		q(38915, {	-- Battle of Snowblind Mesa
			sourceQuests = {
				39580,	-- The High Chieftain
				39387,	-- The Skies of Highmountain
				39456,	-- Unexpected Allies
			},
			provider = { "n", 108434 },	-- Mayla Highmountain
			coord = { 54.0, 62.8, 652 },	-- Thunder Totem
		}),
		q(39776, {	-- Battle Worms
			sourceQuests = { 38915 },	-- Battle of Snowblind Mesa
			provider = { "n", 93846 },	-- Mayla Highmountain
			coord = { 53.3, 64.0, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 Naxa slain
					provider = { "n", 99217 },	-- Naxa <Spawn of Naraxas>
					coord = { 53.0, 58.6, HIGHMOUNTAIN },
				}),
				objective(2, {	-- 0/1 Arxas slain
					provider = { "n", 99216 },	-- Arxas <Spawn of Naraxas>
					coord = { 54.6, 59.0, HIGHMOUNTAIN },
				}),
				objective(3, {	-- 0/1 Xist slain
					provider = { "n", 97013 },	-- Xist <Spawn of Naraxas>
					coord = { 53.8, 57.0, HIGHMOUNTAIN },
				}),
			},
		}),
		q(39392, {	-- Bear Huntin'
			sourceQuests = {
				40170,	-- Amateur Hour
			},
			provider = { "n", 94409 },	-- Hemet Nesingwary
			coord = { 40.0, 52.2, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/4 Bristlefur Pelt
					provider = { "i", 128286 },	-- Bristlefur Pelt
					coord = { 36.3, 43.9, HIGHMOUNTAIN },
					crs = {
						96146,	-- Bristlefur Bear
						97449,	-- Bristlemaul
						99571,	-- Insatiable Bristlefur
						102361,	-- Boilback Bristlefur
						102385,	-- Bristlefur Bear
						102408,	-- Boilback Mauler
					},
				}),
			},
		}),
		q(39043, {	-- Bitestone Enclave
			sourceQuests = {
				39025,	-- Grasp of the Underking
				39026,	-- The Drogbar
			},
			provider = { "n", 97553 },	-- Warbrave Oro
			coord = { 11.7, 25.9, 651 },	-- Bitestone Enclave
			groups = {
				objective(1, {	-- 0/3 Bitestone drogbar slain
					providers = {
						{ "n", 94261 },	-- Bitestone Rockbeater
						{ "n", 102283 },	-- Mushroom Merchant
						{ "n", 102297 },	-- Heavy Brewbrul <Drog Vendor>
						{ "n", 102827 },	-- Bitestone Chompkeeper
						{ "n", 94877 },	-- Brogrul the Mighty
						{ "n", 102284 },	-- Bitestone Snailsman
						{ "n", 102591 },	-- Bitestone Fishbrul
						{ "n", 103090 },	-- Greystone Fishbrul
					},
				}),
				objective(2, {	-- 0/3 Manaspine Basilisk slain
					provider = { "n", 98653 },	-- Manaspine Basilisk
					coord = { 44.0, 73.6, HIGHMOUNTAIN },
				}),
			},
		}),
		q(39426, {	-- Blood Debt
			sourceQuests = {
				39391,	-- Pet Rocks
				39425,	-- Stonedark Crystal
				39588,	-- They Will Pay With Blood
			},
			provider = { "n", 95421 },	-- Navarrogg
			coord = { 45.1, 32.4, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 Torok Bloodtotem slain
					provider = { "n", 95707 },	-- Torok Bloodtotem <Feltotem Chieftain>
					coord = { 49.4, 23.8, HIGHMOUNTAIN },
				}),
				i(200664, {	-- Bloodgem of Greed
					timeline = { ADDED_10_0_2 },
					classes = { EVOKER },
				}),
				i(133115),	-- Stonedark Focus
				i(133116),	-- Bloodsinger Essence
				i(133117),	-- Torok's Heart
				i(133118),	-- Demonkindre Fangs
				i(133119),	-- Bloodtotems' Fear
				i(133114),	-- Valor of the Stonedark
				i(133120),	-- Frag's Core
				i(133121),	-- Instincts of the Elderhorn
				i(133122),	-- Betrayal of the Bloodtotem
				i(133124),	-- Ironbull's Last Words
				i(257722, {	-- Hanging Arrow Kite (DECOR!)
					timeline = { ADDED_11_2_7 },
				}),
			},
		}),
		q(42630, {	-- Bolas Bastion
			sourceQuests = { 39387 },	-- The Skies of Highmountain
			provider = { "n", 107660 },	-- Bolas Skyfeather
			coord = { 43.0, 39.3, 750 },	-- Thunder Totem
			groups = {
				objective(1, {	-- 0/42 Coven Attacker slain
					providers = {
						{ "n", 108052 },	-- Coven Hag
						{ "n", 108060 },	-- Coven Roc
					},
				}),
			},
		}),
		q(40345, {	-- Burn the Candle at Both Ends
			sourceQuests = { 40339 },	-- Candle of Command
			provider = { "n", 97130 },	-- Bluewax Gatekeeper
			coord = { 55.2, 41.8, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 Sit on the Throne of Ordering Around
					provider = { "n", 99724 },	-- Throne of Ordering Around
				}),
				objective(7, {	-- 0/1 Meet with Kindle
					provider = { "n", 99784 },	-- Kindle Candlecrafter
					coord = { 53.6, 42.0, HIGHMOUNTAIN },
				}),
				objective(8, {	-- 0/1 Candleking's Special Candle
					providers = {
						{ "i", 130901 },	-- Candleking's Special Candle
						{ "o", 245357 },	-- Candleking's Special Candle
					},
					coord = { 53.6, 42.1, HIGHMOUNTAIN },
				}),
				objective(9, {	-- 0/1 Dusty Boot
					provider = { "i", 129981 },	-- Dusty Boot
				}),
			},
		}),
		q(39777, {	-- Buy Us Time
			sourceQuests = { 38915 },	-- Battle of Snowblind Mesa
			provider = { "n", 97344 },	-- Jale Rivermane
			coord = { 53.3, 64.0, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/10 Mightstone Drogbar slain
					providers = {
						{ "n", 96690 },	-- Mightstone Flanker
						{ "n", 96691 },	-- Mightstone Slinger
					},
					coords = {
						{ 53.2, 62.8, HIGHMOUNTAIN },
						{ 53.2, 62.6, HIGHMOUNTAIN },
					},
				}),
			},
		}),
		q(40339, {	-- Candle of Command
			sourceQuests = { 39769 },	-- The Gates of Wax
			provider = { "n", 97130 },	-- Bluewax Gatekeeper
			coord = { 55.2, 41.8, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 Sit on the Throne of Ordering Around
					provider = { "n", 99724 },	-- Throne of Ordering Around
				}),
			},
		}),
		q(39768, {	-- Candle to the Grave
			provider = { "n", 96984 },	-- Oenia Skyhorn
			coord = { 54.7, 45.0, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/7 Bluewax Graverobber slain
					providers = {
						{ "n", 96774 },	-- Bluewax Graverobber
						{ "n", 96986 },	-- Bluewax Cavewhisker
						{ "n", 100430 },	-- Bluewax Cavewhisker
						{ "n", 119279 },	-- Bluewax Guardian
					},
					coords = {
						{ 56.4, 45.6, HIGHMOUNTAIN },
						{ 55.0, 42.0, HIGHMOUNTAIN },
						{ 55.0, 44.2, HIGHMOUNTAIN },
						{ 56.2, 45.6, HIGHMOUNTAIN },
					},
				}),
			},
		}),
		q(39772, {	-- Can't Hold a Candle To You
			sourceQuests = { 40345 },	-- Burn the Candle at Both Ends
			provider = { "n", 97130 },	-- Bluewax Gatekeeper
			coord = { 55.2, 41.8, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 Oenia's Skull
					provider = { "i", 128756 },	-- Oenia's Skull
					coord = { 55.2, 41.0, HIGHMOUNTAIN },
					cr = 96853,	-- The Candleking
				}),
				--
				i(130275),	-- Chain of Bossing Around
				i(130284),	-- Drogstitch Chestguard
				i(260698, {	-- Kobold Trassure Pile (DECOR!)
					timeline = { ADDED_11_2_7 },
				}),
				i(130283),	-- Snowblind Vestments
				i(130286),	-- Thunderpeak Breastplate
				i(130285),	-- Whitewater Chestwrap
			},
		}),
		q(39455, {	-- Cave of the Blood Trial
			sourceQuests = { 39374 },	-- An Audience with Torok
			provider = { "n", 95256 },	-- Oakin Ironbull
			coord = { 39.2, 34.4, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 Harpy Placed on Altar
					provider = { "o", 244564 },	-- Altar
				}),
				objective(2, {	-- 0/1 Bloodtotem Warmonger defeated
					provider = { "n", 97544 },	-- Bloodtotem Warmonger
					coord = { 38.2, 35.0, HIGHMOUNTAIN },
				}),
			},
		}),
		q(42622, {	-- Ceremonial Drums
			sourceQuests = { 39992 },	-- Huln's War - The Nathrezim
			provider = { "n", 108017 },	-- Torv Dubstomp
			coord = { 53.4, 78.0, 652 },	-- Thunder Totem
			groups = {
				objective(1, {	-- 0/4 Large Ceremonial Drum
					providers = {
						{ "i", 138199 },	-- Large Ceremonial Drum
						{ "o", 250903 },	-- Large Ceremonial Drum
						{ "o", 266655 },	-- Large Ceremonial Drum
					},
				}),
				objective(2, {	-- 0/4 Medium Ceremonial Drum
					providers = {
						{ "i", 138198 },	-- Medium Ceremonial Drum
						{ "o", 250904 },	-- Medium Ceremonial Drum
						{ "o", 266689 },	-- Medium Ceremonial Drum
					},
				}),
				objective(3, {	-- 0/4 Small Ceremonial Drum
					providers = {
						{ "i", 138197 },	-- Small Ceremonial Drum
						{ "o", 250905 },	-- Small Ceremonial Drum
					},
				}),
				i(245405, {	-- Large Highmountain Drum (DECOR!)
					timeline = { ADDED_11_2_7 },
				}),
			},
		}),
		q(39670, {	-- Critter Scatter Shot
			sourceQuests = { 39386 },	-- Procuring a Prototype
			provider = { "n", 96513 },	-- Razik Gazbolt
			coord = { 57.5, 56.6, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/6 Rabbit
					provider = { "i", 128655 },	-- Rabbit
				}),
			},
		}),
		q(39487, {	-- Crystal Fury
			sourceQuests = {
				39488,	-- Balance of Elements
				39489,	-- Invading Spelunkers
			},
			provider = { "n", 96038 },	-- Jale Rivermane
			groups = {
				objective(1, {	-- 0/1 Gelmogg slain
					provider = { "n", 95881 },	-- Gelmogg
					coord = { 36.6, 57.2, HIGHMOUNTAIN },
				}),
				i(264477, {timeline = { ADDED_12_0_1 }}),	-- Thunder Totem Mailbox (DECOR!)
				i(200662, {	-- Encrusted Blade of the Mountains
					timeline = { ADDED_10_0_2 },
					classes = { EVOKER },
				}),
				i(133070),	-- Empowered Lifespring Crystal
				i(133081),	-- Manathirster Focus
				i(133071),	-- Rivermanes' Sacrifice
				i(133082),	-- Gelmogg's Petrified Heart
				i(133073),	-- Jale's Fury
				i(133084),	-- Drogbar Kindling
				i(133074),	-- Snow of the Earthmother
				i(133085),	-- Whitewater Lake Ice
				i(133075),	-- Crageater Heart
				i(133086),	-- Gelmogg's Fractured Skull
				i(133076),	-- Lifespring Mushroom
				i(133087),	-- Whitewater Carp Eggs
				i(133077),	-- Vestiges of Gelmogg
				i(133088),	-- Creel's Sorrow
				i(133079),	-- Jale's Relief
				i(133090),	-- Whitewater Breeze
			},
		}),
		q(39027, {	-- Dargrul and the Hammer
			sourceQuests = { 39043 },	-- Bitestone Enclave
			provider = { "n", 97553 },	-- Warbrave Oro
			coord = { 47.1, 44.5, 651 },	-- Bitestone Enclave
			groups = {
				objective(1, {	-- 0/1 Follow Warbrave Oro
					provider = { "n", 97871 },	-- Highmountain Warbrave
					coord = { 45.0, 74.2, HIGHMOUNTAIN },
				}),
				objective(2, {	-- 0/1 Confront Dargrul the Underking
					provider = { "n", 94610 },	-- Dargrul <The Underking>
					coord = { 45.2, 74.2, HIGHMOUNTAIN },
				}),
				objective(3, {	-- 0/1 Escape the Grasp of Dargrul
					provider = { "n", 97781 },	-- Grasp of Dargrul
				}),
				i(121722),	-- Staunch Warbrave Loop
				i(130287),	-- Snowblind Bracers
				i(130288),	-- Drogstitch Wristwraps
				i(130289),	-- Whitewater Wristguards
				i(130290),	-- Thunderpeak Bracers
			},
		}),
		q(39437, {	-- Deep in the Cavern
			sourceQuests = { 39440 },	-- You Lift, Brul?
			provider = { "n", 95799 },	-- Damrul the Stronk
			coord = { 52.3, 61.6, 659 },	-- Stonedark Grotto
			groups = {
				objective(1, {	-- 0/8 Deepcavern Murloc slain
					provider = { "n", 95753 },	-- Deepcavern Murloc
					coord = { 46.0, 23.2, HIGHMOUNTAIN },
				}),
			},
		}),
		q(39774, {	-- Demon Detainment
			sourceQuests = {
				39764,	-- Shiny, But Deadly
				39773,	-- The Soulkeeper's Fate
			},
			provider = { "n", 97846 },	-- Apprentice Rosalyn
			coord = { 30.0, 62.7, 654 },	-- Mucksnout Den
			groups = {
				objective(1, {	-- 0/1 Ezerak detained
					provider = { "n", 97181 },	-- Ezerak
					coord = { 41.2, 38.4, HIGHMOUNTAIN },
				}),
				objective(2, {	-- 0/1 Lozar detained
					provider = { "n", 97184 },	-- Lozar
					coord = { 38.8, 45.6, HIGHMOUNTAIN },
				}),
				objective(3, {	-- 0/1 Xorias detained
					provider = { "n", 97183 },	-- Xorias
					coord = { 40.0, 41.6, HIGHMOUNTAIN },
				}),
				i(132091),	-- Warmth of Uriah
				i(132092),	-- Solace of Uriah
				i(132093),	-- Courage of Uriah
				i(132090),	-- Snowblind Waistwrap
				i(132089),	-- Drogstitch Girdle
				i(132088),	-- Whitewater Links
				i(132087),	-- Thunderpeak Greatbelt
			},
		}),
		q(45796, {	-- Destroying the Nest
			sourceQuests = { 45587 },	-- The Feltotem Menace
			provider = { "n", 117361 },	-- Navarrogg
			coord = { 31.3, 25.1, HIGHMOUNTAIN },
			classes = {
				HUNTER,		-- Beast Mastery
				MONK,		-- Windwalker
				PRIEST,		-- Discipline
				WARLOCK,	-- Destruction
			},
			_drop = { "classes", "c" },	-- Hide classes Blizz API insists can get the quest
			groups = {
				objective(1, {	-- 0/1 Enter Feltotem Caverns
					provider = { "n", 118047 },	-- Entered Feltotem Caverns
				}),
				objective(2, {	-- 0/15 Legion forces slain
					providers = {
						{ "n", 118050 },	-- Novice Acolyte
						{ "n", 118051 },	-- Novice Warbull
						{ "n", 119495 },	-- Feltotem Warbull
					},
					coords = {
						{ 34.6, 29.6, HIGHMOUNTAIN },
						{ 34.0, 28.6, HIGHMOUNTAIN },
						{ 35.0, 33.2, HIGHMOUNTAIN },
					},
				}),
				objective(3, {	-- 0/50 Fel Worm eggs destroyed
					provider = { "n", 118040 },	-- Fel Worm Egg
					coord = { 34.0, 33.2, HIGHMOUNTAIN },
				}),
				objective(4, {	-- 0/1 Slay the Fel Broodmaster.
					provider = { "n", 117984 },	-- Fel Broodmaster
					coord = { 35.8, 32.0, HIGHMOUNTAIN },
				}),
			},
		}),
		q(40070, {	-- Eagle Egg Recovery
			provider = { "n", 94068 },	-- Oren Windstrider
			coord = { 50.9, 36.6, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/10 Eagle Egg
					providers = {
						{ "i", 128760 },	-- Eagle Egg
						{ "o", 244841 },	-- Eagle Egg
					},
					coords = {
						{ 48.3, 41.0, HIGHMOUNTAIN },
						{ 49.3, 37.1, HIGHMOUNTAIN },
						{ 49.3, 38.0, HIGHMOUNTAIN },
						{ 49.8, 36.2, HIGHMOUNTAIN },
						{ 50.3, 34.9, HIGHMOUNTAIN },
						{ 50.8, 35.3, HIGHMOUNTAIN },
						{ 50.8, 37.1, HIGHMOUNTAIN },
					},
				}),
			},
		}),
		q(39305, {	-- Empty Nest
			sourceQuests = {
				40070,	-- Eagle Egg Recovery
				42425,	-- Going Down, Going Up
				40071,	-- Tamer Takedown
			},
			provider = { "n", 94068 },	-- Oren Windstrider
			coord = { 49.4, 39.2, HIGHMOUNTAIN },
			qi = 128757,	-- Eagle Eggs (PQI!)
			groups = {
				objective(1, {	-- 0/1 Eagle Eggs placed
					provider = { "o", 244419 },	-- Eagle Egg
					coord = { 51.7, 36.7, HIGHMOUNTAIN },
				}),
				--
				i(257723, {	-- Skyhorn Eagle Kite (DECOR!)
					timeline = { ADDED_11_2_7 },
				}),
				i(129277),	-- Skyhorn Nestling (PET!)
			},
		}),
		q(42088, {	-- Evacuate Snowmane
			sourceQuests = {
				39776,	-- Battle Worms
				39777,	-- Buy Us Time
				39862,	-- The Siegebrul
			},
			provider = { "n", 93846 },	-- Mayla Highmountain
			coord = { 53.3, 64.0, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 Red Skymane evacuated
					provider = { "n", 106115 },	-- Red Skymane
					coord = { 52.0, 66.6, HIGHMOUNTAIN },
				}),
				objective(2, {	-- 0/1 Tarvim Daywalker evacuated
					provider = { "n", 106153 },	-- Tarvim Daywalker
					coord = { 53.2, 67.0, HIGHMOUNTAIN },
				}),
				objective(3, {	-- 0/1 Old Nefu evacuated
					provider = { "n", 106191 },	-- Old Nefu
					coord = { 53.2, 69.4, HIGHMOUNTAIN },
				}),
			},
		}),
		q(39614, {	-- Fish Out of Water
			sourceQuests = { 39496 },	-- The Flow of the River
			provider = { "n", 95186 },	-- Angler Creel
			coord = { 41.2, 61.5, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/8 Whitewater Carp returned to river
					provider = { "n", 95148 },	-- Whitewater Carp
				}),
				i(245457, {	-- Riverbend Netting (DECOR!)
					timeline = { ADDED_11_2_7 },
				}),
			},
		}),
		q(40069, {	-- Fledgling Worm Guts
			provider = { "n", 94068 },	-- Oren Windstrider
			coord = { 50.9, 36.6, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/12 Worm Guts
					provider = { "i", 137569 },	-- Worm Guts
					coord = { 50.2, 35.0, HIGHMOUNTAIN },
					cr = 98038,	-- Fledgling Rockcrawler
				}),
			},
		}),
		q(38909, {	-- Get to High Ground
			sourceQuests = { 39027 },	-- Dargrul and the Hammer
			provider = { "n", 93805 },	-- Spiritwalker Ebonhorn
			coord = { 38.6, 68.3, HIGHMOUNTAIN },
			groups = {
				objective(2, {	-- 0/1 Follow Jale to Mayla Highmountain
					provider = { "n", 95078 },	-- Highmountain Shaman
				}),
			},
		}),
		q(42425, {	-- Going Down, Going Up
			sourceQuests = { 40069 },	-- Fledgling Worm Guts
			provider = { "n", 94068 },	-- Oren Windstrider
			coord = { 49.4, 39.2, HIGHMOUNTAIN },
			-- didn't require "Eagle Egg Recovery" or "Tamer Takedown."
			groups = {
				objective(1, {	-- 0/1 Oren's Prized Possessions
					providers = {
						{ "i", 137566 },	-- Oren's Prized Possessions
						{ "o", 250413 },	-- Oren's Prized Possessions
					},
					coord = { 49.4, 39.3, HIGHMOUNTAIN },
				}),
			},
		}),
		q(39025, {	-- Grasp of the Underking
			sourceQuests = { 42104 },	-- The Underking Comes
			provider = { "n", 93805 },	-- Spiritwalker Ebonhorn
			coord = { 38.6, 68.3, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 Jale Rivermane rescued
					provider = { "n", 94255 },	-- Jale Rivermane <Rivermane Chieftain>
					coord = { 39.2, 70.2, HIGHMOUNTAIN },
				}),
				objective(2, {	-- 0/1 Warbrave Oro rescued
					provider = { "n", 95051 },	-- Warbrave Oro
					coord = { 39.6, 68.4, HIGHMOUNTAIN },
				}),
				objective(3, {	-- 0/1 Oakin Ironbull rescued
					provider = { "n", 94286 },	-- Oakin Ironbull <Rivermane Tribe>
					coord = { 40.2, 71.8, HIGHMOUNTAIN },
				}),
			},
		}),
		q(39438, {	-- Guhruhlruhlruh
			sourceQuests = { 39440 },	-- You Lift, Brul?
			provider = { "n", 95799 },	-- Damrul the Stronk
			coord = { 52.3, 61.6, 659 },	-- Stonedark Grotto
			groups = {
				objective(1, {	-- 0/1 Guhruhlruhlruh slain
					provider = { "n", 95780 },	-- Guhruhlruhlruh
					coord = { 44.4, 25.2, HIGHMOUNTAIN },
				}),
				i(130296),	-- Deep Squatter's Waistguard (Leather)
				i(130295),	-- Deep Squatter's Sash
				i(130297),	-- Deep Squatter's Belt
				i(130298),	-- Deep Squatter's Waistguard (Plate)
				i(130313),	-- Sweat-Swollen Cuffs
				i(130314),	-- Sweat-Swollen Armbands
				i(130315),	-- Sweat-Swollen Bracers
				i(130316),	-- Sweat-Swollen Wristplates
			},
		}),
		q(39373, {	-- Hags of a Feather
			sourceQuests = { 38912 },	-- The Bloodtotem Tribe
			provider = { "n", 95256 },	-- Oakin Ironbull
			coord = { 39.3, 37.0, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/50 Hag Feather
					provider = { "i", 128380 },	-- Hag Feather
					coord = { 41.6, 28.0, HIGHMOUNTAIN },
					cr = 95310,	-- Witchwood Hag
				}),
			},
		}),
		q(41094, {	-- Hatchlings of the Talon
			provider = { "n", 97925 },	-- Aviana
			coord = { 32.2, 66.8, HIGHMOUNTAIN },
		}),
		q(39419, {	-- Hex-a-Gone
			provider = { "n", 94522 },	-- Maltha Silenthoof
			coord = { 47.1, 47.9, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 Hexweaver Akara slain
					provider = { "n", 95693 },	-- Hexweaver Akara
					coord = { 45.6, 49.0, HIGHMOUNTAIN },
				}),
			},
		}),
		q(42512, {	-- Highmountain Stands
			sourceQuests = { 42088 },	-- Evacuate Snowmane
			provider = { "n", 93846 },	-- Mayla Highmountain
			coord = { 52.2, 65.9, HIGHMOUNTAIN },
		}),
		q(39498, {	-- High Water
			sourceQuests = { 39487 },	-- Crystal Fury
			provider = { "n", 96038 },	-- Jale Rivermane
		}),
		q(40112, {	-- Huln's War - Malorne's Favored
			sourceQuests = { 39983 },	-- Huln's War: The Arrival
			provider = { "n", 97891 },	-- Unng Ak
			coord = { 29.5, 39.2, 697 },	-- Azshara (scenario)
		}),
		q(39990, {	-- Huln's War - Reinforcements
			sourceQuests = { 39988 },	-- Huln's War - Stormrage
			provider = { "n", 97892 },	-- Malfurion Stormrage
			coord = { 27.8, 51.6, 697 },	-- Azshara (scenario)
			groups = {
				objective(1, {	-- 0/100% Defend Malfurion
					provider = { "n", 97940 },	-- Wrathguard
					coord = { 27.4, 51.8, AZSHARA },
				}),
			},
		}),
		q(40388, {	-- Huln's War - Shadowsong
			sourceQuests = { 39990 },	-- Huln's War - Reinforcements
			provider = { "n", 97892 },	-- Malfurion Stormrage
			coord = { 27.8, 51.7, 697 },	-- Azshara (scenario)
		}),
		q(39988, {	-- Huln's War - Stormrage
			sourceQuests = { 40112 },	-- Huln's War - Malorne's Favored
			provider = { "n", 98794 },	-- Eche'ro
			coord = { 27.9, 47.2, 697 },	-- Azshara (scenario)
		}),
		q(39983, {	-- Huln's War - The Arrival
			sourceQuests = { 40520 },	-- To See the Past
			provider = { "n", 98825 },	-- Spiritwalker Ebonhorn
			coord = { 74.8, 75.0, 652 },	-- Thunder Totem
			maps = { 697 },	-- Azshara (scenario)
			groups = {
				objective(1, {	-- 0/1 Ask Ebonhorn to Tell You the Story of Huln
					provider = { "n", 98825 },	-- Spiritwalker Ebonhorn
				}),
				objective(2, {	-- 0/25 Legion slain
					providers = {
						{ "n", 97796 },	-- Felguard Legionnaire
						{ "n", 97808 },	-- Infernal Siegebreaker
						{ "n", 98022 },	-- Plague Imp
						{ "n", 109386 },	-- Felguard Legionnaire
						{ "n", 97803 },	-- Plague Imp
						{ "n", 98020 },	-- Felguard Legionnaire
					},
				}),
			},
		}),
		q(39992, {	-- Huln's War - The Nathrezim
			sourceQuests = { 40388 },	-- Huln's War - Shadowsong
			provider = { "n", 97903 },	-- Jarod Shadowsong
			coord = { 31.2, 52.4, 697 },	-- Azshara (Scenario)
			groups = {
				objective(1, {	-- 0/1 Tichondrius defeated
					provider = { "n", 97956 },	-- Tichondrius
					coord = { 33.2, 50.0, AZSHARA },
				}),
				i(130309),	-- Band of Malorne's Chosen
				i(130282),	-- Highmountain Trueshot Cape
				i(257397, {	-- Tauren Storyteller's Frame (DECOR!)
					timeline = { ADDED_11_2_7 },
				}),
			},
		}),
		q(39873, {	-- I Have a Bad Feeling About This
			sourceQuests = { 38912 },	-- The Bloodtotem Tribe
			provider = { "n", 97667 },	-- Navarrogg
			coord = { 39.0, 37.3, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 Investigate the Bloodtotem
					provider = { "o", 244625 },	-- Cup
					coord = { 39.1, 34.8, HIGHMOUNTAIN },
				}),
			},
		}),
		q(40047, {	-- I'll Huff, I'll Puff...
			sourceQuests = { 40244 },	-- That Guy in the Costume
			provider = { "n", 98067 },	-- King Mrgl-Mrgl
			coord = { 42.7, 10.8, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/5 Pufferfish Egg
					provider = { "i", 129183 },	-- Pufferfish Egg
					coord = { 41.8, 9.2, HIGHMOUNTAIN },
					cr = 98037,	-- Pufferfish
				}),
			},
		}),
		q(39867, {	-- I'm Not Lion!
			sourceQuests = { 39123 },	-- Lion Stalkin'
			provider = { "n", 95438 },	-- Ellias
			coord = { 39.9, 52.2, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 Rashar's Right Eye
					provider = { "i", 128933 },	-- Rashar's Right Eye
					coord = { 37.6, 49.0, HIGHMOUNTAIN },
					cr = 97454,	-- Rashar
				}),
				--
				i(133810),	-- Recipe: Salt and Pepper Shank [Rank 1] (RECIPE!)
			},
		}),
		q(40219, {	-- In Defiance of Deathwing
			sourceQuests = { 39575 },	-- The Path of Huln
			provider = { "n", 99153 },	-- Spiritwalker Ebonhorn
			coord = { 42.8, 28.7, 657 },	-- Path of Huln
			groups = {
				objective(1, {	-- 0/1 Vision of Scales
					provider = { "o", 250916 },	-- Highmountain Brazier
					coord = { 48.1, 73.2, HIGHMOUNTAIN },
				}),
				objective(2, {	-- 0/1 Vision of the Hammer
					provider = { "o", 250978 },	-- Highmountain Brazier
				}),
				objective(3, {	-- 0/1 Vision of Hope
					provider = { "o", 250979 },	-- Highmountain Brazier
				}),
			},
		}),
		q(39489, {	-- Invading Spelunkers
			sourceQuests = { 39661 },	-- Lifespring Cavern
			qgs = {
				96520,	-- Jale Rivermane
				96038,	-- Jale Rivermane
			},
			coord = { 38.4, 61.3, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/7 Drogbar or Earth Furies slain
					providers = {
						{ "n", 95866 },	-- Drogbar Manathirster
						{ "n", 95916 },	-- Violent Crageater
					},
					coords = {
						{ 37.6, 59.6, HIGHMOUNTAIN },
						{ 37.8, 58.6, HIGHMOUNTAIN },
					},
				}),
			},
		}),
		q(39490, {	-- Infestation
			sourceQuests = { 38911 },	-- The Rivermane Tribe
			provider = { "n", 95191 },	-- Farmer Maya
			coord = { 43.6, 59.8, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/10 Diseased Grub slain
					provider = { "n", 94688 },	-- Diseased Grub
					coord = { 42.2, 58.4, HIGHMOUNTAIN },
				}),
				objective(2, {	-- 0/3 Overgrown Larva slain
					provider = { "n", 94691 },	-- Overgrown Larva
					coord = { 43.6, 57.8, HIGHMOUNTAIN },
				}),
			},
		}),
		q(40594, {	-- Justice Rains from Above
			sourceQuests = { 42512 },	-- Highmountain Stands
			provider = { "n", 97407 },	-- Lasan Skyhorn
			coord = { 53.2, 64.3, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 Mount the War Eagle
					provider = { "n", 100712 },	-- War Eagle
					coord = { 53.2, 64.2, HIGHMOUNTAIN },
				}),
				objective(2, {	-- 0/100% Bomb the Understone Forces
					providers = {
						{ "n", 97217 },	-- Understone Earthrender
						{ "n", 97235 },	-- Understone Rocklord
						{ "n", 97241 },	-- Understone Breacher
						{ "n", 97316 },	-- Rivermane Shaman <Rivermane Tribe>
						{ "n", 97498 },	-- Highmountain Warbrave
					},
				}),
			},
		}),
		q(39661, {	-- Lifespring Cavern
			sourceQuests = {
				39614,	-- Fish Out of Water
				39277,	-- Spray and Prey
				39316,	-- Trapped Tauren
			},
			provider = { "n", 95956 },	-- Jale Rivermane
			coord = { 41.1, 61.5, HIGHMOUNTAIN },
		}),
		q(39123, {	-- Lion Stalkin'
			sourceQuests = {
				40170,	-- Amateur Hour
			},
			provider = { "n", 94409 },	-- Hemet Nesingwary
			coord = { 40.0, 52.2, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/10 Pinerock Prowlers and Pinerock Stalkers slain
					provider = { "n", 94149 },	-- Pinerock Prowler
					coord = { 41.6, 48.6, HIGHMOUNTAIN },
				}),
			},
		}),
		q(39178, {	-- Moose on the Loose
			sourceQuests = { 39124 },	-- Moose Shootin'
			provider = { "n", 94101 },	-- Laeni Silvershot
			coord = { 39.9, 52.2, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 Morashu's Antlers
					provider = { "i", 127767 },	-- Morashu's Antlers
					coord = { 45.6, 42.6, HIGHMOUNTAIN },
					cr = 94694,	-- Morashu
				}),
				--
				i(141647),	-- Medallion of Morashu
			},
		}),
		q(39124, {	-- Moose Shootin'
			sourceQuests = {
				40170,	-- Amateur Hour
			},
			provider = { "n", 94409 },	-- Hemet Nesingwary
			coord = { 40.0, 52.2, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/8 Pinerock Elderhorn slain
					provider = { "n", 94151 },	-- Pinerock Elderhorn
					coord = { 41.8, 48.6, HIGHMOUNTAIN },
				}),
			},
		}),
		q(39572, {	-- Moozy's Adventure
			sourceQuests = { 39323 },	-- Moozy's Sojourn
			provider = { "n", 95130 },	-- Moozy Waterwise
			coord = { 37.5, 64.2, HIGHMOUNTAIN },
			groups = { i(121724) },	-- Whitewater Safety Blanket
		}),
		q(42590, {	-- Moozy's Reunion
			sourceQuests = { 39572 },	-- Moozy's Adventure
			provider = { "n", 96084 },	-- Sella Waterwise
			coord = { 46.1, 54.6, 750 },	-- Thunder Totem
			groups = {
				objective(1, {	-- 0/1 Find Ethel Waterwise
					provider = { "n", 107726 },	-- Ethel Waterwise
				}),
				objective(2, {	-- 0/1 Reunite Ethel Waterwise with Her Family
					provider = { "n", 96084 },	-- Sella Waterwise
					coord = { 40.0, 58.0, HIGHMOUNTAIN },
				}),
				i(245453, {	-- Whitewash River Basket (DECOR!)
					timeline = { ADDED_11_2_7 },
				}),
			},
		}),
		q(39323, {	-- Moozy's Sojourn
			sourceQuests = {
				39490,	-- Infestation
				39491,	-- Ormgul the Pestilent
				39272,	-- Poisoned Crops
			},
			provider = { "n", 96083 },	-- Rordan Waterwise
			coord = { 40.2, 64.1, HIGHMOUNTAIN },
		}),
		q(42596, {	-- Mountainstrider Round-Up
			sourceQuests = { 38909 },	-- Get to High Ground
			provider = { "n", 97854 },	-- Liza Galestride
			coord = { 53.5, 45.7, 750 },	-- Thunder Totem
			groups = {
				objective(1, {	-- 0/3 Frightened Mountainstrider returned
					provider = { "n", 107680 },	-- Frightened Mountainstrider
					coord = { 45.0, 65.0, HIGHMOUNTAIN },
				}),
			},
		}),
		q(40102, {	-- Murlocs: The Next Generation
			sourceQuests = {
				40047,	-- I'll Huff, I'll Puff...
				40045,	-- Nature vs. Nurture
				40049,	-- Slime Time
			},
			provider = { "n", 98067 },	-- King Mrgl-Mrgl
			coord = { 42.7, 10.8, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 Murky's Egg opened
					provider = { "n", 89630 },	-- Murky's Egg
					coord = { 42.6, 10.8, HIGHMOUNTAIN },
				}),
				objective(2, {	-- 0/10 Cavemoss Clacker slain
					provider = { "n", 98194 },	-- Cavemoss Clacker
					coord = { 46.8, 12.0, HIGHMOUNTAIN },
				}),
				i(133818),	-- Recipe: Barracuda Mrglgagh [Rank 1] (RECIPE!)
			},
		}),
		q(40045, {	-- Nature vs. Nurture
			sourceQuests = { 40244 },	-- That Guy in the Costume
			provider = { "n", 98067 },	-- King Mrgl-Mrgl
			coord = { 42.7, 10.8, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/10 Tadpole trust gained
					provider = { "n", 98046 },	-- Swamprock Tadpole
					coord = { 43.8, 8.8, HIGHMOUNTAIN },
				}),
			},
		}),
		q(39781, {	-- Neltharion's Lair: Death to the Underking
			sourceQuests = { 39780 },	-- The Underking
			provider = { "n", 93846 },	-- Mayla Highmountain
			coord = { 53.1, 70.1, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 Speak with Navarrogg
					provider = { "n", 97304 },	-- Navarrogg <Stonedark Leader>
					coord = { 49.6, 68.4, HIGHMOUNTAIN },
				}),
				objective(2, {	-- 0/1 Hammer of Khaz'goroth
					provider = { "i", 128765 },	-- Hammer of Khaz'goroth
					cr = 91007,	-- Dargrul <The Underking>
				}),
			},
		}),
		q(39859, {	-- Note-Eating Goats
			sourceQuests = {
				40217,	-- An Offering of Ammo
				39417,	-- Rating Razik
			},
			provider = { "n", 94434 },	-- Addie Fizzlebog
			coord = { 39.9, 52.2, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 The Rocky Hills of Highmountain
					provider = { "i", 128864 },	-- The Rocky Hills of Highmountain
					coord = { 40.8, 52.8, HIGHMOUNTAIN },
					cr = 98808,	-- Sated Hillstrider
				}),
				--
				i(130320),	-- Addie's Ink-Stained Satchel
			},
		}),
		q(39133, {	-- No Time to Talk
			sourceQuests = { 38909 },	-- Get to High Ground
			provider = { "n", 94561 },	-- Warbrave Nava
			coord = { 49.0, 55.2, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/8 Enraged Ambershards slain
					providers = {
						{ "n", 94507 },	-- Enraged Ambershard
						{ "n", 102468 },	-- Enraged Umbralshard
					},
					coords = {
						{ 51.0, 52.6, HIGHMOUNTAIN },
						{ 52.0, 54.2, HIGHMOUNTAIN },
					},
				}),
			},
		}),
		q(39318, {	-- Nursing the Wounds
			sourceQuests = { 38913 },	-- The Skyhorn Tribe
			provider = { "n", 93841 },	-- Lasan Skyhorn
			coord = { 52.4, 44.7, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 Find Windmaster Julan
					provider = { "n", 95403 },	-- Windmaster Julan <Skyhorn Tribe>
					coord = { 53.6, 48.2, HIGHMOUNTAIN },
				}),
			},
		}),
		q(40230, {	-- Oh, the Clawdacity!
			sourceQuests = {
				40047,	-- I'll Huff, I'll Puff...
				40045,	-- Nature vs. Nurture
				40049,	-- Slime Time
			},
			provider = { "n", 98067 },	-- King Mrgl-Mrgl
			coord = { 42.7, 10.8, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 Clawdayshus slain
					provider = { "n", 98809 },	-- Clawdayshus
					coord = { 49.6, 15.8, HIGHMOUNTAIN },
				}),
				i(258221, {	-- Driftwood Junk Pile (DECOR!)
					timeline = { ADDED_12_0_0 },
				}),
				i(132113),	-- Pufferfish Demolition Greaves (Cloth)
				i(132110),	-- Pufferfish Demolition Greaves (Plate)
				i(132111),	-- Pufferfish Demolition Legguards
				i(132112),	-- Pufferfish Demolition Legwraps
				i(132115),	-- Slime-Stacked Mantle
				i(132116),	-- Slime-Stacked Shoulderguards
				i(132117),	-- Slime-Stacked Shoulderpads
				i(132114),	-- Slime-Stacked Shoulderplates
			},
		}),
		q(39491, {	-- Ormgul the Pestilent
			sourceQuests = { 38911 },	-- The Rivermane Tribe
			provider = { "n", 93833 },	-- Jale Rivermane
			coord = { 43.6, 59.8, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 Bug Sprayer
					provider = { "i", 128397 },	-- Bug Sprayer
					coord = { 42.2, 58.2, HIGHMOUNTAIN },
					cr = 95935,	-- Ormgul the Pestilent
				}),
				--
				i(121657),	-- Snowblind Treads
				i(121659),	-- Drogstitch Footwraps
				i(121658),	-- Whitewater Sabatons
				i(121656),	-- Thunderpeak Warboots
				i(121729),	-- Ormgul's Bug Sprayer
				i(121731),	-- Poison-Resistant Pumpkin
				i(121727),	-- Cleansed Poison Idol
			},
		}),
		q(39391, {	-- Pet Rocks
			sourceQuests = { 39381 },	-- Rock Troll in a Hard Place
			provider = { "n", 95421 },	-- Navarrogg
			coord = { 45.1, 32.4, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 Rescue Shard
					provider = { "n", 95273 },	-- Shard
					coord = { 43.4, 28.4, HIGHMOUNTAIN },
				}),
				objective(2, {	-- 0/1 Rescue Gravel
					provider = { "n", 95276 },	-- Gravel
					coord = { 43.4, 33.6, HIGHMOUNTAIN },
				}),
				objective(3, {	-- 0/1 Rescue Frag
					provider = { "n", 95272 },	-- Frag
					coord = { 45.2, 27.6, HIGHMOUNTAIN },
				}),
			},
		}),
		q(39272, {	-- Poisoned Crops
			sourceQuests = { 38911 },	-- The Rivermane Tribe
			provider = { "n", 95191 },	-- Farmer Maya
			coord = { 43.6, 59.8, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/4 Poison Idol destroyed
					providers = {
						{ "n", 94965 },	-- Poison Idol
						{ "n", 99434 },	-- Poison Idol
						{ "n", 99436 },	-- Poison Idol
						{ "n", 99433 },	-- Poison Idol
						{ "n", 99435 },	-- Poison Idol
					},
				}),
			},
		}),
		q(39386, {	-- Procuring a Prototype
			description = WITHOUT_USING_THE_PARTY_SYNC_FEATURE_YOU_CANNOT_DESCRIPTION,
			sourceQuests = {
				39178,	-- Moose on the Loose
				40228,	-- Scout it Out
			},
			altQuests = { 39417 },	-- Rating Razik
			provider = { "n", 94409 },	-- Hemet Nesingwary
			coord = { 40.0, 52.2, HIGHMOUNTAIN },
			isBreadcrumb = true,
		}),
		q(39417, {	-- Rating Razik
			description = WITHOUT_USING_THE_PARTY_SYNC_FEATURE_YOU_CANNOT_93AA3_DESCRIPTION,
			sourceQuests = { 39656 },	-- Wolf Pack Attack
			altQuests = { 39386 },	-- Procuring a Prototype
			provider = { "n", 96513 },	-- Razik Gazbolt
			coord = { 57.6, 56.6, HIGHMOUNTAIN },
			isBreadcrumb = true,
		}),
		q(39860, {	-- Rite of Blood
			sourceQuests = { 39455 },	-- Cave of the Blood Trial
			provider = { "n", 93836 },	-- Torok Bloodtotem
			coord = { 59.1, 31.8, 653 },	-- Cave of the Blood Trial
			groups = {
				objective(1, {	-- 0/1 Approach Navarrogg to Begin the Ritual
					provider = { "n", 95259 },	-- Navarrogg <Stonedark Leader>
					coord = { 37.0, 39.2, HIGHMOUNTAIN },
				}),
				i(121669),	-- Snowblind Leggings
				i(121671),	-- Drogstitch Legguards
				i(121670),	-- Whitewater Leggings
				i(121668),	-- Thunderpeak Legguards
				i(121730),	-- Ironbull's Sacrifice
				i(121726),	-- Navarrogg's Guidance
				i(121728),	-- Stonedark Insignia
			},
		}),
		q(39381, {	-- Rock Troll in a Hard Place
			sourceQuests = { 39860 },	-- Rite of Blood
			provider = { "n", 96286 },	-- Navarrogg
			coord = { 41.4, 82.3, 653 },	-- Cave of the Blood Trial
		}),
		q(38910, {	-- Rocs vs Eagles
			sourceQuests = { 39318 },	-- Nursing the Wounds
			provider = { "n", 93841 },	-- Lasan Skyhorn
			coord = { 52.4, 44.7, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/7 Captive Great Eagle rescued
					provider = { "n", 94991 },	-- Captive Great Eagle
					coord = { 50.6, 42.6, HIGHMOUNTAIN },
				}),
			},
		}),
		q(40228, {	-- Scout It Out
			sourceQuests = {
				40216,	-- A Hunter at Heart
				39392,	-- Bear Huntin'
				39123,	-- Lion Stalkin'
				39124,	-- Moose Shootin'
			},
			provider = { "n", 94409 },	-- Hemet Nesingwary
			coord = { 40.0, 52.2, HIGHMOUNTAIN },
			qi = 130074,	-- Flare Gun (PQI!)
			groups = {
				objective(1, {	-- 0/1 Irewing slain
					provider = { "n", 95762 },	-- Irewing
					coord = { 43.4, 45.0, HIGHMOUNTAIN },
				}),
				--
				i(121672),	-- Lead-Studded Robes
				i(121655),	-- Lead-Studded Vest
				i(121654),	-- Lead-Studded Chestguard
				i(121653),	-- Lead-Studded Chestplate
				i(130276),	-- Pinerock Trader's Amice
				i(130277),	-- Pinerock Trader's Shoulderpads
				i(130278),	-- Pinerock Trader's Shoulderguards
				i(130279),	-- Pinerock Trader's Shoulderplates
			},
		}),
		q(38916, {	-- Secrets of Highmountain
			sourceQuests = { 39992 },	-- Huln's War - The Nathrezim
			provider = { "n", 98825 },	-- Spiritwalker Ebonhorn
			coord = { 74.8, 75.0, 652 },	-- Thunder Totem
		}),
		q(39764, {	-- Shiny, But Deadly
			provider = { "n", 97094 },	-- Apprentice Rosalyn
			coord = { 51.8, 82.0, 654 },	-- Mucksnout Den
			groups = {
				objective(1, {	-- 0/7 Soul Chamber
					provider = { "i", 128752 },	-- Soul Chamber
					crs = {
						97064,	-- Mucksnout Scavenger
						97103,	-- Mucksnout Collector
						97661,	-- Mucksnout Aggressor
						97812,	-- Mucksnout Hoarder
						97813,	-- Mucksnout Hoarder
					},
				}),
			},
		}),
		q(40049, {	-- Slime Time
			sourceQuests = { 40244 },	-- That Guy in the Costume
			provider = { "n", 98067 },	-- King Mrgl-Mrgl
			coord = { 42.7, 10.8, HIGHMOUNTAIN },
		}),
		q(39277, {	-- Spray and Prey
			sourceQuests = { 39496 },	-- The Flow of the River
			provider = { "n", 95956 },	-- Jale Rivermane
			coord = { 41.2, 61.5, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/6 Drogbar sprayed
					provider = { "i", 127988 },	-- Bug Sprayer
				}),
				--
				i(130291),	-- Snowblind Gloves
				i(130292),	-- Drogstitch Grips
				i(130293),	-- Whitewater Gloves
				i(130294),	-- Thunderpeak Handguards
				i(141637),	-- Snowblind Raiment
				i(141636),	-- Drogstitch Tunic
				i(141635),	-- Whitewater Hauberk
				i(141634),	-- Thunderpeak Chestguard
			},
		}),
		q(40229, {	-- Step into the Dark
			sourceQuests = { 39426 },	-- Blood Debt
			provider = { "n", 96453 },	-- Navarrogg
			coord = { 49.4, 23.9, HIGHMOUNTAIN },
		}),
		q(39425, {	-- Stonedark Crystal
			sourceQuests = { 39381 },	-- Rock Troll in a Hard Place
			provider = { "n", 95421 },	-- Navarrogg
			coord = { 45.1, 32.4, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 Stonedark Focus
					provider = { "i", 128343 },	-- Stonedark Focus
					crs = {
						95290,	-- Feltotem Warmonger
						96289,	-- Bloodtotem Warmonger
						96307,	-- Feltotem Warmonger
						96423,	-- Feltotem Bloodsinger
						96615,	-- Feltotem Demonkindre
						98904,	-- Bloodtotem Warmonger
						100054,	-- Feltotem Warmonger
						100055,	-- Feltotem Bloodsinger
						104323,	-- Feltotem Bonehound
						104328,	-- Feltotem Bloodbinder
					},
				}),
			},
		}),
		q(39439, {	-- Stonedark Relics
			sourceQuests = { 39440 },	-- You Lift, Brul?
			provider = { "n", 95799 },	-- Damrul the Stronk
			coord = { 52.3, 61.6, 659 },	-- Stonedark Grotto
			groups = {
				objective(1, {	-- 0/1 Chains of Resistance
					providers = {
						{ "i", 128697 },	-- Chains of Resistance
						{ "o", 243971 },	-- Chains of Resistance
					},
					coord = { 76.3, 54.6, 659 },
				}),
				objective(2, {	-- 0/1 Wheel of Fortitude
					providers = {
						{ "i", 128703 },	-- Wheel of Fortitude
						{ "o", 243972 },	-- Wheel of Fortitude
					},
					coord = { 73.3, 75.2, 659 },
				}),
				objective(3, {	-- 0/1 Rod of Bearing
					providers = {
						{ "i", 128704 },	-- Rod of Bearing
						{ "o", 243973 },	-- Rod of Bearing
					},
					coord = { 54.7, 73.6, 659 },
				}),
			},
		}),
		q(40071, {	-- Tamer Takedown
			provider = { "n", 94068 },	-- Oren Windstrider
			coord = { 50.9, 36.6, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 Tamer Korgrul slain
					provider = { "n", 94051 },	-- Tamer Korgrul
					coord = { 49.2, 42.0, HIGHMOUNTAIN },
				}),
				i(121681),	-- Snowblind Wristwraps
				i(121684),	-- Drogstitch Bracers
				i(121683),	-- Whitewater Ringmail Cuffs
				i(121682),	-- Thunderpeak Wristguards
				i(121721),	-- Korgrul's Taming Chain
			},
		}),
		q(40244, {	-- That Guy in the Costume
			sourceQuests = { 40228 },	-- Scout it Out
			provider = { "n", 94409 },	-- Hemet Nesingwary
			coord = { 40.0, 52.2, HIGHMOUNTAIN },
			isBreadcrumb = true,
			groups = {
				objective(1, {	-- 0/1 Speak with Tamara Sigmund
					provider = { "n", 94973 },	-- Tamara Sigmund <Flight Master>
					coord = { 40.2, 52.6, HIGHMOUNTAIN },
				}),
			},
		}),
		q(39579, {	-- The Backdoor
			sourceQuests = { 39577 },	-- An Ancient Secret
			provider = { "n", 96270 },	-- Ebyssian
			coord = { 61.2, 72.0, 657 },	-- Path of Huln
			groups = {
				i(133137),	-- Wisps of Illusion
				i(133138),	-- Time-Lost Dragon Heart
				i(133139),	-- Feltotem Sigil
				i(133141),	-- Flawless Kun-Lai Blossom
				i(133136),	-- Glory of Highmountain
				i(133142),	-- Stonedark Brul Brand
				i(133143),	-- Spark of Khaz'goroth
				i(133144),	-- Memory of Neltharion
				i(133146),	-- The Four Winds
				i(133129),	-- Smoldering Crux
				i(245456, {	-- Warbrave's Brazier (DECOR!)
					timeline = { ADDED_11_2_7 },
				}),
			},
		}),
		q(38912, {	-- The Bloodtotem Tribe
			sourceQuests = { 38909 },	-- Get to High Ground
			provider = { "n", 93826 },	-- Mayla Highmountain
			coord = { 55.0, 63.0, 652 },	-- Thunder Totem
		}),
		q(45564, {	-- The Burning Birds
			sourceQuests = {
				47018,	-- Beast Mastery: Rumblings Near Feltotem
				45560,	-- Destruction: Rumblings Near Feltotem
				47020,	-- Discipline: Rumblings Near Feltotem
				47019,	-- Windwalker: Rumblings Near Feltotem
			},
			provider = { "n", 117225 },	-- Navarrogg
			coord = { 35.6, 24.0, HIGHMOUNTAIN },
			classes = {
				HUNTER,		-- Beast Mastery
				MONK,		-- Windwalker
				PRIEST,		-- Discipline
				WARLOCK,	-- Destruction
			},
			_drop = { "classes", "c" },	-- Hide classes Blizz API insists can get the quest
			groups = {
				objective(1, {	-- 0/5 Fel Infusing Totem
					providers = {
						{ "i", 143778 },	-- Fel Infusing Totem
						{ "o", 267032 },	-- Fel Infusing Totem
					},
					coords = {
						{ 31.8, 24.6, HIGHMOUNTAIN },
						{ 31.9, 23.4, HIGHMOUNTAIN },
						{ 32.0, 23.5, HIGHMOUNTAIN },
						{ 32.6, 25.9, HIGHMOUNTAIN },
						{ 32.7, 24.8, HIGHMOUNTAIN },
						{ 33.5, 23.5, HIGHMOUNTAIN },
						{ 33.9, 25.6, HIGHMOUNTAIN },
						{ 34.3, 24.7, HIGHMOUNTAIN },
						{ 34.5, 22.6, HIGHMOUNTAIN },
					},
				}),
				objective(2, {	-- 0/1 Meet Navarrogg near Feltotem.
					provider = { "n", 117531 },	-- Met Navarrogg at Feltotem
				}),
			},
		}),
		q(39026, {	-- The Drogbar
			sourceQuests = { 42104 },	-- The Underking Comes
			provider = { "n", 93805 },	-- Spiritwalker Ebonhorn
			coord = { 38.6, 68.3, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/8 Drogbar in Riverbend defeated
					providers = {
						{ "n", 94846 },	-- Bitestone Rockcrusher
						{ "n", 102274 },	-- Bitestone Raider
						{ "n", 103067 },	-- Bitestone Slinger
					},
					coords = {
						{ 38.6, 68.4, HIGHMOUNTAIN },
						{ 39.2, 70.4, HIGHMOUNTAIN },
						{ 39.4, 68.4, HIGHMOUNTAIN },
					},
				}),
			},
		}),
		q(45587, {	-- The Feltotem Menace
			sourceQuests = { 45575 },	-- Village of the Corruptors
			provider = { "n", 117292 },	-- Navarrogg
			classes = {
				HUNTER,		-- Beast Mastery
				MONK,		-- Windwalker
				PRIEST,		-- Discipline
				WARLOCK,	-- Destruction
			},
			lvl = 110,
			_drop = { "classes", "c" },	-- Hide classes Blizz API insists can get the quest
		}),
		q(39496, {	-- The Flow of the River
			sourceQuests = {
				39490,	-- Infestation
				39491,	-- Ormgul the Pestilent
				39272,	-- Poisoned Crops
			},
			provider = { "n", 93833 },	-- Jale Rivermane
			coord = { 43.6, 59.8, HIGHMOUNTAIN },
			groups = {
				i(245409, {	-- Dried Whitewash Corn (DECOR!)
					timeline = { ADDED_11_2_7 },
				}),
			},
		}),
		q(39769, {	-- The Gates of Wax
			sourceQuests = {
				39768,	-- Candle to the Grave
				39765,	-- Wax On, Wax Off
			},
			provider = { "n", 96984 },	-- Oenia Skyhorn
			coord = { 54.7, 44.9, HIGHMOUNTAIN },
		}),
		q(39580, {	-- The High Chieftain
			sourceQuests = { 39579 },	-- The Backdoor
			provider = { "n", 108305 },	-- Mayla Highmountain
			coord = { 47.4, 84.7, HIGHMOUNTAIN },
		}),
		q(39575, {	-- The Path of Huln
			sourceQuests = { 38916 },	-- Secrets of Highmountain
			provider = { "n", 94571 },	-- Spiritwalker Ebonhorn
			coord = { 44.9, 65.6, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 Escort Spiritwalker Ebonhorn to the Path of Huln
					provider = { "n", 96164 },	-- Spiritwalker Ebonhorn
					coord = { 44.8, 65.6, HIGHMOUNTAIN },
				}),
			},
		}),
		q(38911, {	-- The Rivermane Tribe
			sourceQuests = { 38907 },	-- Keepers of the Hammer
			provider = { "n", 93826 },	-- Mayla Highmountain
			coord = { 54.8, 63.2, 652 },	-- Thunder Totem
		}),
		q(39862, {	-- The Siegebrul
			sourceQuests = { 38915 },	-- Battle of Snowblind Mesa
			provider = { "n", 97301 },	-- Navarrogg
			coord = { 53.3, 64.0, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 Siegebrul Olgrul slain
					provider = { "n", 97546 },	-- Siegebrul Olgrul <Mightstone Leader>
					coord = { 52.6, 57.0, HIGHMOUNTAIN },
				}),
			},
		}),
		q(39387, {	-- The Skies of Highmountain
			sourceQuests = { 39322 },	-- The Witchqueen
			provider = { "n", 95410 },	-- Lasan Skyhorn
			coord = { 45.7, 39.1, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 Meet Lasan at Thunder Totem
					provider = { "n", 98773 },	-- Lasan Skyhorn <Skyhorn Chieftain>
					coord = { 46.4, 58.6, HIGHMOUNTAIN },
				}),
				objective(2, {	-- 0/1 Wait for Lasan to finish his ritual
					provider = { "n", 99225 },	-- Lasan Skyhorn <Skyhorn Chieftain>
				}),
				i(257401, {	-- Skyhorn Banner (DECOR!)
					timeline = { ADDED_11_2_7 },
				}),
			},
		}),
		q(38913, {	-- The Skyhorn Tribe
			sourceQuests = { 38909 },	-- Get to High Ground
			provider = { "n", 93826 },	-- Mayla Highmountain
			coord = { 55.0, 63.0, 652 },	-- Thunder Totem
		}),
		q(39773, {	-- The Soulkeeper's Fate
			provider = { "n", 97094 },	-- Apprentice Rosalyn
			coord = { 51.8, 82.0, 654 },	-- Mucksnout Den
			groups = {
				objective(1, {	-- 0/1 Find Soulkeeper Uriah
					provider = { "n", 97095 },	-- Soulkeeper Uriah
					coord = { 38.8, 43.6, HIGHMOUNTAIN },
				}),
			},
		}),
		q(40167, {	-- The Story of Huln
			sourceQuests = { 40515 },	-- A Walk With the Spirits
			provider = { "n", 98825 },	-- Spiritwalker Ebonhorn
			coord = { 74.8, 75.0, 652 },	-- Thunder Totem
		}),
		q(45726, {	-- The Tainted Marsh
			sourceQuests = { 45564 },	-- The Burning Birds
			provider = { "n", 117249 },	-- Navarrogg
			coord = { 31.3, 25.1, HIGHMOUNTAIN },
			classes = {
				HUNTER,		-- Beast Mastery
				MONK,		-- Windwalker
				PRIEST,		-- Discipline
				WARLOCK,	-- Destruction
			},
			_drop = { "classes", "c" },	-- Hide classes Blizz API insists can get the quest
			groups = {
				objective(1, {	-- 0/1 Get a ride to the Marshlands
					provider = { "n", 117607 },	-- Got Ride from Navarrogg
				}),
				objective(2, {	-- 0/5 Cleansed Spirits
					provider = { "i", 143863 },	-- Fel Exfoliator
				}),
			},
		}),
		q(39321, {	-- The Three
			sourceQuests = { 38910 },	-- Rocs vs Eagles
			provider = { "n", 95410 },	-- Lasan Skyhorn
			coord = { 52.3, 36.5, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 Ragi the Hexxer slain
					provider = { "n", 95194 },	-- Ragi the Hexxer
					coord = { 52.4, 33.4, HIGHMOUNTAIN },
				}),
				objective(2, {	-- 0/1 Agara Deathsong slain
					provider = { "n", 95195 },	-- Agara Deathsong
					coord = { 50.2, 32.2, HIGHMOUNTAIN },
				}),
				objective(3, {	-- 0/1 Ugla the Hag slain
					provider = { "n", 95196 },	-- Ugla the Hag
					coord = { 50.4, 35.4, HIGHMOUNTAIN },
				}),
				i(121665),	-- Snowblind Cowl
				i(121667),	-- Drogstitch Hood
				i(121666),	-- Whitewater Helmet
				i(121664),	-- Thunderpeak Faceguard
				i(130303),	-- Snowblind Footwraps
				i(130304),	-- Drogstitch Boots
				i(130305),	-- Whitewater Boots
				i(130306),	-- Thunderpeak Greatboots
			},
		}),
		q(39780, {	-- The Underking
			sourceQuests = { 40594 },	-- Justice Rains from Above
			provider = { "n", 97407 },	-- Lasan Skyhorn
			coord = { 53.1, 68.7, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 Meet with Mayla Highmountain
					provider = { "n", 97352 },	-- Mayla Highmountain <High Chieftain>
					coord = { 53.2, 70.0, HIGHMOUNTAIN },
				}),
				objective(2, {	-- 0/1 Wrath of Dargrul slain
					provider = { "n", 97266 },	-- Wrath of Dargrul
					coord = { 53.2, 70.4, HIGHMOUNTAIN },
				}),
				i(121675),	-- Snowblind Mantle
				i(121673),	-- Drogstitch Spaulders
				i(121676),	-- Whitewater Amice
				i(121674),	-- Thunderpeak Shoulderguards
				i(130269),	-- Snowblind Helm
				i(130270),	-- Drogstitch Cowl
				i(130271),	-- Whitewater Headguard
				i(130272),	-- Thunderpeak Greathelm
				i(245461, {	-- Tauren Vertical Windmill (DECOR!)
					timeline = { ADDED_11_2_7 },
				}),
			},
		}),
		q(42104, {	-- The Underking Comes
			sourceQuests = { 39498 },	-- High Water
			provider = { "n", 97662 },	-- Jale Rivermane
			coord = { 40.3, 71.6, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/10 Rivermane Tauren evacuated
					provider = { "n", 100520 },	-- Rivermane Tauren
					coord = { 39.8, 70.2, HIGHMOUNTAIN },
				}),
			},
		}),
		q(39322, {	-- The Witchqueen
			sourceQuests = {
				39429,	-- Assaulting the Haglands
				39321,	-- The Three
			},
			provider = { "n", 95410 },	-- Lasan Skyhorn
			coord = { 49.2, 36.5, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 High Crawliac slain
					provider = { "n", 95153 },	-- High Crawliac <The Witchqueen>
					coord = { 46.2, 39.8, HIGHMOUNTAIN },
				}),
				i(133093),	-- Crawliac Charming Draught
				i(133104),	-- Errant Mana
				i(133094),	-- Heart of the Witchqueen
				i(133105),	-- Skyhorn Survivalist's Blood
				i(133095),	-- Crawliac Death Scream
				i(133106),	-- Fleshrender Roc Essence
				i(133096),	-- Scorched Skyhorn Shawl
				i(133107),	-- Cinderwitch Flame-Song
				i(133097),	-- Haglands Ice Shard
				i(133108),	-- Frosted Great Eagle Egg
				i(133092),	-- Honor of the Skyhorn
				i(133103),	-- Lasan's Hope
				i(133098),	-- Rockcrawler Jaw
				i(133109),	-- Lasan's Determination
				i(133099),	-- Darkfeather Seedling
				i(133110),	-- Hex-Cleansed Charm
				i(133100),	-- Crawliac Hexrune
				i(133111),	-- Vengeful Skyhorn Spirit
				i(133102),	-- Julan's Suppressing Wind
				i(133113),	-- Skyhorn Eagle Feather
			},
		}),
		q(44055, {	-- They Have a Pitlord
			provider = { "n", 108504 },	-- Marius Felbane
			coord = { 29.7, 40.1, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 Kuglaroth slain
					provider = { "n", 112419 },	-- Kuglaroth
					coord = { 32.4, 30.2, HIGHMOUNTAIN },
				}),
				i(140726),	-- Hood of the Spurious Journey
				i(140728),	-- Kuglaroth's Helm
				i(140724),	-- Pit Lord Stompers
				i(140727),	-- Helm of the Fel Shaman
				i(140723),	-- Felmonger's Treads
				i(140722),	-- Marius' Soles of Slaying
				i(140725),	-- Adventurer's Excellent Circlet
				i(140721),	-- Tehd's Well-Traveled Slippers
			},
		}),
		q(39588, {	-- They Will Pay With Blood
			sourceQuests = { 39381 },	-- Rock Troll in a Hard Place
			provider = { "n", 95421 },	-- Navarrogg
			coord = { 45.1, 32.4, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/10 Feltotem slain
					providers = {
						{ "n", 95290 },	-- Feltotem Warmonger
						{ "n", 96423 },	-- Feltotem Bloodsinger
						{ "n", 100055 },	-- Feltotem Bloodsinger
						{ "n", 104328 },	-- Feltotem Bloodbinder
						{ "n", 95707 },	-- Torok Bloodtotem <Feltotem Chieftain>
						{ "n", 96615 },	-- Feltotem Demonkindre
						{ "n", 104323 },	-- Feltotem Bonehound
					},
				}),
			},
		}),
		q(39578, {	-- Titanic Showdown
			sourceQuests = { 40219 },	-- In Defiance of Deathwing
			provider = { "n", 108069 },	-- Spiritwalker Ebonhorn
			coord = { 49.3, 54.1, 657 },	-- Path of Huln
			groups = {
				objective(2, {	-- 0/1 Deathwing banished
					provider = { "n", 97056 },	-- Vision of Deathwing
					coord = { 48.4, 75.0, HIGHMOUNTAIN },
				}),
				i(121662),	-- Snowblind Handwraps
				i(121660),	-- Drogstitch Gloves
				i(121663),	-- Whitewater Gauntlets
				i(121661),	-- Thunderpeak Gauntlets
				i(130312),	-- Explorer's Delving Loop
			},
		}),
		q(40520, {	-- To See the Past
			sourceQuests = { 40167 },	-- The Story of Huln
			provider = { "n", 98825 },	-- Spiritwalker Ebonhorn
			coord = { 74.8, 75.0, 652 },	-- Thunder Totem
			groups = {
				objective(1, {	-- 0/1 Bottle of Airspark
					provider = { "i", 132247 },	-- Bottle of Airspark
				}),
				objective(2, {	-- 0/1 Mu'sha's Tears
					providers = {
						{ "i", 132248 },	-- Mu'sha's Tears
						{ "o", 245620 },	-- Mu'sha's Tears
					},
					coords = {
						{ 48.4, 55.8, HIGHMOUNTAIN },
						{ 57.6, 10.6, 750 },
					},
				}),
				objective(3, {	-- 0/1 Darkshard Crystal
					provider = { "i", 132246 },	-- Darkshard Crystal
					coord = { 45.0, 53.4, HIGHMOUNTAIN },
					cr = 100445,	-- Darkshard Crystal
				}),
				i(132247, {	-- Bottle of Airspark (QI!)
					coord = { 35.4, 23.4, 750 },	-- Thunder Totem
					cr = 100437,	-- Lanna Skyspark
				}),
				i(132246, {	-- Darkshard Crystal (QI!)
					coord = { 45.1, 53.5, HIGHMOUNTAIN },
					crs = {
						100418,	-- Darkshard Crystal
						100445,	-- Darkshard Crystal
					},
				}),
			},
		}),
		q(39316, {	-- Trapped Tauren
			sourceQuests = { 39496 },	-- The Flow of the River
			provider = { "n", 95186 },	-- Angler Creel
			coord = { 41.2, 61.5, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 Tauren released
					provider = { "o", 243368 },	-- Wooden Barricade
					coord = { 42.8, 63.1, HIGHMOUNTAIN },
				}),
			},
		}),
		q(39456, {	-- Unexpected Allies
			sourceQuests = { 40229 },	-- Step Into the Dark
			provider = { "n", 95392 },	-- Navarrogg
			coord = { 39.6, 53.8, 659 },	-- Stonedark Grotto
			groups = {
				objective(1, {	-- 0/1 Meet Navarrogg at Thunder Totem
					provider = { "n", 99619 },	-- Navarrogg <Stonedark Leader>
					coord = { 45.4, 60.2, HIGHMOUNTAIN },
				}),
				objective(2, {	-- 0/1 Wait for Navarrogg to finish the ritual
					provider = { "n", 99624 },	-- Navarrogg <Stonedark Leader>
				}),
			},
		}),
		q(45575, {	-- Village of the Corruptors
			sourceQuests = { 45726 },	-- The Tainted Marsh
			provider = { "n", 117249 },	-- Navarrogg
			coord = { 31.3, 25.1, HIGHMOUNTAIN },
			classes = {
				HUNTER,		-- Beast Mastery
				MONK,		-- Windwalker
				PRIEST,		-- Discipline
				WARLOCK,	-- Destruction
			},
			_drop = { "classes", "c" },	-- Hide classes Blizz API insists can get the quest
			groups = {
				objective(1, {	-- 0/4 Kill Feltotem Infusers
					provider = { "n", 117353 },	-- Feltotem Infuser
					coord = { 29.2, 30.0, HIGHMOUNTAIN },
				}),
			},
		}),
		q(39765, {	-- Wax On, Wax Off
			provider = { "n", 96984 },	-- Oenia Skyhorn
			coord = { 54.7, 45.0, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 Skull of Bossing Around
					provider = { "i", 128753 },	-- Skull of Bossing Around
					coord = { 56.8, 45.4, HIGHMOUNTAIN },
					cr = 96800,	-- Bluewax Skullcaptain
				}),
			},
		}),
		q(39372, {	-- Witch of the Wood
			sourceQuests = { 38912 },	-- The Bloodtotem Tribe
			provider = { "n", 95256 },	-- Oakin Ironbull
			coord = { 39.3, 37.0, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 Witch of the Wood slain
					provider = { "n", 95311 },	-- Witch of the Wood
					coord = { 41.2, 28.0, HIGHMOUNTAIN },
				}),
			},
		}),
		q(39656, {	-- Wolf Pack Attack
			sourceQuests = { 39670 },	-- Critter Scatter Shot
			provider = { "n", 96513 },	-- Razik Gazbolt
			coord = { 57.6, 56.5, HIGHMOUNTAIN },
			qi = 128651,	-- Critter Hand Cannon (PQI!)
			groups = {
				objective(1, {	-- 0/6 Icefang Packleaders killed
					provider = { "n", 97957 },	-- Icefang Packleader
					coord = { 57.6, 54.0, HIGHMOUNTAIN },
				}),
				i(131933),	-- Critter Hand Cannon (TOY!)
			},
		}),
		q(39134, {	-- Wrathshard
			sourceQuests = { 38909 },	-- Get to High Ground
			provider = { "n", 94561 },	-- Warbrave Nava
			coord = { 49.0, 55.2, HIGHMOUNTAIN },
			groups = {
				objective(1, {	-- 0/1 Wrathshard slain
					provider = { "n", 94509 },	-- Wrathshard
					coord = { 53.8, 54.4, HIGHMOUNTAIN },
				}),
				i(121678),	-- Snowblind Cord
				i(121680),	-- Drogstitch Belt
				i(121679),	-- Whitewater Cinch
				i(121677),	-- Thunderpeak Girdle
				i(130299),	-- Snowblind Leggings
				i(130300),	-- Drogstitch Breeches
				i(130301),	-- Whitewater Legwraps
				i(130302),	-- Thunderpeak Legplates
			},
		}),
		q(39440, {	-- You Lift, Brul?
			sourceQuests = { 40229 },	-- Step Into the Dark
			provider = { "n", 95799 },	-- Damrul the Stronk
			coord = { 51.5, 62.3, 659 },	-- Stonedark Grotto
			groups = {
				objective(2, {	-- 0/1 Return Weights to Damrul
					provider = { "n", 95799 },	-- Damrul the Stronk
					coord = { 44.8, 23.8, HIGHMOUNTAIN },
				}),
			},
		}),
		n(BONUS_OBJECTIVES, sharedData({
			sharedDescription = "This can be completed in party-sync with a character who is in Chromie Time for Legion.",
			lockCriteria = {
				-- #if AFTER DF
				1, "lvl", 60,
				-- #else
				1, "lvl", 45,
				-- #endif
			},
		}, {
			-- TODO: Check SQ, also probably can't do after a certain level
			q(39274),	-- Defend the Riverlands
			q(39576),	-- Echoes of Deathwing
			q(40050),	-- Shipwreck Cove
			q(39317),	-- Siege of Crawliac
			q(40316),	-- The Screeching Crag
			q(42373),	-- Vengeance for the Stonedark
			q(39371),	-- Witches of the Sky
		})),
	}),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.LEGION, {
	m(BROKEN_ISLES, {
		m(HIGHMOUNTAIN, {
			n(FACTIONS, {
				n(EMISSARY_QUESTS, {
					q(46796, { timeline = { ADDED_7_2_0 } }),	-- Paragon of Highmountain
				}),
			}),
			n(QUESTS, {
				q(40609),	-- 7.0 Highmountain - Vignette - Windripper Peak - Taurson - Tracking Quest Credit - See Treasure (JLW/RKS). Triggered after killing The Beastly Boxer
				-- q(40610),	-- HQT Collect 40 treasures in Highmountain achievement
				-- q(40612),	-- 7.0 Highmountain - Vignette - Amateur Hunters - Tracking Quest Credit - See Treasure (JAP) - NYI. Triggered after killing Irewing during Scout It Out
				q(39991),	-- Blessing of Cenarius - being blessed by Cenarius during "Huln's War - Shadowsong" (questID 40388)
				q(43957),	-- Jade Darkhaven
				q(42715),	-- Frost DK - Highmountain Event
				q(42571),	-- Shaman Shrine - Highmountain Earth 01
				q(42572),	-- Shaman Shrine - Highmountain Earth 02
				q(42578),	-- Shaman Shrine - Highmountain Wind 01
				q(42579),	-- Shaman Shrine - Highmountain Wind 02
				q(41246),	-- Snowblind Mesa Phased Terrain Tracking Quest - when Snowblind Mesa phases during "Highmountain Stands" (questID 42512)
			}),
		}),
	}),
}));
