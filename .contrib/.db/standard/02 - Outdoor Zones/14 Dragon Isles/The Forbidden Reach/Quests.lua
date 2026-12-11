---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(DRAGON_ISLES, THE_FORBIDDEN_REACH, {
	timeline = { ADDED_10_0_7 },
	groups = {
		n(QUESTS, {
			header(HEADERS.Achievement, 17739, {	-- Embers of Neltharion
				------ Prologue ------
				q(74381, {	-- Hidden Legacies
					qg = 201398,	-- Kurazidaia <Healing Wings Envoy>
					coord = { 61.0, 26.6, VALDRAKKEN },
				}),
				q(73076, {	-- Return to the Reach
					sourceQuests = { 74381 },	-- Hidden Legacies
					provider = { "n", 201398 },	-- Kurazidaia
					coord = { 60.8, 26.4, VALDRAKKEN },
					groups = {
						i(203646),	-- Primalist Cloak
					},
				}),
				q(75050, {	-- An Eclectic Accord
					sourceQuests = { 73076 },	-- Return to the Reach
					provider = { "n", 199201 },	-- Scalecommander Viridia
					coord = { 34.6, 57.7, THE_FORBIDDEN_REACH },
				}),
				q(74769, {	-- Stemming the Irontide
					sourceQuests = { 73076 },	-- Return to the Reach
					provider = { "n", 199201 },	-- Scalecommander Viridia
					coord = { 34.6, 57.7, THE_FORBIDDEN_REACH },
					groups = {
						objective(1, {	-- 0/10 Irontide Pirates slain
							providers = {
								{ "n", 200849 },	-- Irontide Cutthroat
								{ "n", 200852 },	-- Irontide Crackshot
								{ "n", 200857 },	-- Irontide Squawker
								{ "n", 200850 },	-- Irontide Bulwark
								{ "n", 200853 },	-- Irontide Brinecaster
								{ "n", 200858 },	-- Irontide Crusher
							},
						}),
					},
				}),
				q(73157, {	-- Wings of Mercy
					sourceQuests = { 73076 },	-- Return to the Reach
					provider = { "n", 199201 },	-- Scalecommander Viridia
					coord = { 34.6, 57.7, THE_FORBIDDEN_REACH },
					groups = {
						objective(4, {	-- 0/1 Mender's Signal
							provider = { "i", 202868 },	-- Mender's Signal
						}),
					},
				}),
				q(74847, {	-- Emberthal Awaits
					sourceQuests = {
						75050,	-- An Eclectic Accord
						74769,	-- Stemming the Irontide
						73157,	-- Wings of Mercy
					},
					provider = { "n", 199201 },	-- Scalecommander Viridia
					coord = { 34.6, 57.7, THE_FORBIDDEN_REACH },
					timeline = { REMOVED_10_1_0 },
					groups = {
						i(204276),	-- Untapped Forbidden Knowledge
					},
				}),
				q(72712, {	-- The Best We Have
					sourceQuests = { 73076 },	-- Return to the Reach
					provider = { "n", 199532 },	-- Scalecommander Emberthal
					coord = { 32.6, 60.3, THE_FORBIDDEN_REACH },
				}),
				q(72713, {	-- Inheritance
					sourceQuests = { 72712 },	-- The Best We Have
					provider = { "n", 200403 },	-- Talon Damos
					coord = { 55.0, 37.2, THE_FORBIDDEN_REACH },
					groups = {
						objective(1, {	-- 0/3 Assist Emberthal's Scouts
							providers = {
								{ "o", 384780 },	-- Suspicious Rubble
								{ "o", 384781 },	-- Damaged Tome
							},
							coords = {
								{ 53.7, 39.2, THE_FORBIDDEN_REACH },
								{ 55.0, 37.1, THE_FORBIDDEN_REACH },
							},
						}),
						objective(2, {	-- 0/100% Secure the Lost Atheneum
							providers = {
								{ "n", 200460 },	-- Tarasek Scavenger
								{ "n", 199533 },	-- Invasive Scalecrawler
								{ "n", 200461 },	-- Tarasek Stormcaller
							},
							coords = {
								{ 55.0, 39.6, THE_FORBIDDEN_REACH },
								{ 55.0, 39.0, THE_FORBIDDEN_REACH },
								{ 53.8, 40.4, THE_FORBIDDEN_REACH },
							},
						}),
						objective(3, {	-- 0/1 Skittering Ruinstalker slain
							provider = { "n", 199238 },	-- Skittering Ruinstalker
							coord = { 53.6, 36.4, THE_FORBIDDEN_REACH },
						}),
					},
				}),
				q(72545, {	-- Creche Fallen
					sourceQuests = { 72713 },	-- Inheritance
					provider = { "n", 199531 },	-- Scalecommander Emberthal
					coord = { 55.1, 35.8, THE_FORBIDDEN_REACH },
					groups = {
						objective(1, {	-- 0/1 Horn Signet of Tetsos
							provider = { "i", 203689 },	-- Horn Signet of Tetsos
						}),
						objective(2, {	-- 0/1 Horn Signet of Arrosh
							provider = { "i", 203692 },	-- Horn Signet of Arrosh
						}),
						objective(3, {	-- 0/1 Horn Signet of Ekrati
							provider = { "i", 203697 },	-- Horn Signet of Ekrati
						}),
						objective(4, {	-- 0/1 Horn Signet of Talon Hermin
							provider = { "i", 203698 },	-- Horn Signet of Talon Hermin
						}),
						objective(5, {	-- 0/1 Talon Arrosh slain
							provider = { "n", 199215 },	-- Talon Arrosh
							coord = { 53.8, 36.4, THE_FORBIDDEN_REACH },
						}),
						objective(6, {	-- 0/1 Talon Ekrati slain
							provider = { "n", 205925 },	-- Talon Ekrati
							coord = { 53.6, 39.4, THE_FORBIDDEN_REACH },
						}),
						objective(7, {	-- 0/1 Talon Tetsos slain
							provider = { "n", 199217 },	-- Talon Tetsos
							coord = { 53.8, 36.6, THE_FORBIDDEN_REACH },
						}),
						objective(8, {	-- 0/1 Talon Hermin slain
							provider = { "n", 199218 },	-- Talon Hermin
							coord = { 55.0, 37.0, THE_FORBIDDEN_REACH },
						}),
					},
				}),
				q(73094, {	-- Aiding the Expedition
					sourceQuests = { 72545 },	-- Creche Fallen
					provider = { "n", 199531 },	-- Scalecommander Emberthal
					coord = { 55.1, 35.8, THE_FORBIDDEN_REACH },
				}),
				q(72715, {	-- Keeping the Flame at Bay
					sourceQuests = { 73094 },	-- Aiding the Expedition
					provider = { "n", 199175 },	-- Scalecommander Emberthal
					coord = { 61.4, 61.5, THE_FORBIDDEN_REACH },
					groups = {
						objective(1, {	-- 0/4 Sundered Pillager slain
							provider = { "n", 199374 },	-- Sundered Pillager <The Sundered Flame>
							coord = { 59.0, 63.2, THE_FORBIDDEN_REACH },
						}),
						objective(2, {	-- 0/6 Sundered Ruinstalker slain
							provider = { "n", 199379 },	-- Sundered Ruinstalker <The Sundered Flame>
							coord = { 57.4, 66.2, THE_FORBIDDEN_REACH },
						}),
						objective(3, {	-- 0/1 Winglord Iyazael slain
							provider = { "n", 199401 },	-- Winglord Iyazael <The Sundered Flame>
							coord = { 56.2, 68.2, THE_FORBIDDEN_REACH },
						}),
					},
				}),
				q(72714, {	-- An Interdisciplinary Approach
					sourceQuests = { 73094 },	-- Aiding the Expedition
					provider = { "n", 199520 },	-- Ebyssian
					coord = { 61.6, 61.4, THE_FORBIDDEN_REACH },
					groups = {
						objective(1, {	-- 0/5 Researcher rescued
							provider = { "n", 199358 },	-- Frightened Researcher
							coord = { 59.4, 63.8, THE_FORBIDDEN_REACH },
						}),
					},
				}),
				q(73137, {	-- Chasing the Flame
					sourceQuests = {
						72715,	-- Keeping the Flame at Bay
						72714,	-- An Interdisciplinary Approach
					},
					provider = { "n", 199521 },	-- Scalecommander Emberthal
					coord = { 58.7, 70.2, THE_FORBIDDEN_REACH },
				}),
				q(72717, {	-- A Creche Divided
					sourceQuests = { 73137 },	-- Chasing the Flame
					provider = { "n", 199538 },	-- Scalecommander Emberthal
					coord = { 74.3, 36.9, THE_FORBIDDEN_REACH },
					groups = {
						objective(1, {	-- 0/1 Entrance Explored
							provider = { "o", 385006 },	-- Forbidden Memoir
						}),
						objective(2, {	-- 0/1 Pit Explored
							provider = { "o", 385388 },	-- Forbidden Memoir
						}),
						objective(3, {	-- 0/1 Cavern Explored
							provider = { "o", 385389 },	-- Forbidden Memoir
						}),
						objective(4, {	-- 0/1 Tunnel Explored
							provider = { "o", 385390 },	-- Forbidden Memoir
						}),
						objective(5, {	-- 0/1 Failed Scalecommander Elarthresh slain
							provider = { "n", 201820 },	-- Failed Scalecommander Elarthresh <Cursed Dracthyr>
							coord = { 74.4, 35.8, THE_FORBIDDEN_REACH },
						}),
						objective(6, {	-- 0/1 Failed Scalecommander Haerothal slain
							provider = { "n", 201822 },	-- Failed Scalecommander Haerothal <Cursed Dracthyr>
						}),
						objective(7, {	-- 0/1 Failed Scalecommander Abereth slain
							provider = { "n", 201823 },	-- Failed Scalecommander Abereth <Cursed Dracthyr>
						}),
						i(204182),	-- Cloak of Dark Descent
					},
				}),
				q(73156, {	-- Return to Viridia
					sourceQuests = { 72717 },	-- A Creche Divided
					provider = { "n", 199539 },	-- Scalecommander Emberthal
					coord = { 76.6, 38.6, THE_FORBIDDEN_REACH },
				}),
				------ Continues in Zaralek Cavern ------
			}),
			q(74359, {	-- Plunder Siege
				sourceQuests = {
					75050,	-- An Eclectic Accord
					74769,	-- Stemming the Irontide
					73157,	-- Wings of Mercy
				},
				provider = { "n", 200010 },	-- Atrenosh Hailstone
				coord = { 34.7, 57.6, THE_FORBIDDEN_REACH },
				groups = {
					objective(1, {	-- 0/1 Atrenosh's Journal
						provider = { "i", 203463 },	-- Atrenosh's Journal
						coord = { 16.2, 15.4, THE_FORBIDDEN_REACH },
						cr = 203353,	-- Loot Specialist <Venture Co. Acquisitions>
					}),
				},
			}),
			q(74379, {	-- Still Within Reach
				sourceQuests = {
					75050,	-- An Eclectic Accord
					74769,	-- Stemming the Irontide
					73157,	-- Wings of Mercy
				},
				provider = { "n", 200559 },	-- Treysh
				coord = { 35.6, 59.5, THE_FORBIDDEN_REACH },
				groups = {
					objective(1, {	-- 0/1 Spellsworn Wingcatcher slain
						provider = { "n", 201369 },	-- Spellsworn Wingcatcher
						coord = { 58.8, 57.6, THE_FORBIDDEN_REACH },
					}),
				},
			}),
			-- Evoker Tablets
			q(74866, {	-- Journal Entry: Experiments (A)
				provider = { "i", 204200 },	-- Journal Entry: Experiments [A]
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Journal Entry: Experiments (Provided)
						provider = { "i", 204200 },	-- Journal Entry: Experiments (Provided)
					}),
				},
			}),
			q(73110, {	-- Journal Entry: Experiments (H)
				provider = { "i", 202329 },	-- Journal Entry: Experiments [H]
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Journal Entry: Experiments (Provided)
						provider = { "i", 202329 },	-- Journal Entry: Experiments (Provided)
					}),
				},
			}),
			q(73113, {	-- Journal Entry: Relics (A)
				provider = { "i", 202335 },	-- Journal Entry: Relics [A]
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Journal Entry: Relics (Provided)
						provider = { "i", 202335 },	-- Journal Entry: Relics (Provided)
					}),
				},
			}),
			q(74880, {	-- Journal Entry: Relics (H)
				provider = { "i", 204221 },	-- Journal Entry: Relics [H]
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Journal Entry: Relics (Provided)
						provider = { "i", 204221 },	-- Journal Entry: Relics (Provided)
					}),
				},
			}),
			q(73109, {	-- Receiving Stone: Final Warning (A)
				provider = { "i", 202328 },	-- Receiving Stone: Final Warning [A]
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Receiving Stone: Final Warning (Provided)
						provider = { "i", 202328 },	-- Receiving Stone: Final Warning (Provided)
					}),
				},
			}),
			q(74900, {	-- Receiving Stone: Final Warning (H)
				provider = { "i", 204250 },	-- Receiving Stone: Final Warning [H]
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Receiving Stone: Final Warning (Provided)
						provider = { "i", 204250 },	-- Receiving Stone: Final Warning (Provided)
					}),
				},
			}),
			q(73107, {	-- Sending Stone: Initial Report (A)
				provider = { "i", 202326 },	-- Sending Stone: Initial Report [A]
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Sending Stone: Initial Report (Provided)
						provider = { "i", 202326 },	-- Sending Stone: Initial Report (Provided)
					}),
				},
			}),
			q(74902, {	-- Sending Stone: Initial Report (H)
				provider = { "i", 204252 },	-- Sending Stone: Initial Report [H]
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Sending Stone: Initial Report (Provided)
						provider = { "i", 204252 },	-- Sending Stone: Initial Report (Provided)
					}),
				},
			}),
			q(72944, {	-- Sending Stone: Protest (A)
				provider = { "i", 202203 },	-- Sending Stone: Protest [A]
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Sending Stone: Protest (Provided)
						provider = { "i", 202203 },	-- Sending Stone: Protest (Provided)
					}),
				},
			}),
			q(74901, {	-- Sending Stone: Protest (H)
				provider = { "i", 204251 },	-- Sending Stone: Protest [H]
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Sending Stone: Protest (Provided)
						provider = { "i", 204251 },	-- Sending Stone: Protest (Provided)
					}),
				},
			}),
			-- Envoy
			-- Dragonscale
			q(74908, {	-- New Adventures
				sourceQuests = {
					-- #IF AFTER 11.0.2
					75050,	-- An Eclectic Accord
					74769,	-- Stemming the Irontide
					73157,	-- Wings of Mercy
					-- #ELSE
					74381,	-- Hidden Legacies
					-- #ENDIF
				},
				coord = { 34.2, 59.9, THE_FORBIDDEN_REACH },
			}),
			q(74389, {	-- Filming the Caldera
				sourceQuests = { 74908 },	-- New Adventures
				sourceQuestNumRequired = 0,	-- TODO: This relies on the relevant envoy being unlocked, but we need to map which HQT is which envoy to match them properly
				provider = { "n", 200566 },	-- Cataloger Daela
				coord = { 34.3, 60.0, THE_FORBIDDEN_REACH },
				isDaily = true,
				groups = {
					objective(1, {	-- 0/1 Ride the Cataloger's Gyrocopter
						provider = { "n", 201254 },	-- Cataloger's Gyrocopter
					}),
				},
			}),
			q(74118, {	-- Spelunking the Den
				sourceQuests = { 74908 },	-- New Adventures
				sourceQuestNumRequired = 0,	-- TODO: This relies on the relevant envoy being unlocked, but we need to map which HQT is which envoy to match them properly
				provider = { "n", 200566 },	-- Cataloger Daela
				coord = { 34.3, 60.0, THE_FORBIDDEN_REACH },
				isDaily = true,
				groups = {
					objective(1, {	-- 0/1 Grapple onto the Expedition Climbing Hook
						provider = { "o", 386217 },	-- Climbing Gear
						coord = { 42.5, 61.0, THE_FORBIDDEN_REACH },
					}),
					objective(2, {	-- 0/1 Primalist Cache Key
						provider = { "i", 204561 },	-- Primalist Cache Key
					}),
					objective(3, {	-- 0/1 Primalist Scriptures
						provider = { "i", 204852 },	-- Primalist Scriptures
					}),
					i(204561),	-- Primalist Cache Key
					i(204852),	-- Primalist Scriptures
				},
			}),
			-- Iskaara
			q(74909, {	-- New Catches
				sourceQuests = {
					-- #IF AFTER 11.0.2
					75050,	-- An Eclectic Accord
					74769,	-- Stemming the Irontide
					73157,	-- Wings of Mercy
					-- #ELSE
					74381,	-- Hidden Legacies
					-- #ENDIF
				},
				coord = { 34.2, 59.9, THE_FORBIDDEN_REACH },
			}),
			q(74119, {	-- Angler's Challenge
				sourceQuests = { 74909 },	-- New Catches
				sourceQuestNumRequired = 0,	-- TODO: This relies on the relevant envoy being unlocked, but we need to map which HQT is which envoy to match them properly
				provider = { "n", 200562 },	-- Turik
				coord = { 34.2, 60.0, THE_FORBIDDEN_REACH },
				isDaily = true,
			}),
			q(74391, {	-- Harpooner's Challenge
				sourceQuests = { 74909 },	-- New Catches
				sourceQuestNumRequired = 0,	-- TODO: This relies on the relevant envoy being unlocked, but we need to map which HQT is which envoy to match them properly
				provider = { "n", 200562 },	-- Turik
				coord = { 34.2, 60.0, THE_FORBIDDEN_REACH },
				isDaily = true,
				groups = {
					objective(2, {	-- 0/3 Lunker Morsel
						provider = { "i", 204093 },	-- Lunker Morsel
						crs = {
							191951,	-- Massive Thresher <Lunker>
							192919,	-- Gigantic Thresher <Lunker>
						},
					}),
				},
			}),
			-- Maruuk
			q(74910, {	-- New Foes
				sourceQuests = {
					-- #IF AFTER 11.0.2
					75050,	-- An Eclectic Accord
					74769,	-- Stemming the Irontide
					73157,	-- Wings of Mercy
					-- #ELSE
					74381,	-- Hidden Legacies
					-- #ENDIF
				},
				coord = { 34.2, 59.9, THE_FORBIDDEN_REACH },
			}),
			q(74390, {	-- Brutal Prey
				sourceQuests = { 74910 },	-- New Foes
				sourceQuestNumRequired = 0,	-- TODO: This relies on the relevant envoy being unlocked, but we need to map which HQT is which envoy to match them properly
				provider = { "n", 200564 },	-- Storykeeper Ashekh
				coord = { 34.1, 59.9, THE_FORBIDDEN_REACH },
				isDaily = true,
				groups = {
					objective(1, {	-- 0/5 Elite creatures slain in Forbidden Reach
						providers = {
							{ "n", 186230 },	-- Wizened Stormrider <Primalists>
							{ "n", 198658 },	-- Elder Sea Turtle
							{ "n", 198704 },	-- Wizened Stormrider <Primalists>
							{ "n", 198778 },	-- Elder Sea Turtle
							{ "n", 200325 },	-- Primal Stonescale <T3 Elite (10/4)>
							{ "n", 200347 },	-- Naga Tidelord <T3 Elite Melee (10/3)>
							{ "n", 200581 },	-- Primal Stonescale
							{ "n", 200594 },	-- Veteran Flameguard
							{ "n", 200894 },	-- Primal Frostback
							{ "n", 201298 },	-- Drowned Pillager
							{ "n", 201308 },	-- Scythid Aggressor
							{ "n", 191724 },	-- A Very Hungry and Happy Proto-Drake
						},
					}),
				},
			}),
			q(74117, {	-- Rare Prey
				sourceQuests = { 74910 },	-- New Foes
				sourceQuestNumRequired = 0,	-- TODO: This relies on the relevant envoy being unlocked, but we need to map which HQT is which envoy to match them properly
				provider = { "n", 200564 },	-- Storykeeper Ashekh
				coord = { 34.1, 59.9, THE_FORBIDDEN_REACH },
				isDaily = true,
				groups = {
					objective(1, {	-- 0/2 Rare elite creatures hunted down
						providers = {
							{ "n", 199163 },	-- Vinyeti <Rare Elite Placeholder>
							{ "n", 200600 },	-- Reisa the Drowned
							{ "n", 200721 },	-- Grugoth the Hullcrusher <Scourge of the Coast>
							{ "n", 200956 },	-- Ookbeard <Irontide "Captain">
							{ "n", 201013 },	-- Wyrmslayer Angvardi
							{ "n", 203674 },	-- Duzalgor <Guardian of the Noxious Brood>
							{ "n", 200537 },	-- Gahz'raxes <Spawn of Gahz'ragon>
							{ "n", 200610 },	-- Duzalgor <Guardian of the Noxious Brood>
							{ "n", 200885 },	-- Lady Shaz'ra
							{ "n", 200960 },	-- Warden Entrix <Hand of Lapisagos>
							{ "n", 201181 },	-- Mad-Eye Carrey <Irontide Captain>
							{ "n", 200579 },	-- Ishyra <Maiden of Discernment>
						},
					}),
				},
			}),
			-- Valdrakken
			q(74911, {	-- New Horizons
				sourceQuests = {
					-- #IF AFTER 11.0.2
					75050,	-- An Eclectic Accord
					74769,	-- Stemming the Irontide
					73157,	-- Wings of Mercy
					-- #ELSE
					74381,	-- Hidden Legacies
					-- #ENDIF
				},
				coord = { 34.2, 59.9, THE_FORBIDDEN_REACH },
			}),
			q(75261, {	-- Reach Center
				sourceQuests = { 74911 },	-- New Horizons
				sourceQuestNumRequired = 0,	-- TODO: This relies on the relevant envoy being unlocked, but we need to map which HQT is which envoy to match them properly
				provider = { "n", 200563 },	-- Kraxxus
				coord = { 34.0, 59.8, THE_FORBIDDEN_REACH },
				isDaily = true,
			}),
			q(75263, {	-- Reach South
				sourceQuests = { 74911 },	-- New Horizons
				sourceQuestNumRequired = 0,	-- TODO: This relies on the relevant envoy being unlocked, but we need to map which HQT is which envoy to match them properly
				provider = { "n", 200563 },	-- Kraxxus
				coord = { 34.0, 59.8, THE_FORBIDDEN_REACH },
				isDaily = true,
			}),
			q(75237, {	-- Reach West
				sourceQuests = { 74911 },	-- New Horizons
				sourceQuestNumRequired = 0,	-- TODO: This relies on the relevant envoy being unlocked, but we need to map which HQT is which envoy to match them properly
				provider = { "n", 200563 },	-- Kraxxus
				coord = { 34.0, 59.8, THE_FORBIDDEN_REACH },
				isDaily = true,
			}),
			-- Augmentation Evoker questline
			q(72513, {	-- Our Destiny
				description = "You get this anywhere in the Dragon Isles when you specialize in Augmentation for the first time.",
				races = { DRACTHYR_ALLIANCE, DRACTHYR_HORDE },
				timeline = { ADDED_10_1_5 },
			}),
			q(72514, {	-- The High Creche
				sourceQuests = { 72513 },	-- Our Destiny
				provider = { "n", 199135 },	-- Scalecommander Emberthal
				coord = { 58.6, 68.5, THE_FORBIDDEN_REACH },
				races = { DRACTHYR_ALLIANCE, DRACTHYR_HORDE },
				timeline = { ADDED_10_1_5 },
			}),
			q(72515, {	-- Augmenting a Dragon
				sourceQuests = { 72514 },	-- The High Creche
				provider = { "n", 199141 },	-- Scalecommander Emberthal
				coord = { 58.7, 70.4, THE_FORBIDDEN_REACH },
				races = { DRACTHYR_ALLIANCE, DRACTHYR_HORDE },
				timeline = { ADDED_10_1_5 },
				groups = {
					objective(1, {	-- 0/1 Speak with Ebyssian to initiate the ritual
						provider = { "n", 199144 },	-- Ebyssian
						coord = { 58.6, 70.6, THE_FORBIDDEN_REACH },
					}),
					objective(2, {	-- 0/1 Adamanthia subdued
						provider = { "n", 198921 },	-- Adamanthia
						coord = { 58.8, 71.0, THE_FORBIDDEN_REACH },
					}),
					i(249549, {	-- Draconic Crafter's Table (DECOR!)
						timeline = { ADDED_11_2_7 },
					}),
					i(205162),	-- Nelthara (PET!)
				},
			}),
		}),
		n(BONUS_OBJECTIVES, {
			q(74377, {	-- Capsize a Crab
				coord = { 37.4, 81.7, THE_FORBIDDEN_REACH },
				groups = {
					objective(1, {	-- 0/1 Karkinus the Capsizer slain
						provider = { "n", 200907 },	-- Karkinus the Capsizer
						coord = { 37.2, 81.4, THE_FORBIDDEN_REACH },
					}),
				},
			}),
		}),
		n(QUESTS, sharedData({
				isWeekly = true,
				sourceQuests = {
					-- #IF AFTER 11.0.2
					75050,	-- An Eclectic Accord
					74769,	-- Stemming the Irontide
					73157,	-- Wings of Mercy
					-- #ELSE
					74381,	-- Hidden Legacies
					-- #ENDIF
				},}, {
			q(75025, {	-- A Good Day for Rolling
				provider = { "n", 201291 },	-- Cataloger Coralie
				coord = { 34.4, 59.3, THE_FORBIDDEN_REACH },
				groups = {
					objective(1, {	-- 0/14 Overcharged critters saved
						provider = { "n", 202970 },	-- Overcharged Flying Squirrel
						coord = { 61.6, 27.0, THE_FORBIDDEN_REACH },
					}),
				},
			}),
			q(73142, {	-- Busting Blues
				provider = { "n", 199199 },	-- Scalecommander Cindrethresh
				coord = { 35.3, 59.5, THE_FORBIDDEN_REACH },
				groups = {
					objective(1, {	-- 0/10 Arcane Focus
						provider = { "i", 202362 },	-- Arcane Focus
						crs = {
							200587,	-- Spellsworn Crechebound
							200598,	-- Spellsworn Construct
							200720,	-- Arcane Revenant
							200736,	-- Weyrn Spellslinger
						},
					}),
				},
			}),
			q(73189, {	-- Creche Cache
				provider = { "n", 200727 },	-- Volethi
				coord = { 32.4, 52.9, THE_FORBIDDEN_REACH },
				qi = 202620,	-- Toxin Antidote (PQI!)
				groups = {
					objective(1, {	-- 0/6 Mender Supplies
						providers = {
							{ "i", 202619 },	-- Mender Supplies
							{ "o", 385990 },	-- Mender Supplies
						},
						coord = { 33.8, 56.2, 2101 },
					}),
					i(203657),	-- Toxin Antidote (QI!)
				},
			}),
			q(73139, {	-- Deep Sea Supplies
				provider = { "n", 200558 },	-- Tukkaraq
				coord = { 31.8, 54.2, THE_FORBIDDEN_REACH },
				groups = {
					objective(1, {	-- 0/50 Farscale Supplies
						providers = {
							{ "i", 202361 },	-- Farscale Supplies
							{ "o", 385914 },	-- Farscale Supply Chest
						},
						coord = { 74.8, 66.5, THE_FORBIDDEN_REACH },
					}),
					objective(2, {	-- 0/1 Farscale Tidelord slain
						provider = { "n", 200488 },	-- Farscale Tidelord
						coord = { 74.6, 66.8, THE_FORBIDDEN_REACH },
					}),
					i(202361),	-- Farscale Supplies
				},
			}),
			q(73715, {	-- Driftwood Derby
				provider = { "n", 200558 },	-- Tukkaraq
				coord = { 31.8, 54.2, THE_FORBIDDEN_REACH },
				groups = {
					objective(1, {	-- 0/1 Board Tukkaraq's Boat
						provider = { "n", 201122 },	-- Tukkaraq's Boat
						coord = { 36.4, 57.6, THE_FORBIDDEN_REACH },
					}),
					objective(2, {	-- 0/24 Driftwood Netted
						provider = { "n", 201138 },	-- Driftwood
						coord = { 27.0, 45.4, THE_FORBIDDEN_REACH },
					}),
				},
			}),
			q(73141, {	-- Everburning Embers
				provider = { "n", 200558 },	-- Tukkaraq
				coord = { 31.8, 54.2, THE_FORBIDDEN_REACH },
				groups = {
					objective(1, {	-- 0/14 Everburning Ember
						provider = { "i", 202364 },	-- Everburning Ember
						cr = 200911,	-- Volcanakk
					}),
					i(202364),	-- Everburning Ember
				},
			}),
			q(73178, {	-- Hands Off Our Booty!
				provider = { "n", 199204 },	-- Scalecommander Azurathel
				coord = { 35.4, 58.6, THE_FORBIDDEN_REACH },
				groups = {
					objective(1, {	-- 0/10 Irontide Cutthroat slain
						providers = {
							{ "n", 200849 },	-- Irontide Cutthroat
							{ "n", 200852 },	-- Irontide Crackshot
							{ "n", 200857 },	-- Irontide Squawker
							{ "n", 200850 },	-- Irontide Bulwark
							{ "n", 200853 },	-- Irontide Brinecaster
							{ "n", 200858 },	-- Irontide Crusher
						},
					}),
					objective(2, {	-- 0/10 Stolen Goods
						providers = {
							{ "i", 202647 },	-- Stolen Goods
							{ "o", 385999 },	-- Stolen Booty
						},
					}),
				},
			}),
			q(73191, {	-- Snake Wrangling
				provider = { "n", 201291 },	-- Cataloger Coralie
				coord = { 34.4, 59.3, THE_FORBIDDEN_REACH },
				groups = {
					objective(1, {	-- 0/6 Toxic Watersnake collected
						provider = { "n", 201032 },	-- Toxic Watersnake
					}),
				},
			}),
			q(73179, {	-- Soupocalypse Now!
				provider = { "n", 199199 },	-- Scalecommander Cindrethresh
				coord = { 35.3, 59.5, THE_FORBIDDEN_REACH },
				groups = {
					objective(2, {	-- 0/1 Glider taken
						provider = { "n", 201376 },	-- Morqut Glider
						coord = { 35.6, 59.0, THE_FORBIDDEN_REACH },
					}),
					objective(3, {	-- 0/50 Irontide Invader slain
						providers = {
							{ "n", 200986 },	-- Irontide Invader
							{ "n", 200990 },	-- Irontide Invader
							{ "n", 200991 },	-- Irontide Invader
							{ "n", 200992 },	-- Irontide Invader
						},
					}),
				},
			}),
			q(73140, {	-- Sunder the Crater
				provider = { "n", 199204 },	-- Scalecommander Azurathel
				coord = { 35.4, 58.6, THE_FORBIDDEN_REACH },
				groups = {
					objective(1, {	-- 0/8 Air or Earth Primalists slain
						providers = {
							{ "n", 200542 },	-- Primalist Galestriker
							{ "n", 200545 },	-- Primalist Rockfury
							{ "n", 200543 },	-- Primalist Windweaver
							{ "n", 200546 },	-- Primalist Stonewarder
							{ "n", 200711 },	-- Adept Stormbringer
						},
					}),
					objective(2, {	-- 0/6 Primalist Totems destroyed
						providers = {
							{ "n", 200706 },	-- Primalist Totem
							{ "n", 200708 },	-- Primalist Totem
							{ "n", 200711 },	-- Adept Stormbringer
						},
						coords = {
							{ 69.6, 59.6, THE_FORBIDDEN_REACH },
							{ 73.0, 56.4, THE_FORBIDDEN_REACH },
						},
					}),
				},
			}),
			q(75024, {	-- Sneaky Pebbles
				provider = { "n", 200727 },	-- Volethi
				coord = { 32.4, 52.9, THE_FORBIDDEN_REACH },
			}),
			q(73694, {	-- Stuck in Stasis
				provider = { "n", 199201 },	-- Scalecommander Viridia
				coord = { 34.6, 57.7, THE_FORBIDDEN_REACH },
				groups = {
					objective(2, {	-- 0/6 Imprisoned Dracthyr freed
						providers = {
							{ "n", 201060 },	-- Imprisoned Dracthyr
							{ "n", 201084 },	-- Imprisoned Dracthyr
						},
						coord = { 60.8, 37.6, THE_FORBIDDEN_REACH },
					}),
					objective(3, {	-- 0/10 Ice Primalists slain
						providers = {
							{ "n", 201033 },	-- Primalist Frostslinger
							{ "n", 201035 },	-- Tarasek Frostclaw
							{ "n", 201034 },	-- Ice Elemental
							{ "n", 201036 },	-- Primalist Hailcrasher
						},
						coords = {
							{ 60.6, 37.8, THE_FORBIDDEN_REACH },
							{ 60.4, 38.4, THE_FORBIDDEN_REACH },
						},
					}),
				},
			}),
			q(73398, {	-- Too Far Forward
				provider = { "n", 199204 },	-- Scalecommander Azurathel
				coord = { 35.4, 58.6, THE_FORBIDDEN_REACH },
				groups = {
					objective(1, {	-- 0/8 Injured Dracthyr healed
						providers = {
							{ "n", 201011 },	-- Obsidian Warder
							{ "n", 201012 },	-- Dark Talon
						},
						coords = {
							{ 58.6, 63.6, THE_FORBIDDEN_REACH },
							{ 59.4, 63.8, THE_FORBIDDEN_REACH },
						},
					}),
					objective(2, {	-- 0/10 Sundered Flame slain
						providers = {
							{ "n", 199374 },	-- Sundered Pillager <The Sundered Flame>
							{ "n", 199401 },	-- Winglord Iyazael <The Sundered Flame>
							{ "n", 201307 },	-- Sundered Despoiler <The Sundered Flame>
							{ "n", 199379 },	-- Sundered Ruinstalker <The Sundered Flame>
							{ "n", 203738 },	-- Sundered Ambusher <The Sundered Flame>
						},
					}),
					i(202874),	-- Healing Draught
				},
			}),
			q(73190, {	-- Toxic Infestation
				provider = { "n", 199199 },	-- Scalecommander Cindrethresh
				coord = { 35.3, 59.5, THE_FORBIDDEN_REACH },
				groups = {
					objective(1, {	-- 0/24 Dragonbane Beetle slain
						provider = { "n", 198792 },	-- Dragonbane Beetle
						coord = { 39.6, 31.2, THE_FORBIDDEN_REACH },
					}),
					objective(2, {	-- 0/1 Pestilent Pincher slain
						provider = { "n", 200910 },	-- Pestilent Pincher
						coord = { 41.0, 35.8, THE_FORBIDDEN_REACH },
					}),
				},
			}),
			q(73194, {	-- Up Close and Personal
				provider = { "n", 199199 },	-- Scalecommander Cindrethresh
				coord = { 35.3, 59.5, THE_FORBIDDEN_REACH },
				groups = {
					objective(1, {	-- 0/1 Proto-dragon slain with Proto-Killing Spear
						provider = { "i", 202642 },	-- Proto-Killing Spear
					}),
					objective(2, {	-- 0/1 Primal Stonescale slain
						provider = { "n", 200581 },	-- Primal Stonescale
						coord = { 63.6, 50.6, THE_FORBIDDEN_REACH },
					}),
					objective(3, {	-- 0/1 Primal Frostback slain
						provider = { "n", 200894 },	-- Primal Frostback
						coord = { 60.6, 36.8, THE_FORBIDDEN_REACH },
					}),
					objective(4, {	-- 0/1 Primal Magmawing slain
						provider = { "n", 200890 },	-- Primal Magmawing
						coord = { 72.4, 52.8, THE_FORBIDDEN_REACH },
					}),
					objective(5, {	-- 0/1 Primal Stormtalon slain
						provider = { "n", 200583 },	-- Primal Stormtalon
						coord = { 63.2, 54.0, THE_FORBIDDEN_REACH },
					}),
					i(202642),	-- Proto-Killing Spear
				},
			}),
			q(75026, {	-- Up to the Highest Height!
				provider = { "n", 200558 },	-- Tukkaraq
				coord = { 34.4, 58.6, THE_FORBIDDEN_REACH },
				groups = {
					objective(1, {	-- 0/12 Kite pieces collected
						provider = { "n", 203134 },	-- Broken Kite Piece
						coord = { 31.4, 60.2, THE_FORBIDDEN_REACH },
					}),
				},
			}),
		})),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.DF, {
	m(DRAGON_ISLES, {
		m(THE_FORBIDDEN_REACH, {
			n(QUESTS, {
				timeline = { ADDED_10_0_7 },
				groups = {
					q(74767),	-- Valdrakken Accord Envoy Tasks Unlock (spellID 402876)
					q(74766),	-- Maruuk Centaur Envoy Tasks Unlock (spellID 402875)
					q(74765),	-- Iskaara Tuskarr Envoy Tasks Unlock (spellID 402874)
					q(74764),	-- Dragonscale Expedition Envoy Tasks Unlock (spellID 402873)
					q(75240),	-- Unlocking Researcher Imareth as a vendor (spellID 406060)
				},
			}),
		}),
	}),
}));
