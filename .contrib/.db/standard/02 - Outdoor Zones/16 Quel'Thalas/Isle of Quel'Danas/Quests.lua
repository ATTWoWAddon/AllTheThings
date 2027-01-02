---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local BECOMES_AVAILABLE_AFTER_ACCEPTING_THE_HOUR_OF_NEED_DESCRIPTION = createLocalizationString({
	readable = "Becomes available after accepting 'The Hour of Need' (86805).",
	constant = "BECOMES_AVAILABLE_AFTER_ACCEPTING_THE_HOUR_OF_NEED_DESCRIPTION",
	export = true,
	text = {
		en = "Becomes available after accepting 'The Hour of Need' (86805).",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "接受“危急时刻”（86805）后解锁。",
		-- TODO: tw = "",
	},
});

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.ISLE_OF_QUELDANAS, {
	n(QUESTS, {
		header(HEADERS.Achievement, 62191, {	-- Call of the Light
			q(91281, {	-- Midnight
				description = [[~L.REQUIRES_RE_LOGGING_TO_BE_ACCEPTED_DESCRIPTION]],	-- If abandoned, it can be accepted from Image of Lady Liadrin
				provider = { "n", 241677 },	-- Image of Lady Liadrin
				coords = {
					{ 53.0, 77.5, ORGRIMMAR },
					{ 53.3, 54.3, STORMWIND_CITY },
					{ 46.7, 80.2, MAP.MIDNIGHT.SILVERMOON_CITY },
					{ 44.2, 34.8, DORNOGAL },
				},
				DisablePartySync = true,
				groups = {
					objective(1, {	-- 0/1 Locate the Image of Lady Liadrin
						provider = { "n", 241677 },	-- Image of Lady Liadrin <Blood Knight Matriarch>
						coord = { 46.6, 80.2, MAP.MIDNIGHT.SILVERMOON_CITY },
					}),
				},
			}),
			q(88719, {	-- A Voice from the Light
				sourceQuests = { 91281 },	-- Midnight
				provider = { "n", 241677 },	-- Image of Lady Liadrin
				coords = {
					{ 53.0, 77.5, ORGRIMMAR },
					{ 53.3, 54.3, STORMWIND_CITY },
					{ 46.7, 80.2, MAP.MIDNIGHT.SILVERMOON_CITY },
					{ 44.2, 34.8, DORNOGAL },
				},
				qi = 239151,	-- Light's Summon (PQI!)
			}),
			q(86769, {	-- Last Bastion of the Light
				sourceQuests = { 88719 },	-- A Voice from the Light
				provider = { "n", 236692 },	-- Lady Liadrin
				coord = { 48.5, 38.4, MAP.MIDNIGHT.ISLE_OF_QUELDANAS_SCENARIO },
			}),
			q(86770, {	-- Champions of Quel'Danas
				sourceQuests = { 86769 },	-- Last Bastion of the Light
				provider = { "n", 236693 },	-- Lady Liadrin
				coord = { 46.0, 44.4, MAP.MIDNIGHT.ISLE_OF_QUELDANAS_SCENARIO },
				groups = {
					objective(1, {	-- 0/1 Recruit Faerin Lothar
						provider = { "n", 237211 },	-- Faerin Lothar
					}),
					objective(2, {	-- 0/1 Recruit Alonsus Faol
						provider = { "n", 236789 },	-- Alonsus Faol <Bishop of Secrets>
					}),
					objective(3, {	-- 0/1 Recruit Lothraxion
						provider = { "n", 236657 },	-- Lothraxion <High Commander>
					}),
				},
			}),
			q(89271, {	-- My Son
				sourceQuests = { 86769 },	-- Last Bastion of the Light
				provider = { "n", 236906 },	-- High Exarch Turalyon
				coord = { 46.0, 44.7, MAP.MIDNIGHT.ISLE_OF_QUELDANAS_SCENARIO },
				groups = {
					objective(1, {	-- 0/1 Gain Arator's assistance
						provider = { "n", 236959 },	-- Arator
					}),
				},
			}),
			q(86780, {	-- Where Heroes Hold
				sourceQuests = { 86769 },	-- Last Bastion of the Light
				provider = { "n", 236906 },	-- High Exarch Turalyon
				coord = { 46.0, 44.7, MAP.MIDNIGHT.ISLE_OF_QUELDANAS_SCENARIO },
				groups = {
					objective(1, {	-- 0/100% Hinder the attacking Void forces
						providers = {
							{ "n", 238855 },	-- Voidfront Defiler
							{ "n", 238872 },	-- Voidgorged Reserve
							{ "n", 238856 },	-- Voidfront Pummeler
							{ "n", 238874 },	-- Voidborn Reserve
							{ "n", 252487 },	-- Voidfront Conjurer
							{ "n", 238790 },	-- Voidmarked Reserve
							{ "n", 240734 },	-- Voidswarm Reserve
							{ "n", 249655 },	-- Voidmarked Reserve
							{ "n", 238788 },	-- Voidswarm Reserve
							{ "n", 240653 },	-- Voidswarm Reserve
							{ "n", 243230 },	-- Voidswarm Reserve
							{ "n", 239390 },	-- Voidfront Linebreaker
						},
					}),
					objective(2, {	-- 0/1 Ballista A
						provider = { "o", 507947 },	-- Sun-Blessed Ballista
					}),
					objective(3, {	-- 0/1 Ballista B
						provider = { "o", 519447 },	-- Sun-Blessed Ballista
					}),
					objective(4, {	-- 0/1 Ballista C
						provider = { "o", 519448 },	-- Sun-Blessed Ballista
					}),
					i(251116),	-- Clasp of the Voidslayer
					i(251076),	-- Sunwell Defender's Brooch
				},
			}),
			q(86805, {	-- The Hour of Need
				sourceQuests = {
					86770,	-- Champions of Quel'Danas
					89271,	-- My Son
					86780,	-- Where Heroes Hold
				},
				provider = { "n", 236896 },	-- Lor'themar Theron
				coord = { 35.4, 44.1, MAP.MIDNIGHT.ISLE_OF_QUELDANAS_SCENARIO },
				qi = 248239,	-- Healing Flask (PQI!)
				groups = {
					objective(1, {	-- 0/1 Scared Citizens B
						provider = { "n", 240068 },	-- Scared Civilian
					}),
					objective(2, {	-- 0/1 Scared Citizen C
						provider = { "n", 240073 },	-- Scared Civilian
					}),
					objective(3, {	-- 0/1 Scared Citizen D
						provider = { "n", 240074 },	-- Scared Civilian
					}),
					objective(4, {	-- 0/1 Scared Citizen E
						provider = { "n", 240075 },	-- Scared Civilian
					}),
					objective(5, {	-- 0/1 Scared Citizen F
						provider = { "n", 240125 },	-- Scared Civilian
					}),
					objective(10, {	-- 0/20 Civilian Rescued
						provider = { "n", 240050 },	-- Rescued Civilian
					}),
					i(268326),	-- Sin'dorei Citizen's Cloak
					i(268327),	-- Sin'dorei Citizen's Shawl
				},
			}),
			q(89012, {	-- A Safe Path
				description = BECOMES_AVAILABLE_AFTER_ACCEPTING_THE_HOUR_OF_NEED_DESCRIPTION,
				sourceQuests = {
					86770,	-- Champions of Quel'Danas
					89271,	-- My Son
					86780,	-- Where Heroes Hold
				},
				provider = { "n", 237222 },	-- Arator (mobileNPC)
				coord = { 35.5, 44.3, MAP.MIDNIGHT.ISLE_OF_QUELDANAS_SCENARIO },	-- Location before he turns into mobileNPC
				groups = {
					objective(1, {	-- 0/1 Gloomstress slain
						provider = { "n", 240478 },	-- Gloomstress
						coord = { 41.3, 49.0, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
					}),
				},
			}),
			q(86806, {	-- Luminous Wings
				sourceQuests = {
					89012,	-- A Safe Path
					86805,	-- The Hour of Need
				},
				provider = { "n", 236961 },	-- Lor'themar Theron
				coord = { 41.3, 56.8, MAP.MIDNIGHT.ISLE_OF_QUELDANAS_SCENARIO },
				groups = {
					objective(1, {	-- 0/1 Mount Empowered Dragonhawk
						provider = { "n", 237221 },	-- Empowered Dragonhawk
						coord = { 41.0, 58.0, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
					}),
					objective(3, {	-- 0/1 Distressed rescued 2
						provider = { "n", 241810 },	-- Distressed Civilian 2
						coord = { 36.2, 67.4, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
					}),
					objective(5, {	-- 0/1 Distressed rescued 3
						provider = { "n", 241817 },	-- Distressed Civilian 3
						coord = { 29.4, 70.4, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
					}),
					objective(7, {	-- 0/1 Distressed rescued 5
						provider = { "n", 241819 },	-- Distressed Civilian
						coord = { 32.6, 79.4, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
					}),
				},
			}),
			q(86807, {	-- The Gate
				sourceQuests = { 86806 },	-- Luminous Wings
				provider = { "n", 243091 },	-- Arator
				coord = { 41.3, 56.6, MAP.MIDNIGHT.ISLE_OF_QUELDANAS_SCENARIO },
				groups = {
					objective(2, {	-- 0/1 Aponi
						provider = { "n", 240777 },	-- Aponi Brightmane <Sunwalker Chieftain>
					}),
				},
			}),
			q(91274, {	-- Severing the Void
				sourceQuests = { 86807 },	-- The Gate
				providers = {
					{ "n", 236964 },	-- Arator
					{ "n", 237222 },	-- Light's Vanguard (Arator)
				},
				coord = { 49.7, 21.4, 2565 },	-- Parhelion Plaza, Isle of Quel'Danas (Intro)
				groups = {
					objective(6, {	-- 0/5 Sentinels activated
						providers = {
							{ "n", 246227 },	-- Quel'Danas Sentinel
							{ "n", 246245 },	-- Quel'Danas Sentinel
							{ "n", 246251 },	-- Quel'Danas Sentinel
							{ "n", 252671 },	-- Quel'Danas Sentinel
							{ "n", 246239 },	-- Quel'Danas Sentinel
							{ "n", 246247 },	-- Quel'Danas Sentinel
							{ "n", 246255 },	-- Quel'Danas Sentinel
							{ "n", 253455 },	-- Quel'Danas Sentinel
						},
					}),
				},
			}),
			q(86834, {	-- Voidborn Banishing
				sourceQuests = { 86807 },	-- The Gate
				qgs = {
					236964,	-- Arator
					237222,	-- Arator (mobileNPC)
				},
				coord = { 49.7, 21.4, 2565 },	-- Parhelion Plaza, Isle of Quel'Danas (Intro)
				groups = {
					objective(1, {	-- 0/1 The Wasting slain
						provider = { "n", 240600 },	-- The Wasting
						coord = { 41.6, 27.5, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
					}),
					objective(2, {	-- 0/1 Blightclaw slain
						provider = { "n", 240601 },	-- Blightclaw
						coord = { 46.2, 33.6, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
					}),
					objective(3, {	-- 0/1 Latrunculon slain
						provider = { "n", 240598 },	-- Latrunculon
						coord = { 37.0, 29.8, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
					}),
					i(251241),	-- Entropic Void Crystal
					i(251242),	-- Voidbound Lieutenant's Band
				},
			}),
			q(86848, {	-- Light's Arsenal
				sourceQuests = {
					91274,	-- Severing the Void
					86834,	-- Voidborn Banishing
				},
				provider = { "n", 237253 },	-- Lady Liadrin
				coord = { 45.2, 26.9, MAP.MIDNIGHT.ISLE_OF_QUELDANAS_SCENARIO },
				groups = {
					objective(2, {	-- 0/1 Warp Slicer
						provider = { "i", 238807 },	-- Warp Slicer
					}),
					objective(3, {	-- 0/1 Netherstrand Longbow
						provider = { "i", 238846 },	-- Netherstrand Longbow
					}),
					objective(4, {	-- 0/1 Staff of Disintegration
						provider = { "i", 238845 },	-- Staff of Disintegration
					}),
					objective(5, {	-- 0/1 Infinity Blades
						provider = { "i", 238844 },	-- Infinity Blades
					}),
					objective(6, {	-- 0/1 Cosmic Infuser
						provider = { "i", 238842 },	-- Cosmic Infuser
					}),
					objective(7, {	-- 0/1 Devastation
						provider = { "i", 238843 },	-- Devastation
					}),
					objective(8, {	-- 0/1 Proclamation of Light
						provider = { "i", 238864 },	-- Proclamation of Light
					}),
					objective(9, {	-- 0/1 Scourgebane
						provider = { "i", 238890 },	-- Scourgebane
					}),
					objective(10, {	-- 0/1 Shard of Naaru
						provider = { "i", 238891 },	-- Shard of Naaru
					}),
					i(251252),	-- Recovered Sanctum Axe
					i(251256),	-- Recovered Sanctum Blade
					i(251259),	-- Recovered Sanctum Bow
					i(251260),	-- Recovered Sanctum Dirk
					i(251255),	-- Recovered Sanctum Greatsword
					i(251250),	-- Recovered Sanctum Hacker
					i(251251),	-- Recovered Sanctum Hatchet
					i(251258),	-- Recovered Sanctum Pole
					i(251253),	-- Recovered Sanctum Rapier
					i(251257),	-- Recovered Sanctum Stave
					i(251254),	-- Recovered Sanctum Sword
				},
			}),
			q(86811, {	-- Ethereal Eradication
				sourceQuests = {
					91274,	-- Severing the Void
					86834,	-- Voidborn Banishing
				},
				provider = { "n", 236978 },	-- High Exarch Turalyon
				coord = { 45.4, 27.0, MAP.MIDNIGHT.ISLE_OF_QUELDANAS_SCENARIO },
				groups = {
					objective(1, {	-- 0/12 Shadowguard forces slain
						providers = {
							{ "n", 238186 },	-- Shadowguard Pillager
							{ "n", 245706 },	-- Shadowguard Fatestealer
							{ "n", 245707 },	-- Shadowguard Spoiler
							{ "n", 240892 },	-- Norkonahl the Looter
						},
						coords = {
							{ 44.8, 23.2, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
							{ 48.2, 29.8, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
							{ 44.4, 23.6, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
							{ 49.2, 22.4, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
						},
					}),
				},
			}),
			q(86849, {	-- Wrath Unleashed
				sourceQuests = {
					86811,	-- Ethereal Eradication
					86848,	-- Light's Arsenal
				},
				provider = { "n", 236978 },	-- High Exarch Turalyon
				coord = { 45.4, 27.0, MAP.MIDNIGHT.ISLE_OF_QUELDANAS_SCENARIO },
			}),
			q(86850, {	-- Broken Sun
				sourceQuests = { 86849 },	-- Wrath Unleashed
				provider = { "n", 237277 },	-- Lady Liadrin
				coord = { 45.8, 11.5, MAP.MIDNIGHT.ISLE_OF_QUELDANAS_SCENARIO },
				groups = {
					objective(1, {	-- 0/1 Escape on the Empowered Dragonhawk
						provider = { "n", 237388 },	-- Empowered Dragonhawk
						coord = { 39.6, 16.4, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
					}),
				},
			}),
			q(86852, {	-- Light's Last Stand
				sourceQuests = { 86850 },	-- Broken Sun
				provider = { "n", 237278 },	-- Lady Liadrin
				coord = { 51.8, 81.3, 2566 },	-- The Sunwell, Isle of Quel'Danas (Intro)
				-- Alex TODO: seems like lockCriteria for anything that are left behind for intro?
				-- Exo Note: If you ask me, everything before this point should be stuffed into 1 file. Quests, Bonus Objectives, Treasures and Rares. They are not accessible/available once you complete the intro.
				groups = {
					objective(2, {	-- 0/100% Void forces repelled
						providers = {
							{ "n", 241615 },	-- Voidborn Intruder
							{ "n", 244053 },	-- Voidmarked Intruder
							{ "n", 244047 },	-- Void-Runed Disruptor
							{ "n", 241617 },	-- Voidmarked Berserker
							{ "n", 259731 },	-- Voidswarm Reserve
						},
					}),
					objective(3, {	-- 0/1 Empowered by Sun's Ember
						provider = { "n", 252627 },	-- Sun's Ember
					}),
					objective(4, {	-- 0/1 Imperatus slain
						provider = { "n", 244088 },	-- Imperatus
					}),
				},
			}),
		}),
		q(86733, {	-- Silvermoon Negotiations
			sourceQuests = { 86852 },	-- Light's Last Stand
			provider = { "n", 236779 },	-- Lor'themar Theron
			coord = { 52.5, 88.2, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
			groups = {
				objective(1, {	-- 0/1 Arrive at the Sanctum of Light
					provider = { "n", 239527 },	-- Sanctum of Light
				}),
				i(248062),	-- Golden City Axe
				i(248076),	-- Golden City Baton
				i(248067),	-- Golden City Blade
				i(248070),	-- Golden City Claymore
				i(248063),	-- Golden City Cleaver
				i(248059),	-- Golden City Dagger
				i(248071),	-- Golden City Greatsword
				i(248061),	-- Golden City Hatchet
				i(248078),	-- Golden City Longbow
				i(248068),	-- Golden City Shortsword
				i(248075),	-- Golden City Staff
			},
		}),
		q(86734, {	-- Diplomacy
			sourceQuests = { 86733 },	-- Silvermoon Negotiations
			provider = { "n", 235787 },	-- Lor'themar Theron
			coord = { 45.4, 70.3, MAP.MIDNIGHT.SILVERMOON_CITY },
		}),
		{	-- Paved in Ash
			aqd = q(86735),	-- Paved in Ash [A]
			hqd = q(86736),	-- Paved in Ash [H]
			sourceQuests = { 86734 },	-- Diplomacy
			provider = { "n", 235787 },	-- Lor'themar Theron
			coord = { 45.4, 70.3, MAP.MIDNIGHT.SILVERMOON_CITY },
			groups = {
				i(248044),	-- Reluctant Diplomat's Bracers
				i(248042),	-- Reluctant Diplomat's Cuffs
				i(248043),	-- Reluctant Diplomat's Vambraces
				i(248045),	-- Reluctant Diplomat's Wraps
				i(263231),	-- Silvermoon Curio Shelves (DECOR!)
				i(250352),	-- Worn Supply Bag
			},
		},
		q(94957, {	-- War of Light and Shadow
			-- This requires to not use the first alt campaign skip
			--sourceQuests = { TODO },	-- TODO
			--lockCriteria = { 1, "questID", TODO },	-- TODO
			provider = { "n", 240523 },	-- Scouting Map
			coord = { 45.5, 70.4, MAP.MIDNIGHT.SILVERMOON_CITY },
			isBreadcrumb = true,
		}),
		-- due to hqt after this quest, I currently treat this as end of all intro part for Midnight
		n(BONUS_OBJECTIVES, {
			q(89441, {	-- Clear the Decks
				description = BECOMES_AVAILABLE_AFTER_ACCEPTING_THE_HOUR_OF_NEED_DESCRIPTION,
				sourceQuests = {
					86770,	-- Champions of Quel'Danas
					89271,	-- My Son
					86780,	-- Where Heroes Hold
				},
				coord = { 39.8, 57.4, MAP.MIDNIGHT.ISLE_OF_QUELDANAS_SCENARIO },
				lockCriteria = { 1, "questID", 86852 },	-- Light's Last Stand
				groups = {
					objective(1, {	-- 0/12 Voidborn Infester slain
						providers = {
							{ "n", 242421 },	-- Voidborn Infester
							{ "n", 242454 },	-- Voidborn Infester
							{ "n", 242443 },	-- Malspawn Harbinger
						},
						coords = {
							{ 35.6, 56.2, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
							{ 40.0, 57.4, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
							{ 36.8, 57.4, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
						},
					}),
				},
			}),
			q(90849, {	-- Light Show
				sourceQuests = { 86807 },	-- The Gate
				coord = { 36.2, 27.5, MAP.MIDNIGHT.ISLE_OF_QUELDANAS_SCENARIO },
				lockCriteria = { 1, "questID", 86852 },	-- Light's Last Stand
				groups = {
					objective(1, {	-- 0/10 Twilight Saboteur slain
						providers = {
							{ "n", 246280 },	-- Twilight Saboteur
							{ "n", 246302 },	-- Twilight Wrecker
						},
						coords = {
							{ 38.2, 22.6, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
							{ 39.2, 23.4, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
						},
					}),
				},
			}),
			q(89440, {	-- Protecting the Flank
				sourceQuests = { 86807 },	-- The Gate
				coord = { 55.5, 28.0, MAP.MIDNIGHT.ISLE_OF_QUELDANAS_SCENARIO },
				lockCriteria = { 1, "questID", 86852 },	-- Light's Last Stand
				groups = {
					objective(1, {	-- 0/20 Corrupted Squallfin slain
						provider = { "n", 244094 },	-- Corrupted Squallfin
					}),
					objective(2, {	-- 0/1 Void Manifestation slain
						provider = { "n", 244096 },	-- Void Manifestation
					}),
				},
			}),
		}),
	}),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.MID, {
	m(MAP.MIDNIGHT.QUELTHALAS, {
		m(MAP.MIDNIGHT.ISLE_OF_QUELDANAS, {
			n(QUESTS, {
				-- During questing
				q(92714),	-- Flag Midnight Promotional (spellID 1257590), after turning in 'Paved in Ash' (86735)
				--q(95535),	-- Triggered after turning in 'Paved in Ash' (86735) / Alex TODO: possible whatever rng was happening on build and not related here, remove this if it is for it. Double up in Prey.lua
				q(93817),	-- Triggered after turning in 'Silvermoon Negotiations' (86733)
			}),
		}),
	}),
}));
