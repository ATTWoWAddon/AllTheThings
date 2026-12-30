-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local AVAILABLE_TO_PURCHASE_AFTER_DEFEATING_EVERY_RARE_AT_DESCRIPTION = createLocalizationString({
	readable = "Available to purchase after defeating every rare at Star Lake Amphitheater",
	constant = "AVAILABLE_TO_PURCHASE_AFTER_DEFEATING_EVERY_RARE_AT_DESCRIPTION",
	export = true,
	text = {
		en = "Available to purchase after defeating every rare at Star Lake Amphitheater",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "击败星湖露天剧场的所有稀有怪物后即可购买。",
		-- TODO: tw = "",
	},
});
local YOU_HAVE_TO_BE_IN_THE_NIGHT_FAE_30760_DESCRIPTION = createLocalizationString({
	readable = "You have to be in the Night Fae covenant to personally summon mobs, but anyone can kill...",
	constant = "YOU_HAVE_TO_BE_IN_THE_NIGHT_FAE_30760_DESCRIPTION",
	export = true,
	text = {
		en = "You have to be in the |cFFA330C9Night Fae|r covenant to personally summon mobs, but anyone can kill and loot the mobs if they are summoned by someone else. Only one mob is summonable per day.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "只有|cFFA330C9法夜|r盟约的成员才能亲自召唤怪物，但由其他人召唤的怪物，所有人都可以击杀并拾取。每天只能召唤一只怪物。",
		-- TODO: tw = "",
	},
});
local REQUIRES_A_MEMBER_OF_THE_NIGHT_FAE_COVENANT_DESCRIPTION = createLocalizationString({
	readable = "Requires a member of the Night Fae Covenant to channel anima to Tirna Scithe. Afterward...",
	constant = "REQUIRES_A_MEMBER_OF_THE_NIGHT_FAE_COVENANT_DESCRIPTION",
	export = true,
	text = {
		en = "Requires a member of the |cFFA330C9Night Fae Covenant|r to channel anima to Tirna Scithe. Afterwards, you can loot the Animaseed Light at the boss to remove its veil.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "必须有一名|cFFA330C9法夜盟约|r的成员向塞兹仙林引导心能。之后，你可以在首领处拾取心能种子之光，以揭开其面纱。",
		-- TODO: tw = "",
	},
});
local REQUIRES_CHANNELING_THE_ANIMA_CONDUCTOR_TO_GLITTERFALL_BASIN_DESCRIPTION = createLocalizationString({
	readable = "Requires channeling the Anima Conductor to Glitterfall Basin. To unlock the chest, run...",
	constant = "REQUIRES_CHANNELING_THE_ANIMA_CONDUCTOR_TO_GLITTERFALL_BASIN_DESCRIPTION",
	export = true,
	text = {
		en = "Requires channeling the Anima Conductor to Glitterfall Basin. To unlock the chest, run over 5 nearby Lunarlight Buds.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要向闪光盆地引导心能导流器。要解锁宝箱，请跑过附近的5个月光花苞。",
		-- TODO: tw = "",
	},
});

local GRATEFUL_CURRENCY = currency(GRATEFUL);
local GLIMMERLIGHT_STAFF = i(179518);
local TWILIGHT_BLOOM = i(182453);
local EVERCHILL_BRAMBLES = i(182452);
local GLIMMERDUSTS_GRAND_DESIGN = i(182451);
local MIKAI_DEATHSCYTHE = i(179534);
local DREAMERS_MENDING = i(182455);
local MURMURS_IN_THE_DARK = i(182454);
local SILKY_SHIMMERMOTH = i(180748, {	-- Silky Shimmermoth (MOUNT!)
	description = AVAILABLE_TO_PURCHASE_AFTER_DEFEATING_EVERY_RARE_AT_DESCRIPTION,
	cost = { { "c", ANIMA, 5000 } },
});
local GREATAXE_OF_UNRELENTING_PURSUIT = i(180154);
local STAR_LAKE_AMPHITHEATER = n(STAR_LAKE_AMPHITHEATER,   {
	description = YOU_HAVE_TO_BE_IN_THE_NIGHT_FAE_30760_DESCRIPTION,
	questID = 61633,
	isDaily = true,
	coord = { 41.5, 44.8, ARDENWEALD },
	icon = 1354190,
	crs = { 171743 },	-- Dapperdew
	groups = {
		n(166135, {	-- Astra, As Azshara <An Infamous Queen>
			questID = 61201,
			isDaily = true,
			groups = {GLIMMERLIGHT_STAFF},
		}),
		n(166145, {	-- Dreamweaver, As N'Zoth <An Eldritch Abomination>
			questID = 61206,
			isDaily = true,
			groups = {TWILIGHT_BLOOM},
		}),
		n(166142, {	-- Glimmerdust, As Jaina <A Magic Ice Princess>
			questID = 61205,
			isDaily = true,
			groups = {EVERCHILL_BRAMBLES},
		}),
		n(166139, {	-- Glimmerdust, As Kil'jaeden <of The Burning Legion>
			questID = 61203,
			isDaily = true,
			groups = {GLIMMERDUSTS_GRAND_DESIGN},
		}),
		n(166138, {	-- Mi'kai, As Argus, the Unmaker <A Corrupted World Soul>
			isDaily = true,
			questID = 61202,
			groups = {MIKAI_DEATHSCYTHE},
		}),
		n(166146, {	-- Niya, As Xavius <Some Kind of Evil Sylvar>
			questID = 61207,
			isDaily = true,
			groups = {DREAMERS_MENDING},
		}),
		n(166140, {	-- Senthii, As Gul'dan <From an Alternate Timeline>
			questID = 61204,
			isDaily = true,
			groups = {MURMURS_IN_THE_DARK},
		}),
		n(163714, {	-- Master Clerk Salorn <Tickets and Patron Rewards>
			coord = { 43.0, 47.0, ARDENWEALD },
			groups = {SILKY_SHIMMERMOTH},	-- (MOUNT!)
		}),
	},
});
local VALFIR = n(168647, {	-- Valfir the Unrelenting
	description = REQUIRES_A_MEMBER_OF_THE_NIGHT_FAE_COVENANT_DESCRIPTION,
	questID = 61632,
	isDaily = true,
	coord = { 30.0, 55.0, ARDENWEALD },
	groups = {
		i(180730),	-- Wild Glimmerfur Prowler (MOUNT!)
		GREATAXE_OF_UNRELENTING_PURSUIT,
		i(182176),	-- Shadowstalker Soul
	},
});

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.SL, bubbleDown({ customCollect = "SL_COV_NFA" }, {
	n(NIGHT_FAE, {
		n(SANCTUM_UPGRADES, {
			icon = 3641394,
			groups = {
				n(ANIMA_CONDUCTOR, {
					icon = 3854013,
					groups = sharedData({ icon = 3854013 }, {
						n(REWARDS, {
							groups = {
								currency(GRATEFUL, {
									customCollect = IGNORED_VALUE,
									description = [[~L.GRATEFUL_OFFERINGS_CAN_BE_COLLECTED_ONCE_YOU_HAVE_DESCRIPTION]],
								}),
							},
						}),
						n(TIER_ONE, {
							n(QUESTS, {
								q(63067, {	-- Root Restoration
									provider = { "n", 165702 },	-- Zayhad, The Builder
									coord = { 39.6, 55.0, THE_ROOTS },
									groups = {
										objective(1, {	-- 0/1 Anima Conductor activated
											provider = { "o", 364974 },	-- Fae Scroll
											coord = { 45.9, 64.7, THE_ROOTS },
										}),
									},
								}),
								q(60723, {	-- The Roots Thirst
									sourceQuests = { 63067 },	-- Root Restoration
									provider = { "n", 167196 },	-- Sesselie
									coord = { 50.1, 63.7, THE_ROOTS },
								}),
							}),
							n(RARES, {
								STAR_LAKE_AMPHITHEATER,
							}),
							n(TREASURES, {
								o(356820, {	-- Large Lunarlight Pod
									description = REQUIRES_CHANNELING_THE_ANIMA_CONDUCTOR_TO_GLITTERFALL_BASIN_DESCRIPTION,
									isDaily = true,
									questID = 61691,
									coord = { 51.7, 32.3, ARDENWEALD },
									groups = {
										n(173005,{	-- Lunarlight Bud
											questID = 61696,
											isDaily = true,
											coords = {
												{ 52.3, 32.4, ARDENWEALD },
												{ 52.5, 33.4, ARDENWEALD },
												{ 52.5, 33.7, ARDENWEALD },
												{ 53.1, 33.0, ARDENWEALD },
											},
										}),
										n(173006,{	-- Lunarlight Bud
											questID = 61695,
											isDaily = true,
											coords = {
												{ 51.8, 32.4, ARDENWEALD },
												{ 51.9, 31.5, ARDENWEALD },
												{ 52.0, 30.9, ARDENWEALD },
												{ 52.3, 31.7, ARDENWEALD },
												{ 52.5, 30.9, ARDENWEALD },
											},
										}),
										n(173008,{	-- Lunarlight Bud
											questID = 61694,
											isDaily = true,
											coords = {
												{ 51.0, 34.4, ARDENWEALD },
												{ 51.4, 33.3, ARDENWEALD },
												{ 51.5, 34.1, ARDENWEALD },
												{ 51.8, 33.8, ARDENWEALD },
											},
										}),
										n(173009,{	-- Lunarlight Bud
											questID = 61693,
											isDaily = true,
											coords = {
												{ 50.0, 33.3, ARDENWEALD },
												{ 50.4, 33.0, ARDENWEALD },
												{ 50.6, 33.6, ARDENWEALD },
												{ 50.9, 33.0, ARDENWEALD },
											},
										}),
										n(173010,{	-- Lunarlight Bud
											questID = 61692,
											isDaily = true,
											coords = {
												{ 49.9, 32.1, ARDENWEALD },
												{ 50.1, 32.3, ARDENWEALD },
												{ 50.2, 31.6, ARDENWEALD },
												{ 50.5, 31.8, ARDENWEALD },
												{ 51.2, 32.5, ARDENWEALD },
											},
										}),
									},
								}),
							}),
						}),
						n(TIER_TWO, {
							n(QUESTS, sharedData({ coord = { 59.7, 52.8, ARDENWEALD }, isDaily = true }, {
								q(62160, {	-- A Bundle of Lilies
									provider = { "n", 173277 },	-- Teendynneetll
									groups = {
										objective(1, {	-- 0/10 Night Lilly
											providers = {
												{ "i", 182659 },	-- Night Lilly
												{ "o", 357582 },	-- Night Lilly
											},
										}),
									},
								}),
								q(62224, {	-- A Thread of Hope
									provider = { "n", 173277 },	-- Teendynneetll
									groups = {
										objective(1, {	-- 0/13 Anima-Infused Silk
											providers = {
												{ "i", 183041 },	-- Anima-Infused Silk
												{ "o", 357729 },	-- Collector
											},
										}),
									},
								}),
								q(62188, {	-- Catch A Star
									provider = { "n", 173277 },	-- Teendynneetll
									groups = {
										objective(1, {	-- 0/13 Glittering Starfly captured
											provider = { "n", 173643 },	-- Glittering Starfly
										}),
									},
								}),
								q(61875, {	-- Doing the Dew
									provider = { "n", 173277 },	-- Teendynneetll
									groups = {
										objective(1, {	-- 0/30 Thistledrop Dew
											providers = {
												{ "i", 182333 },	-- Thistledrop Dew
												{ "o", 357257 },	-- Large Thistledrop
												{ "o", 357256 },	-- Thistledrop Growth
												{ "o", 357255 },	-- Thistledrop Frond
											},
										}),
									},
								}),
								q(61950, {	-- Hunting the Wilds
									provider = { "n", 173282 },	-- Guardian Dazzlewing
									groups = {
										objective(1, {	-- 0/10 Feral Anima
											provider = { "i", 182387 },	-- Feral Anima
											crs = {
												165907,	-- Runestag
												170145,	-- Runestag
												170206,	-- Runestag
												170853,	-- Highland Bull
												170856,	-- Highland Runestag
												172934,	-- Wildbough Runestag
												172943,	-- Wildbough Juvenile
											},
										}),
									},
								}),
								q(61968, {	-- Just Wing It
									provider = { "n", 173282 },	-- Guardian Dazzlewing
									groups = {
										objective(1, {	-- 0/28 Perfect Ardenmoth Wing Scale
											provider = { "i", 182450 },	-- Perfect Ardenmoth Wing Scale
											crs = {
												169742,	-- Vibrant Ardenmoth
												169798,	-- Illusory Ardenmoth
												170730,	-- Withering Ardenmoth
												170769,	-- Withering Ardenmoth
												170859,	-- Silentwing Ardenmoth
												172945,	-- Sunrise Glitterwing
												172979,	-- Honeydew Sporeflutterer
												174713,	-- Twilight Glitterwing
											},
										}),
									},
								}),
								q(62081, {	-- Return Those Animacones!
									provider = { "n", 173282 },	-- Guardian Dazzlewing
									groups = {
										objective(1, {	-- 0/44 Looted Animacone
											provider = { "i", 182619 },	-- Looted Animacone
										}),
									},
								}),
								q(62155, {	-- Runestone Roundup
									provider = { "n", 173282 },	-- Guardian Dazzlewing
									groups = {
										objective(1, {	-- 0/18 Runestone Spike
											provider = { "i", 182647 },	-- Runestone Spike
										}),
									},
								}),
								q(62057, {	-- Those Who Hunger
									provider = { "n", 173282 },	-- Guardian Dazzlewing
									groups = {
										objective(1, {	-- 0/20 Gorm slain
											providers = {
												{ "n", 158364 },	-- Gorm Ravener
												{ "n", 158952 },	-- Gorm Spitter
												{ "n", 159011 },	-- Gloober
												{ "n", 159842 },	-- Gorm Ambusher
												{ "n", 160023 },	-- Gloober
												{ "n", 160076 },	-- Gorm Borer
												{ "n", 160308 },	-- Ravenous Gorm
												{ "n", 160312 },	-- Gormling Burrower
												{ "n", 160854 },	-- Gorm Queen
												{ "n", 163185 },	-- Evolved Battlemite
												{ "n", 163189 },	-- Contaminated Matriarch
												{ "n", 163395 },	-- Rootstinger Drone
											},
										}),
										objective(2, {	-- 0/1 Dustwilt Needler
											provider = { "n", 170847 },	-- Dustwilt  Needler
											coord = { 26.6, 58.8, ARDENWEALD },
										}),
										objective(3, {	-- 0/1 Gorm Egg Tender
											provider = { "n", 171328 },	-- Gorm Egg Tender
											coord = { 50.8, 76.4, ARDENWEALD },
										}),
										objective(4, {	-- 0/1 Ravenous Larva
											provider = { "n", 171369 },	-- Ravenous Larva
											coord = { 51.6, 79.2, ARDENWEALD },
										}),
										objective(5, {	-- 0/1 Thrashspine
											provider = { "n", 172082 },	-- Thrashspine
											coord = { 22.8, 64.6, ARDENWEALD },
										}),
										objective(6, {	-- 0/1 Gormling
											provider = { "n", 173520 },	-- Gormling
											coord = { 65.2, 38.6, ARDENWEALD },
										}),
										objective(7, {	-- 0/1 Gorm Devourer
											provider = { "n", 158945 },	-- Gorm Devourer
										}),
										objective(8, {	-- 0/1 Gorm Hardshell
											provider = { "n", 158954 },	-- Gorm Hardshell
										}),
										objective(9, {	-- 0/1 Gloober
											provider = { "n", 159013 },	-- Gloober
											coord = { 63.2, 30.8, ARDENWEALD },
										}),
										objective(10, {	-- 0/1 Gorm Burrower
											provider = { "n", 159843 },	-- Gorm Burrower
										}),
										objective(11, {	-- 0/1 Gorm Matriarch
											provider = { "n", 160070 },	-- Gorm Matriarch
											coord = { 62.4, 27.6, ARDENWEALD },
										}),
										objective(12, {	-- 0/1 Gorm Matriarch
											provider = { "n", 160143 },	-- Gorm Matriarch
											coord = { 62.2, 33.6, ARDENWEALD },
										}),
										objective(13, {	-- 0/1 Gorm Hulk
											provider = { "n", 160309 },	-- Gorm Hulk
										}),
										objective(14, {	-- 0/1 Gormling Larva
											provider = { "n", 160313 },	-- Gormling Larva
										}),
										objective(15, {	-- 0/1 Usula
											provider = { "n", 160855 },	-- Usula <The Consumer>
										}),
										objective(16, {	-- 0/1 Gorm Secretor
											provider = { "n", 163186 },	-- Gorm Secretor
											coord = { 53.6, 75.8, ARDENWEALD },
										}),
										objective(17, {	-- 0/1 Gorm Rampager
											provider = { "n", 163316 },	-- Gorm Rampager
											coord = { 51.4, 75.2, ARDENWEALD },
										}),
										objective(18, {	-- 0/1 Gorm Encroacher
											provider = { "n", 163433 },	-- Gorm Encroacher
											coord = { 55.0, 70.2, ARDENWEALD },
										}),
										objective(19, {	-- 0/1 Dustwilt Scythehorn
											provider = { "n", 163992 },	-- Dustwilt Scythehorn
											coord = { 20.8, 63.0, ARDENWEALD },
										}),
										objective(20, {	-- 0/1 Darkwarren Bulwark
											provider = { "n", 164037 },	-- Darkwarren Bulwark
											coord = { 55.4, 49.8, ARDENWEALD },
										}),
										objective(21, {	-- 0/1 Bloodraged Spitter
											provider = { "n", 164642 },	-- Bloodraged Spitter
										}),
										objective(22, {	-- 0/1 Feederfly
											provider = { "n", 165224 },	-- Feederfly
											coord = { 72.8, 30.2, ARDENWEALD },
										}),
										objective(23, {	-- 0/1 Egg-Tender Erys
											provider = { "n", 165401 },	-- Egg-Tender Erys
											coord = { 44.6, 24.0, ARDENWEALD },
										}),
										objective(24, {	-- 0/1 Roving Gladechewer
											provider = { "n", 165912 },	-- Roving Gladechewer
											coord = { 65.2, 56.4, ARDENWEALD },
										}),
										objective(25, {	-- 0/1 Rootstinger Warrior
											provider = { "n", 168008 },	-- Rootstinger Warrior
											coord = { 51.0, 72.6, ARDENWEALD },
										}),
										objective(26, {	-- 0/1 Contender Brahn
											provider = { "n", 169042 },	-- Contender Brahn
											coord = { 51.4, 75.4, ARDENWEALD },
										}),
										objective(27, {	-- 0/1 Gormling Borer
											provider = { "n", 170867 },	-- Gormling Borer
										}),
										objective(28, {	-- 0/1 Gorm Egg Tender
											provider = { "n", 171365 },	-- Gorm Egg Tender
										}),
										objective(29, {	-- 0/1 Ravenous Larva
											provider = { "n", 171370 },	-- Ravenous Larva
											coord = { 54.0, 76.4, ARDENWEALD },
										}),
										objective(30, {	-- 0/1 Goregullet
											provider = { "n", 172083 },	-- Goregullet
											coord = { 18.4, 63.4, ARDENWEALD },
										}),
										objective(31, {	-- 0/1 Wayward Gormling
											provider = { "n", 173521 },	-- Wayward Gormling
											coord = { 67.6, 34.6, ARDENWEALD },
										}),
										objective(32, {	-- 0/1 Wild Gormling
											provider = { "n", 158946 },	-- Wild Gormling
											coord = { 67.4, 32.4, ARDENWEALD },
										}),
										objective(33, {	-- 0/1 Docile Gormling
											provider = { "n", 158967 },	-- Docile Gormling
											coord = { 65.6, 38.6, ARDENWEALD },
										}),
										objective(34, {	-- 0/1 Agitated Gorm
											provider = { "n", 159016 },	-- Agitated Gorm
										}),
										objective(35, {	-- 0/1 Glutted Tunnelchewer
											provider = { "n", 159844 },	-- Glutted Tunnelchewer
										}),
										objective(36, {	-- 0/1 Gorm Slicer
											provider = { "n", 160074 },	-- Gorm Slicer
											coord = { 60.0, 31.4, ARDENWEALD },
										}),
										objective(37, {	-- 0/1 Gorm Matriarch
											provider = { "n", 160145 },	-- Gorm Matriarch
										}),
										objective(38, {	-- 0/1 Gnashmaw the Broodqueen
											provider = { "n", 160310 },	-- Gnashmaw the Broodqueen
										}),
										objective(39, {	-- 0/1 Enticed Gorm
											provider = { "n", 160531 },	-- Enticed Gorm
										}),
										objective(40, {	-- 0/1 Deeptunnel Matriarch
											provider = { "n", 160856 },	-- Deeptunnel Matriarch
										}),
										objective(41, {	-- 0/1 Distressed Gormling
											provider = { "n", 163187 },	-- Distressed Gormling
										}),
										objective(42, {	-- 0/1 Rootstinger Warbug
											provider = { "n", 163322 },	-- Rootstinger Warbug
											coord = { 55.4, 69.4, ARDENWEALD },
										}),
										objective(43, {	-- 0/1 Gorm Gluespitter
											provider = { "n", 163468 },	-- Gorm Gluespitter
										}),
										objective(44, {	-- 0/1 Dustwilt Gorger
											provider = { "n", 163994 },	-- Dustwilt Gorger
											coord = { 23.4, 64.0, ARDENWEALD },
										}),
										objective(45, {	-- 0/1 Darkwarren Spitter
											provider = { "n", 164038 },	-- Darkwarren Spitter
											coord = { 55.4, 49.6, ARDENWEALD },
										}),
										objective(46, {	-- 0/1 Tame Gormling
											provider = { "n", 164727 },	-- Tame Gormling
											coord = { 64.6, 19.4, ARDENWEALD },
										}),
										objective(47, {	-- 0/1 Gorm Needler
											provider = { "n", 165225 },	-- Gorm Needler
										}),
										objective(48, {	-- 0/1 Buzzkill
											provider = { "n", 165404 },	-- Buzzkill
											coord = { 50.4, 26.2, ARDENWEALD },
										}),
										objective(49, {	-- 0/1 Darkwarren Ravager
											provider = { "n", 166179 },	-- Darkwarren Ravager
											coord = { 55.8, 48.0, ARDENWEALD },
										}),
										objective(50, {	-- 0/1 Wayward Gormling
											provider = { "n", 168254 },	-- Wayward Gormling
											coord = { 64.0, 42.6, ARDENWEALD },
										}),
										objective(51, {	-- 0/1 Contender Melia
											provider = { "n", 169043 },	-- Contender Melia
											coord = { 52.0, 75.6, ARDENWEALD },
										}),
										objective(52, {	-- 0/1 War-gorm
											provider = { "n", 170933 },	-- War-gorm
											coord = { 27.6, 56.2, ARDENWEALD },
										}),
										objective(53, {	-- 0/1 Gorm Egg Tender
											provider = { "n", 171366 },	-- Gorm Egg Tender
											coord = { 53.2, 78.4, ARDENWEALD },
										}),
										objective(54, {	-- 0/1 Ravenous Larva
											provider = { "n", 171392 },	-- Ravenous Larva
											coord = { 50.8, 76.4, ARDENWEALD },
										}),
										objective(55, {	-- 0/1 Gormling
											provider = { "n", 172175 },	-- Gormling
											coord = { 65.2, 38.6, ARDENWEALD },
										}),
										objective(56, {	-- 0/1 Gormling
											provider = { "n", 173528 },	-- Gormling
											coord = { 67.4, 34.0, ARDENWEALD },
										}),
										objective(57, {	-- 0/1 Gorm Hulk
											provider = { "n", 158948 },	-- Gorm Hulk
											coord = { 60.0, 43.2, ARDENWEALD },
										}),
										objective(58, {	-- 0/1 Gorged Gormling
											provider = { "n", 158981 },	-- Gorged Gormling
										}),
										objective(59, {	-- 0/1 Enthralled Gorm
											provider = { "n", 159693 },	-- Enthralled Gorm
											coord = { 68.8, 35.0, ARDENWEALD },
										}),
										objective(60, {	-- 0/1 Gorm Matriarch
											provider = { "n", 159845 },	-- Gorm Matriarch
											coord = { 62.8, 32.6, ARDENWEALD },
										}),
										objective(61, {	-- 0/1 Gorm Spewer
											provider = { "n", 160075 },	-- Gorm Spewer
											coord = { 63.0, 30.4, ARDENWEALD },
										}),
										objective(62, {	-- 0/1 Gorm Slicer
											provider = { "n", 160307 },	-- Gorm Slicer
										}),
										objective(63, {	-- 0/1 Spitscar the Flesh-Melter
											provider = { "n", 160311 },	-- Spitscar the Flesh-Melter
										}),
										objective(64, {	-- 0/1 Wayward Gormling
											provider = { "n", 160713 },	-- Wayward Gormling
											coord = { 71.8, 34.0, ARDENWEALD },
										}),
										objective(65, {	-- 0/1 Young Matriarch
											provider = { "n", 161971 },	-- Young Matriarch
											coord = { 47.0, 55.0, ARDENWEALD },
										}),
										objective(66, {	-- 0/1 Gormboar
											provider = { "n", 163188 },	-- Gormboar
										}),
										objective(67, {	-- 0/1 Gormbore
											provider = { "n", 163370 },	-- Gormbore
											coord = { 54.0, 76.0, ARDENWEALD },
										}),
										objective(68, {	-- 0/1 Dustwilt Mite
											provider = { "n", 163987 },	-- Dustwilt Mite
											coord = { 22.4, 61.8, ARDENWEALD },
										}),
										objective(69, {	-- 0/1 Darkwarren Matriarch
											provider = { "n", 164033 },	-- Darkwarren Matriarch
											coord = { 54.4, 45.8, ARDENWEALD },
										}),
										objective(70, {	-- 0/1 Chompy
											provider = { "n", 164110 },	-- Chompy
											coord = { 27.6, 56.2, ARDENWEALD },
										}),
										objective(71, {	-- 0/1 Invasive Gormling
											provider = { "n", 164802 },	-- Invasive Gormling
											coord = { 68.8, 22.2, ARDENWEALD },
										}),
										objective(72, {	-- 0/1 Egg-Tender Tiom
											provider = { "n", 165398 },	-- Egg-Tender Tiom
											coord = { 45.6, 25.4, ARDENWEALD },
										}),
										objective(73, {	-- 0/1 Gorm Harrier
											provider = { "n", 165427 },	-- Gorm Harrier
											coord = { 49.0, 26.6, ARDENWEALD },
										}),
										objective(74, {	-- 0/1 Dustwilt Reaper
											provider = { "n", 166499 },	-- Dustwilt Reaper
											coord = { 20.8, 63.0, ARDENWEALD },
										}),
										objective(75, {	-- 0/1 Gormling
											provider = { "n", 168295 },	-- Gormling
											coord = { 63.8, 39.6, ARDENWEALD },
										}),
										objective(76, {	-- 0/1 Putrid Larva
											provider = { "n", 169805 },	-- Putrid Larva
											coord = { 40.2, 32.0, ARDENWEALD },
										}),
										objective(77, {	-- 0/1 Gloober
											provider = { "n", 171148 },	-- Gloober
											coord = { 63.2, 30.8, ARDENWEALD },
										}),
										objective(78, {	-- 0/1 Gorm Egg Tender
											provider = { "n", 171367 },	-- Gorm Egg Tender
											coord = { 51.4, 80.0, ARDENWEALD },
										}),
										objective(79, {	-- 0/1 Angry Egg-Tender
											provider = { "n", 171827 },	-- Angry Egg-Tender
											coord = { 58.0, 29.4, ARDENWEALD },
										}),
										objective(80, {	-- 0/1 Burrowing Gormling
											provider = { "n", 173074 },	-- Burrowing Gormling
											coord = { 61.4, 37.6, ARDENWEALD },
										}),
										objective(81, {	-- 0/1 Izik the Dissolver
											provider = { "n", 173940 },	-- Izik the Dissolver
											coord = { 47.4, 20.6, ARDENWEALD },
										}),
									},
								}),
								q(61985, {	-- Wake the Sleepers
									provider = { "n", 173277 },	-- Teendynneetll
									groups = {
										objective(1, {	-- 0/8 Slumbering Souls woken
											provider = { "n", 173452 },	-- Slumbering Soul
											coord = { 56.4, 53.2, ARDENWEALD },
										}),
									},
								}),
							})),
							n(WORLD_QUESTS, sharedData({ isWorldQuest = true }, {
								q(62068, {	-- Gormling Piper: Crumbled Ridge
									objective(1, {	-- 0/1 Fae Flute acquired
										providers = {
											{ "n", 158969 },	-- Master Sha'lor <Artisan of Tirna Vaal>
											{ "n", 160121 },	-- Master Sha'lor <Artisan of Tirna Vaal>
										},
										coords = {
											{ 64.8, 38.8, ARDENWEALD },
											{ 62.8, 36.2, ARDENWEALD },
										},
									}),
									objective(2, {	-- 0/8 Burrowing Gormlings coaxed and bagged
										provider = { "n", 173561 },	-- Burrowing Gormling
										coord = { 70.8, 37.0, ARDENWEALD },
									}),
									objective(3, {	-- 0/1 Fae Flute
										providers = {
											{ "i", 182611 },	-- Fae Flute
											{ "o", 357519 },	-- Fae Flute
										},
										coord = { 62.8, 35.2, ARDENWEALD },
									}),
								}),
								q(61394, {	-- Gormling Piper: Tranquil Pools
									groups = {
										objective(1, {	-- 0/1 Gormling in a Bag acquired
											provider = { "n", 172175 },	-- Gormling
											coord = { 65.2, 38.6, ARDENWEALD },
										}),
										objective(2, {	-- 0/8 Wayward Gormlings knocked down and bagged
											provider = { "n", 168254 },	-- Wayward Gormling
											coord = { 64.0, 42.6, ARDENWEALD },
										}),
										objective(3, {	-- 0/1 Gormling in a Bag
											provider = { "i", 181284 },	-- Gormling in a Bag
										}),
									},
								}),
								q(61717, {	-- Gormling Piper: Tranquil Pools
									objective(1, {	-- 0/1 Fae Flute acquired
										providers = {
											{ "n", 158969 },	-- Master Sha'lor <Artisan of Tirna Vaal>
											{ "n", 160121 },	-- Master Sha'lor <Artisan of Tirna Vaal>
										},
										coords = {
											{ 64.8, 38.8, ARDENWEALD },
											{ 62.8, 36.2, ARDENWEALD },
										},
									}),
									objective(2, {	-- 0/8 Burrowing Gormlings coaxed and bagged
										provider = { "n", 173074 },	-- Burrowing Gormling
										coord = { 61.4, 37.6, ARDENWEALD },
									}),
									objective(3, {	-- 0/1 Fae Flute
										providers = {
											{ "i", 182189 },	-- Fae Flute
											{ "o", 357148 },	-- Fae Flute
										},
										coord = { 62.8, 35.2, ARDENWEALD },
									}),
								}),
								q(62051, {	-- Gormling Toss: Spirit Glen
									objective(1, {	-- 0/1 Gormling in a Bag acquired
										provider = { "n", 173520 },	-- Gormling
										coord = { 65.2, 38.6, ARDENWEALD },
									}),
									objective(2, {	-- 0/8 Wayward Gormlings knocked down and bagged
										provider = { "n", 173521 },	-- Wayward Gormling
										coord = { 67.6, 34.6, ARDENWEALD },
									}),
									objective(3, {	-- 0/1 Gormling in a Bag
										provider = { "i", 182600 },	-- Gormling in a Bag
									}),
									i(184487),	-- Gormling in a Bag (TOY!)
								}),
							})),
						}),
						n(TIER_THREE, {
							n(RARES, {
								VALFIR,
							}),
						}),
					}),
				}),
			},
		}),
	}),
})));

for _,t in ipairs({STAR_LAKE_AMPHITHEATER, VALFIR,GRATEFUL_CURRENCY,GLIMMERLIGHT_STAFF,TWILIGHT_BLOOM,EVERCHILL_BRAMBLES,GLIMMERDUSTS_GRAND_DESIGN,MIKAI_DEATHSCYTHE,DREAMERS_MENDING,MURMURS_IN_THE_DARK,SILKY_SHIMMERMOTH,GREATAXE_OF_UNRELENTING_PURSUIT}) do
	t.customCollect = nil;
end

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.SL, {
	n(NIGHT_FAE,  bubbleDown({ customCollect = "SL_COV_NFA" }, {
		n(SANCTUM_UPGRADES, {
			n(ANIMA_CONDUCTOR, {
				q(61168),	-- triggered when obtaining trickers moves from conductor lvl 3 enchantments
				q(61169),	-- Night Fae buff from Claw's Edge anima conductor
				q(61158),	-- Night Fae buff from Claw's Edge anima conductor (Ka'rolei)
			}),
		}),
	})),
}));
