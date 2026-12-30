---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local CAN_DROP_FROM_ANY_DROGBAR_DESCRIPTION = createLocalizationString({
	readable = "Can drop from any Drogbar.",
	constant = "CAN_DROP_FROM_ANY_DROGBAR_DESCRIPTION",
	export = true,
	text = {
		en = "Can drop from any Drogbar.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可从任意卓格巴尔身上掉落。",
		-- TODO: tw = "",
	},
});

maproot(BROKEN_ISLES, HIGHMOUNTAIN, {
	n(ZONE_DROPS, {
		i(144312),	-- Formula: Enchant Neck - Mark of the Versatile [Rank 2] (RECIPE!)
		i(133820, {	-- Recipe: Drogbar-Style Salmon [Rank 1] (RECIPE!)
			description = CAN_DROP_FROM_ANY_DROGBAR_DESCRIPTION,
		}),
		i(121069, {	-- Brulwurm Scale
			bonusID = 1812,
		}),
		i(141289, {	-- Corruption of the Bloodtotem
			bonusID = 1812,
		}),
		i(121071, {	-- Enchanted Roc Feather
			bonusID = 1812,
		}),
		i(141288, {	-- Ettin Bone Fragment
			bonusID = 1812,
		}),
		i(121070, {	-- Hexweaver's Charm
			bonusID = 1812,
		}),
		i(121082, {	-- Thunder Totem Band
			bonusID = 1812,
		}),
		i(121067, {	-- Thunder Totem Cloak
			bonusID = 1812,
		}),
		i(121083, {	-- Thunder Totem Spirit Necklace
			bonusID = 1812,
		}),
		i(121104, {	-- Hagfeather Cowl
			bonusID = 1812,
		}),
		i(121109, {	-- Hagfeather Shoulderpads
			bonusID = 1812,
		}),
		i(121107, {	-- Hagfeather Robe
			bonusID = 1812,
		}),
		i(121110, {	-- Hagfeather Wristwraps
			bonusID = 1812,
		}),
		i(121105, {	-- Hagfeather Handwraps
			bonusID = 1812,
		}),
		i(121103, {	-- Hagfeather Cord
			bonusID = 1812,
		}),
		i(121106, {	-- Hagfeather Leggings
			bonusID = 1812,
		}),
		i(121108, {	-- Hagfeather Sandals
			bonusID = 1812,
		}),
		i(121076, {	-- Icepine Hood
			bonusID = 1812,
		}),
		i(121078, {	-- Icepine Shoulders
			bonusID = 1812,
		}),
		i(121077, {	-- Icepine Jerkin
			bonusID = 1812,
		}),
		i(121072, {	-- Icepine Bindings
			bonusID = 1812,
		}),
		i(121075, {	-- Icepine Gloves
			bonusID = 1812,
		}),
		i(121079, {	-- Icepine Waistband
			bonusID = 1812,
		}),
		i(121074, {	-- Icepine Britches
			bonusID = 1812,
		}),
		i(121073, {	-- Icepine Boots
			bonusID = 1812,
		}),
		i(121099, {	-- Hillstride Helm
			bonusID = 1812,
		}),
		i(121101, {	-- Hillstride Spaulders
			bonusID = 1812,
		}),
		i(121102, {	-- Hillstride Vest
			bonusID = 1812,
		}),
		i(121096, {	-- Hillstride Bracers
			bonusID = 1812,
		}),
		i(121097, {	-- Hillstride Gauntlets
			bonusID = 1812,
		}),
		i(121095, {	-- Hillstride Belt
			bonusID = 1812,
		}),
		i(121100, {	-- Hillstride Legguards
			bonusID = 1812,
		}),
		i(121098, {	-- Hillstride Greaves
			bonusID = 1812,
		}),
		i(121059, {	-- Ettinbone Helm
			bonusID = 1812,
		}),
		i(121061, {	-- Ettinbone Pauldrons
			bonusID = 1812,
		}),
		i(121056, {	-- Ettinbone Breastplate
			bonusID = 1812,
		}),
		i(121063, {	-- Ettinbone Vambraces
			bonusID = 1812,
		}),
		i(121057, {	-- Ettinbone Gauntlets
			bonusID = 1812,
		}),
		i(121058, {	-- Ettinbone Girdle
			bonusID = 1812,
		}),
		i(121060, {	-- Ettinbone Legplates
			bonusID = 1812,
		}),
		i(121062, {	-- Ettinbone Sabatons
			bonusID = 1812,
		}),
	}),
});
