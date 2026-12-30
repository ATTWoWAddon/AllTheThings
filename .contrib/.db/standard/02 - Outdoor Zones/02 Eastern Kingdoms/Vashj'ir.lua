---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------
-- Crieve NOTE: I have my eyes on this file. I don't like how disconnected everything is. Sorta feels like the subzones are pointless. and only make it so that parts and pieces are split up unnecessarily. When Cata Classic comes out I'll think about rearranging things.

-- Descriptions used by this file.
local THIS_VERSION_IS_PROVIDED_IF_YOU_ABANDON_THE_DESCRIPTION = createLocalizationString({
	readable = "This version is provided if you abandon the quest granted by killing a Hellscream Seadog.",
	constant = "THIS_VERSION_IS_PROVIDED_IF_YOU_ABANDON_THE_DESCRIPTION",
	export = true,
	text = {
		en = "This version is provided if you abandon the quest granted by killing a |cFFFFD700Hellscream Seadog|r.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "若你放弃通过击杀|cFFFFD700地狱咆哮海狗|r获得的任务，则会提供此版本。",
		-- TODO: tw = "",
	},
});
local REMORA_HAMMERHEAD_DESCRIPTION = createLocalizationString({
	readable = "2 Remora, 3 Hammerhead",
	constant = "REMORA_HAMMERHEAD_DESCRIPTION",
	export = true,
	text = {
		en = "2 Remora, 3 Hammerhead",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "2条吸盘鱼，3条锤头鲨",
		-- TODO: tw = "",
	},
});
local ONLY_DROPS_WHEN_THE_ASCEND_NO_MORE_QUEST_DESCRIPTION = createLocalizationString({
	readable = "Only drops when the Ascend No More! quest has been accepted or completed.",
	constant = "ONLY_DROPS_WHEN_THE_ASCEND_NO_MORE_QUEST_DESCRIPTION",
	export = true,
	text = {
		en = "Only drops when the |cFFFFD700Ascend No More!|r quest has been accepted or completed.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "只有在接受或完成|cFFFFD700不再飞升！|r任务后才会掉落。",
		-- TODO: tw = "",
	},
});
local THIS_VERSION_IS_PROVIDED_IF_YOU_ABANDON_THE_AE58A_DESCRIPTION = createLocalizationString({
	readable = "This version is provided if you abandon the quest granted by killing an Alliance Sea-Sc...",
	constant = "THIS_VERSION_IS_PROVIDED_IF_YOU_ABANDON_THE_AE58A_DESCRIPTION",
	export = true,
	text = {
		en = "This version is provided if you abandon the quest granted by killing an |cFFFFD700Alliance Sea-Scout|r.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "若你放弃通过击杀|cFFFFD700联盟海上斥候|r获得的任务，则会提供此版本。",
		-- TODO: tw = "",
	},
});
local TAMEABLE_SPIRIT_BEAST_FOR_HUNTERS_DESCRIPTION = createLocalizationString({
	readable = "Tameable Spirit Beast for hunters.",
	constant = "TAMEABLE_SPIRIT_BEAST_FOR_HUNTERS_DESCRIPTION",
	export = true,
	text = {
		en = "Tameable Spirit Beast for hunters.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可供猎人驯服的灵魂兽。",
		-- TODO: tw = "",
	},
});
local ACCEPTING_THE_QUEST_CALL_OF_DUTY_WILL_INSTANTLY_DESCRIPTION = createLocalizationString({
	readable = "Accepting the quest 'Call of Duty' will instantly teleport you to Vashj'ir. Although th...",
	constant = "ACCEPTING_THE_QUEST_CALL_OF_DUTY_WILL_INSTANTLY_DESCRIPTION",
	export = true,
	text = {
		en = "Accepting the quest 'Call of Duty' will instantly teleport you to Vashj'ir. Although the old event and cutscene is skipped, the questline is still intact.\n\nIf Burns do not offer you the quest, you might be phased due to Legion intro questline (even by being within the eligible level range!).",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "接受任务“使命在召唤”后，你会立即被传送到瓦丝琪尔。虽然旧版事件和过场动画会被跳过，但任务线仍然完整。\n\n如果伯恩斯没有向你提供此任务，你可能因为军团再临的起始任务线而处于不同的位面（即便你的等级已在可接取范围内！）。",
		-- TODO: tw = "",
	},
});
local TAKE_THE_QUEST_OH_THE_INSANITY_FROM_BUDD_DESCRIPTION = createLocalizationString({
	readable = "Take the quest 'Oh, the Insanity!' from Budd, turn in all quests at the Smuggler's Scar...",
	constant = "TAKE_THE_QUEST_OH_THE_INSANITY_FROM_BUDD_DESCRIPTION",
	export = true,
	text = {
		en = "Take the quest 'Oh, the Insanity!' from Budd, turn in all quests at the Smuggler's Scar cave, and then start killing Gilbin Collectors to get the quest 'Lady La-La's Medallion.'",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "从巴德处接受任务“噢，疯狂！”，在走私者裂口的洞穴交完所有任务，然后开始击杀吉尔布林收集者以获得任务“拉拉女士的徽章”。",
		-- TODO: tw = "",
	},
});
local GRANTED_AUTOMATICALLY_FROM_KILLING_ANY_EEL_DESCRIPTION = createLocalizationString({
	readable = "Granted automatically from killing any eel.",
	constant = "GRANTED_AUTOMATICALLY_FROM_KILLING_ANY_EEL_DESCRIPTION",
	export = true,
	text = {
		en = "Granted automatically from killing any eel.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "击杀任意鳗鱼后自动获得。",
		-- TODO: tw = "",
	},
});
local IF_YOU_ABANDON_THIS_QUEST_LEAVE_THE_AREA_823DB_DESCRIPTION = createLocalizationString({
	readable = "If you abandon this quest, leave the area and swim back to the boat. You must NOT use a...",
	constant = "IF_YOU_ABANDON_THIS_QUEST_LEAVE_THE_AREA_823DB_DESCRIPTION",
	export = true,
	text = {
		en = "If you abandon this quest, leave the area and swim back to the boat. You must NOT use a mount.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果放弃此任务，请离开该区域并游回船上。切记不要使用坐骑。",
		-- TODO: tw = "",
	},
});
local MUST_BE_ON_VISIONS_OF_THE_PAST_THE_DESCRIPTION = createLocalizationString({
	readable = "Must be on Visions of the Past: The Slaughter of Biel'aran Ridge to accept this quest.",
	constant = "MUST_BE_ON_VISIONS_OF_THE_PAST_THE_DESCRIPTION",
	export = true,
	text = {
		en = "Must be on |cFFFFD700Visions of the Past: The Slaughter of Biel'aran Ridge|r to accept this quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "必须处于|cFFFFD700往昔的幻象：比尔拉兰海岭的屠杀|r任务阶段才能接受此任务。",
		-- TODO: tw = "",
	},
});
local MUST_BE_ON_VISIONS_OF_THE_PAST_RISE_DESCRIPTION = createLocalizationString({
	readable = "Must be on Visions of the Past: Rise from the Deep to accept this quest.",
	constant = "MUST_BE_ON_VISIONS_OF_THE_PAST_RISE_DESCRIPTION",
	export = true,
	text = {
		en = "Must be on |cFFFFD700Visions of the Past: Rise from the Deep|r to accept this quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "必须处于|cFFFFD700往昔的幻象：自深海崛起|r任务阶段才能接受此任务。",
		-- TODO: tw = "",
	},
});
local MUST_BE_ON_VISIONS_OF_THE_PAST_THE_EAF3E_DESCRIPTION = createLocalizationString({
	readable = "Must be on Visions of the Past: The Invasion of Vashj'ir to get this quest.",
	constant = "MUST_BE_ON_VISIONS_OF_THE_PAST_THE_EAF3E_DESCRIPTION",
	export = true,
	text = {
		en = "Must be on |cFFFFD700Visions of the Past: The Invasion of Vashj'ir|r to get this quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "必须处于|cFFFFD700往昔的幻象：瓦丝琪尔入侵|r任务阶段才能接到此任务。",
		-- TODO: tw = "",
	},
});

maproot(EASTERN_KINGDOMS, VASHJIR, {
	lore = "Vashj'ir is an underwater zone. Players receive underwater breathing, swim speed buffs, and eventually a sea horse mount early on in questing to make transportation easier. Players learn about the history of the Highborne, as this city was home to Lady Vashj before the Sundering. Players learn about the threat of Ozumat, culminating in a battle between Neptulon and the naga.",
	icon = 409551,
	timeline = { ADDED_4_0_3 },
	groups = {
		n(ACHIEVEMENTS, {
			ach(5318, {	-- 20,000 Leagues Under the Sea (A)
				sourceQuests = {
					26193,	-- Defending the Rift (A)
					-- TODO: There are a lot more source quests than just this, but no good info on what they are
				},
				maps = { VASHJIR_ABYSSAL_DEPTHS },
				races = ALLIANCE_ONLY,
			}),
			ach(5319, {	-- 20,000 Leagues Under the Sea (H)
				sourceQuests = {
					26194,	-- Defending the Rift (H)
					-- TODO: There are a lot more source quests than just this, but no good info on what they are
				},
				maps = { VASHJIR_ABYSSAL_DEPTHS },
				races = HORDE_ONLY,
			}),
			ach(4825, {	-- Explore Vashj'ir
				maps = {
					VASHJIR_KELPTHAR_FOREST,
					VASHJIR_ABYSSAL_DEPTHS,
					VASHJIR_SHIMMERING_EXPANSE,
				},
			}),
			ach(4975, {	-- From Hell's Heart I Stab at Thee
				cr = 40728,	-- Whale Shark
				maps = {
					VASHJIR_KELPTHAR_FOREST,
					VASHJIR_ABYSSAL_DEPTHS,
					VASHJIR_SHIMMERING_EXPANSE,
				},
			}),
			ach(4869, {	-- Sinking into Vashj'ir (A)
				races = ALLIANCE_ONLY,
				-- #if AFTER 7.3.5
				_doautomation = true,
				-- #else
				sourceQuests = {
					25558,	-- All or Nothing
					25638,	-- A Desperate Plea
					25743,	-- Decisions, Decisions
					25888,	-- Decompression
					27708,	-- The Warden's Time
					25885,	-- What? What? In My Gut...?
					25456,	-- Back in One Piece
					25922,	-- Waking the Beast
					25626,	-- Visions of the Past: Rise from the Deep
					25987,	-- Put It On
					26143,	-- All That Rises
					26193,	-- Defending the Rift
				},
				-- #endif
			}),
			ach(4982, {	-- Sinking into Vashj'ir (H)
				races = HORDE_ONLY,
				-- #if AFTER 7.3.5
				_doautomation = true,
				-- #else
				sourceQuests = {
					25949,	-- Blood and Thunder!
					25638,	-- A Desperate Plea
					25743,	-- Decisions, Decisions
					26008,	-- Decompression
					27708,	-- The Warden's Time
					26040,	-- What? What? In My Gut...?
					25456,	-- Back in One Piece
					25996,	-- Waking the Beast
					26135,	-- Visions of the Past: Rise from the Deep
					25988,	-- Put It On
					26143,	-- All That Rises
					26194,	-- Defending the Rift
				},
				-- #endif
			}),
			achWithRep(4881, FACTION_THE_EARTHEN_RING, {	-- The Earthen Ring
				maps = {
					VASHJIR_ABYSSAL_DEPTHS,
					VASHJIR_KELPTHAR_FOREST,
					VASHJIR_SHIMMERING_EXPANSE,
				},
			}),
		}),
		n(FACTIONS, {
			faction(FACTION_THE_EARTHEN_RING, {	-- The Earthen Ring
				provider = { "i", 65905 },	-- Tabard of the Earthen Ring
				maps = {
					VASHJIR_ABYSSAL_DEPTHS,
					VASHJIR_KELPTHAR_FOREST,
					VASHJIR_SHIMMERING_EXPANSE,
				},
			}),
		}),
		m(VASHJIR_ABYSSAL_DEPTHS, {
			lore = "Abyssal Depths is the last, and darkest zone, players reach when questing in Vash'jir. They are home to the ancient god L'ghorek, which the Twilight Hammer is siphoning energy from to be prepared when fighting Neptulon in the future.",
			icon = 409551,
			groups = {
				explorationHeader({
					exploration(5135),	-- Abandoned Reef
					exploration(5047),	-- Abyssal Breach
					exploration(4976),	-- Darkbreak Cove
					exploration(5101),	-- Deepfin Ridge
					exploration(4977),	-- Korthun's End
					exploration(4971),	-- L'ghorek
					exploration(4975),	-- Tenebrous Cavern
					exploration(4974),	-- Underlight Canyon
				}),
				n(FLIGHT_PATHS, {
					fp(524, {	-- Daybreak Cove, Vashj'ir
						cr = 40866,	-- Swift Seahorse <Flight Master>
						coord = { 56.8, 75.4, VASHJIR_ABYSSAL_DEPTHS },
						races = ALLIANCE_ONLY,
					}),
					fp(526, {	-- Tenebrous Cavern, Vashj'ir
						cr = 40873,	-- Swift Seahorse <Flight Master>
						coord = { 53.8, 59.6, VASHJIR_ABYSSAL_DEPTHS },
						races = HORDE_ONLY,
					}),
				}),
				n(QUESTS, {
					q(26017, {	-- A Lure
						sourceQuest = 26015,	-- Phosphora Hunting
						qg = 41910,	-- Humphrey Digsong
						coord = { 47.3, 49.7, VASHJIR_ABYSSAL_DEPTHS },
						races = ALLIANCE_ONLY,
						qi = 56572,	-- Phosphora Fedora (PQI!)
						groups = {
							objective(1, {	-- 0/30 Underlight Nibbler
								provider = { "i", 56569 },	-- Underlight Nibbler
							}),
							i(56572),	-- Phosphora Fedora
						},
					}),
					q(25977, {	-- A Standard Day for Azrajar (A)
						sourceQuest = 26080,	-- One Last Favor
						qg = 41667,	-- Lieutenant "Foxy" Topper
						coord = { 55.4, 72.9, VASHJIR_ABYSSAL_DEPTHS },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Banner planted in Fathom-Caller Azrajar's corpse
								providers = {
									{ "n", 41590},	-- Fathom-Caller Azrajar
									{ "i", 56250},	-- Alliance Standard
								},
							}),
							i(59639),	-- Spikemender Shoulderplates
							i(59638),	-- Necklace of the Furious Standard
							-- #if BEFORE MOP
							i(59640, {	-- Fetish of Azrajar
								timeline = { REMOVED_5_0_4 },
							}),
							-- #endif
						},
					}),
					q(25980, {	-- A Standard Day for Azrajar (H)
						sourceQuest = 26092,	-- Orako's Report
						qg = 41670,	-- Sergeant Gertrude
						coord = { 51.4, 60.8, VASHJIR_ABYSSAL_DEPTHS },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Banner planted in Fathom-Caller Azrajar's corpse
								providers = {
									{ "n", 41590},	-- Fathom-Caller Azrajar
									{ "i", 56255},	-- Horde Standard
								},
							}),
							i(59636),	-- Spikemender Shoulderplates
							i(59635),	-- Necklace of the Furious Standard
							-- #if BEFORE MOP
							i(59637, {	-- Fetish of Azrajar
								timeline = { REMOVED_5_0_4 },
							}),
							-- #endif
						},
					}),
					q(26143, {	-- All that Rises
						sourceQuest = 26154,	-- Twilight Extermination
						qg = 42197,	-- L'ghorek
						coord = { 38.4, 45.3, VASHJIR_ABYSSAL_DEPTHS },
						groups = {
							objective(1, {	-- 0/1 Hallazeal the Ascended slain
								provider = { "n", 41659 },	-- Hallazeal the Ascended
							}),
							i(59609),	-- Bracers of the Vanquished God
							i(59608),	-- Chestguard of the Expired Duty
							i(59610),	-- Bottled Neurons
							i(59607),	-- Hallazeal's Demise
						},
					}),
					q(26142, {	-- Ascend No More!
						sourceQuest = 26140,	-- Communing with the Ancient
						qg = 42197,	-- L'ghorek
						coord = { 38.4, 45.3, VASHJIR_ABYSSAL_DEPTHS },
						groups = {
							objective(1, {	-- 0/5 Ancient Conduits destroyed
								provider = { "o", 203699 },	-- Ancient Conduit
							}),
						},
					}),
					q(26181, {	-- Back to Darkbreak Cove
						sourceQuest = 26143,	-- All That Rises
						qg = 42197,	-- L'ghorek
						coord = { 38.4, 45.3, VASHJIR_ABYSSAL_DEPTHS },
						races = ALLIANCE_ONLY,
						isBreadcrumb = true,
					}),
					q(26182, {	-- Back to Tenebrous Cavern
						sourceQuest = 26143,	-- All That Rises
						qg = 42197,	-- L'ghorek
						coord = { 38.4, 45.3, VASHJIR_ABYSSAL_DEPTHS },
						races = HORDE_ONLY,
						isBreadcrumb = true,
					}),
					q(26103, {	-- Bio-Fuel
						sourceQuest = 26219,	-- Full Circle (A)
						qg = 41666,	-- Engineer Hexascrub
						coord = { 55.5, 72.8, VASHJIR_ABYSSAL_DEPTHS },
						races = ALLIANCE_ONLY,
						qi = 56821,	-- Oil Extrusion Pump (PQI!)
						groups = {
							objective(1, {	-- 0/4 Terrapin Oil
								provider = { "i", 56818 },	-- Terrapin Oil
							}),
							objective(2, {	-- 0/4 Remora Oil
								provider = { "i", 56819 },	-- Remora Oil
							}),
							objective(3, {	-- 0/4 Hammerhead Oil
								provider = { "i", 56820 },	-- Hammerhead Oil
							}),
						},
					}),
					q(26105, {	-- Claim Korthun's End
						qg = 42115,	-- Hellscream Seadog
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/7 Hellscream Seadog slain
								provider = { "n", 42115 },	-- Hellscream Seadog
							}),
						},
					}),
					q(26121, {	-- Claim Korthun's End
						description = THIS_VERSION_IS_PROVIDED_IF_YOU_ABANDON_THE_DESCRIPTION,
						qg = 41665,	-- Jorlan Trueblade
						coord = { 54.4, 72.9, VASHJIR_ABYSSAL_DEPTHS },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/7 Hellscream Seadog slain
								provider = { "n", 42115 },	-- Hellscream Seadog
							}),
						},
					}),
					q(26070, {	-- Clearing the Defiled (A)
						sourceQuests = {
							25983,	-- Promontory Point (breadcrumb)
							25987,	-- Put It On
						},
						qg = 41598,	-- Captain Taylor
						coord = { 42.7, 37.9, VASHJIR_ABYSSAL_DEPTHS },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/8 Defiled Scalding Chasm wildlife
								providers = {
									{ "n", 41646},	-- Crushing Eel
									{ "n", 41645},	-- Chasm Stalker
									{ "n", 41647},	-- Deep Remora
								},
							}),
							i(59624),	-- Eel-Slayer Legguards
							i(59625),	-- Remora-Crusher Staff
							i(59623),	-- Trench-Stalker Shotgun
						},
					}),
					q(26071, {	-- Clearing the Defiled (H)
						sourceQuests = {
							25984,	-- Promontory Point (breadcrumb)
							25988,	-- Put It On
						},
						qg = 41636,	-- Legionnaire Nazgrim
						coord = { 42.6, 37.8, VASHJIR_ABYSSAL_DEPTHS },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/8 Defiled Scalding Chasm wildlife
								providers = {
									{ "n", 41646},	-- Crushing Eel
									{ "n", 41645},	-- Chasm Stalker
									{ "n", 41647},	-- Deep Remora
								},
							}),
							i(59621),	-- Eel-Slayer Legguards
							i(59622),	-- Remora-Crusher Staff
							i(59620),	-- Trench-Stalker Shotgun
						},
					}),
					q(26018, {	-- Coldlights Out
						sourceQuest = 26015,	-- Phosphora Hunting
						qg = 41910,	-- Humphrey Digsong
						coord = { 47.3, 49.7, VASHJIR_ABYSSAL_DEPTHS },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/4 Coldlight Hunter slain
								provider = { "n", 41925 },	-- Coldlight Hunter
							}),
							objective(2, {	-- 0/4 Coldlight Oracle slain
								provider = { "n", 41926 },	-- Coldlight Oracle
							}),
						},
					}),
					q(26140, {	-- Communing with the Ancient
						sourceQuest = 26130,	-- Unplug L'ghorek
						qg = 41600,	-- Erunak Stonespeaker
						coord = { 42.6, 37.9, VASHJIR_ABYSSAL_DEPTHS },
						qi = 56822,	-- The Brain of the Unfathomable (PQI!)
					}),
					q(26193, {	-- Defending the Rift (A)
						sourceQuests = {
							26181,	-- Back to Darkbreak Cove (breadcrumb)
							-- 26143,	-- All That Rises (26193 appears on world map without completing this quest)
						},
						qg = 41600,	-- Erunak Stonespeaker
						coord = { 42.6, 37.8, VASHJIR_ABYSSAL_DEPTHS },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/15 Kill 15 naga in the Abyssal Breach
								providers = {
									{ "n", 42818 },	-- Azsh'ir Warrior
									{ "n", 42819 },	-- Azsh'ir Depthseeker
								},
								coords = {
									{ 63.4, 46.6, VASHJIR_ABYSSAL_DEPTHS },
									{ 63.8, 42.6, VASHJIR_ABYSSAL_DEPTHS },
								},
							}),
							i(59604),	-- Submariner's Weighted Treads
							i(59605),	-- Signet of the Lookout
							i(59606),	-- Drape of the Helmsman
						},
					}),
					q(26194, {	-- Defending the Rift (H)
						sourceQuests = {
							26182,	-- Back to the Tenebrous Cavern (breadcrumb)
							-- 26143,	-- All that Rises (26194 appears on world map without completing this quest)
						},
						qg = 41600,	-- Erunak Stonespeaker
						coord = { 51.5, 60.8, VASHJIR_ABYSSAL_DEPTHS },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/15 Kill 15 naga in the Abyssal Breach
								providers = {
									{ "n", 42818 },	-- Azsh'ir Warrior
									{ "n", 42819 },	-- Azsh'ir Depthseeker
								},
								coords = {
									{ 63.4, 46.6, VASHJIR_ABYSSAL_DEPTHS },
									{ 63.8, 42.6, VASHJIR_ABYSSAL_DEPTHS },
								},
							}),
							i(59601),	-- Submariner's Weighted Treads
							i(59602),	-- Signet of the Lookout
							i(59603),	-- Drape of the Helmsman
						},
					}),
					q(26089, {	-- Die Fisherman Die
						sourceQuest = 26087,	-- "Glow-Juice"
						qg = 41908,	-- Orako
						coord = { 42.8, 51.0, VASHJIR_ABYSSAL_DEPTHS },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/4 Coldlight Hunter slain
								provider = { "n", 41925 },	-- Coldlight Hunter
								coord = { 45.4, 60.0, VASHJIR_ABYSSAL_DEPTHS },
							}),
							objective(2, {	-- 0/4 Coldlight Oracle slain
								provider = { "n", 41926 },	-- Coldlight Oracle
								coord = { 47.0, 54.0, VASHJIR_ABYSSAL_DEPTHS },
							}),
						},
					}),
					q(26019, {	-- Enormous Eel Egg (A)
						sourceQuest = 26015,	-- Phosphora Hunting
						qs = 56571,	-- Enormous Eel Egg (QS!)
						races = ALLIANCE_ONLY,
						crs = {
							41925,	-- Coldlight Hunters
							41926,	-- Coldlight Oracles
						},
						qi = 56570,	-- Enormous Eel Egg (PQI!)
					}),
					q(26122, {	-- Environmental Awareness
						sourceQuest = 26221,	-- Full Circle
						qg = 41669,	-- Fiasco Sizzlegrin
						coord = { 51.4, 60.7, VASHJIR_ABYSSAL_DEPTHS },
						races = HORDE_ONLY,
						qi = 56821,	-- Oil Extrusion Pump (PQI!)
						groups = {
							objective(1, {	-- 0/4 Terrapin Oil
								provider = { "i", 56818 },	-- Terrapin Oil
							}),
							objective(2, {	-- 0/4 Remora Oil
								provider = { "i", 56819 },	-- Remora Oil
							}),
							objective(3, {	-- 0/4 Hammerhead Oil
								provider = { "i", 56820 },	-- Hammerhead Oil
							}),
						},
					}),
					q(26132, {	-- Fiends from the Netherworld (A)
						sourceQuest = 26111,	-- ... It Will Come
						qg = 41598,	-- Captain Taylor
						coord = { 42.7, 37.9, VASHJIR_ABYSSAL_DEPTHS },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/8 Nether Fiend slain
								provider = { "n", 41650 },	-- Nether Fiend
							}),
						},
					}),
					q(26133, {	-- Fiends from the Netherworld (H)
						sourceQuest = 26111,	-- ... It Will Come
						qg = 41636,	-- Legionnaire Nazgrim
						coord = { 42.6, 37.8, VASHJIR_ABYSSAL_DEPTHS },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/8 Nether Fiend slain
								provider = { "n", 41650 },	-- Nether Fiend
							}),
						},
					}),
					q(26065, {	-- Free Wil'hai
						sourceQuests = {
							26219,	-- Full Circle (A)
							26221,	-- Full Circle (H)
							26056,	-- The Wavespeaker (A)
							26057,	-- The Wavespeaker (H)
						},
						qg = 41640,	-- Wavespeaker Valoren
						coord = { 52.6, 27.8, VASHJIR_ABYSSAL_DEPTHS },
						groups = {
							objective(1, {	-- 0/1 Free Wil'hai
								provider = { "i", 57409 },	-- Valoren's Shrinkage Totem
								cr = 41641,	-- Tentacle Horror
							}),
							i(59628),	-- Hood of Teeming Horror
							i(59627),	-- Tentacle-Slayer Bracers
							-- #if BEFORE MOP
							i(59626, {	-- Wil'hai's Extraneous Tooth
								timeline = { REMOVED_5_0_4 },
							}),
							-- #endif
						},
					}),
					q(26106, {	-- Fuel-ology 101
						description = REMORA_HAMMERHEAD_DESCRIPTION,
						sourceQuest = 26103,	-- Bio-Fuel
						qg = 41666,	-- Engineer Hexascrub
						coord = { 55.5, 72.9, VASHJIR_ABYSSAL_DEPTHS },
						races = ALLIANCE_ONLY,
						groups = {
							i(59646),	-- Gloves of Delicate Mixture
							i(59645),	-- Vapor-Proof Headcover
							i(59644),	-- Chemical-Stained Shoulderplates
						},
					}),
					q(26087, {	-- "Glow-Juice"
						sourceQuest = 26086,	-- Orako
						qg = 41908,	-- Orako
						coord = { 42.8, 51.0, VASHJIR_ABYSSAL_DEPTHS },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/6 Glow-Juice
								provider = { "i", 56573 },	-- Glow-Juice
								crs = {
									41922,	-- Pyreshell Scuttler
									41923,	-- Luxscale Grouper
								},
							}),
						},
					}),
					q(26088, {	-- Here Fishie Fishie
						sourceQuest = 26087,	-- "Glow-Juice"
						qg = 41908,	-- Orako
						coord = { 42.8, 51.0, VASHJIR_ABYSSAL_DEPTHS },
						races = HORDE_ONLY,
						qi = 56813,	-- Fish Hat (PQI!)
						groups = {
							objective(1, {	-- 0/30 Underlight Nibbler
								provider = { "i", 56569 },	-- Underlight Nibbler
							}),
						},
					}),
					q(26091, {	-- Here Fishie Fishie 2: Eel-Egg-Trick Boogaloo
						sourceQuest = 26090,	-- I Brought You This Egg
						qg = 41908,	-- Orako
						coord = { 42.8, 51.0, VASHJIR_ABYSSAL_DEPTHS },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/100% Use Eel-Splosive Device on Devious Great-Eel
								providers = {
									{ "n", 41927 },	-- Devious Great-Eel
									{ "n", 42006 },	-- Weakened Great-Eel
								},
								coord = { 44.2, 56.4, VASHJIR_ABYSSAL_DEPTHS },
							}),
							i(59654),	-- Shoulderpads of Anguilliform Extinction
							i(59653),	-- Explosively Decompressed Stompers
							i(59655),	-- Eel Cutter
						},
					}),
					q(26090, {	-- I Brought You This Egg
						sourceQuest = 26087,	-- "Glow-Juice"
						provider = { "i", 56570 },	-- Enormous Eel Egg
						races = HORDE_ONLY,
						crs = {
							41925,	-- Coldlight Hunters
							41926,	-- Coldlight Oracles
						},
					}),
					q(26072, {	-- Into the Totem
						sourceQuests = {
							25987,	-- Put It On (A)
							25988,	-- Put It On (H)
						},
						qg = 41600,	-- Erunak Stonespeaker
						coord = { 42.6, 37.9, VASHJIR_ABYSSAL_DEPTHS },
						groups = {
							objective(1, {	-- 0/5 Faceless Defilers energies confined
								providers = {
									{ "i", 56801},	-- Erunak's Confinement Totem
									{ "n", 41644},	-- Faceless Defiler
									{ "n", 42051},	-- Faceless Defiler
								},
							}),
						},
					}),
					q(26111, {	-- ... It Will Come
						sourceQuests = {
							26096,	-- Scalding Shrooms
							26072,	-- Into the Totem
						},
						qg = 41600,	-- Erunak Stonespeaker
						coord = { 42.6, 37.9, VASHJIR_ABYSSAL_DEPTHS },
						groups = {
							objective(1, {	-- 0/1 The Brain of the Unfathomable
								provider = { "i", 56822 },	-- The Brain of the Unfathomable
								cr = 41648,	-- Ick'thys the Unfathomable
							}),
							i(59618),	-- Chestguard of Cognitive Dissonance
							i(59619),	-- Brain-Connector Chain
							i(59617),	-- Mentalist's Protective Bottle
						},
					}),
					q(26080, {	-- One Last Favor
						sourceQuests = {
							26017,	-- A Lure
							26018,	-- Coldlights Out
						},
						qg = 41910,	-- Humphrey Digsong
						coord = { 47.3, 49.7, VASHJIR_ABYSSAL_DEPTHS },
						races = ALLIANCE_ONLY,
						qi = 56802,	-- Digsong's Fish and Tips (PQI!)
						groups = {
							i(59652),	-- Drag-Resistant Robes
							i(59651),	-- Grips of the Severed Starfish
							i(59650),	-- Glovaal's Choppink Svord
						},
					}),
					q(26086, {	-- Orako
						sourceQuest = 26126,	-- The Perfect Fuel
						qg = 41663,	-- Captain "Jewels" Verne
						coord = { 51.4, 61.5, VASHJIR_ABYSSAL_DEPTHS },
						races = HORDE_ONLY,
					}),
					q(26092, {	-- Orako's Report
						sourceQuests = {
							26089,	-- Die Fishman Die
							26088,	-- Here Fishie Fishie
						},
						qg = 41908,	-- Orako
						coord = { 42.8, 51.0, VASHJIR_ABYSSAL_DEPTHS },
						races = HORDE_ONLY,
						qi = 56811,	-- Orako's Report (PQI!)
						groups = {
							i(59649),	-- Chum-Coated Robes
							i(59648),	-- Handguards of the Severed Starfish
							i(59647),	-- Captain Verne's Splitter
						},
					}),
					q(26015, {	-- Phosphora Hunting
						sourceQuest = 26014,	-- The Brothers Digsong
						qg = 41910,	-- Humphrey Digsong
						coord = { 47.3, 49.7, VASHJIR_ABYSSAL_DEPTHS },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/6 Underlight Phosphora
								provider = { "i", 56568 },	-- Underlight Phosphora
								crs = {
									41922,	-- Pyreshell Scuttler
									41923,	-- Luxscale Grouper
								},
							}),
						},
					}),
					q(26144, {	-- Prisoners (A)
						description = ONLY_DROPS_WHEN_THE_ASCEND_NO_MORE_QUEST_DESCRIPTION,
						sourceQuest = 26140,	-- Communing with the Ancient
						qs = 57102,	-- Twilight Cage Key (QS!)
						races = ALLIANCE_ONLY,
						crs = { 41652 },	-- Twilight Champion
						groups = {
							objective(1, {	-- 0/5 Alliance Prisoners rescued
								provider = { "o", 203705 },	-- Cage
							}),
							i(59615),	-- Gnomeregan Mindslicer
							i(59616),	-- Gilnean Slicer
							i(59614),	-- Draenic Shacklebreaker
						},
					}),
					q(26149, {	-- Prisoners (H)
						description = ONLY_DROPS_WHEN_THE_ASCEND_NO_MORE_QUEST_DESCRIPTION,
						sourceQuest = 26140,	-- Communing with the Ancient
						qs = 57118,	-- Twilight Cage Key (QS!)
						races = HORDE_ONLY,
						crs = { 41652 },	-- Twilight Champion
						groups = {
							objective(1, {	-- 0/5 Horde Prisoners rescued
								provider = { "o", 203709 },	-- Cage
							}),
							i(59612),	-- Darkspear Ritual Blade
							i(59613),	-- Goblin Shanker
							i(59611),	-- Grimhorn Pummeler
						},
					}),
					q(25983, {	-- Promontory Point (A)
						sourceQuest = 25987,	-- Put It On (A)
						qg = 41666,	-- Engineer Hexascrub
						coord = { 55.5, 72.9, VASHJIR_ABYSSAL_DEPTHS },
						races = ALLIANCE_ONLY,
						isBreadcrumb = true,
					}),
					q(25984, {	-- Promontory Point (H)
						sourceQuest = 25988,	-- Put It On (H)
						qg = 41669,	-- Fiasco Sizzlegrin
						coord = { 51.4, 60.7, VASHJIR_ABYSSAL_DEPTHS },
						races = HORDE_ONLY,
						isBreadcrumb = true,
					}),
					q(25987, {	-- Put It On (A)
						sourceQuest = 25981,	-- Those Aren't Masks
						qg = 41666,	-- Engineer Hexascrub
						coord = { 55.5, 72.8, VASHJIR_ABYSSAL_DEPTHS },
						races = ALLIANCE_ONLY,
						groups = {
							i(59634, {	-- Beak of the Merciless One
								timeline = { REMOVED_5_0_4 },
							}),
							i(59632),	-- Riptide Legguards
							i(59633),	-- Severed Visionary Tentacle
						},
					}),
					q(25988, {	-- Put It On (H)
						sourceQuest = 25982,	-- Those Aren't Masks
						qg = 41669,	-- Fiasco Sizzlegrin
						coord = { 51.4, 60.7, VASHJIR_ABYSSAL_DEPTHS },
						races = HORDE_ONLY,
						groups = {
							i(59631, {	-- Beak of the Merciless One
								timeline = { REMOVED_5_0_4 },
							}),
							i(59629),	-- Riptide Legguards
							i(59630),	-- Severed Visionary Tentacle
						},
					}),
					q(26141, {	-- Runestones of Binding
						sourceQuest = 26140,	-- Communing with the Ancient
						qg = 42197,	-- L'ghorek
						coord = { 38.4, 45.3, VASHJIR_ABYSSAL_DEPTHS },
						groups = {
							objective(1, {	-- 0/7 Runestone of Binding
								provider = { "i", 57096 },	-- Runestone of Binding
								cr = 41657,	-- Twilight Candidate
							}),
						},
					}),
					q(26096, {	-- Scalding Shrooms
						sourceQuests = {
							25987,	-- Put It On (A)
							25988,	-- Put It On (H)
						},
						qg = 41639,	-- Wavespeaker Tulra
						coord = { 42.7, 37.9, VASHJIR_ABYSSAL_DEPTHS },
						groups = {
							objective(1, {	-- 0/5 Scalding Shroom
								providers = {
									{ "i", 56810 },	-- Scalding Shroom
									{ "o", 203453 },	-- Scalding Shroom
								},
							}),
						},
					}),
					q(26124, {	-- Secure Seabrush (Auto-Accept)
						qg = 42114,	-- Alliance Sea-Scout
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/7 Alliance Sea-Scout slain
								provider = { "n", 42114 },	-- Alliance Sea-Scout
							}),
						},
					}),
					q(26125, {	-- Secure Seabrush (Pickup)
						description = THIS_VERSION_IS_PROVIDED_IF_YOU_ABANDON_THE_AE58A_DESCRIPTION,
						qg = 41663,	-- Captain "Jewels" Verne
						coord = { 51.4, 61.5, VASHJIR_ABYSSAL_DEPTHS },
						races = HORDE_ONLY,
						-- Completed 26105,26121,26124 as well
						groups = {
							objective(1, {	-- 0/7 Alliance Sea-Scout slain
								provider = { "n", 42114 },	-- Alliance Sea-Scout
							}),
						},
					}),
					q(25950, {	-- Sira'Kess Slaying (A)
						sourceQuest = 26080,	-- One Last Favor
						qg = 41667,	-- Lieutenant "Foxy" Topper
						coord = { 55.4, 72.9, VASHJIR_ABYSSAL_DEPTHS },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/10 Sira'kess naga slain
								providers = {
									{ "n", 41586},	-- Sira'kess Guardian
									{ "n", 41588},	-- Sira'kess Sea Witch
									{ "n", 41589},	-- Sira'kess Tide Priestess
									{ "n", 41590},	-- Fathom-Caller Azrajar
								},
							}),
						},
					}),
					q(25974, {	-- Sira'Kess Slaying (H)
						sourceQuest = 26092,	-- Orako's Report
						qg = 41670,	-- Sergeant Gertrude
						coord = { 51.4, 60.8, VASHJIR_ABYSSAL_DEPTHS },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/10 Sira'kess naga slain
								providers = {
									{ "n", 41586},	-- Sira'kess Guardian
									{ "n", 41588},	-- Sira'kess Sea Witch
									{ "n", 41589},	-- Sira'kess Tide Priestess
									{ "n", 41590},	-- Fathom-Caller Azrajar
								},
							}),
						},
					}),
					q(26014, {	-- The Brothers Digsong
						sourceQuest = 26106,	-- Fuel-ology 101
						qg = 41662,	-- Captain Glovaal
						coord = { 54.4, 72.9, VASHJIR_ABYSSAL_DEPTHS },
						races = ALLIANCE_ONLY,
					}),
					q(26021, {	-- The Brothers Digsong 2: Eel-Egg-Trick Boogaloo
						sourceQuest = 26019,	-- Enormous Eel Egg
						qg = 41910,	-- Humphrey Digsong
						coord = { 47.3, 49.7, VASHJIR_ABYSSAL_DEPTHS },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/100% Use Eel-Splosive Device on Devious Great-Eel
								providers = {
									{ "n", 41927 },	-- Devious Great-Eel
									{ "n", 42006 },	-- Weakened Great-Eel
								},
								coord = { 44.2, 56.4, VASHJIR_ABYSSAL_DEPTHS },
							}),
							i(59657),	-- Shoulderpads of Anguilliform Extinction
							i(59656),	-- Explosively Decompressed Stompers
							i(59658),	-- Eel Cutter
						},
					}),
					q(26126, {	-- The Perfect Fuel
						description = REMORA_HAMMERHEAD_DESCRIPTION,
						sourceQuest = 26122,	-- Environmental Awareness
						qg = 41669,	-- Fiasco Sizzlegrin
						coord = { 51.4, 60.7, VASHJIR_ABYSSAL_DEPTHS },
						races = HORDE_ONLY,
						groups = {
							i(59643),	-- Gloves of Delicate Mixture
							i(59642),	-- Vapor-Proof Headcover
							i(59641),	-- Chemical-Stained Shoulderplates
						},
					}),
					q(26056, {	-- The Wavespeaker (A)
						sourceQuest = 25987,	-- Put It On (A)
						qg = 41598,	-- Captain Taylor
						coord = { 42.7, 37.9, VASHJIR_ABYSSAL_DEPTHS },
						races = ALLIANCE_ONLY,
						isBreadcrumb = true,
					}),
					q(26057, {	-- The Wavespeaker (H)
						sourceQuest = 25988,	-- Put It On (H)
						qg = 41636,	-- Legionnaire Nazgrim
						coord = { 42.6, 37.8, VASHJIR_ABYSSAL_DEPTHS },
						races = HORDE_ONLY,
						isBreadcrumb = true,
					}),
					q(25981, {	-- Those Aren't Masks (A)
						sourceQuest = 26080,	-- One Last Favor
						qg = 41666,	-- Engineer Hexascrub
						coord = { 55.5, 72.8, VASHJIR_ABYSSAL_DEPTHS },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/6 Merciless Head
								provider = { "i", 56254 },	-- Merciless Head
								cr = 41601,	-- Merciless One
							}),
						},
					}),
					q(25982, {	-- Those Aren't Masks (H)
						sourceQuest = 26092,	-- Orako's Report
						qg = 41669,	-- Fiasco Sizzlegrin
						coord = { 51.4, 60.7, VASHJIR_ABYSSAL_DEPTHS },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/6 Merciless Head
								provider = { "i", 56254 },	-- Merciless Head
								cr = 41601,	-- Merciless One
							}),
						},
					}),
					q(25975, {	-- Treasure Reclamation (A)
						sourceQuest = 26080,	-- One Last Favor
						qg = 41665,	-- Jorlan Trueblade
						coord = { 55.6, 72.9, VASHJIR_ABYSSAL_DEPTHS },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/6 Deepfin Plunder
								provider = { "i", 56235 },	-- Deepfin Plunder
								cr = 41593,	-- Deepfin Scrounger
							}),
						},
					}),
					q(25976, {	-- Treasure Reclamation (H)
						sourceQuest = 26092,	-- Orako's Report
						qg = 41668,	-- Blood Guard Toldrek
						coord = { 51.5, 60.7, VASHJIR_ABYSSAL_DEPTHS },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/6 Deepfin Plunder
								provider = { "i", 56235 },	-- Deepfin Plunder
								cr = 41593,	-- Deepfin Scrounger
							}),
						},
					}),
					q(26154, {	-- Twilight Extermination
						sourceQuests = {
							26142,	-- Ascend No More!
							26141,	-- Runestones of Binding
						},
						qg = 42197,	-- L'ghorek
						coord = { 38.4, 45.3, VASHJIR_ABYSSAL_DEPTHS },
						groups = {
							objective(1, {	-- 0/1 Bound Torrent possessed
								provider = { "i", 57172 },	-- Attuned Runestone of Binding
								cr = 47969,	-- Bound Torrent
							}),
							objective(2, {	-- 0/50 Twilight Devotee slain
								providers = {
									{ "n", 42280},	-- Twilight Devotee
									{ "n", 42281},	-- Twilight Devotee
								},
							}),
							objective(3, {	-- 0/3 Faceless Overseer slain
								provider = { "n", 42285 },	-- Faceless Overseer
							}),
						},
					}),
					q(26130, {	-- Unplug L'ghorek
						sourceQuest = 26111,	-- ... It Will Come
						qg = 41600,	-- Erunak Stonespeaker
						coord = { 42.6, 37.9, VASHJIR_ABYSSAL_DEPTHS },
						groups = {
							objective(1, {	-- 0/1 Ur'Goz slain
								provider = { "n", 41654 },	-- Ur'Goz
							}),
							objective(2, {	-- 0/1 Sku'Bu slain
								provider = { "n", 41655 },	-- Sku'Bu
							}),
							objective(3, {	-- 0/1 Neph'Lahim slain
								provider = { "n", 41656 },	-- Neph'Lahim
							}),
						},
					}),
				}),
				n(RARES, {
					n(50050, {	-- Shok'sharak
						coords = {
							{ 41.8, 32.8, VASHJIR_ABYSSAL_DEPTHS },
							{ 48.2, 34.4, VASHJIR_ABYSSAL_DEPTHS },
							{ 51.0, 32.2, VASHJIR_ABYSSAL_DEPTHS },
							{ 48.4, 26.4, VASHJIR_ABYSSAL_DEPTHS },
							{ 46.2, 29.8, VASHJIR_ABYSSAL_DEPTHS },
						},
						groups = {
							i(67233)	-- Sussurating Treads of Shok'sharak
						},
					}),
					n(50051, {	-- Ghostcrawler: Hunter Pet Tamable
						description = TAMEABLE_SPIRIT_BEAST_FOR_HUNTERS_DESCRIPTION,
						coords = {
							{ 20.0, 58.0, VASHJIR_ABYSSAL_DEPTHS },
							{ 22.0, 65.0, VASHJIR_ABYSSAL_DEPTHS },
							{ 24.2, 71.8, VASHJIR_ABYSSAL_DEPTHS },
							{ 31.4, 80.6, VASHJIR_ABYSSAL_DEPTHS },
							{ 26.0, 81.4, VASHJIR_ABYSSAL_DEPTHS },
							{ 15.0, 87.4, VASHJIR_ABYSSAL_DEPTHS },
							{ 12.8, 82.6, VASHJIR_ABYSSAL_DEPTHS },
							{ 15.0, 77.4, VASHJIR_ABYSSAL_DEPTHS },
							{ 19.0, 77.4, VASHJIR_ABYSSAL_DEPTHS },
						},
					}),
				}),
			},
		}),
		m(VASHJIR_KELPTHAR_FOREST, {
			lore = "Kelp'thar Forest is the first subzone players reach when questing in Vash'jir. It has tropical underwater life and is closer to the surface than other subzones. Quests introduce the threat of the naga while also reacquainting the player with stranded members of the Zul'Aman exploratory crew.",
			icon = 409551,
			groups = {
				explorationHeader({
					exploration(5055),	-- Gnaws' Boneyard
					exploration(5053),	-- Gurboggle's Ledge
					exploration(5052),	-- Legion's Fate
					exploration(5051),	-- Seafarer's Tomb
					exploration(5030),	-- Shallow's End
					exploration(5057),	-- Smuggler's Scar
					exploration(5059),	-- The Clutch
					exploration(5054),	-- The Skeletal Reef
				}),
				n(FLIGHT_PATHS, {
					fp(607, {	-- Sandy Beach, Vashj'ir
						cr = 43287,	-- Swift Seahorse <Flight Master>
						description = [[~L.UNDERWATER_DESCRIPTION]],
						coord = { 42.4, 66.2, VASHJIR_KELPTHAR_FOREST },
						races = ALLIANCE_ONLY,
					}),
					fp(609, {	-- Sandy Beach, Vashj'ir
						cr = 43216,	-- Swift Seahorse <Flight Master>
						description = [[~L.UNDERWATER_DESCRIPTION]],
						coord = { 49.2, 87.8, VASHJIR_KELPTHAR_FOREST },
						races = HORDE_ONLY,
					}),
					fp(521, {	-- Smuggler's Scar, Vashj'ir
						cr = 40852,	-- Swift Seahorse <Flight Master>
						coord = { 56.2, 31.0, VASHJIR_KELPTHAR_FOREST },
					}),
				}),
				n(QUESTS, {
					q(25732, {	-- A Bone To Pick
						sourceQuest = 25670,	-- DUN-dun-DUN-dun-DUN-dun
						qg = 46458,	-- Budd
						coord = { 58.3, 48.6, VASHJIR_KELPTHAR_FOREST },
						groups = {
							-- FIX_ME!!!
							objective(1, {	-- 0/1 The Pewter Pounder
								provider = { "i", 55805 },	-- The Pewter Pounder
								cr = 41018,	-- King Gurboggle
							}),
							objective(1, {	-- 0/1 The Pewter Pounder
								provider = { "i", 55805 },	-- The Pewter Pounder
								coord = { 53.6, 57.6, VASHJIR_KELPTHAR_FOREST },
								cr = 41018,	-- King Gurboggle
							}),
						},
					}),
					q(25471, {	-- Across the Great Divide
						sourceQuest = 27708,	-- The Warden's Time
						qg = 41341,	-- Erunak Stonespeaker
						coord = { 63.8, 59.9, VASHJIR_KELPTHAR_FOREST },
						maps = { VASHJIR_SHIMMERING_EXPANSE },
					}),
					q(25638, {	-- A Desperate Plea
						sourceQuest = 25459,	-- Ophidophobia
						provider = { "o", 203128 },	-- Broken Bottle
						qi = 62137,	-- Soggy Note (PQI!)
						coord = { 56.4, 30.0, VASHJIR_KELPTHAR_FOREST },
					}),
					q(25390, {	-- A Girl's Best Friend
						sourceQuest = 25598,	-- Ain't Too Proud to Beg
						qg = 39883,	-- Adarrah
						coord = { 57.1, 28.7, VASHJIR_KELPTHAR_FOREST },
						groups = {
							objective(1, {	-- 0/6 Adarrah's Keepsake
								providers = {
									{ "i",  53074 },	-- Adarrah's Keepsake
									{ "o", 202775 },	-- Adarrah's Jewelry Box
								},
								coord = { 50.5, 42.6, VASHJIR_KELPTHAR_FOREST },
							}),
							i(59793),	-- Hippolyte's Glittering Necklace
							i(59794),	-- Signet of Galathea
							i(59792),	-- Petrified Spider Crab
						},
					}),
					q(25389, {	-- A Taste For Tail
						sourceQuest = 25598,	-- Ain't Too Proud to Beg
						qg = 39883,	-- Adarrah
						coord = { 57.1, 28.7, VASHJIR_KELPTHAR_FOREST },
						groups = {
							objective(1, {	-- 0/4 Clacksnap Tail
								provider = { "i", 53073 },	-- Clacksnap Tail
								coord = { 49.6, 43.0, VASHJIR_KELPTHAR_FOREST },
								cr = 39918,	-- Clacksnap Pincer
							}),
						},
					}),
					q(25598, {	-- Ain't Too Proud to Beg
						sourceQuest = 25587,	-- Gimme Shelter
						qg = 39883,	-- Adarrah
						coord = { 57.1, 28.8, VASHJIR_KELPTHAR_FOREST },
						groups = {
							objective(1, {	-- Mack and Samir Rescued
								provider = { "n", 39669 },	-- Captain Samir
								coord = { 48.2, 39.6, VASHJIR_KELPTHAR_FOREST },
							}),
						},
					}),
					q(25558, {	-- All or Nothing
						sourceQuest = 25547,	-- On Our Own Terms
						qg = 40690,	-- Captain Taylor
						coord = { 45.0, 23.5, VASHJIR_KELPTHAR_FOREST },
						races = ALLIANCE_ONLY,
						groups = {
							i(59804),	-- Cowl of the Lost Cutter
							i(59803),	-- Bracers of the Sunken Dream
							i(59802),	-- Wheelman's Shattered Grasp
						},
					}),
					q(27687, {	-- An Opened Can of Whoop Gnash
						sourceQuest = 25598,	-- Ain't Too Proud to Beg
						qs = 62138,	-- Gnash's Head (QS!)
						coords = {	-- pats up and down
							{ 51.6, 42.4, VASHJIR_KELPTHAR_FOREST },
							{ 54.0, 49.0, VASHJIR_KELPTHAR_FOREST },
							{ 55.8, 53.0, VASHJIR_KELPTHAR_FOREST },
						},
						cr = 40987,	-- Gnash
					}),
					q(25477, {	-- Better Late Than Dead
						sourceQuests = {
							25558,	-- All or Nothing (A)
							25949,	-- Blood and Thunder! (H)
						},
						qg = 41248,	-- Moanah Stormhoof
						coord = { 46.0, 46.8, VASHJIR_KELPTHAR_FOREST },
						groups = {
							objective(1, {	-- Sea Turtle Mounted
								provider = { "i", 54462 },	-- Moanah's Baitstick
								coord = { 53.6, 46.6, VASHJIR_KELPTHAR_FOREST },
								cr = 40223,	-- Speckled Sea Turtle
							}),
						},
					}),
					q(25503, {	-- Blackfin's Booty
						qs = 54639,	-- Waterlogged Journal (QS!)
						coord = { 51.1, 52.0, VASHJIR_KELPTHAR_FOREST },
						cr = 41183,	-- Gilblingle
						groups = {
							objective(1, {	-- 0/1 Gilblingle's Map
								provider = { "i", 54640 },	-- Gilblingle's Map
								coord = { 56.6, 54.8, VASHJIR_KELPTHAR_FOREST },
								cr = 40466,	-- Blackfin
							}),
							i(59781),	-- Calanoid Shoulders
							i(59780),	-- Polychaete Leggings
							i(59779),	-- Girdle of Calcified Blackfin
						},
					}),
					q(25949, {	-- Blood and Thunder!
						sourceQuest = 25948,	-- Bring It On!
						qgs = {
							41750,	-- Legionnaire Nazgrim
							41769,	-- Legionnaire Nazgrim
							41793,	-- Legionnaire Nazgrim
						},
						coord = { 39.0, 32.0, VASHJIR_KELPTHAR_FOREST },
						races = HORDE_ONLY,
						groups = {
							i(59801),	-- Hood of the Shuffled Coil
							i(59800),	-- Bracers of Breached Integrity
							i(59799),	-- Schooner-Savior's Grips
						},
					}),
					q(25948, {	-- Bring It On!
						sourceQuest = 25947,	-- Finders, Keepers
						qg = 41711,	-- Legionnaire Nazgrim
						coord = { 39.0, 32.0, VASHJIR_KELPTHAR_FOREST },
						races = HORDE_ONLY,
					}),
					{	-- Buy Us Some Time
						allianceQuestData = q(25357, {	-- Buy Us Some Time (A)
							sourceQuest = 25405,	-- Rest For the Weary (A)
							qg = 39887,	-- Captain Taylor
							coord = { 44.7, 22.5, VASHJIR_KELPTHAR_FOREST },
						}),
						hordeQuestData = q(25942, {	-- Buy Us Some Time (A)
							sourceQuest = 25941,	-- Rest For the Weary (H)
							qg = 41711,	-- Legionnaire Nazgrim
							coord = { 39.0, 32.0, VASHJIR_KELPTHAR_FOREST },
						}),
						groups = {
							objective(1, {	-- 0/8 Zin'jatar Raider slain
								provider = { "n", 39313 },	-- Zin'jatar Raider
							}),
						},
					},
					q(14482, {	-- Call of Duty (A)
						sourceQuests = {
							14481,	-- Into The Abyss
							27724,	-- Hero's Call: Vashj'ir!
							28827,	-- To the Depths (A)
						},
						qg = 36799,	-- Recruiter Burns
						coord = { 27.4, 24.2, STORMWIND_CITY },
						races = ALLIANCE_ONLY,
						-- #if AFTER 9.0.3
						groups = {
							n(36799, {	-- Recruiter Burns
								description = ACCEPTING_THE_QUEST_CALL_OF_DUTY_WILL_INSTANTLY_DESCRIPTION,
							}),
						},
						-- #endif
					}),
					q(25924, {	-- Call of Duty (H)
						sourceQuests = {
							28816,	-- To the Depths (H)
							27718,	-- Warchief's Command: Vashj'ir!
						},
						qg = 41621,	-- Commander Thorak
						coord = { 55.9, 12.3, DUROTAR },
						races = HORDE_ONLY,
					}),
					q(25602, {	-- Can't Start a Fire Without a Spark
						sourceQuest = 25598,	-- Ain't Too Proud to Beg
						qg = 39884,	-- Captain Samir
						coord = { 57.3, 28.9, VASHJIR_KELPTHAR_FOREST },
						groups = {
							objective(1, {	-- 0/1 Keg of Gunpowder
								providers = {
									{ "i",  55143 },	-- Keg of Gunpowder
									{ "o", 203113 },	-- Keg of Gunpowder
								},
								coord = { 55.5, 38.9, VASHJIR_KELPTHAR_FOREST },
							}),
						},
					}),
					q(25884, {	-- Come Hell or High Water
						sourceQuest = 25887,	-- Wake of Destruction
						qg = 41344,	-- Rendel Firetongue
						coord = { 64.2, 59.9, VASHJIR_KELPTHAR_FOREST },
						groups = {
							objective(1, {	-- 0/12 Zin'jatar Naga Slain
								providers = {
									{ "n", 41477 },	-- Zin'jatar Pearlbinder
									{ "n", 41481 },	-- Zin'jatar Guardian
									{ "n", 41549 },	-- Zin'jatar Overseer
								},
								coord = { 58.6, 74.6, VASHJIR_KELPTHAR_FOREST },
							}),
							i(59778),	-- Medusoid Staff
							i(59777),	-- Conch-Inlaid Gauntlets
							i(59776),	-- Pipefish Bracers
						},
					}),
					q(25388, {	-- Crate of Crab Meat
						sourceQuest = 25587,	-- Gimme Shelter
						provider = { "o", 202871 },	-- Sunken Crate
						coord = { 49.6, 40.8, VASHJIR_KELPTHAR_FOREST },
						qi = 53061,	-- Crate of Crab Meat (PQI!)
						groups = {
							-- #if BEFORE MOP
							i(68609, {	-- Fine-Toothed Comb
								timeline = { REMOVED_5_0_4 },
							}),
							-- #endif
						},
					}),
					q(25657, {	-- Dah, Nunt.. Dah, Nunt...
						sourceQuest = 25651,	-- Oh, the Insanity!
						qg = 46338,	-- Budd
						coord = { 55.2, 38.8, VASHJIR_KELPTHAR_FOREST },
						groups = {
							objective(1, {	-- Explosive Grub fed to Gnaws
								provider = { "i", 55190 },	-- Booby-Trapped Bait
								cr = 41057,	-- Gnaws
							}),
						},
					}),
					q(25824, {	-- Debriefing (A)
						sourceQuest = 25812,	-- Spelunking
						qg = 41341,	-- Erunak Stonespeaker
						coord = { 63.8, 59.9, VASHJIR_KELPTHAR_FOREST },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- Private Pollard Debriefed
								provider = { "n", 41340 },	-- Private Pollard
								coord = { 63.8, 59.8, VASHJIR_KELPTHAR_FOREST },
							}),
						},
					}),
					q(26007, {	-- Debriefing (H)
						sourceQuest = 26000,	-- Spelunking
						qg = 41341,	-- Erunak Stonespeaker
						coord = { 63.8, 59.9, VASHJIR_KELPTHAR_FOREST },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- Gurrok Debriefed
								provider = { "n", 41885 },	-- Gurrok
								coord = { 63.8, 59.8, VASHJIR_KELPTHAR_FOREST },
							}),
						},
					}),
					q(25743, {	-- Decisions, Decisions
						sourceQuest = 25732,	-- A Bone To Pick
						qg = 46458,	-- Budd
						coord = { 58.3, 48.6, VASHJIR_KELPTHAR_FOREST },
						groups = {
							objective(1, {	-- The Pewter Prophet Destroyed
								provider = { "i", 55806 },	-- The Pewter Pounder
								coord = { 58.3, 48.6, VASHJIR_KELPTHAR_FOREST },
								cr = 41192,	-- The Pewter Prophet
							}),
							i(59787),	-- God-Grinding Grips
							i(59786),	-- Wristguards of Prophetic Perishing
							i(59785),	-- Pounded Pewter Links
						},
					}),
					q(25888, {	-- Decompression (A)
						sourceQuest = 25887,	-- Wake of Destruction
						qg = 41347,	-- Moanah Stormhoof
						coord = { 63.8, 59.3, VASHJIR_KELPTHAR_FOREST },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/10 Imprisoned Soldiers Released
								provider = { "i", 56169 },	-- Breathstone
								cr = 41548,	-- Imprisoned Soldier
							}),
							i(59774),	-- Cone-Snail Cinch
							i(59773),	-- Pteropod Robes
							i(59775),	-- Breathstone-Infused Longbow
						},
					}),
					q(26008, {	-- Decompression (H)
						sourceQuest = 25887,	-- Wake of Destruction
						qg = 41347,	-- Moanah Stormhoof
						coord = { 63.8, 59.3, VASHJIR_KELPTHAR_FOREST },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/10 Imprisoned Warriors Freed
								provider = { "i", 56169 },	-- Breathstone
								cr = 41955,	-- Imprisoned Warrior
							}),
							i(59770),	-- Cone-Snail Cinch
							i(59769),	-- Pteropod Robes
							i(59771),	-- Breathstone-Infused Longbow
						},
					}),
					q(25670, {	-- DUN-dun-DUN-dun-DUN-dun
						sourceQuest = 27699,	-- Shark Weak
						qg = 46338,	-- Budd
						coord = { 55.2, 38.8, VASHJIR_KELPTHAR_FOREST },
						groups = {
							objective(1, {	-- 0/1 Gnaws Slain
								provider = { "i", 55220 },	-- Budd's Chain (QI!)
							}),
						},
					}),
					q(25947, {	-- Finders, Keepers
						sourceQuests = {
							25944,	-- Girding Our Loins
							25946,	-- Helm's Deep
						},
						qg = 41711,	-- Legionnaire Nazgrim
						coord = { 39.0, 32.0, VASHJIR_KELPTHAR_FOREST },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/5 Stormwind S.E.A.L. Equipment
								providers = {
									{ "i", 54957 },	-- Stormwind S.E.A.L. Equipment
									{ "o", 203061 },	-- Stormwind Locker
								},
							}),
						},
					}),
					q(25587, {	-- Gimme Shelter
						sourceQuest = 27685,	-- Good Deed Left Undone
						qg = 39667,	-- Adarrah
						coord = { 53.4, 43.0, VASHJIR_KELPTHAR_FOREST },
					}),
					q(25944, {	-- Girding Our Loins
						sourceQuests = {
							25942,	-- Buy Us Some Time
							25943,	-- Traveling on Our Stomachs
						},
						qg = 41711,	-- Legionnaire Nazgrim
						coord = { 39.0, 32.0, VASHJIR_KELPTHAR_FOREST },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/5 Orgrimmar Axe
								provider = { "i", 56243 },	-- Orgrimmar Axe
								cr = 41746,	-- Gilblin Plunderer
							}),
							objective(2, {	-- 0/5 Orgrimmar Helm
								provider = { "i", 56244 },	-- Orgrimmar Helm
								cr = 41746,	-- Gilblin Plunderer
							}),
							objective(3, {	-- 0/5 Orgrimmar Breastplate
								provider = { "i", 56245 },	-- Orgrimmar Breastplate
								cr = 41746,	-- Gilblin Plunderer
							}),
							i(59806),	-- Shipwrecked Leggings
							i(59805),	-- Whelk Shell Shoulderguards
							i(59807),	-- Legionnaire Nazgrim's Hacker
						},
					}),
					q(27685, {	-- Good Deed Left Undone
						sourceQuest = 25371,	-- The Abyssal Ride
						qg = 41252,	-- Rendel Firetongue
						coord = { 46.6, 46.6, VASHJIR_KELPTHAR_FOREST },
						isBreadcrumb = true,
					}),
					q(25946, {	-- Helm's Deep
						icon = 133151,
						sourceQuests = {
							25942,	-- Buy Us Some Time
							27668,	-- Pay Attention
							25943,	-- Traveling on Our Stomachs
						},
						coord = { 38.8, 26.7, VASHJIR_KELPTHAR_FOREST },
						races = HORDE_ONLY,
					}),
					heroscall(q(27724, {	-- Hero's Call: Vashj'ir!
						isBreadcrumb = true,
						lvl = 80,
					})),
					q(25883, {	-- How Disarming
						sourceQuest = 25887,	-- Wake of Destruction
						provider = { "o", 203301 },	-- Naga Tridents
						coord = { 60.3, 69.8, VASHJIR_KELPTHAR_FOREST },
						groups = {
							objective(1, {	-- 0/6 Naga Weapons Destroyed
								provider = { "o", 203300 },	-- Naga Tridents
							}),
						},
					}),
					q(25467, {	-- Kliklak's Craw
						qs = 54345,	-- Crumpled Treasure Map (QS!)
						crs = { 40276 },	-- Sabreclaw Skitterer
						groups = {
							objective(1, {	-- 0/1 Corroded Key
								provider = { "i", 54344 },	-- Corroded Key
								cr = 40282,	-- Kliklak
							}),
							i(59798),	-- Barnacle-Coated Greataxe
						},
					}),
					q(25419, {	-- Lady La-La's Medallion
						description = TAKE_THE_QUEST_OH_THE_INSANITY_FROM_BUDD_DESCRIPTION,
						sourceQuest = 25459,	-- Ophidophobia
						qs = 55186,	-- Lady La-La's Necklace (QS!)
						cr = 41017,	-- Gilblin Collector
						groups = {
							objective(1, {	-- 0/1 Lady La-La's Medallion
								provider = { "i", 55187 },	-- Lady La-La's Medallion
							}),
							objective(2, {	-- 0/5 Medallion Fragment
								provider = { "i", 55188 },	-- Medallion Fragment
								coord = { 55.0, 54.8, VASHJIR_KELPTHAR_FOREST },
								cr = 41017,	-- Gilblin Collector
							}),
							i(59783),	-- Damselfish Shoulderguards
							i(59784),	-- Dreamfrond Skirt
							i(59782),	-- Prismatic Periwinkle Band
						},
					}),
					q(25358, {	-- Nerve Tonic
						sourceQuest = 25602,	-- Can't Start a Fire Without a Spark
						qg = 40983,	-- Mack Fearsen
						coord = { 57.3, 29.2, VASHJIR_KELPTHAR_FOREST },
						groups = {
							objective(1, {	-- 0/5 Sunken Cargo
								providers = {
									{ "i", 52973 },	-- Sunken Cargo (QI!)
									{ "o", 205161 },	-- Sunken Cargo
								},
							}),
						},
					}),
					q(25651, {	-- Oh, the Insanity!
						description = TAKE_THE_QUEST_OH_THE_INSANITY_FROM_BUDD_DESCRIPTION,
						sourceQuest = 25602,	-- Can't Start a Fire Without a Spark
						qg = 46338,	-- Budd
						coord = { 55.2, 38.8, VASHJIR_KELPTHAR_FOREST },
						groups = {
							objective(1, {	-- 0/1 Barrel of Gunpowder
								providers = {
									{ "i", 55185 },	-- Pilfered Cannonball (QI!)
									{ "i", 62228 },	-- Barrel of Gunpowder (QI!)
									{ "o", 203139 },	-- Pilfered Cannonballs
								},
								crs = 41016,	-- Gilblin Hoarder
							}),
						},
					}),
					q(25547, {	-- On Our Own Terms
						sourceQuests = {
							25564,	-- Stormwind Elite Aquatic and Land Forces
							25545,	-- To Arms!
						},
						qg = 39887,	-- Captain Taylor
						coord = { 44.7, 22.5, VASHJIR_KELPTHAR_FOREST },
						races = ALLIANCE_ONLY,
					}),
					q(27729, {	-- Once More, With Eeling
						description = GRANTED_AUTOMATICALLY_FROM_KILLING_ANY_EEL_DESCRIPTION,
						qgs = {
							4085,	-- Slitherfin Eel
							4100,	-- Slickskin Eel
						},
						groups = {
							objective(1, {	-- 0/8 Disgusting Eels Justifiably Slain
								providers = {
									{ "n", 40855},	-- Slitherfin Eel
									{ "n", 41002},	-- Slickskin Eel
								},
							}),
						},
					}),
					q(25459, {	-- Ophidophobia
						sourceQuest = 25602,	-- Can't Start a Fire Without a Spark
						qg = 39883,	-- Adarrah
						coord = { 57.1, 28.7, VASHJIR_KELPTHAR_FOREST },
						groups = {
							objective(1, {	-- 0/4 Brinescale Serpents Slain
								provider = { "n", 39948 },	-- Brinescale Serpent
							}),
						},
					}),
					q(27668, {	-- Pay Attention!
						sourceQuest = 25944,	-- Girding Our Loins
						qg = 41711,	-- Legionnaire Nazgrim
						coord = { 39.0, 32.0, VASHJIR_KELPTHAR_FOREST },
						races = HORDE_ONLY,
						isBreadcrumb = true,
					}),
					q(25281, {	-- Pay It Forward (A)
						sourceQuest = 24432,	-- Sea Legs (A)
						qg = 36915,	-- Erunak Stonespeaker
						coord = { 45.2, 23.2, VASHJIR_KELPTHAR_FOREST },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/6 Soldiers Rescued
								provider = { "i", 52710 },	-- Enchanted Conch
								cr = 39663,	-- Drowning Soldier
							}),
						},
					}),
					q(25936, {	-- Pay It Forward (H)
						sourceQuest = 25929,	-- Sea Legs (H)
						qg = 41618,	-- Erunak Stonespeaker
						coord = { 38.8, 31.6, VASHJIR_KELPTHAR_FOREST },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/6 Drowning Warriors Rescued
								provider = { "i", 56227 },	-- Enchanted Conch
								cr = 41672,	-- Drowning Warrior
							}),
						},
					}),
					q(25405, {	-- Rest For the Weary (A)
						sourceQuest = 25281,	-- Pay It Forward (A)
						qg = 36915,	-- Erunak Stonespeaker
						coord = { 45.2, 23.2, VASHJIR_KELPTHAR_FOREST },
						races = ALLIANCE_ONLY,
					}),
					q(25941, {	-- Rest For the Weary (H)
						sourceQuest = 25936,	-- Pay It Forward (H)
						qg = 41618,	-- Erunak Stonespeaker
						coord = { 38.8, 31.6, VASHJIR_KELPTHAR_FOREST },
						races = HORDE_ONLY,
					}),
					q(24432, {	-- Sea Legs (A)
						sourceQuest = 14482,	-- Call of Duty (A)
						qg = 36915,	-- Erunak Stonespeaker
						coord = { 45.2, 23.2, VASHJIR_KELPTHAR_FOREST },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/3 Saltwater Starfish
								providers = {
									{ "i",  54828 },	-- Saltwater Starfish
									{ "o", 205989 },	-- Saltwater Star
								},
							}),
							objective(2, {	-- 0/1 Conch Shell
								providers = {
									{ "i",  52504 },	-- Conch Shell
									{ "o", 202560 },	-- Conch Shell
								},
							}),
						},
					}),
					q(25929, {	-- Sea Legs (H)
						sourceQuest = 25924,	-- Call of Duty (H)
						qg = 41618,	-- Erunak Stonespeaker
						coord = { 38.7, 31.7, VASHJIR_KELPTHAR_FOREST },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/3 Saltwater Starfish
								providers = {
									{ "i",  54828 },	-- Saltwater Starfish
									{ "o", 205989 },	-- Saltwater Star
								},
							}),
							objective(2, {	-- 0/1 Conch Shell
								providers = {
									{ "i",  52504 },	-- Conch Shell
									{ "o", 202560 },	-- Conch Shell
								},
							}),
						},
					}),
					q(27699, {	-- Shark Weak
						description = IF_YOU_ABANDON_THIS_QUEST_LEAVE_THE_AREA_823DB_DESCRIPTION,
						sourceQuest = 25657,	-- Dah, Nunt.. Dah, Nunt...
						coord = { 58.3, 48.8, VASHJIR_KELPTHAR_FOREST },
						groups = {
							objective(1, {	-- 0/5 Gnaws' Tooth
								providers = {
									{ "i", 55212 },	-- Gnaws' Tooth (QI!)
									{ "o", 203170 },	-- Gnaws' Tooth
								},
							}),
						},
					}),
					q(25812, {	-- Spelunking (A)
						sourceQuest = 25794,	-- Undersea Sanctuary
						qg = 40105,	-- Erunak Stonespeaker
						coord = { 46.3, 46.8, VASHJIR_KELPTHAR_FOREST },
						races = ALLIANCE_ONLY,
					}),
					q(26000, {	-- Spelunking (H)
						sourceQuest = 25794,	-- Undersea Sanctuary
						qg = 40105,	-- Erunak Stonespeaker
						coord = { 46.3, 46.8, VASHJIR_KELPTHAR_FOREST },
						races = HORDE_ONLY,
					}),
					q(25564, {	-- Stormwind Elite Aquatic and Land Forces
						sourceQuests = {
							25357,	-- Buy Us Some Time
							25546,	-- Traveling on Our Stomachs
						},
						qg = 39887,	-- Captain Taylor
						coord = { 44.7, 22.5, VASHJIR_KELPTHAR_FOREST },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/6 Stormwind S.E.A.L. Equipment
								providers = {
									{ "i", 54957 },	-- Stormwind S.E.A.L. Equipment
									{ "o", 203061 },	-- Stormwind Locker
								},
							}),
						},
					}),
					q(25371, {	-- The Abyssal Ride
						sourceQuest = 25477,	-- Better Late Than Dead
						qg = 41248,	-- Moanah Stormhoof
						coord = { 46.0, 46.8, VASHJIR_KELPTHAR_FOREST },
						groups = {
							objective(1, {	-- 0/1 Tie off the seahorse lure
								provider = { "n", 39942 },	-- Abyssal Lure
							}),
							objective(2, {	-- 0/1 Subdue an Abyssal Seahorse
								provider = { "n", 39996 },	-- Abyssal Seahorse
							}),
							i(54465),	-- Vashj'ir Seahorse (MOUNT!)
						},
					}),
					q(25377, {	-- The Horde's Hoard
						qs = 53053,	-- Tattered Treasure Map (QS!)
						crs = { 39918 },	-- Clacksnap Pincer
						groups = {
							objective(1, {	-- 0/1 Horde Chest Key
								provider = { "i", 53054 },	-- Horde Chest Key
								cr = 39964,	-- Akasha
							}),
							i(59788),	-- Bioluminescent Buckler
						},
					}),
					q(27708, {	-- The Warden's Time
						sourceQuest = 25884,	-- Come Hell or High Water
						qg = 41344,	-- Rendel Firetongue
						coord = { 64.2, 59.9, VASHJIR_KELPTHAR_FOREST },
						groups = {
							objective(1, {	-- 0/1 Zin'jatar Warden Slain
								provider = { "n", 41530 },	-- Warden Azjakir
							}),
						},
					}),
					q(25545, {	-- To Arms!
						sourceQuests = {
							25357,	-- Buy Us Some Time
							25546,	-- Traveling on Our Stomachs
						},
						qg = 39887,	-- Captain Taylor
						coord = { 44.7, 22.5, VASHJIR_KELPTHAR_FOREST },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/4 Stormwind Breastplate
								provider = { "i", 54843 },	-- Stormwind Breastplate
								cr = 40811,	-- Gilblin Scavenger
							}),
							objective(2, {	-- 0/4 Stormwind Helm
								provider = { "i", 54842 },	-- Stormwind Helm
								cr = 40811,	-- Gilblin Scavenger
							}),
							objective(3, {	-- 0/4 Stormwind Spear
								provider = { "i", 54958 },	-- Stormwind Spear
								cr = 40677,	-- Gilblin Scavenger
							}),
							objective(4, {	-- 0/4 Stormwind Shield
								provider = { "i", 54844 },	-- Stormwind Shield
								crs = {
									40677,	-- Gilblin Scavenger
									40810,	-- Gilblin Scavenger
									40811,	-- Gilblin Scavenger
								},
							}),
							i(59809),	-- Leftover Leggings
							i(59808),	-- Scavenged Stormwind Spaulders
							i(59810),	-- Captain Taylor's Chopper
						},
					}),
					q(28827, {	-- To the Depths (A)
						sourceQuest = 28826,	-- The Eye of the Storm
						qg = 45226,	-- Naraat the Earthspeaker
						coord = { 74.4, 18.8, STORMWIND_CITY },
						races = ALLIANCE_ONLY,
						isBreadcrumb = true,
					}),
					q(28816, {	-- To the Depths (H)
						sourceQuest = 28805,	-- The Eye of the Storm
						qg = 45244,	-- Farseer Krogar
						coord = { 50.4, 38.2, ORGRIMMAR },
						maps = { DUROTAR },
						races = HORDE_ONLY,
						isBreadcrumb = true,
					}),
					q(25546, {	-- Traveling on Our Stomachs (A)
						sourceQuest = 25405,	-- Rest For the Weary
						qg = 39887,	-- Captain Taylor
						coord = { 44.7, 22.5, VASHJIR_KELPTHAR_FOREST },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/8 Succulent Crab Meat
								provider = { "i", 54845 },	-- Succulent Crab Meat
								cr = 40685,	-- Splitclaw Skitterer
							}),
						},
					}),
					q(25943, {	-- Traveling on Our Stomachs (H)
						sourceQuest = 25941,	-- Rest For the Weary
						qg = 41711,	-- Legionnaire Nazgrim
						coord = { 39.0, 32.0, VASHJIR_KELPTHAR_FOREST },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/8 Succulent Crab Meat
								provider = { "i", 54845 },	-- Succulent Crab Meat
								cr = 40685,	-- Splitclaw Skitterer
							}),
						},
					}),
					q(25794, {	-- Undersea Sanctuary
						sourceQuest = 25638,	-- A Desperate Plea
						qg = 40105,	-- Erunak Stonespeaker
						coord = { 46.3, 46.8, VASHJIR_KELPTHAR_FOREST },
						groups = {
							objective(1, {	-- 0/1 Erunak's Scrying Orb Used
								provider = { "i", 56020 },	-- Erunak's Scrying Orb
							}),
						},
					}),
					q(25887, {	-- Wake of Destruction
						sourceQuests = {
							25824,	-- Debriefing (A)
							26007,	-- Debriefing (H)
						},
						qg = 41341,	-- Erunak Stonespeaker
						coord = { 63.8, 59.9, VASHJIR_KELPTHAR_FOREST },
						groups = {
							objective(1, {	-- 0/12 Zin'jatar Guardians Eaten Alive
								provider = { "i", 56576 },	-- Orb of Suggestion
							}),
						},
					}),
					warchiefscommand(q(27718, {	-- Warchief's Command: Vashj'ir!
						maps = { ORGRIMMAR, THUNDER_BLUFF, UNDERCITY },	-- Only found in Orgrimmar, Thunder Bluff, & Undercity in Cataclysm.
						isBreadcrumb = true,
						-- #if BEFORE 7.3.5
						-- Cataclysm: Minimum is level 80. (TODO: Confirm this.)
						lvl = 80,
						-- #endif
					})),
					q(25885, {	-- What? What? In My Gut...? (A)
						sourceQuest = 25887,	-- Wake of Destruction
						qg = 41340,	-- Private Pollard
						coord = { 63.9, 59.8, VASHJIR_KELPTHAR_FOREST },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/7 Wiggleweed Sprout
								provider = { "i", 56167 },	-- Wiggleweed Sprout
								crs = {
									41477,	-- Zin'jatar Pearlbinder
									41481,	-- Zin'jatar Guardian
									41549,	-- Zin'jatar Overseer
									46474,	-- Shimmerspine Harvester
								},
							}),
						},
					}),
					q(26040, {	-- What? What? In My Gut...? (H)
						sourceQuest = 25887,	-- Wake of Destruction
						qg = 41885,	-- Gurrok
						coord = { 63.9, 59.8, VASHJIR_KELPTHAR_FOREST },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/7 Wiggleweed Sprout
								provider = { "i", 56167 },	-- Wiggleweed Sprout
								coord = { 58.4, 74.5, VASHJIR_KELPTHAR_FOREST },
								crs = {
									46474,	-- Shimmerspine Harvester
									41481,	-- Zin'jatar Guardian
									41549,	-- Zin'jatar Overseer
									41477,	-- Zin'jatar Pearlbinder
								},
							}),
						},
					}),
				}),
				n(RARES, {
					n(49913, {	-- Lady La-La
						coords = {
							{ 56.4, 77.0, VASHJIR_KELPTHAR_FOREST },
							{ 57.6, 80.8, VASHJIR_KELPTHAR_FOREST },
							{ 60.0, 76.8, VASHJIR_KELPTHAR_FOREST },
							{ 61.6, 75.4, VASHJIR_KELPTHAR_FOREST },
							{ 60.6, 70.8, VASHJIR_KELPTHAR_FOREST },
							{ 59.8, 68.8, VASHJIR_KELPTHAR_FOREST },
						},
						groups = {
							i(67152),	-- Lady La-La's Singing Shell
						},
					}),
				}),
				-- #if AFTER 5.3.0
				-- These vendors have nothing useful to show until after 5.3.0.
				n(VENDORS, {
					sharedDescription = "You can only buy gear from Erunak during the early questing when the shipwreck is the quest hub. His wares is also available at Iris Moondreamer in Nordrassil Inn, at the top of Mount Hyjal.",
					groups = {
						n(36915, {	-- Erunak Stonespeaker <The Earthen Ring>
							coord = { 45.0, 23.2, VASHJIR_KELPTHAR_FOREST },
							races = ALLIANCE_ONLY,
							sym = {
								{ "select", "npcID", 71304 },	-- Iris Moondreamer <Quartermaster>
								{ "pop" },						-- Pop the Headers
							},
						}),
						n(41618, {	-- Erunak Stonespeaker <The Earthen Ring>
							coord = { 38.8, 31.6, VASHJIR_KELPTHAR_FOREST },
							races = HORDE_ONLY,
							sym = {
								{ "select", "npcID", 71304 },	-- Iris Moondreamer <Quartermaster>
								{ "pop" },						-- Pop the Headers
							},
						}),
					},
				}),
				-- #endif
			},
		}),
		m(VASHJIR_SHIMMERING_EXPANSE, {
			lore = "The Shimmering Expanse is a subzone of Vash'jir. It contains The Earthen Ring quartermaster in Silver Tide Hollow, the only flight points in the zone, and tons of  Azshara's Veil. In this section, players learn about the highborne's past and the threat of the naga through the eyes of Battlemaidens.",
			icon = 409551,
			groups = {
				explorationHeader({
					exploration(4966),	-- Biel'aran Ridge
					exploration(4963),	-- Glimmerdeep Gorge
					exploration(4962),	-- Nespirah
					exploration(5007),	-- Ruins of Thelserai Temple
					exploration(4967),	-- Ruins of Vashj'ir
					exploration(5008),	-- Shimmering Grotto
					exploration(5005),	-- Silver Tide Hollow
					exploration(4961),	-- Silver Tide Trench
				}),
				n(FLIGHT_PATHS, {
					fp(525, {	-- Legion's Rest, Vashj'ir
						cr = 40871,	-- Swift Seahorse <Flight Master>
						coord = { 50.8, 63.4, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
					}),
					fp(606, {	-- Sandy Beach, Vashj'ir (Alliance - Flight Master)
						cr = 43290,	-- Francis Greene <Gryphon Master>
						coord = { 57.0, 17.0, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
					}),
					fp(608, {	-- Sandy Beach, Vashj'ir (Horde - Flight Master)
						cr = 43220,	-- Briglar <Flight Master>
						coord = { 61.0, 28.2, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
					}),
					fp(522, {	-- Silver Tide Hollow, Vashj'ir
						cr = 40851,	-- Swift Seahorse <Flight Master>
						coord = { 49.6, 41.2, VASHJIR_SHIMMERING_EXPANSE },
					}),
					fp(610, {	-- Stygian Bounty, Vashj'ir (Horde - Flight Master)
						cr = 43225,	-- Brogdul <Flight Master>
						sourceQuest = 26135,	-- Visions of the Past: Rise from the Deep
						coord = { 64.8, 68.0, VASHJIR },
						races = HORDE_ONLY,
					}),
					fp(612, {	-- Stygian Bounty, Vashj'ir (Horde - Seahorse)
						cr = 43293,	-- Swift Seahorse <Flight Master>
						sourceQuest = 26135,	-- Visions of the Past: Rise from the Deep
						coord = { 49.4, 65.6, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
					}),
					fp(523, {	-- Tranquil Wash Hollow, Vashj'ir
						cr = 40867,	-- Swift Seahorse <Flight Master>
						coord = { 48.6, 57.4, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
					}),
					fp(605, {	-- Voldrin's Hold, Vashj'ir (Alliance - Flight Master)
						cr = 43295,	-- Salty McTavish <Gryphon Master>
						sourceQuest = 25626,	-- Visions of the Past: Rise from the Deep
						coord = { 69.4, 75.2, VASHJIR },
						races = ALLIANCE_ONLY,
					}),
					fp(611, {	-- Voldrin's Hold, Vashj'ir (Alliance - Seahorse)
						cr = 43289,	-- Swift Seahorse <Flight Master>
						sourceQuest = 25626,	-- Visions of the Past: Rise from the Deep
						coord = { 57.0, 75.2, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
					}),
				}),
				n(QUESTS, {
					q(25582, {	-- A Better Vantage (A)
						sourceQuest = 25540,	-- Bellies Await
						qg = 40643,	-- Admiral Dvorek
						coord = { 49.1, 56.9, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
					}),
					q(25955, {	-- A Better Vantage (H)
						sourceQuests = {
							25595,	-- Something Edible
							25593,	-- Shelled Salvation
						},
						qg = 40916,	-- Captain Vilethorn
						coord = { 51.1, 62.9, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
					}),
					q(26005, {	-- A Breath of Fresh Air (A)
						sourceQuest = 25626,	-- Visions of the Past: Rise from the Deep
						qg = 39881,	-- Wavespeaker Valoren
						coord = { 49.4, 57.5, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
					}),
					q(26006, {	-- A Breath of Fresh Air (H)
						sourceQuest = 26135,	-- Visions of the Past: Rise from the Deep
						qg = 40919,	-- Wavespeaker Tulra
						coord = { 51.6, 62.7, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
					}),
					q(25215, {	-- A Distracting Scent
						sourceQuest = 25222,	-- Silver Tide Hollow
						qg = 39876,	-- Felora Firewreath
						coord = { 49.3, 42.7, VASHJIR_SHIMMERING_EXPANSE },
						groups = {
							objective(1, {	-- 0/3 Dead Zin'jatar Raiders disposed of
								provider = { "n", 39911 },	-- Dead Zin'jatar Raider
								coord = { 50.0, 43.4, VASHJIR_SHIMMERING_EXPANSE },
							}),
							i(59764),	-- Cowl of the Leptochelae
							i(59763),	-- Aquasear Waistguard
							i(59762),	-- Wentletrap Legplates
						},
					}),
					q(25442, {	-- A Pearl of Wisdom
						qs = 54614,	-- Luminescent Pearl (QS!)
						coord = { 67.3, 49.7, VASHJIR_SHIMMERING_EXPANSE },
						crs = { 40510 },	-- Fathom-Lord Zin'jatar
						groups = {
							i(59752),	-- Tilefish Crown
							i(59751),	-- Triggerfish Girdle
							i(59750),	-- Starfish Gauntlets
						},
					}),
					q(25535, {	-- A Powerful Need To Eat
						sourceQuest = 25922,	-- Waking the Beast
						qg = 39881,	-- Wavespeaker Valoren
						coord = { 49.5, 57.3, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
					}),
					q(25581, {	-- An Occupation of Time (A)
						sourceQuest = 25540,	-- Bellies Await
						qg = 40644,	-- Levia Dreamwaker
						coord = { 49.6, 57.1, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Lestharia Vashj statue
								provider = { "o", 203386 },	-- Lestharia Vashj
							}),
							objective(2, {	-- 0/1 Queen Azshara statue
								provider = { "o", 203388 },	-- Queen Azshara
							}),
							objective(3, {	-- 0/1 Ranger Valarian statue
								provider = { "o", 203390 },	-- Ranger Valarian
							}),
							objective(4, {	-- 0/1 High Priestess Siralen statue
								provider = { "o", 203391 },	-- High Priestess Siralen
							}),
							i(59716),	-- Time-Clearing Bracers
							i(59715),	-- Legguards of Revelation
							i(59714),	-- Improvisational Historian's Cloak
						},
					}),
					q(25954, {	-- An Occupation of Time (H)
						sourceQuests = {
							25595,	-- Something Edible (definitely required)
							25593,	-- Shelled Salvation (probably required)
							25592,	-- Deep Attraction (probably required)
						},
						qg = 40920,	-- Elendri Goldenbrow
						coord = { 51.2, 62.4, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Lestharia Vashj statue
								provider = { "o", 203386 },	-- Lestharia Vashj
							}),
							objective(2, {	-- 0/1 Queen Azshara statue
								provider = { "o", 203388 },	-- Queen Azshara
							}),
							objective(3, {	-- 0/1 Ranger Valarian statue
								provider = { "o", 203390 },	-- Ranger Valarian
							}),
							objective(4, {	-- 0/1 High Priestess Siralen statue
								provider = { "o", 203391 },	-- High Priestess Siralen
							}),
							i(59713),	-- Time-Clearing Bracers
							i(59712),	-- Legguards of Revelation
							i(59711),	-- Improvisational Historian's Cloak
						},
					}),
					q(25537, {	-- Art of Attraction
						sourceQuest = 25535,	-- A Powerful Need to Eat
						qg = 40639,	-- Engineer Hexascrub
						coord = { 48.9, 49.2, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/8 Anemone Chemicals Gathered
								provider = { "i", 54840 },	-- Anemone Chemical Extraction Device
							}),
						},
					}),
					q(25860, {	-- At All Costs
						sourceQuests = {
							25896,	-- Devout Assembly
							25629,	-- Her Lady's Hands
						},
						qg = 41456,	-- Lady Sira'kess
						coord = { 33.1, 77.9, VASHJIR_SHIMMERING_EXPANSE },
						groups = {
							objective(1, {	-- 0/20 Attacking Kvaldir slain
								providers = {
									{ "n", 42057},	-- Kvaldir Bonesnapper
									{ "n", 42058},	-- Kvaldir Sandreaper
									{ "n", 42102},	-- Kvaldir Bonesnapper
								},
							}),
						},
					}),
					q(25164, {	-- Backed Into a Corner
						sourceQuest = 25334,	-- The Looming Threat
						qg = 39226,	-- Farseer Gadra
						coord = { 55.9, 13.6, VASHJIR_SHIMMERING_EXPANSE },
						groups = {
							objective(2, {	-- 0/1 Fathom-Lord Zin'Jatar Defeated
								provider = { "n", 40161 },	-- Fathom-Lord Zin'jatar
								coord = { 55.8, 12.8, VASHJIR_SHIMMERING_EXPANSE },
							}),
							i(59767),	-- Ostracod Sandals
							i(59766),	-- Shoulderguards of Caridean Might
							i(59765),	-- Damplight Chestplate
						},
					}),
					q(25456, {	-- Back in One Piece
						sourceQuest = 25217,	-- Totem Modification
						qg = 39882,	-- The Great Sambino
						coord = { 41.3, 34.2, VASHJIR_SHIMMERING_EXPANSE },
					}),
					q(25540, {	-- Bellies Await
						sourceQuests = {
							25538,	-- Odor Coater
							25539,	-- Clamming Up
						},
						qg = 40641,	-- Divemaster Birmingham
						coord = { 48.9, 49.1, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
						qi = 54884,	-- Hefty Sack of Clams (PQI!)
						groups = {
							i(59727),	-- Queen Conch Chestguard
							i(59726),	-- Sea Star Wristwraps
							i(59728),	-- Clam Shucker
						},
					}),
					q(25919, {	-- Body Blows (A)
						sourceQuest = 25917,	-- We Are Not Alone (A)
						qg = 41540,	-- Captain Taylor
						coord = { 62.6, 49.8, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/7 Nespirah Abscess attacked
								provider = { "o", 203309 },	-- Nespirah Abscess
							}),
						},
					}),
					q(25993, {	-- Body Blows (H)
						sourceQuest = 25991,	-- We Are Not Alone (H)
						qg = 41810,	-- Legionnaire Nazgrim
						coord = { 60.2, 63.6, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/7 Nespirah Abscess attacked
								provider = { "o", 203309 },	-- Nespirah Abscess
							}),
						},
					}),
					q(25916, {	-- Breaking Through (A)
						sourceQuest = 25909,	-- Capture the Crab (A)
						qg = 41531,	-- Earthmender Duarn
						coord = { 51.6, 52.2, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
					}),
					q(25990, {	-- Breaking Through (H)
						sourceQuest = 25989,	-- Capture the Crab (H)
						qg = 41531,	-- Earthmender Duarn
						coord = { 51.6, 52.2, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
					}),
					q(25658, {	-- Built to Last
						sourceQuest = 25620,	-- The Revered Lady
						qg = 41050,	-- Sira'kess Tide Priestess
						coord = { 38.9, 58.5, VASHJIR_SHIMMERING_EXPANSE },
						groups = {
							objective(1, {	-- 0/6 Nar'shola Wards activated
								provider = { "o", 203185 },	-- Nar'shola Ward
							}),
						},
					}),
					q(25858, {	-- By Her Lady's Word
						description = MUST_BE_ON_VISIONS_OF_THE_PAST_THE_DESCRIPTION,
						sourceQuests = {
							25753,	-- Fallen But Not Forgotten (A)
							25964,	-- Fallen But Not Forgotten (H)
							25754,	-- Gauging Success (A)
							25965,	-- Gauging Success (H)
						},
						qg = 42076,	-- Lady Naz'jar
						coord = { 29.0, 78.4, VASHJIR_SHIMMERING_EXPANSE },
						groups = {
							objective(1, {	-- 0/1 Speak to Fathom-Lord Zin'jatar
								provider = { "n", 41049 },	-- Fathom-Lord Zin'jatar
							}),
							objective(2, {	-- 0/1 Speak to Lady Sira'kess
								provider = { "n", 41456 },	-- Lady Sira'kess
							}),
							objective(3, {	-- 0/1 Speak to Overseer Idra'kess
								provider = { "n", 41455 },	-- Overseer Idra'kess
							}),
						},
					}),
					q(25909, {	-- Capture the Crab (A)
						sourceQuests = {
							25907,	-- Slave Labor
							25908,	-- Stick it to Them
						},
						qg = 41531,	-- Earthmender Duarn
						coord = { 51.6, 52.2, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
						qi = 56184,	-- Duarn's Net (PQI!)
						groups = {
							objective(1, {	-- 0/1 Deepseeker Crab
								provider = { "i", 56182 },	-- Deepseeker Crab
							}),
						},
					}),
					q(25989, {	-- Capture the Crab (H)
						sourceQuests = {
							25907,	-- Slave Labor
							25908,	-- Stick it to Them
						},
						qg = 41531,	-- Earthmender Duarn
						coord = { 51.6, 52.2, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
						qi = 56184,	-- Duarn's Net (PQI!)
						groups = {
							objective(1, {	-- 0/1 Deepseeker Crab
								provider = { "i", 56182 },	-- Deepseeker Crab
							}),
						},
					}),
					q(25579, {	-- Caught Off-Guard (A)
						sourceQuest = 25540,	-- Bellies Await
						qg = 40643,	-- Admiral Dvorek
						coord = { 49.1, 56.9, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/10 Azsh'ir Patroller slain
								provider = { "n", 39638 },	-- Azsh'ir Patroller
							}),
						},
					}),
					q(25952, {	-- Caught Off-Guard (H)
						sourceQuests = {
							25595,	-- Something Edible
							25593,	-- Shelled Salvation
						},
						qg = 40916,	-- Captain Vilethorn
						coord = { 51.1, 62.9, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/10 Azsh'ir Patroller slain
								provider = { "n", 39638 },	-- Azsh'ir Patroller
							}),
						},
					}),
					q(25863, {	-- Chosen Burden
						sourceQuest = 25862,	-- Stolen Property
						provider = { "o", 203305 },	-- Crucible of Nazsharin
						coord = { 57.2, 89.9, VASHJIR_SHIMMERING_EXPANSE },
					}),
					q(25539, {	-- Clamming Up
						sourceQuest = 25535,	-- A Powerful Need to Eat
						qg = 40641,	-- Divemaster Birmingham
						coord = { 48.9, 49.1, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/16 Glimmerdeep Clam
								providers = {
									{ "i", 54861 },	-- Glimmerdeep Clam
									{ "o", 203032 },	-- Glimmerdeep Clam
								},
							}),
						},
					}),
					q(25748, {	-- Clear Goals (A)
						sourceQuest = 25747,	-- Looking Forward
						qg = 40643,	-- Admiral Dvorek
						coord = { 32.9, 67.8, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/10 Southern Naga Forces slain
								providers = {
									{ "n", 41227},	-- Azsh'ir Infantry
									{ "n", 41228},	-- Naz'jar Serpent Guard
									{ "n", 42453},	-- Azsh'ir Abyss Priestess
								},
							}),
						},
					}),
					q(25959, {	-- Clear Goals (H)
						sourceQuest = 25958,	-- Looking Forward
						qg = 40916,	-- Captain Vilethorn
						coord = { 39.7, 54.1, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/10 Southern Naga Forces
								providers = {
									{ "n", 41227},	-- Azsh'ir Infantry
									{ "n", 41228},	-- Naz'jar Serpent Guard
									{ "n", 42453},	-- Azsh'ir Abyss Priestess
								},
							}),
						},
					}),
					q(25536, {	-- Cold Welcome
						sourceQuest = 25922,	-- Waking the Beast
						qg = 42411,	-- Captain Taylor
						coord = { 56.9, 75.8, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/10 Glimmerdeep Tidehunter slain
								provider = { "n", 39664 },	-- Glimmerdeep Tidehunter
							}),
						},
					}),
					q(25895, {	-- Come Prepared (A)
						sourceQuest = 25893,	-- Desperate Plan
						qg = 41535,	-- Engineer Hexascrub
						coord = { 56.9, 80.4, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Alliance Survival Kit
								providers = {
									{ "i", 56181 },	-- Alliance Survival Kit
									{ "o", 203311 },	-- Alliance Survival Kit
								},
							}),
							i(59683),	-- Anomuran Footpads
							i(59682),	-- Nephropsis Treads
							i(59684),	-- Staff of Post-Facto Preparation
						},
					}),
					q(25970, {	-- Come Prepared (H)
						sourceQuest = 25968,	-- Desperate Plan
						qg = 41770,	-- Fiasco Sizzlegrin
						coord = { 50.3, 78.9, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Horde Survival Kit
								providers = {
									{ "i", 56251 },	-- Horde Survival Kit
									{ "o", 203409 },	-- Horde Survival Kit
								},
							}),
							i(59680),	-- Anomuran Footpads
							i(59679),	-- Nephropsis Treads
							i(59681),	-- Staff of Post-Facto Preparation
						},
					}),
					q(25360, {	-- Crabby Patrons
						qg = 40227,	-- Felice
						coord = { 41.1, 34.1, VASHJIR_SHIMMERING_EXPANSE },
						groups = {
							objective(1, {	-- 0/10 Green Sand Crab slain
								providers = {
									{ "n", 39418},	-- Green Sand Crab
									{ "n", 40238},	-- Agitated Green Sand Crab
								},
							}),
							i(59761),	-- Leggings of the Albino Brachyura
							i(59760),	-- Crabcracker Chestguard
							i(59759),	-- Super-Sized Stompers
						},
					}),
					q(25594, {	-- Crafty Crabs
						sourceQuest = 25996,	-- Waking the Beast
						qg = 40918,	-- Fiasco Sizzlegrin
						coord = { 51.7, 62.4, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/12 Fiasco's Stray Parts
								provider = { "i", 55139 },	-- Fiasco's Stray Parts
								cr = 40889,	-- Sandskin Pincer
							}),
							i(59731),	-- Part-Picker Wraps
							i(59730),	-- Oddly Revealing Chestguard
							i(59729),	-- Pocket-Sized Mace
						},
					}),
					q(25750, {	-- Curious Distraction (A)
						races = ALLIANCE_ONLY,
						u = REMOVED_FROM_GAME,
						groups = {	-- rewards were moved to another quest so they're still collectible
							objective(1, {	-- 0/1 Messy Rubbing
								provider = { "o", 203210 },	-- Highborne Tablet
							}),
							objective(2, {	-- 0/1 Smeared Rubbing
								provider = { "o", 203212 },	-- Highborne Tablet
							}),
							objective(3, {	-- 0/1 Smudged Rubbing
								provider = { "o", 203213 },	-- Highborne Tablet
							}),
							objective(4, {	-- 0/1 Torn Rubbing
								provider = { "o", 203211 },	-- Highborne Tablet
							}),
							i(59697),	-- Keenstone Helm
							i(59696),	-- Gloves of Transcription
							i(59698),	-- Scribe's Quill
						},
					}),
					q(25961, {	-- Curious Distraction (H)
						races = HORDE_ONLY,
						u = REMOVED_FROM_GAME,
						groups = {	-- rewards were moved to another quest so they're still collectible
							objective(1, {	-- 0/1 Messy Rubbing
								provider = { "o", 203210 },	-- Highborne Tablet
							}),
							objective(2, {	-- 0/1 Torn Rubbing
								provider = { "o", 203212 },	-- Highborne Tablet
							}),
							objective(3, {	-- 0/1 Smudged Rubbing
								provider = { "o", 203213 },	-- Highborne Tablet
							}),
							objective(4, {	-- 0/1 Smeared Rubbing
								provider = { "o", 203211 },	-- Highborne Tablet
							}),
							i(59694),	-- Keenstone Helm
							i(59693),	-- Gloves of Transcription
							i(59695),	-- Scribe's Quill
						},
					}),
					q(25592, {	-- Deep Attraction
						sourceQuest = 25996,	-- Waking the Beast
						qg = 40917,	-- Legionnaire Nazgrim
						coord = { 51.2, 63.0, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/10 Redgill Scavenger slain
								provider = { "n", 40911 },	-- Redgill Scavenger
							}),
						},
					}),
					q(25893, {	-- Desperate Plan (A)
						sourceQuest = 25892,	-- Losing Ground
						qg = 40642,	-- Captain Taylor
						coord = { 49.1, 56.9, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
					}),
					q(25968, {	-- Desperate Plan (H)
						sourceQuest = 25967,	-- Losing Ground
						qg = 40917,	-- Legionnaire Nazgrim
						coord = { 51.2, 62.9, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
					}),
					q(25896, {	-- Devout Assembly
						description = MUST_BE_ON_VISIONS_OF_THE_PAST_RISE_DESCRIPTION,
						sourceQuest = 25973,	-- Welcome News
						qg = 41456,	-- Lady Sira'kess
						coord = { 33.1, 77.9, VASHJIR_SHIMMERING_EXPANSE },
						groups = {
							objective(1, {	-- 0/6 Sira'kess Tide Priestesses gathered
								provider = { "n", 41985 },	-- Sira'kess Tide Priestess
								coord = { 31.4, 75.6, VASHJIR_SHIMMERING_EXPANSE },
							}),
							objective(2, {	-- 0/1 Fathom-Caller Azrajar gathered
								provider = { "n", 41980 },	-- Fathom-Caller Azrajar
								coord = { 33.0, 61.0, VASHJIR_SHIMMERING_EXPANSE },
							}),
						},
					}),
					q(25219, {	-- Don't be Shellfish
						sourceQuest = 25222,	-- Silver Tide Hollow
						qg = 39875,	-- Earthmender Duarn
						coord = { 49.2, 42.5, VASHJIR_SHIMMERING_EXPANSE },
						groups = {
							objective(1, {	-- 0/10 Coilshell Sifter
								provider = { "i", 52975 },	-- Coilshell Sifter
							}),
						},
					}),
					q(25753, {	-- Fallen But Not Forgotten (A)
						sourceQuest = 25752,	-- Swift Action
						qg = 40642,	-- Captain Taylor
						coord = { 39.0, 78.5, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/6 Injured Assault Volunteers rescued
								provider = { "n", 41281 },	-- Injured Assault Volunteer
							}),
						},
					}),
					q(25964, {	-- Fallen But Not Forgotten (H)
						sourceQuest = 25963,	-- Swift Action
						qg = 40917,	-- Legionnaire Nazgrim
						coord = { 39.0, 78.5, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/6 Injured Assault Volunteers rescued
								provider = { "n", 41281 },	-- Injured Assault Volunteer
							}),
						},
					}),
					q(25440, {	-- Fathom-Lord Zin'jatar
						sourceQuest = 25439,	-- Vengeful Heart
						qg = 40221,	-- Toshe Chaosrender
						coord = { 64.0, 42.2, VASHJIR_SHIMMERING_EXPANSE },
						groups = {
							objective(1, {	-- 0/1 Fathom-Lord Zin'jatar slain
								provider = { "n", 40510 },	-- Fathom-Lord Zin'jatar
							}),
							i(59755),	-- Priapulid Bracers
							i(59754),	-- Sea-Bending Gloves
							i(59753),	-- Displaced Crown of Azrakir
						},
					}),
					q(25951, {	-- Final Judgment
						sourceQuest = 25860,	-- At All Costs
						qg = 41456,	-- Lady Sira'kess
						coord = { 33.1, 77.9, VASHJIR_SHIMMERING_EXPANSE },
						groups = {
							ach(5452),	-- Visions of Vashj'ir Past
						},
					}),
					q(26219, {	-- Full Circle (A)
						sourceQuest = 26005,	-- A Breath of Fresh Air
						qg = 42411,	-- Captain Taylor
						coord = { 56.9, 75.8, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
					}),
					q(26221, {	-- Full Circle (H)
						sourceQuest = 26006,	-- A Breath of Fresh Air
						qg = 42410,	-- Legionnaire Nazgrim
						coord = { 49.6, 66.4, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
					}),
					q(25754, {	-- Gauging Success (A)
						sourceQuest = 25752,	-- Swift Action
						qg = 40643,	-- Admiral Dvorek
						coord = { 39.1, 78.7, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
					}),
					q(25965, {	-- Gauging Success (H)
						sourceQuest = 25963,	-- Swift Action
						qg = 40916,	-- Captain Vilethorn
						coord = { 39.1, 78.7, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
					}),
					q(25629, {	-- Her Lady's Hand
						description = MUST_BE_ON_VISIONS_OF_THE_PAST_RISE_DESCRIPTION,
						sourceQuest = 25973,	-- Welcome News
						qg = 42077,	-- Lady Naz'jar
						coord = { 33.1, 75.9, VASHJIR_SHIMMERING_EXPANSE },
						groups = {
							objective(1, {	-- 0/8 Naz'jar Honor Guard relieved
								provider = { "n", 41999 },	-- Naz'jar Honor Guard
								coord = { 33.4, 73.0, VASHJIR_SHIMMERING_EXPANSE },
							}),
						},
					}),
					q(25898, {	-- Honor and Privilege (A)
						sourceQuests = {
							25895,	-- Come Prepared
							25894,	-- Hostile Waters
							25897,	-- Unfurling Plan
						},
						qg = 41535,	-- Engineer Hexascrub
						coord = { 56.9, 80.4, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(2, {	-- 0/1 Fire a rescue flare towards the Alliance ships
								provider = { "n", 41572 },	-- Rescue Balloon
							}),
							objective(3, {	-- 0/1 Rescue Flare
								providers = {
									{ "i", 56188 },	-- Rescue Flare
									{ "o", 203410 },	-- Survival Kit Remnants
									{ "o", 203403 },	-- Survival Kit Remnants
								},
								coords = {
									{ 50.4, 79.0, VASHJIR_SHIMMERING_EXPANSE },
									{ 56.4, 80.3, VASHJIR_SHIMMERING_EXPANSE },
								},
							}),
						},
					}),
					q(25972, {	-- Honor and Privilege (H)
						sourceQuests = {
							25970,	-- Come Prepared
							25969,	-- Hostile Waters
							25971,	-- Unfurling Plan
						},
						qg = 41770,	-- Fiasco Sizzlegrin
						coord = { 50.3, 78.9, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
						groups = {
							objective(2, {	-- 0/1 Fire a rescue flare towards the Horde ships
								provider = { "n", 41572 },	-- Rescue Balloon
							}),
							objective(3, {	-- 0/1 Rescue Flare
								providers = {
									{ "i", 56188 },	-- Rescue Flare
									{ "o", 203410 },	-- Survival Kit Remnants
									{ "o", 203403 },	-- Survival Kit Remnants
								},
								coords = {
									{ 50.4, 79.0, VASHJIR_SHIMMERING_EXPANSE },
									{ 56.4, 80.3, VASHJIR_SHIMMERING_EXPANSE },
								},
							}),
						},
					}),
					q(25918, {	-- Hopelessly Gearless (A)
						sourceQuest = 25917,	-- We Are Not Alone
						qg = 41541,	-- Admiral Dvorek
						coord = { 62.7, 49.9, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/4 Purloined Polearm
								providers = {
									{ "i", 56185 },	-- Purloined Polearm
									{ "o", 203373 },	-- Idra'kess Weapon Rack
								},
							}),
							i(59746),	-- Beakless Polearm
							i(59745),	-- Dusky Pearl Ring
							i(59744),	-- Sand-Scoured Protector
						},
					}),
					q(25992, {	-- Hopelessly Gearless (H)
						sourceQuest = 25991,	-- We Are Not Alone
						qg = 41811,	-- Captain Vilethorn
						coord = { 60.1, 63.7, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/4 Purloined Polearm
								providers = {
									{ "i", 56185 },	-- Purloined Polearm
									{ "o", 203373 },	-- Idra'kess Weapon Rack
								},
							}),
							i(59743),	-- Beakless Polearm
							i(59742),	-- Dusky Pearl Ring
							i(59741),	-- Sand-Scoured Protector
						},
					}),
					q(25894, {	-- Hostile Waters (A)
						sourceQuest = 25893,	-- Desperate Plan
						qg = 40645,	-- Jorlan Trueblade
						coord = { 56.9, 80.5, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/10 Muckskin Scrounger slain
								provider = { "n", 41566 },	-- Muckskin Scrounger
							}),
						},
					}),
					q(25969, {	-- Hostile Waters (H)
						sourceQuest = 25968,	-- Desperate Plan
						qg = 40921,	-- Blood Guard Toldrek
						coord = { 50.4, 79.0, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/10 Muckskin Scrounger slain
								provider = { "n", 41566 },	-- Muckskin Scrounger
							}),
						},
					}),
					q(25747, {	-- Looking Forward (A)
						sourceQuest = 25760,	-- Visions of the Past: The Invasion of Vashj'ir
						qg = 39881,	-- Wavespeaker Valoren
						coord = { 40.5, 75.0, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
					}),
					q(25958, {	-- Looking Forward (H)
						sourceQuest = 25957,	-- Visions of the Past: The Invasion of Vashj'ir
						qg = 40919,	-- Wavespeaker Tulra
						coord = { 40.6, 75.0, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
					}),
					q(25892, {	-- Losing Ground (A)
						sourceQuest = 25755,	-- Visions of the Past: The Slaughter of Biel'aran Ridge
						qg = 39881,	-- Wavespeaker Valoren
						coord = { 29.5, 78.9, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
					}),
					q(25967, {	-- Losing Ground (H)
						sourceQuest = 25966,	-- Visions of the Past: The Slaughter of Biel'aran Ridge
						qg = 40919,	-- Wavespeaker Tulra
						coord = { 29.5, 78.9, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
					}),
					q(25900, {	-- Making Contact
						sourceQuest = 25890,	-- Nespirah
						qg = 41531,	-- Earthmender Duarn
						coord = { 51.6, 52.2, VASHJIR_SHIMMERING_EXPANSE },
					}),
					q(25890, {	-- Nespirah
						sourceQuest = 25440,	-- Fathom-Lord Zin'jatar
						qg = 39875,	-- Earthmender Duarn
						coord = { 49.2, 42.5, VASHJIR_SHIMMERING_EXPANSE },
					}),
					q(25859, {	-- No Trespass Forgiven
						sourceQuest = 25858,	-- By Her Lady's Word
						qg = 42074,	-- Fathom-Stalker Azjentus
						coord = { 46.1, 79.5, VASHJIR_SHIMMERING_EXPANSE },
						groups = {
							objective(1, {	-- 0/20 Vrykul Ledge Kvaldir slain
								providers = {
									{ "n", 41105},	-- Kvaldir Limbripper
									{ "n", 41451},	-- Kvaldir Sandterror
									{ "n", 41537},	-- Kvaldir High-Shaman
								},
							}),
						},
					}),
					q(25749, {	-- Not Entirely Unprepared (A)
						sourceQuest = 25747,	-- Looking Forward
						qg = 40642,	-- Captain Taylor
						coord = { 33.2, 68.3, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/8 Alliance Lookout restocked
								provider = { "i", 56247 },	-- Box of Crossbow Bolts
								cr = 41235,	-- Alliance Lookout
							}),
							i(59704),	-- Treads of Dependability
							i(59703),	-- Seafletcher Shoulderpads
							i(59702),	-- Liminal Greathelm
						},
					}),
					q(25960, {	-- Not Entirely Unprepared (H)
						sourceQuest = 25958,	-- Looking Forward
						qg = 40917,	-- Legionnaire Nazgrim
						coord = { 39.5, 54.0, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/8 Horde Lookout restocked
								provider = { "i", 56247 },	-- Box of Crossbow Bolts
								cr = 41780,	-- Horde Lookout
							}),
							i(59701),	-- Treads of Dependability
							i(59700),	-- Seafletcher Shoulderpads
							i(59699),	-- Liminal Greathelm
						},
					}),
					q(25659, {	-- Not Soon Forgotten
						sourceQuests = {
							25658,	-- Built to Last
							25637,	-- To the Fathom-Lord's Call
						},
						qg = 41049,	-- Fathom-Lord Zin'jatar
						coord = { 36.4, 78.6, VASHJIR_SHIMMERING_EXPANSE },
						groups = {
							objective(1, {	-- 0/1 Varkul the Unrelenting slain
								provider = { "n", 41115 },	-- Varkul the Unrelenting
							}),
						},
					}),
					q(25538, {	-- Odor Coater
						sourceQuest = 25537,	-- Art of Attraction
						qg = 40639,	-- Engineer Hexascrub
						coord = { 48.9, 49.2, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/8 Clam Divers Odorfied
								provider = { "i", 54851 },	-- Anemone Chemical Application Device
								cr = 40646,	-- Glimmerdeep Diver
							}),
							i(59734),	-- Gloves of Piscine Attraction
							i(59733),	-- Chestplate of Fragrant Desire
							i(59732),	-- Prototype Chemical Applicator
						},
					}),
					q(25921, {	-- Overseer Idra'kess (A)
						sourceQuests = {
							25919,	-- Body Blows
							25918,	-- Hopelessly Gearless
							25920,	-- Still Valuable
						},
						qg = 41540,	-- Captain Taylor
						coord = { 62.6, 49.8, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Overseer Idra'kess slain
								provider = { "n", 41731 },	-- Overseer Idra'kess
							}),
							i(59740),	-- Earthmender's Sawfish Girdle
							i(59739),	-- Gorgonian Belt
							i(59738),	-- Helm of the Crushed Overseer
						},
					}),
					q(25995, {	-- Overseer Idra'kess (H)
						sourceQuests = {
							25993,	-- Body Blows
							25992,	-- Hopelessly Gearless
							25994,	-- Still Valuable
						},
						qg = 41810,	-- Legionnaire Nazgrim
						coord = { 60.2, 63.6, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Overseer Idra'kess slain
								provider = { "n", 41731 },	-- Overseer Idra'kess
							}),
							i(59737),	-- Earthmender's Sawfish Girdle
							i(59736),	-- Gorgonian Belt
							i(59735),	-- Helm of the Crushed Overseer
						},
					}),
					q(27716, {	-- Piece of the Past (A)
						sourceQuest = 25540,	-- Bellies Await
						qs = 62281,	-- Ancient Elven Etching (A) (QS!)
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Crude Rubbing Kit
								provider = { "i", 55966 },	-- Crude Rubbing Kit
							}),
							i(59697),	-- Keenstone Helm
							i(59696),	-- Gloves of Transcription
							i(59698),	-- Scribe's Quill
						},
					}),
					q(27717, {	-- Piece of the Past (H)
						sourceQuest = 25958,	-- Looking Forward
						qs = 62282,	-- Ancient Elven Etching (H) (QS!)
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Crude Rubbing Kit
								provider = { "i", 55966 },	-- Crude Rubbing Kit
							}),
							i(59694),	-- Keenstone Helm
							i(59693),	-- Gloves of Transcription
							i(59695),	-- Scribe's Quill
						},
					}),
					q(25751, {	-- Properly Inspired (A)
						sourceQuest = 25747,	-- Looking Forward
						qg = 40639,	-- Engineer Hexascrub
						coord = { 32.9, 69.2, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/8 Bloated Kelp Bulb
								providers = {
									{ "i", 55965 },	-- Bloated Kelp Bulb
									{ "o", 203209 },	-- Bloated Kelp Bulb
								},
							}),
						},
					}),
					q(25962, {	-- Properly Inspired (H)
						sourceQuest = 25958,	-- Looking Forward
						qg = 40918,	-- Fiasco Sizzlegrin
						coord = { 39.4, 54.6, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/8 Bloated Kelp Bulb
								providers = {
									{ "i", 55965 },	-- Bloated Kelp Bulb
									{ "o", 203209 },	-- Bloated Kelp Bulb
								},
							}),
						},
					}),
					q(25619, {	-- Reoccupation (this shows up on the map after "Back in One Piece" but isn't actually available yet)
						description = MUST_BE_ON_VISIONS_OF_THE_PAST_THE_EAF3E_DESCRIPTION,
						sourceQuests = {
							27393,	-- The Call of the Blade (A)
							27394,	-- The Call of the Blade (H)
						},
						qg = 40978,	-- Fathom-Stalker Azjentus
						coord = { 40.4, 75.3, VASHJIR_SHIMMERING_EXPANSE },
						groups = {
							objective(1, {	-- 0/10 Kvaldir defenders
								providers = {
									{ "n", 39602},	-- Kvaldir Marauder
									{ "n", 41107},	-- Kvaldir Deepwalker
								},
							}),
						},
					}),
					q(25221, {	-- Rundown
						sourceQuest = 25164,	-- Backed Into a Corner
						qg = 39877,	-- Toshe Chaosrender
						coord = { 55.5, 12.5, VASHJIR_SHIMMERING_EXPANSE },
						groups = {
							objective(1, {	-- 0/20 Fleeing Zin'jatar Fathom-Stalker slain
								provider = { "n", 40174 },	-- Fleeing Zin'jatar Fathom-Stalker
							}),
						},
					}),
					q(25861, {	-- Setting An Example
						sourceQuest = 25858,	-- By Her Lady's Word
						qg = 41457,	-- Executioner Verathress
						coord = { 57.1, 85.1, VASHJIR_SHIMMERING_EXPANSE },
						groups = {
							objective(1, {	-- 0/1 Kvaldir High-Shaman brought to the executioner
								provider = { "n", 41457 },	-- Executioner Verathress
								coord = { 57.0, 85.2, VASHJIR_SHIMMERING_EXPANSE },
							}),
						},
					}),
					q(25593, {	-- Shelled Salvation
						sourceQuest = 25996,	-- Waking the Beast
						qg = 40916,	-- Captain Vilethorn
						coord = { 51.1, 62.9, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/8 Shell Survivors rescued
								provider = { "n", 39729 },	-- Nespirah Survivor
								coord = { 53.8, 67.0, VASHJIR_SHIMMERING_EXPANSE },
							}),
							objective(2, {	-- 0/8 Spiralung
								provider = { "i", 55141 },	-- Spiralung
							}),
						},
					}),
					q(25222, {	-- Silver Tide Hollow
						sourceQuest = 25221,	-- Rundown
						qg = 39877,	-- Toshe Chaosrender
						coord = { 53.2, 33.1, VASHJIR_SHIMMERING_EXPANSE },
					}),
					q(25907, {	-- Slave Labor
						sourceQuest = 25900,	-- Making Contact
						qg = 41531,	-- Earthmender Duarn
						coord = { 51.6, 52.2, VASHJIR_SHIMMERING_EXPANSE },
						groups = {
							objective(1, {	-- 0/8 Pearl Miners rescued
								provider = { "i", 56178 },	-- Duarn's Rope
							}),
						},
					}),
					q(25220, {	-- Slippery Threat
						sourceQuest = 25222,	-- Silver Tide Hollow
						qg = 39878,	-- Caretaker Movra
						coord = { 49.1, 41.9, VASHJIR_SHIMMERING_EXPANSE },
						groups = {
							objective(1, {	-- 0/12 Spiketooth Eel slain
								providers = {
									{ "n", 40200},	-- Spiketooth Eel
									{ "n", 40237},	-- Spiketooth Eel
								},
							}),
						},
					}),
					q(25595, {	-- Something Edible
						sourceQuest = 25996,	-- Waking the Beast
						qg = 40919,	-- Wavespeaker Tulra
						coord = { 51.6, 62.7, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/8 Snapjaw Grouper Meat
								provider = { "i", 55140 },	-- Snapjaw Grouper Meat
								cr = 40912,	-- Snapjaw Grouper
							}),
							i(59724),	-- Grouper-Skin Chestwrap
							i(59723),	-- Meiofauna Wristguards
							i(59725),	-- Filet Knife
						},
					}),
					q(25908, {	-- Stick it to Them
						sourceQuest = 25900,	-- Making Contact
						qg = 41531,	-- Earthmender Duarn
						coord = { 51.6, 52.2, VASHJIR_SHIMMERING_EXPANSE },
						groups = {
							objective(1, {	-- 0/7 Idra'kess Sentinel slain
								provider = { "n", 41466 },	-- Idra'kess Sentinel
							}),
							objective(2, {	-- 0/7 Idra'kess Enchantress slain
								provider = { "n", 41467 },	-- Idra'kess Enchantress
							}),
							i(59748),	-- Kilt of Shamanic Dreams
							i(59747),	-- Polychaete Footguards
							i(59749),	-- Stolen Idra'kess Drape
						},
					}),
					q(25920, {	-- Still Valuable (A)
						sourceQuest = 25917,	-- We Are Not Alone
						qg = 41802,	-- Wavespeaker Valoren
						coord = { 62.5, 49.9, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/5 Mysterious Pearl
								provider = { "i", 56194 },	-- Mysterious Pearl
								crs = {
									41607,	-- Idra'kess Warlord
									41608,	-- Idra'kess Prophet
								},
							}),
						},
					}),
					q(25994, {	-- Still Valuable (H)
						sourceQuest = 25991,	-- We Are Not Alone
						qg = 41813,	-- Wavespeaker Tulra
						coord = { 60.2, 63.8, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/5 Mysterious Pearl
								provider = { "i", 56194 },	-- Mysterious Pearl
								crs = {
									41607,	-- Idra'kess Warlord
									41608,	-- Idra'kess Prophet
								},
							}),
						},
					}),
					q(25862, {	-- Stolen Property
						sourceQuest = 25858,	-- By Her Lady's Word
						qg = 41476,	-- Naz'jar Honor Guard
						coord = { 46.3, 78.5, VASHJIR_SHIMMERING_EXPANSE },
					}),
					q(25752, {	-- Swift Action (A)
						sourceQuests = {
							25748,	-- Clear Goals
							25749,	-- Not Entirely Unprepared
							25751,	-- Properly Inspired
						},
						qg = 40643,	-- Admiral Dvorek
						coord = { 49.1, 56.9, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Speak to Engineer Hexascrub
								provider = { "n", 40639 },	-- Engineer Hexascrub
							}),
							objective(2, {	-- 0/100 Azsh'ir Soldier slain
								provider = { "n", 41249 },	-- Azsh'ir Soldier
							}),
							objective(3, {	-- 0/20 Azsh'ir Wave Screamer slain
								provider = { "n", 41250 },	-- Azsh'ir Wave Screamer
							}),
							objective(4, {	-- 0/12 Azsh'ir Archaean slain
								provider = { "n", 42549 },	-- Azsh'ir Archaean
							}),
							i(59663),	-- Tiger Shark Belt
							i(59662),	-- Atoll Treaders
							i(59664),	-- Pelagic Prism
						},
					}),
					q(25963, {	-- Swift Action (H)
						sourceQuests = {
							25959,	-- Clear Goals
							25960,	-- Not Entirely Unprepared
							25962,	-- Properly Inspired
						},
						qg = 40916,	-- Captain Vilethorn
						coord = { 39.7, 53.9, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Speak to Fiasco Sizzlegrin
								provider = { "n", 40918 },	-- Fiasco Sizzlegrin
							}),
							objective(2, {	-- 0/100 Azsh'ir Soldier slain
								provider = { "n", 41249 },	-- Azsh'ir Soldier
							}),
							objective(3, {	-- 0/20 Azsh'ir Wave Screamer slain
								provider = { "n", 41250 },	-- Azsh'ir Wave Screamer
							}),
							objective(4, {	-- 0/12 Azsh'ir Archaean slain
								provider = { "n", 42549 },	-- Azsh'ir Archaean
							}),
							i(59660),	-- Tiger Shark Belt
							i(59659),	-- Atoll Treaders
							i(59661),	-- Pelagic Prism
						},
					}),
					q(25580, {	-- Swift Approach (A)
						sourceQuest = 25540,	-- Bellies Await
						qg = 40642,	-- Captain Taylor
						coord = { 49.1, 56.9, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/8 Azsh'ir Monitor destroyed
								provider = { "n", 40877 },	-- Azsh'ir Monitor
							}),
							i(59721),	-- Gulper Eel Sandals
							i(59720),	-- Chestguard of Alarming Dreams
							i(59722),	-- Cowry-Shell Pendant
						},
					}),
					q(25953, {	-- Swift Approach (H)
						sourceQuests = {
							25595,	-- Something Edible
							25593,	-- Shelled Salvation
						},
						qg = 40917,	-- Legionnaire Nazgrim
						coord = { 51.2, 63.0, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/8 Azsh'ir Monitor destroyed
								provider = { "n", 40877 },	-- Azsh'ir Monitor
							}),
							i(59718),	-- Gulper Eel Sandals
							i(59717),	-- Chestguard of Alarming Dreams
							i(59719),	-- Cowry-Shell Pendant
						},
					}),
					q(27393, {	-- The Call of the Blade (A)
						sourceQuests = {
							25582,	-- A Better Vantage (probably required)
							25579,	-- Caught Off-Guard (probably required)
							25580,	-- Swift Approach (definitely required)
						},
						qg = 39881,	-- Wavespeaker Valoren
						coord = { 49.5, 57.5, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
						isBreadcrumb = true,
					}),
					q(27394, {	-- The Call of the Blade (H)
						sourceQuests = {
							25955,	-- A Better Vantage
							25952,	-- Caught Off-Guard
							25953,	-- Swift Approach (definitely required)
						},
						qg = 40919,	-- Wavespeaker Tulra
						coord = { 51.6, 62.7, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
						isBreadcrumb = true,
					}),
					q(26191, {	-- The Culmination of Our Efforts
						sourceQuests = {
							25863,	-- Chosen Burden
							25859,	-- No Trespass Forgiven
							25861,	-- Setting An Example
						},
						qg = 42076,	-- Lady Naz'jar
						coord = { 46.4, 79.0, VASHJIR_SHIMMERING_EXPANSE },
					}),
					q(25216, {	-- The Great Sambino
						sourceQuest = 25222,	-- Silver Tide Hollow
						qg = 39876,	-- Felora Firewreath
						coord = { 49.3, 42.7, VASHJIR_SHIMMERING_EXPANSE },
					}),
					q(25334, {	-- The Looming Threat
						sourceQuest = 25471,	-- Across the Great Divide
						qg = 39226,	-- Farseer Gadra
						coord = { 55.9, 13.6, VASHJIR_SHIMMERING_EXPANSE },
					}),
					q(25620, {	-- The Revered Lady
						sourceQuest = 25619,	-- Reoccupation
						qg = 40978,	-- Fathom-Stalker Azjentus
						coord = { 40.5, 75.2, VASHJIR_SHIMMERING_EXPANSE },
					}),
					q(25637, {	-- To the Fathom-Lord's Call
						sourceQuest = 25620,	-- The Revered Lady
						qg = 40640,	-- Lady Naz'jar
						coord = { 39.4, 58.9, VASHJIR_SHIMMERING_EXPANSE },
						groups = {
							objective(1, {	-- 0/16 Kvaldir invaders on the terrace slain
								providers = {
									{ "n", 41108},	-- Kvaldir Plunderer
									{ "n", 41102},	-- Kvaldir Pillager
									{ "n", 41106},	-- Kvaldir Wasteroamer
								},
							}),
						},
					}),
					q(25359, {	-- Toshe's Vengeance
						sourceQuest = 25456,	-- Back in One Piece (TODO:  does this require any other quest from Silver Tide Hollow?)
						qg = 39876,	-- Felora Firewreath
						coord = { 49.5, 42.3, VASHJIR_SHIMMERING_EXPANSE },
						isBreadcrumb = true,
					}),
					q(25217, {	-- Totem Modification
						sourceQuest = 25218,	-- Undersea Inflation
						qg = 39882,	-- The Great Sambino
						coord = { 41.3, 34.2, VASHJIR_SHIMMERING_EXPANSE },
						groups = {
							objective(2, {	-- 0/1 Sambino's Modified Stoneskin Totem
								provider = { "i", 54217 },	-- Sambino's Modified Stoneskin Totem
							}),
							objective(3, {	-- 0/1 Sambino's Modified Strength of Earth Totem
								provider = { "i", 54216 },	-- Sambino's Modified Strength of Earth Totem
							}),
							objective(4, {	-- 0/1 Sambino's Modified Stoneclaw Totem
								provider = { "i", 54214 },	-- Sambino's Modified Stoneclaw Totem
							}),
							objective(5, {	-- 0/1 Sambino's Modified Earthbind Totem
								provider = { "i", 53052 },	-- Sambino's Modified Earthbind Totem
							}),
							i(59756),	-- Drill-Guide Belt
							i(59758),	-- Rockbite Slicer
							i(59757),	-- Sambino's Old Hammer
						},
					}),
					q(25218, {	-- Undersea Inflation
						sourceQuest = 25216,	-- The Great Sambino
						qg = 39882,	-- The Great Sambino
						coord = { 41.3, 34.2, VASHJIR_SHIMMERING_EXPANSE },
						qi = 54608,	-- Sambino's Air Balloon (PQI!)
						groups = {
							objective(1, {	-- 0/1 Fill Sambino's Air Balloon
								provider = { "n", 40399 },	-- Sambino's Air Balloon
							}),
							objective(2, {	-- 0/1 Sambino's Air Valve
								providers = {
									{ "i", 54611 },	-- Sambino's Air Valve
									{ "o", 202896 },	-- Sambino's Air Valve
								},
								coord = { 45.3, 39.8, VASHJIR_SHIMMERING_EXPANSE },
								cr = 39418,	-- Green Sand Crab
							}),
						},
					}),
					q(25897, {	-- Unfurling Plan (A)
						sourceQuest = 25893,	-- Desperate Plan
						qg = 41535,	-- Engineer Hexascrub
						coord = { 56.9, 80.4, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/8 Coil of Kvaldir Rope
								provider = { "i", 56183 },	-- Coil of Kvaldir Rope
								crs = {
									41569,	-- Kvaldir Fleshcarver
									41606,	-- Kvaldir Seahorror
								},
							}),
						},
					}),
					q(25971, {	-- Unfurling Plan (H)
						sourceQuest = 25968,	-- Desperate Plan
						qg = 41770,	-- Fiasco Sizzlegrin
						coord = { 50.3, 78.9, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/8 Coil of Kvaldir Rope
								provider = { "i", 56183 },	-- Coil of Kvaldir Rope
								crs = {
									41569,	-- Kvaldir Fleshcarver
									41606,	-- Kvaldir Seahorror
								},
							}),
						},
					}),
					q(25583, {	-- Upon the Scene of Battle (A)
						sourceQuests = {
							25540,	-- Bellies Await
							27393,	-- The Call of the Blade (breadcrumb)
						},
						provider = { "o", 203140 },	-- Broken Prong
						coord = { 40.4, 75.4, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
						qi = 59358,	-- Broken Shard (PQI!)
					}),
					q(25956, {	-- Upon the Scene of Battle (H)
						sourceQuests = {
							25595,	-- Something Edible
							27394,	-- The Call of the Blade (breadcrumb)
						},
						provider = { "o", 203140 },	-- Broken Prong
						coord = { 40.4, 75.4, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
						qi = 59358,	-- Broken Shard (PQI!)
					}),
					q(25439, {	-- Vengeful Heart
						sourceQuest = 25359,	-- Toshe's Vengeance
						qg = 40221,	-- Toshe Chaosrender
						coord = { 64.0, 42.2, VASHJIR_SHIMMERING_EXPANSE },
						groups = {
							objective(1, {	-- 0/10 Zin'jatar Ravager slain
								provider = { "n", 40275 },	-- Zin'jatar Ravager
							}),
						},
					}),
					q(25626, {	-- Visions of the Past: Rise from the Deep (A)
						sourceQuest = 25911,	-- Welcome News
						qg = 39881,	-- Wavespeaker Valoren
						coord = { 49.4, 57.5, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
						groups = {
							i(59671),	-- Pearlescent Spaulders
							i(59670),	-- Volaren's Handguards
							i(59672),	-- Quel'Dormir Signet Ring
							i(59669),	-- Emerald Dragonet Choker
						},
					}),
					q(26135, {	-- Visions of the Past: Rise from the Deep (H)
						sourceQuest = 25973,	-- Welcome News
						qg = 40919,	-- Wavespeaker Tulra
						coord = { 51.6, 62.7, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
						groups = {
							i(59667),	-- Pearlescent Spaulders
							i(59666),	-- Volaren's Handguards
							i(59668),	-- Quel'Dormir Signet Ring
						},
					}),
					q(25760, {	-- Visions of the Past: Invasion of Vashj'ir (A)
						sourceQuest = 25583,	-- Upon the Scene of Battle
						qg = 39881,	-- Wavespeaker Valoren
						coord = { 49.4, 57.4, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Attune With the Broken Blade's Owner
								provider = { "i", 55171 },	-- Blade of the Naz'jar Battlemaiden
							}),
							i(59709),	-- Wound-Binding Girdle
							i(59708),	-- Chestguard of the Naz'jar
							i(59710),	-- Wavespeaker's Focus
						},
					}),
					q(25957, {	-- Visions of the Past: Invasion of Vashj'ir (H)
						sourceQuest = 25956,	-- Upon the Scene of Battle
						qg = 40919,	-- Wavespeaker Tulra
						coord = { 51.6, 62.7, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Attune With the Broken Blade's Owner
								provider = { "i", 55171 },	-- Blade of the Naz'jar Battlemaiden
							}),
							i(59706),	-- Wound-Binding Girdle
							i(59705),	-- Chestguard of the Naz'jar
							i(59707),	-- Wavespeaker's Focus
						},
					}),
					q(25755, {	-- Visions of the Past: The Slaughter of Biel'aran Ridge (A)
						sourceQuests = {
							25753,	-- Fallen But Not Forgotten
							25754,	-- Gauging Success
						},
						qg = 39881,	-- Wavespeaker Valoren
						coord = { 39.2, 78.6, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Witness the Continuing Story of the Battlemaiden
								provider = { "i", 55171 },	-- Blade of the Naz'jar Battlemaiden
							}),
							i(59691),	-- Battlemaiden's Vision
							i(59690),	-- Grips of the Kvaldir
							i(59689),	-- Kvaldir Battle Standard
							i(59692),	-- Ancient Beth'moran Cloak
						},
					}),
					q(25966, {	-- Visions of the Past: The Slaughter of Biel'aran Ridge (H)
						sourceQuests = {
							25964,	-- Fallen But Not Forgotten
							25965,	-- Gauging Success
						},
						qg = 40919,	-- Wavespeaker Tulra
						coord = { 39.1, 78.6, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Witness the Continuing Story of the Battlemaiden
								provider = { "i", 55171 },	-- Blade of the Naz'jar Battlemaiden
							}),
							i(59687),	-- Battlemaiden's Vision
							i(59686),	-- Grips of the Kvaldir
							i(59685),	-- Kvaldir Battle Standard
							i(59688),	-- Ancient Beth'moran Cloak
						},
					}),
					q(25441, {	-- Vortex
						qg = 40221,	-- Toshe Chaosrender
						coord = { 64.0, 42.2, VASHJIR_SHIMMERING_EXPANSE },
						groups = {
							objective(1, {	-- 0/30 Swarming Serpents trapped
								provider = { "i", 54785 },	-- Globes of Tumultuous Water
								cr = 40280,	-- Swarming Serpent
							}),
						},
					}),
					q(25922, {	-- Waking the Beast (A)
						sourceQuest = 25921,	-- Overseer Idra'kess
						qg = 41531,	-- Earthmender Duarn
						coord = { 51.6, 52.2, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Listen as Duarn speaks to Nespirah
								provider = { "n", 41531 },	-- Earthmender Duarn <The Earthen Ring>
								coord = { 51.6, 52.2, VASHJIR_SHIMMERING_EXPANSE },
							}),
							objective(2, {	-- 0/1 Escape on Erunak's Seahorse
								provider = { "n", 41776 },	-- Swiftfin Seahorse
								coord = { 50.2, 55.4, VASHJIR_SHIMMERING_EXPANSE },
							}),
						},
					}),
					q(25996, {	-- Waking the Beast (H)
						sourceQuest = 25995,	-- Overseer Idra'kess
						qg = 41531,	-- Earthmender Duarn
						coord = { 51.6, 52.2, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Listen as Duarn speaks to Nespirah
								provider = { "n", 41531 },	-- Earthmender Duarn <The Earthen Ring>
								coord = { 51.6, 52.2, VASHJIR_SHIMMERING_EXPANSE },
							}),
							objective(2, {	-- 0/1 Escape on Erunak's Seahorse
								provider = { "n", 41776 },	-- Swiftfin Seahorse
								coord = { 50.2, 55.4, VASHJIR_SHIMMERING_EXPANSE },
							}),
						},
					}),
					q(27443, {	-- The War Has Many Fronts (A)
						sourceQuest = 26005,	-- A Breath of Fresh Air
						qg = 45462,	-- Toshe Chaosrender
						coord = { 57.2, 75.5, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
						isBreadcrumb = true,
					}),
					q(27442, {	-- The War Has Many Fronts (H)
						sourceQuest = 26006,	-- A Breath of Fresh Air
						qg = 45460,	-- Earthmender Duarn
						coord = { 64.4, 68.6, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
						isBreadcrumb = true,
					}),
					q(25917, {	-- We Are Not Alone (A)
						sourceQuest = 25916,	-- Breaking Through
						qg = 41531,	-- Earthmender Duarn
						coord = { 51.6, 52.2, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
					}),
					q(25991, {	-- We Are Not Alone (H)
						sourceQuest = 25990,	-- Breaking Through
						qg = 41531,	-- Earthmender Duarn
						coord = { 51.6, 52.2, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
					}),
					q(25911, {	-- Welcome News (A)
						sourceQuest = 25898,	-- Honor and Privilege
						qg = 40645,	-- Jorlan Trueblade
						coord = { 56.5, 80.2, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
						groups = {
							i(59678),	-- Robes of the Watery Savior
							i(59677),	-- Harp Shell Wristguards
							i(59676),	-- True Beacon Shoulderplates
						},
					}),
					q(25973, {	-- Welcome News (H)
						sourceQuest = 25972,	-- Honor and Privilege
						qg = 40921,	-- Blood Guard Toldrek
						coord = { 50.4, 79.0, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
						groups = {
							i(59675),	-- Robes of the Watery Savior
							i(59674),	-- Harp Shell Wristguards
							i(59673),	-- True Beacon Shoulderplates
						},
					}),
				}),
				n(RARES, {
					n(50052, {	-- Burgy Blackheart
						coord = { 57.0, 69.6, VASHJIR_SHIMMERING_EXPANSE },
						groups = {
							i(65665, {	-- Burgy Blackheart's Handsome Hat
								timeline = { REMOVED_7_0_3 },
							}),
							i(134022, {	-- Burgy Blackheart's Handsome Hat (TOY!)
								timeline = { ADDED_7_0_3 },
							}),
						},
					}),
					n(51071, {	-- Captain Florence: Does not drop collectible loot.
						coord = { 55.2, 73.8, VASHJIR_SHIMMERING_EXPANSE },
						races = HORDE_ONLY,
					}),
					n(51079, {	-- Captain Foulwind: Does not drop collectible loot.
						coord = { 66.8, 69.6, VASHJIR_SHIMMERING_EXPANSE },
						races = ALLIANCE_ONLY,
					}),
				}),
				-- #if AFTER 9.2.5
				n(SPECIAL, {
					o(373438, {	-- Coilclutch Vine
						coord = { 34.7, 75.0, VASHJIR_SHIMMERING_EXPANSE },
						cost = { { "i", 187662, 1 } },	-- Strange Goop
						timeline = { ADDED_9_2_5 },
						groups = { i(187916) },	-- Coilclutch Vine
					}),
				}),
				-- #endif
				n(VENDORS, {
					n(50324, {	-- Provisioner Arok <Earthen Ring Quartermaster>
						coord = { 49.1, 42.1, VASHJIR_SHIMMERING_EXPANSE },
						groups = bubbleDownClassicRep(FACTION_THE_EARTHEN_RING, {
							{	-- Neutral
							},
							{	-- Friendly
								i(65905),	-- Tabard of the Earthen Ring
							},
							{	-- Honored
								i(62356),	-- Helm of Temperance
								i(62354),	-- Pendant of Elemental Balance
								i(62353),	-- Mantle of Moss
								i(62355),	-- Stone-Wrapped Greaves
							},
							{	-- Revered
								i(62357),	-- Cloak of Ancient Wisdom
								i(62361),	-- Softwind Cape
								i(62359),	-- Peacemaker's Breastplate
								i(62358),	-- Leggings of Clutching Roots
								i(62366, {	-- Arcanum of the Earthen Ring
									description = [[~L.THIS_VERSION_IS_ONLY_VISIBLE_ON_THE_VENDOR_DESCRIPTION]],
									timeline = { REMOVED_5_0_4 },
									filterID = CONSUMABLES,
								}),
								i(68764, {	-- Arcanum of the Earthen Ring
									timeline = { REMOVED_5_0_4 },
									filterID = CONSUMABLES,
								}),
							},
							{	-- Exalted
								i(62364),	-- Flamebloom Gloves
								i(62365),	-- World Keeper's Gauntlets
								i(62363),	-- Earthmender's Boots
								i(62362),	-- Signet of the Elder Council
							},
						}),
					}),
				}),
				n(ZONE_DROPS, {
					i(62281, {	-- Ancient Elven Etching (A)
						races = ALLIANCE_ONLY,
						crs = {
							41227,	-- Azsh'ir Infantry
							39638,	-- Azsh'ir Patroller
						},
					}),
					i(62282, {	-- Ancient Elven Etching (H)
						races = HORDE_ONLY,
						crs = {
							41227,	-- Azsh'ir Infantry
							39638,	-- Azsh'ir Patroller
						},
					}),
				}),
			},
		}),
		n(ZONE_DROPS, {
			maps = {
				VASHJIR_ABYSSAL_DEPTHS,
				VASHJIR_KELPTHAR_FOREST,
				VASHJIR_SHIMMERING_EXPANSE,
			},
			groups = {
				i(65649),	-- Technique: Origami Slime
			},
		}),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.CATA, {
	m(EASTERN_KINGDOMS, {
		m(VASHJIR, {
			n(QUESTS, {
				q(26119),	-- Vashj'ir - FLAG - Claim Our Stake Launched
			}),
		}),
	}),
}));
