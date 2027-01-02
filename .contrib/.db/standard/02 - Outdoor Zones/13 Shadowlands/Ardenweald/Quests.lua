---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local THE_NPC_CAN_BE_FOUND_PATROLLING_BETWEEN_TIRNA_DESCRIPTION = createLocalizationString({
	readable = "The NPC can be found patrolling between Tirna Vaal and the southern end of Glitterfall...",
	constant = "THE_NPC_CAN_BE_FOUND_PATROLLING_BETWEEN_TIRNA_DESCRIPTION",
	export = true,
	text = {
		en = "The NPC can be found patrolling between Tirna Vaal and the southern end of Glitterfall Basin or in the pass between Hibernal Hollow and the Heart of the Forest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "该角色会在提尔纳·瓦尔与闪瀑盆地南端之间巡逻，或出现在凛冬谷与森林之心之间的通道上。",
		-- TODO: tw = "",
	},
});

maproot(SHADOWLANDS, ARDENWEALD, {
	timeline = { ADDED_9_0_2_LAUNCH },
	groups = {
		n(QUESTS, {
			header(HEADERS.Achievement, 14164, {	-- Awaken, Ardenweald
				------ Chapter 1 ------
				q(60338, {	-- Journey to Ardenweald
					sourceQuests = { 61715 },	-- Request of the Highlord
					provider = { "n", 159478 },	-- Tal-Inara
					coord = { 38.8, 69.9, ORIBOS },
					groups = {
						objective(2, {	-- 0/1 Speak to Roh-Avonavi
							provider = { "n", 175131 },	-- Pathscribe Roh-Avonavi <Flight Master>
						}),
					},
				}),
				q(60763, {	-- I Moustache You to Lend a Hand
					sourceQuests = { 60338 },	-- Journey to Ardenweald
					provider = { "n", 168341 },	-- Lady Moonberry
					coord = { 68.2, 18.3, ARDENWEALD },
					groups = {
						objective(3, {	-- 0/1 Speak with Lady Moonberry
							provider = { "n", 169181 },	-- Ready to Follow Moonberry
						}),
						objective(4, {	-- 0/1 Follow Lady Moonberry
							provider = { "n", 168341 },	-- Lady Moonberry <Court of Night>
							coord = { 68.2, 18.4, ARDENWEALD },
						}),
						objective(6, {	-- 0/1 Night Lily
							providers = {
								{ "i", 178747 },	-- Night Lily
								{ "o", 352058 },	-- Night Lily
							},
							coords = {
								{ 67.4, 19.9, ARDENWEALD },
								{ 67.5, 17.1, ARDENWEALD },
								{ 67.5, 18.3, ARDENWEALD },
								{ 68.9, 17.8, ARDENWEALD },
							},
						}),
					},
				}),
				q(60341, {	-- First on the Agenda
					sourceQuests = { 60763 },	-- I Moustache You to Lend a Hand
					provider = { "n", 157788 },	-- Lady Moonberry
					coord = { 65.0, 19.5, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Mothbane the Mighty slain
							provider = { "n", 170889 },	-- Mothbane the Mighty
							coord = { 64.8, 19.8, ARDENWEALD },
						}),
					},
				}),
				q(60778, {	-- Wildseed Rescue
					sourceQuests = { 60341 },	-- First on the Agenda
					provider = { "n", 170175 },	-- Featherlight
					coord = { 65.0, 19.5, ARDENWEALD },
					groups = {
						objective(3, {	-- 0/1 Speak with Featherlight
							provider = { "n", 170324 },	-- Featherlight <Moonberry's Assistant>
							coord = { 67.6, 20.6, ARDENWEALD },
						}),
						objective(4, {	-- 0/100% Nesting Valeshrieker coaxed
							providers = {
								{ "n", 168475 },	-- Nesting Valeshrieker
								{ "n", 168422 },	-- Korenth
							},
							coords = {
								{ 67.6, 20.4, ARDENWEALD },
								{ 67.6, 20.6, ARDENWEALD },
							},
						}),
					},
				}),
				q(60857, {	-- We Can't Save Them All
					sourceQuests = { 60778 },	-- Wildseed Rescue
					provider = { "n", 170324 },	-- Featherlight
					coord = { 67.7, 20.6, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Continue down the road
							provider = { "i", 180436 },	-- List of wildseeds
						}),
					},
				}),
				q(60859, {	-- Souls of the Forest
					sourceQuests = { 60857 },	-- We Can't Save Them All
					provider = { "n", 170537 },	-- Te'zan
					coord = { 67.8, 24.1, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Find Wagonmaster Derawyn
							provider = { "n", 168595 },	-- Wagonmaster Derawyn
							coord = { 65.6, 28.0, ARDENWEALD },
						}),
						objective(3, {	-- 0/1 Choofa rescued
							provider = { "n", 159740 },	-- Choofa
							coord = { 64.6, 28.4, ARDENWEALD },
						}),
						i(175654),	-- Dreamthorn Sabatons
						i(175652),	-- Grove Warden's Warboots
						i(175653),	-- Spirit Tender's Slippers
						i(175655),	-- Starshroud Boots
					},
				}),
				q(57787, {	-- Keep to the Path
					sourceQuests = { 60859 },	-- Souls of the Forest
					provider = { "n", 170533 },	-- Featherlight
					coord = { 65.6, 27.9, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Continue further down the road
							provider = { "n", 170590 },	-- Continue Down Road to Upset Sylvar
						}),
						objective(3, {	-- 0/1 Sick elder checked
							provider = { "n", 169325 },	-- Sick Elder Checked
						}),
						objective(4, {	-- 0/1 "Granny" slain
							provider = { "n", 169331 },	-- "Granny"
							coord = { 67.6, 29.0, ARDENWEALD },
						}),
						objective(5, {	-- 0/1 Nelwyn confronted
							provider = { "n", 169328 },	-- Nelwyn
							coord = { 65.2, 30.8, ARDENWEALD },
						}),
						objective(6, {	-- 0/3 Mire Trickster slain
							providers = {
								{ "n", 169327 },	-- Mire Trickster
								{ "n", 169380 },	-- Mire Trickster
								{ "n", 169381 },	-- Mire Trickster
							},
							coord = { 67.6, 29.0, ARDENWEALD },
						}),
						objective(9, {	-- 0/1 Speak with Lady Moonberry
							provider = { "n", 169031 },	-- Lady Moonberry <Court of Night>
							coord = { 63.6, 36.2, ARDENWEALD },
						}),
					},
				}),
				------ Chapter 2 ------
				q(57816, {	-- Dreamweaver
					sourceQuests = { 57787 },	-- Keep to the Path
					provider = { "n", 158487 },	-- Droman Tashmur
					coord = { 63.4, 36.2, ARDENWEALD },
				}),
				q(60567, {	-- Shooing Wildlife
					sourceQuests = { 57816 },	-- Dreamweaver
					provider = { "n", 169116 },	-- Dreamweaver
					coord = { 64.2, 41.2, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/8 Anima-starved wildlife slain
							providers = {
								{ "n", 169050 },	-- Anima-Starved Shrieker
								{ "n", 169051 },	-- Anima-Starved Patriarch
								{ "n", 169052 },	-- Anima-Starved Matriarch
							},
							coords = {
								{ 64.0, 43.0, ARDENWEALD },
								{ 65.0, 44.2, ARDENWEALD },
							},
						}),
					},
				}),
				q(60563, {	-- Tending to Wildseeds
					sourceQuests = { 57816 },	-- Dreamweaver
					provider = { "n", 169116 },	-- Dreamweaver
					coord = { 64.2, 41.2, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Basket of animacones taken
							provider = { "o", 352628 },	-- Animacone Basket
							coord = { 64.2, 41.4, ARDENWEALD },
						}),
						objective(2, {	-- 0/4 Wildseeds imbued with anima
							provider = { "o", 352697 },	-- Wildseed
							coord = { 63.4, 41.4, ARDENWEALD },
						}),
						objective(3, {	-- 0/1 Dreamweaver slain
							provider = { "n", 169120 },	-- Dreamweaver
						}),
						objective(4, {	-- 0/1 Animacone
							provider = { "i", 179389 },	-- Animacone
						}),
					},
				}),
				q(60575, {	-- Belly Full of Fae
					sourceQuests = {
						60567,	-- Shooing Wildlife
						60563,	-- Tending to Wildseeds
					},
					provider = { "n", 169202 },	-- Dreamweaver
					coord = { 61.4, 40.9, ARDENWEALD },
					qi = 179921,	-- Hydra Gutter (PQI!)
					groups = {
						objective(1, {	-- 0/16 Wildseed Tenders freed from Hydras
							provider = { "n", 169209 },	-- Wildseed Tender
						}),
						i(175673),	-- Dreamthorn Chain
						i(175671),	-- Grove Warden's Girdle
						i(175672),	-- Spirit Tender's Cord
						i(175674),	-- Starshroud Belt
					},
				}),
				q(60577, {	-- Hungry for Animacones
					sourceQuests = {
						60567,	-- Shooing Wildlife
						60563,	-- Tending to Wildseeds
					},
					provider = { "n", 169202 },	-- Dreamweaver
					coord = { 61.4, 40.9, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/25 Animacone
							provider = { "i", 179922 },	-- Animacone
							coord = { 61.4, 38.4, ARDENWEALD },
							cr = 169205,	-- Gobbling Blossom
						}),
					},
				}),
				q(60594, {	-- One Special Spirit
					sourceQuests = {
						60575,	-- Belly Full of Fae
						60577,	-- Hungry for Animacones
					},
					provider = { "n", 169217 },	-- Dreamweaver
					coord = { 62.1, 36.4, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Speak with Dreamweaver at the young wildseed
							provider = { "n", 169278 },	-- Dreamweaver
							coord = { 62.2, 36.4, ARDENWEALD },
						}),
						objective(3, {	-- 0/1 Infused Animacones
							provider = { "i", 179978 },	-- Infused Animacones
						}),
						objective(4, {	-- 0/1 Infused Animacones
							provider = { "i", 179983 },	-- Infused Animacones
						}),
					},
				}),
				q(57947, {	-- Spirits of the Glen
					sourceQuests = { 57787 },	-- Keep to the Path
					provider = { "n", 158487 },	-- Droman Tashmur
					coord = { 63.4, 36.2, ARDENWEALD },
				}),
				q(57948, {	-- Nothing Left to Give
					sourceQuests = { 57947 },	-- Spirits of the Glen
					provider = { "n", 159638 },	-- Choofa
					coord = { 67.1, 32.1, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Slanknen restored
							provider = { "n", 159642 },	-- Slanknen
							coord = { 68.6, 33.2, ARDENWEALD },
						}),
						objective(2, {	-- 0/1 Rury restored
							provider = { "n", 159643 },	-- Rury
							coord = { 66.8, 34.2, ARDENWEALD },
						}),
						objective(3, {	-- 0/1 Awool restored
							provider = { "n", 159644 },	-- Awool
							coord = { 67.8, 36.4, ARDENWEALD },
						}),
					},
				}),
				q(57949, {	-- They Need to Calm Down
					sourceQuests = { 57947 },	-- Spirits of the Glen
					provider = { "n", 159638 },	-- Choofa
					coord = { 97.1, 32.1, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/8 Stolen Anima reclaimed
							provider = { "i", 176445 },	-- Soulweb
						}),
						objective(2, {	-- 0/1 Boggart slain
							provider = { "n", 166071 },	-- Boggart
							coord = { 67.8, 34.6, ARDENWEALD },
						}),
					},
				}),
				q(57950, {	-- Mizik the Haughty
					sourceQuests = {
						57948,	-- Nothing Left to Give
						57949,	-- They Need to Calm Down
					},
					provider = { "n", 159639 },	-- Choofa
					groups = {
						objective(1, {	-- 0/1 Mizik the Haughty slain
							provider = { "n", 165388 },	-- Mizik the Haughty
							coord = { 68.8, 35.0, ARDENWEALD },
						}),
					},
				}),
				q(57951, {	-- Souls Come Home
					sourceQuests = { 57950 },	-- Mizik the Haughty
					provider = { "n", 159639 },	-- Choofa
					coord = { 67.1, 32.1, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Dreamcatcher Anima
							provider = { "i", 173292 },	-- Dreamcatcher Anima
						}),
						i(175659),	-- Dreamthorn Handguards
						i(175657),	-- Grove Warden's Gauntlets
						i(175658),	-- Spirit Tender's Handwraps
						i(175656),	-- Starshroud Gloves
					},
				}),
				------ Chapter 3 ------
				q(60600, {	-- Preparing for the Winter Queen
					sourceQuests = {
						60594,	-- One Special Spirit
						57951,	-- Souls Come Home
					},
					provider = { "n", 169031 },	-- Lady Moonberry
					coord = { 63.5, 36.2, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Received Ardenweald's essence from Lady Moonberry
							provider = { "n", 169031 },	-- Lady Moonberry <Court of Night>
							coord = { 63.6, 36.2, ARDENWEALD },
						}),
					},
				}),
				q(60624, {	-- Ride to Heartwood Grove
					sourceQuests = { 60600 },	-- Preparing for the Winter Queen
					provider = { "n", 158487 },	-- Droman Tashmur
					coord = { 63.5, 36.2, ARDENWEALD },
				}),
				q(60639, {	-- Heart of the Grove
					sourceQuests = { 60624 },	-- Ride to Heartwood Grove
					provider = { "n", 169686 },	-- Niya
					coord = { 66.9, 26.5, ARDENWEALD },
				}),
				q(60638, {	-- Recovering Wildseeds
					sourceQuests = { 60624 },	-- Ride to Heartwood Grove
					provider = { "n", 169686 },	-- Niya
					coord = { 66.9, 26.5, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/6 Drained Wildseed
							providers = {
								{ "i", 180126 },	-- Drained Wildseed
								{ "o", 353152 },	-- Drained Wildseed
							},
							coords = {
								{ 67.2, 27.3, ARDENWEALD },
								{ 67.4, 26.0, ARDENWEALD },
								{ 68.5, 26.5, ARDENWEALD },
								{ 68.9, 28.8, ARDENWEALD },
							},
						}),
					},
				}),
				q(60637, {	-- The End of Former Friends
					sourceQuests = { 60624 },	-- Ride to Heartwood Grove
					provider = { "n", 169686 },	-- Niya
					coord = { 66.9, 26.5, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/8 Possessed slain
							providers = {
								{ "n", 157883 },	-- Possessed Sylvar
								{ "n", 157885 },	-- Possessed Vorkai
							},
							coords = {
								{ 68.0, 25.2, ARDENWEALD },
								{ 67.4, 26.6, ARDENWEALD },
							},
						}),
					},
				}),
				q(60647, {	-- Recovering the Animacones
					sourceQuests = {
						60639,	-- Heart of the Grove
						60638,	-- Recovering Wildseeds
						60637,	-- The End of Former Friends
					},
					qgs = {
						169748,	-- Niya (pre-pickup)
						169868,	-- Niya	(post-pickup)
					},
					coord = { 68.4, 24.5, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/25 Animacone
							provider = { "i", 180172 },	-- Animacone
							crs = {
								169803,	-- Turned Fae
								169812,	-- Turned Sentinel
							},
						}),
					},
				}),
				q(60648, {	-- Survivors of Heartwood Grove
					sourceQuests = {
						60639,	-- Heart of the Grove
						60638,	-- Recovering Wildseeds
						60637,	-- The End of Former Friends
					},
					qgs = {
						169748,	-- Niya (pre-pickup)
						169868,	-- Niya	(post-pickup)
					},
					coord = { 68.4, 24.5, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Warden Casad rescued
							provider = { "n", 169802 },	-- Warden Casad <Queen's Conservatory>
							coord = { 69.6, 24.4, ARDENWEALD },
						}),
						objective(2, {	-- 0/1 Te'zan rescued
							provider = { "n", 169824 },	-- Te'zan
							coord = { 68.8, 22.2, ARDENWEALD },
						}),
						objective(3, {	-- 0/1 Wagonmaster Derawyn rescued
							provider = { "n", 169817 },	-- Wagonmaster Derawyn
							coord = { 67.4, 23.2, ARDENWEALD },
						}),
					},
				}),
				q(60671, {	-- The Sacrifices We Must Make
					sourceQuests = {
						60647,	-- Recovering the Animacones
						60648,	-- Survivors of Heartwood Grove
					},
					provider = { "n", 169868 },	-- Niya
					groups = {
						objective(1, {	-- 0/1 Wagonmaster Derawyn saved
							provider = { "n", 169938 },	-- Wagonmaster Derawyn
							coord = { 67.4, 23.2, ARDENWEALD },
						}),
					},
				}),
				q(60709, {	-- Recovering the Heart
					sourceQuests = { 60671 },	-- The Sacrifices We Must Make
					provider = { "n", 169956 },	-- Warden Casad
					coord = { 66.2, 23.8, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Speak with Te'zan
							provider = { "n", 169957 },	-- Te'zan
							coord = { 66.2, 23.8, ARDENWEALD },
						}),
					},
				}),
				q(60724, {	-- Heartless
					sourceQuests = { 60709 },	-- Recovering the Heart
					provider = { "n", 170012 },	-- Niya
					coord = { 65.3, 26.6, ARDENWEALD },
					groups = {
						i(175650),	-- Dreamthorn Chainmail
						i(175649),	-- Grove Warden's Breastplate
						i(175648),	-- Spirit Tender's Robe
						i(175651),	-- Starshroud Vest
					},
				}),
				q(60519, {	-- Audience with the Winter Queen
					sourceQuests = { 60724 },	-- Heartless
					provider = { "n", 158487 },	-- Droman Tashmur
					coord = { 63.4, 36.0, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Speak to Lady Moonberry
							provider = { "n", 169031 },	-- Lady Moonberry <Court of Night>
							coord = { 63.6, 36.2, ARDENWEALD },
						}),
					},
				}),
				------ Chapter 4 ------
				q(60521, {	-- Call of the Hunt
					sourceQuests = { 60519 },	-- Audience with the Winter Queen
					provider = { "n", 169031 },	-- Lady Moonberry
					coord = { 63.5, 36.2, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Hunt-Captain Korayn slain
							provider = { "n", 169584 },	-- Hunt-Captain Korayn <The Wild Hunt>
							coord = { 51.2, 34.0, ARDENWEALD },
						}),
					},
				}),
				q(60629, {	-- Extreme Recycling
					sourceQuests = { 60521 },	-- Call of the Hunt
					provider = { "n", 169584 },	-- Hunt-Captain Korayn
					coord = { 51.3, 34.0, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/10 Fae Weapon
							provider = { "i", 180061 },	-- Fae Weapon
							crs = {
								169629,	-- Blighted Creeper
								169631,	-- Blighted Darkcaster
							},
						}),
					},
				}),
				q(60628, {	-- The Missing Hunters
					sourceQuests = { 60521 },	-- Call of the Hunt
					provider = { "n", 169584 },	-- Hunt-Captain Korayn
					coord = { 51.3, 34.0, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Jynkla found
							provider = { "n", 169642 },	-- Jynkla <The Wild Hunt>
							coord = { 55.4, 31.4, ARDENWEALD },
						}),
						objective(3, {	-- 0/1 Rondar found
							provider = { "n", 169647 },	-- Rondar <The Wild Hunt>
							coord = { 53.6, 32.6, ARDENWEALD },
						}),
						objective(4, {	-- 0/1 Ara'lon found
							provider = { "n", 169649 },	-- Ara'lon <The Wild Hunt>
							coord = { 54.8, 36.4, ARDENWEALD },
						}),
					},
				}),
				q(60631, {	-- Big Problem, Little Vorkai
					sourceQuests = {
						60629,	-- Extreme Recycling
						60628,	-- The Missing Hunters
					},
					provider = { "n", 169584 },	-- Hunt-Captain Korayn
					coord = { 51.3, 34.0, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/100% Blighted slain
							providers = {
								{ "n", 169630 },	-- Blighted Brute
								{ "n", 169848 },	-- Blighted Lurker
							},
							coords = {
								{ 50.8, 37.2, ARDENWEALD },
								{ 52.6, 37.0, ARDENWEALD },
							},
						}),
					},
				}),
				q(60630, {	-- Totem Eclipse
					sourceQuests = {
						60629,	-- Extreme Recycling
						60628,	-- The Missing Hunters
					},
					provider = { "n", 169584 },	-- Hunt-Captain Korayn
					coord = { 51.3, 34.0, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/4 Foul Totems destroyed
							providers = {
								{ "n", 169791 },	-- Foul Totem
								{ "n", 169811 },	-- Foul Totem
								{ "n", 169808 },	-- Foul Totem
								{ "n", 169810 },	-- Foul Totem
							},
							coords = {
								{ 52.4, 35.4, ARDENWEALD },
								{ 50.6, 37.4, ARDENWEALD },
								{ 54.8, 38.6, ARDENWEALD },
								{ 52.6, 37.2, ARDENWEALD },
							},
						}),
						objective(2, {	-- 0/1 Totem 01
							provider = { "n", 169791 },	-- Foul Totem
							coord = { 52.4, 35.4, ARDENWEALD },
						}),
						objective(3, {	-- 0/1 Totem 02
							provider = { "n", 169808 },	-- Foul Totem
							coord = { 54.8, 38.6, ARDENWEALD },
						}),
						objective(4, {	-- 0/1 Totem 03
							provider = { "n", 169810 },	-- Foul Totem
							coord = { 52.6, 37.2, ARDENWEALD },
						}),
						objective(5, {	-- 0/1 Totem 04
							provider = { "n", 169811 },	-- Foul Totem
							coord = { 50.6, 37.4, ARDENWEALD },
						}),
					},
				}),
				q(60632, {	-- I Know Your Face
					sourceQuests = {
						60631,	-- Big Problem, Little Vorkai
						60630,	-- Totem Eclipse
					},
					provider = { "n", 169772 },	-- Hunt-Captain Korayn
					groups = {
						objective(1, {	-- 0/1 Lorkron the Hunter slain
							provider = { "n", 169890 },	-- Lorkron the Hunter
							coord = { 48.6, 37.0, ARDENWEALD },
						}),
						objective(2, {	-- 0/1 Speak to Korayn
							provider = { "n", 170121 },	-- Hunt-Captain Korayn <The Wild Hunt>
							coord = { 49.0, 35.6, ARDENWEALD },
						}),
						i(175670),	-- Dreamthorn Spaulders
						i(175668),	-- Grove Warden's Shoulderplates
						i(175669),	-- Spirit Tender's Mantle
						i(175667),	-- Starshroud Shoulderpads
					},
				}),
				q(60522, {	-- Return to Tirna Vaal
					sourceQuests = { 60632 },	-- I Know Your Face
					provider = { "n", 169935 },	-- Ara'lon
					coord = { 51.3, 34.0, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Return to Tirna Vaal
							provider = { "i", 180207 },	-- Spirit Cradle
						}),
					},
				}),
				q(60520, {	-- Nightmares Manifest
					sourceQuests = { 60522 },	-- Return to Tirna Vaal
					provider = { "n", 169142 },	-- Dreamweaver
					coord = { 65.2, 36.6, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/100% Nightmares confronted
							providers = {
								{ "n", 165460 },	-- Unleashed Nightmare
								{ "n", 165461 },	-- Unleashed Nightmare
								{ "n", 165462 },	-- Unleashed Nightmare
							},
							coords = {
								{ 63.6, 36.2, ARDENWEALD },
								{ 64.2, 36.4, ARDENWEALD },
								{ 64.0, 36.8, ARDENWEALD },
							},
						}),
						objective(2, {	-- 0/1 Wildseed soothed
							provider = { "n", 169144 },	-- Distressed Wildseed
						}),
					},
				}),
				------ Chapter 5 ------
				q(60738, {	-- The Way to Hibernal Hollow
					sourceQuests = { 60520 },	-- Nightmares Manifest
					provider = { "n", 169142 },	-- Dreamweaver
					coord = { 65.2, 36.6, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Niya recruited
							provider = { "n", 170143 },	-- Niya
							coord = { 62.8, 36.6, ARDENWEALD },
						}),
					},
				}),
				q(60764, {	-- Soothing Song
					sourceQuests = { 60738 },	-- The Way to Hibernal Hollow
					provider = { "n", 170172 },	-- Dreamweaver
					coord = { 64.5, 39.0, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Speak with Dreamweaver
							provider = { "n", 170172 },	-- Dreamweaver
							coord = { 64.6, 39.0, ARDENWEALD },
						}),
					},
				}),
				q(60839, {	-- Remnants of the Wild Hunt
					sourceQuests = { 60764 },	-- Soothing Song
					provider = { "n", 170290 },	-- Ara'lon
					coord = { 62.3, 45.5, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/5 Wounded Defender rescued
							provider = { "n", 170458 },	-- Wounded Defender <The Wild Hunt>
							coord = { 63.4, 46.8, ARDENWEALD },
						}),
					},
				}),
				q(60856, {	-- Toppling the Brute
					sourceQuests = { 60839 },	-- Remnants of the Wild Hunt
					provider = { "n", 170485 },	-- Ara'lon
					coord = { 64.2, 49.9, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Blighted Beast slain
							provider = { "n", 170087 },	-- Blighted Beast
							coord = { 66.2, 49.4, ARDENWEALD },
						}),
						i(175986, {	-- Grove Defender's Maul
							filterID = TWO_HANDED_MACES,	-- Blizzard..
						}),
						i(175985),	-- Grove Defender's Pummeler
						i(175987),	-- Grove Defender's Spear
						i(175989),	-- Grove Defender's Sword
						i(175983),	-- Heartwood Bow
						i(175984),	-- Heartwood Dagger
						i(175992),	-- Heartwood Warglaive
						i(178029),	-- Meadow Guardian's Focus
						i(175990),	-- Meadow Guardian's Shield
						i(175988),	-- Meadow Guardian's Staff
					},
				}),
				q(60881, {	-- Ride of the Wild Hunt
					sourceQuests = { 60856 },	-- Toppling the Brute
					provider = { "n", 170485 },	-- Ara'lon
					coord = { 64.2, 49.9, ARDENWEALD },
				}),
				q(60901, {	-- Passage to Hibernal Hollow
					sourceQuests = { 60881 },	-- Ride of the Wild Hunt
					provider = { "n", 170290 },	-- Ara'lon
					coord = { 62.3, 45.5, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Traveled with Ara'lon
							provider = { "n", 170290 },	-- Ara'lon <The Wild Hunt>
							coord = { 62.4, 45.4, ARDENWEALD },
						}),
					},
				}),
				q(60905, {	-- Infusing the Wildseed
					sourceQuests = { 60901 },	-- Passage to Hibernal Hollow
					provider = { "n", 160894 },	-- Droman Aliothe
					coord = { 60.0, 53.9, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Anima recovered from Proglo while in soulshape
							provider = { "n", 170709 },	-- Proglo
							coord = { 60.0, 54.0, ARDENWEALD },
						}),
						objective(2, {	-- 0/1 Speak with Dreamweaver to perform ritual
							provider = { "n", 160962 },	-- Dreamweaver
							coord = { 60.0, 53.0, ARDENWEALD },
						}),
					},
				}),
				------ Chapter 6 ------
				q(58473, {	-- Echoes of Tirna Noch
					sourceQuests = { 60905 },	-- Infusing the Wildseed
					provider = { "n", 160963 },	-- Ara'lon
					coord = { 60.1, 52.8, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Listen to Ara'lon's tale
							provider = { "n", 160963 },	-- Ara'lon <The Wild Hunt>
							coord = { 60.0, 52.8, ARDENWEALD },
						}),
					},
				}),
				q(58483, {	-- Mementos
					sourceQuests = { 58473 },	-- Echoes of Tirna Noch
					qgs = {
						161379,	-- Niya
						161447,	-- Niya
					},
					coord = { 68.4, 57.4, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/10 Stolen Memento
							provider = { "i", 174219 },	-- Stolen Memento
							crs = {
								161455,	-- Drust Dreadweaver
								161456,	-- Masked Soulsplitter
								166111,	-- Blighted Fadeblade
							},
						}),
					},
				}),
				q(58480, {	-- Read the Roots
					sourceQuests = { 58473 },	-- Echoes of Tirna Noch
					qgs = {
						161378,	-- Ara'lon
						161446,	-- Ara'lon
					},
					coord = { 68.4, 57.4, ARDENWEALD },
					groups = {
						objective(4, {	-- 0/3 Soulwebs Investigated
							providers = {
								{ "n", 161477 },	-- Depleted Soulweb
								{ "n", 161478 },	-- Depleted Soulweb
								{ "n", 161479 },	-- Depleted Soulweb
							},
							coords = {
								{ 69.0, 53.0, ARDENWEALD },
								{ 70.8, 57.0, ARDENWEALD },
								{ 70.4, 53.4, ARDENWEALD },
							},
						}),
					},
				}),
				q(58484, {	-- Take What You Can
					sourceQuests = { 58473 },	-- Echoes of Tirna Noch
					qgs = {
						161378,	-- Ara'lon
						161446,	-- Ara'lon
					},
					coord = { 68.4, 57.4, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/40 Plundered Anima
							providers = {
								{ "i", 180287 },	-- Plundered Anima
								{ "o", 353680 },	-- Fae Basket
								{ "o", 353765 },	-- Fae Basket
								{ "o", 353751 },	-- Fae Basket
								{ "o", 353763 },	-- Fae Basket
							},
							coords = {
								{ 68.3, 56.4, ARDENWEALD },
								{ 69.3, 53.2, ARDENWEALD },
								{ 69.4, 55.2, ARDENWEALD },
								{ 70.0, 54.2, ARDENWEALD },
								{ 70.4, 57.0, ARDENWEALD },
								{ 70.5, 52.8, ARDENWEALD },
								{ 70.9, 55.8, ARDENWEALD },
								{ 71.0, 54.2, ARDENWEALD },
								{ 72.0, 56.2, ARDENWEALD },
							},
						}),
					},
				}),
				q(58486, {	-- He's Drust in the Way
					sourceQuests = {
						58483,	-- Mementos
						58480,	-- Read the Roots
						58484,	-- Take What You Can
					},
					provider = { "n", 161446 },	-- Ara'lon
					groups = {
						objective(1, {	-- 0/1 Vroth, Bulwark of Thros slain
							provider = { "n", 161484 },	-- Vroth <Bulwark of Thros>
							coord = { 70.4, 53.6, ARDENWEALD },
						}),
					},
				}),
				q(58488, {	-- Go for the Heart
					sourceQuests = { 58486 },	-- He's Drust in the Way
					provider = { "n", 161492 },	-- Ara'lon
					coord = { 71.4, 54.5, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Barrier Destroyed
							provider = { "n", 166222 },	-- Barrier
							coord = { 71.6, 54.6, ARDENWEALD },
						}),
						objective(2, {	-- 0/1 Heart of Tirna Noch
							providers = {
								{ "i", 174269 },	-- Heart of Tirna Noch
								{ "o", 340028 },	-- Heart of Tirna Noch
							},
							coord = { 71.7, 54.7, ARDENWEALD },
						}),
					},
				}),
				q(58524, {	-- Sparkles Rain from Above
					sourceQuests = { 58488 },	-- Go for the Heart
					provider = { "n", 161494 },	-- Lady Moonberry
					coord = { 71.5, 54.6, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Speak with Lady Moonberry
							provider = { "n", 161494 },	-- Lady Moonberry <Court of Night>
							coord = { 71.4, 54.6, ARDENWEALD },
						}),
						objective(2, {	-- 0/50 Invaders slain
							providers = {
								{ "n", 161579 },	-- Invading Soulsplitter
								{ "n", 161580 },	-- Invading Fadeblade
							},
							coords = {
								{ 71.2, 54.4, ARDENWEALD },
								{ 69.4, 53.4, ARDENWEALD },
							},
						}),
						i(175767),	-- Glitterwing Greatcloak
					},
				}),
				------ Chapter 7 ------
				q(58592, {	-- Caring for the Caretakers
					sourceQuests = { 60572 },	-- For the Sake of Spirit
					provider = { "n", 160962 },	-- Dreamweaver
					coord = { 60.0, 52.9, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/8 Trapped Spirit Tenders freed
							providers = {
								{ "n", 162577 },	-- Trapped Spirit Tender
								{ "n", 162578 },	-- Trapped Spirit Tender
							},
							coords = {
								{ 61.8, 50.2, ARDENWEALD },
								{ 59.4, 49.4, ARDENWEALD },
							},
						}),
					},
				}),
				q(58591, {	-- Despoilers
					sourceQuests = { 58524 },	-- Sparkles Rain from Above
					provider = { "n", 160894 },	-- Droman Aliothe
					coord = { 60.0, 53.9, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/12 Witherscorn or Blighted slain
							providers = {
								{ "n", 169227 },	-- Blighted Invader
								{ "n", 169229 },	-- Witherscorn Defiler
								{ "n", 170737 },	-- Blighted Subduer
								{ "n", 170739 },	-- Witherscorn Vanguard
								{ "n", 169175 },	-- Skell the Despoiler
							},
						}),
					},
				}),
				q(60572, {	-- For the Sake of Spirit
					sourceQuests = { 58524 },	-- Sparkles Rain from Above
					provider = { "n", 160894 },	-- Droman Aliothe
					coord = { 60.0, 53.9, ARDENWEALD },
				}),
				q(58589, {	-- The Restless Dreamer
					sourceQuests = { 60572 },	-- For the Sake of Spirit
					provider = { "n", 160962 },	-- Dreamweaver
					coord = { 60.0, 52.9, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 South Dreamshrine attuned
							provider = { "o", 352747 },	-- Unattuned Dreamshrine
							coord = { 61.1, 56.5, ARDENWEALD },
						}),
						objective(2, {	-- 0/1 North Dreamshrine attuned
							provider = { "o", 352744 },	-- Unattuned Dreamshrine
							coord = { 57.9, 49.9, ARDENWEALD },
						}),
						objective(3, {	-- 0/1 Heart Bound to Dreamer's Wildseed
							provider = { "o", 340422 },	-- Dreamer's Wildseed
							coord = { 60.1, 53.0, ARDENWEALD },
						}),
					},
				}),
				q(58590, {	-- Visions of the Dreamer: Origins
					sourceQuests = {
						58592,	-- Caring for the Caretakers
						58591,	-- Despoilers
						58589,	-- The Restless Dreamer
					},
					provider = { "n", 160962 },	-- Dreamweaver
					coord = { 60.0, 52.9, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Enter the spirit's dream
							providers = {
								{ "n", 161778 },	-- Dreamer's Vision
								{ "n", 161823 },	-- Dreamer's Vision
							},
							coords = {
								{ 57.8, 50.0, ARDENWEALD },
								{ 61.2, 56.6, ARDENWEALD },
							},
						}),
						objective(2, {	-- 0/10 Nightmares slain
							providers = {
								{ "n", 161790 },	-- The Unknown
								{ "n", 161799 },	-- Weakness
								{ "n", 161802 },	-- Azeroth's Demise
								{ "n", 162390 },	-- Not-Friend
								{ "n", 161797 },	-- Failure
								{ "n", 161800 },	-- Corruption
								{ "n", 161806 },	-- Extinction
								{ "n", 161798 },	-- Desertion
								{ "n", 161801 },	-- Uselessness
								{ "n", 161824 },	-- Not-Friend
							},
						}),
						objective(3, {	-- 0/6 Abandoned Whelps comforted
							provider = { "n", 161788 },	-- Abandoned Whelp
							coord = { 61.8, 51.0, ARDENWEALD },
						}),
					},
				}),
				q(60578, {	-- Visions of the Dreamer: The Betrayal
					sourceQuests = {
						58592,	-- Caring for the Caretakers
						58591,	-- Despoilers
						58589,	-- The Restless Dreamer
					},
					provider = { "n", 160962 },	-- Dreamweaver
					coord = { 60.0, 52.9, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Enter the spirit's dream
							providers = {
								{ "n", 161778 },	-- Dreamer's Vision
								{ "n", 161823 },	-- Dreamer's Vision
							},
							coords = {
								{ 57.8, 50.0, ARDENWEALD },
								{ 61.2, 56.6, ARDENWEALD },
							},
						}),
						objective(2, {	-- 0/1 Worldbreaker defeated
							provider = { "n", 161780 },	-- Worldbreaker
							coord = { 58.6, 49.4, ARDENWEALD },
						}),
					},
				}),
				q(58593, {	-- End of the Dream
					sourceQuests = {
						58590,	-- Visions of the Dreamer: Origins
						60578,	-- Visions of the Dreamer: The Betrayal
					},
					provider = { "n", 160962 },	-- Dreamweaver
					coord = { 60.0, 52.9, ARDENWEALD },
					maps = { 1642 },	-- Val'sharah (Scenario Map)
					groups = {
						objective(1, {	-- 0/1 Speak to Dreamweaver
							provider = { "n", 160962 },	-- Dreamweaver
							coord = { 60.0, 53.0, ARDENWEALD },
						}),
						i(175661),	-- Dreamthorn Headgear
						i(175647),	-- Grove Warden's Greathelm
						i(175660),	-- Spirit Tender's Hood
						i(175662),	-- Starshroud Helm
					},
				}),
				------ Chapter 8 ------
				q(58719, {	-- The Droman's Call
					sourceQuests = { 58593 },	-- End of the Dream
					provider = { "n", 160894 },	-- Droman Aliothe
					coord = { 60.0, 53.9, ARDENWEALD },
					qi = 174864,	-- Droman's Hunting Horn (PQI!)
					groups = {
						objective(1, {	-- 0/1 Horn Sounded at East Road
							provider = { "n", 162809 },	-- Horn Sounded at East Road
						}),
						objective(2, {	-- 0/1 Horn Sounded at North Road
							provider = { "n", 162811 },	-- Horn Sounded at North Road
						}),
						objective(3, {	-- 0/1 Horn Sounded at West Road
							provider = { "n", 162810 },	-- Horn Sounded at West Road
						}),
					},
				}),
				q(58714, {	-- The Forest Has Eyes
					sourceQuests = { 58593 },	-- End of the Dream
					provider = { "n", 161847 },	-- Lady Moonberry
					coord = { 59.9, 53.0, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/6 Possessed Spy slain
							provider = { "n", 162799 },	-- Possessed Spy
							coord = { 61.2, 54.0, ARDENWEALD },
						}),
					},
				}),
				q(58720, {	-- Missing!
					sourceQuests = {
						58719,	-- The Droman's Call
						58714,	-- The Forest Has Eyes
					},
					provider = { "n", 160894 },	-- Droman Aliothe
					coord = { 60.1, 53.8, ARDENWEALD },
				}),
				q(60621, {	-- Enemies at the Gates
					sourceQuests = { 58720 },	-- Missing!
					provider = { "n", 162541 },	-- Hunt-Captain Korayn
					coord = { 55.9, 57.6, ARDENWEALD },
				}),
				q(58869, {	-- Battle for Hibernal Hollow
					sourceQuests = { 60621 },	-- Enemies at the Gates
					provider = { "n", 169541 },	-- Droman Aliothe
					coord = { 59.9, 53.1, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/20 Attackers slain
							providers = {
								{ "n", 171485 },	-- Blighted Invader
								{ "n", 171517 },	-- Witherscorn Annihilator
								{ "n", 171555 },	-- Witherscorn Rotmage
							},
							coords = {
								{ 59.4, 53.2, ARDENWEALD },
								{ 59.8, 52.2, ARDENWEALD },
								{ 60.2, 51.8, ARDENWEALD },
							},
						}),
						objective(2, {	-- 0/1 Speak to Droman Aliothe
							provider = { "n", 169541 },	-- Droman Aliothe <Court of Night>
							coord = { 59.8, 53.0, ARDENWEALD },
						}),
					},
				}),
				q(60661, {	-- Dying Dreams
					sourceQuests = { 58869 },	-- Battle for Hibernal Hollow
					provider = { "n", 161847 },	-- Lady Moonberry
					coord = { 60.0, 53.0, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Speak with Moonberry
							provider = { "n", 161847 },	-- Lady Moonberry <Court of Night>
							coord = { 60.0, 53.0, ARDENWEALD },
						}),
					},
				}),
				q(58721, {	-- Awaken the Dreamer
					sourceQuests = { 60661 },	-- Dying Dreams
					provider = { "n", 169869 },	-- Lord Herne
					coord = { 47.9, 53.8, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Travel to the Grove of Awakening
							provider = { "n", 169960 },	-- Bring Dreamseed to Grove
						}),
					},
				}),
				q(58723, {	-- The Court of Winter
					sourceQuests = { 58721 },	-- Awaken the Dreamer
					provider = { "n", 162968 },	-- Winter Queen
					coord = { 45.2, 63.0, ARDENWEALD },
					groups = {
						objective(2, {	-- 0/1 Travel to the Heart of the Forest
							provider = { "n", 170107 },	-- Go to Heart of the Forest
						}),
						i(175710),	-- Night Courtier's Ring
					},
				}),
				q(58724, {	-- The Queen's Request
					sourceQuests = { 58723 },	-- The Court of Winter
					provider = { "n", 161847 },	-- Winter Queen
					coord = { 48.9, 33.5, ARDENWEALD },
				}),
				------ Continues in Revendreth ------
			}),
			header(HEADERS.AchCriteria, 14800.01, {	-- Thread of Hope
				q(57661, {	-- Silk Shortage
					provider = { "n", 158556 },	-- Aithlyn
					coord = { 59.5, 31.5, THE_TRUNK },
				}),
				q(60062, {	-- The Shattered Harp
					sourceQuests = { 57661 },	-- Silk Shortage
					provider = { "o", 350804 },	-- Broken Harp
					coord = { 38.1, 28.7, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/3 Harp Piece
							provider = { "i", 178138 },	-- Harp Piece
							crs = {
								167049,	-- Blackthorn Barbslinger
								167050,	-- Blackthorn Needler
								167088,	-- Blackthorn Witch Doctor
							},
						}),
					},
				}),
				q(60063, {	-- A Song for Silkstriders
					sourceQuests = { 60062 },	-- The Shattered Harp
					provider = { "n", 167047 },	-- Artisan Rees
					coord = { 37.0, 29.6, ARDENWEALD },
					qi = 178143,	-- Silkstrider Harp (PQI!)
					groups = {
						objective(1, {	-- 0/4 Raw Silkstrider Silk
							providers = {
								{ "i", 178144 },	-- Raw Silkstrider Silk
								{ "o", 350886 },	-- Raw Silkstrider Silk
							},
							coords = {
								{ 35.0, 28.7, ARDENWEALD },
								{ 36.2, 28.1, ARDENWEALD },
								{ 37.6, 27.6, ARDENWEALD },
								{ 38.6, 26.3, ARDENWEALD },
							},
						}),
					},
				}),
				q(60064, {	-- Save Ol' Gertie
					sourceQuests = { 60062 },	-- The Shattered Harp
					provider = { "n", 167047 },	-- Artisan Rees
					coord = { 37.0, 29.6, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Noisul of Many Faces slain
							provider = { "n", 167089 },	-- Noisul of Many Faces <Mueh'zala's Chosen>
							coord = { 36.4, 25.8, ARDENWEALD },
						}),
					},
				}),
				q(60065, {	-- Thread of Hope
					sourceQuests = { 60064 },	-- Save Ol' Gertie
					provider = { "n", 159388 },	-- Gertie Jr.
					coord = { 37.2, 25.9, ARDENWEALD },
				}),
				q(60061, {	-- Tough as Silk
					sourceQuests = { 57661 },	-- Silk Shortage
					provider = { "n", 159270 },	-- Caretaker Lillythistle
					coord = { 38.9, 29.9, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/100% Silk Production preserved
							providers = {
								{ "n", 167049 },	-- Blackthorn Barbslinger
								{ "n", 167050 },	-- Blackthorn Needler
								{ "n", 167088 },	-- Blackthorn Witch Doctor
								{ "n", 167105 },	-- Shifting Horror <Servant of Mueh'zala>
								{ "n", 167089 },	-- Noisul of Many Faces <Mueh'zala's Chosen>
								{ "n", 159424 },	-- Silkstrider Caretaker
								{ "n", 158506 },	-- Silkstrider Cocoon
							},
						}),
					},
				}),
				q(60066, {	-- Silk for Ardenweald
					sourceQuests = {
						60063,	-- A Song for Silkstriders
						60065,	-- Thread of Hope
						60061,	-- Tough as Silk
					},
					provider = { "n", 159270 },	-- Caretaker Lillythistle
					coord = { 39.0, 29.9, ARDENWEALD },
				}),
			}),
			header(HEADERS.AchCriteria, 14800.02, {	-- When a Gorm Eats a God
				q(57952, {	-- In Need of Gorm Gris
					sourceQuests = { 60519 },	-- Audience with the Winter Queen
					provider = { "n", 158921 },	-- Guardian Kota
					coord = { 62.6, 36.0, ARDENWEALD },
				}),
				q(57818, {	-- Nothing Goes to Waste
					sourceQuests = { 57952 },	-- In Need of Gorm Gris
					provider = { "n", 158969 },	-- Master Sha'lor
					coord = { 64.8, 38.9, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Depleted Wildseed
							providers = {
								{ "i", 172953 },	-- Depleted Wildseed
								{ "o", 337092 },	-- Depleted Wildseed
							},
							coord = { 65.0, 38.9, ARDENWEALD },
						}),
						objective(2, {	-- 0/1 Depleted Wildseed placed
							provider = { "o", 338109 },	-- Depleted Wildseed
							coord = { 65.3, 38.9, ARDENWEALD },
						}),
					},
				}),
				q(57824, {	-- Collection Day
					sourceQuests = { 57818 },	-- Nothing Goes to Waste
					provider = { "n", 158969 },	-- Master Sha'lor
					coord = { 64.8, 38.9, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Gormherd Branch used on Gloober
							provider = { "n", 159011 },	-- Gloober
							coord = { 64.8, 38.8, ARDENWEALD },
						}),
						objective(2, {	-- 0/1 Fresh Gorm Gris
							providers = {
								{ "i", 173268 },	-- Fresh Gorm Gris
								{ "o", 338489 },	-- Gorm Gris
							},
							coord = { 64.9, 38.9, ARDENWEALD },
						}),
						objective(3, {	-- 0/4 Gormherd Branch tested on Gorged Gormlings
							providers = {
								{ "n", 159006 },	-- Gorged Gormling
								{ "n", 159016 },	-- Agitated Gorm
							},
							coord = { 65.2, 39.4, ARDENWEALD },
						}),
						i(172955),	-- Gormherd Branch (QI!)
					},
				}),
				q(57825, {	-- Delivery for Guardian Kota
					sourceQuests = { 57824 },	-- Collection Day
					provider = { "n", 158969 },	-- Master Sha'lor
					coord = { 64.8, 38.9, ARDENWEALD },
					groups = {
						i(173268),	-- Fresh Gorm Gris (QI!)
						i(175741),	-- Gormgris Gorget
					},
				}),
				q(61051, {	-- The Absent-Minded Artisan
					sourceQuests = { 57825 },	-- Delivery for Guardian Kota
					provider = { "n", 158921 },	-- Guardian Kota
					coord = { 62.6, 36.0, ARDENWEALD },
				}),
				q(58024, {	-- Burrows Away
					sourceQuests = { 61051 },	-- The Absent-Minded Artisan
					provider = { "n", 171195 },	-- Gorm Burrow
					coord = { 62.1, 29.9, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/8 Gorm Burrow collapsed
							provider = { "o", 338672 },	-- Gorm Burrow
							coord = { 62.2, 29.9, ARDENWEALD },
						}),
						objective(2, {	-- 0/1 Gormherd Branch
							provider = { "i", 173534 },	-- Gormherd Branch
						}),
					},
				}),
				q(58022, {	-- Finish What He Started
					sourceQuests = { 61051 },	-- The Absent-Minded Artisan
					provider = { "n", 171099 },	-- Guardian Kota
					coord = { 62.8, 32.1, ARDENWEALD },
					qi = 173534,	-- Gormherd Branch (PQI!)
					groups = {
						objective(1, {	-- 0/10 Wild Gorm Gris
							provider = { "i", 180543 },	-- Wild Gorm Gris
							crs = {
								160074,	-- Gorm Slicer
								160075,	-- Gorm Spewer
								160076,	-- Gorm Borer
							},
						}),
					},
				}),
				q(58023, {	-- One Big Problem
					sourceQuests = { 61051 },	-- The Absent-Minded Artisan
					provider = { "n", 171099 },	-- Guardian Kota
					coord = { 62.8, 32.1, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Gloober found
							provider = { "n", 171148 },	-- Gloober
							coord = { 63.2, 30.8, ARDENWEALD },
						}),
						objective(2, {	-- 0/1 Gorm Matriarch confronted
							provider = { "n", 160070 },	-- Gorm Matriarch
							coord = { 62.4, 27.6, ARDENWEALD },
						}),
						objective(3, {	-- 0/1 Gorm Matriarch confronted
							provider = { "n", 160143 },	-- Gorm Matriarch
							coord = { 62.2, 33.6, ARDENWEALD },
						}),
					},
				}),
				q(58025, {	-- Queen of the Underground
					sourceQuests = { 58023 },	-- One Big Problem
					provider = { "n", 160155 },	-- Guardian Kota
					coord = { 59.6, 33.4, ARDENWEALD },
					qi = 173534,	-- Gormherd Branch (PQI!)
					groups = {
						objective(1, {	-- 0/1 Gorm Matriarch slain
							provider = { "n", 160145 },	-- Gorm Matriarch
						}),
						objective(2, {	-- 0/1 Gormherd Branch
							provider = { "i", 172955 },	-- Gormherd Branch
						}),
					},
				}),
				q(58026, {	-- When a Gorm Eats a God
					sourceQuests = { 58025 },	-- Queen of the Underground
					provider = { "n", 160155 },	-- Guardian Kota
					coord = { 59.6, 33.4, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Gormherd Branch
							provider = { "i", 173534 },	-- Gormherd Branch
						}),
						i(175665),	-- Dreamthorn Legguards
						i(175663),	-- Grove Warden's Greaves
						i(175664),	-- Spirit Tender's Leggings
						i(175666),	-- Starshroud Breeches
					},
				}),
			}),
			header(HEADERS.AchCriteria, 14800.03, {	-- Trouble at the Gormling Corral
				q(57660, {	-- The Grove of Creation
					sourceQuests = { 58026 },	-- When a Gorm Eats a God
					provider = { "n", 160121 },	-- Master Sha'lor
					coord = { 62.9, 36.2, ARDENWEALD },
					isBreadcrumb = true,
				}),
				q(57651, {	-- Trouble in the Banks
					sourceQuests = { 57660 },	-- The Grove of Creation
					provider = { "n", 158345 },	-- Lady of the Falls
					coord = { 51.1, 33.8, ARDENWEALD },
				}),
				q(59621, {	-- Breaking A Few Eggs
					sourceQuests = { 57651 },	-- Trouble in the Banks
					provider = { "n", 158422 },	-- Foreman Thorodir
					coord = { 46.6, 29.4, ARDENWEALD },
				}),
				q(59622, {	-- Tending to the Tenders
					sourceQuests = { 57651 },	-- Trouble in the Banks
					provider = { "n", 158422 },	-- Foreman Thorodir
					coord = { 46.6, 29.4, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Egg-Tender Tiom slain
							provider = { "n", 165398 },	-- Egg-Tender Tiom
							coord = { 45.6, 25.4, ARDENWEALD },
						}),
						objective(2, {	-- 0/1 Egg-Tender Bloome slain
							provider = { "n", 165400 },	-- Egg-Tender Bloome
							coord = { 45.4, 23.2, ARDENWEALD },
						}),
						objective(3, {	-- 0/1 Egg-Tender Erys slain
							provider = { "n", 165401 },	-- Egg-Tender Erys
							coord = { 44.6, 24.0, ARDENWEALD },
						}),
					},
				}),
				q(57653, {	-- Unsafe Workplace
					sourceQuests = {
						59621,	-- Breaking A Few Eggs
						59622,	-- Tending to the Tenders
					},
					provider = { "n", 158422 },	-- Foreman Thorodir
					coord = { 46.6, 29.4, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/10 Wounded Sylvar healed
							provider = { "i", 172950 },	-- Jar of Clay
						}),
					},
				}),
				q(57656, {	-- Gifts of the Forest
					sourceQuests = {
						59621,	-- Breaking a Few Eggs
						59622,	-- Tending to the Tenders
					},
					provider = { "n", 158489 },	-- Fluttercatch
					coord = { 48.0, 24.3, ARDENWEALD },
					qi = 172517,	-- Enchanted Pipes (PQI!)
					groups = {
						objective(1, {	-- 0/3 Culexwood Branch
							provider = { "i", 172512 },	-- Culexwood Branch
						}),
					},
				}),
				q(57657, {	-- Tied Totem Toter
					sourceQuests = { 57656 },	-- Gifts of the Forest
					provider = { "n", 158489 },	-- Fluttercatch
					coord = { 48.0, 24.3, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Take the Gormling Lure
							provider = { "o", 337091 },	-- Gormling Lure
							coord = { 48.0, 24.4, ARDENWEALD },
						}),
					},
				}),
				q(59656, {	-- Well, Tell the Lady
					sourceQuests = {
						57657,	-- Tied Totem Toter
						57653,	-- Unsafe Workplace
					},
					provider = { "n", 158422 },	-- Foreman Thorodir
					coord = { 46.6, 29.4, ARDENWEALD },
				}),
			}),
			header(HEADERS.AchCriteria, 14800.04, {	-- Tricky Spriggans
				q(57865, {	-- Ages-Echoing Wisdom
					sourceQuests = { 59656 },	-- Well, Tell the Lady
					provider = { "n", 158345 },	-- Lady of the Falls
					coord = { 51.1, 33.8, ARDENWEALD },
				}),
				q(57866, {	-- Idle Hands
					sourceQuests = { 59656 },	-- Well, Tell the Lady
					provider = { "n", 158345 },	-- Lady of the Falls
					coord = { 51.1, 33.8, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/12 Brittlebark invaders slain
							providers = {
								{ "n", 159414 },	-- Brittlebark Breaker
								{ "n", 165677 },	-- Brittlebark Manifestation
								{ "n", 172616 },	-- Brittlebark Hexchief
								{ "n", 159415 },	-- Brittlebark Trickster
								{ "n", 168490 },	-- Brittlebark Mischief-Maker
							},
						}),
					},
				}),
				q(57868, {	-- Craftsman Needs No Tools
					sourceQuests = { 59656 },	-- Well, Tell the Lady
					provider = { "n", 159427 },	-- Elder Finnan
					coord = { 55.8, 23.4, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Finnan's Lucky Mallet
							providers = {
								{ "i", 173150 },	-- Finnan's Lucky Mallet
								{ "o", 338493 },	-- Suspiciously Untouched Basket
								{ "o", 338613 },	-- Suspiciously Untouched Soulweb
								{ "o", 338680 },	-- Shimmerdust Pile
							},
							coords = {
								{ 53.7, 25.4, ARDENWEALD },
								{ 58.8, 25.1, ARDENWEALD },
								{ 56.4, 29.1, ARDENWEALD },
							},
						}),
					},
				}),
				q(57869, {	-- Spirit-Gathering Labor
					sourceQuests = { 59656 },	-- Well, Tell the Lady
					provider = { "n", 159428 },	-- Groonoomcrooek
					coord = { 56.4, 29.2, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/6 River Sediment
							providers = {
								{ "i", 173187 },	-- River Sediment
								{ "o", 338476 },	-- Water Bucket
							},
							coords = {
								{ 55.2, 26.6, ARDENWEALD },
								{ 56.2, 27.2, ARDENWEALD },
								{ 56.9, 28.3, ARDENWEALD },
								{ 58.1, 27.4, ARDENWEALD },
							},
						}),
					},
				}),
				q(57867, {	-- The Sweat of Our Brow
					sourceQuests = { 59656 },	-- Well, Tell the Lady
					provider = { "n", 160045 },	-- Helpful Faerie
					coord = { 53.8, 27.5, ARDENWEALD },
					groups = {
						objective(2, {	-- 0/6 Enchanted Soulweb
							provider = { "i", 177163 },	-- Enchanted Soulweb
						}),
						objective(3, {	-- 0/6 Ordinary Basket
							provider = { "i", 177162 },	-- Ordinary Basket
						}),
						objective(4, {	-- 0/6 Faerie Harp
							provider = { "i", 177161 },	-- Faerie Harp
						}),
					},
				}),
				q(57870, {	-- The Games We Play
					sourceQuests = { 59656 },	-- Well, Tell the Lady
					provider = { "n", 159465 },	-- Elder Gwenna
					coord = { 59.0, 24.3, ARDENWEALD },
				}),
				q(57871, {	-- Outplayed
					sourceQuests = { 57870 },	-- The Games We Play
					provider = { "n", 159465 },	-- Elder Gwenna
					coord = { 59.0, 24.3, ARDENWEALD },
					qi = 173355,	-- Pouch of Puffpetal Powder (PQI!)
					groups = {
						objective(1, {	-- 0/1 Wicked Wort slain
							provider = { "n", 159476 },	-- Wicked Wort
							coord = { 57.0, 25.8, ARDENWEALD },
						}),
						i(183849),	-- Soulsifter Root
						i(183850),	-- Wakener's Frond
					},
				}),
			}),
			header(HEADERS.AchCriteria, 14800.05, {	-- An Ominous Stone
				q(58161, {	-- Forest Disappearances
					sourceQuests = { 60519 },	-- Audience with the Winter Queen
					provider = { "n", 160440 },	-- Brigdin
					coord = { 64.4, 35.2, ARDENWEALD },
				}),
				q(58163, {	-- A Desperate Solution
					sourceQuests = { 58161 },	-- Forest Disappearances
					provider = { "o", 349515 },	-- Battered Journal
					coord = { 72.2, 33.9, ARDENWEALD },
					qi = 173798,	-- Battered Journal (PQI!)
					groups = {
						objective(1, {	-- 0/1 Stained Journal Page
							providers = {
								{ "i", 155876 },	-- Stained Journal Page
								{ "o", 278825 },	-- Stained Journal Page
							},
							coord = { 73.4, 34.3, ARDENWEALD },
						}),
						objective(2, {	-- 0/1 Crumpled Journal Page
							providers = {
								{ "i", 173873 },	-- Crumpled Journal Page
								{ "o", 339340 },	-- Crumpled Journal Page
							},
							coord = { 71.9, 38.2, ARDENWEALD },
						}),
						objective(3, {	-- 0/1 Torn Journal Page
							providers = {
								{ "i", 173872 },	-- Torn Journal Page
								{ "o", 339339 },	-- Torn Journal Page
							},
							coord = { 73.4, 33.8, ARDENWEALD },
						}),
						i(183851),	-- Withergrove Shardling
					},
				}),
				q(58164, {	-- Cult of Personality
					sourceQuests = { 58161 },	-- Forest Disappearances
					provider = { "n", 160439 },	-- Partik
					coord = { 70.3, 32.5, ARDENWEALD },
				}),
				q(58162, {	-- Mysterious Masks
					sourceQuests = { 58161 },	-- Forest Disappearances
					provider = { "n", 160439 },	-- Partik
					coord = { 70.3, 32.5, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/15 Featureless Mask
							provider = { "i", 173800 },	-- Featureless Mask
							coord = { 72.4, 36.4, ARDENWEALD },
							crs = {
								160290,	-- Masked Sylvar
								160293,	-- Masked Faerie
							},
						}),
					},
				}),
				q(59802, {	-- The Crumbling Village
					sourceQuests = {
						58163,	-- A Desperate Solution
						58164,	-- Cult of Personality
						58162,	-- Mysterious Masks
					},
					provider = { "n", 160439 },	-- Partik
					coord = { 70.3, 32.5, ARDENWEALD },
				}),
				q(58165, {	-- Cut the Roots
					sourceQuests = { 59802 },	-- The Crumbling Village
					provider = { "n", 160439 },	-- Partik
					coord = { 74.3, 32.3, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/1 Fiona Bleakthorn slain
							provider = { "n", 160445 },	-- Fiona Bleakthorn
							coord = { 75.6, 34.0, ARDENWEALD },
						}),
						objective(2, {	-- 0/1 Bitterfly slain
							provider = { "n", 160442 },	-- Bitterfly
							coord = { 74.0, 30.8, ARDENWEALD },
						}),
						objective(3, {	-- 0/1 Strange Runestone
							provider = { "i", 173732 },	-- Strange Runestone
							coord = { 75.8, 30.8, ARDENWEALD },
							cr = 160295,	-- Wildtwister Lewor
						}),
					},
				}),
				q(59801, {	-- Take the Power
					sourceQuests = { 59802 },	-- The Crumbling Village
					provider = { "n", 160439 },	-- Partik
					coord = { 74.3, 32.3, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/8 Animacone
							providers = {
								{ "i", 177878 },	-- Animacone
								{ "o", 349512 },	-- Animacone
							},
							coords = {
								{ 73.7, 31.4, ARDENWEALD },
								{ 75.2, 34.0, ARDENWEALD },
								{ 75.7, 29.0, ARDENWEALD },
								{ 75.8, 30.7, ARDENWEALD },
								{ 76.8, 30.6, ARDENWEALD },
							},
						}),
					},
				}),
				q(58166, {	-- Unknown Assailants
					sourceQuests = {
						58165,	-- Cut the Roots
						59801,	-- Take the Power
					},
					provider = { "n", 160439 },	-- Partik
					coord = { 74.3, 32.3, ARDENWEALD },
					groups = {
						i(173732),	-- Strange Runestone (QI!)
						i(175677),	-- Dreamthorn Wristguards
						i(175676),	-- Grove Warden's Vambraces
						i(175675),	-- Spirit Tender's Cuffs
						i(175678),	-- Starshroud Bracers
					},
				}),
			}),
			header(HEADERS.AchCriteria, 14800.06, {	-- Wicked Plan
				q(58265, {	-- Blooming Villains
					sourceQuests = { 60905 },	-- Infusing the Wildseed
					provider = { "n", 160929 },	-- Guardian Molan
					coord = { 60.6, 51.3, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/15 Ritualists slain
							providers = {
								{ "n", 160747 },	-- Shimmerbough Ritualist
								{ "n", 160748 },	-- Possessed Defender
							},
							coords = {
								{ 52.4, 60.4, ARDENWEALD },
								{ 52.6, 57.8, ARDENWEALD },
							},
						}),
					},
				}),
				q(58266, {	-- Break It Down
					sourceQuests = { 58265 },	-- Blooming Villains
					provider = { "n", 160749 },	-- Primrose
					coord = { 53.4, 58.7, ARDENWEALD },
					groups = {
						objective(2, {	-- 0/5 Primrose's Pyrotechnic Powder
							providers = {
								{ "i", 174078 },	-- Primrose's Pyrotechnic Powder
								{ "o", 339514 },	-- Faerie Belongings
							},
							coords = {
								{ 51.6, 61.4, ARDENWEALD },
								{ 51.8, 59.4, ARDENWEALD },
								{ 52.8, 61.7, ARDENWEALD },
								{ 53.1, 62.7, ARDENWEALD },
							},
						}),
					},
				}),
				q(58264, {	-- Wake Up, Get Up, Get Out There
					sourceQuests = { 58265 },	-- Blooming Villains
					provider = { "n", 160749 },	-- Primrose
					coord = { 53.4, 58.7, ARDENWEALD },
				}),
				q(58267, {	-- Beneath the Mask
					sourceQuests = {
						58266,	-- Break it Down
						58264,	-- Wake Up, Get Up, Get Out There
					},
					provider = { "n", 160757 },	-- Primrose
					groups = {
						objective(1, {	-- 0/1 Ingra Drif confronted
							provider = { "n", 160746 },	-- Ingra Drif
							coord = { 54.6, 61.6, ARDENWEALD },
						}),
						objective(2, {	-- 0/1 Mindwarped Faerie slain
							provider = { "n", 160951 },	-- Mindwarped Faerie
							coord = { 54.4, 61.4, ARDENWEALD },
						}),
						i(175712),	-- Shimmerbough Loop
					},
				}),
			}),
			header(HEADERS.Achievement, 14788, {	-- Fractured Faerie Tales
				q(62619, {	-- A Meandering Story
					description = THE_NPC_CAN_BE_FOUND_PATROLLING_BETWEEN_TIRNA_DESCRIPTION,
					qs = 183877,	-- A Meandering Story (QS!)
					coords = {
						{ 51.0, 50.4, ARDENWEALD },
						{ 53.6, 42.0, ARDENWEALD },
						{ 56.8, 52.8, ARDENWEALD },
						{ 61.6, 35.4, ARDENWEALD },
					},
					crs = { 174721 },	-- Meandering Story
				}),
				q(62623, {	-- A Naughty Story
					qs = 183881,	-- A Naughty Story (QS!)
					coords = {
						{ 24.8, 51.8, ARDENWEALD },
						{ 33.6, 57.4, ARDENWEALD },
						{ 39.8, 65.6, ARDENWEALD },
						{ 51.0, 54.8, ARDENWEALD },
					},
					crs = { 174726 },	-- A Naughty Story
				}),
				q(62622, {	-- A Travel Journal
					qs = 183880,	-- A Travel Journal (QS!)
					coords = {
						{ 40.1, 41.7, ARDENWEALD },
						{ 49.7, 40.2, ARDENWEALD },
						{ 50.2, 25.0, ARDENWEALD },
						{ 50.2, 41.9, ARDENWEALD },
					},
					crs = { 174725 },	-- Travel Journal
				}),
				q(62620, {	-- A Wandering Tale
					qs = 183878,	-- A Wandering Tale (QS!)
					coords = {
						{ 30.0, 44.8, ARDENWEALD },
						{ 35.6, 26.8, ARDENWEALD },
						{ 36.4, 48.0, ARDENWEALD },
						{ 37.9, 40.0, ARDENWEALD },
					},
					crs = { 174723 },	-- Wandering Tale
				}),
				q(62621, {	-- An Escapist Novel
					qs = 183879,	-- An Escapist Novel (QS!)
					coords = {
						{ 32.6, 31.6, ARDENWEALD },
						{ 40.0, 44.6, ARDENWEALD },
						{ 40.6, 27.6, ARDENWEALD },
						{ 40.9, 42.3, ARDENWEALD },
					},
					crs = { 174724 },	-- Escapist Novel
				}),
			}),
			------ Miscellaneous ------
			q(62246, {	-- A Fallen Friend
				qs = 183091,	-- Lifewoven Bracelet (QS!)
			}),
			q(62259, {	-- Anima-Laden Dreamcatcher
				qs = 183129,	-- Anima-Laden Dreamcatcher (QS!)
				coord = { 36.4, 25.0, ARDENWEALD },
			}),
			q(62807, {	-- Forest Refugees
				sourceQuests = { 60905 },	-- Infusing the Wildseed
				provider = { "n", 160894 },	-- Droman Aliothe
				coord = { 60.0, 53.9, ARDENWEALD },
				groups = {
					i(184157),	-- Hibernal Hollow Supplies (QI!)
				},
			}),
			q(59120, {	-- Renny the Vulpin
				sourceQuests = { 59087 },	-- That Darn Fox!
				provider = { "n", 163903 },	-- Renny
				coord = { 49.2, 51.9, ARDENWEALD },
				groups = {
					i(175114),	-- Renny (PET!)
				},
			}),
			q(62187, {	-- Satchel of Culexwood
				qs = 182731,	-- Satchel of Culexwood (QS!)
				coord = { 48.2, 20.3, ARDENWEALD },
			}),
			q(57652, {	-- Supplies Needed: Amber Grease
				provider = { "o", 348747 },	-- Muddy Scroll
				coord = { 46.9, 27.6, ARDENWEALD },
				groups = {
					objective(1, {	-- 0/6 Giant Gorm Gris
						provider = { "i", 172221 },	-- Giant Gorm Gris
						crs = {
							158364,	-- Gorm Ravener
							165398,	-- Egg-Tender Tiom
							165400,	-- Egg-Tender Bloome
							165401,	-- Egg-Tender Erys
							171827,	-- Angry Egg-Tender
						},
					}),
				},
			}),
			q(57655, {	-- Supplies Needed: More Husks!
				provider = { "o", 336415 },	-- Discarded Scroll
				coord = { 47.5, 26.2, ARDENWEALD },
				groups = {
					objective(1, {	-- 0/6 Treated Gorm Husk
						providers = {
							{ "i", 172218 },	-- Treated Gorm Husk
							{ "o", 335776 },	-- Intact Husk
						},
						coords = {
							{ 47.4, 22.4, ARDENWEALD },
							{ 48.1, 26.2, ARDENWEALD },
							{ 48.8, 21.7, ARDENWEALD },
							{ 48.9, 25.2, ARDENWEALD },
							{ 49.0, 23.9, ARDENWEALD },
							{ 49.5, 22.8, ARDENWEALD },
						},
					}),
				},
			}),
			q(62186, {	-- Swollen Anima Seed
				qs = 182730,	-- Swollen Anima Seed (QS!)
				coord = { 76.6, 29.7, ARDENWEALD },
			}),
			q(59087, {	-- That Darn Fox!
				provider = { "n", 163774 },	-- Clarion Song
				coord = { 50.9, 33.8, ARDENWEALD },
				groups = {
					objective(1, {	-- 0/1 Get Fox Finding Boon from Clarion Song
						provider = { "n", 163774 },	-- Clarion Song
						coord = { 50.8, 33.8, ARDENWEALD },
					}),
					objective(2, {	-- 0/1 Catch Renny!
						provider = { "n", 163826 },	-- Renny
						coord = { 50.4, 33.4, ARDENWEALD },
					}),
					objective(3, {	-- 0/1 Recapture Renny!
						provider = { "n", 163848 },	-- Renny
						coord = { 56.0, 90.4, BASTION },
					}),
					objective(4, {	-- 0/1 Isengrimm slain
						provider = { "n", 163777 },	-- Isengrimm <The Iron Wolf>
						coord = { 26.8, 62.2, MALDRAXXUS },
					}),
				},
			}),
			q(59623, {	-- What a Buzzkill
				sourceQuests = {
					57652,	-- Supplies Needed: Amber Grease
					57655,	-- Supplies Needed: More Husks!
				},
				provider = { "n", 165382 },	-- Gormsmith Cavina
				coord = { 51.5, 34.0, ARDENWEALD },
				groups = {
					objective(1, {	-- 0/1 Buzzkill's Stinger
						provider = { "i", 176760 },	-- Buzzkill's Stinger
						coord = { 50.4, 26.2, ARDENWEALD },
						cr = 165404,	-- Buzzkill
					}),
					i(180474),	-- Culexwood Dagger
					i(178022),	-- Culexwood Knife
					i(178021),	-- Culexwood Longbow
					i(180473),	-- Culexwood Spellmace
					i(178023),	-- Gormhusk Basher
					i(178024),	-- Gormhusk Bludgeon
					i(178025),	-- Gormstinger Spear
					i(178027),	-- Gormstinger Sword
					i(178030),	-- Gormstinger Warglaive
				},
			}),
			n(BONUS_OBJECTIVES, {
				q(60840, {	-- Wild Hunt Offensive
					coord = { 64.0, 46.0, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/100% Blighted forces disrupted
							providers = {
								{ "n", 170465 },	-- Draining Totem
								{ "n", 170102 },	-- Possessed Charger
								{ "n", 170472 },	-- Blighted Evoker
								{ "n", 170086 },	-- Blighted Ravager
								{ "n", 170085 },	-- Blighted Lurker
								{ "n", 170476 },	-- Possessed Hunter
							},
						}),
					},
				}),
			}),
			n(BONUS_OBJECTIVES, sharedData({
				sourceQuests = { 62159 },	-- Aiding the Shadowlands
				customCollect = "SL_SKIP",	-- SL Skip Character
				lockCriteria = { 1, "lvl", 60 },
			}, sharedData({ timeline = { ADDED_9_0_2 } }, {
				q(62773, {	-- Dreamshrine Basin [Pre-60]
					coord = { 62.0, 52.8, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/100% Hibernal Hollow defended
							providers = {
								{ "n", 169227 },	-- Blighted Invader
								{ "n", 169229 },	-- Witherscorn Defiler
								{ "n", 170737 },	-- Blighted Subduer
								{ "n", 170739 },	-- Witherscorn Vanguard
								{ "n", 169175 },	-- Skell the Despoiler
								{ "o", 364346 },	-- Drust Totem
								{ "n", 175059 },	-- Unfettered Vision
								{ "n", 169270 },	-- Disturbed Nightmare
								{ "n", 169277 },	-- Disturbed Nightmare
								{ "n", 169276 },	-- Disturbed Nightmare
								{ "n", 175061 },	-- Emerald Whelp
							},
						}),
						i(175713),	-- Sprigthistle Loop
					},
				}),
				q(62720, {	-- The Fallen Tree [Pre-60]
					coord = { 72.0, 56.0, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/100% Tirna Noch reclaimed
							providers = {
								{ "n", 166111 },	-- Blighted Fadeblade
								{ "n", 161456 },	-- Masked Soulsplitter
								{ "n", 161455 },	-- Drust Dreadweaver
								{ "n", 161484 },	-- Vroth <Bulwark of Thros>
								{ "n", 171451 },	-- Soultwister Cero
								{ "o", 363824 },	-- Cage
								{ "o", 363846 },	-- Cage
								{ "o", 363999 },	-- Drust Rune
							},
						}),
						o(339996, {	-- Abandoned Memento
							coords = {
								{ 68.6, 55.4, ARDENWEALD },
								{ 68.7, 55.5, ARDENWEALD },
								{ 69.8, 53.3, ARDENWEALD },
								{ 69.9, 55.8, ARDENWEALD },
								{ 70.0, 54.4, ARDENWEALD },
								{ 70.0, 54.5, ARDENWEALD },
								{ 71.1, 54.2, ARDENWEALD },
								{ 72.0, 56.0, ARDENWEALD },
								{ 73.1, 55.8, ARDENWEALD },
							},
							groups = { i(184015) },	-- Stolen Memento (QI!)
						}),
						i(181404),	-- Faemoss Shoes
						i(181406),	-- Runetender Boots
						i(181405),	-- Gormhusk Steps
						i(181403),	-- Sapsteel Sabatons
					},
				}),
				q(62775, {	-- The Waning Grove [Pre-60]
					coord = { 69.0, 22.4, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/100% Heartwood Grove preserved
							providers = {
								{ "n", 157949 },	-- Heartwood Grove Holdout
								{ "n", 158006 },	-- Heartwood Grove Holdout
								{ "n", 164802 },	-- Invasive Gormling
								{ "n", 158155 },	-- Gorduk
								{ "n", 157883 },	-- Possessed Sylvar
								{ "n", 157885 },	-- Possessed Vorkai
								{ "n", 169803 },	-- Turned Fae
								{ "n", 169812 },	-- Turned Sentinel
								{ "n", 172192 },	-- Masked Hunter
								{ "n", 172191 },	-- Grove Disruptor
								{ "n", 172193 },	-- Blighted Carver
							},
						}),
						i(184101),	-- Drained Wildseed (QI!)
						i(181415),	-- Faemoss Leggings
						i(181416),	-- Gormhusk Kilt
						i(181417),	-- Runetender Pants
						i(181414),	-- Sapsteel Legplates
					},
				}),
				q(62774, {	-- Tranquil Pools [Pre-60]
					coord = { 63.3, 39.3, ARDENWEALD },
					groups = {
						objective(1, {	-- 0/100% Tranquil Pools aided
							providers = {
								{ "n", 169050 },	-- Anima-Starved Shrieker
								{ "n", 169051 },	-- Anima-Starved Patriarch
								{ "n", 169052 },	-- Anima-Starved Matriarch
								{ "n", 167726 },	-- Rootwrithe
								{ "n", 169205 },	-- Gobbling Blossom
								{ "n", 169209 },	-- Wildseed Tender
								{ "n", 169206 },	-- Devouring Hydra
								{ "o", 364330 },	-- Hungry Wildseed
							},
						}),
						o(336906, {	-- Animacone
							i(172948),	-- Animacone (QI!)
						}),
						i(179921),	-- Hydra Gutter (QI!)
						i(181420),	-- Faemoss Amice
						i(181421),	-- Gormhusk Mantle
						i(181418),	-- Runetender Shoulderguards
						i(181419),	-- Sapsteel Pauldrons
					},
				}),
			}))),
		}),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.SL, {
	m(SHADOWLANDS, {
		m(ARDENWEALD, {
			n(QUESTS, {
				q(62936),	-- Saw Bwonsamdi (spellID 345430)
				q(63007),	-- Intro Skip
				q(60838),	-- requesting a song and dance from Korenth during "Wildseed Rescue" (doesn't seem to be a tracking quest for simply saying "I'll help you" - i abandoned/re-picked up to check)
				------ Stay awhile and listen ------
				hqt(64312, {timeline = {ADDED_9_1_0}}),	-- Tyrande after 9.1 campaign finish (in Ardenweald) (spellID 356055)
			}),
		}),
	}),
}));
