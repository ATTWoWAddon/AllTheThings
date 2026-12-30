---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local CHANCE_FROM_FIRIM_DAILIES_DESCRIPTION = createLocalizationString({
	readable = "Chance from Firim Dailies.",
	constant = "CHANCE_FROM_FIRIM_DAILIES_DESCRIPTION",
	export = true,
	text = {
		en = "Chance from Firim Dailies.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "有几率从菲利姆的每日任务中获得。",
		-- TODO: tw = "",
	},
});
local TO_UNLOCK_COSMIC_TRANSPORT_DESCRIPTION = createLocalizationString({
	readable = "to unlock cosmic transport",
	constant = "TO_UNLOCK_COSMIC_TRANSPORT_DESCRIPTION",
	export = true,
	text = {
		en = "to unlock cosmic transport",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "以解锁宇宙传送。",
		-- TODO: tw = "",
	},
});
local THIS_DAILY_IS_AVAILABLE_AFTER_RESEARCHING_ALTONIAN_UNDERSTANDING_DESCRIPTION = createLocalizationString({
	readable = "This Daily is available after researching Altonian Understanding",
	constant = "THIS_DAILY_IS_AVAILABLE_AFTER_RESEARCHING_ALTONIAN_UNDERSTANDING_DESCRIPTION",
	export = true,
	text = {
		en = "This Daily is available after researching Altonian Understanding",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "研究“阿尔托尼亚理解”后即可接取此日常任务。",
		-- TODO: tw = "",
	},
});
local HAS_FORGE_TAP_FOR_THE_ACHIEVEMENT_DESCRIPTION = createLocalizationString({
	readable = "Has Forge-tap for the achievement",
	constant = "HAS_FORGE_TAP_FOR_THE_ACHIEVEMENT_DESCRIPTION",
	export = true,
	text = {
		en = "Has Forge-tap for the achievement",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "拥有成就所需的熔炉交互点。",
		-- TODO: tw = "",
	},
});
local HAS_CONTAINMENT_TRAP_FOR_THE_ACHIEVEMENT_DESCRIPTION = createLocalizationString({
	readable = "Has Containment Trap for the achievement",
	constant = "HAS_CONTAINMENT_TRAP_FOR_THE_ACHIEVEMENT_DESCRIPTION",
	export = true,
	text = {
		en = "Has Containment Trap for the achievement",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "拥有成就所需的禁锢陷阱。",
		-- TODO: tw = "",
	},
});

maproot(SHADOWLANDS, ZERETH_MORTIS, {
	timeline = { ADDED_9_2_0 },
	groups = {
		n(QUESTS, {
			n(REWARDS, {
				i(190754, {	-- Firim's Specimen Container (TOY!)
					description = CHANCE_FROM_FIRIM_DAILIES_DESCRIPTION,
				}),
			}),
			header(HEADERS.Achievement, 15259, {	-- Secrets of the First Ones
				------ Chapter 1 ------
				q(64942, {	-- Call of the Primus
					maps = { ORIBOS },
					groups = {
						objective(1, {	-- 0/1 Speak with Tal-Inara to travel to the Arbiter's Chamber
							provider = { "n", 159478 },	-- Tal-Inara <Honored Voice>
							coord = { 39.2, 69.4, ORIBOS },
						}),
					},
				}),
				q(64944, {	-- A Hasty Voyage
					sourceQuests = { 64942 },	-- Call of the Primus
					provider = { "n", 181655 },	-- The Primus
					coord = { 34.2, 52.3, 2042 },	-- Oribos (Scenario Map)
					groups = {
						objective(1, {	-- 0/1 Anima Wyrm ridden
							provider = { "n", 182607 },	-- Anima Wyrm
						}),
						objective(2, {	-- 0/1 Portal to Zereth Mortis entered
							provider = { "n", 181895 },	-- Portal
						}),
					},
				}),
				q(64945, {	-- Strangers in a Strange Land
					sourceQuests = { 64944 },	-- A Hasty Voyage
					provider = { "n", 184003 },	-- Pelagos TODO: Double Check ID
					coord = { 24.9, 53.6, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/3 Explore slain
							provider = { "n", 184482 },	-- Explore
						}),
					},
				}),
				q(65456, {	-- Long Lost Firim
					sourceQuests = { 64945 },	-- Strangers in a Strange Land
					provider = { "n", 181561 },	-- Firim
					coord = { 28.9, 53.5, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/1 Quadrangular Object
							providers = {
								{ "i", 187845 },	-- Quadrangular Object
								{ "o", 370501 },	-- Quadrangular Object
							},
							coord = { 27.2, 52.7, ZERETH_MORTIS },
						}),
						objective(2, {	-- 0/1 Triangular Object
							providers = {
								{ "i", 187846 },	-- Triangular Object
								{ "o", 370502 },	-- Triangular Object
							},
							coord = { 27.2, 54.4, ZERETH_MORTIS },
						}),
					},
				}),
				q(64947, {	-- Give Me a Hand
					sourceQuests = { 65456 },	-- Long Lost Firim
					provider = { "n", 181561 },	-- Firim
					coord = { 28.9, 53.5, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/1 Automa Hand extracted
							provider = { "n", 184057 },	-- Disabled Automa
						}),
						objective(2, {	-- 0/1 Disabled Automa Hand
							provider = { "i", 188954 },	-- Disabled Automa Hand
						}),
						objective(3, {	-- 0/1 Genesis Guardian slain
							provider = { "n", 184058 },	-- Genesis Guardian
							coord = { 32.0, 49.8, ZERETH_MORTIS },
						}),
					},
				}),
				q(64950, {	-- A Mutual Exchange
					sourceQuests = { 64947 },	-- Give Me a Hand
					provider = { "n", 184062 },	-- Firim
					coord = { 31.2, 51.3, ZERETH_MORTIS },
					groups = {
						objective(2, {	-- 0/1 Yggdreth the Despoiler slain
							provider = { "n", 184860 },	-- Yggdreth the Despoiler
							coord = { 31.8, 57.2, ZERETH_MORTIS },
						}),
						objective(3, {	-- 0/1 Primordial Core
							provider = { "i", 188955 },	-- Primordial Core
						}),
						o(375015, {	-- Primordial Core
							coord = { 32.1, 57.3, ZERETH_MORTIS },
						}),
					},
				}),
				q(64949, {	-- For Research Purposes
					sourceQuests = { 64947 },	-- Give Me a Hand
					provider = { "n", 184062 },	-- Firim
					coord = { 31.2, 51.3, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/12 Intact Automa Fragments
							provider = { "i", 188956 },	-- Intact Automa Fragments
							crs = {
								184059,	-- Alerted Servitor
								184060,	-- Alerted Genesis Guardian
							},
						}),
					},
				}),
				q(64951, {	-- The Road to Haven
					sourceQuests = {
						64950,	-- A Mutual Exchange
						64949,	-- For Research Purposes
					},
					provider = { "n", 184062 },	-- Firim
					coord = { 31.2, 51.3, ZERETH_MORTIS },
				}),
				q(65271, {	-- Forging Connections
					sourceQuests = { 64951 },	-- The Road to Haven
					provider = { "n", 181931 },	-- Pelagos
					coord = { 34.0, 60.8, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/1 Enlightened Pilgrim slain
							provider = { "n", 177432 },	-- Enlightened Pilgrim
							coord = { 34.8, 64.0, ZERETH_MORTIS },
						}),
						objective(3, {	-- 0/1 Speak to the Elders
							provider = { "n", 177486 },	-- Elder Kreth
							coord = { 34.8, 64.8, ZERETH_MORTIS },
						}),
					},
				}),
				q(64953, {	-- Defending Haven
					sourceQuests = { 65271 },	-- Forging Connections
					provider = { "n", 177486 },	-- Elder Kreth
					coord = { 34.9, 64.9, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/13 Mawsworn attackers slain
							providers = {
								{ "n", 183645 },	-- Mawsworn Deadeye
								{ "n", 183651 },	-- Anima Seeker
								{ "n", 184229 },	-- Mawsworn Binder
								{ "n", 187365 },	-- Mawsworn Binder
								{ "n", 183647 },	-- Mawsworn Binder
								{ "n", 183653 },	-- Mawsworn Commander
								{ "n", 184230 },	-- Anima Seeker
								{ "n", 183649 },	-- Mawsworn Charger
								{ "n", 184227 },	-- Mawsworn Deadeye
								{ "n", 187364 },	-- Mawsworn Binder
							},
						}),
					},
				}),
				q(64952, {	-- Destroying the Destructors
					sourceQuests = { 65271 },	-- Forging Connections
					provider = { "n", 178016 },	-- Elder Ara
					coord = { 34.9, 64.9, ZERETH_MORTIS },
				}),
				q(64957, {	-- The Old Waystone
					sourceQuests = {
						64953,	-- Defending Haven
						64952,	-- Destroying the Destructors
					},
					provider = { "n", 178016 },	-- Elder Ara
					coord = { 34.9, 64.9, ZERETH_MORTIS },
					groups = {
						objective(2, {	-- 0/1 Ancient Waystone activated
							provider = { "n", 183504 },	-- Ancient Waystone
						}),
					},
				}),
				q(64958, {	-- The Forces Gather
					sourceQuests = { 64957 },	-- The Old Waystone
					provider = { "n", 184698 },	-- Highlord Bolvar Fordragon
					coord = { 49.5, 37.5, ORIBOS },	-- (Up Stairs)
					groups = {
						objective(2, {	-- 0/1 Speak with Elder Kreth
							provider = { "n", 177486 },	-- Elder Kreth
							coord = { 34.8, 64.8, ZERETH_MORTIS },
						}),
						i(188041),	-- Ageless Spellblade
						i(188056),	-- Ancient Protector's Pulverizer
						i(188040),	-- Burnished Arbalest
						i(188042),	-- Enlightened Dagger
						i(188043),	-- Eradicator of the Eternal Guard
						i(188051),	-- Gatewarden's Warglaive
						i(188039),	-- Harmonic Actuator
						i(188047),	-- Haven Guard's Cudgel
						i(188046),	-- Haven Guard's Mace
						i(188038),	-- Haven Guard's Shield
						i(188050),	-- Ineffable Spire
						i(188049),	-- Transcendant Gavel
						i(188048),	-- Truthseeker's Staff
					},
				}),
				------ Chapter 2 ------
				q(65768, {	-- Our Forward Scouts
					sourceQuests = { 64958 },	-- The Forces Gather
					provider = { "n", 181183 },	-- Highlord Bolvar Fordragon
					coord = { 35.0, 64.7, ZERETH_MORTIS },
					groups = appendGroups(bubbleDown({b=1},{	-- Quest reward versions are BoP
						i(188025),	-- Anthemic Links
						i(188011),	-- Choral Sash
						i(188033),	-- Harmonium Girdle
						i(188017),	-- Staccato Belt
					}), {
						objective(1, {	-- 0/1 Genesis Fields Report
							provider = { "i", 190968 },	-- Genesis Fields Report
						}),
						objective(2, {	-- 0/1 Provis Flora Report
							provider = { "i", 190969 },	-- Provis Flora Report
						}),
						objective(3, {	-- 0/1 Terrace of Formation Report
							provider = { "i", 190971 },	-- Terrace of Formation Report
						}),
					}),
				}),
				q(65771, {	-- Favor of the First Ones
					sourceQuests = { 64958 },	-- The Forces Gather
					provider = { "n", 178015 },	-- Elder Zoor
					coord = { 34.8, 65.0, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/8 Incense burned
							provider = { "i", 190976 },	-- Enlightened Incense
						}),
						i(190749),	-- Temporal Cryptic Grips
						i(190744),	-- Temporal Enigmatic Footguards
						i(190747),	-- Temporal Numerus Handguards
						i(190753),	-- Temporal Oracular Wrists
					},
				}),
				q(65772, {	-- Necessary Harvest
					sourceQuests = { 64958 },	-- The Forces Gather
					provider = { "n", 178016 },	-- Elder Ara
					coord = { 34.8, 64.2, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/15 Latent Protein
							provider = { "i", 190975 },	-- Latent Protein
							coord = { 35.6, 52.8, ZERETH_MORTIS },
							crs = {
								178098,	-- Cervid Grazer
								178099,	-- Cervid Protector
								180049,	-- Cervid Grazer
								180050,	-- Cervid Protector
								180051,	-- Lupine Animate
								180052,	-- Grasslands Raptora
								181344,	-- Runefur
								181349,	-- Cipherclad
								181360,	-- Vexis <Lupine Prime>
								183291,	-- Proto-Ancient Raptora
							},
						}),
						i(190750),	-- Recreative Cryptic Grips
						i(190743),	-- Recreative Enigmatic Footguards
						i(190746),	-- Recreative Numerus Handguards
						i(190752),	-- Recreative Oracular Wrists
					},
				}),
				q(64794, {	-- Knowing is Half the Battle
					sourceQuests = {
						64958,	-- The Forces Gather
						65771,	-- Favor of the First Ones
						65772,	-- Necessary Harvest
						65768,	-- Our Forward Scouts
					},
					provider = { "n", 181183 },	-- Highlord Bolvar Fordragon
					coord = { 35.0, 64.6, ZERETH_MORTIS },
				}),
				q(64796, {	-- Scour The Sands
					sourceQuests = { 64794 },	-- Knowing is Half the Battle
					provider = { "n", 181180 },	-- Shandris Feathermoon
					coord = { 48.5, 49.2, ZERETH_MORTIS },
				}),
				q(64797, {	-- Harmony and Discord
					sourceQuests = { 64796 },	-- Scour The Sands
					provider = { "n", 182046 },	-- Shandris Feathermoon
					coord = { 48.0, 44.9, ZERETH_MORTIS },
					groups = bubbleDown({b=1},{	-- Quest reward versions are BoP
						i(188024),	-- Anthemic Shoulders
						i(188037),	-- Choral Amice
						i(188032),	-- Harmonium Spaulders
						i(188036),	-- Staccato Mantle
					}),
				}),
				q(64814, {	-- Battle for the Forge
					sourceQuests = { 64797 },	-- Harmony and Discord
					provider = { "n", 181193 },	-- Highlord Darion Mograine
					coord = { 41.9, 48.1, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/8 Dreadsworn forces slain
							providers = {
								{ "n", 181797 },	-- Dreadlord Commander
								{ "n", 182289 },	-- Dreadsworn Dominator
								{ "n", 182293 },	-- Dreadsworn Sharpshooter
								{ "n", 182284 },	-- Dreadsworn Guard
								{ "n", 182292 },	-- Chained Ritualist
								{ "n", 182296 },	-- Chained Construct
							},
						}),
					},
				}),
				q(64815, {	-- Together, We Ride
					sourceQuests = { 64797 },	-- Harmony and Discord
					provider = { "n", 181193 },	-- Highlord Darion Mograine
					coord = { 41.9, 48.1, ZERETH_MORTIS },
				}),
				q(64817, {	-- In Plain Sight
					sourceQuests = {
						64814,	-- Battle for the Forge
						64815,	-- Together, We Ride
					},
					provider = { "n", 181193 },	-- Highlord Darion Mograine
					coord = { 41.9, 48.1, ZERETH_MORTIS },
				}),
				q(64818, {	-- Reinforcements May Be Necessary
					sourceQuests = { 64817 },	-- In Plain Sight
					provider = { "n", 183615 },	-- Highlord Darion Mograine
					coord = { 41.5, 53.5, ZERETH_MORTIS },
				}),
				q(64820, {	-- This Is Your Fault, Fix it
					sourceQuests = { 64818 },	-- Reinforcements May Be Necessary
					provider = { "n", 177486 },	-- Elder Kreth
					coord = { 34.8, 64.9, ZERETH_MORTIS },
				}),
				q(64821, {	-- Nothing is True
					sourceQuests = { 64818 },	-- Reinforcements May Be Necessary
					provider = { "n", 181183 },	-- Highlord Bolvar Fordragon
					coord = { 35.0, 64.8, ZERETH_MORTIS },
					qi = 187839,	-- Tonal Jammer (PQI!)
					groups = {
						objective(1, {	-- 0/4 Dreadlord Saboteur slain
							provider = { "n", 181668 },	-- Dreadlord Saboteur
						}),
						i(187839),	-- Tonal Jammer
					},
				}),
				q(64822, {	-- A Break in Communication
					sourceQuests = { 64818 },	-- Reinforcements May Be Necessary
					provider = { "n", 181183 },	-- Highlord Bolvar Fordragon
					coord = { 35.0, 64.8, ZERETH_MORTIS },
				}),
				q(64823, {	-- Doppelganger Duel
					sourceQuests = {
						64820,	-- This Is Your Fault, Fix it
						64821,	-- Nothing is True
						64822,	-- A Break in Communication
					},
					provider = { "n", 181183 },	-- Highlord Bolvar Fordragon
					coord = { 35.0, 64.8, ZERETH_MORTIS },
				}),
				q(64824, {	-- Fighting For The Forge
					sourceQuests = { 64823 },	-- Doppelganger Duel
					provider = { "n", 183724 },	-- Lady Jaina Proudmoore
					coord = { 47.3, 63.6, ZERETH_MORTIS },
					groups = {
						objective(2, {	-- 0/1 Confront Anduin
							provider = { "n", 181413 },	-- Anduin Wrynn
							coord = { 51.8, 53.6, ZERETH_MORTIS },
						}),
					},
				}),
				q(64825, {	-- Seeking Haven
					sourceQuests = { 64824 },	-- Fighting For The Forge
					provider = { "n", 183717 },	-- Lady Jaina Proudmoore
					coord = { 57.0, 53.6, ZERETH_MORTIS },
					groups = {
						i(190748),	-- Dimensional Cryptic Grips
						i(190742),	-- Dimensional Enigmatic Footguards
						i(190745),	-- Dimensional Numerus Handguards
						i(190751),	-- Dimensional Oracular Wrists
					},
				}),
				------ Chapter 3 ------
				q(64218, {	-- Danger Near and Far
					sourceQuests = { 64825 },	-- Seeking Haven
					provider = { "n", 179611 },	-- Pelagos
					coord = { 35.2, 65.0, ZERETH_MORTIS },
				}),
				q(64219, {	-- A Mysterious Voice
					sourceQuests = { 64218 },	-- Danger Near and Far
					provider = { "n", 179611 },	-- Pelagos
					coord = { 40.1, 76.6, ZERETH_MORTIS },
				}),
				q(64223, {	-- Core of the Matter
					sourceQuests = { 64219 },	-- A Mysterious Voice
					provider = { "n", 179611 },	-- Pelagos
					coord = { 39.8, 78.0, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/1 Speak with Elder Kreth
							provider = { "n", 177486 },	-- Elder Kreth
							coord = { 34.8, 64.8, ZERETH_MORTIS },
						}),
					},
				}),
				q(64224, {	-- Seeking the Unknown
					sourceQuests = { 64223 },	-- Core of the Matter
					provider = { "n", 179611 },	-- Pelagos
					coord = { 34.9, 64.8, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/1 Information found
							providers = {
								{ "o", 369305 },	-- Assorted Scrolls
								{ "o", 369306 },	-- Bundle of Writings
								{ "o", 369307 },	-- Meticulous Ledger
								{ "o", 369309 },	-- Unattended Books
							},
							coords = {
								{ 33.7, 64.8, ZERETH_MORTIS },
								{ 35.7, 64.7, ZERETH_MORTIS },
								{ 35.3, 65.3, ZERETH_MORTIS },
								{ 34.8, 63.9, ZERETH_MORTIS },
							},
						}),
					},
				}),
				q(64225, {	-- Finding Firim
					sourceQuests = { 64224 },	-- Seeking the Unknown
					provider = { "n", 179611 },	-- Pelagos
					coord = { 34.9, 64.8, ZERETH_MORTIS },
					groups = {
						objective(4, {	-- 0/1 Firim located
							provider = { "n", 177958 },	-- Firim
							coord = { 34.2, 48.6, ZERETH_MORTIS },
						}),
					},
				}),
				q(64227, {	-- Unseen Agents
					sourceQuests = { 64225 },	-- Finding Firim
					provider = { "n", 177958 },	-- Firim
					coord = { 34.6, 48.1, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/1 Xy'varek slain
							provider = { "n", 180085 },	-- Xy'varek <Cartel Assassin>
							coord = { 36.6, 50.8, ZERETH_MORTIS },
						}),
						objective(2, {	-- 0/1 Xy'anath slain
							provider = { "n", 180088 },	-- Xy'anath <Cartel Assassin>
							coord = { 38.2, 45.8, ZERETH_MORTIS },
						}),
						objective(3, {	-- 0/1 Xy'bok slain
							provider = { "n", 180089 },	-- Xy'bok <Cartel Assassin>
							coord = { 39.2, 49.2, ZERETH_MORTIS },
						}),
					},
				}),
				q(64226, {	-- Security Measures
					sourceQuests = { 64225 },	-- Finding Firim
					provider = { "n", 177958 },	-- Firim
					coord = { 34.6, 48.1, ZERETH_MORTIS },
					groups = {
						objective(2, {	-- 0/10 Trap reset
							provider = { "o", 369375 },	-- Triggered Trap
							coord = { 36.5, 50.9, ZERETH_MORTIS },
						}),
					},
				}),
				q(64228, {	-- Now You May Speak
					sourceQuests = {
						64227,	-- Unseen Agents
						64226,	-- Security Measures
					},
					provider = { "n", 177958 },	-- Firim
					coord = { 34.0, 48.1, ZERETH_MORTIS },
					groups = {
						objective(3, {	-- 0/1 Examine the Console
							provider = { "n", 181397 },	-- Cypher Console
						}),
					},
				}),
				q(65149, {	-- Surveying Cyphers
					sourceQuests = { 64228 },	-- Now You May Speak
					provider = { "n", 177958 },	-- Firim
					coord = { 34.6, 48.1, ZERETH_MORTIS },
					groups = {
						objective(5, {	-- 0/1 Maw-Frenzied Lupine slain
							provider = { "n", 179939 },	-- Maw-Frenzied Lupine
							coord = { 52.8, 63.6, ZERETH_MORTIS },
						}),
					},
				}),
				q(64230, {	-- Cyphers of the First Ones
					sourceQuests = { 65149 },	-- Surveying Cyphers
					provider = { "n", 177958 },	-- Firim
					coord = { 34.6, 48.1, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/1 Cypher Console examined
							provider = { "n", 181397 },	-- Cypher Console
						}),
						i(190987),	-- Broker's Cryptic Shoulderpads
						i(190993),	-- Broker's Enigmatic Cowl
						i(190999),	-- Broker's Numerus Breastplate
						i(190981),	-- Broker's Oracular Mantle
						i(190986),	-- Empathic Cryptic Shoulderpads
						i(190992),	-- Empathic Enigmatic Cowl
						i(190998),	-- Empathic Numerus Breastplate
						i(190980),	-- Empathic Oracular Mantle
						i(190988),	-- Synchronous Cryptic Shoulderpads
						i(190994),	-- Synchronous Enigmatic Cowl
						i(191000),	-- Synchronous Numerus Breastplate
						i(190982),	-- Synchronous Oracular Mantle
						spell(366935),	-- Zereth Mortis Effort
					},
				}),
				q(65305, {	-- The Way Forward
					sourceQuests = { 64230 },	-- Cyphers of the First Ones
					provider = { "n", 179611 },	-- Pelagos
					coord = { 34.0, 48.0, ZERETH_MORTIS },
					groups = bubbleDown({b=1},{	-- Quest reward versions are BoP
						i(188019),	-- Anthemic Cuirass
						i(188006),	-- Choral Vestments
						i(188031),	-- Harmonium Legplates
						i(188035),	-- Staccato Vest
					}),
				}),
				------ Chapter 4 ------
				q(65335, {	-- News from Oribos
					sourceQuests = { 65305 },	-- The Way Forward
					provider = { "n", 183677 },	-- Uther the Lightbringer
					coord = { 35.0, 64.7, ZERETH_MORTIS },
				}),
				q(64830, {	-- Enlisting the Enlightened
					sourceQuests = { 65335 },	-- News from Oribos
					provider = { "n", 181183 },	-- Highlord Bolvar Fordragon
					coord = { 35.0, 64.7, ZERETH_MORTIS },
				}),
				q(64833, {	-- Forging Unity from Diversity
					sourceQuests = { 64830 },	-- Enlisting the Enlightened
					provider = { "n", 184532 },	-- Elder Ara
					coord = { 34.8, 64.8, ZERETH_MORTIS },
				}),
				q(64831, {	-- Remnants of the First Ones
					sourceQuests = { 64833 },	-- Forging Unity from Diversity
					provider = { "n", 183139 },	-- Elder Ara
					coord = { 56.2, 57.9, ZERETH_MORTIS },
					groups = {
						objective(5, {	-- 0/1 Conduction Remnant
							provider = { "i", 187731 },	-- Conduction Remnant
							coord = { 53.2, 59.4, ZERETH_MORTIS },
							cr = 183229,	-- Xarenak the Soulstealer
						}),
						objective(6, {	-- 0/1 Conduction Remnant
							provider = { "i", 187730 },	-- Conduction Remnant
							coord = { 53.2, 59.4, ZERETH_MORTIS },
							cr = 183229,	-- Xarenak the Soulstealer
						}),
						objective(7, {	-- 0/1 Conduction Remnant
							provider = { "i", 187732 },	-- Conduction Remnant
							coord = { 53.2, 59.4, ZERETH_MORTIS },
							cr = 183229,	-- Xarenak the Soulstealer
						}),
					},
				}),
				q(64832, {	-- Reclaiming Provis Esper
					sourceQuests = { 64833 },	-- Forging Unity from Diversity
					provider = { "n", 183139 },	-- Elder Ara
					coord = { 56.2, 57.9, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/2 Reality Breacher slain
							provider = { "n", 184185 },	-- Reality Breacher
							coord = { 55.2, 51.4, ZERETH_MORTIS },
						}),
						objective(2, {	-- 0/5 Soul-Parched Gorger slain
							provider = { "n", 184198 },	-- Soul-Parched Gorger
							coord = { 53.6, 54.2, ZERETH_MORTIS },
						}),
						objective(3, {	-- 0/20 Insatiable Mite slain
							provider = { "n", 184588 },	-- Insatiable Mite
							coord = { 53.4, 56.6, ZERETH_MORTIS },
						}),
					},
				}),
				q(64837, {	-- The Pilgrim's Journey
					sourceQuests = {
						64831,	-- Remnants of the First Ones
						64832,	-- Reclaiming Provis Esper
					},
					provider = { "n", 183168 },	-- Elder Ara
					coords = {
						{ 52.6, 51.8, ZERETH_MORTIS },
						{ 53.0, 59.6, ZERETH_MORTIS },
						{ 53.2, 54.4, ZERETH_MORTIS },
						{ 53.4, 56.4, ZERETH_MORTIS },
						{ 54.2, 51.2, ZERETH_MORTIS },
						{ 54.8, 49.4, ZERETH_MORTIS },
					},
				}),
				q(64834, {	-- Glow and Behold
					sourceQuests = { 64837 },	-- The Pilgrim's Journey
					provider = { "n", 183251 },	-- Elder Ara
					coord = { 61.3, 51.4, ZERETH_MORTIS },
				}),
				q(64838, {	-- Where There's a Pilgrim, There's a Way
					sourceQuests = { 64834 },	-- Glow and Behold
					provider = { "n", 183252 },	-- Elder Ara
					coord = { 64.7, 53.8, ZERETH_MORTIS },
				}),
				q(64969, {	-- In the Weeds
					sourceQuests = { 64838 },	-- Where There's a Pilgrim, There's a Way
					provider = { "n", 183530 },	-- Elder Ara
					coord = { 61.1, 50.7, ZERETH_MORTIS },
				}),
				q(64836, {	-- Nip It in the Bud
					sourceQuests = { 64969 },	-- In the Weeds
					provider = { "n", 183338 },	-- Elder Ara
					coord = { 48.2, 75.1, ZERETH_MORTIS },
					groups = {
						objective(2, {	-- 0/1 The Cultivator slain
							provider = { "n", 181652 },	-- The Cultivator
						}),
					},
				}),
				q(64839, {	-- Root of the Problem
					sourceQuests = { 64969 },	-- In the Weeds
					provider = { "n", 181771 },	-- Feroz
					coord = { 48.1, 75.2, ZERETH_MORTIS },
					groups = {
						objective(2, {	-- 0/65 Energized Roots
							provider = { "i", 188276 },	-- Energized Roots
							crs = {
								181957,	-- Bloomthorn Sentry
								181958,	-- Bloomthorn Protector
								182213,	-- Sentient Overgrowth
								182217,	-- Carnivorous Overgrowth
							},
						}),
					},
				}),
				q(64835, {	-- Pluck from the Vines
					sourceQuests = { 64969 },	-- In the Weeds
					provider = { "n", 181771 },	-- Feroz
					coord = { 48.1, 75.2, ZERETH_MORTIS },
				}),
				q(65331, {	-- Herbal Remedies
					sourceQuests = {
						64836,	-- Nip It in the Bud
						64839,	-- Root of the Problem
						64835,	-- Pluck from the Vines
					},
					provider = { "n", 184323 },	-- Feroz
					coord = { 47.7, 79.9, ZERETH_MORTIS },
					qi = 189433,	-- Herbal Remedy (PQI!)
					groups = {
						objective(1, {	-- 0/30 Sentient Overgrowth slain
							provider = { "n", 182323 },	-- Sentient Overgrowth
							coord = { 52.4, 93.0, ZERETH_MORTIS },
						}),
						objective(2, {	-- 0/6 Carnivorous Overgrowth slain
							provider = { "n", 182322 },	-- Carnivorous Overgrowth
							coord = { 45.4, 83.4, ZERETH_MORTIS },
						}),
						i(189433),	-- Herbal Remedy
					},
				}),
				q(64840, {	-- Unchecked Growth
					sourceQuests = {
						64836,	-- Nip It in the Bud
						64839,	-- Root of the Problem
						64835,	-- Pluck from the Vines
					},
					provider = { "n", 184323 },	-- Feroz
					coord = { 47.7, 79.9, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/12 Replicating Essence
							providers = {
								{ "i", 187835 },	-- Replicating Essence
								{ "o", 370492 },	-- Overloaded Protector
							},
						}),
					},
				}),
				q(64841, {	-- Take Charge
					sourceQuests = {
						64836,	-- Nip It in the Bud
						64839,	-- Root of the Problem
						64835,	-- Pluck from the Vines
					},
					provider = { "n", 181814 },	-- General Draven
					coord = { 47.6, 80.3, ZERETH_MORTIS },
				}),
				q(64842, {	-- Flora Frenzy
					sourceQuests = {
						65331,	-- Herbal Remedies
						64840,	-- Unchecked Growth
						64841,	-- Take Charge
					},
					provider = { "n", 184442 },	-- Feroz
					coord = { 47.7, 79.9, ZERETH_MORTIS },
					sym = {{"select","itemID",
									190985,	-- Crystallic Cryptic Mask
									190991,	-- Crystallic Enigmatic Epaulets
									190997,	-- Crystallic Numerus Crown
									190979,	-- Crystallic Oracular Smock
									190984,	-- Nova Cryptic Mask
									190990,	-- Nova Enigmatic Epaulets
									190996,	-- Nova Numerus Crown
									190978,	-- Nova Oracular Smock
									190983,	-- Scouring Cryptic Mask
									190989,	-- Scouring Enigmatic Epaulets
									190995,	-- Scouring Numerus Crown
									190977,	-- Scouring Oracular Smock
					}},
					-- these are now all granted from completing 'Reap What We Have Sown' which is the quickest quest chain to complete
					groups = {
						objective(2, {	-- 0/100% Destroy the Automa
							providers = {
								{ "n", 181971 },	-- Agitated Servitor
								{ "n", 181977 },	-- Overgrown Protector
								{ "n", 181981 },	-- Catalyst Defender
								{ "n", 184216 },	-- Catalyst Defender
								{ "n", 181982 },	-- Overgrown Colossus
								{ "n", 181983 },	-- Overgrown Bulwark
								{ "n", 184224 },	-- Bloomthorn Sentry
							},
						}),
					},
				}),
				q(64843, {	-- Key Crafting
					sourceQuests = { 64842 },	-- Flora Frenzy
					provider = { "n", 181814 },	-- General Draven
					coord = { 47.6, 80.3, ZERETH_MORTIS },
				}),
				q(64844, {	-- The Pilgrimage Ends
					sourceQuests = { 64843 },	-- Key Crafting
					provider = { "n", 184153 },	-- Elder Ara
					coord = { 47.3, 88.5, ZERETH_MORTIS },
					groups = bubbleDown({b=1},{	-- Quest reward versions are BoP
						i(188023),	-- Anthemic Legguards
						i(188010),	-- Choral Leggings
						i(188028),	-- Harmonium Breastplate
						i(188016),	-- Staccato Leggings
					}),
				}),
				------ Chapter 5 ------
				q(64799, {	-- The Broken Crown
					sourceQuests = { 64844 },	-- The Pilgrimage Ends
					provider = { "n", 181183 },	-- Highlord Bolvar Fordragon
					coord = { 35.0, 64.8, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/1 Hear Anduin's Tale
							provider = { "n", 177456 },	-- Anduin Wrynn
							coord = { 33.2, 69.0, ZERETH_MORTIS },
						}),
					},
				}),
				q(64800, {	-- Our Last Option
					sourceQuests = { 64799 },	-- The Broken Crown
					provider = { "n", 181229 },	-- Highlord Bolvar Fordragon
					coord = { 33.2, 68.9, ZERETH_MORTIS },
					groups = {
						objective(2, {	-- 0/1 Speak to Bolvar about the Plan
							provider = { "n", 181486 },	-- Highlord Bolvar Fordragon <Knights of the Ebon Blade>
						}),
					},
				}),
				q(64802, {	-- Hello, Darkness
					sourceQuests = { 64800 },	-- Our Last Option
					provider = { "n", 181245 },	-- The Primus
					coord = { 33.3, 68.8, ZERETH_MORTIS },
					groups = {
						objective(2, {	-- 0/1 Use the Broken Helm on Darion Mograine
							provider = { "n", 181251 },	-- Highlord Darion Mograine <Horseman of the Ebon Blade>
							coord = { 33.0, 69.0, ZERETH_MORTIS },
						}),
					},
				}),
				q(64803, {	-- Testing One Two
					sourceQuests = { 64802 },	-- Hello, Darkness
					provider = { "n", 181245 },	-- The Primus
					coord = { 33.3, 68.8, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/3 Helm Tested on Native Poultrids
							provider = { "n", 184016 },	-- Native Poultrid
							coord = { 44.0, 67.6, ZERETH_MORTIS },
						}),
						objective(3, {	-- 0/2 Helm Tested on Outmoded Servitor
							provider = { "n", 178772 },	-- Outmoded Servitor
							coord = { 56.2, 83.0, ZERETH_MORTIS },
						}),
					},
				}),
				q(64801, {	-- Elder Eru
					sourceQuests = { 64802 },	-- Hello, Darkness
					provider = { "n", 181229 },	-- Highlord Bolvar Fordragon
					coord = { 33.2, 68.9, ZERETH_MORTIS },
				}),
				q(64804, {	-- Cryptic Catalogue
					sourceQuests = { 64801 },	-- Elder Eru
					provider = { "n", 181266 },	-- Elder Eru
					coord = { 56.2, 83.3, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/1 First Phrase memorized
							provider = { "n", 181271 },	-- Unknown Phrase
							coord = { 57.2, 84.0, ZERETH_MORTIS },
						}),
						objective(2, {	-- 0/1 Second Phrase memorized
							provider = { "n", 181268 },	-- Unknown Phrase
							coord = { 58.6, 84.4, ZERETH_MORTIS },
						}),
						objective(3, {	-- 0/1 Third Phrase memorized
							provider = { "n", 181270 },	-- Unknown Phrase
							coord = { 58.4, 81.8, ZERETH_MORTIS },
						}),
					},
				}),
				q(64805, {	-- The Not-Scientific Method
					sourceQuests = {
						64804,	-- Cryptic Catalogue
						64803,	-- Testing One Two
					},
					provider = { "n", 184182 },	-- Elder Eru
					coord = { 59.2, 78.8, ZERETH_MORTIS },
					groups = {
						objective(4, {	-- 0/1 Lexicon Librarian subdued
							provider = { "n", 181324 },	-- Lexicon Librarian
							coord = { 58.6, 78.6, ZERETH_MORTIS },
						}),
					},
				}),
				q(64853, {	-- Two Paths to Tread
					sourceQuests = { 64805 },	-- The Not-Scientific Method
					provider = { "n", 184182 },	-- Elder Eru
					coord = { 59.2, 78.8, ZERETH_MORTIS },
				}),
				q(64809, {	-- One Half of the Equation
					sourceQuests = { 64853 },	-- Two Paths to Tread
					provider = { "n", 181229 },	-- Highlord Bolvar Fordragon
					coord = { 33.2, 68.9, ZERETH_MORTIS },
				}),
				q(64810, {	-- Oppress and Destroy
					sourceQuests = { 64809 },	-- One Half of the Equation
					provider = { "n", 181367 },	-- Highlord Bolvar Fordragon
					coord = { 57.2, 31.1, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/100% Invading Mawsworn slain
							providers = {
								{ "n", 181407 },	-- Mawsworn Striker
								{ "n", 181406 },	-- Mawsworn Provoker
								{ "n", 181408 },	-- Mawsworn Herald
								{ "n", 181403 },	-- Mawsworn Inquisitor
								{ "n", 182430 },	-- Fettered Gunner
								{ "n", 182392 },	-- Fettered Warden
								{ "n", 181626 },	-- Oracle Voraxxi
								{ "n", 181625 },	-- Oracle Zoketh
								{ "n", 181412 },	-- Mawsworn Hulk
								{ "n", 182426 },	-- Nathrezim Arcanist <Army of the Endless>
							},
						}),
					},
				}),
				q(64811, {	-- Aggressive Excavation
					sourceQuests = { 64809 },	-- One Half of the Equation
					provider = { "n", 181372 },	-- Taelia Fordragon
					coord = { 57.2, 31.2, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/1 Blocked Door destroyed
							providers = {
								{ "n", 181418 },	-- Blocked Door
								{ "n", 184161 },	-- Agitated Geomental
							},
							coords = {
								{ 62.8, 22.2, ZERETH_MORTIS },
								{ 62.8, 22.4, ZERETH_MORTIS },
							},
						}),
						objective(2, {	-- 0/3 Inscrutable Phrases infused
							providers = {
								{ "n", 181419 },	-- Inscrutable Phrase
								{ "n", 181420 },	-- Inscrutable Phrase
								{ "n", 181421 },	-- Inscrutable Phrase
							},
							coords = {
								{ 62.8, 21.4, ZERETH_MORTIS },
								{ 66.0, 25.6, ZERETH_MORTIS },
								{ 59.6, 32.2, ZERETH_MORTIS },
							},
						}),
						objective(3, {	-- 0/1 Northwest Phrase
							provider = { "n", 181419 },	-- Inscrutable Phrase
							coord = { 62.8, 21.4, ZERETH_MORTIS },
						}),
						objective(4, {	-- 0/1 Northeast Phrase
							provider = { "n", 181420 },	-- Inscrutable Phrase
							coord = { 66.0, 25.6, ZERETH_MORTIS },
						}),
						objective(5, {	-- 0/1 South Phrase
							provider = { "n", 181421 },	-- Inscrutable Phrase
							coord = { 59.6, 32.2, ZERETH_MORTIS },
						}),
						i(190987),	-- Broker's Cryptic Shoulderpads
						i(190993),	-- Broker's Enigmatic Cowl
						i(190999),	-- Broker's Numerus Breastplate
						i(190981),	-- Broker's Oracular Mantle
						i(190986),	-- Empathic Cryptic Shoulderpads
						i(190992),	-- Empathic Enigmatic Cowl
						i(190998),	-- Empathic Numerus Breastplate
						i(190980),	-- Empathic Oracular Mantle
						i(190988),	-- Synchronous Cryptic Shoulderpads
						i(190994),	-- Synchronous Enigmatic Cowl
						i(191000),	-- Synchronous Numerus Breastplate
						i(190982),	-- Synchronous Oracular Mantle
					},
				}),
				q(64806, {	-- Where the Memories Resides
					sourceQuests = {
						64810,	-- Oppress and Destroy
						64811,	-- Aggressive Excavation
					},
					provider = { "n", 181367 },	-- Highlord Bolvar Fordragon
					coord = { 57.2, 31.1, ZERETH_MORTIS },
				}),
				q(64807, {	-- What We Wish to Forget
					sourceQuests = { 64806 },	-- Where the Memories Resides
					provider = { "n", 181280 },	-- Highlord Bolvar Fordragon
					coord = { 59.2, 88.2, BASTION },
					groups = {
						objective(1, {	-- 0/1 Activate First Shard
							provider = { "n", 181297 },	-- Shard of Domination
							coord = { 58.8, 88.0, BASTION },
						}),
						objective(3, {	-- 0/3 Firebound Memory slain
							provider = { "n", 181365 },	-- Firebound Memory
							coord = { 59.0, 88.0, BASTION },
						}),
						objective(4, {	-- 0/1 Activate Second Shard
							provider = { "n", 181298 },	-- Shard of Domination
						}),
						objective(6, {	-- 0/3 Bloodbound Memory slain
							provider = { "n", 182745 },	-- Bloodbound Memory
							coord = { 58.8, 88.2, BASTION },
						}),
					},
				}),
				q(64808, {	-- What Makes us Strong
					sourceQuests = { 64807 },	-- What We Wish to Forget
					provider = { "n", 181284 },	-- Anduin Wrynn
					coord = { 59.1, 88.5, BASTION },
					groups = {
						objective(1, {	-- 0/1 Activate Third Shard
							provider = { "n", 181299 },	-- Shard of Domination
						}),
						objective(3, {	-- 0/1 Speak to Sylvanas
							provider = { "n", 181286 },	-- Sylvanas Windrunner
							coord = { 59.0, 88.6, BASTION },
						}),
					},
				}),
				q(64798, {	-- What We Overcome
					sourceQuests = { 64808 },	-- What Makes us Strong
					provider = { "n", 181284 },	-- Anduin Wrynn
					coord = { 59.2, 88.3, BASTION },
					groups = {
						objective(1, {	-- 0/1 Activate Fourth Shard
							provider = { "n", 181300 },	-- Shard of Domination
						}),
						objective(2, {	-- 0/1 Mawbound Monstrosity slain
							provider = { "n", 182879 },	-- Mawbound Monstrosity
							coord = { 59.0, 88.2, BASTION },
						}),
						i(188020),	-- Anthemic Greaves
						i(188009),	-- Choral Hood
						i(188027),	-- Harmonium Helm
						i(188015),	-- Staccato Helm
					},
				}),
				q(64812, {	-- Forge of Domination
					sourceQuests = { 64798 },	-- What We Overcome
					provider = { "n", 181280 },	-- Highlord Bolvar Fordragon
					coord = { 59.2, 88.2, BASTION },
				}),
				q(64813, {	-- The Crown of Wills
					sourceQuests = { 64812 },	-- Forge of Domination
					provider = { "n", 181384 },	-- The Primus
					coord = { 49.3, 58.6, 1912 },
					groups = {
						objective(1, {	-- 0/4 Place Shards
							providers = {
								{ "n", 183038 },	-- Shard of Domination
								{ "n", 183040 },	-- Shard of Domination
								{ "n", 183039 },	-- Shard of Domination
								{ "n", 183041 },	-- Shard of Domination
							},
						}),
						objective(2, {	-- 0/1 First Shard Placed
							provider = { "n", 183039 },	-- Shard of Domination
						}),
						objective(3, {	-- 0/1 Second Shard Placed
							provider = { "n", 183038 },	-- Shard of Domination
						}),
						objective(4, {	-- 0/1 Third Shard Placed
							provider = { "n", 183040 },	-- Shard of Domination
						}),
						objective(5, {	-- 0/1 Fourth Shard Placed
							provider = { "n", 183041 },	-- Shard of Domination
						}),
						objective(7, {	-- 0/1 Use the Crown of Wills
							provider = { "n", 183160 },	-- Crown of Wills
						}),
						i(187785, {	-- Tome of the Eternal (RECIPE!)
							r(359700, {	-- Vestige of the Eternal (RECIPE!)
								requireSkill = BLACKSMITHING,
							}),
							r(359701, {	-- Vestige of the Eternal (RECIPE!)
								requireSkill = JEWELCRAFTING,
							}),
							r(359702, {	-- Vestige of the Eternal (RECIPE!)
								requireSkill = LEATHERWORKING,
							}),
							r(359703, {	-- Vestige of the Eternal (RECIPE!)
								requireSkill = TAILORING,
							}),
						}),
					},
				}),
				------ Chapter 6 ------
				q(64816, {	-- Reality's Doorstep
					sourceQuests = { 64813 },	-- The Crown of Wills
					provider = { "n", 181379 },	-- Highlord Bolvar Fordragon
					coord = { 49.1, 69.5, 1912 },
					isBreadcrumb = true,
				}),
				q(64875, {	-- Something Wonderful
					sourceQuests = { 64816 },	-- Reality's Doorstep
					provider = { "n", 182556 },	-- Pelagos
					coord = { 35.5, 65.1, ZERETH_MORTIS },
				}),
				q(64876, {	-- Music of the Spheres
					sourceQuests = { 64875 },	-- Something Wonderful
					provider = { "n", 177958 },	-- Firim
					coord = { 34.2, 48.4, ZERETH_MORTIS },
				}),
				q(64878, {	-- What A Long Strange Trip
					sourceQuests = { 64876 },	-- Music of the Spheres
					provider = { "n", 181706 },	-- Pocopoc
					coord = { 34.1, 47.3, ZERETH_MORTIS },
					sym = {{"select","itemID",
						190985,	-- Crystallic Cryptic Mask
						190991,	-- Crystallic Enigmatic Epaulets
						190997,	-- Crystallic Numerus Crown
						190979,	-- Crystallic Oracular Smock
						190984,	-- Nova Cryptic Mask
						190990,	-- Nova Enigmatic Epaulets
						190996,	-- Nova Numerus Crown
						190978,	-- Nova Oracular Smock
						190983,	-- Scouring Cryptic Mask
						190989,	-- Scouring Enigmatic Epaulets
						190995,	-- Scouring Numerus Crown
						190977,	-- Scouring Oracular Smock
					}},
					-- these are now all granted from completing 'Reap What We Have Sown' which is the quickest quest chain to complete
				}),
				q(65245, {	-- Pop Goes the Devourer!
					sourceQuests = { 64878 },	-- What A Long Strange Trip
					provider = { "n", 181706 },	-- Pocopoc
					coord = { 47.2, 29.4, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/12 Lured devourers slain
							providers = {
								{ "n", 181879 },	-- Lured Mite
								{ "n", 183566 },	-- Lured Hunter
								{ "n", 183580 },	-- Lured Smasher
							},
							coord = { 48.8, 29.4, ZERETH_MORTIS },
						}),
					},
				}),
				q(64888, {	-- Borrowed Power
					sourceQuests = { 64878 },	-- What A Long Strange Trip
					provider = { "n", 181706 },	-- Pocopoc
					coord = { 47.2, 29.4, ZERETH_MORTIS },
				}),
				q(64889, {	-- Match Made in Zereth Mortis
					description = TO_UNLOCK_COSMIC_TRANSPORT_DESCRIPTION,
					sourceQuests = {
						65245,	-- Pop Goes the Devourer!
						64888,	-- Borrowed Power
					},
					provider = { "n", 181706 },	-- Pocopoc
					coord = { 47.2, 29.4, ZERETH_MORTIS },
				}),
				q(64935, {	-- Between A Rock & A Rock
					sourceQuests = {
						65245,	-- Pop Goes the Devourer!
						64888,	-- Borrowed Power
					},
					provider = { "o", 375517 },	-- Suspicious Rubble Pile
					coord = { 48.4, 27.1, ZERETH_MORTIS },
				}),
				q(64936, {	-- Searching High and Low
					sourceQuests = {
						64889,	-- Match Made in Zereth Mortis
						64935,	-- Between A Rock & A Rock
					},
					provider = { "n", 183701 },	-- Pocopoc
					coord = { 48.8, 31.6, ZERETH_MORTIS },
				}),
				q(64937, {	-- You Light Up My Life
					sourceQuests = { 64936 },	-- Searching High and Low
					provider = { "n", 184949 },	-- Pocopoc
					coord = { 48.0, 34.0, ZERETH_MORTIS },
					groups = appendGroups(bubbleDown({b=1},{	-- Quest reward versions are BoP
						i(188022),	-- Anthemic Coif
						i(188009),	-- Choral Slippers
						i(188029),	-- Harmonium Percussive Stompers
						i(188013),	-- Staccato Boots
					}), {
						objective(2, {	-- 0/100% Vessel defended
							providers = {
								{ "n", 183629 },	-- Bloated Mite
								{ "n", 181985 },	-- Bloated Hunter
								{ "n", 181986 },	-- Bloated Smasher
								{ "n", 183689 },	-- Bloated Mite
							},
							coords = {
								{ 48.2, 32.4, ZERETH_MORTIS },
								{ 48.2, 33.2, ZERETH_MORTIS },
								{ 48.4, 33.0, ZERETH_MORTIS },
							},
						}),
					}),
				}),
				q(65237, {	-- Oracle, Heal Thyself
					sourceQuests = { 64937 },	-- You Light Up My Life
					provider = { "n", 181706 },	-- Pocopoc
					coord = { 38.1, 48.1, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/1 Pocopoc's energy released
							provider = { "n", 181706 },	-- Pocopoc <Saezurah's Minion>
							coord = { 34.0, 47.4, ZERETH_MORTIS },
						}),
					},
				}),
				q(65328, {	-- Arbiter in the Making
					sourceQuests = { 65237 },	-- Oracle, Heal Thyself
					provider = { "n", 181090 },	-- Pelagos
					coord = { 34.3, 48.6, ZERETH_MORTIS },
				}),
				------ Chapter 7 ------
				q(64879, {	-- A Monumental Discovery
					sourceQuests = { 65328 },	-- Arbiter in the Making
					provider = { "n", 181183 },	-- Highlord Bolvar Fordragon
					coord = { 35.0, 64.8, ZERETH_MORTIS },
					isBreadcrumb = true,
				}),
				q(64723, {	-- Restoration Project
					sourceQuests = { 64879 },	-- A Monumental Discovery
					provider = { "n", 177958 },	-- Firim
					coord = { 34.2, 48.7, ZERETH_MORTIS },
					groups = {
						objective(3, {	-- 0/1 Firim's Motivator
							provider = { "i", 187602 },	-- Firim's Motivator
						}),
					},
				}),
				q(64733, {	-- Help From Beyond
					sourceQuests = { 64723 },	-- Restoration Project
					provider = { "n", 181545 },	-- Firim
					coord = { 33.8, 48.4, ZERETH_MORTIS },
				}),
				q(64720, {	-- Cleaving A Path
					sourceQuests = { 64733 },	-- Help From Beyond
					provider = { "n", 180928 },	-- Secutor Mevix
					coord = { 56.4, 31.2, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/1 Oracle Voraxxi slain
							provider = { "n", 181626 },	-- Oracle Voraxxi
							coord = { 59.2, 32.8, ZERETH_MORTIS },
						}),
						objective(2, {	-- 0/1 Oracle Zoketh slain
							provider = { "n", 181625 },	-- Oracle Zoketh
							coord = { 57.8, 23.4, ZERETH_MORTIS },
						}),
						objective(3, {	-- 0/1 Firim's Motivator
							provider = { "i", 187602 },	-- Firim's Motivator
						}),
					},
				}),
				q(64706, {	-- A Matter Of Motivation
					sourceQuests = { 64733 },	-- Help From Beyond
					provider = { "n", 180903 },	-- Firim
					coord = { 56.9, 31.2, ZERETH_MORTIS },
					qi = 188678,	-- Firim's Motivator (PQI!)
					groups = {
						objective(1, {	-- 0/6 Motivated Automa returned to Firim
							provider = { "n", 180895 },	-- Motivated Automa
						}),
						objective(2, {	-- 0/1 Confused Automa slain
							provider = { "n", 180898 },	-- Confused Automa
							coord = { 57.0, 28.8, ZERETH_MORTIS },
						}),
					},
				}),
				q(64718, {	-- Keys To Victory
					sourceQuests = { 64733 },	-- Help From Beyond
					provider = { "n", 180942 },	-- Saezurah
					coord = { 57.1, 31.1, ZERETH_MORTIS },
					groups = {
						objective(2, {	-- 0/10 Dominator's Key
							provider = { "i", 187809 },	-- Dominator's Key
						}),
					},
				}),
				q(64722, {	-- Knocking On Death's Door
					sourceQuests = {
						64720,	-- Cleaving A Path
						64706,	-- A Matter Of Motivation
						64718,	-- Keys To Victory
					},
					provider = { "n", 180903 },	-- Firim
					coord = { 55.9, 29.9, ZERETH_MORTIS },
					groups = appendGroups(bubbleDown({b=1},{	-- Quest reward versions are BoP
						i(188021),	-- Anthemic Gauntlets
						i(188008),	-- Choral Handwraps
						i(188030),	-- Harmonium Gauntlets
						i(188014),	-- Staccato Grips
					}), {
						objective(4, {	-- 0/67 striker
							provider = { "n", 181663 },	-- Mawsworn Striker
							coord = { 57.0, 29.8, ZERETH_MORTIS },
						}),
						objective(7, {	-- 0/5 Mawsworn Hulk slain
							provider = { "n", 181667 },	-- Mawsworn Hulk
							coord = { 59.8, 28.6, ZERETH_MORTIS },
						}),
						objective(8, {	-- 0/25 Mawsworn Ruiner slain
							provider = { "n", 181674 },	-- Mawsworn Ruiner
							coord = { 62.8, 22.4, ZERETH_MORTIS },
						}),
						objective(9, {	-- 0/25 Mawsworn Vanquisher slain
							provider = { "n", 181746 },	-- Mawsworn Vanquisher
							coord = { 64.2, 22.0, ZERETH_MORTIS },
						}),
						objective(10, {	-- 0/20 Fettered Gunner slain
							provider = { "n", 181665 },	-- Fettered Gunner
							coord = { 57.2, 27.2, ZERETH_MORTIS },
						}),
					}),
				}),
				q(64727, {	-- The Infinite Circle
					sourceQuests = { 64722 },	-- Knocking On Death's Door
					provider = { "n", 180953 },	-- Saezurah
					coord = { 36.7, 77.1, 2031 },
				}),
				q(64726, {	-- The Order Of Things
					sourceQuests = { 64727 },	-- The Infinite Circle
					provider = { "n", 180942 },	-- Saezurah
					coord = { 53.3, 47.1, 2031 },
					groups = {
						objective(1, {	-- 0/1 Containment Bearing 1
							provider = { "n", 180969 },	-- Containment Sphere
						}),
						objective(2, {	-- 0/1 Containment Bearing 2
							provider = { "n", 180973 },	-- Containment Sphere
						}),
						objective(4, {	-- 0/1 Containment Bearing 4
							provider = { "n", 181704 },	-- Containment Sphere
						}),
						objective(5, {	-- 0/1 Containment Bearing 5
							provider = { "n", 181695 },	-- Containment Sphere
						}),
						objective(6, {	-- 0/1 Containment Bearing 6
							provider = { "n", 181696 },	-- Containment Sphere
						}),
						objective(13, {	-- 0/6 Containment Sphere restored
							provider = { "n", 182220 },	-- Containment Sphere
						}),
					},
				}),
				q(64725, {	-- Unforgivable Intrusion
					sourceQuests = { 64727 },	-- The Infinite Circle
					provider = { "n", 180942 },	-- Saezurah
					coord = { 53.3, 47.1, 2031 },
					groups = {
						objective(1, {	-- 0/6 Dominated Automa slain
							provider = { "n", 181690 },	-- Dominated Automa
						}),
						objective(2, {	-- 0/3 Darkseer Corrupter slain
							provider = { "n", 181691 },	-- Darkseer Corrupter
						}),
					},
				}),
				q(64962, {	-- As Foretold
					sourceQuests = {
						64726,	-- The Order Of Things
						64725,	-- Unforgivable Intrusion
					},
					provider = { "n", 180942 },	-- Saezurah
					coord = { 53.3, 47.1, 2031 },
				}),
				q(64728, {	-- Acquaintances Forgotten
					sourceQuests = { 64962 },	-- As Foretold
					provider = { "n", 180942 },	-- Saezurah
					coord = { 53.3, 47.1, 2031 },
					groups = {
						objective(5, {	-- 0/1 Kleia freed
							provider = { "n", 183825 },	-- Kleia
						}),
						objective(6, {	-- 0/1 Pelagos freed
							provider = { "n", 183837 },	-- Pelagos
						}),
						objective(7, {	-- 0/1 Saezurah freed
							provider = { "n", 183846 },	-- Saezurah
						}),
						objective(8, {	-- 0/1 Firim freed
							provider = { "n", 183845 },	-- Firim
						}),
						objective(11, {	-- 0/1 Argus defeated
							provider = { "n", 181057 },	-- Echo of Argus
						}),
					},
				}),
				q(64730, {	-- The Turning Point
					sourceQuests = { 64728 },	-- Acquaintances Forgotten
					provider = { "n", 180942 },	-- Saezurah
					coord = { 53.3, 47.1, 2031 },
				}),
				q(64731, {	-- For Every Soul
					sourceQuests = { 64730 },	-- The Turning Point
					provider = { "n", 180915 },	-- Kleia
					coord = { 52.5, 45.8, 2031 },
				}),
				q(64729, {	-- Lifetimes To Consider
					sourceQuests = { 64731 },	-- For Every Soul
					provider = { "n", 180942 },	-- Saezurah
					coord = { 53.3, 47.1, 2031 },
					groups = {
						i(190987),	-- Broker's Cryptic Shoulderpads
						i(190993),	-- Broker's Enigmatic Cowl
						i(190999),	-- Broker's Numerus Breastplate
						i(190981),	-- Broker's Oracular Mantle
						i(190986),	-- Empathic Cryptic Shoulderpads
						i(190992),	-- Empathic Enigmatic Cowl
						i(190998),	-- Empathic Numerus Breastplate
						i(190980),	-- Empathic Oracular Mantle
						i(190988),	-- Synchronous Cryptic Shoulderpads
						i(190994),	-- Synchronous Enigmatic Cowl
						i(191000),	-- Synchronous Numerus Breastplate
						i(190982),	-- Synchronous Oracular Mantle
					},
				}),
				q(65238, {	-- Souls Entwined
					sourceQuests = { 64729 },	-- Lifetimes To Consider
					provider = { "n", 181545 },	-- Kleia
					coord = { 34.4, 48.5, ZERETH_MORTIS },
					groups = {	-- In Class Order
						i(190470),	-- Cinch of Unity
						i(190472),	-- Cinch of Unity
						i(190471),	-- Cinch of Unity
						i(190466),	-- Clasp of Unity
						i(190473),	-- Clasp of Unity
						i(199551, {timeline = { ADDED_10_0_0 }, }),	-- Clasp of Unity
						i(190464),	-- Cord of Unity
						i(190468),	-- Cord of Unity
						i(190469),	-- Cord of Unity
						i(190474),	-- Girdle of Unity
						i(190475),	-- Girdle of Unity
						i(190467),	-- Girdle of Unity
						i(190465),	-- Cinch of Unity
					},
				}),
				------ Epilogue ------
				q(65329, {	-- Safe Haven
					sourceQuests = { 65238 },	-- Souls Entwined
					provider = { "n", 184584 },	-- Kleia
					coord = { 59.9, 56.1, ORIBOS },
					isBreadcrumb = true,
				}),
				q(65249, {	-- The Jailer's Defeat
					sourceQuests = { 65329 },	-- Safe Haven
					provider = { "n", 181183 },	-- Highlord Bolvar Fordragon
					coord = { 35.0, 64.8, ZERETH_MORTIS },
				}),
				q(65250, {	-- Prisoner of Interest
					sourceQuests = { 65249 },	-- The Jailer's Defeat
					provider = { "n", 181183 },	-- Highlord Bolvar Fordragon
					coord = { 35.0, 64.8, ZERETH_MORTIS },
				}),
				q(65260, {	-- A Long Walk
					sourceQuests = { 65250 },	-- Prisoner of Interest
					provider = { "n", 183822 },	-- Uther
					coord = { 52.2, 40.5, ORIBOS },
				}),
				q(65263, {	-- The Fate of Sylvanas
					sourceQuests = { 65260 },	-- A Long Walk
					provider = { "n", 183830 },	-- Arbiter Pelagos
					coord = { 55.0, 49.2, ORIBOS },
				}),
				q(65297, {	-- Penance and Renewal
					sourceQuests = { 65263 },	-- The Fate of Sylvanas
					provider = { "n", 183830 },	-- Arbiter Pelagos
					coord = { 55.0, 49.2, ORIBOS },
				}),
				q(66170,{	-- Silent Vigil
					sourceQuests = { 65297 },	-- Penance and Renewal
					provider = { "n", 187436 },	-- Dori'thur <Tyrande's Companion>
					coord = { 46.6, 55.9, ORIBOS_RING },
					timeline = { ADDED_9_2_5 },
				}),
				------ The End ------
			}),
			header(HEADERS.AchCriteria, 15515.01, {	-- Small Pet Problems
				q(65064, {	-- Look Who I Found!
					sourceQuests = { 65305 },	-- The Way Forward
					provider = { "n", 184486 },	-- Tamra
					coord = { 34.7, 66.3, ZERETH_MORTIS },
					groups = {
						objective(2, {	-- 0/6 Chromatic Rosid
							provider = { "i", 187942 },	-- Chromatic Rosid
						}),
					},
				}),
				q(65066, {	-- Flora Aroma
					sourceQuests = { 65064 },	-- Look Who I Found!
					provider = { "n", 182346 },	-- Tamra
					coord = { 49.2, 71.8, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/1 Use a Chromatic Rosid on a Dimensional Cervid
							provider = { "n", 183051 },	-- Dimensional Cervid
							coord = { 53.6, 68.4, ZERETH_MORTIS },
						}),
						objective(2, {	-- 0/1 Use a Chromatic Rosid on a Dimensional Vombata
							provider = { "n", 183052 },	-- Dimensional Vombata
							coord = { 50.8, 71.8, ZERETH_MORTIS },
						}),
						objective(3, {	-- 0/1 Use a Chromatic Rosid on an Dimensional Bufonid
							provider = { "n", 183049 },	-- Dimensional Bufonid
							coord = { 49.2, 74.0, ZERETH_MORTIS },
						}),
						i(189479),	-- Chromatic Rosid (QI!)
					},
				}),
				q(65067, {	-- Broker Beaker
					sourceQuests = { 65064 },	-- Look Who I Found!
					provider = { "n", 182346 },	-- Tamra
					coord = { 49.2, 71.8, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/1 Component Beaker
							provider = { "i", 187940 },	-- Component Beaker
							crs = {
								182269,	-- Carnivorous Cervid
								182272,	-- Ravenous Cervid
							},
						}),
					},
				}),
				q(65068, {	-- Cascades of Magnitude
					sourceQuests = {
						65066,	-- Flora Aroma
						65067,	-- Broker Beaker
					},
					provider = { "n", 182346 },	-- Tamra
					coord = { 49.2, 71.8, ZERETH_MORTIS },
					groups = {
						objective(2, {	-- 0/1 Throw Water on Scaphio
							provider = { "n", 184562 },	-- Scaphio <The Magnificent>
							coord = { 50.2, 74.0, ZERETH_MORTIS },
						}),
					},
				}),
				q(65069, {	-- Culling the Maelstrom
					sourceQuests = { 65068 },	-- Cascades of Magnitude
					provider = { "n", 182346 },	-- Tamra
					coord = { 49.2, 71.8, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/50 E'rnee Duplicate slain
							provider = { "n", 182375 },	-- E'rnee Duplicate
							coord = { 53.0, 73.0, ZERETH_MORTIS },
						}),
					},
				}),
				q(65070, {	-- Can I Keep Him?
					sourceQuests = { 65069 },	-- Culling the Maelstrom
					provider = { "n", 182346 },	-- Tamra
					coord = { 49.2, 71.8, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/1 Throw water on E'rnee
							provider = { "n", 182379 },	-- E'rnee
							coord = { 49.2, 71.8, ZERETH_MORTIS },
						}),
						i(189585),	-- E'rnee (PET!)
					},
				}),
			}),
			header(HEADERS.AchCriteria, 15515.02, {	-- Not All Are Lost
				q(64771, {	-- Enlightened Exodus
					sourceQuests = { 64958 },	-- The Forces Gather
					provider = { "n", 181003 },	-- Al'dalil
					coord = { 33.7, 64.7, ZERETH_MORTIS },
				}),
				q(64741, {	-- Security Check
					sourceQuests = { 64771 },	-- Enlightened Exodus
					provider = { "n", 181003 },	-- Al'dalil
					coord = { 33.7, 64.7, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/1 Northwest Conduit checked
							provider = { "o", 373678 },	-- Shield Conduit
							coord = { 33.4, 64.0, ZERETH_MORTIS },
						}),
						objective(2, {	-- 0/1 Northeast Conduit checked
							provider = { "o", 373679 },	-- Shield Conduit
							coord = { 34.8, 62.7, ZERETH_MORTIS },
						}),
						objective(3, {	-- 0/1 Southwest Conduit checked
							provider = { "o", 373681 },	-- Shield Conduit
							coord = { 34.6, 67.0, ZERETH_MORTIS },
						}),
						objective(4, {	-- 0/1 Southeast Conduit checked
							provider = { "o", 373680 },	-- Shield Conduit
							coord = { 36.0, 66.1, ZERETH_MORTIS },
						}),
					},
				}),
				q(64742, {	-- Traces of Tampering
					sourceQuests = { 64741 },	-- Security Check
					provider = { "n", 181003 },	-- Al'dalil
					coord = { 33.7, 64.7, ZERETH_MORTIS },
				}),
				q(64744, {	-- Broker Decloaker
					sourceQuests = { 64742 },	-- Traces of Tampering
					provider = { "n", 181003 },	-- Al'dalil
					coord = { 33.7, 59.8, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/12 Xy agents slain
							providers = {
								{ "n", 181007 },	-- Cartel Xy Plunderer
								{ "n", 181093 },	-- Cartel Xy Researcher
							},
							coords = {
								{ 33.4, 58.4, ZERETH_MORTIS },
								{ 33.2, 57.0, ZERETH_MORTIS },
							},
						}),
						i(187736),	-- Decloakifier (QI!)
					},
				}),
				q(64743, {	-- Xy Are You Doing This?
					sourceQuests = { 64742 },	-- Traces of Tampering
					provider = { "n", 181003 },	-- Al'dalil
					coord = { 33.7, 59.8, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/10 Suspicious Papers
							providers = {
								{ "i", 187626 },	-- Suspicious Papers
								{ "o", 370402 },	-- Hidden Notes
								{ "o", 370401 },	-- Hidden Satchel
								{ "o", 370394 },	-- Hidden Equipment
							},
							coords = {
								{ 33.1, 57.0, ZERETH_MORTIS },
								{ 33.2, 55.9, ZERETH_MORTIS },
								{ 34.6, 56.1, ZERETH_MORTIS },
								{ 35.4, 57.8, ZERETH_MORTIS },
								{ 34.4, 58.4, ZERETH_MORTIS },
								{ 32.9, 59.1, ZERETH_MORTIS },
								{ 33.7, 54.7, ZERETH_MORTIS },
							},
						}),
					},
				}),
				q(64758, {	-- Following the Leader
					sourceQuests = {
						64744,	-- Broker Decloaker
						64743,	-- Xy Are You Doing This?
					},
					provider = { "n", 180936 },	-- Rana
					coord = { 33.8, 59.8, ZERETH_MORTIS },
				}),
				q(64760, {	-- Technical Difficulties
					sourceQuests = { 64758 },	-- Following the Leader
					provider = { "n", 180936 },	-- Rana
					coord = { 31.7, 67.4, ZERETH_MORTIS },
					groups = {
						objective(2, {	-- 0/1 Xy'kaz slain
							provider = { "n", 181027 },	-- Xy'kaz
							coord = { 31.6, 67.2, ZERETH_MORTIS },
						}),
						i(190597),	-- Symbol of the Lupine
						i(190602),	-- Symbol of the Raptora
						i(190582),	-- Symbol of the Vombata
					},
				}),
			}),
			header(HEADERS.AchCriteria, 15515.03, {	-- A Return to Grace
				q(65463, {	-- The Wellspring of the First Ones
					sourceQuests = { 64958 },	-- The Forces Gather
					provider = { "n", 181084 },	-- Drim
					coord = { 61.4, 49.3, ZERETH_MORTIS },
					isBreadcrumb = true,
				}),
				q(65349, {	-- Lost Grace
					sourceQuests = { 65463 },	-- The Wellspring of the First Ones (MIGHT BE SHAMAN ONLY?!) Might be Breadcrumb!
					provider = { "n", 182146 },	-- Olem
					coord = { 61.9, 53.5, ZERETH_MORTIS },
				}),
				q(65350, {	-- Restore the Flow
					sourceQuests = { 65349 },	-- Lost Grace
					provider = { "n", 184537 },	-- Nadir
					coord = { 55.0, 50.3, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/1 Locrian Swale
							providers = {
								{ "i", 188199 },	-- Locrian Swale
								{ "o", 375211 },	-- Locrian Swale
							},
							coord = { 55.1, 50.2, ZERETH_MORTIS },
						}),
						objective(2, {	-- 0/1 Locrian Esper entered
							provider = { "o", 375690 },	-- Locrian Swale
						}),
						objective(4, {	-- 0/1 Valves tuned
							provider = { "o", 375692 },	-- Locrian Valve
						}),
					},
				}),
				q(65353, {	-- An Automa-free Diet
					sourceQuests = { 65349 },	-- Lost Grace
					provider = { "n", 184537 },	-- Nadir
					coord = { 55.0, 50.3, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/10 Breachers and Gorgers slain
							providers = {
								{ "n", 182417 },	-- Corrupted Reclamator
								{ "n", 182539 },	-- Impure Preservator
								{ "n", 184185 },	-- Reality Breacher
								{ "n", 185037 },	-- Xelleth the Souldrinker
								{ "n", 182435 },	-- Tainted Avian
								{ "n", 182541 },	-- Polluted Vessel
								{ "n", 184198 },	-- Soul-Parched Gorger
								{ "n", 183344 },	-- Corrupted Reclamator
								{ "n", 184606 },	-- Monstrous Riftcrasher
							},
						}),
					},
				}),
				q(65448, {	-- A Return to Grace
					sourceQuests = { 65350 },	-- Restore the Flow
					provider = { "o", 375283 },	-- Percolation Array
					coord = { 74.1, 69.0, 2028 },
					groups = bubbleDown({b=1},{	-- Quest reward versions are BoP
						i(188026),	-- Anthemic Bracers
						i(188012),	-- Choral Wraps
						i(188034),	-- Harmonium Vambrace
						i(188018),	-- Staccato Cuffs
					}),
				}),
			}),
			header(HEADERS.Item, 188808, {	-- Patient Bufonid
				q(65727, {	-- The Burrowed Bufonid
					sourceQuests = {
						64958,	-- The Forces Gather
						65771,	-- Favor of the First Ones
						65772,	-- Necessary Harvest
					},
					provider = { "n", 180950 },	-- Avna
					coord = { 34.3, 65.9, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/15 Vespoid Honey
							providers = {
								{ "i", 190852 },	-- Vespoid Honey
								{ "o", 373562 },	-- Excitable Concordance
							},
							coord = { 31.7, 54.7, ZERETH_MORTIS },
						}),
					},
				}),
				q(65725, {	-- The Burrowed Bufonid
					sourceQuests = { 65727 },	-- The Burrowed Bufonid
					provider = { "n", 180950 },	-- Avna
					coord = { 34.3, 65.9, ZERETH_MORTIS },
					cost = { { "i",	172053, 30 } },	-- 30x Tenebrous Ribs
					groups = {
						objective(1, {	-- 0/30 Tenebrous Ribs
							provider = { "i", 172053 },	-- Tenebrous Ribs
						}),
					},
				}),
				q(65726, {	-- The Burrowed Bufonid
					sourceQuests = { 65725 },	-- The Burrowed Bufonid
					provider = { "n", 180950 },	-- Avna
					coord = { 34.3, 65.9, ZERETH_MORTIS },
					cost = { { "i",	173202, 200 } },	-- 200x Shrouded Cloth
				}),
				q(65728, {	-- The Burrowed Bufonid
					sourceQuests = { 65726 },	-- The Burrowed Bufonid
					provider = { "n", 180950 },	-- Avna
					coord = { 34.3, 65.9, ZERETH_MORTIS },
					cost = { { "i",	173037, 10 } },	-- 10x Elysian Thade
					groups = {
						objective(1, {	-- 0/10 Elysian Thade
							provider = { "i", 173037 },	-- Elysian Thade
						}),
					},
				}),
				q(65729, {	-- The Burrowed Bufonid
					sourceQuests = { 65728 },	-- The Burrowed Bufonid
					provider = { "n", 180950 },	-- Avna
					coord = { 34.3, 65.9, ZERETH_MORTIS },
					cost = { { "i",	187704, 5 } },	-- 5x Protoflesh
					groups = {
						objective(1, {	-- 0/5 Protoflesh
							provider = { "i", 187704 },	-- Protoflesh
						}),
					},
				}),
				q(65730, {	-- The Burrowed Bufonid
					sourceQuests = { 65729 },	-- The Burrowed Bufonid
					provider = { "n", 180950 },	-- Avna
					coord = { 34.3, 65.9, ZERETH_MORTIS },
					cost = { { "i",	190880, 5 } },	-- 5x Catalyzed Apple Pie
					groups = {
						objective(1, {	-- 0/5 Catalyzed Apple Pie
							provider = { "i", 190880 },	-- Catalyzed Apple Pie
						}),
					},
				}),
				q(65731, {	-- The Burrowed Bufonid
					sourceQuests = { 65730 },	-- The Burrowed Bufonid
					provider = { "n", 180950 },	-- Avna
					coord = { 34.3, 65.9, ZERETH_MORTIS },
					cost = { { "i",	187171, 1 } },	-- 1x Organic Melon
					groups = {
						objective(1, {	-- 0/1 Organic Melon
							provider = { "i", 187171 },	-- Organic Melon
						}),
					},
				}),
				q(65732, {	-- The Patient Bufonid
					sourceQuests = { 65731 },	-- The Burrowed Bufonid
					provider = { "n", 180950 },	-- Avna
					coord = { 34.3, 65.9, ZERETH_MORTIS },
					groups = {
						i(188808),	-- Patient Bufonid (MOUNT!)
					},
				}),
			}),
			------ Miscellaneous ------
			q(66383, {	-- Legendary Assistance
				sourceQuests = { 64958 },	-- The Forces Gather
				provider = { "n", 181183 },	-- Highlord Bolvar Fordragon
				coord = { 35.0, 64.8, ZERETH_MORTIS },
				minReputation = { FACTION_THE_ENLIGHTENED, HONORED },	-- Assumption
			}),
			q(65774, {	-- The Catalyst Awakens
				sourceQuests = { 64844 },	-- The Pilgrimage Ends
				provider = { "n", 182257 },	-- Vilo
				coord = { 34.7, 64.1, ZERETH_MORTIS },
			}),
			q(65259, {	-- The Heart of the Sepulcher
				sourceQuests = { 64844 },	-- The Pilgrimage Ends
				provider = { "n", 181183 },	-- Highlord Bolvar Fordragon
				coord = { 35.0, 64.7, ZERETH_MORTIS },
			}),
			q(65749, {	-- The Necessity Of Equipment
				sourceQuests = { 64230 },	-- Cyphers of the First Ones
				provider = { "n", 177958 },	-- Firim
				coord = { 34.2, 48.6, ZERETH_MORTIS },
				groups = {
					objective(1, {	-- 0/1 Firim's Research Notes
						providers = {
							{ "i", 190940 },	-- Firim's Research Notes
							{ "o", 375977 },	-- Firim's Research Notes
						},
						coord = { 34.1, 48.8, ZERETH_MORTIS },
					}),
				},
			}),
			q(65735, {	-- WANTED: Custos
				sourceQuests = { 64958 },	-- The Forces Gather
				provider = { "o", 375972 },	-- Wanted: Custos
				coord = { 35.3, 65.4, ZERETH_MORTIS },
				_drop = { "g" },	-- Anima Trash
				groups = {
					objective(1, {	-- 0/1 Custos slain
						provider = { "n", 185755 },	-- Custos
						coord = { 58.0, 55.0, ZERETH_MORTIS },
					}),
				},
			}),
			q(65748, {	-- You Supply the Effort
				sourceQuests = { 64958 },	-- The Forces Gather
				provider = { "n", 185713 },	-- Hadja
				coord = { 35.2, 65.7, ZERETH_MORTIS },
				groups = {
					objective(1, {	-- 0/10 Enlightened Provisions
						provider = { "i", 190927 },	-- Enlightened Provisions
					}),
				},
			}),
		}),
		n(QUESTS, sharedData({ repeatable = true }, {
			q(65324, {	-- Patterns Within Patterns
				sourceQuests = { 65305 },	-- The Way Forwards
				provider = { "n", 181183 },	-- Highlord Bolvar Fordragon
				coord = { 35.0, 64.8, ZERETH_MORTIS },
				timeline = { REMOVED_9_2_0 },
				repeatable = true,
				groups = {
					objective(1, {	-- 0/100% Allies assisted
						providers = {
							{ "n", 178229 },	-- Feasting
							{ "n", 180424 },	-- Forgotten Goliath
							{ "n", 183646 },	-- Furidian
							{ "n", 183748 },	-- Helmix
							{ "n", 178778 },	-- Gluttonous Overgrowth
							{ "n", 180917 },	-- Destabilized Core
							{ "n", 183746 },	-- Otiosen
							{ "n", 183927 },	-- Sand Matriarch Ileus
							{ "n", 178508 },	-- Mother Phestis <Tarachnid Prime>
							{ "n", 179043 },	-- Orixal <Gastropod Prime>
							{ "n", 181360 },	-- Vexis <Lupine Prime>
							{ "n", 183737 },	-- Xy'rath the Covetous <Cartel Xy>
						},
					}),
					i(190610, {	-- Tribute of the Enlightened Elders
						i(189462),	-- Schematic: Bronze Helicid (RECIPE!)
					}),
				},
			}),
		})),
		n(QUESTS, sharedData({ isDaily = true }, {
			-- Confirmed
			q(64852, {	-- Aeon Matrix
				sourceQuests = { 64230 },	-- Cyphers of the First Ones
				qs = 187527,	-- Aeon Matrix (QS!)
			}),
			q(64860, {	-- Aetheric Lattice
				sourceQuests = { 64230 },	-- Cyphers of the First Ones
				qs = 187788,	-- Aetheric Lattice (QS!)
			}),
			q(65265, {	-- Buried Remnants
				sourceQuests = { 64230 },	-- Cyphers of the First Ones
				provider = { "n", 181179 },	-- Elder Nirav
				coord = { 61.2, 51.5, ZERETH_MORTIS },
				groups = {
					objective(1, {	-- 0/10 Strange Artifact
						providers = {
							{ "i", 188738 },	-- Strange Artifact
							{ "o", 374928 },	-- Buried Artifact
							{ "o", 374927 },	-- Buried Artifact
						},
						coords = {
							{ 47.2, 42.4, ZERETH_MORTIS },
							{ 47.7, 47.6, ZERETH_MORTIS },
							{ 48.8, 45.4, ZERETH_MORTIS },
							{ 48.9, 44.4, ZERETH_MORTIS },
							{ 49.2, 47.2, ZERETH_MORTIS },
							{ 50.1, 45.1, ZERETH_MORTIS },
							{ 51.2, 45.9, ZERETH_MORTIS },
							{ 52.3, 47.2, ZERETH_MORTIS },
							{ 52.7, 45.9, ZERETH_MORTIS },
							{ 48.4, 42.4, ZERETH_MORTIS },
						},
					}),
				},
			}),
			q(65268, {	-- Bzzzzt!
				sourceQuests = { 64230 },	-- Cyphers of the First Ones
				provider = { "n", 181179 },	-- Elder Nirav
				coord = { 61.2, 51.5, ZERETH_MORTIS },
				groups = {
					objective(1, {	-- 0/20 Debris retrieved
						provider = { "i", 188788 },	-- Zephyreal Generator
					}),
				},
			}),
			q(64964, {	-- Choose Your Fighter
				sourceQuests = { 64230 },	-- Cyphers of the First Ones
				provider = { "n", 181179 },	-- Elder Nirav
				coord = { 61.2, 51.5, ZERETH_MORTIS },
				groups = {
					objective(1, {	-- 0/1 Custodian Taj spoken to at Provis Strata
						provider = { "n", 181780 },	-- Custodian Taj
						coord = { 48.6, 50.0, ZERETH_MORTIS },
					}),
					objective(2, {	-- 0/1 Automa Protector slain
						provider = { "n", 181729 },	-- Automa Protector
						coord = { 48.8, 50.2, ZERETH_MORTIS },
					}),
					objective(3, {	-- 0/1 Automa Mender slain
						provider = { "n", 181728 },	-- Automa Mender
						coord = { 48.8, 50.4, ZERETH_MORTIS },
					}),
					objective(4, {	-- 0/1 Automa Harrier slain
						provider = { "n", 181727 },	-- Automa Harrier
						coord = { 48.6, 50.2, ZERETH_MORTIS },
					}),
					objective(6, {	-- 0/10 Mawsworn slain
						providers = {
							{ "n", 181793 },	-- Ebon Chainguard
							{ "n", 181797 },	-- Dreadlord Commander
							{ "n", 181801 },	-- Ebon Dominator
							{ "n", 184268 },	-- Discordant Sentry
							{ "n", 181796 },	-- Ebon Deadeye
							{ "n", 181800 },	-- Chainbound Construct
							{ "n", 181805 },	-- Mawsworn Torturer
						},
					}),
				},
			}),
			q(65326, {	-- Circle of Strife
				description = THIS_DAILY_IS_AVAILABLE_AFTER_RESEARCHING_ALTONIAN_UNDERSTANDING_DESCRIPTION,
				sourceQuests = { 65432 },	-- Further Research: Dealic
				provider = { "n", 180289 },	-- Mai Soh
				coord = { 58.3, 50.0, ZERETH_MORTIS },
			}),
			q(65256, {	-- Cluck, Cluck, Boom
				sourceQuests = { 64230 },	-- Cyphers of the First Ones
				provider = { "n", 177958 },	-- Firim
				coord = { 34.2, 48.7, ZERETH_MORTIS },
				qi = 188697,	-- Kinematic Micro-Life Recalibrator (PQI!)
				groups = {
					objective(1, {	-- 0/10 Malfunctioned Poultrid "Recalibrated"
						provider = { "n", 183813 },	-- Malfunctioned Poultrid
						coord = { 39.2, 47.4, ZERETH_MORTIS },
					}),
					i(189436),	-- Schematic: Violent Poultrid
				},
			}),
			q(65363, {	-- Dangerous State
				description = THIS_DAILY_IS_AVAILABLE_AFTER_RESEARCHING_ALTONIAN_UNDERSTANDING_DESCRIPTION,
				sourceQuests = { 65432 },	-- Further Research: Dealic
				provider = { "n", 184434 },	-- Mai Ber
				coord = { 58.4, 49.7, ZERETH_MORTIS },
				groups = {
					objective(1, {	-- 0/12 Dominated Jiro slain
						provider = { "n", 184425 },	-- Dominated Jiro
						coord = { 47.6, 38.8, ZERETH_MORTIS },
					}),
					objective(2, {	-- 0/1 Leashkeeper Helzid slain
						provider = { "n", 184426 },	-- Leashkeeper Helzid
						coord = { 44.8, 42.2, ZERETH_MORTIS },
					}),
				},
			}),
			q(65226, {	-- Fleet-Footed and Fastidious
				sourceQuests = { 64230 },	-- Cyphers of the First Ones
				provider = { "n", 177958 },	-- Firim
				coord = { 34.2, 48.7, ZERETH_MORTIS },
				groups = {
					objective(3, {	-- 0/6 Stolen Relics recovered
						provider = { "n", 183545 },	-- Stolen Relic
						coord = { 39.8, 65.2, ZERETH_MORTIS },
					}),
					objective(4, {	-- 0/80 Thieving Mawrat slain
						provider = { "n", 183466 },	-- Thieving Mawrat
						coord = { 36.8, 57.2, ZERETH_MORTIS },
					}),
					objective(5, {	-- 0/20 Warped Anima Sample
						providers = {
							{ "i", 188121 },	-- Warped Anima Sample
							{ "o", 373496 },	-- Sample Container
						},
						coord = { 45.0, 22.3, ZERETH_MORTIS },
						crs = {
							181111,	-- The Cosmic Hungerer
							181112,	-- Warped Mastermind
							181113,	-- Warped Orb Smasher
							181114,	-- Warped Pack Hunter
							181115,	-- Engorged Mite
							181116,	-- Dematerializing Worldeater
							182798,	-- Twisted Warpcrafter
							183535,	-- Warped Goliath
							183538,	-- Warped Stalker
						},
					}),
				},
			}),
			q(65255, {	-- Forcing the Cycle
				sourceQuests = { 64230 },	-- Cyphers of the First Ones
				provider = { "n", 177958 },	-- Firim
				coord = { 34.2, 48.7, ZERETH_MORTIS },
				groups = {
					objective(1, {	-- 0/100% Charge the Progenitor Orb
						providers = {
							{ "n", 181383 },	-- Mawtouched Grazer
							{ "n", 181484 },	-- Mawtouched Animate
							{ "n", 181330 },	-- Mawtouched Avian
							{ "n", 181359 },	-- Mawtouched Bull
						},
						coords = {
							{ 46.2, 59.2, ZERETH_MORTIS },
							{ 42.8, 60.2, ZERETH_MORTIS },
							{ 48.4, 59.4, ZERETH_MORTIS },
						},
					}),
				},
			}),
			q(65177, {	-- Fruit of the Bloom
				sourceQuests = { 64230 },	-- Cyphers of the First Ones
				provider = { "n", 177958 },	-- Firim
				coord = { 34.2, 48.7, ZERETH_MORTIS },
				groups = {
					objective(1, {	-- 0/12 Overgrowth slain
						providers = {
							{ "n", 178778 },	-- Gluttonous Overgrowth
							{ "n", 182323 },	-- Sentient Overgrowth
							{ "n", 183366 },	-- Agitated Overgrowth
							{ "n", 184226 },	-- Sentient Overgrowth
							{ "n", 182322 },	-- Carnivorous Overgrowth
							{ "n", 184225 },	-- Carnivorous Overgrowth
						},
					}),
					objective(2, {	-- 0/8 Catamelon Seed
						provider = { "i", 188230 },	-- Catamelon Seed
						crs = {
							178778,	-- Gluttonous Overgrowth
							182322,	-- Carnivorous Overgrowth
							182323,	-- Sentient Overgrowth
							183366,	-- Agitated Overgrowth
						},
					}),
					objective(3, {	-- 0/8 Seeding Catamelon slain
						provider = { "n", 183374 },	-- Seeding Catamelon
					}),
				},
			}),
			q(64579, {	-- Hollow Efforts
				description = HAS_FORGE_TAP_FOR_THE_ACHIEVEMENT_DESCRIPTION,
				sourceQuests = { 64230 },	-- Cyphers of the First Ones
				provider = { "n", 177958 },	-- Firim
				coord = { 34.2, 48.7, ZERETH_MORTIS },
				qi = 187516,	-- Firim's Forge-Tap (PQI!)
				groups = {
					objective(1, {	-- 0/40 Remnant Neomotes
						provider = { "i", 187519 },	-- Remnant Neomotes
					}),
				},
			}),
			q(64592, {	-- Historic Protection
				description = THIS_DAILY_IS_AVAILABLE_AFTER_RESEARCHING_ALTONIAN_UNDERSTANDING_DESCRIPTION,
				sourceQuests = { 65432 },	-- Further Research: Dealic
				provider = { "n", 180289 },	-- Mai Soh
				coord = { 58.3, 50.0, ZERETH_MORTIS },
			}),
			q(64717, {	-- Materials of Creation
				description = HAS_FORGE_TAP_FOR_THE_ACHIEVEMENT_DESCRIPTION,
				sourceQuests = { 64230 },	-- Cyphers of the First Ones
				provider = { "n", 177958 },	-- Firim
				coord = { 34.2, 48.7, ZERETH_MORTIS },
				qi = 187516,	-- Firim's Forge-Tap (PQI!)
				groups = {
					objective(1, {	-- 0/10 Eidolic Fragment
						provider = { "i", 187782 },	-- Eidolic Fragment
					}),
					objective(2, {	-- 0/4 Progenitor Forge slain
						provider = { "n", 181366 },	-- Progenitor Forge
					}),
					i(187779),	-- Minor Enigmet (QI!)
				},
			}),
			q(65325, {	-- Motes of Knowledge
				description = THIS_DAILY_IS_AVAILABLE_AFTER_RESEARCHING_ALTONIAN_UNDERSTANDING_DESCRIPTION,
				sourceQuests = { 65431 },	-- Further Research: Aealic
				provider = { "n", 180289 },	-- Mai Soh
				coord = { 58.3, 50.0, ZERETH_MORTIS },
				groups = {
					objective(1, {	-- 0/1 Compilation Nodule
						provider = { "i", 189439 },	-- Compilation Nodule
						coord = { 64.2, 69.0, ZERETH_MORTIS },
						cr = 184395,	-- Toadious
					}),
					objective(2, {	-- 0/10 Composition Mote
						providers = {
							{ "i", 189438 },	-- Composition Mote
							{ "o", 375106 },	-- Instructional Bit
						},
					}),
				},
			}),
			q(65445, {	-- Necessary Resourcing
				description = THIS_DAILY_IS_AVAILABLE_AFTER_RESEARCHING_ALTONIAN_UNDERSTANDING_DESCRIPTION,
				sourceQuests = { 65432 },	-- Further Research: Dealic
				provider = { "n", 184434 },	-- Mai Ber
				coord = { 58.4, 49.7, ZERETH_MORTIS },
				groups = {
					objective(1, {	-- 0/30 Neomote Residue
						provider = { "i", 189535 },	-- Neomote Residue
						crs = {
							181110,	-- Scavenging Mite
							184588,	-- Insatiable Mite
							185506,	-- Rift Mite
						},
					}),
					objective(2, {	-- 0/3 Solidified Neomote
						provider = { "i", 189536 },	-- Solidified Neomote
						cr = 185037,	-- Xelleth the Souldrinker
					}),
				},
			}),
			q(65362, {	-- Not of the Body
				description = THIS_DAILY_IS_AVAILABLE_AFTER_RESEARCHING_ALTONIAN_UNDERSTANDING_DESCRIPTION,
				sourceQuests = { 65432 },	-- Further Research: Dealic
				provider = { "n", 180289 },	-- Mai Soh
				coord = { 58.3, 50.0, ZERETH_MORTIS },
				qi = 189449,	-- Jiro Scan (PQI!)
				groups = {
					objective(1, {	-- 0/6 Dreadlord Infiltrator slain
						provider = { "n", 184417 },	-- Dreadlord Infiltrator
					}),
				},
			}),
			q(65072, {	-- Not Safe for Work
				sourceQuests = { 64230 },	-- Cyphers of the First Ones
				provider = { "n", 180630 },	-- Elder Amir
				coord = { 61.4, 51.5, ZERETH_MORTIS },
				groups = {
					i(187944),	-- Progenitor Relic (QI!)
				},
			}),
			q(65269, {	-- Obvious Plant
				sourceQuests = { 64230 },	-- Cyphers of the First Ones
				provider = { "n", 181179 },	-- Elder Nirav
				coord = { 61.2, 51.5, ZERETH_MORTIS },
			}),
			q(65264, {	-- Operation: Relocation
				sourceQuests = { 64230 },	-- Cyphers of the First Ones
				provider = { "n", 181179 },	-- Elder Nirav
				coord = { 61.2, 51.5, ZERETH_MORTIS },
				groups = {
					objective(3, {	-- 0/6 Soul-Parched Gorger slain
						provider = { "n", 184198 },	-- Soul-Parched Gorger
						coord = { 53.6, 54.2, ZERETH_MORTIS },
					}),
					objective(4, {	-- 0/2 Reality Breacher slain
						provider = { "n", 184185 },	-- Reality Breacher
						coord = { 55.2, 51.4, ZERETH_MORTIS },
					}),
					objective(5, {	-- 0/1 Proto Wrangler Rope
						provider = { "i", 189554 },	-- Proto Wrangler Rope
					}),
				},
			}),
			q(64785, {	-- Overgrown Story
				description = HAS_CONTAINMENT_TRAP_FOR_THE_ACHIEVEMENT_DESCRIPTION,
				sourceQuests = { 64230 },	-- Cyphers of the First Ones
				provider = { "n", 177958 },	-- Firim
				coord = { 34.2, 48.7, ZERETH_MORTIS },
				groups = {
					i(187684),	-- Containment Trap (QI!)
				},
			}),
			q(65142, {	-- Portal Play
				sourceQuests = { 64230 },	-- Cyphers of the First Ones
				provider = { "n", 177958 },	-- Firim
				coord = { 34.2, 48.7, ZERETH_MORTIS },
				groups = {
					i(188170),	-- Portal Initiator (QI!)
				},
			}),
			q(64977, {	-- Step Into the Ring
				sourceQuests = { 64230 },	-- Cyphers of the First Ones
				provider = { "n", 177958 },	-- Firim
				coord = { 34.2, 48.7, ZERETH_MORTIS },
				groups = {
					objective(1, {	-- 0/1 Start the Sequence
						provider = { "n", 181990 },	-- Sequence Generator
					}),
					objective(2, {	-- 0/3 Generated creations defeated
						providers = {
							{ "n", 181963 },	-- Generated Dire Vombata
							{ "n", 181967 },	-- Generated Oracle
							{ "n", 181961 },	-- Generated Bulwark
							{ "n", 181964 },	-- Generated Shapesmith
							{ "n", 181968 },	-- Generated Automental
						},
					}),
				},
			}),
			q(65364, {	-- Super Jiro
				description = THIS_DAILY_IS_AVAILABLE_AFTER_RESEARCHING_ALTONIAN_UNDERSTANDING_DESCRIPTION,
				sourceQuests = { 65432 },	-- Further Research: Dealic
				provider = { "n", 184434 },	-- Mai Ber
				coord = { 58.4, 49.7, ZERETH_MORTIS },
				groups = {
					objective(1, {	-- 0/1 Jiro Prime mounted
						provider = { "n", 184432 },	-- Jiro Prime
						coord = { 58.4, 49.4, ZERETH_MORTIS },
					}),
					objective(2, {	-- 0/5 Mawbroken Automa slain
						providers = {
							{ "n", 184752 },	-- Mawbroken Builder
							{ "n", 184754 },	-- Mawbroken Guardian
							{ "n", 184764 },	-- Mawbroken Automa
						},
					}),
					objective(3, {	-- 0/100 Mawsworn Forces slain
						providers = {
							{ "n", 184757 },	-- Ebon Chainguard
							{ "n", 184758 },	-- Mawsworn Ritualist
							{ "n", 184760 },	-- Dreadlord Dominator
							{ "n", 184778 },	-- Mawsworn Forces
						},
					}),
					objective(4, {	-- 0/7 Distressed Jiro rescued
						provider = { "n", 184437 },	-- Distressed Jiro
						coord = { 51.6, 48.6, ZERETH_MORTIS },
					}),
					objective(5, {	-- 0/1 Jiro Scan
						provider = { "i", 189449 },	-- Jiro Scan
					}),
				},
			}),
			q(64854, {	-- Trappings of Success
				description = HAS_CONTAINMENT_TRAP_FOR_THE_ACHIEVEMENT_DESCRIPTION,
				sourceQuests = { 64230 },	-- Cyphers of the First Ones
				provider = { "n", 177958 },	-- Firim
				coord = { 34.2, 48.7, ZERETH_MORTIS },
				qi = 187684,	-- Containement Trap (PQI!)
				groups = {
					objective(1, {	-- 0/5 Mawsworn Cryptoseer slain
						provider = { "n", 181346 },	-- Mawsworn Cryptoseer
						coord = { 38.8, 48.4, ZERETH_MORTIS },
					}),
				},
			}),
			q(65096, {	-- Your Death Or Mine
				sourceQuests = { 64230 },	-- Cyphers of the First Ones
				provider = { "n", 180630 },	-- Elder Amir
				coord = { 61.4, 51.5, ZERETH_MORTIS },
				groups = {
					objective(1, {	-- 0/1 Punisher Makaris slain
						provider = { "n", 182563 },	-- Punisher Makaris
						coord = { 65.8, 45.8, ZERETH_MORTIS },
					}),
					objective(2, {	-- 0/6 Sacred Relic
						providers = {
							{ "i", 187996 },	-- Sacred Relic
							{ "o", 373479 },	-- Sacred Relic
						},
						coords = {
							{ 64.2, 48.1, ZERETH_MORTIS },
							{ 65.1, 45.8, ZERETH_MORTIS },
							{ 65.2, 43.8, ZERETH_MORTIS },
							{ 65.4, 42.4, ZERETH_MORTIS },
							{ 66.4, 43.8, ZERETH_MORTIS },
							{ 66.4, 45.2, ZERETH_MORTIS },
						},
					}),
				},
			}),
		})),
		n(QUESTS, sharedData({ isWeekly = true }, {
			q(66042, {	-- Patterns Within Patterns
				sourceQuests = { 65305 },	-- The Way Forwards
				provider = { "n", 181183 },	-- Highlord Bolvar Fordragon
				coord = { 35.0, 64.8, ZERETH_MORTIS },
				groups = {
					objective(1, {	-- 0/100% Allies assisted
						providers = {
							{ "n", 178229 },	-- Feasting
							{ "n", 180424 },	-- Forgotten Goliath
							{ "n", 183646 },	-- Furidian
							{ "n", 183748 },	-- Helmix
							{ "n", 178778 },	-- Gluttonous Overgrowth
							{ "n", 180917 },	-- Destabilized Core
							{ "n", 183746 },	-- Otiosen
							{ "n", 183927 },	-- Sand Matriarch Ileus
							{ "n", 178508 },	-- Mother Phestis <Tarachnid Prime>
							{ "n", 179043 },	-- Orixal <Gastropod Prime>
							{ "n", 181360 },	-- Vexis <Lupine Prime>
							{ "n", 183737 },	-- Xy'rath the Covetous <Cartel Xy>
						},
					}),
					i(191139, {	-- Tribute of the Enlightened Elders
						sym = {
							{"select","mapID",ZERETH_MORTIS},
							{"find","headerID",ZONE_REWARDS},{"pop"},
							{"not","itemID",190336},	-- Thrumming Powerstone
						},
						groups = {
							i(189716, {	-- Pocopoc's Face Decoration
								questID = 65482,
							}),
							i(189462),	-- Schematic: Bronze Helicid (RECIPE!)
						},
					}),
				},
			}),
		})),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.SL, {
	m(SHADOWLANDS, {
		m(ZERETH_MORTIS, sharedData({ timeline = { ADDED_9_2_0 } }, {
			-- Misc
			q(65531),	-- Starts pocopoc fashion (spellID 366694 & 366695 & 366696 & 366697 & 366698 & 366699 & 366700 & 366718 & 366735 & 366883)
			q(65724),	-- Daily Bufonid Quest Trigger
			-- q(65539),	-- Zereth Mortis Flying unlock (spellID 366736)
			q(66014),	-- Flight Path Backup / Skip Zereth Mortis Intro / Teleport (spellID 367677 & 365316 & 360195)

			-- q(63766),	-- Triggered when Exploring (Might have to do with The Matriarch(183505))
			-- q(65621),	-- Triggered when HS to ZM

			q(63850),	-- Tracking - Small Consoles
			q(64880),	-- Unlocking Alt-Skip (spellID 359819 & 359820 & 359821 & 359823)
			q(65679),	-- Unlocking A Portal from Oribos to ZM (spellID 365377 & 365378 & 369255 & 369256 & 369259)

			-- q(65144),	-- Firims Cave?

			-- Gravid Repose
			q(65376),	-- Entering Gravid Repose First Time / Teach Taxi Node - Resonant Peaks (spellID 364659)
			q(65377),	-- Entering Gravid Repose First Time / Teach Taxi Node - Resonant Peaks (spellID 364659)
			q(65464),	-- Entering Gravid Repose First Time / Force Learn Taxi Nodes from Area (spellID 364790)

			q(65330),	-- Interior Locus Arrangement at Gravid Repose (spellID 362607)
			q(65337),	-- First Locus Arrangement at Gravid Repose (spellID 362536)
			q(65339),	-- Second Locus Arrangement at Gravid Repose (spellID 362646)
			q(65338),	-- Third Locus Arrangement at Gravid Repose (spellID 362667)
			q(65340),	-- Fourth Locus Arrangement at Gravid Repose (spellID 362668)
			q(65341),	-- Fifth Locus Arrangement at Gravid Repose (spellID 362669)
			q(65342),	-- Ultimate Locus Arrangement at Gravid Repose (spellID 362670)
			q(65457),	-- Unlock all (spellID 365988)

			q(65378),	-- Starting Secret Teleport System at Gravid Repose (spellID 364793 & 364794 & 364795 & 364796 & 364797)

			q(65650),	-- Completing Camber Alcove puzzle (spellID 367425)

			q(65785),	-- Triggered after the summoner of Hirukon kills them (spellID 368790 & 369848)

			-- RP
			q(65233),	-- RP after 'Jiro to Hero' (questID 65219) (spellID 362672)
			q(65571),	-- RP after Chap 5 with Taelia (spellID 366796)
			q(65619),	-- RP after Tahli Questline (spellID 367037)
			q(65693),	-- RP Elder Ara 34.8, 64.8 after 'The Pilgrimage Ends' (questID64844) (spellID 367834)

			-- Treasure
			q(65670),	-- Syntactic Vault When unlocking the box (spellID 367552)

			-- q(65011),	Old HQT for 187885,	Honeycombed Lattice
			-- Jiro Buffs
			q(65167),	-- Echoed Jiro Nascii(183263) with spellID(362023) Same HQTs from different Jiros (42.7 44.8) Stackable?
			--[[
				42.9, 31.9 (184944)
				42.8, 44.8 (184944)
				69.7, 33.5 (184947)
				59.7, 37.4 (184947)
				54.2, 83.9 (184941)
				57.1, 61.4 (184941)
				33.2, 54.2 (183263) (?)
				43.8, 64.5 (183263) (?)
			--]]
			q(65166),	-- Echoed Jiro Genesii(184943) with SpellID(362022) 45.4 38.8
			--[[
				45.4, 38.8 (184943)
				38,3б 32,2 (184943)
				52.5, 29.0 (184946)
				63.1, 19.5 (184946)
				63.7, 56.1 (184940)
				49.8, 76.5 (184940)
				34.6, 56.4 (183262)
				46.7, 67.5 (183262)
			--]]
			q(65144),	-- Echoed Jiro Creatii(184939) with SpellID(361831)  54.5 55.8
			--[[
				39.1, 42.6 (184492)
				56.7, 26.1 (184945)
				40.5, 60.8 (181571)
				54.5, 55.8 (184939)
				52.4, 61.6 (184939)
				53.6, 43.8 (184945)
			--]]
		})),
	}),
}));
