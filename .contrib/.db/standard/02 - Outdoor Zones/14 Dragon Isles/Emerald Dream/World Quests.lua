---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(DRAGON_ISLES, EMERALD_DREAM, {
	timeline = { ADDED_10_2_0 },
	groups = {
		n(WORLD_QUESTS, {
			--[[
			sourceQuests = {
				71232,	-- Renown of the Dragon Isles
				DF_ACCOUNT_CAMPAIGN_QUEST,
				75145,	-- In the Wake of the Ashes

				77283 A Multi-Front Battle had to be completed before world quests showed up.
					77572/77887 were additional triggers, so one of them may be an account-wide unlock
			},
			]]--
			groups = {
				n(QUESTS, sharedData({
					isWorldQuest = true,
					maxReputation = { FACTION_DREAM_WARDENS, 20 },
				}, {
					q(76520, {	-- A Shared Dream
						coord = { 63.7, 73.4, EMERALD_DREAM },
						groups = {
							objective(1, {	-- 0/1 Meet Yvelyn
								provider = { "i", 208983 },	-- Yvelyn's Assistance
							}),
							objective(2, {	-- 0/12 Searing-Sun Crow slain
								provider = { "n", 210298 },	-- Searing-Sun Crow
								coord = { 64.0, 75.2, EMERALD_DREAM },
							}),
							objective(3, {	-- 0/1 Avius Flamebeak slain
								provider = { "n", 210305 },	-- Avius Flamebeak
								coord = { 64.0, 75.2, EMERALD_DREAM },
							}),
							objective(4, {	-- 0/1 Oxis of Fire slain
								provider = { "n", 210319 },	-- Oxis of Fire
								coord = { 63.2, 86.6, EMERALD_DREAM },
							}),
							objective(5, {	-- 0/1 Phebis of the Burning Sea slain
								provider = { "n", 210306 },	-- Phebis of the Burning Sea
								coord = { 69.2, 82.2, EMERALD_DREAM },
							}),
							i(208983),	-- Yvelyn''s Assistance (QI!)
						},
					}),
					q(76519, {	-- All The Children
						coord = { 58.2, 51.3, EMERALD_DREAM },
						groups = {
							objective(1, {	-- 0/1 Ephemeral Pear
								providers = {
									{ "i", 208738 },	-- Ephemeral Pear
									{ "o", 407288 },	-- Ephemeral Pear
								},
								coords = {
									{ 55.3, 53.8, EMERALD_DREAM },
									{ 55.4, 52.2, EMERALD_DREAM },
									{ 55.7, 51.1, EMERALD_DREAM },
									{ 56.3, 58.4, EMERALD_DREAM },
									{ 56.4, 53.6, EMERALD_DREAM },
									{ 56.4, 54.6, EMERALD_DREAM },
									{ 56.8, 52.1, EMERALD_DREAM },
									{ 56.9, 55.8, EMERALD_DREAM },
									{ 57.3, 48.9, EMERALD_DREAM },
									{ 57.3, 50.3, EMERALD_DREAM },
								},
							}),
							objective(2, {	-- 0/8 Injured Faerie Whelp Revived
								provider = { "n", 209602 },	-- Injured Faerie Whelp
								coord = { 56.8, 54.0, EMERALD_DREAM },
							}),
							objective(3, {	-- 0/8 Podlings slain
								providers = {
									{ "n", 209630 },	-- Rampaging Podling
									{ "n", 210791 },	-- Podling Gloamtender
								},
								coords = {
									{ 58.4, 50.6, EMERALD_DREAM },
									{ 58.6, 51.2, EMERALD_DREAM },
								},
							}),
						},
					}),
					q(76558, {	-- Base Control
						coord = { 46.2, 28.1, EMERALD_DREAM },
						groups = {
							objective(1, {	-- 0/100% Djaradin forces slain
								providers = {
									{ "n", 208662 },	-- Dreadfire Shalewing
									{ "n", 208661 },	-- Zaqali Lavatongue
									{ "n", 208660 },	-- Zaqali Keeneye
									{ "n", 208659 },	-- Zaqali Ashwarden
									{ "n", 208658 },	-- Moltenbinder's Disciple
									{ "n", 208691 },	-- Sawscale Viper
									{ "n", 208676 },	-- Suffusion Shaper
									{ "n", 208663 },	-- Coalesced Slagwalker
									{ "n", 208664 },	-- Emberspark
									{ "n", 216305 },	-- Smoldering Hound
								},
							}),
						},
					}),
					q(77156, {	-- Botanical Redistribution
						coord = { 25.0, 22.2, EMERALD_DREAM },
					}),
					q(77755, {	-- Breaking Down the Camp
						coord = { 28.9, 26.1, EMERALD_DREAM },
						groups = {
							objective(1, {	-- 0/100% Weaken Enemy Forces
								providers = {
									{ "n", 206597 },	-- Flamesworn Cinderspeaker
									{ "n", 206603 },	-- Flamesworn Boulderfist
									{ "n", 209851 },	-- Flamesworn Ashblade
									{ "n", 206601 },	-- Flamesworn Stonewarden
									{ "n", 208418 },	-- Flamecrested Portalweaver <Druids of the Flame>
									{ "n", 208419 },	-- Flamecrested Portalweaver <Druids of the Flame>
									{ "n", 210999 },	-- Flamecrested Portalweaver <Overachiever>
									{ "o", 406426 },	-- Runestone
									{ "n", 207314 },	-- Roiling Flare
									{ "n", 207313 },	-- Rumbling Basalt
									{ "n", 209553 },	-- Aggressive Flames
									{ "n", 207307 },	-- Hulking Cliffstomper
								},
							}),
						},
					}),
					q(77715, {	-- Bubble Rescue
						coord = { 41.7, 39.7, EMERALD_DREAM },
					}),
					q(76991, {	-- Carpe Diem
						coord = { 39.3, 59.8, EMERALD_DREAM },
					}),
					q(78370, {	-- Claws for Concern
						coord = { 37.7, 67.5, EMERALD_DREAM },
						groups = {
							objective(2, {	-- 0/12 Podling or Umbraclaw slain
								providers = {
									{ "n", 211781 },	-- Invasive Podling
									{ "n", 212028 },	-- Umbraclaw Forager
									{ "n", 212126 },	-- Silvercrest Elder
									{ "n", 212024 },	-- Umbraclaw Silvercrest
									{ "n", 212031 },	-- Umbraclaw Tender
								},
							}),
							ach(19293, {	-- Friends In Feathers
								-- require q(78370) / Claws for Concern
								i(210522),	-- Blueloo (PET!)
								crit(62785, {	-- Beaks
									coord = { 36.9, 65.8, EMERALD_DREAM },
									crs = { 212053 },
								}),
								crit(62776, {	-- Bumbletweet
									coord = { 39.1, 66.0, EMERALD_DREAM },
									crs = { 212042 },
								}),
								crit(62788, {	-- Chickle
									coord = { 36.4, 71.2, EMERALD_DREAM },
									crs = { 212056 },
								}),
								crit(62790, {	-- Eugene
									coord = { 36.4, 62.7, EMERALD_DREAM },
									crs = { 212058 },
								}),
								crit(62775, {	-- Feets
									coord = { 38.4, 69.5, EMERALD_DREAM },
									crs = { 212039 },
								}),
								crit(62779, {	-- Fruffles
									coord = { 39.3, 71.7, EMERALD_DREAM },
									crs = { 212046 },
								}),
								crit(62789, {	-- Fuzz
									coord = { 38.7, 63.5, EMERALD_DREAM },
									crs = { 212057 },
								}),
								crit(62773, {	-- Giblet
									coord = { 35.6, 67.1, EMERALD_DREAM },
									crs = { 212033 },
								}),
								crit(62784, {	-- Hops
									coord = { 37.7, 73.3, EMERALD_DREAM },
									crs = { 212052 },
								}),
								crit(62783, {	-- Meep
									coord = { 35.5, 69.7, EMERALD_DREAM },
									crs = { 212051 },
								}),
								crit(62787, {	-- Moonbeam
									coord = { 36.1, 69.7, EMERALD_DREAM },
									crs = { 212055 },
								}),
								crit(62782, {	-- Owlington
									coord = { 37.4, 72.2, EMERALD_DREAM },
									crs = { 212050 },
								}),
								crit(62777, {	-- Peanut
									coord = { 38.0, 69.0, EMERALD_DREAM },
									crs = { 212044 },
								}),
								crit(62778, {	-- Snoozle
									coord = { 40.4, 71.5, EMERALD_DREAM },
									crs = { 212045 },
								}),
								crit(62780, {	-- Squawkle
									coord = { 36.3, 71.6, EMERALD_DREAM },
									crs = { 212047 },
								}),
								crit(62786, {	-- Squeaky
									coord = { 38.4, 69.3, EMERALD_DREAM },
									crs = { 212054 },
								}),
								crit(62791, {	-- Tickles
									coord = { 38.7, 70.4, EMERALD_DREAM },
									crs = { 212060 },
								}),
								crit(62781, {	-- Wingnut
									coord = { 37.8, 70.2, EMERALD_DREAM },
									crs = { 212049 },
								}),
							}),
						},
					}),
					q(77761, {	-- Documenting a Dream
						coord = { 58.1, 49.6, EMERALD_DREAM },
						groups = {
							objective(1, {	-- 0/1 Ride the Cataloger's Disc
								provider = { "n", 209590 },	-- Cataloger's Disc
							}),
						},
					}),
					q(77765, {	-- Documenting a Dream
						coord = { 38.2, 64.2, EMERALD_DREAM },
						groups = {
							objective(1, {	-- 0/1 Ride the Cataloger's Disc
								provider = { "n", 209783 },	-- Cataloger's Disc
							}),
						},
					}),
					q(76549, {	-- Dreaming in the Dream
						coord = { 54.8, 25.4, EMERALD_DREAM },
					}),
					q(76506, {	-- Dryad Fire Drill
						coord = { 63.1, 72.4, EMERALD_DREAM },
						groups = {
							objective(2, {	-- 0/38 Flame Patch slain
								provider = { "n", 207564 },	-- Flame Patch
							}),
							objective(4, {	-- 0/6 Trapped Dryad rescued
								provider = { "n", 207660 },	-- Trapped Dryad
							}),
						},
					}),
					q(76992, {	-- Fickle Judgment
						coord = { 38.8, 68.6, EMERALD_DREAM },
						groups = {
							objective(1, {	-- 0/8 Podlings Transmogrified
								provider = { "i", 210227 },	-- Q'onzu's Faerie Feather
							}),
							i(210227),	-- Q'onzu's Faerie Feather (QI!)
						},
					}),
					q(77756, {	-- Flight of the Dragons
						coord = { 36.1, 30.1, EMERALD_DREAM },
						groups = {
							objective(1, {	-- 0/1 Summon your Dragonriding Mount or mount Green Dragon
								providers = {
									{ "n", 209167 },	-- Green Dragon
									{ "n", 211776 },	-- Green Dragon
									{ "n", 218484 },	-- Red Drake
									{ "n", 208306 },	-- Faerie Drake
									{ "n", 209956 },	-- Faerie Drake
									{ "n", 217220 },	-- Red Drake
									{ "n", 221699 },	-- Trained Shalewing
								},
							}),
						},
					}),
					q(76526, {	-- In the Trees
						coord = { 64.4, 51.4, EMERALD_DREAM },
						groups = {
							objective(2, {	-- 0/100% Repel enemy forces
								providers = {
									{ "n", 209739 },	-- Siege Deathstalker
									{ "n", 211972 },	-- Runed Flameclaw
									{ "n", 210475 },	-- Rootsear Defiler
									{ "n", 210474 },	-- Searing Doomstinger
									{ "n", 210499 },	-- Searing Flamemaker
								},
							}),
						},
					}),
					q(76562, {	-- Moat Maintenance
						coord = { 51.1, 18.5, EMERALD_DREAM },
						groups = {
							objective(1, {	-- 0/6 Invasive Thornseeker slain
								provider = { "n", 209523 },	-- Invasive Thornseeker
								coord = { 51.8, 18.6, EMERALD_DREAM },
							}),
							objective(2, {	-- 0/6 Beadeye Wavestrider slain
								provider = { "n", 209521 },	-- Beadeye Wavestrider
								coord = { 52.4, 17.2, EMERALD_DREAM },
							}),
						},
					}),
					q(77714, {	-- Nature Sealed
						coord = { 31.1, 26.7, EMERALD_DREAM },
						groups = {
							objective(2, {	-- 0/1 Portal Breacher slain
								provider = { "n", 209821 },	-- Portal Breacher
								coord = { 30.4, 26.4, EMERALD_DREAM },
							}),
						},
					}),
					q(77159, {	-- No Mushroom for Error
						coord = { 52.6, 29.9, EMERALD_DREAM },
					}),
					q(76559, {	-- Our Owllies
						coord = { 54.5, 21.7, EMERALD_DREAM },
					}),
					q(76990, {	-- Portal Panic
						coord = { 36.0, 55.2, EMERALD_DREAM },
						groups = {
							objective(1, {	-- 0/8 Flame Portal Closed
								provider = { "o", 407560 },	-- Flame Portal Closed
								coord = { 36.7, 55.9, EMERALD_DREAM },
							}),
						},
					}),
					q(77754, {	-- Pyromania Problems
						coord = { 42.8, 26.2, EMERALD_DREAM },
						groups = {
							objective(1, {	-- 0/10 Incendiary Elemental slain
								provider = { "n", 210096 },	-- Incendiary Elemental
								coord = { 40.6, 24.6, EMERALD_DREAM },
							}),
						},
					}),
					q(76522, {	-- Reverie Of Battle
						coord = { 64.1, 65.8, EMERALD_DREAM },
						groups = {
							objective(1, {	-- 0/12 Enemy forces slain
								providers = {
									{ "n", 206717 },	-- Invading Earthshaker
									{ "n", 206727 },	-- Zaqali Spearhead
									{ "n", 206805 },	-- Invading Flameclaw
									{ "n", 210103 },	-- Invading Flametail
									{ "n", 206722 },	-- Invading Sparkhewer
									{ "n", 206752 },	-- Invading Squallcaster
									{ "n", 206975 },	-- Invading Flamespeaker
									{ "n", 209129 },	-- Volgoth the Flamebringer
								},
							}),
						},
					}),
					q(76518, {	-- Root Security
						coord = { 58.9, 49.5, EMERALD_DREAM },
						groups = {
							objective(2, {	-- 0/10 Amirdrassil's Roots
								provider = { "n", 209258 },	-- Amirdrassil's Roots
							}),
							objective(4, {	-- 0/6 Rootsear druids slain
								providers = {
									{ "n", 209255 },	-- Rootsear Acolyte
									{ "n", 209256 },	-- Rootsear Defiler
								},
								coords = {
									{ 62.6, 52.0, EMERALD_DREAM },
									{ 63.4, 53.0, EMERALD_DREAM },
								},
							}),
							i(208447),	-- Purifying Tangle (QI!)
						},
					}),
					pvp(q(78215, {	-- Rooted in Danger
						coord = { 44.8, 41.9, EMERALD_DREAM },
					})),
					q(76988, {	-- Sylvan Slalom
						coord = { 34.1, 57.6, EMERALD_DREAM },
					}),
					q(77757, {	-- Terror in Haven
						coord = { 48.7, 38.2, EMERALD_DREAM },
						groups = {
							objective(1, {	-- 0/15 Primalists slain
								providers = {
									{ "n", 209963 },	-- Primalist Pyremancer
									{ "n", 210026 },	-- Primalist Pyremancer
									{ "n", 209962 },	-- Primalist Earthbreaker
									{ "n", 209969 },	-- Primalist Tidesmasher
								},
								coords = {
									{ 47.8, 34.8, EMERALD_DREAM },
									{ 49.8, 35.4, EMERALD_DREAM },
									{ 49.8, 35.2, EMERALD_DREAM },
									{ 50.0, 35.6, EMERALD_DREAM },
								},
							}),
						},
					}),
					q(76989, {	-- Trashing the Camp
						coord = { 38.8, 48.9, EMERALD_DREAM },
						groups = {
							objective(1, {	-- 0/100% Disrupt the Smoldering Copse
								providers = {
									{ "n", 211242 },	-- Roiling Deathstalker
									{ "n", 207101 },	-- Molten Runebear
									{ "n", 206858 },	-- Smoldering Thaumaturge
									{ "n", 206859 },	-- Smoldering Enforcer
									{ "n", 210492 },	-- Fanatical Ritualist
									{ "o", 405364 },	-- Smoldering Supplies
								},
							}),
						},
					}),
					q(76551, {	-- Treasure Diving
						coord = { 51.4, 34.6, EMERALD_DREAM },
						groups = {
							objective(1, {	-- 0/6 Handful of Rubble
								providers = {
									{ "i", 208801 },	-- Handful of Rubble
									{ "o", 407570 },	-- Loose Rubble
								},
								coords = {
									{ 50.1, 30.7, EMERALD_DREAM },
									{ 50.2, 32.2, EMERALD_DREAM },
									{ 50.4, 29.2, EMERALD_DREAM },
									{ 51.2, 34.1, EMERALD_DREAM },
									{ 51.3, 32.2, EMERALD_DREAM },
									{ 51.6, 29.9, EMERALD_DREAM },
									{ 52.4, 31.4, EMERALD_DREAM },
									{ 52.7, 33.4, EMERALD_DREAM },
								},
							}),
							objective(2, {	-- 0/6 Dragon Breath
								provider = { "n", 209575 },	-- Dragon Breath
							}),
						},
					}),
					q(76550, {	-- True Sight
						coord = { 58.1, 49.6, EMERALD_DREAM },
						groups = {
							i(208841),	-- True Sight (QI!)
						},
					}),
					q(76993, {	-- Turtle Power
						coord = { 42.6, 81.6, EMERALD_DREAM },
						groups = {
							objective(1, {	-- 0/8 Cantankerous Turtles Mollified
								provider = { "i", 211302 },	-- Slumberfruit
							}),
							i(211302),	-- Slumberfruit (QI!)
						},
					}),
				})),
			},
		}),
	},
});
