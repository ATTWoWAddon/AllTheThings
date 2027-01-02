---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local SPEAK_TO_THE_NPC_AFTER_COMPLETING_THE_WQ_DESCRIPTION = createLocalizationString({
	readable = "Speak to the NPC after completing the WQ and ask to complete the Paragon's Challenge.",
	constant = "SPEAK_TO_THE_NPC_AFTER_COMPLETING_THE_WQ_DESCRIPTION",
	export = true,
	text = {
		en = "Speak to the NPC after completing the WQ and ask to complete the Paragon's Challenge.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "完成世界任务后与角色交谈，并要求完成典范挑战。",
		-- TODO: tw = "",
	},
});

maproot(SHADOWLANDS, BASTION, {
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
		}, {
			q(61593),	-- A Crisis of Memory (no idea why there are 2 versions of this)
			q(61689),	-- A Crisis of Memory
			q(60623),	-- AHHH! Real Monsters!
			q(61148, {	-- AHHH! Real Monsters!
				groups = {
					objective(1, {	-- 0/1 Enter a Rift
						provider = { "n", 171514 },	-- Devourer Rift
					}),
					objective(2, {	-- 0/1 Visk the All-Consuming slain
						provider = { "n", 171513 },	-- Visk the All-Consuming
						coord = { 67.2, 28.2, BASTION },
					}),
					objective(3, {	-- 0/1 Exit the Rift
						provider = { "n", 171829 },	-- Devourer Rift
					}),
					i(180789),	-- Devoured Anima (QI!)
				},
			}),
			q(61220),	-- AHHH! Real Monsters!
			q(60929, {	-- Air Supremacy
				groups = {
					objective(1, {	-- 0/1 Xandria's Reach
						providers = {
							{ "i", 180465 },	-- Xandria's Reach
							{ "o", 354059 },	-- Weapon Rack
						},
					}),
					objective(2, {	-- 0/5 Flayedwing riders slain
						providers = {
							{ "n", 170803 },	-- Spectral Hateweaver
							{ "n", 170821 },	-- Cackling Stitchsurgeon
							{ "n", 170823 },	-- Flayedwing Wraith
							{ "n", 170820 },	-- Ossein Champion
							{ "n", 170822 },	-- Flayedwing Wraith
						},
					}),
				},
			}),
			q(61434, {	-- Alchemy: Flask of Measured Discipline
				requireSkill = ALCHEMY,
				groups = {
					objective(2, {	-- 0/1 Flask of Measured Discipline
						provider = { "i", 181859 },	-- Flask of Measured Discipline
					}),
					objective(3, {	-- 0/1 Fresh Breezebloom Trimmings
						providers = {
							{ "i", 182027 },	-- Fresh Breezebloom Trimmings
							{ "o", 356553 },	-- Crafter's Crate
						},
						coord = { 52.5, 46.5, BASTION },
					}),
					objective(4, {	-- 0/1 Pulverized Breezebloom
						provider = { "i", 182026 },	-- Pulverized Breezebloom
					}),
					objective(5, {	-- 0/1 Distilled Resolve
						provider = { "i", 182025 },	-- Distilled Resolve
					}),
					r(338195, {u=TRAINING}),	-- Distilled Resolve
					r(338194, {u=TRAINING}),	-- Flask of Measured Discipline
					r(338196, {u=TRAINING}),	-- Pulverized Breezebloom
				},
			}),
			q(62235, {	-- Allay Their Fears
				objective(4, {	-- 0/10 Coalesced Anima slain
					provider = { "n", 175422 },	-- Coalesced Anima
				}),
				objective(5, {	-- 0/1 Korinna's Allaying Crook
					providers = {
						{ "i", 183045 },	-- Korinna's Allaying Crook
						{ "o", 357754 },	-- Korinna's Allaying Crook
					},
					coord = { 51.3, 59.6, BASTION },
				}),
			}),
			q(59601, {	-- Assault on the Vestibule
				objective(1, {	-- 0/3 Centurion Armor Fragment
					provider = { "i", 176805 },	-- Centurion Armor Fragment
					crs = {
						165311,	-- Forsworn Darkblade
						165312,	-- Forsworn Phalynx
					},
				}),
				objective(2, {	-- 0/3 Weak Anima Mote
					providers = {
						{ "i", 172451 },	-- Weak Anima Mote
						{ "o", 348830 },	-- Depleted Anima Canister
					},
				}),
				objective(3, {	-- 0/1 Herculon empowered
					provider = { "n", 165467 },	-- Herculon <Aspirant Assessor>
					coord = { 42.6, 80.2, BASTION },
				}),
				objective(4, {	-- 0/100% Herculon assisted
					provider = { "n", 165468 },	-- Herculon Assisted
				}),
				i(176806),	-- Drained Anima-Core (QI!)
			}),
			q(62451),	-- Assault on the Vestibule
			q(60565),	-- A Steward for Every Occasion
			q(61564, {	-- Blacksmithing: Polished Kyrian Shield
				requireSkill = BLACKSMITHING,
				groups = {
					objective(2, {	-- 0/1 Polished Kyrian Shield
						provider = { "i", 181791 },	-- Polished Kyrian Shield
					}),
					objective(3, {	-- 0/1 Shattered Kyrian Shield Fragment
						providers = {
							{ "i", 181793 },	-- Shattered Kyrian Shield Fragment
							{ "o", 356553 },	-- Crafter's Crate
						},
						coord = { 52.5, 46.5, BASTION },
					}),
					objective(4, {	-- 0/1 Reforged Kyrian Shield
						provider = { "i", 181790 },	-- Reforged Kyrian Shield
					}),
					objective(5, {	-- 0/1 Tarnished Kyrian Shield
						provider = { "i", 181792 },	-- Tarnished Kyrian Shield
					}),
					r(337619, {u=TRAINING}),	-- Polished Kyrian Shield
					r(337626, {u=TRAINING}),	-- Reforged Kyrian Shield
					r(337621, {u=TRAINING}),	-- Tarnished Kyrian Shield
				},
			}),
			q(62058),	-- Centurions, Assemble!
			petbattle(q(61784)),	-- Cliffs of Bastion
			q(61439, {	-- Cooking: Steward Stew
				requireSkill = COOKING,
				groups = {
					objective(2, {	-- 0/1 Steward Stew
						provider = { "i", 181945 },	-- Steward Stew
					}),
					objective(3, {	-- 0/1 Grazer Bones
						providers = {
							{ "i", 182024 },	-- Grazer Bones
							{ "o", 356553 },	-- Crafter's Crate
						},
						coord = { 52.5, 46.5, BASTION },
					}),
					objective(4, {	-- 0/1 Fresh Turnips
						providers = {
							{ "i", 182099 },	-- Fresh Turnips
							{ "o", 356553 },	-- Crafter's Crate
						},
						coord = { 52.5, 46.5, BASTION },
					}),
					objective(5, {	-- 0/1 Fresh Mushrooms
						providers = {
							{ "i", 182100 },	-- Fresh Mushrooms
							{ "o", 356553 },	-- Crafter's Crate
						},
						coord = { 52.5, 46.5, BASTION },
					}),
					objective(6, {	-- 0/1 Fresh Carrots
						providers = {
							{ "i", 182098 },	-- Fresh Carrots
							{ "o", 356553 },	-- Crafter's Crate
						},
						coord = { 52.5, 46.5, BASTION },
					}),
					r(338107, {u=TRAINING}),	-- Diced Vegetables
					r(338106, {u=TRAINING}),	-- Grazer Bone Broth
					r(338105, {u=TRAINING}),	-- Steward Stew
					i(182022),	-- Diced Vegetables (QI!)
					i(182023),	-- Grazer Bone Broth (QI!)
				},
			}),
			q(60534),	-- Disloyal Denizens
			q(61549),	-- Drought Conditions
			q(61629, {	-- Enchanting: True Aim
				requireSkill = ENCHANTING,
				groups = {
					objective(3, {	-- 0/1 Enchant: True Aim
						provider = { "i", 181948 },	-- Enchant: True Aim
					}),
					objective(4, {	-- 0/1 Antique Kyrian Javelin
						providers = {
							{ "i", 182021 },	-- Antique Kyrian Javelin
							{ "o", 356553 },	-- Crafter's Crate
						},
						coord = { 52.5, 46.5, BASTION },
					}),
					objective(5, {	-- 0/1 Transcendent Dust
						provider = { "i", 182020 },	-- Transcendent Dust
					}),
					r(338121, {u=TRAINING}),	-- True Aim Spear
				},
			}),
			q(61520, {	-- Enemy of My Mnemis
				groups = {
					objective(1, {	-- 0/1 Inert Centurion Core
						providers = {
							{ "i", 181710 },	-- Inert Centurion Core
							{ "o", 356395 },	-- Inert Centurion Core
						},
						coord = { 50.8, 20.7, BASTION },
					}),
					objective(2, {	-- 0/1 Charge the core
						provider = { "n", 172617 },	-- Charge Core
					}),
					objective(3, {	-- 0/100% Charge the core
						providers = {
							{ "n", 160355 },	-- Converted Clawguard
							{ "n", 160356 },	-- Praetorian Artificer
							{ "n", 160357 },	-- Forsworn Punisher
							{ "n", 160427 },	-- Praetorian Artificer
							{ "n", 160426 },	-- Converted Clawguard
							{ "n", 160460 },	-- Forsworn Punisher
						},
					}),
					objective(4, {	-- 0/1 Forge-Keeper Mnemis activated
						provider = { "n", 172615 },	-- Forge-Keeper Mnemis
						coord = { 51.0, 20.6, BASTION },
					}),
					i(181711),	-- Depleted Centurion Core (QI!)
				},
			}),
			q(61441, {	-- Engineering: Power Hammer
				requireSkill = ENGINEERING,
				groups = {
					objective(2, {	-- 0/1 Power Hammer
						provider = { "i", 181951 },	-- Power Hammer
					}),
					objective(3, {	-- 0/1 Hardened Bolts
						provider = { "i", 182017 },	-- Hardened Bolts
					}),
					objective(4, {	-- 0/1 Machined Solenium Bar
						providers = {
							{ "i", 182018 },	-- Machined Solenium Bar
							{ "o", 356553 },	-- Crafter's Crate
						},
						coord = { 52.5, 46.5, BASTION },
					}),
					objective(5, {	-- 0/1 Piston Assembly
						provider = { "i", 182016 },	-- Piston Assembly
					}),
					r(338216, {u=TRAINING}),	-- Hardened Bolts
					r(338214, {u=TRAINING}),	-- Piston Assembly
					r(338213, {u=TRAINING}),	-- Power Hammer
				},
			}),
			q(59658),	-- Express Dominance
			q(61442, {	-- Fishing: Glorious Shimmerfin
				requireSkill = FISHING,
				groups = {
					objective(1, {	-- 0/5 Glorious Shimmerfin
						provider = { "i", 181954 },	-- Glorious Shimmerfin
					}),
				},
			}),
			q(60844),	-- Flight School: Falling With Style
			q(60911, {	-- Flight School: Flapping Frenzy
				ach(14741, {	-- Aerial Ace
					description = SPEAK_TO_THE_NPC_AFTER_COMPLETING_THE_WQ_DESCRIPTION,
				}),
			}),
			q(60858, {	-- Flight School: Up and Away!
				ach(14762),	-- Breaking the Stratus Fear
			}),
			q(59804),	-- Gateways of Horror
			q(61443, {	-- Herbalism: Windswept Rising Glory
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/10 Windswept Rising Glory
						provider = { "i", 181749 },	-- Windswept Rising Glory
					}),
				},
			}),
			q(59771, {	-- History of Corruption
				groups = {
					objective(1, {	-- 0/1 Vesper of History rung
						provider = { "i", 177836 },	-- Wingpierce Javelin
					}),
					objective(2, {	-- 0/4 Corrupted Cloudfeather slain
						provider = { "n", 158256 },	-- Corrupted Cloudfeather
						coord = { 45.4, 68.0, BASTION },
					}),
					objective(3, {	-- 0/6 Voidbound Defender slain
						provider = { "n", 166120 },	-- Voidbound Defender
						coord = { 47.2, 64.8, BASTION },
					}),
				},
			}),
			q(61446, {	-- Inscription: Invocation of Duty
				requireSkill = INSCRIPTION,
				groups = {
					objective(2, {	-- 0/1 Invocation of Duty
						provider = { "i", 181957 },	-- Invocation of Duty
					}),
					objective(3, {	-- 0/1 Opalescent Pigment
						providers = {
							{ "i", 182015 },	-- Opalescent Pigment
							{ "o", 356553 },	-- Crafter's Crate
						},
						coord = { 52.5, 46.5, BASTION },
					}),
					objective(4, {	-- 0/1 Opalescent Ink
						provider = { "i", 182014 },	-- Opalescent Ink
					}),
					objective(5, {	-- 0/1 Borrowed Parchment
						providers = {
							{ "i", 182202 },	-- Borrowed Parchment
							{ "o", 356553 },	-- Crafter's Crate
						},
						coord = { 52.5, 46.5, BASTION },
					}),
					objective(6, {	-- 0/1 Poem on Duty
						provider = { "i", 182013 },	-- Poem on Duty
					}),
					r(338228, {u=TRAINING}),	-- Invocation of Duty
					r(338230, {u=TRAINING}),	-- Opalescent Ink
					r(338229, {u=TRAINING}),	-- Poem on Duty
				},
			}),
			q(61447, {	-- Jewelcrafting: Gleaming Kyranite Necklace
				requireSkill = JEWELCRAFTING,
				groups = {
					objective(2, {	-- 0/1 Gleaming Kyranite Necklace
						provider = { "i", 181960 },	-- Gleaming Kyranite Necklace
					}),
					objective(3, {	-- 0/1 Borrowed Solenium Nugget
						providers = {
							{ "i", 182012 },	-- Borrowed Solenium Nugget
							{ "o", 356553 },	-- Crafter's Crate
						},
						coord = { 52.5, 46.5, BASTION },
					}),
					objective(4, {	-- 0/1 Borrowed Kyranite
						providers = {
							{ "i", 182197 },	-- Borrowed Kyranite
							{ "o", 356553 },	-- Crafter's Crate
						},
						coord = { 52.5, 46.5, BASTION },
					}),
					objective(5, {	-- 0/1 Solenium Wire
						provider = { "i", 182011 },	-- Solenium Wire
					}),
					objective(6, {	-- 0/1 Kyranite Dangle
						provider = { "i", 182010 },	-- Kyranite Dangle
					}),
					r(338241, {u=TRAINING}),	-- Gleaming Kyranite Necklace
					r(338242, {u=TRAINING}),	-- Kyranite Dangle
					r(338243, {u=TRAINING}),	-- Solenium Wire
				},
			}),
			q(61449, {	-- Leatherworking: Steelhide Leather Harness
				requireSkill = LEATHERWORKING,
				groups = {
					objective(2, {	-- 0/1 Steelhide Leather Harness
						provider = { "i", 181965 },	-- Steelhide Leather Harness
					}),
					objective(3, {	-- 0/1 Fresh Steelhide
						providers = {
							{ "i", 182009 },	-- Fresh Steelhide
							{ "o", 356553 },	-- Crafter's Crate
						},
						coord = { 52.5, 46.5, BASTION },
					}),
					objective(4, {	-- 0/1 Thick Steelhide Leather
						providers = {
							{ "i", 182193 },	-- Thick Steelhide Leather
							{ "o", 356553 },	-- Crafter's Crate
						},
						coord = { 52.5, 46.5, BASTION },
					}),
					objective(5, {	-- 0/1 Steelhide Sinew
						providers = {
							{ "i", 182194 },	-- Steelhide Sinew
							{ "o", 356553 },	-- Crafter's Crate
						},
						coord = { 52.5, 46.5, BASTION },
					}),
					r(338258, {u=TRAINING}),	-- Steelhide Leather Belt
					r(338257, {u=TRAINING}),	-- Steelhide Leather Harness
					r(338259, {u=TRAINING}),	-- Steelhide Leather Strap
					i(182007),	-- Steelhide Leather Belt (QI!)
					i(182008),	-- Steelhide Leather Strap (QI!)
				},
			}),
			q(59578),	-- Let's Get Ready to Humble
			q(61337),	-- March of the Eternal Protector
			petbattle(q(61783)),	-- Mega Bite
			petbattle(q(61787)),	-- Micro Defense Force
			q(61467, {	-- Mining: Luminous Solenium Cluster
				requireSkill = MINING,
				groups = {
					objective(1, {	-- 0/10 Luminous Solenium Ore
						provider = { "i", 181450 },	-- Luminous Solenium Ore
					}),
				},
			}),
			q(61967, {	-- Remedial Lessons
				groups = {
					objective(1, {	-- 0/3 Ancient Instructors restored
						provider = { "n", 173426 },	-- Ancient Instructor
					}),
					objective(2, {	-- 0/15 Manifestations of Pride slain
						providers = {
							{ "n", 156364 },	-- Congealed Pride
							{ "n", 156434 },	-- Crippling Pride
						},
						coord = { 63.2, 42.8, BASTION },
					}),
					objective(3, {	-- 0/1 Speak to Voitha
						provider = { "n", 156327 },	-- Voitha <Hand of Humility>
						coord = { 66.0, 47.0, BASTION },
					}),
					objective(4, {	-- 0/5 Sacred Text
						providers = {
							{ "i", 182477 },	-- Sacred Text
							{ "o", 357469 },	-- Sacred Text
						},
						coord = { 67.8, 43.3, BASTION },
					}),
					objective(5, {	-- 0/9 Mirror Fragment
						provider = { "i", 182457 },	-- Mirror Fragment
						crs = {
							156333,	-- Darkturned Pupil
							156779,	-- Fallen Knowledge-Seeker
						},
					}),
					objective(6, {	-- 0/3 Mirror of Ancient Teachings
						provider = { "i", 182458 },	-- Mirror of Ancient Teachings
					}),
				},
			}),
			q(61468, {	-- Skinning: Plush Copperfur Pelts
				requireSkill = SKINNING,
				groups = {
					objective(1, {	-- 0/7 Plush Copperfur Pelt
						provider = { "i", 181968 },	-- Plush Copperfur Pelt
						crs = {
							168464,	-- Copperfur Prowler
							168731,	-- Copperfur Lurker
							169390,	-- Copperfur Vulpin
						},
					}),
				},
			}),
			q(62258, {	-- Soaring Over Bastion
				groups = {
					objective(1, {	-- 0/4 Cloudstrider Antler
						provider = { "i", 183140 },	-- Cloudstrider Antler
						coord = { 56.8, 44.0, BASTION },
						cr = 159298,	-- Gilded Cloudstrider
					}),
					objective(3, {	-- 0/1 Andira mounted
						provider = { "n", 160255 },	-- Andira
						coord = { 56.8, 39.4, BASTION },
					}),
					objective(4, {	-- 0/100% Fly through the rings
						provider = { "n", 173913 },	-- Flight Training Ring
					}),
				},
			}),
			q(61469, {	-- Tailoring: Woven Gossamer Tunic
				requireSkill = TAILORING,
				groups = {
					objective(2, {	-- 0/1 Woven Gossamer Tunic
						provider = { "i", 181971 },	-- Woven Gossamer Tunic
					}),
					objective(3, {	-- 0/1 Gossamer Thread
						providers = {
							{ "i", 182104 },	-- Gossamer Thread
							{ "o", 356553 },	-- Crafter's Crate
						},
						coord = { 52.5, 46.5, BASTION },
					}),
					objective(4, {	-- 0/1 Gossamer Cloth
						provider = { "i", 182103 },	-- Gossamer Cloth
					}),
					objective(5, {	-- 0/1 Bolt of Woven Gossamer
						provider = { "i", 182102 },	-- Bolt of Woven Gossamer
					}),
					r(338272, {u=TRAINING}),	-- Bolt of Woven Gossamer
					r(338273, {u=TRAINING}),	-- Gossamer Cloth
					r(338271, {u=TRAINING}),	-- Woven Gossamer Tunic
				},
			}),
			petbattle(q(61791)),	-- Thenia's Loyal Companions
			q(59717, {	-- Things Remembered
				ach(14737, {	-- What Bastion Remembered
					crit(49827),	-- Eridia, Hand of Purity
					crit(49828),	-- Kalisthene
					crit(49829),	-- Chyrus, Paragon of Humility
					crit(49830),	-- Kleia
					crit(49831),	-- Pelagos
					crit(49832),	-- Forgelite Sophone
					crit(49833),	-- Uther
					crit(49834),	-- Mikanikos
				}),
			}),
			q(59705, {	-- Things Remembered
				sym = {{"select","achievementID",14737}},	-- What Bastion Remembered
				groups = {
					objective(2, {	-- 0/10 Forgotten Memorandum
						provider = { "i", 177186 },	-- Forgotten Memorandum
					}),
				},
			}),
			q(62241, {	-- Training Regimen
				groups = {
					objective(1, {	-- 0/100% Gatamatos retrieved
						providers = {
							{ "n", 159610 },	-- Agitated Etherwyrm
							{ "n", 173886 },	-- Training Gem
						},
						coord = { 55.6, 43.0, BASTION },
					}),
					objective(2, {	-- 0/1 Speak to Pelodis
						provider = { "n", 158765 },	-- Pelodis <Phalynx Master>
						coord = { 54.8, 41.2, BASTION },
					}),
					i(183121),	-- Training Gem (QI!)
				},
			}),
			q(59680),	-- Vesiphone's Vicious Vesper
			q(59585),	-- We'll Make an Aspirant Out of You
			q(60958),	-- We Send Only You
		})),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.SL, {
	m(SHADOWLANDS, {
		m(BASTION, {
			n(PROFESSIONS, {
				n(WORLD_QUESTS, {
					q(62947),	-- Triggers when opening the box during "Leatherworking: Steelhide Leather Harness" (questID 61449) (spellID 345479)
				}),
			}),
			n(WORLD_QUESTS, {
				q(63262),	-- triggered after completing the WQ "Flight School: Up and Away!" (questID 60858) (spellID 347486)
				q(63263),	-- triggered after completing the WQ "Flight School: Flapping Frenzy" (questID 60911) (spellID 347487)
			}),
		}),
	}),
}));
