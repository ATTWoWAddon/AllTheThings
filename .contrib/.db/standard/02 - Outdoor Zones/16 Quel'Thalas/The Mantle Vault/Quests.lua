---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local DIALOGUE_BECOMES_AVAILABLE_AFTER_ACCEPTING_SCAVENGED_SHINY_SCRAP_DESCRIPTION = createLocalizationString({
	readable = "Dialogue becomes available after accepting 'Scavenged Shiny Scraps' (95754).",
	constant = "DIALOGUE_BECOMES_AVAILABLE_AFTER_ACCEPTING_SCAVENGED_SHINY_SCRAP_DESCRIPTION",
	export = true,
	text = {
		en = "Dialogue becomes available after accepting 'Scavenged Shiny Scraps' (95754).",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "接受“拾来的闪亮碎屑”（95754）后解锁对话。",
		-- TODO: tw = "",
	},
});
local QUEST_IS_PUSHED_ONCE_YOU_STEP_INTO_THE_DESCRIPTION = createLocalizationString({
	readable = "Quest is pushed once you step into the liquid Azerite in given area",
	constant = "QUEST_IS_PUSHED_ONCE_YOU_STEP_INTO_THE_DESCRIPTION",
	export = true,
	text = {
		en = "Quest is pushed once you step into the liquid Azerite in given area",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "一旦踏入指定区域的液态艾泽里特，就会推送该任务。",
		-- TODO: tw = "",
	},
});
local ALTHOUGH_YOU_CAN_OBTAIN_THIS_QS_AND_START_DESCRIPTION = createLocalizationString({
	readable = "Although you can obtain this QS and start the quest at any point, you must complete 'Th...",
	constant = "ALTHOUGH_YOU_CAN_OBTAIN_THIS_QS_AND_START_DESCRIPTION",
	export = true,
	text = {
		en = "Although you can obtain this QS and start the quest at any point, you must complete 'The Earthwound' questline in order to progress through.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "虽然你可以在任意时刻获得此任务起始物品并开始任务，但必须完成“大地创伤”任务线才能继续推进。",
		-- TODO: tw = "",
	},
});

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.THE_MANTLE_VAULT, {
	n(QUESTS, {
		--n(BONUS_OBJECTIVES, { }),
		header(HEADERS.Achievement, 62397, {	-- Eclipsed
			header(HEADERS.AchCriteria, 62397.01, {	-- Storming the Worldcore
				q(95717, {	-- Storming the Core
					qg = 262260,	-- Dagran Thaurissan II (mobileNPC)
					coord = { 45.7, 73.0, MAP.MIDNIGHT.SILVERMOON_CITY },	-- Wanders around this point
				}),
				q(95718, {	-- What Happened to Arator?
					sourceQuest = 95717,	-- Storming the Core
					qg = 262260,	-- Dagran Thaurissan II (mobileNPC)
					coord = { 45.7, 73.0, MAP.MIDNIGHT.SILVERMOON_CITY },	-- Wanders around this point
				}),
				q(95719, {	-- Keep Your Feet Underground
					sourceQuest = 95718,	-- What Happened to Arator?
					qg = 262273,	-- Dagran Thaurissan II
					coord = { 78.0, 44.8, HALLOWFALL },
					groups = { i(288061) },	-- World Soul's Fleeting Splinter
				}),
				q(95720, {	-- Smiting the Air
					sourceQuest = 95719,	-- Keep Your Feet Underground
					qg = 262277,	-- Arator
					coord = { 52.6, 83.0, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				}),
				q(95721, {	-- Shot in the Dark
					sourceQuest = 95720,	-- Smiting the Air
					qg = 262291,	-- Arator
					coord = { 52.7, 45.9, MAP.MIDNIGHT.THE_MANTLE_VAULT },
					groups = {
						i(286033),	-- Coredweller's Tunic
						i(286040),	-- Frock of Buried Memories
						i(286026),	-- Ringmail of the Lost Edict
						i(286051),	-- Unearthed Sentinel's Breastplate
					},
				}),
				q(95723, {	-- Trick in the Light
					sourceQuest = 95721,	-- Shot in the Dark
					qg = 271240,	-- Arator
					coord = { 62.6, 35.9, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				}),
				q(95722, {	-- The One Who Knocks
					sourceQuest = 95723,	-- Trick in the Light
					qg = 271269,	-- Arator
					coord = { 63.8, 25.5, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				}),
				q(98290, {	-- Proof of Faith
					sourceQuest = 95722,	-- The One Who Knocks
					qg = 271384,	-- Arator
					coord = { 40.3, 21.8, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				}),
				q(95724, {	-- Shadow Strings
					sourceQuest = 98290,	-- Proof of Faith
					qg = 271384,	-- Arator
					coord = { 41.5, 18.7, MAP.MIDNIGHT.THE_MANTLE_VAULT },
					groups = {
						i(286056),	-- Mantle Vault Halberd
						i(286066),	-- Mantle Vault Handaxe
						i(286062),	-- Mantle Vault Knife
						i(286181),	-- Mantle Vault Pillar
						i(286057),	-- Mantle Vault Shooter
						i(286061),	-- Mantle Vault Spellblade
						i(286064),	-- Mantle Vault Stabber
						i(286059),	-- Mantle Vault Thrasher
						i(286068),	-- Mantle Vault Warglaive
					},
				}),
				q(95725, {	-- Secure the Area!
					sourceQuest = 95724,	-- Shadow Strings
					qg = 262411,	-- High Speaker Brinthe
					coord = { 52.7, 80.9, MAP.MIDNIGHT.THE_MANTLE_VAULT },
					groups = { i(291354) },	-- Earthen Defense Artillery (DECOR!)
				}),
				q(95777, {	-- These Are Earthen Resources
					sourceQuest = 95724,	-- Shadow Strings
					qg = 262411,	-- High Speaker Brinthe
					coord = { 52.7, 80.9, MAP.MIDNIGHT.THE_MANTLE_VAULT },
					qi = 275758,	-- Earthen Demo-Charge (PQI!)
					groups = {
						i(286172),	-- Bindings of Buried Memories
						i(286170),	-- Bracers of the Lost Edict
						i(286171),	-- Coredweller's Bands
						i(286169),	-- Unearthed Sentinel's Wristguards
					},
				}),
				------ Stay awhile and listen ------
				--hqt(??, {	-- Stay awhile and listen: Alleria and Turalyon
				--	name = "Stay awhile and listen: Alleria and Turalyon",
				--	description = "Dialogue becomes available after accepting 'These Are Earthen Resources' (95777).",
				--	sourceQuest = 95724,	-- Shadow Strings
				--	qg = 262498,	-- High Exarch Turalyon
				--	coord = { 53.2, 82.5, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				--}),
				--
				q(98130, {	-- Blood from the Soul
					sourceQuest = 95724,	-- Shadow Strings
					qg = 262415,	-- Orweyna
					coord = { 52.9, 81.0, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				}),
			}),
			header(HEADERS.AchCriteria, 62397.02, {	-- Search for the Thraegar
				q(96827, {	-- Required Update
					sourceQuests = {
						95725,	-- Secure the Area!
						95777,	-- These Are Earthen Resources
						98130,	-- Blood from the Soul
					},
					qg = 262411,	-- High Speaker Brinthe
					coord = { 52.7, 80.9, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				}),
				q(95752, {	-- Hardware Maintenance
					sourceQuest = 96827,	-- Required Update
					qg = 262607,	-- Dagran Thaurissan II
					coord = { 52.7, 74.2, MAP.MIDNIGHT.THE_MANTLE_VAULT },
					groups = {
						i(286023),	-- Coif of the Lost Edict
						i(286030),	-- Coredweller's Cover
						i(286037),	-- Hood of Buried Memories
						i(286048),	-- Unearthed Sentinel's Helm
					},
				}),
				q(95756, {	-- Disrupt the Matrix
					sourceQuest = 95752,	-- Hardware Maintenance
					qg = 262603,	-- Alleria Windrunner
					coord = { 52.7, 74.5, MAP.MIDNIGHT.THE_MANTLE_VAULT },
					qi = 271426,	-- Void Lure (QI!)
				}),
				q(95754, {	-- Scavenged Shiny Scraps
					sourceQuest = 95752,	-- Hardware Maintenance
					qg = 262604,	-- High Exarch Turalyon
					coord = { 52.7, 74.5, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				}),
				------ Stay awhile and listen ------
				hqt(98820, {	-- Stay awhile and listen: Arator
					name = "Stay awhile and listen: Arator",
					description = DIALOGUE_BECOMES_AVAILABLE_AFTER_ACCEPTING_SCAVENGED_SHINY_SCRAP_DESCRIPTION,
					sourceQuest = 95754,	-- Scavenged Shiny Scraps
					qg = 262602,	-- Arator
					coord = { 52.6, 74.2, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				}),
				--
			}),
			--header(HEADERS.AchCriteria, 62397.03, { }),	-- Why We Fight
			--header(HEADERS.AchCriteria, 62397.04, { }),	-- Darkest Night
			--header(HEADERS.AchCriteria, 62397.05, { }),	-- Dawn of the Worldsoul
		}),
		header(HEADERS.Achievement, 62515, {	-- Sojourner of the Mantle Vault
			header(HEADERS.AchCriteria, 62515.01, {	-- Explosive Expectations
				q(100407, {	-- Lifeblood
					description = QUEST_IS_PUSHED_ONCE_YOU_STEP_INTO_THE_DESCRIPTION,
					sourceQuest = 98130,	-- Blood from the Soul
					coord = { 23.1, 37.5, MAP.MIDNIGHT.THE_MANTLE_VAULT },
					isBreadcrumb = true,
				}),
				q(95837, {	-- Pure Abundance
					sourceQuests = {
						98130,	-- Blood from the Soul
						100407,	-- Lifeblood
					},
					qg = 262859,	-- Daonan Hael
					coord = { 51.6, 80.8, MAP.MIDNIGHT.THE_MANTLE_VAULT },
					qi = 271104,	-- Pure Azerite Chunk (QI!)
				}),
				q(95838, {	-- Violently Volatile
					sourceQuest = 95837,	-- Pure Abundance
					qg = 262859,	-- Daonan Hael
					coord = { 51.6, 80.8, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				}),
				q(95839, {	-- A Raging Heart
					sourceQuest = 95838,	-- Violently Volatile
					qg = 262859,	-- Daonan Hael
					coord = { 51.6, 80.8, MAP.MIDNIGHT.THE_MANTLE_VAULT },
					groups = {
						o(652149, {	-- Chisel
							coord = { 51.6, 80.4, MAP.MIDNIGHT.THE_MANTLE_VAULT },
							groups = { i(274283) },	-- Chisel (QI!)
						}),
					},
				}),
				q(95840, {	-- Controlled Volatility
					sourceQuest = 95839,	-- A Raging Heart
					qg = 262859,	-- Daonan Hael
					coord = { 51.6, 80.8, MAP.MIDNIGHT.THE_MANTLE_VAULT },
					groups = {
						i(288255),	-- Hael's Azerite Loop
						i(288257),	-- Hael's Finest Necklace
					},
				}),
			}),
			--header(HEADERS.AchCriteria, 62515.02, { }),	-- A Brother from Another Mother
			--header(HEADERS.AchCriteria, 62515.03, { }),	-- Core Memories
			--header(HEADERS.AchCriteria, 62515.04, { }),	-- An Orderly Nature
			header(HEADERS.AchCriteria, 62515.05, {	-- The Flame Which Keeps Us Going
				q(96234, {	-- Fading Light
					sourceQuest = 98130,	-- Blood from the Soul
					qg = 264116,	-- Lamplighter Pauldrons
					coord = { 84.1, 18.5, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				}),
				q(96235, {	-- Light Diminished
					sourceQuest = 96234,	-- Fading Light
					qg = 264085,	-- Findan Laght
					coord = { 86.6, 13.7, MAP.MIDNIGHT.THE_MANTLE_VAULT },
					qi = 273306,	-- Findan's Tinderbox (PQI!)
				}),
				q(96236, {	-- His Final Request
					sourceQuest = 96235,	-- Light Diminished
					qg = 264325,	-- Findan Laght
					coord = { 86.6, 13.8, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				}),
				q(96237, {	-- A Twinkling Star
					sourceQuest = 96236,	-- His Final Request
					qg = 264383,	-- Syndil Laght
					coord = { 55.6, 88.4, MAP.MIDNIGHT.THE_MANTLE_VAULT },
					groups = {
						o(650354, {	-- Pile of Rocks
							coord = { 89.1, 38.6, MAP.MIDNIGHT.THE_MANTLE_VAULT },
							groups = { i(273657) },	-- Pile of Rocks (QI!)
						}),
						--
						i(288249),	-- Syndil's Weavercloth Cloak
					},
				}),
			}),
			--header(HEADERS.AchCriteria, 62515.06, { }),	-- The Earthwound
			header(HEADERS.AchCriteria, 62515.07, {	-- Null and Void
				q(95474, {	-- Fuel for the Void
					sourceQuest = 95718,	-- What Happened to Arator?
					qg = 261290,	-- Riftblade Maella
					coord = { 45.7, 73.0, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				}),
				q(95475, {	-- Tools of the Void
					sourceQuest = 95718,	-- What Happened to Arator?
					qg = 261290,	-- Riftblade Maella
					coord = { 45.7, 73.0, MAP.MIDNIGHT.THE_MANTLE_VAULT },
					groups = {
						o(642806, {	-- Voidglass Crystal
							i(269815),	-- Voidglass Nullcrystal Shards (QI!)
						}),
					},
				}),
				q(95476, {	-- Void and Null
					sourceQuests = {
						95474,	-- Fuel for the Void
						95475,	-- Tools of the Void
					},
					qg = 261291,	-- Riftblade Maella
					coord = { 82.3, 47.6, MAP.MIDNIGHT.THE_MANTLE_VAULT },
					qis = {
						269814,	-- Nullification Shard (PQI!)
						269816,	-- Voidglass Husk (QI!)
					},
				}),
				q(95477, {	-- Broken Anywhere
					sourceQuest = 95476,	-- Void and Null
					qg = 261291,	-- Riftblade Maella
					coord = { 82.3, 47.6, MAP.MIDNIGHT.THE_MANTLE_VAULT },
					qi = 270140,	-- Nullification Shard (PQI!)
				}),
				q(95478, {	-- Broken Everywhere
					sourceQuest = 95476,	-- Void and Null
					qg = 261291,	-- Riftblade Maella
					coord = { 82.3, 47.6, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				}),
				q(95479, {	-- Breach from Above
					sourceQuests = {
						95477,	-- Broken Anywhere
						95478,	-- Broken Everywhere
					},
					qg = 261292,	-- Riftblade Maella
					coord = { 73.8, 43.5, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				}),
				q(95480, {	-- Void Against Void
					sourceQuest = 95479,	-- Breach from Above
					qg = 261292,	-- Riftblade Maella
					coord = { 73.8, 43.5, MAP.MIDNIGHT.THE_MANTLE_VAULT },
					qi = 270141,	-- Nullification Shard (PQI!)
					groups = { iensemble(290433) },	-- Ensemble: Egressa's Headwear (COSMETIC!)
				}),
			}),
			--header(HEADERS.AchCriteria, 62515.08, { }),	-- Deep Negotiation
			--header(HEADERS.AchCriteria, 62515.09, { }),	-- Stonewar
		}),
		header(HEADERS.Spell, 1302226, {	-- Kyanaxx
			q(100129, {	-- The Core of Kyanaxx
				description = ALTHOUGH_YOU_CAN_OBTAIN_THIS_QS_AND_START_DESCRIPTION,
				--sourceQuest = XXXXX,	-- TODO: Final quest of 'The Earthwound' questline
				--sourceQuestNumRequired = 0,	-- Read description. This is here so that quest does not trigger a report but still displays the required quest.
				qs = 290287,	-- Core of Kyanaxx (QS!)
				maps = { MAP.MIDNIGHT.THE_MANTLE_VAULT },
			}),
		}),
		n(SPECIAL, {
			q(98732, {	-- Unto the Light
				sourceQuest = 98130,	-- Blood from the Soul
				qg = 279745,	-- Lord Grayson Shadowbreaker
				coord = { 63.8, 25.5, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				groups = {
					i(290347),	-- Vanguard of Light's Tabard (COSMETIC!)
					o(716663, {	-- Blade of House Shadowbreaker
						i(290285),	-- Blade of House Shadowbreaker (QI!)
					}),
				},
			}),
		}),
	}),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.MID, {
	m(MAP.MIDNIGHT.QUELTHALAS, {
		m(MAP.MIDNIGHT.THE_MANTLE_VAULT, {
			timeline = { ADDED_12_2_0 },
			groups = {
				n(QUESTS, {
					q(95565),	-- The Radiant Core faction unlocked, after turning in Shadow Strings (95724)
				}),
			},
		}),
	}),
}));
