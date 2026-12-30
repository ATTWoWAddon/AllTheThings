-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local CAN_BE_KILLED_AND_LOOTED_BY_ANY_COVENANT_9C585_DESCRIPTION = createLocalizationString({
	readable = "Can be killed and looted by any Covenant, but a member of the Venthyr Covenant must cha...",
	constant = "CAN_BE_KILLED_AND_LOOTED_BY_ANY_COVENANT_9C585_DESCRIPTION",
	export = true,
	text = {
		en = "Can be killed and looted by any Covenant, but a member of the |cFFfe040fVenthyr Covenant|r must channel anima to Wanecrypt Hill to summon it. Find a Dredhollow Bolt and give it to Wingsmash.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "任何盟约的玩家都可以击杀并拾取，但必须有一名|cFFfe040f温西尔盟约|r的成员向凋零墓丘引导心能才能召唤它。找到一支惧林弩箭并交给翼碎。",
		-- TODO: tw = "",
	},
});
local THIS_QUEST_IS_OFFERED_IN_ORDER_TO_MAKE_DESCRIPTION = createLocalizationString({
	readable = "This quest is offered in order to make Harika attackable. Seek out a Dredhollow Bolt in...",
	constant = "THIS_QUEST_IS_OFFERED_IN_ORDER_TO_MAKE_DESCRIPTION",
	export = true,
	text = {
		en = "This quest is offered in order to make Harika attackable.\n\nSeek out a Dredhollow Bolt in Dredhollow north-east from here.\nAfter completing the quest, talk to Wingsmash and tell him to Smash.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "此任务是为了让哈莉卡可以被攻击而提供的。\n\n去此地向东北方向的惧林寻找一支惧林弩箭。\n完成任务后，与翼碎交谈并告诉他“砸碎”。",
		-- TODO: tw = "",
	},
});
local CAN_BE_KILLED_AND_LOOTED_BY_ANY_COVENANT_948A1_DESCRIPTION = createLocalizationString({
	readable = "Can be killed and looted by any Covenant, but a member of the Venthyr Covenant must cha...",
	constant = "CAN_BE_KILLED_AND_LOOTED_BY_ANY_COVENANT_948A1_DESCRIPTION",
	export = true,
	text = {
		en = "Can be killed and looted by any Covenant, but a member of the |cFFfe040fVenthyr Covenant|r must channel anima to Dominance Keep and click on |cFFFFFFFFMadalav's Hammer|r to summon the rare.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "任何盟约的玩家都可以击杀并拾取，但必须有一名|cFFfe040f温西尔盟约|r的成员向统御要塞引导心能，并点击|cFFFFFFFF玛达拉夫之锤|r才能召唤该稀有怪物。",
		-- TODO: tw = "",
	},
});
local PART_OF_THE_GREATER_GREEDSTONE_TREASURE_REQUIRES_FOCUSING_DESCRIPTION = createLocalizationString({
	readable = "Part of the Greater Greedstone treasure. Requires focusing the Anima Conductor at Crypt...",
	constant = "PART_OF_THE_GREATER_GREEDSTONE_TREASURE_REQUIRES_FOCUSING_DESCRIPTION",
	export = true,
	text = {
		en = "Part of the Greater Greedstone treasure. Requires focusing the Anima Conductor at Crypt of the Forgotten.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "属于大贪婪石宝藏的一部分。需要将心能导流器聚焦到遗忘者地穴。",
		-- TODO: tw = "",
	},
});

local GRATEFUL_CURRENCY = currency(GRATEFUL);
local SHRIEKERS_VOICEBOX = i(180713);
local DREDBATSKIN_JERKIN = i(183720);
local FORGEMASTERS_MANYFOLD_RAPIER = i(180489);
local HARIKA_THE_HORRID = n(165290, {	-- Harika the Horrid
	description = CAN_BE_KILLED_AND_LOOTED_BY_ANY_COVENANT_9C585_DESCRIPTION,
	questID = 59612,
	isDaily = true,
	coord = { 45.8, 79.0, REVENDRETH },
	groups = {
		q(59607, {	-- Takin' Down the Beast
			description = THIS_QUEST_IS_OFFERED_IN_ORDER_TO_MAKE_DESCRIPTION,
			provider = { "n", 165327 },	-- Wingsmash
			coord = { 46.30, 77.7, REVENDRETH },
			repeatable = true,
			groups = {
				objective(1, {	-- 0/1 Dredhollow Bolt
					cost = {{ "i", 176397, 1 }},	-- Dredhollow Bolt
				}),
			},
		}),
		o(348676, {	-- Ballista Bolt
			coords = {
				{ 42.6, 73.3, REVENDRETH },
				{ 42.2, 73.6, REVENDRETH },
				{ 41.5, 74.8, REVENDRETH },
				{ 40.9, 73.8, REVENDRETH },
				{ 42.0, 77.4, REVENDRETH },
				{ 43.5, 76.0, REVENDRETH },
				{ 43.2, 77.7, REVENDRETH },
				{ 43.3, 78.4, REVENDRETH },
				{ 42.2, 80.6, REVENDRETH },
			},
			groups = { i(176397) },	-- Dredhollow Bolt (QI!)
		}),
		SHRIEKERS_VOICEBOX,
		i(180461),	-- Horrid Dredwing (MOUNT!)
		DREDBATSKIN_JERKIN,
	},
});
local FORGEMASTER_MADALAV = n(159496, {	-- Forgemaster Madalav
	description = CAN_BE_KILLED_AND_LOOTED_BY_ANY_COVENANT_948A1_DESCRIPTION,
	questID = 61618,
	isDaily = true,
	coord = { 32.6, 14.7, REVENDRETH },	-- Madalav's Hammer
	groups = {
		FORGEMASTERS_MANYFOLD_RAPIER,
		i(180939),	-- Mantle of the Forgemaster's Dark Blades
	},
});

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.SL, bubbleDown({ customCollect = "SL_COV_VEN" }, {
	n(VENTHYR, {
		n(SANCTUM_UPGRADES, {
			icon = 3641397,
			groups = {
				n(ANIMA_CONDUCTOR, {
					icon = 3854016,
					groups = sharedData({ icon = 3854016 }, {
						n(REWARDS, {
							groups = {
								currency(GRATEFUL, {
									customCollect = IGNORED_VALUE,
									description = [[~L.GRATEFUL_OFFERINGS_CAN_BE_COLLECTED_ONCE_YOU_HAVE_DESCRIPTION]],
								}),
							},
						}),
						n(TIER_ONE, {
							n(QUESTS, {
								q(63066, {	-- Sanctum Upgrade: Anima Conductor
									provider = { "n", 172605 },	-- Foreman Flatfinger
									coord = { 55.4, 27.0, SINFALL_REACHES },
									groups = {
										objective(1, {	-- 0/1 Anima Conductor activated
											provider = { "o", 364984 },	-- Scroll of Dark Empowerment
											coord = { 51.1, 51.9, SINFALL_DEPTHS },
										}),
									},
								}),
								q(60721, {	-- The Anima Must Flow
									sourceQuests = { 63066 },	-- Sanctum Upgrade: Anima Conductor
									provider = { "n", 164739 },	-- Devahia
									coord = { 48.3, 56.3, SINFALL_DEPTHS },
								}),
							}),
							n(RARES, {
								HARIKA_THE_HORRID,
							}),
							n(TREASURES, {
								o(356757, {	-- Greed's Desire
									description = PART_OF_THE_GREATER_GREEDSTONE_TREASURE_REQUIRES_FOCUSING_DESCRIPTION,
									questID = 61646,
									isDaily = true,
									coord = { 71.9, 34.5, REVENDRETH },
								}),
								o(354211, {	-- Greed's Reward
									description = PART_OF_THE_GREATER_GREEDSTONE_TREASURE_REQUIRES_FOCUSING_DESCRIPTION,
									questID = 61045,
									isDaily = true,
									coord = { 46.0, 29.1, REVENDRETH },
									groups = {
										i(182768, {	-- The Enchanted Dragon
											i(182766),	-- Golden Egg
										}),
									},
								}),
							}),
						}),
						n(TIER_TWO, {
							n(QUESTS, sharedData({ isDaily = true }, {
								q(61735, {	-- Awaken Our Allies
									-- sourceQuests = { ? },	--
									provider = { "n", 173038 },	-- John the Reanimator
									coord = { 71.5, 76.3, REVENDRETH },
									qi = 182291,	-- Anima Cage (PQI!)
									groups = {
										objective(1, {	-- 0/15 Stoneborn Allies awakened
											provider = { "n", 173137 },	-- Stoneborn Ally
										}),
									},
								}),
								q(61733, {	-- Big Bag of Creepers
									-- sourceQuests = { ? },	--
									provider = { "n", 173127 },	-- Thinman
									coord = { 71.4, 74.4, REVENDRETH },
									groups = {
										objective(1, {	-- 0/20 Mire Creepers collected
											provider = { "n", 173493 },	-- Mire Creeper
										}),
										objective(2, {	-- 0/1 Mire Creeper
											provider = { "i", 182583 },	-- Mire Creeper
										}),
									},
								}),
								q(61734, {	-- Census of Sins
									provider = { "n", 173532 },	-- Lady Sinrender
									coord = { 72.2, 75.8, REVENDRETH },
									groups = {
										objective(1, {	-- 0/1 Lost Sinstones inspected
											providers = {
												{ "o", 357517 },	-- Tazerath of Seven Seas of Sand
												{ "o", 357594 },	-- Faedra Ambershade
												{ "o", 357524 },	-- Archetus the Mad Designer
												{ "o", 357587 },	-- Shan Bu
												{ "o", 357593 },	-- Prophet Kheva
												{ "o", 357591 },	-- Devin
												{ "o", 357595 },	-- General Dugall
												{ "o", 357523 },	-- Kil'brek the Consumer
												{ "o", 357589 },	-- Irmaat
												{ "o", 357518 },	-- Sentinel Shal'raven
												{ "o", 357522 },	-- High Priestess Navi DeRolan
												{ "o", 357592 },	-- Janus the Dragonslayer
												{ "o", 357590 },	-- Dresh-Khevan
												{ "o", 357596 },	-- Nal Fizzletongue
												{ "o", 357598 },	-- Theolen Krastinov
												{ "o", 357597 },	-- Sharth Voldoun
											},
											coords = {
												{ 70.1, 70.1, REVENDRETH },
												{ 66.5, 30.9, REVENDRETH },
												{ 71.7, 61.1, REVENDRETH },
												{ 55.1, 35.9, REVENDRETH },
												{ 69.6, 53.4, REVENDRETH },
												{ 71.4, 36.2, REVENDRETH },
												{ 78.4, 36.3, REVENDRETH },
												{ 56.3, 71.2, REVENDRETH },
											},
										}),
									},
								}),
								q(61707, {	-- Crumbled Reality
									provider = { "n", 173036 },	-- Thickman
									coord = { 71.3, 74.5, REVENDRETH },
									groups = {
										i(182158),	-- Infused Rubble (QI!)
									},
								}),
								q(61846, {	-- Edict of Doom: Dredbats
									-- sourceQuests = { ? },	--
									provider = { "n", 173251 },	-- Edict of Doom: Dredbats
									coord = { 71.6, 76.9, REVENDRETH },
									groups = {
										objective(1, {	-- 0/25 Dredbats slain
											providers = {
												{ "n", 156077 },	-- Fiendish Terrorwing
												{ "n", 157828 },	-- Ruinous Dredbat
												{ "n", 159079 },	-- Fanged Dredbat
												{ "n", 161206 },	-- Fanged Dredbat
												{ "n", 165290 },	-- Harika the Horrid
												{ "n", 168725 },	-- Lurking Teether
												{ "n", 156395 },	-- Starving Dredbat
												{ "n", 158976 },	-- Shrieking Evedweller
												{ "n", 159080 },	-- Fangling
												{ "n", 161207 },	-- Fangling
												{ "n", 168338 },	-- Lurking Dredbat
												{ "n", 169154 },	-- Famished Fangling
											},
										}),
									},
								}),
								q(61848, {	-- Edict of Doom: Sinstone Golems
									-- sourceQuests = { ? },	--
									provider = { "n", 173629 },	-- Edict of Doom: Sinstone Golems
									coord = { 71.6, 76.8, REVENDRETH },
									groups = {
										objective(1, {	-- 0/4 Sinstone golems destroyed
											providers = {
												{ "n", 159233 },	-- Sinstone Construct
												{ "n", 162658 },	-- Dark Cathedral
												{ "n", 164557 },	-- Shard of Halkias
												{ "n", 169763 },	-- Sinstone Glutton
												{ "n", 160716 },	-- Sinstone Rampager
												{ "n", 162659 },	-- Overgrown Stonewalker
												{ "n", 165408 },	-- Halkias <The Sin-Stained Goliath>
												{ "n", 170434 },	-- Amalgamation of Sin
												{ "n", 162481 },	-- Sinstone Hoarder
												{ "n", 162660 },	-- Sinstone Crusher
												{ "n", 165706 },	-- Aggregate of Doom
												{ "n", 171705 },	-- Court Crusher
											},
										}),
									},
								}),
								q(61845, {	-- Edict of Doom: Devourers
									-- sourceQuests = { ? },	--
									provider = { "n", 173247 },	-- Edict of Doom: Devourers
									coord = { 71.6, 76.8, REVENDRETH },
									groups = {
										objective(1, {	-- 0/20 Devourers slain
											providers = {
												{ "n", 155589 },	-- Dread Gorger
												{ "n", 157869 },	-- Charthox
												{ "n", 160421 },	-- Devourer Mite
												{ "n", 160811 },	-- Encroaching Mite
												{ "n", 165206 },	-- Endlurker
												{ "n", 166521 },	-- Famu the Infinite
												{ "n", 171735 },	-- Uninvited Scavenger
												{ "n", 172812 },	-- Animus Mite
												{ "n", 156061 },	-- Devourer Mite
												{ "n", 157892 },	-- Ravaging Devourer
												{ "n", 160436 },	-- Shackled Gorger
												{ "n", 160812 },	-- Encroaching Mite
											},
										}),
									},
								}),
								q(61732, {	-- Old Habits Never Die
									provider = { "n", 173042 },	-- Second Talon Shenraa
									coord = { 72.3, 76.0, REVENDRETH },
									groups = {
										objective(1, {	-- 0/10 Hoarded Anima Cage pillaged
											provider = { "o", 357344 },	-- Hoarded Anima Cage
											coord = { 66.6, 51.7, REVENDRETH },
										}),
									},
								}),
								q(61847, {	-- Overdue Purging
									provider = { "n", 173087 },	-- Ironwing Fraado
									coord = { 71.4, 76.3, REVENDRETH },
									groups = {
										objective(1, {	-- 0/30 Manifestations destroyed
											providers = {
												{ "n", 159616 },	-- Burden of Pride
												{ "n", 160477 },	-- Manifestation of Rage
												{ "n", 161114 },	-- Expunged Arrogance
												{ "n", 165176 },	-- Prideful Leecher
												{ "n", 169502 },	-- Manifestation of Fatigue
												{ "n", 172818 },	-- Manifestation of Envy
												{ "n", 160195 },	-- Burden of Pride
												{ "n", 160521 },	-- Manifestation of Envy
												{ "n", 163675 },	-- Burden of Pride
												{ "n", 166685 },	-- Manifestation of Greed
												{ "n", 169981 },	-- Manifestation of Dread
												{ "n", 172820 },	-- Manifestation of Pride
											},
										}),
									},
								}),
								q(61849, {	-- Take the Bite Out of 'Em
									provider = { "n", 173630 },	-- Partially-eaten Iger
									coord = { 71.2, 74.4, REVENDRETH },
									groups = {
										objective(1, {	-- 0/40 Venthyr Fang
											providers = {
												{ "i", 182692 },	-- Venthyr Fang
												{ "o", 334362 },	-- Anima Collector
												{ "o", 357593 },	-- Prophet Kheva
											},
											coords = {
												{ 75.6, 68.9, REVENDRETH },
												{ 69.6, 53.4, REVENDRETH },
											},
										}),
									},
								}),
							})),
							n(WORLD_QUESTS, {
								q(60601, {	-- Darkwing Drills
									isWorldQuest = true,
									groups = {
										objective(2, {	-- 0/100% Training progress
											providers = {
												{ "n", 169362 },	-- Stone Fiend
												{ "n", 169364 },	-- Ardent Loyalist
												{ "n", 169365 },	-- Venerable Denizen
												{ "n", 169367 },	-- Conscripted Vassal
												{ "n", 169368 },	-- Stone Legion Lookout
												{ "n", 169369 },	-- Stone Legion Warden
												{ "n", 169370 },	-- Merciless Tormentor
												{ "n", 169371 },	-- Stone Legion Destroyer
												{ "n", 169372 },	-- Stone Legion Commander
											},
										}),
									},
								}),
							}),
						}),
						n(TIER_THREE, {
							n(RARES, {
								FORGEMASTER_MADALAV,
							}),
						}),
					}),
				}),
			},
		}),
	}),
})));

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.SL, {
	n(VENTHYR, bubbleDown({ customCollect = "SL_COV_VEN" }, {
		n(SANCTUM_UPGRADES, {
			n(ANIMA_CONDUCTOR, {
				n(WORLD_QUESTS, {
					q(60607),	-- triggered when completing #60601, "Darkwing Drills," Anima Conductor Rank 2 WQ (as assassin)	— incremental power/ability boosts each time you complete the WQ
					q(60610),	-- triggered when completing #60601, "Darkwing Drills," Anima Conductor Rank 2 WQ (as assassin)
					q(60612),	-- triggered when completing #60601, "Darkwing Drills," Anima Conductor rank 2 WQ (as assassin)
					q(60636),	-- triggered when completing #60601, "Darkwing Drills," Anima Conductor rank 2 WQ (as assassin)
					q(60608),	-- triggered when completing #60601, "Darkwing Drills," Anima Conductor Rank 2 WQ (as aggressor)
					q(60611),	-- triggered when completing #60601, "Darkwing Drills," Anima Conductor Rank 2 WQ (as aggressor)
					q(60613),	-- triggered when completing #60601, "Darkwing Drills," Anima Conductor Rank 2 WQ (as aggressor)
					q(62460),	-- triggered when completing #60601, "Darkwing Drills," Anima Conductor Rank 2 WQ (as aggressor)
				}),
				q(61587),	-- Channeling Anima Conduit to Wanecrypt Hill - 1st time
				q(60304),	-- Channeling Anima Conduit to Crypt of the Forgotten
				q(60299),	-- Channeling Anima Conduit to Pridefall Hamlet
				q(60305),	-- Channeling Anima Conduit to Court of the Harvesters
				q(60301),	-- channeling anima to The Shrouded Asylum for the first time
				q(60302),	-- channeling anima to Dominance Keep for the first time
				q(61224),	-- "Ashen Urn" buff from Anima Conductor
				q(61197),	-- "Mobile Mirror Set" buff from Anima Conductor
				q(61210),	-- "Thirst for Anima" buff from Anima Conductor
			}),
		}),
	})),
}));

for _,t in ipairs({HARIKA_THE_HORRID,FORGEMASTER_MADALAV,GRATEFUL_CURRENCY,SHRIEKERS_VOICEBOX,DREDBATSKIN_JERKIN,FORGEMASTERS_MANYFOLD_RAPIER}) do
	t.customCollect = nil;
end
