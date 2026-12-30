---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local AFTER_YOU_INITIALLY_DEFEAT_EDGAR_THE_COLLECTOR_AT_DESCRIPTION = createLocalizationString({
	readable = "After you initially defeat Edgar the Collector at the end of the quest, go behind the b...",
	constant = "AFTER_YOU_INITIALLY_DEFEAT_EDGAR_THE_COLLECTOR_AT_DESCRIPTION",
	export = true,
	text = {
		en = "After you initially defeat Edgar the Collector at the end of the quest, go behind the building and speak to a dredger named Penkle to get a |cFFFFFFFFCage Key|r.\n\nThe key is used to open the cage next to Penkle, which gives the pet.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "首次在任务结尾击败收藏家埃德加后，前往建筑后方，与一个名叫彭克尔的泥仆交谈，获得一把|cFFFFFFFF笼子钥匙|r。\n\n这把钥匙用于打开彭克尔旁边的笼子，从而获得该宠物。",
		-- TODO: tw = "",
	},
});
local ONLY_AVAILABLE_WHEN_THE_MUCK_IT_UP_WORLD_DESCRIPTION = createLocalizationString({
	readable = "Only available when the Muck It Up world quest is active. Loot Primordial Muck from the...",
	constant = "ONLY_AVAILABLE_WHEN_THE_MUCK_IT_UP_WORLD_DESCRIPTION",
	export = true,
	text = {
		en = "Only available when the |cFFFFD700Muck It Up|r world quest is active. Loot Primordial Muck from the quest mobs and throw it into the mire for a chance to summon the rare.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "仅在|cFFFFD700搅浑水|r世界任务激活时可用。从任务怪物身上拾取原始泥浆并扔进泥潭，有几率召唤该稀有。",
		-- TODO: tw = "",
	},
});
local AT_THE_END_OF_THE_WORLD_QUEST_YOU_DESCRIPTION = createLocalizationString({
	readable = "At the end of the world quest, you will receive either an Amalgamation of Sin or an Ama...",
	constant = "AT_THE_END_OF_THE_WORLD_QUEST_YOU_DESCRIPTION",
	export = true,
	text = {
		en = "At the end of the world quest, you will receive either an |cFFFFFFFFAmalgamation of Sin|r or an |cFF0070ddAmalgamation of Sin|r. The white version summons a guardian elemental, and the blue version will summon the rare.\n\nSo far, there doesn't seem to be a surefire way to get the rare-summoning item.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在世界任务结束时，你将获得一个|cFFFFFFFF罪孽聚合体|r或一个|cFF0070dd罪孽聚合体|r。白色版本会召唤一个元素守卫，蓝色版本则会召唤该稀有。\n\n到目前为止，似乎还没有一种万无一失的方法可以获得召唤该稀有的物品。",
		-- TODO: tw = "",
	},
});
local ONLY_AVAILABLE_WHEN_THE_SWARMING_SOULS_WORLD_QUEST_DESCRIPTION = createLocalizationString({
	readable = "Only available when the Swarming Souls world quest is active. When turning Lost Souls i...",
	constant = "ONLY_AVAILABLE_WHEN_THE_SWARMING_SOULS_WORLD_QUEST_DESCRIPTION",
	export = true,
	text = {
		en = "Only available when the |cFFFFD700Swarming Souls|r world quest is active. When turning Lost Souls in to the Avowed Ritualist, there is a chance to spawn the rare.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "仅在|cFFFFD700蜂拥的灵魂|r世界任务激活时可用。将迷失的灵魂交给悔罪者仪式师时，有几率生成该稀有。",
		-- TODO: tw = "",
	},
});

maproot(SHADOWLANDS, REVENDRETH, {
	timeline = { ADDED_9_0_2_LAUNCH },
	groups = {
		n(WORLD_QUESTS, {
			n(REWARDS, {
				i(187858, {	-- Bunny Soul
					description = [[~L.HAS_A_CHANCE_TO_BE_LISTED_AS_A_DESCRIPTION]],
					timeline = { ADDED_9_1_5 },
				}),
			}),
		}),
		n(WORLD_QUESTS, sharedData({
			isWorldQuest = true,
			lvl = { 60 },
		}, {
			q(59902),	-- A Curious Cache
			q(59904),	-- A Curious Cache
			q(59905),	-- A Curious Cache
			q(60655, {	-- A Stolen Stone Fiend
				description = AFTER_YOU_INITIALLY_DEFEAT_EDGAR_THE_COLLECTOR_AT_DESCRIPTION,
				crs = { 170189 },	-- Penkle
				groups = {
					i(180249),	-- Stone Fiend Tracker (QI!)
					i(180270, {	-- Cage Key
						i(183859),	-- Dal (PET!)
					}),
				},
			}),
			q(60657),	-- Aid From Above
			q(61619, {	-- Alchemy: Elixir of Humility
				requireSkill = ALCHEMY,
				groups = {
					objective(2, {	-- 0/1 Elixir of Humility
						provider = { "i", 181857 },	-- Elixir of Humility
					}),
					objective(3, {	-- 0/1 Refined Submission
						provider = { "i", 182071 },	-- Refined Submission
					}),
					objective(4, {	-- 0/1 Bramblethorn Juice
						provider = { "i", 182072 },	-- Bramblethorn Juice
					}),
					objective(5, {	-- 0/1 Fresh Bramblethorn Trimmings
						providers = {
							{ "i", 182073 },	-- Fresh Bramblethorn Trimmings
							{ "o", 356880 },	-- Crafter's Crate
						},
						coord = { 32.6, 49.0, REVENDRETH },
					}),
					r(338204, {u=TRAINING}),	-- Bramblethorn Juice
					r(338202, {u=TRAINING}),	-- Elixir of Humility
					r(338203, {u=TRAINING}),	-- Refined Submission
				},
			}),
			q(60658),	-- An Endless Appetite
			petbattle(q(61879)),	-- Ashes Will Fall
			q(58144),	-- Battered and Bruised
			q(61620, {	-- Blacksmithing: Prideful Manacles
				requireSkill = BLACKSMITHING,
				groups = {
					objective(2, {	-- 0/1 Prideful Manacles
						provider = { "i", 181378 },	-- Prideful Manacles
					}),
					objective(3, {	-- 0/1 Enchanted Rivets
						providers = {
							{ "i", 182089 },	-- Enchanted Rivets
							{ "o", 356880 },	-- Crafter's Crate
						},
						coord = { 32.6, 49.0, REVENDRETH },
					}),
					objective(4, {	-- 0/1 Borrowed Sinvyr Rod
						providers = {
							{ "i", 182094 },	-- Borrowed Sinvyr Rod
							{ "o", 356880 },	-- Crafter's Crate
						},
						coord = { 32.6, 49.0, REVENDRETH },
					}),
					objective(5, {	-- 0/1 Borrowed Sinvyr Bar
						providers = {
							{ "i", 182091 },	-- Borrowed Sinvyr Bar
							{ "o", 356880 },	-- Crafter's Crate
						},
						coord = { 32.6, 49.0, REVENDRETH },
					}),
					objective(6, {	-- 0/1 Tempered Manacle Chains
						provider = { "i", 182092 },	-- Tempered Manacle Chains
					}),
					r(338097, {u=TRAINING}),	-- Binding Cuffs
					r(338094, {u=TRAINING}),	-- Prideful Manacles
					r(338096, {u=TRAINING}),	-- Soft Manacle Chains
					r(338095, {u=TRAINING}),	-- Tempered Manacle Chains
					i(182090),	-- Binding Cuffs (QI!)
					i(182093),	-- Soft Manacle Chains (QI!)
				},
			}),
			q(61621, {	-- Cooking: Skewered Meats
				requireSkill = COOKING,
				groups = {
					objective(2, {	-- 0/1 Skewered Meats
						provider = { "i", 181947 },	-- Skewered Meats
					}),
					objective(3, {	-- 0/1 Ember Sauce
						provider = { "i", 182068 },	-- Ember Sauce
					}),
					objective(4, {	-- 0/1 Ember Chilis
						providers = {
							{ "i", 182096 },	-- Ember Chilis
							{ "o", 356880 },	-- Crafter's Crate
						},
						coord = { 32.6, 49.0, REVENDRETH },
					}),
					objective(5, {	-- 0/1 Seared Cutlets
						provider = { "i", 182069 },	-- Seared Cutlets
					}),
					objective(6, {	-- 0/1 Fresh Beast Steak
						providers = {
							{ "i", 182070 },	-- Fresh Beast Steak
							{ "o", 356880 },	-- Crafter's Crate
						},
						coord = { 32.6, 49.0, REVENDRETH },
					}),
					r(338115, {u=TRAINING}),	-- Ember Sauce
					r(338117, {u=TRAINING}),	-- Seared Cutlets
					r(338116, {u=TRAINING}),	-- Skewered Meats
				},
			}),
			q(60532, {	-- Destroy the Dominant
				groups = {
					objective(1, {	-- 0/100% Dominance Keep disrupted
						providers = {
							{ "n", 158930 },	-- Gor'vul
							{ "n", 159113 },	-- Harbinger Raan'kul
							{ "n", 159174 },	-- Towering Tombcarver
							{ "n", 159441 },	-- Rockbreaker <Carved of Many>
							{ "n", 159112 },	-- Second Talon Eviscera
							{ "n", 159134 },	-- Voryis Soulbreaker
							{ "n", 159407 },	-- Iryna the Disciplined
							{ "n", 167526 },	-- Nurgash Muckformed
							{ "n", 158924 },	-- Essence of Desperation
							{ "n", 158988 },	-- Living Blade
							{ "n", 159104 },	-- Dominance Dreadblade
							{ "n", 159233 },	-- Sinstone Construct
						},
					}),
					objective(2, {	-- 0/1 Disassembly Flag
						provider = { "i", 174110 },	-- Disassembly Flag
					}),
				},
			}),
			q(57443),	-- Dirty Job: Demolition Detail
			q(57465),	-- Dirty Job: Wood Work
			q(61630, {	-- Enchanting: Everburning Brand
				requireSkill = ENCHANTING,
				groups = {
					objective(3, {	-- 0/1 Everburning Brand
						provider = { "i", 181950 },	-- Everburning Brand
					}),
					objective(4, {	-- 0/1 Sanguine Crystal
						provider = { "i", 182066 },	-- Sanguine Crystal
					}),
					objective(5, {	-- 0/1 Antique Duelist's Rapier
						providers = {
							{ "i", 182067 },	-- Antique Duelist's Rapier
							{ "o", 356880 },	-- Crafter's Crate
						},
						coord = { 32.6, 49.0, REVENDRETH },
					}),
					r(338125, {u=TRAINING}),	-- Everburning Brand
				},
			}),
			q(61622, {	-- Engineering: Duelist's Pistol
				requireSkill = ENGINEERING,
				groups = {
					objective(2, {	-- 0/1 Duelist's Pistol
						provider = { "i", 181953 },	-- Duelist's Pistol
					}),
					objective(3, {	-- 0/1 Sinvyr Barrel
						provider = { "i", 182062 },	-- Sinvyr Barrel
					}),
					objective(4, {	-- 0/1 Sinvyr Trigger Mechanism
						provider = { "i", 182063 },	-- Sinvyr Trigger Mechanism
					}),
					objective(5, {	-- 0/1 Machined Sinvyr Bar
						providers = {
							{ "i", 182064 },	-- Machined Sinvyr Bar
							{ "o", 356880 },	-- Crafter's Crate
						},
						coord = { 32.6, 49.0, REVENDRETH },
					}),
					r(338220, {u=TRAINING}),-- Duelist's Pistol
					r(338222, {u=TRAINING}),-- Sinvyr Barrel
					r(338223, {u=TRAINING}),-- Sinvyr Trigger Mechanism
				},
			}),
			petbattle(q(61885)),	-- Eyegor's Special Friends
			q(61623, {	-- Fishing: Bloodthroated Grouper
				requireSkill = FISHING,
				groups = {
					objective(1, {	-- 0/5 Bloodthroated Grouper
						provider = { "i", 181956 },	-- Bloodthroated Grouper
					}),
				},
			}),
			q(59803),	-- For Honor
			q(61544, {	-- Herbalism: Lush Widowbloom
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/10 Lush Widowbloom
						provider = { "i", 181762 },	-- Lush Widowbloom
					}),
				},
			}),
			q(61624, {	-- Inscription: Catalog of Sins
				requireSkill = INSCRIPTION,
				groups = {
					objective(2, {	-- 0/1 Catalog of Sins
						provider = { "i", 181959 },	-- Catalog of Sins
					}),
					objective(3, {	-- 0/1 Scroll of Castigation
						provider = { "i", 182059 },	-- Scroll of Castigation
					}),
					objective(4, {	-- 0/1 Prideful Ink
						provider = { "i", 182060 },	-- Prideful Ink
					}),
					objective(5, {	-- 0/1 Prideful Pigment
						providers = {
							{ "i", 182061 },	-- Prideful Pigment
							{ "o", 356880 },	-- Crafter's Crate
						},
						coord = { 32.6, 49.0, REVENDRETH },
					}),
					objective(6, {	-- 0/1 Rigid Vellum
						providers = {
							{ "i", 182309 },	-- Rigid Vellum
							{ "o", 356880 },	-- Crafter's Crate
						},
						coord = { 32.6, 49.0, REVENDRETH },
					}),
					r(338234, {u=TRAINING}),	-- Catalog of Sins
					r(338236, {u=TRAINING}),	-- Prideful Ink
					r(338235, {u=TRAINING}),	-- Scroll of Calming Lyrics
				},
			}),
			q(59643, {	-- It's Race Day in the Ramparts!
				objective(1, {	-- 0/1 Speak to Grand Marshal Mudrag
					provider = { "n", 165419 },	-- Grand Marshal Mudrag
					coord = { 40.6, 46.8, REVENDRETH },
				}),
				ach(14765),	-- Ramparts Racer
				i(177239, {	-- Racing Permit (EC!)
					customCollect = "SL_COV_VEN",
				}),
			}),
			q(61625, {	-- Jewelcrafting: Sinister Choker
				requireSkill = JEWELCRAFTING,
				groups = {
					objective(2, {	-- 0/1 Sinister Choker
						provider = { "i", 181964 },	-- Sinister Choker
					}),
					objective(3, {	-- 0/1 Brilliant Bauble
						provider = { "i", 182056 },	-- Brilliant Bauble
					}),
					objective(4, {	-- 0/1 Fine Sinvyr Chain
						provider = { "i", 182057 },	-- Fine Sinvyr Chain
					}),
					objective(5, {	-- 0/1 Polished Sinvyr Bar
						providers = {
							{ "i", 182058 },	-- Polished Sinvyr Bar
							{ "o", 356880 },	-- Crafter's Crate
						},
						coord = { 32.6, 49.0, REVENDRETH },
					}),
					objective(6, {	-- 0/1 Garnet Shard
						providers = {
							{ "i", 182308 },	-- Garnet Shard
							{ "o", 356880 },	-- Crafter's Crate
						},
						coord = { 32.6, 49.0, REVENDRETH },
					}),
					r(338247, {u=TRAINING}),	-- Sinister Choker
					r(338248, {u=TRAINING}),	-- Brilliant Bauble
					r(338249, {u=TRAINING}),	-- Fine Sinvyr Chain
				},
			}),
			q(61626, {	-- Leatherworking: Courtly Leather Boots
				requireSkill = LEATHERWORKING,
				groups = {
					objective(2, {	-- 0/1 Courtly Leather Boots
						provider = { "i", 181967 },	-- Courtly Leather Boots
					}),
					objective(3, {	-- 0/1 Tortured Sole
						provider = { "i", 182053 },	-- Tortured Sole
					}),
					objective(4, {	-- 0/1 Softened Leather
						provider = { "i", 182054 },	-- Softened Leather
					}),
					objective(5, {	-- 0/1 Ragged Sinrunner Leather
						providers = {
							{ "i", 182055 },	-- Ragged Sinrunner Leather
							{ "o", 356880 },	-- Crafter's Crate
						},
						coord = { 32.6, 49.0, REVENDRETH },
					}),
					r(338263, {u=TRAINING}),	-- Courtly Leather Boots
					r(338265, {u=TRAINING}),	-- Softened Leather
					r(338264, {u=TRAINING}),	-- Tortured Sole
				},
			}),
			q(60659),	-- Light Defense
			q(59855),	-- Major Mirror Disruptions
			q(62203),	-- Major Mirror Disruptions
			q(62204),	-- Major Mirror Disruptions
			q(61538, {	-- Mining: Menacing Sinvyr Cluster
				requireSkill = MINING,
				groups = {
					objective(1, {	-- 0/10 Menacing Sinvyr Ore
						provider = { "i", 181720 },	-- Menacing Sinvyr Ore
					}),
				},
			}),
			q(60653, {	-- Mirror Restoration
				groups = {
					objective(1, {	-- 0/10 Glass Shard
						providers = {
							{ "i", 175384 },	-- Glass Shard
							{ "o", 344792 },	-- Mirror Trap
							{ "o", 348520 },	-- Anima Stores
						},
						coords = {
							{ 22.5, 52.1, REVENDRETH },
							{ 24.9, 54.2, REVENDRETH },
						},
					}),
					objective(4, {	-- 0/1 Shrouded Assailant slain
						providers = {
							{ "n", 169885 },	-- Torval <Shrouded Alchemist>
							{ "n", 169886 },	-- Kovich <Shrouded Bladesmith>
							{ "n", 169887 },	-- Marisol <Shrouded Lapidary>
						},
						coord = { 31.8, 45.2, REVENDRETH },
					}),
				},
			}),
			q(59808, {	-- Muck It Up
				objective(2, {	-- 0/8 Primordial Sludge slain
					providers = {
						{ "n", 166206 },	-- Primordial Sludge
						{ "n", 166305 },	-- Primordial Sludge
					},
					coord = { 36.0, 32.2, REVENDRETH },
				}),
				n(166292, {	-- Bog Beast
					questID = 59823,
					description = ONLY_AVAILABLE_WHEN_THE_MUCK_IT_UP_WORLD_DESCRIPTION,
					coord = { 35.8, 32.6, REVENDRETH },
					isDaily = true,
					groups = {
						i(180588),	-- Primordial Bogling (PET!)
						i(177880),	-- Primordial Muck (QI!)
						i(180707),	-- Sticky Muck
					},
				}),
			}),
			q(59718, {	-- Parasol Peril
				objective(1, {	-- 0/1 Land safely with parasol
					provider = { "o", 349278 },	-- "Totally Safe" Anima-Draining Parasol
					coord = { 57.6, 55.5, REVENDRETH },
				}),
				ach(14766, {	-- Parasoling
					i(182695),	-- Weathered Purple Parasol (TOY!)
				}),
			}),
			petbattle(q(61883)),	-- Resilient Survivors
			q(59599),	-- Retaining the Court
			q(60602, {	-- Secret Service
				objective(1, {	-- 0/1 Servant's Basic Kit acquired
					provider = { "o", 353017 },	-- Servant's Basic Kit
					coord = { 56.8, 32.5, REVENDRETH },
				}),
				ach(14772),	-- Caught in a Bat Romance
			}),
			q(61627, {	-- Skinning: Horrific Leather Hide
				requireSkill = SKINNING,
				groups = {
					objective(1, {	-- 0/10 Horrific Leather Hide
						provider = { "i", 181970 },	-- Horrific Leather Hide
						crs = {
							156596,	-- Horrific Bonemauler
							157332,	-- Bonemauler Alpha
						},
					}),
				},
			}),
			q(58084),	-- Soul Snares
			q(59617, {	-- Stone Fiend Saboteurs
				i(176582),	-- Stolen Missive (QI!)
			}),
			q(60656, {	-- Summon Your Sins
				objective(1, {	-- 0/20 Sinstone Fragment
					provider = { "i", 180283 },	-- Sinstone Fragment
					coord = { 66.0, 33.2, REVENDRETH },
					cr = 170434,	-- Amalgamation of Sin
				}),
				objective(2, {	-- 0/20 Sinstone Fragment
					provider = { "i", 180281 },	-- Sinstone Fragment
					coord = { 66.0, 33.2, REVENDRETH },
					cr = 170434,	-- Amalgamation of Sin
				}),
				objective(3, {	-- 0/20 Sinstone Fragment
					provider = { "i", 180282 },	-- Sinstone Fragment
					coord = { 66.0, 33.2, REVENDRETH },
					cr = 170434,	-- Amalgamation of Sin
				}),
				objective(4, {	-- 0/20 Sinstone Fragment
					provider = { "i", 180284 },	-- Sinstone Fragment
					coord = { 66.0, 33.2, REVENDRETH },
					cr = 170434,	-- Amalgamation of Sin
				}),
				objective(5, {	-- 0/20 Sinstone Fragment
					provider = { "i", 180279 },	-- Sinstone Fragment
					coord = { 66.0, 33.2, REVENDRETH },
					cr = 170434,	-- Amalgamation of Sin
				}),
				n(170434, {	-- Amalgamation of Sin
					questID = 60836,
					description = AT_THE_END_OF_THE_WORLD_QUEST_YOU_DESCRIPTION,
					coord = { 66.0, 33.2, REVENDRETH },
					cost = { { "i", 180376, 1 } },	-- Amalgamation of Sin
					isDaily = true,
					groups = {
						o(353655, {	-- Sinstone Fragment
						}),
						--
						i(183730),	-- Sinstone-Studded Greathelm
					},
				}),
				i(180298),	-- Amalgamation of Sin (QI!)
				i(180299),	-- Amalgamation of Sin (QI!)
				i(180300),	-- Amalgamation of Sin (QI!)
				i(180301),	-- Amalgamation of Sin (QI!)
				i(180302),	-- Amalgamation of Sin (QI!)
				i(180303),	-- Amalgamation of Sin (QI!)
				i(180304),	-- Amalgamation of Sin (QI!)
				i(180305),	-- Amalgamation of Sin (QI!)
				i(180306),	-- Amalgamation of Sin (QI!)
				i(180357),	-- Amalgamation of Sin (QI!)
				i(180358),	-- Amalgamation of Sin (QI!)
				i(180359),	-- Amalgamation of Sin (QI!)
				i(180360),	-- Amalgamation of Sin (QI!)
				i(180361),	-- Amalgamation of Sin (QI!)
				i(180362),	-- Amalgamation of Sin (QI!)
				i(180363),	-- Amalgamation of Sin (QI!)
				i(180364),	-- Amalgamation of Sin (QI!)
				i(180365),	-- Amalgamation of Sin (QI!)
				i(180366),	-- Amalgamation of Sin (QI!)
				i(180367),	-- Amalgamation of Sin (QI!)
				i(180368),	-- Amalgamation of Sin (QI!)
				i(180369),	-- Amalgamation of Sin (QI!)
				i(180370),	-- Amalgamation of Sin (QI!)
				i(180371),	-- Amalgamation of Sin (QI!)
				i(180372),	-- Amalgamation of Sin (QI!)
				i(180373),	-- Amalgamation of Sin (QI!)
				i(180374),	-- Amalgamation of Sin (QI!)
				i(180376),	-- Amalgamation of Sin (QI!)
			}),
			q(60654, {	-- Swarming Souls
				objective(1, {	-- 0/6 Lost Souls recovered
					provider = { "n", 169916 },	-- Lost Soul
					coord = { 50.2, 29.6, REVENDRETH },
				}),
				objective(2, {	-- 0/12 Manifestations slain
					providers = {
						{ "n", 164084 },	-- Manifestation of Rage
						{ "n", 170048 },	-- Manifestation of Wrath
						{ "n", 172956 },	-- Manifestation of Avarice
						{ "n", 164232 },	-- Manifestation of Hate
						{ "n", 169981 },	-- Manifestation of Dread
						{ "n", 172955 },	-- Manifestation of Desire
					},
				}),
				n(170048, {	-- Manifestation of Wrath
					questID = 60729,
					description = ONLY_AVAILABLE_WHEN_THE_SWARMING_SOULS_WORLD_QUEST_DESCRIPTION,
					coord = { 49.8, 35.0, REVENDRETH },
					isDaily = true,
					crs = { 169917 },	-- Avowed Ritualist
					groups = {
						i(180585),	-- Wrathling (PET!)
					},
				}),
			}),
			q(61628, {	-- Tailoring: Looming Tapestry
				requireSkill = TAILORING,
				groups = {
					objective(2, {	-- 0/1 Looming Tapestry
						provider = { "i", 181973 },	-- Looming Tapestry
					}),
					objective(3, {	-- 0/1 Thread of Pride
						providers = {
							{ "i", 182052 },	-- Thread of Pride
							{ "o", 356880 },	-- Crafter's Crate
						},
						coord = { 32.6, 49.0, REVENDRETH },
					}),
					objective(4, {	-- 0/1 Prideweave Cloth
						provider = { "i", 182050 },	-- Prideweave Cloth
					}),
					objective(5, {	-- 0/1 Bolt of Prideweave
						provider = { "i", 182051 },	-- Bolt of Prideweave
					}),
					r(338279, {u=TRAINING}),	-- Bolt of Prideweave
					r(338278, {u=TRAINING}),	-- Looming Tapestry
					r(338280, {u=TRAINING}),	-- Prideweave Cloth
				},
			}),
			q(59852, {	-- Tea Tales: Gubbins and Tubbins
				i(177235, {	-- Tubbins's Lucky Teapot (EC!)
					customCollect = "SL_COV_VEN",
				}),
			}),
			q(59853),	-- Tea Tales: Lost Sybille
			q(59848),	-- Tea Tales: Theotar
			q(59850),	-- Tea Tales: Vulca
			petbattle(q(61886)),	-- The Mind Games of Addius
			q(59581),	-- The Strength of Sinfall
			q(59789, {	-- Tithe and Taxes
				groups = {
					objective(2, {	-- 0/3 Callous Peacekeeper slain
						provider = { "n", 165830 },	-- Callous Peacekeeper
						coord = { 74.2, 66.0, REVENDRETH },
					}),
					objective(3, {	-- 0/12 Manor Guests slain
						providers = {
							{ "n", 165821 },	-- Manor Leecher
							{ "n", 166087 },	-- Privileged Contributor
							{ "n", 166196 },	-- Manor Guests
						},
						coords = {
							{ 74.2, 68.0, REVENDRETH },
							{ 75.6, 66.8, REVENDRETH },
						},
					}),
					objective(4, {	-- 0/5 Cruel Collector slain
						provider = { "n", 165831 },	-- Cruel Collector
						coord = { 75.6, 66.8, REVENDRETH },
					}),
					i(177839),	-- Anima Siphon (QI!)
				},
			}),
			q(57328, {	-- Trashin' the Camp
				groups = {
					objective(1, {	-- 0/100% Stalker's Lodge assaulted
						providers = {
							{ "n", 157463 },	-- Loyalist Fearleacher
							{ "n", 157464 },	-- Malevolent Stonekeeper
							{ "n", 157504 },	-- Begrudging Stonewhacker
							{ "n", 157444 },	-- Lodge Watcher
							{ "n", 157493 },	-- Malicious Hopebreaker
							{ "n", 157477 },	-- Inert Stonestalker
						},
					}),
					objective(2, {	-- 0/1 Sara Wight slain
						provider = { "n", 157405 },	-- Sara Wight
						coord = { 45.6, 57.2, REVENDRETH },
					}),
					i(171310),	-- Ring of Stonebound Control (QI!)
					i(171249),	-- Soul Cage Key (QI!)
				},
			}),
		})),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.SL, {
	m(SHADOWLANDS, {
		m(REVENDRETH, {
			n(PROFESSIONS, {
				n(WORLD_QUESTS, {
					q(62940),	-- Triggers when opening the box during "Alchemy: Elixir of Humility" (questID 61619) (spellID 345470)
				}),
			}),
			n(WORLD_QUESTS, {
				q(59858),	-- Tea Tales: Theotar Achievement criteria
				q(59861),	-- Tea Tales: Theotar Achievement criteria
				q(60701),	-- triggered when completing #60653, "Mirror Restoration"
				q(62649),	-- triggered during 'Secret Service WQ'
				q(59857),	-- triggered when completing Tea Tales: Vulca
				q(59859),	-- triggered when completing Tea Tales: Gubbins and Tubbins
				q(59860),	-- triggered when completing Tea Tales: Lost Sybille
				q(60768),	-- opening the cage to get Dal's Courier Badge on "A Stolen Stone Fiend"
			}),
		}),
	}),
}));
