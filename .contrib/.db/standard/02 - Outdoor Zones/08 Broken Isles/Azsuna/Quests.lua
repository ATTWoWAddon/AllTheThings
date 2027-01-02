---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local THIS_QUEST_IS_AVAILABLE_IF_YOU_CHOSE_TO_DESCRIPTION = createLocalizationString({
	readable = "This quest is available if you chose to follow Altruis the Sufferer during the Demon Hu...",
	constant = "THIS_QUEST_IS_AVAILABLE_IF_YOU_CHOSE_TO_DESCRIPTION",
	export = true,
	text = {
		en = "This quest is available if you chose to follow Altruis the Sufferer during the Demon Hunter introduction quests.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果你在恶魔猎手初始任务中选择追随受难者奥图里斯，则可以接取此任务。",
		-- TODO: tw = "",
	},
});
local THIS_QUEST_IS_AVAILABLE_IF_YOU_CHOSE_TO_2F173_DESCRIPTION = createLocalizationString({
	readable = "This quest is available if you chose to follow Kayn Sunfury during the Demon Hunter int...",
	constant = "THIS_QUEST_IS_AVAILABLE_IF_YOU_CHOSE_TO_2F173_DESCRIPTION",
	export = true,
	text = {
		en = "This quest is available if you chose to follow Kayn Sunfury during the Demon Hunter introduction quests.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果你在恶魔猎手初始任务中选择追随凯恩·日怒，则可以接取此任务。",
		-- TODO: tw = "",
	},
});

maproot(BROKEN_ISLES, AZSUNA, {
	n(QUESTS, {
		q(38857, {	-- A Favor for Mr. Shackle
			provider = { "n", 88863 },	-- Seska Seafang
			coord = { 50.2, 61.0, AZSUNA },
			groups = {
				objective(1, {	-- 0/1 Cleave Thunderhill rescued
					provider = { "n", 93475 },	-- Cleave Thunderhill
					coord = { 48.8, 62.8, AZSUNA },
				}),
				objective(2, {	-- 0/1 Gentle Rosh rescued
					provider = { "n", 93487 },	-- Gentle Rosh
					coord = { 46.2, 59.0, AZSUNA },
				}),
				objective(3, {	-- 0/1 Grace the Green rescued
					provider = { "n", 93492 },	-- Grace the Green
					coord = { 51.4, 61.0, AZSUNA },
				}),
				i(200665, {	-- Seaweed Trimming Blade
					timeline = { ADDED_10_0_2 },
					classes = { EVOKER },
				}),
				i(133039),	-- Breath of Al'Akir
				i(133037),	-- Zandalari Voodoo Totem
				i(133036),	-- Ravenous Seed
				i(133035),	-- Myzrael Shard
				i(133034),	-- Were-Yeti Paw
				i(133033),	-- Sorcerer's Ember
				i(133032),	-- Fel-Fire Demon Claw
				i(133031),	-- Rare White Tiger Heart
				i(133030),	-- 'Procured' Kirin Tor Wand Tip
				i(133029),	-- Dathrohan's Signet
			},
		}),
		q(37991, {	-- Agapanthus
			sourceQuests = { 37853 },	-- The Death of the Eldest
			provider = { "n", 89795 },	-- Emmigosa
			coord = { 48.0, 27.1, AZSUNA },
		}),
		q(37492, {	-- A Rather Long Walk
			sourceQuests = { 37256 },	-- They Came From the Sea
			provider = { "n", 88798 },	-- Lady Irisse
			coord = { 47.0, 41.4, AZSUNA },
		}),
		q(42367, {	-- Arkethrax
			sourceQuests = { 42375 },	-- Eye See You
			provider = { "n", 107245 },	-- Marius Felbane
			coord = { 63.8, 28.8, AZSUNA },
			groups = {
				objective(1, {	-- 0/1 Arkethrax slain
					provider = { "n", 106583 },	-- Arkethrax
					coord = { 67.2, 30.4, AZSUNA },
				}),
				i(121480),	-- Felblaze Chain
				i(129171),	-- Band of Ingression
			},
		}),
		q(42694, {	-- Back from the Dead
			sourceQuests = {
				42692,	-- Children of Nar'thalas
				42693,	-- You Never Know Until You Scry
			},
			provider = { "n", 108328 },	-- Olothil Starlance
			coord = { 53.3, 45.4, AZSUNA },
			groups = {
				objective(1, {	-- 0/1 Use Scrying Orb
					provider = { "o", 251182 },	-- Scrying Orb
					coord = { 53.4, 45.4, AZSUNA },
				}),
				i(138820),	-- Starlance Pauldrons
				i(138821),	-- Starlance Mantle
				i(138822),	-- Starlance Shoulderpads
				i(138824),	-- Starlance Amice
				i(138823),	-- Starlance's Protective Ward
				i(138819),	-- Defiance of the Stalwart Survivors
				i(138837),	-- Ghostly Defenses
			},
		}),
		q(37507, {	-- Boss Whalebelly's in Charge
			sourceQuests = { 37496 },	-- Infiltrating Shipwreck Arena
			provider = { "n", 88873 },	-- Okuna Longtusk
			coord = { 50.0, 48.4, AZSUNA },
			groups = {
				objective(1, {	-- 0/1 Speak with Boss Whalebelly
					provider = { "n", 88908 },	-- Boss Whalebelly
					coord = { 49.0, 49.2, AZSUNA },
				}),
			},
		}),
		q(38407, {	-- Bottled Up
			qs = 122699,	-- Okuna's Message (QS!)
			coord = { 49.9, 40.5, AZSUNA },
		}),
		q(38203, {	-- Challiane Vineyards
			qgs = {
				91061,	-- Cellarman Voodani
				91065,	-- Cellarman Voodani
			},
			coords = {
				{ 40.8, 9.20, AZSUNA },
				{ 48.6, 12.2, AZSUNA },
			},
			groups = {
				objective(1, {	-- 0/1 Nightrose Recipe: Part 1, Ingredients
					provider = { "i", 122393 },	-- Nightrose Recipe: Part 1, Ingredients
					coord = { 47.2, 8.2, AZSUNA },
					cr = 90541,	-- Vintner Shalrala
				}),
				objective(2, {	-- 0/1 Nightrose Recipe: Part 2, Preparation
					provider = { "i", 122394 },	-- Nightrose Recipe: Part 2, Preparation
					coord = { 45.6, 12.6, AZSUNA },
					cr = 90537,	-- Vintner Liastrin
				}),
				objective(3, {	-- 0/1 Nightrose Recipe: Part 3, Instructions
					provider = { "i", 122395 },	-- Nightrose Recipe: Part 3, Instructions
					coord = { 43.0, 8.6, AZSUNA },
					cr = 90547,	-- Grand Vintner Valiana
				}),
				--
				i(121493),	-- Liastrin's Wine Taster
				i(121489),	-- Valiana's Secret Recipe
				i(121491),	-- Shalrala's Engraved Goblet
				i(132968),	-- Vintner's Wristwraps
				i(132967),	-- Cooper's Bindings
				i(132966),	-- Oenologer's Protection Bands
				i(132965),	-- Wine-Resistant Bracers
			},
		}),
		q(42692, {	-- Children of Nar'thalas
			provider = { "n", 89326 },	-- Kallistia Starlance
			coord = { 53.3, 45.4, AZSUNA },
		}),
		q(42567, {	-- Cursed to Wither
			sourceQuests = {
				38014,	-- Feasting on the Dragon
				38015,	-- On the Brink
			},
			provider = { "n", 90738 },	-- Stellagosa
			coord = { 49.9, 26.6, AZSUNA },
		}),
		q(37449, {	-- Dark Revelations
			sourceQuests = {
				37450,	-- Saving Stellagosa
				37656,	-- Fel Machinations
			},
			provider = { "n", 90474 },	-- Kor'vas Bloodthorn
			coord = { 37.6, 57.6, AZSUNA },
			groups = {
				objective(1, {	-- 0/1 Nightglaive the Traitor slain
					provider = { "n", 90621 },	-- Nightglaive the Traitor <Felsworn>
					coord = { 35.4, 52.6, AZSUNA },
				}),
				i(132984),	-- Abandoned Highborne Mana Crystal
				i(132985),	-- Blood of the Vanquished Highborne
				i(133002),	-- Coalesced Shadows
				i(132996),	-- Cursed Felstalker Flesh
				i(132987),	-- Everburning Ruin Ember
				i(132995),	-- Faronaar Arcane Power-Core
				i(132990),	-- Fel-Resistant Clipping
				i(132989),	-- Legion Iron Nugget
				i(132991),	-- Mortiferous' Corruption
				i(132993),	-- Nethrandamus' Zephyr
				i(132999),	-- Preserved Highborne Warrior's Fist
				i(133001),	-- Soul Fragment of Faronaar Innocent
				i(133000),	-- Stalwart Faronaar Keystone
				i(133004),	-- Swirling Demonic Whispers
				i(132988),	-- The Dreadlord's Chill Eye
				i(132998),	-- The Sufferer's Fury
			},
		}),
		q(37653, {	-- Demon Souls
			sourceQuests = {
				38834,	-- Into the Fray (Non-DH version)
				44137,	-- Into the Fray (DH version)
			},
			provider = { "n", 89398 },	-- Allari the Souleater
			coord = { 43.2, 43.1, AZSUNA },
			groups = {
				objective(1, {	-- 0/8 Demon souls trapped
					provider = { "i", 122100 },	-- Soul Gem
				}),
			},
		}),
		q(37736, {	-- Dressing With Class
			sourceQuests = { 37468 },	-- Into the Academy
			provider = { "n", 89660 },	-- Thyrillion
			coord = { 53.4, 48.9, 631 },	-- Nar'thalas Academy
			groups = {
				objective(1, {	-- 0/1 Nar'thalas Academy Hat
					providers = {
						{ "i", 120947 },	-- Nar'thalas Academy Hat
						{ "o", 239744 },	-- Nar'thalas Academy Hat
					},
					coords = {
						{ 55.8, 55.4, 631 },
						{ 56.0, 55.7, 631 },
						{ 56.4, 57.5, 631 },
						{ 56.5, 56.2, 631 },
					},
				}),
				objective(2, {	-- 0/1 Nar'thalas Academy Robes
					provider = { "i", 120948 },	-- Nar'thalas Academy Robes
				}),
				objective(3, {	-- 0/1 Nar'thalas Academy Wand
					providers = {
						{ "i", 120949 },	-- Nar'thalas Academy Wand
						{ "o", 239745 },	-- Nar'thalas Academy Wand
					},
					coords = {
						{ 65.4, 72.0, 631 },
						{ 66.2, 73.9, 631 },
						{ 66.7, 74.1, 631 },
					},
				}),
				objective(4, {	-- 0/1 Nar'thalas Academy Spellbook
					providers = {
						{ "i", 120946 },	-- Nar'thalas Academy Spellbook
						{ "o", 238940 },	-- Academy Bookshelf
					},
					coords = {
						{ 54.4, 50.6, 631 },
						{ 54.8, 51.3, 631 },
						{ 54.8, 52.5, 631 },
						{ 55.9, 52.9, 631 },
					},
				}),
				i(138873),	-- Mystical Frosh Hat (TOY!)
			},
		}),
		q(38286, {	-- Eye of Azshara: Wrath of Azshara
			sourceQuests = { 37470 },	-- The Head of the Snake
			provider = { "n", 91403 },	-- Prince Farondis
			coord = { 61.7, 41.1, AZSUNA },
			groups = {
				objective(2, {	-- 0/1 Warlord Parjesh slain
					provider = { "n", 91784 },	-- Warlord Parjesh
				}),
				objective(3, {	-- 0/1 Wrath of Azshara slain
					provider = { "n", 96028 },	-- Wrath of Azshara
				}),
			},
		}),
		q(42375, {	-- Eye See You
			sourceQuests = { 42372 },	-- Felblaze Ingress
			provider = { "n", 107244 },	-- Tehd Shoemaker
			coord = { 63.8, 29.0, AZSUNA },
			groups = {
				objective(1, {	-- 0/1 Eye of Kilrogg slain
					provider = { "n", 107252 },	-- Eye of Kilrogg <Tehd's Companion>
					coord = { 63.8, 29.0, AZSUNA },
				}),
			},
		}),
		q(40794, {	-- Fate of the Queen's Reprisal (A)
			sourceQuests = { 37659 },	-- The Captain's Foot Locker
			provider = { "o", 239328 },	-- Captain's Foot Locker
			coord = { 65.6, 56.8, AZSUNA },
			races = ALLIANCE_ONLY,
			groups = {
				i(122570),	-- Captain's Log of the Queen's Reprisal (QI!)
				--
				i(121482),	-- Cloak of the Greywatch
				i(138857),	-- SI:7 Standard Issue Vest
				i(138856),	-- Alliance Auxillary Hauberk
				i(138855),	-- Alliance Crusader's Breastplate
				i(138858),	-- Stormwind Clergy Vestments
			},
		}),
		q(42244, {	-- Fate of the Queen's Reprisal (H)
			sourceQuests = { 37659 },	-- The Captain's Foot Locker
			provider = { "o", 239328 },	-- Captain's Foot Locker
			coord = { 65.6, 56.8, AZSUNA },
			races = HORDE_ONLY,
			groups = {
				i(122570),	-- Captain's Log of the Queen's Reprisal (QI!)
				--
				i(138859),	-- Royal Apothecary Robe
				i(121488),	-- Royal Apothecary Drape
				i(138862),	-- Decorated Deathstalker Jerkin
				i(138861),	-- Troll Auxillary Chainmail
				i(138860),	-- Kor'kron Breastplate
			},
		}),
		q(38014, {	-- Feasting on the Dragon
			sourceQuests = { 37862 },	-- Still Alive
			provider = { "n", 102988 },	-- Archmage Khadgar
			coord = { 49.7, 26.8, AZSUNA },
			groups = {
				objective(1, {	-- 0/15 Withered slain at Azurewing Repose
					providers = {
						{ "n", 91156 },	-- Withered Exile
						{ "n", 91157 },	-- Withered Outcast
						{ "n", 103208 },	-- Withered Skulker
					},
					coords = {
						{ 47.2, 26.6, AZSUNA },
						{ 48.6, 27.8, AZSUNA },
					},
				}),
				i(121435),	-- Leywalker Robe
				i(121418),	-- Ruin-Stalker Vest
				i(121417),	-- Seaspray Vest
				i(121416),	-- Nar'thalas Chestplate
				i(132914),	-- Leywalker Handwraps
				i(132915),	-- Ruin-Stalker Grips
				i(132916),	-- Seaspray Grips
				i(132917),	-- Nar'thalas Grips
			},
		}),
		q(42372, {	-- Felblaze Ingress
			provider = { "n", 106915 },	-- Marius Felbane
			coord = { 50.4, 30.6, AZSUNA },
			isBreadcrumb = true,
		}),
		q(45127, {	-- Fel-Crossed Lovers
			sourceQuests = { 45126 },	-- Unlikely Seduction
			provider = { "n", 116189 },	-- Levia Laurence
			coord = { 25.6, 57.6, AZSUNA },
			classes = {
				DRUID,			-- Feral
				DEATHKNIGHT,	-- Unholy
				MAGE,			-- Fire
				ROGUE,			-- Outlaw
				SHAMAN,			-- Elemental
				WARRIOR,		-- Fury
			},
			lvl = 110,
		}),
		q(37656, {	-- Fel Machinations
			sourceQuests = {
				36920,	-- From Within (Non-DH Version)
				40815,	-- From Within (DH - Altruis)
				44140,	-- From Within (DH - Kayn)
			},
			provider = { "n", 90474 },	-- Kor'vas Bloodthorn
			coord = { 41.2, 50.5, AZSUNA },
			groups = {
				objective(1, {	-- 0/6 Demon Hunters freed
					provider = { "n", 90487 },	-- Demon Hunter <Illidari>
					coord = { 39.0, 47.6, AZSUNA },
				}),
			},
		}),
		q(36920, {	-- From Within (Non-DH version)
			sourceQuests = { 37660 },	-- The Scythe of Souls
			provider = { "n", 89362 },	-- Kayn Sunfury
			coord = { 43.5, 43.4, AZSUNA },
			classes = exclude(DEMONHUNTER, ALL_CLASSES),
		}),
		q(40815, {	-- From Within (DH version, must choose Altruis)
			description = THIS_QUEST_IS_AVAILABLE_IF_YOU_CHOSE_TO_DESCRIPTION,
			sourceQuests = { 37660 },	-- The Scythe of Souls
			provider = { "n", 101927 },	-- Altruis the Sufferer
			classes = { DEMONHUNTER },
		}),
		q(44140, {	-- From Within (DH version, must choose Kayn)
			description = THIS_QUEST_IS_AVAILABLE_IF_YOU_CHOSE_TO_2F173_DESCRIPTION,
			sourceQuests = { 37660 },	-- The Scythe of Souls
			provider = { "n", 89362 },	-- Kayn Sunfury
			coord = { 43.5, 43.4, AZSUNA },
			classes = { DEMONHUNTER },
		}),
		q(37678, {	-- Hit the Books
			sourceQuests = { 37468 },	-- Into the Academy
			provider = { "n", 89849 },	-- Andellis
			coord = { 53.4, 48.9, 631 },	-- Nar'thalas Academy
			groups = {
				objective(1, {	-- 0/3 Ancient Tome slain
					provider = { "n", 89834 },	-- Ancient Tome
					coord = { 53.2, 39.8, AZSUNA },
				}),
				i(138843),	-- The Librarian's Handwraps
				i(138842),	-- Bookbinding Wraps
				i(138841),	-- Shark-Link Gloves
				i(138840),	-- Fortified Librarian's Grips
				i(138844),	-- Academy Girdle
				i(138847),	-- Academy Cord
				i(138846),	-- Academy Belt
				i(138845),	-- Academy Chain
			},
		}),
		q(42756, {	-- Hunger's End
			sourceQuests = { 42567 },	-- Cursed to Wither
			provider = { "n", 91131 },	-- Runas the Shamed
			coord = { 48.2, 22.7, AZSUNA },
			groups = {
				objective(1, {	-- 0/1 Orbyth slain
					providers = {
						{ "n", 91155 },	-- Orbyth
						{ "n", 108721 },	-- Ael'Yith <Nightborne Prince>
					},
					coord = { 48.2, 27.0, AZSUNA },
				}),
				i(200653, {	-- Azure Staff of Arcana
					timeline = { ADDED_10_0_2 },
					classes = { EVOKER },
				}),
				i(133016),	-- Azurewing Guile
				i(133014),	-- Senegos' Despair
				i(133013),	-- Reinvigorating Crystal
				i(133012),	-- Senegos' Resolve
				i(133011),	-- Leyhollow Frost
				i(133010),	-- Azure Flame
				i(133009),	-- Corrupted Ley-Crystal
				i(133008),	-- Azurewing Blood
				i(133007),	-- Everlasting Construct Core
				i(133006),	-- Blessed Llothien Stone
				i(133050),	-- Gale of the Blues
				i(133048),	-- Wretched Draining Essence
				i(133047),	-- Crystallized Whelp Egg
				i(133046),	-- Fortified Ancient Dragonscale
				i(133045),	-- Senegos' Breath
				i(133044),	-- Stellagosa's Rage
				i(133043),	-- Fel-Touched Mana Gems
				i(133042),	-- Ley-Infused Blood
				i(133041),	-- Radiating Ley Crystal
				i(133040),	-- Teardrop of Elune
			},
		}),
		q(37496, {	-- Infiltrating Shipwreck Arena
			sourceQuests = { 38407 },	-- Bottled Up
			provider = { "n", 88798 },	-- Lady Irisse
			coord = { 47.0, 41.4, AZSUNA },
		}),
		q(37468, {	-- Into the Academy
			sourceQuests = { 37467 },	-- The Walk of Shame
			provider = { "n", 88890 },	-- Prince Farondis
			coord = { 54.2, 42.0, AZSUNA },
		}),
		q(38834, {	-- Into the Fray (Non-DH version)
			sourceQuests = { 41220 },	-- Down to Azsuna
			provider = { "n", 93337 },	-- Archmage Khadgar
			coord = { 45.1, 42.9, AZSUNA },
			classes = exclude(DEMONHUNTER, ALL_CLASSES),
		}),
		q(44137, {	-- Into the Fray (DH version)
			sourceQuests = { 41220 },	-- Down to Azsuna
			provider = { "n", 93337 },	-- Archmage Khadgar
			coord = { 45.1, 42.9, AZSUNA },
			classes = { DEMONHUNTER },
		}),
		q(38443, {	-- Journey to the Repose
			sourceQuests = { 37449 },	-- Dark Revelations
			provider = { "n", 93326 },	-- Archmage Khadgar
			coord = { 43.5, 43.4, AZSUNA },
		}),
		q(37528, {	-- Let Sleeping Giants Lie
			sourceQuests = { 37507 },	-- Boss Whalebelly's in Charge
			provider = { "n", 88873 },	-- Okuna Longtusk
			coord = { 50.0, 48.4, AZSUNA },
			groups = {
				objective(1, {	-- 0/1 Giants' Stash of Weapons
					providers = {
						{ "i", 120181 },	-- Giants' Stash of Weapons
						{ "o", 236931 },	-- Giants' Stash of Weapons
					},
					coord = { 49.3, 50.7, AZSUNA },
				}),
			},
		}),
		q(38460, {	-- Let's Make A Deal
			sourceQuests = { 42238 },	-- Missing Demon
			provider = { "n", 91166 },	-- Daglop
			coord = { 62.0, 51.3, AZSUNA },
			groups = {
				objective(1, {	-- 0/1 Daglop's Contract Signed
					provider = { "n", 91166 },	-- Daglop
					coord = { 62.4, 51.4, AZSUNA },
				}),
			},
		}),
		q(37960, {	-- Leyline Abuse
			sourceQuests = { 37857 },	-- Runas Knows the Way
			qgs = {
				89978,	-- Projection of Senegos
				90569,	-- Projection of Senegos
			},
			coord = { 53.4, 16.3, AZSUNA },
			groups = {
				objective(1, {	-- 0/1 Tyndrissen slain
					provider = { "n", 90390 },	-- Tyndrissen
					coord = { 57.6, 15.8, AZSUNA },
				}),
				objective(2, {	-- 0/1 Ishkaneth slain
					provider = { "n", 90389 },	-- Ishkaneth
					coord = { 56.6, 17.6, AZSUNA },
				}),
			},
		}),
		q(37657, {	-- Making the World Safe for Profit
			provider = { "n", 91419 },	-- Mr. Shackle
			coord = { 56.5, 59.5, AZSUNA },
			groups = {
				objective(1, {	-- 0/12 Gilblin & Makrura slain
					providers = {
						{ "n", 89053 },	-- Mak'rana Warrior
						{ "n", 89284 },	-- Bitterbrine Saltcaster
						{ "n", 112423 },	-- Murkmouth Garbagemancer
						{ "n", 89283 },	-- Bitterbrine Venomer
						{ "n", 89286 },	-- Mak'rana Elder
						{ "n", 112424 },	-- Murkmouth Poop-Handler
					},
				}),
				i(138852),	-- Gilnean Fleece Pantaloons
				i(138851),	-- Corsair's Britches
				i(138850),	-- Standard Earthen Ring Regalia
				i(138848),	-- Kul'Tiras Marine's Greaves
				i(129170),	-- Trader's Band
				i(133549, {	-- Muck-Covered Shoes
					i(133548),	-- High Parson's Slippers
					i(133547),	-- Freebooter Captain's Boots
					i(133546),	-- Croc-Resistant Waders
					i(133544),	-- Kul'Tiras Dress Sabatons
				}),
			},
		}),
		q(37654, {	-- Maritime Law
			provider = { "n", 91419 },	-- Mr. Shackle
			coord = { 56.5, 59.5, AZSUNA },
		}),
		q(38232, {	-- Minion! Kill Them!
			sourceQuests = { 38460 },	-- Let's Make A Deal
			provider = { "n", 91166 },	-- Daglop
			coord = { 62.8, 51.4, AZSUNA },
			groups = {
				objective(1, {	-- 0/20 Fistful of Feathers
					provider = { "i", 122445 },	-- Fistful of Feathers
					crs = {
						105838,	-- Redcrested Heron
						109351,	-- Veil Prowler
					},
				}),
				objective(2, {	-- 0/3 Shadowhorn
					provider = { "i", 122446 },	-- Shadowhorn
					coord = { 67.2, 46.0, AZSUNA },
					cr = 109349,	-- Veil Shadowrunner
				}),
				objective(3, {	-- 0/8 Wild Olive
					providers = {
						{ "i", 122447 },	-- Wild Olive
						{ "o", 240346 },	-- Olive Sprig
					},
				}),
			},
		}),
		q(42238, {	-- Missing Demon
			provider = { "n", 106914 },	-- Tehd Shoemaker
			coord = { 50.4, 30.6, AZSUNA },
			isBreadcrumb = true,
		}),
		q(37536, {	-- Morale Booster
			sourceQuests = { 37510 },	-- Sternfathom's Champion
			provider = { "n", 88923 },	-- Sternfathom
			coord = { 47.9, 48.7, AZSUNA },
			groups = {
				i(133828),	-- Recipe: Fighter Chow [Rank 1] (RECIPE!)
			},
		}),
		q(37486, {	-- Nar'thalas Still Suffers
			sourceQuests = { 37497 },	-- Trailing the Tidestone
			provider = { "n", 88867 },	-- Prince Farondis
			coord = { 51.7, 44.2, AZSUNA },
			groups = {
				objective(1, {	-- 0/1 Athissa defeated
					provider = { "n", 88091 },	-- Athissa <Tidemistress of the Hatecoil>
					coord = { 55.6, 48.2, AZSUNA },
				}),
				i(121487),	-- Nar'thalas Protector's Cape
				i(132911),	-- Seal of House Farondis
			},
		}),
		q(37542, {	-- No Time for Tryouts
			sourceQuests = { 37507 },	-- Boss Whalebelly's in Charge
			provider = { "n", 88873 },	-- Okuna Longtusk
			coord = { 50.0, 48.4, AZSUNA },
			groups = {
				objective(1, {	-- 0/1 Give Ooker Dooker a beatdown
					provider = { "n", 89082 },	-- Ooker Dooker <Sternfathom's Champion>
					coord = { 49.2, 46.8, AZSUNA },
				}),
				i(121492),	-- Shiny Ookin' Bauble
				i(121494),	-- Mundane Ookin' Curio
				i(121490),	-- Precious Ookin' Coin
				i(132954),	-- Polished Dookin Ring
			},
		}),
		q(38015, {	-- On the Brink
			sourceQuests = { 37862 },	-- Still Alive
			provider = { "n", 90738 },	-- Stellagosa
			coord = { 50.0, 26.5, AZSUNA },
			qi = 138146,	-- Radiant Ley Crystal (PQI!)
			groups = {
				objective(1, {	-- 0/1 Heal Cedonu
					provider = { "n", 107962 },	-- Cedonu
					coord = { 48.6, 27.8, AZSUNA },
				}),
				objective(2, {	-- 0/1 Heal Kharmeera
					provider = { "n", 107963 },	-- Kharmeera <Enchantress>
					coord = { 47.2, 26.4, AZSUNA },
				}),
				objective(3, {	-- 0/1 Heal Emmigosa
					provider = { "n", 107961 },	-- Emmigosa
					coord = { 48.0, 27.2, AZSUNA },
				}),
				objective(4, {	-- 0/1 Heal Berazus
					provider = { "n", 107964 },	-- Berazus
					coord = { 49.6, 25.0, AZSUNA },
				}),
				--
				i(129178),	-- Emmigosa (PET!)
			},
		}),
		q(37257, {	-- Our Very Bones
			sourceQuests = { 37733 },	-- Prince Farondis
			provider = { "n", 88115 },	-- Prince Farondis
			coord = { 46.9, 41.2, AZSUNA },
			groups = {
				objective(1, {	-- 0/55 Pilfered Night Elf Bone
					provider = { "i", 120080 },	-- Pilfered Night Elf Bone
					crs = {
						88099,	-- Salteye Hookblade
						88101,	-- Salteye Tide-Shaman
						107439,	-- Salteye Beastfeeder
						109174,	-- Salteye Spearguard
						113866,	-- Salteye Clam Vanquisher
					},
				}),
				--
				i(121432),	-- Leywalker Leggings
				i(121434),	-- Ruin-Stalker Breeches
				i(121433),	-- Seaspray Leggings
				i(121431),	-- Nar'thalas Legguards
				i(132941),	-- Traitorous Robe
				i(132939),	-- Nightglaive's Vest
				i(132938),	-- Apostate's Hauberk
				i(132937),	-- Traitor's Bane Breastplate
			},
		}),
		q(37729, {	-- Pop Quiz: Advanced Rune Drawing
			sourceQuests = { 42371 },	-- Study Hall: Combat Research
			provider = { "n", 89661 },	-- Instructor Nidriel
			coord = { 29.5, 42.6, 631 },	-- Nar'thalas Academy
		}),
		q(37728, {	-- Presentation is Everything
			sourceQuests = { 37256 },	-- They Came From the Sea
			provider = { "n", 89341 },	-- Magister Garuhod
			coord = { 47.0, 41.3, AZSUNA },
			groups = {
				objective(1, {	-- 0/1 The Six Eyes of Gangamesh
					provider = { "i", 120940 },	-- The Six Eyes of Gangamesh
					coord = { 51.6, 32.6, AZSUNA },
					cr = 89653,	-- Gangamesh
				}),
			},
		}),
		q(37733, {	-- Prince Farondis
			sourceQuests = { 37256 },	-- They Came From the Sea
			provider = { "n", 89023 },	-- Nightwatcher Idri
			coord = { 48.4, 34.4, AZSUNA },
		}),
		q(42368, {	-- Quantity over Quality
			sourceQuests = { 42375 },	-- Eye See You
			provider = { "n", 107245 },	-- Marius Felbane
			coord = { 63.8, 28.8, AZSUNA },
			groups = {
				objective(1, {	-- 0/10 Felblaze demons slain
					providers = {
						{ "n", 92445 },	-- Felguard Invader
						{ "n", 92450 },	-- Eredar Riftweaver
						{ "n", 106583 },	-- Arkethrax
						{ "n", 92447 },	-- Chaos Spawn
						{ "n", 92630 },	-- Dreadfang Skyterror
					},
				}),
			},
		}),
		q(37658, {	-- Reignite the Wards
			sourceQuests = {
				38834,	-- Into the Fray (Non-DH version)
				44137,	-- Into the Fray (DH version)
			},
			provider = { "n", 90317 },	-- Jace Darkweaver
			coord = { 43.1, 43.6, AZSUNA },
			groups = {
				objective(1, {	-- 0/1 South Ward reignited
					provider = { "o", 239452 },	-- Demon Ward
					coord = { 42.3, 46.3, AZSUNA },
				}),
				objective(2, {	-- 0/1 West Ward reignited
					provider = { "o", 239984 },	-- Demon Ward
					coord = { 41.8, 44.7, AZSUNA },
				}),
				objective(3, {	-- 0/1 North Ward reignited
					provider = { "o", 239985 },	-- Demon Ward
					coord = { 42.3, 43.4, AZSUNA },
				}),
				i(141623),	-- Demon Warding Halo
				i(141622),	-- Guise of the Demon Warder
				i(141621),	-- Helmet of Demon Warding
				i(141620),	-- Demon Warder Helm
				i(141628),	-- Soul-Stealer's Leggings
				i(141627),	-- Leggings of the Soul-Trapper
				i(141626),	-- Soul-Stealer's Chain Pants
				i(141625),	-- Soul-Trapper's Greaves
			},
		}),
		q(37538, {	-- Round 1, Fight!
			sourceQuests = { 37536 },	-- Morale Booster
			provider = { "n", 89048 },	-- Sternfathom
			coord = { 47.9, 48.7, AZSUNA },
			groups = {
				objective(2, {	-- 0/1 Boss Whalebelly defeated
					provider = { "n", 89050 },	-- Boss Whalebelly
					coord = { 48.2, 49.0, AZSUNA },
				}),
				objective(3, {	-- 0/1 Captain Feargus slain
					provider = { "n", 89056 },	-- Captain Feargus <Brashtide Pirate>
					coord = { 48.0, 49.0, AZSUNA },
				}),
				i(121438),	-- Leywalker Amice
				i(121436),	-- Ruin-Stalker Spaulders
				i(121439),	-- Seaspray Mantle
				i(121437),	-- Nar'thalas Pauldrons
				i(132901),	-- Combatant's Halo
				i(132899),	-- Pit-Fighter's Headgear
				i(132900),	-- Scrapper's Coif
				i(132902),	-- Pit-Brawler's Helm
			},
		}),
		q(37857, {	-- Runas Knows the Way
			sourceQuests = {
				37957,	-- Runas the Shamed
				37859,	-- The Consumed
			},
			provider = { "n", 90383 },	-- Runas the Shamed
			coord = { 49.1, 16.1, AZSUNA },
			groups = {
				objective(1, {	-- 0/1 Follow Runas
					provider = { "n", 90406 },	-- Runas the Shamed
				}),
			},
		}),
		q(37957, {	-- Runas the Shamed
			sourceQuests = { 37858 },	-- Stellagosa
			provider = { "n", 90065 },	-- Stellagosa
			coord = { 46.6, 15.7, AZSUNA },
			groups = {
				objective(1, {	-- 0/1 Runas the Shamed slain
					provider = { "n", 90372 },	-- Runas the Shamed
					coord = { 42.8, 17.4, AZSUNA },
				}),
				i(132971),	-- Nightfallen's Desperation
				i(132970),	-- Runas' Nearly Depleted Ley Crystal
				i(132969),	-- Talisman of the Lost Blue Flight
				i(132975),	-- Nightfallen Mantle
				i(132974),	-- Mana-Stalker Shoulderpads
				i(132973),	-- Whelp Protector's Mantle
				i(132972),	-- Azure Champion's Pauldrons
			},
		}),
		q(37530, {	-- Save Yourself
			sourceQuests = { 37469 },	-- The Tidestone: Shattered
			provider = { "n", 89009 },	-- Prince Farondis
			coord = { 57.8, 43.3, AZSUNA },
			groups = {
				i(121420),	-- Leywalker Treads
				i(121422),	-- Ruin-Stalker Boots
				i(121421),	-- Seaspray Sabatons
				i(121419),	-- Nar'thalas Warboots
				i(132946),	-- Leywalker Pants
				i(132945),	-- Ruin-Stalker Pants
				i(132944),	-- Seaspray Pants
				i(132942),	-- Nar'thalas Greaves
			},
		}),
		q(37450, {	-- Saving Stellagosa
			sourceQuests = {
				36920,	-- From Within (Non-DH Version)
				40815,	-- From Within (DH - Altruis)
				44140,	-- From Within (DH - Kayn)
			},
			provider = { "n", 90474 },	-- Kor'vas Bloodthorn
			coord = { 41.2, 50.5, AZSUNA },
			groups = {
				objective(1, {	-- 0/1 Find Stellagosa
					provider = { "n", 90546 },	-- Stellagosa
					coord = { 37.8, 57.8, AZSUNA },
				}),
				objective(2, {	-- 0/1 Lykill's Key
					provider = { "i", 120359 },	-- Lykill's Key
					coord = { 40.4, 56.4, AZSUNA },
					cr = 86535,	-- Overseer Lykill
				}),
				objective(3, {	-- 0/3 Chains unlocked
					provider = { "o", 239455 },	-- Fel Lock
					coord = { 38.0, 58.2, AZSUNA },
				}),
				i(132961),	-- Cape of Azure Fury
				i(132964),	-- Stellagosa's Breath
				i(132962),	-- The Jailer's Key
				i(132963),	-- Young Drake's Impulse
			},
		}),
		q(42220, {	-- Shipwrecked Sailors (A)
			coord = { 58.9, 57.8, AZSUNA },
			races = ALLIANCE_ONLY,
			groups = {
				objective(1, {	-- 0/10 Queen's Reprisal Sailors slain
					providers = {
						{ "n", 89289 },	-- Queen's Reprisal Sailor
						{ "n", 89290 },	-- Queen's Reprisal Sailor
					},
					coord = { 61.4, 60.6, AZSUNA },
				}),
			},
		}),
		q(42268, {	-- Shipwrecked Sailors (H)
			coord = { 58.9, 57.8, AZSUNA },
			races = HORDE_ONLY,
		}),
		q(37858, {	-- Stellagosa
			sourceQuests = { 37856 },	-- The Withered
			provider = { "n", 89978 },	-- Projection of Senegos
			coord = { 49.1, 16.4, AZSUNA },
			isBreadcrumb = true,
		}),
		q(37510, {	-- Sternfathom's Champion
			sourceQuests = {
				37528,	-- Let Sleeping Giants Lie
				37542,	-- No Time for Tryouts
			},
			provider = { "n", 88873 },	-- Okuna Longtusk
			coord = { 50.0, 48.4, AZSUNA },
		}),
		q(37862, {	-- Still Alive
			sourceQuests = { 37861 },	-- THe Nightborne Prince
			provider = { "n", 107995 },	-- Stellagosa
			coord = { 57.5, 13.4, AZSUNA },
			-- may also require "You Scratch My Back..."
			groups = {
				objective(1, {	-- 0/1 Stellagosa slain
					provider = { "n", 107995 },	-- Stellagosa
					coord = { 57.4, 13.4, AZSUNA },
				}),
			},
		}),
		q(42371, {	-- Study Hall: Combat Research
			sourceQuests = { 42370 },	-- Wanding 101
			provider = { "n", 107334 },	-- Sythorne
			coord = { 30.9, 44.6, 631 },	-- Nar'thalas Academy
			groups = {
				objective(1, {	-- 0/1 Encyclopedia Azsunica (K-M)
					providers = {
						{ "i", 137423 },	-- Encyclopedia Azsunica (K-M)
						{ "o", 250373 },	-- Encyclopedia Azsunica (K-M)
					},
					coords = {
						{ 26.4, 46.9, 631 },
						{ 26.8, 47.5, 631 },
						{ 27.0, 46.9, 631 },
					},
				}),
				objective(3, {	-- 0/1 Kobold Drawing slain
					provider = { "n", 107301 },	-- Kobold Drawing
					coord = { 51.0, 36.6, AZSUNA },
				}),
				objective(4, {	-- 0/1 Courtship Rituals of the Skrog
					providers = {
						{ "i", 137422 },	-- Courtship Rituals of the Skrog
						{ "o", 250372 },	-- Courtship Rituals of the Skrog
					},
					coords = {
						{ 26.9, 48.6, 631 },
						{ 27.3, 47.4, 631 },
						{ 27.5, 48.0, 631 },
					},
				}),
				objective(6, {	-- 0/1 Sea Skrog Drawing slain
					provider = { "n", 107300 },	-- Sea Skrog Drawing
					coord = { 51.0, 36.6, AZSUNA },
				}),
				objective(7, {	-- 0/1 Draconic Compendium, Volume III
					providers = {
						{ "i", 137426 },	-- Draconic Compendium, Volume III
						{ "o", 250374 },	-- Draconic Compendium, Volume III
					},
					coords = {
						{ 27.3, 47.1, 631 },
						{ 27.5, 46.4, 631 },
					},
				}),
				objective(9, {	-- 0/1 Senegos Drawing slain
					provider = { "n", 107299 },	-- Senegos Drawing
					coord = { 51.0, 36.6, AZSUNA },
				}),
			},
		}),
		q(37659, {	-- The Captain's Foot Locker
			sourceQuests = { 37654 },	-- Maritime Law
			provider = { "n", 106881 },	-- Looper Allen
			coord = { 64.2, 56.0, AZSUNA },
		}),
		q(37859, {	-- The Consumed
			sourceQuests = { 37855 },	-- The Last of the Last
			provider = { "n", 90423 },	-- Mana-Drained Whelpling
			coord = { 49.3, 15.6, AZSUNA },
			groups = {
				objective(1, {	-- 0/1 Dim Ley Crystal
					providers = {
						{ "i", 122188 },	-- Dim Ley Crystal
						{ "o", 240033 },	-- Dim Ley Crystal
					},
					coords = {
						{ 46.8, 14.9, AZSUNA },
						{ 47.2, 14.4, AZSUNA },
						{ 49.6, 15.4, AZSUNA },
					},
				}),
				objective(2, {	-- 0/10 Mana-Drained Whelpling revived
					provider = { "n", 90167 },	-- Mana-Drained Whelpling
					coord = { 49.4, 15.6, AZSUNA },
				}),
			},
		}),
		q(37853, {	-- The Death of the Eldest
			sourceQuests = { 38443 },	-- Journey to the Repose
			provider = { "n", 93354 },	-- Archmage Khadgar
			coord = { 47.9, 27.2, AZSUNA },
			groups = {
				o_repeated({	-- Exposed Ley Crystal
					coords = {
						{ 49.5, 21.8, AZSUNA },
						{ 49.8, 20.8, AZSUNA },
					},
					groups = {
						i(122095),	-- Crackling Leyworm Core (QI!)
						o(239907),	-- Exposed Ley Crystal
						o(241912),	-- Exposed Ley Crystal
						o(241913),	-- Exposed Ley Crystal
					},
				}),
			},
		}),
		q(37518, {	-- The Haunted Halls
			sourceQuests = {
				37736,	-- Dressing With Class
				37678,	-- Hit the Books
			},
			provider = { "n", 89660 },	-- Thyrillion
			coord = { 53.5, 47.8, 631 },	-- Nar'thalas Academy
		}),
		q(37730, {	-- The Headmistress' Keys
			sourceQuests = { 37729 },	-- Pop Quiz: Advanced Rune Drawing
			provider = { "n", 89661 },	-- Instructor Nidriel
			coord = { 29.5, 42.6, 631 },	-- Nar'thalas Academy
			groups = {
				objective(1, {	-- 0/1 Tidestone Vault Key
					provider = { "i", 120169 },	-- Tidestone Vault Key
					cr = 88859,	-- Elya Azuremoon <Academy Headmistress>
				}),
				--
				i(121484),	-- Psychotic Scholar's Chain
				i(132910),	-- Leywalker Bracers
				i(132909),	-- Ruin-Stalker Bindings
				i(132908),	-- Seaspray Bracers
				i(132907),	-- Nar'thalas Bracers
			},
		}),
		q(37470, {	-- The Head of the Snake
			sourceQuests = { 37530 },	-- Save Yourself
			provider = { "n", 89009 },	-- Prince Farondis
			coord = { 57.8, 43.4, AZSUNA },
			groups = {
				objective(1, {	-- 0/1 Athissa slain
					provider = { "n", 88855 },	-- Athissa <Tidemistress of the Hatecoil>
					coord = { 62.6, 41.2, AZSUNA },
				}),
				i(133028),	-- Gale of Azshara
				i(133026),	-- Cursed Dissection Blade
				i(133025),	-- Enchanted El'dranil Frond
				i(133024),	-- Oracle's Sharpening Stone
				i(133023),	-- Depths Shard Ice Crystal
				i(133022),	-- Eternal Mage Flame
				i(133020),	-- Blood of the Snake
				i(133019),	-- Jewel of Nar'thalas
				i(133061),	-- Heron's Grace
				i(133059),	-- Corrupted Farondis House Insignia
				i(133058),	-- Life-Giving Pearl
				i(133057),	-- Etched Talisman of Nar'thalas
				i(133056),	-- Azshara's Tempest
				i(133055),	-- Azshara's Ire
				i(133053),	-- Resilient Skrog Blood
				i(133052),	-- Instructor's Crystal Head
			},
		}),
		q(37959, {	-- The Hunger Returns
			sourceQuests = { 37857 },	-- Runas Knows the Way
			provider = { "n", 90383 },	-- Runas the Shamed
			coord = { 53.7, 16.7, AZSUNA },
			groups = {
				objective(1, {	-- 0/4 Charged Mana Jewel
					provider = { "i", 122153 },	-- Charged Mana Jewel
					crs = {
						89801,	-- Withered Scavenger
						90267,	-- Ael'Yith <Nightborne Prince>
						90318,	-- Withered Fanatic
						90379,	-- Withered Exile
						90380,	-- Withered Mana-Rager
						90389,	-- Ishkaneth
						90390,	-- Tyndrissen
						90616,	-- Nightfallen Overseer
						109826,	-- Nightfallen Hungerer
					},
				}),
				--
				i(138876),	-- Runas' Crystal Grinder (TOY!)
			},
		}),
		q(42271, {	-- Their Dying Breaths
			sourceQuests = { 37991 },	-- Agapanthus
			provider = { "n", 90543 },	-- Agapanthus
			coord = { 48.8, 26.4, AZSUNA },
			groups = {
				objective(1, {	-- 0/4 Cracked Ley Crystal
					providers = {
						{ "i", 122306 },	-- Cracked Ley Crystal
						{ "o", 240267 },	-- Cracked Ley Crystal
					},
					coord = { 49.3, 25.3, AZSUNA },
				}),
				objective(2, {	-- 0/4 Mana-Drained Whelpling revived
					provider = { "n", 90880 },	-- Mana-Drained Whelpling
					coord = { 48.8, 26.4, AZSUNA },
				}),
				objective(3, {	-- 0/1 Grievously Wounded Whelpling
					provider = { "i", 122292 },	-- Grievously Wounded Whelpling
				}),
				--
				i(121481),	-- Tranquil Azurewing Band
				i(121425),	-- Leywalker Gloves
				i(121423),	-- Ruin-Stalker Gloves
				i(121426),	-- Seaspray Gauntlets
				i(121424),	-- Nar'thalas Gauntlets
			},
		}),
		q(37855, {	-- The Last of the Last
			sourceQuests = { 42271 },	-- Their Dying Breaths
			provider = { "n", 89975 },	-- Senegos
			coord = { 48.0, 26.9, AZSUNA },
		}),
		q(37727, {	-- The Magister of Mixology
			sourceQuests = { 37256 },	-- They Came From the Sea
			provider = { "n", 89341 },	-- Magister Garuhod
			coord = { 47.0, 41.3, AZSUNA },
			groups = {
				objective(1, {	-- 0/6 Arcane-Infused Egg
					providers = {
						{ "i", 120939 },	-- Arcane-Infused Egg
						{ "o", 239692 },	-- Arcane-Infused Egg
					},
				}),
				i(133814),	-- Recipe: Faronaar Fizz [Rank 1] (RECIPE!)
			},
		}),
		q(37861, {	-- The Nightborne Prince
			sourceQuests = {
				37960,	-- Leyline Abuse
				37959,	-- The Hunger Returns
			},
			provider = { "n", 89978 },	-- Projection of Senegos
			coord = { 53.5, 16.3, AZSUNA },
			groups = {
				objective(1, {	-- 0/1 Ael'Yith slain
					provider = { "n", 90267 },	-- Ael'Yith <Nightborne Prince>
					coord = { 57.6, 12.6, AZSUNA },
				}),
				i(121444),	-- Leywalker Wristwraps
				i(121447),	-- Ruin-Stalker Wristwraps
				i(121446),	-- Seaspray Wristwraps
				i(121445),	-- Nar'thalas Vambraces
				i(132929),	-- Leywalker Halo
				i(132928),	-- Ruin-Stalker Headgear
				i(132927),	-- Seaspray Coif
				i(132926),	-- Nar'thalas Helmet
			},
		}),
		q(37566, {	-- The Prince is Going Down
			sourceQuests = { 37565 },	-- The Right Weapon for the Job
			provider = { "n", 89051 },	-- Okuna Longtusk
			coord = { 53.4, 63.0, AZSUNA },
			groups = {
				objective(1, {	-- 0/1 Prince Oceanus slain
					provider = { "n", 89101 },	-- Prince Oceanus
					coord = { 53.6, 64.0, AZSUNA },
				}),
				i(121441),	-- Leywalker Waistwrap
				i(121443),	-- Ruin-Stalker Belt
				i(121442),	-- Seaspray Belt
				i(121440),	-- Nar'thalas Girdle
				i(132936),	-- Buccaneer's Lucky Chain
			},
		}),
		q(37565, {	-- The Right Weapon for the Job
			sourceQuests = { 37538 },	-- Round 1, Fight!
			provider = { "o", 239120 },	-- Okuna Longtusk's Pack
			coord = { 43.8, 24.6, 632 },	-- Oceanus Cove
			qi = 118330,	-- Pile of Weapons (PQI!)
			groups = {
				objective(1, {	-- 0/25 Shipwrecked Captives armed
					provider = { "n", 89104 },	-- Shipwrecked Captive
					coord = { 48.0, 52.8, AZSUNA },
				}),
			},
		}),
		q(37660, {	-- The Scythe of Souls
			sourceQuests = {
				37658,	-- Reignite the Wards
				37653,	-- Demon Souls
			},
			provider = { "n", 89398 },	-- Allari the Souleater
			coord = { 43.2, 43.1, AZSUNA },
			groups = {
				objective(1, {	-- 0/1 Quest Accept Allari gets to MoveTo Point
					provider = { "n", 90401 },	-- Allari the Souleater <Illidari>
				}),
				objective(2, {	-- 0/1 Speak with Allari
					provider = { "n", 90403 },	-- Allari the Souleater <Illidari>
				}),
				objective(3, {	-- 0/1 First demon soul released
					provider = { "o", 239338 },	-- Soul Gem
					coord = { 44.5, 44.7, AZSUNA },
				}),
				objective(4, {	-- 0/1 First demon soul compelled
					provider = { "n", 90402 },	-- Demon Soul
					coord = { 44.4, 44.6, AZSUNA },
				}),
				objective(5, {	-- 0/1 Second demon soul released
					provider = { "o", 239332 },	-- Soul Gem
					coord = { 44.3, 44.8, AZSUNA },
				}),
				objective(6, {	-- 0/1 Second demon soul compelled
					provider = { "n", 89276 },	-- Demon Soul
					coord = { 44.2, 44.8, AZSUNA },
				}),
				objective(7, {	-- 0/1 Soul Gem entered
					provider = { "o", 237017 },	-- Soul Gem
					coord = { 44.4, 44.7, AZSUNA },
				}),
				objective(8, {	-- 0/1 Arev'naal compelled
					provider = { "n", 89673 },	-- Questioner Arev'naal
					coord = { 44.4, 44.6, AZSUNA },
				}),
				objective(9, {	-- 0/1 Leave soul gem
					provider = { "o", 240012 },	-- Soul Gem
					coord = { 44.3, 44.3, AZSUNA },
				}),
				objective(10, {	-- 0/1 Meet back up with Allari
					provider = { "n", 89398 },	-- Allari the Souleater <Illidari>
					coord = { 43.2, 43.2, AZSUNA },
				}),
				i(129172),	-- Band of Demonic Guile
				i(132951),	-- Leywalker Shoes
				i(132949),	-- Ruin-Stalker Footpads
				i(132948),	-- Seaspray Chain Boots
				i(132947),	-- Nar'thalas Sabatons
			},
		}),
		q(37469, {	-- The Tidestone: Shattered
			sourceQuests = { 37730 },	-- The Headmistress' Keys
			provider = { "n", 89660 },	-- Thyrillion
			coord = { 53.4, 48.6, 631 },	-- Nar'thalas Academy
			qi = 120960,	-- Tidestone Vault Key (PQI!)
			groups = {
				objective(1, {	-- 0/5 Tidestone Shard
					providers = {
						{ "i", 120401 },	-- Tidestone Shard
						{ "o", 239341 },	-- Tidestone Shard
						{ "o", 245483 },	-- Tidestone Shard
						{ "o", 245484 },	-- Tidestone Shard
						{ "o", 245485 },	-- Tidestone Shard
						{ "o", 245486 },	-- Tidestone Shard
					},
					coords = {
						{ 53.7, 35.1, 631 },
						{ 61.7, 24.9, 631 },
						{ 62.1, 25.5, 631 },
						{ 62.8, 24.5, 631 },
						{ 63.0, 23.0, 631 },
						{ 63.0, 24.2, 631 },
					},
				}),
			},
		}),
		q(37467, {	-- The Walk of Shame
			sourceQuests = { 37486 },	-- Nar'thalas Still Suffers
			provider = { "n", 88867 },	-- Prince Farondis
			coord = { 51.7, 44.2, AZSUNA },
		}),
		q(37856, {	-- The Withered
			sourceQuests = { 37855 },	-- The Last of the Last
			provider = { "n", 90916 },	-- Agapanthus
			coord = { 48.6, 16.4, AZSUNA },
			groups = {
				objective(1, {	-- 0/12 Withered slain
					providers = {
						{ "n", 90379 },	-- Withered Exile
						{ "n", 90380 },	-- Withered Mana-Rager
					},
					coords = {
						{ 48.4, 14.8, AZSUNA },
						{ 46.6, 14.4, AZSUNA },
					},
				}),
			},
		}),
		q(37256, {	-- They Came From the Sea
			sourceQuests = { 37690 },	-- Those Who Remember
			provider = { "n", 89023 },	-- Nightwatcher Idri
			coord = { 48.4, 34.4, AZSUNA },
			groups = {
				objective(1, {	-- 0/1 Head of Fathom-Commander Zarrin
					provider = { "i", 120079 },	-- Head of Fathom-Commander Zarrin
					coord = { 45.2, 36.8, AZSUNA },
					cr = 88090,	-- Fathom-Commander Zarrin
				}),
				objective(2, {	-- 0/8 Hatecoil naga slain
					providers = {
						{ "n", 88084 },	-- Hatecoil Raider
						{ "n", 88089 },	-- Hatecoil Enchantress
						{ "n", 89650 },	-- Valiyaka the Stormbringer
						{ "n", 109154 },	-- Hatecoil Gargantuan
					},
					coords = {
						{ 47.4, 35.2, AZSUNA },
						{ 45.8, 35.4, AZSUNA },
						{ 47.2, 34.2, AZSUNA },
						{ 46.8, 36.8, AZSUNA },
					},
				}),
				--
				i(121428),	-- Leywalker Aurora
				i(121430),	-- Ruin-Stalker Helm
				i(121429),	-- Seaspray Helm
				i(121427),	-- Nar'thalas Helm
				i(132906),	-- Leywalker Cord
				i(132905),	-- Ruin-Stalker Cord
				i(132904),	-- Seaspray Cinch
				i(132903),	-- Nar'thalas Belt
			},
		}),
		q(42369, {	-- They're Doing it Wrong
			sourceQuests = { 42375 },	-- Eye See You
			provider = { "n", 107244 },	-- Tehd Shoemaker
			coord = { 63.8, 28.8, AZSUNA },
			groups = {
				objective(1, {	-- 0/4 Sabotaged Portal Stabilizers placed
					provider = { "o", 250361 },	-- Sabotaged Portal Stabilizer
					coord = { 66.8, 27.3, AZSUNA },
				}),
			},
		}),
		q(38237, {	-- This IS In My Contract.
			sourceQuests = { 38232 },	-- Minion!  Kill Them!
			provider = { "n", 91165 },	-- Daglop
			coords = {
				{ 61.2, 50.8, AZSUNA },
				{ 62.4, 51.4, AZSUNA },
				{ 63.0, 51.4, AZSUNA },
			},
			groups = {
				objective(1, {	-- 0/1 Speak with Daglop to start the ritual
					provider = { "n", 91185 },	-- Daglop
					coord = { 64.0, 52.8, AZSUNA },
				}),
				objective(2, {	-- 0/1 Sharazaan slain
					provider = { "n", 91184 },	-- Sharazaan
					coord = { 63.4, 53.4, AZSUNA },
				}),
				i(138878),	-- Copy of Daglop's Contract (TOY!)
			},
		}),
		q(37690, {	-- Those Who Remember
			sourceQuests = { 42271 },	-- Their Dying Breaths
			provider = { "n", 89975 },	-- Senegos
			coord = { 48.0, 26.9, AZSUNA },
		}),
		q(43942, {	-- Timeworn Artifact
			qs = 140249,	-- Timeworn Artifact (QS!)
			lvl = 98,
		}),
		q(37497, {	-- Trailing the Tidestone
			sourceQuests = { 37257 },	-- Our Very Bones
			provider = { "n", 88115 },	-- Prince Farondis
			coord = { 47.0, 41.2, AZSUNA },
		}),
		q(45126, {	-- Unlikely Seduction
			sourceQuests = { 45917 },	-- Following the Scent
			provider = { "n", 116189 },	-- Levia Laurence
			coord = { 25.7, 57.7, AZSUNA },
			classes = {
				DRUID,			-- Feral
				DEATHKNIGHT,	-- Unholy
				MAGE,			-- Fire
				ROGUE,			-- Outlaw
				SHAMAN,			-- Elemental
				WARRIOR,		-- Fury
			},
			lvl = 110,
			groups = {
				objective(1, {	-- 0/1 Agatha defeated
					provider = { "n", 118520 },	-- Agatha <Mistress of Imps>
					coord = { 25.8, 57.6, AZSUNA },
				}),
			},
		}),
		q(42370, {	-- Wanding 101
			sourceQuests = { 37518 },	-- The Haunted Halls
			provider = { "n", 89661 },	-- Instructor Nidriel
			coord = { 29.7, 42.5, 631 },	-- Nar'thalas Academy
			groups = {
				objective(1, {	-- 0/10 Wand Target
					provider = { "n", 107279 },	-- Wand Target
					coord = { 51.2, 36.6, AZSUNA },
				}),
			},
		}),
		q(42693, {	-- You Never Know Until You Scry
			provider = { "n", 108328 },	-- Olothil Starlance
			coord = { 53.3, 45.4, AZSUNA },
			groups = {
				objective(1, {	-- 0/3 Hatecoil Glyptic
					provider = { "i", 138296 },	-- Hatecoil Glyptic
					crs = {
						88086,	-- Hatecoil Riptail
						88087,	-- Hatecoil Stormcaller
						91459,	-- Naga Brute
					},
				}),
			},
		}),
		q(37860, {	-- You Scratch My Back...
			sourceQuests = {
				37960,	-- Leyline Abuse
				37959,	-- The Hunger Returns
			},
			provider = { "n", 90383 },	-- Runas the Shamed
			coord = { 53.7, 16.7, AZSUNA },
			groups = {
				objective(1, {	-- 0/1 Disable southern Mana Pylon
					provider = { "n", 90263 },	-- Mana Collector S
					coord = { 56.4, 15.0, AZSUNA },
				}),
				objective(2, {	-- 0/1 Disable central Mana Pylon
					provider = { "n", 100383 },	-- Mana Collector C
					coord = { 56.0, 14.0, AZSUNA },
				}),
				objective(3, {	-- 0/1 Disable northwestern Mana Pylon
					provider = { "n", 100384 },	-- Mana Collector NW
					coord = { 55.6, 13.0, AZSUNA },
				}),
				objective(4, {	-- 0/1 Disable eastern Mana Pylon
					provider = { "n", 100385 },	-- Mana Collector NE
					coord = { 57.2, 13.8, AZSUNA },
				}),
			},
		}),
		n(BONUS_OBJECTIVES, sharedData({
			lockCriteria = {
				-- #if AFTER DF
				1, "lvl", 60,
				-- #else
				1, "lvl", 45,
				-- #endif
			},
			sharedDescription = "This can be completed in party-sync with a character who is in Chromie Time for Legion.",
		}, {
			-- TODO: Check SQ, also probably can't do after a certain level
			q(37965),	-- A Tainted Vintage
			q(42020),	-- Bonus Objective: Hatecoil Warcamp
			q(37495, {	-- Plunder the Cove
				coord = { 49.2, 58.8, AZSUNA },
				groups = {
					objective(1, {	-- 0/100% Plunder Oceanus Cove
						providers = {
							{ "o", 241909 },	-- Skrog Weapons
							{ "o", 245862 },	-- Skrog Weapons
						},
						coord = { 46.1, 55.5, AZSUNA },
					}),
				},
			}),
			q(36811, {	-- Retake Faronaar
				coord = { 39.4, 50.2, AZSUNA },
				groups = {
					objective(1, {	-- 0/100% Lead the fight against the Legion
						providers = {
							{ "n", 89731 },	-- Fel Seeker
							{ "n", 90661 },	-- Eredar Supplicant
							{ "n", 103180 },	-- Vile Doombringer
							{ "n", 119515 },	-- Foul Dreadbringer
							{ "n", 119517 },	-- Frenzied Dedicant
							{ "n", 90659 },	-- Legion Skyterror
							{ "n", 103162 },	-- Eredar Supplicant
							{ "n", 103231 },	-- Grim Inquisitor
							{ "n", 119516 },	-- Frenzied Dedicant
							{ "n", 103176 },	-- Mo'arg Crusher
							{ "n", 103363 },	-- Soultorn Jailer
							{ "n", 119466 },	-- Dread Captor
						},
					}),
				},
			}),
			q(37466, {	-- The Broken Academy
				coord = { 55.6, 43.2, AZSUNA },
				groups = {
					objective(1, {	-- 0/100% Defend against the Hatecoil
						providers = {
							{ "n", 91287 },	-- Ruins of Nar'thalas: Minus
							{ "n", 88086 },	-- Hatecoil Riptail
							{ "n", 88087 },	-- Hatecoil Stormcaller
							{ "n", 91284 },	-- Ruins of Nar'thalas: Standard
							{ "n", 91285 },	-- Ruins of Nar'thalas: Lieutenant
							{ "n", 91459 },	-- Naga Brute
							{ "n", 107447 },	-- Hatecoil Harpooner
							{ "n", 117483 },	-- Coilskar Brute
							{ "n", 89846 },	-- Captain Volo'ren
							{ "n", 91286 },	-- Ruins of Nar'thalas: Boss
							{ "n", 107127 },	-- Brawlgoth
							{ "n", 91449 },	-- Bound Citizen
						},
					}),
				},
			}),
			q(37963, {	-- Those Beyond Redemption
				coord = { 57.6, 15.6, AZSUNA },
				timeline = { ADDED_7_0_3_LAUNCH, REMOVED_8_0_1, ADDED_LEGION_REMIX, REMOVED_LEGION_REMIX_END },	-- Wowhead / Github	-- Replaced with WorldQuest?
				groups = {
					objective(1, {	-- 0/100% Assault the Ley-Ruins of Zarkhenar
						providers = {
							{ "n", 89393 },	-- Azsuna Mana Wyrm
							{ "n", 90242 },	-- Rift Wyrm
							{ "n", 91094 },	-- Nightfallen Elf: Minus
							{ "n", 90389 },	-- Ishkaneth
							{ "n", 90390 },	-- Tyndrissen
							{ "n", 90468 },	-- Nightfallen Elf: Lieutenant
							{ "n", 89801 },	-- Withered Scavenger
							{ "n", 90318 },	-- Withered Fanatic
							{ "n", 93164 },	-- Leystone Rumbler
							{ "n", 119483 },	-- Faulty Construct
							{ "n", 90005 },	-- Nightfallen Construct
							{ "n", 90467 },	-- Nightfallen Elf: Standard
						},
					}),
				},
			}),
			q(37779, {	-- Tip the Scales
				coord = { 62.6, 42.6, AZSUNA },
				groups = {
					objective(1, {	-- 0/100% Disrupt the Hatecoil Warcamp
						providers = {
							{ "n", 89025 },	-- Hatecoil Spitespeaker
							{ "n", 89803 },	-- Tide Breaker
							{ "n", 89891 },	-- Dragon Turtle
							{ "n", 93714 },	-- Blog the Pale
							{ "n", 104878 },	-- Narashi Spitescale
							{ "n", 89802 },	-- Hatecoil Skrog
							{ "n", 89816 },	-- Golza the Iron Fin
							{ "o", 239775 },	-- Coral Trident Rack
							{ "o", 239774 },	-- Coral Trident
							{ "n", 89808 },	-- Murloc Hatchery
						},
					}),
				},
			}),
		})),
	}),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.LEGION, {
	m(BROKEN_ISLES, {
		m(AZSUNA, {
			n(FACTIONS, {
				n(EMISSARY_QUESTS, {
					q(46794, { timeline = { ADDED_7_2_0 } }),	-- Paragon of the Court
					q(46800, { timeline = { ADDED_7_2_0 } }),	-- Paragon of the Wardens
				}),
			}),
			n(QUESTS, {
				q(37526),	-- Farondis Murder Flag - triggers between turning in "The Tidestone: Shattered" (questID 37469) and starting "Save Yourself" (questID 37530)
				q(40584),	-- FLAG - Witnessed Drake Lift Crystal - triggers shortly after arriving in Azurewing Repose when turning in "Journey to the Repose" (questID 38443)
				q(43815),	-- Karthax
				q(45496),	-- The Whisperer
				q(42718),	-- Frost DK - Azsuna Event
				q(42569),	-- Shaman Shrine - Azsuna Earth 01
				q(42570),	-- Shaman Shrine - Azsuna Earth 02
				q(42595),	-- Shaman Shrine - Azsuna Water 01 - DGK
				q(42577),	-- Shaman Shrine - Azsuna Wind 01
				q(45515),	-- Valakar the Thirsty
			}),
		}),
	}),
}));
