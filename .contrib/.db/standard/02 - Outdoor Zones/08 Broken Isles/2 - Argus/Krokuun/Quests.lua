---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(BROKEN_ISLES, ARGUS, KROKUUN, {
	n(QUESTS, {
		q(40238, {	-- A Grim Equation
			sourceQuests = { 47431 },	-- Gathering Light
			provider = { "n", 121521 },	-- Grand Vindicator Sorvos
			coord = { 40.0, 63.1, KROKUUN },
			groups = {
				objective(1, {	-- 0/1 Eastern Soul Coffer destroyed
					provider = { "n", 125966 },	-- Soul Coffer
					coord = { 40.2, 70.6, KROKUUN },
				}),
				objective(2, {	-- 0/1 Southern Soul Coffer destroyed
					provider = { "n", 126608 },	-- Soul Coffer
					coord = { 37.8, 69.0, KROKUUN },
				}),
				objective(3, {	-- 0/1 Western Soul Coffer destroyed
					provider = { "n", 126609 },	-- Soul Coffer
					coord = { 34.0, 72.2, KROKUUN },
				}),
			},
		}),
		q(48483, {	-- A Stranger's Plea
			sourceQuests = { 46938 },	-- Alone in the Abyss
			provider = { "n", 126239 },	-- Chieftain Hatuun
			coord = { 58.8, 78.4, KROKUUN },
			qi = 152472,	-- Chieftain's Salve (PQI!)
			groups = {
				objective(1, {	-- 0/8 Felbound Drudge healed
					provider = { "n", 123085 },	-- Felbound Drudge
					coord = { 57.0, 78.6, KROKUUN },
				}),
			},
		}),
		q(46842, {	-- A Strike at the Heart
			sourceQuests = {
				46840,	-- Prisoners No More
				46841,	-- Threat Reduction
			},
			provider = { "n", 120953 },	-- High Exarch Turalyon
			coord = { 50.3, 53.8, KROKUUN },
			groups = {
				objective(1, {	-- 0/1 Speak with Turalyon to begin the fight
					provider = { "n", 120738 },	-- High Exarch Turalyon
					coord = { 51.4, 52.8, KROKUUN },
				}),
				objective(2, {	-- 0/1 Aggonar slain
					provider = { "n", 119397 },	-- Aggonar <King of the Pits>
					coord = { 52.2, 52.2, KROKUUN },
				}),
			},
		}),
		q(47990, {	-- A Touch of Fel
			sourceQuests = {
				47988,	-- Chaos Theory
				47987,	-- Preventive Measures
				47986,	-- Scars of the Past
			},
			provider = { "n", 124975 },	-- Image of Grand Artificer Romuul
			coord = { 60.7, 47.2, KROKUUN },
			groups = {
				objective(1, {	-- 0/1 Immaculate Felcore
					providers = {
						{ "i", 151851 },	-- Immaculate Felcore
						{ "o", 244601 },	-- Spire Stabilizer
						{ "o", 244601 },	-- Spire Stabilizer
					},
					coord = { 55.5, 35.3, KROKUUN },
					crs = {
						125103,	-- Igneous Crusher
						125109,	-- Blazing Felshard
						125110,	-- Wrathful Ember
					},
				}),
			},
		}),
		q(47526, {	-- Bringing the Big Guns
			sourceQuests = { 47771 },	-- Locating the Longshot
			provider = { "n", 121517 },	-- Baraat the Longshot
			coord = { 31.5, 63.7, KROKUUN },
		}),
		q(47988, {	-- Chaos Theory
			sourceQuests = { 47892 },	-- Storming the Citadel
			provider = { "n", 124972 },	-- Illidan Stormrage
			coord = { 60.7, 44.0, KROKUUN },
			groups = {
				objective(1, {	-- 0/12 Nath'raxxan forces slain
					providers = {
						{ "n", 125121 },	-- Nath'raxxan Fleshcarver
						{ "n", 125129 },	-- Nath'raxxan Doomshot
						{ "n", 125223 },	-- Ravenous Soulhunter
						{ "n", 125139 },	-- Nathrezim Banelord
					},
					coords = {
						{ 60.4, 29.6, KROKUUN },
						{ 61.8, 41.4, KROKUUN },
						{ 61.2, 42.2, KROKUUN },
					},
				}),
			},
		}),
		q(46213, {	-- Crystals Not Included
			sourceQuests = { 47431 },	-- Gathering Light
			provider = { "n", 121519 },	-- Captain Fareeya
			coord = { 40.5, 63.5, KROKUUN },
			groups = {
				objective(1, {	-- 0/10 Argunite Crystal
					providers = {
						{ "i", 150942 },	-- Argunite Crystal
						{ "o", 267729 },	-- Argunite Crystal
					},
				}),
			},
		}),
		q(47991, {	-- Dark Machinations
			sourceQuests = {
				47988,	-- Chaos Theory
				47987,	-- Preventive Measures
				47986,	-- Scars of the Past
			},
			provider = { "n", 124972 },	-- Illidan Stormrage
			coord = { 60.7, 44.0, KROKUUN },
		}),
		q(47992, {	-- Dawn of Justice
			sourceQuests = {
				47990,	-- A Touch of Fel
				47991,	-- Dark Machinations
				47989,	-- Heralds of Apocalypse
			},
			provider = { "n", 120763 },	-- High Exarch Turalyon
			coord = { 60.9, 47.2, KROKUUN },
			groups = {
				objective(1, {	-- 0/1 Take control of the Lightforged Warframe
					provider = { "n", 124987 },	-- Lightforged Warframe
					coord = { 60.8, 47.4, KROKUUN },
				}),
				objective(2, {	-- 0/60 Reinforcements slain
					providers = {
						{ "n", 125149 },	-- Nath'raxxan Felguard
						{ "n", 125338 },	-- Nath'raxxan Highguard
						{ "n", 125850 },	-- Abyssal Annihilator
						{ "n", 125339 },	-- Nath'raxxan Warbringer
					},
					coords = {
						{ 52.0, 22.0, KROKUUN },
						{ 51.2, 20.2, KROKUUN },
						{ 53.4, 22.4, KROKUUN },
						{ 51.2, 20.0, KROKUUN },
					},
				}),
				objective(3, {	-- 0/3 Nath'raxxan Rift closed
					providers = {
						{ "n", 125149 },	-- Nath'raxxan Felguard
						{ "n", 125338 },	-- Nath'raxxan Highguard
						{ "n", 125850 },	-- Abyssal Annihilator
						{ "n", 125339 },	-- Nath'raxxan Warbringer
					},
					coords = {
						{ 52.0, 22.0, KROKUUN },
						{ 51.2, 20.2, KROKUUN },
						{ 53.4, 22.4, KROKUUN },
						{ 51.2, 20.0, KROKUUN },
					},
				}),
			},
		}),
		q(47891, {	-- Dire News
			sourceQuests = { 47890 },	-- Visions of Torment
			provider = { "n", 124595 },	-- Magni Bronzebeard
			coord = { 56.9, 65.8, KROKUUN },
		}),
		q(47508, {	-- Fire at Will
			sourceQuests = {
				40238,	-- A Grim Equation
				46213,	-- Crystals Not Included
				47541,	-- The Best Prevention
			},
			provider = { "n", 121578 },	-- Archmage Y'mera
			coord = { 31.7, 71.9, KROKUUN },
			groups = {
				objective(1, {	-- 0/30 Frenzied Plaguewing slain
					provider = { "n", 122833 },	-- Frenzied Plaguewing
				}),
			},
		}),
		q(46839, {	-- From Darkness
			sourceQuests = { 46816 },	-- Rendezvous
			provider = { "n", 120529 },	-- High Exarch Turalyon
			coord = { 56.7, 67.4, KROKUUN },
		}),
		q(47989, {	-- Heralds of Apocalypse
			sourceQuests = {
				47988,	-- Chaos Theory
				47987,	-- Preventive Measures
				47986,	-- Scars of the Past
			},
			provider = { "n", 125443 },	-- Alleria Windrunner
			coord = { 61.6, 46.8, KROKUUN },
			groups = {
				objective(1, {	-- 0/1 Lady Heretica slain
					provider = { "n", 125115 },	-- Lady Heretica
					coord = { 47.8, 30.4, KROKUUN },
				}),
				objective(2, {	-- 0/1 Mistress Apostriss slain
					provider = { "n", 125114 },	-- Mistress Apostriss
					coord = { 52.0, 37.2, KROKUUN },
				}),
			},
		}),
		q(47104, {	-- Imprisoned Inquisitor
			sourceQuests = { 47554 },	-- Intercepting the Legion's Plans
			provider = { "n", 121519 },	-- Captain Fareeya
			coord = { 40.5, 63.6, KROKUUN },
			lvl = 110,
		}),
		q(47554, {	-- Intercepting the Legion's Plans
			sourceQuests = { 47102 },	-- The Mysterious Missive
			provider = { "n", 121519 },	-- Captain Fareeya
			coord = { 40.5, 63.6, KROKUUN },
			lvl = 45,
			groups = {
				objective(1, {	-- 0/2 Enigmatic Legion Orders
					provider = { "i", 150995 },	-- Enigmatic Legion Orders
					crs = {
						121531,	-- Felscarred Destroyer
						121548,	-- Foebreaker Vanguard
						123109,	-- Seething Harbinger
						123110,	-- Shadowbound Defiler
						125151,	-- Vanguard Portal-Master
						125152,	-- Vanguard Scout
					},
				}),
				objective(2, {	-- 0/1 Army of the Light Code Book
					provider = { "i", 150993 },	-- Army of the Light Code Book
				}),
			},
		}),
		q(48440, {	-- Into the Night
			sourceQuests = { 47224 },	-- The Vindicaar
			provider = { "n", 120977 },	-- Prophet Velen
			coord = { 39.1, 78.2, 893 },	-- The Vindicaar (introductory scenario)
			maps = {
				891,	-- Azuremyst Isle (introductory scenario)
				892,	-- The Exodar (introductory scenario)
				894,	-- The Vindicaar (introductory scenario)
			},
			lvl = 110,
		}),
		q(47754, {	-- Lightly Roasted
			sourceQuests = { 47526 },	-- Bringing the Big Guns
			provider = { "n", 124906 },	-- Image of Grand Artificer Romuul
			coord = { 31.6, 58.0, KROKUUN },
		}),
		q(47223, {	-- Light's Exodus
			sourceQuests = { 47222 },	-- Two If By Sea
			provider = { "n", 121756 },	-- Vindicator Boros
			coord = { 21.4, 55.2, 891 },	-- Azuremyst Isle (introductory scenario)
			maps = {
				892,	-- The Exodar (introductory scenario)
				893,	-- The Vindicaar (introductory scenario)
				894,	-- The Vindicaar (introductory scenario)
			},
			lvl = 110,
		}),
		q(47653, {	-- Light's Return
			sourceQuests = { 47652 },	-- The Light Mother
			provider = { "n", 122621 },	-- High Exarch Turalyon
			coord = { 37.3, 53.6, KROKUUN },
		}),
		q(47771, {	-- Locating the Longshot
			sourceQuests = { 47508 },	-- Fire at Will
			provider = { "n", 121578 },	-- Archmage Y'mera
			coord = { 31.7, 71.9, KROKUUN },
		}),
		q(47993, {	-- Lord of the Spire
			sourceQuests = { 47992 },	-- Dawn of Justice
			groups = {
				objective(1, {	-- 0/1 Lord Nath'raxas slain
					provider = { "n", 125034 },	-- Lord Nath'raxas
					coord = { 44.2, 7.2, KROKUUN },
				}),
			},
		}),
		q(46297, {	-- Overwhelming Power
			sourceQuests = { 46938 },	-- Alone in the Abyss
			provider = { "n", 119535 },	-- Illidan Stormrage
			coord = { 60.8, 79.5, KROKUUN },
			groups = {
				objective(1, {	-- 0/1 Eredar encountered
					providers = {
						{ "n", 119533 },	-- Felsiege Doomcaller
						{ "n", 120322 },	-- Felsiege Champion
						{ "n", 123418 },	-- Felsiege Champion
						{ "n", 123421 },	-- Felsiege Doomcaller
						{ "n", 119597 },	-- Felsiege Champion
						{ "n", 122922 },	-- Felsiege Doomcaller
						{ "n", 123420 },	-- Felsiege Doomcaller
						{ "n", 123422 },	-- Felsiege Champion
					},
				}),
				objective(3, {	-- 0/1 Fiend encountered
					providers = {
						{ "n", 119576 },	-- Vilefiend
						{ "n", 119602 },	-- Vilefiend
					},
					coords = {
						{ 60.2, 78.0, KROKUUN },
						{ 54.8, 81.2, KROKUUN },
					},
				}),
				objective(4, {	-- 0/12 Demons slain
					providers = {
						{ "n", 119533 },	-- Felsiege Doomcaller
						{ "n", 119604 },	-- Scarwing Harrier
						{ "n", 121347 },	-- Doomfire Vanguard
						{ "n", 123420 },	-- Felsiege Doomcaller
						{ "n", 124670 },	-- Eredar Overseer
						{ "n", 119576 },	-- Vilefiend
						{ "n", 122922 },	-- Felsiege Doomcaller
						{ "n", 123421 },	-- Felsiege Doomcaller
						{ "n", 119597 },	-- Felsiege Champion
						{ "n", 120322 },	-- Felsiege Champion
						{ "n", 122924 },	-- Eredar Conqueror
						{ "n", 123422 },	-- Felsiege Champion
					},
				}),
				i(152695),	-- Crest of the Grand Army
				i(152690),	-- Darkfall Arcanum
				i(152692),	-- Devastator Anchor Crystal
				i(152691),	-- Doomcaller Heart
				i(152694),	-- Felbound Drudge's Sorrow
				i(153421),	-- Grinning Vilefiend Skull
				i(152696),	-- Manacle of Dominance
				i(152697),	-- Mark of Defiant Survival
				i(152715),	-- Scarwing Talon
				i(152693),	-- Volatile Devastator Round
			},
		}),
		q(47987, {	-- Preventive Measures
			sourceQuests = { 47892 },	-- Storming the Citadel
			provider = { "n", 124974 },	-- Prophet Velen
			coord = { 61.1, 47.7, KROKUUN },
			groups = {
				objective(1, {	-- 0/9 Warriors sanctified
					provider = { "i", 152110 },	-- Talisman of the Prophet
				}),
			},
		}),
		q(46840, {	-- Prisoners No More
			sourceQuests = { 46839 },	-- From Darkness
			provider = { "n", 120760 },	-- High Exarch Turalyon
			coord = { 59.9, 66.5, KROKUUN },
			groups = {
				objective(1, {	-- 0/10 Darkfallen Slaves rescued
					provider = { "n", 120608 },	-- Darkfallen Slave
					coord = { 52.4, 57.8, KROKUUN },
				}),
			},
		}),
		q(46816, {	-- Rendezvous
			sourceQuests = { 46732 },	-- The Prophet's Gambit
			provider = { "n", 120529 },	-- High Exarch Turalyon
			coord = { 56.7, 67.4, KROKUUN },
			--[[
			groups = {
				{
					spellID = 252201,	-- Lightforged Beacon: Krokul Hovel
					questID = 46816,	-- Rendezvous
				},
			},
			--]]
		}),
		q(46843, {	-- Return to the Vindicaar
			sourceQuests = { 46842 },	-- A Strike at the Heart
			provider = { "n", 120738 },	-- High Exarch Turalyon
			coord = { 51.5, 52.9, KROKUUN },
			groups = {
				objective(2, {	-- 0/1 Alleria Windrunner slain
					provider = { "n", 124850 },	-- Alleria Windrunner
				}),
				objective(3, {	-- 0/1 High Exarch Turalyon slain
					provider = { "n", 124848 },	-- High Exarch Turalyon
				}),
			},
		}),
		q(47589, {	-- Righteous Fury
			sourceQuests = { 46938 },	-- Alone in the Abyss
			provider = { "n", 119543 },	-- Prophet Velen
			coord = { 60.8, 79.5, KROKUUN },
		}),
		q(47986, {	-- Scars of the Past
			sourceQuests = { 47892 },	-- Storming the Citadel
			provider = { "n", 124975 },	-- Image of Grand Artificer Romuul
			coord = { 60.8, 47.3, KROKUUN },
			groups = {
				objective(1, {	-- 0/1 Invocation Array
					providers = {
						{ "i", 151837 },	-- Invocation Array
						{ "o", 272458 },	-- Invocation Array
					},
					coord = { 60.6, 33.1, KROKUUN },
				}),
				objective(2, {	-- 0/1 Vindicator Plating
					providers = {
						{ "i", 151839 },	-- Vindicator Plating
						{ "o", 272463 },	-- Vindicator Plating
					},
					coord = { 62.1, 41.5, KROKUUN },
				}),
				objective(3, {	-- 0/1 Judgment Core
					providers = {
						{ "i", 151838 },	-- Judgment Core
						{ "o", 272460 },	-- Judgment Core
					},
					coord = { 60.2, 28.2, KROKUUN },
				}),
			},
		}),
		q(47641, {	-- Signs of Resistance
			sourceQuests = { 47627 },	-- Vengeance
			provider = { "n", 119543 },	-- Prophet Velen
			qgs = {
				119543,	-- Prophet Velen
				123149,	-- Prophet Velen (phased version of him available right after you finish previous quest)
			},
			coord = { 54.2, 75.4, KROKUUN },
		}),
		q(48542, {	-- Strike Back
			qs = 152575,	-- Birth of the Ur'zul (QS!)
			coord = { 71.2, 64.2, KROKUUN },	-- General area where QS can be looted
			groups = {
				objective(1, {	-- 0/8 Eredar ritualists slain
					providers = {
						{ "n", 122835 },	-- Eredar Soulshaper
						{ "n", 123130 },	-- Eredar Acolyte
						{ "n", 127114 },	-- Eredar Soulbinder
						{ "n", 122834 },	-- Lady Shahrazad
					},
					coords = {
						{ 69.4, 57.6, KROKUUN },
						{ 68.8, 60.8, KROKUUN },
						{ 55.4, 52.4, ANTORAN_WASTES },
						{ 67.8, 59.6, KROKUUN },
					},
				}),
			},
		}),
		q(47541, {	-- The Best Prevention
			sourceQuests = { 47431 },	-- Gathering Light
			provider = { "n", 121520 },	-- Grand Lector Enaara
			coord = { 40.6, 64.2, KROKUUN },
			groups = {
				objective(1, {	-- 0/20 Attackers slain
					providers = {
						{ "n", 119395 },	-- Felsiege Infernal
						{ "n", 121531 },	-- Felscarred Destroyer
						{ "n", 121548 },	-- Foebreaker Vanguard
						{ "n", 123110 },	-- Shadowbound Defiler
						{ "n", 126765 },	-- Nath'raxxan Soulweaver
						{ "n", 119398 },	-- Scorchwing Felspitter
						{ "n", 121532 },	-- Nath'raxxan Doomherald
						{ "n", 123109 },	-- Seething Harbinger
						{ "n", 125151 },	-- Vanguard Portal-Master
					},
				}),
			},
		}),
		q(47652, {	-- The Light Mother
			sourceQuests = { 47754 },	-- Lightly Roasted
			provider = { "n", 122621 },	-- High Exarch Turalyon
			coord = { 36.2, 56.9, KROKUUN },
			groups = {
				objective(1, {	-- 0/3 Teleportation Crystals placed
					provider = { "o", 273787 },	-- Teleportation Crystal
					coord = { 37.6, 53.8, KROKUUN },
				}),
			},
		}),
		q(47102, {	-- The Mysterious Missive
			sourceQuests = { 47994 },	-- Forming a Bond
			provider = { "n", 121260 },	-- Lightforged Courier
			coord = { 40.6, 70.0, KROKUUN },
			lvl = 45,
			qi = 147491,	-- Sealed Missive (PQI!)
		}),
		q(46732, {	-- The Prophet's Gambit
			sourceQuests = { 47641 },	-- Signs of Resistance
			provider = { "n", 121345 },	-- Prophet Velen
			coord = { 59.9, 69.3, KROKUUN },
		}),
		q(47224, {	-- The Vindicaar
			sourceQuests = { 47223 },	-- Light's Exodus
			provider = { "n", 120977 },	-- Prophet Velen
			coords = {
				{ 34.0, 65.1, 891 },	-- Azuremyst Isle (introductory scenario)
				{ 34.0, 65.1, 892 },	-- The Exodar (introductory scenario)
			},
			maps = {
				893,	-- The Vindicaar (introductory scenario)
				894,	-- The Vindicaar (introductory scenario)
			},
			lvl = 110,
		}),
		q(48460, {	-- The Wranglers
			sourceQuests = { 46732 },	-- The Prophet's Gambit
			provider = { "n", 119388 },	-- Chieftain Hatuun
			coord = { 56.4, 67.5, KROKUUN },
			isBreadcrumb = true,
		}),
		q(46841, {	-- Threat Reduction
			sourceQuests = { 46839 },	-- From Darkness
			provider = { "n", 120760 },	-- High Exarch Turalyon
			coord = { 59.9, 66.5, KROKUUN },
			groups = {
				objective(1, {	-- 0/1 Kar'aaz slain
					provider = { "n", 120602 },	-- Kar'aaz
					coord = { 49.2, 57.8, KROKUUN },
				}),
				objective(2, {	-- 0/1 Xeth'tal slain
					provider = { "n", 120598 },	-- Xeth'tal
					coord = { 58.2, 52.0, KROKUUN },
				}),
				objective(3, {	-- 0/1 Magraloth slain
					provider = { "n", 120601 },	-- Magraloth
					coord = { 55.6, 55.4, KROKUUN },
				}),
			},
		}),
		q(47627, {	-- Vengeance
			sourceQuests = {
				47589,	-- Righteous Fury
				46297,	-- Overwhelming Power
				48483,	-- A Stranger's Plea
			},
			provider = { "n", 123148 },	-- Illidan Stormrage
			coord = { 54.3, 75.3, KROKUUN },
		}),
		q(48280, {	-- Visions of Another
			sourceQuests = { 48277 },	-- The Speaker Seeks
			provider = { "n", 124595 },	-- Magni Bronzebeard
			coord = { 57.0, 65.6, KROKUUN },
		}),
		q(48272, {	-- Visions of Fear
			sourceQuests = { 48273 },	-- The Speaker Listens
			provider = { "n", 124595 },	-- Magni Bronzebeard
			coord = { 57.0, 65.6, KROKUUN },
		}),
		q(47890, {	-- Visions of Torment
			sourceQuests = { 47889 },	-- The Speaker Calls
			provider = { "n", 124595 },	-- Magni Bronzebeard
			coord = { 56.6, 67.4, KROKUUN },
		}),
		q(49015, {	-- Antorus, the Burning Throne: The Death of a Titan
			sourceQuests = { 49014 },	-- The Burning Throne
			qgs = {
				120533,	-- Prophet Velen
				126307,	-- Prophet Velen
				126950,	-- Prophet Velen
				128722,	-- Prophet Velen
				128949,	-- Prophet Velen
			},
			coords = {
				{ 32.9, 59.0, THE_VINDICAAR_ANTORAN_WASTES_UPPER },
				{ 33.4, 59.2, THE_VINDICAAR_ANTORAN_WASTES_LOWER },
				{ 40.2, 24.1, THE_VINDICAAR_KROKUUN_UPPER },
			},
			groups = {
				i(152984),	-- Boon of the Pantheon
				i(152626),	-- Insignia of the Grand Army
			},
		}),
		q(47967, {	-- An Argus Roper
			sourceQuests = { 48460 },	-- The Wranglers [Breadcrumb - Required]
			provider = { "n", 126160 },	-- Lead Rider Jerek
			coord = { 64.4, 62.6, KROKUUN },
			groups = {
				objective(1, {	-- 0/3 Wild Cragscaler rescued
					provider = { "n", 123089 },	-- Wild Cragscaler
				}),
			},
		}),
		q(48455, {	-- Duskcloak Problem
			sourceQuests = { 48460 },	-- The Wranglers [Breadcrumb - Required]
			provider = { "n", 126160 },	-- Lead Rider Jerek
			coord = { 64.4, 62.6, KROKUUN },
			groups = {
				objective(1, {	-- 0/10 Panthara slain
					providers = {
						{ "n", 123076 },	-- Duskcloak Alpha
						{ "n", 124303 },	-- Duskcloak Panthara
						{ "n", 124486 },	-- Young Duskcloak
						{ "n", 130943 },	-- Ancient Duskcloak
					},
					coords = {
						{ 67.8, 70.4, KROKUUN },
						{ 67.8, 65.2, KROKUUN },
						{ 66.8, 65.0, KROKUUN },
						{ 72.4, 32.0, KROKUUN },
					},
				}),
			},
		}),
		q(48453, {	-- Strike Back
			sourceQuests = { 48460 },	-- The Wranglers [Breadcrumb - Required]
			provider = { "n", 126160 },	-- Lead Rider Jerek
			coord = { 64.4, 62.6, KROKUUN },
			groups = {
				objective(1, {	-- 0/8 Eredar ritualists slain
					providers = {
						{ "n", 122835 },	-- Eredar Soulshaper
						{ "n", 123130 },	-- Eredar Acolyte
						{ "n", 127114 },	-- Eredar Soulbinder
						{ "n", 122834 },	-- Lady Shahrazad
					},
					coords = {
						{ 69.4, 57.6, KROKUUN },
						{ 68.8, 60.8, KROKUUN },
						{ 55.4, 52.4, ANTORAN_WASTES },
						{ 67.8, 59.6, KROKUUN },
					},
				}),
			},
		}),
		q(48544, {	-- Woah, Nelly
			sourceQuests = {
				47967,	-- An Argus Roper
				48455,	-- Duskcloak Problem
				48453,	-- Strike Back
			},
			provider = { "n", 126160 },	-- Lead Rider Jerek
			coord = { 64.4, 62.6, KROKUUN },
		}),
		q(48441, {	-- Remnants of Darkfall Ridge
			sourceQuests = { 48544 },	-- Woah, Nelly
			provider = { "n", 119388 },	-- Chieftain Hatuun
			coord = { 56.6, 67.6, KROKUUN },
		}),
		q(48442, {	-- Nath'raxas Hold: Preparations
			sourceQuests = { 48441 },	-- Remnants of Darkfall Ridge
			provider = { "n", 119388 },	-- Chieftain Hatuun
			coord = { 56.6, 67.6, KROKUUN },
		}),
		q(48910, {	-- Supplying Krokuun
			sourceQuests = { 48442 },	-- Nath'raxas Hold: Preparations
			provider = { "n", 119388 },	-- Chieftain Hatuun
			coord = { 56.6, 67.6, KROKUUN },
			isWeekly = true,
			groups = {
				i(152095, {	-- Krokul Ridgestalker
					follower(1055, {	-- Krokul Ridgestalker (Temporary Troop)
						collectible = false,
						u = UNLEARNABLE,
					}),
					follower(1056, {	-- Krokul Ridgestalker (Temporary Troop)
						collectible = false,
						u = UNLEARNABLE,
					}),
				}),
			},
		}),
		q(48443, {	-- Nath'raxas Hold: Rescue Mission
			sourceQuests = { 48910 },	-- Supplying Krokuun
			provider = { "n", 119388 },	-- Chieftain Hatuun
			coord = { 56.6, 67.6, KROKUUN },
		}),
		q(48634, {	-- Further Supplying Krokuun
			sourceQuests = {
				48443,	-- Nath'raxas Hold: Rescue Mission
				48910,	-- Supplying Krokuun
			},
			provider = { "n", 119388 },	-- Chieftain Hatuun
			coord = { 56.6, 67.6, KROKUUN },
			repeatable = true,
			groups = {
				i(152095, {	-- Krokul Ridgestalker
					follower(1055, {	-- Krokul Ridgestalker (Temporary Troop)
						collectible = false,
						u = UNLEARNABLE,
					}),
					follower(1056, {	-- Krokul Ridgestalker (Temporary Troop)
						collectible = false,
						u = UNLEARNABLE,
					}),
				}),
			},
		}),
	}),
	n(ZONE_DROPS, {
		i(152575, {	-- Birth of the Ur'zul (QS!)
			sourceQuest = 48460,	-- The Wranglers
			coord = { 71.2, 64.2, KROKUUN },	-- General area where ["crs"] are located
			crs = {
				123130,	-- Eredar Acolyte
				122835,	-- Eredar Soulshaper
			},
		}),
	}),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.LEGION, {
	m(BROKEN_ISLES, {
		m(ARGUS, {
			timeline = { ADDED_7_3_0 },
			groups = {
				m(KROKUUN, {
					n(QUESTS, {
						q(48281),	-- Tracking Quest - getting into the Lightforged Warframe during "Dawn of Justice" (questID 47992)
					}),
				}),
			},
		}),
	}),
}));
