---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local ONLY_SPAWNS_DURING_NAGA_INVASION_WEEK_DESCRIPTION = createLocalizationString({
	readable = "Only spawns during Naga invasion week.",
	constant = "ONLY_SPAWNS_DURING_NAGA_INVASION_WEEK_DESCRIPTION",
	export = true,
	text = {
		en = "Only spawns during Naga invasion week.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "仅在娜迦入侵周刷新。",
		-- TODO: tw = "",
	},
});
local YOU_MUST_HAVE_THE_PRISMATIC_SNAPDRAGON_MOUNT_BEFORE_DESCRIPTION = createLocalizationString({
	readable = "You must have the Prismatic Snapdragon Mount before this can drop. Can be looted from N...",
	constant = "YOU_MUST_HAVE_THE_PRISMATIC_SNAPDRAGON_MOUNT_BEFORE_DESCRIPTION",
	export = true,
	text = {
		en = "You must have the Prismatic Snapdragon Mount before this can drop.\n\nCan be looted from Naga.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "你必须拥有棱彩毒鳍龙坐骑，此物品才会掉落。\n\n可从娜迦身上拾取。",
		-- TODO: tw = "",
	},
});

maproot(KHAZ_ALGAR, SIREN_ISLE, {
	n(INVASION_NAGA, {
		description = [[~L.EVERY_WEEK_A_FACTION_INVADES_THE_ISLAND_THE_DESCRIPTION]],
		groups = {
			petbattle(filter(BATTLE_PETS, {
				pet(4711, {	-- Snapdragon Pup
					description = ONLY_SPAWNS_DURING_NAGA_INVASION_WEEK_DESCRIPTION,
				}),
			})),
			n(QUESTS, {
				q(85051, {	-- Beach Comber
					sourceQuests = { 84725 },	-- The Circlet Calls
					provider = { "n", 231783 },	-- Machinist Kromleg
					coord = { 41.9, 68.0, SIREN_ISLE },
					isWeekly = true,
					groups = {
						objective(2, {	-- 0/24 Salvageable Scrap
							providers = {
								{ "i", 229967 },	-- Salvageable Scrap
								{ "o", 473943 },	-- Salvageable Scrap
								{ "o", 474030 },	-- Salvageable Scrap
								{ "o", 474033 },	-- Salvageable Scrap
								{ "o", 474084 },	-- Salvageable Scrap
								{ "o", 474086 },	-- Salvageable Scrap
							},
						}),
					},
				}),
				q(84430, {	-- Crystal Crusade
					sourceQuests = { 84725 },	-- The Circlet Calls
					provider = { "n", 227796 },	-- Sky-Captain Elaena Lancekat
					coord = { 69.4, 42.8, SIREN_ISLE },
					isWeekly = true,
					groups = {
						objective(1, {	-- 0/10 Crystal Chunk
							providers = {
								{ "i", 228780 },	-- Crystal Chunk
								{ "o", 465208 },	-- Crystal Chunk
							},
						}),
						objective(2, {	-- 0/30 Crystal Fragment
							provider = { "i", 228787 },	-- Crystal Fragment
							crs = {
								227653,	-- Darktide Punisher
								227654,	-- Nereu of the Silent Wave
								227655,	-- Darktide Conqueror
								227656,	-- Darktide Oracle
								229848,	-- Lesser Zoatroid
								229851,	-- Darktide Aggressor
								229852,	-- Coralweaver Calliso
								229870,	-- Extractor Silisai
								229877,	-- Warlord Thresh
							},
						}),
					},
				}),
				q(85589, {	-- Ruffled Pages
					sourceQuests = { 84725 },	-- The Circlet Calls
					provider = { "n", 229716 },	-- Stellin Verasa
					coord = { 71.0, 39.6, SIREN_ISLE },
					isWeekly = true,
					groups = {
						objective(1, {	-- 0/15 Ruffled Pages
							providers = {
								{ "i", 232361 },	-- Ruffled Pages
								{ "o", 487825 },	-- Ruffled Pages
							},
							coord = { 43.3, 63.3, SIREN_ISLE },
							crs = {
								229522,	-- Cliffreach Pridetalon
								233254,	-- Cliffreach Pridetalon
							},
						}),
					},
				}),
				q(84627, {	-- Three Heads of the Deep
					sourceQuests = { 84725 },	-- The Circlet Calls
					provider = { "n", 227796 },	-- Sky-Captain Elaena Lancekat
					coord = { 69.4, 42.8, SIREN_ISLE },
					isWeekly = true,
					groups = {
						objective(1, {	-- 0/1 Warlord Thresh slain
							provider = { "n", 229877 },	-- Warlord Thresh
							coord = { 67.4, 62.6, SIREN_ISLE },
						}),
						objective(2, {	-- 0/1 Extractor Silisai slain
							provider = { "n", 229870 },	-- Extractor Silisai
							coord = { 48.8, 74.6, SIREN_ISLE },
						}),
						objective(3, {	-- 0/1 Nereu of the Silent Wave slain
							provider = { "n", 227654 },	-- Nereu of the Silent Wave
							coord = { 61.4, 67.6, SIREN_ISLE },
						}),
					},
				}),
			}),
			n(RARES, sharedData({
				isDaily = true,
			},{
				n(229852, {	-- Coralweaver Calliso
					-- naga
					coord = { 61.5, 89.4, SIREN_ISLE },
					questID = 84802,
					groups = {
						i(234973),	-- Pearlshell Scroll Case [book]
					},
				}),
				n(229853, {	-- Siris the Sea Scorpion
					-- naga
					coord = { 56.0, 83.6, SIREN_ISLE },
					questID = 84803,
					groups = {
						i(234973),	-- Pearlshell Scroll Case [book]
					},
				}),
			})),
			n(TREASURES, {
				o(463539, {	-- Pilfered Earthen Chest
					coord = { 68.4, 94.4, SIREN_ISLE },
					questID = 84527,
					isWeekly = true,
					groups = { i(229181) },	-- Ordained Forge Maul
				}),
			}),
			n(WORLD_QUESTS, {
				sourceQuests = {
					TWW_ACCOUNT_CAMPAIGN_QUEST,
					84725,	-- The Circlet Calls
				},
				groups = bubbleDownFiltered({ isWorldQuest = true, },FILTERFUNC_questID,{
					q(84850, {	-- Serpent's Wrath
						groups = {
							i(228647, {	-- Seabed Leviathan's Citrine
								description = [[~L.ONLY_COUNTS_FOR_THE_ACHIEVEMENT_WHEN_LOOTED_FROM_DESCRIPTION]],
							}),
						},
					}),
				}),
			}),
			n(ZONE_DROPS, {
				i(233499, {	-- Royal Snapdragon Treat (CI!)
					description = YOU_MUST_HAVE_THE_PRISMATIC_SNAPDRAGON_MOUNT_BEFORE_DESCRIPTION,
					-- n: 229851 (debugger)
				}),
			}),
		},
	}),
});
