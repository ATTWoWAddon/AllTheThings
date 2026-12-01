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
local OUTFITTER_SUPPLIES = 3320;
local TALES_OF_VALOR = 3327;

root(ROOTS.WorldEvents, {
	n(TALEBOUND, {
		timeline = { ADDED_12_1_7 },
		groups = {
			n(ACHIEVEMENTS, {
				-- Main Achievements
				ach(63819),	-- A Puzzling Tale
				ach(64446, {	-- A Puzzling Tale Reward
					i(288966),	-- Voidlight Marl Prism
				}),
				ach(64417),	-- Delving into a Tale
				ach(64464, {	-- Stories Shared
					i(288899),	-- Hexed Tiny Tome (TOY!)
				}),
				ach(64139, {	-- Stories to Share
					title(813),	-- Listener <Name>
				}),
				ach(64416, {	-- Tapping at the Trader's Door
					provider = { "n", 278794 },	-- Traveling Raven
					--coord = { XX.X, YY.Y, MAP.MIDNIGHT.SILVERMOON_CITY },
				}),
				ach(63826),	-- The Antiquarian's Chapter
				ach(64440, {	-- The Antiquarian's Chapter Complete
					i(288969),	-- Voidlight Marl Crystal
				}),
				ach(63825),	-- The Arcanist's Account
				ach(64442, {	-- The Arcanist's Account Complete
					i(288973),	-- Packed Alchemy Crate
				}),
				ach(64229),	-- The Eldritch Puzzlemaster
				ach(64421, {	-- The Eldrich Puzzlemaster's Reward
					i(288971),	-- Greywake's Wisdom
				}),
				ach(64230),	-- The Fae Puzzlemaster
				ach(64422, {	-- The Fae Puzzlemaster's Reward
					i(288972),	-- Court of Night Wisdom
				}),
				ach(64228),	-- The Hexed Puzzlemaster
				ach(64420, {	-- The Hexed Puzzlemaster's Reward
					i(288970),	-- Greenthistle Wisdom
				}),
				ach(63823),	-- The Inquisitor and the Scribe
				ach(64443, {	-- The Inquisitor and the Scribe Complete
					i(288961),	-- Nebulous Voidcache
				}),
				ach(63824),	-- The Outfitter's Story
				ach(64441, {	-- The Outfitter's Story Complete
					i(288974),	-- Outfitter's Crate
				}),
				ach(64227),	-- The Sanguine Puzzlemaster
				ach(64419, {	-- The Sanguine Puzzlemaster's Reward
					i(288957),	-- Darkhaven Wisdom
				}),
				ach(63821),	-- The Slayer and the Scribe
				ach(64444, {	-- The Slayer and the Scribe Complete
					i(288961),	-- Nebulous Voidcache
				}),
				ach(64135),	-- The Stories of Greenthistle Wood
				ach(64136),	-- The Story of Darkhaven
				ach(64138),	-- The Story of Greywake's Expedition
				ach(63820),	-- The Tale of the Puzzle Master
				ach(64418, {	-- The Tale of the Puzzle Master Rewarded
					i(288969),	-- Voidlight Marl Crystal
				}),
				ach(63822),	-- The Witch and the Scribe
				ach(64445, {	-- The Witch and the Scribe Complete
					i(288961),	-- Nebulous Voidcache
				}),
				ach(64137),	-- The Verses of the Court of Night
				ach(63814),	-- Traveler's Coin (20000 Ducats)
				ach(64435, {	-- Traveler's Coin Exchanged
					i(288979),	-- Champion Mistcrest Pouch
				}),
				ach(63815),	-- Traveler's Purse (40000 Ducats)
				ach(64436, {	-- Traveler's Purse Exchanged
					i(288978),	-- Hero Mistcrest Pouch
				}),
				ach(63816),	-- Traveler's Cache (60000 Ducats)
				ach(64437, {	-- Traveler's Cache Exchanged (60000 Ducats)
					i(288978),	-- Hero Mistcrest Pouch
				}),
				ach(63817),	-- Traveler's Trove (80000 Ducats)
				ach(64438, {	-- Traveler's Trove Exchanged (80000 Ducats)
					i(288976),	-- Myth Mistcrest Pouch
				}),
				ach(63818),	-- Traveler's Fortune (100000 Ducats)
				ach(64439, {	-- Traveler's Fortune Exchanged
					i(288976),	-- Myth Mistcrest Pouch
				}),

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
				ach(64427, {	-- The Final Confrontation's Conclusion
					i(288965),	-- Venomstone Cache
				}),
				ach(64428, {	-- Veteran: The Final Confrontation's Conclusion
					i(288965),	-- Venomstone Cache
				}),
				ach(64429, {	-- Heroic: The Final Confrontation's Conclusion
					i(288965),	-- Venomstone Cache
				}),
				ach(64431, {	-- The Comprehensive Final Confrontation
					i(288987),	-- Cache of Heroic Treasures
				}),
				ach(64432, {	-- Veteran: The Comprehensive Final Confrontation
					i(288987),	-- Cache of Heroic Treasures
				}),
				ach(64433, {	-- Heroic: The Comprehensive Final Confrontation
					i(288987),	-- Cache of Heroic Treasures
				}),

				-- Levels
				ach(63798),	-- The Complete Tale
				ach(64465, {	-- The Tale Complete
					i(288912),	-- Wood-Cursed Hearthstone (TOY!)
				}),
				ach(64424, {	-- Starting Down a Veteran's Tale
					i(288987),	-- Cache of Heroic Treasures
				}),
				ach(64425, {	-- Stepping up to a Heroic Tale
					i(288987),	-- Cache of Heroic Treasures
				}),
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
				ach(64423, {	-- It's Just a Normal Tale
					i(288984),	-- Cache of Champion Treasures
				}),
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
			n(QUESTS, {	-- WoWhead Data
				header(HEADERS.Achievement, 64417, {	-- Delving into a Tale
					q(93357, {	-- Alone in the Dark
					}),
					q(93192, {	-- A Grave for Wealthy Fools
					}),
					q(93193, {	-- Protection Fit for a King
					}),
					q(93190, {	-- Her Brews Are Alchemical
					}),
					q(95382, {	-- Tales of the Storyteller
					}),
				}),
				q(98826, {	-- The Alchemist's Gambit
				}),
				q(93192, {	-- A Grave for Wealthy Fools
				}),
				q(98766, {	-- The Inquisitor's Tale
				}),
				q(98835, {	-- A Daunting Final Tale
				}),
				q(98825, {	-- A Tale Yet Told
				}),
				q(98828, {	-- The Veteran's Ballad
				}),
				q(98829, {	-- The Hero's Saga
				}),
				q(98762, {	-- The Tale of the Court of Night
				}),
				q(93191, {	-- Unspeaking Witnesses of History
				}),
				q(98763, {	-- The Tale of Greywake's Expedition
				}),
				q(98760, {	-- The Tale of Greenthistle Wood
				}),
				q(93194, {	-- Half-Finished Tales
				}),
				q(98761, {	-- The Tale of Darkhaven
				}),
				q(98765, {	-- The Witch's Tale
				}),
				q(98764, {	-- The Slayer's Tale
				}),
				n(REWARDS, {
					currency(BOUND_SILVER),
				}),
			}),
			n(REWARDS, {
				currency(DUCATS),
				currency(OUTFITTER_SUPPLIES),
				currency(TALES_OF_VALOR),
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
					i(287097, {	-- Alchemist's Research Kit
						cost = { { "c", BOUND_SILVER, 1500 } },
					}),
					i(242524, {	-- Blood-Cursed Ritual Cauldron
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					i(282413, {	-- Blood-Spattered Ritual Cap
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					iensemble(268452, {	-- Ensemble: Ambermill Traveler's Attire
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					iensemble(286198, {	-- Ensemble: Cursed Wood-Haunt's Mask Gallery
						cost = { { "c", BOUND_SILVER, 2000 } },
					}),
					iensemble(282298, {	-- Ensemble: Dockside Smuggler's Attire
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					iensemble(282296, {	-- Ensemble: Drustvar Smuggler's Attire
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					iensemble(248953, {	-- Ensemble: Expedition's Saltstained Finery
						cost = { { "c", BOUND_SILVER, 2500 } },
					}),
					iensemble(244227, {	-- Ensemble: Faith-Cursed Vestments
						cost = { { "c", BOUND_SILVER, 3000 } },
					}),
					iensemble(235592, {	-- Ensemble: Forest Dweller's Muddied Attire
						cost = { { "c", BOUND_SILVER, 2500 } },
					}),
					iensemble(286199, {	-- Ensemble: Noble's Literary Caps
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					iensemble(235229, {	-- Ensemble: Ornaments of the Night Court Butterfly
						cost = { { "c", BOUND_SILVER, 1500 } },
					}),
					iensemble(282330, {	-- Ensemble: Outfitter's Autumn Attire
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					iensemble(282334, {	-- Ensemble: Outfitter's Blush-Grey Attire
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					iensemble(282331, {	-- Ensemble: Outfitter's Formal Attire
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					iensemble(282332, {	-- Ensemble: Outfitter's Navy Attire
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					iensemble(282333, {	-- Ensemble: Outfitter's Oak Attire
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					iensemble(282335, {	-- Ensemble: Outfitter's Wine-Charred Attire
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					iensemble(230172, {	-- Ensemble: Prowler's Lively Headgear
						cost = { { "c", BOUND_SILVER, 700 } },
					}),
					iensemble(230178, {	-- Ensemble: Prowler's Plum Headgear
						cost = { { "c", BOUND_SILVER, 700 } },
					}),
					iensemble(282297, {	-- Ensemble: Seabound Smuggler's Attire
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					iensemble(286164, {	-- Ensemble: Traveler's Charcoal Commonwear
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					iensemble(286197, {	-- Ensemble: Traveler's Colorful Mantle Collection
						cost = { { "c", BOUND_SILVER, 2000 } },
					}),
					iensemble(281521, {	-- Ensemble: Traveler's Dusk Headgear
						cost = { { "c", BOUND_SILVER, 700 } },
					}),
					iensemble(281519, {	-- Ensemble: Traveler's Forest Headgear
						cost = { { "c", BOUND_SILVER, 700 } },
					}),
					iensemble(281523, {	-- Ensemble: Traveler's Ivory Headgear
						cost = { { "c", BOUND_SILVER, 700 } },
					}),
					iensemble(281522, {	-- Ensemble: Traveler's Oaken Headgear
						cost = { { "c", BOUND_SILVER, 700 } },
					}),
					iensemble(281520, {	-- Ensemble: Traveler's Sanguine Headgear
						cost = { { "c", BOUND_SILVER, 700 } },
					}),
					iensemble(281518, {	-- Ensemble: Traveler's Shadow Headgear
						cost = { { "c", BOUND_SILVER, 700 } },
					}),
					iensemble(286165, {	-- Ensemble: Traveler's Velvet Commonwear
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					iensemble(282299, {	-- Ensemble: Village Patrolman's Regalia
						cost = { { "c", BOUND_SILVER, 2500 } },
					}),
					iensemble(286166, {	-- Ensemble: Villager's Linen Commonwear
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					iensemble(286167, {	-- Ensemble: Villager's Woolen Commonwear
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					iensemble(281078, {	-- Ensemble: Witch Hunter's Forest Attire
						cost = { { "c", BOUND_SILVER, 4000 } },
					}),
					iensemble(281096, {	-- Ensemble: Witch Hunter's Ivory Attire
						cost = { { "c", BOUND_SILVER, 4000 } },
					}),
					iensemble(281069, {	-- Ensemble: Witch Hunter's Shadow Attire
						cost = { { "c", BOUND_SILVER, 4000 } },
					}),
					iensemble(284007, {	-- Ensemble: Wood Haunter's Guise of the Wight
						cost = { { "c", BOUND_SILVER, 3000 } },
					}),
					i(235340, {	-- Mad Raven-Witch Mask
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					i(230041, {	-- Prowler's Lively Shoulder Cape
						cost = { { "c", BOUND_SILVER, 600 } },
					}),
					i(230047, {	-- Prowler's Plum Shoulder Cape
						cost = { { "c", BOUND_SILVER, 600 } },
					}),
					i(282412, {	-- Slayer's Ashen Cap
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					i(234601, {	-- Wings of the Fae Courier
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					i(287098, {	-- Witch-Scribe's Haunted Scroll
						cost = { { "c", BOUND_SILVER, 1500 } },
					}),
				}),
				n(DECOR, {	-- Exo Note: TODO: Quillgrave decor has no items currently (30-Oct-26)
					i(287902, {	-- Drust-Carved Rune Marker (DECOR!)
						cost = { { "c", BOUND_SILVER, 200 } },
					}),
					i(287904, {	-- Drust-Carved Rune Pillar (DECOR!)
						cost = { { "c", BOUND_SILVER, 500 } },
					}),
					i(288745, {	-- Eldritch Looking Glass (DECOR!)
						cost = { { "c", BOUND_SILVER, 500 } },
					}),
					i(288751, {	-- Fae Looking Glass (DECOR!)
						cost = { { "c", BOUND_SILVER, 500 } },
					}),
					i(287983, {	-- Heartsbane Hex Catcher (DECOR!)
						cost = { { "c", BOUND_SILVER, 500 } },
					}),
					i(287915, {	-- Heartsbane Hex Etchings (DECOR!)
						cost = { { "c", BOUND_SILVER, 500 } },
					}),
					i(287913, {	-- Heartsbane Hex Markings (DECOR!)
						cost = { { "c", BOUND_SILVER, 500 } },
					}),
					i(287900, {	-- Heartsbane Hex Scar (DECOR!)
						cost = { { "c", BOUND_SILVER, 500 } },
					}),
					i(287917, {	-- Heartsbane Runestone Ring (DECOR!)
						cost = { { "c", BOUND_SILVER, 500 } },
					}),
					i(287981, {	-- Heartsbane Waxlight (DECOR!)
						cost = { { "c", BOUND_SILVER, 200 } },
					}),
					i(287906, {	-- Heartsbane Wicker Effigy (DECOR!)
						cost = { { "c", BOUND_SILVER, 800 } },
					}),
					i(288749, {	-- Hexed Looking Glass (DECOR!)
						cost = { { "c", BOUND_SILVER, 500 } },
					}),
					i(281596, {	-- Ominous Ritual Wall Scroll (DECOR!)
						cost = { { "c", BOUND_SILVER, 500 } },
					}),
					rawdecor(15295, {	-- Quillgrave Arcanist's Alembic (DECOR!)
						cost = { { "c", BOUND_SILVER, 800 } },
					}),
					rawdecor(15254, {	-- Quillgrave Craftsman's Workmill (DECOR!)
						cost = { { "c", BOUND_SILVER, 800 } },
					}),
					rawdecor(21103, {	-- Quillgrave Outfitter's Loom (DECOR!)
						cost = { { "c", BOUND_SILVER, 800 } },
					}),
					rawdecor(15296, {	-- Quillgrave Scribe's Gemstation (DECOR!)
						cost = { { "c", BOUND_SILVER, 800 } },
					}),
					rawdecor(20937, {	-- Quillgrave Storyteller's Lectern (DECOR!)
						cost = { { "c", BOUND_SILVER, 800 } },
					}),
					rawdecor(15294, {	-- Quillgrave Talebound Shadowtome (DECOR!)
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					i(288747, {	-- Sanguine Looking Glass (DECOR!)
						cost = { { "c", BOUND_SILVER, 500 } },
					}),
					i(287862, {	-- Sealight Sconce (DECOR!)
						cost = { { "c", BOUND_SILVER, 200 } },
					}),
					i(288733, {	-- Storyteller's Cursed Looking Glass (DECOR!)
						cost = { { "c", BOUND_SILVER, 500 } },
					}),
					i(288740, {	-- Storyteller's Looking Glass (DECOR!)
						cost = { { "c", BOUND_SILVER, 500 } },
					}),
					i(287908, {	-- Tidesage's Left Copper Mascaron (DECOR!)
						cost = { { "c", BOUND_SILVER, 300 } },
					}),
					i(287910, {	-- Tidesage's Right Copper Mascaron (DECOR!)
						cost = { { "c", BOUND_SILVER, 300 } },
					}),
					i(272134, {	-- Watchman's Iron Torch (DECOR!)
						cost = { { "c", BOUND_SILVER, 200 } },
					}),
				}),
				filter(MOUNTS, {
					i(268362, {	-- Ambermill Traveler's Rouncey (MOUNT!)
						cost = { { "c", BOUND_SILVER, 2000 } },
					}),
					i(282272, {	-- Autumn Dream Jumper (MOUNT!)
						cost = { { "c", BOUND_SILVER, 2000 } },
					}),
					i(238900, {	-- Enchanted Woodland Wanderer (MOUNT!)
						cost = { { "c", BOUND_SILVER, 2000 } },
					}),
					i(243597, {	-- Faith-Cursed Courser (MOUNT!)
						cost = { { "c", BOUND_SILVER, 3000 } },
					}),
					i(235554, {	-- Lost Mare of the Maddening Faire (MOUNT!)
						cost = { { "c", BOUND_SILVER, 3000 } },
					}),
					i(235659, {	-- Night Court Courier (MOUNT!)
						cost = { { "c", BOUND_SILVER, 3000 } },
					}),
					i(275255, {	-- Shadowbound Storybook (MOUNT!)
						cost = { { "c", BOUND_SILVER, 4000 } },
					}),
					i(282278, {	-- Shadowpaw Wood Watcher (MOUNT!)
						cost = { { "c", BOUND_SILVER, 2000 } },
					}),
					i(282271, {	-- Stone-Carved Crusher (MOUNT!)
						cost = { { "c", BOUND_SILVER, 2000 } },
					}),
					i(223284, {	-- The Watcher in the Waves (MOUNT!)
						cost = { { "c", BOUND_SILVER, 3000 } },
					}),
				}),
				n(WEAPONS, {
					i(282379, {	-- Abandoned Builder's Hatchet
						cost = { { "c", BOUND_SILVER, 700 } },
					}),
					i(282342, {	-- Abandoned Headsman's Blade
						cost = { { "c", BOUND_SILVER, 700 } },
					}),
					i(282381, {	-- Abandoned Poacher's Shortbow
						cost = { { "c", BOUND_SILVER, 700 } },
					}),
					i(282374, {	-- Abandoned Soldier's Warmaul
						cost = { { "c", BOUND_SILVER, 700 } },
					}),
					i(282372, {	-- Abandoned Veteran's Bootknife
						cost = { { "c", BOUND_SILVER, 700 } },
					}),
					i(248675, {	-- Expedition's Saltstained Blunderbuss
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					i(248677, {	-- Expedition's Saltstained Cleaver
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					i(248678, {	-- Expedition's Saltstained Cutlass
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					i(248679, {	-- Expedition's Saltstained Greatsword
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					i(248676, {	-- Expedition's Saltstained Stave
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					i(235271, {	-- Fae Courier's Gavel
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					i(235654, {	-- Fae Courier's Longbow
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					i(235400, {	-- Fae Courier's Polearm
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					i(235292, {	-- Fae Courier's Sword
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					i(235296, {	-- Fae Courier's Wand
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					i(282377, {	-- Fallen Cultist's Blood-Glaive
						cost = { { "c", BOUND_SILVER, 700 } },
					}),
					i(282344, {	-- Fallen Defender's Shortsword
						cost = { { "c", BOUND_SILVER, 700 } },
					}),
					i(282378, {	-- Fallen Executioner's Axe
						cost = { { "c", BOUND_SILVER, 700 } },
					}),
					i(282383, {	-- Fallen Guardsman's Buckler
						cost = { { "c", BOUND_SILVER, 700 } },
					}),
					i(282351, {	-- Fallen Hunter's Kukri
						cost = { { "c", BOUND_SILVER, 700 } },
					}),
					i(282345, {	-- Forgotten Butcher's Crudeblade
						cost = { { "c", BOUND_SILVER, 700 } },
					}),
					i(282375, {	-- Forgotten Craftsman's Workmace
						cost = { { "c", BOUND_SILVER, 700 } },
					}),
					i(282341, {	-- Forgotten Protector's Claymore
						cost = { { "c", BOUND_SILVER, 700 } },
					}),
					i(282353, {	-- Forgotten Wanderer's Crook
						cost = { { "c", BOUND_SILVER, 700 } },
					}),
					i(213077, {	-- Greenseer's Bow-quet
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					i(213072, {	-- Greenseer's Poppy Spire
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					i(213069, {	-- Greenseer's Rose Spear
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					i(213066, {	-- Greenseer's Thorn Spike
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					i(213063, {	-- Greenseer's Tulip Edge
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					i(282356, {	-- Lost Greenseer's Reedstick
						cost = { { "c", BOUND_SILVER, 700 } },
					}),
					i(282352, {	-- Lost Ritualist's Curved Edge
						cost = { { "c", BOUND_SILVER, 700 } },
					}),
					i(282373, {	-- Lost Witch's Bloodletter
						cost = { { "c", BOUND_SILVER, 700 } },
					}),
					i(282405, {	-- Lost Wood-Witch's Focus
						cost = { { "c", BOUND_SILVER, 700 } },
					}),
					i(282339, {	-- Lost Woodsman's Axe
						cost = { { "c", BOUND_SILVER, 700 } },
					}),
					i(234572, {	-- Mad Faire Fool's Blade
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					i(234727, {	-- Mad Faire Fool's Cleaver
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					i(235640, {	-- Mad Faire's Fool's Die
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					i(234609, {	-- Redcap's Garden Trowel
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					i(281495, {	-- Slayer's Monster Blaster
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					i(238957, {	-- Wicker-Sage's Rune Blade
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					i(237177, {	-- Wicker-Sage's Rune Claw
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					i(236403, {	-- Wicker-Sage's Rune Crook
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					i(237181, {	-- Wicker-Sage's Rune Fetish
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
					i(236628, {	-- Wicker-Sage's Rune Slasher
						cost = { { "c", BOUND_SILVER, 1000 } },
					}),
				}),
			}),
			n(ZONE_REWARDS, {
				i(288471),	-- Barrier Potion
				i(238669),	-- Focus Potion
			}),
		},
	}),
})
