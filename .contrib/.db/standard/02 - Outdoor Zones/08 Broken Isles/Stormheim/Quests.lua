---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(BROKEN_ISLES, STORMHEIM, {
	n(QUESTS, {
		q(40002, {	-- A Familiar Fate
			sourceQuests = { 40001 },	-- Knocking on Valor's Door
			qgs = {
				91743,	-- Circle of Binding
				97979,	-- Vethir
			},
			coord = { 65.8, 59.4, STORMHEIM },
			groups = {
				objective(3, {	-- 0/1 Jailer's Shard
					provider = { "i", 129106 },	-- Jailer's Shard
					coord = { 65.4, 57.8, STORMHEIM },
					cr = 97890,	-- Dravax
				}),
			},
		}),
		q(39385, {	-- A Gift for Greymane
			sourceQuests = { 38872 },	-- The Dark Lady's Bidding
			provider = { "o", 243454 },	-- Gilnean Heavy Explosive
			coord = { 57.6, 71.9, STORMHEIM },
			races = HORDE_ONLY,
			groups = {
				objective(1, {	-- 0/3 Explosives Planted
					provider = { "o", 243455 },	-- Plant Explosives
					coord = { 58.3, 71.0, STORMHEIM },
				}),
				objective(3, {	-- 0/1 Detonator
					provider = { "i", 128287 },	-- Detonator
				}),
				--
				i(129226),	-- Dreadsworn Armplates
				i(132762),	-- Dreadsworn Shoulderplates
				i(129225),	-- Runespeaker's Bracers
				i(132765),	-- Runespeaker's Mantle
				i(129228),	-- Runesworn Armbands
				i(132764),	-- Runesworn Shoulderguards
				i(129227),	-- Stormborn Cuffs
				i(132763),	-- Stormborn Monnion
			},
		}),
		q(38312, {	-- A Grapple a Day (Alliance)
			sourceQuests = { 38473 },	-- Will of the Thorignir
			provider = { "n", 91222 },	-- Commander Lorna Crowley <Gilneas Brigade>
			coord = { 37.4, 63.8, STORMHEIM },
			races = ALLIANCE_ONLY,
		}),
		q(38612, {	-- A Grapple a Day (Horde)
			sourceQuests = { 38611 },	-- Will of the Thorignir
			provider = { "n", 92561 },	-- Dread-Rider Cullen
			coord = { 44.8, 59.3, STORMHEIM },
			races = HORDE_ONLY,
		}),
		q(38362, {	-- A Grim Trophy
			sourceQuests = {
				38360,	-- The Windrunner's Fate
				38361,	-- Wrath of the Blightcaller
			},
			provider = { "n", 91158 },	-- Nathanos Blightcaller
			coord = { 44.1, 18.1, STORMHEIM },
			races = HORDE_ONLY,
			groups = {
				objective(1, {	-- 0/1 Head of Thane Wildsky
					provider = { "i", 122746 },	-- Head of Thane Wildsky
					coord = { 42.0, 21.6, STORMHEIM },
					cr = 91571,	-- Thane Wildsky
				}),
				i(121499),	-- Footwraps of the Blightcaller
				i(121501),	-- Duskbat Exterminator's Treads
				i(121500),	-- Blighthound Master's Greaves
				i(121498),	-- Sabatons of the Blightcaller
				i(129302),	-- Black Rose Hood
				i(129303),	-- Blighthound Master's Hood
				i(129304),	-- Gryphonstalker's Visage
				i(129305),	-- Wildsky's Unused Helmet
			},
		}),
		q(40078, {	-- A Heavy Burden
			sourceQuests = { 39855 },	-- Paid in Lifeblood
			provider = { "n", 92539 },	-- Havi
			coord = { 60.0, 50.7, STORMHEIM },
			groups = {
				i(133813),	-- Recipe: Pickled Stormray [Rank 1] (RECIPE!)
			},
		}),
		q(40120, {	-- A Murky Fate
			provider = { "n", 98587 },	-- Morheim Ancestor
			coord = { 78.2, 58.5, STORMHEIM },
			qi = 129725,	-- Smoldering Torch (PQI!)
			groups = {
				objective(1, {	-- 0/8 Decaying Corpses burned
					provider = { "n", 98577 },	-- Decaying Corpse
					coord = { 78.8, 61.6, STORMHEIM },
				}),
			},
		}),
		q(38882, {	-- A New Life for Undeath
			sourceQuests = { 39155 },	-- Becoming the Ascendant
			provider = { "n", 94228 },	-- Lady Sylvanas Windrunner
			coord = { 62.5, 68.0, STORMHEIM },
			races = HORDE_ONLY,
			groups = {
				objective(1, {	-- 0/1 Sylvanas Followed
					providers = {
						{ "n", 93628 },	-- Eyir
						{ "n", 117696 },	-- Eyir
					},
					coord = { 65.0, 68.0, STORMHEIM },
				}),
				i(121572),	-- Sylvanas' Barbed Arrow
				i(121568),	-- Blessing of the Banshee Queen
				i(121570),	-- Might of the Forsaken
				i(129342),	-- Curseheart's Cowl
				i(129343),	-- Plaguebringer's Mask
				i(129344),	-- Dark Ranger's Coif
				i(129345),	-- Blightcaller's Braincage
				i(245411, {	-- Dark Ship's Lantern (DECOR!)
					timeline = { ADDED_11_2_7 },
				}),
			},
		}),
		q(39792, {	-- A Stack of Racks
			sourceQuests = {
				39793,	-- Only the Finest
				39787,	-- Rigging the Wager
			},
			provider = { "n", 107675 },	-- Rax Sixtrigger
			coord = { 51.3, 57.2, STORMHEIM },
			groups = {
				objective(1, {	-- 0/8 Meaty Rack of Musken Ribs
					provider = { "i", 138020 },	-- Meaty Rack of Musken Ribs
					coord = { 51.8, 74.8, STORMHEIM },
					cr = 107852,	-- Stout Highlands Runehorn
				}),
			},
		}),
		q(39786, {	-- A Stone Cold Gamble
			sourceQuests = {
				39793,	-- Only the Finest
				39787,	-- Rigging the Wager
			},
			provider = { "n", 107674 },	-- Snaggle Sixtrigger
			coord = { 51.3, 56.9, STORMHEIM },
			groups = {
				objective(1, {	-- 0/1 Stonefang's Jaw
					provider = { "i", 138023 },	-- Stonefang's Jaw
					coord = { 46.4, 60.8, STORMHEIM },
					cr = 107914,	-- Stonefang
				}),
			},
		}),
		q(42639, {	-- A Stone of Blood
			provider = { "n", 108072 },	-- Sir Finley Mrrgglton
			coord = { 74.8, 55.5, STORMHEIM },
			groups = {
				objective(1, {	-- 0/1 Broketooth's Ruby Amulet
					provider = { "i", 138150 },	-- Broketooth's Ruby Amulet
					coord = { 76.0, 49.4, STORMHEIM },
					cr = 108032,	-- Captain Broketooth <The Red Blade>
				}),
			},
		}),
		q(44771, {	-- A Threat Rises
			sourceQuest = 44720,	-- A Call to Action
			provider = { "n", 92539 },	-- Havi
			coord = { 60.2, 50.8, STORMHEIM },
		}),
		q(39594, {	-- A Trial of Might
			sourceQuests = {
				39593,	-- The Shattered Watcher
				39592,	-- A Trial of Will
				39591,	-- A Trial of Valor
			},
			provider = { "n", 96257 },	-- Yotnar
			coord = { 46.6, 44.4, STORMHEIM },
			groups = {
				objective(2, {	-- 0/1 Yotnar Defeated
					provider = { "n", 96175 },	-- Yotnar
					coord = { 49.4, 42.8, STORMHEIM },
				}),
			},
		}),
		q(39591, {	-- A Trial of Valor
			sourceQuests = { 39590 },	-- Ahead of the Game
			provider = { "o", 243836 },	-- Yotnar's Head
			coord = { 46.7, 44.4, STORMHEIM },
			groups = {
				objective(1, {	-- 0/1 Learn about the Trial of Valor
					provider = { "o", 243801 },	-- Powered Console
					coord = { 50.6, 44.9, STORMHEIM },
				}),
			},
		}),
		q(39592, {	-- A Trial of Will
			sourceQuests = { 39590 },	-- Ahead of the Game
			provider = { "o", 243836 },	-- Yotnar's Head
			coord = { 46.7, 44.4, STORMHEIM },
			groups = {
				objective(1, {	-- 0/1 Learn about the Trial of Will
					provider = { "o", 243802 },	-- Powered Console
					coord = { 48.7, 47.7, STORMHEIM },
				}),
			},
		}),
		q(38412, {	-- Above the Winter Moonlight (Alliance)
			sourceQuests = { 38342 },	-- Another Way
			provider = { "n", 91558 },	-- Commander Lorna Crowley <Gilneas Brigade>
			coord = { 45.7, 72.9, STORMHEIM },
			races = ALLIANCE_ONLY,
		}),
		q(38618, {	-- Above the Winter Moonlight (Horde)
			sourceQuests = { 38617 },	-- Another Way
			altQuests = {
				44922,	-- Inside the Winter Storm
				44940,	-- Inside the Winter Storm
			},
			provider = { "n", 92569 },	-- Dread-Rider Cullen
			coord = { 45.7, 72.9, STORMHEIM },
			races = HORDE_ONLY,
		}),
		q(39590, {	-- Ahead of the Game
			sourceQuests = { 38331 },	-- Havi's Test
			provider = { "n", 96254 },	-- Havi
			coords = {
				{ 41.8, 43.0, STORMHEIM },
				{ 43.0, 49.2, STORMHEIM },
			},
			groups = {
				objective(1, {	-- 0/1 Gutspill's Head
					providers = {
						{ "i", 128508 },	-- Gutspill's Head
						{ "o", 243840 },	-- Mightstone Banner
					},
					coord = { 44.7, 41.0, STORMHEIM },
					cr = 90747,	-- Slash Gutspill
				}),
				objective(2, {	-- 0/1 Rumblehoof's Head
					providers = {
						{ "i", 128509 },	-- Rumblehoof's Head
						{ "o", 243840 },	-- Mightstone Banner
						{ "o", 243841 },	-- Bloodtotem Standard
					},
					coords = {
						{ 44.7, 41.0, STORMHEIM },
						{ 42.7, 45.7, STORMHEIM },
					},
					crs = {
						90734,	-- Gro Rumblehoof
						90747,	-- Slash Gutspill
					},
				}),
			},
		}),
		q(38342, {	-- Another Way (Alliance)
			sourceQuests = { 38410 },	-- Impalement Insurance (A)
			provider = { "n", 91553 },	-- Commander Lorna Crowley <Gilneas Brigade>
			coord = { 46.2, 70.3, STORMHEIM },
			races = ALLIANCE_ONLY,
			groups = {
				objective(1, {	-- 0/1 Gunnlaug Scaleheart slain
					provider = { "n", 91240 },	-- Gunnlaug Scaleheart
					coord = { 46.2, 72.2, STORMHEIM },
				}),
			},
		}),
		q(38617, {	-- Another Way (Horde)
			sourceQuests = { 38615 },	-- Impalement Insurance (H)
			provider = { "n", 92573 },	-- Dread-Rider Cullen
			coord = { 47.0, 71.7, STORMHEIM },
			races = HORDE_ONLY,
			groups = {
				objective(1, {	-- 0/1 Gunnlaug Scaleheart slain
					provider = { "n", 91240 },	-- Gunnlaug Scaleheart
					coord = { 46.2, 72.2, STORMHEIM },
				}),
			},
		}),
		q(38053, {	-- Assault and Battery
			sourceQuests = { 39800 },	-- Greymane's Gambit
			provider = { "n", 90866 },	-- Tinkmaster Overspark
			coord = { 33.6, 50.8, STORMHEIM },
			races = ALLIANCE_ONLY,
			groups = {
				objective(1, {	-- 0/1 Transponder Battery
					provider = { "i", 122295 },	-- Transponder Battery
					coord = { 35.2, 54.0, STORMHEIM },
					cr = 90902,	-- Dread-Rider Malwick
				}),
				--
				i(134554),	-- Runespeaker's Gloves
				i(134555),	-- Runesworn Grips
				i(134556),	-- Stormborn Gloves
				i(134557),	-- Dreadsworn Gauntlets
				i(134558),	-- Runespeaker's Robes
				i(134559),	-- Runesworn Chestguard
				i(134560),	-- Stormborn Tunic
				i(134561),	-- Dreadsworn Chestguard
			},
		}),
		q(39092, {	-- Becoming the Ascendant (Alliance)
			sourceQuests = { 39063 },	-- Shielded Secrets
			provider = { "n", 95921 },	-- Commander Lorna Crowley
			coord = { 60.5, 65.0, STORMHEIM },
			races = ALLIANCE_ONLY,
			groups = {
				objective(1, {	-- 0/1 Commune with the Statue
					providers = {
						{ "o", 242994 },	-- Eyir's Helm
						{ "o", 242995 },	-- Eyir's Pauldron
						{ "o", 242996 },	-- Eyir's Shield
						{ "o", 242998 },	-- Eyir's Spear
					},
					coords = {
						{ 61.3, 69.4, STORMHEIM },
						{ 60.5, 69.4, STORMHEIM },
						{ 60.5, 66.8, STORMHEIM },
						{ 61.3, 66.8, STORMHEIM },
					},
				}),
			},
		}),
		q(39155, {	-- Becoming the Ascendant (Horde)
			sourceQuests = { 38878 },	-- Shielded Secrets
			provider = { "n", 95611 },	-- Lady Sylvanas Windrunner
			coord = { 60.9, 65.1, STORMHEIM },
			races = HORDE_ONLY,
			groups = {
				objective(1, {	-- 0/1 Commune with the statue
					providers = {
						{ "o", 242994 },	-- Eyir's Helm
						{ "o", 242995 },	-- Eyir's Pauldron
						{ "o", 242996 },	-- Eyir's Shield
						{ "o", 242998 },	-- Eyir's Spear
					},
					coords = {
						{ 61.3, 69.4, STORMHEIM },
						{ 60.5, 69.4, STORMHEIM },
						{ 60.5, 66.8, STORMHEIM },
						{ 61.3, 66.8, STORMHEIM },
					},
				}),
			},
		}),
		q(38808, {	-- Bjornharta
			sourceQuests = {
				39788,	-- The Runewood's Revenge
				38778,	-- Turn the Keys
			},
			provider = { "n", 93231 },	-- Vydhar
			coord = { 68.4, 54.2, STORMHEIM },
			groups = {
				objective(1, {	-- 0/4 Engorged Bear Heart
					provider = { "i", 124503 },	-- Engorged Bear Heart
					coord = { 69.6, 54.6, STORMHEIM },
					cr = 93095,	-- Voracious Bear
				}),
				--
				i(129335),	-- Runespeaker's Cuffs
				i(129336),	-- Runesworn Bindings
				i(129337),	-- Stormborn Bracers
				i(129338),	-- Dreadsworn Wristguards
				i(129353),	-- Tender Hjarta Loop
			},
		}),
		q(39595, {	-- Blood and Gold
			qs = 128512,	-- Challenger's Tribute (QS!)
			crs = {
				100435,	-- Bloodtotem Flameheart
				108309,	-- Bloodtotem Flameheart
				96229,	-- Bloodtotem Skirmisher
				108289,	-- Bloodtotem Skirmisher
				96129,	-- Felskorn Raider
				108309,	-- Felskorn Raider
				100433,	-- Mightstone Rockcaller
				96236,	-- Mightstone Savage
				108283,	-- Mightstone Savage
			},
			qi = 128511,	-- Challenger's Tribute (PQI!)
			groups = {
				objective(1, {	-- 0/1 Challenger's Tribute
					providers = {
						{ "i", 128512 },	-- Challenger's Tribute
						{ "o", 243841 },	-- Bloodtotem Standard
						{ "o", 243840 },	-- Mightstone Banner
						{ "o", 243841 },	-- Bloodtotem Standard
						{ "o", 243842 },	-- Tideskorn Banner
					},
					coords = {
						{ 42.7, 45.7, STORMHEIM },
						{ 44.7, 41.0, STORMHEIM },
						{ 45.3, 48.3, STORMHEIM },
					},
					crs = {
						96129,	-- Felskorn Raider
						96229,	-- Bloodtotem Skirmisher
						96236,	-- Mightstone Savage
						100433,	-- Mightstone Rockcaller
						100435,	-- Bloodtotem Flameheart
						108283,	-- Mightstone Savage
						108289,	-- Bloodtotem Skirmisher
						108306,	-- Felskorn Raider
						108309,	-- Bloodtotem Flameheart
					},
				}),
			},
		}),
		q(38052, {	-- Boarded!
			sourceQuests = { 39800 },	-- Greymane's Gambit
			provider = { "n", 90749 },	-- Sky Admiral Rogers
			coord = { 33.7, 50.9, STORMHEIM },
			races = ALLIANCE_ONLY,
			groups = {
				objective(1, {	-- 0/8 Forsaken slain
					providers = {
						{ "n", 90899 },	-- Forsaken Bat-Rider
						{ "n", 92224 },	-- Forsaken Deathstalker
						{ "n", 114717 },	-- Forsaken Bat-Rider
					},
					coords = {
						{ 32.2, 50.0, STORMHEIM },
						{ 32.2, 49.8, STORMHEIM },
						{ 34.2, 55.2, STORMHEIM },
					},
				}),
			},
		}),
		q(38816, {	-- Breaking the Bonespeakers
			sourceQuests = {
				38811,	-- Judgment Day
				39791,	-- Lay Them to Rest
			},
			provider = { "n", 93446 },	-- Shieldmaiden Iounn
			coord = { 68.0, 48.6, STORMHEIM },
			groups = {
				objective(1, {	-- 0/15 Bonespeaker allies slain
					providers = {
						{ "n", 93070 },	-- Bonespeaker Carver
						{ "n", 108230 },	-- Bonespeaker Mystic
						{ "n", 108940 },	-- Ancient Boneservant
						{ "n", 93071 },	-- Bonespeaker Mystic
						{ "n", 108939 },	-- Bonespeaker Cleaver
						{ "n", 114547 },	-- Ancient Bonethrall
					},
				}),
			},
		}),
		q(40004, {	-- Break the Spine
			sourceQuests = { 40002 },	-- A Familiar Fate
			provider = { "n", 97979 },	-- Vethir
			coord = { 65.8, 59.4, STORMHEIM },
			groups = {
				objective(1, {	-- 0/1 Garzareth slain
					provider = { "n", 97822 },	-- Garzareth
					coord = { 69.2, 65.8, STORMHEIM },
				}),
				objective(2, {	-- 0/1 Karuas slain
					provider = { "n", 97859 },	-- Karuas
					coord = { 68.2, 68.6, STORMHEIM },
				}),
				objective(3, {	-- 0/1 Muorg slain
					provider = { "n", 97944 },	-- Muorg
					coord = { 66.8, 67.8, STORMHEIM },
				}),
				objective(4, {	-- 0/1 Ravathes slain
					provider = { "n", 97942 },	-- Ravathes
					coord = { 71.2, 64.6, STORMHEIM },
				}),
			},
		}),
		q(38337, {	-- Built to Scale (A)
			qs = 122610,	-- Storm Drake Scale (QS!)
			coord = { 44.5, 67.7, STORMHEIM },	-- Hrydshal, General area where Drakes can be found
			races = ALLIANCE_ONLY,
			crs = {
				91202,	-- Stormwing Drake
				91920,	-- Stormwing Drake
				91486,	-- Stormwing Drake
			},
			groups = {
				objective(1, {	-- 0/50 Storm Drake Scale
					providers = {
						{ "i", 122609 },	-- Storm Drake Scale
						{ "o", 206306 },	-- Whelp Cage
						{ "o", 206306 },	-- Whelp Cage
						{ "o", 245667 },	-- Whelp Cage
						{ "o", 251257 },	-- Tideskorn Harpoon Launcher
					},
					coords = {
						{ 45.2, 71.2, STORMHEIM },
						{ 43.2, 69.0, STORMHEIM },
						{ 43.6, 68.1, STORMHEIM },
					},
					crs = {
						91202,	-- Stormwing Drake
						91486,	-- Stormwing Drake
						91799,	-- Juvenile Stormwing
					},
				}),
				i(129320),	-- Charged Stormwing Robes
				i(129321),	-- Electrified Stormwing Vest
				i(129322),	-- Humming Stormwing Chest
				i(129323),	-- Stormwing Plate Chestguard
				i(121521),	-- Charged Stormwing Belt
				i(121520),	-- Electrified Stormwing Cord
				i(121522),	-- Humming Stormwing Wrap
				i(121519),	-- Reinforced Stormwing Waistguard
			},
		}),
		q(38616, {	-- Built to Scale (H)
			qs = 124037,	-- Storm Drake Scale (QS!)
			coord = { 44.5, 67.7, STORMHEIM },	-- Hrydshal, General area where Drakes can be found
			races = HORDE_ONLY,
			crs = {
				91202,	-- Stormwing Drake
				91920,	-- Stormwing Drake
				91486,	-- Stormwing Drake
			},
			groups = {
				objective(1, {	-- 0/50 Storm Drake Scale
					providers = {
						{ "i", 122609 },	-- Storm Drake Scale
						{ "o", 206306 },	-- Whelp Cage
						{ "o", 245667 },	-- Whelp Cage
						{ "o", 251257 },	-- Tideskorn Harpoon Launcher
					},
					coords = {
						{ 45.2, 71.2, STORMHEIM },
						{ 43.2, 69.0, STORMHEIM },
						{ 43.6, 68.1, STORMHEIM },
					},
					crs = {
						91202,	-- Stormwing Drake
						91486,	-- Stormwing Drake
						91799,	-- Juvenile Stormwing
					},
				}),
				i(129320),	-- Charged Stormwing Robes
				i(129321),	-- Electrified Stormwing Vest
				i(129322),	-- Humming Stormwing Chest
				i(129323),	-- Stormwing Plate Chestguard
				i(121521),	-- Charged Stormwing Belt
				i(121520),	-- Electrified Stormwing Cord
				i(121522),	-- Humming Stormwing Wrap
				i(121519),	-- Reinforced Stormwing Waistguard
			},
		}),
		q(38873, {	-- Clear the Deck!
			sourceQuests = { 38872 },	-- The Dark Lady's Bidding
			provider = { "n", 93603 },	-- Nathanos Blightcaller
			coord = { 54.9, 72.5, STORMHEIM },
			races = HORDE_ONLY,
		}),
		q(39060, {	-- Combustible Contagion
			sourceQuests = { 39059 },	-- To Catch a Banshee
			provider = { "n", 94318 },	-- Genn Greymane
			coord = { 71.5, 59.9, STORMHEIM },
			races = ALLIANCE_ONLY,
			groups = {
				i(127295),	-- Blazing Torch (QI!)
			},
		}),
		q(38624, {	-- Cry Thunder!
			sourceQuests = { 39652 },	-- Where Dragons Rule
			provider = { "n", 92218 },	-- Thrymjaris
			coord = { 40.8, 80.8, STORMHEIM },
			groups = {
				objective(2, {	-- 0/150 God-King's Minions
					providers = {
						{ "n", 92312 },	-- Drekirjar Galeborn
						{ "n", 92361 },	-- Felscale Dominator
						{ "n", 92367 },	-- Tideskorn Longaxe
						{ "n", 92381 },	-- Drekirjar Shieldbearer
						{ "n", 92359 },	-- Drekirjar Felblade
						{ "n", 92362 },	-- Felscale Subduer
						{ "n", 92374 },	-- Drekirjar Galeborn
						{ "n", 92384 },	-- Tideskorn Worker
					},
				}),
				objective(3, {	-- 0/1 Felscale Pilferer
					provider = { "n", 92364 },	-- Felscale Pilferer
					coord = { 44.8, 77.4, STORMHEIM },
				}),
				objective(4, {	-- 0/1 Stormwing Drake
					provider = { "n", 92375 },	-- Stormwing Drake
				}),
				objective(5, {	-- 0/1 Stormwing Drake
					provider = { "n", 92392 },	-- Stormwing Drake
				}),
			},
		}),
		q(39472, {	-- Cut Out the Heart
			icon = 134269,
			sourceQuests = { 39855 },	-- Paid in Lifeblood
			provider = { "o", 243700 },	-- Forsaken Battle Plans
			coord = { 72.3, 61.0, STORMHEIM },
			races = ALLIANCE_ONLY,
			groups = {
				objective(1, {	-- 0/1 Apothecary Curseheart slain
					provider = { "n", 93987 },	-- Apothecary Curseheart <Royal Apothecary Society>
					coord = { 75.0, 61.8, STORMHEIM },
				}),
				i(129252),	-- Lorna's Bracelet
				i(129255),	-- Worgen Kings Wraps
				i(129256),	-- Shotgun Rider's Bracers
				i(129257),	-- Greywatch Vambraces
				i(129250),	-- Shotgun Rider's Shoulderpads
				i(129251),	-- Lorna's Mantle
				i(129253),	-- Greywatch Spaulders
				i(129254),	-- Worgen King Shoulderguards
			},
		}),
		q(42447, {	-- Dances With Ravenbears
			sourceQuests = {
				42445,	-- Nithogg's Tribute
				42446,	-- Singed Feathers
			},
			provider = { "n", 107498 },	-- Cukkaw
			coord = { 49.8, 32.5, STORMHEIM },
			groups = {
				i(129361),	-- Blackfeather Handwraps
				i(129363),	-- Blackfeather Gloves
				i(129364),	-- Blackfeather Grips
				i(129365),	-- Blackfeather Handguards
				i(129249),	-- Dreadsworn Greatbelt
				i(129248),	-- Stormborn Waistguard
				i(129247),	-- Runesworn Girdle
				i(129246),	-- Runespeaker's Cinch
			},
		}),
		q(39153, {	-- Dreadwake's Dilemma
			sourceQuests = { 38872 },	-- The Dark Lady's Bidding
			provider = { "n", 93603 },	-- Nathanos Blightcaller
			coord = { 54.9, 72.5, STORMHEIM },
			races = HORDE_ONLY,
			groups = {
				objective(1, {	-- 0/10 Greywatch worgen slain
					providers = {
						{ "n", 93860 },	-- Greywatch Infiltrator <Gilneas Brigade>
						{ "n", 94825 },	-- Greywatch Infiltrator <Gilneas Brigade>
						{ "n", 109635 },	-- Greywatch Saboteur <Gilneas Brigade>
						{ "n", 94614 },	-- Greywatch Saboteur <Gilneas Brigade>
						{ "n", 109633 },	-- Greywatch Infiltrator <Gilneas Brigade>
					},
				}),
			},
		}),
		q(39789, {	-- Eating Into Our Business
			provider = { "n", 97258 },	-- Ootasa Galehoof
			coord = { 51.4, 56.9, STORMHEIM },
			groups = {
				objective(1, {	-- 0/10 Duskpelt worg slain
					providers = {
						{ "n", 97091 },	-- Duskpelt Snarler
						{ "n", 107753 },	-- Duskpelt Alpha
					},
					coords = {
						{ 50.4, 55.8, STORMHEIM },
						{ 48.0, 56.8, STORMHEIM },
					},
				}),
			},
		}),
		q(39122, {	-- Ending the New Beginning
			sourceQuests = { 39092 },	-- Becoming the Ascendant
			provider = { "n", 95804 },	-- Genn Greymane
			coord = { 62.2, 68.1, STORMHEIM },
			races = ALLIANCE_ONLY,
			groups = {
				i(129258),	-- Sylvanas' Broken Arrow
				i(129259),	-- Bane of the Darklady
				i(129260),	-- Tenacity of Cursed Blood
				i(129346),	-- Stylish Gilnean Collar
				i(129347),	-- Raging Worgen Hood
				i(129348),	-- Wall Watcher's Coif
				i(129349),	-- Refined Rage Headcage
			},
		}),
		q(38308, {	-- Eyes in the Overlook
			sourceQuests = { 38362 },	-- A Grim Trophy
			provider = { "o", 244453 },	-- Cullen's Scouting Report
			coord = { 36.7, 31.0, STORMHEIM },
			races = HORDE_ONLY,
			lvl = 98,
			groups = {
				objective(1, {	-- 0/1 SI:7 Intel
					provider = { "i", 122581 },	-- SI:7 Intel
				}),
			},
		}),
		q(40568, {	-- Fury of the Storm
			sourceQuests = {
				38412,	-- Above the Winter Moonlight (Alliance)
				38618,	-- Above the Winter Moonlight (Horde)
			},
			qgs = {
				91249,	-- Vethir
				96465,	-- Vethir
			},
			coord = { 44.7, 77.4, STORMHEIM },
			groups = {
				objective(1, {	-- 0/10 Drekirjar vrykul slain
					providers = {
						{ "n", 91244 },	-- Felskorn Trapper
						{ "n", 91566 },	-- Felskorn Executioner
					},
					coords = {
						{ 49.0, 81.0, STORMHEIM },
						{ 49.0, 80.8, STORMHEIM },
					},
				}),
			},
		}),
		q(40072, {	-- Halls of Valor: Securing the Aegis
			sourceQuests = { 40005 },	-- Stormheim's Salvation
			provider = { "n", 97988 },	-- Havi
			coord = { 70.2, 69.1, STORMHEIM },
			groups = {
				objective(2, {	-- 0/1 Odyn defeated
					provider = { "n", 95676 },	-- Odyn
				}),
			},
		}),
		q(38331, {	-- Havi's Test
			sourceQuests = {
				38210,	-- The Ancient Trials (Alliance)
				38459,	-- The Ancient Trials (Horde)
			},
			provider = { "n", 96254 },	-- Havi
			coords = {
				{ 41.8, 43.0, STORMHEIM },
				{ 43.0, 49.2, STORMHEIM },
			},
		}),
		q(38414, {	-- Heart of a Dragon
			sourceQuests = {
				38412,	-- Above the Winter Moonlight (Alliance)
				38618,	-- Above the Winter Moonlight (Horde)
			},
			qgs = {
				91249,	-- Vethir
				96465,	-- Vethir
			},
			coord = { 44.7, 77.4, STORMHEIM },
			groups = {
				objective(2, {	-- 0/1 Azariah slain
					provider = { "n", 91737 },	-- Azariah
					coord = { 41.8, 81.6, STORMHEIM },
				}),
			},
		}),
		q(44721, {	-- Helya's Conquest
			sourceQuest = 44771,	-- A Threat Rises
			provider = { "n", 92539 },	-- Havi
			coord = { 60.2, 50.8, STORMHEIM },
			groups = {
				objective(2, {	-- 0/4 Helarjar Soulthief slain
					provider = { "n", 115291 },	-- Helarjar Soulthief
					coord = { 57.4, 44.8, STORMHEIM },
				}),
				objective(3, {	-- 0/1 Vagnhild slain
					provider = { "n", 114957 },	-- Vagnhild <Soulthief>
					coord = { 56.0, 41.0, STORMHEIM },
				}),
			},
		}),
		q(44922),	-- Inside the Winter Storm <-- Might be HQT, using grappling hook
		q(44940),	-- Inside the Winter Storm <-- Might be HQT, using grappling hook
		q(38410, {	-- Impalement Insurance (Alliance)
			sourceQuests = {
				38318,	-- No Wings Required
				38405,	-- To Weather the Storm
			},
			provider = { "n", 91519 },	-- Commander Lorna Crowley <Gilneas Brigade>
			coord = { 43.8, 68.2, STORMHEIM },
			races = ALLIANCE_ONLY,
			groups = {
				objective(1, {	-- 0/7 Harpoon Launchers Destroyed
					provider = { "o", 251257 },	-- Tideskorn Harpoon Launcher
					coord = { 43.6, 68.1, STORMHEIM },
				}),
				objective(2, {	-- 0/1 High Explosive Grenades
					provider = { "i", 122701 },	-- High Explosive Grenades
				}),
			},
		}),
		q(38615, {	-- Impalement Insurance (Horde)
			sourceQuests = {
				38613,	-- No Wings Required
				38614,	-- To Weather the Storm
			},
			provider = { "n", 92567 },	-- Dread-Rider Cullen
			coord = { 43.7, 67.8, STORMHEIM },
			races = HORDE_ONLY,
			groups = {
				objective(1, {	-- 0/7 Harpoon Launchers Destroyed
					provider = { "o", 251257 },	-- Tideskorn Harpoon Launcher
					coord = { 43.6, 68.1, STORMHEIM },
				}),
				objective(2, {	-- 0/1 High Explosive Grenades
					provider = { "i", 122701 },	-- High Explosive Grenades
				}),
			},
		}),
		q(38811, {	-- Judgment Day
			sourceQuests = {
				38808,	-- Bjornharta
				38810,	-- The Dreaming Fungus
			},
			provider = { "n", 93231 },	-- Vydhar
			coord = { 68.4, 54.2, STORMHEIM },
			groups = {
				objective(1, {	-- 0/1 Judged by Heimir of the Black Fist
					provider = { "n", 92889 },	-- Heimir of the Black Fist <King of the Tideskorn>
					coord = { 67.6, 43.0, STORMHEIM },
				}),
				objective(2, {	-- 0/1 Judged by Rythas the Oracle
					provider = { "n", 92918 },	-- Rythas the Oracle <High Runeseer>
					coord = { 64.8, 46.6, STORMHEIM },
				}),
				objective(3, {	-- 0/1 Judged by Oktel Dragonblood
					provider = { "n", 92920 },	-- Oktel Dragonblood <Thane of the Drekirjar>
					coord = { 66.8, 45.6, STORMHEIM },
				}),
			},
		}),
		q(40001, {	-- Knocking on Valor's Door
			sourceQuests = { 40078 },	-- A Heavy Burden
			provider = { "n", 92539 },	-- Havi
			coord = { 60.0, 50.7, STORMHEIM },
		}),
		q(39791, {	-- Lay Them to Rest
			sourceQuests = {
				38808,	-- Bjornharta
				38810,	-- The Dreaming Fungus
			},
			provider = { "n", 93231 },	-- Vydhar
			coord = { 68.4, 54.2, STORMHEIM },
			groups = {
				objective(1, {	-- 0/6 Restless Ancestor returned to the earth
					provider = { "i", 128772 },	-- Branch of the Runewood
				}),
			},
		}),
		q(38058, {	-- Lightning Rod
			sourceQuests = {
				38053,	-- Assault and Battery
				38052,	-- Boarded!
				38558,	-- See Ya Later, Oscillator
				38036,	-- Supplies From the Skies
			},
			provider = { "n", 90866 },	-- Tinkmaster Overspark
			coord = { 33.7, 50.8, STORMHEIM },
			races = ALLIANCE_ONLY,
		}),
		q(38317, {	-- Masters of Disguise
			sourceQuests = { 38308 },	-- Eyes in the Overlook
			provider = { "n", 113911 },	-- Spymaster Knockwhistle
			coord = { 33.3, 31.4, STORMHEIM },
			races = HORDE_ONLY,
			lvl = 98,
			groups = {
				objective(1, {	-- 0/1 Spymaster Illandris slain
					provider = { "n", 91468 },	-- Spymaster Illandris <SI:7>
					coord = { 34.8, 33.4, STORMHEIM },
				}),
				objective(2, {	-- 0/1 Spymaster Shwayder slain
					provider = { "n", 91460 },	-- Spymaster Shwayder <SI:7>
					coord = { 34.4, 37.4, STORMHEIM },
				}),
				i(129093),	-- Ravenbear Disguise (TOY!)
			},
		}),
		q(43596, {	-- Maw of Souls: Piercing the Mists
			sourceQuests = {
				40046,	-- Scavenging the Shallows
				40044,	-- Shadows in the Mists
				43595,	-- To Honor the Fallen
			},
			qgs = {
				92539,	-- Havi
				97973,	-- Havi
			},
			coords = {	-- can be picked up at either location
				{ 59.0, 42.9, STORMHEIM },
				{ 60.2, 50.8, STORMHEIM },
			},
			lvl = 110,
			groups = {
				i(140618),	-- Helbreaker Amice
				i(140619),	-- Helbreaker Epaulets
				i(140620),	-- Helbreaker Spaulders
				i(140621),	-- Helbreaker Pauldrons
			},
		}),
		q(42445, {	-- Nithogg's Tribute
			sourceQuests = { 42444 },	-- Plight of the Blackfeather
			provider = { "o", 250536 },	-- Intact Greatstag Antler
			coord = { 49.8, 32.5, STORMHEIM },
			groups = {
				objective(1, {	-- 0/8 Intact Greatstag Antler
					provider = { "i", 137610 },	-- Intact Greatstag Antler
					coord = { 51.8, 33.8, STORMHEIM },
					cr = 97516,	-- Foothills Greatstag
				}),
				objective(2, {	-- 0/16 Pristine Eagle Tailfeather
					provider = { "i", 137611 },	-- Pristine Eagle Tailfeather
					coord = { 53.8, 28.4, STORMHEIM },
					cr = 97755,	-- Galecrested Eagle
				}),
			}
		}),
		q(38318, {	-- No Wings Required (Alliance)
			sourceQuests = { 38312 },	-- A Grapple a Day
			provider = { "n", 91481 },	-- Commander Lorna Crowley <Gilneas Brigade>
			coord = { 42.0, 64.4, STORMHEIM },
			races = ALLIANCE_ONLY,
		}),
		q(38613, {	-- No Wings Required (Horde)
			sourceQuests = { 38612 },	-- A Grapple a Day
			provider = { "n", 92566 },	-- Dread-Rider Cullen
			coord = { 46.5, 67.7, STORMHEIM },
			races = HORDE_ONLY,
		}),
		q(39793, {	-- Only the Finest
			sourceQuests = { 39789 },	-- Eating Into Our Business
			provider = { "n", 107675 },	-- Rax Sixtrigger
			coord = { 51.4, 57.0, STORMHEIM },
			groups = {
				objective(1, {	-- 0/18 Patch of Fine Goat Hair
					provider = { "i", 138021 },	-- Patch of Fine Goat Hair
					coord = { 46.8, 33.6, STORMHEIM },
					cr = 97828,	-- Silvertail Mountain Goat
				}),
			},
		}),
		q(38059, {	-- Pins and Needles
			sourceQuests = { 38057 },	-- The Lost Legion
			provider = { "n", 92414 },	-- Knight-Captain Rhodes
			coord = { 77.1, 48.3, 636 },	-- Stormscale Cavern
			races = ALLIANCE_ONLY,
			groups = {
				objective(1, {	-- 0/6 7th Legion Dragoon released
					provider = { "n", 90948 },	-- 7th Legion Dragoon
					coord = { 30.2, 53.0, STORMHEIM },
				}),
			},
		}),
		q(42444, {	-- Plight of the Blackfeather
			provider = { "n", 107499 },	-- Frightened Ravenbear
			coord = { 50.2, 34.1, STORMHEIM },
		}),
		q(38358, {	-- Pump it Up
			provider = { "n", 91590 },	-- Apothecary Withers
			coord = { 36.1, 27.4, STORMHEIM },
			races = HORDE_ONLY,
			groups = {
				objective(1, {	-- 0/1 Containment Unit filled
					provider = { "i", 122702 },	-- Containment Unit
				}),
				i(134554),	-- Runespeaker's Gloves
				i(134555),	-- Runesworn Grips
				i(134556),	-- Stormborn Gloves
				i(134557),	-- Dreadsworn Gauntlets
				i(134558),	-- Runespeaker's Robes
				i(134559),	-- Runesworn Chestguard
				i(134560),	-- Stormborn Tunic
				i(134561),	-- Dreadsworn Chestguard
			},
		}),
		q(42483, {	-- Put It All on Red
			sourceQuests = {
				39792,	-- A Stack of Racks
				39786,	-- A Stone Cold Gamble
			},
			provider = { "n", 107674 },	-- Snaggle Sixtrigger
			coord = { 51.4, 57.3, STORMHEIM },
			groups = {
				objective(1, {	-- 0/1 Steelscale's Fin
					provider = { "i", 138024 },	-- Steelscale's Fin
					coord = { 77.6, 53.0, STORMHEIM },
					cr = 107917,	-- Steelscale
				}),
				--
				title(343),	-- <Name> the Gullible
			},
		}),
		q(38817, {	-- Regal Remains
			sourceQuests = {
				38811,	-- Judgment Day
				39791,	-- Lay Them to Rest
			},
			provider = { "n", 93446 },	-- Shieldmaiden Iounn
			coord = { 68.0, 48.6, STORMHEIM },
			groups = {
				objective(1, {	-- 0/8 Ashildir's Bones
					providers = {
						{ "i", 124512 },	-- Ashildir's Bones
						{ "o", 241870 },	-- Ashildir's Bones
						{ "o", 241871 },	-- Ashildir's Bones
						{ "o", 241872 },	-- Ashildir's Bones
						{ "o", 241873 },	-- Ashildir's Bones
						{ "o", 241874 },	-- Ashildir's Bones
					},
					coords = {
						{ 69.4, 44.3, STORMHEIM },
						{ 69.2, 42.3, STORMHEIM },
						{ 69.6, 41.7, STORMHEIM },
						{ 69.8, 45.7, STORMHEIM },
						{ 70.7, 42.0, STORMHEIM },
						{ 71.2, 45.6, STORMHEIM },
						{ 71.4, 44.5, STORMHEIM },
						{ 72.2, 43.2, STORMHEIM },
						{ 72.9, 43.9, STORMHEIM },
					},
				}),
				--
				i(129229),	-- Runespeaker's Sandals
				i(129231),	-- Stormborn Treads
				i(129230),	-- Runesworn Boots
				i(129232),	-- Dreadsworn Greaves
				i(132757),	-- Runespeaker's Trousers
				i(132759),	-- Runesworn Greaves
				i(132756),	-- Dreadsworn Legplates
				i(132758),	-- Stormborn Legguards
			},
		}),
		q(39984, {	-- Remnants of the Past
			provider = { "o", 244708 },	-- Watcher's Journal
			coord = { 62.9, 48.4, STORMHEIM },
			groups = {
				objective(1, {	-- 0/1 First Clue
					provider = { "o", 244717 },	-- Sten's Log
					coord = { 60.8, 46.1, STORMHEIM },
				}),
				objective(2, {	-- 0/1 Second Clue
					provider = { "o", 244718 },	-- Sigrid's Journal
					coord = { 58.3, 47.0, STORMHEIM },
				}),
				objective(3, {	-- 0/1 Third Clue
					provider = { "o", 244719 },	-- Kjell's Requisition
					coord = { 59.7, 45.0, STORMHEIM },
				}),
				objective(4, {	-- 0/1 Fourth Clue
					provider = { "o", 244720 },	-- Halvir's Roster
					coord = { 60.4, 42.8, STORMHEIM },
				}),
			},
		}),
		q(39787, {	-- Rigging the Wager
			sourceQuests = { 39793 },	-- Only the Finest
			provider = { "n", 107674 },	-- Snaggle Sixtrigger
			coord = { 51.2, 57.1, STORMHEIM },
			groups = {
				objective(1, {	-- 0/1 Spitefeather's Beak
					providers = {
						{ "i", 138022 },	-- Spitefeather's Beak
						{ "o", 244457 },	-- Spitefeather's Rock
					},
					coord = { 48.5, 33.0, STORMHEIM },
					cr = 97124,	-- Spitefeather
				}),
			},
		}),
		q(40046, {	-- Scavenging the Shallows
			sourceQuests = { 39984 },	-- Remnants of the Past
			provider = { "n", 97973 },	-- Havi
			coord = { 59.0, 42.9, STORMHEIM },
			groups = {
				objective(1, {	-- 0/1 Corroded Maritime Plaque
					providers = {
						{ "i", 129174 },	-- Corroded Maritime Plaque
						{ "o", 252239 },	-- Shipwreck Debris
					},
				}),
			},
		}),
		q(38558, {	-- See Ya Later, Oscillator
			sourceQuests = { 39800 },	-- Greymane's Gambit
			provider = { "n", 90866 },	-- Tinkmaster Overspark
			coord = { 33.6, 50.8, STORMHEIM },
			races = ALLIANCE_ONLY,
			groups = {
				objective(1, {	-- 0/1 Crystal Oscillator
					providers = {
						{ "i", 123887 },	-- Crystal Oscillator
						{ "o", 240286 },	-- Crystal Oscillator
					},
					coord = { 33.6, 57.3, STORMHEIM },
				}),
			},
		}),
		q(40044, {	-- Shadows in the Mists
			sourceQuests = { 39984 },	-- Remnants of the Past
			provider = { "n", 97973 },	-- Havi
			coord = { 59.0, 42.9, STORMHEIM },
			groups = {
				objective(1, {	-- 0/1 Captain Sten slain
					provider = { "n", 98014 },	-- Captain Sten <Captain of the Helmouth>
					coord = { 55.6, 46.8, STORMHEIM },
				}),
				objective(2, {	-- 0/1 Sigrid slain
					provider = { "n", 98015 },	-- Sigrid <Captain of the Watch>
					coord = { 54.4, 35.2, STORMHEIM },
				}),
				objective(3, {	-- 0/1 Kjell slain
					provider = { "n", 98016 },	-- Kjell <Harbor Master>
					coord = { 56.8, 35.0, STORMHEIM },
				}),
				objective(4, {	-- 0/1 Halvir slain
					provider = { "n", 98018 },	-- Halvir <Shipwright>
					coord = { 53.8, 42.2, STORMHEIM },
				}),
				i(129350),	-- Sigrid's Phantom Shroud
				i(132773),	-- Dreadsworn Waistguard
				i(132772),	-- Stormborn Cinch
				i(132771),	-- Runesworn Waistguard
				i(132770),	-- Runespeaker's Waistcord
			},
		}),
		q(39063, {	-- Shielded Secrets (Alliance)
			sourceQuests = { 39062 },	-- To Skold-Ashil
			provider = { "n", 93779 },	-- Commander Lorna Crowley
			coord = { 63.5, 61.8, STORMHEIM },
			races = ALLIANCE_ONLY,
			groups = {
				objective(1, {	-- 0/6 Examine Engraved Shields
					providers = {
						{ "o", 242673 },	-- Engraved Shield
						{ "o", 251557 },	-- Engraved Shield
						{ "o", 251558 },	-- Engraved Shield
						{ "o", 251559 },	-- Engraved Shield
						{ "o", 251560 },	-- Engraved Shield
						{ "o", 251561 },	-- Engraved Shield
					},
				}),
			},
		}),
		q(38878, {	-- Shielded Secrets (Horde)
			sourceQuests = { 39154 },	-- To Skold-Ashil
			provider = { "n", 94227 },	-- Lady Sylvanas Windrunner
			coord = { 56.8, 66.3, STORMHEIM },
			races = HORDE_ONLY,
			groups = {
				objective(1, {	-- 0/6 Examine Engraved Shields
					providers = {
						{ "o", 242673 },	-- Engraved Shield
						{ "o", 251557 },	-- Engraved Shield
						{ "o", 251558 },	-- Engraved Shield
						{ "o", 251559 },	-- Engraved Shield
						{ "o", 251560 },	-- Engraved Shield
						{ "o", 251561 },	-- Engraved Shield
					},
				}),
			},
		}),
		q(38357, {	-- Side Effects May Include Mild Undeath
			provider = { "n", 91590 },	-- Apothecary Withers
			coord = { 36.1, 27.4, STORMHEIM },
			races = HORDE_ONLY,
			groups = {
				objective(1, {	-- 0/10 Volatile subjects slain
					providers = {
						{ "n", 91563 },	-- Volatile Sailor
						{ "n", 91569 },	-- Volatile Bear
					},
					coords = {
						{ 36.2, 22.6, STORMHEIM },
						{ 33.0, 27.8, STORMHEIM },
					},
				}),
			},
		}),
		q(38060, {	-- Signal Boost
			sourceQuests = { 38058 },	-- Lightning Rod
			races = ALLIANCE_ONLY,
			groups = {
				objective(1, {	-- 0/1 Distress Signal started
					provider = { "n", 92475 },	-- Signal Boost Controller
					coord = { 32.1, 49.8, STORMHEIM },
				}),
				i(129233),	-- Tinkmaster's Spare Shoes
				i(129234),	-- Tinkmaster's Insulated Boots
				i(129235),	-- Tinkmaster's Buzzing Kickers
				i(129236),	-- Tinkmaster's Cog Stompers
				i(129310),	-- Skyfire Hood
				i(129311),	-- Gryphon Rider's Mask
				i(129312),	-- Tinkerer's Thinking Hat
				i(129313),	-- Tinkermaster's Mindvault
			},
		}),
		q(42446, {	-- Singed Feathers
			sourceQuests = { 42444 },	-- Plight of the Blackfeather
			provider = { "n", 107498 },	-- Cukkaw
			coord = { 49.8, 32.5, STORMHEIM },
			groups = {
				objective(1, {	-- 0/8 Rampaging Squallhunter slain
					provider = { "n", 107469 },	-- Rampaging Squallhunter <Brood of Nithogg>
					coord = { 52.0, 34.6, STORMHEIM },
				}),
			},
		}),
		q(39804, {	-- Speaking of Bones
			sourceQuests = { 39803 },	-- The Trials Continue
			provider = { "n", 92539 },	-- Havi
			coord = { 60.0, 50.8, STORMHEIM },
		}),
		q(42645, {	-- Spilling Bad Blood
			sourceQuests = {
				42635,	-- The Mystery of Dreyrgrot
				42639,	-- A Stone of Blood
			},
			provider = { "n", 108072 },	-- Sir Finley Mrrgglton
			coord = { 74.8, 55.5, STORMHEIM },
			groups = {
				objective(1, {	-- 0/8 Blood-Crazed Swashbuckler slain
					provider = { "n", 108030 },	-- Blood-Crazed Swashbuckler <The Red Blade>
					coord = { 72.2, 54.8, STORMHEIM },
				}),
			},
		}),
		q(40003, {	-- Stem the Tide
			sourceQuests = { 40002 },	-- A Familiar Fate
			provider = { "n", 97979 },	-- Vethir
			coord = { 65.8, 59.4, STORMHEIM },
			groups = { i(129161) },	-- Stormforged Horn (QI!)
		}),
		q(39405, {	-- Stories of Battle
			sourceQuests = { 39154 },	-- To Skold-Ashil
			provider = { "o", 251571 },	-- Ashilvara, Verse 1
			coords = {
				{ 58.5, 64.2, STORMHEIM },
				{ 63.5, 64.6, STORMHEIM },
			},
			qi = 126946,	-- Verse of Ashilvara (PQI!)
		}),
		q(44700, {	-- Stormheim (A)
			altQuests = { 39735 },	-- Stormheim (A) from Scouting Map
			provider = { "n", 107460 },	-- Archmage Landon
			coord = { 30.3, 40.6, STORMHEIM },
			races = ALLIANCE_ONLY,
			lvl = 98,
		}),
		q(44701, {	-- Stormheim (H)
			altQuests = { 39864 },	-- Stormheim (H) from Scouting Map
			provider = { "n", 107460 },	-- Archmage Landon
			coord = { 30.3, 40.6, STORMHEIM },
			races = HORDE_ONLY,
			lvl = 98,
		}),
		q(40005, {	-- Stormheim's Salvation
			sourceQuests = {
				40004,	-- Break the Spine
				40003,	-- Stem the Tide
			},
			provider = { "n", 97986 },	-- Vethir
			coord = { 70.2, 69.2, STORMHEIM },
			groups = {
				objective(1, {	-- 0/1 God-King Skovald defeated
					provider = { "n", 92307 },	-- God-King Skovald
					coord = { 70.8, 70.0, STORMHEIM },
				}),
				i(132845),	-- Odyn's Veil
				i(132846),	-- Felbound Plasma
				i(132847),	-- Valgrinn's Heart
				i(132848),	-- Flame of Valhallas
				i(132849),	-- Dravak's Jailing Shard
				i(132844),	-- Embrace of the Valkyra
				i(132850),	-- Stormforged Horn
				i(132851),	-- Sprig of Valhallas
				i(132852),	-- Horn of Helheim
				i(132854),	-- Fel-Tainted Haze
			},
		}),
		q(39775, {	-- Stormforged Grapple Launcher
			qg = 107840,	-- Stormforged Grapple Launcher
			coord = { 33.8, 45.7, STORMHEIM },
			groups = {
				i(138111, {	-- Stormforged Grapple Launcher	// (TOY!) as of 11.2.5
					-- #if BEFORE 11.2.5
					description = "This item can be safely deleted and you'll still be able to interact with the hooks.",
					-- #endif
				}),
			},
		}),
		q(38036, {	-- Supplies From the Skies
			sourceQuests = { 39800 },	-- Greymane's Gambit
			provider = { "n", 90783 },	-- Mishka
			coord = { 33.6, 50.8, STORMHEIM },
			races = ALLIANCE_ONLY,
			groups = {
				objective(1, {	-- 0/5 Skyfire First Aid Kit
					providers = {
						{ "i", 123876 },	-- Skyfire First Aid Kit
						{ "o", 241275 },	-- Skyfire Medical Supplies
					},
					coords = {
						{ 33.8, 57.0, STORMHEIM },
						{ 34.3, 53.6, STORMHEIM },
						{ 34.3, 57.7, STORMHEIM },
						{ 35.0, 53.6, STORMHEIM },
						{ 35.3, 53.3, STORMHEIM },
					},
				}),
			},
		}),
		q(38210, {	-- The Ancient Trials (Alliance)
			sourceQuests = { 38060 },	-- Signal Boost
			provider = { "n", 97306 },	-- Muninn
			coord = { 33.7, 45.9, STORMHEIM },
			races = ALLIANCE_ONLY,
		}),
		q(38459, {	-- The Ancient Trials (Horde)
			sourceQuests = { 38362 },	-- A Grim Trophy
			provider = { "n", 97305 },	-- Huginn
			coord = { 36.8, 30.9, STORMHEIM },
			races = HORDE_ONLY,
		}),
		q(39597, {	-- The Blessing of the Watchers
			sourceQuests = { 39594 },	-- A Trial of Might
			provider = { "n", 96258 },	-- Yotnar
			coord = { 46.3, 44.8, STORMHEIM },
			groups = {
				i(200666, {	-- Storm-Imbued Pole
					timeline = { ADDED_10_0_2 },
					classes = { EVOKER },
				}),
				i(132781),	-- Archived Record of Might
				i(132786),	-- Archived Record of Valor
				i(132791),	-- Archived Record of Will
				i(132775),	-- Blessing of the Watchers
				i(141398),	-- Blessing of the Watchers
				i(132796),	-- Breath of the Vault
				i(132783),	-- Echo of Aggramar
				i(132780),	-- Grasp of the God-King
				i(132777),	-- Offering of Spilled Blood
				i(132779),	-- Pillaged Honor
				i(132790),	-- Rumblehoof's Flameheart
				i(132794),	-- Runetwister Talisman
				i(132778),	-- Skovald's Betrayal
				i(132793),	-- Spark of Will
				i(132792),	-- Tideskorn War Brand
				i(132789),	-- Twisted Tideskorn Rune
				i(132787),	-- Vault Guardian Core
				i(132785),	-- Whispers of the Thorignir
				i(132782),	-- Yotnar's Gratitude
				i(132776),	-- Yotnar's Pride
				i(132788),	-- Yotnar's Turmoil
			},
		}),
		q(38872, {	-- The Dark Lady's Bidding
			sourceQuests = { 39855 },	-- Paid in Lifeblood
			provider = { "n", 93624 },	-- Dread-Rider Cullen
			coord = { 59.9, 51.2, STORMHEIM },
			races = HORDE_ONLY,
			isBreadcrumb = true,
			groups = {
				objective(1, {	-- 0/1 Dread-Rider Cullen slain
					provider = { "n", 93624 },	-- Dread-Rider Cullen
					coord = { 60.0, 51.2, STORMHEIM },
				}),
			},
		}),
		q(38810, {	-- The Dreaming Fungus
			sourceQuests = {
				39788,	-- The Runewood's Revenge
				38778,	-- Turn the Keys
			},
			provider = { "n", 93231 },	-- Vydhar
			coord = { 68.4, 54.2, STORMHEIM },
			groups = {
				objective(1, {	-- 0/8 Soulcap
					providers = {
						{ "i", 124504 },	-- Soulcap
						{ "o", 241866 },	-- Soulthorn
					},
				}),
			},
		}),
		q(38818, {	-- The Final Judgment
			sourceQuests = { 38815 },	-- Waking the Shieldmaiden
			provider = { "n", 93234 },	-- Ashildir
			coord = { 71.4, 42.5, STORMHEIM },
		}),
		q(45524, {	-- The Forgotten Heir
			sourceQuests = { 45523 },	-- To Tame the Drekirjar
			provider = { "n", 116568 },	-- Sigryn
			coord = { 41.4, 71.7, STORMHEIM },
			classes = {
				MAGE,		-- Arcane
				PALADIN,	-- Retribution
				ROGUE,		-- Assassination
				SHAMAN,		-- Enhancement
				WARLOCK,	-- Demonology
			},
			groups = {
				objective(2, {	-- 0/1 Torvald slain
					provider = { "n", 116497 },	-- Torvald
					coord = { 74.2, 85.0, STORMHEIM },
				}),
			},
		}),
		q(46340, {	-- The Gates Are Closed
			sourceQuests = { 45525 },	-- Unanswered Questions
			provider = { "n", 93628 },	-- Eyir
			coords = {
				{ 65.0, 68.0, STORMHEIM },
				{ 73.0, 51.0, 640 },	-- Vault of Eyir
			},
			classes = {
				MAGE,		-- Arcane
				PALADIN,	-- Retribution
				ROGUE,		-- Assassination
				SHAMAN,		-- Enhancement
				WARLOCK,	-- Demonology
			},
		}),
		q(38057, {	-- The Lost Legion
			sourceQuests = {
				38053,	-- Assault and Battery
				38052,	-- Boarded!
				38558,	-- See Ya Later, Oscillator
				38036,	-- Supplies From the Skies
			},
			provider = { "n", 90783 },	-- Mishka
			coord = { 33.7, 50.8, STORMHEIM },
			races = ALLIANCE_ONLY,
		}),
		q(42635, {	-- The Mystery of Dreyrgrot
			provider = { "n", 108072 },	-- Sir Finley Mrrgglton
			coord = { 74.8, 55.5, STORMHEIM },
			groups = {
				objective(1, {	-- 0/4 Ancient Dreyrgrot Tablet
					providers = {
						{ "i", 138149 },	-- Ancient Dreyrgrot Tablet
						{ "o", 251008 },	-- Ancient Dreyrgrot Tablet
						{ "o", 258849 },	-- Ancient Dreyrgrot Tablet
						{ "o", 258850 },	-- Ancient Dreyrgrot Tablet
						{ "o", 258851 },	-- Ancient Dreyrgrot Tablet
					},
					coords = {
						{ 75.3, 52.1, STORMHEIM },
						{ 75.5, 49.0, STORMHEIM },
						{ 75.9, 51.9, STORMHEIM },
						{ 76.2, 49.8, STORMHEIM },
					},
				}),
			},
		}),
		q(38332, {	-- The Ranger Lord
			sourceQuests = { 39801 },	-- The Splintered Fleet
			provider = { "n", 91473 },	-- Dread-Rider Cullen
			coord = { 36.1, 27.5, STORMHEIM },
			races = HORDE_ONLY,
			lvl = 98,
		}),
		q(38823, {	-- The Runes that Bind
			icon = 1017867,
			sourceQuests = {
				38811,	-- Judgment Day
				39791,	-- Lay Them to Rest
			},
			provider = { "o", 241840 },	-- Rune-Carved Tablet
			coord = { 69.8, 45.6, STORMHEIM },
			groups = {
				objective(1, {	-- 0/3 Ritual Stone destroyed
					providers = {
						{ "o", 241849 },	-- Ritual Stone
						{ "o", 251412 },	-- Ritual Stone
						{ "o", 251413 },	-- Ritual Stone
					},
					coords = {
						{ 69.6, 42.1, STORMHEIM },
						{ 72.9, 43.9, STORMHEIM },
						{ 71.3, 45.1, STORMHEIM },
					},
				}),
			},
		}),
		q(39788, {	-- The Runewood's Revenge
			sourceQuests = { 39796 },	-- To Haustvald
			provider = { "n", 93231 },	-- Vydhar
			coord = { 68.4, 54.2, STORMHEIM },
			groups = {
				objective(1, {	-- 0/8 Bonespeaker Runeaxe slain
					provider = { "n", 93066 },	-- Bonespeaker Runeaxe
					coord = { 64.4, 50.6, STORMHEIM },
				}),
				objective(2, {	-- 0/8 Bonespeaker Carver slain
					provider = { "n", 93070 },	-- Bonespeaker Carver
					coord = { 68.6, 51.4, STORMHEIM },
				}),
			},
		}),
		q(39593, {	-- The Shattered Watcher
			sourceQuests = { 39590 },	-- Ahead of the Game
			provider = { "o", 243836 },	-- Yotnar's Head
			coord = { 46.7, 44.4, STORMHEIM },
			groups = {
				objective(1, {	-- 0/1 Yotnar's Left Arm
					providers = {
						{ "i", 128493 },	-- Yotnar's Left Arm
						{ "o", 243819 },	-- Yotnar's Left Arm
					},
					coord = { 48.1, 47.5, STORMHEIM },
				}),
				objective(2, {	-- 0/1 Yotnar's Right Arm
					providers = {
						{ "i", 128495 },	-- Yotnar's Right Arm
						{ "o", 243820 },	-- Yotnar's Right Arm
					},
					coord = { 49.2, 45.6, STORMHEIM },
				}),
				objective(3, {	-- 0/1 Yotnar's Left Foot
					providers = {
						{ "i", 128497 },	-- Yotnar's Left Foot
						{ "o", 243823 },	-- Yotnar's Left Foot
					},
					coord = { 48.8, 46.1, STORMHEIM },
				}),
				objective(4, {	-- 0/1 Yotnar's Right Foot
					providers = {
						{ "i", 128496 },	-- Yotnar's Right Foot
						{ "o", 243822 },	-- Yotnar's Right Foot
					},
					coord = { 48.7, 41.7, STORMHEIM },
				}),
				--
				i(129316),	-- Watcher's Pendant of Courage
				i(121560),	-- Signet of the Watcher's Guile
			},
		}),
		q(39803, {	-- The Trials Continue
			sourceQuests = { 38624 },	-- Cry Thunder!
			provider = { "n", 97074 },	-- Huginn
			coord = { 47.9, 54.6, STORMHEIM },
		}),
		q(42640, {	-- The Value of Knowledge
			provider = { "o", 250990 },	-- Crate of Ancient Relics
			coord = { 75.5, 50.8, STORMHEIM },
			qi = 138151,	-- Crate of Ancient Relics (PQI!)
			groups = {
				o(251007, {	-- Crate of Ancient Relics
					coords = {
						{ 74.4, 50.3, STORMHEIM },
						{ 75.0, 50.4, STORMHEIM },
						{ 75.2, 51.8, STORMHEIM },
						{ 75.4, 48.7, STORMHEIM },
						{ 75.6, 49.4, STORMHEIM },
						{ 75.8, 48.4, STORMHEIM },
						{ 76.1, 51.3, STORMHEIM },
						{ 76.5, 49.4, STORMHEIM },
						{ 76.5, 50.4, STORMHEIM },
					},
					groups = { i(138151) },	-- Crate of Ancient Relics (QI!)
				}),
			},
		}),
		q(38360, {	-- The Windrunner's Fate
			sourceQuests = { 38332 },	-- The Ranger Lord
			provider = { "n", 91158 },	-- Nathanos Blightcaller
			coord = { 37.8, 21.6, STORMHEIM },
			races = HORDE_ONLY,
			groups = {
				objective(1, {	-- 0/1 Search the Windrunner for clues
					provider = { "o", 241031 },	-- Dread-Captain's Saber
					coord = { 39.5, 19.5, STORMHEIM },
				}),
				objective(2, {	-- 0/1 Find Dread-Captain Tattersail
					provider = { "n", 91904 },	-- Dread-Captain Tattersail <Captain of the Windrunner>
					coord = { 41.6, 19.6, STORMHEIM },
				}),
				objective(3, {	-- 0/1 Find the Dark Lady's landing
					provider = { "o", 241032 },	-- Plague-Tipped Arrow
					coord = { 44.1, 18.0, STORMHEIM },
				}),
			},
		}),
		q(39059, {	-- To Catch a Banshee
			sourceQuests = { 39855 },	-- Paid in Lifeblood
			provider = { "n", 94346 },	-- Ensign Ward
			coord = { 60.0, 51.2, STORMHEIM },
			races = ALLIANCE_ONLY,
			isBreadcrumb = true,
			groups = {
				objective(1, {	-- 0/1 Ensign Ward slain
					provider = { "n", 94346 },	-- Ensign Ward
					coord = { 60.0, 51.2, STORMHEIM },
				}),
			},
		}),
		q(39796, {	-- To Haustvald
			sourceQuests = { 39804 },	-- Speaking of Bones
			provider = { "n", 92539 },	-- Havi
			coord = { 60.0, 50.8, STORMHEIM },
		}),
		q(43595, {	-- To Honor the Fallen
			sourceQuests = { 39984 },	-- Remnants of the Past
			provider = { "n", 97973 },	-- Havi
			coord = { 59.0, 42.9, STORMHEIM },
			groups = {
				objective(1, {	-- 0/8 Ancient Tideskorn Blade
					provider = { "i", 139539 },	-- Ancient Tideskorn Blade
					crs = {
						105746,	-- Helarjar Berserker
						105748,	-- Helarjar Mistcaller
						105749,	-- Helmouth Soulhunter
						105750,	-- Drowned Priest
						111326,	-- Helarjar Priest
					},
				}),
			},
		}),
		q(45522, {	-- To Silence the Bonespeakers
			sourceQuests = { 45486 },	-- The Reluctant Queen
			provider = { "n", 93628 },	-- Eyir
			coords = {
				{ 65.0, 68.0, STORMHEIM },
				{ 73.0, 51.0, 640 },	-- Vault of Eyir
			},
			classes = {
				MAGE,		-- Arcane
				PALADIN,	-- Retribution
				ROGUE,		-- Assassination
				SHAMAN,		-- Enhancement
				WARLOCK,	-- Demonology
			},
			groups = {
				objective(1, {	-- 0/1 Runeseer Faljar defeated
					provider = { "n", 117199 },	-- Runeseer Faljar
					coord = { 73.0, 40.2, STORMHEIM },
				}),
			},
		}),
		q(39062, {	-- To Skold-Ashil (Alliance)
			sourceQuests = {
				39060,	-- Combustible Contagion
				39472,	-- Cut Out the Heart
				39061,	-- Whispers From the Dark
			},
			provider = { "n", 94318 },	-- Genn Greymane
			coord = { 71.5, 59.8, STORMHEIM },
			races = ALLIANCE_ONLY,
		}),
		q(39154, {	-- To Skold-Ashil (Horde)
			sourceQuests = {
				39385,	-- A Gift for Greymane
				38873,	-- Clear the Deck!
				39153,	-- Dreadwake's Dilemma
			},
			provider = { "n", 93603 },	-- Nathanos Blightcaller
			coord = { 54.9, 72.5, STORMHEIM },
			races = HORDE_ONLY,
		}),
		q(45523, {	-- To Tame the Drekirjar
			sourceQuests = { 45522 },	-- To Silence the Bonespeakers
			provider = { "n", 116568 },	-- Sigryn
			coord = { 72.9, 40.4, STORMHEIM },
			classes = {
				MAGE,		-- Arcane
				PALADIN,	-- Retribution
				ROGUE,		-- Assassination
				SHAMAN,		-- Enhancement
				WARLOCK,	-- Demonology
			},
			groups = {
				objective(1, {	-- 0/1 Jarl Velbrand defeated
					provider = { "n", 117227 },	-- Jarl Velbrand
					coord = { 41.2, 71.8, STORMHEIM },
				}),
			},
		}),
		q(38405, {	-- To Weather the Storm (Alliance)
			sourceQuests = { 38312 },	-- A Grapple a Day
			provider = { "n", 91481 },	-- Commander Lorna Crowley <Gilneas Brigade>
			coord = { 42.0, 64.4, STORMHEIM },
			races = ALLIANCE_ONLY,
			groups = {
				objective(1, {	-- 0/1 Enchanted Lodestone
					provider = { "i", 124038 },	-- Enchanted Lodestone
					coord = { 43.8, 66.6, STORMHEIM },
					cr = 91517,	-- Stormbreaker Reykir
				}),
				objective(2, {	-- 0/1 Climbing Treads
					providers = {
						{ "i", 122685 },	-- Climbing Treads
						{ "o", 241460 },	-- Climbing Treads
						{ "o", 240677 },	-- Climbing Treads
					},
					coord = { 41.9, 68.5, STORMHEIM },
				}),
				objective(3, {	-- 0/1 Oiled Cloak
					providers = {
						{ "i", 122686 },	-- Oiled Cloak
						{ "o", 240681 },	-- Oiled Cloak
						{ "o", 241462 },	-- Oiled Cloak
					},
					coord = { 45.6, 66.6, STORMHEIM },
				}),
				--
				i(121567),	-- Galeborn's Oiled Cloak
				i(129318),	-- Lodestone of the Galeborn
				i(129317),	-- Lodestone of the Mystic
				i(129319),	-- Lodestone of the Stormbreaker
			},
		}),
		q(38614, {	-- To Weather the Storm (Horde)
			sourceQuests = { 38612 },	-- A Grapple a Day
			provider = { "n", 92566 },	-- Dread-Rider Cullen
			coord = { 46.5, 67.7, STORMHEIM },
			races = HORDE_ONLY,
			groups = {
				objective(1, {	-- 0/1 Enchanted Lodestone
					provider = { "i", 124038 },	-- Enchanted Lodestone
					coord = { 43.8, 66.6, STORMHEIM },
					cr = 91517,	-- Stormbreaker Reykir
				}),
				objective(2, {	-- 0/1 Climbing Treads
					providers = {
						{ "i", 122685 },	-- Climbing Treads
						{ "o", 241460 },	-- Climbing Treads
						{ "o", 240677 },	-- Climbing Treads
					},
					coord = { 41.9, 68.5, STORMHEIM },
				}),
				objective(3, {	-- 0/1 Oiled Cloak
					providers = {
						{ "i", 122686 },	-- Oiled Cloak
						{ "o", 240681 },	-- Oiled Cloak
						{ "o", 241462 },	-- Oiled Cloak
					},
					coord = { 45.6, 66.6, STORMHEIM },
				}),
				--
				i(121567),	-- Galeborn's Oiled Cloak
				i(129318),	-- Lodestone of the Galeborn
				i(129317),	-- Lodestone of the Mystic
				i(129319),	-- Lodestone of the Stormbreaker
			},
		}),
		q(44729, {	-- Trial of Valor: Odyn's Favor
			sourceQuest = 44721,	-- Helya's Conquest
			provider = { "n", 92539 },	-- Havi
			coord = { 60.2, 50.8, STORMHEIM },
		}),
		q(38778, {	-- Turn the Keys
			sourceQuests = { 39796 },	-- To Haustvald
			provider = { "n", 93231 },	-- Vydhar
			coord = { 68.4, 54.2, STORMHEIM },
		}),
		q(45525, {	-- Unanswered Questions
			sourceQuests = { 45524 },	-- The Forgotten Heir
			provider = { "n", 116568 },	-- Sigryn
			coord = { 74.2, 85.0, STORMHEIM },
			classes = {
				MAGE,		-- Arcane
				PALADIN,	-- Retribution
				ROGUE,		-- Assassination
				SHAMAN,		-- Enhancement
				WARLOCK,	-- Demonology
			},
		}),
		q(38815, {	-- Waking the Shieldmaiden
			sourceQuests = {
				38816,	-- Breaking the Bonespeakers
				38817,	-- Regal Remains
				38823,	-- The Runes that Bind
			},
			provider = { "n", 97270 },	-- Shieldmaiden Iounn
			coord = { 69.8, 45.5, STORMHEIM },
		}),
		q(42641, {	-- What the Bonespeakers Buried
			sourceQuests = {
				42635,	-- The Mystery of Dreyrgrot
				42639,	-- A Stone of Blood
			},
			provider = { "n", 108072 },	-- Sir Finley Mrrgglton
			coord = { 74.8, 55.5, STORMHEIM },
			qi = 138190,	-- Sharp Wooden Stake (PQI!)
			groups = {
				objective(1, {	-- 0/1 Blood-Thane Lucard slain
					provider = { "n", 107588 },	-- Blood-Thane Lucard
					coord = { 72.2, 51.6, STORMHEIM },
				}),
				--
				i(129329),	-- The Blood-Thane's Amulet
				i(129360),	-- Dreadsworn Breastplate
				i(129358),	-- Stormborn Hauberk
				i(129359),	-- Runesworn Tunic
				i(129357),	-- Runespeaker's Vestments
			},
		}),
		q(39652, {	-- Where Dragons Rule
			sourceQuests = {
				38413,	-- Wings of Liberty
				38414,	-- Heart of a Dragon
				40568,	-- Fury of the Storm
			},
			provider = { "n", 96465 },	-- Vethir
			coord = { 42.8, 82.6, STORMHEIM },
			groups = {
				i(132806),	-- Azariah's Last Moments
				i(132808),	-- Breath of Vethir
				i(132811),	-- Crystallized Tideskorn Cruelty
				i(132814),	-- Drekirjar Jarl's Disdain
				i(132800),	-- Drekirjar Lifeblood
				i(132810),	-- Erratic Stormforce
				i(132802),	-- Hrydshal Forgeflame
				i(132816),	-- Hrydshal Weald
				i(141399),	-- Overcharged Stormscale
				i(132804),	-- Sigil of Hrydshal
				i(132817),	-- Shade of Thorim's Peak
				i(132815),	-- Storm-Charged Lodestone
				i(132805),	-- Stormborn Courage
				i(132819),	-- Thorignir Slipstream
				i(132803),	-- Thorim's Peak Snowcap
				i(132813),	-- Thrymjaris' Fury
				i(132799),	-- Thrymjaris' Grace
			},
		}),
		q(39061, {	-- Whispers from the Dark
			sourceQuests = { 39059 },	-- To Catch a Banshee
			provider = { "n", 94318 },	-- Genn Greymane
			coord = { 71.5, 59.9, STORMHEIM },
			races = ALLIANCE_ONLY,
			groups = {
				objective(1, {	-- 0/1 Forsaken Scouting Orders
					provider = { "i", 127285 },	-- Forsaken Scouting Orders
					crs = {
						94337,	-- Dread-Rider Plaguebringer
						94338,	-- Dread-Rider Stalker
						109639,	-- Dread-Rider Stalker
						109640,	-- Dread-Rider Plaguebringer
					},
				}),
			},
		}),
		q(38473, {	-- Will of the Thorignir (Alliance)
			sourceQuests = { 39597 },	-- The Blessing of the Watchers
			provider = { "n", 96254 },	-- Havi
			coord = { 43.1, 49.1, STORMHEIM },
			races = ALLIANCE_ONLY,
		}),
		q(38611, {	-- Will of the Thorignir (Horde)
			sourceQuests = { 39597 },	-- The Blessing of the Watchers
			provider = { "n", 96254 },	-- Havi
			coord = { 41.8, 43.0, STORMHEIM },
			races = HORDE_ONLY,
		}),
		q(38413, {	-- Wings of Liberty
			sourceQuests = {
				38412,	-- Above the Winter Moonlight (Alliance)
				38618,	-- Above the Winter Moonlight (Horde)
			},
			qgs = {
				91249,	-- Vethir
				96465,	-- Vethir
			},
			coord = { 44.7, 77.4, STORMHEIM },
			groups = {
				objective(1, {	-- 0/1 Aleifir Freed
					provider = { "o", 240650 },	-- Ritual Circle
					coord = { 49.1, 81.0, STORMHEIM },
				}),
				objective(2, {	-- 0/1 Hrafsir Freed
					provider = { "o", 244335 },	-- Ritual Circle
					coord = { 45.9, 79.0, STORMHEIM },
				}),
				objective(3, {	-- 0/1 Erilar Freed
					provider = { "o", 244336 },	-- Ritual Circle
					coord = { 44.3, 80.6, STORMHEIM },
				}),
				objective(4, {	-- 0/1 Hridmogir Freed
					provider = { "o", 244337 },	-- Ritual Circle
					coord = { 45.5, 82.0, STORMHEIM },
				}),
				i(121517),	-- Thorignir Punisher Spaulders
				i(121515),	-- Thorignir Striker Shoulderguards
				i(121518),	-- Thorignir Javelin Mantle
				i(121516),	-- Thorignir Heavy Pauldrons
				i(129324),	-- Goliath Wraps of Hridmogir
				i(129325),	-- Reaping Gloves of Aleifir
				i(129326),	-- Marauding Grips of Hrafsir
				i(129327),	-- Sieging Gauntlets of Erilar
			},
		}),
		q(38361, {	-- Wrath of the Blightcaller
			sourceQuests = { 38332 },	-- The Ranger Lord
			provider = { "n", 91158 },	-- Nathanos Blightcaller
			coord = { 37.8, 21.6, STORMHEIM },
			races = HORDE_ONLY,
			groups = {
				objective(1, {	-- 0/15 Alliance slain
					providers = {
						{ "n", 91414 },	-- Skyfire Gryphon Rider
						{ "n", 91571 },	-- Thane Wildsky
						{ "n", 91581 },	-- 7th Legion Paratrooper
					},
					coords = {
						{ 41.4, 18.0, STORMHEIM },
						{ 42.0, 21.6, STORMHEIM },
						{ 39.6, 19.4, STORMHEIM },
					},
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
			q(38442, {	-- A Worthy Challenger
				coord = { 44.8, 45.6, STORMHEIM },
				groups = {
					objective(1, {	-- 0/100% Defeat the challengers.
						providers = {
							{ "n", 96129 },	-- Felskorn Raider
							{ "n", 108283 },	-- Mightstone Savage
							{ "n", 108309 },	-- Bloodtotem Flameheart
							{ "n", 96229 },	-- Bloodtotem Skirmisher
							{ "n", 100433 },	-- Mightstone Rockcaller
							{ "n", 108289 },	-- Bloodtotem Skirmisher
							{ "n", 96236 },	-- Mightstone Savage
							{ "n", 100435 },	-- Bloodtotem Flameheart
							{ "n", 108306 },	-- Felskorn Raider
							{ "n", 96135 },	-- Felskorn Warmonger
							{ "n", 96215 },	-- Felskorn Runetwister
						},
					}),
				},
			}),
			q(39119, {	-- Assault on Skold-Ashil
				coord = { 60.0, 63.8, STORMHEIM },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Assault on Skold-Ashil
						providers = {
							{ "n", 94943 },	-- Sea Dog Veteran
							{ "n", 92764 },	-- Valkyra Aspirant
							{ "n", 94824 },	-- Sea Dog Veteran
							{ "n", 98955 },	-- Tideskorn Warbear
							{ "n", 93584 },	-- Tideskorn Shieldmaiden
							{ "n", 94752 },	-- Chosen of Eyir
							{ "n", 94856 },	-- Priestess of Eyir
							{ "n", 100540 },	-- Ashil Warbear
							{ "n", 93875 },	-- Sea Dog Veteran
							{ "n", 94823 },	-- Tideskorn Shieldmaiden
							{ "n", 98953 },	-- Tideskorn Shieldmaiden
							{ "n", 94413 },	-- Isel the Hammer <Forger of Shields>
						},
					}),
				},
			}),
			q(38939, {	-- Assault on Skold-Ashil
				sourceQuests = { 39154 },	-- To Skold-Ashil
				coord = { 60.0, 63.8, STORMHEIM },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Assault on Skold-Ashil
						providers = {
							{ "n", 94959 },	-- Greywatch Infiltrator <Gilneas Brigade>
							{ "n", 92764 },	-- Valkyra Aspirant
							{ "n", 94856 },	-- Priestess of Eyir
							{ "n", 100540 },	-- Ashil Warbear
							{ "n", 93584 },	-- Tideskorn Shieldmaiden
							{ "n", 94752 },	-- Chosen of Eyir
							{ "n", 98953 },	-- Tideskorn Shieldmaiden
							{ "n", 93866 },	-- Greywatch Sharpshooter <Gilneas Brigade>
							{ "n", 94823 },	-- Tideskorn Shieldmaiden
							{ "n", 98955 },	-- Tideskorn Warbear
							{ "n", 94413 },	-- Isel the Hammer <Forger of Shields>
							{ "n", 92751 },	-- Ivory Sentinel
						},
					}),
				},
			}),
			q(38374, {	-- Assault the Drekirjar
				coord = { 43.2, 69.4, STORMHEIM },
				groups = {
					objective(1, {	-- 0/100% Assault the Drekirjar
						providers = {
							{ "n", 91239 },	-- Stormwing Drake
							{ "n", 91565 },	-- Raging Tempest
							{ "n", 92128 },	-- Felskorn Pilferer
							{ "n", 95031 },	-- Felglaring Oculus
							{ "n", 91245 },	-- Felstalker <Drekirjar Trapper's Minion>
							{ "n", 91799 },	-- Juvenile Stormwing
							{ "n", 99450 },	-- Blazesight Oculus
							{ "n", 91429 },	-- Tideskorn Pathfinder
							{ "n", 91800 },	-- Stormwing Whelp
							{ "n", 94624 },	-- Drekirjar Galeborn
							{ "n", 91204 },	-- Tideskorn Longaxe
							{ "n", 91487 },	-- Drekirjar Shieldbearer
						},
					}),
				},
			}),
			q(39998, {	-- Drive Back the Tideskorn
				sourceQuests = { 40002 },	-- A Familiar Fate
				coord = { 69.2, 68.0, STORMHEIM },
				groups = {
					objective(1, {	-- 0/100% Drive Back the Tideskorn
						providers = {
							{ "n", 95620 },	-- Servant of Skovald
							{ "n", 97906 },	-- Runebound Wretch
							{ "n", 112480 },	-- Servant of Skovald
							{ "n", 97816 },	-- Felskorn Zealot
							{ "n", 97851 },	-- Felskorn Chosen
							{ "n", 112479 },	-- Felskorn Oathbinder
							{ "n", 97821 },	-- Felskorn Oathbinder
							{ "n", 112481 },	-- Felskorn Zealot
							{ "n", 97825 },	-- Felskorn Cleaver
							{ "n", 105127 },	-- Makali
							{ "n", 113171 },	-- Felskorn Cleaver
							{ "n", 105129 },	-- Soulgazer
						},
					}),
				},
			}),
			q(40111, {	-- Rout the Bilgefin Invaders
				coord = { 81.0, 61.4, STORMHEIM },
				groups = {
					objective(1, {	-- 0/100% Rout the Bilgefin Invaders
						providers = {
							{ "n", 98501 },	-- Bilgefin Invader
							{ "n", 109171 },	-- Bilgefin Defender
							{ "n", 112090 },	-- Shoalfin Warrior
							{ "n", 98498 },	-- Bilgefin Invader
							{ "n", 98502 },	-- Bilgefin Invader
							{ "n", 110110 },	-- Shoalfin Warrior
							{ "n", 114255 },	-- Shoalfin Warrior
							{ "n", 98500 },	-- Bilgefin Tideseer
							{ "n", 110258 },	-- Bilgefin Scavenger
							{ "n", 98503 },	-- Grrvrgull the Conqueror <Champion of the Bilgefin>
						},
					}),
				},
			}),
			q(42431, {	-- The Brood of Nithogg
				coord = { 45.2, 36.8, STORMHEIM },
				groups = {
					objective(1, {	-- 0/100% Cull the Squallhunters
						providers = {
							{ "n", 99223 },	-- Adult Squallhunter <Brood of Nithogg>
							{ "n", 107258 },	-- Juvenile Squallhunter <Brood of Nithogg>
							{ "n", 107455 },	-- Squallhunter Whelpling
							{ "o", 250427 },	-- Squallhunter Egg
						},
						coords = {
							{ 46.8, 35.6, STORMHEIM },
							{ 46.2, 35.8, STORMHEIM },
							{ 44.0, 30.6, STORMHEIM },
							{ 47.7, 32.5, STORMHEIM },
						},
					}),
				},
			}),
		})),
	}),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.LEGION, {
	m(BROKEN_ISLES, {
		m(STORMHEIM, {
			n(FACTIONS, {
				n(EMISSARY_QUESTS, {
					q(46798, { timeline = { ADDED_7_2_0 } }),	-- Paragon of the Valarjar
				}),
			}),
			n(QUESTS, {
				q(39607),	-- God-King Scene (Vault) - triggers when turning in "Ahead of the Game" (questID 39590)
				q(38420),	-- Triggered when turning in "Cry Thunder!" (questID 38624)
				q(43350),	-- Triggered when turning in "Halls of Valor: Securing the Aegis" (questID 40072)
				q(42717),	-- Frost DK - Stormheim Event
				q(42573),	-- Shaman Shrine - Stormheim Earth 01
				q(42574),	-- Shaman Shrine - Stormheim Earth 02
				q(40398),	-- Shaman Shrine - Stormheim Water 01 - DGK
				q(42580),	-- Shaman Shrine - Stormheim Wind 01
			}),
		}),
	}),
}));
