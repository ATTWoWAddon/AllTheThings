---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local A_RARE_REWARD_FROM_PET_BATTLE_WQS_IN_DESCRIPTION = createLocalizationString({
	readable = "A rare reward from pet battle WQs in Maldraxxus.",
	constant = "A_RARE_REWARD_FROM_PET_BATTLE_WQS_IN_DESCRIPTION",
	export = true,
	text = {
		en = "A rare reward from pet battle WQs in Maldraxxus.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "玛卓克萨斯宠物对战世界任务的稀有奖励。",
		-- TODO: tw = "",
	},
});
local ONLY_SPAWNS_WHEN_THE_DEADLY_REMINDER_WORLD_QUEST_DESCRIPTION = createLocalizationString({
	readable = "Only spawns when the Deadly Reminder world quest is active.",
	constant = "ONLY_SPAWNS_WHEN_THE_DEADLY_REMINDER_WORLD_QUEST_DESCRIPTION",
	export = true,
	text = {
		en = "Only spawns when the |cFFFFD700Deadly Reminder|r world quest is active.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "只有在世界任务|cFFFFD700致命提醒|r激活时才会生成。",
		-- TODO: tw = "",
	},
});

maproot(SHADOWLANDS, MALDRAXXUS, {
	timeline = { ADDED_9_0_2_LAUNCH },
	groups = {
		n(WORLD_QUESTS, {
			n(REWARDS, {
				i(183111, {	-- Animated Ulna
					description = A_RARE_REWARD_FROM_PET_BATTLE_WQS_IN_DESCRIPTION,
				}),
				i(187858, {	-- Bunny Soul
					description = [[~L.HAS_A_CHANCE_TO_BE_LISTED_AS_A_DESCRIPTION]],
					timeline = { ADDED_9_1_5 },
				}),
			}),
		}),
		n(WORLD_QUESTS, sharedData({
			isWorldQuest = true,
		}, {
			q(57205),	-- A Few Bumps Along the Way
			q(59703),	-- Abombing Run
			q(61605, {	-- Alchemy: Draught of Grotesque Strength
				requireSkill = ALCHEMY,
				groups = {
					objective(2, {	-- 0/1 Draught of Grotesque Strength
						providers = {
							{ "i", 181858 },	-- Draught of Grotesque Strength
							{ "o", 356879 },	-- Crafter's Crate
						},
						coord = { 50.3, 53.2, MALDRAXXUS },
					}),
					objective(3, {	-- 0/1 Brutal Oil
						provider = { "i", 182047 },	-- Brutal Oil
					}),
					objective(4, {	-- 0/1 Crushed Bones
						provider = { "i", 182048 },	-- Crushed Bones
					}),
					objective(5, {	-- 0/1 Bones of Defeated Enemies
						providers = {
							{ "i", 182049 },	-- Bones of Defeated Enemies
							{ "o", 356879 },	-- Crafter's Crate
						},
						coord = { 50.3, 53.2, MALDRAXXUS },
					}),
					r(338199, {u=TRAINING}),	-- Brutal Oil
					r(338200, {u=TRAINING}),	-- Crushed Bones
					r(338198, {u=TRAINING}),	-- Draught of Grotesque Strength
				},
			}),
			q(61352),	-- All Will Be Consumed
			q(61353),	-- All Will Be Consumed
			q(58605),	-- Amateur Night
			q(61343),	-- Battles Won Long Ago
			q(59836),	-- Battles Won Long Ago
			q(61342),	-- Battles Won Long Ago
			q(57650),	-- Better Off Dead
			q(61606, {	-- Blacksmithing: Soul Razor
				requireSkill = BLACKSMITHING,
				groups = {
					objective(2, {	-- 0/1 Soul Razor
						provider = { "i", 181862 },	-- Soul Razor
					}),
					objective(3, {	-- 0/1 Hardened Heavy Razor
						provider = { "i", 182086 },	-- Hardened Heavy Razor
					}),
					objective(4, {	-- 0/1 Soft Heavy Razor
						provider = { "i", 182087 },	-- Soft Heavy Razor
					}),
					objective(5, {	-- 0/1 Borrowed Oxxein Ore
						providers = {
							{ "i", 182088 },	-- Borrowed Oxxein Ore
							{ "o", 356879 },	-- Crafter's Crate
						},
						coord = { 50.3, 53.2, MALDRAXXUS },
					}),
					r(338090, {u=TRAINING}),	-- Hardened Heavy Razor
					r(338091, {u=TRAINING}),	-- Soft Heavy Razor
					r(338088, {u=TRAINING}),	-- Soul Razor
				},
			}),
			q(58207),	-- Buggin' Out
			q(61477),	-- Calling the Champions
			q(60531, {	-- Chosen Champions
				groups = {
					objective(1, {	-- 0/100% House of the Chosen disrupted
						providers = {
							{ "n", 164899 },	-- Atrok the Ashen <Smelt Master>
							{ "n", 167525 },	-- Mortanis
							{ "n", 172399 },	-- Sin Runewhisper
							{ "n", 164905 },	-- Captain Kaldrage
							{ "n", 170778 },	-- Brute Von Deist <Assembly Overseer>
							{ "n", 172401 },	-- Kil'mazor <The Bone Matriarch>
							{ "n", 164834 },	-- Veteran Boneshield
							{ "n", 164913 },	-- Prime Siegecrafter
							{ "n", 172388 },	-- Chosen Warhound
							{ "n", 172395 },	-- Master Runeshaper
							{ "n", 164884 },	-- Chosen Ragebringer
							{ "n", 170969 },	-- Ragerider Battlehorn
						},
					}),
					objective(2, {	-- 0/1 Disassembly Flag
						provider = { "i", 174110 },	-- Disassembly Flag
					}),
				},
			}),
			q(61607, {	-- Cooking: Spider Jerky
				requireSkill = COOKING,
				groups = {
					objective(2, {	-- 0/1 Spider Jerky
						provider = { "i", 181946 },	-- Spider Jerky
					}),
					objective(3, {	-- 0/1 Thick Spider Meat
						provider = { "i", 182044 },	-- Thick Spider Meat
					}),
					objective(4, {	-- 0/1 Thick Spider Legs
						providers = {
							{ "i", 182045 },	-- Thick Spider Legs
							{ "o", 356879 },	-- Crafter's Crate
						},
						coord = { 50.3, 53.2, MALDRAXXUS },
					}),
					objective(5, {	-- 0/1 Grave Dust
						providers = {
							{ "i", 182046 },	-- Grave Dust
							{ "o", 356879 },	-- Crafter's Crate
						},
						coord = { 50.3, 53.2, MALDRAXXUS },
					}),
					r(338110, {u=TRAINING}),	-- Spider Jerky
					r(338113, {u=TRAINING}),	-- Thick Spider Meat
				},
			}),
			q(58490, {	-- Deadly Reminder
				objective(1, {	-- 0/100% Lich Forces Eliminated
					providers = {
						{ "n", 161871 },	-- Empowering Crystal
						{ "n", 161857 },	-- Nirvaska the Summoner
						{ "n", 161395 },	-- Stalwart Death Elemental
						{ "n", 161859 },	-- Mindless Animate
						{ "n", 161388 },	-- Necromantic Scourer
						{ "n", 175605 },	-- Morbid Boneguard
						{ "n", 161390 },	-- Darkhound Hunter
					},
				}),
				n(161857, {	-- Nirvaska the Summoner
					questID = 58629,
					description = ONLY_SPAWNS_WHEN_THE_DEADLY_REMINDER_WORLD_QUEST_DESCRIPTION,
					coord = { 50.6, 63.2, MALDRAXXUS },
					isDaily = true,
					groups = {
						i(181811, {	-- Beckoner's Shadowy Crystal
							customCollect = "SL_COV_NEC",	-- Necrolord
						}),
						i(183700),	-- Forgotten Summoner's Shoulderpads
					},
				}),
			}),
			q(61141, {	-- Deathfang's Favorite Toy
				groups = {
					objective(2, {	-- 0/5 Play with Deathfang
						provider = { "n", 171591 },	-- Deathfang <Draka's Companion>
						coord = { 55.2, 53.6, MALDRAXXUS },
					}),
					objective(3, {	-- 0/1 Throwin' Skull
						provider = { "i", 180810 },	-- Throwin' Skull
						crs = {
							158752,	-- Predatory Bloodtusk
							165473,	-- Bloodtusk Alpha
							168342,	-- Roaming Crackedskull
							171597,	-- Skeletal Vestige
							174513,	-- Bumper
						},
					}),
				},
			}),
			q(61708, {	-- Drawing Out the Poison
				groups = {
					objective(1, {	-- 0/1 Ride Grimshadow to the Flayedwing Nesting Grounds
						provider = { "n", 160917 },	-- Grimshadow
						coord = { 54.0, 31.2, MALDRAXXUS },
					}),
					objective(4, {	-- 0/1 Arin'gore slain
						provider = { "n", 161196 },	-- Arin'gore <The Deathless>
						coord = { 58.8, 26.6, MALDRAXXUS },
					}),
					objective(5, {	-- 0/1 Phylactery of Arin'gore
						providers = {
							{ "i", 174043 },	-- Phylactery of Arin'gore
							{ "o", 339750 },	-- Golden Egg
						},
						coord = { 58.8, 26.5, MALDRAXXUS },
					}),
				},
			}),
			q(61608, {	-- Enchanting: Unbreakable Crystal
				requireSkill = ENCHANTING,
				groups = {
					objective(3, {	-- 0/1 Unbreakable Crystal
						provider = { "i", 181949 },	-- Unbreakable Crystal
					}),
					objective(4, {	-- 0/1 Necrotic Essence
						provider = { "i", 182042 },	-- Necrotic Essence
					}),
					objective(5, {	-- 0/1 Antique Necromancer's Staff
						providers = {
							{ "i", 182043 },	-- Antique Necromancer's Staff
							{ "o", 356879 },	-- Crafter's Crate
						},
						coord = { 50.3, 53.2, MALDRAXXUS },
					}),
					r(338123, {u=TRAINING}),	-- Unbreakable Crystal
				},
			}),
			q(61609, {	-- Engineering: Boneclad Stake Launcher
				requireSkill = ENGINEERING,
				groups = {
					objective(2, {	-- 0/1 Boneclad Stake Launcher
						provider = { "i", 181952 },	-- Boneclad Stake Launcher
					}),
					objective(3, {	-- 0/1 Bone Reinforced Oxxein Tubing
						provider = { "i", 182038 },	-- Bone Reinforced Oxxein Tubing
					}),
					objective(4, {	-- 0/1 Handful of Oxxein Bolts
						provider = { "i", 182039 },	-- Handful of Oxxein Bolts
					}),
					objective(5, {	-- 0/1 Machined Oxxein Bar
						providers = {
							{ "i", 182040 },	-- Machined Oxxein Bar
							{ "o", 356879 },	-- Crafter's Crate
						},
						coord = { 50.3, 53.2, MALDRAXXUS },
					}),
					r(338218, {u=TRAINING}),	-- Bone Reinforced Oxxein Tubing
					r(338217, {u=TRAINING}),	-- Boneclad Stake Launcher
					r(338219, {u=TRAINING}),	-- Handful of Oxxein Bolts
				},
			}),
			petbattle(q(61867)),	-- Extra Pieces
			petbattle(q(61870)),	-- Failed Experiment
			q(61610, {	-- Fishing: Skeletal Mudskipper
				requireSkill = FISHING,
				groups = {
					objective(1, {	-- 0/5 Skeletal Mudskipper
						provider = { "i", 181955 },	-- Skeletal Mudskipper
					}),
				},
			}),
			q(61667),	-- Forged in Secret
			q(61189, {	-- Further Gelatinous Research
				groups = {
					objective(3, {	-- 0/1 Aqueous Material Accumulator
						provider = { "i", 180876 },	-- Aqueous Material Accumulator
					}),
				},
			}),
			q(58221, {	-- Gettin' Even
				groups = {
					objective(1, {	-- 0/12 Bonefused constructs slain
						providers = {
							{ "n", 158905 },	-- Breaker Vopath
							{ "n", 160058 },	-- Carv Magrav
							{ "n", 160230 },	-- Taskmaster Joyless
							{ "n", 161121 },	-- Bonefused Pillager
							{ "n", 165604 },	-- Overseer Haskill <Salvage Supervisor>
							{ "n", 158971 },	-- Bonefused Rampager
							{ "n", 160059 },	-- Taskmaster Xox <Master Taskmaster>
							{ "n", 160750 },	-- Loose Stitch <Salvage Master>
							{ "n", 164764 },	-- Bonefused Pillager
							{ "n", 173996 },	-- Bonefused Rampager
							{ "n", 158977 },	-- Bonefused Pillager
							{ "n", 160204 },	-- Taskmaster Bloata
						},
					}),
					objective(2, {	-- 0/15 Stolen Equipment
						provider = { "i", 184576 },	-- Stolen Equipment
						coord = { 50.0, 22.2, MALDRAXXUS },
						cr = 175990,	-- Salvage Hauler
					}),
				},
			}),
			q(61545, {	-- Herbalism: Engorged Marrowroot
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/10 Lush Marrowroot
						provider = { "i", 181388 },	-- Lush Marrowroot
					}),
				},
			}),
			q(61611, {	-- Inscription: Litany of Might
				requireSkill = INSCRIPTION,
				groups = {
					objective(2, {	-- 0/1 Litany of Might
						provider = { "i", 181958 },	-- Litany of Might
					}),
					objective(3, {	-- 0/1 Scroll of Unyielding Strength
						provider = { "i", 182035 },	-- Scroll of Unyielding Strength
					}),
					objective(4, {	-- 0/1 Necrotic Ink
						provider = { "i", 182036 },	-- Necrotic Ink
					}),
					objective(5, {	-- 0/1 Necrotic Pigment
						providers = {
							{ "i", 182037 },	-- Necrotic Pigment
							{ "o", 356879 },	-- Crafter's Crate
						},
						coord = { 50.3, 53.2, MALDRAXXUS },
					}),
					objective(6, {	-- 0/1 Flayed Flesh
						providers = {
							{ "i", 182297 },	-- Flayed Flesh
							{ "o", 356879 },	-- Crafter's Crate
						},
						coord = { 50.3, 53.2, MALDRAXXUS },
					}),
					r(338231, {u=TRAINING}),	-- Litany of Might
					r(338233, {u=TRAINING}),	-- Necrotic Ink
					r(338232, {u=TRAINING}),	-- Scroll of Unyielding Strength
				},
			}),
			q(61612, {	-- Jewelcrafting: Carved Crystal Ring
				requireSkill = JEWELCRAFTING,
				groups = {
					objective(2, {	-- 0/1 Carved Crystal Ring
						provider = { "i", 181961 },	-- Carved Crystal Ring
					}),
					objective(3, {	-- 0/1 Hollowed Crystal
						provider = { "i", 182032 },	-- Hollowed Crystal
					}),
					objective(4, {	-- 0/1 Faceted Crystal
						provider = { "i", 182033 },	-- Faceted Crystal
					}),
					objective(5, {	-- 0/1 Jagged Necrotic Crystal
						providers = {
							{ "i", 182034 },	-- Jagged Necrotic Crystal
							{ "o", 356879 },	-- Crafter's Crate
						},
						coord = { 50.3, 53.2, MALDRAXXUS },
					}),
					r(338244, {u=TRAINING}),	-- Carved Crystal Ring
					r(338246, {u=TRAINING}),	-- Faceted Crystal
					r(338245, {u=TRAINING}),	-- Hollowed Crystal
				},
			}),
			q(61540),	-- Just Winging It
			q(61613, {	-- Leatherworking: Bonestudded Fists
				requireSkill = LEATHERWORKING,
				groups = {
					objective(2, {	-- 0/2 Bonestudded Fist
						provider = { "i", 181966 },	-- Bonestudded Fist
					}),
					objective(3, {	-- 0/1 Unused Flesh
						providers = {
							{ "i", 182031 },	-- Unused Flesh
							{ "o", 356879 },	-- Crafter's Crate
						},
						coord = { 50.3, 53.2, MALDRAXXUS },
					}),
					objective(4, {	-- 0/1 Cleaned Hide
						provider = { "i", 182030 },	-- Cleaned Hide
					}),
					objective(5, {	-- 0/1 Corpsestitch Thread
						providers = {
							{ "i", 182029 },	-- Corpsestitch Thread
							{ "o", 356879 },	-- Crafter's Crate
						},
						coord = { 50.3, 53.2, MALDRAXXUS },
					}),
					r(338260, {u=TRAINING}),	-- Bonestudded Fist
					r(338262, {u=TRAINING}),	-- Cleaned Hide
				},
			}),
			q(61539, {	-- Liches Get Stitches
				groups = {
					objective(1, {	-- 0/100% Kel'Thuzad's Forces disrupted
						providers = {
							{ "n", 172604 },	-- Animated Bonewarden
							{ "n", 172557 },	-- Lichsworn Guardian
							{ "n", 172601 },	-- Necrotic Sorcerer
							{ "n", 173489 },	-- Stitched Abomination
							{ "n", 172596 },	-- Necrotic Acolyte
							{ "n", 172627 },	-- Animated Drudge
							{ "n", 174389 },	-- Lichsworn Failures
							{ "n", 172589 },	-- Lichsworn Sentry
							{ "n", 173509 },	-- Animated Marrowhound
							{ "n", 173503 },	-- Studious Acolyte
							{ "n", 172556 },	-- Enchanted Oculus
							{ "n", 172590 },	-- Lichsworn Champion
						},
					}),
					objective(2, {	-- 0/1 Ritual Focus
						providers = {
							{ "i", 184560 },	-- Ritual Focus
							{ "o", 355040 },	-- Rune of Rituals
						},
						coord = { 63.8, 33.2, MALDRAXXUS },
						cr = 172601,	-- Necrotic Sorcerer
					}),
					objective(3, {	-- 0/34 Forgehand Veris slain
						provider = { "n", 174679 },	-- Forgehand Veris <Blacksmithing Supplies>
						coord = { 65.0, 36.4, MALDRAXXUS },
					}),
					objective(4, {	-- 0/34 Jorin slain
						provider = { "n", 168267 },	-- Jorin <Sorvad's Assistant>
						coord = { 64.6, 35.8, MALDRAXXUS },
					}),
					objective(5, {	-- 0/34 Bannerless Petitioner slain
						provider = { "n", 164458 },	-- Bannerless Petitioner
						coord = { 64.4, 35.8, MALDRAXXUS },
					}),
				},
			}),
			petbattle(q(61866)),	-- Mighty Minions of Maldraxxus
			q(61537, {	-- Mining: Monolithic Oxxein Cluster
				requireSkill = MINING,
				groups = {
					objective(1, {	-- 0/10 Monolithic Oxxein Ore
						provider = { "i", 181719 },	-- Monolithic Oxxein Ore
					}),
				},
			}),
			q(59234),	-- Mixing A Mess
			q(58437, {	-- Parts to a Whole
				groups = {
					objective(1, {	-- 0/15 Corpses marked for harvest
						provider = { "i", 174110 },	-- Disassembly Flag
					}),
				},
			}),
			q(58505, {	-- Planned Demise
				groups = {
					objective(1, {	-- 0/1 Lich Battle Plan
						provider = { "i", 174231 },	-- Lich Battle Plan
						crs = {
							161388,	-- Necromantic Scourer
							161390,	-- Darkhound Hunter
							161395,	-- Stalwart Death Elemental
							161396,	-- Tyrannizer Leprutis
						},
					}),
					objective(2, {	-- 0/1 Vyraz Tactical Plan
						provider = { "i", 174232 },	-- Vyraz Tactical Plan
						crs = {
							161397,	-- Champion Maddux
							161398,	-- Vyraz Bladesworn
						},
					}),
					objective(3, {	-- 0/1 Construct Field Plan
						provider = { "i", 174233 },	-- Construct Field Plan
						crs = {
							161376,	-- Steelspine Veteran
							161881,	-- Injured Steelspine
							161890,	-- Fleshscarred Scavenger
							172630,	-- Gogan The Breacher
						},
					}),
				},
			}),
			q(59642, {	-- Pulling Hairs
				groups = {
					objective(2, {	-- 0/8 Corpselouse Bristles
						provider = { "i", 176846 },	-- Corpselouse Bristles
						crs = {
							158053,	-- Corpselouse Mother
							158566,	-- Corpselouse Spawnling
							165561,	-- Bloated Corpselouse
							174118,	-- Engorged Bonegnawer
						},
					}),
					objective(3, {	-- 0/1 Sour Suckle's Antenna
						provider = { "i", 176847 },	-- Sour Suckle's Antenna
						cr = 165549,	-- Sour Suckle
					}),
				},
			}),
			q(61614, {	-- Skinning: Rugged Carapace
				requireSkill = SKINNING,
				groups = {
					objective(1, {	-- 0/10 Rugged Carapace
						provider = { "i", 181969 },	-- Rugged Carapace
						coord = { 54.6, 60.6, MALDRAXXUS },
						cr = 159856,	-- Virulent Pest
					}),
				},
			}),
			q(60211),	-- Spore Losers
			q(61060),	-- Spore Losers
			q(60231, {	-- State of Decay
				objective(1, {	-- 0/100% Kill Slimed enemies or Players
					providers = {
						{ "n", 167770 },	-- Slimed Skeleton
						{ "n", 167832 },	-- Unslimed Skeleton
						{ "n", 167804 },	-- Slimed Queen
					},
					coords = {
						{ 66.4, 58.4, MALDRAXXUS },
						{ 66.8, 57.6, MALDRAXXUS },
					},
				}),
				i(177245, {	-- Maldraxxi Challenge Banner (EC!)
					customCollect = "SL_COV_VEN",
				}),
			}),
			q(61615, {	-- Tailoring: Haunting Hood
				requireSkill = TAILORING,
				groups = {
					objective(2, {	-- 0/1 Haunting Hood
						provider = { "i", 181972 },	-- Haunting Hood
					}),
					objective(3, {	-- 0/1 Bleakthread
						providers = {
							{ "i", 182028 },	-- Bleakthread
							{ "o", 356879 },	-- Crafter's Crate
						},
						coord = { 50.3, 53.2, MALDRAXXUS },
					}),
					objective(4, {	-- 0/1 Bleakcloth
						provider = { "i", 182117 },	-- Bleakcloth
					}),
					objective(5, {	-- 0/1 Bolt of Bleakcloth
						provider = { "i", 182116 },	-- Bolt of Bleakcloth
					}),
					r(338277, {u=TRAINING}),	-- Bleakcloth
					r(338276, {u=TRAINING}),	-- Bolt of Bleakcloth
					r(338275, {u=TRAINING}),	-- Haunting Hood
				},
			}),
			q(59743, {	-- The Spider on the Wall
				groups = {
					objective(1, {	-- 0/1 Speak with Khaliiq
						provider = { "n", 165966 },	-- Khaliiq <Vashj's Devoted>
						coord = { 31.6, 59.4, MALDRAXXUS },
					}),
					objective(2, {	-- 0/1 Requisitioner's Scroll
						provider = { "i", 177693 },	-- Requisitioner's Scroll
						coord = { 37.4, 73.0, MALDRAXXUS },
						cr = 165970,	-- Requisitioner Kem
					}),
					objective(3, {	-- 0/1 Patrol Schedule
						provider = { "i", 177710 },	-- Patrol Schedule
						coord = { 35.2, 79.4, MALDRAXXUS },
						cr = 165998,	-- Captain Hawken
					}),
					objective(4, {	-- 0/1 Envoy's Letter
						provider = { "i", 177712 },	-- Envoy's Letter
						coord = { 33.6, 74.0, MALDRAXXUS },
						cr = 166008,	-- Mel'san <House of Rituals Envoy>
					}),
				},
			}),
			petbattle(q(61868)),	-- Uncomfortably Undercover
			q(58601),	-- Web of Information
		})),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.SL, {
	m(SHADOWLANDS, {
		m(MALDRAXXUS, {
			n(PROFESSIONS, {
				n(WORLD_QUESTS, {
					q(62942),	-- Triggers when opening the box during "Cooking: Spider Jerky" (questID 61607) (spellID 345473)
					q(62944),	-- Triggers when opening the box during "Engineering: Boneclad Stake Launcher" (questID 61609) (spellID 345476)
					q(62946),	-- Triggers when opening the box during "Jewelcrafting: Carved Crystal Ring" (questID 61612) (spellID 345478)
					q(62948),	-- Triggers when opening the box during "Tailoring: Haunting Hood" (questID 61615) (spellID 345480)
				}),
			}),
			n(WORLD_QUESTS, {
				q(57210),	-- triggered when completing the ballista at 37.6, 50.8 during #57205, "A Few Bumps Along the Way"
				q(57241),	-- triggered when completing the ballista at 38.8, 48.6 during #57205, "A Few Bumps Along the Way"
				q(57242),	-- triggered when completing #57205, "A Few Bumps Along the Way"
				q(62922),	-- triggered when turning in the Mixing a Mess WQ
			}),
		}),
	}),
}));
