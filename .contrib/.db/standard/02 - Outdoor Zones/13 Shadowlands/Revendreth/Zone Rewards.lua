---------------------------------------------------
--          Z O N E S       M O D U L E          --
---------------------------------------------------

-- Descriptions used by this file.
local DROPS_FROM_MOBS_OR_DISCARDED_VIALS_IN_THE_1F73E_DESCRIPTION = createLocalizationString({
	readable = "Drops from mobs or Discarded Vials in the Muck Pool: Banewood area (53.8, 72.3). It's e...",
	constant = "DROPS_FROM_MOBS_OR_DISCARDED_VIALS_IN_THE_1F73E_DESCRIPTION",
	export = true,
	text = {
		en = "Drops from mobs or |cFFFFFFFFDiscarded Vials|r in the Muck Pool: Banewood area (|cFFFFFFFF53.8, 72.3|r). It's easiest to find when the |cFFFFD700Dirty Job: Demolition Detail|r WQ is up, but there may be leftover Bonemauler mobs after the WQ has ended.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "由泥浆池：灾厄林一带的怪物或|cFFFFFFFF被丢弃的小瓶|r掉落（|cFFFFFFFF53.8, 72.3|r）。在|cFFFFD700肮脏的工作：拆除小组|r世界任务刷新时最容易找到，但世界任务结束后可能仍有残留的碾骨者怪物。",
		-- TODO: tw = "",
	},
});
local DROPS_FROM_DREDGER_MOBS_AND_CAN_BE_FOUND_DESCRIPTION = createLocalizationString({
	readable = "Drops from Dredger mobs and can be found in Revendreth treasure chests.",
	constant = "DROPS_FROM_DREDGER_MOBS_AND_CAN_BE_FOUND_DESCRIPTION",
	export = true,
	text = {
		en = "Drops from Dredger mobs and can be found in Revendreth treasure chests.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "由泥仆怪物掉落，也可以在雷文德斯的宝藏宝箱中找到。",
		-- TODO: tw = "",
	},
});

maproot(SHADOWLANDS, REVENDRETH, {
	timeline = { ADDED_9_0_2_LAUNCH },
	groups = {
		n(ZONE_REWARDS, {
			description = [[~L.THESE_ITEMS_CAN_DROP_FROM_REPEATABLE_TREASURE_CHESTS_DESCRIPTION]],
			groups = {
				i(182728),	-- A Crate of Sinvyr Ore
				i(182727),	-- A Leaking Package
				i(173718),	-- Bottle of Redelav Wine
				i(173715),	-- Dredger's Toolkit
				i(173720),	-- Glittering Primrose Necklace
				i(182704, {	-- Green Muck Dye
					description = DROPS_FROM_MOBS_OR_DISCARDED_VIALS_IN_THE_1F73E_DESCRIPTION,
					crs = {
						157695,	-- Lurking Bonemauler
						172888,	-- Lurking Alpha
						172715,	-- Muckpool Investigator
						172713,	-- Muckpool Vandal
					},
				}),
				i(173712),	-- Ledger of Souls
				i(173721),	-- Love and Terror
				i(182726),	-- Nadja's Letter
				i(173717),	-- Perfected Hand Mirror
				i(173710),	-- Petrified Stonefiend
				i(173711),	-- Portrait of The Sire
				i(180834),	-- Renathal's Journal Pages
				i(180453),	-- She Had a Stone Heart
				i(173707),	-- Soul Hunter's Blade
				i(173705),	-- The Venthyr Diaries
				i(173709, {	-- Vial of Dredger Muck
					description = DROPS_FROM_DREDGER_MOBS_AND_CAN_BE_FOUND_DESCRIPTION,
					crs = {
						160846,	-- Beleaguered Excavator
						161490,	-- Blackbale Flunky
						161258,	-- Chalice Dredger
						176118,	-- Confirmed Dredger
						170953,	-- Head Pugilist
						158193,	-- Manor Servant
						159495,	-- Mire Dredger
					},
				}),
				i(180378),	-- Forgemaster's Crate
				i(180380),	-- Lace Draperies
				i(180355, {	-- Ornate Pyx
					i(180349),	-- Nathrezim Acolyte's Band
					i(180352),	-- Cracked Inquisitor's Band [Discord - 2024117]
					i(180354),	-- Ripped Stuffing [Discord - 20260211]
					i(180350),	-- Simple Stone Loop [Runaway - 2024-12-30]
				}),
				i(181208),	-- Anima-Infused Muck
				i(181224),	-- Avowed Arcanist's Staff
				i(181221),	-- Balanced Darkwing Stave
				i(181360),	-- Brimming Ember Shard
				i(181218),	-- Chalice Noble's Signet
				i(181216),	-- Cinderwall Great Mace
				i(181178),	-- Cowl of Emberfury
				i(180397),	-- Crown of Decadent Desires
				i(181215),	-- Darkwing Assassin's Blade
				i(181195),	-- Darkwing Rebel's Bracers
				i(181188),	-- Darkwing Rebel's Chainmail
				i(181194),	-- Darkwing Rebel's Cinch
				i(181222),	-- Darkwing Rebel's Halberd
				i(181193),	-- Darkwing Rebel's Shoulderguards
				i(181189),	-- Darkwing Rebel's Striders
				i(181191),	-- Devourer Wrangler's Coif
				i(181209),	-- Devourer's Bite
				i(181217),	-- Dominance Guard's Band
				i(181207),	-- Dominance Keep Barrier
				i(181190),	-- Dredger Tossers
				i(181210),	-- Dredhollow Boomstick
				i(181202),	-- Ember-Scarred Girdle
				i(181334),	-- Essence Extractor
				i(181220),	-- Fiend Collector's Cudgel
				i(181204),	-- Hide of Krengaath
				i(180400),	-- Inquisitions Final Judgment
				i(180324),	-- Iremore Necklace
				i(181708),	-- Leafed Banewood Band
				i(181223),	-- Mace of Emberwrath
				i(182724),	-- Mail Courier's Belt
				i(182722),	-- Mail Courier's Cap
				i(181192),	-- Mail Courier's Greaves
				i(182721),	-- Mail Courier's Grips
				i(182723),	-- Mail Courier's Shoulderguards
				i(181358),	-- Master Duelist's Chit
				i(181182),	-- Muck Waders
				i(180401),	-- Noble Justice
				i(181359),	-- Overflowing Ember Mirror
				i(180339),	-- Shadow-Lined Chalice
				i(181213),	-- Shard-Dusted Shank
				i(181180),	-- Sincollector's Cord
				i(181179),	-- Sincollector's Leggings
				i(181176),	-- Sincollector's Sandals
				i(181206),	-- Sincollector's Shoulderpads
				i(181175),	-- Sincollector's Vestment
				i(181181),	-- Soul Cuffs
				i(181177),	-- Soul-Siphoner's Handwraps
				i(181212),	-- Soulcaster's Mace
				i(181211),	-- Souldrinker's Kris
				i(181187),	-- Soulstalker Bindings
				i(181185),	-- Soulstalker Breeches
				i(181205),	-- Soulstalker Epaulets
				i(181183),	-- Soulstalker Grips
				i(181184),	-- Soulstalker Helm
				i(181186),	-- Stalker Wight's Sash
				i(185854, {	-- Stone-Etched Shawl
					timeline = { ADDED_9_1_0 },
				}),
				i(181198),	-- Stone-Infused Sabatons
				i(181201),	-- Stonewing Mantle
				i(181219),	-- Stonewing Rioter's Cudgel
				i(181203),	-- Stonewrought Armplates
				i(181197),	-- Stonewrought Breastplate
				i(181199),	-- Stonewrought Gauntlets
				i(181196),	-- Stonewrought Helm
				i(181200),	-- Stonewrought Legguards
				i(181357),	-- Tablet of Despair
				i(181214),	-- Tax Collector's Barb
			},
		}),
	},
});
