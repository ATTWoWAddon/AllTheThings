-------------------------------------------------
--      T A L E B O U N D    M O D U L E       --
-------------------------------------------------

local TALEBOUND = createHeader({
	readable = "Talebound",
	constant = "TALEBOUND",
	icon = 7815705,
	text = {
		en = [[~WOW_LABS_PRESENCE_GM3 or "Talebound"]],
	},
	description = {
		en = "The village of Quillgrave awaits, and the stories are far from finished. The Storyteller is waiting, and the fire is lit. Gather around the campfire and prepare to lose yourself in Talebound’s macabre tales.",
		de = "In Tintengrab gibt es noch viele Geschichten zu hören. Der Geschichtenerzähler wartet am brennenden Lagerfeuer auf euch. Setzt euch zu ihm und taucht in die schaurigen Geschichten von Ruf der Legenden ein.",
		es = "En Tumbaspina quedan muchas historias por desvelar. El narrador te espera junto a la hoguera encendida. Acércate y adéntrate en los relatos más sombríos de Historias de leyenda.",
		mx = "En Tumbapluma todavía quedan historias por contar. El narrador te espera junto a la fogata encendida. Toma asiento y deja que te envuelvan los cuentos sombríos de Relatos.",
		fr = "À Plumetombe, il reste bien des histoires à raconter. Le Conteur vous attend près du feu de camp. Venez vous y asseoir et laissez-vous emporter par les récits les plus sombres des Entrelacs de l’histoire.",
		it = "A Fossalieve ci sono ancora molte storie da raccontare. Il Cantastorie ti aspetta accanto al falò già acceso. Siediti con lui e lasciati avvolgere dalle storie più cupe dei Racconti del Terrore.",
		ko = "깃털무덤에는 아직 들려줄 이야기가 많습니다. 이야기꾼이 타오르는 모닥불 곁에서 여러분을 기다리고 있습니다. 불가에 둘러앉아 모험담의 오싹한 이야기에 귀를 기울여 보세요.",
		pt = "Ainda há muitas histórias para ouvir em Penúria. O Contador de Histórias espera por você junto à fogueira acesa. Sente-se e mergulhe nas lendas mais sombrias de Rumo às Lendas.",
		ru = "В Мертвословье ещё есть что рассказать. Сказитель ждёт вас у горящего костра. Садитесь поближе к огню и погрузитесь в мрачные сказания «Отзвуков мифов».",	-- TODO: verify it.
		cn = "棘坟镇还有许多故事等你来听。篝火已经点燃，说书人正在火边等候。围坐下来，听听奇闻之境的诡谲故事吧。",
		tw = "羽筆之墓的故事還沒說完。營火已經點燃，說書人正等著你。到火邊坐下，聽聽魔咒奇譚的駭人故事吧。",
	},
});
local TALEBOUND_STORE = createHeader({
	readable = "Talebound Store",
	constant = "TALEBOUND_STORE",
	icon = 2744751,
	text = {
		en = "Talebound Store",
		de = "Shop von Ruf der Legenden",
		es = "Tienda de Historias de leyenda",
		mx = "Tienda de Relatos",
		fr = "Boutique des Entrelacs de l’histoire",
		it = "Negozio dei Racconti del Terrore",
		ko = "모험담 상점",
		pt = "Loja de Rumo às Lendas",
		ru = "Магазин режима «Отзвуки мифов»",	-- TODO: verify it.
		cn = "奇闻之境商店",
		tw = "魔咒奇譚商店",
	},
});

local BOUND_SILVER = 3361;
local DUCATS = 3325;

root(ROOTS.WorldEvents, {
	n(TALEBOUND, {
		timeline = { ADDED_12_1_7 },
		groups = {
			n(ACHIEVEMENTS, {
				-- Main Achievements
				ach(63819),	-- A Puzzling Tale
				ach(64446),	-- A Puzzling Tale Reward
				ach(64417),	-- Delving into a Tale
				ach(64464),	-- Stories Shared
				ach(64139, {	-- Stories to Share
					title(813),	-- Listener <Name>
				}),
				ach(64416, {	-- Tapping at the Trader's Door
					cr = 277080,	-- Traveling Raven
					coord = { 49.6, 65.4, MAP.MIDNIGHT.SILVERMOON_CITY },
				}),
				ach(63826),	-- The Antiquarian's Chapter
				ach(64440),	-- The Antiquarian's Chapter Complete
				ach(63825),	-- The Arcanist's Account
				ach(64442),	-- The Arcanist's Account Complete
				ach(64229),	-- The Eldritch Puzzlemaster
				ach(64421),	-- The Eldrich Puzzlemaster's Reward
				ach(64230),	-- The Fae Puzzlemaster
				ach(64422),	-- The Fae Puzzlemaster's Reward
				ach(64228),	-- The Hexed Puzzlemaster
				ach(64420),	-- The Hexed Puzzlemaster's Reward
				ach(63823),	-- The Inquisitor and the Scribe
				ach(64443),	-- The Inquisitor and the Scribe Complete
				ach(63824),	-- The Outfitter's Story
				ach(64441),	-- The Outfitter's Story Complete
				ach(64227),	-- The Sanguine Puzzlemaster
				ach(64419),	-- The Sanguine Puzzlemaster's Reward
				ach(63821),	-- The Slayer and the Scribe
				ach(64444),	-- The Slayer and the Scribe Complete
				ach(64135),	-- The Stories of Greenthistle Wood
				ach(64136),	-- The Story of Darkhaven
				ach(64138),	-- The Story of Greywake's Expedition
				ach(63820),	-- The Tale of the Puzzle Master
				ach(64418),	-- The Tale of the Puzzle Master Rewarded
				ach(63822),	-- The Witch and the Scribe
				ach(64445),	-- The Witch and the Scribe Complete
				ach(64137),	-- The Verses of the Court of Night
				ach(63814),	-- Traveler's Coin (20000 Ducats)
				ach(64435),	-- Traveler's Coin Exchanged
				ach(63815),	-- Traveler's Purse (40000 Ducats)
				ach(64436),	-- Traveler's Purse Exchanged
				ach(63816),	-- Traveler's Cache (60000 Ducats)
				ach(64437),	-- Traveler's Cache Exchanged (60000 Ducats)
				ach(63817),	-- Traveler's Trove (80000 Ducats)
				ach(64438),	-- Traveler's Trove Exchanged (80000 Ducats)
				ach(63818),	-- Traveler's Fortune (100000 Ducats)
				ach(64439),	-- Traveler's Fortune Exchanged

				-- Bosses
				ach(63760),	-- The Fairy Queen
				ach(63761),	-- Veteran: The Fairy Queen
				ach(63762),	-- Heroic: The Fairy Queen
				ach(63776, {	-- The Final Confrontation
					spell(1327486),	-- The Fate of Quillgrave (CAMPSITE!)
				}),
				ach(63777),	-- Veteran: The Final Confrontation
				ach(63778),	-- Heroic: The Final Confrontation
				ach(63729),	-- The Giant of Greenthistle Wood
				ach(63734),	-- Veteran: The Giant of Greenthistle Wood
				ach(63735),	-- Heroic: The Giant of Greenthistle Wood
				ach(63768),	-- The Hadal Tyrant
				ach(63769),	-- Veteran: The Hadal Tyrant
				ach(63770),	-- Heroic: The Hadal Tyrant
				ach(63772),	-- The Herald from Beyond
				ach(63773),	-- Veteran: The Herald from Beyond
				ach(63774),	-- Heroic: The Herald from Beyond
				ach(63810),	-- The Inquisitor's Final Confrontation
				ach(63811),	-- Veteran: The Inquisitor's Final Confrontation
				ach(63812, {	-- Heroic: The Inquisitor's Final Confrontation
					title(814),	-- <Name> of the Sacred Flame
				}),
				ach(63748),	-- The Lord Marshal
				ach(63749),	-- Veteran: The Lord Marshal
				ach(63780),	-- Heroic: The Lord Marshal
				ach(63764),	-- The Nightmare King
				ach(63765),	-- Veteran: The Nightmare King
				ach(63766),	-- Heroic: The Nightmare King
				ach(63802),	-- The Slayer's Final Confrontation
				ach(63803),	-- Veteran: The Slayer's Final Confrontation
				ach(63804, {	-- Heroic: The Slayer's Final Confrontation
					title(812),	-- Monster Hunter <Name>
				}),
				ach(63754),	-- The Vampire Bishop
				ach(63755),	-- Veteran: The Vampire Bishop
				ach(63758),	-- Heroic: The Vampire Bishop
				ach(63743),	-- The Witch of the Wilds
				ach(63744),	-- Veteran: The Witch of the Wilds
				ach(63745),	-- Heroic: The Witch of the Wilds
				ach(63737),	-- The Witch of the Woods
				ach(63738),	-- Veteran: The Witch of the Woods
				ach(63741),	-- Heroic: The Witch of the Woods
				ach(63806),	-- The Witch's Final Confrontation
				ach(63807),	-- Veteran: The Witch's Final Confrontation
				ach(63808, {	-- Heroic: The Witch's Final Confrontation
					title(811),	-- <Name> of the Crooked Path
				}),
				ach(64427),	-- The Final Confrontation's Conclusion
				ach(64428),	-- Veteran: The Final Confrontation's Conclusion
				ach(64429),	-- Heroic: The Final Confrontation's Conclusion
				ach(64431),	-- The Comprehensive Final Confrontation
				ach(64432),	-- Veteran: The Comprehensive Final Confrontation
				ach(64433),	-- Heroic: The Comprehensive Final Confrontation

				-- Levels
				ach(63798),	-- The Complete Tale
				ach(64465),	-- The Tale Complete
				ach(64424),	-- Starting Down a Veteran's Tale
				ach(64425),	-- Stepping up to a Heroic Tale
				ach(63799),	-- Veteran: The Complete Tale
				ach(63800),	-- Heroic: The Complete Tale
				ach(63786),	-- The Tale of Darkhaven
				ach(63787),	-- Veteran: The Tale of Darkhaven
				ach(63788),	-- Heroic: The Tale of Darkhaven
				ach(63782),	-- The Tale of Greenthistle Wood
				ach(63783),	-- Veteran: The Tale of Greenthistle Wood
				ach(63784),	-- Heroic: The Tale of Greenthistle Wood
				ach(63794),	-- The Tale of Greywake's Expedition
				ach(63795),	-- Veteran: The Tale of Greywake's Expedition
				ach(63796),	-- Heroic: The Tale of Greywake's Expedition
				ach(63790),	-- The Tale of the Court of Night
				ach(63791),	-- Veteran: The Tale of the Court of Night
				ach(63792),	-- Heroic: The Tale of the Court of Night
				ach(64423),	-- It's Just a Normal Tale
				n(REWARDS, {
					currency(BOUND_SILVER),
				}),

				--[[ Following achievements got removed at PTR Build 12.1.7.70986 along with the entirety of the Mythic difficulty of the Talebound Stories
				ach(63801),	-- Mythic: The Complete Tale
				ach(63763),	-- Mythic: The Fairy Queen
				ach(63779),	-- Mythic: The Final Confrontation
				ach(63736),	-- Mythic: The Giant of Greenthistle Wood
				ach(63771),	-- Mythic: The Hadal Tyrant
				ach(63775),	-- Mythic: The Herald from Beyond
				ach(63813),	-- Mythic: The Inquisitor's Final Confrontation
				ach(63750),	-- Mythic: The Lord Marshal
				ach(63767),	-- Mythic: The Nightmare King
				ach(63805),	-- Mythic: The Slayer's Final Confrontation
				ach(63789),	-- Mythic: The Tale of Darkhaven
				ach(63785),	-- Mythic: The Tale of Greenthistle Wood
				ach(63797),	-- Mythic: The Tale of Greywake's Expedition
				ach(63793),	-- Mythic: The Tale of the Court of Night
				ach(63759),	-- Mythic: The Vampire Bishop
				ach(63746),	-- Mythic: The Witch of the Wilds
				ach(63742),	-- Mythic: The Witch of the Woods
				ach(63809),	-- Mythic: The Witch's Final Confrontation
				ach(64426, {	-- Confronting a Mythic Tale
					i(288983),	-- Cache of Mythic Treasures
				}),
				ach(64430, {	-- Mythic: The Final Confrontation's Conclusion
					i(288965),	-- Venomstone Cache
				}),
				ach(64434, {	-- Mythic: The Comprehensive Final Confrontation
					i(288983),	-- Cache of Mythic Treasures
				}),
				]]--
			}),
			n(QUESTS, {
				header(HEADERS.Achievement, 64417, {	-- Delving into a Tale
					q(93357),	-- Alone in the Dark
					q(93192),	-- A Grave for Wealthy Fools
					q(93193),	-- Protection Fit for a King
					q(93190),	-- Her Brews Are Alchemical
					q(95382),	-- Tales of the Storyteller
				}),
				q(93191),	-- Unspeaking Witnesses of History
				q(93194),	-- Half-Finished Tales
				--
				q(98835, { isWeekly = true }),	-- A Daunting Final Tale
				q(98825, { isWeekly = true }),	-- A Tale Yet Told
				q(98826, { isDaily = true }),	-- The Alchemist's Gambit
				q(98829, { isDaily = true }),	-- The Hero's Saga
				q(98766, { isDaily = true }),	-- The Inquisitor's Tale
				q(98764, { isDaily = true }),	-- The Slayer's Tale
				q(98761, { isDaily = true }),	-- The Tale of Darkhaven
				q(98760, { isDaily = true }),	-- The Tale of Greenthistle Wood
				q(98763, { isDaily = true }),	-- The Tale of Greywake's Expedition
				q(98762, { isDaily = true }),	-- The Tale of the Court of Night
				q(98828, { isDaily = true }),	-- The Veteran's Ballad
				q(98765, { isDaily = true }),	-- The Witch's Tale
				n(REWARDS, {
					currency(BOUND_SILVER),
				}),
			}),
			n(REWARDS, {
				currency(3332),	-- Alkahest
				currency(DUCATS),
				currency(3362),	-- Lost Relic
				currency(3320),	-- Outfitter Supplies
				currency(3327),	-- Tales of Valor
			}),
			n(TALEBOUND_STORE, {
				filter(BATTLE_PETS, sharedData({
					cost = { { "c", BOUND_SILVER, 2000 } },
				}, {
					i(277270),	-- Bewitching Familiar (PET!)
					i(284094),	-- Hex-Cursed Manifestation (PET!)
					i(283378),	-- Inquisitor's Messenger (PET!)
					i(283375),	-- Slayer's Faithful Tracker (PET!)
					i(284103),	-- Zyg'ee (PET!)
				})),
				filter(COSMETIC, {
					i(287097, { cost = { { "c", BOUND_SILVER, 1500 } } }),	-- Alchemist's Research Kit
					i(242524, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Blood-Cursed Ritual Cauldron
					i(282413, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Blood-Spattered Ritual Cap
					iensemble(268452, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Ensemble: Ambermill Traveler's Attire
					iensemble(286198, { cost = { { "c", BOUND_SILVER, 2000 } } }),	-- Ensemble: Cursed Wood-Haunt's Mask Gallery
					iensemble(282298, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Ensemble: Dockside Smuggler's Attire
					iensemble(282296, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Ensemble: Drustvar Smuggler's Attire
					iensemble(248953, { cost = { { "c", BOUND_SILVER, 2500 } } }),	-- Ensemble: Expedition's Saltstained Finery
					iensemble(244227, { cost = { { "c", BOUND_SILVER, 3000 } } }),	-- Ensemble: Faith-Cursed Vestments
					iensemble(235592, { cost = { { "c", BOUND_SILVER, 2500 } } }),	-- Ensemble: Forest Dweller's Muddied Attire
					iensemble(286199, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Ensemble: Noble's Literary Caps
					iensemble(235229, { cost = { { "c", BOUND_SILVER, 1500 } } }),	-- Ensemble: Ornaments of the Night Court Butterfly
					iensemble(282330, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Ensemble: Outfitter's Autumn Attire
					iensemble(282334, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Ensemble: Outfitter's Blush-Grey Attire
					iensemble(282331, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Ensemble: Outfitter's Formal Attire
					iensemble(282332, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Ensemble: Outfitter's Navy Attire
					iensemble(282333, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Ensemble: Outfitter's Oak Attire
					iensemble(282335, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Ensemble: Outfitter's Wine-Charred Attire
					iensemble(230172, { cost = { { "c", BOUND_SILVER, 700 } } }),	-- Ensemble: Prowler's Lively Headgear
					iensemble(230178, { cost = { { "c", BOUND_SILVER, 700 } } }),	-- Ensemble: Prowler's Plum Headgear
					iensemble(282297, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Ensemble: Seabound Smuggler's Attire
					iensemble(286164, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Ensemble: Traveler's Charcoal Commonwear
					iensemble(286197, { cost = { { "c", BOUND_SILVER, 2000 } } }),	-- Ensemble: Traveler's Colorful Mantle Collection
					iensemble(281521, { cost = { { "c", BOUND_SILVER, 700 } } }),	-- Ensemble: Traveler's Dusk Headgear
					iensemble(281519, { cost = { { "c", BOUND_SILVER, 700 } } }),	-- Ensemble: Traveler's Forest Headgear
					iensemble(281523, { cost = { { "c", BOUND_SILVER, 700 } } }),	-- Ensemble: Traveler's Ivory Headgear
					iensemble(281522, { cost = { { "c", BOUND_SILVER, 700 } } }),	-- Ensemble: Traveler's Oaken Headgear
					iensemble(281520, { cost = { { "c", BOUND_SILVER, 700 } } }),	-- Ensemble: Traveler's Sanguine Headgear
					iensemble(281518, { cost = { { "c", BOUND_SILVER, 700 } } }),	-- Ensemble: Traveler's Shadow Headgear
					iensemble(286165, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Ensemble: Traveler's Velvet Commonwear
					iensemble(282299, { cost = { { "c", BOUND_SILVER, 2500 } } }),	-- Ensemble: Village Patrolman's Regalia
					iensemble(286166, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Ensemble: Villager's Linen Commonwear
					iensemble(286167, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Ensemble: Villager's Woolen Commonwear
					iensemble(281078, { cost = { { "c", BOUND_SILVER, 4000 } } }),	-- Ensemble: Witch Hunter's Forest Attire
					iensemble(281096, { cost = { { "c", BOUND_SILVER, 4000 } } }),	-- Ensemble: Witch Hunter's Ivory Attire
					iensemble(281069, { cost = { { "c", BOUND_SILVER, 4000 } } }),	-- Ensemble: Witch Hunter's Shadow Attire
					iensemble(284007, { cost = { { "c", BOUND_SILVER, 3000 } } }),	-- Ensemble: Wood Haunter's Guise of the Wight
					i(235340, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Mad Raven-Witch Mask
					i(230041, { cost = { { "c", BOUND_SILVER, 600 } } }),	-- Prowler's Lively Shoulder Cape
					i(230047, { cost = { { "c", BOUND_SILVER, 600 } } }),	-- Prowler's Plum Shoulder Cape
					i(282412, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Slayer's Ashen Cap
					i(234601, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Wings of the Fae Courier
					i(287098, { cost = { { "c", BOUND_SILVER, 1500 } } }),	-- Witch-Scribe's Haunted Scroll
				}),
				n(DECOR, {
					i(287902, { cost = { { "c", BOUND_SILVER, 200 } } }),	-- Drust-Carved Rune Marker (DECOR!)
					i(287904, { cost = { { "c", BOUND_SILVER, 500 } } }),	-- Drust-Carved Rune Pillar (DECOR!)
					i(288745, { cost = { { "c", BOUND_SILVER, 500 } } }),	-- Eldritch Looking Glass (DECOR!)
					i(288751, { cost = { { "c", BOUND_SILVER, 500 } } }),	-- Fae Looking Glass (DECOR!)
					i(287983, { cost = { { "c", BOUND_SILVER, 500 } } }),	-- Heartsbane Hex Catcher (DECOR!)
					i(287915, { cost = { { "c", BOUND_SILVER, 500 } } }),	-- Heartsbane Hex Etchings (DECOR!)
					i(287913, { cost = { { "c", BOUND_SILVER, 500 } } }),	-- Heartsbane Hex Markings (DECOR!)
					i(287900, { cost = { { "c", BOUND_SILVER, 500 } } }),	-- Heartsbane Hex Scar (DECOR!)
					i(287917, { cost = { { "c", BOUND_SILVER, 500 } } }),	-- Heartsbane Runestone Ring (DECOR!)
					i(287981, { cost = { { "c", BOUND_SILVER, 200 } } }),	-- Heartsbane Waxlight (DECOR!)
					i(287906, { cost = { { "c", BOUND_SILVER, 800 } } }),	-- Heartsbane Wicker Effigy (DECOR!)
					i(288749, { cost = { { "c", BOUND_SILVER, 500 } } }),	-- Hexed Looking Glass (DECOR!)
					i(281596, { cost = { { "c", BOUND_SILVER, 500 } } }),	-- Ominous Ritual Wall Scroll (DECOR!)
					i(263885, { cost = { { "c", BOUND_SILVER, 800 } } }),	-- Quillgrave Arcanist's Alembic (DECOR!)
					i(263490, { cost = { { "c", BOUND_SILVER, 800 } } }),	-- Quillgrave Craftsman's Workmill (DECOR!)
					i(269638, { cost = { { "c", BOUND_SILVER, 800 } } }),	-- Quillgrave Outfitter's Loom (DECOR!)
					i(263886, { cost = { { "c", BOUND_SILVER, 800 } } }),	-- Quillgrave Scribe's Gemstation (DECOR!)
					i(269576, { cost = { { "c", BOUND_SILVER, 800 } } }),	-- Quillgrave Storyteller's Lectern (DECOR!)
					i(263884, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Quillgrave Talebound Shadowtome (DECOR!)
					i(288747, { cost = { { "c", BOUND_SILVER, 500 } } }),	-- Sanguine Looking Glass (DECOR!)
					i(287862, { cost = { { "c", BOUND_SILVER, 200 } } }),	-- Sealight Sconce (DECOR!)
					i(288733, { cost = { { "c", BOUND_SILVER, 500 } } }),	-- Storyteller's Cursed Looking Glass (DECOR!)
					i(288740, { cost = { { "c", BOUND_SILVER, 500 } } }),	-- Storyteller's Looking Glass (DECOR!)
					i(287908, { cost = { { "c", BOUND_SILVER, 300 } } }),	-- Tidesage's Left Copper Mascaron (DECOR!)
					i(287910, { cost = { { "c", BOUND_SILVER, 300 } } }),	-- Tidesage's Right Copper Mascaron (DECOR!)
					i(272134, { cost = { { "c", BOUND_SILVER, 200 } } }),	-- Watchman's Iron Torch (DECOR!)
				}),
				filter(MOUNTS, {
					i(268362, { cost = { { "c", BOUND_SILVER, 2000 } } }),	-- Ambermill Traveler's Rouncey (MOUNT!)
					i(282272, { cost = { { "c", BOUND_SILVER, 2000 } } }),	-- Autumn Dream Jumper (MOUNT!)
					i(238900, { cost = { { "c", BOUND_SILVER, 2000 } } }),	-- Enchanted Woodland Wanderer (MOUNT!)
					i(243597, { cost = { { "c", BOUND_SILVER, 3000 } } }),	-- Faith-Cursed Courser (MOUNT!)
					i(235554, { cost = { { "c", BOUND_SILVER, 3000 } } }),	-- Lost Mare of the Maddening Faire (MOUNT!)
					i(235659, { cost = { { "c", BOUND_SILVER, 3000 } } }),	-- Night Court Courier (MOUNT!)
					i(275255, { cost = { { "c", BOUND_SILVER, 4000 } } }),	-- Shadowbound Storybook (MOUNT!)
					i(282278, { cost = { { "c", BOUND_SILVER, 2000 } } }),	-- Shadowpaw Wood Watcher (MOUNT!)
					i(282271, { cost = { { "c", BOUND_SILVER, 2000 } } }),	-- Stone-Carved Crusher (MOUNT!)
					i(223284, { cost = { { "c", BOUND_SILVER, 3000 } } }),	-- The Watcher in the Waves (MOUNT!)
				}),
				n(WEAPONS, {
					i(282379, { cost = { { "c", BOUND_SILVER, 700 } } }),	-- Abandoned Builder's Hatchet
					i(282342, { cost = { { "c", BOUND_SILVER, 700 } } }),	-- Abandoned Headsman's Blade
					i(282381, { cost = { { "c", BOUND_SILVER, 700 } } }),	-- Abandoned Poacher's Shortbow
					i(282374, { cost = { { "c", BOUND_SILVER, 700 } } }),	-- Abandoned Soldier's Warmaul
					i(282372, { cost = { { "c", BOUND_SILVER, 700 } } }),	-- Abandoned Veteran's Bootknife
					i(248675, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Expedition's Saltstained Blunderbuss
					i(248677, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Expedition's Saltstained Cleaver
					i(248678, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Expedition's Saltstained Cutlass
					i(248679, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Expedition's Saltstained Greatsword
					i(248676, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Expedition's Saltstained Stave
					i(235271, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Fae Courier's Gavel
					i(235654, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Fae Courier's Longbow
					i(235400, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Fae Courier's Polearm
					i(235292, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Fae Courier's Sword
					i(235296, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Fae Courier's Wand
					i(282377, { cost = { { "c", BOUND_SILVER, 700 } } }),	-- Fallen Cultist's Blood-Glaive
					i(282344, { cost = { { "c", BOUND_SILVER, 700 } } }),	-- Fallen Defender's Shortsword
					i(282378, { cost = { { "c", BOUND_SILVER, 700 } } }),	-- Fallen Executioner's Axe
					i(282383, { cost = { { "c", BOUND_SILVER, 700 } } }),	-- Fallen Guardsman's Buckler
					i(282351, { cost = { { "c", BOUND_SILVER, 700 } } }),	-- Fallen Hunter's Kukri
					i(282345, { cost = { { "c", BOUND_SILVER, 700 } } }),	-- Forgotten Butcher's Crudeblade
					i(282375, { cost = { { "c", BOUND_SILVER, 700 } } }),	-- Forgotten Craftsman's Workmace
					i(282341, { cost = { { "c", BOUND_SILVER, 700 } } }),	-- Forgotten Protector's Claymore
					i(282353, { cost = { { "c", BOUND_SILVER, 700 } } }),	-- Forgotten Wanderer's Crook
					i(213077, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Greenseer's Bow-quet
					i(213072, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Greenseer's Poppy Spire
					i(213069, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Greenseer's Rose Spear
					i(213066, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Greenseer's Thorn Spike
					i(213063, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Greenseer's Tulip Edge
					i(282356, { cost = { { "c", BOUND_SILVER, 700 } } }),	-- Lost Greenseer's Reedstick
					i(282352, { cost = { { "c", BOUND_SILVER, 700 } } }),	-- Lost Ritualist's Curved Edge
					i(282373, { cost = { { "c", BOUND_SILVER, 700 } } }),	-- Lost Witch's Bloodletter
					i(282405, { cost = { { "c", BOUND_SILVER, 700 } } }),	-- Lost Wood-Witch's Focus
					i(282339, { cost = { { "c", BOUND_SILVER, 700 } } }),	-- Lost Woodsman's Axe
					i(234572, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Mad Faire Fool's Blade
					i(234727, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Mad Faire Fool's Cleaver
					i(235640, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Mad Faire's Fool's Die
					i(234609, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Redcap's Garden Trowel
					i(281495, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Slayer's Monster Blaster
					i(238957, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Wicker-Sage's Rune Blade
					i(237177, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Wicker-Sage's Rune Claw
					i(236403, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Wicker-Sage's Rune Crook
					i(237181, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Wicker-Sage's Rune Fetish
					i(236628, { cost = { { "c", BOUND_SILVER, 1000 } } }),	-- Wicker-Sage's Rune Slasher
				}),
			}),
			n(VENDORS, {
				n(277080, {	-- Traveling Raven
					coord = { 49.6, 65.4, MAP.MIDNIGHT.SILVERMOON_CITY },
					groups = {
						i(288984, {	-- Cache of Champion Treasures
							sourceAchievement = 64423,	-- It's Just a Normal Tale
							questID = 100327,
						}),
						i(288986, {	-- Cache of Heroic Treasures
							sourceAchievement = 64431,	-- The Comprehensive Final Confrontation
							questID = 100331,
						}),
						i(288987, {	-- Cache of Heroic Treasures
							sourceAchievement = 64432,	-- Veteran: The Comprehensive Final Confrontation
						}),
						i(288981, {	-- Cache of Heroic Treasures
							sourceAchievement = 64424,	-- Starting Down a Veteran's Tale
							questID = 100329,
						}),
						i(288957, {	-- Darkhaven Wisdom
							sourceAchievement = 64419,	-- The Sanguine Puzzlemaster's Reward
						}),
						i(288980, {	-- Cache of Heroic Treasures
							sourceAchievement = 64425,	-- Stepping up to a Heroic Tale
							questID = 100328,
						}),
						i(288982, {	-- Cache of Mythic Treasures
							sourceAchievement = 64433,	-- Heroic: The Comprehensive Final Confrontation
							--questID = 100333,
						}),
						i(288979, {	-- Champion Mistcrest Pouch
							sourceAchievement = 64435,	-- Traveler's Coin Exchanged
							questID = 100347,
						}),
						i(288972, {	-- Court of Night Wisdom
							sourceAchievement = 64422,	-- The Fae Puzzlemaster's Reward
						}),
						i(288970, {	-- Greenthistle Wisdom
							sourceAchievement = 64420,	-- The Hexed Puzzlemaster's Reward
						}),
						i(288971, {	-- Greywake's Wisdom
							sourceAchievement = 64421,	-- The Eldrich Puzzlemaster's Reward
						}),
						i(288977, {	-- Hero Mistcrest Pouch
							sourceAchievement = 64436,	-- Traveler's Purse Exchanged
							questID = 100348,
						}),
						i(288978, {	-- Hero Mistcrest Pouch
							sourceAchievement = 64437,	-- Traveler's Cache Exchanged (60000 Ducats)
							questID = 100349,
						}),
						i(288899, {	-- Hexed Tiny Tome (TOY!)
							sourceAchievement = 64464,	-- Stories Shared
						}),
						i(288975, {	-- Myth Mistcrest Pouch
							sourceAchievement = 64438,	-- Traveler's Trove Exchanged (80000 Ducats)
						}),
						i(288976, {	-- Myth Mistcrest Pouch
							sourceAchievement = 64439,	-- Traveler's Fortune Exchanged
						}),
						i(288959, {	-- Nebulous Voidcache
							sourceAchievement = 64443,	-- The Inquisitor and the Scribe Complete
						}),
						i(288960, {	-- Nebulous Voidcache
							sourceAchievement = 64444,	-- The Slayer and the Scribe Complete
						}),
						i(288961, {	-- Nebulous Voidcache
							sourceAchievement = 64445,	-- The Witch and the Scribe Complete
							questID = 100346,
						}),
						i(288974, {	-- Outfitter's Crate
							sourceAchievement = 64441,	-- The Outfitter's Story Complete
							--questID = 100335,
						}),
						i(288973, {	-- Packed Alchemy Crate
							sourceAchievement = 64442,	-- The Arcanist's Account Complete
							--questID = 100341,
						}),
						i(288442, { questID = 99666 }),	-- Satchel of Unread Stories
						i(288965),	-- Venomstone Cache
						i(288964, {	-- Venomstone Cache
							sourceAchievement = 64429,	-- Heroic: The Final Confrontation's Conclusion
							questID = 100338,
						}),
						i(288962, {	-- Venomstone Cache
							sourceAchievement = 64427,	-- The Final Confrontation's Conclusion
							questID = 100336,
						}),
						i(288963, {	-- Venomstone Cache
							sourceAchievement = 64428,	-- Veteran: The Final Confrontation's Conclusion
							questID = 100337,
						}),
						i(288968, {	-- Voidlight Marl Crystal
							sourceAchievement = 64440,	-- The Antiquarian's Chapter Complete
							--questID = 100343,
						}),
						i(288969, {	-- Voidlight Marl Crystal
							sourceAchievement = 64418,	-- The Tale of the Puzzle Master Rewarded
							questID = 100340,
						}),
						i(288966, {	-- Voidlight Marl Prism
							sourceAchievement = 64446,	-- A Puzzling Tale Reward
							questID = 100342,
						}),
						i(288912, {	-- Wood-Cursed Hearthstone (TOY!)
							sourceAchievement = 64465,	-- The Tale Complete
						}),
					},
				}),
			}),
			n(ZONE_REWARDS, {
				i(260554),	-- Arcanist's Potion
				i(289780),	-- Arcanist's Potion
				i(288471),	-- Barrier Potion
				i(238676),	-- Energy Potion
				i(238669),	-- Focus Potion
			}),
		},
	}),
})
