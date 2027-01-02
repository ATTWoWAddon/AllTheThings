---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local HAS_A_CHANCE_TO_BE_OFFERED_BY_A_DESCRIPTION = createLocalizationString({
	readable = "Has a chance to be offered by a Recruitable Animate when using the Ani-Matter Orb provi...",
	constant = "HAS_A_CHANCE_TO_BE_OFFERED_BY_A_DESCRIPTION",
	export = true,
	text = {
		en = "Has a chance to be offered by a Recruitable Animate when using the |cffffffffAni-Matter Orb|r provided by 'Synder Sixfold' at |cffffffff26.3, 42.7|r.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "使用由|cffffffff26.3, 42.7|r处的“辛德尔·六叠”所提供的|cffffffff心能物质之球|r时，可招募的活化体有几率提供此任务。",
		-- TODO: tw = "",
	},
});

maproot(SHADOWLANDS, MALDRAXXUS, {
	timeline = { ADDED_9_0_2_LAUNCH },
	groups = {
		n(QUESTS, {
			header(HEADERS.Achievement, 14206, {	-- Blade of the Primus
				------ Chapter 1 ------
				q(57386, {	-- If You Want Peace...
					sourceQuests = { 61107 },	-- A Land of Strife
					provider = { "n", 171338 },	-- Overseer Kah-Sher
					coord = { 61.1, 36.9, ORIBOS },
					groups = {
						objective(1, {	-- 0/1 Speak to Roh-Avonavi to Travel to Maldraxxus
							provider = { "n", 175132 },	-- Pathscribe Roh-Avonavi <Flight Master>
						}),
					},
				}),
				q(57390, {	-- To Die By the Sword
					sourceQuests = { 57386 },	-- If You Want Peace...
					provider = { "n", 164244 },	-- Grandmaster Vole
					coord = { 50.1, 41.6, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/30 Competitors defeated
							providers = {
								{ "n", 166581 },	-- Necromancer Competitor
								{ "n", 166611 },	-- Skeletal Competitor
								{ "n", 167495 },	-- Skeletal Competitor
								{ "n", 166591 },	-- Construct Competitor
								{ "n", 166656 },	-- Skeletal Competitor
							},
						}),
					},
				}),
				q(60020, {	-- An Opportunistic Strike
					sourceQuests = { 57390 },	-- To Die By the Sword
					provider = { "n", 164244 },	-- Grandmaster Vole
					coord = { 50.3, 44.3, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/10 Elite combatants defeated
							providers = {
								{ "n", 166602 },	-- Bladesworn Combatant
								{ "n", 166614 },	-- Stitched Pitfighter
								{ "n", 166615 },	-- Master Necromancer
								{ "n", 171157 },	-- Bannersworn Combatant
							},
							coords = {
								{ 51.6, 46.6, MALDRAXXUS },
								{ 49.8, 46.4, MALDRAXXUS },
								{ 50.0, 46.6, MALDRAXXUS },
							},
						}),
					},
				}),
				q(60021, {	-- Champion the Cause
					sourceQuests = { 60020 },	-- An Opportunistic Strike
					provider = { "n", 164244 },	-- Grandmaster Vole
					coord = { 50.3, 44.3, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/1 Champion Gutrend slain
							provider = { "n", 166658 },	-- Champion Gutrend
							coord = { 49.2, 48.0, MALDRAXXUS },
						}),
						objective(2, {	-- 0/1 Champion Rin'mar slain
							provider = { "n", 166649 },	-- Champion Rin'mar
							coord = { 51.6, 46.6, MALDRAXXUS },
						}),
					},
				}),
				q(57425, {	-- Land of Opportunity
					sourceQuests = { 60021 },	-- Champion the Cause
					provider = { "n", 164244 },	-- Grandmaster Vole
					coord = { 50.3, 44.3, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/1 High Champion Meskal slain
							provider = { "n", 166975 },	-- High Champion Meskal
							coord = { 50.4, 47.8, MALDRAXXUS },
						}),
						i(175468),	-- Corpse-Stitcher's Mantle
						i(175467),	-- Cruel Executioner's Shoulders
						i(175466),	-- Deceitful Agent's Spaulders
						i(175469),	-- Flesh Architect's Mantle
					},
				}),
				q(57511, {	-- Arms for the Poor
					sourceQuests = { 57425 },	-- Land of Opportunity
					provider = { "n", 162069 },	-- Baroness Draka
					coord = { 48.3, 57.1, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/8 Displaced Scavengers armed
							provider = { "n", 167395 },	-- Displaced Scavenger
							coord = { 48.2, 57.8, MALDRAXXUS },
						}),
						i(172020),	-- Battered Weapon (QI!)
					},
				}),
				q(57512, {	-- Walk Among Death
					sourceQuests = { 57425 },	-- Land of Opportunity
					provider = { "n", 162069 },	-- Baroness Draka
					coord = { 48.3, 57.1, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/8 Unbound Deathwalker slain
							provider = { "n", 158040 },	-- Unbound Deathwalker
							coord = { 48.2, 57.8, MALDRAXXUS },
						}),
					},
				}),
				q(60181, {	-- Trench Warfare
					sourceQuests = {
						57511,	-- Arms for the Poor
						57512,	-- Walk Among Death
					},
					provider = { "n", 164244 },	-- Grandmaster Vole
					coord = { 50.3, 44.3, MALDRAXXUS },
					qi = 178496,	-- Baron's Warhorn (PQI!)
					groups = {
						objective(1, {	-- 0/1 Malifis slain
							provider = { "n", 166908 },	-- Malifis <Specter of Ruin>
							coord = { 47.2, 58.6, MALDRAXXUS },
						}),
						i(180827),	-- Maldraxxi Warhorn
						i(175739),	-- Reclaimed Maldraxxi Choker
					},
				}),
				q(57515, {	-- The House of the Chosen
					sourceQuests = {
						60181,	-- Trench Warfare
						60179,	-- Memory of Honor
					},
					provider = { "n", 167535 },	-- Chosen Scrapper
					coord = { 45.0, 61.6, MALDRAXXUS },
					groups = {
						objective(2, {	-- 0/1 Speak with Draka
							provider = { "n", 159065 },	-- Baroness Draka
							coord = { 38.8, 65.2, MALDRAXXUS },
						}),
					},
				}),
				------ Chapter 2 ------
				q(57514, {	-- The First Act of War
					sourceQuests = { 57515 },	-- The House of the Chosen
					provider = { "n", 159065 },	-- Baroness Draka
					coord = { 38.9, 65.1, MALDRAXXUS },
				}),
				q(58617, {	-- Maintaining Order
					sourceQuests = { 57514 },	-- The First Act of War
					provider = { "n", 157895 },	-- Baron Vyraz
					coord = { 36.3, 60.2, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/1 Head Summoner Perex
							provider = { "n", 168491 },	-- Head Summoner Perex
							coord = { 32.6, 67.2, MALDRAXXUS },
						}),
						objective(2, {	-- 0/1 Drill Sergeant Telice
							provider = { "n", 168463 },	-- Drill Sergeant Telice
							coord = { 36.6, 75.8, MALDRAXXUS },
						}),
						objective(3, {	-- 0/1 Secutor Mevix
							provider = { "n", 168288 },	-- Secutor Mevix
							coord = { 41.0, 70.8, MALDRAXXUS },
						}),
					},
				}),
				q(58351, {	-- The Hills Have Eyes
					sourceQuests = { 57514 },	-- The First Act of War
					provider = { "n", 157895 },	-- Baron Vyraz
					coord = { 36.3, 60.2, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/6 Masked Infiltrator slain
							provider = { "n", 162736 },	-- Masked Infiltrator
						}),
					},
				}),
				q(60451, {	-- Never Enough
					sourceQuests = {
						58617,	-- Maintaining Order
						58351,	-- The Hills Have Eyes
					},
					provider = { "n", 157895 },	-- Baron Vyraz
					coord = { 36.3, 60.2, MALDRAXXUS },
				}),
				q(57516, {	-- Through the Fire and Flames
					sourceQuests = { 60451 },	-- Never Enough
					provider = { "n", 159065 },	-- Baroness Draka
					coord = { 38.9, 65.1, MALDRAXXUS },
					groups = {
						objective(2, {	-- 0/1 Unfinished Blade
							providers = {
								{ "i", 178662 },	-- Unfinished Blade
								{ "o", 351873 },	-- Unfinished Blade
							},
							coord = { 37.1, 68.5, MALDRAXXUS },
						}),
						i(175471),	-- Corpse-Stitcher's Cord
						i(175470),	-- Cruel Executioner's Girdle
						i(175473),	-- Deceitful Agent's Belt
						i(175472),	-- Flesh Architect's Belt
					},
				}),
				q(58616, {	-- Forging a Champion
					sourceQuests = { 57516 },	-- Through the Fire and Flames
					provider = { "n", 159065 },	-- Baroness Draka
					coord = { 38.2, 66.5, MALDRAXXUS },
				}),
				q(58618, {	-- Ossein Enchantment
					sourceQuests = { 58616 },	-- Forging a Champion
					provider = { "n", 157676 },	-- Bonesmith Heirmir
					coord = { 36.2, 71.0, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/1 Empowered Bones
							provider = { "i", 174499 },	-- Empowered Bones
							coord = { 41.4, 67.4, MALDRAXXUS },
							cr = 168036,	-- Marrowjaw
						}),
					},
				}),
				q(58726, {	-- Thick Skin
					sourceQuests = { 58616 },	-- Forging a Champion
					provider = { "n", 157676 },	-- Bonesmith Heirmir
					coord = { 36.2, 71.0, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/40 Pulsating Hide Scraps
							provider = { "i", 178676 },	-- Pulsating Hide Scraps
							coord = { 40.8, 72.8, MALDRAXXUS },
							cr = 168234,	-- Animated Flesh
						}),
						i(175463),	-- Corpse-Stitcher's Leggings
						i(175462),	-- Cruel Executioner's Legguards
						i(175464),	-- Flesh Architect's Leggings
						i(175465),	-- Deceitful Agent's Breeches
					},
				}),
				q(60428, {	-- The Blade of the Primus
					sourceQuests = {
						58618,	-- Ossein Enchantment
						58726,	-- Thick Skin
					},
					provider = { "n", 157676 },	-- Bonesmith Heirmir
					coord = { 36.2, 71.0, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/1 Speak with Bonesmith Heirmir
							provider = { "n", 157676 },	-- Bonesmith Heirmir
							coord = { 36.2, 70.8, MALDRAXXUS },
						}),
						objective(3, {	-- 0/1 Glowing Runeblade
							provider = { "n", 168642 },	-- Glowing Runeblade
							coord = { 36.2, 70.6, MALDRAXXUS },
						}),
					},
				}),
				q(60453, {	-- The Path to Glory
					sourceQuests = { 60428 },	-- The Blade of the Primus
					provider = { "n", 157676 },	-- Bonesmith Heirmir
					coord = { 36.2, 71.0, MALDRAXXUS },
				}),
				q(60461, {	-- Meet the Margrave
					sourceQuests = { 60453 },	-- The Path to Glory
					provider = { "n", 159065 },	-- Baroness Draka
					coord = { 38.9, 65.1, MALDRAXXUS },
				}),
				q(60886, {	-- The Seat of the Primus
					sourceQuests = { 60461 },	-- Meet the Margrave
					provider = { "n", 158007 },	-- Margrave Krexus
					coord = { 36.9, 68.4, MALDRAXXUS },
					groups = {
						i(180818),	-- Bonefused Bonesaw
						i(180822),	-- Bonefused Crossbow
						i(180819),	-- Bonefused Crusher
						i(180820),	-- Bonefused Greatstaff
						i(180823),	-- Bonefused Greatsword
						i(180824),	-- Bonefused Sword
						i(180825),	-- Bonefused Shank
						i(180826),	-- Bonefused Shortsword
						i(180821),	-- Bonefused Warblade
					},
				}),
				------ Chapter 3 ------
				q(58751, {	-- A Common Peril
					sourceQuests = { 60886 },	-- The Seat of the Primus
					provider = { "n", 168381 },	-- Baroness Draka
					coord = { 50.3, 67.7, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/1 Deliver the summons to the lost baroness
							provider = { "i", 174755 },	-- Summons of the Chosen
						}),
					},
				}),
				q(58821, {	-- Glorious Pursuits
					sourceQuests = { 58751 },	-- A Common Peril
					provider = { "n", 162487 },	-- Baroness Vashj
					coord = { 50.3, 67.7, MALDRAXXUS },
					qi = 178940,	-- Vashj's Signal (PQI!)
					groups = {
						objective(2, {	-- 0/6 Morbid Disciple slain
							provider = { "n", 163414 },	-- Morbid Disciple
							coord = { 63.2, 52.6, MALDRAXXUS },
						}),
					},
				}),
				q(59171, {	-- Prey Upon Them
					sourceQuests = { 58751 },	-- A Common Peril
					provider = { "n", 162487 },	-- Baroness Vashj
					coord = { 50.3, 67.7, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/3 Anima-charged Maldracite
							providers = {
								{ "i", 174934 },	-- Anima-charged Maldracite
								{ "o", 342099 },	-- Anima-charged Maldracite
							},
							coords = {
								{ 61.4, 49.0, MALDRAXXUS },
								{ 62.0, 52.0, MALDRAXXUS },
								{ 63.3, 48.9, MALDRAXXUS },
								{ 63.3, 52.7, MALDRAXXUS },
								{ 64.4, 52.3, MALDRAXXUS },
							},
						}),
					},
				}),
				q(59172, {	-- War is Deception
					sourceQuests = {
						59171,	-- Prey Upon Them
						58821,	-- Glorious Pursuits
					},
					provider = { "n", 162487 },	-- Baroness Vashj
					coord = { 50.3, 67.7, MALDRAXXUS },
					groups = {
						i(175706),	-- Mind-Torn Band
					},
				}),
				q(59185, {	-- Entangling Web
					sourceQuests = { 59172 },	-- War is Deception
					provider = { "n", 162487 },	-- Baroness Vashj
					coord = { 50.3, 67.7, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/8 Maldracite Dust
							providers = {
								{ "i", 178684 },	-- Maldracite Dust
								{ "o", 344765 },	-- Jar of Ground Maldracite
							},
							coords = {
								{ 68.4, 51.7, MALDRAXXUS },
								{ 69.8, 52.9, MALDRAXXUS },
								{ 70.8, 47.7, MALDRAXXUS },
								{ 71.1, 53.2, MALDRAXXUS },
								{ 71.4, 49.8, MALDRAXXUS },
								{ 72.0, 48.0, MALDRAXXUS },
								{ 72.2, 55.3, MALDRAXXUS },
								{ 72.5, 51.6, MALDRAXXUS },
								{ 72.8, 53.2, MALDRAXXUS },
								{ 73.2, 48.7, MALDRAXXUS },
							},
						}),
					},
				}),
				q(59210, {	-- Tainted Cores
					sourceQuests = { 59172 },	-- War is Deception
					provider = { "n", 162487 },	-- Baroness Vashj
					coord = { 50.3, 67.7, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/3 Depleted Crystal fractured
							provider = { "o", 352003 },	-- Depleted Crystal
							coord = { 67.7, 45.8, MALDRAXXUS },
						}),
						objective(3, {	-- 0/1 Fractured Anima Crystal
							provider = { "i", 175409 },	-- Fractured Anima Crystal
						}),
					},
				}),
				q(59188, {	-- Vaunted Vengeance
					sourceQuests = { 59172 },	-- War is Deception
					provider = { "n", 164297 },	-- Khaliiq
					coord = { 67.7, 45.6, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/1 Xeeli's Ritual Drafts
							provider = { "i", 178656 },	-- Xeeli's Ritual Drafts
							coord = { 72.0, 48.0, MALDRAXXUS },
							cr = 165007,	-- Architect Xeeli
						}),
						objective(2, {	-- 0/1 Halen's Ritual Drafts
							provider = { "i", 178657 },	-- Halen's Ritual Drafts
							coord = { 69.8, 52.6, MALDRAXXUS },
							cr = 165008,	-- Architect Halen
						}),
						objective(3, {	-- 0/1 Lye's Ritual Drafts
							provider = { "i", 178655 },	-- Lye's Ritual Drafts
							coord = { 72.8, 53.2, MALDRAXXUS },
							cr = 165009,	-- Architect Lye
						}),
						i(175459),	-- Corpse-Stitcher's Hood
						i(175446),	-- Cruel Executioner's Helmet
						i(175461),	-- Deceitful Agent's Helm
						i(175460),	-- Flesh Architect's Coif
					},
				}),
				q(59190, {	-- Seek Your Mark
					sourceQuests = {
						59210,	-- Tainted Cores
						59185,	-- Entangling Web
						59188,	-- Vaunted Vengeance
					},
					provider = { "n", 164326 },	-- Baroness Vashj
					coord = { 73.5, 44.5, MALDRAXXUS },
				}),
				q(59025, {	-- Straight to the Heart
					sourceQuests = { 59190 },	-- Seek Your Mark
					provider = { "n", 164326 },	-- Baroness Vashj
					coord = { 73.5, 44.5, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/1 Mor'Bitan slain
							provider = { "n", 163431 },	-- Mor'Bitan
							coord = { 73.6, 44.2, MALDRAXXUS },
						}),
					},
				}),
				q(59009, {	-- Her Rightful Place
					sourceQuests = { 59025 },	-- Straight to the Heart
					provider = { "n", 164326 },	-- Baroness Vashj
					coord = { 73.5, 44.5, MALDRAXXUS },
					groups = {
						i(175452),	-- Corpse-Stitcher's Treads
						i(175451),	-- Cruel Executioner's Warboots
						i(175454),	-- Deceitful Agent's Boots
						i(175453),	-- Flesh Architect's Footguards
					},
				}),
				------ Chapter 4 ------
				q(57912, {	-- Baron of the Chosen
					sourceQuests = { 60886 },	-- The Seat of the Primus
					provider = { "n", 168381 },	-- Baroness Draka
					coord = { 50.3, 67.7, MALDRAXXUS },
				}),
				q(60557, {	-- First Time? You Have to Fight!
					sourceQuests = { 57912 },	-- Baron of the Chosen
					provider = { "n", 159894 },	-- Baron Vyraz
					coord = { 39.2, 55.9, MALDRAXXUS },
					qi = 179923,	-- Attack Battlehorn (PQI!)
					groups = {
						objective(1, {	-- 0/8 Hesitant Soldiers rallied
							provider = { "n", 169065 },	-- Demoralized Soldier
						}),
					},
				}),
				q(57976, {	-- Lead By Example
					sourceQuests = { 57912 },	-- Baron of the Chosen
					provider = { "n", 159894 },	-- Baron Vyraz
					coord = { 39.2, 55.9, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/12 Steelskin constructs slain
							providers = {
								{ "n", 156591 },	-- Steelskin Brutalizer
								{ "n", 160407 },	-- Bonearmed Decapitator
								{ "n", 160883 },	-- Strategist Ocra <Transport Specialist>
								{ "n", 160996 },	-- Munitioner Vizic <Supplies>
								{ "n", 169161 },	-- Steelskin Vanguard
								{ "n", 157669 },	-- Steelskin Vanguard
								{ "n", 160479 },	-- Steelskin Linebreaker
								{ "n", 160884 },	-- Steelskin Reader <Map Assistant>
								{ "n", 167458 },	-- Boneshard Breacher
							},
						}),
					},
				}),
				q(58268, {	-- Take the High Ground
					sourceQuests = { 57912 },	-- Baron of the Chosen
					provider = { "n", 169359 },	-- Secutor Mevix
					coord = { 39.4, 55.5, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/1 First Charge placed
							provider = { "n", 160971 },	-- First Charge
						}),
						objective(2, {	-- 0/1 First Charge detonated
							provider = { "n", 160948 },	-- First Charge
						}),
						objective(3, {	-- 0/1 Second Charge placed
							provider = { "n", 160981 },	-- Second Charge
						}),
						objective(4, {	-- 0/1 Second Charge detonated
							provider = { "n", 160954 },	-- Second Charge
						}),
						objective(5, {	-- 0/1 Third Charge placed
							provider = { "n", 160983 },	-- Third Charge
						}),
						objective(6, {	-- 0/1 Third Charge detonated
							provider = { "n", 160955 },	-- Third Charge
						}),
					},
				}),
				q(57979, {	-- Offensive Behavior
					sourceQuests = {
						57976,	-- Lead By Example
						60557,	-- First Time? You Have to Fight!
						58268,	-- Take the High Ground
					},
					provider = { "n", 169226 },	-- Secutor Mevix
					coord = { 39.4, 46.7, MALDRAXXUS },
					qi = 179923,	-- Attack Battlehorn (PQI!)
					groups = {
						objective(1, {	-- 0/1 General Alver slain
							provider = { "n", 160095 },	-- General Alver <Spearhead Command>
							coord = { 37.2, 43.6, MALDRAXXUS },
						}),
						i(175763),	-- Salvaged Mercenary's Drape
					},
				}),
				q(59616, {	-- Army of One
					sourceQuests = { 57979 },	-- Offensive Behavior
					provider = { "n", 169462 },	-- Baron Vyraz
					coord = { 39.7, 46.7, MALDRAXXUS },
				}),
				q(57983, {	-- Archon Save Us
					sourceQuests = { 59616 },	-- Army of One
					provider = { "n", 160211 },	-- Aspirant Thales
					coord = { 33.8, 31.0, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/1 Kou and Koa saved
							provider = { "o", 339329 },	-- Cage
							coord = { 36.1, 30.6, MALDRAXXUS },
						}),
						objective(2, {	-- 0/1 Hipokos saved
							provider = { "o", 339332 },	-- Cage
							coord = { 34.9, 30.4, MALDRAXXUS },
						}),
						objective(3, {	-- 0/1 Kynthia saved
							provider = { "o", 348677 },	-- Orb of Power
							coord = { 35.3, 29.0, MALDRAXXUS },
						}),
						objective(4, {	-- 0/1 Secutor Mevix saved
							provider = { "o", 348670 },	-- Cage
							coord = { 35.6, 28.2, MALDRAXXUS },
						}),
						objective(5, {	-- 0/10 Prisoner Cage Key
							provider = { "i", 176456 },	-- Prisoner Cage Key
							crs = {
								165337,	-- Hulking Fleshwarden
								169341,	-- Soulspliced Veteran
							},
						}),
					},
				}),
				q(57984, {	-- The Ones in Charge
					sourceQuests = { 57983 },	-- Archon Save Us
					provider = { "n", 161060 },	-- Aspirant Survivor
					groups = {
						objective(1, {	-- 0/1 Doctor Hivvil slain
							provider = { "n", 159707 },	-- Doctor Hivvil <Separation Specialist>
							coord = { 33.6, 22.6, MALDRAXXUS },
						}),
						objective(2, {	-- 0/1 Tabulator Hymeris slain
							provider = { "n", 169312 },	-- Tabulator Hymeris <Accountancy>
							coord = { 35.2, 23.2, MALDRAXXUS },
						}),
						objective(3, {	-- 0/1 Leacher Cvan slain
							provider = { "n", 169315 },	-- Leacher Cvan <Deconstructor>
							coord = { 31.8, 22.8, MALDRAXXUS },
						}),
						i(175474),	-- Corpse-Stitcher's Wristwraps
						i(175475),	-- Cruel Executioner's Wristwraps
						i(175477),	-- Deceitful Agent's Wristwraps
						i(175476),	-- Flesh Architect's Wristwraps
					},
				}),
				q(57986, {	-- A Burden Worth Bearing
					sourceQuests = { 57984 },	-- The Ones in Charge
					provider = { "n", 160211 },	-- Aspirant Thales
					coord = { 32.0, 27.4, MALDRAXXUS },
				}),
				q(57987, {	-- A Deadly Distraction
					sourceQuests = { 57984 },	-- The Ones in Charge
					provider = { "n", 165397 },	-- Secutor Mevix
					coord = { 31.9, 27.3, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/15 Warstitched forces slain
							providers = {
								{ "n", 159759 },	-- Warstitched Surgeon
								{ "n", 165208 },	-- Warstitched Guard
								{ "n", 169825 },	-- Warstitched Hound
							},
							coords = {
								{ 30.2, 32.2, MALDRAXXUS },
								{ 32.2, 29.6, MALDRAXXUS },
								{ 32.8, 27.6, MALDRAXXUS },
							},
						}),
					},
				}),
				q(57985, {	-- Give Them a Hand
					sourceQuests = { 57984 },	-- The Ones in Charge
					provider = { "n", 165397 },	-- Secutor Mevix
					coord = { 31.9, 27.3, MALDRAXXUS },
					qi = 180120,	-- Harvesting Hook (PQI!)
					groups = {
						objective(1, {	-- 0/10 Vestigial Animate destroyed
							provider = { "n", 165084 },	-- Vestigial Animate
							coord = { 29.6, 28.8, MALDRAXXUS },
						}),
					},
				}),
				q(57982, {	-- Breaking Down Barriers
					sourceQuests = {
						57986,	-- A Burden Worth Bearing
						57987,	-- A Deadly Distraction
						57985,	-- Give Them a Hand
					},
					provider = { "n", 165397 },	-- Secutor Mevix
					coord = { 30.1, 23.7, MALDRAXXUS },
					groups = {
						objective(8, {	-- 0/1 Shielding Lattice disabled
							provider = { "n", 170454 },	-- Shielding Lattice
						}),
					},
				}),
				q(57993, {	-- Two of Them, Two of Us
					sourceQuests = { 57982 },	-- Breaking Down Barriers
					provider = { "n", 165397 },	-- Secutor Mevix
					coord = { 30.1, 23.7, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/1 Sharrex the Fleshcrafter slain
							provider = { "n", 165478 },	-- Sharrex the Fleshcrafter
							coord = { 29.0, 22.4, MALDRAXXUS },
						}),
						objective(2, {	-- 0/1 First Apprentice Malkrex slain
							provider = { "n", 165477 },	-- First Apprentice Malkrex
							coord = { 29.0, 22.2, MALDRAXXUS },
						}),
						i(175447),	-- Corpse-Stitcher's Robe
						i(175448),	-- Cruel Executioner's Chestplate
						i(175450),	-- Deceitful Agent's Vest
						i(175449),	-- Flesh Architect's Chainmail
					},
				}),
				q(57994, {	-- In The Flesh
					sourceQuests = { 57993 },	-- Two of Them, Two of Us
					provider = { "n", 165575 },	-- Aspirant Thales
					coord = { 28.8, 22.1, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/1 Take control of the Soulfused Construct
							provider = { "n", 165488 },	-- Soulfused Construct
							coord = { 28.8, 22.0, MALDRAXXUS },
						}),
						objective(3, {	-- 0/1 Baron Halis slain
							provider = { "n", 170082 },	-- Baron Halis
							coord = { 31.2, 29.6, MALDRAXXUS },
						}),
						objective(6, {	-- 0/17 Soulfilled Construct slain
							provider = { "n", 170065 },	-- Soulfilled Construct
							coord = { 31.0, 25.0, MALDRAXXUS },
						}),
						objective(7, {	-- 0/25 Warstitched Guard slain
							provider = { "n", 170073 },	-- Warstitched Guard
							coord = { 31.4, 26.4, MALDRAXXUS },
						}),
						objective(8, {	-- 0/100 Warstitched Surgeon slain
							providers = {
								{ "n", 169825 },	-- Warstitched Hound
								{ "n", 170074 },	-- Warstitched Surgeon
							},
							coords = {
								{ 32.8, 27.6, MALDRAXXUS },
								{ 31.0, 25.0, MALDRAXXUS },
							},
						}),
					},
				}),
				q(60733, {	-- Front and Center
					sourceQuests = { 57994 },	-- In The Flesh
					provider = { "n", 170094 },	-- Secutor Mevix
					coord = { 37.6, 29.1, MALDRAXXUS },
				}),
				------ Chapter 5 ------
				q(59130, {	-- The House of Plagues
					sourceQuests = { 60886 },	-- The Seat of the Primus
					provider = { "n", 168381 },	-- Baroness Draka
					coord = { 50.3, 67.7, MALDRAXXUS },
				}),
				q(58031, {	-- Applied Science
					sourceQuests = { 59130 },	-- The House of Plagues
					provider = { "o", 353645 },	-- Marileth's Journal
					coord = { 56.5, 57.2, MALDRAXXUS },
					groups = {
						objective(5, {	-- 0/1 Marileth's Journal - Page One
							provider = { "i", 180235 },	-- Marileth's Journal - Page One
							crs = {
								160048,	-- Plaguedoused Remnant
								167923,	-- Diseased Remnant
								167948,	-- Infectious Monstrosity
								171130,	-- Degenerative Experiment
								171217,	-- Reconstructed Life
							},
						}),
						objective(6, {	-- 0/1 Marileth's Journal - Page Two
							provider = { "i", 180236 },	-- Marileth's Journal - Page Two
							crs = {
								160048,	-- Plaguedoused Remnant
								167923,	-- Diseased Remnant
								167948,	-- Infectious Monstrosity
								171130,	-- Degenerative Experiment
								171217,	-- Reconstructed Life
							},
						}),
						objective(7, {	-- 0/1 Marileth's Journal - Page Three
							provider = { "i", 180237 },	-- Marileth's Journal - Page Three
							crs = {
								160048,	-- Plaguedoused Remnant
								167923,	-- Diseased Remnant
								167948,	-- Infectious Monstrosity
								171130,	-- Degenerative Experiment
								171217,	-- Reconstructed Life
							},
						}),
						objective(8, {	-- 0/1 Marileth's Journal - Page Four
							provider = { "i", 180238 },	-- Marileth's Journal - Page Four
							crs = {
								160048,	-- Plaguedoused Remnant
								167923,	-- Diseased Remnant
								167948,	-- Infectious Monstrosity
								171130,	-- Degenerative Experiment
								171217,	-- Reconstructed Life
							},
						}),
					},
				}),
				q(58011, {	-- Bug Bites
					sourceQuests = { 59130 },	-- The House of Plagues
					provider = { "n", 159930 },	-- Plague Deviser Marileth
					coord = { 56.4, 57.2, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/6 Bloated Venom Sac
							provider = { "i", 173368 },	-- Bloated Venom Sac
							coord = { 54.6, 60.6, MALDRAXXUS },
							cr = 159856,	-- Virulent Pest
						}),
					},
				}),
				q(58016, {	-- Spores Galore
					sourceQuests = { 59130 },	-- The House of Plagues
					qgs = {
						168381,	-- Baroness Draka
						159930,	-- Plague Deviser Marileth
					},
					coords = {
						{ 50.3, 67.7, MALDRAXXUS },
						{ 56.5, 57.3, MALDRAXXUS },
					},
				}),
				q(58027, {	-- Slime, Anyone?
					sourceQuests = {
						58011,	-- Bug Bites
						58016,	-- Spores Galore
					},
					provider = { "n", 159930 },	-- Plague Deviser Marileth
					coord = { 56.4, 57.2, MALDRAXXUS },
					groups = {
						i(173891),	-- Plagueborn Slime (PET!)
					},
				}),
				q(58036, {	-- Hazardous Waste Collection
					sourceQuests = { 58027 },	-- Slime, Anyone?
					provider = { "n", 159930 },	-- Plague Deviser Marileth
					coord = { 56.4, 57.2, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/6 Laboratory Equipment
							provider = { "i", 173536 },	-- Laboratory Equipment
						}),
					},
				}),
				q(58045, {	-- Plague is Thicker Than Water
					sourceQuests = { 58027 },	-- Slime, Anyone?
					provider = { "n", 159930 },	-- Plague Deviser Marileth
					coord = { 56.4, 57.2, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/1 Korrim the Cunning slain
							provider = { "n", 161613 },	-- Korrim the Cunning
							coord = { 62.0, 62.8, MALDRAXXUS },
						}),
						i(175455),	-- Adored Apprentice's Gloves
						i(175458),	-- Favored Fanatic's Gauntlets
						i(175456),	-- Intimidating Initiate's Crushers
						i(175457),	-- Popular Pupil's Mitts
					},
				}),
				q(59223, {	-- By Any Other Name
					sourceQuests = {
						58031,	-- Applied Science
						58036,	-- Hazardous Waste Collection
						58045,	-- Plague is Thicker Than Water
					},
					provider = { "n", 159930 },	-- Plague Deviser Marileth
					coord = { 58.3, 71.6, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/1 Dreadshade Extract
							provider = { "i", 175410 },	-- Dreadshade Extract
							coord = { 58.0, 80.2, MALDRAXXUS },
							cr = 164759,	-- Blossoming Dreadshade
						}),
					},
				}),
				q(60831, {	-- Fit For a Margrave
					sourceQuests = { 59223 },	-- By Any Other Name
					provider = { "n", 159930 },	-- Plague Deviser Marileth
					coord = { 60.4, 71.6, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/2 Anima catalyzed
							provider = { "o", 353760 },	-- Anima Catalyst
							coord = { 60.4, 71.3, MALDRAXXUS },
						}),
						objective(2, {	-- 0/1 Potion formed
							provider = { "o", 345431 },	-- Potion Chamber
							coord = { 60.6, 71.5, MALDRAXXUS },
						}),
						i(175723),	-- Rejuvenating Serum
						i(175722),	-- Vial of Caustic Liquid
					},
				}),
				q(59231, {	-- Fathomless Power
					sourceQuests = { 60831 },	-- Fit For a Margrave
					provider = { "n", 159930 },	-- Plague Deviser Marileth
					coord = { 60.4, 71.6, MALDRAXXUS },
				}),
				------ Chapter 6 ------
				q(59202, {	-- Among the Chosen
					sourceQuests = {
						59231,	-- Fathomless Power
						60733,	-- Front and Center
						59009,	-- Her Rightful Place
					},
					provider = { "n", 168381 },	-- Baroness Draka
					coord = { 50.3, 67.7, MALDRAXXUS },
				}),
				q(59874, {	-- The Maw
					sourceQuests = { 59202 },	-- Among the Chosen
					provider = { "n", 164843 },	-- Baron Vyraz
					coord = { 38.2, 66.7, MALDRAXXUS },
				}),
				q(59897, {	-- Seeking the Baron
					sourceQuests = { 59874 },	-- The Maw
					provider = { "n", 164079 },	-- Highlord Bolvar Fordragon
					coord = { 39.9, 68.5, ORIBOS },
				}),
				q(60972, {	-- The Hunt for the Baron
					sourceQuests = { 59897 },	-- Seeking the Baron
					coord = { 44.9, 40.9, THE_MAW },
					maps = { 1960 },	-- The Maw (Scenario Map)
					groups = {
						objective(2, {	-- 0/12 Cauldron Keeper slain
							provider = { "n", 166678 },	-- Cauldron Keeper
						}),
					},
				}),
				q(59960, {	-- A Cooling Trail
					sourceQuests = { 60972 },	-- The Hunt for the Baron
					maps = { 1960 },	-- The Maw (Scenario Map)
					groups = {
						objective(1, {	-- 0/1 Find Darion Mograine
							provider = { "i", 181174 },	-- Amulet of the Horsemen
						}),
					},
				}),
				q(59959, {	-- The Brand Holds the Key
					sourceQuests = { 59960 },	-- A Cooling Trail
					provider = { "o", 355798 },	-- Cage
					coord = { 38.3, 48.5, THE_MAW },
					maps = { 1960 },	-- The Maw (Scenario Map)
					groups = {
						objective(1, {	-- 0/1 The Brand's Key
							provider = { "i", 178018 },	-- The Brand's Key
							coord = { 35.6, 44.8, THE_MAW },
							cr = 166670,	-- Brethlun the Brand
						}),
					},
				}),
				q(59962, {	-- Hope Never Dies
					sourceQuests = { 59959 },	-- The Brand Holds the Key
					provider = { "n", 171770 },	-- Ve'nari
					coord = { 36.5, 50.7, THE_MAW },
					maps = { 1960 },	-- The Maw (Scenario Map)
				}),
				q(59973, {	-- A Bond Beyond Death
					sourceQuests = { 59962 },	-- Hope Never Dies
					provider = { "n", 172414 },	-- Highlord Darion Mograine
					coord = { 32.9, 66.4, THE_MAW },
					maps = { 1960 },	-- The Maw (Scenario Map)
					groups = {
						objective(1, {	-- 0/1 Aid Alexandros
							provider = { "n", 166776 },	-- Alexandros Mograine
							coord = { 32.8, 66.4, THE_MAW },
						}),
						objective(2, {	-- 0/4 Entropic Stygia slain
							provider = { "n", 160897 },	-- Entropic Stygia
							coord = { 33.0, 66.4, THE_MAW },
						}),
						objective(3, {	-- 0/3 Congealed Torment slain
							provider = { "n", 165640 },	-- Congealed Torment
							coord = { 33.0, 66.4, THE_MAW },
						}),
						objective(4, {	-- 0/1 Deslan the Torturer slain
							provider = { "n", 166987 },	-- Deslan the Torturer
							coord = { 33.0, 66.6, THE_MAW },
						}),
					},
				}),
				q(59966, {	-- Delving Deeper
					sourceQuests = { 59962 },	-- Hope Never Dies
					provider = { "n", 171770 },	-- Ve'nari
					coord = { 36.2, 55.7, THE_MAW },
					maps = { 1960 },	-- The Maw (Scenario Map)
					groups = {
						objective(1, {	-- 0/1 Speak with Ve'nari
							provider = { "n", 171784 },	-- Ve'nari
						}),
					},
				}),
				q(61190, {	-- Wake of Ashes
					sourceQuests = { 59966 },	-- Delving Deeper
					provider = { "n", 172414 },	-- Highlord Darion Mograine
					coord = { 32.9, 66.4, THE_MAW },
					maps = { 1960 },	-- The Maw (Scenario Map)
				}),
				q(62654, {	-- Maw Walker
					sourceQuests = { 59973 },	-- A Bond Beyond Death
					provider = { "n", 162804 },	-- Ve'nari
					coord = { 49.9, 41.6, THE_MAW },
					maps = { 1960 },	-- The Maw (Scenario Map)
					groups = {
						i(175511),	-- Fallen Protector's Headguard
						i(175525),	-- Forgotten Pursuer's Cowl
						i(175524),	-- Risen Journeyman's Visage
						i(175526),	-- Vicious Reclaimer's Cover
					},
				}),
				q(59974, {	-- A Soul Saved
					sourceQuests = { 62654 },	-- Maw Walker
					provider = { "n", 167903 },	-- Baroness Draka
					coord = { 39.1, 49.9, ORIBOS },
				}),
				------ Chapter 7 ------
				q(59011, {	-- In Death We Are Truly Tested
					sourceQuests = { 59974 },	-- A Soul Saved
					provider = { "n", 162801 },	-- Alexandros Mograine
					coord = { 41.3, 60.5, MALDRAXXUS },
					groups = {
						objective(2, {	-- 0/1 Confront Vyraz
							provider = { "n", 169901 },	-- Baron Vyraz
							coord = { 41.2, 60.6, MALDRAXXUS },
						}),
						i(180666),	-- Bonebender's Warblade
						i(180672),	-- Bonebender's Warglaive
						i(180670),	-- Cruel Executioner's Bulwark
						i(180667),	-- Enlarged Jawbone Crossbow
						i(180665),	-- Grasping Greatstaff
						i(180664),	-- Reanimated Executioner's Crusher
						i(180669),	-- Reanimated Executioner's Greatsword
						i(180791),	-- Reanimated Executioner's Shank
						i(180673),	-- Reanimated Executioner's Sword
						i(180663),	-- War Scholar's Bonesaw
						i(180792),	-- War Scholar's Shortsword
						i(180790),	-- War Scholar's Stave
						i(180671),	-- War Scholar's Tome
						i(180668),	-- War Scholar's Wand
					},
				}),
				q(60737, {	-- The Door to the Unknown
					sourceQuests = { 59011 },	-- In Death We Are Truly Tested
					provider = { "n", 170309 },	-- Baroness Draka
					coord = { 50.5, 67.8, MALDRAXXUS },
				}),
				------ Epilogue ------
				q(59206, {	-- Words of the Primus
					sourceQuests = { 60737 },	-- The Door to the Unknown
					provider = { "n", 164545 },	-- Baroness Draka
					coord = { 39.1, 49.9, MALDRAXXUS },
				}),
				q(61715, {	-- Request of the Highlord
					sourceQuests = { 59206 },	-- Words of the Primus
					provider = { "n", 162928 },	-- Overseer Kah-Delen
					coord = { 54.4, 54.2, ORIBOS },
				}),
				q(61716, {	-- A Glimpse into Darkness
					sourceQuests = { 61715 },	-- Request of the Highlord
					provider = { "n", 173384 },	-- Highlord Bolvar Fordragon
					coord = { 40.3, 68.7, ORIBOS },
					groups = {
						objective(2, {	-- 0/1 Behold Bolvar's Vision
							provider = { "n", 164079 },	-- Highlord Bolvar Fordragon <Knights of the Ebon Blade>
							coord = { 40.0, 68.2, ORIBOS },
						}),
						i(184165),	-- Seal of Fordragon
					},
				}),
				------ Continues in Ardenweald ------
			}),
			header(HEADERS.AchCriteria, 14799.01, {	-- Theater of Pain
				q(62785, {	-- I Could Be A Contender
					sourceQuests = { 57425 },	-- Land of Opportunity
					provider = { "n", 161733 },	-- Anzio the Infallible
					coord = { 50.5, 51.6, MALDRAXXUS },
					isBreadcrumb = true,
				}),
				q(58068, {	-- ...Even The Most Ridiculous Request!
					sourceQuests = { 62785 },	-- I Could Be A Contender
					provider = { "n", 159689 },	-- Overseer Kalvaros
					coord = { 54.0, 50.8, MALDRAXXUS },
					groups = {
						objective(2, {	-- 0/1 Watch the Gunn show
							provider = { "n", 159824 },	-- Gunn Gorgebone
							coord = { 53.8, 51.0, MALDRAXXUS },
						}),
						objective(5, {	-- 0/1 Bring Rencissa the biggest rock you can find
							provider = { "n", 159696 },	-- Rencissa the Dynamo
							coord = { 54.0, 51.6, MALDRAXXUS },
						}),
					},
				}),
				q(58088, {	-- Juicing Up
					sourceQuests = { 58068 },	-- ...Even The Most Ridiculous Request!
					provider = { "n", 159827 },	-- Scrapper Minoire
					coord = { 53.8, 50.5, MALDRAXXUS },
				}),
				q(58090, {	-- Side Effects
					sourceQuests = { 58088 },	-- Juicing Up
					provider = { "n", 159833 },	-- So'narynar
					coord = { 53.7, 47.8, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/1 Necessary Enhancers
							provider = { "i", 177957 },	-- Necessary Enhancers
						}),
					},
				}),
				q(59750, {	-- How To Get A Head
					sourceQuests = { 62785 },	-- I Could Be A Contender
					provider = { "n", 161559 },	-- Louison
					coord = { 54.4, 48.6, MALDRAXXUS },
					qi = 177835,	-- Louison's Gristle Cutter (PQI!)
					groups = {
						objective(1, {	-- 0/12 Bloodtusk Skull
							provider = { "i", 177837 },	-- Bloodtusk Skull
						}),
						objective(2, {	-- 0/1 Deliver skulls to Marcel Mullby
							provider = { "n", 161710 },	-- Marcel Mullby <General Goods>
							coord = { 54.4, 49.4, MALDRAXXUS },
						}),
					},
				}),
				q(59781, {	-- The Last Guy
					sourceQuests = { 62785 },	-- I Could Be A Contender
					provider = { "n", 161559 },	-- Louison
					coord = { 54.4, 48.6, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/5 Dead Newcomer located
							provider = { "n", 166186 },	-- Dead Newcomer
							coord = { 56.2, 34.0, MALDRAXXUS },
						}),
						objective(2, {	-- 0/1 Deadeye slain
							provider = { "n", 165566 },	-- Deadeye
							coord = { 55.6, 32.8, MALDRAXXUS },
						}),
						i(175725),	-- Newcomer's Gladiatorial Badge
					},
				}),
				q(58575, {	-- Stuff We All Get
					sourceQuests = {
						59750,	-- How To Get A Head
						59781,	-- The Last Guy
					},
					provider = { "n", 161559 },	-- Louison
					coord = { 54.4, 48.6, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/12 Weapons of the Fallen
							providers = {
								{ "i", 174324 },	-- Weapons of the Fallen
								{ "o", 349509 },	-- Discarded Weapon
								{ "o", 340074 },	-- Discarded Weapon
								{ "o", 340072 },	-- Discarded Weapon
								{ "o", 340073 },	-- Discarded Weapon
							},
							coords = {
								{ 48.2, 48.1, MALDRAXXUS },
								{ 51.2, 45.4, MALDRAXXUS },
								{ 51.4, 49.4, MALDRAXXUS },
								{ 48.9, 45.0, MALDRAXXUS },
								{ 49.9, 48.2, MALDRAXXUS },
								{ 49.0, 49.3, MALDRAXXUS },
								{ 50.8, 46.5, MALDRAXXUS },
								{ 52.4, 48.0, MALDRAXXUS },
								{ 51.1, 44.4, MALDRAXXUS },
							},
						}),
					},
				}),
				q(59800, {	-- Team Spirit
					sourceQuests = {
						59750,	-- How To Get A Head
						59781,	-- The Last Guy
					},
					provider = { "n", 161559 },	-- Louison
					coord = { 54.4, 48.6, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/15 Arena Challengers splashed with Flask of Team Spirit
							provider = { "i", 177877 },	-- Flask of Team Spirit
						}),
					},
				}),
				q(58947, {	-- Test Your Mettle
					sourceQuests = {
						58575,	-- Stuff We All Get
						59800,	-- Team Spirit
					},
					provider = { "n", 161559 },	-- Louison
					coord = { 54.4, 48.6, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/1 Valuator Malus defeated
							provider = { "n", 163083 },	-- Valuator Malus <Arena Trainer>
							coord = { 53.8, 49.2, MALDRAXXUS },
						}),
						objective(2, {	-- 0/1 Tester Saharri defeated
							provider = { "n", 163084 },	-- Tester Sahaari <Match Scheduler>
							coord = { 55.0, 46.8, MALDRAXXUS },
						}),
					},
				}),
				q(59879, {	-- This Thing Of Ours
					sourceQuests = {
						58947,	-- Test Your Mettle
						58090,	-- Side Effects
					},
					provider = { "n", 161559 },	-- Louison
					coord = { 54.4, 48.6, MALDRAXXUS },
				}),
				q(59203, {	-- Leave Me a Loan
					sourceQuests = { 59879 },	-- This Thing of Ours
					provider = { "n", 159830 },	-- Au'narim
					coord = { 53.6, 47.5, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/6 Anima Vial
							provider = { "i", 175413 },	-- Anima Vial
						}),
					},
				}),
				q(59837, {	-- Working For The Living
					sourceQuests = { 59203 },	-- Leave Me a Loan
					provider = { "n", 159830 },	-- Au'narim
					coord = { 53.6, 47.5, MALDRAXXUS },
					maps = { 1691 },	-- Shattered Grove (Scenario Map)
					groups = {
						objective(1, {	-- 0/1 Zo'umlo slain
							provider = { "n", 166384 },	-- Zo'umlo <Containment Specialist>
						}),
						objective(4, {	-- 0/1 Khogov the Expunger captured
							provider = { "n", 166382 },	-- Khogov the Expunger
						}),
						objective(6, {	-- 0/20 Scrounging Animite slain
							providers = {
								{ "n", 163591 },	-- Scrounging Animite
								{ "n", 170723 },	-- Anima-Gorged Feaster
							},
						}),
						objective(7, {	-- 0/7 Dread Glutton slain
							provider = { "n", 162637 },	-- Dread Glutton
						}),
						objective(8, {	-- 0/10 Harrowing Glutton slain
							provider = { "n", 163594 },	-- Harrowing Glutton
						}),
					},
				}),
				q(58900, {	-- A Sure Bet
					sourceQuests = { 59837 },	-- Working For The Living
					provider = { "n", 161559 },	-- Louison
					coord = { 54.4, 48.6, MALDRAXXUS },
				}),
				q(57316, {	-- The Ladder
					sourceQuests = { 58900 },	-- A Sure Bet
					provider = { "n", 161733 },	-- Anzio the Infallible
					coord = { 50.5, 51.6, MALDRAXXUS },
					groups = {
						i(181529),	-- Ruthless Contender's Blade
						i(176283),	-- Ruthless Contender's Claymore
						i(176281),	-- Ruthless Contender's Crossbow
						i(176277),	-- Ruthless Contender's Dagger
						i(176278),	-- Ruthless Contender's Hammer
						i(181534),	-- Ruthless Contender's Rod
						i(176284),	-- Ruthless Contender's Shield
						i(181531),	-- Ruthless Contender's Spellblade
						i(176279),	-- Ruthless Contender's Staff
						i(176444),	-- Ruthless Contender's Steel
						i(176280),	-- Ruthless Contender's Sword
						i(176285),	-- Ruthless Contender's Tome
						i(176282),	-- Ruthless Contender's Wand
						i(176286),	-- Ruthless Contender's Warglaive
					},
				}),
			}),
			header(HEADERS.AchCriteria, 14799.02, {	-- Archival Protection
				q(62605, {	-- Broker Business
					sourceQuests = { 60733 },	-- Front and Center
					provider = { "o", 358533 },	-- Forgotten Supplies
					coord = { 38.2, 31.3, MALDRAXXUS },
					isBreadcrumb = true,
				}),
				q(58619, {	-- Read Between the Lines
					sourceQuests = { 62605 },	-- Broker Business
					provider = { "n", 166657 },	-- Ta'eran
					coord = { 40.6, 33.0, MALDRAXXUS },
				}),
				q(59917, {	-- Kill Them, Of Course
					sourceQuests = { 58619 },	-- Read Between the Lines
					provider = { "n", 166664 },	-- Ta'eran
					coord = { 43.0, 25.1, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/8 Enraged Glutton slain
							providers = {
								{ "n", 163415 },	-- Enraged Glutton
								{ "n", 176345 },	-- Enraged Glutton
							},
							coord = { 45.4, 33.6, MALDRAXXUS },
						}),
					},
				}),
				q(58621, {	-- Repeat After Me
					sourceQuests = { 58619 },	-- Read Between the Lines
					provider = { "n", 166664 },	-- Ta'eran
					coord = { 43.0, 25.1, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/1 Echo of the Hero slain
							provider = { "n", 162400 },	-- Echo of the Hero
							coord = { 44.0, 35.4, MALDRAXXUS },
						}),
						objective(2, {	-- 0/1 Echo of the Spy slain
							provider = { "n", 162399 },	-- Echo of the Spy
							coord = { 46.2, 28.6, MALDRAXXUS },
						}),
						objective(3, {	-- 0/1 Echo of the Chemist slain
							provider = { "n", 162402 },	-- Echo of the Chemist
							coord = { 40.6, 31.0, MALDRAXXUS },
						}),
						objective(4, {	-- 0/1 Echo of the Magus slain
							provider = { "n", 162401 },	-- Echo of the Magus
							coord = { 41.0, 27.8, MALDRAXXUS },
						}),
						objective(5, {	-- 0/1 Echo of the Crafter slain
							provider = { "n", 162403 },	-- Echo of the Crafter
							coord = { 47.2, 35.6, MALDRAXXUS },
						}),
						i(175707),	-- Signet of the Learned
					},
				}),
				q(58620, {	-- Slaylines
					sourceQuests = { 58621 },	-- Repeat After Me
					provider = { "n", 166664 },	-- Ta'eran
					coord = { 43.0, 25.1, MALDRAXXUS },
				}),
				q(58622, {	-- Secrets Among the Shelves
					sourceQuests = {
						59917,	-- Kill Them, Of Course
						58620,	-- Slaylines
					},
					provider = { "n", 166664 },	-- Ta'eran
					coord = { 43.0, 25.1, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/2 Beginner's Guide to Polearms
							provider = { "o", 354076 },	-- Beginner's Guide To Polearms
							coord = { 42.0, 23.5, MALDRAXXUS },
						}),
					},
				}),
				q(60900, {	-- Archival Protection
					sourceQuests = { 58622 },	-- Secrets Among the Shelves
					provider = { "n", 170667 },	-- Ta'eran
					coord = { 41.7, 23.6, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/1 The Archivist slain
							provider = { "n", 161896 },	-- The Archivist
							coord = { 42.0, 23.2, MALDRAXXUS },
						}),
					},
				}),
				q(59994, {	-- Trust Fall
					sourceQuests = { 60900 },	-- Archival Protection
					provider = { "n", 162476 },	-- Ta'eran
					groups = {
						objective(2, {	-- 0/1 Volume of Victory: Vol 1
							providers = {
								{ "i", 178020 },	-- Volume of Victory: Vol 1
								{ "o", 340455 },	-- Volumes of Victory: Vol 1
							},
							coord = { 45.5, 32.1, MALDRAXXUS },
						}),
						i(175517),	-- Corpse-Stitcher's Slippers
						i(175516),	-- Cruel Executioner's Stompers
						i(175519),	-- Deceitful Agent's Treads
						i(175518),	-- Flesh Architect's Galoshes
					},
				}),
				q(58623, {	-- A Complete Set
					sourceQuests = { 59994 },	-- Trust Fall
					provider = { "n", 166806 },	-- Ta'eran
					coord = { 43.0, 25.1, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/5 Volume of Victory
							providers = {
								{ "i", 174377 },	-- Volume of Victory
								{ "o", 349921 },	-- Volumes of Victory: Vol 583
							},
							coord = { 45.2, 31.8, MALDRAXXUS },
						}),
						objective(2, {	-- 0/72 Additional Volumes of Victory
							providers = {
								{ "i", 178019 },	-- Additional Volumes of Victory
								{ "o", 349905 },	-- Additional Volumes of Victory
							},
							coord = { 45.2, 32.3, MALDRAXXUS },
						}),
						o(349911, {	-- Additional Volumes
							coord = { 45.3, 31.9, MALDRAXXUS },
							groups = { i(178019) },	-- Additional Volumes of Victory (QI!)
						}),
						o(349904, {	-- Volumes of Victory: Vol 38
							coord = { 45.2, 31.9, MALDRAXXUS },
							groups = { i(174377) },	-- Volume of Victory (QI!)
						}),
					},
				}),
			}),
			header(HEADERS.AchCriteria, 14799.03, {	-- Mixing Monstrosities
				q(59430, {	-- A Plague On Your House
					sourceQuests = { 57425 },	-- Land of Opportunity
					provider = { "n", 165049 },	-- Judas Sneap
					coord = { 58.0, 72.1, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/1 Speak with Vial Master Lurgy
							provider = { "n", 165052 },	-- Vial Master Lurgy
							coord = { 59.4, 73.0, MALDRAXXUS },
						}),
						objective(2, {	-- 0/1 Speak with Foul-Tongue Cyrlix
							provider = { "n", 157313 },	-- Foul-Tongue Cyrlix <Master of Mixing>
							coord = { 58.6, 73.4, MALDRAXXUS },
						}),
						objective(3, {	-- 0/1 Speak with Boil Master Yetch
							provider = { "n", 157945 },	-- Boil Master Yetch
							coord = { 59.0, 73.8, MALDRAXXUS },
						}),
					},
				}),
				q(58431, {	-- Pool of Potions
					sourceQuests = { 59430 },	-- Plagues Aid
					provider = { "n", 157945 },	-- Boil Master Yetch
					coord = { 59.0, 73.8, MALDRAXXUS },
					groups = {
						objective(2, {	-- 0/1 Pool of Potions slain
							provider = { "n", 165145 },	-- Pool of Potions
						}),
					},
				}),
			}),
			header(HEADERS.AchCriteria, 14799.04, {	-- Wasteland Work
				q(58785, {	-- Smack And Grab
					sourceQuests = { 57425 },	-- Land of Opportunity
					provider = { "n", 162615 },	-- Caleesy
					coord = { 47.0, 49.0, MALDRAXXUS },
				}),
				q(58750, {	-- Take The Bull By The Horns
					sourceQuests = { 57425 },	-- Land of Opportunity
					provider = { "n", 162474 },	-- Dundae
					coord = { 46.8, 48.5, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/5 Bloodskin Tauralus returned
							provider = { "i", 174749 },	-- Bone Splinter
						}),
						objective(2, {	-- 0/10 Juicy Nibbler
							providers = {
								{ "i", 174751 },	-- Juicy Nibbler
								{ "o", 341455 },	-- Juicy Nibbler
							},
							coords = {
								{ 42.9, 51.4, MALDRAXXUS },
								{ 43.0, 48.7, MALDRAXXUS },
								{ 43.0, 50.1, MALDRAXXUS },
								{ 43.2, 52.4, MALDRAXXUS },
								{ 44.1, 50.4, MALDRAXXUS },
								{ 44.2, 52.5, MALDRAXXUS },
								{ 44.2, 54.1, MALDRAXXUS },
								{ 44.3, 48.4, MALDRAXXUS },
								{ 44.3, 55.4, MALDRAXXUS },
								{ 44.4, 46.0, MALDRAXXUS },
							},
						}),
					},
				}),
				q(58794, {	-- Stabbing Wasteward
					sourceQuests = {
						58785,	-- Smack And Grab
						58750,	-- Take The Bull By The Horns
					},
					provider = { "n", 162474 },	-- Dundae
					coord = { 46.8, 48.5, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/1 Satiated Sawtooth slain
							provider = { "n", 164587 },	-- Satiated Sawtooth
							coord = { 42.4, 48.4, MALDRAXXUS },
						}),
						objective(2, {	-- 0/10 Juicy Nibbler
							providers = {
								{ "i", 174751 },	-- Juicy Nibbler
								{ "o", 341455 },	-- Juicy Nibbler
							},
							coords = {
								{ 42.9, 51.4, MALDRAXXUS },
								{ 43.0, 48.7, MALDRAXXUS },
								{ 43.0, 50.1, MALDRAXXUS },
								{ 43.2, 52.4, MALDRAXXUS },
								{ 44.1, 50.4, MALDRAXXUS },
								{ 44.2, 52.5, MALDRAXXUS },
								{ 44.2, 54.1, MALDRAXXUS },
								{ 44.3, 48.4, MALDRAXXUS },
								{ 44.3, 55.4, MALDRAXXUS },
								{ 44.4, 46.0, MALDRAXXUS },
							},
						}),
						objective(3, {	-- 0/1 Bone Splinter
							provider = { "i", 174749 },	-- Bone Splinter
						}),
					},
				}),
			}),
			------ Miscellaneous ------
			q(57284, {	-- Blade of Blades
				description = HAS_A_CHANCE_TO_BE_OFFERED_BY_A_DESCRIPTION,
				sourceQuests = { 57245 },	-- Ani-Matter Animator
				qgs = {
					157168,	-- Stubborn Animate
					157169,	-- Bone Remains
				},
				coord = { 27.1, 51.7, MALDRAXXUS },
				_drop = { "isDaily" },
				groups = {
					objective(1, {	-- 0/10 Forgotten Weapon
						providers = {
							{ "i", 171206 },	-- Forgotten Weapon
							{ "o", 334587 },	-- Forgotten Weapon
						},
					}),
					objective(2, {	-- 0/1 Foe Cleaver
						providers = {
							{ "i", 171205 },	-- Foe Cleaver
							{ "o", 334587 },	-- Forgotten Weapon
						},
					}),
				},
			}),
			q(57278, {	-- Bring Me Their Heads
				description = HAS_A_CHANCE_TO_BE_OFFERED_BY_A_DESCRIPTION,
				sourceQuests = { 57245 },	-- Ani-Matter Animator
				qgs = {
					157168,	-- Stubborn Animate
					157169,	-- Bone Remains
				},
				coord = { 29.8, 49.7, MALDRAXXUS },
				_drop = { "isDaily" },
				groups = {
					objective(1, {	-- 0/10 Traitor's Head
						provider = { "i", 171204 },	-- Traitor's Head
						crs = {
							157096,	-- Violent Animate
							160264,	-- Ossein Strongarm
							161928,	-- Ossein Boneshaper
						},
					}),
				},
			}),
			q(62804, {	-- Filling the Tanks
				qs = 184155,	-- Recovered Containment Pack (QS!)
				coord = { 58.6, 74.2, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/1 Slay Volatile Jelly in the House of Plagues
						provider = { "n", 171290 },	-- Volatile Jelly
						coord = { 66.3, 74.9, MALDRAXXUS },
					}),
					objective(2, {	-- 0/1 Slay Constructed Ooze in the Stitchyard
						provider = { "n", 175090 },	-- Constructed Ooze
						coord = { 26.6, 28.6, MALDRAXXUS },
					}),
					objective(3, {	-- 0/1 Slay Bubbling Sclerosis in the Theater of Pain
						provider = { "n", 161599 },	-- Bubbling Sclerosis
						coord = { 48.8, 45.0, MALDRAXXUS },
					}),
					objective(4, {	-- 0/1 Slay Necrotic Droplet in the Temple of Courage
						provider = { "n", 175091 },	-- Necrotic Droplet
						coord = { 38.2, 52.6, BASTION },
					}),
					objective(5, {	-- 0/1 Slay Primordial Sludge in the Blistering Bog
						providers = {
							{ "n", 166206 },	-- Primordial Sludge
							{ "n", 166305 },	-- Primordial Sludge
						},
						coord = { 36.0, 32.2, REVENDRETH },
					}),
					objective(6, {	-- 0/1 Slay Bubbleblood in the Forgotten Wounds
						provider = { "n", 162727 },	-- Bubbleblood
						coord = { 52.4, 35.2, MALDRAXXUS },
					}),
					objective(7, {	-- 0/1 Slay Resonant Misery in the Maw
						provider = { "n", 169780 },	-- Resonant Misery
						coord = { 23.8, 47.0, THE_MAW },
					}),
					objective(8, {	-- 0/1 Slay Congealed Ash in the Ember Ward
						provider = { "n", 175094 },	-- Congealed Ash
						coord = { 25.4, 55.4, REVENDRETH },
					}),
					objective(9, {	-- 0/1 Slay Bubbling Purity in The Temple of Purity
						provider = { "n", 175098 },	-- Bubbling Purity
						coord = { 57.0, 77.2, BASTION },
					}),
					objective(10, {	-- 0/1 Slay Margrave Stradama in Plaguefall
						provider = { "n", 164267 },	-- Margrave Stradama
					}),
					i(184156),	-- Pristine Containment Pack
				},
			}),
			q(60179, {	-- Memory of Honor
				sourceQuests = { 57425 },	-- Land of Opportunity
				provider = { "o", 351467 },	-- Faded Epitaphs
				coord = { 48.3, 57.7, MALDRAXXUS },
			}),
			q(59867, {	-- WANTED: Appraiser Vix
				provider = { "o", 349612 },	-- Wanted: Appraiser Vix
				coord = { 54.1, 47.5, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/1 Appraiser Vix slain
						provider = { "n", 162114 },	-- Appraiser Vix
						coord = { 52.6, 24.2, MALDRAXXUS },
					}),
				},
			}),
			q(62462, {	-- WANTED: The Key of Eyes
				provider = { "o", 358382 },	-- Wanted: Chelicera
				coord = { 53.0, 41.4, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/1 Key of Eyes
						provider = { "i", 183728 },	-- Key of Eyes
					}),
					objective(2, {	-- 0/1 Chelicera slain
						provider = { "n", 174346 },	-- Chelicera
						coord = { 56.4, 12.0, MALDRAXXUS },
					}),
				},
			}),
			q(62085, {	-- ...Why Me?
				qs = 182618,	-- Reclaimed Vessel (QS!)
			}),
			n(BONUS_OBJECTIVES, sharedData({
				sourceQuests = { 62159 },	-- Aiding the Shadowlands
				customCollect = "SL_SKIP",	-- SL Skip Character
				lockCriteria = { 1, "lvl", 60 },
			}, sharedData({ timeline = { ADDED_9_0_2 } }, {
				q(62742, {	-- Avoid 'Em Like the Plague
					coord = { 58.0, 63.6, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/100% Aid House of Plagues survivors
							providers = {
								{ "n", 160048 },	-- Plaguedoused Remnant
								{ "n", 167923 },	-- Diseased Remnant
								{ "n", 167948 },	-- Infectious Monstrosity
								{ "o", 364043 },	-- Cleansing Formula
								{ "n", 167949 },	-- Plague-Ridden Survivor
							},
						}),
						i(181638),	-- Gorewrought Drape
					},
				}),
				q(62741, {	-- Choice of Action
					coord = { 35.2, 66.6, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/100% House of the Chosen attacked
							providers = {
								{ "n", 170553 },	-- Paleskull Hauler
								{ "n", 170929 },	-- Chosen Vindicator
								{ "n", 173948 },	-- Chosen Initiate
								{ "n", 170583 },	-- Chosen Warborn <Initiate Trainer>
								{ "n", 170931 },	-- Chosen Outfitter
								{ "o", 363965 },	-- Volatile Runes
								{ "o", 363911 },	-- Chosen Battlearmor
								{ "o", 363963 },	-- Reinforced Bindings
								{ "o", 363966 },	-- Powerful Swiftblade
								{ "n", 164824 },	-- Chosen Protector
								{ "n", 170580 },	-- Siege Captain
								{ "n", 170908 },	-- Chosen Sharpshooter
							},
						}),
					},
				}),
				q(62743, {	-- Decaying Situation
					coord = { 69.6, 52.4, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/100% Glutharn's Decay Secured
							providers = {
								{ "n", 171381 },	-- Decadious
								{ "n", 168266 },	-- Morbid Boneguard
								{ "n", 164273 },	-- Morbid Ritualist
								{ "n", 171092 },	-- Remnant of Glutharn
								{ "n", 169129 },	-- Rotdust Bat
								{ "n", 165024 },	-- Bone Stake
								{ "n", 163414 },	-- Morbid Disciple
								{ "n", 168453 },	-- Animated Pointer
								{ "n", 174993 },	-- Ritual Circle
								{ "n", 175162 },	-- Bloodtusk Ancient
								{ "n", 170456 },	-- Diseased Galescreamer
								{ "n", 176393 },	-- Ritual Circle
							},
						}),
						i(181664),	-- Bloodsilk Hood
						i(181666),	-- Corpsehide Helm
						i(181665),	-- Fleshscale Coif
						i(181651),	-- Steelcore Helmet
					},
				}),
				q(62721, {	-- Deconstructing The Problem
					coord = { 33.4, 27.2, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/100% Construct House Operations Disrupted
							providers = {
								{ "n", 169341 },	-- Soulspliced Veteran
								{ "n", 165337 },	-- Hulking Fleshwarden
								{ "n", 164963 },	-- Lesser Amalgam
								{ "n", 165214 },	-- Warstitched Salvager
								{ "n", 165349 },	-- Animated Corpsehound
								{ "n", 165044 },	-- Stitched Sorter
								{ "n", 169312 },	-- Tabulator Hymeris <Accountancy>
								{ "n", 169315 },	-- Leacher Cvan <Deconstructor>
								{ "n", 159707 },	-- Doctor Hivvil <Separation Specialist>
								{ "n", 169574 },	-- Fastbind Stitcher
								{ "n", 159759 },	-- Warstitched Surgeon
								{ "n", 165208 },	-- Warstitched Guard
							},
						}),
						objective(2, {	-- 0/1 Prisoner Cage Key
							providers = {
								{ "i", 183987 },	-- Prisoner Cage Key
								{ "o", 355194 },	-- Rune of Constructs
							},
							coord = { 27.5, 50.2, MALDRAXXUS },
						}),
						i(181679),	-- Bloodsilk Wristwraps
						i(181682),	-- Corpsehide Wristwraps
						i(181681),	-- Fleshscale Wristwraps
						i(181680),	-- Steelcore Wristwraps
					},
				}),
				q(62712, {	-- War of Attrition
					coord = { 38.8, 48.4, MALDRAXXUS },
					groups = {
						objective(1, {	-- 0/100% Wear down the enemy Forces
							providers = {
								{ "n", 157669 },	-- Steelskin Vanguard
								{ "n", 174898 },	-- Injured Vanguard
								{ "n", 160474 },	-- Fleshsewn Scavenger
								{ "n", 167271 },	-- Blastsewn Loader
								{ "n", 156591 },	-- Steelskin Brutalizer
								{ "n", 160407 },	-- Bonearmed Decapitator
								{ "n", 160883 },	-- Strategist Ocra <Transport Specialist>
								{ "n", 160996 },	-- Munitioner Vizic <Supplies>
								{ "n", 169161 },	-- Steelskin Vanguard
								{ "n", 160479 },	-- Steelskin Linebreaker
								{ "n", 160884 },	-- Steelskin Reader <Map Assistant>
								{ "n", 167458 },	-- Boneshard Breacher
							},
						}),
						i(181676),	-- Bloodsilk Cord
						i(181678),	-- Corpsehide Belt
						i(181677),	-- Fleshscale Belt
						i(181675),	-- Steelcore Girdle
					},
				}),
			}))),
		}),
		n(QUESTS, sharedData({ isWeekly = true }, {
			q(57245, {	-- Ani-Matter Animator
				provider = { "n", 157076 },	-- Synder Sixfold
				coord = { 26.3, 42.7, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/15 Animates Recruited
						provider = { "i", 175827 },	-- Ani-Matter Orb
					}),
					i(175841),	-- Ani-Matter Orb (QI!)
				},
			}),
			q(57301, {	-- Callous Concoctions
				sourceQuests = { 58431 },	-- Pool of Potions
				provider = { "n", 157313 },	-- Foul-Tongue Cyrlix
				coord = { 58.5, 73.4, MALDRAXXUS },
				groups = {
					objective(2, {	-- 0/3 Oozing Ingredients thrown into Pool of Mixed Monstrosities
						provider = { "n", 157226 },	-- Pool of Mixed Monstrosities
					}),
				},
			}),
		})),
		n(QUESTS, sharedData({ isWorldQuest = true }, {	-- shows up in /attwq without this even though there are no related collectibles
			q(59827, {	-- Bet On Yourself (Devmorta)
				provider = { "n", 159830 },	-- Au'narim
				coord = { 53.7, 47.5, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/1 Devmorta slain
						provider = { "n", 162875 },	-- Devmorta
						coord = { 50.2, 47.4, MALDRAXXUS },
					}),
				},
			}),
			q(59826, {	-- Bet On Yourself (Mistress Dyrax)
				provider = { "n", 159830 },	-- Au'narim
				coord = { 53.7, 47.5, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/1 Mistress Dyrax slain
						provider = { "n", 162880 },	-- Mistress Dyrax
						coord = { 50.4, 47.4, MALDRAXXUS },
					}),
				},
			}),
			q(59828, {	-- Bet On Yourself (Ti'or)
				provider = { "n", 159830 },	-- Au'narim
				coord = { 53.7, 47.5, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/1 Ti'or slain
						provider = { "n", 162874 },	-- Ti'or
						coord = { 50.2, 47.2, MALDRAXXUS },
					}),
				},
			}),
		})),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.SL, {
	m(SHADOWLANDS, {
		m(MALDRAXXUS, {
			n(QUESTS, {
				q(59429),	-- Triggered along with 59428 when looting Strange Growth (spellID 348521)
				q(59439),	-- triggered when throwing Viscous Oil from Burning Extract into the Pool of Potions while on the quest "Pool of Potions"
				q(59677),	-- Triggered when looting the Battlefront Rations Key (itemID 180277)
				q(57619),	-- triggered while on "In Death We Are Truly Tested"	-- not sure if from using the extra action button to summon Vyraz, during the encounter, or when Draka picks you up
				q(59843),	-- triggered when turning in "A Sure Bet"
				q(62411),	-- First time turning in Ani-Matter Animator (57245)
			}),
		}),
	}),
}));
