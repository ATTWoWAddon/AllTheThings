---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

local LATENT_ARCANA = 3394;
local BRIMMING_ARCANA = 3379;

local SALTHERILS_HAVEN = createHeader({
	readable = "Saltheril's Soiree",
	icon = 132809,
	text = {
		en = "Saltheril's Soiree",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "萨瑟利尔的聚会",
		tw = "Saltheril's Soiree",	-- TODO: verify it.
	},
});

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.EVERSONG_WOODS, {
	n(SALTHERILS_HAVEN, {
		n(ACHIEVEMENTS, {
			ach(62190, {	-- Life of the Party
				i(257144),	-- Umbral Dragonhawk (MOUNT!)
			}),
			ach(61961),	-- Runestone Rush
			ach(62186, {	-- The Party Must Go On
				i(251909),	-- Eversong Feast Platter (DECOR!)
			}),
		}),
		n(FACTIONS, {
			faction(FACTION_BLOOD_KNIGHTS),
			faction(FACTION_FARSTRIDERS),
			faction(FACTION_MAGISTERS),
			faction(FACTION_SHADES_OF_THE_ROW),
		}),
		n(QUESTS, {
			q(91627, {	-- Saltheril's Haven
				--sourceQuests = { ??? },	-- ??
				provider = { "n", 247955 },	-- Jonas Everdawn
				coord = { 45.7, 62.5, MAP.MIDNIGHT.SILVERMOON_CITY },
			}),
			q(91628, {	-- Honored Guests
				sourceQuests = { 91627 },	-- Saltheril's Haven
				provider = { "n", 240832 },	-- Lord Saltheril
				coord = { 42.7, 47.3, MAP.MIDNIGHT.EVERSONG_WOODS },
			}),
			q(91629, {	-- High Esteem
				sourceQuests = { 91628 },	-- Honored Guests
				provider = { "n", 240832 },	-- Lord Saltheril
				coord = { 42.7, 47.3, MAP.MIDNIGHT.EVERSONG_WOODS },
				groups = {
					i(238987),	-- Saltheril's Favor (TODO: not really quest item, but it is?)
				},
			}),
			q(91693, {	-- The Subtle Game
				sourceQuests = { 91629 },	-- High Esteem (TODO: could be wrong)
				provider = { "n", 240832 },	-- Lord Saltheril
				coord = { 42.7, 47.3, MAP.MIDNIGHT.EVERSONG_WOODS },
			}),
			q(89289, {	-- Favor of the Court
				provider = { "n", 240832 },	-- Lord Saltheril
				coord = { 42.7, 47.3, MAP.MIDNIGHT.EVERSONG_WOODS },
				isWeekly = true,
			}),
		}),
		-- Blood Knights weekly
		n(QUESTS, sharedData({
			provider = { "n", 240835 },	-- Knight-Lord Sunguard
			coord = { 42.4, 46.7, MAP.MIDNIGHT.EVERSONG_WOODS },
			maxReputation =  { FACTION_BLOOD_KNIGHTS, 6 },	-- Luminary
			isWeekly = true,
		}, {
			q(91979),	-- Chop It Down
			q(90574),	-- Fortify the Runestones: Blood Knights
			q(91971, {	-- Hitting the Hammer
				qis = {
					249416,	-- Partially Eaten Rations (QI!)
					249413,	-- Previously Loved Earring (QI!)
					249412,	-- Smelly Left Shoe (QI!)
					249415,	-- Throk's Scroll of Doom (QI!)
				},
				groups = {
					objective(1, {	-- 0/6 Twilight Tokens
						provider = { "i", 249411 },	-- Twilight Tokens
					}),
				},
			}),
			q(91972),	-- Hold the Watch
			q(91977),	-- Less Lawless
			q(91976),	-- Lightbloom Dimmed
			q(91973, {	-- Naga Blade
				objective(1, {	-- 0/7 Naga Scimitar
					providers = {
						{ "i", 249499 },	-- Naga Scimitar
						{ "o", 568483 },	-- Naga Scimitar
					},
					coords = {
						{ 35.0, 68.2, MAP.MIDNIGHT.EVERSONG_WOODS },
						{ 36.0, 68.1, MAP.MIDNIGHT.EVERSONG_WOODS },
						{ 36.6, 68.3, MAP.MIDNIGHT.EVERSONG_WOODS },
						{ 37.2, 68.7, MAP.MIDNIGHT.EVERSONG_WOODS },
					},
				}),
			}),
			q(91974, {	-- Sunfire to the Blade
				groups = {
					objective(1, {	-- 0/10 Twilight intruders purged
						provider = { "i", 249691 },	-- Holy Sunfire
					}),
				},
			}),
			q(91978, {	-- Taxing the Tideborne
				objective(1, {	-- 0/50 Tideborne Doubloon
					providers = {
						{ "i", 249686 },	-- Tideborne Doubloon
						{ "o", 568550 },	-- Sack of Coins
						{ "o", 629446 },	-- Smuggler's Satchel
					},
					coords = {
						{ 37.7, 44.9, MAP.MIDNIGHT.SILVERMOON_CITY },
						{ 37.4, 45.2, MAP.MIDNIGHT.SILVERMOON_CITY },
						{ 39.0, 42.3, MAP.MIDNIGHT.SILVERMOON_CITY },
						{ 39.1, 44.4, MAP.MIDNIGHT.SILVERMOON_CITY },
						{ 39.3, 42.6, MAP.MIDNIGHT.SILVERMOON_CITY },
						{ 40.2, 45.0, MAP.MIDNIGHT.SILVERMOON_CITY },
						{ 40.6, 43.9, MAP.MIDNIGHT.SILVERMOON_CITY },
					},
				}),
			}),
			q(91975, {	-- That's Our Wood
				groups = {
					objective(1, {	-- 0/5 Harvested Lightwood
						provider = { "i", 249407 },	-- Harvested Lightwood
						crs = {
							236372,	-- Amani Feller
							236374,	-- Amani Enforcer
							237344,	-- Amani Watcher
							252521,	-- Amani Watcher
						},
					}),
				},
			}),
		})),
		-- Farstriders weekly
		n(QUESTS, sharedData({
			provider = { "n", 240836 },	-- Ranger-Captain Dawnfletch
			coord = { 42.9, 46.4, MAP.MIDNIGHT.EVERSONG_WOODS },
			maxReputation = { FACTION_FARSTRIDERS, 6 },	-- Luminary
			isWeekly = true,
		}, {
			q(91991, {	-- A Little Errand
				objective(1, {	-- 0/1 Vintner's Golden
					providers = {
						{ "i", 249732 },	-- Vintner's Golden
						{ "o", 568943 },	-- Vintner's Golden
					},
					coord = { 39.9, 60.8, MAP.MIDNIGHT.EVERSONG_WOODS },
				}),
			}),
			q(91988, {	-- Brightwing Conservation
				groups = {
					objective(1, {	-- 0/1 Lure Cerul
						provider = { "i", 249775 },	-- Bright Berry
					}),
					objective(2, {	-- 0/1 Lead Cerul home
						provider = { "n", 249605 },	-- Cerul
					}),
				},
			}),
			q(90575),	-- Fortify the Runestones: Farstriders
			q(91989, {	-- Ghostland Peppers
				objective(1, {	-- 0/12 Ghostland Pepper
					providers = {
						{ "i", 249497 },	-- Ghostland Pepper
						{ "o", 568477 },	-- Ghostland Pepper
					},
				}),
			}),
			q(91983, {	-- Lovely Plumage
				objective(1, {	-- 0/8 Bright Feather
					providers = {
						{ "i", 249439 },	-- Bright Feather
						{ "o", 568241 },	-- Bright Feather
					},
				}),
				o(568241, {	-- Bright Feather
					groups = {
						i(249440),	-- Bright Feather (QI!)
					},
				}),
			}),
			q(91987, {	-- Potted Lashers
				groups = {
					objective(1, {	-- 0/8 Lightblooming Bulb
						provider = { "i", 249418 },	-- Lightblooming Bulb
						crs = {
							237395,	-- Lightbloom Lasher
							241580,	-- Irradiant Overgrowth
							244924,	-- Invasive Prismonia
						},
					}),
				},
			}),
			q(91986, {	-- Put a Little Snap in Their Step
				groups = {
					objective(1, {	-- 0/8 Daggerspine Snapdragons driven mad
						provider = { "i", 249779 },	-- Discordant Tune
					}),
				},
			}),
			q(91984, {	-- Sungrub Silk
				groups = {
					objective(1, {	-- 0/3 Sunsilk
						provider = { "i", 249422 },	-- Sunsilk
						coord = { 48.2, 76.2, MAP.MIDNIGHT.EVERSONG_WOODS },
						cr = 246574,	-- Sungrub
					}),
				},
			}),
			q(91990, {	-- Sunset to Sea
				groups = {
					objective(1, {	-- 0/7 Sea Slugs freed
						provider = { "i", 267040 },	-- Sea Caller
					}),
				},
			}),
			q(91985, {	-- Windrunner Memorabilia
				groups = {
					objective(1, {	-- 0/5 Partially-Used Memento
						provider = { "i", 249542 },	-- Partially-Used Memento
					}),
					o(568507, {	-- Relocation Crate
						coords = {
							{ 36.3, 73.0, MAP.MIDNIGHT.EVERSONG_WOODS },
							{ 36.4, 75.3, MAP.MIDNIGHT.EVERSONG_WOODS },
							{ 36.4, 75.5, MAP.MIDNIGHT.EVERSONG_WOODS },
							{ 36.7, 74.6, MAP.MIDNIGHT.EVERSONG_WOODS },
							{ 37.0, 73.5, MAP.MIDNIGHT.EVERSONG_WOODS },
							{ 37.4, 72.5, MAP.MIDNIGHT.EVERSONG_WOODS },
							{ 37.4, 73.4, MAP.MIDNIGHT.EVERSONG_WOODS },
							{ 37.8, 74.2, MAP.MIDNIGHT.EVERSONG_WOODS },
							{ 37.8, 74.6, MAP.MIDNIGHT.EVERSONG_WOODS },
						},
						groups = {
							i(249527),	-- Elder Painting (QI!)
							i(249553),	-- Lost Mirror (QI!)
							i(249552),	-- Mischievous Mask (QI!)
							i(249531),	-- Mysterious Cube (QI!)
							i(249540),	-- Oddly Sealed Book (QI!)
							i(249543),	-- Special Remedy (QI!)
							i(249554),	-- Variable Timepiece (QI!)
						},
					}),
				},
			}),
		})),
		-- Magisters weekly
		n(QUESTS, sharedData({
			provider = { "n", 240834 },	-- Magistrix Bloodflame
			coord = { 42.6, 46.2, MAP.MIDNIGHT.EVERSONG_WOODS },
			maxReputation = { FACTION_MAGISTERS, 6 },	-- Luminary
			isWeekly = true,
		}, {
			q(91993, {	-- Diminutive Demand
				groups = {
					objective(1, {	-- 0/4 Toads shrunk and captured
						provider = { "i", 249437 },	-- Wand of Diminutive Proportions
					}),
				},
			}),
			q(91996, {	-- Fit for a Magister
				objective(1, {	-- 0/5 Iridescent Mana Silk collected
					provider = { "o", 568256 },	-- Iridescent Mana Silk
					coord = { 46.4, 35.6, MAP.MIDNIGHT.EVERSONG_WOODS },
				}),
				objective(2, {	-- 0/1 Bolt of Mana Silk Cloth
					providers = {
						{ "i", 249445 },	-- Bolt of Mana Silk Cloth
						{ "o", 568276 },	-- Unoccupied Mana Loom
					},
					coord = { 47.0, 36.2, MAP.MIDNIGHT.EVERSONG_WOODS },
				}),
			}),
			q(90573),	-- Fortify the Runestones: Magisters
			q(89277, {	-- Illuminate the Space
				groups = {
					objective(1, {	-- 0/8 Luminous Fibers
						provider = { "i", 239067 },	-- Luminous Fibers
						crs = {
							237395,	-- Lightbloom Lasher
							237402,	-- Lightbloom Petalwing
							237414,	-- Lightbloom Hydra
							240644,	-- Irradiant Thornmaw
							243902,	-- Murderous Lightbloom Hydra
							244383,	-- Lightbloom Monstrosity
							249635,	-- Rampaging Ent
						},
					}),
				},
			}),
			q(89276),	-- Light Snacks
			q(89278),	-- Minding Our Duty
			q(91997, {	-- Power Clean
				groups = {
					objective(1, {	-- 0/5 Inanimate Broom
						provider = { "i", 249452 },	-- Inanimate Broom
						coord = { 57.0, 40.2, MAP.MIDNIGHT.EVERSONG_WOODS },
						cr = 247199,	-- Ornery Sweeper
					}),
				},
			}),
			q(91994, {	-- Pyrepetal Purposes
				groups = {
					objective(1, {	-- 0/5 Eversong Pyrepetal
						providers = {
							{ "i", 249444 },	-- Eversong Pyrepetal
							{ "o", 568246 },	-- Eversong Pyrepetal
						},
					}),
				},
			}),
			q(91995),	-- What Horrible Magic
			q(91992, {	-- Where Has the Wine Gone?
				o_repeated({	-- Mana-Fortified Vintage
					coord = { 43.5, 37.3, MAP.MIDNIGHT.EVERSONG_WOODS },
					groups = {
						i(249421),	-- Mana-Fortified Vintage (QI!)
						o(568213),	-- Mana-Fortified Vintage
						o(568214),	-- Mana-Fortified Vintage
					},
				}),
			}),
		})),
		-- Shades of the Row weekly
		n(QUESTS, sharedData({
			provider = { "n", 240837 },	-- Vyrin the Supplier
			coord = { 42.8, 45.7, MAP.MIDNIGHT.EVERSONG_WOODS },
			maxReputation = { FACTION_SHADES_OF_THE_ROW, 6 },	-- Luminary
			isWeekly = true,
		}, {
			q(91999, {	-- A Bit of Bloodthistle
				groups = {
					objective(1, {	-- 0/5 Fragrant Bloodthistle
						providers = {
							{ "i", 249472 },	-- Fragrant Bloodthistle
							{ "o", 568333 },	-- Fragrant Bloodthistle
						},
					}),
				},
			}),
			q(92003, {	-- Artisanal Replicas
				groups = {
					objective(1, {	-- 0/5 Felo'melorn Replica tested
						provider = { "i", 249688 },	-- Felo'melorn Replica
					}),
				},
			}),
			q(92007, {	-- Begged, Borrowed or Stolen
				objective(3, {	-- 0/1 Chest of Stolen Valuables
					providers = {
						{ "i", 249544 },	-- Chest of Stolen Valuables
						{ "o", 568519 },	-- Chest of Stolen Valuables
					},
					coord = { 57.4, 35.3, MAP.MIDNIGHT.EVERSONG_WOODS },
				}),
			}),
			q(92000),	-- Bring the Ruckus
			q(92002, {	-- Dangerous Showpieces
				groups = {
					objective(1, {	-- 0/6 Twilight Weaponry
						provider = { "i", 249528 },	-- Twilight Weaponry
						crs = {
							242970,	-- Twilight Blade
							242971,	-- Twilight Shadecaster
							242972,	-- Twilight Heavyweight
						},
					}),
				},
			}),
			q(90576),	-- Fortify the Runestones: Shades of the Row
			q(92001, {	-- One Smuggler to Another
				objective(1, {	-- 0/5 Smuggled Goods
					providers = {
						{ "i", 249517 },	-- Smuggled Goods
						{ "o", 568506 },	-- Smuggled Goods
					},
					coords = {
						{ 36.8, 43.7, MAP.MIDNIGHT.EVERSONG_WOODS },
						{ 36.9, 44.8, MAP.MIDNIGHT.EVERSONG_WOODS },
						{ 37.9, 44.4, MAP.MIDNIGHT.EVERSONG_WOODS },
						{ 38.1, 45.4, MAP.MIDNIGHT.EVERSONG_WOODS },
						{ 39.2, 44.4, MAP.MIDNIGHT.EVERSONG_WOODS },
						{ 40.6, 43.9, MAP.MIDNIGHT.EVERSONG_WOODS },
						{ 40.6, 44.9, MAP.MIDNIGHT.EVERSONG_WOODS },
						{ 40.7, 44.6, MAP.MIDNIGHT.EVERSONG_WOODS },
					},
				}),
			}),
			q(92004, {	-- Shady Dealings
				groups = {
					objective(1, {	-- 0/6 Poisonous Frog Secretions
						provider = { "i", 249687 },	-- Poisonous Frog Secretions
						coord = { 56.4, 77.4, MAP.MIDNIGHT.EVERSONG_WOODS },
						cr = 249358,	-- Poisonous Passhopper
					}),
				},
			}),
			q(92005, {	-- Throw The Dice
				groups = {
					objective(1, {	-- 0/12 Naga Fang
						provider = { "i", 249541 },	-- Naga Fang
						crs = {
							239519,	-- Tideborne Smuggler
							239521,	-- Tideborne Freighter
						},
					}),
				},
			}),
			q(92006, {	-- We Need a Refill
				groups = {
					objective(1, {	-- 0/1 Bloodthistle Brandy
						provider = { "i", 249555 },	-- Bloodthistle Brandy
					}),
					objective(2, {	-- 0/1 Mana Burner
						provider = { "i", 249556 },	-- Mana Burner
					}),
					objective(3, {	-- 0/1 Sun-Kissed Tranquilla
						provider = { "i", 249557 },	-- Sun-Kissed Tranquilla
					}),
				},
			}),
		})),
		n(BONUS_OBJECTIVES, {
			q(91966, {	-- Saltheril's Soiree
				sourceQuests = { 89290 },	-- Saltheril's Soiree (AW weekly unlock)
				coord = { 42.7, 47.3, MAP.MIDNIGHT.EVERSONG_WOODS },
				isDaily = true,
				groups = {
					objective(2, {	-- 0/1 Song chosen
						providers = {
							{ "o", 568038 },	-- Farstrider Arrow
							{ "o", 568047 },	-- Marked Card
							{ "o", 568299 },	-- Decorative Shield
						},
						coords = {
							{ 43.0, 47.7, MAP.MIDNIGHT.EVERSONG_WOODS },
							{ 42.8, 46.4, MAP.MIDNIGHT.EVERSONG_WOODS },
							{ 43.4, 47.3, MAP.MIDNIGHT.EVERSONG_WOODS },
						},
					}),
					objective(3, {	-- 0/5 Runaway Tome slain
						provider = { "n", 249396 },	-- Runaway Tome
						coord = { 42.4, 47.0, MAP.MIDNIGHT.EVERSONG_WOODS },
					}),
					objective(4, {	-- 0/5 Unlit Lantern slain
						provider = { "n", 249457 },	-- Unlit Lantern
					}),
				},
			}),
		}),
		n(REWARDS, {
			--Currency
			currency(LATENT_ARCANA),
			currency(BRIMMING_ARCANA),
			i(242241),	-- Latent Arcana
			-- Boxes
			i(269701, {	-- Surplus Bag of Party Favors
				sym = SYM.MIDNIGHT.QUELTHALAS_ZONE_REWARDS,
			}),
			i(268489, {	-- Surplus Bag of Party Favors (Pre-Season)
				timeline = { ADDED_12_0_1_LAUNCH, REMOVED_12_0_1_SEASONSTART },
				sym = SYM.MIDNIGHT.QUELTHALAS_ZONE_REWARDS,
			}),
			i(263465, {	-- Surplus Bag of Party Favors (Season 1)
				timeline = { ADDED_12_0_1_SEASONSTART, REMOVED_12_1_0 },
				sym = SYM.MIDNIGHT.QUELTHALAS_ZONE_REWARDS,
			}),
			i(279522, {	-- Surplus Bag of Party Favors (Season 2)
				timeline = { ADDED_12_1_0, REMOVED_12_2_0 },
				sym = SYM.MIDNIGHT.QUELTHALAS_ZONE_REWARDS,
			}),
		}),
		n(VENDORS, {
			n(242723, {	-- Apprentice Diell <Magister Vendor>
				coord = { 43.5, 47.5, MAP.MIDNIGHT.EVERSONG_WOODS },
				groups = bubbleDownRep(FACTION_MAGISTERS, {
					{		-- Interloper
					}, {	-- Guest
						iensemble(259074, {	-- Ensemble: Magister's Elegant Regalia
							cost = { { "c", BRIMMING_ARCANA, 100 } },
						}),
					}, {	-- Socialite
						i(263225, {	-- Sunlit Glass Mirror (DECOR!)
							cost = { { "c", BRIMMING_ARCANA, 150 } },
						}),
					}, {	-- Trendsetter
						iensemble(259080, {	-- Ensemble: Magister Dignitary's Trappings
							cost = { { "c", BRIMMING_ARCANA, 100 } },
						}),
					}, {	-- Host
						i(259367, {	-- Formula: Animated Sin'dorei Pick (RECIPE!)
							cost = {
								{ "c", ARTISAN_MOXIE.ENCHANTING, 150 },
								{ "c", BRIMMING_ARCANA, 200 },
							},
						}),
						i(263224, {	-- Gentle Floating Planter (DECOR!)
							cost = { { "c", BRIMMING_ARCANA, 150 } },
						}),
					}, {	-- Luminary
						i(264909, {	-- Flicker (PET!)
							cost = { { "c", BRIMMING_ARCANA, 200 } },
						}),
						iensemble(259089, {	-- Ensemble: Magister Socialite's Attire
							cost = { { "c", BRIMMING_ARCANA, 100 } },
						}),
					},
				}),
			}),
			n(242725, {	-- Armorer Goldcrest <Blood Knight Vendor>
				coord = { 43.5, 47.5, MAP.MIDNIGHT.EVERSONG_WOODS },
				groups = bubbleDownRep(FACTION_BLOOD_KNIGHTS, {
					{		-- Interloper
					}, {	-- Guest
						iensemble(259027, {	-- Ensemble: Blood Knight's Elegant Regalia
							cost = { { "c", BRIMMING_ARCANA, 100 } },
						}),
					}, {	-- Socialite
						i(263203, {	-- Rack of Silvermoon Arms (DECOR!)
							cost = { { "c", BRIMMING_ARCANA, 150 } },
						}),
					}, {	-- Trendsetter
						iensemble(259081, {	-- Ensemble: Blood Knight Dignitary's Trappings
							cost = { { "c", BRIMMING_ARCANA, 100 } },
						}),
					}, {	-- Host
						i(265997, {	-- Blood Knight Champion's Tabard (COSMETIC!)
							cost = { { "c", BRIMMING_ARCANA, 100 } },
						}),
						i(259364, {	-- Formula: Animated Sin'dorei Hammer (RECIPE!)
							cost = {
								{ "c", ARTISAN_MOXIE.ENCHANTING, 150 },
								{ "c", BRIMMING_ARCANA, 200 },
							},
						}),
					}, {	-- Luminary
						i(264907, {	-- Blood Knight Recruit's Shield (COSMETIC!)
							cost = { { "c", BRIMMING_ARCANA, 200 } },
						}),
						iensemble(259088, {	-- Ensemble: Blood Knight Socialite's Attire
							cost = { { "c", BRIMMING_ARCANA, 100 } },
						}),
					},
				}),
			}),
			n(242726, {	-- Neriv <Row Vendor>
				coord = { 43.5, 47.7, MAP.MIDNIGHT.EVERSONG_WOODS },
				groups = bubbleDownRep(FACTION_SHADES_OF_THE_ROW, {
					{		-- Interloper
					}, {	-- Guest
						iensemble(259075, {	-- Ensemble: Pilfered Elegant Regalia
							cost = { { "c", BRIMMING_ARCANA, 100 } },
						}),
					}, {	-- Socialite
						i(250772, {	-- Crimson Lightwood Privacy Screen (DECOR!)
							cost = { { "c", BRIMMING_ARCANA, 150 } },
						}),
					}, {	-- Trendsetter
						iensemble(259083, {	-- Ensemble: Pilfered Dignitary's Trappings
							cost = { { "c", BRIMMING_ARCANA, 100 } },
						}),
					}, {	-- Host
						i(259375, {	-- Formula: Self-Pouring Thalassian Sunwine (RECIPE!)
							cost = {
								{ "c", ARTISAN_MOXIE.ENCHANTING, 150 },
								{ "c", BRIMMING_ARCANA, 200 },
							},
						}),
						i(246692, {	-- Murder Row Wine Decanter (DECOR!)
							cost = { { "c", BRIMMING_ARCANA, 150 } },
						}),
					}, {	-- Luminary
						i(264996, {	-- Gilded Sunlance (COSMETIC!)
							cost = { { "c", BRIMMING_ARCANA, 200 } },
						}),
						iensemble(259087, {	-- Ensemble: Pilfered Socialite's Attire
							cost = { { "c", BRIMMING_ARCANA, 100 } },
						}),
					},
				}),
			}),
			n(242724, {	-- Ranger Allorn <Farstrider Vendor>
				coord = { 43.4, 47.6, MAP.MIDNIGHT.EVERSONG_WOODS },
				groups = bubbleDownRep(FACTION_FARSTRIDERS, {
					{		-- Interloper
					}, {	-- Guest
						iensemble(259076, {	-- Ensemble: Farstrider's Elegant Regalia
							cost = { { "c", BRIMMING_ARCANA, 100 } },
						}),
					}, {	-- Socialite
						i(263212, {	-- Farstrider's Comfy Cushion (DECOR!)
							cost = { { "c", BRIMMING_ARCANA, 150 } },
						}),
					}, {	-- Trendsetter
						iensemble(259079, {	-- Ensemble: Farstrider Dignitary's Trappings
							cost = { { "c", BRIMMING_ARCANA, 100 } },
						}),
					}, {	-- Host
						i(263216, {	-- Gilded Lightwood Wardrobe (DECOR!)
							cost = { { "c", BRIMMING_ARCANA, 150 } },
						}),
						i(258505, {	-- Technique: Sin'dorei Phoenix Quill (RECIPE!)
							cost = {
								{ "c", ARTISAN_MOXIE.INSCRIPTION, 150 },
								{ "c", BRIMMING_ARCANA, 200 },
							},
						}),
					}, {	-- Luminary
						i(264997, {	-- Farstriders Quiver (COSMETIC!)
							cost = { { "c", BRIMMING_ARCANA, 200 } },
						}),
						iensemble(259090, {	-- Ensemble: Farstrider Socialite's Attire
							cost = { { "c", BRIMMING_ARCANA, 100 } },
						}),
					},
				}),
			}),
		}),
	}),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.MID, {
	m(MAP.MIDNIGHT.QUELTHALAS, {
		n(SALTHERILS_HAVEN, {
			n(QUESTS, {
				q(95113, name(HEADERS.Item, 269701, {isWeekly=true})),	-- Surplus Bag of Party Favors
				q(89290, name(HEADERS.Quest, 91966, {isWeekly=true})),	-- Account-wide 'Saltheril's Soiree' unlock after picking a faction
				q(96527, name(HEADERS.Currency, 3379, {isWeekly=true})),	-- Bonus Brimming Arcana from first Runestone per week
			}),
		}),
	}),
}));
