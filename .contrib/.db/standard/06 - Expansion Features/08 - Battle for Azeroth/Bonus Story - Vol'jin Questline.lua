-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.BFA, {
	header(HEADERS.Achievement, 12719, bubbleDownSelf({ lvl = lvlsquish(120, 120, 50), races = HORDE_ONLY }, {	-- Spirits Be With You
		ach(12719, {	-- Spirits Be With You
			crit(40709),	-- The Fallen Chieftain
			crit(40710),	-- Justice For The Fallen
		}),
		q(51513, {	-- Zalazane Returns
			sourceQuest = 50954,	-- Zandalar Forever!
			provider = { "n", 120171 },	-- Rokhan
			coords = {
				{ 39.3, 72.3, HALL_OF_CHRONICLERS },
				{ 57.6, 62.4, ZULDAZAR },
			},
			minReputation = { FACTION_ZANDALARI_EMPIRE, REVERED },
		}),
		q(51514, {	-- Broken Bargain
			sourceQuest = 51513,	-- Zalazane Returns
			provider = { "n", 137878 },	-- Master Gadrin
			coord = { 59.5, 51.5, ECHO_ISLES },
			groups = {
				objective(1, {	-- 0/20 Mindless Troll slain
					providers = {
						{ "n", 137884 },	-- Mindless Troll
						{ "n", 137919 },	-- Mindless Troll
						{ "n", 138076 },	-- Mindless Brute
					},
					coords = {
						{ 56.6, 57.0, ECHO_ISLES },
						{ 37.0, 68.4, ECHO_ISLES },
						{ 60.8, 64.8, ECHO_ISLES },
					},
				}),
			},
		}),
		q(51533, {	-- The Glaive of Vol'jin
			sourceQuest = 51513,	-- Zalazane Returns
			provider = { "n", 120173 },	-- Zen'tabra
			coord = { 59.2, 52.0, ECHO_ISLES },
			groups = {
				objective(1, {	-- 0/1 The Glaive of Vol'jin
					providers = {
						{ "i", 160323 },	-- The Glaive of Vol'jin
						{ "o", 290456 },	-- The Glaive of Vol'jin
					},
					coord = { 61.9, 66.3, ECHO_ISLES },
				}),
			},
		}),
		q(51515, {	-- Vengeance for Vol'jin
			sourceQuests = {
				51514,	-- Broken Bargain
				51533,	-- The Glaive of Vol'jin
			},
			provider = { "n", 137878 },	-- Master Gadrin
			coord = { 59.5, 51.5, ECHO_ISLES },
			qi = 160443,	-- The Glaive of Vol'jin (PQI!)
			groups = {
				objective(1, {	-- 0/1 Zalazane slain
					provider = { "n", 137917 },	-- Zalazane
					coord = { 37.0, 68.4, ECHO_ISLES },
				}),
				objective(2, {	-- 0/1 Use the Glaive of Vol'jin on Zalazane's Spirit
					provider = { "n", 137916 },	-- Spirit of Zalazane
					coord = { 36.8, 68.6, ECHO_ISLES },
				}),
			},
		}),
		q(52114, {	-- Honoring a True Leader
			sourceQuest = 51515,	-- Vengeance for Vol'jin
			provider = { "n", 137878 },	-- Master Gadrin
			coord = { 59.5, 51.5, ECHO_ISLES },
		}),
		q(52113, {	-- Vol'jin, Son of Sen'jin
			sourceQuest = 52114,	-- Honoring a True Leader
			provider = { "n", 139928 },	-- Master Gadrin
			coord = { 45.5, 35.8, ZULDAZAR },
		}),
		q(51516, {	-- Atal'Dazar: Ashes of a Warchief
			sourceQuest = 52113,	-- Vol'jin, Son of Sen'jin
			provider = { "n", 138138 },	-- Princess Talanji
			coord = { 43.7, 39.5, ZULDAZAR },
			qi = 160479,	-- Urn of Vol'jin (PQI!)
			groups = {
				objective(1, {	-- 0/1 Urn of Vol'jin placed
					provider = { "o", 290527 },	-- Urn of Vol'jin
					coord = { 39.1, 36.7, ZULDAZAR },
				}),
			},
		}),
		q(51517, {	-- You Owe Me a Spirit
			sourceQuest = 51516,	-- Atal'Dazar: Ashes of a Warchief
			provider = { "n", 138148 },	-- Bwonsamdi
			coord = { 38.9, 36.6, ZULDAZAR },
			maps = { 934, 935 },	-- Atal'Dazar
			groups = {
				crit(40709, {	-- The Fallen Chieftain
					achievementID = 12719,	-- Spirits Be With You
				}),
				i(160479),	-- Urn of Vol'jin (QI!)
			},
		}),
		q(51518, {	-- The Lost Spirit
			sourceQuest = 51517,	-- You Owe Me a Spirit
			provider = { "n", 140907 },	-- Bwonsamdi
			coord = { 45.0, 19.8, DAZARALOR },
		}),
		q(51519, {	-- Spirit Call
			sourceQuest = 51518,	-- The Lost Spirit
			provider = { "n", 140724 },	-- Princess Talanji
			coord = { 57.6, 62.6, ZULDAZAR },
		}),
		q(51520, {	-- Justice for the Fallen
			sourceQuest = 51519,	-- Spirit Call
			provider = { "n", 140725 },	-- Spirit of Vol'jin
			coord = { 57.6, 63.0, ZULDAZAR },
			maps = { 1148, 1149, 1150, 1151, 1152, 1153, 1154, 1155 },	-- Uldir
			qi = 161452,	-- The Glaive of Vol'jin (PQI!)
			groups = {
				objective(1, {	-- 0/1 The Bloodied Glaive of Vol'jin
					provider = { "i", 162451 },	-- The Bloodied Glaive of Vol'jin
				}),
				crit(40710, {	-- Justice for the Fallen
					achievementID = 12719,	-- Spirits Be With You
				}),
			},
		}),
		q(51521, {	-- The True Leader of Zandalar
			sourceQuest = 51520,	-- Justice for the Fallen
			provider = { "n", 140725 },	-- Spirit of Vol'jin
			coord = { 49.9, 39.5, DAZARALOR },
			groups = {
				objective(1, {	-- 0/1 Give Vol'jin's Glaive to Talanji
					provider = { "n", 140724 },	-- Princess Talanji
					coord = { 57.6, 62.6, ZULDAZAR },
				}),
			},
		}),
	}))
}));
