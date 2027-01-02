---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local REQUIRES_TENTATIVE_REPUTATION_WITH_VENARI_DESCRIPTION = createLocalizationString({
	readable = "Requires Tentative reputation with Ve'nari.",
	constant = "REQUIRES_TENTATIVE_REPUTATION_WITH_VENARI_DESCRIPTION",
	export = true,
	text = {
		en = "Requires Tentative reputation with Ve'nari.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要与威·娜莉的声望达到“犹豫”。",
		-- TODO: tw = "",
	},
});
local REQUIRES_AMBIVALENT_REPUTATION_WITH_VENARI_DESCRIPTION = createLocalizationString({
	readable = "Requires Ambivalent reputation with Ve'nari.",
	constant = "REQUIRES_AMBIVALENT_REPUTATION_WITH_VENARI_DESCRIPTION",
	export = true,
	text = {
		en = "Requires Ambivalent reputation with Ve'nari.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要与威·娜莉的声望达到“纠结”。",
		-- TODO: tw = "",
	},
});
local REQUIRES_APPRECIATIVE_REPUTATION_WITH_VENARI_DESCRIPTION = createLocalizationString({
	readable = "Requires Appreciative reputation with Ve'nari.",
	constant = "REQUIRES_APPRECIATIVE_REPUTATION_WITH_VENARI_DESCRIPTION",
	export = true,
	text = {
		en = "Requires Appreciative reputation with Ve'nari.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要与威·娜莉的声望达到“欣赏”。",
		-- TODO: tw = "",
	},
});

maproot(SHADOWLANDS, THE_MAW, {
	timeline = { ADDED_9_0_2_LAUNCH },
	groups = {
		n(QUESTS, {
			header(HEADERS.Achievement, 14334, {	-- Into the Maw
				q(60545, {	-- A Chilling Summons [A]
					-- #IF AFTER DF
					-- was a push-quest during SL right?
					coord = { 76.3, 42.7, STORMWIND_CITY },
					provider = { "n", 176554 },	-- Highlord Darion Mograine
					-- #ENDIF
					maps = {
						1681,	-- Icecrown Citadel (Lower Acherus)
						1682,	-- Icecrown Citadel (Upper Acherus)
						1360,	-- Icecrown Citadel (The Frozen Throne)
					},
					races = ALLIANCE_ONLY,
				}),
				q(61874, {	-- A Chilling Summons [H]
					-- #IF AFTER DF
					-- was a push-quest during SL right?
					coord = { 50.3, 76.9, ORGRIMMAR },
					provider = { "n", 176554 },	-- Highlord Darion Mograine
					-- #ENDIF
					maps = {
						1681,	-- Icecrown Citadel (Lower Acherus)
						1682,	-- Icecrown Citadel (Upper Acherus)
						1360,	-- Icecrown Citadel (The Frozen Throne)
					},
					races = HORDE_ONLY,
				}),
				q(59751, {	-- Through the Shattered Sky
					sourceQuests = {
						60545,	-- A Chilling Summons [A]
						61874,	-- A Chilling Summons [H]
					},
					provider = { "n", 169076 },	-- Highlord Bolvar Fordragon
					maps = {
						1681,	-- Icecrown Citadel (Lower Acherus)
						1682,	-- Icecrown Citadel (Upper Acherus)
						1360,	-- Icecrown Citadel (The Frozen Throne)
					},
					groups = {
						objective(1, {	-- 0/1 Hear Bolvar's instructions
							provider = { "n", 169076 },	-- Highlord Bolvar Fordragon <Knights of the Ebon Blade>
						}),
						objective(2, {	-- 0/1 First shard placed
							provider = { "n", 169095 },	-- Shard of Domination
						}),
						objective(3, {	-- 0/1 Second shard placed
							provider = { "n", 169098 },	-- Shard of Domination
						}),
						objective(4, {	-- 0/1 Third shard placed
							provider = { "n", 169100 },	-- Shard of Domination
						}),
						objective(5, {	-- 0/1 Fourth shard placed
							provider = { "n", 169101 },	-- Shard of Domination
						}),
					},
				}),
				q(59752, {	-- A Fractured Blade
					sourceQuests = { 59751 },	-- Through the Shattered Sky
					provider = { "n", 165918 },	-- Highlord Darion Mograine
					coord = { 19.2, 57.0, 1648 },	-- pre-SL scenario
					groups = {
						objective(1, {	-- 0/10 Death Knight rallied
							provider = { "n", 166605 },	-- Knight of the Ebon Blade
						}),
					},
				}),
				q(59907, {	-- Mawsworn Menace
					sourceQuests = { 59751 },	-- Through the Shattered Sky
					provider = { "n", 166723 },	-- Highlord Darion Morgraine
					coord = { 19.2, 57.0, 1648 },	-- pre-SL scenario
					groups = {
						objective(1, {	-- 0/8 Mawsworn forces slain
							providers = {
								{ "n", 165860 },	-- Mawsworn Guard
								{ "n", 165992 },	-- Mawsworn Soulrender
								{ "n", 167942 },	-- Mawsworn Willbreaker
								{ "n", 179771 },	-- Mawsworn Ruiner
								{ "n", 165974 },	-- Crucible Seeker
								{ "n", 166612 },	-- Mawsworn Ruiner
								{ "n", 174855 },	-- Crucible Seeker
							},
						}),
					},
				}),
				q(59753, {	-- Ruiner's End
					sourceQuests = { 59751 },	-- Through the Shattered Sky
					provider = { "n", 170624 },	-- Wilona Thorne
					coord = { 22.7, 51.9, 1648 },	-- pre-SL scenario
					groups = {
						objective(1, {	-- 0/1 Ruiner Maroth slain
							provider = { "n", 166714 },	-- Ruiner Maroth
						}),
						objective(2, {	-- 0/1 Regroup with Mograine
							provider = { "n", 165918 },	-- Highlord Darion Mograine <Horseman of the Ebon Blade>
						}),
					},
				}),
				q(59914, {	-- Fear to Tread
					sourceQuests = {
						59752,	-- A Fractured Blade
						59907,	-- Mawsworn Menace
						59753,	-- Ruiner's End
					},
					provider = { "n", 165918 },	-- Highlord Darion Mograine
					coord = { 21.5, 41.7, 1648 },	-- pre-SL scenario
					groups = {
						objective(4, {	-- 0/1 Jaina found
							provider = { "n", 166980 },	-- Lady Jaina Proudmoore
						}),
					},
				}),
				q(59754, {	-- On Blackened Wings
					sourceQuests = { 59914 },	-- Fear to Tread
					provider = { "n", 166980 },	-- Lady Jaina Proudmoore
					coord = { 22.2, 33.0, 1648 },	-- pre-SL scenario
					groups = {
						objective(1, {	-- 0/1 Follow Jaina
							provider = { "n", 166980 },	-- Lady Jaina Proudmoore
						}),
						objective(2, {	-- 0/6 Mawsworn Harbinger slain
							providers = {
								{ "n", 165983 },	-- Mawsworn Harbinger
								{ "n", 177071 },	-- Mawsworn Harbinger
							},
						}),
						objective(3, {	-- 0/5 Mawsworn Harbinger slain
							providers = {
								{ "n", 165983 },	-- Mawsworn Harbinger
								{ "n", 177071 },	-- Mawsworn Harbinger
							},
						}),
						objective(4, {	-- 0/3 Mawsworn Harbinger slain
							providers = {
								{ "n", 165983 },	-- Mawsworn Harbinger
								{ "n", 177071 },	-- Mawsworn Harbinger
							},
						}),
					},
				}),
				q(59755, {	-- A Flight from Darkness
					sourceQuests = { 59754 },	-- On Blackened Wings
					provider = { "n", 166980 },	-- Lady Jaina Proudmoore
					coord = { 23.1, 31.6, 1648 },	-- pre-SL scenario
					groups = {
						objective(1, {	-- 0/1 Escort Jaina to Forlorn Respite
							provider = { "n", 167154 },	-- Lady Jaina Proudmoore
						}),
					},
				}),
				q(59756, {	-- A Moment's Respite
					sourceQuests = { 59755 },	-- A Flight from Darkness
					provider = { "n", 166980 },	-- Lady Jaina Proudmoore
					coord = { 24.4, 36.2, 1648 },	-- pre-SL scenario
					groups = {
						objective(1, {	-- 0/1 Speak to Jaina
							provider = { "n", 166980 },	-- Lady Jaina Proudmoore
						}),
					},
				}),
				q(59757, {	-- Field Seance
					sourceQuests = { 59756 },	-- A Moment's Respite
					provider = { "n", 165918 },	-- Highlord Darion Mograine
					coord = { 24.4, 35.9, 1648 },	-- pre-SL scenario
					groups = {
						objective(1, {	-- 0/5 Malice Shadow commanded
							provider = { "i", 178495 },	-- Shattered Helm of Domination
						}),
					},
				}),
				q(59758, {	-- Speaking to the Dead
					sourceQuests = { 59757 },	-- Field Seance
					provider = { "n", 166723 },	-- Highlord Darion Morgraine
					coord = { 27.4, 30.8, 1648 },	-- pre-SL scenario
					qi = 184313,	-- Shattered Helm of Domination (PQI!)
					groups = {
						objective(1, {	-- 0/1 Tormented Amalgamation commanded
							provider = { "n", 165976 },	-- Tormented Amalgamation
						}),
					},
				}),
				q(59915, {	-- Soul in Hand
					sourceQuests = { 59758 },	-- Speaking to the Dead
					provider = { "n", 166723 },	-- Highlord Darion Morgraine
					coord = { 27.4, 30.8, 1648 },	-- pre-SL scenario
				}),
				q(59759, {	-- The Lion's Cage
					sourceQuests = { 59915 },	-- Soul in Hand
					provider = { "n", 166980 },	-- Lady Jaina Proudmoore
					coord = { 24.4, 36.2, 1648 },	-- pre-SL scenario
					groups = {
						objective(2, {	-- 0/1 Find Anduin
							provider = { "n", 167833 },	-- Anduin Wrynn <King of Stormwind>
						}),
						objective(3, {	-- 0/1 Speak to Jaina
							provider = { "n", 166980 },	-- Lady Jaina Proudmoore
						}),
					},
				}),
				q(59760, {	-- The Afflictor's Key
					sourceQuests = { 59759 },	-- The Lion's Cage
					provider = { "n", 167833 },	-- Anduin Wrynn
					coord = { 25.0, 13.3, 1648 },	-- pre-SL scenario
					groups = {
						objective(1, {	-- 0/1 Afflictor's Key
							provider = { "i", 178558 },	-- Afflictor's Key
							cr = 167834,	-- Phael the Afflictor
						}),
						objective(3, {	-- 0/1 Interact: Right Lock
							provider = { "o", 351722 },	-- Mawforged Lock
						}),
						objective(4, {	-- 0/1 Interact: Left Lock
							provider = { "o", 351754 },	-- Mawforged Lock
						}),
					},
				}),
				q(59761, {	-- An Undeserved Fate
					sourceQuests = { 59759 },	-- The Lion's Cage
					provider = { "n", 167833 },	-- Anduin Wrynn
					coord = { 25.0, 13.3, 1648 },	-- pre-SL scenario
					groups = {
						objective(1, {	-- 0/15 Shackled Soul released
							provider = { "n", 167847 },	-- Shackled Soul
						}),
						objective(2, {	-- 0/10 Mawsworn Key
							provider = { "i", 178553 },	-- Mawsworn Key
							crs = {
								167704,	-- Tremaculum Sentinel
								167937,	-- Mawsworn Shackler
								167942,	-- Mawsworn Willbreaker
								174313,	-- Mawsworn Interceptor
								175269,	-- Tremaculum Warden
							},
						}),
					},
				}),
				q(59776, {	-- From the Mouths of Madness
					sourceQuests = {
						59760,	-- The Afflictor's Key
						59761,	-- An Undeserved Fate
					},
					provider = { "n", 167833 },	-- Anduin Wrynn
					coord = { 25.0, 13.4, 1648 },	-- pre-SL scenario
					groups = {
						objective(2, {	-- 0/1 Speak to Darion Mograine
							provider = { "n", 165918 },	-- Highlord Darion Mograine <Horseman of the Ebon Blade>
						}),
					},
				}),
				q(59762, {	-- By and Down the River
					sourceQuests = { 59776 },	-- From the Mouths of Madness
					provider = { "n", 166980 },	-- Lady Jaina Proudmoore
					coord = { 24.4, 37.0, 1648 },	-- pre-SL scenario
				}),
				q(59766, {	-- A Good Axe
					sourceQuests = { 59762 },	-- By and Down the River
					qgs = {
						166981,	-- Thrall, pre-pickup
						167827,	-- Thrall, post-pickup
					},
					coord = { 29.6, 43.6, 1648 },	-- pre-SL scenario
				}),
				q(59765, {	-- Wounds Beyond Flesh
					sourceQuests = { 59762 },	-- By and Down the River
					qgs = {
						166981,	-- Thrall, pre-pickup
						167827,	-- Thrall, post-pickup
					},
					coord = { 29.6, 43.6, 1648 },	-- pre-SL scenario
					groups = {
						objective(1, {	-- 0/1 Wither Blade
							provider = { "i", 180050 },	-- Wither Blade
							cr = 169687,	-- Mawsworn Soulrender
						}),
					},
				}),
				q(60644, {	-- Draw Out the Darkness
					sourceQuests = {
						59766,	-- A Good Axe
						59765,	-- Wounds Beyond Flesh
					},
					provider = { "n", 167827 },	-- Thrall
					coord = { 33.3, 41.5, 1648 },	-- pre-SL scenario
					groups = {
						objective(2, {	-- 0/1 Withering Presence slain
							provider = { "n", 169759 },	-- Withering Presence
						}),
					},
				}),
				q(59767, {	-- The Path to Salvation
					sourceQuests = { 60644 },	-- Draw Out the Darkness
					provider = { "n", 166980 },	-- Lady Jaina Proudmoore
					coord = { 29.4, 44.0, 1648 },	-- pre-SL scenario
					groups = {
						objective(1, {	-- 0/1 Speak to Jaina
							provider = { "n", 168346 },	-- Lady Jaina Proudmoore
						}),
					},
				}),
				q(59770, {	-- Stand as One
					sourceQuests = { 59767 },	-- The Path to Salvation
					provider = { "n", 167833 },	-- Anduin Wrynn
					coord = { 42.3, 42.1, 1648 },	-- pre-SL scenario
					groups = {
						objective(1, {	-- 0/1 Touch the Eroded Waystone
							provider = { "n", 168478 },	-- Eroded Waystone
						}),
						ach(14334),	-- Into the Maw
					},
				}),
			}),
			header(HEADERS.Achievement, 14761, {	-- Deciphering Death's Intentions
				q(63157, {	-- Box of Torments
					qs = 183060,	-- Box of Torments (QS!)
				}),
				q(63136, {	-- Chaotic Runes
					qs = 180802,	-- Chaotic Runes (QS!)
				}),
				q(63135, {	-- Coldheart Flight Routes
					qs = 180801,	-- Coldheart Flight Routes (QS!)
				}),
				q(63132, {	-- Constellan Writ
					qs = 175769,	-- Constellan Writ (QS!)
				}),
				q(63153, {	-- Discarded Torments
					qs = 180808,	-- Discarded Torments (QS!)
				}),
				q(63155, {	-- Indecipherable Map
					qs = 183058,	-- Indecipherable Map (QS!)
				}),
				q(63160, {	-- Korrath's Grimoire: Aleketh
					qs = 183066,	-- Korrath's Grimoire: Aleketh (QS!)
				}),
				q(63161, {	-- Korrath's Grimoire: Belidir
					qs = 183067,	-- Korrath's Grimoire: Belidir (QS!)
				}),
				q(63162, {	-- Korrath's Grimoire: Gyadrek
					qs = 183068,	-- Korrath's Grimoire: Gyadrek (QS!)
				}),
				q(63133, {	-- Shifting Cryptogram
					qs = 178044,	-- Shifting Cryptogram (QS!)
				}),
				q(63164, {	-- Mawsworn Orders
					qs = 183070,	-- Mawsworn Orders (QS!)
				}),
				q(63134, {	-- Mawsworn Patrol Map
					qs = 180799,	-- Mawsworn Patrol Map (QS!)
				}),
				q(63156, {	-- Mawsworn Shackles
					qs = 183059,	-- Mawsworn Shackles (QS!)
				}),
				q(63137, {	-- Puzzling Cryptogram
					qs = 180803,	-- Puzzling Cryptogram (QS!)
				}),
				q(63145, {	-- Shadebound Testimonial
					qs = 180806,	-- Shadebound Testimonial (QS!)
				}),
				q(63154, {	-- Shadehound Armor Plating
					qs = 183057,	-- Shadehound Armor Plating (QS!)
				}),
				q(63142, {	-- Soulforge Blueprints
					qs = 180805,	-- Soulforge Blueprints (QS!)
				}),
				q(63163, {	-- Tormentor's Notes
					qs = 183069,	-- Tormentor's Notes (QS!)
				}),
				q(63152, {	-- Venthyr Concordat
					qs = 180807,	-- Venthyr Concordat (QS!)
				}),
				q(63158, {	-- Wailing Coin
					qs = 183061,	-- Wailing Coin (QS!)
				}),
				q(63159, {	-- Words of the Warden
					qs = 183063,	-- Words of the Warden (QS!)
				}),
				q(63140, {	-- Worn Obleron Etching
					qs = 180804,	-- Worn Obleron Etching (QS!)
				}),
			}),
			header(HEADERS.Achievement, 14747, {	-- Make it Double!
				q(62882, {	-- Setting the Ground Rules
					sourceQuests = {
						62905,	-- Back into the Darkness (Venthyr)
						62893,	-- Do What We Cannot (Night Fae)
						62832,	-- Friends in Dark Places (Kyrian)
						62843,	-- The Soul Contact (Necrolords)
					},
					provider = { "n", 162804 },	-- Ve'nari
					coord = { 46.9, 41.7, THE_MAW },
					groups = {
						objective(1, {	-- 0/1 Ground rules set with Ve'nari
							provider = { "n", 175285 },	-- Ve'nari <Purveyor of Cyphers>
						}),
					},
				}),
				q(60287, {	-- Rule 1: Have an Escape Plan
					sourceQuests = { 62882 },	-- Setting the Ground Rules
					provider = { "n", 162804 },	-- Ve'nari
					coord = { 46.9, 41.7, THE_MAW },
				}),
				q(61355, {	-- Rule 2: Keep a Low Profile
					sourceQuests = { 60287 },	-- Rule 1: Have an Escape Plan
					provider = { "n", 162804 },	-- Ve'nari
					coord = { 46.9, 41.7, THE_MAW },
					groups = {
						objective(1, {	-- 0/4 Soul Ward reinforced
							provider = { "n", 172146 },	-- Soul Ward
							coord = { 47.2, 43.0, THE_MAW },
						}),
						objective(2, {	-- 0/1 Broker Device
							provider = { "i", 184314 },	-- Broker Device
						}),
					},
				}),
				q(60289, {	-- Rule 3: Trust is Earned
					sourceQuests = { 61355 },	-- Rule 2: Keep a Low Profile
					provider = { "n", 162804 },	-- Ve'nari
					coord = { 46.9, 41.7, THE_MAW },
					groups = {
						objective(1, {	-- 0/1 Signaling Beacon Placed
							provider = { "n", 171598 },	-- Signaling Beacon
						}),
						objective(2, {	-- 0/1 Bloodhoof Warmace
							providers = {
								{ "i", 184284 },	-- Bloodhoof Warmace
								{ "o", 364498 },	-- Bloodhoof Warmace
							},
							coord = { 33.5, 49.1, THE_MAW },
						}),
						objective(3, {	-- 0/1 Tower Inquisitor slain
							provider = { "n", 171626 },	-- Tower Inquisitor
							coord = { 33.4, 49.0, THE_MAW },
						}),
					},
				}),
				q(62837, {	-- Hopeful News
					sourceQuests = { 60289 },	-- Rule 3: Trust is Earned
					provider = { "n", 162804 },	-- Ve'nari
					coord = { 46.9, 41.7, THE_MAW },
				}),
				q(63051, {	-- Trust Issues
					sourceQuests = { 61099 },	-- The Search for Baine
					provider = { "n", 168432 },	-- Ve'rayn
					groups = {
						objective(1, {	-- 0/1 Ve'rayn's questions answered
							provider = { "n", 168432 },	-- Ve'rayn <Assets and Liabilities>
						}),
					},
				}),
				q(60281, {	-- Rule 4: Make A List
					sourceQuests = { 63051 },	-- Trust Issues
					provider = { "n", 162804 },	-- Ve'nari
					coord = { 46.9, 41.7, THE_MAW },
					groups = {
						objective(1, {	-- 0/1 Inquisitor Devaki slain
							provider = { "n", 173580 },	-- Inquisitor Devaki
							coord = { 32.8, 15.6, THE_MAW },
						}),
						objective(2, {	-- 0/1 Pulsing Sphere
							providers = {
								{ "i", 184492 },	-- Pulsing Sphere
								{ "o", 364872 },	-- Broker Cache
							},
							coord = { 33.5, 14.6, THE_MAW },
						}),
					},
				}),
				q(60284, {	-- Rule 5: Be Audacious
					description = REQUIRES_TENTATIVE_REPUTATION_WITH_VENARI_DESCRIPTION,
					sourceQuests = { 60281 },	-- Rule 4: Make a List
					provider = { "n", 162804 },	-- Ve'nari
					coord = { 46.9, 41.7, THE_MAW },
					qi = 182688,	-- Cypher of Obfuscation (PQI!)
					groups = {
						objective(3, {	-- 0/1 Seeker Xeros slain
							provider = { "n", 173637 },	-- Seeker Xeros
							coord = { 26.2, 55.0, THE_MAW },
						}),
						ach(14746),	-- Prepare for Trouble!
					},
				}),
				q(60285, {	-- Rule 6: Concealment is Everything
					description = REQUIRES_AMBIVALENT_REPUTATION_WITH_VENARI_DESCRIPTION,
					sourceQuests = { 60284 },	-- Rule 5: Be Audacious
					provider = { "n", 162804 },	-- Ve'nari
					coord = { 46.9, 41.7, THE_MAW },
					groups = {
						objective(1, {	-- 0/1 Cypher of Dampening used within the Beastwarrens
							provider = { "i", 182955 },	-- Cypher of Dampening
						}),
						objective(2, {	-- 0/15 Broker Hunting Rune
							provider = { "i", 182956 },	-- Broker Hunting Rune
							crs = {
								173717,	-- Rune Extractor
								175720,	-- Rune Hunter
								175721,	-- Rune Inscriber
								176071,	-- Rune Scribed Husk
							},
						}),
						ach(14747),	-- Make it Double!
					},
				}),
				q(62461, {	-- Stalking the Warrens
					sourceQuests = { 60285 },	-- Rule 6: Concealment is Everything
					provider = { "n", 162804 },	-- Ve'nari
					coord = { 46.8, 41.6, THE_MAW },
				}),
				q(63060, {	-- Rule 6 Footnote: Don't Forget Anything
					description = REQUIRES_AMBIVALENT_REPUTATION_WITH_VENARI_DESCRIPTION,
					sourceQuests = { 60285 },	-- Rule 6: Concealment is Everything
					provider = { "n", 162804 },	-- Ve'nari
					coord = { 46.9, 41.7, THE_MAW },
					isBreadcrumb = true,
					groups = {
						objective(1, {	-- 0/1 Cypher of Dampening
							provider = { "i", 182955 },	-- Cypher of Dampening
						}),
					},
				}),
				q(63022, {	-- Rule 6 Addendum: Save Me At Any Cost
					description = REQUIRES_AMBIVALENT_REPUTATION_WITH_VENARI_DESCRIPTION,
					sourceQuests = {
						60284,	-- Rule 5: Be Audacious
						63060,	-- Rule 6 Footnote: Don't Forget Anything
					},
					provider = { "n", 175703 },	-- Ve'brax <Asset Analyst>
					coord = { 56.9, 57.5, THE_MAW },
					groups = {
						objective(1, {	-- 0/1 Runemaster Mavrok slain
							provider = { "n", 175705 },	-- Runemaster Mavrok
							coord = { 63.0, 52.2, THE_MAW },
						}),
						objective(2, {	-- 0/1 Cypher of Dampening
							provider = { "i", 182955 },	-- Cypher of Dampening
						}),
					},
				}),
				q(60158, {	-- Rule 7: Betrayal is Inevitable
					description = REQUIRES_APPRECIATIVE_REPUTATION_WITH_VENARI_DESCRIPTION,
					sourceQuests = { 60285 },	-- Rule 6: Concealment is Everything
					provider = { "n", 162804 },	-- Ve'nari
					coord = { 46.9, 41.7, THE_MAW },
					groups = {
						objective(2, {	-- 0/1 Ve'brax slain
							provider = { "n", 175711 },	-- Ve'brax <Asset Analyst>
							coord = { 37.4, 62.0, THE_MAW },
						}),
					},
				}),
			}),
		}),
		n(QUESTS, sharedData({ isDaily = true }, {
			q(63039, {	-- A Monument to Vengeance
				provider = { "n", 175807 },	-- Knight of the Ebon Blade
				coord = { 22.1, 48.0, THE_MAW },
				groups = {
					objective(1, {	-- 0/8 Ebon Runeblade
						providers = {
							{ "i", 184511 },	-- Ebon Runeblade
							{ "o", 364904 },	-- Ebon Runeblade
							{ "o", 364905 },	-- Ebon Runeblade
							{ "o", 364903 },	-- Ebon Runeblade
							{ "o", 364901 },	-- Ebon Runeblade
						},
						coords = {
							{ 17.8, 50.4, THE_MAW },
							{ 18.4, 48.4, THE_MAW },
							{ 18.9, 57.4, THE_MAW },
							{ 19.6, 47.9, THE_MAW },
							{ 20.2, 54.4, THE_MAW },
							{ 20.3, 56.2, THE_MAW },
							{ 20.9, 45.7, THE_MAW },
							{ 21.4, 42.3, THE_MAW },
							{ 21.6, 44.4, THE_MAW },
							{ 21.7, 55.0, THE_MAW },
						},
					}),
				},
			}),
			q(63166, {	-- A Shadowed Fate
				provider = { "n", 176029 },	-- Tormented Soul
				coord = { 29.7, 20.9, THE_MAW },
				groups = {
					objective(1, {	-- 0/6 Tormented Soul released
						providers = {
							{ "n", 176025 },	-- Tormented Soul
							{ "n", 176041 },	-- Tormented Shade
						},
						coord = { 30.6, 26.2, THE_MAW },
					}),
				},
			}),
			q(63050, {	-- Acquisition: Blazing Ingots
				provider = { "o", 364932 },	-- Blazing Ingot
				coord = { 39.0, 39.9, THE_MAW },
				qi = 184556,	-- Blazing Ingot (PQI!)
			}),
			q(63031, {	-- Acquisition: Crystallized Stygia
				provider = { "o", 364899 },	-- Crystallized Stygia
				coord = { 21.2, 34.1, THE_MAW },
				qi = 184510,	-- Crystallized Stygia (PQI!)
			}),
			q(63047, {	-- Acquisition: Runeforged Shackles
				provider = { "o", 364926 },	-- Runeforged Shackles
				coord = { 25.6, 24.2, THE_MAW },
				qi = 184552,	-- Runeforged Shackles (PQI!)
			}),
			q(63072, {	-- Acquisition: Stygic Ore
				provider = { "o", 364994 },	-- Spectral Pick
				coord = { 47.2, 82.7, THE_MAW },
				groups = {
					objective(1, {	-- 0/15 Stygic Ore
						providers = {
							{ "i", 184585 },	-- Stygic Ore
							{ "o", 364995 },	-- Stygic Ore Vein
						},
						coords = {
							{ 46.0, 82.1, THE_MAW },
							{ 47.2, 82.4, THE_MAW },
							{ 47.3, 80.4, THE_MAW },
							{ 47.4, 79.4, THE_MAW },
							{ 47.9, 84.5, THE_MAW },
							{ 48.4, 79.4, THE_MAW },
							{ 48.6, 82.4, THE_MAW },
							{ 49.0, 81.2, THE_MAW },
						},
					}),
				},
			}),
			q(60732, {	-- Disrupting the Flow
				provider = { "n", 176164 },	-- Doomed Soul
				coord = { 46.9, 41.7, THE_MAW },
				groups = {
					objective(1, {	-- 0/100% Mawsworn disrupted
						providers = {
							{ "n", 175734 },	-- Stygic Ember
							{ "n", 175695 },	-- Stygic Ember
							{ "n", 170208 },	-- Blazing Stygia
							{ "n", 157820 },	-- Magmic Flamebinder
							{ "n", 157824 },	-- Protector of Flame
							{ "n", 170157 },	-- Stygian Runesmith
							{ "n", 156203 },	-- Stygian Incinerator
							{ "n", 171581 },	-- Charred Behemoth
							{ "n", 165047 },	-- Soulsmith Yol-Mattar
							{ "n", 157833 },	-- Borr-Geth
						},
					}),
				},
			}),
			q(63179, {	-- Drowned and Torn Asunder
				provider = { "n", 176144 },	-- Disciple Kimonas
				coord = { 38.8, 23.6, THE_MAW },
			}),
			q(63045, {	-- Feed Your Soul
				sourceQuests = { 60284 },	-- Rule 5: Be Audacious
				provider = { "n", 175866 },	-- Vengeful Soul
				coord = { 25.2, 66.6, THE_MAW },
				groups = {
					objective(1, {	-- 0/34 Mawsworn Conqueror slain
						provider = { "n", 170728 },	-- Mawsworn Conqueror
						coord = { 25.8, 66.2, THE_MAW },
					}),
					objective(2, {	-- 0/34 Master Shadeweaver slain
						provider = { "n", 170740 },	-- Master Shadeweaver
						coord = { 24.8, 66.0, THE_MAW },
					}),
					objective(3, {	-- 0/1 Vengeful Soul strengthened with anima
						providers = {
							{ "o", 364923 },	-- Sealed Urns
							{ "o", 364922 },	-- Sealed Urns
							{ "o", 364924 },	-- Sealed Urns
						},
						coords = {
							{ 24.7, 66.2, THE_MAW },
							{ 25.1, 66.5, THE_MAW },
							{ 24.5, 66.0, THE_MAW },
						},
					}),
					objective(4, {	-- 0/1 Inquisitor Moorlac slain
						provider = { "n", 175863 },	-- Inquisitor Moorlac <Ritual Overseer>
						coord = { 19.2, 69.6, THE_MAW },
					}),
				},
			}),
			q(63038, {	-- Guaranteed Delivery
				sourceQuests = { 60284 },	-- Rule 5: Be Audacious
				provider = { "n", 175797 },	-- Deceased Broker
				coord = { 30.7, 58.3, THE_MAW },
				qi = 184513,	-- Containment Orb (PQI!)
				groups = {
					objective(1, {	-- 0/8 Imprisoned Essences sent
						provider = { "n", 175798 },	-- Imprisoned Essence
						coord = { 30.2, 60.4, THE_MAW },
					}),
				},
			}),
			q(63040, {	-- Guaranteed Delivery
				sourceQuests = { 60284 },	-- Rule 5: Be Audacious
				provider = { "n", 175797 },	-- Deceased Broker
				coord = { 30.7, 58.3, THE_MAW },
				qi = 184513,	-- Containment Orb (PQI!)
				groups = {
					objective(1, {	-- 0/5 Scrolls of Subjugation sent
						provider = { "n", 175793 },	-- Scroll of Subjugation
						coord = { 28.4, 60.2, THE_MAW },
					}),
					objective(2, {	-- 0/3 Tools of Constraint sent
						provider = { "n", 175795 },	-- Tools of Constraint
						coord = { 31.4, 61.2, THE_MAW },
					}),
				},
			}),
			q(61088, {	-- Dust to Dust
				sourceQuests = { 60289 },	-- Rule 3: Trust is Earned
				provider = { "n", 162804 },	-- Ve'nari
				coord = { 46.9, 41.7, THE_MAW },
			}),
			q(63100, {	-- Misery's Company
				provider = { "n", 176069 },	-- Hopeless Vessel
				coord = { 24.6, 45.2, THE_MAW },
				groups = {
					objective(1, {	-- 0/10 Hopeless Vessel slain
						provider = { "n", 176027 },	-- Hopeless Vessel
						coord = { 22.6, 46.8, THE_MAW },
					}),
				},
			}),
			q(62239, {	-- Rodent Removal
				provider = { "o", 365084 },	-- Tormentor's Pike
				coord = { 60.3, 72.1, THE_MAW },
				qi = 183105,	-- Tormentor's Rod (PQI!)
				groups = {
					objective(1, {	-- 0/8 Mawrats exploded
						provider = { "n", 173833 },	-- Inflated Mawrat
					}),
				},
			}),
			q(63206, {	-- Soulless Husks
				provider = { "n", 162804 },	-- Ve'nari
				coord = { 46.9, 41.7, THE_MAW },
				groups = {
					objective(1, {	-- 0/1 Stygian Hammer
						provider = { "i", 184622 },	-- Stygian Hammer
						crs = {
							165047,	-- Soulsmith Yol-Mattar
							170157,	-- Stygian Runesmith
						},
					}),
					objective(2, {	-- 0/10 Armored Husk destroyed
						provider = { "n", 176172 },	-- Armored Husk
						coord = { 35.6, 38.8, THE_MAW },
					}),
				},
			}),
			q(63043, {	-- Sundered Souls
				provider = { "n", 175813 },	-- Trapped Soul
				coord = { 28.2, 14.6, THE_MAW },
				groups = {
					objective(1, {	-- 0/10 Soulrend Trap disabled
						provider = { "o", 364916 },	-- Soulrend Trap
						coord = { 28.3, 14.2, THE_MAW },
					}),
				},
			}),
			q(61103, {	-- Thin Their Numbers
				sourceQuests = { 60289 },	-- Rule 3: Trust is Earned
				provider = { "n", 162804 },	-- Ve'nari
				coord = { 46.9, 41.7, THE_MAW },
				groups = {
					objective(1, {	-- 0/4 Mawsworn Shackler slain
						provider = { "n", 167322 },	-- Mawsworn Shackler
						coord = { 26.8, 18.8, THE_MAW },
					}),
					objective(2, {	-- 0/6 Mawsworn Deadeye slain
						provider = { "n", 167323 },	-- Mawsworn Deadeye
						coord = { 26.6, 16.0, THE_MAW },
					}),
				},
			}),
			q(63062, {	-- Torment for the Taking
				provider = { "o", 364937 },	-- Phasic Siphoner
				coord = { 28.0, 47.0, THE_MAW },
			}),
			q(63069, {	-- What They Know
				sourceQuests = { 60285 },	-- Rule 6: Concealment is Everything
				provider = { "o", 364987 },	-- Broker Journal
				coord = { 46.4, 62.3, THE_MAW },
				groups = {
					objective(1, {	-- 0/18 Torn Journal Page
						providers = {
							{ "i", 184579 },	-- Torn Journal Page
							{ "o", 364991 },	-- Torn Pages
							{ "o", 364992 },	-- Torn Page
						},
						coords = {
							{ 45.2, 75.9, THE_MAW },
							{ 45.8, 64.2, THE_MAW },
							{ 46.4, 67.4, THE_MAW },
							{ 47.0, 62.6, THE_MAW },
							{ 48.4, 66.3, THE_MAW },
							{ 50.1, 73.4, THE_MAW },
							{ 44.7, 69.2, THE_MAW },
							{ 44.8, 65.5, THE_MAW },
							{ 45.5, 76.9, THE_MAW },
							{ 45.7, 71.3, THE_MAW },
						},
					}),
				},
			}),
			q(61765, {	-- Words of Warding
				sourceQuests = { 60284 },	-- Rule 5: Be Audacious
				provider = { "n", 162804 },	-- Ve'nari
				coord = { 46.9, 41.7, THE_MAW },
				groups = {
					objective(1, {	-- 0/1 Assassin's Soulcloak
						provider = { "i", 182303 },	-- Assassin's Soulcloak
						coord = { 33.6, 67.6, THE_MAW },
						cr = 170694,	-- Spectral Assassin
					}),
					objective(2, {	-- 0/4 Cloaked Ward dispelled
						provider = { "n", 173230 },	-- Cloaked Ward
					}),
				},
			}),
			n(BONUS_OBJECTIVES, sharedData({
				isDaily = true,
			},{
				q(59007),	-- Soul Well
			})),
		})),
		n(QUESTS, sharedData({ isWeekly = true }, {
			q(61075, {	-- A Spark of Light
				provider = { "n", 162804 },	-- Ve'nari
				coord = { 46.9, 41.7, THE_MAW },
				qi = 180607,	-- Cypher of Blinding (PQI!)
				groups = {
					objective(1, {	-- 0/4 Crucible Soulseeker slain
						provider = { "n", 171179 },	-- Crucible Soulseeker
						coord = { 18.0, 48.6, THE_MAW },
					}),
				},
			}),
			q(60775, {	-- A Suitable Demise
				provider = { "n", 162804 },	-- Ve'nari
				coord = { 46.9, 41.7, THE_MAW },
				groups = {
					objective(2, {	-- 0/1 Soulforged Core
						provider = { "i", 180280 },	-- Soulforged Core
						coord = { 34.8, 37.0, THE_MAW },
						cr = 157820,	-- Magmic Flamebinder
					}),
				},
			}),
			q(60762, {	-- Death Motes
				provider = { "n", 162804 },	-- Ve'nari
				coord = { 46.9, 41.7, THE_MAW },
				groups = {
					objective(1, {	-- 0/10 Death Mote collected
						provider = { "n", 170169 },	-- Death Mote
						coord = { 27.1, 27.3, THE_MAW },
					}),
				},
			}),
			q(60622, {	-- Eye of the Scryer
				provider = { "n", 162804 },	-- Ve'nari
				coord = { 46.9, 41.7, THE_MAW },
				groups = {
					objective(1, {	-- 0/1 Eye of the Scryer
						provider = { "i", 180035 },	-- Eye of the Scryer
						coord = { 24.8, 36.6, THE_MAW },
						cr = 169551,	-- Leerok the Scryer
					}),
				},
			}),
			q(62214, {	-- Forces of Perdition
				sourceQuests = { 60284 },	-- Rule 5: Be Audacious
				provider = { "n", 162804 },	-- Ve'nari
				coord = { 46.9, 41.7, THE_MAW },
				groups = {
					objective(1, {	-- 0/5 Mawsworn Myrmidon slain
						providers = {
							{ "n", 170628 },	-- Mawsworn Myrmidon
							{ "n", 175701 },	-- Mawsworn Myrmidon
							{ "n", 176170 },	-- Mawsworn Myrmidon
							{ "n", 177862 },	-- Rune-hardened Myrmidon
							{ "n", 170692 },	-- Krala <Death's Wings>
							{ "n", 175908 },	-- Mawsworn Myrmidon
							{ "n", 177621 },	-- Mawsworn Myrmidon
						},
					}),
					objective(2, {	-- 0/3 Mawsworn Instructor slain
						provider = { "n", 175707 },	-- Mawsworn Instructor
						coord = { 30.8, 62.0, THE_MAW },
					}),
					objective(3, {	-- 0/1 Mawsworn Eviscerator slain
						providers = {
							{ "n", 175700 },	-- Mawsworn Eviscerator
							{ "n", 177873 },	-- Rune-hardened Eviscerator
						},
						coords = {
							{ 33.2, 69.6, THE_MAW },
							{ 31.8, 67.8, THE_MAW },
						},
					}),
				},
			}),
			q(61104, {	-- Grathalax, the Extractor
				provider = { "n", 162804 },	-- Ve'nari
				coord = { 46.9, 41.7, THE_MAW },
				groups = {
					objective(1, {	-- 0/3 Pain Conduit disabled
						provider = { "o", 354937 },	-- Pain Conduit
						coord = { 26.9, 14.8, THE_MAW },
					}),
					objective(2, {	-- 0/1 Grathalax slain
						provider = { "n", 171307 },	-- Grathalax <Master of Extraction>
						coord = { 31.4, 17.2, THE_MAW },
					}),
				},
			}),
			q(64521, {	-- Helsworn Battle Plans
				sourceQuests = { 63902 },	-- Good News, Everyone!
				qs = 187275,	-- Helsworn Battle Plans (QS!)
				timeline = { ADDED_9_1_0 },
			}),
			q(60646, {	-- Misery Business
				provider = { "n", 162804 },	-- Ve'nari
				coord = { 46.9, 41.7, THE_MAW },
				groups = {
					objective(1, {	-- 0/10 Essence of Misery
						provider = { "i", 184614 },	-- Essence of Misery
						coord = { 25.3, 40.7, THE_MAW },
						crs = {
							169605,	-- Mawsworn Collector
							169780,	-- Resonant Misery
							179283,	-- Provoked Collector
						},
					}),
					objective(4, {	-- 0/1 Anima Equalizer
						provider = { "i", 180129 },	-- Anima Equalizer
					}),
				},
			}),
			q(63708, {	-- Phantasmagoria
				qs = 185756,	-- Warped Phantasma (QS!)
				timeline = { ADDED_9_1_0 },
			}),
			q(62234, {	-- Power of the Colossus
				provider = { "n", 162804 },	-- Ve'nari
				coord = { 46.9, 41.7, THE_MAW },
				groups = {
					objective(1, {	-- 0/1 Colossal Power Core
						provider = { "i", 183042 },	-- Colossal Power Core
						coord = { 23.0, 65.8, THE_MAW },
						cr = 169286,	-- Soulsteel Colossus
					}),
				},
			}),
			q(64541, {	-- The Cost of Death
				provider = { "n", 162804 },	-- Ve'nari
				coord = { 46.8, 41.7, THE_MAW },
				timeline = { ADDED_9_1_0 },
				cost = { { "c", 1767, 800 } },	-- 800x Stygia
			}),
			q(61079, {	-- The Jailer's Share
				provider = { "n", 162804 },	-- Ve'nari
				coord = { 46.8, 41.6, THE_MAW },
				groups = {
					objective(1, {	-- 0/4 Stygia Conduit placed
						provider = { "n", 171208 },	-- Stygia Conduit
					}),
				},
			}),
		})),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.SL, {
	m(SHADOWLANDS, {
		m(THE_MAW, {
			n(QUESTS, {
				q(61858),	-- taking the portal to Acherus during "Shadowlands: A Chilling Summons"
				q(62907),	-- triggered after collecting all stygia during "Rule 1: Have an Escape Plan" (questID 60287) (spellID 345141)
				q(64627),	-- popped after turning in 'Setting the Ground Rules' (questID 62882) on a fresh alt (spellID 358753)
				q(64983),	-- After completing The Maw intro, upon teleport and loading screen into Oribos (level 48 human rogue)
				q(59911),	-- triggered after picking up Ruiner's End
				q(60507),	-- triggered shortly after picking up The Lion's Cage (picked up quest, refreshed, walked out of the cave, killed a Malice Shadow, the quest popped)
				q(62939),	-- triggered after watching the cutscene for Stand as One / landing in Oribos (spellID 345446)
				q(57678),	-- triggered after watching the cutscene for Stand as One / landing in Oribos (second character to go thru the scenario, didn't see this on my first)
				q(62908),	-- triggered after collecting 5 souls during "Rule 1: Have an Escape Plan" (questID 60287) (spellID 345600)
				q(62913),	-- triggered when turning in "Rule 4: Make a List" (questID 60281) (spellID 345184)
				q(63446),	-- triggered when landing in The Maw on 12/9/20
				q(63178),	-- triggered when starting/accepting Hunt Gorged Shadehounds (spellID 347101)
				q(63195),	-- triggered when starting/accepting Hunt Souleaters (spellID 347178)
				q(63196),	-- triggered when starting/accepting Hunt Death Elementals (spellID 347179)
				q(63197),	-- triggered when starting/accepting Hunt Winged Souleaters (spellID 347180)

				-- Eye of the Jailer Levels
				q(63379),	-- Assassins (2)
				-- q(),	-- Chains (3)
				q(63376),	-- Abductors (4)
				q(63417),	-- Immediate Extinction (5)
			}),
		}),
	}),
}));
