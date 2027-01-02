-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local BECOMES_AVAILABLE_AFTER_UNLOCKING_TIER_OF_THE_COMMAND_DESCRIPTION = createLocalizationString({
	readable = "Becomes available after unlocking tier 1 of the Command Table sanctum upgrade.",
	constant = "BECOMES_AVAILABLE_AFTER_UNLOCKING_TIER_OF_THE_COMMAND_DESCRIPTION",
	export = true,
	text = {
		en = "Becomes available after unlocking tier 1 of the Command Table sanctum upgrade.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "解锁盟约圣所升级“指挥台”的1级后开放。",
		-- TODO: tw = "",
	},
});

local CONDUIT_GROUP = {
	-- DK
	i(182113),	-- Fleeting Wind
	i(182133),	-- Insatiable Appetite
	-- DH
	i(182317),	-- Shattered Restoration
	i(182324),	-- Felfire Haste
	-- Druid
	i(183466),	-- Innate Resolve
	i(183467),	-- Tireless Pursuit
	-- Hunter
	i(182584),	-- Cheetah's Vigor
	i(182469),	-- Rejuvenating Wind
	-- Mage
	i(181707),	-- Diverted Energy
	i(181467),	-- Flow of Time
	-- Monk
	i(181512),	-- Dizzying Tumble
	i(181373),	-- Harm Denial
	-- Paladin
	i(182336),	-- Golden Path
	i(182448),	-- Light's Barding
	-- Priest
	i(181840),	-- Light's Inspiration
	i(181962),	-- Mental Recovery
	-- Rogue
	i(183500),	-- Fade to Nothing
	i(183496),	-- Nimble Fingers
	-- Shaman
	i(182106),	-- Refreshing Waters
	i(182108),	-- Thunderous Paws
	-- Warlock
	i(182460),	-- Accrued Vitality
	i(182466),	-- Shade of Terror
	-- Warrior
	i(181469),	-- Indelible Victory
	i(180847),	-- Inspiring Presence
};
local LFR_WEAPON_GROUP = {
	i(183893, {modID = 4, }),	-- Abominable Anima Spherule
	i(183892, {modID = 4, }),	-- Mystic Anima Spherule
	i(183891, {modID = 4, }),	-- Venerated Anima Spherule
	i(183890, {modID = 4, }),	-- Zenith Anima Spherule
	i(183888, {modID = 4, }),	-- Apogee Anima Bead
	i(183889, {modID = 4, }),	-- Thaumaturgic Anima Bead
};
-- TODO: quest through as Venthyr and unlock Adventures Scouting Map first instead of Mirror Network to test alternative version of "Our True Purpose"
-- "Our True Purpose" 59324 no longer shows as a 'valid Quest' from the server (2020-12-04), meaning likely no character has acquired it this week (2) of the expac?
-- But it is complete for my main, as well as 62921... /shrug

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.SL, bubbleDown({ customCollect = "SL_COV_VEN" }, {
	n(VENTHYR, {
		n(QUESTS, {
			q(63215, {	-- Report to Draven
				sourceQuests = {
					-- TODO: confirm
					57878,	-- Choosing Your Purpose [Story]
					62000,	-- Choosing Your Purpose [Skip]
				},
				sourceQuestNumRequired = 1,
				qg = 159478,	-- Tal-Inara
				coord = { 39.2, 69.7, ORIBOS },
				isBreadcrumb = true,
			}),
			q(59314, {	-- Sinfall
				sourceQuests = {
					57878,	-- Choosing Your Purpose [Story]
					62000,	-- Choosing Your Purpose [Skip]
					63215,	-- Report to Draven [Skip]
				},
				sourceQuestNumRequired = 2,	-- You want to be able to be given the Breadcrumb warning so you can pickup General Draven quest.
				qg = 171589,	-- General Draven
				coord = { 44.8, 68.9, ORIBOS },
			}),
			q(57889, {	-- "Accidental" Arson
				sourceQuest = 57887,	-- Killing the Messenger
				qg = 159694,	-- The Countess
				coord = { 58.0, 27.5, REVENDRETH },
				groups = {
					objective(1, {	-- 0/1 Lord Andrei slain
						provider = { "n", 159664 },	-- Lord Andrei <House Iremoore>
						coord = { 56.4, 35.6, REVENDRETH },
					}),
					objective(2, {	-- 0/1 Ornate Rug burned
						provider = { "o", 338519 },	-- Ornate Rug
						coord = { 56.4, 35.5, REVENDRETH },
					}),
					i(180917),	-- Soulbreaker's Ebony Leggings
					i(180919),	-- Ebony Death Shroud Breeches
					i(180918),	-- Fearstalker's Ebony Leggings
					i(180916),	-- Dread Sentinel's Ebony Legguards
				},
			}),
			q(62695, {	-- A Call to Service
				sourceQuest = 62857,	-- The Court's Bounty
				qg = 175772,	-- Rahel
				coord = { 54.0, 27.2, SINFALL_REACHES },
			}),
			q(62914, {	-- A Coalition of the Willing
				sourceQuest = 62870,	-- Souls for Sinfall
				qg = 164738,	-- Tenaval
				coord = { 45.9, 27.6, SINFALL_REACHES },
			}),
			q(62920, {	-- A Conduit For Change
				sourceQuest = 62919,	-- Strengthening the Bond
				qg = 171950,	-- The Accuser
				coord = { 44.6, 20.1, SINFALL_REACHES },
			}),
			q(57885, {	-- A Discreet Entrance
				sourceQuest = 57884,	-- Reclaiming Thornhill Manor
				qg = 159513,	-- Bogdan
				coord = { 58.8, 29.9, REVENDRETH },
			}),
			q(57886, {	-- A Meal and a Deal
				sourceQuest = 57885,	-- A Discreet Entrance
				qg = 159694,	-- The Countess
				coord = { 58.0, 27.5, REVENDRETH },
			}),
			q(58600, {	-- A Perfect Circle
				sourceQuests = {
					58585,	-- No Friend of Mine
					58584,	-- Right Our Wrongs
					58586,	-- The Right Stuff
				},
				qg = 160280,	-- Mikanikos
				coord = { 50.1, 20.5, BASTION },
				qis = {
					180450,	-- Assorted Bolts (QI!)
					180448,	-- Eroded Heat Sink (QI!)
					180449,	-- Failed Experiment (QI!)
				},
				groups = {
					objective(1, {	-- 0/1 Perfected Circlet Mold
						providers = {
							{ "i", 174330 },	-- Perfected Circlet Mold
							{ "o", 353850 },	-- Forge Materials
						},
						coord = { 49.9, 15.5, BASTION },
					}),
				},
			}),
			q(59325, {	-- A Stalwart Ally
				sourceQuest = 58407,	-- The Medallion of Dominion
				qg = 161977,	-- General Draven
				coord = { 46.2, 14.7, SINFALL_REACHES },
				groups = { follower(1209) },	-- General Draven
			}),
			q(65169, {	-- A Stalwart Ally
				sourceQuest = 62920,	-- A Conduit For Change
				qg = 161977,	-- General Draven
				coord = { 46.1, 14.9, SINFALL_REACHES },
				timeline = { ADDED_9_1_5 },
				groups = { follower(1209) },	-- General Draven
			}),
			q(58555, {	-- A Tense Reunion
				sourceQuest = 58530,	-- Hidden Mirror
				qg = 162213,	-- General Draven
				coord = { 49.7, 30.1, BASTION },
			}),
			q(60183, {	-- After Them!
				sourceQuests = {
					57771,	-- An Unwelcome Incursion
					60265,	-- Disrupting the Chain
					57772,	-- Fangs and Minds
					60145,	-- Third Talon Vartox
				},
				qg = 167381,	-- Baroness Draka
				coord = { 56.3, 66.6, REVENDRETH },
				groups = {
					objective(1, {	-- 0/1 Carriage chased
						provider = { "n", 167574 },	-- Supply Carriage
						coord = { 61.6, 69.2, REVENDRETH },
					}),
					objective(2, {	-- 0/1 Provisioner Kraus slain
						provider = { "n", 167550 },	-- Provisioner Kraus
						coord = { 61.4, 69.2, REVENDRETH },
					}),
				},
			}),
			q(57880, {	-- An Estate Within the Old Gate
				sourceQuest = 60904,	-- Medallion of Desire
				qg = 161979,	-- Theotar
				coord = { 50.2, 18.6, SINFALL_REACHES },
				qi = 173158,	-- Theotar's Note (QI!)
			}),
			q(58424, {	-- An Eye for an Amulet
				sourceQuests = {
					58372,	-- Lead the Way
					58337,	-- Break Out
					58326,	-- Combing the Catacombs
				},
				qg = 160956,	-- Watcher Emil
				coord = { 72.6, 37.5, REVENDRETH },
				groups = {
					objective(1, {	-- 0/12 Archivam Intruders slain
						providers = {
							{ "n", 160842 },	-- Nefarious Collector
							{ "n", 160843 },	-- Thievish Stonefiend
							{ "n", 160844 },	-- Nefarious Thug
							{ "n", 161188 },	-- Archivam Intruders
						},
						coords = {
							{ 80.4, 39.8, REVENDRETH },
							{ 76.6, 40.2, REVENDRETH },
						},
					}),
					objective(2, {	-- 0/5 Excavation Enforcer slain
						provider = { "n", 160845 },	-- Excavation Enforcer
						coord = { 74.6, 37.6, REVENDRETH },
					}),
				},
			}),
			q(57888, {	-- An Invitation to Treachery
				sourceQuest = 57887,	-- Killing the Messenger
				qg = 159694,	-- The Countess
				coord = { 58.0, 27.5, REVENDRETH },
				qi = 173358,	-- Invitations (QI!)
			}),
			q(57771, {	-- An Unwelcome Incursion
				sourceQuest = 57727,	-- Stonevigil Unrest
				qg = 167381,	-- Baroness Draka
				coord = { 56.3, 66.6, REVENDRETH },
				groups = {
					objective(1, {	-- 0/12 Stoneborn anima drained
						providers = {
							{ "n", 158795 },	-- Fiendish Anima Thief
							{ "n", 158796 },	-- Stonevigil Collector
							{ "n", 158797 },	-- Gargon Oppressor
							{ "n", 158831 },	-- The Tithelord's Forces
						},
						coords = {
							{ 56.0, 69.4, REVENDRETH },
							{ 58.6, 68.0, REVENDRETH },
							{ 57.8, 68.2, REVENDRETH },
						},
					}),
					i(180947),	-- Tithe Collector's Vessel (TOY!)
				},
			}),
			q(59323, {	-- Anima Awakening
				sourceQuest = 59321,	-- Sacred Covenant
				qg = 171934,	-- Prince Renathal
				coord = { 45.3, 30.3, SINFALL_DEPTHS },
			}),
			q(62902, {	-- Anima is Power
				description = [[~L.BECOMES_AVAILABLE_AFTER_YOU_COMPLETE_YOUR_FIRST_CALLING_DESCRIPTION]],
				sourceQuest = 62691,	-- A Calling in Revendreth
				qg = 165302,	-- Rendle
				coord = { 61.6, 75.7, SINFALL_DEPTHS },
			}),
			q(62905, {	-- Back into the Darkness
				sourceQuest = 62904,	-- The Souls Plight
				qg = 164738,	-- Tenaval
				coord = { 46.0, 27.9, SINFALL_REACHES },
			}),
			q(57890, {	-- Beautiful, But Deadly
				sourceQuest = 57887,	-- Killing the Messenger
				qg = 159694,	-- The Countess
				coord = { 58.0, 27.5, REVENDRETH },
				groups = {
					objective(1, {	-- 0/50 Duskmire Mushroom
						providers = {
							{ "i", 173286 },	-- Duskmire Mushroom
							{ "o", 338520 },	-- Duskmire Mushroom
						},
					}),
				},
			}),
			q(62918, {	-- Binding Power
				sourceQuest = 62915,	-- Home Improvement
				qg = 171950,	-- The Accuser
				coord = { 46.2, 21.6, SINFALL_REACHES },
				groups = { follower(1208) },	-- Nadjia the Mistblade
			}),
			q(58388, {	-- Blackbale Betrayers
				sourceQuest = 58443,	-- Continued Care of Kael'thas
				qg = 161421,	-- The Accuser
				coord = { 46.4, 51.4, REVENDRETH },
				groups = {
					objective(1, {	-- 0/4 Blackbale Overseer slain
						provider = { "n", 161488 },	-- Blackbale Overseer
						coord = { 49.0, 53.4, REVENDRETH },
					}),
				},
			}),
			q(58337, {	-- Break Out
				sourceQuest = 58842,	-- The Curator
				qg = 161056,	-- Guard Captain Elizabeta
				coord = { 65.9, 32.2, REVENDRETH },
				groups = {
					objective(1, {	-- 0/6 Escaped Captive returned
						provider = { "i", 174040 },	-- Chains of Regret
					}),
				},
			}),
			q(62856, {	-- Building Your Renown
				sourceQuest = 59323,	-- Anima Awakening
				qg = 171934,	-- Prince Renathal
				coord = { 45.5, 28.7, SINFALL_DEPTHS },
			}),
			q(60993, {	-- Citadel of Loyalty
				sourceQuest = 58656,	-- Heavy is the Head...
				qg = 160280,	-- Mikanikos
				coord = { 50.1, 20.5, BASTION },
			}),
			q(58326, {	-- Combing the Catacombs
				sourceQuest = 58842,	-- The Curator
				qg = 161056,	-- Guard Captain Elizabeta
				coord = { 65.9, 32.2, REVENDRETH },
				groups = {
					objective(1, {	-- 0/12 Manifestations slain
						providers = {
							{ "n", 160727 },	-- Lingering Malaise
							{ "n", 169502 },	-- Manifestation of Fatigue
							{ "n", 169650 },	-- Manifestations
						},
						coords = {
							{ 65.0, 32.6, REVENDRETH },
							{ 64.6, 32.2, REVENDRETH },
						},
					}),
					objective(2, {	-- 0/3 Sinstone Rampager slain
						provider = { "n", 160716 },	-- Sinstone Rampager
						coord = { 65.2, 29.2, REVENDRETH },
					}),
				},
			}),
			q(59701, {	-- Common Ground
				description = [[~L.REQUIRES_RENOWN_015B8_DESCRIPTION]],
				sourceQuests = { 59324, 62921 },	-- Our True Purpose
				qg = 158653,	-- Prince Renathal
				coord = { 51.0, 38.0, SINFALL_REACHES },
				groups = {
					objective(1, {	-- 0/4 Renathal Banner placed
						provider = { "o", 349133 },	-- Renathal Banner
						coord = { 40.5, 50.7, REVENDRETH },
					}),
				},
			}),
			q(61077, {	-- Confronting Sin
				description = [[~L.REQUIRES_RENOWN_6F503_DESCRIPTION]],
				sourceQuest = 59233,	-- The Prince's New Crown
				qg = 158653,	-- Prince Renathal
				coord = { 52.0, 37.6, SINFALL_REACHES },
			}),
			q(58443, {	-- Continued Care of Kael'thas
				sourceQuest = 58387,	-- We Each Must Carry Our Own Sins
				qg = 161278,	-- The Accuser
				coord = { 43.8, 51.4, REVENDRETH },
			}),
			q(58630, {	-- Crown of the Harvesters
				sourceQuests = {
					58600,	-- A Perfect Circle
					58603,	-- Phaestus, Genesis of Aeons
				},
				qg = 160280,	-- Mikanikos
				coord = { 50.1, 20.5, BASTION },
			}),
			q(58428, {	-- Crypt Crashers
				sourceQuests = {
					58372,	-- Lead the Way
					58337,	-- Break Out
					58326,	-- Combing the Catacombs
				},
				qg = 160941,	-- The Curator <Harvester of Avarice>
				coord = { 72.7, 37.6, REVENDRETH },
				groups = {
					objective(2, {	-- 0/1 Death Lotus Powder
						providers = {
							{ "i", 174098 },	-- Death Lotus Powder
							{ "o", 339837 },	-- Powder Bag
						},
					}),
					o(353305, {	-- Stonebreaker Mallet
						i(174100),	-- Stonebreaker Mallet (QI!)
					}),
				},
			}),
			q(58392, {	-- Death's End Destruction
				sourceQuest = 58391,	-- Reconnaissance... for my, uh, Recovery
				qg = 161572,	-- Kael'thas Sunstrider
				coord = { 69.8, 59.9, REVENDRETH },
				groups = {
					objective(1, {	-- 0/100% Maldraxxus camp disrupted
						providers = {
							{ "n", 161294 },	-- Carved Sniffer <Retained Lookout's Pet>
							{ "n", 161178 },	-- Retained Trafficker
							{ "n", 161180 },	-- Maldraxxi Defector
							{ "n", 169876 },	-- Retained Lookout
							{ "n", 161179 },	-- Retained Supplier
							{ "n", 161246 },	-- Heftor
							{ "n", 161248 },	-- Big Shiny
							{ "n", 161257 },	-- Stacka
							{ "n", 161275 },	-- Maldraxxi Anima Crystal
						},
					}),
				},
			}),
			q(60995, {	-- Disloyalty
				sourceQuest = 60993,	-- Citadel of Loyalty
				qg = 170999,	-- General Draven
				coord = { 24.3, 29.8, BASTION },
				groups = {
					objective(1, {	-- 0/15 Citadel Forsworn slain
						providers = {
							{ "n", 156559 },	-- Ardent Warrior
							{ "n", 156562 },	-- Dark Sentinel
							{ "n", 157054 },	-- Fallacious Aspirant
							{ "n", 180551 },	-- Ardent Scholar
							{ "n", 156560 },	-- Misguided Postulant
							{ "n", 156564 },	-- Ravening Guardian
							{ "n", 157212 },	-- Assuming Scholar
							{ "n", 171222 },	-- Ardent Legionnaire
							{ "n", 156561 },	-- Automated Defender
							{ "n", 156815 },	-- Imdomitable
							{ "n", 157754 },	-- Darksworn Mechanic
							{ "n", 178728 },	-- Mawsworn Realmbreaker
						},
					}),
				},
			}),
			q(60265, {	-- Disrupting the Chain
				sourceQuest = 57727,	-- Stonevigil Unrest
				qs = 178557,	-- Supply Chain Memo (QS!)
				coord = { 57.4, 69.2, REVENDRETH },	-- rough area
				groups = {
					objective(3, {	-- 0/1 Supply Chain Memo
						provider = { "i", 178557 },	-- Supply Chain Memo
						coord = { 58.6, 68.0, REVENDRETH },
						cr = 158796,	-- Stonevigil Collector
					}),
				},
			}),
			q(58384, {	-- Dredgers Left Behind
				sourceQuest = 58426,	-- In the Shadow of our Failures
				qg = 161208,	-- The Accuser
				coord = { 42.2, 47.5, REVENDRETH },
			}),
			q(57892, {	-- Enacting Immediate Justice
				sourceQuest = 57891,	-- Mix, Mingle, and Meddle
				qg = 159946,	-- The Countess
				coord = { 56.9, 28.7, REVENDRETH },
			}),
			q(58395, {	-- Enough Vengeance For One Day
				sourceQuest = 58394,	-- Lady Ouix'Ara
				qg = 161436,	-- Kael'thas Sunstrider
				-- no coords, is your 'pet'
				groups = {
					i(180902),	-- Dread Sentinel's Ebony Chestplate
					i(180904),	-- Ebony Death Shroud Vest
					i(180903),	-- Fearstalker's Ebony Hauberk
					i(180901),	-- Soulbreaker's Ebony Vestments
				},
			}),
			q(60996, {	-- Face Your Fears
				sourceQuests = {
					60995,	-- Disloyalty
					60994,	-- Lowering Their Defenses
				},
				qg = 171147,	-- General Draven
				coord = { 24.3, 29.7, BASTION },
				qi = 180605,	-- Crown of the Harvesters (PQI!)
				groups = {
					objective(3, {	-- 0/1 Echo of Denathrius slain
						provider = { "n", 171160 },	-- Echo of Denathrius
						coord = { 20.8, 22.8, BASTION },
					}),
				},
			}),
			q(57772, {	-- Fangs and Minds
				sourceQuest = 57727,	-- Stonevigil Unrest
				qg = 167380,	-- Prince Renathal
				coord = { 56.3, 66.7, REVENDRETH },
				qi = 178213,	-- Prince Renathal's Decree (PQI!)
				groups = {
					objective(1, {	-- 0/8 Stonevigil Citizen inspired
						provider = { "n", 158799 },	-- Stonevigil Citizen
						coord = { 56.0, 69.0, REVENDRETH },
					}),
				},
			}),
			q(60500, {	-- Halls of Atonement: Medallion of Pride
				sourceQuests = { 59324, 62921 },	-- Our True Purpose
				provider = { "o", 352520 },	-- Medallion of Pride
				coord = { 56.8, 30.8, SINFALL_REACHES },
				groups = {
					objective(1, {	-- 0/1 Medallion of Pride
						provider = { "i", 179024 },	-- Medallion of Pride
						cr = 164218,	-- Lord Chamberlain
					}),
				},
			}),
			q(59676, {	-- Harvester of Desire
				sourceQuest = 59706,	-- Invitation for the Countess
				qg = 165658,	-- Cudgelface
				coord = { 52.4, 35.4, REVENDRETH },
				groups = {
					objective(2, {	-- 0/1 Message for the Countess delivered
						provider = { "n", 165662 },	-- The Countess <Harvester of Desire>
						coord = { 56.8, 28.6, REVENDRETH },
					}),
				},
			}),
			q(59711, {	-- Harvester of Envy
				sourceQuest = 59707,	-- Invitation for the Tithelord
				qg = 165818,	-- Nadjia the Mistblade
				coord = { 72.1, 74.9, REVENDRETH },
				groups = {
					objective(1, {	-- 0/1 Temel dispatched
						provider = { "n", 165817 },	-- Temel <The Sin Herald>
						coord = { 72.2, 74.8, REVENDRETH },
					}),
					objective(2, {	-- 0/1 Message for the Tithelord delivered
						provider = { "n", 165820 },	-- The Tithelord <Harvester of Envy>
						coord = { 77.4, 64.6, REVENDRETH },
					}),
				},
			}),
			q(59720, {	-- Harvester of Wrath
				sourceQuest = 59708,	-- Invitation for the Stonewright
				qg = 165865,	-- General Draven
				coord = { 40.3, 30.7, REVENDRETH },
				groups = {
					objective(1, {	-- 0/1 Message to the Stonewright delivered
						provider = { "n", 165866 },	-- The Stonewright <Harvester of Wrath>
						coord = { 34.2, 22.0, REVENDRETH },
					}),
				},
			}),
			q(58656, {	-- Heavy is the Head...
				sourceQuest = 58630,	-- Crown of the Harvesters
				qg = 174587,	-- Mikanikos
				coord = { 51.4, 18.5, BASTION },
				groups = {
					objective(1, {	-- 0/1 Crown of the Harvesters
						provider = { "n", 162124 },	-- Crown of the Harvesters
						coord = { 51.4, 18.4, BASTION },
					}),
					objective(3, {	-- 0/13 Forsworn Punisher slain
						provider = { "n", 162165 },	-- Forsworn Punisher
						coord = { 52.4, 16.4, BASTION },
					}),
					objective(5, {	-- 0/1 Eastern Colossus slain
						provider = { "n", 162123 },	-- Operational Colossus
						coord = { 53.0, 16.8, BASTION },
					}),
					objective(6, {	-- 0/1 Northern Colossus slain
						provider = { "n", 170753 },	-- Operational Colossus
						coord = { 51.0, 15.6, BASTION },
					}),
					objective(7, {	-- 0/1 Western Colossus slain
						provider = { "n", 170754 },	-- Operational Colossus
						coord = { 49.0, 15.8, BASTION },
					}),
				},
			}),
			q(58530, {	-- Hidden Mirror
				sourceQuest = 61050,	-- How to Wear Seven Medallions
				qg = 161514,	-- General Draven
				coord = { 43.8, 46.4, SINFALL_REACHES },
				groups = {
					objective(1, {	-- 0/1 Hidden Mirror revealed
						provider = { "i", 180356 },	-- Laurent's Compact Looking Glass
					}),
				},
			}),
			q(62915, {	-- Home Improvement
				sourceQuest = 62837,	-- Hopeful News
				qg = 172605,	-- Foreman Flatfinger
				coord = { 55.3, 27.4, SINFALL_REACHES },
			}),
			q(61050, {	-- How to Wear Seven Medallions
				description = [[~L.REQUIRES_RENOWN_52EFB_DESCRIPTION]],
				sourceQuest = 58444,	-- Return to Sinfall
				qg = 158653,	-- Prince Renathal
				coord = { 51.3, 38.0, SINFALL_REACHES },
			}),
			q(58426, {	-- In the Shadow of our Failures
				sourceQuest = 58383,	-- The Many Sins of Kael'thas Sunstrider
				qg = 161158,	-- The Accuser
				coord = { 46.5, 32.2, SINFALL_DEPTHS },
			}),
			q(62903, {	-- Into the Reservoir
				sourceQuest = 62902,	-- Anima is Power
				qg = 172605,	-- Foreman Flatfinger
				coord = { 54.9, 26.3, SINFALL_REACHES },
			}),
			q(59706, {	-- Invitation for the Countess
				sourceQuests = {
					59701,	-- Common Ground
					61492,	-- The Princeguard
				},
				qg = 165661,	-- Prince Renathal
				coord = { 41.0, 54.7, REVENDRETH },
			}),
			q(59708, {	-- Invitation for the Stonewright
				sourceQuests = {
					59701,	-- Common Ground
					61492,	-- The Princeguard
				},
				qg = 165661,	-- Prince Renathal
				coord = { 41.0, 54.7, REVENDRETH },
			}),
			q(59707, {	-- Invitation for the Tithelord
				sourceQuests = {
					59701,	-- Common Ground
					61492,	-- The Princeguard
				},
				qg = 165661,	-- Prince Renathal
				coord = { 41.0, 54.7, REVENDRETH },
			}),
			q(57887, {	-- Killing the Messenger
				sourceQuest = 57886,	-- A Meal and a Deal
				qg = 159694,	-- The Countess
				coord = { 58.0, 27.5, REVENDRETH },
				groups = {
					objective(1, {	-- 0/1 Treasonous Missive
						provider = { "i", 173285 },	-- Treasonous Missive
						coord = { 57.0, 37.0, REVENDRETH },
						cr = 159731,	-- Redelav Courier
					}),
				},
			}),
			q(59343, {	-- Kindred Spirits
				sourceQuest = 59719,	-- The Court
				qg = 172042,	-- Theotar
				coord = { 50.3, 18.8, SINFALL_REACHES },
				groups = { follower(1210) },	-- Theotar
			}),
			q(65170, {	-- Kindred Spirits
				sourceQuest = 62920,	-- A Conduit For Change
				qg = 161979,	-- Theotar
				coord = { 50.5, 18.0, SINFALL_REACHES },
				timeline = { ADDED_9_1_5 },
				groups = { follower(1210) },	-- Theotar
			}),
			q(58394, {	-- Lady Ouix'Ara
				sourceQuests = {
					58392,	-- Death's End Destruction
					58393,	-- Strategic Executions
				},
				qg = 161436,	-- Kael'thas Sunstrider
				maps = { REVENDRETH },
				groups = {
					objective(1, {	-- 0/1 Lady Ouix'Ara slain
						provider = { "n", 161770 },	-- Lady Ouix'Ara
						coord = { 78.8, 62.8, REVENDRETH },
					}),
				},
			}),
			q(58372, {	-- Lead the Way
				sourceQuest = 58325,	-- Watcher Emil
				qg = 160956,	-- Watcher Emil
				coord = { 65.9, 28.8, REVENDRETH },
				groups = {
					objective(1, {	-- 0/1 Speak to Watcher Emil
						provider = { "n", 160956 },	-- Watcher Emil
						coord = { 72.6, 37.6, REVENDRETH },
					}),
					i(180924),	-- Dread Sentinel's Ebony Girdle
					i(180927),	-- Ebony Death Shroud Belt
					i(180926),	-- Fearstalker's Ebony Belt
					i(180925),	-- Soulbreaker's Ebony Sash
				},
			}),
			q(58385, {	-- Learning to Sacrifice
				sourceQuest = 58426,	-- In the Shadow of our Failures
				qg = 161208,	-- The Accuser
				coord = { 42.2, 47.5, REVENDRETH },
			}),
			q(60994, {	-- Lowering Their Defenses
				sourceQuest = 60993,	-- Citadel of Loyalty
				qg = 171001,	-- Mikanikos
				coord = { 24.3, 29.8, BASTION },
			}),
			q(58389, {	-- Maldraxxian Weapons
				sourceQuest = 58443,	-- Continued Care of Kael'thas
				qs = 174212,	-- Suspicious Weapon (QS!)
				coord = { 48.3, 54.4, REVENDRETH },
				crs = {
					161448,	-- Blackbale Lookout
					161480,	-- Blackbale Extortionist
				},
				qi = 174211,	-- Maldraxxian Weapon (PQI!)
				groups = {
					objective(1, {	-- 0/1 Suspicious Weapon
						provider = { "i", 174212 },	-- Suspicious Weapon
						coords = {
							{ 49.1, 54.7, REVENDRETH },
							{ 52.2, 46.6, REVENDRETH },
						},
						crs = {
							161448,	-- Blackbale Lookout
							161469,	-- Blackbale Racketeer
							161480,	-- Blackbale Extortionist
							161488,	-- Blackbale Overseer
						},
					}),
				},
			}),
			q(60935, {	-- Medallion of Avarice
				description = [[~L.REQUIRES_RENOWN_ABAE6_DESCRIPTION]],
				sourceQuest = 57893,	-- Neither Enemy nor Ally
				provider = { "o", 353949 },	-- Medallion of Avarice
				coord = { 54.9, 30.9, SINFALL_REACHES },
			}),
			q(60904, {	-- Medallion of Desire
				description = [[~L.REQUIRES_RENOWN_EB775_DESCRIPTION]],
				sourceQuest = 59719,	-- The Court
				provider = { "o", 353948 },	-- Medallion of Desire
				coord = { 53.6, 32.9, SINFALL_REACHES },
			}),
			q(58406, {	-- Mirror to Maldraxxus
				description = [[~L.REQUIRES_RENOWN_8731B_DESCRIPTION]],
				sourceQuest = 57646,	-- The Tithelord
				qg = 158653,	-- Prince Renathal
				coord = { 51.8, 37.5, SINFALL_REACHES },
			}),
			q(58440, {	-- Mirror, Mirror...
				sourceQuests = {
					60673,	-- The Traitor
					58424,	-- An Eye for an Amulet
					58428,	-- Crypt Crashers
				},
				qg = 160941,	-- The Curator <Harvester of Avarice>
				coord = { 72.7, 37.6, REVENDRETH },
				qi = 174179,	-- Death Lotus Powder (PQI!)
				groups = {
					objective(4, {	-- 0/1 Medallion of Avarice
						providers = {
							{ "i", 174111 },	-- Medallion of Avarice
							{ "o", 339869 },	-- Curator's Chest
						},
					}),
					i(180945),	-- Crypt Gargon (MOUNT!)
				},
			}),
			q(57891, {	-- Mix, Mingle, and Meddle
				sourceQuests = {
					57889,	-- "Accidental" Arson
					57888,	-- An Invitation to Treachery
					57890,	-- Beautiful, But Deadly
				},
				qg = 159694,	-- The Countess
				coord = { 58.0, 27.5, REVENDRETH },
				groups = { i(174923) },	-- Duskmire Elixir (QI!)
			}),
			q(57893, {	-- Neither Enemy nor Ally
				sourceQuest = 57892,	-- Enacting Immediate Justice
				qg = 159946,	-- The Countess
				coord = { 56.9, 28.7, REVENDRETH },
				qi = 173287,	-- Medallion of Desire (QI!)
			}),
			q(58585, {	-- No Friend of Mine
				sourceQuest = 58555,	-- A Tense Reunion
				qg = 160280,	-- Mikanikos
				coord = { 50.1, 20.6, BASTION },
				groups = {
					objective(1, {	-- 0/1 Mikanikos's Tool Chest
						provider = { "i", 174466 },	-- Mikanikos's Tool Chest
						coord = { 52.8, 15.4, BASTION },
						cr = 161704,	-- Famos <Forsworn Forgelite>
					}),
				},
			}),
			q(62921, {	-- Our True Purpose
				sourceQuest = 62920,	-- A Conduit For Change
				qg = 171950,	-- The Accuser
				coord = { 44.6, 20.1, SINFALL_REACHES },
			}),
			q(59324, {	-- Our True Purpose
				-- sourceQuests = {  },	-- TODO: unknown. i think you get this version of "Our True Purpose" if you pursue the Adventures Scouting Map first, instead of Mirror Network?
				qg = 164741,	-- Tactician Sakaa
				coord = { 57.6, 58.8, SINFALL_REACHES },
			}),
			q(58603, {	-- Phaestus, Genesis of Aeons
				sourceQuests = {
					58585,	-- No Friend of Mine
					58584,	-- Right Our Wrongs
					58586,	-- The Right Stuff
				},
				qg = 160280,	-- Mikanikos
				coord = { 50.1, 20.5, BASTION },
				groups = {
					objective(1, {	-- 0/1 Phaestus, Genesis of Aeons
						provider = { "i", 174061 },	-- Phaestus, Genesis of Aeons
						coord = { 49.0, 15.6, BASTION },
						cr = 160409,	-- Overseer Atticus
					}),
				},
			}),
			q(57884, {	-- Reclaiming Thornhill Manor
				sourceQuests = {
					57882,	-- Reestablishing the Household
					57881,	-- The Key to Rebuilding
				},
				qg = 159513,	-- Bogdan
				coord = { 60.4, 40.1, REVENDRETH },
				groups = {
					objective(1, {	-- 0/1 Viscount Nicolae slain
						provider = { "n", 159657 },	-- Viscount Nicolae <House Thornhill>
						coord = { 61.8, 29.6, REVENDRETH },
					}),
				},
			}),
			q(58391, {	-- Reconnaissance... for my, uh, Recovery
				sourceQuests = {
					58388,	-- Blackbale Betrayers
					58389,	-- Maldraxxian Weapons
					58518,	-- There's Always a Paper Trail
				},	--
				qg = 161431,	-- Kael'thas Sunstrider
				maps = { REVENDRETH },
			}),
			q(57882, {	-- Reestablishing the Household
				sourceQuest = 57880,	-- An Estate Within the Old Gate
				qg = 159513,	-- Bogdan
				coord = { 60.4, 40.1, REVENDRETH },
				qi = 174839,	-- Offer of Employment (PQI!)
				groups = {
					objective(1, {	-- 0/1 Speak to Dumitra
						provider = { "n", 159651 },	-- Dumitra
						coord = { 58.4, 33.2, REVENDRETH },
					}),
					objective(2, {	-- 0/1 Speak to Elena
						provider = { "n", 159650 },	-- Elena
						coord = { 61.0, 33.4, REVENDRETH },
					}),
					objective(3, {	-- 0/1 Speak to Florin
						provider = { "n", 159652 },	-- Florin
						coord = { 59.2, 34.2, REVENDRETH },
					}),
				},
			}),
			q(61981, {	-- Replenish the Reservoir
				sourceQuests = { 59324, 62921 },	-- Our True Purpose
				provider = { "n", 172605 },	-- Foreman Flatfinger <Sanctum Upgrades>
				coord = { 55.5, 26.3, SINFALL_REACHES },
				isWeekly = true,
			}),
			q(58444, {	-- Return to Sinfall
				sourceQuest = 58440,	-- Mirror, Mirror...
				qg = 160941,	-- The Curator <Harvester of Avarice>
				coord = { 72.7, 37.6, REVENDRETH },
				qi = 174111,	-- Medallion of Avarice (QI!)
			}),
			q(58584, {	-- Right our Wrongs
				sourceQuest = 58555,	-- A Tense Reunion
				qg = 161526,	-- General Draven
				coord = { 50.1, 20.6, BASTION },
				groups = {
					objective(1, {	-- 0/1 Speak to Theotar
						provider = { "n", 161534 },	-- Theotar <The Mad Duke>
						coord = { 49.6, 30.2, BASTION },
					}),
					objective(2, {	-- 0/5 Anima Siphons destroyed
						provider = { "n", 161574 },	-- Concealed Anima Siphon
						coord = { 51.6, 17.8, BASTION },
					}),
					i(180938),	-- Dread Sentinel's Ebony Cloak
					i(180936),	-- Ebony Death Shroud Cloak
					i(180937),	-- Fearstalker's Ebony Cloak
					i(180934),	-- Soulbreaker's Ebony Drape
				},
			}),
			q(59321, {	-- Sacred Covenant
				sourceQuest = 59315,	-- The Court of Harvesters
				qg = 164796,	-- Prince Renathal
				coord = { 50.9, 38.1, SINFALL_REACHES },
			}),
			q(63341, {	-- Sinfall Tactician
				description = [[~L.REQUIRES_RENOWN_8731B_DESCRIPTION]],
				sourceQuest = 63340,	-- Sinfall Veteran
				qg = 175772,	-- Rahel
				coord = { 54.0, 27.2, SINFALL_REACHES },
				timeline = { ADDED_9_0_2_LAUNCH, REMOVED_9_1_0 },
				-- TODO: Assumed SQ... double check by skipping to Renown 22
			}),
			q(64083, {	-- Sinfall Tactician #2
				description = [[~L.REQUIRES_RENOWN_76604_DESCRIPTION]],
				qg = 175772,	-- Rahel
				coord = { 54.0, 27.2, SINFALL_REACHES },
			}),
			q(63340, {	-- Sinfall Veteran
				description = [[~L.REQUIRES_RENOWN_286FB_DESCRIPTION]],
				-- sourceQuests = {  },	-- probably requires something between "our true purpose" and "ashes of the tower," unsure what unlocks the ability to pick up "return lost souls," which gives renown
				qg = 175772,	-- Rahel
				coord = { 54.1, 26.8, SINFALL_REACHES },
				timeline = { ADDED_9_0_2_LAUNCH, REMOVED_9_1_0 },
			}),
			q(64325, {	-- Sinfall Veteran #2
				description = [[~L.REQUIRES_RENOWN_B1AD9_DESCRIPTION]],
				qg = 175772,	-- Rahel
				coord = { 54.1, 26.8, SINFALL_REACHES },
			}),
			q(58382, {	-- Someone Worth Saving
				sourceQuest = 61077,	-- Confronting Sin
				qg = 165291,	-- The Accuser
				coord = { 55.8, 78.7, SINFALL_DEPTHS },
			}),
			q(62870, {	-- Souls for Sinfall
				sourceQuest = 62837,	-- Hopeful News
				qg = 164079,	-- Highlord Bolvar Fordragon
				coord = { 40.0, 68.3, ORIBOS },
				groups = {
					objective(1, {	-- 0/1 Soulkeeper Crystal
						provider = { "i", 180202 },	-- Soulkeeper Crystal
					}),
					i(180909),	-- Ebony Death Shroud Gloves
					i(180910),	-- Dread Sentinel's Ebony Grips
					i(180911),	-- Soulbreaker's Ebony Handwraps
					i(180912),	-- Fearstalker's Ebony Gauntlets
				},
			}),
			q(58421, {	-- Special Access
				sourceQuests = {
					58372,	-- Lead the Way
					58337,	-- Break Out
					58326,	-- Combing the Catacombs
				},
				qg = 160941,	-- The Curator <Harvester of Avarice>
				coord = { 72.7, 37.6, REVENDRETH },
				groups = {
					objective(1, {	-- 0/1 Daciana's Fangs
						provider = { "i", 174095 },	-- Daciana's Fangs
						coord = { 80.6, 40.0, REVENDRETH },
						cr = 160848,	-- Examiner Daciana
					}),
					objective(2, {	-- 0/1 Boian's Fangs
						provider = { "i", 174094 },	-- Boian's Fangs
						coord = { 79.8, 37.2, REVENDRETH },
						cr = 160847,	-- Examiner Boian
					}),
					objective(3, {	-- 0/1 Ionata's Fangs
						provider = { "i", 174093 },	-- Ionata's Fangs
						coord = { 77.4, 33.0, REVENDRETH },
						cr = 160849,	-- Examiner Ionata
					}),
				},
			}),
			q(57727, {	-- Stonevigil Unrest
				description = [[~L.REQUIRES_RENOWN_14D0A_DESCRIPTION]],
				sourceQuest = 58395,	-- Enough Vengeance For One Day
				qg = 158653,	-- Prince Renathal
				coord = { 51.8, 37.5, SINFALL_REACHES },
			}),
			q(58393, {	-- Strategic Executions
				sourceQuest = 58391,	-- Reconnaissance... for my, uh, Recovery
				qg = 161572,	-- Kael'thas Sunstrider
				coord = { 69.8, 59.9, REVENDRETH },
				groups = {
					objective(1, {	-- 0/1 Heftor slain
						provider = { "n", 161246 },	-- Heftor
						coord = { 77.0, 61.0, REVENDRETH },
					}),
					objective(2, {	-- 0/1 Stacka slain
						provider = { "n", 161257 },	-- Stacka
						coord = { 80.2, 64.4, REVENDRETH },
					}),
					objective(3, {	-- 0/1 Big Shiny slain
						provider = { "n", 161248 },	-- Big Shiny
						coord = { 80.8, 57.8, REVENDRETH },
					}),
				},
			}),
			q(62919, {	-- Strengthening the Bond
				sourceQuest = 62918,	-- Binding Power
				qg = 171979,	-- Nadjia the Mistblade
				coord = { 43.9, 17.9, SINFALL_REACHES },
				groups = appendGroups(CONDUIT_GROUP, {
					i(182962),	-- Catastrophic Origin
					i(182331),	-- Empowered Release
					i(183474),	-- Endless Thirst
					i(182777),	-- Hallowed Discernment
					i(182463),	-- Harrowing Punishment
					i(181774),	-- Imbued Reflections
					i(182288),	-- Impenetrable Gloom
					i(182685),	-- Increased Scrutiny
					i(183495),	-- Lashing Scars
					i(182348),	-- Lavish Harvest
					i(182130),	-- Shattered Perceptions
					i(181639),	-- Siphoned Malice
				}),
			}),
			q(57918, {	-- The Absolution of Souls
				description = BECOMES_AVAILABLE_AFTER_UNLOCKING_TIER_OF_THE_COMMAND_DESCRIPTION,
				altQuests = { 58093 },	-- Our Forgotten Purpose
				qg = 165291,	-- The Accuser
				coord = { 55.6, 76.6, SINFALL_DEPTHS },
				isBreadcrumb = true,
			}),
			q(59719, {	-- The Court
				sourceQuests = {
					59676,	-- Harvester of Desire
					59711,	-- Harvester of Envy
					59708,	-- Harvester of Wrath
				},
				qg = 165661,	-- Prince Renathal
				coord = { 41.0, 54.7, REVENDRETH },
				groups = {
					i(180929),	-- Dread Sentinel's Ebony Vambraces
					i(180931),	-- Ebony Death Shroud Bindings
					i(180930),	-- Fearstalker's Ebony Bracers
					i(180928),	-- Soulbreaker's Ebony Wraps
				},
			}),
			q(62857, {	-- The Court's Bounty
				sourceQuest = 62856,	-- Building Your Renown
				qg = 175772,	-- Rahel
				coord = { 54.0, 27.2, SINFALL_REACHES },
			}),
			q(59315, {	-- The Court of Harvesters
				sourceQuest = 59314,	-- Sinfall
				qg = 164742,	-- Prince Renathal
				coord = { 25.4, 56.1, SINFALL_REACHES },
			}),
			q(58842, {	-- The Curator
				sourceQuest = 60935,	-- Medallion of Avarice
				qg = 158653,	-- Prince Renathal
				coord = { 51.7, 37.6, SINFALL_REACHES },
				groups = {
					objective(1, {	-- 0/1 Speak to the Curator
						provider = { "n", 160941 },	-- The Curator <Harvester of Avarice>
						coord = { 72.6, 37.6, REVENDRETH },
					}),
				},
			}),
			q(63033, {	-- The Highlord Calls
				sourceQuests = { 59324, 62921 },	-- Our True Purpose
				qg = 158653,	-- Prince Renathal
				coord = { 51.2, 37.8, SINFALL_REACHES },
			}),
			q(57881, {	-- The Key to Rebuilding
				sourceQuest = 57880,	-- An Estate Within the Old Gate
				qg = 159513,	-- Bogdan
				coord = { 60.4, 40.1, REVENDRETH },
				groups = {
					objective(1, {	-- 0/1 Ornate Key
						provider = { "i", 173180 },	-- Ornate Key
						crs = {
							159727,	-- Redelav Steward
							159729,	-- Redelav Attendant
							159730,	-- Redelav Footman
							159766,	-- Redelav Merchant
						},
					}),
				},
			}),
			q(58383, {	-- The Many Sins of Kael'thas Sunstrider
				sourceQuest = 58382,	-- Someone Worth Saving
				qg = 161158,	-- The Accuser
				coord = { 46.4, 32.3, SINFALL_DEPTHS },
			}),
			q(58407, {	-- The Medallion of Dominion
				sourceQuest = 58406,	-- Mirror to Maldraxxus
				qg = 170543,	-- General Draven
				coord = { 27.4, 40.3, REVENDRETH },
				maps = { 1689 },	-- Exoramas (Venthyr Renown 22 Scenario)
				groups = appendGroups(LFR_WEAPON_GROUP, { i(180948) }),	-- Battle Gargon Vrednic (MOUNT!)
			}),
			q(59233, {	-- The Prince's New Crown
				sourceQuest = 60996,	-- Face Your Fears
				qg = 171175,	-- General Draven
				coord = { 21.0, 22.8, BASTION },
				groups = {
					objective(1, {	-- 0/1 Speak to General Draven to leave
						provider = { "n", 171175 },	-- General Draven
						coord = { 21.0, 22.8, BASTION },
					}),
					objective(2, {	-- 0/1 Return to Sinfall
						provider = { "i", 180604 },	-- Crown of the Harvesters
					}),
					i(180905),	-- Dread Sentinel's Ebony Greatboots
					i(180908),	-- Ebony Death Shroud Boots
					i(180907),	-- Fearstalker's Ebony Sabatons
					i(180906),	-- Soulbreaker's Ebony Slippers
				},
			}),
			q(61492, {	-- The Princeguard
				description = [[~L.REQUIRES_RENOWN_015B8_DESCRIPTION]],
				sourceQuests = { 59324, 62921 },	-- Our True Purpose
				provider = { "n", 161977 },	-- General Draven
				coord = { 46.3, 15.7, SINFALL_REACHES },
				qi = 181516,	-- Stone-Laced Infused Ruby (QI!)
				groups = {
					objective(1, {	-- 0/1 Chelra the Bladewall revived
						provider = { "n", 172522 },	-- Chelra the Bladewall <Princeguard Commander>
					}),
					objective(2, {	-- 0/10 Venthyr invaders slain
						providers = {
							{ "n", 161333 },	-- Darkwall Betrayer
							{ "n", 161345 },	-- Darkwall Demolisher
							{ "n", 161344 },	-- Darkwall Vandal
							{ "n", 161348 },	-- Darkwall Suppresser <Darkfall Betrayer's Pet>
						},
						coords = {
							{ 42.2, 50.0, REVENDRETH },
							{ 42.4, 50.4, REVENDRETH },
							{ 41.4, 50.4, REVENDRETH },
							{ 42.0, 49.2, REVENDRETH },
						},
					}),
				},
			}),
			q(58586, {	-- The Right Stuff
				sourceQuest = 58555,	-- A Tense Reunion
				qg = 160280,	-- Mikanikos
				coord = { 50.1, 20.6, BASTION },
				groups = {
					objective(1, {	-- 0/5 Purified Metal
						provider = { "i", 173880 },	-- Purified Metal
					}),
					objective(2, {	-- 0/8 Tainted Centurion Component
						provider = { "i", 174465 },	-- Tainted Centurion Component
						crs = {
							160355,	-- Converted Clawguard
							160356,	-- Praetorian Artificer
							160357,	-- Forsworn Punisher
							160426,	-- Converted Clawguard
							160427,	-- Praetorian Artificer
							160460,	-- Forsworn Punisher
							160877,	-- Forsworn Vanguard
							174467,	-- Converted Clawguard
						},
					}),
				},
			}),
			q(62904, {	-- The Souls Plight
				sourceQuest = 62903,	-- Into the Reservoir
				qg = 172605,	-- Foreman Flatfinger
				coord = { 54.9, 26.3, SINFALL_REACHES },
			}),
			q(57646, {	-- The Tithelord
				sourceQuest = 57729,	-- To the Estate
				qg = 167689,	-- Prince Renathal
				coord = { 71.9, 68.8, REVENDRETH },
				groups = {
					objective(1, {	-- 0/1 Medallion of Envy
						provider = { "i", 173976 },	-- Medallion of Envy
						coord = { 77.6, 70.2, REVENDRETH },
						cr = 158197,	-- The Tithelord <Harvester of Envy>
					}),
					i(180921),	-- Dread Sentinel's Ebony Spaulders
					i(180920),	-- Ebony Death Shroud Spaulders
					i(180923),	-- Fearstalker's Ebony Monnion
					i(180922),	-- Soulbreaker's Ebony Mantle
				},
			}),
			q(60673, {	-- The Traitor
				sourceQuest = 58421,	-- Special Access
				qg = 161298,	-- Nourman <The Doorman>
				coord = { 77.5, 39.2, REVENDRETH },
				groups = {
					objective(1, {	-- 0/1 Mateo's Mirror Shard
						provider = { "i", 174092 },	-- Mateo's Mirror Shard
						crs = {
							160850,	-- Sinkeeper Mateo
							169786,	-- Sinkeeper Mateo
						},
					}),
					i(180900),	-- Dread Sentinel's Ebony Headgear
					i(180915),	-- Ebony Death Shroud Hood
					i(180914),	-- Fearstalker's Ebony Helm
					i(180913),	-- Soulbreaker's Ebony Hood
				},
			}),
			q(58518, {	-- There's Always a Paper Trail
				sourceQuest = 58443,	-- Continued Care of Kael'thas
				qg = 161427,	-- Kael'thas Sunstrider
				maps = { REVENDRETH },
				groups = {
					objective(1, {	-- 0/1 Orders from the Tithelord
						provider = { "i", 174278 },	-- Orders from the Tithelord
						coord = { 51.0, 55.4, REVENDRETH },
						cr = 161511,	-- Lord Blackbale
					}),
				},
			}),
			q(60145, {	-- Third Talon Vartox
				sourceQuest = 57727,	-- Stonevigil Unrest
				qg = 167381,	-- Baroness Draka
				coord = { 56.3, 66.6, REVENDRETH },
				groups = {
					objective(1, {	-- 0/1 Third Talon Vartox slain
						provider = { "n", 158361 },	-- Third Talon Vartox <Fist of The Tithelord>
						coord = { 56.4, 69.0, REVENDRETH },
					}),
				},
			}),
			q(57729, {	-- To the Estate
				sourceQuest = 60183,	-- After Them!
				qg = 167620,	-- Prince Renathal
				coord = { 61.5, 69.6, REVENDRETH },
			}),
			q(58386, {	-- Use My Strengths
				sourceQuest = 58426,	-- In the Shadow of our Failures
				qg = 161261,	-- Kael'thas Sunstrider
				maps = { REVENDRETH },
			}),
			q(58325, {	-- Watcher Emil
				sourceQuest = 58842,	-- The Curator
				qgs = {
					160941,	-- The Curator <Harvester of Avarice> (initial provider)
					160942,	-- Forgotten Soul (if you abandon it, this is in the follow-up quest area)
				},
				coords = {
					{ 72.7, 37.6, REVENDRETH },	-- The Curator
					{ 66.0, 28.9, REVENDRETH },	-- Forgotten Soul
				},
				groups = {
					objective(2, {	-- 0/1 Guardsman Dorin found
						provider = { "n", 161386 },	-- Guardsman Dorin
						coord = { 65.0, 26.8, REVENDRETH },
					}),
					objective(3, {	-- 0/1 Watcher Emil found
						provider = { "n", 160956 },	-- Watcher Emil
						coord = { 72.6, 37.6, REVENDRETH },
					}),
				},
			}),
			q(58387, {	-- We Each Must Carry Our Own Sins
				sourceQuests = {
					58384,	-- Dredgers Left Behind
					58385,	-- Learning to Sacrifice
					58386,	-- Use My Strengths
				},
				qg = 161278,	-- The Accuser
				coord = { 43.8, 51.4, REVENDRETH },
				groups = { i(180941) },	-- Kael's Dark Sinstone Chain
			}),
			q(61334, {	-- Return Lost Souls (5)
				-- sourceQuests = {  },	-- TODO
				qg = 164738,	-- Tenaval
				coord = { 45.3, 28.5, SINFALL_REACHES },
				timeline = { ADDED_9_0_2_LAUNCH, REMOVED_9_1_5 },
				isWeekly = true,
				groups = {
					objective(1, {	-- 0/5 Rescue Souls from the Maw
						providers = {
							{ "n", 174440 },	-- Astarii Starseeker
							{ "n", 174457 },	-- Denalan
							{ "n", 174466 },	-- Ilthalaine
							{ "n", 174474 },	-- Lost Soul
							{ "n", 174456 },	-- Jandria
							{ "n", 174465 },	-- Ferryn
							{ "n", 174469 },	-- Anaris Windwood
							{ "n", 174476 },	-- Lost Soul
						},
					}),
				},
			}),
			q(62867, {	-- Return Lost Souls (10)
				description = [[~L.REQUIRES_RENOWN_FF115_DESCRIPTION]],
				-- sourceQuests = {  },	-- TODO
				qg = 164738,	-- Tenaval
				coord = { 45.3, 28.5, SINFALL_REACHES },
				timeline = { ADDED_9_0_2_LAUNCH, REMOVED_9_1_5 },
				isWeekly = true,
				groups = {
					objective(1, {	-- 0/10 Rescue Souls from the Maw
						providers = {
							{ "n", 174440 },	-- Astarii Starseeker
							{ "n", 174457 },	-- Denalan
							{ "n", 174466 },	-- Ilthalaine
							{ "n", 174474 },	-- Lost Soul
							{ "n", 174456 },	-- Jandria
							{ "n", 174465 },	-- Ferryn
							{ "n", 174469 },	-- Anaris Windwood
							{ "n", 174476 },	-- Lost Soul
						},
					}),
				},
			}),
			q(62868, {	-- Return Lost Souls (15)
				description = [[~L.REQUIRES_RENOWN_74695_DESCRIPTION]],
				-- sourceQuests = {  },	-- TODO
				qg = 164738,	-- Tenaval
				coord = { 45.3, 28.5, SINFALL_REACHES },
				timeline = { ADDED_9_0_2_LAUNCH, REMOVED_9_1_5 },
				isWeekly = true,
				groups = {
					objective(1, {	-- 0/15 Rescue Souls from the Maw
						providers = {
							{ "n", 174440 },	-- Astarii Starseeker
							{ "n", 174457 },	-- Denalan
							{ "n", 174466 },	-- Ilthalaine
							{ "n", 174474 },	-- Lost Soul
							{ "n", 174456 },	-- Jandria
							{ "n", 174465 },	-- Ferryn
							{ "n", 174469 },	-- Anaris Windwood
							{ "n", 174476 },	-- Lost Soul
						},
					}),
				},
			}),
			q(62869, {	-- Return Lost Souls (20)
				description = [[~L.REQUIRES_RENOWN_A7C4B_DESCRIPTION]],
				-- sourceQuests = {  },	-- TODO
				qg = 164738,	-- Tenaval
				coord = { 45.3, 28.5, SINFALL_REACHES },
				isWeekly = true,
				groups = {
					objective(1, {	-- 0/20 Rescue Souls from the Maw
						providers = {
							{ "n", 174440 },	-- Astarii Starseeker
							{ "n", 174457 },	-- Denalan
							{ "n", 174466 },	-- Ilthalaine
							{ "n", 174474 },	-- Lost Soul
							{ "n", 174456 },	-- Jandria
							{ "n", 174465 },	-- Ferryn
							{ "n", 174469 },	-- Anaris Windwood
							{ "n", 174476 },	-- Lost Soul
						},
					}),
				},
			}),
			q(65105, {	-- Return More Lost Souls
				sourceQuest = 62869,	-- Return Lost Souls (20)
				qg = 164738,	-- Tenaval
				coord = { 45.3, 28.5, SINFALL_REACHES },
				timeline = { ADDED_9_1_5 },
				repeatable = true,
				groups = {
					objective(1, {	-- 0/20 Rescue Souls from the Maw
						providers = {
							{ "n", 174440 },	-- Astarii Starseeker
							{ "n", 174457 },	-- Denalan
							{ "n", 174466 },	-- Ilthalaine
							{ "n", 174474 },	-- Lost Soul
							{ "n", 174456 },	-- Jandria
							{ "n", 174465 },	-- Ferryn
							{ "n", 174469 },	-- Anaris Windwood
							{ "n", 174476 },	-- Lost Soul
						},
					}),
				},
			}),
		}),
	}),
})));

for _,g in ipairs({CONDUIT_GROUP,LFR_WEAPON_GROUP}) do
	for	_,t in ipairs(g) do
		t.customCollect = nil;
	end
end

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.SL, {
	n(VENTHYR, bubbleDown({ customCollect = "SL_COV_VEN" }, {
		q(62699),	-- triggered when turning in #62691, "A Calling in Revendreth"
		q(62924),	-- triggered when turning in #62691, "A Calling in Revendreth"
		q(63001),	-- triggers when choosing to skip the Venthyr sanctum intro quests
		q(63023),	-- triggers when choosing to skip the Venthyr sanctum intro quests
		q(59316),	-- turning in quest #62918, "Binding Power"
		q(59317),	-- triggered when turning in #62919, "Strengthening the Bond"
		q(62749),	-- triggered when turning in #62921, "Our True Purpose"
		q(61546),	-- when looting 'Almost Empty Amontillado Cask' (181781) while on quest 'Crypt Crashers' (58428)
		q(58059),	-- when choosing House Briarbane while on "Enacting Immediate Justice"
		q(58061),	-- when choosing House Primrose while on "Enacting Immediate Justice"
		q(58063),	-- when choosing House Darkvein while on "Enacting Immediate Justice"
		q(58064),	-- when choosing House Sourwine while on "Enacting Immediate Justice"
		q(58065),	-- when choosing House Duskmire while on "Enacting Immediate Justice"
		q(58066),	-- when choosing House Sinfang while on "Enacting Immediate Justice"
	})),
}));
