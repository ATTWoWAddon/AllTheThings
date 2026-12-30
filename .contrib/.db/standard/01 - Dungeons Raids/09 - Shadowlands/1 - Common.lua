-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

-- Descriptions used by this file.
local DROPS_FROM_FATED_HEROIC_SHADOWLANDS_RAID_BOSSES_DESCRIPTION = createLocalizationString({
	readable = "Drops from Fated Heroic Shadowlands Raid bosses.",
	constant = "DROPS_FROM_FATED_HEROIC_SHADOWLANDS_RAID_BOSSES_DESCRIPTION",
	export = true,
	text = {
		en = "Drops from Fated Heroic Shadowlands Raid bosses.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "由暗影国度英雄难度宿命团本首领掉落。",
		-- TODO: tw = "",
	},
});
local DROPS_FROM_FATED_MYTHIC_SHADOWLANDS_RAID_BOSSES_DESCRIPTION = createLocalizationString({
	readable = "Drops from Fated Mythic Shadowlands Raid bosses.",
	constant = "DROPS_FROM_FATED_MYTHIC_SHADOWLANDS_RAID_BOSSES_DESCRIPTION",
	export = true,
	text = {
		en = "Drops from Fated Mythic Shadowlands Raid bosses.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "由暗影国度史诗难度宿命团本首领掉落。",
		-- TODO: tw = "",
	},
});
local AUTO_ACCEPTED_BY_ENTERING_ANY_FATED_SHADOWLANDS_RAID_DESCRIPTION = createLocalizationString({
	readable = "Auto-accepted by entering any 'Fated' Shadowlands Raid.",
	constant = "AUTO_ACCEPTED_BY_ENTERING_ANY_FATED_SHADOWLANDS_RAID_DESCRIPTION",
	export = true,
	text = {
		en = "Auto-accepted by entering any 'Fated' Shadowlands Raid.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "进入任意“宿命”暗影国度团队副本时自动接受。",
		-- TODO: tw = "",
	},
});

root(ROOTS.Instances, expansion(EXPANSION.SL, {
	n(COMMON_BOSS_DROPS, {
		d(DIFFICULTY.RAID.HEROIC, {
			timeline = { ADDED_9_2_5, REMOVED_10_0_2_LAUNCH },
			groups = {
				i(191910, {	-- Confounding Antique Cypher
					description = DROPS_FROM_FATED_HEROIC_SHADOWLANDS_RAID_BOSSES_DESCRIPTION,
				}),
				i(191911, {	-- Cosmic Creation Impetus
					cost = { { "i", 191910, 20 } },	-- 20x Confounding Antique Cypher
				}),
			},
		}),
		d(DIFFICULTY.RAID.MYTHIC, {
			timeline = { ADDED_9_2_5, REMOVED_10_0_2_LAUNCH },
			groups = {
				i(191926, {	-- Confounding Ancient Cypher
					description = DROPS_FROM_FATED_MYTHIC_SHADOWLANDS_RAID_BOSSES_DESCRIPTION,
				}),
				i(191927, {	-- Sacred Creation Impetus
					cost = { { "i", 191926, 20 } },	-- 20x Confounding Ancient Cypher
				}),
			},
		}),
	}),
	n(QUESTS, {
		timeline = { ADDED_9_2_5, REMOVED_10_0_2_LAUNCH },
		groups = {
			q(66648, {	-- Crossing Fate
				description = AUTO_ACCEPTED_BY_ENTERING_ANY_FATED_SHADOWLANDS_RAID_DESCRIPTION,
				maps = {
					-- Castle Nathria
					1735,	-- The Grand Walk
					1744,	-- The Purloined Stores
					1745,	-- Halls of the Faithful
					1746,	-- Pride's Prison
					1747,	-- Nightcloak Sanctum
					1748,	-- The Observatorium
					1750,	-- Feast of Arrogance
					-- Sanctum of Domination
					1998,	-- Tower of the Damned
					1999,	-- Shadowsteel Foundry
					2000,	-- The Torment Chambers
					2001,	-- Crown of Gorgoa
					2002,	-- Pinnacle of Domination
					2003,	-- ??
					2004,	-- The Crucible
					-- Sepulcher of the First Ones
					2047,	-- Immortal Hearth
					2048,	-- Genesis Cradle
					2049,	-- The Endless Foundry
					2050,	-- Domination's Grasp
					2051,	-- Heart of Eternity
					2052,	-- The Grand Design
					2061,	-- Ephemeral Plains
				},
				groups = {
					i(192466, {	-- Puzzling Cartel Dinar
						bonusID = 3407,	-- "Priceless"
					}),
				},
			}),
			q(66649, {	-- Turning the Wheel
				sourceQuest = 66648,	-- Crossing Fate
				maps = {
					-- Castle Nathria
					1735,	-- The Grand Walk
					1744,	-- The Purloined Stores
					1745,	-- Halls of the Faithful
					1746,	-- Pride's Prison
					1747,	-- Nightcloak Sanctum
					1748,	-- The Observatorium
					1750,	-- Feast of Arrogance
					-- Sanctum of Domination
					1998,	-- Tower of the Damned
					1999,	-- Shadowsteel Foundry
					2000,	-- The Torment Chambers
					2001,	-- Crown of Gorgoa
					2002,	-- Pinnacle of Domination
					2003,	-- ??
					2004,	-- The Crucible
					-- Sepulcher of the First Ones
					2047,	-- Immortal Hearth
					2048,	-- Genesis Cradle
					2049,	-- The Endless Foundry
					2050,	-- Domination's Grasp
					2051,	-- Heart of Eternity
					2052,	-- The Grand Design
					2061,	-- Ephemeral Plains
				},
				groups = {
					i(192466, {	-- Puzzling Cartel Dinar
						bonusID = 3407,	-- "Priceless"
					}),
				},
			}),
			q(66650, {	-- Fate's Finale
				sourceQuest = 66649,	-- Turning the Wheel
				maps = {
					-- Castle Nathria
					1735,	-- The Grand Walk
					1744,	-- The Purloined Stores
					1745,	-- Halls of the Faithful
					1746,	-- Pride's Prison
					1747,	-- Nightcloak Sanctum
					1748,	-- The Observatorium
					1750,	-- Feast of Arrogance
					-- Sanctum of Domination
					1998,	-- Tower of the Damned
					1999,	-- Shadowsteel Foundry
					2000,	-- The Torment Chambers
					2001,	-- Crown of Gorgoa
					2002,	-- Pinnacle of Domination
					2003,	-- ??
					2004,	-- The Crucible
					-- Sepulcher of the First Ones
					2047,	-- Immortal Hearth
					2048,	-- Genesis Cradle
					2049,	-- The Endless Foundry
					2050,	-- Domination's Grasp
					2051,	-- Heart of Eternity
					2052,	-- The Grand Design
					2061,	-- Ephemeral Plains
				},
				groups = {
					i(192466, {	-- Puzzling Cartel Dinar
						bonusID = 3407,	-- "Priceless"
					}),
				},
			}),
			q(66696, {	-- Tempting Fate: Fate of the Shadowlands
				timeline = { CREATED_9_2_7, ADDED_10_0_0, REMOVED_10_0_2_LAUNCH },
				maps = {
					-- Castle Nathria
					1735,	-- The Grand Walk
					1744,	-- The Purloined Stores
					1745,	-- Halls of the Faithful
					1746,	-- Pride's Prison
					1747,	-- Nightcloak Sanctum
					1748,	-- The Observatorium
					1750,	-- Feast of Arrogance
					-- Sanctum of Domination
					1998,	-- Tower of the Damned
					1999,	-- Shadowsteel Foundry
					2000,	-- The Torment Chambers
					2001,	-- Crown of Gorgoa
					2002,	-- Pinnacle of Domination
					2003,	-- ??
					2004,	-- The Crucible
					-- Sepulcher of the First Ones
					2047,	-- Immortal Hearth
					2048,	-- Genesis Cradle
					2049,	-- The Endless Foundry
					2050,	-- Domination's Grasp
					2051,	-- Heart of Eternity
					2052,	-- The Grand Design
					2061,	-- Ephemeral Plains
				},
				isWorldQuest = true,
			}),
		},
	}),
}));
