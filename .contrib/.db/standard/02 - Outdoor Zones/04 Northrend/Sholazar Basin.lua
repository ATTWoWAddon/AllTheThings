---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local FOUND_AROUND_THE_CENTRAL_BASIN_DESCRIPTION = createLocalizationString({
	readable = "Found around the central basin.",
	constant = "FOUND_AROUND_THE_CENTRAL_BASIN_DESCRIPTION",
	export = true,
	text = {
		en = "Found around the central basin.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可在中央盆地周围找到。",
		-- TODO: tw = "",
	},
});
local FOUND_ALL_AROUND_THE_SAVAGE_THICKET_BUT_THEY_DESCRIPTION = createLocalizationString({
	readable = "Found all around the Savage Thicket, but they seem to be on an undisclosed timer. This...",
	constant = "FOUND_ALL_AROUND_THE_SAVAGE_THICKET_BUT_THEY_DESCRIPTION",
	export = true,
	text = {
		en = "Found all around the Savage Thicket, but they seem to be on an undisclosed timer. This pet is a strong PvE Dragonkin.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可在蛮荒灌丛周围到处找到，但它们的刷新时间似乎没有公开。这只宠物是一只强力的、适合玩家对战环境的龙类宠物。",
		-- TODO: tw = "",
	},
});
local FOUND_AROUND_THE_SUNTOUCHED_PILLAR_DESCRIPTION = createLocalizationString({
	readable = "Found around The Suntouched Pillar.",
	constant = "FOUND_AROUND_THE_SUNTOUCHED_PILLAR_DESCRIPTION",
	export = true,
	text = {
		en = "Found around The Suntouched Pillar.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可在阳光之柱周围找到。",
		-- TODO: tw = "",
	},
});
local IN_THE_BATTLE_WITH_ARTRUIS_DURING_THE_QUEST_DESCRIPTION = createLocalizationString({
	readable = "In the battle with Artruis during the quest A Hero's Burden, the NPC left alive determi...",
	constant = "IN_THE_BATTLE_WITH_ARTRUIS_DURING_THE_QUEST_DESCRIPTION",
	export = true,
	text = {
		en = "In the battle with Artruis during the quest |cFFefc400A Hero's Burden|r, the NPC left alive determines which faction you are aligned with.\n\nZepik alive: Allied with Frenzyheart\n\nJaloot alive: Allied with Oracles\n\nYou can repeat this quest as often as you like to switch from one faction to the other.\n\nWARNING: Switching factions will reduce your existing reputation to HONORED.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在任务|cFFefc400英雄的负担|r中与阿尔图斯战斗时，战斗结束后哪个非玩家角色存活将决定你与哪个阵营结盟。\n\n泽皮克存活：与狂心氏族结盟\n\n贾卢特存活：与神谕者结盟\n\n你可以任意重复此任务，以从一个阵营切换到另一个阵营。\n\n警告：转换阵营会将你现有的声望降至尊敬。",
		-- TODO: tw = "",
	},
});
local AVAILABLE_AFTER_YOU_KILL_PITCH_DESCRIPTION = createLocalizationString({
	readable = "Available after you kill Pitch.",
	constant = "AVAILABLE_AFTER_YOU_KILL_PITCH_DESCRIPTION",
	export = true,
	text = {
		en = "Available after you kill |cFFFFD700Pitch|r.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "击杀|cFFFFD700皮奇|r后即可接取。",
		-- TODO: tw = "",
	},
});
local IF_YOURE_TRYING_TO_COLLECT_LOQUENAHAKS_PELT_BRING_DESCRIPTION = createLocalizationString({
	readable = "If you're trying to collect Loque'Nahak's Pelt, bring a skinner!",
	constant = "IF_YOURE_TRYING_TO_COLLECT_LOQUENAHAKS_PELT_BRING_DESCRIPTION",
	export = true,
	text = {
		en = "If you're trying to collect Loque'Nahak's Pelt, bring a skinner!",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果你想收集洛卡纳哈的皮毛，记得带上一位剥皮师！",
		-- TODO: tw = "",
	},
});

ExportDB.OnTooltipDB.ForFrenzyheart = [[~function(t, tooltipInfo)
	local reputation = t.reputation;
	if reputation < 0 then
		local champion = t.champion;
		if not champion then
			champion = _.SearchForField("questID", 12582)[1];
			t.champion = champion;
		end
		_.Modules.FactionData.AddQuestTooltip(tooltipInfo, "Complete %s", champion);
	elseif reputation < 42000 then
		tooltipInfo[#tooltipInfo+1] = { left = "Daily Quests:" }
		local chicken = t.chicken;
		if not chicken then
			chicken = _.SearchForField("questID", 12702)[1];
			t.chicken = chicken;
		end
		local chickenRep = _.Modules.FactionData.AddQuestTooltipWithReputation(tooltipInfo, " %s", chicken, 250);

		local rejek = t.rejek;
		if not rejek then
			rejek = {};
			for i,questID in ipairs({ 12758, 12734, 12741, 12732 }) do
				for j,quest in ipairs(_.SearchForField("questID", questID)) do
					if quest.questID == questID then
						rejek[#rejek+1] = quest
					end
				end
			end
			t.rejek = rejek;
		end
		local AddQuestsWithReputation = _.Modules.FactionData.AddQuestsTooltipWithReputation;
		local rejekRep = AddQuestsWithReputation(tooltipInfo, "Complete 1 of 4 quests offered by Rejek:", rejek, 250);

		local vekgar = t.vekgar;
		if not vekgar then
			vekgar = {};
			for i,questID in ipairs({ 12703, 12760, 12759 }) do
				for j,quest in ipairs(_.SearchForField("questID", questID)) do
					if quest.questID == questID then
						vekgar[#vekgar+1] = quest
					end
				end
			end
			t.vekgar = vekgar;
		end
		local vekgarRep = AddQuestsWithReputation(tooltipInfo, "Complete 1 of 3 quests offered by Vekgar:", vekgar, 350);
		_.Modules.FactionData.AddReputationTooltipInfo(tooltipInfo, reputation, "Complete Dailies Everyday", chickenRep + rejekRep + vekgarRep, 42000);
	end
end]];
ExportDB.OnTooltipDB.ForOracles = [[~function(t, tooltipInfo)
	local reputation = t.reputation;
	if reputation < 0 then
		local hand = t.hand;
		if not hand then
			hand = _.SearchForField("questID", 12689)[1];
			t.hand = hand;
		end
		_.Modules.FactionData.AddQuestTooltip(tooltipInfo, "Complete %s", hand);
	elseif reputation < 42000 then
		tooltipInfo[#tooltipInfo+1] = { left = "Daily Quests:" }
		local appeasing = t.appeasing;
		if not appeasing then
			appeasing = _.SearchForField("questID", 12704)[1];
			t.appeasing = appeasing;
		end
		local appeasingRep = _.Modules.FactionData.AddQuestTooltipWithReputation(tooltipInfo, " %s", appeasing, 250);

		local soodow = t.soodow;
		if not soodow then
			soodow = {};
			for i,questID in ipairs({ 12761, 12762, 12705 }) do
				for j,quest in ipairs(_.SearchForField("questID", questID)) do
					if quest.questID == questID then
						soodow[#soodow+1] = quest
					end
				end
			end
			t.soodow = soodow;
		end
		local AddQuestsWithReputation = _.Modules.FactionData.AddQuestsTooltipWithReputation;
		local soodowRep = AddQuestsWithReputation(tooltipInfo, "Complete 1 of 3 quests offered by Oracle Soo-dow:", soodow, 350);

		local soonee = t.soonee;
		if not soonee then
			soonee = {};
			for i,questID in ipairs({ 12735, 12737, 12736, 12726 }) do
				for j,quest in ipairs(_.SearchForField("questID", questID)) do
					if quest.questID == questID then
						soonee[#soonee+1] = quest
					end
				end
			end
			t.soonee = soonee;
		end
		local sooneeRep = AddQuestsWithReputation(tooltipInfo, "Complete 1 of 4 quests offered by Oracle Soo-nee:", soonee, 250);
		_.Modules.FactionData.AddReputationTooltipInfo(tooltipInfo, reputation, "Complete Dailies Everyday", appeasingRep + soodowRep + sooneeRep, 42000);
	end
end]];

maproot(NORTHREND, applyclassicphase(WRATH_PHASE_ONE, {
	m(SHOLAZAR_BASIN, {
		lore = "Sholazar Basin is a lush tropical forest in western Northrend. It owes its warm climate to the pylons around the zone, which are maintained by the Titans and also ward off the Scourge. It is a great zone for gathering max-Northrend level items like herbs and ore. There's also some rare beasts hunters like taming for pets, like Loque'nahak. Players will revisit Hemet Nesingwary and prove their hunting prowess for him, become an unwitting ambassador in a faction war between the Oracles and the Frenzyheart tribes, and learn about the power of the pylons.",
		icon = 236817,
		groups = {
			n(ACHIEVEMENTS, {
				ach(1268),	-- Explore Sholazar Basin
				achWithRep(950, FACTION_FRENZYHEART_TRIBE),	-- Frenzyheart Tribe
				ach(961),	-- Honorary Frenzyheart (automated)
				ach(39, {	-- Into the Basin
					-- #if AFTER 7.3.5
					_doautomation = true,
					-- #else
					sourceQuests = {
						12595,	-- In Search of Bigger Game
						12614,	-- Post-partum Aggression
						12540,	-- Just Following Orders
						12581,	-- A Hero's Burden
						12805,	-- Salvaging Life's Strength
						12546,	-- Reclamation
					},
					-- #endif
				}),
				ach(952),	-- Mercenary of Sholazar (automated)
				ach(962),	-- Savior of the Oracles (automated)
				achWithRep(951, FACTION_THE_ORACLES),	-- The Oracles
			}),
			battlepets({
				sym = {{"select","speciesID",
					387,	-- Snake (PET!)
					379,	-- Squirrel (PET!)
				}},
				groups = {
					pet(649, {	-- Biletoad (PET!)
						description = FOUND_AROUND_THE_CENTRAL_BASIN_DESCRIPTION,
						coord = { 48.0, 63.0, SHOLAZAR_BASIN },
					}),
					pet(1167, {	-- Emerald Proto-Whelp (PET!)
						description = FOUND_ALL_AROUND_THE_SAVAGE_THICKET_BUT_THEY_DESCRIPTION,
						coord = { 46.0, 27.0, SHOLAZAR_BASIN },
						timeline = { ADDED_5_1_0 },
					}),
					pet(532, {	-- Stunted Shardhorn (PET!)
						description = FOUND_AROUND_THE_SUNTOUCHED_PILLAR_DESCRIPTION,
						coord = { 33.0, 53.0, SHOLAZAR_BASIN },
					}),
				},
			}),
			explorationHeader({
				visit_exploration(4385,{coord={38.7,38.5,SHOLAZAR_BASIN}}),	-- Bittertide Lake
				visit_exploration(4393,{coord={55.2,45.0,SHOLAZAR_BASIN}}),	-- Death's Hand Encampment
				exploration(4369),	-- Dorian's Outpost
				visit_exploration(4292,{coord={55.6,68.7,SHOLAZAR_BASIN}}),	-- Frenzyheart Hill
				visit_exploration(10191,{coord={64.5,68.7,SHOLAZAR_BASIN}}),	-- Frenzyheart River
				visit_exploration(10186,{coord={66.5,75.1,SHOLAZAR_BASIN}}),	-- Hardknuckle Clearing
				exploration(4287),	-- Kartak's Hold
				visit_exploration(4383,{coord={49.9,61.5,SHOLAZAR_BASIN}}),	-- Lakeside Landing
				exploration(4306),	-- Mistwhisper Refuge
				visit_exploration(10184,{coord={76.1,50.5,SHOLAZAR_BASIN}}),	-- Mosswalker Village
				exploration(4284),	-- Nesingwary Base Camp
				exploration(4291),	-- Rainspeaker Canopy
				exploration(4386),	-- Rainspeaker Rapids
				exploration(4290),	-- River's Heart
				exploration(4304),	-- Sapphire Hive
				exploration(4288),	-- Sparktouched Haven
				exploration(4308),	-- Spearborn Encampment
				exploration(4391),	-- Swindlegrin's Dig
				exploration(4282),	-- The Avalanche
				visit_exploration(4367,{coord={63.4,47.6,SHOLAZAR_BASIN}}),	-- The Blight Line
				exploration(4368),	-- The Bonefields
				visit_exploration(4286,{coord={26.4,68.5,SHOLAZAR_BASIN}}),	-- The Bones of Nozronn
				exploration(4307),	-- The Glimmering Pillar
				exploration(4296),	-- The Lifeblood Pillar
				exploration(4283),	-- The Lost Lands
				exploration(4483),	-- The Lost Passage
				exploration(4412),	-- The Makers' Overlook
				exploration(4413),	-- The Makers' Perch
				exploration(4400),	-- The Mosslight Pillar
				visit_exploration(4289,{coord={24.6,53.3,SHOLAZAR_BASIN}}),	-- The Path of the Lifewarden
				exploration(4376),	-- The Savage Thicket
				visit_exploration(4285,{coord={20.3,60.8,SHOLAZAR_BASIN}}),	-- The Seabreach Flow
				exploration(4302),	-- The Skyreach Pillar
				exploration(4392),	-- The Stormwright's Shelf
				visit_exploration(10182,{coord={70.7,58.6,SHOLAZAR_BASIN}}),	-- The Sundered Shard
				exploration(4389),	-- The Suntouched Pillar
				exploration(4300),	-- Waygate
				exploration(4293),	-- Wildgrowth Mangal
				visit_exploration(10181,{coord={44.1,57.9,SHOLAZAR_BASIN}}),	-- Wildgrowth Mangal
				visit_exploration(10192,{coord={47.4,72.9,SHOLAZAR_BASIN}}),	-- Wintergrasp River
			}),
			n(FACTIONS, {
				faction(1117, {	-- Sholazar Basin
					description = [[~L.THIS_IS_A_HIDDEN_REPUTATION_IT_MIGHT_NOT_DESCRIPTION]],
					collectible = false,
				}),
				faction(FACTION_FRENZYHEART_TRIBE, {	-- Frenzyheart Tribe
					maxReputation = { FACTION_THE_ORACLES, NEUTRAL },
					OnTooltip = [[_.OnTooltipDB.ForFrenzyheart]],
				}),
				faction(FACTION_THE_ORACLES, {	-- The Oracles
					maxReputation = { FACTION_FRENZYHEART_TRIBE, NEUTRAL },
					OnTooltip = [[_.OnTooltipDB.ForOracles]],
				}),
			}),
			n(FLIGHT_PATHS, {
				fp(309, {	-- Nesingwary Base Camp
					cr = 28037,	-- The Spirit of Gnomeregan <Flight Master>
					coord = { 25.2, 58.4, SHOLAZAR_BASIN },
					sourceQuest = 12522,	-- Need an Engine, Take an Engine
				}),
				fp(308, {	-- River's Heart
					cr = 28574,	-- Marvin Wobblesprocket <Flight Master>
					coord = { 50.0, 61.4, SHOLAZAR_BASIN },
				}),
			}),
			n(QUESTS, {
				-- Frenzyheart Tribe
				q(12758, {	-- A Hero's Headgear
					sourceQuest = 12692,	-- Return of the Lich Hunter
					altQuests = {
						-- 12758,	-- A Hero's Headgear
						12734,	-- Rejek: First Blood
						12741,	-- Strength of the Tempest
						12732,	-- The Heartblood's Strength
					},
					qg = 29043,	-- Rejek
					coord = { 55.7, 69.4, SHOLAZAR_BASIN },
					minReputation = { FACTION_FRENZYHEART_TRIBE, FRIENDLY },
					maxReputation = { FACTION_FRENZYHEART_TRIBE, EXALTED },
					isDaily = true,
					groups = {
						objective(1, {	-- 0/1 Stormwatcher's Head
							providers = {
								{ "i", 39667 },	-- Stormwatcher's Head
								{ "o", 191179 },	-- Stormwatcher's Head
							},
							coords = {
								{ 22.9, 40.7, SHOLAZAR_BASIN },
								{ 23.1, 38.7, SHOLAZAR_BASIN },
								{ 23.1, 39.7, SHOLAZAR_BASIN },
								{ 23.2, 37.6, SHOLAZAR_BASIN },
								{ 25.4, 32.5, SHOLAZAR_BASIN },
								{ 25.8, 33.6, SHOLAZAR_BASIN },
								{ 25.8, 34.6, SHOLAZAR_BASIN },
								{ 26.2, 35.6, SHOLAZAR_BASIN },
								{ 26.8, 33.1, SHOLAZAR_BASIN },
								{ 27.5, 35.6, SHOLAZAR_BASIN },
							},
						}),
						objective(2, {	-- 0/1 Venture Co. Explosives
							provider = { "i", 39651 },	-- Venture Co. Explosives
							crs = {
								28123,	-- Venture Co. Excavator
								28124,	-- Venture Co. Ruffian
							},
						}),
					},
				}),
				q(12702, {	-- Chicken Party!
					sourceQuest = 12692,	-- Return of the Lich Hunter
					qg = 28138,	-- Elder Harkek
					coord = { 55.5, 69.6, SHOLAZAR_BASIN },
					minReputation = { FACTION_FRENZYHEART_TRIBE, FRIENDLY },
					maxReputation = { FACTION_FRENZYHEART_TRIBE, EXALTED },
					isDaily = true,
					qi = 38689,	-- Chicken Net (PQI!)
					groups = {
						objective(1, {	-- 0/12 Captured Chicken
							provider = { "i", 38483 },	-- Captured Chicken
						}),
					},
				}),
				q(12582, {	-- Frenzyheart Champion
					description = IN_THE_BATTLE_WITH_ARTRUIS_DURING_THE_QUEST_DESCRIPTION,
					qg = 28668,	-- Zepik the Gorloc Hunter
					coord = { 72.0, 57.0, SHOLAZAR_BASIN },
					isDaily = true,
				}),
				q(12703, {	-- Kartak's Rampage
					sourceQuest = 12692,	-- Return of the Lich Hunter
					qg = 29146,	-- Vekgar
					coord = { 55.5, 68.6, SHOLAZAR_BASIN },
					minReputation = { FACTION_FRENZYHEART_TRIBE, FRIENDLY },
					maxReputation = { FACTION_FRENZYHEART_TRIBE, EXALTED },
					isDaily = true,
					groups = {
						objective(1, {	-- 0/50 Sparktouched Gorloc slain
							providers = {
								{ "n", 28111 },	-- Sparktouched Warrior
								{ "n", 28112 },	-- Sparktouched Oracle
							},
							coords = {
								{ 32.4, 73.4, SHOLAZAR_BASIN },
								{ 32.6, 76.2, SHOLAZAR_BASIN },
							},
						}),
						objective(2, {	-- 0/1 Oracle Blood
							provider = { "i", 39265 },	-- Oracle Blood
							crs = {
								28111,	-- Sparktouched Warrior
								28112,	-- Sparktouched Oracle
							},
						}),
					},
				}),
				q(12734, {	-- Rejek: First Blood
					sourceQuest = 12692,	-- Return of the Lich Hunter
					altQuests = {
						12758,	-- A Hero's Headgear
						-- 12734,	-- Rejek: First Blood
						12741,	-- Strength of the Tempest
						12732,	-- The Heartblood's Strength
					},
					qg = 29043,	-- Rejek
					coord = { 55.7, 69.4, SHOLAZAR_BASIN },
					minReputation = { FACTION_FRENZYHEART_TRIBE, FRIENDLY },
					maxReputation = { FACTION_FRENZYHEART_TRIBE, EXALTED },
					isDaily = true,
					qi = 39577,	-- Rejek's Blade (PQI!)
				}),
				q(12692, {	-- Return of the Lich Hunter
					sourceQuest = 12582,	-- Frenzyheart Champion
					qg = 28668,	-- Zepik the Gorloc Hunter
					coord = { 71.9, 57.0, SHOLAZAR_BASIN },
				}),
				q(12760, {	-- Secret Strength of the Frenzyheart
					sourceQuest = 12692,	-- Return of the Lich Hunter
					qg = 29146,	-- Vekgar
					coord = { 55.5, 68.6, SHOLAZAR_BASIN },
					minReputation = { FACTION_FRENZYHEART_TRIBE, FRIENDLY },
					maxReputation = { FACTION_FRENZYHEART_TRIBE, EXALTED },
					isDaily = true,
					groups = {
						objective(1, {	-- 0/30 Sparktouched Gorloc
							providers = {
								{ "n", 28111 },	-- Sparktouched Warrior
								{ "n", 28112 },	-- Sparktouched Oracle
							},
							coords = {
								{ 32.4, 73.4, SHOLAZAR_BASIN },
								{ 32.6, 76.2, SHOLAZAR_BASIN },
							},
						}),
					},
				}),
				q(12741, {	-- Strength of the Tempest
					sourceQuest = 12692,	-- Return of the Lich Hunter
					altQuests = {
						12758,	-- A Hero's Headgear
						12734,	-- Rejek: First Blood
						-- 12741,	-- Strength of the Tempest
						12732,	-- The Heartblood's Strength
					},
					qg = 29043,	-- Rejek
					coord = { 55.7, 69.4, SHOLAZAR_BASIN },
					minReputation = { FACTION_FRENZYHEART_TRIBE, FRIENDLY },
					maxReputation = { FACTION_FRENZYHEART_TRIBE, EXALTED },
					isDaily = true,
					groups = {
						objective(1, {	-- 0/1 True Power of the Tempest
							provider = { "i", 39614 },	-- True Power of the Tempest
						}),
						objective(2, {	-- 0/3 Essence of the Monsoon
							provider = { "i", 39616 },	-- Essence of the Monsoon
							crs = {
								28858,	-- Storm Revenant
								28862,	-- Aqueous Spirit
								28877,	-- Stormwatcher
							},
						}),
						objective(3, {	-- 0/3 Essence of the Storm
							provider = { "i", 39643 },	-- Essence of the Storm
							crs = {
								28858,	-- Storm Revenant
								28862,	-- Aqueous Spirit
								28877,	-- Stormwatcher
							},
						}),
					},
				}),
				q(12732, {	-- The Heartblood's Strength
					sourceQuest = 12692,	-- Return of the Lich Hunter
					altQuests = {
						12758,	-- A Hero's Headgear
						12734,	-- Rejek: First Blood
						12741,	-- Strength of the Tempest
						-- 12732,	-- The Heartblood's Strength
					},
					qg = 29043,	-- Rejek
					coord = { 55.7, 69.4, SHOLAZAR_BASIN },
					minReputation = { FACTION_FRENZYHEART_TRIBE, FRIENDLY },
					maxReputation = { FACTION_FRENZYHEART_TRIBE, EXALTED },
					isDaily = true,
					qi = 39574,	-- Rejek's Vial (PQI!)
					groups = {
						objective(1, {	-- 0/1 Suntouched Heartblood
							provider = { "i", 39575 },	-- Suntouched Heartblood
						}),
						objective(2, {	-- 0/1 Matriarch's Heartblood
							provider = { "i", 39573 },	-- Matriarch's Heartblood
							coord = { 59.6, 23.6, SHOLAZAR_BASIN },
							cr = 29044,	-- Goretalon Matriarch
						}),
						objective(3, {	-- 0/1 Suntouched Water
							provider = { "i", 39576 },	-- Suntouched Water
							coord = { 33.8, 52.3, SHOLAZAR_BASIN },
						}),
					},
				}),
				q(12759, {	-- Tools of War
					sourceQuest = 12692,	-- Return of the Lich Hunter
					qg = 29146,	-- Vekgar
					coord = { 55.5, 68.6, SHOLAZAR_BASIN },
					minReputation = { FACTION_FRENZYHEART_TRIBE, FRIENDLY },
					maxReputation = { FACTION_FRENZYHEART_TRIBE, EXALTED },
					isDaily = true,
					groups = {
						objective(1, {	-- 0/50 Sparktouched Gorloc
							providers = {
								{ "n", 28111 },	-- Sparktouched Warrior
								{ "n", 28112 },	-- Sparktouched Oracle
							},
							coords = {
								{ 32.4, 73.4, SHOLAZAR_BASIN },
								{ 32.6, 76.2, SHOLAZAR_BASIN },
							},
						}),
						objective(2, {	-- 0/1 Volatile Trap
							providers = {
								{ "i", 39696 },	-- Volatile Trap
								{ "o", 191210 },	-- Zepik's Trap Stash
							},
							coord = { 23.9, 83.1, SHOLAZAR_BASIN },
						}),
						objective(3, {	-- 0/1 Ensnaring Trap
							providers = {
								{ "i", 39695 },	-- Ensnaring Trap
								{ "o", 191210 },	-- Zepik's Trap Stash
							},
							coord = { 23.9, 83.1, SHOLAZAR_BASIN },
						}),
						objective(4, {	-- 0/1 Spike Bomb
							providers = {
								{ "i", 39697 },	-- Spike Bomb
								{ "o", 191210 },	-- Zepik's Trap Stash
							},
							coord = { 23.9, 83.1, SHOLAZAR_BASIN },
						}),
					},
				}),

				-- The Oracles dailies
				q(12735, {	-- A Cleansing Song
					sourceQuest = 12695,	-- Return of the Friendly Dryskin
					altQuests = {
						-- 12735,	-- A Cleansing Song
						12737,	-- Song of Fecundity
						12736,	-- Song of Reflection
						12726,	-- Song of Wind and Water
					},
					qg = 29006,	-- Oracle Soo-nee
					coord = { 53.3, 56.4, SHOLAZAR_BASIN },
					minReputation = { FACTION_THE_ORACLES, FRIENDLY },
					maxReputation = { FACTION_THE_ORACLES, EXALTED },
					isDaily = true,
					qi = 39572,	-- Chime of Cleansing (PQI!)
					groups = {
						objective(1, {	-- 0/1 Spirit of Atha slain
							provider = { "n", 29033 },	-- Spirit of Atha
							coord = { 39.2, 41.0, SHOLAZAR_BASIN },
						}),
						objective(2, {	-- 0/1 Spirit of Ha-Khalan slain
							provider = { "n", 29018 },	-- Spirit of Ha-Khalan
							coord = { 49.6, 62.2, SHOLAZAR_BASIN },
						}),
						objective(3, {	-- 0/1 Spirit of Koosu slain
							provider = { "n", 29034 },	-- Spirit of Koosu
							coord = { 48.2, 69.4, SHOLAZAR_BASIN },
						}),
					},
				}),
				q(12704, {	-- Appeasing the Great Rain Stone
					sourceQuest = 12695,	-- Return of the Friendly Dryskin
					qg = 28027,	-- High-Oracle Soo-say
					qi = 38622,	-- Lafoo's Bug Bag
					coord = { 54.6, 56.3, SHOLAZAR_BASIN },
					minReputation = { FACTION_THE_ORACLES, FRIENDLY },
					maxReputation = { FACTION_THE_ORACLES, EXALTED },
					isDaily = true,
					groups = {
						objective(1, {	-- 0/6 Shiny Treasures
							providers = {
								{ "i",  38575 },	-- Shiny Treasures
								{ "o", 190560 },	-- Glinting Armor
								{ "o", 190561 },	-- Glowing Gem
								{ "o", 190562 },	-- Polished Platter
								{ "o", 190558 },	-- Shining Crystal
								{ "o", 190563 },	-- Sparkling Treasure
							},
						}),
					},
				}),
				q(12689, {	-- Hand of the Oracles
					description = IN_THE_BATTLE_WITH_ARTRUIS_DURING_THE_QUEST_DESCRIPTION,
					qg = 28667,	-- Jaloot
					coord = { 72.5, 57.5, SHOLAZAR_BASIN },
					isDaily = true,
				}),
				q(12761, {	-- Mastery of the Crystals
					sourceQuest = 12695,	-- Return of the Friendly Dryskin
					qg = 29149,	-- Oracle Soo-dow
					coord = { 54.2, 53.8, SHOLAZAR_BASIN },
					minReputation = { FACTION_THE_ORACLES, FRIENDLY },
					maxReputation = { FACTION_THE_ORACLES, EXALTED },
					isDaily = true,
					groups = {
						objective(1, {	-- 0/50 Frenzyheart Attacker slain
							providers = {
								{ "n",  28078 },	-- Frenzyheart Ravager
								{ "o", 191209 },	-- Sparktouched Crystal Defenses
								{ "i",  39689 },	-- Crystal of the Frozen Grip
								{ "i",  39694 },	-- Crystal of the Violent Storm
								{ "i",  39693 },	-- Crystal of Unstable Energy
							},
						}),
					},
				}),
				q(12762, {	-- Power of the Great Ones
					sourceQuest = 12695,	-- Return of the Friendly Dryskin
					qg = 29149,	-- Oracle Soo-dow
					coord = { 54.2, 53.8, SHOLAZAR_BASIN },
					minReputation = { FACTION_THE_ORACLES, FRIENDLY },
					maxReputation = { FACTION_THE_ORACLES, EXALTED },
					isDaily = true,
					groups = {
						objective(1, {	-- 0/30 Frenzyheart Attacker
							providers = {
								{ "n", 28078 },	-- Frenzyheart Ravager
								{ "n", 28079 },	-- Frenzyheart Hunter
							},
							coords = {
								{ 22.0, 79.4, SHOLAZAR_BASIN },
								{ 25.6, 81.4, SHOLAZAR_BASIN },
							},
						}),
						objective(2, {	-- 0/1 Energized Polished Crystal
							provider = { "i", 39748 },	-- Energized Polished Crystal
						}),
					},
				}),
				q(12695, {	-- Return of the Friendly Dryskin
					sourceQuest = 12689,	-- Hand of the Oracles
					qg = 28667,	-- Jaloot
					coord = { 72.5, 57.5, SHOLAZAR_BASIN },
				}),
				q(12737, {	-- Song of Fecundity
					sourceQuest = 12695,	-- Return of the Friendly Dryskin
					altQuests = {
						12735,	-- A Cleansing Song
						-- 12737,	-- Song of Fecundity
						12736,	-- Song of Reflection
						12726,	-- Song of Wind and Water
					},
					qg = 29006,	-- Oracle Soo-nee
					coord = { 53.3, 56.4, SHOLAZAR_BASIN },
					minReputation = { FACTION_THE_ORACLES, FRIENDLY },
					maxReputation = { FACTION_THE_ORACLES, EXALTED },
					isDaily = true,
					groups = {
						objective(1, {	-- 0/8 Song of Fedundity played
							providers = {
								{ "i",  39599 },	-- Horn of Fecundity
								{ "o", 191136 },	-- Soaked Fertile Dirt
							},
						}),
					},
				}),
				q(12736, {	-- Song of Reflection
					sourceQuest = 12695,	-- Return of the Friendly Dryskin
					altQuests = {
						12735,	-- A Cleansing Song
						12737,	-- Song of Fecundity
						-- 12736,	-- Song of Reflection
						12726,	-- Song of Wind and Water
					},
					qg = 29006,	-- Oracle Soo-nee
					coord = { 53.3, 56.4, SHOLAZAR_BASIN },
					minReputation = { FACTION_THE_ORACLES, FRIENDLY },
					maxReputation = { FACTION_THE_ORACLES, EXALTED },
					isDaily = true,
				}),
				q(12726, {	-- Song of Wind and Water
					sourceQuest = 12695,	-- Return of the Friendly Dryskin
					altQuests = {
						12735,	-- A Cleansing Song
						12737,	-- Song of Fecundity
						12736,	-- Song of Reflection
						-- 12726,	-- Song of Wind and Water
					},
					qg = 29006,	-- Oracle Soo-nee
					coord = { 53.3, 56.4, SHOLAZAR_BASIN },
					minReputation = { FACTION_THE_ORACLES, FRIENDLY },
					maxReputation = { FACTION_THE_ORACLES, EXALTED },
					isDaily = true,
				}),
				q(12705, {	-- Will of the Titans
					sourceQuest = 12695,	-- Return of the Friendly Dryskin
					qg = 29149,	-- Oracle Soo-dow
					coord = { 54.2, 53.8, SHOLAZAR_BASIN },
					minReputation = { FACTION_THE_ORACLES, FRIENDLY },
					maxReputation = { FACTION_THE_ORACLES, EXALTED },
					isDaily = true,
					groups = {
						objective(1, {	-- 0/50 Frenzyheart Attacker slain
							providers = {
								{ "n", 28078 },	-- Frenzyheart Ravager
								{ "n", 28079 },	-- Frenzyheart Hunter
							},
							coords = {
								{ 22.0, 79.4, SHOLAZAR_BASIN },
								{ 25.6, 81.4, SHOLAZAR_BASIN },
							},
						}),
						objective(2, {	-- 0/1 Tainted Crystal
							provider = { "i", 39266 },	-- Tainted Crystal
							crs = {
								28078,	-- Frenzyheart Ravager
								28079,	-- Frenzyheart Hunter
							},
						}),
					},
				}),

				q(12581, {	-- A Hero's Burden
					sourceQuests = {
						12579,	-- Lifeblood of the Mosswalker Shrine
						12580,	-- The Mosswalker Savior
					},
					qg = 28122,	-- Moodle
					coord = { 74.1, 50.7, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/1 Artruis the Heartless slain
							provider = { "n", 28659 },	-- Artruis the Heartless
							coord = { 72.2, 57.4, SHOLAZAR_BASIN },
						}),
						i(39475),	-- Artruis' Focus Stone
						i(39485),	-- Blood-Infused Pendant
						i(39483),	-- Choker of Binding
						i(39484),	-- Spiked Collar of Servitude
					},
				}),
				q(12607, {	-- A Mammoth Undertaking
					sourceQuests = {
						12605,	-- Securing the Bait
						12603,	-- Sharpening Your Talons
					},
					qg = 28374,	-- Zootfizzle
					coord = { 42.1, 28.8, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/1 Shattertusk Mammoth Delivered
							provider = { "i", 38627 },	-- Mammoth Harness
						}),
					},
				}),
				q(12536, {	-- A Rough Ride
					sourceQuests = {
						12535,	-- Mischief in the Making
						12531,	-- The Underground Menace
					},
					qg = 28082,	-- High-Shaman Rakjak
					coord = { 54.9, 69.1, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/1 Captive Crocolisk slain
							provider = { "n", 28298 },	-- Captive Crocolisk
							coord = { 57.2, 68.4, SHOLAZAR_BASIN },
						}),
					},
				}),
				q(12804, {	-- A Steak Fit for a Hunter
					sourceQuest = 12520,	-- Rhino Mastery: The Test
					qg = 28046,	-- Korg the Cleaver
					coord = { 26.7, 59.5, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/5 Longneck Grazer Steak
							provider = { "i", 40394 },	-- Longneck Grazer Steak
							crs = {
								28001,	-- Dreadsaber
								28129,	-- Longneck Grazer
							},
						}),
					},
				}),
				q(12691, {	-- A Timeworn Coffer
					provider = { "o", 190768 },	-- Timeworn Coffer
					coord = { 80.4, 55.8, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/1 Huge Stone Key
							provider = { "i", 39227 },	-- Huge Stone Key
							coord = { 80.2, 55.0, SHOLAZAR_BASIN },
							cr = 28069,	-- Sholazar Guardian
						}),
						i(39348),	-- Aged Watcher's Legwraps
						i(39402),	-- Binding of the Ancient Keeper
						i(39438),	-- Rockhandler's Gloves
						i(39508),	-- Stonebound Chestguard
					},
				}),
				q(12696, {	-- Aerial Surveillance
					sourceQuest = 12523,	-- Have a Part, Give a Part
					qg = 28266,	-- Professor Calvert
					coord = { 25.4, 58.4, SHOLAZAR_BASIN },
				}),
				q(12699, {	-- An Embarrassing Incident
					sourceQuest = 12523,	-- Have a Part, Give a Part
					qg = 28746,	-- Pilot Vic
					coord = { 49.9, 61.5, SHOLAZAR_BASIN },
					qi = 40390,	-- Vic's Emergency Air Tank (PQI!)
					groups = {
						objective(1, {	-- 0/1 Vic's Keys
							providers = {
								{ "i", 39264 },	-- Vic's Keys
								{ "o", 190778 },	-- Raised Mud
							},
							coords = {
								{ 47.3, 62.4, SHOLAZAR_BASIN },
								{ 47.4, 63.5, SHOLAZAR_BASIN },
								{ 48.2, 64.6, SHOLAZAR_BASIN },
								{ 48.3, 62.1, SHOLAZAR_BASIN },
								{ 49.2, 64.5, SHOLAZAR_BASIN },
							},
						}),
					},
				}),
				q(12561, {	-- An Issue of Trust
					sourceQuest = 12803,	-- Force of Nature
					qg = 27801,	-- Avatar of Freya
					coord = { 64.5, 48.6, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/6 Blighted Corpse slain
							providers = {
								{ "n", 28101 },	-- Blighted Corpse
								{ "n", 28641 },	-- Blighted Corpse
							},
							coords = {
								{ 66.6, 40.2, SHOLAZAR_BASIN },
								{ 75.2, 50.0, SHOLAZAR_BASIN },
							},
						}),
						objective(2, {	-- 0/10 Bonescythe Ravager slain
							provider = { "n", 28108 },	-- Bonescythe Ravager
							coord = { 74.0, 58.2, SHOLAZAR_BASIN },
						}),
						i(39363),	-- Binding of Purified Corpses
						i(39406),	-- Splattered Zombie Wristguards
						i(39439),	-- Skeleton Smashers
						i(39459),	-- Preservative-Stained Gauntlets
					},
				}),
				q(12543, {	-- An Offering for Soo-rahm
					sourceQuest = 12526,	-- Rhino Mastery: The Chase
					qg = 28191,	-- Oracle Soo-rahm
					coord = { 25.5, 66.5, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/5 Intact Cobra Fang
							provider = { "i", 38505 },	-- Intact Cobra Fang
							crs = {
								28002,	-- Mangal Crocolisk
								28011,	-- Emperor Cobra
								29036,	-- Servant of Freya
							},
						}),
					},
				}),
				q(12574, {	-- Back So Soon?
					sourceQuests = {
						12572,	-- Gods like Shiny Things
						12573,	-- Making Peace
					},
					qg = 28027,	-- High-Oracle Soo-say
					coord = { 54.5, 56.3, SHOLAZAR_BASIN },
				}),
				q(12797, {	-- Back Through the Waygate
					sourceQuest = 12547,	-- The Activation Rune
					qg = 28092,	-- The Etymidian
					coord = { 47.4, 9.2, UNGORO_CRATER },
					lvl = 66,
					qi = 38708,	-- Omega Rune (PQI!)
				}),
				q(12683, {	-- Burning to Help
					qg = 28771,	-- Colvin Norrington
					coord = { 42.0, 28.6, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/5 Sputum Samples Collected
							provider = { "i", 39164 },	-- Sample Container
						}),
						objective(2, {	-- 0/5 Bittertide Hydra slain
							provider = { "n", 28003 },	-- Bittertide Hydra
							coord = { 40.8, 41.4, SHOLAZAR_BASIN },
						}),
					},
				}),
				q(12569, {	-- Crocolisk Mastery: The Ambush
					sourceQuest = 12560,	-- Crocolisk Mastery: The Plan
					qg = 28032,	-- Debaar
					coord = { 27.2, 59.8, SHOLAZAR_BASIN },
					qi = 38564,	-- Sandfern Disguise (PQI!)
					groups = {
						objective(1, {	-- 0/1 Bushwhacker's Jaw
							provider = { "i", 38559 },	-- Bushwhacker's Jaw
							coord = { 46.4, 63.4, SHOLAZAR_BASIN },
							cr = 28317,	-- Bushwhacker
						}),
						i(39331),	-- Tooth-Marked Girdle
						i(39374),	-- Crocscale Moccasins
						i(39461),	-- Muck-Stained Carapace
						i(39480),	-- Bent Crocolisk Tooth
					},
				}),
				q(12560, {	-- Crocolisk Mastery: The Plan
					sourceQuest = 12551,	-- Crocolisk Mastery: The Trial
					qg = 28032,	-- Debaar
					coord = { 27.2, 59.8, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/5 Sandfern
							providers = {
								{ "i", 38553 },	-- Sandfern
								{ "o", 190533 },	-- Sandfern
							},
							coords = {
								{ 21.3, 61.4, SHOLAZAR_BASIN },
								{ 22.7, 60.2, SHOLAZAR_BASIN },
								{ 23.0, 61.6, SHOLAZAR_BASIN },
								{ 23.9, 59.7, SHOLAZAR_BASIN },
								{ 24.0, 60.9, SHOLAZAR_BASIN },
								{ 26.4, 62.3, SHOLAZAR_BASIN },
								{ 26.7, 60.9, SHOLAZAR_BASIN },
								{ 29.4, 61.4, SHOLAZAR_BASIN },
								{ 29.4, 63.9, SHOLAZAR_BASIN },
								{ 33.4, 37.8, SHOLAZAR_BASIN },
							},
						}),
					},
				}),
				q(12551, {	-- Crocolisk Mastery: The Trial
					sourceQuests = {
						12549,	-- Dreadsaber Mastery: Becoming a Predator
						12520,	-- Rhino Mastery: The Test
					},
					qg = 28032,	-- Debaar
					coord = { 27.2, 59.8, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/15 Mangal Crocolisk slain
							provider = { "n", 28002 },	-- Mangal Crocolisk
							coord = { 22.2, 60.2, SHOLAZAR_BASIN },
						}),
					},
				}),
				q(12608, {	-- Cultist Incursion
					sourceQuest = 12612,	-- The Fallen Pillar
					qg = 28464,	-- Cultist Corpse
					coord = { 65.0, 60.3, SHOLAZAR_BASIN },
				}),
				q(12549, {	-- Dreadsaber Mastery: Becoming a Predator
					sourceQuests = {
						12523,	-- Have a Part, Give a Part
						12525,	-- Wipe That Grin Off His Face
					},
					qg = 28031,	-- Buck Cantwell
					coord = { 26.6, 59.0, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/15 Dreadsaber slain
							provider = { "n", 28001 },	-- Dreadsaber
							coord = { 20.8, 72.2, SHOLAZAR_BASIN },
						}),
					},
				}),
				q(12558, {	-- Dreadsaber Mastery: Ready to Pounce
					sourceQuest = 12550,	-- Dreadsaber Mastery: Stalking the Prey
					qg = 28031,	-- Buck Cantwell
					coord = { 26.6, 59.0, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/1 Shango's Pelt
							provider = { "i", 38523 },	-- Shango's Pelt
							coord = { 34.0, 32.2, SHOLAZAR_BASIN },
							cr = 28297,	-- Shango
						}),
						i(39323),	-- Scrap-Hide Spaulders
						i(39375),	-- Dreadsaber Tooth Shoulderpads
						i(39429),	-- Pauldrons of Swift Replenishment
						i(39451),	-- Pauldrons of the Silent Mist
						i(39503),	-- Bronzed Dome Protector
					},
				}),
				q(12550, {	-- Dreadsaber Mastery: Stalking the Prey
					sourceQuest = 12549,	-- Dreadsaber Mastery: Becoming a Predator
					qg = 28031,	-- Buck Cantwell
					coord = { 26.6, 59.0, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/3 Shango Track identified
							provider = { "o", 190700 },	-- Dreadsaber Track
							coord = { 38.1, 41.9, SHOLAZAR_BASIN },
						}),
					},
				}),
				q(12688, {	-- Engineering a Disaster
					qg = 28787,	-- Engineer Helice
					coord = { 35.5, 47.4, SHOLAZAR_BASIN },
				}),
				q(12617, {	-- Exterminate the Intruders
					sourceQuest = 12608,	-- Cultist Incursion
					qg = 27801,	-- Avatar of Freya
					coord = { 64.5, 48.6, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/8 Cultist Infiltrator slain
							provider = { "n", 28373 },	-- Cultist Infiltrator <Cult of the Damned>
							coord = { 55.2, 40.6, SHOLAZAR_BASIN },
						}),
						i(39365),	-- Lifewarden's Raiment
						i(39385),	-- Helm of the Ancient Horn
						i(39441),	-- Treads of Bound Life
						i(39449),	-- Wristguards of Titanic Vengeance
					},
				}),
				q(12532, {	-- Flown the Coop!
					sourceQuests = {
						12534,	-- The Sapphire Queen
						12533,	-- The Wasp Hunter's Apprentice
					},
					qg = 28138,	-- Elder Harkek
					coord = { 55.4, 69.6, SHOLAZAR_BASIN },
					qi = 38689,	-- Chicken Net (PQI!)
					groups = {
						objective(1, {	-- 0/12 Captured Chicken
							provider = { "i", 38483 },	-- Captured Chicken
						}),
						i(39337),	-- Stained Coop Warmer
						i(39383),	-- Egg-Warming Boots
						i(39435),	-- Straw-Lined Leggings
						i(39455),	-- Cracked Nest Stabilizer
					},
				}),
				q(12803, {	-- Force of Nature
					qg = 28746,	-- Pilot Vic
					coord = { 49.9, 61.5, SHOLAZAR_BASIN },
					isBreadcrumb = true,
				}),
				q(12576, {	-- Forced Hand
					sourceQuest = 12574,	-- Back So Soon?
					qg = 28114,	-- Mistcaller Soo-gan
					coord = { 42.1, 38.6, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/8 Frenzyheart Spearbearer slain
							provider = { "n", 28080 },	-- Frenzyheart Spearbearer
							coord = { 40.8, 19.8, SHOLAZAR_BASIN },
						}),
						objective(2, {	-- 0/6 Frenzyheart Scavenger slain
							provider = { "n", 28081 },	-- Frenzyheart Scavenger
							coord = { 40.6, 20.8, SHOLAZAR_BASIN },
						}),
					},
				}),
				q(12570, {	-- Fortunate Misunderstandings
					sourceQuest = 12540,	-- Just Following Orders
					qg = 28217,	-- Injured Rainspeaker Oracle
					coord = { 56.6, 62.4, SHOLAZAR_BASIN },
					groups = {
						i(39335),	-- Leggings of Mending Fronds
						i(39378),	-- Ragged Leaf Grips
						i(39432),	-- Belt of Misconceptions
						i(39482),	-- Ring of Misinterpreted Gestures
					},
				}),
				q(12621, {	-- Freya's Pact
					sourceQuest = 12620,	-- The Lifewarden's Wrath
					qg = 27801,	-- Avatar of Freya
					coord = { 64.5, 48.6, SHOLAZAR_BASIN },
				}),
				q(12572, {	-- Gods like Shiny Things
					sourceQuest = 12570,	-- Fortunate Misunderstandings
					qg = 28120,	-- Lafoo
					coord = { 54.4, 56.3, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/6 Shiny Treasures
							providers = {
								{ "i", 38575 },	-- Shiny Treasures
								{ "o", 181574 },	-- Glowing Crystal
							},
							cr = 28372,	-- Glinting Bug
						}),
					},
				}),
				q(12523, {	-- Have a Part, Give a Part
					sourceQuest = 12522,	-- Need an Engine, Take an Engine
					qg = 28033,	-- Weslex Quickwrench
					coord = { 25.3, 58.4, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/7 Venture Co. Spare Parts
							providers = {
								{ "i", 38349 },	-- Venture Co. Spare Parts
								{ "o", 190453 },	-- Venture Co. Spare Parts
								{ "o", 190454 },	-- Venture Co. Spare Parts
								{ "o", 190455 },	-- Venture Co. Spare Parts
							},
						}),
					},
				}),
				heroscall(q(49553, {	-- Hero's Call: Sholazar Basin!
					timeline = { ADDED_7_3_5 },
					isBreadcrumb = true,
					lvl = 66,
				})),
				q(12577, {	-- Home Time!
					sourceQuests = {
						12576,	-- Forced Hand
						12575,	-- The Lost Mistwhisper Treasure
					},
					qg = 28114,	-- Mistcaller Soo-gan
					coord = { 42.1, 38.6, SHOLAZAR_BASIN },
				}),
				q(12539, {	-- Hoofing It
					sourceQuests = {
						12537,	-- Lightning Definitely Strikes Twice
						12538,	-- The Mist Isn't Listening
					},
					qg = 28216,	-- Zepik the Gorloc Hunter
					coord = { 46.2, 39.4, SHOLAZAR_BASIN },
				}),
				q(12595, {	-- In Search of Bigger Game
					sourceQuests = {
						12569,	-- Crocolisk Mastery: The Ambush
						12558,	-- Dreadsaber Mastery: Ready to Pounce
						12556,	-- Rhino Mastery: The Kill
					},
					qg = 27986,	-- Hemet Nesingwary
					coord = { 27.0, 58.6, SHOLAZAR_BASIN },
				}),
				q(12624, {	-- It Could Be Anywhere!
					qg = 28497,	-- Chad
					coord = { 26.8, 58.9, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/1 Golden Engagement Ring
							provider = { "i", 38642 },	-- Golden Engagement Ring
						}),
						i(39479),	-- Cloak of Renewed Hope
						i(39446),	-- Pauldrons of Resolution
						i(39466),	-- Boots of Dominance
						i(39474),	-- Ring of Devoted Promises
					},
				}),
				q(12540, {	-- Just Following Orders
					sourceQuest = 12539,	-- Hoofing It
					qg = 28082,	-- High-Shaman Rakjak
					coord = { 54.9, 69.1, SHOLAZAR_BASIN },
				}),
				q(12589, {	-- Kick, What Kick?
					sourceQuests = {
						12523,	-- Have a Part, Give a Part
						12525,	-- Wipe That Grin Off His Face
					},
					qg = 28328,	-- Drostan
					coord = { 27.0, 59.8, SHOLAZAR_BASIN },
					qi = 38573,	-- RJR Rifle (PQI!)
					groups = {
						objective(1, {	-- 0/1 Shot apple on Lucky Wilhelm's Head
							provider = { "n", 28053 },	-- Apple
						}),
					},
				}),
				q(12651, {	-- Lakeside Landing
					sourceQuests = {
						12543,	-- An Offering for Soo-rahm
						12550,	-- Dreadsaber Mastery: Stalking the Prey
						12560,	-- Crocolisk Mastery: The Plan
					},
					qg = 27986,	-- Hemet Nesingwary
					coord = { 27.0, 58.6, SHOLAZAR_BASIN },
					isBreadcrumb = true,
				}),
				q(12579, {	-- Lifeblood of the Mosswalker Shrine
					sourceQuest = 12578,	-- The Angry Gorloc
					qg = 28122,	-- Moodle
					coord = { 74.1, 50.7, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/10 Lifeblood Shard
							providers = {
								{ "i", 39063 },	-- Lifeblood Shard
								{ "o", 190696 },	-- Mosswalker Possesions
								{ "o", 190702 },	-- Lifeblood Shard
							},
							coords = {
								{ 70.4, 54.6, SHOLAZAR_BASIN },
								{ 71.4, 58.7, SHOLAZAR_BASIN },
								{ 72.0, 53.7, SHOLAZAR_BASIN },
								{ 73.1, 52.6, SHOLAZAR_BASIN },
								{ 73.3, 59.3, SHOLAZAR_BASIN },
								{ 74.0, 49.6, SHOLAZAR_BASIN },
								{ 74.3, 53.7, SHOLAZAR_BASIN },
								{ 74.5, 48.1, SHOLAZAR_BASIN },
								{ 75.3, 50.0, SHOLAZAR_BASIN },
								{ 75.4, 52.4, SHOLAZAR_BASIN },
							},
						}),
					},
				}),
				q(12537, {	-- Lightning Definitely Strikes Twice
					sourceQuest = 12536,	-- A Rough Ride
					qg = 28216,	-- Zepik the Gorloc Hunter
					coord = { 46.2, 39.4, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/1 Sabotage the Mistwhisper Weather Shrine
							provider = { "i", 38510 },	-- Skyreach Crystal Clusters
						}),
						i(39347),	-- Gloves of the Crackling Storm
						i(39400),	-- Static-Dispersing Shoulderpads
						i(39437),	-- Belt of Trapped Lightning
						i(39457),	-- Zepik's Grounded Legplates
					},
				}),
				q(12571, {	-- Make the Bad Snake Go Away
					sourceQuest = 12570,	-- Fortunate Misunderstandings
					qg = 28027,	-- High-Oracle Soo-say
					coord = { 54.5, 56.3, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/10 Emperor Cobra slain
							provider = { "n", 28011 },	-- Emperor Cobra
							coord = { 56.2, 55.2, SHOLAZAR_BASIN },
						}),
						objective(2, {	-- 0/1 Venomtip slain
							provider = { "n", 28358 },	-- Venomtip
							coord = { 57.4, 52.2, SHOLAZAR_BASIN },
						}),
					},
				}),
				q(12573, {	-- Making Peace
					sourceQuest = 12571,	-- Make the Bad Snake Go Away
					qg = 28027,	-- High-Oracle Soo-say
					coord = { 54.5, 56.3, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/1 Extend Peace Offering to Shaman Vekjik
							provider = { "i", 40364 },	-- Rainspeaker Peace Offering
						}),
						i(39672),	-- Drape of the Offered Branch
						i(39674),	-- Cloak of the Buzzing Swarm
						i(39673),	-- Lightning Beetle's Cape
						i(39675),	-- Cloak of the Hardened Tortoise
					},
				}),
				q(12535, {	-- Mischief in the Making
					sourceQuest = 12532,	-- Flown the Coop!
					qg = 28082,	-- High-Shaman Rakjak
					coord = { 54.9, 69.1, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/8 Skyreach Crystal Cluster
							providers = {
								{ "i", 38504 },	-- Skyreach Crystal Cluster
								{ "o", 190500 },	-- Skyreach Crystal Formation
							},
							coords = {
								{ 45.9, 81.9, SHOLAZAR_BASIN },
								{ 47.4, 80.8, SHOLAZAR_BASIN },
								{ 47.6, 83.1, SHOLAZAR_BASIN },
								{ 47.8, 81.9, SHOLAZAR_BASIN },
								{ 49.1, 86.7, SHOLAZAR_BASIN },
								{ 49.9, 84.4, SHOLAZAR_BASIN },
								{ 50.3, 86.0, SHOLAZAR_BASIN },
								{ 50.8, 87.8, SHOLAZAR_BASIN },
								{ 51.3, 84.4, SHOLAZAR_BASIN },
								{ 51.9, 88.0, SHOLAZAR_BASIN },
							},
						}),
					},
				}),
				q(12658, {	-- My Pet Roc
					sourceQuests = {
						12605,	-- Securing the Bait
						12603,	-- Sharpening Your Talons
					},
					qg = 28374,	-- Zootfizzle
					coord = { 42.1, 28.8, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/7 Roc Egg
							providers = {
								{ "i", 38705 },	-- Roc Egg
								{ "o", 190660 },	-- Roc Egg
							},
							coords = {
								{ 15.1, 68.9, SHOLAZAR_BASIN },
								{ 51.1, 21.7, SHOLAZAR_BASIN },
								{ 52.0, 23.9, SHOLAZAR_BASIN },
								{ 52.1, 27.2, SHOLAZAR_BASIN },
								{ 53.2, 21.1, SHOLAZAR_BASIN },
								{ 53.2, 22.3, SHOLAZAR_BASIN },
								{ 53.4, 24.4, SHOLAZAR_BASIN },
								{ 54.4, 27.9, SHOLAZAR_BASIN },
								{ 55.3, 22.4, SHOLAZAR_BASIN },
								{ 55.4, 25.0, SHOLAZAR_BASIN },
							},
						}),
					},
				}),
				q(12522, {	-- Need an Engine, Take an Engine
					qg = 28033,	-- Weslex Quickwrench
					coord = { 25.3, 58.4, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/1 Flying Machine Engine
							providers = {
								{ "i", 38334 },	-- Flying Machine Engine
								{ "o", 190447 },	-- Flying Machine Engine
							},
						}),
					},
				}),
				q(12528, {	-- Playing Along
					description = AVAILABLE_AFTER_YOU_KILL_PITCH_DESCRIPTION,
					qg = 28095,	-- Tracker Gekgek
					coord = { 50.5, 76.5, SHOLAZAR_BASIN },
				}),
				q(12614, {	-- Post-partum Aggression
					sourceQuest = 12607,	-- A Mammoth Undertaking
					qg = 28376,	-- Dorian Drakestalker
					coord = { 42.3, 28.7, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/1 Broodmother Slivina slain
							provider = { "n", 28467 },	-- Broodmother Slivina
							coord = { 46.6, 20.8, SHOLAZAR_BASIN },
						}),
						ach(938, {	-- The Snows of Northrend
							i(248807, {	-- Nesingwary Mounted Shoveltusk Head (DECOR!)
								timeline = { ADDED_11_2_7 },
							}),
						}),
						i(39487),	-- Dragon Slayer's Shortbow
						i(39486),	-- Hemet's Trophy Gun
						i(39488),	-- Nesingwary Brush Burner
						i(39478),	-- Cloak of the Deadliest Game
						i(40353),	-- Polished Protodrake Cloak
						i(39490, {	-- Dorian's Prybar
							timeline = { REMOVED_5_0_4 },
						}),
					},
				}),
				q(12613, {	-- Powering the Waygate - The Makers' Overlook
					sourceQuest = 12559,	-- Powering the Waygate - The Makers' Perch
					qg = 27801,	-- Avatar of Freya
					coord = { 64.6, 48.7, SHOLAZAR_BASIN },
				}),
				q(12559, {	-- Powering the Waygate - The Makers' Perch
					sourceQuest = 12621,	-- Freya's Pact
					qg = 27801,	-- Avatar of Freya
					coord = { 64.5, 48.6, SHOLAZAR_BASIN },
				}),
				q(12681, {	-- Reagent Agent
					sourceQuests = {
						12605,	-- Securing the Bait
						12603,	-- Sharpening Your Talons
					},
					qg = 28771,	-- Colvin Norrington
					coord = { 42.0, 28.6, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/5 Twisted Roc Talon
							provider = { "i", 39161 },	-- Twisted Roc Talon
							coord = { 54.8, 24.0, SHOLAZAR_BASIN },
							cr = 28004,	-- Goretalon Roc
						}),
						i(39368),	-- Field Researcher's Boots
						i(39413),	-- Hydrafang Breeches
						i(39445),	-- Roc Hunter's Bracer
						i(39463),	-- Norrington's Burnished Breastplate
					},
				}),
				q(12546, {	-- Reclamation
					sourceQuest = 12797,	-- Back Through the Waygate
					qg = 27801,	-- Avatar of Freya
					coord = { 64.6, 48.7, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/200 Scourge Minions destroyed
							providers = {
								{ "n", 28218 },	-- Snowblind Ghoul
								{ "n", 28220 },	-- Frostbitten Corpse
								{ "n", 28242 },	-- Risen Reaver
								{ "n", 28212 },	-- Bythius the Flesh-Shaper
								{ "n", 28103 },	-- Urgreth of the Thousand Tombs
								{ "n", 28208 },	-- Hailscorn
							},
						}),
						i(40290),	-- Gaze of the Punishing Construct
						i(40291),	-- Helm of the Avenging Protector
						i(40292),	-- Headguard of Vast Destruction
						i(40293),	-- Helm of Towering Rage
						i(40295),	-- Greathelm of the Titan Protectorate
					},
				}),
				q(12671, {	-- Reconnaissance Flight
					sourceQuests = {
						12696,	-- Aerial Surveillance
						12699,	-- An Embarrassing Incident
					},
					qg = 28746,	-- Pilot Vic
					coord = { 49.9, 61.5, SHOLAZAR_BASIN },
				}),
				q(12611, {	-- Returned Sevenfold
					sourceQuest = 12561,	-- An Issue of Trust
					qg = 27801,	-- Avatar of Freya
					coord = { 64.5, 48.5, SHOLAZAR_BASIN },
					qi = 38657,	-- Freya's Ward (PQI!)
					groups = {
						objective(1, {	-- 0/1 Thalgran Blightbringer slain
							provider = { "n", 28443 },	-- Thalgran Blightbringer
							coord = { 66.6, 44.4, SHOLAZAR_BASIN },
						}),
						i(39367),	-- Cowl of the Purifier
						i(39412),	-- Scourgebane Treads
						i(39444),	-- Keeper's Touch
						i(39464),	-- Lifegiver's Ward
						i(39481),	-- Signet of the Avenging Heart
					},
				}),
				q(12526, {	-- Rhino Mastery: The Chase
					sourceQuest = 12520,	-- Rhino Mastery: The Test
					qg = 27986,	-- Hemet Nesingwary
					coord = { 27.0, 58.6, SHOLAZAR_BASIN },
				}),
				q(12556, {	-- Rhino Mastery: The Kill
					sourceQuest = 12544,	-- The Bones of Nozronn
					qg = 27986,	-- Hemet Nesingwary
					coord = { 27.0, 58.6, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/1 Farunn's Horn
							provider = { "i", 38522 },	-- Farunn's Horn
							coord = { 47.0, 43.4, SHOLAZAR_BASIN },
							cr = 28288,	-- Farunn
						}),
						i(39333),	-- Nimblefoot Moccasins
						i(39377),	-- Toenail Belt
						i(39431),	-- Shaved Rhinohorn Chestguard
						i(39453),	-- Rhino-Tail Girdle
					},
				}),
				q(12520, {	-- Rhino Mastery: The Test
					sourceQuests = {
						12523,	-- Have a Part, Give a Part
						12525,	-- Wipe That Grin Off His Face
						--[[TODO:  verify if It Could Be Anywhere! (questID 12624) is also needed
									for this, 12549 and 12589
						]]--
					},
					qg = 27986,	-- Hemet Nesingwary
					coord = { 27.0, 58.6, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/15 Shardhorn Rhino slain
							provider = { "n", 28009 },	-- Shardhorn Rhino
							coord = { 25.2, 56.2, SHOLAZAR_BASIN },
						}),
					},
				}),
				q(12805, {	-- Salvaging Life's Strength
					sourceQuest = 12611,	-- Returned Sevenfold
					qg = 27801,	-- Avatar of Freya
					coord = { 64.5, 48.5, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/8 Lifeblood Energy Recovered
							provider = { "i", 40397 },	-- Lifeblood Gem
						}),
					},
				}),
				q(12605, {	-- Securing the Bait
					sourceQuests = {
						12569,	-- Crocolisk Mastery: The Ambush
						12558,	-- Dreadsaber Mastery: Ready to Pounce
						12556,	-- Rhino Mastery: The Kill
					},
					qg = 28376,	-- Dorian Drakestalker
					coord = { 42.3, 28.7, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/6 Primordial Hatchling
							provider = { "i", 38600 },	-- Primordial Hatchling
						}),
					},
				}),
				q(12603, {	-- Sharpening Your Talons
					sourceQuests = {
						12569,	-- Crocolisk Mastery: The Ambush
						12558,	-- Dreadsaber Mastery: Ready to Pounce
						12556,	-- Rhino Mastery: The Kill
					},
					qg = 28376,	-- Dorian Drakestalker
					coord = { 42.3, 28.7, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/6 Primordial Drake slain
							provider = { "n", 28378 },	-- Primordial Drake
							coord = { 48.0, 22.4, SHOLAZAR_BASIN },
						}),
					},
				}),
				q(12634, {	-- Some Make Lemonade, Some Make Liquor
					sourceQuests = {
						12549,	-- Dreadsaber Mastery: Becoming a Predator
						12520,	-- Rhino Mastery: The Test
					},
					qg = 29157,	-- Grimbooze Thunderbrew
					coord = { 26.7, 60.0, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/1 Orange
							providers = {
								{ "i", 38656 },	-- Orange
								{ "o", 190622 },	-- Sturdy Vine
								{ "o", 190624 },	-- Orange
							},
						}),
						objective(2, {	-- 0/2 Banana Bunch
							providers = {
								{ "i", 38653 },	-- Banana Bunch
								{ "o", 190622 },	-- Sturdy Vine
								{ "o", 190625 },	-- Banana Bunch
							},
						}),
						objective(3, {	-- 0/1 Papaya
							providers = {
								{ "i", 38655 },	-- Papaya
								{ "o", 190622 },	-- Sturdy Vine
								{ "o", 190623 },	-- Papaya
							},
						}),
					},
				}),
				q(12644, {	-- Still At It
					sourceQuest = 12634,	-- Some Make Lemonade, Some Make Liquor
					qg = 29157,	-- Grimbooze Thunderbrew
					coord = { 26.7, 60.0, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/1 Thunderbrew's Jungle Punch
							providers = {
								{ "i", 38688 },	-- Thunderbrew's Jungle Punch
								{ "o", 190643 },	-- Thunderbrew's Jungle Punch
							},
						}),
					},
				}),
				q(12547, {	-- The Activation Rune
					sourceQuest = 12548,	-- The Etymidian
					qg = 28092,	-- The Etymidian
					coord = { 47.4, 9.2, UNGORO_CRATER },
					lvl = 66,
					groups = {
						objective(1, {	-- 0/1 Omega Rune
							provider = { "i", 38708 },	-- Omega Rune
							cr = 28601,	-- High Cultist Herenn
						}),
						i(39366),	-- Spaulders of the Runeseeker
						i(39411),	-- Legguards of Guided Travel
						i(39442),	-- Seeing-Eye Belt
						i(39465),	-- Pathfinding Treads
					},
				}),
				q(12578, {	-- The Angry Gorloc
					sourceQuest = 12577,	-- Home Time!
					qg = 28027,	-- High-Oracle Soo-say
					coord = { 54.5, 56.3, SHOLAZAR_BASIN },
				}),
				q(12529, {	-- The Ape Hunter's Slave
					sourceQuest = 12528,	-- Playing Along
					qg = 28082,	-- High-Shaman Rakjak
					coord = { 54.9, 69.1, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/8 Hardknuckle Forager slain
							provider = { "n", 28098 },	-- Hardknuckle Forager
							coord = { 57.6, 71.2, SHOLAZAR_BASIN },
						}),
						objective(2, {	-- 0/6 Hardknuckle Charger slain
							provider = { "n", 28096 },	-- Hardknuckle Charger
							coord = { 61.2, 72.0, SHOLAZAR_BASIN },
						}),
					},
				}),
				q(12544, {	-- The Bones of Nozronn
					sourceQuest = 12543,	-- An Offering for Soo-rahm
					qg = 28191,	-- Oracle Soo-rahm
					coord = { 25.5, 66.5, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/1 Location of Farunn revealed
							provider = { "i", 38519 },	-- Soo-Rahm's Incense
						}),
					},
				}),
				q(12548, {	-- The Etymidian
					sourceQuest = 12613,	-- Powering the Waygate - The Makers' Overlook
					qg = 27801,	-- Avatar of Freya
					coord = { 64.6, 48.7, SHOLAZAR_BASIN },
				}),
				q(12612, {	-- The Fallen Pillar
					sourceQuest = 12611,	-- Returned Sevenfold
					qg = 27801,	-- Avatar of Freya
					coord = { 64.5, 48.5, SHOLAZAR_BASIN },
				}),
				q(12592, {	-- The Great Hunter's Challenge
					sourceQuest = 12589,	-- Kick, What Kick?
					qg = 28328,	-- Drostan
					coord = { 27.0, 59.9, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/60 Game Animals Killed
							providers = {
								{ "n", 28001 },	-- Dreadsaber
								{ "n", 28009 },	-- Shardhorn Rhino
								{ "n", 28297 },	-- Shango
								{ "n", 28379 },	-- Shattertusk Mammoth
								{ "n", 28002 },	-- Mangal Crocolisk
								{ "n", 28011 },	-- Emperor Cobra
								{ "n", 28378 },	-- Primordial Drake
								{ "n", 28380 },	-- Shattertusk Bull
							},
						}),
						i(39330),	-- Fingers of Dextrous Decimation
						i(39373),	-- Bracers of Rapid Death
						i(39428),	-- Faceguard of Flawless Aim
						i(39448),	-- Helm of Brutal Slaughter
					},
				}),
				q(12620, {	-- The Lifewarden's Wrath
					sourceQuests = {
						12617,	-- Exterminate the Intruders
						12660,	-- Weapons of Destruction
					},
					qg = 27801,	-- Avatar of Freya
					coord = { 64.5, 48.6, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/1 The Lifewarden's Wrath
							provider = { "i", 38684 },	-- Freya's Horn
						}),
					},
				}),
				q(12575, {	-- The Lost Mistwhisper Treasure
					sourceQuest = 12574,	-- Back So Soon?
					qg = 28114,	-- Mistcaller Soo-gan
					coord = { 42.1, 38.6, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/1 Warlord Tartek slain
							provider = { "n", 28105 },	-- Warlord Tartek
							coord = { 41.4, 19.6, SHOLAZAR_BASIN },
						}),
						objective(2, {	-- 0/1 Mistwhisper Treasure
							providers = {
								{ "i", 38601 },	-- Mistwhisper Treasure
								{ "o", 190578 },	-- Mistwhisper Treasure
							},
							coord = { 41.6, 19.6, SHOLAZAR_BASIN },
						}),
						i(39336),	-- Bracers of Prompt Reclamation
						i(39380),	-- Legguards of the Aggressive Emissary
						i(39433),	-- Clear Earthen Scalemail
						i(39454),	-- Handguards of Transient Friendship
					},
				}),
				q(12538, {	-- The Mist Isn't Listening
					sourceQuest = 12536,	-- A Rough Ride
					qg = 28216,	-- Zepik the Gorloc Hunter
					coord = { 46.2, 39.4, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/12 Mistwhisper Gorloc
							providers = {
								{ "n", 28109 },	-- Mistwhisper Warrior
								{ "n", 28110 },	-- Mistwhisper Oracle
							},
							coords = {
								{ 46.2, 38.6, SHOLAZAR_BASIN },
								{ 45.8, 39.0, SHOLAZAR_BASIN },
							},
						}),
					},
				}),
				q(12580, {	-- The Mosswalker Savior
					sourceQuest = 12578,	-- The Angry Gorloc
					qg = 28122,	-- Moodle
					coord = { 74.1, 50.7, SHOLAZAR_BASIN },
				}),
				q(12654, {	-- The Part-time Hunter
					sourceQuest = 12651,	-- Lakeside Landing
					qg = 28568,	-- Tamara Wobblesprocket
					coord = { 50.4, 62.1, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/1 Pitch's Remains
							provider = { "i", 38703 },	-- Pitch's Remains
							coord = { 50.4, 77.0, SHOLAZAR_BASIN },
							cr = 28097,	-- Pitch
						}),
					},
				}),
				q(12534, {	-- The Sapphire Queen
					sourceQuests = {
						12529,	-- The Ape Hunter's Slave
						12530,	-- Tormenting the Softknuckles
					},
					qg = 28138,	-- Elder Harkek
					coord = { 55.5, 69.6, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/1 Stinger of the Sapphire Queen
							provider = { "i", 38477 },	-- Stinger of the Sapphire Queen
							crs = {
								28085,	-- Sapphire Hive Drone
								28087,	-- Sapphire Hive Queen
							},
						}),
						i(39346),	-- Chitin-Reinforced Hood
						i(39387),	-- Stinger-Proof Chestguard
						i(39436),	-- Insect-Filtering Faceguard
						i(39450),	-- Bug-Smashing Pauldrons
					},
				}),
				q(12645, {	-- The Taste Test
					sourceQuest = 12644,	-- Still At It
					qg = 29157,	-- Grimbooze Thunderbrew
					coord = { 26.7, 60.0, SHOLAZAR_BASIN },
					groups = {
						i(38697),	-- Jungle Punch Sample (QI!)
					},
				}),
				q(12531, {	-- The Underground Menace
					sourceQuest = 12532,	-- Flown the Coop!
					qg = 28138,	-- Elder Harkek
					coord = { 55.4, 69.6, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/1 Claw of Serfex
							provider = { "i", 38473 },	-- Claw of Serfex
							coord = { 51.4, 86.4, SHOLAZAR_BASIN },
							cr = 28083,	-- Serfex the Reaver
						}),
					},
				}),
				q(12533, {	-- The Wasp Hunter's Apprentice
					sourceQuests = {
						12529,	-- The Ape Hunter's Slave
						12530,	-- Tormenting the Softknuckles
					},
					qg = 28082,	-- High-Shaman Rakjak
					coord = { 54.9, 69.1, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/6 Sapphire Hive Wasp slain
							provider = { "n", 28086 },	-- Sapphire Hive Wasp
							coord = { 58.4, 79.6, SHOLAZAR_BASIN },
						}),
						objective(2, {	-- 0/9 Sapphire Hive Drone slain
							provider = { "n", 28085 },	-- Sapphire Hive Drone
							coord = { 57.4, 81.0, SHOLAZAR_BASIN },
						}),
					},
				}),
				q(12530, {	-- Tormenting the Softknuckles
					sourceQuest = 12528,	-- Playing Along
					qg = 28214,	-- Goregek the Gorilla Hunter
					coord = { 55.0, 69.1, SHOLAZAR_BASIN },
					qi = 38467,	-- Softknuckle Poker (PQI!)
					groups = {
						objective(1, {	-- 0/1 Hardknuckle Matriarch slain
							provider = { "n", 28213 },	-- Hardknuckle Matriarch
							coord = { 67.6, 74.2, SHOLAZAR_BASIN },
						}),
					},
				}),
				q(12524, {	-- Venture Co. Misadventure
					qg = 28032,	-- Debaar
					coord = { 27.2, 59.8, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/15 Venture Company members killed
							providers = {
								{ "n", 28123 },	-- Venture Co. Excavator
								{ "n", 28124 },	-- Venture Co. Ruffian
							},
							coords = {
								{ 35.6, 47.2, SHOLAZAR_BASIN },
								{ 35.6, 46.8, SHOLAZAR_BASIN },
							},
						}),
					},
				}),
				warchiefscommand(q(49535, {	-- Warchief's Command: Sholazar Basin!
					timeline = { ADDED_7_3_5 },
					races = HORDE_ONLY,
					isBreadcrumb = true,
				})),
				q(12660, {	-- Weapons of Destruction
					sourceQuest = 12608,	-- Cultist Incursion
					qg = 27801,	-- Avatar of Freya
					coord = { 64.5, 48.6, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/4 Unstable Explosives destroyed
							provider = { "o", 190590 },	-- Unstable Explosives
							coord = { 55.6, 43.9, SHOLAZAR_BASIN },
						}),
					},
				}),
				q(12489, {	-- Welcome to Sholazar Basin
					sourceQuests = {
						-- #if AFTER 6.2.0.19953
						39209,	-- Sholazar Basin	-- Adventure Guide
						39212,	-- Sholazar Basin	-- Adventure Guide
						-- #endif
						12521,	-- Where in the World is Hemet Nesingwary?
					},
					qg = 27987,	-- Monte Muzzleshot
					coord = { 39.7, 58.7, SHOLAZAR_BASIN },
				}),
				q(12521, {	-- Where in the World is Hemet Nesingwary?
					-- #if AFTER 7.3.5.25600
					sourceQuests = {
						49553,	-- Hero's Call: Sholazar Basin!
						49535,	-- Warchief's Command: Sholazar Basin!
					},
					-- #endif
					qg = 28160,	-- Archmage Pentarus
					coord = { 68.5, 42.0, NORTHREND_DALARAN },
				}),
				q(12525, {	-- Wipe That Grin Off His Face
					sourceQuest = 12524,	-- Venture Co. Misadventure
					qg = 28032,	-- Debaar
					coord = { 27.2, 59.8, SHOLAZAR_BASIN },
					groups = {
						objective(1, {	-- 0/1 Foreman Swindlegrin slain
							provider = { "n", 28186 },	-- Foreman Swindlegrin
							coord = { 35.8, 50.4, SHOLAZAR_BASIN },
						}),
						objective(2, {	-- 0/1 Meatpie slain
							provider = { "n", 28188 },	-- Meatpie <Swindlegrin's Bodyguard>
							coord = { 35.8, 50.4, SHOLAZAR_BASIN },
						}),
						i(39332),	-- Ogre-Crushing Wristguards
						i(39376),	-- Bracers of the Rejuvenated Forest
						i(39430),	-- Spitelinked Bracers
						i(39452),	-- Roaming Wristguards
					},
				}),
			}),
			n(RARES, {
				n(32481, {	-- Aotona
					coords = {
						{ 43.0, 52.4, SHOLAZAR_BASIN },
						{ 46.8, 55.5, SHOLAZAR_BASIN },
						{ 54.8, 51.8, SHOLAZAR_BASIN },
						{ 41.2, 68.4, SHOLAZAR_BASIN },
						{ 44.4, 69.8, SHOLAZAR_BASIN },
						{ 42.0, 73.8, SHOLAZAR_BASIN },
						{ 52.4, 72.8, SHOLAZAR_BASIN },
						{ 56.4, 65.2, SHOLAZAR_BASIN },
						{ 57.6, 65.4, SHOLAZAR_BASIN },
						{ 57.8, 66.4, SHOLAZAR_BASIN },
					},
					groups = {
						i(44691),	-- Aotona's Collar
					},
				}),
				n(32485, {	-- King Krush
					coords = {
						-- The Maker's Perch
						{ 25.8, 48.8, SHOLAZAR_BASIN },
						{ 27.4, 48.4, SHOLAZAR_BASIN },
						{ 27.2, 45.6, SHOLAZAR_BASIN },
						{ 28.8, 43.2, SHOLAZAR_BASIN },
						{ 29.8, 41.0, SHOLAZAR_BASIN },
						{ 30.0, 44.0, SHOLAZAR_BASIN },
						{ 30.8, 38.4, SHOLAZAR_BASIN },
						{ 32.6, 36.6, SHOLAZAR_BASIN },
						{ 33.4, 33.8, SHOLAZAR_BASIN },
						{ 34.0, 32.4, SHOLAZAR_BASIN },
						{ 34.8, 30.8, SHOLAZAR_BASIN },
						{ 36.2, 31.0, SHOLAZAR_BASIN },
						{ 37.4, 28.8, SHOLAZAR_BASIN },

						-- The Glimmering Pillar
						{ 46.6, 41.6, SHOLAZAR_BASIN },
						{ 47.4, 43.8, SHOLAZAR_BASIN },
						{ 49.2, 44.2, SHOLAZAR_BASIN },
						{ 48.6, 41.8, SHOLAZAR_BASIN },
						{ 50.2, 42.0, SHOLAZAR_BASIN },
						{ 51.0, 43.8, SHOLAZAR_BASIN },
						{ 52.6, 41.8, SHOLAZAR_BASIN },

						-- The Skyreach Pillar
						{ 50.8, 80.0, SHOLAZAR_BASIN },
						{ 51.6, 82.8, SHOLAZAR_BASIN },
						{ 52.6, 84.0, SHOLAZAR_BASIN },
						{ 54.6, 83.6, SHOLAZAR_BASIN },
						{ 57.0, 81.6, SHOLAZAR_BASIN },
						{ 58.8, 81.8, SHOLAZAR_BASIN },
						{ 60.0, 83.6, SHOLAZAR_BASIN },
						{ 63.2, 83.2, SHOLAZAR_BASIN },
						{ 63.8, 82.8, SHOLAZAR_BASIN },
						{ 64.4, 81.4, SHOLAZAR_BASIN },
						{ 64.6, 79.6, SHOLAZAR_BASIN },
						{ 66.0, 78.8, SHOLAZAR_BASIN },
						{ 66.8, 78.6, SHOLAZAR_BASIN },
					},
					groups = {
						i(44683),	-- King's Eyesocket
					},
				}),
				n(32517, {	-- Loque'nahak <Mate of Har'koa>
					description = IF_YOURE_TRYING_TO_COLLECT_LOQUENAHAKS_PELT_BRING_DESCRIPTION,
					coords = {
						{ 36.0, 30.0, SHOLAZAR_BASIN },
						{ 35.8, 31.0, SHOLAZAR_BASIN },
						{ 58.6, 22.2, SHOLAZAR_BASIN },
						{ 20.6, 70.0, SHOLAZAR_BASIN },
						{ 21.6, 70.6, SHOLAZAR_BASIN },
						{ 31.0, 66.6, SHOLAZAR_BASIN },
						{ 51.0, 81.6, SHOLAZAR_BASIN },
						{ 66.6, 78.8, SHOLAZAR_BASIN },
						{ 71.0, 71.6, SHOLAZAR_BASIN },
					},
					groups = {
						i(44688),	-- Loque'Nahak's Severed Fang [Neck]
						i(44687),	-- Loque'Nahak's Pelt
					},
				}),
			}),
			n(VENDORS, {
				n(31910, {	-- Geen <Oracles Quartermaster>
					coord = { 54.6, 56.1, SHOLAZAR_BASIN },
					groups = bubbleDownClassicRep(FACTION_THE_ORACLES, {
						{		-- Neutral
						}, {	-- Friendly
							i(41567),	-- Design: Nimble Dark Jade [CATA+] / Design: Vivid Dark Jade [WRATH] (RECIPE!)
							i(44065),	-- Oracle Secret Solution
						}, {	-- Honored
							i(44071),	-- Slow-Roasted Eel
						}, {	-- Revered
							i(41724),	-- Design: Misty Forest Emerald [CATA+] / Design: Sundered Forest Emerald [WRATH] (RECIPE!)
							i(44104),	-- Fishy Cinch
							i(44112),	-- Glimmershell Shoulder Protectors
							i(44106),	-- Glitterscale Wrap
							i(44111),	-- Gold Star Spaulders
							i(39878),	-- Mysterious Egg
							i(39883, {	-- Cracked Egg
								provider = { "i", 39878 },	-- Mysterious Egg
								groups = {
									i(44707),	-- Green Proto-Drake (MOUNT!)
									i(39898, {	-- Cobra Hatchling (PET!)
										timeline = { ADDED_3_0_3 },
									}),
									i(44721),	-- Proto-Drake Whelp (PET!)
									i(39896),	-- Tickbird Hatchling (PET!)
									i(39899),	-- White Tickbird Hatchling (PET!)
									i(44722),	-- Aged Yolk
								},
							}),
							i(44110),	-- Sharkjaw Cap
							i(44108),	-- Shinygem Rod
							i(44109),	-- Toothslice Helm
						}, {	-- Exalted
							i(44074),	-- Oracle Talisman of Ablution
						},
					}),
				}),
				n(29014, {	-- Grakjek <Bowyer>
					coord = { 55.8, 70.2, SHOLAZAR_BASIN },
					groups = {
						i(39522),	-- Wolvar Shortbow
					},
				}),
				n(28027, {	-- High-Oracle Soo-say
					coord = { 54.57, 56.34, SHOLAZAR_BASIN },
					sharedDescription = "Talk to High-Oracle Soo-say to obtain the items for summoning Jalot, Lafoo, and Moodle. You can only hold one at a time.",
					groups = {
						i(38623),	-- Jalot's Favourite Crystal
						i(38622),	-- Lafoo's Bug Bag
						i(38624),	-- Moodle's Stress Ball
					},
				}),
				n(28040, {	-- Mardan Thunderhoof <Gunsmith>
					classes = { HUNTER },
					coord = { 27.2, 59.6, SHOLAZAR_BASIN },
					sym = {{"select","itemID",
						30758,	-- Aldor Guardian Rifle
						-- #if AFTER LEGION
						136855,	-- Hunter's Call (TOY!)
						136781,	-- Pet Training Manual: Fetch (CI!)
						136780,	-- Pet Training Manual: Play Dead (CI!)
						136783,	-- The Art of Concealment (CI!)
						-- #endif
					}},
				}),
				n(28038, {	-- Purser Boulian <Innkeeper>
					coord = { 26.8, 59.3, SHOLAZAR_BASIN },
					groups = {
						i(248807, {	-- Nesingwary Mounted Shoveltusk Head (DECOR!)
							timeline = { ADDED_11_2_7 },
							cost = 5000000,	-- 500g
						}),
					},
				}),
				n(31911, {	-- Tanak <Frenzyheart Quartermaster>
					coord = { 55.1, 69.0, SHOLAZAR_BASIN },
					groups = bubbleDownClassicRep(FACTION_FRENZYHEART_TRIBE, {
						{		-- Neutral
						}, {	-- Friendly
							i(41561),	-- Design: Reckless Huge Citrine (RECIPE!)
							i(44064),	-- Nepeta Leaf
							i(44072),	-- Roasted Mystery Beast
						}, {	-- Honored
						}, {	-- Revered
							i(44117),	-- Azure Strappy Pants
							i(41723),	-- Design: Jagged Forest Emerald (RECIPE!)
							i(44123),	-- Discarded Titanium Legplates
							i(44717),	-- Disgusting Jar
							i(44718, {	-- Ripe Disgusting Jar
								provider = { "i", 44717 },	-- Disgusting Jar
								groups = { i(44719) },	-- Frenzyheart Brew (TOY!)
							}),
							i(44120),	-- Giant-Sized Gauntlets
							i(44116),	-- Muddied Crimson Gloves
							i(44122),	-- Scavenged Feathery Leggings
							i(44121),	-- Sparkly Shiny Gloves
							i(44118, {	-- Stolen Vrykul Harpoon
								timeline = { REMOVED_5_0_4 },
							}),
						}, {	-- Exalted
							i(44073),	-- Frenzyheart Insignia of Fury
						},
					}),
				}),
			}),
			n(ZONE_DROPS, {
				i(41122, {	-- Plans: Reinforced Cobalt Chestpiece (RECIPE!)
					coord = { 34.1, 46.8, SHOLAZAR_BASIN },
					cr = 28123,	-- Venture Co. Excavator
				}),
			}),
		},
	}),
}));

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.WRATH, {
	m(NORTHREND, {
		m(SHOLAZAR_BASIN, {
			n(FACTIONS, {
				header(HEADERS.Faction, FACTION_FRENZYHEART_TRIBE, {
					q(12693),	-- Sholazar Basin - Wolvar Faction Choice Tracker
				}),
				header(HEADERS.Faction, FACTION_THE_ORACLES, {
					q(12694),	-- Sholazar Basin - Oracle Faction Choice Tracker
				}),
			}),
		}),
	}),
}));
