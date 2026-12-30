---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local GETS_SOMETIMES_REWARDED_AS_BONUS_LOOT_UPON_COMPLETING_DESCRIPTION = createLocalizationString({
	readable = "Gets sometimes rewarded as bonus loot upon completing the Quest.",
	constant = "GETS_SOMETIMES_REWARDED_AS_BONUS_LOOT_UPON_COMPLETING_DESCRIPTION",
	export = true,
	text = {
		en = "Gets sometimes rewarded as bonus loot upon completing the Quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "完成任务时，有时会作为额外战利品奖励。",
		-- TODO: tw = "",
	},
});

maproot(DRAGON_ISLES, ZARALEK_CAVERN, {
	timeline = { ADDED_10_1_0 },
	groups = {
		n(WORLD_QUESTS, {
			sourceQuests = {
				71232,	-- Renown of the Dragon Isles
				DF_ACCOUNT_CAMPAIGN_QUEST,
				75145,	-- In the Wake of the Ashes
			},
			groups = {
				n(QUESTS, sharedData({
					isWorldQuest = true,
				}, {
					q(73221, {	-- A Clear State of Mind
						coord = { 51.9, 59.6, ZARALEK_CAVERN },
						qi = 202714,	-- M.U.S.T (PQI!)
						groups = {
							objective(1, {	-- 0/8 Refti cleansed
								provider = { "n", 200993 },	-- Refti Kill Token
							}),
						},
					}),
					q(75060, {	-- A Veritable Dumping Ground
						coord = { 51.3, 24.4, ZARALEK_CAVERN },
					}),
					q(75343, {	-- All That Glitter
						coord = { 58.1, 73.5, ZARALEK_CAVERN },
						groups = {
							i(205688, {	-- Glutinous Glitterscale Glob (TOY!)
								description = GETS_SOMETIMES_REWARDED_AS_BONUS_LOOT_UPON_COMPLETING_DESCRIPTION,
							}),
						},
					}),
					petbattle(q(75750, {	-- Are They Not Beautiful?
						coord = { 38.6, 50.2, ZARALEK_CAVERN },
					})),
					q(75063, {	-- Ambergrease
						coord = { 50.4, 74.1, ZARALEK_CAVERN },
						groups = {
							objective(2, {	-- 0/1 Rosy slain
								provider = { "n", 203080 },	-- Rosy
								coord = { 44.2, 76.8, ZARALEK_CAVERN },
							}),
							objective(3, {	-- 0/1 Slimes slain
								provider = { "n", 203081 },	-- Slimes
								coord = { 44.2, 77.0, ZARALEK_CAVERN },
							}),
							objective(4, {	-- 0/1 Gregg slain
								provider = { "n", 203082 },	-- Gregg
								coord = { 44.2, 77.0, ZARALEK_CAVERN },
							}),
							objective(5, {	-- 0/5 Snail Fed Until Their Energy Is Full
								provider = { "n", 203260 },	-- Hungry Rock Snail
							}),
							objective(6, {	-- 0/5 Ambergrease Collected
								provider = { "n", 203035 },	-- Ambergrease
							}),
						},
					}),
					pvp(q(75162, {	-- Conjuring Elements
						coord = { 54.2, 39.6, ZARALEK_CAVERN },
						groups = {
							i(204473),	-- Element Siphoner
							ach(17852, {	-- Elemental Conjuror
								crit(59313),	-- Emerald Infusion
								crit(59314),	-- Crimson Infusion
								crit(59315),	-- Primordial Infusion
								crit(59317),	-- Prismatic Infusion
								crit(59318),	-- Stone Infusion
								crit(59316),	-- Temporal Infusion
							}),
						},
					})),
					q(75030, {	-- Crystal Catastrophe!
						coord = { 59.0, 45.6, ZARALEK_CAVERN },
					}),
					q(75344, {	-- Crystal Cracker
						coord = { 58.3, 62.3, ZARALEK_CAVERN },
						groups = {
							objective(1, {	-- 0/4 Crystalline Walker slain
								provider = { "n", 201063 },	-- Crystalline Walker
								coord = { 56.6, 65.6, ZARALEK_CAVERN },
							}),
						},
					}),
					q(75062, {	-- Crystalline Conundrum
						coord = { 56.9, 63.7, ZARALEK_CAVERN },
					}),
					q(75661, {	-- Curative Crystalline Collection
						coord = { 39.5, 74.3, ZARALEK_CAVERN },
						groups = {
							objective(1, {	-- 0/10 Viridian Heartcrystal
								provider = { "i", 203012 },	-- Viridian Heartcrystal
								crs = {
									200319,	-- Viridian Colossus
									200320,	-- Viridian Nugget
									200321,	-- Viridian Rager
									201029,	-- Viridian King
								},
							}),
						},
					}),
					q(75346, {	-- Data Gathering
						coord = { 60.5, 69.4, ZARALEK_CAVERN },
					}),
					q(75200, {	-- Deepflayer Slayer
						coord = { 60.8, 39.6, ZARALEK_CAVERN },
						groups = {
							objective(1, {	-- 0/15 Deepflayers slain
								providers = {
									{ "n", 199809 },	-- Swooping Flayer
									{ "n", 200113 },	-- Scavenging Flayer
									{ "n", 203384 },	-- Scavenging Slicer
								},
								coords = {
									{ 60.2, 42.6, ZARALEK_CAVERN },
									{ 62.4, 41.8, ZARALEK_CAVERN },
									{ 58.2, 37.8, ZARALEK_CAVERN },
								},
							}),
						},
					}),
					q(74292, {	-- Deephollow Mysteries
						coord = { 60.9, 53.8, ZARALEK_CAVERN },
						groups = {
							objective(1, {	-- 0/1 Use Arcane Magnetbubble to breathe underwater
								provider = { "n", 202850 },	-- Arcane Magnetbubble
							}),
							objective(2, {	-- 0/15 Strange Artifact
								provider = { "i", 204326 },	-- Strange Artifact
							}),
							i(203391),	-- Dented Dwarven Pocketwatch (QI!)
							i(205797),	-- Filthy Bundle (QI!)
							i(203388),	-- Gunky Insignia (QI!)
							i(203387),	-- Oddly Familiar Training Weapon (QI!)
							i(203392),	-- Old Mirror Shard (QI!)
							i(204329),	-- Petrified Spider Leg (QI!)
							i(203389),	-- Shiny Rock (QI!)
						},
					}),
					petbattle(q(75834, {	-- Delver Mardei
						coord = { 65.6, 49.0, ZARALEK_CAVERN },
					})),
					petbattle(q(75835, {	-- Do You Even Train?
						coord = { 45.7, 81.5, ZARALEK_CAVERN },
					})),
					q(75660, {	-- Ending Their Watch
						coord = { 40.4, 68.9, ZARALEK_CAVERN },
						groups = {
							objective(2, {	-- 0/6 Enraged Watcher slain
								provider = { "n", 200407 },	-- Enraged Watcher
								coord = { 51.4, 86.0, ZARALEK_CAVERN },
							}),
						},
					}),
					q(74992, {	-- Fire Resistance Gear
						coord = { 34.0, 41.2, ZARALEK_CAVERN },
						groups = {
							objective(2, {	-- 0/8 Corehound Hide
								provider = { "i", 204314 },	-- Corehound Hide
								crs = {
									199823,	-- Smoldering Hound
									201906,	-- Igniting Pup
								},
							}),
							objective(3, {	-- 0/1 Zaqali Bone Needle
								provider = { "i", 204315 },	-- Zaqali Bone Needle
								coord = { 32.9, 42.2, ZARALEK_CAVERN },
								crs = {
									199971,	-- Zaqali Ritualist
									199972,	-- Zaqali Preserver
								},
							}),
						},
					}),
					q(74945, {	-- Guanite Gambit
						coord = { 49.5, 42.8, ZARALEK_CAVERN },
						groups = {
							objective(1, {	-- 0/24 Guanite
								providers = {
									{ "i", 204265 },	-- Guanite
									{ "o", 388721 },	-- Guanite
									{ "o", 388812 },	-- Guanite
								},
								coords = {
									{ 49.4, 41.9, ZARALEK_CAVERN },
									{ 48.3, 38.9, ZARALEK_CAVERN },
								},
								cr = 202785,	-- Nesting Shalewing
							}),
						},
					}),
					q(74988, {	-- If You Can't Take the Heat
						coord = { 34.2, 42.0, ZARALEK_CAVERN },
						groups = {
							i(204344),	-- Conductive Lodestone (QI!)
						},
					}),
					q(74985, {	-- Like Moths to a Flame
						coord = { 49.1, 50.1, ZARALEK_CAVERN },
						groups = {
							objective(1, {	-- 0/12 Lightbound Swarmer slain
								provider = { "n", 202841 },	-- Lightbound Swarmer
								coord = { 47.6, 49.2, ZARALEK_CAVERN },
							}),
						},
					}),
					q(75350, {	-- Niffen Nabber
						coord = { 59.2, 73.4, ZARALEK_CAVERN },
						groups = {
							objective(1, {	-- 0/6 Kidnapped Niffen freed
								provider = { "n", 202915 },	-- Kidnapped Niffen
								coord = { 59.8, 74.4, ZARALEK_CAVERN },
							}),
						},
					}),
					q(75061, {	-- No Mushroom For Ever
						coord = { 54.1, 66.4, ZARALEK_CAVERN },
					}),
					q(74879, {	-- Ph Balance
						coord = { 48.8, 39.8, ZARALEK_CAVERN },
					}),
					q(75151, {	-- Redistributing the Remnants
						coord = { 52.9, 21.5, ZARALEK_CAVERN },
						groups = {
							objective(1, {	-- 0/8 Drakeforged Armaments
								providers = {
									{ "i", 204437 },	-- Drakeforged Armaments
									{ "o", 390557 },	-- Drakeforged Arming Rack
									{ "o", 398136 },	-- Drakeforged Breastplate
									{ "o", 398139 },	-- Drakeforged Gauntlets
									{ "o", 398134 },	-- Drakeforged Helm
									{ "o", 392033 },	-- Drakeforged Shield
									{ "o", 398131 },	-- Drakeforged Sword
									{ "o", 398137 },	-- Drakeforged Vambrace
								},
							}),
						},
					}),
					q(75663, {	-- Restless Torment
						coord = { 51.2, 42.8, ZARALEK_CAVERN },
						groups = {
							objective(1, {	-- 0/10 Kill Ghostly Researchers or Failed Experiments
								providers = {
									{ "n", 203007 },	-- Failed Experiment
									{ "n", 203013 },	-- Ghostly Researcher
								},
								coords = {
									{ 50.2, 36.6, ZARALEK_CAVERN },
									{ 49.4, 41.0, ZARALEK_CAVERN },
								},
							}),
						},
					}),
					q(75067, {	-- Rock Viper Roundup
						coord = { 45.2, 68.1, ZARALEK_CAVERN },
						groups = {
							objective(1, {	-- 0/10 Invasive Rock Vipers Removed
								provider = { "n", 203053 },	-- Invasive Rock Viper
								coord = { 46.0, 67.8, ZARALEK_CAVERN },
							}),
							objective(2, {	-- 0/20 Rock Viper Eggs Destroyed
								provider = { "n", 203054 },	-- Rock Viper Egg
								coord = { 45.0, 68.0, ZARALEK_CAVERN },
							}),
						},
					}),
					q(74990, {	-- Roiling Shadow
						coord = { 32.9, 49.3, ZARALEK_CAVERN },
						groups = {
							objective(1, {	-- 0/1 Igneous Darkness slain
								provider = { "n", 202866 },	-- Igneous Darkness
								coord = { 32.6, 50.0, ZARALEK_CAVERN },
							}),
						},
					}),
					q(73698, {	-- Rolie Polie Molie
						coord = { 62.1, 49.8, ZARALEK_CAVERN },
						groups = {
							objective(1, {	-- 0/1 Talk to Olie to transform
								provider = { "n", 201042 },	-- Olie
								coord = { 61.0, 49.4, ZARALEK_CAVERN },
							}),
							objective(2, {	-- 0/20 Snail Slime
								provider = { "i", 203229 },	-- Snail Slime
							}),
						},
					}),
					q(75155, {	-- Shadowflame Snuffer
						coord = { 52.9, 21.5, ZARALEK_CAVERN },
						groups = {
							objective(1, {	-- 0/100% Shadowflame Snuffed
								providers = {
									{ "n", 200133 },	-- Slagfall Scorcher
									{ "n", 203182 },	-- Shadowflame Emberling
								},
								coord = { 47.6, 16.0, ZARALEK_CAVERN },
							}),
						},
					}),
					q(75345, {	-- Shell Corporation
						coord = { 57.8, 61.0, ZARALEK_CAVERN },
						groups = {
							objective(1, {	-- 0/8 Slime Sheathed Shell
								provider = { "i", 205199 },	-- Slime Sheathed Shell
								coord = { 60.0, 68.4, ZARALEK_CAVERN },
								cr = 200898,	-- Redolent Whelk
							}),
						},
					}),
					q(75064, {	-- Shrooming for a Living
						coord = { 51.0, 74.1, ZARALEK_CAVERN },
						groups = {
							objective(2, {	-- 0/12 Pesky Sporemoth slain
								provider = { "n", 202625 },	-- Pesky Sporemoth
								coord = { 51.6, 77.0, ZARALEK_CAVERN },
							}),
						},
					}),
					q(75128, {	-- Slime Ranching
						coord = { 51.3, 23.6, ZARALEK_CAVERN },
					}),
					q(73408, {	-- Sniffen 'em Out!
						coord = { 58.8, 39.9, ZARALEK_CAVERN },
						qi = 203013,	-- Niffen Incense (PQI!)
						groups = {
							objective(1, {	-- 0/5 Reekroot dug
								provider = { "n", 200989 },	-- Reekroot
							}),
						},
					}),
					q(75071, {	-- Sniffing Mice are Nice
						coord = { 51.3, 73.9, ZARALEK_CAVERN },
					}),
					q(75058, {	-- Spearheading Acquisition
						coord = { 38.3, 63.1, ZARALEK_CAVERN },
					}),
					petbattle(q(75680, {	-- To a Land Down Under
						coord = { 52.3, 65.2, ZARALEK_CAVERN },
					})),
					q(74991, {	-- We Have Returned
						coord = { 34.0, 41.2, ZARALEK_CAVERN },
						qi = 204365,	-- Bundle of Ebon Spears (PQI!)
						groups = {
							objective(1, {	-- 0/8 Spears planted in Zaqali corpses
								provider = { "o", 388904 },	-- Ancient Ebon Spear
								coord = { 32.9, 42.2, ZARALEK_CAVERN },
							}),
						},
					}),
					q(74989, {	-- Zealous Defenses
						coord = { 31.4, 52.0, ZARALEK_CAVERN },
						groups = {
							objective(1, {	-- 0/8 Zaqali or Primalists slain
								providers = {
									{ "n", 199827 },	-- Zaqali Heatbinder
									{ "n", 199982 },	-- Primalist Stonegrinder
									{ "n", 204172 },	-- Primalist Stonegrinder
									{ "n", 199828 },	-- Zaqali Blazestalker
									{ "n", 202675 },	-- Zaqali Spiritbreaker
									{ "n", 205641 },	-- Zaqali Heatbinder
								},
							}),
							objective(2, {	-- 0/5 Shrine Wards destroyed
								provider = { "o", 388910 },	-- Shrine Wards destroyed
								coord = { 28.9, 44.4, ZARALEK_CAVERN },
							}),
						},
					}),
				})),
				n(REWARDS, {
					i(205964),	-- Small Loammian Supply Pack
					i(204460),	-- Zaralek Glowspores
				}),
			},
		}),
	},
});
