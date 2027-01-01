-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local THE_NETHERWING_SOMETIMES_CALLED_THE_NETHERWING_DRAGONFLIGHT_ARE_DESCRIPTION = createLocalizationString({
	readable = "The Netherwing, sometimes called the Netherwing dragonflight, are the main faction of t...",
	constant = "THE_NETHERWING_SOMETIMES_CALLED_THE_NETHERWING_DRAGONFLIGHT_ARE_DESCRIPTION",
	export = true,
	text = {
		en = "The Netherwing, sometimes called the Netherwing dragonflight, are the main faction of the nether dragons in Outland.\nAlthough generally hostile to most humanoids based on their treatment by the Dragonmaw clan of orcs in Shadowmoon Valley, they can be swayed to change their attitude if tasks to aid them are completed.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "灵翼龙族，有时也被称为灵翼龙军团，是外域虚空龙的主要派系。\n尽管由于影月谷兽人龙喉氏族的对待，他们通常敌视大多数类人生物，但如果完成协助他们的任务，就能让他们改变态度。",
		-- TODO: tw = "",
	},
});
local THE_PLANS_CAN_BE_FOUND_INSIDE_SLUDGE_COVERED_DESCRIPTION = createLocalizationString({
	readable = "The plans can be found inside Sludge-Covered Object, looted from Black Bloods inside th...",
	constant = "THE_PLANS_CAN_BE_FOUND_INSIDE_SLUDGE_COVERED_DESCRIPTION",
	export = true,
	text = {
		en = "The plans can be found inside Sludge-Covered Object, looted from Black Bloods inside the mines. You must be at least Friendly with Netherwing to loot them.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "设计图可以在沾满污泥的物体中找到，该物品由矿洞里的德拉诺黑血掉落。你必须与灵翼龙族至少达到友善声望才能拾取它们。",
		-- TODO: tw = "",
	},
});
local TO_ACCESS_THIS_VENDOR_YOU_MUST_REACH_EXALTED_DESCRIPTION = createLocalizationString({
	readable = "To access this vendor, you must reach Exalted with the Netherwing and claim one of the...",
	constant = "TO_ACCESS_THIS_VENDOR_YOU_MUST_REACH_EXALTED_DESCRIPTION",
	export = true,
	text = {
		en = "To access this vendor, you must reach Exalted with the Netherwing and claim one of the netherwing drakes in Shattrath.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "要找到这个商人，你必须将灵翼龙族的声望提升至崇拜，并在沙塔斯城认领一只灵翼幼龙。",
		-- TODO: tw = "",
	},
});

ExportDB.OnTooltipDB.ForNetherwing = [[~function(t, tooltipInfo)
	local reputation = t.reputation;
	if reputation < 42000 then
		_.Modules.FactionData.AddReputationTooltipInfo(tooltipInfo, reputation, "Turn in Netherwing Eggs.", 250, 42000);
	end
end]];

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.TBC, applyclassicphase(TBC_PHASE_THREE_NETHERWING, {
	header(HEADERS.Faction, FACTION_NETHERWING, {
		description = THE_NETHERWING_SOMETIMES_CALLED_THE_NETHERWING_DRAGONFLIGHT_ARE_DESCRIPTION,
		icon = 132250,
		timeline = { ADDED_2_1_0 },
		maps = { SHADOWMOON_VALLEY },
		lvl = lvlsquish(70, 70, 25),
		groups = {
			n(ACHIEVEMENTS, {
				achWithRep(898, FACTION_NETHERWING),	-- On Wings of Nether
			}),
			n(FACTIONS, {
				faction(FACTION_NETHERWING, {	-- Netherwing
					icon = 132250,
					OnTooltip = [[_.OnTooltipDB.ForNetherwing]],
				}),
			}),
			prof(HERBALISM, {
				i(32468, {	-- Netherdust Pollen
					provider = { "o", 185881 },	-- Netherdust Bush
				}),
			}),
			prof(MINING, {
				i(32464, {	-- Nethercite Ore
					provider = { "o", 185877 },	-- Nethercite Deposit
				}),
			}),
			prof(SKINNING, {
				i(32470, {	-- Nethermine Flayer Hide
					crs = {
						23267,	-- Arvoar the Rapacious
						23269,	-- Barash the Den Mother
						23285,	-- Nethermine Burster
						23169,	-- Nethermine Flayer
						23326,	-- Nethermine Ravager
						23264,	-- Overmine Flayer
					},
				}),
			}),
			n(QUESTS, {
				q(11041, {	-- A Job Unfinished...
					sourceQuest = 10870,	-- Ally of the Netherwing
					qs = 32621,	-- Partially Digested Hand (QS!)
					minReputation = { FACTION_NETHERWING, NEUTRAL },
					groups = {
						objective(1, {	-- 0/10 Overmine Flayer slain
							provider = { "n", 23264 },	-- Overmine Flayer
						}),
						objective(2, {	-- 0/1 Barash the Den Mother slain
							provider = { "n", 23269 },	-- Barash the Den Mother
						}),
						i(32866),	-- Ascendant's Boots
						i(32867),	-- Dragonmaw Augur's Cinch
						i(32865),	-- Drake Tamer's Gloves
						i(32868),	-- Skybreaker's Mantle
					},
				}),
				q(11020, {	-- A Slow Death
					sourceQuest = 11019,	-- Your Friend on the Inside
					qg = 23141,	-- Yarzill the Merc
					coord = { 65.9, 86.4, SHADOWMOON_VALLEY },
					maxReputation = { FACTION_NETHERWING, EXALTED },
					isDaily = true,
					groups = {
						objective(1, {	-- 0/12 Dragonmaw Peon Camp Poisoned
							providers = {
								{ "i", 32503 },	-- Yarzill's Mutton
								{ "i", 32502 },	-- Fel Gland
							},
							coord = { 72.8, 81.8, SHADOWMOON_VALLEY },
							cr = 22252,	-- Dragonmaw Peon
						}),
						i(32502, {	-- Fel Gland
							crs = {
								21878,	-- Felboar
								21408,	-- Felfire Diemetradon
								21462,	-- Greater Felfire Diemetradon
								21305,	-- Mutant Horror
								21901,	-- Netherskate
								21864,	-- Scorchshell Pincer
								23020,	-- Shadow Serpent
								21879,	-- Vilewing Chimaera
							},
						}),
					},
				}),
				q(11050, {	-- Accepting All Eggs
					sourceQuest = 11049,	-- The Great Netherwing Egg Hunt
					qg = 23141,	-- Yarzill the Merc
					coord = { 65.9, 86.4, SHADOWMOON_VALLEY },
					maxReputation = { FACTION_NETHERWING, EXALTED },
					repeatable = true,
					groups = {
						objective(1, {	-- 0/1 Netherwing Egg
							cost = {{ "i", 32506, 1 }},	-- Netherwing Egg
						}),
					},
				}),
				q(11012, {	-- Blood Oath of the Netherwing
					sourceQuest = 10870,	-- Ally of the Netherwing
					qg = 22113,	-- Mordenai
					coord = { 59.3, 58.7, SHADOWMOON_VALLEY },
				}),
				q(11107, {	-- Bow to the Highlord
					sourceQuest = 11092,	-- Hail, Commander!
					qg = 23140,	-- Taskmaster Varkule Dragonbreath
					coord = { 66.0, 86.4, SHADOWMOON_VALLEY },
					minReputation = { FACTION_NETHERWING, EXALTED },
				}),
				q(11100, {	-- Commander Arcus
					sourceQuest = 11099,	-- Kill Them All! (Aldor)
					qg = 21402,	-- Anchorite Ceyla
					qi = 32842,	-- Dragonmaw Flare Gun
					coord = { 62.4, 28.4, SHADOWMOON_VALLEY },
					minReputation = { FACTION_THE_ALDOR, NEUTRAL },
				}),
				q(11095, {	-- Commander Hobb
					sourceQuest = 11094,	-- Kill Them All! (Scryers)
					qg = 21955,	-- Arcanist Thelis
					qi = 32842,	-- Dragonmaw Flare Gun
					coord = { 56.2, 59.6, SHADOWMOON_VALLEY },
					minReputation = { FACTION_THE_SCRYERS, NEUTRAL },
				}),
				q(11083, {	-- Crazed and Confused
					sourceQuest = 11075,	-- The Netherwing Mines
					qg = 23166,	-- Ronag the Slave Driver
					coord = { 71.6, 87.6, SHADOWMOON_VALLEY },
					minReputation = { FACTION_NETHERWING, FRIENDLY },
					groups = {
						objective(1, {	-- 0/1 Crazed Murkblood Foreman slain
							provider = { "n", 23305 },	-- Crazed Murkblood Foreman
						}),
						objective(2, {	-- 0/5 Crazed Murkblood Miner slain
							provider = { "n", 23324 },	-- Crazed Murkblood Miner
						}),
					},
				}),
				q(11086, {	-- Disrupting the Twilight Portal
					sourceQuest = 11084,	-- Stand Tall, Captain!
					qg = 23139,	-- Overlord Mor'ghor
					coord = { 66.3, 85.6, SHADOWMOON_VALLEY },
					maxReputation = { FACTION_NETHERWING, EXALTED },
					maps = { NAGRAND },
					isDaily = true,
					groups = {
						objective(1, {	-- 0/20 Deathshadow Agent slain
							providers = {
								{ "n", 23393 },	-- Deathshadow Agent
								{ "n", 22341 },	-- Deathshadow Acolyte
								{ "n", 22342 },	-- Deathshadow Spellbinder
								{ "n", 22343 },	-- Deathshadow Archon
								{ "n", 22363 },	-- Deathshadow Warlock
								{ "n", 22393 },	-- Deathshadow Overlord
							},
							coord = { 12.0, 40.6, NAGRAND },
						}),
					},
				}),
				q(11071, {	-- Dragonmaw Race: Captain Skyshatter
					sourceQuest = 11070,	-- Dragonmaw Race: Wing Commander Mulverick
					qg = 23348,	-- Captain Skyshatter
					coord = { 65.5, 85.3, SHADOWMOON_VALLEY },
					groups = {
						ach(1638, {	-- Skyshattered
							sourceQuest = 11071,	-- Dragonmaw Race: Captain Skyshatter
						}),
						i(32863),	-- Skybreaker Whip
					},
				}),
				q(11068, {	-- Dragonmaw Race: Corlok the Vet
					sourceQuest = 11067,	-- Dragonmaw Race: Trope the Filth-Belcher
					qg = 23344,	-- Corlok the Vet
					coord = { 65.2, 85.2, SHADOWMOON_VALLEY },
				}),
				q(11064, {	-- Dragonmaw Race: The Ballad of Oldie McOld
					sourceQuest = 11063,	-- Earning Your Wings
					qg = 23340,	-- Murg "Oldie" Muckjaw
					coord = { 65.2, 85.7, SHADOWMOON_VALLEY },
				}),
				q(11067, {	-- Dragonmaw Race: Trope the Filth-Belcher
					sourceQuest = 11064,	-- Dragonmaw Race: The Ballad of Oldie McOld
					qg = 23342,	-- Trope the Filth-Belcher
					coord = { 65.2, 85.5, SHADOWMOON_VALLEY },
				}),
				q(11069, {	-- Dragonmaw Race: Wing Commander Ichman
					sourceQuest = 11068,	-- Dragonmaw Race: Corlok the Vet
					qg = 23345,	-- Wing Commander Ichman
					coord = { 65.2, 85.1, SHADOWMOON_VALLEY },
				}),
				q(11070, {	-- Dragonmaw Race: Wing Commander Mulverick
					sourceQuest = 11069,	-- Dragonmaw Race: Wing Commander Ichman
					qg = 23346,	-- Wing Commander Mulverick
					coord = { 65.2, 84.9, SHADOWMOON_VALLEY },
				}),
				q(11077, {	-- Dragons are the Least of Our Problems
					sourceQuest = 11075,	-- The Netherwing Mines
					qg = 23376,	-- Dragonmaw Foreman
					coord = { 63.4, 87.4, SHADOWMOON_VALLEY },
					minReputation = { FACTION_NETHERWING, FRIENDLY },
					maxReputation = { FACTION_NETHERWING, EXALTED },
					isDaily = true,
					groups = {
						objective(1, {	-- 0/15 Nethermine Flayer slain
							provider = { "n", 23169 },	-- Nethermine Flayer
						}),
						objective(2, {	-- 0/5 Nethermine Ravager slain
							provider = { "n", 23326 },	-- Nethermine Ravager
						}),
					},
				}),
				q(11063, {	-- Earning Your Wings
					sourceQuest = 11084,	-- Stand Tall, Captain!
					qg = 22433,	-- Ja'y Nosliw
					coord = { 65.9, 87.2, SHADOWMOON_VALLEY },
				}),
				q(11014, {	-- Enter the Taskmaster
					sourceQuest = 11013,	-- In Service of the Illidari
					qg = 23139,	-- Overlord Mor'ghor
					coord = { 66.2, 85.6, SHADOWMOON_VALLEY },
				}),
				q(11092, {	-- Hail, Commander!
					sourceQuest = 11084,	-- Stand Tall, Captain!
					qg = 23140,	-- Taskmaster Varkule Dragonbreath
					coord = { 66.0, 86.4, SHADOWMOON_VALLEY },
					minReputation = { FACTION_NETHERWING, REVERED },
					groups = {
						i(32864),	-- Commander's Badge
					},
				}),
				q(11013, {	-- In Service of the Illidari
					sourceQuest = 11012,	-- Blood Oath of the Netherwing
					qg = 22113,	-- Mordenai
					coord = { 59.3, 58.7, SHADOWMOON_VALLEY },
					qi = 32469,	-- Illidari Service Papers (PQI!)
				}),
				q(11109, {	-- Jorus the Cobalt Netherwing Drake
					sourceQuest = 11107,	-- Bow to the Highlord
					qg = 23462,	-- Jorus
					coord = { 67.8, 17.2, SHATTRATH_CITY },
					minReputation = { FACTION_NETHERWING, EXALTED },
					groups = {
						i(32859),	-- Reins of the Cobalt Netherwing Drake Mount
					},
				}),
				q(11099, {	-- Kill Them All! (Aldor)
					sourceQuest = 11092,	-- Hail, Commander!
					qg = 23139,	-- Overlord Mor'ghor
					qi = 32842,	-- Dragonmaw Flare Gun
					coord = { 66.2, 85.6, SHADOWMOON_VALLEY },
					minReputation = { FACTION_THE_ALDOR, FRIENDLY },
				}),
				q(11094, {	-- Kill Them All! (Scryers)
					sourceQuest = 11092,	-- Hail, Commander!
					qg = 23139,	-- Overlord Mor'ghor
					qi = 32842,	-- Dragonmaw Flare Gun
					coord = { 66.2, 85.6, SHADOWMOON_VALLEY },
					minReputation = { FACTION_THE_SCRYERS, FRIENDLY },
				}),
				q(11108, {	-- Lord Illidan Stormrage
					sourceQuest = 11107,	-- Bow to the Highlord
					qg = 23139,	-- Overlord Mor'ghor
					coord = { 66.2, 85.6, SHADOWMOON_VALLEY },
				}),
				q(11110, {	-- Malfas the Purple Netherwing Drake
					sourceQuest = 11107,	-- Bow to the Highlord
					qg = 23464,	-- Malfas
					coord = { 67.8, 18.0, SHATTRATH_CITY },
					minReputation = { FACTION_NETHERWING, EXALTED },
					groups = {
						i(32860),	-- Reins of the Purple Netherwing Drake Mount
					},
				}),
				q(11018, {	-- Nethercite Ore
					sourceQuest = 11014,	-- Enter the Taskmaster
					qg = 23140,	-- Taskmaster Varkule Dragonbreath
					maxReputation = { FACTION_NETHERWING, EXALTED },
					requireSkill = MINING,
					isDaily = true,
					groups = {
						objective(1, {	-- 0/40 Nethercite Ore
							cost = {{ "i", 32464, 40 }},	-- 40x Nethercite Ore
						}),
					},
				}),
				q(11017, {	-- Netherdust Pollen
					sourceQuest = 11014,	-- Enter the Taskmaster
					qg = 23140,	-- Taskmaster Varkule Dragonbreath
					maxReputation = { FACTION_NETHERWING, EXALTED },
					requireSkill = HERBALISM,
					isDaily = true,
					groups = {
						objective(1, {	-- 0/40 Netherdust Pollen
							cost = {{ "i", 32468, 40 }},	-- 40x Netherdust Pollen
						}),
					},
				}),
				q(11016, {	-- Nethermine Flayer Hide
					sourceQuest = 11014,	-- Enter the Taskmaster
					qg = 23140,	-- Taskmaster Varkule Dragonbreath
					maxReputation = { FACTION_NETHERWING, EXALTED },
					requireSkill = SKINNING,
					isDaily = true,
					groups = {
						objective(1, {	-- 0/35 Nethermine Flayer Hide
							cost = {{ "i", 32470, 35 }},	-- 35x Nethermine Flayer Hide
						}),
					},
				}),
				q(11015, {	-- Netherwing Crystals
					sourceQuest = 11014,	-- Enter the Taskmaster
					qg = 23140,	-- Taskmaster Varkule Dragonbreath
					maxReputation = { FACTION_NETHERWING, EXALTED },
					isDaily = true,
					groups = {
						objective(1, {	-- 0/30 Netherwing Crystals
							cost = { { "i", 32427, 30 } },	-- Netherwing Crystal
						}),
					},
				}),
				q(11111, {	-- Onyxien the Onyx Netherwing Drake
					sourceQuest = 11107,	-- Bow to the Highlord
					qg = 23463,	-- Onyxien
					coord = { 67.6, 18.4, SHATTRATH_CITY },
					minReputation = { FACTION_NETHERWING, EXALTED },
					groups = {
						i(32857),	-- Reins of the Onyx Netherwing Drake Mount
					},
				}),
				q(11054, {	-- Overseeing and You: Making the Right Choices
					sourceQuest = 11053,	-- Rise, Overseer!
					qg = 23291,	-- Chief Overseer Mudlump
					coord = { 66.8, 86.0, SHADOWMOON_VALLEY },
					minReputation = { FACTION_NETHERWING, FRIENDLY },
					groups = {
						objective(1, {	-- 0/10 Knothide Leather
							cost = { { "i", 21887, 10 } },	-- Knothide Leather
						}),
						objective(2, {	-- 0/1 Hardened Hide of Tyrantus
							provider = { "i", 32666 },	-- Hardened Hide of Tyrantus
							cr = 20931,	-- Tyrantus
						}),
					},
				}),
				q(11076, {	-- Picking Up The Pieces...
					sourceQuest = 11075,	-- The Netherwing Mines
					qg = 23149,	-- Mistress of the Mines
					coord = { 63.0, 87.8, SHADOWMOON_VALLEY },
					maxReputation = { FACTION_NETHERWING, EXALTED },
					isDaily = true,
					groups = {
						objective(1, {	-- 0/15 Nethermine Cargo
							providers = {
								{ "i", 32723 },	-- Nethermine Cargo
								{ "o", 185939 },	-- Nethermine Cargo
							},
						}),
					},
				}),
				q(11053, {	-- Rise, Overseer!
					sourceQuest = 11014,	-- Enter the Taskmaster
					qg = 23140,	-- Taskmaster Varkule Dragonbreath
					coord = { 66.0, 86.4, SHADOWMOON_VALLEY },
					minReputation = { FACTION_NETHERWING, FRIENDLY },
					groups = {
						i(32694),	-- Overseer's Badge
					},
				}),
				q(11082, {	-- Seeker of Truth
					sourceQuest = 11081,	-- The Great Murkblood Revolt
					qg = 23149,	-- Mistress of the Mines
					coord = { 63.0, 87.8, SHADOWMOON_VALLEY },
					groups = {
						objective(1, {	-- 0/1 Hand of the Overseer
							provider = { "i", 32734 },	-- Hand of the Overseer
						}),
						objective(2, {	-- 0/1 Murkblood Information Gathered
							provider = { "n", 23309 },	-- Murkblood Overseer
						}),
					},
				}),
				q(11084, {	-- Stand Tall, Captain!
					sourceQuest = 11053,	-- Rise, Overseer!
					qg = 23140,	-- Taskmaster Varkule Dragonbreath
					coord = { 66.0, 86.4, SHADOWMOON_VALLEY },
					minReputation = { FACTION_NETHERWING, HONORED },
					groups = {
						i(32695),	-- Captain's Badge
					},
				}),
				q(11090, {	-- Subdue the Subduer
					sourceQuest = 11089,	-- The Soul Cannon of Reth'hedron
					qg = 23427,	-- Illidari Lord Balthas
					coord = { 66.2, 85.6, SHADOWMOON_VALLEY },
					maps = { NAGRAND },
					groups = {
						objective(1, {	-- Subdue Reth'hedron the Subduer
							providers = {
								{ "n", 22357 },	-- Reth'hedron the Subduer
								{ "i", 32825 },	-- Soul Cannon
							},
							coord = { 10.6, 41.4, NAGRAND },
						}),
						i(32871),	-- Horns of the Illidari
						i(32869),	-- Illidari Lord's Tunic
						i(32872),	-- Illidari Rod of Discipline
						i(32870),	-- Legguards of Contemplation
					},
				}),
				q(11112, {	-- Suraku the Azure Netherwing Drake
					sourceQuest = 11107,	-- Bow to the Highlord
					qg = 23461,	-- Suraku
					coord = { 66.8, 18.4, SHATTRATH_CITY },
					minReputation = { FACTION_NETHERWING, EXALTED },
					groups = {
						i(32858),	-- Reins of the Azure Netherwing Drake Mount
					},
				}),
				q(11055, {	-- The Booterang: A Cure For The Common Worthless Peon
					sourceQuest = 11054,	-- Overseeing and You: Making the Right Choices
					qg = 23291,	-- Chief Overseer Mudlump
					coord = { 66.8, 86.0, SHADOWMOON_VALLEY },
					maxReputation = { FACTION_NETHERWING, EXALTED },
					isDaily = true,
					groups = {
						objective(1, {	-- 0/20 Dragonmaw Peon Disciplined
							provider = { "n", 23311 },	-- Disobedient Dragonmaw Peon
						}),
					},
				}),
				q(11101, {	-- The Deadliest Trap Ever Laid (Aldor)
					sourceQuest = 11100,	-- Commander Arcus
					qg = 23452,	-- Commander Arcus
					coord = { 62.4, 29.4, SHADOWMOON_VALLEY },
					minReputation = { FACTION_THE_ALDOR, NEUTRAL },
					maxReputation = { FACTION_NETHERWING, EXALTED },
					isDaily = true,
					qi = 32853,	-- Aldor Medals (PQI!)
				}),
				q(11097, {	-- The Deadliest Trap Ever Laid (Scryers)
					sourceQuest = 11095,	-- Commander Hobb
					qg = 23434,	-- Commander Hobb
					coord = { 56.6, 58.6, SHADOWMOON_VALLEY },
					minReputation = { FACTION_THE_SCRYERS, NEUTRAL },
					maxReputation = { FACTION_NETHERWING, EXALTED },
					isDaily = true,
					qi = 32843,	-- Scryer Medals (PQI!)
				}),
				q(11081, {	-- The Great Murkblood Revolt
					description = THE_PLANS_CAN_BE_FOUND_INSIDE_SLUDGE_COVERED_DESCRIPTION,
					qs = 32726,	-- Murkblood Escape Plans (QS!)
					minReputation = { FACTION_NETHERWING, FRIENDLY },
				}),
				q(11049, {	-- The Great Netherwing Egg Hunt
					sourceQuest = 11019,	-- Your Friend on the Inside
					qg = 23141,	-- Yarzill the Merc
					coord = { 65.9, 86.4, SHADOWMOON_VALLEY },
					groups = {
						objective(1, {	-- 0/1 Netherwing Egg
							cost = { { "i", 32506, 1 } },	-- Netherwing Egg
						}),
					},
				}),
				q(11075, {	-- The Netherwing Mines
					sourceQuest = 11053,	-- Rise, Overseer!
					qg = 23140,	-- Taskmaster Varkule Dragonbreath
					coord = { 66.0, 86.4, SHADOWMOON_VALLEY },
					minReputation = { FACTION_NETHERWING, FRIENDLY },
				}),
				q(11035, {	-- The Not-So-Friendly Skies...
					sourceQuest = 11019,	-- Your Friend on the Inside
					qg = 23141,	-- Yarzill the Merc
					coord = { 65.9, 86.4, SHADOWMOON_VALLEY },
					maxReputation = { FACTION_NETHERWING, EXALTED },
					isDaily = true,
					groups = {
						objective(1, {	-- 0/10 Netherwing Relic
							provider = { "i", 32509 },	-- Netherwing Relic
							cr = 23188,	-- Dragonmaw Transporter
						}),
					},
				}),
				q(11089, {	-- The Soul Cannon of Reth'hedron
					sourceQuest = 11084,	-- Stand Tall, Captain!
					qg = 23427,	-- Illidari Lord Balthas
					coord = { 66.2, 85.6, SHADOWMOON_VALLEY },
					maps = { TEROKKAR_FOREST },
					groups = {
						objective(1, {	-- 0/2 Felsteel Bar
							providers = {
								{ "i", 23448 },	-- Felsteel Bar
							},
						}),
						objective(2, {	-- 0/1 Adamantite Frame
							providers = {
								{ "i", 23784 },	-- Adamantite Frame
							},
						}),
						objective(3, {	-- 0/1 Khorium Power Core
							providers = {
								{ "i", 23786 },	-- Khorium Power Core
							},
						}),
						objective(4, {	-- 0/1 Flawless Arcane Essence
							provider = { "i", 32822 },	-- Flawless Arcane Essence
							coord = { 44.0, 41.0, TEROKKAR_FOREST },
							crs = {
								23100,	-- Flawless Arcane Elemental
								23093,	-- Sar'this
							},
						}),
					},
				}),
				q(11113, {	-- Voranaku the Violet Netherwing Drake
					sourceQuest = 11107,	-- Bow to the Highlord
					qg = 23466,	-- Voranaku
					coord = { 66.6, 17.8, SHATTRATH_CITY },
					minReputation = { FACTION_NETHERWING, EXALTED },
					groups = {
						i(32862),	-- Reins of the Violet Netherwing Drake Mount
					},
				}),
				q(11019, {	-- Your Friend On The Inside
					sourceQuest = 11013,	-- In Service of the Illidari
					qg = 23141,	-- Yarzill the Merc
					coord = { 65.9, 86.4, SHADOWMOON_VALLEY },
				}),
				q(11114, {	-- Zoya the Veridian Netherwing Drake
					sourceQuest = 11107,	-- Bow to the Highlord
					qg = 23465,	-- Zoya
					coord = { 66.6, 18.6, SHATTRATH_CITY },
					minReputation = { FACTION_NETHERWING, EXALTED },
					groups = {
						i(32861),	-- Reins of the Veridian Netherwing Drake Mount
					},
				}),
			}),
			n(VENDORS, {
				n(23489, {	-- Drake Dealer Hurlunk
					sourceQuests = {
						11109,	-- Jorus the Cobalt Netherwing Drake
						11110,	-- Malfas the Purple Netherwing Drake
						11111,	-- Onyxien the Onyx Netherwing Drake
						11112,	-- Suraku the Azure Netherwing Drake
						11113,	-- Voranaku the Violet Netherwing Drake
						11114,	-- Zoya the Veridian Netherwing Drake
					},
					coord = { 65.6, 85.9, SHADOWMOON_VALLEY },
					minReputation = { FACTION_NETHERWING, EXALTED },
					description = TO_ACCESS_THIS_VENDOR_YOU_MUST_REACH_EXALTED_DESCRIPTION,
					groups = {
						i(32858),	-- Azure Netherwing Drake (MOUNT!)
						i(32859),	-- Cobalt Netherwing Drake (MOUNT!)
						i(32857),	-- Onyx Netherwing Drake (MOUNT!)
						i(32860),	-- Purple Netherwing Drake (MOUNT!)
						i(32861),	-- Veridian Netherwing Drake (MOUNT!)
						i(32862),	-- Violet Netherwing Drake (MOUNT!)
					},
				}),
			}),
			n(ZONE_DROPS, {
				i(32427, {	-- Netherwing Crystal
					crs = {
						23267,	-- Arvoar the Rapacious
						23269,	-- Barash the Den Mother
						23286,	-- Black Blood of Draenor
						23305,	-- Crazed Murkblood Foreman
						23324,	-- Crazed Murkblood Miner
						23285,	-- Nethermine Burster
						23169,	-- Nethermine Flayer
						23326,	-- Nethermine Ravager
						23501,	-- Netherwing Ray
						23264,	-- Overmine Flayer
					},
				}),
				i(32506, {	-- Netherwing Egg
					providers = {
						{ "o", 185881 },	-- Netherdust Bush
						{ "o", 185915 },	-- Netherwing Egg
						{ "o", 185877 },	-- Nethercite Deposit
					},
					crs = {
						23269,	-- Barash the Den Mother
						23286,	-- Black Blood of Draenor
						23324,	-- Crazed Murkblood Miner
						23285,	-- Nethermine Burster
						23169,	-- Nethermine Flayer
						23326,	-- Nethermine Ravager
						23501,	-- Netherwing Ray
						23264,	-- Overmine Flayer
					},
				}),
				i(32621, {	-- Partially Digested Hand
					coord = { 74.6, 86.5, SHADOWMOON_VALLEY },
					minReputation = { FACTION_NETHERWING, NEUTRAL },
					cr = 23267,	-- Arvoar the Rapacious
				}),
				i(32724, {	-- Sludge-covered Object
					coord = { 69.4, 86.0, SHADOWMOON_VALLEY },
					cr = 23286,	-- Black Blood of Draenor
					sym = {
						{ "select", "itemID",
							32506,	-- Netherwing Egg
							32464,	-- Nethercite Ore
							32468,	-- Netherdust Pollen
							32470,	-- Nethermine Flayer Hide
						},
					},
					groups = {
						i(32726),	-- Murkblood Escape Plans
					},
				}),
			}),
		},
	}),
})));
