local _, app = ...;

local GetSpellName = app.WOWAPI.GetSpellName;

local L = {
	-- Temporary
	EVENT_REMAPPING = {};
	EVENT_TIMERUNNING_SEASONS = {};
	HEADER_DESCRIPTIONS = {};
	HEADER_EVENTS = {};
	HEADER_ICONS = {};
	HEADER_LORE = {};
	HEADER_NAMES = {};
	HEADER_TOOLTIPS = {};
	QUEST_NAMES = {};
	MAP_ID_TO_ZONE_TEXT = {};

	SPELL_NAME_TO_SPELL_ID = {
		-- Riding
		["Riding"] = 33388,
		["Equitación"] = 33388,
		["Reiten"] = 33388,
		["Monte"] = 33388,
		["Montaria"] = 33388,
		["Верховая езда"] = 33388,
		["탈것 타기"] = 33388,
		["骑术"] = 33388,
		["騎術"] = 33388,

		-- Herb Gathering
		-- The skill name is "Herbalism", not "Herb Gathering"
		["Herbalism"] = 2366,
		["Herboristería"] = 2366,
		["Kräuterkunde"] = 2366,
		["Herboristerie"] = 2366,
		["Herborismo"] = 2366,
		["Травничество"] = 2366,
		["약초채집"] = 2366,
		["草药学"] = 2366,
		["草藥學"] = 2366,

		-- French (Classic Era)
		["Ingénierie"] = 4036,	-- Engineering
		["Secourisme"] = 3273,	-- First Aid

		-- Spanish-EU (Classic Era)
		["Botánica"] = 2366,	-- Herbalism
		["Costura"] = 3908,	-- Tailoring
		["Desollar"] = 8613,	-- Skinning
		["Ganzúa"] = 1809,	-- Lock Pick
		["Marroquinería"] = 2108,	-- Leatherworking

		-- Russian
		["Cнятие шкур"] = 8613,	-- Skinning
	},

	EXPANSION_DATA = {
		{	-- Classic
			["icon"] = app.asset("Expansion_CLASSIC"),
			["lore"] = "Four years after the Battle of Mount Hyjal, tensions between the Alliance & the Horde begin to arise once again. Intent on settling the arid region of Durotar, Thrall's new Horde expanded its ranks, inviting the undead Forsaken to join orcs, tauren, & trolls. Meanwhile, dwarves, gnomes & the ancient night elves pledged their loyalties to a reinvigorated Alliance, guided by the human kingdom of Stormwind. After Stormwind's king, Varian Wrynn, mysteriously disappeared, Highlord Bolvar Fordragon served as Regent but his service was marred by the manipulations & mind control of Onyxia, who ruled in disguise as a human noblewoman. As heroes investigated Onyxia's manipulations, ancient foes surfaced in lands throughout the world to menace Horde & Alliance alike.",
		},
		{	-- The Burning Crusade
			["icon"] = app.asset("Expansion_TBC"),
			["lore"] = "The Burning Crusade is the first expansion.\n\nThe Doom Lord Kazzak reopened the Dark Portal to Outland, flooding Azeroth with the ravenous demons of the Burning Legion. Expeditions from the Horde and Alliance, reinforced by their new blood elf and draenei allies, passed through the gateway to stop the invasion at its source. On Outland's desiccated Hellfire Peninsula, the Alliance discovered several of their heroes who had crossed through the portal many years before, while the Horde made contact with the Mag'har - 'uncorrupted' orcs who had not participated in their race's original invasion of Azeroth. The expedition into Outland dragged Horde and Alliance armies further into conflict with the agents of the Legion and the lieutenants of Illidan Stormrage, who had claimed the shattered realm for his own.",
		},
		{	-- Wrath of the Lich King
			["icon"] = app.asset("Expansion_WOTLK"),
			["lore"] = "Wrath of the Lich King is the second expansion.\n\nIn the wake of the Sunwell's purification, a period of suspicious quiet had swept over the world. As if on cue, the undead Scourge launched a massive assault against the cities and towns of Azeroth, this time extending its reach far beyond the Eastern Kingdoms. Under pressure to respond with a full army, Warchief Thrall deployed an expedition force to Northrend led by Overlord Garrosh Hellscream. Meanwhile, the missing human king Varian Wrynn at last returned to Stormwind City and reclaimed his crown. He sent an equally powerful Alliance army, commanded by Bolvar Fordragon, to defeat the Lich King... And any Horde forces who would stand in their way.",
		},
		{	-- Cataclysm
			["icon"] = app.asset("Expansion_CATA"),
			["lore"] = "Cataclysm is the third expansion.\n\nThe victorious Northrend expeditions returned home to find all of Azeroth shaken by erratic elemental forces. This unrest preceded the return of the maddened Dragon Aspect Deathwing the Destroyer, who erupted from his lair in the bowels of the Elemental Plane, shattering Azeroth in the process. With the elemental realms now open to the world, chaotic elemental spirits and their tyrannical lords emerged to help the Destroyer and the nihilistic Twilight's Hammer cult bring about the Hour of Twilight: the end of all life on Azeroth.",
		},
		{	-- Mists of Pandaria
			["icon"] = app.asset("Expansion_MOP"),
			["lore"] = "Mists of Pandaria is the fourth expansion.\n\nWith Deathwing's menace ended, Warchief Garrosh Hellscream seized the opportunity to strike at the Alliance and expand the Horde's territory on Kalimdor. His assault completely obliterated the human city of Theramore, causing world-wide violence between the factions to erupt anew. A destructive naval skirmish left Alliance and Horde forces washed ashore on the fog-shrouded island of Pandaria, which had appeared in the open sea, defying modern maps and charts. As both warring factions established footholds on the resource-rich continent, they made contact with the noble pandaren, one of its most prolific peoples. This ancient race worked with the Alliance and Horde in the hopes of dispersing the Sha: dark, ephemeral beings roused from beneath Pandaria by the bloody conflict.",
		},
		{	-- Warlords of Draenor
			["icon"] = app.asset("Expansion_WOD"),
			["lore"] = "Warlords of Draenor is the fifth expansion.\n\nGarrosh Hellscream escaped justice with the assistance of the bronze dragon Kairozdormu, eventually finding himself in an alternate Draenor in the time before the original Horde had come to Azeroth. Hungry for vengeance, Garrosh provided his father, Grommash Hellscream, with the technology to assemble his ideal army—the conquering force called the Iron Horde. Grommash was quick to unite Draenor's orcish clans under his banner, and the clan leaders became the Iron Horde's warlords. Among them were the bloodthirsty Kargath Bladefist, the cunning Blackhand, the elder shaman Ner'zhul, and the fearless Kilrogg Deadeye. The Iron Horde took command of several vital locations on Draenor, subjugated the ogre city of Highmaul, and built massive fortifications like Blackrock Foundry to outfit the warlords' armies. Once the Iron Horde had Draenor in its grasp, the orcs invaded Azeroth through the Dark Portal, razed Nethergarde Keep, and seized control of Dreadmaul Hold. In retaliation, Khadgar assembled the champions of the Alliance and the Horde, leading them through the portal to stop the Iron Horde on Draenor once and for all. Garrosh ultimately met his end at Thrall's hands, and after an exhausting campaign, the heroes of Azeroth were able to defeat most of the Iron Horde's warlords. Khadgar's offensive dealt a crushing blow to the Iron Horde. Grommash's failure to give his warriors the victory he had promised bred dissent within the ranks, affording the warlock Gul'dan the opportunity to usurp the Iron Horde and summon the demonic Burning Legion to Draenor...",
		},
		{	-- Legion
			["icon"] = app.asset("Expansion_LEGION"),
			["lore"] = "Legion is the sixth expansion.\n\nGul'dan is expelled into Azeroth to reopen the Tomb of Sargeras & the gateway to Argus, commencing the third invasion of the Burning Legion. After the defeat at the Broken Shore, the defenders of Azeroth search for the Pillars of Creation, which were Azeroth's only hope for closing the massive demonic portal at the heart of the Tomb. However, the Broken Isles came with their own perils to overcome, from Xavius, to God-King Skovald, to the nightborne, & to Tidemistress Athissa. Khadgar moved Dalaran to the shores of this land; the city serves as a central hub for the heroes. The death knights of Acherus also took their floating necropolis to the Isles. The heroes of Azeroth sought out legendary artifact weapons to wield in battle, but also found unexpected allies in the form of the Illidari. Ongoing conflict between the Alliance & the Horde led to the formation of the class orders, with exceptional commanders putting aside faction to lead their classes in the fight against the Legion.",
		},
		{	-- Battle for Azeroth
			["icon"] = app.asset("Expansion_BFA"),
			["lore"] = "Battle for Azeroth is the seventh expansion.\n\nAzeroth paid a terrible price to end the apocalyptic march of the Legion's crusade—but even as the world's wounds are tended, it is the shattered trust between the Alliance and Horde that may prove the hardest to mend. In Battle for Azeroth, the fall of the Burning Legion sets off a series of disastrous incidents that reignites the conflict at the heart of the Warcraft saga. As a new age of warfare begins, Azeroth's heroes must set out on a journey to recruit new allies, race to claim the world's mightiest resources, and fight on several fronts to determine whether the Horde or Alliance will lead Azeroth into its uncertain future.",
		},
		{	-- Shadowlands
			["icon"] = app.asset("Expansion_SL"),
			["lore"] = "Shadowlands is the eighth expansion.\n\nThe veil between life and death is no more.\n\nWith a single act of destruction, Sylvanas Windrunner has ripped open the way to the afterlife. Azeroth's staunchest defenders have been dragged into all-consuming darkness. An ancient force of death threatens to break its bonds and unravel reality.\n\nHidden realms of wonder and horror await any who would pass to the other side. The Shadowlands is home to an entire realm of the departed; it is a world between worlds whose delicate balance preserves life and death itself.",
		},
		{	-- Dragonflight
			["icon"] = app.asset("Expansion_DF"),
			["lore"] = "Dragonflight is the ninth expansion.\n\nThe dragonflights of Azeroth have returned, called upon to defend their ancestral home, the Dragon Isles. Surging with elemental magic and the life energies of Azeroth, the Isles are awakening once more, and it's up to you to explore their primordial wonder and discover long-forgotten secrets.",
		},
		{	-- The War Within
			["icon"] = app.asset("Expansion_TWW"),
			["lore"] = "The War Within is the tenth expansion for World of Warcraft and the beginning of the Worldsoul Saga.\n\nJourney through never-before-seen subterranean worlds filled with hidden wonders and lurking perils, down to the dark depths of the nerubian empire, where the malicious Harbinger of the Void is gathering arachnid forces to bring Azeroth to its knees.",
		},
		{	-- Midnight
			["icon"] = app.asset("Expansion_MN"),
			["lore"] = "Midnight is the eleventh expansion for World of Warcraft and the second chapter of the Worldsoul Saga.\n\nReturn to Quel'Thalas, where the forces of the Void have invaded Azeroth, intent on claiming the Sunwell and plunging the world into darkness and fear. Reunify the scattered elven tribes of Azeroth and ultimately fight alongside the forces of the Light to banish the Shadow forever.",
		},
		{	-- The Last Titan
			["icon"] = app.asset("Expansion_TLT"),
			["lore"] = "The Last Titan is the twelfth expansion for World of Warcraft and the final installment of the Worldsoul Saga.",
		},
	},
	UNOBTAINABLE_ITEM_TEXTURES = {
		[0] = 374225,	-- 0 Available, but not due to Current Character filters
		app.asset("status-unobtainable"),	-- 1
		app.asset("status-prerequisites"),	-- 2
		"",									-- 3, we want no icon for these
		app.asset("status-seasonal-unavailable"),	-- 4 Seasonal unavailable
		app.asset("status-seasonal-available"),	-- 5 Seasonal available
		app.asset("status-unsorted"),	-- 6 Unsorted
	},
};
L = setmetatable(L, { __index = function(t, k)
	if k == "ToDebugString" then return end
	app.report("MISSING LOCALE",k)
	rawset(t, k, UNKNOWN)
	return UNKNOWN
end })
app.L = L;

-- Abbreviations are used to reduce the length of the source locations
local ABBREVIATIONS = {
	["ALL THE THINGS"] = "ATT",
	["Expansion Pre"] = "Pre",
	["Expansion Features"] = "EF",
	[GROUP_FINDER] = "D&R",
	["Dungeons & Raids"] = "D&R",
	["Player vs Player"] = STAT_CATEGORY_PVP,
	["Player vs. Player"] = STAT_CATEGORY_PVP,
	["Outdoor Zones"] = LFG_TYPE_ZONE,
	-- Expansion sorted
	["Classic %> "] = "",
	["%> The Burning Crusade"] = "> BC",
	["%> Burning Crusade"] = "> BC",
	["%> The BC"] = "> BC",
	["%> The TBC"] = "> BC",							-- German locale issue
	["%> Wrath of the Lich King"] = "> WotLK",
	["%> Cataclysm"] = "> Cata",
	["Cataclysm "] = "Cata ",
	["%> Mists of Pandaria"] = "> MoP",
	["%> Warlords of Draenor"] = "> WoD",
	["%> Battle for Azeroth"] = "> BFA",
	["%> The Shadowlands"] = "> SL",
	["%> Shadowlands"] = "> SL",
	["%> Dragonflight"] = "> DF",
	["%> The War Within"] = "> TWW",
	["%> Midnight"] = "> MN",
	-- Dungeon & Raid
	["Normal"] = "N",
	["Heroic"] = "H",
	["Mythic"] = "M",
	["M Keystone"] = "M+",
	["Raid Finder"] = "LFR",
	["Looking For Raid"] = "LFR",
	["10 Player"] = "10M",
	["25 Player"] = "25M",
	[BATTLEGROUNDS] = "BGs",
	-- Random Season names where Blizzard used a word instead of number
	["Season One"] = "Season 1",
	["Season Two"] = "Season 2",
	["Season Three"] = "Season 3",
	["Season Four"] = "Season 4",
	-- Dungeon & Raid Names
	-- Classic
	["Scarlet Monastery of Old"] = "SM: Old",
	-- Cata
	["Baleroc, the Gatekeeper"] = "Baleroc",
	["The Conclave of Wind"] = "Conclave",
	["Hagara the Stormbinder"] = "Hagara",
	["Majordomo Staghelm"] = "Majordomo",
	["Omnotron Defense System"] = "Omnotron",
	["Theralion and Valiona"] = "Theralion&Valiona",
	["Yor'sahj the Unsleeping"] = "Yor'sahj",
	-- DF
	["Aberrus, the Shadowed Crucible"] = "Aberrus",
	["Amirdrassil, the Dream's Hope"] = "Amirdrassil",
	["Kazzara, the Hellforged"] = "Kazzara",
	["Larodar, Keeper of the Flame"] = "Larodar",
	["Nymue, Weaver of the Cycle"] = "Nymue",
	["Tindral Sageswift, Seer of the Flame"] = "Tindral Sageswift",
	-- Legion
	["Il'gynoth, The Heart of Corruption"] = "Il'gynoth",
	["Antorus, the Burning Throne"] = "Antorus",
	-- BFA
	["Ny'alotha, the Waking City"] = "Ny'alotha",
	-- SL
	["Tazavesh, the Veiled Market"] = "Tazavesh",
	-- TWW
	["Ara-Kara, City of Echoes"] = "Ara-Kara",
	["Mug'Zee, Heads of Security"] = "Mug'Zee",
	["Sikran, Captain of the Sureki"] = "Sikran",
	["Vexie and the Geargrinders"] = "Vexie & the Geargrinders",
	-- MID
	["The Voidspire"] = "Voidspire",
	["The Tidebound Grotto"] = "Tidebound Grotto",
	["Nymrissa Wavecaller"] = "Nymrissa",
	["The Venomous Abyss"] = "Venomous Abyss",
	["Nek'zali the Soulcoiler"] = "Nek'zali",
	["Vashnik the Malignant"] = "Vashnik",
	["The Lost Explorers"] = "Lost Explorers",
	["The Twin Fangs"] = "Twin Fangs",
	["The Coiled Altar"] = "Coiled Altar",
	-- Outdoor Zones
	["One Does Not Simply Walk Into Harandar"] = "One Does Not Simply...",
	["Quartermaster Miranda Breechlock"] = "Quartermaster Miranda",
	["Season "] = "S",
	["Sanctum Upgrades %> "] = "",
	["The Azure Span"] = "Azure Span",
	["The Forbidden Reach"] = "Forbidden Reach",
	["The Superbloom"] = "Superbloom",
	["The Waking Shores"] = "Waking Shores",
	["The Primalist Future"] = "Primalist Future",
	["The Storm's Fury"] = "Storm's Fury",
	["WoW Anniversary"] = "Anniversary",
	["Dragonriding Challenge: Dragon Isles: Gold > "] = "",
	["Dragon Racing Completionist: Gold > "] = "",
	["Reverse Racer: Gold > "] = "",
	["Emerald Dream Challenge Racing Completionist: Gold > "] = "",
	["Emerald Dream Racing Completionist: Gold > "] = "",
	["Forbidden Reach Challenge Racing Completionist: Gold > "] = "",
	["Forbidden Reach Racing Completionist: Gold > "] = "",
	["Zaralek Cavern Racing Completionist: Gold > "] = "",
	["Vaults of Atal'Utek"] = "Vaults",
	["The Coiled Isle"] = "Coiled Isle",

	["Vendors"] = "Vendor",
	["WoW's Anniversary %> "] = "",
	[BLACK_MARKET_AUCTION_HOUSE] = "BMAH",
	["Emissary Quests"] = "Emissary",
	["Item Sets"] = WARDROBE_SETS,
	["Zone Wide"] = LFG_TYPE_ZONE,
	["Mini World Events"] = "Mini",
	["Monthly World Events"] = CALENDAR_REPEAT_MONTHLY,
	[TRACKER_HEADER_WORLD_QUESTS] = "WQ",
	["Weekly World Events"] = CALENDAR_REPEAT_WEEKLY,
	["Covenant:"] = "Cov:",
	[CLASS.." %> "] = "",

	["Pet Journal"] = PETS,
	["Toy Box"] = TOY,
};
L.ABBREVIATIONS = ABBREVIATIONS;

app.GetCollectionIcon = function(state)
	return L[(state and (state == 2 and "COLLECTED_APPEARANCE_ICON" or "COLLECTED_ICON")) or "NOT_COLLECTED_ICON"];
end
app.GetCollectionText = function(state)
	return L[(state and (state == 2 and "COLLECTED_APPEARANCE" or "COLLECTED")) or "NOT_COLLECTED"];
end
app.GetCompletionIcon = function(state)
	return L[state and "COMPLETE_ICON" or "INCOMPLETE_ICON"];
end
app.GetCompletionText = function(state)
	return L[(state == 2 and "COMPLETE_OTHER") or (state and "COMPLETE") or "INCOMPLETE"];
end
app.GetSavedText = function(state)
	return L[state and "SAVED" or "INCOMPLETE"];
end

local localeString = GetLocale();
if localeString == "deDE" then
	L.EXPANSION_DATA[1].lore = "Vier Jahre nach der Schlacht am Berg Hyjal beginnen die Spannungen zwischen der Allianz und der Horde erneut zu wachsen. Mit der Absicht, die trockene Region von Durotar zu besiedeln, erweiterte Thralls neue Horde ihre Reihen und lud die untoten Verlassenen ein sich den Orcs, Tauren und Trollen anzuschließen. In der Zwischenzeit schworen die Zwerge, Gnome und die alten Nachtelfen der wiedererstarkten Allianz unter der Führung des menschlichen Königreichs Sturmwind ihre Loyalität. Nachdem der König Sturmwinds, Varian Wrynn, auf mysteriöse Weise verschwunden war, diente Hochlord Bolvar Fordragon als Regent. Sein Dienst wurde durch die Manipulation und der Gedankenkontrolle Onyxia's beeinträchtigt, die sich als menschliche Adlige tarnte und somit im Hintergrund regierte. Während die Helden Onyxias Manipulationen untersuchten, tauchten in den Ländern der Welt uralte Feinde auf und bedrohten die Horde und die Allianz gleichermaßen.";
	L.EXPANSION_DATA[2].lore = "The Burning Crusade ist die erste Erweiterung. Zu den Hauptmerkmalen gehören die Anhebung der maximalen Stufe auf 70, die Einführung der Blutelfen und der Draenei als spielbare Völker, sowie die neue Scherbenwelt mit vielen neuen Zonen, Instanzen, Gegenständen, Quests & Monstern.";
	L.EXPANSION_DATA[3].lore = "Wrath of the Lich King ist die zweite Erweiterung. Der Großteil dieser Erweiterung findet in Nordend statt und dreht sich um die Pläne des Lichkönigs. Zu den inhaltlichen Highlights gehören die Erhöhung der maximalen Stufe von 70 auf 80, die Einführung der neuen Todesritter Heldenklasse und neue PvP/Welt PvP Inhalte";
	L.EXPANSION_DATA[4].lore = "Cataclysm ist die dritte Erweiterung. Die Erweiterung spielt hauptsächlich in einem dramatisch umgestalteten Kalimdor & der Östlichen Königreiche auf der Welt von Azeroth und folgt der Rückkehr von Todesschwinge, der während seiner Rückkehr von Tiefenheim in diese Welt eine katastrophale Teilung verursacht. Mit Cataclysm kehren Spieler hauptsächlich auf die alten Kontinente von Azeroth zurück und betreten unter anderem neue Gebiete wie den Berg Hyjal's, die versunkende Welt von Vashj'ir, Tiefenheim, Uldum und das Zwielicht-Hochland. Außerdem sind zwei neue spielbare Völker, die Worgen und die Goblins, verfügbar. Die maximale Stufe wurde auf 85 erhöht, ermöglicht Spielern das Fliegen in Kalimdor & den Östlichen Königreichen, fügt den neuen Beruf der Archäologie & umschmieden der Rüstung hinzu und strukturiert die Welt selbst um";
	L.EXPANSION_DATA[5].lore = "Mists of Pandaria ist die vierte Erweiterung. Die Erweiterung konzentriert sich in erster Linie auf den Krieg zwischen Allianz und Horde, der durch die zufällige Wiederentdeckung von Pandaria ausgelöst wurde. Die Abenteurer entdecken das uralte Volk der Pandaren wieder, dessen Weisheit sie zu neuen Schicksalen führen wird, den uralten Feind des Pandarenreiches, die Mantiden und ihre legendären Unterdrücker, die rätselhaften Mogu. Das Land verändert sich mit der Zeit und der Konflikt zwischen Varian Wrynn und Garrosh Höllschrei eskaliert. Während in der Horde ein Bürgerkrieg ausbricht, schließen sich die Allianz und die Kräfte in der Horde, die gegen Höllschreis gewalttätigen Aufstand sind, zusammen, um den Kampf direkt gegen Höllschrei und seine von Sha berührten Verbündeten in Orgrimmar zu führen.";
	L.EXPANSION_DATA[6].lore = "Warlords of Draenor ist die fünfte Erweiterung. Across Draenor's savage jungles & battle-scarred plains, Azeroth's heroes will engage in a mythic conflict involving mystical draenei champions & mighty orc clans, & cross axes with the likes of Grommash Hellscream, Blackhand, & Ner'zhul at the height of their primal power. Players will need to scour this unwelcoming land in search of allies to help build a desperate defense against the old Horde's formidable engine of conquest, or else watch their own world's bloody, war-torn history repeat itself.";	-- TODO:
	L.EXPANSION_DATA[7].lore = "Legion ist die sechste Erweiterung. Gul'dan is expelled into Azeroth to reopen the Tomb of Sargeras & the gateway to Argus, commencing the third invasion of the Burning Legion. After the defeat at the Broken Shore, the defenders of Azeroth search for the Pillars of Creation, which were Azeroth's only hope for closing the massive demonic portal at the heart of the Tomb. However, the Broken Isles came with their own perils to overcome, from Xavius, to God-King Skovald, to the nightborne, & to Tidemistress Athissa. Khadgar moved Dalaran to the shores of this land, the city serves as a central hub for the heroes. The death knights of Acherus also took their floating necropolis to the Isles. The heroes of Azeroth sought out legendary artifact weapons to wield in battle, but also found unexpected allies in the form of the Illidari. Ongoing conflict between the Alliance & the Horde led to the formation of the class orders, with exceptional commanders putting aside faction to lead their classes in the fight against the Legion.";	-- TODO:
	L.EXPANSION_DATA[8].lore = "Battle for Azeroth ist die siebte Erweiterung. Azeroth paid a terrible price to end the apocalyptic march of the Legion's crusade—but even as the world's wounds are tended, it is the shattered trust between the Alliance and Horde that may prove the hardest to mend. In Battle for Azeroth, the fall of the Burning Legion sets off a series of disastrous incidents that reignites the conflict at the heart of the Warcraft saga. As a new age of warfare begins, Azeroth's heroes must set out on a journey to recruit new allies, race to claim the world's mightiest resources, and fight on several fronts to determine whether the Horde or Alliance will lead Azeroth into its uncertain future.";	-- TODO:
	L.EXPANSION_DATA[9].lore = "Shadowlands ist die achte Erweiterung. Was liegt hinter die Welt die du kennst? Die Shadowlands, Ruheplatz für jede sterbliche seele—tugendhaft oder abscheulich—die jemals gelebt hat.";
	L.EXPANSION_DATA[10].lore = "Dragonflight ist die neunte Erweiterung. Die Drachenschwärme von Azeroth sind zurück und folgen dem Ruf, die Dracheninseln, ihre angestammte Heimat, zu verteidigen. Erfüllt von elementarer Macht und Azeroths Lebensenergie erwachen die Inseln erneut, und es liegt an euch, ihre urzeitlichen Wunder zu erforschen und lang vergessene Geheimnisse ans Licht zu bringen.";

	for key,value in pairs({
		["Antorus, der Brennende Thron"] = "Antorus",	-- ["Antorus, the Burning Throne"] = "Antorus"
		[GROUP_FINDER] = "D&S",	-- ["Dungeons & Raids"] = "D&R"
		["The Burning Crusade"] = "TBC",
		["Burning Crusade"] = "TBC",
		["The BC"] = "TBC",
		["Wrath of the Lich King"] = "WotLK",
		["Cataclysm "] = "Cata ",
		["Mists of Pandaria"] = "MoP",
		["Warlords of Draenor"] = "WoD",
		["Battle for Azeroth"] = "BFA",
		["The Shadowlands"] = "SL",
		["Shadowlands"] = "SL",
		["Spieler gegen Spieler"] = "PvP",
		["Schlachtzugbrowser"] = "LFR",
		["Normal"] = "N",
		["Heroisch"] = "H",
		["Mythisch"] = "M",
		["Mythischer Schlüsselstein"] = "M+",
		["Ny'alotha, die Erwachte Stadt"] = "Ny'alotha",	-- ["Ny'alotha, the Waking City"] = "Ny'alotha"
		["Tazavesh, der Verhüllte Markt"] = "Tazavesh",	-- ["Tazavesh, the Veiled Market"] = "Tazavesh"
		["10 Spieler"] = "10M",
		["10 Spieler (Heroisch)"] = "10M (H)",
		["25 Spieler"] = "25M",
		["25 Spieler (Heroisch)"] = "25M (H)",
		["WoW Geburtstag"] = "Geburtstag",
	})
	do ABBREVIATIONS[key] = value; end
end
if localeString == "esES" or localeString == "esMX" then
	L.EXPANSION_DATA[1].lore = "Cuatro años después de la batalla del Monte Hyjal, tensiones entre la Alianza y la Horda empiezan a surgir nuevamente. Con la intención de establecerse en la región árida de Durotar, la nueva Horda de Thrall expande sus miembros, invitando a los no muertos a unirse a orcos, tauren, y trols. Mientras tanto, enanos, gnomos y los ancestrales elfos de la noche prometieron su lealtad a una Alianza revitalizada, guiada por el reino humano de Ventormenta. Después de que el rey de Ventormenta Varian Wrynn misteriosamente desapareciera, el Alto Señor Bolvar Fordragon sirve como Regente pero Su servicio se vio empañado por las manipulaciones y el control mental de Onyxia, quien gobierna disfrazada como una humana de la nobleza. Mientras los héroes investigaban las manipulaciones de Onyxia, antiguos enemigos surgieron en tierras de todo el mundo para amenazar a la Horda y a la Alianza por igual.";
	L.EXPANSION_DATA[2].lore = "The Burning Crusade es la primera expansión. Sus principales características incluyen un aumento del nivel máximo a 70, la introducción de los elfos de sangre y los draenei como razas jugables, y la incorporación del mundo de Terrallende, junto con varias zonas, mazmorras, objetos, misiones y monstruos nuevos.";
	L.EXPANSION_DATA[3].lore = "Wrath of the Lich King es la segunda expansión. La mayor parte del contenido de la expansión se desarrolla en Rasganorte y se centra en los planes del Rey Exánime. Entre sus contenidos más destacados se incluyen el aumento del límite de nivel de 70 a 80, la introducción de la clase de héroe caballero de la Muerte y nuevo contenido JcJ/JcJ en el mundo.";
	L.EXPANSION_DATA[4].lore = "Cataclysm es la tercera expansión. Ambientada principalmente en un Kalimdor y los Reinos del Este dramáticamente reforjados en el mundo de Azeroth, la expansión sigue el regreso de Alamuerte, quien provoca una nueva ruptura al realizar su cataclísmica reentrada al mundo desde Infralar. Cataclismo devuelve a los jugadores a los dos continentes de Azeroth durante la mayor parte de su campaña, abriendo nuevas zonas como el Monte Hyjal, el mundo sumergido de Vashj'ir, Infralar, Uldum y las Tierras Altas Crepusculares. Incluye dos nuevas razas jugables: los huargen y los goblins. La expansión aumenta el nivel máximo a 85, añade la capacidad de volar en Kalimdor y los Reinos del Este, introduce la arqueología, la reforja y reestructura el mundo.";
	L.EXPANSION_DATA[5].lore = "Mists of Pandaria es la cuarta expansión. Esta expansión se centra principalmente en la guerra entre la Alianza y la Horda, tras el redescubrimiento accidental de Pandaria. Los aventureros redescubren al antiguo pueblo pandaren, cuya sabiduría los guiará hacia nuevos destinos; a los antiguos enemigos del Imperio Pandaren, los mántides; y a sus legendarios opresores, los enigmáticos mogu. La tierra cambia con el tiempo y el conflicto entre Varian Wrynn y Garrosh Grito Infernal se intensifica. Mientras la guerra civil azota a la Horda, la Alianza y las fuerzas de la Horda opuestas al violento levantamiento de Grito Infernal unen fuerzas para llevar la batalla directamente a Grito Infernal y sus aliados tocados por el Sha en Orgrimmar.";
	L.EXPANSION_DATA[6].lore = "Warlords of Draenor es la quinta expansión. A través de las junglas salvajes y las llanuras asoladas por la batalla de Draenor, los héroes de Azeroth se enfrentarán en un conflicto mítico que involucra a místicos campeones draenei y poderosos clanes orcos, y se enfrentarán con personajes como Grommash Grito Infernal, Puño Negro y Ner'zhul en la cúspide de su poder primigenio. Los jugadores deberán recorrer esta tierra hostil en busca de aliados que les ayuden a construir una defensa desesperada contra la formidable máquina de conquista de la antigua Horda, o verán cómo se repite la sangrienta y bélica historia de su propio mundo.";
	L.EXPANSION_DATA[7].lore = "Legion es la sexta expansión. Gul'dan es expulsado a Azeroth para reabrir la Tumba de Sargeras y la puerta a Argus, dando inicio a la tercera invasión de la Legión Ardiente. Tras la derrota en la Costa Abrupta, los defensores de Azeroth buscan los Pilares de la Creación, la única esperanza de Azeroth para cerrar el enorme portal demoníaco en el corazón de la Tumba. Sin embargo, las Islas Abruptas llegaron con sus propios peligros que superar, desde Xavius hasta el Rey Dios Skovald, los nocheterna y la Señora de las Mareas Athissa. Khadgar trasladó Dalaran a las costas de esta tierra; la ciudad sirve como centro neurálgico para los héroes. Los caballeros de la Muerte de Acherus también llevaron su necrópolis flotante a las Islas. Los héroes de Azeroth buscaron armas artefacto legendarias para empuñar en batalla, pero también encontraron aliados inesperados en la forma de los Illidari. El conflicto en curso entre la Alianza y la Horda condujo a la formación de las órdenes de clases, con comandantes excepcionales que dejaron de lado la facción para liderar sus clases en la lucha contra la Legión.";
	L.EXPANSION_DATA[8].lore = "Battle for Azeroth es la séptima expansión. Azeroth pagó un precio terrible para poner fin a la marcha apocalíptica de la cruzada de la Legión; pero aunque las heridas del mundo se curen, la confianza rota entre la Alianza y la Horda podría ser la más difícil de sanar. En Battle for Azeroth, la caída de la Legión Ardiente desencadena una serie de incidentes desastrosos que reavivan el conflicto central de la saga de Warcraft. Con el inicio de una nueva era bélica, los héroes de Azeroth deben emprender un viaje para reclutar nuevos aliados, competir por los recursos más poderosos del mundo y luchar en varios frentes para determinar si la Horda o la Alianza liderarán Azeroth hacia su incierto futuro.";
	L.EXPANSION_DATA[9].lore = "Shadowlands es la octava expansión. ¿Qué hay más allá del mundo que conoces? Las Tierras Sombrías, lugar de descanso para cada alma mortal, virtuosa o vil, que haya existido jamás.";
	L.EXPANSION_DATA[10].lore = "Dragonflight es la novena expansión. Los Vuelos de Azeroth han regresado, llamados a defender su ancestral hogar, las Islas Dragón. Rebosante de magia elemental y de las energías vitales de Azeroth, este archipiélago despierta de nuevo. Está en tus manos explorar sus maravillas primordiales y descubrir los olvidados secretos que oculta.";
	L.EXPANSION_DATA[11].lore = "The War Within es la décima expansión de World of Warcraft y el inicio de la Saga Alma del Mundo. Viaja a través de mundos subterráneos nunca antes vistos, repletos de maravillas ocultas y peligros acechantes, hasta las oscuras profundidades del imperio nerubiano, donde la maligna Presagista del Vacío reúne fuerzas arácnidas para doblegar a Azeroth.";
	L.EXPANSION_DATA[12].lore = "Midnight es la undécima expansión de World of Warcraft y la segunda entrega de la saga Alma del Mundo.";
	L.EXPANSION_DATA[13].lore = "The Last Titan es la duodécima expansión de World of Warcraft y la última entrega de la saga Alma del Mundo.";

	for key,value in pairs({
		["Expansion Features"] = "CE",
		[GROUP_FINDER] = "BdG",
		["Dungeons & Raids"] = "MyB",
		-- Expansion sorted
		["Wrath of the Lich King"] = "Lich",
		-- Dungeon & Raid
		["Raid Finder"] = "BdB",
		["Looking For Raid"] = "BdB",
		["10 Player"] = "10",
		["10 Player (Heroic)"] = "10 (H)",
		["25 Player"] = "25",
		["25 Player (Heroic)"] = "25 (H)",
		[BATTLEGROUNDS] = "CdB",
		-- Dungeon & Raid Names
		-- Classic
		["Scarlet Monastery of Old"] = "ME: Viejo",
		-- Cata
		["Majordomo Staghelm"] = "Mayordomo",
		["Omnotron Defense System"] = "Omnitron",
		["Theralion and Valiona"] = "TheralionyValiona",
		-- DF
		["Tindral Sageswift, Seer of the Flame"] = "Tindral Sabioveloz",
		-- TWW
		["Enterprising Hero: The War Within Season Two"] = "Héroe Emprendedor: TWW T2",
		["The War Within Keystone Legend: SeasonTwo"] = "TWW Leyenda de la piedra angular: T2",
		["Vexie and the Geargrinders"] = "Vexie y los Cadenas",
		-- Outdoor Zones
		["Quartermaster Miranda Breechlock"] = "Intendente Miranda",
		["Season "] = "T ",
		["The Azure Span"] = "Tierras Azures",
		["The Forbidden Reach"] = "Confín Olvidado",
		["The Superbloom"] = "Superfloración",
		["The Waking Shores"] = "Orillas del Despertar",
		["The Primalist Future"] = "Futuro primalista",
		["The Storm's Fury"] = "Furia de la tormenta",
		["WoW Anniversary"] = "Aniversario",

		[BLACK_MARKET_AUCTION_HOUSE] = "CSMN",
		["Emissary Quests"] = "Emisario",
		[TRACKER_HEADER_WORLD_QUESTS] = "MM",
		["Covenant:"] = "Curia:",
	})
	do ABBREVIATIONS[key] = value; end

	if localeString == "esMX" then
		L.EXPANSION_DATA[1].lore = "Cuatro años después de la batalla del Monte Hyjal, tensiones entre la Alianza y la Horda empiezan a surgir nuevamente. Con la intención de establecerse en la región árida de Durotar, la nueva Horda de Thrall expande sus miembros, invitando a los no muertos a unirse a orcos, tauren, y trols. Mientras tanto, enanos, gnomos y los ancestrales elfos de la noche prometieron su lealtad a una Alianza revitalizada, guiada por el reino humano de Ventormenta. Después de que el rey de Ventormenta Varian Wrynn misteriosamente desapareciera, el Alto Señor Bolvar Fordragon sirve como Regente pero Su servicio se vio empañado por las manipulaciones y el control mental de Onyxia, quien gobierna disfrazada como una humana de la nobleza. Mientras los héroes investigaban las manipulaciones de Onyxia, antiguos enemigos surgieron en tierras de todo el mundo para amenazar a la Horda y a la Alianza por igual.";
		L.EXPANSION_DATA[2].lore = "The Burning Crusade es la primera expansión. Sus principales características incluyen un aumento del nivel máximo a 70, la introducción de los elfos de sangre y los draenei como razas jugables, y la incorporación del mundo de Terrallende, junto con varias zonas, calabozos, objetos, misiones y monstruos nuevos.";
		L.EXPANSION_DATA[3].lore = "Wrath of the Lich King es la segunda expansión. La mayor parte del contenido de la expansión se desarrolla en Rasganorte y se centra en los planes del Rey Exánime. Entre sus contenidos más destacados se incluyen el aumento del límite de nivel de 70 a 80, la introducción de la clase de héroe caballero de la Muerte y nuevo contenido JcJ/JcJ en el mundo.";
		L.EXPANSION_DATA[4].lore = "Cataclysm es la tercera expansión. Ambientada principalmente en un Kalimdor y los Reinos del Este dramáticamente reforjados en el mundo de Azeroth, la expansión sigue el regreso de Alamuerte, quien provoca una nueva ruptura al realizar su cataclísmica reentrada al mundo desde Infralar. Cataclismo devuelve a los jugadores a los dos continentes de Azeroth durante la mayor parte de su campaña, abriendo nuevas zonas como el Monte Hyjal, el mundo sumergido de Vashj'ir, Infralar, Uldum y las Tierras Altas Crepusculares. Incluye dos nuevas razas jugables: los huargen y los goblins. La expansión aumenta el nivel máximo a 85, añade la capacidad de volar en Kalimdor y los Reinos del Este, introduce la arqueología, la reforja y reestructura el mundo.";
		L.EXPANSION_DATA[5].lore = "Mists of Pandaria es la cuarta expansión. Esta expansión se centra principalmente en la guerra entre la Alianza y la Horda, tras el redescubrimiento accidental de Pandaria. Los aventureros redescubren al antiguo pueblo pandaren, cuya sabiduría los guiará hacia nuevos destinos; a los antiguos enemigos del Imperio Pandaren, los mántides; y a sus legendarios opresores, los enigmáticos mogu. La tierra cambia con el tiempo y el conflicto entre Varian Wrynn y Garrosh Grito Infernal se intensifica. Mientras la guerra civil azota a la Horda, la Alianza y las fuerzas de la Horda opuestas al violento levantamiento de Grito Infernal unen fuerzas para llevar la batalla directamente a Grito Infernal y sus aliados tocados por el Sha en Orgrimmar.";
		L.EXPANSION_DATA[6].lore = "Warlords of Draenor es la quinta expansión. A través de las junglas salvajes y las llanuras asoladas por la batalla de Draenor, los héroes de Azeroth se enfrentarán en un conflicto mítico que involucra a místicos campeones draenei y poderosos clanes orcos, y se enfrentarán con personajes como Grommash Grito Infernal, Puño Negro y Ner'zhul en la cúspide de su poder primigenio. Los jugadores deberán recorrer esta tierra hostil en busca de aliados que les ayuden a construir una defensa desesperada contra la formidable máquina de conquista de la antigua Horda, o verán cómo se repite la sangrienta y bélica historia de su propio mundo.";
		L.EXPANSION_DATA[7].lore = "Legion es la sexta expansión. Gul'dan es expulsado a Azeroth para reabrir la Tumba de Sargeras y la puerta a Argus, dando inicio a la tercera invasión de la Legión Ardiente. Tras la derrota en la Costa Quebrada, los defensores de Azeroth buscan los Pilares de la Creación, la única esperanza de Azeroth para cerrar el enorme portal demoníaco en el corazón de la Tumba. Sin embargo, las Islas Quebradas llegaron con sus propios peligros que superar, desde Xavius hasta el Rey Dios Skovald, los natonocturnos y la Señora de las Mareas Athissa. Khadgar trasladó Dalaran a las costas de esta tierra; la ciudad sirve como centro neurálgico para los héroes. Los caballeros de la Muerte de Acherus también llevaron su necrópolis flotante a las Islas. Los héroes de Azeroth buscaron armas artefacto legendarias para empuñar en batalla, pero también encontraron aliados inesperados en la forma de los Illidari. El conflicto en curso entre la Alianza y la Horda condujo a la formación de las órdenes de clases, con comandantes excepcionales que dejaron de lado la facción para liderar sus clases en la lucha contra la Legión.";
		L.EXPANSION_DATA[8].lore = "Battle for Azeroth es la séptima expansión. Azeroth pagó un precio terrible para poner fin a la marcha apocalíptica de la cruzada de la Legión; pero aunque las heridas del mundo se curen, la confianza rota entre la Alianza y la Horda podría ser la más difícil de sanar. En Battle for Azeroth, la caída de la Legión Ardiente desencadena una serie de incidentes desastrosos que reavivan el conflicto central de la saga de Warcraft. Con el inicio de una nueva era bélica, los héroes de Azeroth deben emprender un viaje para reclutar nuevos aliados, competir por los recursos más poderosos del mundo y luchar en varios frentes para determinar si la Horda o la Alianza liderarán Azeroth hacia su incierto futuro.";
		L.EXPANSION_DATA[9].lore = "Shadowlands es la octava expansión. ¿Qué hay más allá del mundo que conoces? Las Tierras de las Sombras, lugar de descanso para cada alma mortal, virtuosa o vil, que haya existido jamás.";
		L.EXPANSION_DATA[10].lore = "Dragonflight es la novena expansión. Los Vuelos de Azeroth han regresado, llamados a defender su ancestral hogar, las Islas Dragón. Rebosante de magia elemental y de las energías vitales de Azeroth, este archipiélago despierta de nuevo. Está en tus manos explorar sus maravillas primordiales y descubrir los olvidados secretos que oculta.";
		L.EXPANSION_DATA[11].lore = "The War Within es la décima expansión de World of Warcraft y el inicio de la Saga Worldsoul. Viaja a través de mundos subterráneos nunca antes vistos, repletos de maravillas ocultas y peligros acechantes, hasta las oscuras profundidades del imperio nerubiano, donde la maligna Emisaria del Vacío reúne fuerzas arácnidas para doblegar a Azeroth.";
		L.EXPANSION_DATA[12].lore = "Midnight es la undécima expansión de World of Warcraft y la segunda entrega de la saga Worldsoul.";
		L.EXPANSION_DATA[13].lore = "The Last Titan es la duodécima expansión de World of Warcraft y la última entrega de la saga Worldsoul.";

		for key,value in pairs({
			["Expansion Features"] = "CE",
			[GROUP_FINDER] = "BdG",
			["Dungeons & Raids"] = "CyB",
			-- Expansion sorted
			["Wrath of the Lich King"] = "Lich",
			-- Dungeon & Raid
			["Raid Finder"] = "BdB",
			["Looking For Raid"] = "BdB",
			["10 Player"] = "10",
			["10 Player (Heroic)"] = "10 (H)",
			["25 Player"] = "25",
			["25 Player (Heroic)"] = "25 (H)",
			[BATTLEGROUNDS] = "CdB",
			-- Dungeon & Raid Names
			-- Classic
			["Scarlet Monastery of Old"] = "ME: Viejo",
			-- Cata
			["Majordomo Staghelm"] = "Mayordomo",
			["Omnotron Defense System"] = "Omnitron",
			["Theralion and Valiona"] = "TheralionyValiona",
			-- DF
			["Tindral Sageswift, Seer of the Flame"] = "Yescal Sabioveloz",
			-- TWW
			["Enterprising Hero: The War Within Season Two"] = "Héroe Emprendedor: TWW T2",
			["The War Within Keystone Legend: SeasonTwo"] = "TWW Leyenda de la piedra angular: T2",
			["Vexie and the Geargrinders"] = "Vexie y los rugemotores",
			-- Outdoor Zones
			["Quartermaster Miranda Breechlock"] = "Intendente Miranda",
			["Season "] = "T ",
			["The Azure Span"] = "Trecho Azur",
			["The Forbidden Reach"] = "Confín Prohibido",
			["The Superbloom"] = "Superflorecimiento",
			["The Waking Shores"] = "Costas del Despertar",
			["The Primalist Future"] = "Futuro primalista",
			["The Storm's Fury"] = "Furia de la tormenta",
			["WoW Anniversary"] = "Aniversario",
			[BLACK_MARKET_AUCTION_HOUSE] = "CSMN",
			["Emissary Quests"] = "Emisario",
			[TRACKER_HEADER_WORLD_QUESTS] = "MM",
			["Covenant:"] = "Pacto:",
		})
		do ABBREVIATIONS[key] = value; end
	end
end
if localeString == "frFR" then
	L.EXPANSION_DATA[1].lore = "Déterminée à s’installer dans la région aride de Durotar, la nouvelle Horde de Thrall étoffa ses rangs, en invitant les Réprouvés morts-vivants à rejoindre les orcs, les taurens et les trolls. De leur côté, les nains, les gnomes et les anciens elfes de la nuit jurèrent fidélité à l’Alliance revigorée, sous la houlette du royaume humain de Hurlevent. Après la mystérieuse disparition du roi de Hurlevent Varian Wrynn, le généralissime Bolvar Fordragon assura le rôle de régent. Mais son autorité fut contrariée par les manipulations et le contrôle mental du dragon noir Onyxia, qui tirait les ficelles sous l’apparence d’une humaine appartenant à la noblesse. Tandis que des héros enquêtaient sur les manipulations d’Onyxia, d’anciens adversaires refirent surface un peu partout dans le monde, menaçant tout aussi bien la Horde que l’Alliance.";
	L.EXPANSION_DATA[2].lore = "The Burning Crusade est la 1ère extension. Le seigneur funeste Kazzak étant parvenu à rouvrir la Porte des ténèbres en Outreterre, il fit déferler sur Azeroth les démons enragés de la Légion ardente. Des expéditions de la Horde et de l’Alliance, respectivement renforcées par les elfes de sang et les draeneï, franchirent le portail afin de stopper l’invasion à sa source. En Outreterre, dans l’aride péninsule des Flammes infernales, l’Alliance retrouva plusieurs de ses héros qui avaient franchi le portail bien des années auparavant, tandis que la Horde put entrer en contact avec les Mag’har, des orcs non-corrompus qui n’avaient pas pris part à la première invasion d’Azeroth par ceux de leur race. L’expédition en Outreterre plongea les armées de la Horde et de l’Alliance dans un intense conflit contre les agents de la Légion et les lieutenants d’Illidan Hurlorage, qui s’était approprié ce monde brisé.";
	L.EXPANSION_DATA[3].lore = "Wrath of the Lich King est la 2ème extension. À la suite de la purification du Puits de soleil, le monde connut une période d’accalmie étrangement suspecte. Puis, subitement, le Fléau mort-vivant lança un assaut massif contre les cités et les villes d’Azeroth, frappant cette fois bien au-delà des royaumes de l’Est. Poussé à réagir vigoureusement, le chef de guerre Thrall déploya une force expéditionnaire dans le Norfendre sous les ordres du suzerain Garrosh Hurlenfer. Pendant ce temps, le roi humain disparu Varian Wrynn regagnait la cité de Hurlevent et récupérait sa couronne. Il envoya alors une armée de l’Alliance de puissance équivalente, sous les ordres de Bolvar Fordragon, à l’assaut du roi-liche… et de toutes les forces de la Horde qui se dresseraient en travers de sa route.";
	L.EXPANSION_DATA[4].lore = "Cataclysm est la 3ème extension. Les expéditions victorieuses du Norfendre regagnèrent leurs demeures, mais découvrirent bien vite que toute Azeroth était affectée par des instabilités des forces élémentaires. Ces troubles précédaient en fait le retour de l’Aspect draconique enragé Aile de mort le Destructeur, qui surgit des tréfonds du plan élémentaire, disloquant Azeroth au passage. Les mondes élémentaires étant désormais ouverts, des esprits élémentaires chaotiques et leurs seigneurs tyranniques émergèrent afin d’aider le Destructeur et le culte nihiliste du Marteau du crépuscule à provoquer l’Heure du crépuscule : la fin de toute vie sur Azeroth.";
	L.EXPANSION_DATA[5].lore = "Mists of Pandaria est la 4ème extension. La menace d’Aile de mort étant écartée, le chef de guerre Garrosh Hurlenfer saisit l’occasion pour attaquer l’Alliance et agrandir le territoire de la Horde en Kalimdor. Son offensive anéantit littéralement la cité humaine de Theramore, ravivant la haine et les violences entre les deux factions à travers le monde. Une escarmouche navale dévastatrice expédia les soldats de l’Alliance et de la Horde sur les rives brumeuses de l’île de la Pandarie qui venait de surgir au large, au grand dam des atlas et autres cartes marines les plus modernes. Alors que les deux factions en guerre s’apprêtaient à s’installer sur ce continent aux ressources abondantes, elles firent la connaissance des principaux habitants de l’île : les nobles pandarens. Cette ancienne race s’unit à l’Alliance et à la Horde dans l’espoir de détruire les sha, sombres et antiques créatures évanescentes, que ce conflit sanglant faisait ressurgir des entrailles de la Pandarie.";
	L.EXPANSION_DATA[6].lore = "Warlords of Draenor est la 5ème extension. Après avoir échappé à la justice grâce au dragon de bronze Kairozdormu, Garrosh Hurlenfer trouva refuge dans une Draenor parallèle, à une époque où la Horde originelle n’avait pas encore débarqué en Azeroth. Assoiffé de vengeance, le fuyard fournit à son père, Grommash Hurlenfer, la technologie dont il avait besoin pour lever son armée idéale, une formidable force d’invasion qui prit le nom de Horde de Fer. Grommash unit rapidement sous sa bannière les différents clans orcs de Draenor et fit de leurs chefs les seigneurs de guerre de sa Horde de Fer. Parmi eux se trouvaient le sanguinaire Kargath Lamepoing, Main-Noire le fourbe, le vieux chaman Ner’zhul et l’intrépide Kilrogg Oeil-Mort. La Horde de Fer se lança alors à l’assaut de plusieurs régions stratégiques de Draenor, s’empara de la ville ogre de Cognefort et bâtit d’imposantes fortifications, dont la fonderie des Rochenoires, pour équiper les armées de ces seigneurs de guerre. La Horde de Fer ayant soumis Draenor, les orcs empruntèrent la Porte des ténèbres pour envahir Azeroth, rasèrent Rempart-du-Néant et prirent le contrôle du bastion Cognepeur. L’archimage Khadgar riposta en rassemblant les champions de l’Alliance et de la Horde pour les mener par-delà la Porte et mettre un terme aux exactions de la Horde de Fer en Draenor. Garrosh fut finalement tué par Thrall, et après une campagne éreintante, les héros d’Azeroth parvinrent à triompher de la plupart des seigneurs de guerre ennemis. L’offensive de Khadgar porta un coup terrible à la Horde de Fer. Incapable de mener ses guerriers à la victoire comme il le leur avait promis, Grommash vit croître un profond mécontentement dans les rangs de son armée. Profitant de cette occasion, le démoniste Gul’dan usurpa son commandement et invoqua la démoniaque Légion ardente en Draenor…";
	L.EXPANSION_DATA[7].lore = "Legion est la 6ème extension. À la suite de la bataille de Draenor, le fourbe Gul’dan se retrouva en Azeroth. Tourmenté par les murmures de Kil’jaeden le Trompeur, il ouvrit la Tombe de Sargeras et ainsi un portail permettant à la Légion ardente d’envahir Azeroth. Le démoniste soumit alors les habitants des îles Brisées, dont les Sacrenuit de la ville antique de Suramar et leur chef, la grande magistrice Élisande. L’Alliance et la Horde prirent le Rivage Brisé d’assaut dans l’espoir d’arrêter Gul’dan et les forces de la Légion avant qu’il ne soit trop tard, mais elles échouèrent, et le roi Varian Wrynn ainsi que le chef de guerre Vol’jin perdirent la vie. Dans un effort désespéré pour réunir les factions éparpillées, l’archimage Khadgar découvrit les piliers de la Création, les seuls instruments capables de sceller la tombe à nouveau. Tandis que les habitants des îles Brisées sont libérés de l’emprise de la Légion, les forces de l’Alliance et de la Horde se rapprochent du palais Sacrenuit, le quartier général de Gul’dan, déterminées à mettre un terme à la menace qu’il représente une bonne fois pour toutes…";
	L.EXPANSION_DATA[8].lore = "Battle for Azeroth est la 7ème extension. Les blessures ouvertes en Azeroth par Sargeras, le titan noir, ont fait apparaître une substance instable : l’azérite, le sang de la planète elle-même. Les tensions entre la Horde et l’Alliance ont redoublé d’intensité depuis que les deux factions ont découvert le véritable pouvoir de l’azérite, marquant le début d’une guerre totale qui a mené à la chute de Teldrassil et Fossoyeuse. Affaiblies et à la recherche de nouveaux alliés, l’Alliance et la Horde ont sollicité l’aide de leurs plus valeureux héros pour étayer leurs rangs. Jaina Portvaillant s’est rendue dans son royaume natal, Kul Tiras, dans l’espoir de convaincre les siens de revenir dans l’Alliance. Elle y a rencontré des nobles querelleurs et un peuple amer, unis dans leur mépris à l’égard de ses actions passées. De son côté, la Horde a fait sortir la princesse zandalari Talanji de la prison de Hurlevent. En retour, celle-ci s’est efforcée de convaincre les Trolls zandalari de prêter main-forte à la Horde malgré la réticence de son père, le roi Rastakhan. Ces efforts diplomatiques ont porté leurs fruits, et avec l’appui de leurs nouveaux alliés, les deux factions ont pu établir de nouveaux avant-postes en Zandalar et en Kul Tiras. Aux côtés de leurs nouveaux frères d’armes, l’Alliance et la Horde se tiennent une fois de plus sur les rives de la guerre, alors que les flots de la vengeance menacent à l’horizon…";
	L.EXPANSION_DATA[9].lore = "Shadowlands est la 8ème extension. Après avoir fui Orgrimmar, Sylvanas Coursevent met le cap vers la citadelle de la Couronne de glace. Là, elle affronte Bolvar, le roi-liche, et s’empare du Heaume de domination. Par un simple acte de destruction, Sylvanas ouvre le passage vers le royaume de l’au-delà : l’Ombreterre, un monde entre les mondes dont l’équilibre délicat préserve aussi bien la vie que la mort. Anduin, Baine, Jaina, Thrall et les héros d’Azeroth suivent Sylvanas en Ombreterre, mais se retrouvent pris au piège dans l’Antre, un royaume effroyable réservé aux âmes malfaisantes au-delà de toute rédemption. Après avoir réussi à s’échapper envers et contre tout, nos héros finissent par se rendre à Oribos, la cité éternelle qui accueille habituellement toutes les âmes fraîchement arrivées en Ombreterre. Ils découvrent alors que l’impassible Arbitre, chargée d’aiguiller les défunts vers leur dernière demeure, est en sommeil et incapable d’honorer ses devoirs. Pire encore, les quatre congrégations de l’Ombreterre ont plongé dans le chaos, et se livrent bataille pour s’approprier une ressource aussi rare que vitale : l’anima. Les héros d’Azeroth décident de venir en aide aux habitants de l’Ombreterre, espérant lever le voile sur les agissements de Sylvanas. Ils finissent par découvrir un traître au sein des congrégations : Denathrius, fondateur et dirigeant de Revendreth, foyer des Venthyrs. Ce dernier assiste secrètement Sylvanas dans son projet de libérer leur mystérieux bienfaiteur commun : une entité surnommée le Geôlier, qui règne sur tout l’Antre. L’infâme seigneur de Revendreth est mis en déroute dans son propre domaine, le château Nathria, mais Sylvanas et le Geôlier ont déjà mis leur plan à exécution : utiliser Anduin contre son gré pour servir leurs terribles desseins.";
	L.EXPANSION_DATA[10].lore = "Dragonflight est la 9ème extension. Les Vols draconiques d’Azeroth sont de retour pour défendre leur foyer ancestral, les îles aux Dragons. Débordantes de magie élémentaire et de l’essence vitale d’Azeroth, les îles s’éveillent de nouveau et vous invitent à découvrir leurs merveilles primordiales et leurs secrets longtemps oubliés.";

	for key,value in pairs({
		["Antorus, le Trône ardent"] = "Antorus",	-- ["Antorus, the Burning Throne"] = "Antorus"
		["Expansion Pre"] = "Pré",
		["Expansion Features"] = "CE",
		[GROUP_FINDER] = "D&R",	-- ["Dungeons & Raids"] = "D&R"
		["The Burning Crusade"] = "BC",
		["Burning Crusade"] = "BC",
		["The BC"] = "BC",
		["Wrath of the Lich King"] = "WotLK",
		["Cataclysm "] = "Cata ",
		["Mists of Pandaria"] = "MoP",
		["Warlords of Draenor"] = "WoD",
		["Battle for Azeroth"] = "BfA",
		["The Shadowlands"] = "SL",
		["Shadowlands"] = "SL",
		["Player vs Player"] = "JcJ",
		["Raid Finder"] = "LFR",
		["Looking For Raid"] = "LFR",
		["Normal"] = "N",
		["Heroic"] = "H",
		["Mythic"] = "M",
		["Clé mythique"] = "M+",
		["Ny’alotha, la cité en éveil"] = "Ny’alotha",	-- ["Ny'alotha, the Waking City"] = "Ny'alotha"
		["Tazavesh, le marché dissimulé"] = "Tazavesh",	-- ["Tazavesh, the Veiled Market"] = "Tazavesh"
		["10 Player"] = "10J",
		["10 Player (Heroic)"] = "10J (H)",
		["25 Player"] = "25J",
		["25 Player (Heroic)"] = "25J (H)",
		["Emissary Quests"] = "Émissaire de quêtes",
		[TRACKER_HEADER_WORLD_QUESTS] = "WQ",	-- ["World Quests"] = "WQ"
		["WoW Anniversary"] = "Anniversaire",
		["Covenant:"] = "Cov :",
	})
	do ABBREVIATIONS[key] = value; end
end
if localeString == "itIT" then
	L.EXPANSION_DATA[10].lore = "Dragonflight is the ninth expansion. Gli Stormi dei Draghi di Azeroth sono tornati, richiamati a difendere la loro dimora ancestrale, le Isole dei Draghi. Ricche di magia elementale e delle energie vitali di Azeroth, le isole si sono risvegliate, e starà a te esplorare le loro meraviglie primordiali e i loro segreti dimenticati da tempo immemore.";	-- TODO: First sentence

	for key,value in pairs({
		["Antorus, il Trono Infuocato"] = "Antorus",	-- ["Antorus, the Burning Throne"] = "Antorus"
		["Ny'alotha, la Città Risvegliata"] = "Ny'alotha",	-- ["Ny'alotha, the Waking City"] = "Ny'alotha"
		["Tazavesh, il Bazar Celato"] = "Tazavesh",	-- ["Tazavesh, the Veiled Market"] = "Tazavesh"
	})
	do ABBREVIATIONS[key] = value; end
end
if localeString == "ptBR" then
	L.EXPANSION_DATA[10].lore = "Dragonflight is the ninth expansion. As revoadas dragônicas de Azeroth retornaram, convocadas a defender seu lar ancestral, as Ilhas do Dragão. Repletas de magia elemental e das energias vitais de Azeroth, as Ilhas despertam uma vez mais. Cabe a você explorar suas maravilhas primordiais e revelar segredos há muito esquecidos.";	-- TODO: First sentence

	for key,value in pairs({
		["Antorus, o Trono Ardente"] = "Antorus",	-- ["Antorus, the Burning Throne"] = "Antorus"
		["Ny'alotha, a Cidade Desperta"] = "Ny'alotha",	-- ["Ny'alotha, the Waking City"] = "Ny'alotha"
		["Tazavesh, o Mercado Oculto"] = "Tazavesh",	-- ["Tazavesh, the Veiled Market"] = "Tazavesh"
	})
	do ABBREVIATIONS[key] = value; end
end
if localeString == "ruRU" then
	L.EXPANSION_DATA[1].name = "Classic";
	L.EXPANSION_DATA[1].lore = "Полный решимости заселить засушливые земли Дуротара, Тралл позволил Отрекшимся присоединиться к Орде, состоявшей из орков, тауренов и троллей. В то же время дворфы, гномы и древние ночные эльфы присягнули Альянсу, управляемому королевством людей. После таинственного исчезновения короля Штормграда Вариана Ринна, регентом был назначен Верховный лорд Болвар Фордрагон, но истинная власть находилась в руках черного дракона Ониксии, скрывавшейся под личиной дворянки и подчинившей Фордрагона своей воле. По мере того как герои узнавали новые подробности страшного заговора, во всех концах мира пробуждались древние силы, представлявшие угрозу как для Альянса, так и для Орды.";
	L.EXPANSION_DATA[2].lore = "Владыка Судеб Каззак вновь открыл Темный портал в Запределье, из которого в Азерот хлынули кровожадные демоны Пылающего Легиона. Эльфы крови и дренеи присоединились к экспедиционным силам Альянса и Орды, которые отправились через портал в самое сердце Запределья, чтобы нанести поражение демонам прямо в их логове. На испепеленном Полуострове Адского Пламени в Запределье герои Альянса обнаружили нескольких своих соплеменников, которые давным-давно прошли через портал. В это же время воины Орды встретились с «неоскверненными» орками из племени Маг'хар, которые не участвовали во вторжении на Азерот. В ходе кампании в Запределье союзные войска все больше увязали в конфликте с Легионом и подручными Иллидана Ярости Бури, который распространил свое влияние на все уголки разрушенного мира.";
	L.EXPANSION_DATA[3].lore = "Когда Солнечный Колодец был очищен от скверны, в мире наступило спокойствие, причем настолько безмятежное, что просто не могло не вызвать подозрений. Внезапно, как по сигналу, войска Плети приступили к планомерному нападению на города по всему Азероту уже и за пределами Восточных Королевств. Вождь Тралл был вынужден принять решительные меры и направил в Нордскол экспедиционный корпус под началом Гарроша Адского Крика. Тем временем в Штормград, наконец, вернулся король людей Вариан Ринн и занял свое законное место на престоле. На бой с Королем-личом он выставил внушительное войско Альянса под командованием Болвара Фордрагона. Кроме того, воины Альянса должны были подавить любое сопротивление Орды.";
	L.EXPANSION_DATA[4].lore = "Экспедиции в Нордскол вернулись с победой, но внезапно на Азерот обрушились разгневанные элементали — знак, что грядет возвращение аспекта драконов Смертокрыла Разрушителя. Он покинул свое логово и принес в Азерот разрушение, открыв проходы в Царство Стихий, через которые хлынули беснующиеся элементали и их владыки. Они намерены помочь Смертокрылу и отвратительному культу Сумеречного Молота приблизить Время Сумерек и уничтожить все живое в Азероте.";
	L.EXPANSION_DATA[5].lore = "От Смертокрыла мир удалось спасти, и вождь Гаррош Адский Крик решил: когда, как не теперь, нанести удар по Альянсу и расширить владения Орды в Калимдоре. Под натиском его армии пал и был разрушен до основания город людей Терамор. По всему миру противостояние между фракциями разгорелось с новой силой. После крупного морского сражения остатки флота Орды и Альянса прибило к туманным берегам Пандарии — таинственного континента, не отмеченного ни на одной карте. На берегу этой богатой земли враждующие фракции встретили благородных пандаренов — один из главных местных народов. Пандарены вступили в союз с Альянсом и Ордой, надеясь с их помощью изгнать со своих земель злобных ша — бестелесных созданий, явившихся на свет из недр Пандарии в давней кровопролитной войне.";
	L.EXPANSION_DATA[6].lore = "Гаррош Адский Крик бежал от правосудия, в чем ему помог бронзовый дракон Кайроздорму. Бывшему вождю удалось вернуться назад во времени и попасть на Дренор еще до вторжения Орды в Азерот. Поддавшись жажде мести, Гаррош выдал своему отцу, Громмашу Адскому Крику, все технологии для создания идеальной армии для завоевания других миров — Железной Орды. Громмаш объединил все разрозненные кланы орков Дренора под своим знаменем, сделав их вождей своими военачальниками. В число приближенных вошли кровожадный Каргат Острорук, хитрый Чернорук, старый шаман Нер'зул и бесстрашный Килрогг Мертвый Глаз. Железная Орда захватила ряд ключевых областей Дренора, покорила город огров из клана Верховного Молота и построила крупные военные объекты вроде литейной клана Черной горы, снабжающей армии Орды оружием. Завладев Дренором, орки Железной Орды вторглись в Азерот через Темный портал, разорили крепость Стражей Пустоты и захватили форт Молота Ужаса. В ответ на нападение верховный маг Кадгар призвал на помощь героев Альянса и Орды и повел их через портал на Дренор, чтобы остановить Железную Орду раз и навсегда. В итоге Гаррош пал от руки Тралла, а героям Азерота удалось в ходе продолжительной и тяжелой кампании уничтожить большую часть военачальников Железной Орды. Возглавляемое Кадгаром наступление позволило нанести сокрушительный удар Железной Орде. Громмаш не смог привести своих воинов к обещанной победе, и в рядах его последователей назрел раскол. Это позволило чернокнижнику Гул'дану захватить власть в Железной Орде и призвать на Дренор демонов Пылающего Легиона...";
	L.EXPANSION_DATA[7].lore = "После битвы за Дренор коварный Гул'дан очутился в Азероте. Под влиянием демонического владыки Кил'джедена Искусителя он открыл гробницу Саргераса, а вместе с ней — врата, через которые Пылающий Легион вторгся в Азерот. Чернокнижник покорил Расколотые острова, включая древний город ночнорожденных Сурамар, и подчинил своей воле их лидера, Великого магистра Элисанду. Альянс и Орда штурмовали Расколотый берег в надежде остановить Гул'дана и предотвратить вторжение Легиона, но их усилия оказались тщетны и стоили жизни королю Вариану Ринну и вождю Вол'джину. Тогда верховный маг Кадгар предпринял отчаянную попытку объединить раздробленные фракции, что привело к восстановлению Столпов Созидания — единственного инструмента, способного вновь запечатать гробницу. Жители Расколотых островов освободились от влияния Легиона, а силы Альянса и Орды приблизились к базе Гул'дана, Цитадели Ночи, в надежде раз и навсегда положить конец зловещим амбициям чернокнижника...";
	L.EXPANSION_DATA[8].lore = "Когда Саргерас нанес Азерот страшную рану, из недр планеты поднялась нестабильная субстанция, прозванная азеритом — кровь самого спящего титана. Вскоре Альянс и Орда поняли, какой потенциал сокрыт в этом веществе, и взаимная неприязнь перешла в открытую конфронтацию. В стремлении завладеть как можно большим количеством азерита, Орда сожгла Тельдрассил, а затем Альянс осадил Подгород.\n\nОбе фракции были ослаблены и нуждались в новых союзниках и в героях, которые бы помогли их найти. Так Джайна Праудмур отправилась на свою родину, Кул-Тирас, в надежде уговорить морскую державу вновь присоединиться к Альянсу. Однако местные дворянские дома погрязли в конфликтах и проявили единодушие лишь в ненависти к Джайне за ее прошлые поступки. В то же время герои Орды вызволили зандаларскую принцессу Таланджи из тюрьмы Штормграда. И, хотя сперва ее отец, король Растахан, не был настроен слушать послов, со временем Таланджи все-таки уговорила зандаларских троллей присоединиться к Орде. Дипломатия помогла обеим фракциям, и в результате успешных военных кампаний они основали надежные базы в Зандаларе и Кул-Тирасе.\n\nДобившись доверия со стороны своих новых союзников, Альянс и Орда вновь скрестили клинки, не замечая, что над ними нависли грозные волны возмездия…";
	L.EXPANSION_DATA[9].lore = "Одним отчаянным ударом Сильвана Ветрокрылая разрушила границу между миром живых и загробным царством. Храбрейших защитников Азерота затянула всепожирающая тьма. Несущая смерть древняя сила грозит сбросить оковы и уничтожить саму реальность.\n\nТех, кто осмелится сделать шаг в царство мертвых, ждут чудесные и пугающие неизведанные миры. Темные земли — это царство, в котором обитают души умерших. Это мир между мирами, от хрупкого баланса в котором зависит само существование жизни и смерти.\n\nКак одного из величайших защитников Азерота, вас наделили способностью пребывать в этом мире, не теряя своей телесной оболочки. Теперь вам предстоит раскрыть заговор, грозящий уничтожением Вселенной, и помочь легендарным героям всех эпох Warcraft вернуться в Азерот... или окончательно покинуть этот мир.";
	L.EXPANSION_DATA[10].lore = "Драконы Азерота откликнулись на зов и вернулись, чтобы защитить свою родину, Драконьи острова. Магия стихий и энергия жизни Азерота наполняют вновь пробудившиеся Драконьи острова, и теперь вам предстоит исследовать их первобытные чудеса и раскрыть давно забытые тайны.";

	for key,value in pairs({
		["Анторус, Пылающий Трон"] = "Анторус";	-- ["Antorus, the Burning Throne"] = "Antorus"
		["Expansion Pre"] = "Препатч";
		["Особый контент"] = "ОК";
		[GROUP_FINDER] = "П и Р";	-- ["Dungeons & Raids"] = "D&R"
		["Cataclysm "] = "Ката ";
		["Темные Земли"] = "ТЗ",
		["Player vs Player"] = "ПвП";
		["Поиск рейда"] = "ЛФР";
		["Обычный"] = "О";
		["Героический"] = "Г";
		["Эпохальный"] = "Э";
		["Тайный рынок Тазавеш"] = "Тазавеш";	-- ["Tazavesh, the Veiled Market"] = "Tazavesh"
		["10 игроков"] = "10";
		["25 игроков"] = "25";
		["героич."] = "гер.";
		["Локальные задания"] = "ЛЗ",	-- ["World Quests"] = "WQ"
		["годовщина World of Warcraft"] = "годовщина";
		["Ковенант:"] = "Ков:",
	})
	do ABBREVIATIONS[key] = value; end
end
if localeString == "koKR" then
	L.EXPANSION_DATA[10].lore = "용군단 is the ninth expansion. 아제로스의 용군단이 부름을 받들어 선조의 보금자리인 용의 섬을 수호하고자 귀환했습니다. 섬 전역에서 정령 마력과 아제로스의 생명력이 넘쳐흐르는 지금, 용의 섬이 다시 한번 기지개를 켜며 깨어나고 있습니다. 여러분은 이제 태고의 경이를 모험하며 아득히 먼 옛날 잊힌 비밀을 탐구해야 합니다.";	-- TODO: First sentence

	for key,value in pairs({
		["안토러스 - 불타는 왕좌"] = "안토러스",	-- ["Antorus, the Burning Throne"] = "Antorus"
		["깨어난 도시 나이알로사"] = "나이알로사",	-- ["Ny'alotha, the Waking City"] = "Ny'alotha"
		["미지의 시장 타자베쉬"] = "타자베쉬",	-- ["Tazavesh, the Veiled Market"] = "Tazavesh"
	})
	do ABBREVIATIONS[key] = value; end
end
if localeString == "zhCN" or localeString == "zhTW" then
	L.EXPANSION_DATA[1].lore = "海加尔山之战过去四年后，联盟与部落之间的局势再次紧张起来。萨尔的新部落为了在干旱的杜隆塔尔安家，不断扩充队伍，邀请亡灵被遗忘者与兽人、牛头人和巨魔并肩。与此同时，矮人、侏儒和古老的暗夜精灵宣誓效忠由人类暴风城王国领导、重新振作的联盟。暴风城国王瓦里安·乌瑞恩神秘失踪后，大领主伯瓦尔·弗塔根担任摄政王，却受到伪装成人类贵族女子、暗中掌权的奥妮克希亚操纵和精神控制。英雄们调查奥妮克希亚的阴谋时，古老的敌人也在世界各地现身，威胁着联盟和部落。";
	L.EXPANSION_DATA[2].lore = "《燃烧的远征》是第一部资料片。\n\n末日领主卡扎克重新开启了通往外域的黑暗之门，燃烧军团的凶残恶魔随之涌入艾泽拉斯。部落和联盟远征军在新盟友血精灵与德莱尼的协助下穿过传送门，力图从源头阻止入侵。在外域干涸的地狱火半岛上，联盟找到了几位多年前穿越传送门的英雄；部落则遇到了玛格汉——未被腐化、也未参与兽人最初入侵艾泽拉斯的兽人。外域远征进一步将部落与联盟的军队卷入与军团爪牙及伊利丹·怒风部下的战争；伊利丹已将这片破碎的土地据为己有。";
	L.EXPANSION_DATA[3].lore = "《巫妖王之怒》是第二部资料片。\n\n太阳之井被净化后，世界陷入了一段令人不安的寂静。仿佛约定好一般，亡灵天灾军团大举袭击艾泽拉斯的城镇，攻势远远超出了东部王国。面对出动大军反击的压力，大酋长萨尔派出由大王加尔鲁什·地狱咆哮率领的远征军前往诺森德。与此同时，失踪的人类国王瓦里安·乌瑞恩终于回到暴风城，重新登上王位。他派出一支同样强大的联盟军队，由伯瓦尔·弗塔根指挥，去击败巫妖王……以及任何阻挡他们的部落军队。";
	L.EXPANSION_DATA[4].lore = "《大地的裂变》是第三部资料片。\n\n从诺森德凯旋的远征军回到家乡，发现整个艾泽拉斯正受到动荡不定的元素力量撼动。这场动乱预示着疯狂的守护巨龙“毁灭者”死亡之翼归来。他从元素位面深处的巢穴冲出，在此过程中撕裂了艾泽拉斯。元素领域与世界相通后，混乱的元素之灵及其暴虐的领主涌现，协助毁灭者与信奉虚无的暮光之锤教派引发暮光审判，终结艾泽拉斯的一切生命。";
	L.EXPANSION_DATA[5].lore = "《熊猫人之谜》是第四部资料片。\n\n死亡之翼的威胁消除后，大酋长加尔鲁什·地狱咆哮抓住机会进攻联盟，扩张部落在卡利姆多的领地。他的攻击彻底摧毁了人类城市塞拉摩，使两大阵营的冲突再次席卷世界。一场破坏性的海战后，联盟和部落的部队漂流到笼罩在迷雾中的潘达利亚岛上。这片土地突然出现在公海，现代地图和海图都没有记载。两个交战阵营在资源丰富的大陆建立据点时，接触到了高贵的熊猫人——这里人口最多的族群之一。这个古老种族与联盟、部落合作，希望驱散煞：这些黑暗而飘忽的生灵因血腥冲突从潘达利亚地下苏醒。";
	L.EXPANSION_DATA[6].lore = "《德拉诺之王》是第五部资料片。\n\n加尔鲁什·地狱咆哮在青铜龙凯诺兹多姆的帮助下逃脱审判，最终来到另一个时间线的德拉诺，回到原本的部落尚未来到艾泽拉斯的年代。渴望复仇的加尔鲁什向父亲格罗玛什·地狱咆哮提供技术，帮助他组建理想中的征服大军——钢铁部落。格罗玛什迅速将德拉诺的兽人氏族聚集到自己的旗帜下，氏族领袖成为钢铁部落的督军，其中包括嗜血的卡加斯·刃拳、狡诈的黑手、年长的萨满耐奥祖和无畏的基尔罗格·死眼。钢铁部落占领了德拉诺的多处要地，征服食人魔城市悬槌堡，并建造黑石铸造厂等大型要塞，为督军的军队提供装备。控制德拉诺后，兽人经黑暗之门入侵艾泽拉斯，摧毁守望堡并夺取巨槌要塞。为反击入侵，卡德加召集联盟和部落的勇士，率领他们穿过传送门，要在德拉诺彻底阻止钢铁部落。加尔鲁什最终死于萨尔之手；经过艰苦的战役，艾泽拉斯的英雄击败了大多数钢铁部落督军。卡德加的攻势重创钢铁部落，而格罗玛什未能兑现向战士们许下的胜利承诺，导致内部不满滋生，术士古尔丹于是有机会夺取钢铁部落，将恶魔组成的燃烧军团召唤到德拉诺……";
	L.EXPANSION_DATA[7].lore = "《军团再临》是第六部资料片。\n\n古尔丹被放逐到艾泽拉斯，重新打开萨格拉斯之墓和通往阿古斯的门户，燃烧军团由此开始第三次入侵。破碎海滩失利后，艾泽拉斯的守卫者寻找创世之柱，这是关闭古墓中心巨大恶魔传送门的唯一希望。然而，破碎群岛本身也危机重重：从萨维斯、神王斯科瓦尔德、夜之子，到潮汐主母阿茜萨，都构成了威胁。卡德加把达拉然迁往这片土地的海岸，使其成为英雄们的中心据点；阿彻鲁斯的死亡骑士也将漂浮的通灵塔带到群岛。艾泽拉斯的英雄四处寻找传说中的神器武器，还意外找到了伊利达雷盟友。联盟和部落持续不断的冲突促成了各职业组织的建立，杰出的指挥官放下阵营之争，带领各自的职业对抗军团。";
	L.EXPANSION_DATA[8].lore = "《争霸艾泽拉斯》是第七部资料片。\n\n为了终结燃烧军团末日般的征战，艾泽拉斯付出了沉重代价；即使世界的伤口逐渐愈合，联盟和部落之间破碎的信任也可能最难修复。在《争霸艾泽拉斯》中，燃烧军团的覆灭引发一系列灾难，使《魔兽世界》故事核心的冲突重新燃起。新的战争时代来临，艾泽拉斯的英雄必须踏上旅程，招募新盟友、争夺世界上最强大的资源，并在多个战线上作战，决定由部落还是联盟带领艾泽拉斯走向未知的未来。";
	L.EXPANSION_DATA[9].lore = "《暗影国度》是第八部资料片。\n\n生与死之间的帷幕已经消失。\n\n希尔瓦娜斯·风行者以一次毁灭性的行动撕开了通往彼岸的道路。艾泽拉斯最坚定的守护者被拖入吞噬一切的黑暗，一股古老的死亡力量则威胁着挣脱束缚、瓦解现实。\n\n凡是前往彼岸的人，都将面对隐秘国度中的奇观与恐怖。暗影国度容纳着亡者的世界；它存在于诸界之间，维系着生与死本身的脆弱平衡。";
	L.EXPANSION_DATA[10].lore = "《巨龙时代》是第九部资料片。\n\n艾泽拉斯的巨龙军团应召归来，保卫祖先的家园巨龙群岛。元素魔法和艾泽拉斯的生命能量在群岛上涌动，这片土地正在再次苏醒，等待你探索原始奇观，发现早已被遗忘的秘密。";
	L.EXPANSION_DATA[11].lore = "《地心之战》是《魔兽世界》的第十部资料片，也是世界之魂传说的开端。\n\n穿越前所未见的地下世界，探寻隐藏的奇观与潜伏的危险，直至蛛魔帝国幽暗的深处；邪恶的虚空先驱正在那里集结蜘蛛大军，企图让艾泽拉斯屈服。";
	L.EXPANSION_DATA[12].lore = "《至暗之夜》是《魔兽世界》的第十一部资料片，也是世界之魂传说的第二章。\n\n重返奎尔萨拉斯，虚空的军队已经入侵艾泽拉斯，意图夺取太阳之井，让世界陷入黑暗与恐惧。重新团结分散的精灵部族，最终与圣光的力量并肩作战，永远驱逐暗影。";
	L.EXPANSION_DATA[13].lore = "《最后的泰坦》是《魔兽世界》的第十二部资料片，也是世界之魂传说的最终篇章。";

	for key,value in pairs({
		["安托鲁斯，燃烧王座"] = "安托鲁斯",	-- ["Antorus, the Burning Throne"] = "Antorus"
		["资料片前夕"] = "前夕",	-- ["Expansion Pre"] = "Pre"
		["尼奥罗萨，觉醒之城"] = "尼奥罗萨",	-- ["Ny'alotha, the Waking City"] = "Ny'alotha"
		["塔扎维什，帷纱集市"] = "塔扎维什",	-- ["Tazavesh, the Veiled Market"] = "Tazavesh"
		["亚贝鲁斯，焰影熔炉"] = "亚贝鲁斯",	-- ["Aberrus, the Shadowed Crucible"] = "Aberrus"
		["阿梅达希尔，梦境之愿"] = "阿梅达希尔",	-- ["Amirdrassil, the Dream's Hope"] = "Amirdrassil"
		["艾拉-卡拉，回响之城"] = "回响之城",	-- ["Ara-Kara, City of Echoes"] = "Ara-Kara"
	})
	do ABBREVIATIONS[key] = value; end

	if localeString == "zhTW" then
		L.EXPANSION_DATA[1].lore = "海加爾山之戰的四年後，聯盟和部落之間的關係又一次緊張了起來。在貧瘠之地杜洛塔，由索爾所領導的部落安頓定居下來並繼續擴充軍隊的規模，他們邀請被遺忘者加入獸人、牛頭人和食人妖的行列。同時，矮人、地精和古老的夜精靈也發誓效忠由人類王國暴風城所領導的聯盟。在暴風城國王瓦里安·烏瑞恩神秘失蹤後，大領主伯瓦爾‧弗塔根擔任攝政王一職，但是偽裝成人類女貴族的黑龍軍團的奧妮克希亞控制他的心智，從幕後操控整個王國。正當英雄們探查奧妮克希亞的陰謀時，古老的強敵卻現身世界各地，威脅著部落和聯盟。";
		L.EXPANSION_DATA[2].lore = "燃燒的遠征是第一個資料片。它的主要內容包括將等級上限提高到70，將血精靈和德萊尼作為可玩的種族引入，以及外域世界的加入，以及許多新區域、地城、物品、任務和怪物。";
		L.EXPANSION_DATA[3].lore = "巫妖王之怒是第二個資料片。大部分資料片內容都發生在諾森德，並以巫妖王的計劃為中心。內容亮點包括將等級上限從70增加到80，引入英雄職業死亡騎士，以及新的 PvP/世界 PvP 內容。";
		L.EXPANSION_DATA[4].lore = "浩劫與重生是第三個資料片。隨著死亡之翼的回歸，重做艾澤拉斯大陸的卡林多和東部王國，他從位於元素位面深處的巢穴中破土而出，將艾澤拉斯撕成碎片。大災變讓玩家們回到艾澤拉斯的兩大洲進行大部分的活動，開闢新的區域，如海加爾山、瓦許伊爾、地深之源、奧丹姆和暮光高地。它包括兩個新的可玩的種族，狼人和哥布林。資料片將等級上限提高到85，增加了在卡林多和東部王國飛行的能力，引入考古學，並重做世界本身。";
		L.EXPANSION_DATA[5].lore = "潘達利亞之謎是第四個資料片。在潘達利亞意外重新發現之後，資料片主要重新集中在聯盟和部落之間的戰爭。冒險者重新發現了古老的熊貓人，他們的智慧將有助於引導他們走向新的命運；熊貓人帝國的古代敵人螳螂人；和他們傳說中的壓迫者神秘的魔古族。領土隨著時間的推移而變化，瓦里安．烏瑞恩和卡爾洛斯．地獄吼之間的衝突逐漸升級。內戰席捲了部落，聯盟和部落中反對地獄吼的暴力起義聯合起來直接把戰爭帶到地獄吼和被煞侵蝕的奧格瑪的盟友。";
		L.EXPANSION_DATA[6].lore = "德拉諾之霸是第五個資料片。在德拉諾的原始叢林和戰爭創傷的平原上，艾澤拉斯的英雄們將參與一場神話般的衝突，包括神秘的德萊尼冠軍和強大的獸人部落，以及在原始力量的頂峰與葛羅瑪許．地獄吼、黑手和耐奧祖等。玩家需要在這片不受歡迎的土地上搜尋盟友，以幫助建立一個絕望的防禦，對抗舊部落強大的統治，或者觀看他們自己世界上血腥的、飽受戰爭蹂躪的歷史重演。";
		L.EXPANSION_DATA[7].lore = "軍臨天下是第六個資料片。古爾丹被驅逐到艾澤拉斯，重新開啟薩格拉斯之墓和阿古斯之門，燃燒軍團開始第三次入侵。在破碎海岸被擊敗後，艾澤拉斯的防衛者們尋找創造之柱，這是在艾澤拉斯關閉薩墓中心巨大的惡魔之門的唯一希望。然而，破碎群島也有自己的危險要克服，從薩維斯到神王斯科瓦德，到夜裔精靈，再到潮汐之力艾薩拉。卡德加將達拉然遷移到這片土地的海岸，這座城市是英雄的中心樞紐。亞榭洛的死亡騎士也將他們的黯黑堡帶到了群島。艾澤拉斯的英雄們在戰鬥中尋找傳說中的神器，但也發現了意外的盟友伊利達瑞。聯盟和部落之間正在發生的衝突導致了階級秩序的形成，特殊的指揮官擱置陣營紛爭來領導他們的隊伍參加對抗軍團的戰爭。";
		L.EXPANSION_DATA[8].lore = "決戰艾澤拉斯是第七個資料片。艾澤拉斯為結束燃燒軍團的天啟付出了慘重的代價，但即使世界上的創傷得到了修復，聯盟和部落之間破碎的信任也可能是最難彌補的。在決戰艾澤拉斯中，燃燒軍團的垮台引發了一系列災難性事件，重新引發了魔獸世界中心的衝突。隨著一個新的戰爭時代開始，艾澤拉斯的英雄們必須開始招募新的盟友，爭奪世界上最強大的資源，並在多條戰線上戰鬥，以決定部落或聯盟是否會帶領艾澤拉斯進入不確定的未來。";
		L.EXPANSION_DATA[9].lore = "暗影之境是第八個資料片。你所知道的世界之外還有什麼？暗影之境。每一個世俗的人（無論是善良的還是邪惡的）都曾居住過的地方。";
		L.EXPANSION_DATA[10].lore = "巨龍崛起是第九個資料片。艾澤拉斯的飛龍軍團回來了，它們受到號召，準備保護祖先的家園「巨龍群島」。這些群島再次現世，並湧升出元素魔法和艾澤拉斯的生命能量，你必須踏上旅程探索島嶼的原始奇觀，並從中找出失落已久的秘辛。";
		L.EXPANSION_DATA[11].lore = "地心之戰是第十個資料片。也是世界之魂戰記三部曲的開端。探索前所未見，且充滿隱藏奇觀和潛在危機的地下世界，深入奈幽蟲族帝國的黑暗深淵，邪惡的虛無先驅者正在那裡集結蜘蛛大軍，準備征服艾澤拉斯。";
		L.EXPANSION_DATA[12].lore = "至暗之夜是第十一個資料片。也是世界之魂戰記的第二部份。回到奎爾薩拉斯精靈王國，迎戰薩拉塔斯對艾澤拉斯的入侵，虛無風暴也正威脅著將世界籠罩在黑暗之中。";
		L.EXPANSION_DATA[13].lore = "最後的泰坦是第十二個資料片。也是世界之魂戰記三部曲終章。";

		for key,value in pairs({
			["資料片前夕"] = "前夕",
			["安托洛斯，燃燒王座"] = "安托洛斯",		-- ["Antorus, the Burning Throne"] = "Antorus"
			["奈奧羅薩，甦醒之城"] = "奈奧羅薩",		-- ["Ny'alotha, the Waking City"] = "Ny'alotha"
			["『帷幕市集』塔札維許"] = "塔札維許",		-- ["Tazavesh, the Veiled Market"] = "Tazavesh"
			["『朧影實驗場』亞貝魯斯"] = "亞貝魯斯",	-- ["Aberrus, the Shadowed Crucible"] = "Aberrus"
			["『夢境希望』埃達希爾"] = "埃達希爾",		-- ["Amirdrassil, the Dream's Hope"] = "Amirdrassil"
			["『回音之城』厄拉卡拉"] = "厄拉卡拉",		-- ["Ara-Kara, City of Echoes"] = "Ara-Kara"
		})
		do ABBREVIATIONS[key] = value; end
	elseif localeString == "zhCN" then
		for key,value in pairs({
			["%> 燃烧的远征"] = "> BC",
			["%> 巫妖王之怒"] = "> WotLK",
			["%> 大地的裂变"] = "> Cata",
			["%> 熊猫人之谜"] = "> MoP",
			["%> 德拉诺之王"] = "> WoD",
			["%> 争霸艾泽拉斯"] = "> BFA",
			["%> 暗影国度"] = "> SL",
			["%> 巨龙时代"] = "> DF",
			["%> 地心之战"] = "> TWW",
			["%> 至暗之夜"] = "> MN",
			["护门人贝尔洛克"] = "贝尔洛克",
			["管理者鹿盔"] = "鹿盔",
			["缚风者哈格拉"] = "哈格拉",
			["不眠的约萨希"] = "约萨希",
			["全能金刚防御系统"] = "全能金刚",
			["狱铸者卡扎拉"] = "卡扎拉",
			["拉罗达尔，烈焰守护者"] = "拉罗达尔",
			["尼穆威，轮回编织者"] = "尼穆威",
			["丁达尔·迅贤，烈焰预言者"] = "丁达尔·迅贤",
			["苏雷吉队长席克兰"] = "席克兰",
			["穆格·兹伊，安保头子"] = "穆格·兹伊",
			["尼姆瑞莎·唤波者"] = "尼姆瑞莎",
			["万毒邪祟者瓦什尼克"] = "瓦什尼克",
			["盘魂者内克扎莉"] = "内克扎莉",
			["艾拉%-卡拉，回响之城"] = "艾拉-卡拉",
		})
		do ABBREVIATIONS[key] = value; end
	end
end

if app.IsRetail then
	local CUSTOM_COLLECTS_REASONS = {
		["NPE"] = {
			color = "ff5bc41d",
			icon = "|T"..(3567434)..":0|t",
			text = "New Player Experience",
			desc = "Only a New Character can Collect this."
		},
		["SL_SKIP"] = {
			color = "ff76879c",
			icon = "|T"..app.asset("Expansion_SL")..":0|t",
			text = "Threads of Fate",
			desc = "Only a Character who chose to skip the Shadowlands Storyline can Collect this."
		},
		["HOA"] = {
			color = "ffe6cc80",
			icon = "|T"..(1869493)..":0|t",
			text = GetSpellName(275825),
			desc = "Only a Character who has obtained the |cffe6cc80"..GetSpellName(275825).."|r can collect this."
		},
		["!HOA"] = {
			color = "ffe6cc80",
			icon = "|T"..(2480886)..":0|t",
			text = "|cffff0000"..NO.."|r "..GetSpellName(275825),
			desc = "Only a Character who has |cffff0000not|r obtained the |cffe6cc80"..GetSpellName(275825).."|r can collect this."
		},
		["SL_COV_KYR"] = {
			color = "ff516bfe",
			icon = "|T"..(3257748)..":0|t",
			text = GetSpellName(321076)
		},
		["SL_COV_NEC"] = {
			color = "ff40bf40",
			icon = "|T"..(3257749)..":0|t",
			text = GetSpellName(321078)
		},
		["SL_COV_NFA"] = {
			color = "ffA330C9",
			icon = "|T"..(3257750)..":0|t",
			text = GetSpellName(321077)
		},
		["SL_COV_VEN"] = {
			color = "fffe040f",
			icon = "|T"..(3257751)..":0|t",
			text = GetSpellName(321079)
		},
	};
	L.CUSTOM_COLLECTS_REASONS = CUSTOM_COLLECTS_REASONS;

	--[[
	if localeString == "deDE" then
		CUSTOM_COLLECTS_REASONS["NPE"].text = "New Player Experience";
		CUSTOM_COLLECTS_REASONS["NPE"].desc = "Only a New Character can Collect this.";
		CUSTOM_COLLECTS_REASONS["SL_SKIP"].text = "Threads of Fate";
		CUSTOM_COLLECTS_REASONS["SL_SKIP"].desc = "Only a Character who chose to skip the Shadowlands Storyline can Collect this.";
		CUSTOM_COLLECTS_REASONS["HOA"].desc = "Only a Character who has obtained the |cffe6cc80"..GetSpellName(275825).."|r can collect this.";
		CUSTOM_COLLECTS_REASONS["!HOA"].desc = "Only a Character who has |cffff0000not|r obtained the |cffe6cc80"..GetSpellName(275825).."|r can collect this.";
	end
	]]--
	if localeString == "esES" or localeString == "esMX" then
		CUSTOM_COLLECTS_REASONS["NPE"].text = "Experiencia de los jugadores nuevos";
		CUSTOM_COLLECTS_REASONS["NPE"].desc = "Sólo un personaje nuevo puede coleccionar esto.";
		CUSTOM_COLLECTS_REASONS["SL_SKIP"].text = "Hilos del destino";
		CUSTOM_COLLECTS_REASONS["SL_SKIP"].desc = "Sólo un personaje que elige saltarse la historia de las Tierras Sombrías puede coleccionar esto.";
		CUSTOM_COLLECTS_REASONS["HOA"].desc = "Sólo un personaje que ha obtenido el |cffe6cc80"..GetSpellName(275825).."|r puede coleccionar esto.";
		CUSTOM_COLLECTS_REASONS["!HOA"].desc = "Sólo un personaje que |cffff0000no|r ha obtenido el |cffe6cc80"..GetSpellName(275825).."|r puede coleccionar esto.";

		if localeString == "esMX" then
			CUSTOM_COLLECTS_REASONS["NPE"].text = "Experiencia de los jugadores nuevos";
			CUSTOM_COLLECTS_REASONS["NPE"].desc = "Sólo un personaje nuevo puede coleccionar esto.";
			CUSTOM_COLLECTS_REASONS["SL_SKIP"].text = "Hilos del destino";
			CUSTOM_COLLECTS_REASONS["SL_SKIP"].desc = "Sólo un personaje que elige saltarse la historia de las Tierras de las Sombras puede coleccionar esto.";
			CUSTOM_COLLECTS_REASONS["HOA"].desc = "Sólo un personaje que ha obtenido el |cffe6cc80"..GetSpellName(275825).."|r puede coleccionar esto.";
			CUSTOM_COLLECTS_REASONS["!HOA"].desc = "Sólo un personaje que |cffff0000no|r ha obtenido el |cffe6cc80"..GetSpellName(275825).."|r puede coleccionar esto.";
		end
	end
	if localeString == "frFR" then
		CUSTOM_COLLECTS_REASONS["NPE"].text = "Expérience Nouveau Joueur";
		CUSTOM_COLLECTS_REASONS["NPE"].desc = "Seul un nouveau personnage peut collecter ceci.";
		CUSTOM_COLLECTS_REASONS["SL_SKIP"].text = "Fil du destin";
		CUSTOM_COLLECTS_REASONS["SL_SKIP"].desc = "Seul un personnage ayant passé la suite de quête principale de Shadowlands peut collecter ceci.";
		CUSTOM_COLLECTS_REASONS["HOA"].desc = "Seul un personnage ayant obtenu le |cffe6cc80"..GetSpellName(275825).."|r peut collecter ceci.";
		CUSTOM_COLLECTS_REASONS["!HOA"].desc = "Seul un personnage |cffff0000n’ayant pas|r obtenu le |cffe6cc80"..GetSpellName(275825).."|r peut collecter ceci.";
	end
	--[[
	if localeString == "itIT" then
		CUSTOM_COLLECTS_REASONS["NPE"].text = "New Player Experience";
		CUSTOM_COLLECTS_REASONS["NPE"].desc = "Only a New Character can Collect this.";
		CUSTOM_COLLECTS_REASONS["SL_SKIP"].text = "Threads of Fate";
		CUSTOM_COLLECTS_REASONS["SL_SKIP"].desc = "Only a Character who chose to skip the Shadowlands Storyline can Collect this.";
		CUSTOM_COLLECTS_REASONS["HOA"].desc = "Only a Character who has obtained the |cffe6cc80"..GetSpellName(275825).."|r can collect this.";
		CUSTOM_COLLECTS_REASONS["!HOA"].desc = "Only a Character who has |cffff0000not|r obtained the |cffe6cc80"..GetSpellName(275825).."|r can collect this.";
	end
	]]--
	--[[
	if localeString == "ptBR" then
		CUSTOM_COLLECTS_REASONS["NPE"].text = "New Player Experience";
		CUSTOM_COLLECTS_REASONS["NPE"].desc = "Only a New Character can Collect this.";
		CUSTOM_COLLECTS_REASONS["SL_SKIP"].text = "Threads of Fate";
		CUSTOM_COLLECTS_REASONS["SL_SKIP"].desc = "Only a Character who chose to skip the Shadowlands Storyline can Collect this.";
		CUSTOM_COLLECTS_REASONS["HOA"].desc = "Only a Character who has obtained the |cffe6cc80"..GetSpellName(275825).."|r can collect this.";
		CUSTOM_COLLECTS_REASONS["!HOA"].desc = "Only a Character who has |cffff0000not|r obtained the |cffe6cc80"..GetSpellName(275825).."|r can collect this.";
	end
	]]--
	if localeString == "ruRU" then
		CUSTOM_COLLECTS_REASONS["NPE"].text = "Новый Персонаж";
		CUSTOM_COLLECTS_REASONS["NPE"].desc = "Только Новый Персонаж может собрать эти предметы.";
		CUSTOM_COLLECTS_REASONS["SL_SKIP"].text = "Нити Судьбы";
		CUSTOM_COLLECTS_REASONS["SL_SKIP"].desc = "Только Персонаж, который пропустил сюжет Тёмных Земель, может собрать эти предметы.";
		CUSTOM_COLLECTS_REASONS["HOA"].desc = "Только Персонаж с |cffe6cc80Сердцем Азерот|r может собрать эти предметы.";
		CUSTOM_COLLECTS_REASONS["!HOA"].text = "|cffff0000Без|r Сердца Азерот";
		CUSTOM_COLLECTS_REASONS["!HOA"].desc = "Только Персонаж |cffff0000без|r |cffe6cc80Сердца Азерот|r может собрать эти предметы.";
	end
	--[[
	if localeString == "koKR" then
		CUSTOM_COLLECTS_REASONS["NPE"].text = "New Player Experience";
		CUSTOM_COLLECTS_REASONS["NPE"].desc = "Only a New Character can Collect this.";
		CUSTOM_COLLECTS_REASONS["SL_SKIP"].text = "Threads of Fate";
		CUSTOM_COLLECTS_REASONS["SL_SKIP"].desc = "Only a Character who chose to skip the Shadowlands Storyline can Collect this.";
		CUSTOM_COLLECTS_REASONS["HOA"].desc = "Only a Character who has obtained the |cffe6cc80"..GetSpellName(275825).."|r can collect this.";
		CUSTOM_COLLECTS_REASONS["!HOA"].desc = "Only a Character who has |cffff0000not|r obtained the |cffe6cc80"..GetSpellName(275825).."|r can collect this.";
	end
	]]--
	if localeString == "zhCN" or localeString == "zhTW" then
		CUSTOM_COLLECTS_REASONS["NPE"].text = "新玩家体验";
		CUSTOM_COLLECTS_REASONS["NPE"].desc = "只有新角色可以收藏这个。";
		CUSTOM_COLLECTS_REASONS["SL_SKIP"].text = "命运丝线";
		CUSTOM_COLLECTS_REASONS["SL_SKIP"].desc = "只有选择跳过暗影国度故事线的角色才能收藏这个。";
		CUSTOM_COLLECTS_REASONS["HOA"].desc = "只有角色获得 |cffe6cc80"..GetSpellName(275825).."|r 可以收集。";
		CUSTOM_COLLECTS_REASONS["!HOA"].desc = "只有角色 |cffff0000没有|r 获得 |cffe6cc80"..GetSpellName(275825).."|r 可以收集。";

		if localeString == "zhTW" then
			CUSTOM_COLLECTS_REASONS["NPE"].text = "新玩家體驗";
			CUSTOM_COLLECTS_REASONS["NPE"].desc = "只有新角色可以收藏這個。";
			CUSTOM_COLLECTS_REASONS["SL_SKIP"].text = "命運絲線";
			CUSTOM_COLLECTS_REASONS["SL_SKIP"].desc = "只有選擇跳過暗影之境故事線的角色才能收集這個。";
			CUSTOM_COLLECTS_REASONS["HOA"].desc = "只有角色獲得 |cffe6cc80"..GetSpellName(275825).."|r 可以收集。";
			CUSTOM_COLLECTS_REASONS["!HOA"].desc = "只有角色 |cffff0000沒有|r 獲得 |cffe6cc80"..GetSpellName(275825).."|r 可以收集。";
		end
	end
end
