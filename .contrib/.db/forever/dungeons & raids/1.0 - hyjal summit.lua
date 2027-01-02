-----------------------------------------------------
--  D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------
-- Fights with several bosses: the client only knows the names of the bosses, so the name of the fight is a header.

-- Descriptions used by this file.
local PLAYERS_WHO_COMPLETED_THIS_QUEST_BEFORE_THE_DEC_DESCRIPTION = createLocalizationString({
	readable = "Players who completed this quest before the Dec 15, 2026 hotfix can claim the Big Baubl...",
	constant = "PLAYERS_WHO_COMPLETED_THIS_QUEST_BEFORE_THE_DEC_DESCRIPTION",
	export = true,
	text = {
		en = "Players who completed this quest before the Dec 15, 2026 hotfix can claim the Big Bauble Bag from Rix Xizzix <Lost and Found> in Booty Bay.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在 2026年12月15日 热修之前完成此任务的玩家，可以在藏宝海湾找力克希·希基克斯 <失物招领> 领取大饰物袋。",
		-- TODO: tw = "",
	},
});

local COUNCIL_OF_THORNS = createHeader({
	readable = "Council of Thorns",
	npcfill = true,
	icon = 136104,
	text = {
		en = "Council of Thorns",
		de = "Rat der Dornen",
		es = "Consejo de las Espinas",
		mx = "Consejo de Espinas",
		fr = "Conseil des Épines",
		ko = "가시 의회",
		pt = "Concílio dos Espinhos",
		ru = "Совет Шипов",
		cn = "荆棘议会",
		tw = "荊棘議會",
	},
});
local SYLVESTRIS_AND_STORMWRAITH = createHeader({
	readable = "Sylvestris and Stormwraith",
	npcfill = true,
	icon = 136018,
	text = {
		en = "Sylvestris and Stormwraith",
		de = "Sylvestris und Sturmgeist",
		es = "Sylvestris y Tormentánima",
		mx = "Sylvestris y Tempestánima",
		fr = "Sylvestris et Voltombre",
		ko = "실베스트리스와 폭풍망령",
		pt = "Sylvestris e Aparição da Tempestade",
		ru = "Сильвестра и Гиблошторм",
		cn = "希尔维斯翠丝与风暴怨灵",
		tw = "席兒維絲翠與暴風怨靈",
	},
});
local TIME_LOST_BATTALION = createHeader({
	readable = "Time-Lost Battalion",
	npcfill = true,
	icon = 134376,
	text = {
		en = "Time-Lost Battalion",
		de = "Zeitverlorenes Bataillon",
		es = "Batallón Tiempo Perdido",
		mx = "Batallón Perdido en el Tiempo",
		fr = "Bataillon perdu dans le temps",
		ko = "잃어버린 시간의 대대",
		pt = "Batalhão Perdido no Tempo",
		ru = "Затерянный во времени батальон",
		cn = "迷时军团",
		tw = "時光流逝軍團",
	},
});
instanceroot(2981, {	-- Hyjal Summit
	--lore = "",
	icon = 409547,
	zoneTextAreaID = 16597,	-- Hyjal Summit
	coord = { 89.0, 32.0, MAP.MOUNT_HYJAL },
	timeline = { TIMELINE.ADDED_1_60_1 },
	isRaid = true,
	lvl = 60,
	groups = {
		n(ACHIEVEMENTS, {
			ach(62034),	-- Conqueror of the Wilds
		}),
		n(FACTIONS, {
			faction(FACTION_FOREVER_GUARDIANS_OF_HYJAL, {	-- Guardians of Hyjal
				icon = 456570,
				maps = { MAP.MOUNT_HYJAL },
			}),
		}),
		n(QUESTS, {
			q(99600, {	-- The Darkness Below
				sourceQuest = 93314,	-- The Gods of the Summit
				qg = 278025,	-- Jereman <Wild God>
			}),
			q(93314, {	-- The Gods of the Summit
				qg = 278025,	-- Jereman <Wild God>
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			q(99602, {	-- The Wild King Must Die
				sourceQuest = 99600,	-- The Darkness Below
				qg = 278025,	-- Jereman <Wild God>
				description = PLAYERS_WHO_COMPLETED_THIS_QUEST_BEFORE_THE_DEC_DESCRIPTION,
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = {
					objective(1, {	-- 0/1 Kill the Wild King
						provider = { "n", 250079 },	-- Valdrus Blackthorne
					}),
					i(294110),	-- Big Bauble Bag
				},
			}),
		}),
		e(3337, {	-- Bandalar, Summit Guardian
			creatureID = 249790,
			groups = {
				i(278209),	-- Bandalar's Grasp
				i(278513),	-- Belt of Fallen Kingdoms
				i(278215),	-- Drape of the Black Thorn
				i(278206),	-- Dreamcaller's Visage
				i(278202),	-- Dreampiercer
				i(18202),	-- Eskhandar's Left Claw
				i(278211),	-- Grovewalker Treads
				i(278207),	-- Ironoak Breastplate
				i(278205),	-- Longwatch Handguards
				i(278212),	-- Mantle of the Greatstag
				i(278210),	-- Moonwake Bands
				i(278203),	-- Moonwoven Leggings
				i(278214),	-- Rootbreaker Boots
				i(278208),	-- Seed of Eternity
				i(278496),	-- Starbreaker Gauntlets
				i(278213),	-- Stormroot Bindings
				i(278509),	-- Vest of the Lightless Sky
				i(278519),	-- Votive Ring
				i(278204),	-- Wildkeeper's Cord
			},
		}),
		e(3338, {	-- Old Gloomlurker
			creatureID = 250070,
			groups = {
				i(278416),	-- Belt of Faded Steps
				i(278503),	-- Boots of Hidden Tracks
				i(278227),	-- Dreadmire Hatchet
				i(278424),	-- Girdle of the Drowned
				i(278422),	-- Gloomhide Chestguard
				i(278426),	-- Gloomrunner's Ring
				i(278417),	-- Helm of the Murkwatch
				i(278508),	-- Last Seer's Handwraps
				i(278413),	-- Mirewoven Mitts
				i(278414),	-- Miststalker Leggings
				i(278419),	-- Old Gloomlurker Eye
				i(278425),	-- Patient Terror Pauldrons
				i(278420),	-- Robe of Unseen Whispers
				i(278514),	-- Shroud of Bygone Thrones
				i(278421),	-- Spaulders of Lost Paths
				i(278418),	-- Suffocating Gauntlets
				i(278510),	-- Thunderwake Handguards
				i(278226),	-- Wand of Forgotten Wails
			},
		}),
		n(TIME_LOST_BATTALION, {
			crs = {
				261790,	-- Astraea <Spritewing Matriarch>
				250080,	-- Basaltus <The Colossus>
				263564,	-- Time-Lost Battalion Controller
				250081,	-- Vaelorian <The Sightless>
			},
			groups = {
				i(278498),	-- Astraea's Promise
				i(278539),	-- Astral Veil
				i(278269),	-- Basaltus' Seal
				i(278256),	-- Belt of Endless Marches
				i(278255),	-- Echoesworn Brigandine
				i(278254),	-- Footwraps of the Fallen Watch
				i(278268),	-- Girdle of Living Granite
				i(278258),	-- Greathelm of the Colossus
				i(278267),	-- Legguards of the Last Stand
				i(278266),	-- Legionstriders
				i(278520),	-- Moonscribe Trousers
				i(278526),	-- Pauldrons of Zin-Azshari
				i(278259),	-- Phantom Commander Cloak
				i(278218),	-- Rumination
				i(278257),	-- Spiritbound Wristguards
				i(278263),	-- Spritewing Mantle
				i(279489),	-- Starcaller Cord
				i(278264),	-- Vaelorian's Clutches
				i(278260),	-- Wraithfang Knives
			},
		}),
		n(SYLVESTRIS_AND_STORMWRAITH, {
			crs = {
				250071,	-- Stormwraith
				257638,	-- Sylvestris Dusksong
			},
			groups = {
				i(278296),	-- Aerieguard Breastplate
				i(278272),	-- Belt of Restorative Gales
				i(278275),	-- Cuirass of the Broken Oath
				i(278294),	-- Dusksong Dungarees
				i(18203),	-- Eskhandar's Right Claw
				i(278219),	-- Featherstorm Longbow
				i(278295),	-- Girdle of Soothing Winds
				i(278537),	-- Great-Horn Gauntlets
				i(278277),	-- Huntmaster's Gauntlets
				i(278499),	-- Kindred Bands
				i(278278),	-- Libram of the Wild Sky
				i(278547),	-- Nighthunt Signet
				i(278273),	-- Roostkeeper's Visage
				i(278546),	-- Shockseed Amulet
				i(278298),	-- Skywarden Pendant
				i(278220),	-- Stormwraith's Talon
				i(278274),	-- Summitrider Footpads
				i(278280),	-- Tempestwing Circlet
				i(278297),	-- Thundercrest Pauldrons
			},
		}),
		e(3341, {	-- Priestess of the Eclipse
			creatureID = 249787,	-- Anara Chillwind
			groups = {
				i(278300),	-- Astral Bindings
				i(278500),	-- Convergence Plate
				i(278302),	-- Crown of the Crescent Hunt
				i(278221),	-- Eventide Blade
				i(278310),	-- Gauntlets of Lunar Resolve
				i(278524),	-- Moon Guard Warhelm
				i(278308),	-- Moonsplitter Cord
				i(278306),	-- Moonstep Slippers
				i(278538),	-- Oath of Elune
				i(278301),	-- Phasewalkers
				i(278304),	-- Prism of Duality
				i(278311),	-- Ring of Last Light
				i(278299),	-- Robe of Veiled Stars
				i(278303),	-- Shattering Star Girdle
				i(279487),	-- Shoulders of the First Priestess
				i(278309),	-- Starfall Leggings
				i(278540),	-- Starlight Throwing Knives
				i(278307),	-- Starshaper Vestments
				i(278305),	-- Wand of Pale Light
			},
		}),
		e(3342, {	-- The Restoration of Ala'ro
			creatureID = 253861,	-- Elder Minderel
			groups = {
				i(278322),	-- Bearclaw Bracers
				i(278222),	-- Beastbreaker
				i(278501),	-- Blackthorne Boots
				i(278314),	-- Chain of the Dark Elder
				i(278313),	-- Cowl of Winter's Grace
				i(278542),	-- Dreamsap Wristguards
				i(278223),	-- Fang of the Forlorn
				i(278480),	-- Foreststalker Treads
				i(278316),	-- Froststride Sabatons
				i(278312),	-- Frozen Shoulderpads
				i(278323),	-- Great Bear's Mark
				i(278318),	-- Headdress of Enduring Faith
				i(278315),	-- Helm of the Unbreakable
				i(278319),	-- Leggings of the White Summit
				i(278317),	-- Shroud of Vitality
				i(278321),	-- Snowdrift Bindings
				i(278541),	-- Vest of Unshackled Beasts
				i(278320),	-- Waistband of Ala'ro
				i(278544),	-- Wildfang Chainmail
			},
		}),
		e(3343, {	-- Tracker Stillwind
			creatureID = 250074,
			groups = {
				i(278412),	-- Cloak of the Unerring
				i(279042),	-- Corrupted Boots of the Harbinger
				i(279041),	-- Corrupted Boots of the Sentinel
				i(279040),	-- Corrupted Boots of the Warden
				i(278451),	-- Crown of Vigilance
				i(278390),	-- Godhunter Grips
				i(278393),	-- Primeval Beast Girdle
				i(278410),	-- Spaulders of the King's Hunt
				i(278502),	-- Stillwind's Bindings
				i(16665),	-- Tome of Tranquilizing Shot
				i(278389),	-- Wildweave Pants
				i(278224),	-- Yjn'raathma, Sword of the Still Wind
			},
		}),
		e(3344, {	-- Ancient of Decay
			creatureID = 250076,
			groups = {
				i(278251),	-- Blightbark Hauberk
				i(278216),	-- Bulwark of Lost Seasons
				i(278497),	-- Cord of Ancient Burden
				i(278270),	-- Decayer's Drape
				i(279486),	-- Dynastic Breastplate
				i(278253),	-- Fallen Grove Sabatons
				i(279485),	-- Gloves of Unbound Thought
				i(278239),	-- Grips of Fading Life
				i(278247),	-- Hood of Twisted Renewal
				i(278511),	-- Kaldorei Resistance Leggings
				i(278248),	-- Leggings of Forgotten Duty
				i(278237),	-- Mask of Festering Madness
				i(278236),	-- Robe of Withered Boughs
				i(278240),	-- Rootbound Girdle
				i(278271),	-- Seed of Unreason
				i(279484),	-- Shawl of the Seventh Vision
				i(278250),	-- Sporebloom Bracers
				i(278238),	-- Thornrot Treads
				i(272403),	-- Valiant's Waistguard
				i(278217),	-- Wyr'raendor, the Rotcleaver
			},
		}),
		e(3345, {	-- Gharalis the Abyssal
			creatureID = 250075,
			groups = {
				i(280206),	-- Abysswalker Greathammer
				i(278435),	-- Bands of the Abyss
				i(279492),	-- Boots of Gentle Rain
				i(278428),	-- Cincture of Possession
				i(278545),	-- Dawnbloom Bracers
				i(278504),	-- Gharalis' Nightmare
				i(278228),	-- Halberd of Regret
				i(278432),	-- Helm of the Empty Vessel
				i(278436),	-- Leggings of Borrowed Flesh
				i(278433),	-- Loop of Lingering Echoes
				i(278439),	-- Monolith Sabatons
				i(278431),	-- Pauldrons of the Hollow God
				i(278430),	-- Rothide Handguards
				i(278438),	-- Soulwake Gauntlets
				i(278434),	-- Specterskin Bracers
				i(279491),	-- Stagspeaker Sash
				i(278442),	-- Sunken Spaulders
				i(278440),	-- Totem of The Undergrove
			},
		}),
		e(3346, {	-- Kathris the Haunted
			creatureID = 250077,
			groups = {
				i(279030),	-- Corrupted Pauldrons of the Harbinger
				i(279029),	-- Corrupted Pauldrons of the Sentinel
				i(279028),	-- Corrupted Pauldrons of the Warden
				i(278474),	-- Legplates of Mourning
				i(278450),	-- Phantomspeaker Mask
				i(278505),	-- Shackles of Lost Sisters
				i(278463),	-- Shriekstep Slippers
				i(278229),	-- Soulrip Staff
				i(278449),	-- Tunic of the Restless
				i(278445),	-- Vambraces of Bound Spirit
				i(278453),	-- Whisperchain Amulet
			},
		}),
		n(COUNCIL_OF_THORNS, {
			crs = {
				250082,	-- Elder Sendariel <Druid of Thorns>
				250083,	-- Lady Starsong <Augur of Thorns>
				250084,	-- Baelin Ashleaf <Naturalist of Thorns>
				250085,	-- Mave Whisperwind <Priestess of Thorns>
				263142,	-- Baelin Ashleaf <Naturalist of Thorns>
				263143,	-- Baelin Ashleaf <Naturalist of Thorns>
			},
			groups = {
				i(278409),	-- Ashleaf Treads
				i(278454),	-- Astralthorn Dagger
				i(278458),	-- Bracers of Natural Order
				i(278446),	-- Cloak of the Verdant Conclave
				i(278459),	-- Direclaw Greaves
				i(278522),	-- Footpads of the Sisterhood
				i(278455),	-- Footwraps of Serenity
				i(278407),	-- Gloves of Flourishing Grace
				i(278392),	-- Grovemender's Cinch
				i(278460),	-- Idol of the Wild Court
				i(278443),	-- Leggings of Ancient Council
				i(278411),	-- Legplates of Predatory Instinct
				i(279488),	-- Nightsaber Leggings
				i(278506),	-- Ring of Root and Star
				i(278456),	-- Rootbinder's Boots
				i(278447),	-- Sacred Glade Talwar
				i(278457),	-- Starsong Circlet
				i(279490),	-- Vanguard Greathelm
			},
		}),
		n(250078, {	-- Nythus the Dreambound
			provider = { "o", 673725 },	-- Dreambound Cache
			groups = {
				i(278395),	-- Band of the Bound Wyrm
				i(278476),	-- Bark of the Scale
				i(278444),	-- Boots of Emerald Lightning
				i(278408),	-- Chaps of Faded Reverie
				i(278405),	-- Despair's End
				i(278394),	-- Drake Root Pauldrons
				i(278507),	-- Dream Prison Shackles
				i(278429),	-- Dreambound Husk
				i(278441),	-- Dreamless Sky Epaulets
				i(278464),	-- Gloves of Bitter Service
				i(278475),	-- Gorget of Remorse
				i(278448),	-- Lucid Slumber Leggings
				i(278461),	-- Secare'alas, Edge of Shattering Skies
				i(278473),	-- Sky-Shorn Bracers
				i(266151),	-- Twisted Bough of the World Tree
				i(278452),	-- Warplate of Burden
			},
		}),
		e(3349, {	-- The Wild King
			creatureID = 250079,	-- Valdrus Blackthorne
			groups = {
				i(280207),	-- Amalgamation Splitter
				i(280212),	-- Band of Fallen Ambition
				i(280211),	-- Bracers of Borrowed Power
				i(280208),	-- Bracers of the Unmade King
				i(280205),	-- Cloak of Wild Majesty
				i(279026),	-- Corrupted Chestguard of the Harbinger
				i(279025),	-- Corrupted Chestguard of the Sentinel
				i(279024),	-- Corrupted Chestguard of the Warden
				i(280213),	-- Darkened Apotheosis Signet
				i(278481),	-- Final Bloom Spaulders
				i(280209),	-- Gloves of Stolen Divinity
				i(278495),	-- King's Covenant
				i(279482),	-- Mantle of Malignant Ascension
				i(278486),	-- Mortal King Legguards
				i(280603),	-- Mossmane Groverunner (MOUNT!)
				i(280210),	-- Ritualforged Breastplate
				i(278477),	-- Sorlandris, Branch of a Thousand Shapes
				i(278478),	-- Temerabor, Greatsword of Reckoning
				i(278488),	-- Thaloruun, Crown of the Wild King
				i(291869),	-- Wild God's Blessing
				i(278487),	-- Wild God's Favor
				i(278427),	-- Worldspine Maul
			},
		}),
		n(ZONE_DROPS, {
			i(279513),	-- Dream's Divide
			i(18260),	-- Formula: Enchant Weapon - Healing Power (RECIPE!)
			i(18259),	-- Formula: Enchant Weapon - Spell Power (RECIPE!)
			i(279299),	-- Formula: Idol of Swiftness (RECIPE!)
			i(279300),	-- Formula: Idol of the Ursine Twins (RECIPE!)
			i(279297),	-- Formula: Libram of Infusion (RECIPE!)
			i(279296),	-- Formula: Steadfast Libram (RECIPE!)
			i(279295),	-- Formula: Torch of Light (RECIPE!)
			i(279298),	-- Formula: Totem of Urgency (RECIPE!)
			i(279517),	-- Frost Giant Belt
			i(279519),	-- Gift of Cenarius (TOY!)
			i(279515),	-- Howling Peak Helm
			i(279518),	-- Nordrassil's Ward
			i(279516),	-- Overgrowth Leggings
			i(279319),	-- Pattern: Cloak of Earth and Sky (RECIPE!)
			i(279303),	-- Pattern: Elderwild Pants (RECIPE!)
			i(279301),	-- Pattern: Elderwild Waistcord (RECIPE!)
			i(279304),	-- Pattern: Eternity Pauldrons (RECIPE!)
			i(279318),	-- Pattern: Fel Cape (RECIPE!)
			i(279320),	-- Pattern: Felblood Soul Bag (RECIPE!)
			i(279316),	-- Pattern: Mana-infused Cord (RECIPE!)
			i(279306),	-- Pattern: Mourning Handguards (RECIPE!)
			i(279302),	-- Pattern: Outlaw's Collar (RECIPE!)
			i(279317),	-- Pattern: Rime-encrusted Boots (RECIPE!)
			i(279315),	-- Pattern: Robes of Fiery Devastation (RECIPE!)
			i(279305),	-- Pattern: Tranquil Wristguards (RECIPE!)
			i(279307),	-- Pattern: Wild Leather Armor Kit (RECIPE!)
			i(279314),	-- Plans: Azerothium Legplates (RECIPE!)
			i(279312),	-- Plans: Depleted Thorium Sabatons (RECIPE!)
			i(18264),	-- Plans: Elemental Sharpening Stone (RECIPE!)
			i(279311),	-- Plans: Evergreen Shield (RECIPE!)
			i(279309),	-- Plans: Forest Defender's Axe (RECIPE!)
			i(279310),	-- Plans: Greenhammer (RECIPE!)
			i(279313),	-- Plans: Heavy Thorium Gauntlets (RECIPE!)
			i(279308),	-- Plans: Ironwood Blade (RECIPE!)
			i(18257),	-- Recipe: Major Rejuvenation Potion (RECIPE!)
			i(18291),	-- Schematic: Force Reactive Disk (RECIPE!)
			i(279322),	-- Schematic: Hyper Deluxe Sniper Rifle Mk XVII (RECIPE!)
			i(279321),	-- Schematic: SAF-T Ultra Precision Scope (RECIPE!)
			i(279514),	-- Springtide Sash
		}),
		--[[
		e(, {	--
			creatureID = ,	--
			groups = {
				--i(),	--
			},
		}),
		]]--
	},
});
