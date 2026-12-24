---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(ZANDALAR, VOLDUN, {
	timeline = { ADDED_8_0_1 },
	groups = {
		n(EMISSARY_QUESTS, {
			q(54461, {-- Supplies from the Voldunai
				provider = { "n", 135804 },	-- Hoarder Jena
				coord = { 56.68, 49.74, VOLDUN },
				timeline = { ADDED_8_1_0 },
				minReputation = { FACTION_VOLDUNAI, EXALTED },
				races = HORDE_ONLY,
				repeatable = true,
				lvl = 120,
				groups = {
					i(166290, {	-- Voldunai Supplies
						i(166703),	-- Goldtusk Inn Breakfast Buffet (TOY!)
						i(166880),	-- Meerah's Jukebox (TOY!)
					}),
				},
			}),
			q(50603, {	-- Voldunai
				provider = { "n", 135804 },	-- Hoarder Jena
				coord = { 56.68, 49.74, VOLDUN },
				races = HORDE_ONLY,
				isWorldQuest = true,
				lvl = 120,
				groups = {
					i(165864, {	-- Voldunai Equipment Cache
						sym = {
							{"select", "UiMapID", VOLDUN},
							{"find", "headerID", ZONE_REWARDS },
							{"extract", "itemID" },	-- Select the Items.
							{"invtype", "INVTYPE_WRIST", "INVTYPE_HAND", "INVTYPE_WAIST", "INVTYPE_LEGS", "INVTYPE_FEET", "INVTYPE_CLOAK", },	-- Only include a couple of inventory types.
						},
					}),
					i(165863, {	-- Zandalari Weapons Cache
						sym = {
							{"select", "UiMapID", ZANDALAR},
							{"find", "headerID", ZONE_REWARDS },
							{"extract", "itemID" },	-- Select the Items.
							{"invtype", "INVTYPE_2HWEAPON", "INVTYPE_WEAPON", "INVTYPE_SHIELD", "INVTYPE_HOLDABLE", "INVTYPE_RANGED", "INVTYPE_RANGEDRIGHT", "INVTYPE_WEAPONMAINHAND", "INVTYPE_WEAPONOFFHAND" },	-- Only include a couple of inventory types.
						},
					}),
					i(163857, {	-- Azerite Armor Cache
						sym = {
							{"sub", "bfa_azerite_armor_chest" },
						},
					}),
				},
			}),
		}),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.BFA, {
	m(ZANDALAR, {
		m(VOLDUN, {
			n(FACTIONS, {
				n(EMISSARY_QUESTS, {
					q(54631),	-- Paragon of the Voldunai
				}),
			}),
		}),
	}),
}));
