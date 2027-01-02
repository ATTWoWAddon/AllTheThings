-----------------------------------------------------
--     W O R L D   E V E N T S   M O D U L E       --
-----------------------------------------------------

-- Descriptions used by this file.
local REQUIRES_COMPLETION_OF_ALL_CLASS_ORDER_HALL_CAMPAIGNS_DESCRIPTION = createLocalizationString({
	readable = "Requires completion of all 12 Class Order Hall campaigns, including the Broken Shore Ch...",
	constant = "REQUIRES_COMPLETION_OF_ALL_CLASS_ORDER_HALL_CAMPAIGNS_DESCRIPTION",
	export = true,
	text = {
		en = "Requires completion of all 12 Class Order Hall campaigns, including the Broken Shore Chapter up until you receive your Class Mount.\n\nDruids can skip some of the dungeon quests.\n\nRogues have to do every single quest, including getting every follower.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要完成全部 12 个职业大厅战役，包括“破碎海滩”章节中直到你获得职业坐骑为止的内容。\n\n德鲁伊可以跳过部分地下城任务。\n\n潜行者必须完成每一个任务，包括获得所有追随者。",
		-- TODO: tw = "",
	},
});
local LOCATE_ONE_OF_THE_MANY_DOOMSAYERS_IN_DALARAN_DESCRIPTION = createLocalizationString({
	readable = "Locate one of the many Doomsayers in Dalaran (Legion Remix). Speak with them and take a...",
	constant = "LOCATE_ONE_OF_THE_MANY_DOOMSAYERS_IN_DALARAN_DESCRIPTION",
	export = true,
	text = {
		en = "Locate one of the many Doomsayers in Dalaran (Legion Remix).\nSpeak with them and take a pamphlet.\nNormally there is a 20-minute cooldown between acquiring pamphlets, but you circumvent that with the death mechanic:\n\nFind a Doomsayer near a graveyard.\nFly up into the sky and then fall to the ground to die.\nRelease spirit and talk to the Spirit Healer to take Resurrection sickness.\nFly back to the Doomsayer and talk to him again for a new pamphlet.\nRepeat until done.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在达拉然（军团再临：幻境新生）中找到众多末日预言者中的一位。\n与他们交谈并拿取一张传单。\n通常获取传单之间有 20 分钟冷却时间，但你可以利用死亡机制绕过这一限制：\n\n在墓地附近找到一位末日预言者。\n飞上天空，然后坠落到地面摔死。\n释放灵魂并与灵魂医者交谈，接受复活虚弱。\n飞回末日预言者身边，再次与他交谈以获取一张新传单。\n重复以上步骤直到完成。",
		-- TODO: tw = "",
	},
});
local EARNED_UPON_COMPLETING_A_OR_HIGHER_KEYSTONE_IN_DESCRIPTION = createLocalizationString({
	readable = "Earned upon completing a +49 or higher Keystone in time.",
	constant = "EARNED_UPON_COMPLETING_A_OR_HIGHER_KEYSTONE_IN_DESCRIPTION",
	export = true,
	text = {
		en = "Earned upon completing a +49 or higher Keystone in time.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "限时完成 +49 或更高等级的史诗钥石后获得。",
		-- TODO: tw = "",
	},
});

root(ROOTS.WorldEvents, applyevent(EVENTS.REMIX_LEGION, n(REMIX_LEGION, {
	n(ACHIEVEMENTS, {
		ach(42312),	-- Artifact, Remixed
		ach(42502),	-- Artifact, Remixed II
		ach(42503),	-- Artifact, Remixed III
		ach(42565, {	-- Bringing Order to the Isles
		-- Added with Phase3 Legion Remix Release	-- Gold 5th Nov 2025
			description = REQUIRES_COMPLETION_OF_ALL_CLASS_ORDER_HALL_CAMPAIGNS_DESCRIPTION,
			OnTooltip = [[function(t, tooltipInfo)
				tooltipInfo[#tooltipInfo+1] = { left = " " }
				local index = #tooltipInfo + 1;
				local progress,total = 0,0;
				for i,id in pairs({-288,-272,3,7,6,0,8,4,9,5,2,1}) do
					local cl = _.CreateCharacterClass(i);
					local a,b,c = GetAchievementCriteriaInfoByID(42565,108648+id)
					tooltipInfo[#tooltipInfo+1] = { left = "|T" .. cl.icon .. ":0|t " .. cl.text, right = _.GetCollectionIcon(c) }
					if c then progress = progress + 1; end
					total = total + 1;
				end
				tinsert(tooltipInfo, index, { left = "|cffffffffYour Account Completion Progress|r", right = _.Modules.Color.GetProgressColorText(progress, total) });
			end]],
			groups = {
				crit(108652, {_quests = { 45354 }}),	-- Dispersion of the Discs (Mage)
				crit(108656, {_quests = { 46792 }}),	-- Gathering of the Storms (Shaman)
				crit(108655, {_quests = { 46089,46178 }}),	-- Hiding In Plain Sight [A]/[H] (Rogue)
				crit(108651, {_quests = { 46337 }}),	-- Night of the Wilds (Hunter)
				crit(108376, {_quests = { 45770 }}),	-- Stirring in the Shadows (Paladin)
				crit(108648, {_quests = { 46813 }}),	-- The Lost Glacier (Death Knight)
				crit(108654, {_quests = { 45789 }}),	-- The Sunken Vault (Priest)
				crit(108653, {_quests = { 46350 }}),	-- The Trial of Ban-Lu (Monk)
				crit(108360, {_quests = { 46207 }}),	-- The Trial of Rage (Warrior)
				crit(108657, {_quests = { 46243 }}),	-- The Wrathsteed of Xoroth (Warlock)
				crit(108649, {_quests = { 46334 }}),	-- To Fel and Back (Demon Hunter)
				crit(108650, {_quests = { 46319 }}),	-- You Can't Take the Sky from Me (Druid)
			},
		}),
		ach(42624),	-- Broken Isles World Quests I
		ach(42539),	-- Broken Isles World Quests II
		ach(42570),	-- Broken Isles World Quests III
		ach(42555),	-- Broken Isles World Quests IV
		ach(42674, {	-- Broken Isles World Quests V
			i(250693, {	-- Altar of the Corrupted Flames (DECOR!)
				timeline = { ADDED_11_2_7 },
			}),
		}),
		ach(42807),	-- Cloudy With a Chance of Infernals
		ach(42673, {	-- Defending the Broken Isles I
			maps = {
				VALSHARAH,
				HIGHMOUNTAIN,
				STORMHEIM,
				AZSUNA,
				BROKEN_ISLES,
				865,	-- Stormheim Invasion Scenario: Upper Ship Floor
				866,	-- Stormheim Invasion Scenario: Lower Ship Floor
				696,	-- Stormheim (scenario)
				1642,	-- Val'sharah (Scenario)
			},
		}),
		ach(42672, {	-- Defending the Broken Isles II
			maps = {
				VALSHARAH,
				HIGHMOUNTAIN,
				STORMHEIM,
				AZSUNA,
				BROKEN_ISLES,
				865,	-- Stormheim Invasion Scenario: Upper Ship Floor
				866,	-- Stormheim Invasion Scenario: Lower Ship Floor
				696,	-- Stormheim (scenario)
				1642,	-- Val'sharah (Scenario)
			},
		}),
		ach(42675, {	-- Defending the Broken Isles III
			maps = {
				VALSHARAH,
				HIGHMOUNTAIN,
				STORMHEIM,
				AZSUNA,
				BROKEN_ISLES,
				865,	-- Stormheim Invasion Scenario: Upper Ship Floor
				866,	-- Stormheim Invasion Scenario: Lower Ship Floor
				696,	-- Stormheim (scenario)
				1642,	-- Val'sharah (Scenario)
			},
			groups = {
				i(250622, {	-- Vertical Felsteel Chain (DECOR!)
					timeline = { ADDED_11_2_7 },
				}),
			},
		}),
		ach(11065, {	-- It All Makes Sense Now (Originally under Legion PreLaunch Event)
			description = LOCATE_ONE_OF_THE_MANY_DOOMSAYERS_IN_DALARAN_DESCRIPTION,
			maps = { LEGION_DALARAN, STORMWIND_CITY, ORGRIMMAR },
		}),
		ach(42593),	-- Pillars of Creation
		ach(61339, {	-- Putting the Finite in Infinite
			description = EARNED_UPON_COMPLETING_A_OR_HIGHER_KEYSTONE_IN_DESCRIPTION,	-- There is some reaching 999 Infinite Power stuff, but everyone will do a dungeon at +49 before reaching 999 power
			maps = {
				751,	-- Black Rook Hold
				845,	-- Cathedral of Eternal Night
				761,	-- Court of Stars
				733,	-- Darkheart Thicket
				713,	-- Eye of Azshara
				703,	-- Halls of Valor
				706,	-- Maw of Souls
				731,	-- Neltharion's Lair
				809,	-- Return to Karazhan
				903,	-- Seat of the Triumvirate
				749,	-- The Arcway
				710,	-- Vault of the Wardens
			},
		}),
		ach(42313),	-- Remixing Time
		ach(60959),	-- Tenured in the Timeways I
		ach(60960),	-- Tenured in the Timeways II
		ach(60961),	-- Tenured in the Timeways III
		ach(60935, {	-- Tenured in the Timeways IV
			title(646),	-- Chronoscholar
		}),
		ach(42301, {	-- Timerunner
			title(551),	-- Timerunner
		}),
		ach(42685, {	-- Timerunner: Death Knight
			i(252954),	-- Felscorned Reins of the Vilebrood Vanquisher (MOUNT!)
		}),
		ach(61087, {	-- Timerunner: Demon Hunter
			i(253013),	-- Slayer's Reins of the Felscorned Shrieker (MOUNT!)
		}),
		ach(61086, {	-- Timerunner: Druid
			i(253024),	-- Feldruid's Scornwing Idol (MOUNT!)
		}),
		ach(42687, {	-- Timerunner: Hunter
			i(253025),	-- Reins of the Felscorned Wolfhawk (MOUNT!)
		}),
		ach(61089, {	-- Timerunner: Mage
			i(253026),	-- Archmage's Felscorned Disc (MOUNT!)
		}),
		ach(61085, {	-- Timerunner: Monk
			i(253027),	-- Felscorned Grandmaster's Bell (MOUNT!)
		}),
		ach(42504, {	-- Timerunner: Paladin
			i(253028),	-- Reins of the Highlord's Felscorned Charger (MOUNT!)
		}),
		ach(61088, {	-- Timerunner: Priest
			i(253029),	-- Felscorned Seeker's Whistle (MOUNT!)
		}),
		ach(61084, {	-- Timerunner: Rogue
			i(253030),	-- Shadowblade's Reins of Felscorned Portent (MOUNT!)
		}),
		ach(42686, {	-- Timerunner: Shaman
			i(253031),	-- Felscorned Tempest Totem (MOUNT!)
		}),
		ach(61090, {	-- Timerunner: Warlock
			i(253032),	-- Felscorned Reins of the Netherlord's Dreadsteed (MOUNT!)
		}),
		ach(42684, {	-- Timerunner: Warrior
			i(253033),	-- Iron Reins of the Felscorned War Wyrm (MOUNT!)
		}),
		ach(61337, {	-- To Fel and Back
			iensemble(253343),	-- Ensemble: Sargerei Commander's Felscorned Regalia
		}),
		ach(42314),	-- Unlimited Power
		ach(42315),	-- Unlimited Power II
		ach(42505),	-- Unlimited Power III
		ach(42506),	-- Unlimited Power IV
		ach(42507),	-- Unlimited Power V
		ach(42508),	-- Unlimited Power VI
		ach(42509),	-- Unlimited Power VII
		ach(42510),	-- Unlimited Power VIII
		ach(42511),	-- Unlimited Power IX
		ach(42512),	-- Unlimited Power X
		ach(42513),	-- Unlimited Power XI
		ach(42514),	-- Unlimited Power XII

		------ Heroic World Tier ------
		ach(61174),	-- Building a Heroic Army
		ach(61057),	-- Heroic Broken Isles World Quests I
		ach(61056),	-- Heroic Broken Isles World Quests II
		ach(61054, {	-- Heroic Broken Isles World Quests III
			i(250689, {	-- Legion Torture Rack (DECOR!)
				timeline = { ADDED_11_2_7 },
			}),
		}),
		ach(61070, {	-- Heroic Broken Isles World Quests IV
			iensemble(257104),	-- Ensemble: Sargerei Commander's Voidscarred Regalia
		}),
		ach(61059),	-- Legionslayer I
		ach(61058),	-- Legionslayer II
		ach(61053),	-- Legionslayer III
		ach(61071),	-- Legionslayer IV
		ach(61323),	-- Legionslayer V
		ach(61061, {	-- Power of the Obelisks I
			cr = 246685,	-- Timewarped Obelisk
		}),
		ach(61060, {	-- Power of the Obelisks II
			cr = 246685,	-- Timewarped Obelisk
			groups = {
				i(250405, {	-- Legion’s Fel Torch (DECOR!)
					timeline = { ADDED_11_2_7 },
				}),
			},
		}),
		ach(61055, {	-- Power of the Obelisks III
			cr = 246685,	-- Timewarped Obelisk
		}),
		ach(61072, {	-- Power of the Obelisks IV
			cr = 246685,	-- Timewarped Obelisk
		}),
		ach(42699),	-- You Were Not Prepared!
	}),
})))
