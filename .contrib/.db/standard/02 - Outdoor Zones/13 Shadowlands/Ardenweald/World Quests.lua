---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local THIS_IS_A_BOGGART_DESCRIPTION = createLocalizationString({
	readable = "THIS IS A BOGGART.",
	constant = "THIS_IS_A_BOGGART_DESCRIPTION",
	export = true,
	text = {
		en = "THIS IS A BOGGART.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这就是一个博格特。",
		-- TODO: tw = "",
	},
});
local CAN_CURRENTLY_BE_COMPLETED_IN_ONE_APPEARANCE_OF_DESCRIPTION = createLocalizationString({
	readable = "Can currently be completed in one appearance of the World Quest by converting the Party...",
	constant = "CAN_CURRENTLY_BE_COMPLETED_IN_ONE_APPEARANCE_OF_DESCRIPTION",
	export = true,
	text = {
		en = "Can currently be completed in one appearance of the World Quest by converting the Party to a Raid after collecting the 10 supplies then talking to all 6 NPCs.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "目前可以在该世界任务的一次刷新期间完成：先收集 10 份补给，然后把小队转换为团队，再与全部 6 个角色交谈。",
		-- TODO: tw = "",
	},
});

maproot(SHADOWLANDS, ARDENWEALD, {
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
		n(WORLD_QUESTS, sharedData({ isWorldQuest = true }, {
			q(60872, {	-- A Dangerous Harvest
				objective(1, {	-- 0/10 Animacone
					providers = {
						{ "i", 180447 },	-- Animacone
						{ "o", 353874 },	-- Animacone
					},
					coords = {
						{ 47.6, 37.3, ARDENWEALD },
						{ 48.1, 35.8, ARDENWEALD },
						{ 49.0, 35.8, ARDENWEALD },
						{ 49.4, 36.8, ARDENWEALD },
						{ 49.7, 39.4, ARDENWEALD },
						{ 50.0, 37.6, ARDENWEALD },
						{ 50.4, 36.7, ARDENWEALD },
						{ 50.9, 37.0, ARDENWEALD },
						{ 51.4, 38.1, ARDENWEALD },
						{ 51.4, 41.3, ARDENWEALD },
						{ 51.9, 38.7, ARDENWEALD },
						{ 52.4, 35.3, ARDENWEALD },
						{ 52.4, 36.2, ARDENWEALD },
						{ 52.8, 37.3, ARDENWEALD },
						{ 52.9, 38.9, ARDENWEALD },
						{ 53.3, 38.4, ARDENWEALD },
						{ 53.5, 35.5, ARDENWEALD },
						{ 53.6, 35.3, ARDENWEALD },
						{ 53.7, 34.3, ARDENWEALD },
						{ 54.0, 37.5, ARDENWEALD },
						{ 54.2, 37.1, ARDENWEALD },
					},
				}),
			}),
			q(60950),	-- A Matter of Stealth
			q(60899),	-- A Night in the Woods
			q(60649),	-- A Thorn In Their Side
			petbattle(q(61948)),	-- Airborne Defense Force
			q(61595, {	-- Alchemy: Potion of Hibernal Rest
				requireSkill = ALCHEMY,
				groups = {
					objective(2, {	-- 0/1 Potion of Hibernal Rest
						provider = { "i", 181375 },	-- Potion of Hibernal Rest
					}),
					objective(3, {	-- 0/1 Liquid Sleep
						provider = { "i", 181983 },	-- Liquid Sleep
					}),
					objective(4, {	-- 0/1 Powdered Dreamroot
						provider = { "i", 181984 },	-- Powdered Dreamroot
					}),
					objective(5, {	-- 0/1 Fresh Dreamroot Trimmings
						providers = {
							{ "i", 181985 },	-- Fresh Dreamroot Trimmings
							{ "o", 356878 },	-- Crafter's Basket
						},
						coord = { 48.3, 51.3, ARDENWEALD },
					}),
					r(338191, {u=TRAINING}),	-- Liquid Sleep
					r(338190, {u=TRAINING}),	-- Potion of Hibernal Rest
					r(338192, {u=TRAINING}),	-- Powdered Dreamroot
				},
			}),
			petbattle(q(61949)),	-- Ardenweald's Tricksters
			q(61435, {	-- Blacksmithing: Stalker Arrowheads
				requireSkill = BLACKSMITHING,
				groups = {
					objective(2, {	-- 0/1 Bundle of Stalker Arrowheads
						provider = { "i", 181784 },	-- Bundle of Stalker Arrowheads
					}),
					objective(3, {	-- 0/1 Borrowed Phaedrum Ore
						providers = {
							{ "i", 181783 },	-- Borrowed Phaedrum Ore
							{ "o", 356878 },	-- Crafter's Basket
						},
						coord = { 48.3, 51.3, ARDENWEALD },
					}),
					objective(4, {	-- 0/1 Wooden Arrowhead Mold
						providers = {
							{ "i", 181789 },	-- Wooden Arrowhead Mold
							{ "o", 356878 },	-- Crafter's Basket
						},
						coord = { 48.3, 51.3, ARDENWEALD },
					}),
					objective(5, {	-- 0/1 Borrowed Twilight Bark
						providers = {
							{ "i", 181860 },	-- Borrowed Twilight Bark
							{ "o", 356878 },	-- Crafter's Basket
						},
						coord = { 48.3, 51.3, ARDENWEALD },
					}),
					r(337427, {u=TRAINING}),	-- Bundle of Stalker Arrowheads
					r(337374, {u=TRAINING}),	-- Molten Phaedrum
					r(337426, {u=TRAINING}),	-- Unrefined Arrowheads
					i(181787),	-- Molten Phaedrum (QI!)
					i(181788),	-- Unrefined Arrowheads (QI!)
				},
			}),
			q(61631),	-- Drust Between You and Me
			q(61596, {	-- Cooking: Arden Apple Pie
				requireSkill = COOKING,
				groups = {
					objective(2, {	-- 0/1 Arden Apple Pie
						provider = { "i", 181381 },	-- Arden Apple Pie
					}),
					objective(3, {	-- 0/1 Oat Pie Crust
						provider = { "i", 182101 },	-- Oat Pie Crust
					}),
					objective(4, {	-- 0/1 Fresh Arden Apples
						providers = {
							{ "i", 181987 },	-- Fresh Arden Apples
							{ "o", 356878 },	-- Crafter's Basket
						},
						coord = { 48.3, 51.3, ARDENWEALD },
					}),
					objective(5, {	-- 0/1 Sliced Arden Apples
						provider = { "i", 181986 },	-- Sliced Arden Apples
					}),
					objective(6, {	-- 0/1 Sack of Arden Oats
						providers = {
							{ "i", 181988 },	-- Sack of Arden Oats
							{ "o", 356878 },	-- Crafter's Basket
						},
						coord = { 48.3, 51.3, ARDENWEALD },
					}),
					r(338100, {u=TRAINING}),	-- Arden Apple Pie
					r(338101, {u=TRAINING}),	-- Oat Pie Crust
					r(338102, {u=TRAINING}),	-- Sliced Arden Apples
				},
			}),
			q(61440, {	-- Enchanting: Boundless Basket
				requireSkill = ENCHANTING,
				groups = {
					objective(3, {	-- 0/1 Boundless Basket
						provider = { "i", 181384 },	-- Boundless Basket
					}),
					objective(4, {	-- 0/1 Twilight Dust
						provider = { "i", 181990 },	-- Twilight Dust
					}),
					objective(5, {	-- 0/1 Antique Stalker's Bow
						providers = {
							{ "i", 181991 },	-- Antique Stalker's Bow
							{ "o", 356878 },	-- Crafter's Basket
						},
						coord = { 48.3, 51.3, ARDENWEALD },
					}),
					r(346026, {u=TRAINING}),	-- Boundless Basket
				},
			}),
			q(61597, {	-- Engineering: Bug Zapifier
				requireSkill = ENGINEERING,
				groups = {
					objective(2, {	-- 0/1 Bug Zapifier
						provider = { "i", 181385 },	-- Bug Zapifier
					}),
					objective(3, {	-- 0/1 Electro Cable
						provider = { "i", 181992 },	-- Electro Cable
					}),
					objective(4, {	-- 0/1 Energized Battery
						provider = { "i", 181993 },	-- Energized Battery
					}),
					objective(5, {	-- 0/1 Machined Phaedrum Bar
						providers = {
							{ "i", 181994 },	-- Machined Phaedrum Bar
							{ "o", 356878 },	-- Crafter's Basket
						},
						coord = { 48.3, 51.3, ARDENWEALD },
					}),
					r(338119, {u=TRAINING}),	-- Bug Zapifier
					r(338212, {u=TRAINING}),	-- Electro Cable
					r(338210, {u=TRAINING}),	-- Energized Battery
				},
			}),
			q(61598, {	-- Fishing: Speckled Flametail
				requireSkill = FISHING,
				groups = {
					objective(1, {	-- 0/10 Speckled Flametail
						provider = { "i", 181387 },	-- Speckled Flametail
					}),
				},
			}),
			q(60855),	-- Gormageddon
			q(61543, {	-- Herbalism: Lambent Vigil's Torch
				requireSkill = HERBALISM,
				groups = {
					objective(1, {	-- 0/10 Lambent Vigil's Torch
						provider = { "i", 181757 },	-- Lambent Vigil's Torch
					}),
				},
			}),
			q(61599, {	-- Inscription: Hymnal of Reprise
				requireSkill = INSCRIPTION,
				groups = {
					objective(2, {	-- 0/1 Hymnal of Respite
						provider = { "i", 181397 },	-- Hymnal of Respite
					}),
					objective(3, {	-- 0/1 Scroll of Calming Lyrics
						provider = { "i", 181995 },	-- Scroll of Calming Lyrics
					}),
					objective(4, {	-- 0/1 Ardenberry Ink
						provider = { "i", 181996 },	-- Ardenberry Ink
					}),
					objective(5, {	-- 0/1 Twilight Parchment
						providers = {
							{ "i", 182286 },	-- Twilight Parchment
							{ "o", 356878 },	-- Crafter's Basket
						},
						coord = { 48.3, 51.3, ARDENWEALD },
					}),
					objective(6, {	-- 0/1 Ardenberry Pigment
						providers = {
							{ "i", 181997 },	-- Ardenberry Pigment
							{ "o", 356878 },	-- Crafter's Basket
						},
						coord = { 48.3, 51.3, ARDENWEALD },
					}),
					r(338227, {u=TRAINING}),	-- Ardenberry Ink
					r(338225, {u=TRAINING}),	-- Hymnal of Respite
					r(338226, {u=TRAINING}),	-- Scroll of Calming Lyrics
				},
			}),
			q(61303),	-- It's Raining Sparkles
			q(61601, {	-- Jewelcrafting: Gem Studded Bangle
				requireSkill = JEWELCRAFTING,
				groups = {
					objective(2, {	-- 0/1 Gem Studded Bangle
						provider = { "i", 181431 },	-- Gem Studded Bangle
					}),
					objective(3, {	-- 0/1 Engraved Phaedrum Band
						provider = { "i", 181998 },	-- Engraved Phaedrum Band
					}),
					objective(4, {	-- 0/1 Polished Gemstones
						provider = { "i", 181999 },	-- Polished Gemstones
					}),
					objective(5, {	-- 0/1 Handful of Glimmering Gemstones
						providers = {
							{ "i", 182289 },	-- Handful of Glimmering Gemstones
							{ "o", 356878 },	-- Crafter's Basket
						},
						coord = { 48.3, 51.3, ARDENWEALD },
					}),
					objective(6, {	-- 0/1 Polished Phedrum Rod
						providers = {
							{ "i", 182000 },	-- Polished Phedrum Rod
							{ "o", 356878 },	-- Crafter's Basket
						},
						coord = { 48.3, 51.3, ARDENWEALD },
					}),
					r(338239, {u=TRAINING}),	-- Engraved Phaedrum Band
					r(338238, {u=TRAINING}),	-- Gem Studded Bangle
					r(338240, {u=TRAINING}),	-- Polished Gemstones
				},
			}),
			q(61602, {	-- Leatherworking: Stalker's Leather Quiver
				requireSkill = LEATHERWORKING,
				groups = {
					objective(2, {	-- 0/1 Stalker's Leather Quiver
						provider = { "i", 181434 },	-- Stalker's Leather Quiver
					}),
					objective(3, {	-- 0/1 Runestag Leather
						providers = {
							{ "i", 182003 },	-- Runestag Leather
							{ "o", 356878 },	-- Crafter's Basket
						},
						coord = { 48.3, 51.3, ARDENWEALD },
					}),
					objective(4, {	-- 0/1 Bottle of Leather Dye
						providers = {
							{ "i", 182290 },	-- Bottle of Leather Dye
							{ "o", 356878 },	-- Crafter's Basket
						},
						coord = { 48.3, 51.3, ARDENWEALD },
					}),
					objective(5, {	-- 0/1 Runestag Leather Strap
						provider = { "i", 182001 },	-- Runestag Leather Strap
					}),
					objective(6, {	-- 0/1 Dyed Runestag Leather
						provider = { "i", 182002 },	-- Dyed Runestag Leather
					}),
					r(338253, {u=TRAINING}),	-- Dyed Runestag Leather
					r(338254, {u=TRAINING}),	-- Runestag Leather Strap
					r(338255, {u=TRAINING}),	-- Stalker's Leather Quiver
				},
			}),
			petbattle(q(61947)),	-- Lurking In The Shadows
			q(61530, {	-- Mining: Ligneous Phaedrum Cluster
				requireSkill = MINING,
				groups = {
					objective(1, {	-- 0/10 Ligneous Phaedrum Ore
						provider = { "i", 181718 },	-- Ligneous Phaedrum Ore
					}),
				},
			}),
			petbattle(q(61946)),	-- Natural Defenders
			q(61411, {	-- Our Heart Will Go On
				groups = {
					objective(1, {	-- 0/1 Speak to Zayhad
						provider = { "n", 172185 },	-- Zayhad, The Builder <Sanctum Upgrades>
						coord = { 67.6, 24.6, ARDENWEALD },
					}),
					objective(2, {	-- 0/12 Drust invaders slain
						providers = {
							{ "n", 172191 },	-- Grove Disruptor
							{ "n", 172192 },	-- Masked Hunter
							{ "n", 172193 },	-- Blighted Carver
						},
						coords = {
							{ 69.0, 27.8, ARDENWEALD },
							{ 69.6, 25.6, ARDENWEALD },
							{ 68.8, 22.2, ARDENWEALD },
						},
					}),
					objective(6, {	-- 0/1 Gormling in a Bag
						provider = { "i", 181284 },	-- Gormling in a Bag
					}),
				},
			}),
			q(58975),	-- Pest Removal
			q(60337, {	-- Pupa Trooper
				groups = {
					objective(1, {	-- 0/1 Borrow a pair of enchanted wings
						provider = { "o", 365342 },	-- Basket of Enchanted Wings
						coord = { 52.7, 57.6, ARDENWEALD },
					}),
					objective(2, {	-- 0/10 Ardenmoth Cocoon
						providers = {
							{ "i", 178717 },	-- Ardenmoth Cocoon
							{ "o", 352047 },	-- Ardenmoth Cocoon
						},
					}),
				},
			}),
			q(59600),	-- Rotbriar Trouble
			q(59825),	-- Seed Hunting
			q(60574),	-- Shaking 'Shrooms
			q(61603, {	-- Skinning: Thick Gormhide
				requireSkill = SKINNING,
				groups = {
					objective(1, {	-- 0/10 Thick Gormhide
						provider = { "i", 181452 },	-- Thick Gormhide
						crs = {
							163186,	-- Gorm Secretor
							163316,	-- Gorm Rampager
							171328,	-- Gorm Egg Tender
						},
					}),
				},
			}),
			q(60585),	-- Spriggan Riot
			q(60476, {	-- Spriggan Size Me!
				groups = {
					objective(1, {	-- 0/20 Spriggan-Sized Weaponry
						provider = { "i", 178903 },	-- Spriggan-Sized Weaponry
					}),
					o(352182, {	-- Spriggan-Sized Polearm
						i(178908),	-- Spriggan-Sized Polearm (QI!)
					}),
					o(352181, {	-- Spriggan-Sized Wand
						i(178907),	-- Spriggan-Sized Wand (QI!)
					}),
					i(178909),	-- Spriggan-Sized Staff (QI!)
				},
			}),
			q(60770, {	-- Squish and Burn
				groups = {
					objective(2, {	-- 0/50 Larvae squished
						provider = { "n", 170227 },	-- Gorm Larva
						coord = { 60.0, 31.4, ARDENWEALD },
					}),
					i(180274),	-- Torch (QI!)
				},
			}),
			q(58993),	-- Swarm Defense
			q(60786),	-- Swarm Defense
			q(61604, {	-- Tailoring: Cloak of Camouflage
				requireSkill = TAILORING,
				groups = {
					objective(2, {	-- 0/1 Cloak of Camouflage
						provider = { "i", 181453 },	-- Cloak of Camouflage
					}),
					objective(3, {	-- 0/1 Bolt of Ardensilk Cloth
						provider = { "i", 182004 },	-- Bolt of Ardensilk Cloth
					}),
					objective(4, {	-- 0/1 Ardensilk Cloth
						provider = { "i", 182005 },	-- Ardensilk Cloth
					}),
					objective(5, {	-- 0/1 Spool of Ardensilk
						providers = {
							{ "i", 182006 },	-- Spool of Ardensilk
							{ "o", 356878 },	-- Crafter's Basket
						},
						coord = { 48.3, 51.3, ARDENWEALD },
					}),
					r(338270, {u=TRAINING}),	-- Ardensilk Cloth
					r(338269, {u=TRAINING}),	-- Bolt of Ardensilk Cloth
					r(338267, {u=TRAINING}),	-- Cloak of Camouflage
				},
			}),
			q(60533),	-- Terrors in Tirna Scithe
			q(60564),	-- Three Gorm Enter, No One Leaves
			q(60842, {	-- To Serve Spriggan
				groups = { i(180439) },	-- Bagged Frog
			}),
			q(60739, {	-- Tough Crowd
				objective(1, {	-- 0/8 Exposed Boggart slain
					provider = { "n", 170080 },	-- Exposed Boggart
					coord = { 41.4, 47.4, ARDENWEALD },
				}),
				ach(14671, {	-- Something's Not Quite Right....
					crs = { 170080 },	-- Audience Member / Exposed Boggart
				}),
				n(170080, {	-- Exposed Boggart
					description = THIS_IS_A_BOGGART_DESCRIPTION,
				}),
			}),
			q(60597),	-- Trouble at the Gormling Corral
			q(60475, {	-- We'll Workshop It
				groups = {
					objective(1, {	-- 0/10 Sack of Supplies
						providers = {
							{ "i", 178876 },	-- Sack of Supplies
							{ "o", 352089 },	-- Supply Baskets
						},
					}),
					ach(14672, {	-- A Bit of This, A Bit of That
						description = CAN_CURRENTLY_BE_COMPLETED_IN_ONE_APPEARANCE_OF_DESCRIPTION,
						groups = {
							crit(49570, {	-- Faerie Pomander
								crs = { 158345 },	-- Lady of the Falls
								coord = { 51.1, 33.9, ARDENWEALD },
							}),
							crit(49571, {	-- Slumberweb
								crs = { 165704 },	-- Elder Gwenna
								coord = { 50.4, 33.0, ARDENWEALD },
							}),
							crit(49572, {	-- Vorkai War Paint
								crs = { 158519 },	-- Sorcha
								coord = { 51.1, 33.7, ARDENWEALD },
							}),
							crit(49573, {	-- Gorm Whisperer
								crs = { 165382 },	-- Gormsmith Cavina
								coord = { 51.6, 34.0, ARDENWEALD },
							}),
							crit(49574, {	-- Tirnenn Resilience
								crs = { 165705 },	-- Groonoomcrooek
								coord = { 51.8, 32.0, ARDENWEALD },
							}),
							crit(49575, {	-- Finnan's Luck
								crs = { 165703 },	-- Elder Finnan
								coord = { 51.7, 34.0, ARDENWEALD },
							}),
						},
						}),
				},
			}),
			q(60609, {	-- Who Devours the Devourers?
				qi = 180008,	-- Resonating Anima Core (QI!)
			}),
			q(60837),	-- Wrath of Aliothe
		})),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.SL, {
	m(SHADOWLANDS, {
		m(ARDENWEALD, {
			n(PROFESSIONS, {
				n(WORLD_QUESTS, {
					q(62941),	-- Triggers when opening the box during "Blacksmithing: Stalker Arrowheads" (questID 61435) (spellID 345472)
					q(62943),	-- Triggers when opening the box during "Enchanting: Boundless Basket" (questID 61440) (spellID 345475)
					q(62945),	-- Triggers when opening the box during "Inscription: Hymnal of Reprise" (questID 61599) (spellID 345477)
				}),
			}),
			n(WORLD_QUESTS, {
				q(61208),	-- triggered for no reason when i was traveling to the area where the "Swarm Defense" WQ takes place in Ardenweald. i just went into the area between the main bit of Ardenweald + the Tirna Scythe area and it was like "what's up"
			}),
		}),
	}),
}));
