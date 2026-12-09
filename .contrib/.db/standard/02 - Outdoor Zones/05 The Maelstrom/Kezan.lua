---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(THE_MAELSTROM, KEZAN, {
	lore = "The Isle of Kezan (pronounced \"KEH-zawn\") located in the South Seas is the tropical homeland of the goblins. Their capital of Undermine is located beneath the island, deep in the bowels of Mount Kajaro. Thanks to Kezan's prominence as a mercantile hub, it's been divided into dozens of districts by the trade princes, who view every inch of land as an opportunity waiting to be converted into gold and silver. Kezan's tropical palms are bisected with miles of roadway, and even the beaches are beginning to be paved over by goblin ambitions. Nature eventually reclaimed the island of Kezan as the massive Mount Kajaro erupted with the Cataclysm, flooding the island with searing lava and sending tidal recoil sweeping through Kezan's harbors.\n\nThe playable goblin race experiences a phased instance of Kezan in their earliest levels before evacuating to the Lost Isles. Kezan is not reachable by other races or beyond these initial levels. Many of the denizens now live in Bilgewater Harbor in Azshara.",
	icon = 524305,
	races = { GOBLIN },
	maps = {
		195,	-- Kaja'mine
		196,	-- Kaja'mine
		197,	-- Kaja'mine
	},
	groups = {
		n(EXPLORATION, sharedData({
			races = { GOBLIN },
		},{
			exploration(4767),	-- Bilgewater Port
			exploration(4771),	-- Drudgetown
			exploration(4770),	-- First Bank of Kezan
			exploration(4768),	-- Gallywix's Villa
			exploration(4766),	-- Kaja'mine
			exploration(4822),	-- Kajaro Field
			exploration(4765),	-- KTC Headquarters
		})),
		n(QUESTS, {
			q(14125, {	-- 447
				sourceQuests = {
					14124,	-- Liberate the Kaja'mite
					14121,	-- Robbing Hoods
					14122,	-- The Great Bank Heist
					14123,	-- Waltz Right In
				},
				qg = 34668,	-- Sassy Hardwrench
				coord = { 59.6, 77.0, KEZAN },
				groups = {
					objective(1, {	-- 0/1 Overload the Defective Generator
						provider = { "o", 201735 },	-- Defective Generator
						coord = { 56.2, 76.8, KEZAN },
					}),
					objective(2, {	-- 0/1 Activate the Leaky Stove
						provider = { "o", 201733 },	-- Leaky Stove
						coord = { 56.2, 74.9, KEZAN },
					}),
					objective(3, {	-- 0/1 Drop a Cigar on the Flammable Bed
						provider = { "o", 201734 },	-- Flammable Bed
						coord = { 56.6, 75.3, KEZAN },
					}),
					objective(4, {	-- 0/1 KTC Headquarters Set Ablaze with Gasbot!
						provider = { "n", 37598 },	-- Gasbot
					}),
					i(54307),	-- Flame-Retardant Pajama Sleeves
					i(54309),	-- Gas Soaked Boots
					i(131860, {	-- Gassy Armbands
						timeline = { ADDED_7_0_3 },
					}),
					i(54308),	-- Gassy Bracers
				},
			}),
			q(14120, {	-- A Bazillion Macaroons?!
				sourceQuest = 14116,	-- The Uninvited Guest
				qg = 35222,	-- Trade Prince Gallywix
				coord = { 56.7, 76.9, KEZAN },
			}),
			q(14008, {	-- Arcane Missiles [Cata] / Frost Nova [MoP+] (Goblin)
				qg = 34689,	-- Fizz Lighter <Mage Trainer>
				coord = { 59.6, 73.8, KEZAN },
				timeline = { ADDED_4_0_3, REMOVED_7_0_3 },
				races = { GOBLIN },
				classes = { MAGE },
			}),
			q(14013, {	-- Charge (Goblin)
				qg = 34697,	-- Warrior-Matic NX-01 <Warrior Trainer>
				coord = { 60.6, 77.4, KEZAN },
				timeline = { ADDED_4_0_3, REMOVED_7_0_3 },
				classes = { WARRIOR },
				races = { GOBLIN },
				lvl = lvlsquish(3, 3, 1),
			}),
			q(14070, {	-- Do it Yourself
				sourceQuest = 14071,	-- Rolling with my Homies
				qg = 34668,	-- Sassy Hardwrench
				coord = { 56.4, 76.9, KEZAN },
				groups = {
					objective(1, {	-- 0/1 Bruno Flameretardant beaten down
						provider = { "n", 34835 },	-- Bruno Flameretardant
						coord = { 45.0, 74.8, KEZAN },
					}),
					objective(2, {	-- 0/1 Frankie Gearslipper beaten down
						provider = { "n", 34876 },	-- Frankie Gearslipper
						coord = { 36.8, 70.4, KEZAN },
					}),
					objective(3, {	-- 0/1 Jack the Hammer beaten down
						provider = { "n", 34877 },	-- Jack the Hammer
						coord = { 35.6, 77.2, KEZAN },
					}),
					objective(4, {	-- 0/1 Sudsy Magee beaten down
						provider = { "n", 34878 },	-- Sudsy Magee
						coord = { 41.8, 80.8, KEZAN },
					}),
					i(54297),	-- Cracking Whip
					i(54296),	-- Debt Collector's Gloves
					i(131857, {	-- Debt Collector's Grips
						timeline = { ADDED_7_0_3 },
					}),
				},
			}),
			q(14010, {	-- Eviscerate (Goblin)
				qg = 34693,	-- Slinky Sharpshiv <Rogue Trainer>
				coord = { 59.2, 76.2, KEZAN },
				timeline = { ADDED_4_0_3, REMOVED_7_0_3 },
				classes = { ROGUE },
				races = { GOBLIN },
				lvl = lvlsquish(3, 3, 1),
			}),
			q(24503, {	-- Fourth and Goal [Auto-Given in Mech]
				sourceQuest = 24502,	-- Necessary Roughness
				qg = 37106,	-- Coach Crosscheck
				coord = { 47.7, 57.7, KEZAN },
				groups = {
					i(54294),	-- Athlete's Robe
					i(54295),	-- Crosscheck Breastplate
				},
			}),
			q(28414, {	-- Fourth and Goal [Quest Giver]
				sourceQuest = 24502,	-- Necessary Roughness
				qg = 37106,	-- Coach Crosscheck
				coord = { 48.7, 57.7, KEZAN },
				groups = {
					i(54294),	-- Athlete's Robe
					i(54295),	-- Crosscheck Breastplate
				},
			}),
			q(24520, {	-- Give Sassy the News
				sourceQuests = { 28414, 24503 },	-- Necessary Roughness
				qg = 37106,	-- Coach Crosscheck
				coord = { 48.7, 57.7, KEZAN },
			}),
			q(14069, {	-- Good Help is Hard to Find
				sourceQuest = 14138,	-- Taking Care of Business
				qg = 34872,	-- Foreman Dampwick
				coord = { 60.2, 74.5, KEZAN },
				groups = {
					objective(1, {	-- 0/8 Attitudes Adjusted
						provider = { "n", 34830 },	-- Defiant Troll
						coord = { 65.8, 82.0, KEZAN },
					}),
				},
			}),
			q(14009, {	-- Flash Heal [Cata] / Learning the Word [MoP+] (Goblin)
				qg = 34692,	-- Sister Goldskimmer <Priest Trainer>
				coord = { 58.8, 76.8, KEZAN },
				timeline = { ADDED_4_0_3, REMOVED_7_0_3 },
				classes = { PRIEST },
				races = { GOBLIN },
				lvl = lvlsquish(3, 3, 1),
			}),
			q(14012, {	-- Immolate [Cata] / Corruption [MoP+] (Goblin)
				qg = 34696,	-- Evol Fingers <Warlock Trainer>
				coord = { 58.2, 74.2, KEZAN },
				timeline = { ADDED_4_0_3, REMOVED_7_0_3 },
				classes = { WARLOCK },
				races = { GOBLIN },
				lvl = lvlsquish(3, 3, 1),
			}),
			q(25473, {	-- Kaja'Cola
				sourceQuests = {
					14069,	-- Good Help is Hard to Find
					14075,	-- Trouble in the Mines
				},
				qg = 34872,	-- Foreman Dampwick
				qi = 54453,	-- Six-Pack of Kaja'Cola (PQI!)
				coord = { 60.2, 74.5, KEZAN },
			}),
			q(14124, {	-- Liberate the Kaja'mite
				sourceQuest = 14120,	-- A Bazillion Macaroons?!
				qg = 34872,	-- Foreman Dampwick
				coord = { 62.9, 77.8, KEZAN },
				groups = {
					objective(1, {	-- 0/12 Kaja'mite Chunk
						providers = {
							{ "i", 48766 },	-- Kaja'mite Chunk
							{ "i", 48768 },	-- Kablooey Bombs
							{ "o", 195492 },	-- Kaja'mite Chunk
						},
						coord = { 71.1, 77.3, KEZAN },
						cr = 35294,	-- Rebellious Troll
					}),
				},
			}),
			q(14113, {	-- Life of the Party [Male Version]
				sourceQuests = {
					24520,	-- Give Sassy the News
					14109,	-- The New You [Male]
					14070,	-- Do It Yourself
				},
				qg = 35053,	-- Candy Cane
				coord = { 56.3, 77.1, KEZAN },
				groups = {
					objective(1, {	-- 0/10 Partygoer entertained
						providers = {
							{ "n", 35175 },	-- Kezan Partygoer
							{ "n", 35186 },	-- Kezan Partygoer
						},
						coord = { 60.8, 83.2, KEZAN },
					}),
				},
			}),
			q(14153, {	-- Life of the Party [Female Version]
				sourceQuests = {
					24520,	-- Give Sassy the News
					14109,	-- The New You [Female]
					14070,	-- Do It Yourself
				},
				qg = 35054,	-- Chip Endale
				coord = { 56.3, 76.8, KEZAN },
				groups = {
					objective(1, {	-- 0/10 Partygoer entertained
						providers = {
							{ "n", 35175 },	-- Kezan Partygoer
							{ "n", 35186 },	-- Kezan Partygoer
						},
						coord = { 60.8, 83.2, KEZAN },
					}),
				},
			}),
			q(14126, {	-- Life Savings
				sourceQuest = 14125,	-- 447
				qg = 34668,	-- Sassy Hardwrench
				qi = 49866,	-- Life Savings (PQI!)
				coord = { 59.6, 77.0, KEZAN },
			}),
			q(28349, {	-- Megs in Marketing
				sourceQuest = 25473,	-- Kaja'Cola
				qg = 34668,	-- Sassy Hardwrench
				coord = { 56.4, 76.9, KEZAN },
			}),
			q(24502, {	-- Necessary Roughness
				sourceQuest = 24488,	-- The Replacements
				qg = 37106,	-- Coach Crosscheck
				coord = { 48.7, 57.7, KEZAN },
				groups = {
					objective(2, {	-- 0/8 Steamwheedle Shark Footbombed
						provider = { "n", 37114 },	-- Steamwheedle Shark
					}),
				},
			}),
			q(26712, {	-- Off to the Bank  [Male Version]
				sourceQuest = 14071,	-- Rolling with my Homies
				qg = 35053,	-- Candy Cane
				coord = { 56.3, 77.1, KEZAN },
			}),
			q(26711, {	-- Off to the Bank  [Female Version]
				sourceQuest = 14071,	-- Rolling with my Homies
				qg = 35054,	-- Chip Endale
				coord = { 56.3, 76.8, KEZAN },
			}),
			q(14115, {	-- Pirate Party Crashers
				sourceQuests = { 14153, 14113 },	-- Life of the Party
				qg = 34668,	-- Sassy Hardwrench
				coord = { 56.4, 76.9, KEZAN },
				groups = {
					objective(1, {	-- 0/12 Pirate Party Crasher slain
						provider = { "n", 35200 },	-- Pirate Party Crasher
						coord = { 59.2, 78.2, KEZAN },
					}),
					i(54302),	-- Southsea Sash
					i(54303),	-- Total Disaster Bracers
				},
			}),
			q(14011, {	-- Primal Strike (Goblin)
				qg = 34695,	-- Maxx Avalanche <Shaman Trainer>
				coord = { 59.6, 77.0, KEZAN },
				timeline = { ADDED_4_0_3, REMOVED_7_0_3 },
				races = { GOBLIN },
				classes = { SHAMAN },
			}),
			q(24567, {	-- Report for Tryouts
				sourceQuest = 14071,	-- Rolling with my Homies
				qg = 34874,	-- Megs Dreadshredder
				coord = { 58.3, 76.4, KEZAN },
			}),
			q(14121, {	-- Robbing Hoods
				sourceQuest = 14120,	-- A Bazillion Macaroons?!
				qg = 34874,	-- Megs Dreadshredder
				coord = { 60.0, 78.1, KEZAN },
				groups = {
					objective(1, {	-- 0/12 Stolen Loot
						provider = { "i", 47530 },	-- Stolen Loot
						coord = { 48.6, 55.0, KEZAN },
						cr = 35234,	-- Hired Looter
					}),
				},
			}),
			q(14071, {	-- Rolling with my Homies
				sourceQuest = 28349,	-- Megs in Marketing
				qg = 34874,	-- Megs Dreadshredder
				coord = { 58.3, 76.4, KEZAN },
				groups = {
					objective(1, {	-- 0/1 Keys to the Hot Rod used
						provider = { "i", 46856 },	-- Keys to the Hot Rod
					}),
					objective(2, {	-- 0/1 Izzy picked up
						provider = { "n", 34959 },	-- Izzy
					}),
					objective(3, {	-- 0/1 Ace picked up
						provider = { "n", 34957 },	-- Ace
					}),
					objective(4, {	-- 0/1 Gobber picked up
						provider = { "n", 34958 },	-- Gobber
					}),
					i(131858, {	-- Clinking Chain Trousers
						timeline = { ADDED_7_0_3 },
					}),
					i(54299),	-- Fancy Pants
					i(54298),	-- Skyrocket Gun
					i(54300),	-- Tight-Fitting Leather Leggings
				},
			}),
			q(14007, {	-- Steady Shot (Goblin)
				qg = 34673,	-- Bamm Megabomb <Hunter Trainer>
				coord = { 60.6, 77.8, KEZAN },
				timeline = { ADDED_4_0_3, REMOVED_7_0_3 },
				classes = { HUNTER },
				races = { GOBLIN },
				lvl = lvlsquish(3, 3, 1),
			}),
			q(14138, {	-- Taking Care of Business
				qg = 34668,	-- Sassy Hardwrench
				qi = 60203,	-- Sassy's Incentive (PQI!)
				coord = { 56.4, 76.9, KEZAN },
			}),
			q(14122, {	-- The Great Bank Heist
				sourceQuest = 14120,	-- A Bazillion Macaroons?!
				qg = 34668,	-- Sassy Hardwrench
				coord = { 59.6, 77.0, KEZAN },
				groups = {
					objective(1, {	-- 0/1 First Bank of Kezan Vault
						provider = { "n", 35486 },	-- First Bank of Kezan Vault
					}),
					objective(2, {	-- 0/1 Personal Riches
						provider = { "i", 46858 },	-- Personal Riches
					}),
					i(56148),	-- Bank Robber's Bag
					i(54304),	-- First Bank Knocker
					i(54305),	-- Tasseled Shoes
					i(131859, {	-- Vault Cracker Boots
						timeline = { ADDED_7_0_3 },
					}),
					i(54306),	-- Vault Cracker Gloves
				},
			}),
			q(28607, {	-- The Keys to the Hot Rod
				qg = 34874,	-- Megs Dreadshredder
				coord = { 58.3, 76.4, KEZAN },
				repeatable = true,
			}),
			q(90869, {	-- It's All in the Image
				-- sourceQuest = TODO,	-- TODO
				qg = 34874,	-- Megs Dreadshredder
				coord = { 58.3, 76.4, KEZAN },
				timeline = { ADDED_11_2_0 },
			}),
			q(14109, {	-- The New You [Male Version]
				sourceQuest = 26712,	-- Off to Bank [Male Version]
				qg = 35120,	-- FBoK Bank Teller
				qi = 47044,	-- Stack of Macaroons (PQI!)
				coord = { 30.1, 71.9, KEZAN },
				groups = {
					objective(1, {	-- 0/1 Shiny Bling
						provider = { "i", 47045 },	-- Shiny Bling
						coord = { 35.0, 45.4, KEZAN },
						cr = 35126,	-- Gappy Silvertooth <Bling Merchant>
					}),
					objective(2, {	-- 0/1 Hip New Outfit
						provider = { "i", 47046 },	-- Hip New Outfit
						coord = { 37.4, 55.2, KEZAN },
						cr = 35128,	-- Szabo <Custom Clothier>
					}),
					objective(3, {	-- 0/1 Cool Shades
						provider = { "i", 47047 },	-- Cool Shades
						coord = { 40.4, 45.4, KEZAN },
						cr = 35130,	-- Missa Spekkies <Shades Peddler>
					}),
				},
			}),
			q(14110, {	-- The New You [Female Version]
				sourceQuest = 26711,	-- Off to Bank [Female Version]
				qg = 35120,	-- FBoK Bank Teller
				qi = 47044,	-- Stack of Macaroons (PQI!)
				coord = { 30.1, 71.9, KEZAN },
				groups = {
					objective(1, {	-- 0/1 Shiny Bling
						provider = { "i", 47045 },	-- Shiny Bling
						coord = { 35.0, 45.4, KEZAN },
						cr = 35126,	-- Gappy Silvertooth <Bling Merchant>
					}),
					objective(2, {	-- 0/1 Hip New Outfit
						provider = { "i", 47046 },	-- Hip New Outfit
						coord = { 37.4, 55.2, KEZAN },
						cr = 35128,	-- Szabo <Custom Clothier>
					}),
					objective(3, {	-- 0/1 Cool Shades
						provider = { "i", 47047 },	-- Cool Shades
						coord = { 40.4, 45.4, KEZAN },
						cr = 35130,	-- Missa Spekkies <Shades Peddler>
					}),
				},
			}),
			q(24488, {	-- The Replacements
				sourceQuest = 24567,	-- Report for Tryouts
				qg = 37106,	-- Coach Crosscheck
				coord = { 48.7, 57.7, KEZAN },
				groups = {
					objective(1, {	-- 0/6 Replacement Parts
						providers = {
							{ "i", 49752 },	-- Replacement Parts
							{ "o", 201603 },	-- Replacement Parts
						},
						coord = { 36.4, 55.0, KEZAN },
					}),
				},
			}),
			q(14116, {	-- The Uninvited Guest
				sourceQuest = 14115,	-- Pirate Party Crashers
				qg = 34668,	-- Sassy Hardwrench
				coord = { 56.4, 76.9, KEZAN },
			}),
			q(14075, {	-- Trouble in the Mines
				sourceQuest = 14138,	-- Taking Care of Business
				qg = 34872,	-- Foreman Dampwick
				coord = { 60.2, 74.5, KEZAN },
				groups = {
					objective(1, {	-- 0/6 Tunneling Worm slain
						provider = { "n", 34865 },	-- Tunneling Worm
						coord = { 71.6, 75.2, KEZAN },
					}),
					i(54292),	-- KTC Executive Slippers
					i(131856, {	-- Tunnel Worm Chestguard
						timeline = { ADDED_7_0_3 },
					}),
					i(54293),	-- Tunnel Worm Vest
				},
			}),
			q(14123, {	-- Waltz Right In
				sourceQuest = 14120,	-- A Bazillion Macaroons?!
				qg = 34693,	-- Slinky Sharpshiv
				coord = { 58.7, 74.1, KEZAN },
				groups = {
					objective(1, {	-- 0/1 Maldy's Falcon
						providers = {
							{ "i", 48937 },	-- Maldy's Falcon
							{ "o", 195515 },	-- Maldy's Falcon
						},
						coord = { 16.4, 45.9, KEZAN },
					}),
					objective(2, {	-- 0/1 The Goblin Lisa
						providers = {
							{ "i", 48939 },	-- The Goblin Lisa
							{ "o", 195516 },	-- The Goblin Lisa
						},
						coord = { 12.9, 35.5, KEZAN },
					}),
					objective(3, {	-- 0/1 The Ultimate Bomb
						providers = {
							{ "i", 48941 },	-- The Ultimate Bomb
							{ "o", 195518 },	-- The Ultimate Bomb
						},
						coord = { 19.9, 30.7, KEZAN },
					}),
				},
			}),
		}),
		n(VENDORS, {
			n(37761, {	-- Sally "Salvager" Sandscrew <Armor Vendor>
				coord = { 59.8, 72.6, KEZAN },
				sym = { { "sub", "common_vendor", 49884 } },	-- Sally "Salvager" Sandscrew <Armor Vendor>
			}),
		}),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.CATA, {
	m(THE_MAELSTROM, {
		m(KEZAN, {
			n(QUESTS, {
				q(14137, { timeline = { ADDED_4_0_3, REMOVED_7_0_3 } }),	-- Class Training (Tracking Event). Triggers after doing one of your class skill quests
				q(14114),	-- Kezan - The New You tracking event. Triggers after you complete "The New You"
				q(14139),	-- Kezan - Phase 1 complete. Triggers after turning in "Do it Yourself"
				q(14158),	-- Kezan - Phase 6 complete. Triggers when quest "447" becomes available
			}),
		}),
	}),
}));
