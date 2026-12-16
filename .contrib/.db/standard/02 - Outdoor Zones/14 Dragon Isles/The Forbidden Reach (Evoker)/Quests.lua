---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

root("Zones", m(DRAGON_ISLES, {
	m(THE_FORBIDDEN_REACH_DRACTHYR, bubbleDownSelf({ races = { DRACTHYR_ALLIANCE, DRACTHYR_HORDE } }, {
		timeline = { ADDED_10_0_2 },
		groups = {
			n(QUESTS, {
				header(HEADERS.Achievement, 15325, {	-- Dracthyr, Awaken
					------ Chapter 1 ------
					q(64864),	-- Awaken, Dracthyr
					q(64863, {	-- Arcane Guardians
						sourceQuests = { 64864 },	-- Awaken, Dracthyr
						provider = { "n", 181596 },	-- Dervishian
						coord = { 33.0, 80.7, 2109 },
						groups = {
							objective(1, {	-- 0/4 Guardians or Constructs slain
								providers = {
									{ "n", 185272 },	-- Ancient Construct
									{ "n", 186853 },	-- Conjured Guardian
								},
							}),
						},
					}),
					q(64865, {	-- Gear Up
						sourceQuests = { 64864 },	-- Awaken, Dracthyr
						provider = { "n", 181056 },	-- Scalecommander Azurathel
						coord = { 32.9, 81.5, 2109 },
						groups = {
							objective(1, {	-- 0/1 Stack of Weapons
								providers = {
									{ "i", 187852 },	-- Stack of Weapons
									{ "o", 370527 },	-- Weapon Rack
								},
								coord = { 44.9, 66.2, 2109 },
							}),
							objective(2, {	-- 0/1 Crate of Warscales
								providers = {
									{ "i", 187853 },	-- Crate of Warscales
									{ "o", 370528 },	-- Crate of Warscale Armor
								},
								coord = { 38.7, 51.6, 2109 },
							}),
							objective(3, {	-- 0/1 Decayed Rations
								providers = {
									{ "i", 187855 },	-- Decayed Rations
									{ "o", 370526 },	-- Rations
								},
								coord = { 34.4, 61.6, 2109 },
							}),
							i(193481),	-- Emblazoned Ruby Staff
						},
					}),
					q(64866, {	-- Into the Cauldron
						sourceQuests = {
							64863,	-- Arcane Guardians
							64865,	-- Gear Up
						},
						provider = { "n", 181594 },	-- Scalecommander Azurathel
						coord = { 46.5, 57.1, 2109 },
						groups = {
							objective(2, {	-- 0/5 Dracthyr rescued or healed with Living Flame
								providers = {
									{ "n", 182702 },	-- Dracthyr Talon
									{ "n", 187133 },	-- Dracthyr Talon
									{ "n", 187335 },	-- Dracthyr Talon
									{ "n", 190494 },	-- Dracthyr Talon
								},
							}),
							i(194422),	-- Crimson Dracthyr's Drape
						},
					}),
					q(64871, {	-- The Dragon at the Door
						sourceQuests = { 64866 },	-- Into the Cauldron
						provider = { "n", 186883 },	-- Scalecommander Cindrethresh
						coord = { 62.3, 36.5, 2109 },
						groups = {
							i(193914),	-- Crystalline Lapis
						},
					}),
					------ Chapter 2 ------
					q(65615, {	-- Arcane Intrusion
						sourceQuests = { 64871 },	-- The Dragon at the Door
						provider = { "n", 182251 },	-- Scalecommander Azurathel
						coord = { 44.1, 61.4, THE_FORBIDDEN_REACH_DRACTHYR },
						groups = {
							i(191807),	-- Crimson Dracthyr Battlegear Helm
						},
					}),
					q(64872, {	-- The Fire Within
						sourceQuests = { 64871 },	-- The Dragon at the Door
						provider = { "n", 184269 },	-- Scalecommander Cindrethresh
						coord = { 44.4, 61.5, THE_FORBIDDEN_REACH_DRACTHYR },
						groups = {
							objective(3, {	-- 0/100% Cast an Empowered III Fire Breath
								providers = {
									{ "n", 187613 },	-- Scalecrawler Beetle
									{ "n", 192410 },	-- Mature Scalecrawler
									{ "n", 198794 },	-- Mature Scalecrawler
									{ "n", 187689 },	-- Scalecrawler Beetle
									{ "n", 198791 },	-- Scalecrawler Beetle
									{ "n", 199533 },	-- Invasive Scalecrawler
									{ "n", 187611 },	-- Beetle Swarmer
								},
							}),
						},
					}),
					q(64873, {	-- Stretch Your Wings
						sourceQuests = {
							65615,	-- Arcane Intrusion
							64872,	-- The Fire Within
						},
						provider = { "n", 181054 },	-- Scalecommander Emberthal
						coord = { 44.5, 61.1, THE_FORBIDDEN_REACH_DRACTHYR },
						qi = 195044,	-- Try Again (PQI!)
						groups = {
							objective(2, {	-- 0/100% Cast Soar
								provider = { "n", 192831 },	-- Coasting Ring
							}),
							objective(4, {	-- 0/5 Diving through rings
								provider = { "n", 192832 },	-- Dive Ring
							}),
						},
					}),
					q(65036, {	-- Train Like We Fight
						sourceQuests = { 64873 },	-- Stretch Your Wings
						provider = { "n", 192889 },	-- Dervishian
						coord = { 44.7, 57.6, THE_FORBIDDEN_REACH_DRACTHYR },
						groups = {
							objective(1, {	-- 0/1 Practice Soar
								provider = { "i", 195044 },	-- Try Again
							}),
						},
					}),
					------ Chapter 3 ------
					q(65060, {	-- Caldera of the Menders
						sourceQuests = { 65036 },	-- Train Like We Fight
						provider = { "n", 181054 },	-- Scalecommander Emberthal
						coord = { 44.2, 61.2, THE_FORBIDDEN_REACH_DRACTHYR },
						groups = {
							objective(1, {	-- 0/1 Meet Cindrethresh at the Caldera of the Menders
								provider = { "n", 182317 },	-- Scalecommander Cindrethresh <Dark Talons>
								coord = { 36.4, 32.6, THE_FORBIDDEN_REACH_DRACTHYR },
							}),
						},
					}),
					q(65063, {	-- Into the Hive
						sourceQuests = { 65060 },	-- Caldera of the Menders
						provider = { "n", 184214 },	-- Scalecommander Cindrethresh
						coord = { 18.8, 15.8, THE_FORBIDDEN_REACH_DRACTHYR },
						groups = {
							objective(1, {	-- 0/1 Follow Cindrethresh
								provider = { "n", 184214 },	-- Scalecommander Cindrethresh <Dark Talons>
								coord = { 20.2, 19.0, THE_FORBIDDEN_REACH_DRACTHYR },
							}),
							i(191805),	-- Crimson Dracthyr Battlegear Hauberk
						},
					}),
					q(65073, {	-- A Toxic Problem
						sourceQuests = { 65063 },	-- Into the Hive
						provider = { "n", 184163 },	-- Scalecommander Viridia
						coord = { 20.1, 19.1, THE_FORBIDDEN_REACH_DRACTHYR },
						groups = {
							objective(1, {	-- 0/6 Toxin Gland
								provider = { "i", 187948 },	-- Toxin Gland
								crs = {
									182007,	-- Scalerender Beetle
									182394,	-- Deatheater Scythid
									187611,	-- Beetle Swarmer
									194957,	-- Mature Scalerender
								},
							}),
						},
					}),
					q(65074, {	-- Easy Prey
						sourceQuests = { 65063 },	-- Into the Hive
						provider = { "n", 184214 },	-- Scalecommander Cindrethresh
						coord = { 20.2, 19.0, THE_FORBIDDEN_REACH_DRACTHYR },
						groups = {
							objective(1, {	-- 0/4 Scythid slain
								providers = {
									{ "n", 182008 },	-- Scythid Steamstalker
									{ "n", 182394 },	-- Deatheater Scythid
								},
								coords = {
									{ 30.0, 21.0, THE_FORBIDDEN_REACH_DRACTHYR },
									{ 28.6, 35.6, THE_FORBIDDEN_REACH_DRACTHYR },
								},
							}),
							i(191810),	-- Crimson Dracthyr Battlegear Belt
						},
					}),
					q(65307, {	-- Mercy First
						sourceQuests = {
							65073,	-- A Toxic Problem
							65074,	-- Easy Prey
						},
						provider = { "n", 184163 },	-- Scalecommander Viridia
						coord = { 20.1, 19.1, THE_FORBIDDEN_REACH_DRACTHYR },
						groups = {
							objective(1, {	-- 0/10 Injured dracthyr healed
								provider = { "n", 182349 },	-- Injured Talon <The Healing Wings>
								coord = { 21.6, 22.2, THE_FORBIDDEN_REACH_DRACTHYR },
							}),
							objective(2, {	-- 0/4 Injured drakonid healed
								provider = { "n", 187904 },	-- Injured Drakonid
								coord = { 24.2, 13.0, THE_FORBIDDEN_REACH_DRACTHYR },
							}),
							objective(3, {	-- 0/1 Atrenosh Hailstone healed
								provider = { "n", 188652 },	-- Atrenosh Hailstone
								coord = { 25.0, 14.0, THE_FORBIDDEN_REACH_DRACTHYR },
							}),
							i(191806),	-- Crimson Dracthyr Battlegear Grips
						},
					}),
					q(66324, {	-- Never Forgotten
						sourceQuests = { 65307 },	-- Mercy First
						provider = { "n", 184163 },	-- Scalecommander Viridia
						coord = { 20.1, 19.1, THE_FORBIDDEN_REACH_DRACTHYR },
						groups = {
							objective(1, {	-- 0/3 Horn Signet
								provider = { "i", 191752 },	-- Horn Signet
							}),
							objective(2, {	-- 0/1 Report: Infestation
								provider = { "i", 191733 },	-- Report: Infestation
							}),
							objective(3, {	-- 0/1 Rethenash found
								provider = { "n", 191444 },	-- Rethenash
							}),
							objective(4, {	-- 0/1 Tenezeth found
								provider = { "n", 188146 },	-- Tenezeth
							}),
							objective(5, {	-- 0/1 Katrinasa found
								provider = { "n", 191445 },	-- Katrinasa
							}),
							objective(6, {	-- 0/10 Survivors Rescued
								provider = { "i", 191729 },	-- Toxin Antidote
							}),
							objective(7, {	-- 0/1 Horn Signet of Tenezeth
								provider = { "i", 191730 },	-- Horn Signet of Tenezeth
								cr = 188146,	-- Tenezeth
							}),
							objective(8, {	-- 0/1 Horn Signet of Rethenash
								provider = { "i", 191731 },	-- Horn Signet of Rethenash
								cr = 191444,	-- Rethenash
							}),
							objective(9, {	-- 0/1 Horn Signet of Katrinasa
								provider = { "i", 191732 },	-- Horn Signet of Katrinasa
								cr = 191445,	-- Katrinasa
							}),
							i(194109),	-- Verdant Dracthyr's Band
							i(191729),	-- Toxin Antidote
						},
					}),
					q(65075, {	-- The Healing Wings
						sourceQuests = { 66324 },	-- Never Forgotten
						provider = { "n", 184163 },	-- Scalecommander Viridia
						coord = { 20.1, 19.1, THE_FORBIDDEN_REACH_DRACTHYR },
						groups = {
							i(191812),	-- Crimson Dracthyr Battlegear Treads
						},
					}),
					------ Chapter 4 ------
					q(72263, {	-- Cavalry Has Its Place
						sourceQuests = { 65075 },	-- The Healing Wings
						provider = { "n", 198429 },	-- Treysh
						coord = { 45.3, 61.3, THE_FORBIDDEN_REACH_DRACTHYR },
						groups = {
							i(201720),	-- Bronze Vorquin (MOUNT!)
							i(201702),	-- Crimson Vorquin (MOUNT!)
							i(201719),	-- Obsidian Vorquin (MOUNT!)
							i(201704),	-- Sapphire Vorquin (MOUNT!)
							i(201724),	-- Dracthyr Token of Cavalry Excellence
						},
					}),
					q(65045, {	-- Stormsunder Crater
						sourceQuests = { 65075 },	-- The Healing Wings
						provider = { "n", 181054 },	-- Scalecommander Emberthal
						coord = { 44.2, 61.2, THE_FORBIDDEN_REACH_DRACTHYR },
					}),
					q(65050, {	-- Conjured Army
						sourceQuests = { 65045 },	-- Stormsunder Crater
						provider = { "n", 182274 },	-- Scalecommander Azurathel
						coord = { 70.4, 64.4, THE_FORBIDDEN_REACH_DRACTHYR },
						groups = {
							objective(1, {	-- 0/12 Conjured elementals slain
								provider = { "n", 181840 },	-- Conjured Stormling
								coord = { 72.2, 59.6, THE_FORBIDDEN_REACH_DRACTHYR },
							}),
						},
					}),
					q(65049, {	-- Tangle with the Tarasek
						sourceQuests = { 65045 },	-- Stormsunder Crater
						provider = { "n", 182274 },	-- Scalecommander Azurathel
						coord = { 70.4, 64.4, THE_FORBIDDEN_REACH_DRACTHYR },
						groups = {
							objective(1, {	-- 0/7 Tarasek slain
								providers = {
									{ "n", 181310 },	-- Infused Tarasek
									{ "n", 183829 },	-- Awakening Tarasek
									{ "n", 190482 },	-- Tarasek Shockbringer <Primalist>
									{ "n", 198809 },	-- Tarasek Shockshaman
									{ "n", 181377 },	-- Tarasek Shockbringer <Primalist>
									{ "n", 186285 },	-- Trueborn Rainmaker <Primalist>
									{ "n", 191224 },	-- Tarasek Shockshaman
									{ "n", 199534 },	-- Opportunistic Tarasek
								},
							}),
							i(191811),	-- Crimson Dracthyr Battlegear Bracers
						},
					}),
					q(65046, {	-- The Primalists
						sourceQuests = { 65045 },	-- Stormsunder Crater
						provider = { "n", 186210 },	-- Dervishian
						coord = { 70.4, 64.6, THE_FORBIDDEN_REACH_DRACTHYR },
						groups = {
							objective(1, {	-- 0/1 Primalist intentions discovered
								provider = { "o", 376984 },	-- The Primal Path
								coord = { 72.0, 60.5, THE_FORBIDDEN_REACH_DRACTHYR },
							}),
							objective(2, {	-- 0/1 Primalist motivations discovered
								provider = { "o", 376982 },	-- Lie of the Aspects
								coord = { 78.1, 66.4, THE_FORBIDDEN_REACH_DRACTHYR },
							}),
							objective(3, {	-- 0/1 Primalist leaders discovered
								provider = { "o", 376983 },	-- Gift of the Incarnates
								coord = { 72.1, 54.7, THE_FORBIDDEN_REACH_DRACTHYR },
							}),
						},
					}),
					q(65052, {	-- The Ebon Scales
						sourceQuests = {
							65050,	-- Conjured Army
							65049,	-- Tangle with the Tarasek
							65046,	-- The Primalists
						},
						provider = { "n", 182275 },	-- Scalecommander Azurathel
						coord = { 79.6, 62.3, THE_FORBIDDEN_REACH_DRACTHYR },
						groups = {
							objective(1, {	-- 0/1 Attack on Ekrazathal signaled
								provider = { "n", 190974 },	-- Ekrazathal <Brood of the Incarnate>
								coord = { 80.6, 54.4, THE_FORBIDDEN_REACH_DRACTHYR },
							}),
							i(194333),	-- Ekrazathal's Colored Fang
						},
					}),
					q(65057, {	-- Rally to Emberthal
						sourceQuests = { 65052 },	-- The Ebon Scales
						qgs = {
							182275,	-- Scalecommander Sarkareth
							182297,	-- Scalecommander Sarkareth	(as of 11.0.7; 2/24/2025)
						},
						coord = { 81.2, 54.0, THE_FORBIDDEN_REACH_DRACTHYR },
					}),
					------ Chapter 5 ------
					q(65701, {	-- Preservation or Devastation
						sourceQuests = { 65057 },	-- Rally to Emberthal
						provider = { "n", 182258 },	-- Scalecommander Emberthal
						coord = { 44.8, 57.7, THE_FORBIDDEN_REACH_DRACTHYR },
						groups = {
							i(191808),	-- Crimson Dracthyr Battlegear Leggings
						},
					}),
					q(65084, {	-- The Froststone Vault
						sourceQuests = { 65701 },	-- Preservation or Devastation
						provider = { "n", 182258 },	-- Scalecommander Emberthal
						coord = { 44.8, 57.7, THE_FORBIDDEN_REACH_DRACTHYR },
					}),
					q(65087, {	-- The Prize Inside
						sourceQuests = { 65084 },	-- The Froststone Vault
						provider = { "n", 184308 },	-- Scalecommander Sarkareth
						coord = { 56.7, 28.2, THE_FORBIDDEN_REACH_DRACTHYR },
						groups = {
							objective(1, {	-- 0/100% Froststone Vault defended
								providers = {
									{ "n", 181377 },	-- Tarasek Shockbringer <Primalist>
									{ "n", 184401 },	-- Primal Sycophant <Primalist>
									{ "n", 190482 },	-- Tarasek Shockbringer <Primalist>
									{ "n", 184404 },	-- Trueborn Rainmaker <Primalist>
									{ "n", 183794 },	-- Mage Talon <The Ebon Scales>
									{ "n", 184420 },	-- Azuresworn Drakonid
									{ "n", 190480 },	-- Atrenosh Hailstone
									{ "n", 190529 },	-- Tactical Mender <The Healing Wings>
									{ "n", 182488 },	-- Windscourge Dragon
									{ "n", 190531 },	-- Conjured Windfiend
								},
							}),
							i(194335),	-- Emerald Tear Necklace
						},
					}),
					------ Chapter 6 ------
					q(65097, {	-- Run!
						sourceQuests = { 65087 },	-- The Prize Inside
						provider = { "n", 182441 },	-- Scalecommander Emberthal
						coord = { 54.1, 32.3, THE_FORBIDDEN_REACH_DRACTHYR },
						groups = {
							objective(1, {	-- 0/1 Outrun the Avatar of the Storm
								provider = { "n", 191500 },	-- Avatar of the Storm
								coord = { 54.0, 32.2, THE_FORBIDDEN_REACH_DRACTHYR },
							}),
							objective(2, {	-- 0/1 Wrathion found
								provider = { "n", 182601 },	-- Wrathion <The Black Prince>
								coord = { 47.2, 35.4, THE_FORBIDDEN_REACH_DRACTHYR },
							}),
						},
					}),
					q(65098, {	-- The Consequence of Courage
						sourceQuests = { 65097 },	-- Run!
						provider = { "n", 182601 },	-- Wrathion
						coord = { 47.1, 35.5, THE_FORBIDDEN_REACH_DRACTHYR },
						groups = {
							objective(1, {	-- 0/1 Ebyssian found
								provider = { "n", 191685 },	-- Ebyssian
								coord = { 48.6, 33.5, THE_FORBIDDEN_REACH_DRACTHYR },
							}),
							objective(2, {	-- 0/1 Ebyssian healed
								provider = { "n", 192697 },	-- Ebyssian
								coord = { 43.2, 38.4, THE_FORBIDDEN_REACH_DRACTHYR },
							}),
							i(191809),	-- Crimson Dracthyr Battlegear Monnion
						},
					}),
					q(65100, {	-- Final Orders
						sourceQuests = { 65098 },	-- The Consequence of Courage
						qgs = {
							182441,	-- Scalecommander Emberthal
							191780,	-- Scalecommander Emberthal (as of 11.0.7; 2/24/2025)
						},
						coord = { 41.7, 44.5, THE_FORBIDDEN_REACH_DRACTHYR },
						groups = {
							objective(2, {	-- 0/1 Speak with Nozdormu
								provider = { "n", 189540 },	-- Nozdormu
							}),
							objective(3, {	-- 0/1 Sarkareth spoken to
								provider = { "n", 182611 },	-- Scalecommander Sarkareth <The Ebon Scales>
								coord = { 46.8, 55.8, THE_FORBIDDEN_REACH_DRACTHYR },
							}),
							objective(4, {	-- 0/1 Viridia spoken to
								provider = { "n", 182610 },	-- Scalecommander Viridia <The Healing Wings>
								coord = { 43.4, 54.2, THE_FORBIDDEN_REACH_DRACTHYR },
							}),
							i(193916),	-- Dragonkin Signet Ring
						},
					}),
					------ Chapter 6 ------
					------ Alliance ------
					q(65286, {	-- Draconic Connections
						sourceQuests = { 65100 },	-- Final Orders
						provider = { "n", 189322 },	-- Wrathion
						coord = { 32.2, 49.6, ELWYNN_FOREST },
						races = { DRACTHYR_ALLIANCE },
						classes = { EVOKER },
					}),
					q(66513, {	-- Ground Leave [A]
						sourceQuests = { 65286 },	-- Draconic Connections
						provider = { "n", 189324 },	-- Scalecommander Azurathel
						coord = { 32.2, 49.6, ELWYNN_FOREST },
						races = { DRACTHYR_ALLIANCE },
						classes = { EVOKER },
					}),
					q(65101, {	-- An Iconic, Draconic, Look [A]
						sourceQuests = { 66577 },	-- Alexstrasza's Invitation [A]
						provider = { "n", 189569 },	-- Wrathion
						coord = { 82.6, 24.0, STORMWIND_CITY },
						races = { DRACTHYR_ALLIANCE },
						classes = { EVOKER },
						groups = {
							i(194675),	-- Gilded Dracthyr's Tabard
						},
					}),
					------ Horde ------
					q(66237, {	-- Spiritual Allies
						sourceQuests = { 65100 },	-- Final Orders
						provider = { "n", 189386 },	-- Spiritwalker Ebonhorn
						coord = { 45.6, 12.9, DUROTAR },
						races = { DRACTHYR_HORDE },
					}),
					q(66534, {	-- Ground Leave [H]
						sourceQuests = { 66237 },	-- Spiritual Allies
						provider = { "n", 189389 },	-- Scalecommander Cindrethresh
						coord = { 45.6, 12.9, DUROTAR },
						races = { DRACTHYR_HORDE },
					}),
					q(65613, {	-- An Iconic, Draconic, Look [H]
						sourceQuests = { 65437 },	-- Aspectral Invitation [H]
						provider = { "n", 190239 },	-- Ebyssian
						coord = { 44.1, 38.0, ORGRIMMAR },
						races = { DRACTHYR_HORDE },
						groups = {
							i(202197),	-- Emboldened Dracthyr's Tabard
						},
					}),
				}),
				------ To'no ------
				q(65065, {	-- The Tuskarr
					sourceQuests = { 66324 },	-- Never Forgotten
					provider = { "n", 184164 },	-- Explorer Ko'nali
					coord = { 15.6, 60.0, THE_FORBIDDEN_REACH_DRACTHYR },
					isBreadcrumb = true,
				}),
				q(65071, {	-- Halp!
					sourceQuests = { 65065 },	-- The Tuskarr
					provider = { "n", 184166 },	-- To'no
					coord = { 33.5, 33.3, THE_FORBIDDEN_REACH_DRACTHYR },
					groups = {
						objective(1, {	-- 0/1 Little Ko rescued
							provider = { "n", 184165 },	-- Little Ko
							coord = { 27.4, 36.4, THE_FORBIDDEN_REACH_DRACTHYR },
						}),
					},
				}),
			}),
		},
	})),
}));
