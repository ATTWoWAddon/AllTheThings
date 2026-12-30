---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local OFFERED_BY_TOOGA_DURING_TOOGAS_QUEST_AFTER_A_DESCRIPTION = createLocalizationString({
	readable = "Offered by Tooga during Tooga's Quest, after a short scene when he stops for a swim at...",
	constant = "OFFERED_BY_TOOGA_DURING_TOOGAS_QUEST_AFTER_A_DESCRIPTION",
	export = true,
	text = {
		en = "Offered by Tooga during Tooga's Quest, after a short scene when he stops for a swim at the oasis by the ogres. He offers it to every party member for only a few seconds, so accept it quickly. He also offers it again at the end of the escort.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在图加的任务期间，图加会在食人魔旁边的绿洲停下来游泳，一小段场景之后他会提供此任务。他只会向队伍中的每名成员提供短短几秒钟，所以要迅速接受。护送结束时他还会再次提供此任务。",
		-- TODO: tw = "",
	},
});

local OnTooltipForGadgetzhan = [[function(t, tooltipInfo)
	local reputation = t.reputation;
	if reputation < 42000 then
		local addRepInfo = _.Modules.FactionData.AddReputationTooltipInfo;
		addRepInfo(tooltipInfo, reputation, "Kill Pirates near Ratchet", 2.5, 42000);
		if reputation < 20999 then
			addRepInfo(tooltipInfo, reputation, "Kill Southsea Pirates in Tanaris (To 11999 Honored)", 5, 20999);
		end
	end
end]];

maproot(MAP.KALIMDOR, MAP.TANARIS, {
	lore = "The Tanaris Desert is vast and unexplored. It is a land of endless sands and cloudless skies. The southern Tanaris Desert is more mountainous than the north, boasting canyons and high bluffs. Numerous tunnels run beneath the sands, purportedly infested with the mysterious silithid. Other creatures in the desert include tallstriders, lions, kodo beasts, drakes and dragons — many the offspring of mighty Nozdormu, who is said to make this land his home.\n\nThe only bit of civilization is Gadgetzhan, a goblin trading post. Many Ironforge prospectors stock up on supplies here before heading out in search of the lost Titan city of Uldum.",
	icon = 236846,
	groups = {
		n(ACHIEVEMENTS, {
			ach(851),	-- Explore Tanaris
		}),
		explorationHeader({
			exploration(1939),	-- Abyssal Sands
			exploration(1938),	-- Broken Pillar
			visit_exploration(1941,{coord={62.8,50.9,MAP.TANARIS}}),	-- Caverns of Time
			exploration(2300),	-- Caverns of Time
			exploration(983),	-- Dunemaul Compound
			exploration(984),	-- Eastmoon Ruins
			exploration(976),	-- Gadgetzan
			exploration(987),	-- Land's End Beach
			exploration(1336),	-- Lost Rigger Cove
			exploration(1937),	-- Noonshade Ruins
			exploration(979),	-- Sandsorrow Watch
			visit_exploration(1940,{coord={62.3,58.9,MAP.TANARIS}}),	-- Southbreak Shore
			exploration(992),	-- Southmoon Ruins
			visit_exploration(977,{coord={64.9,21.8,MAP.TANARIS}}),	-- Steamwheedle Port
			exploration(981),	-- The Gaping Chasm
			exploration(982),	-- The Noxious Lair
			exploration(980),	-- Thistleshrub Valley
			exploration(990),	-- Valley of the Watchers
			exploration(985),	-- Waterspring Field
			exploration(986),	-- Zalashji's Den
			exploration(978),	-- Zul'Farrak
		}),
		n(FACTIONS, {
			faction(FACTION_GADGETZAN, {	-- Gadgetzan
				icon = 133784,
				OnTooltip = OnTooltipForGadgetzhan,
				maps = {
					MAP.THE_BARRENS,
				},
			}),
		}),
		n(FLIGHT_PATHS, {
			fp(39, {	-- Gadgetzan, Tanaris
				cr = 7823,	-- Bera Stonehammer <Gryphon Master>
				coord = { 51.0, 29.2, MAP.TANARIS },
				races = ALLIANCE_ONLY,
			}),
			fp(40, {	-- Gadgetzan, Tanaris
				cr = 7824,	-- Bulkrek Ragefist <Wind Rider Master>
				coord = { 51.6, 26.6, MAP.TANARIS },
				races = HORDE_ONLY,
			}),
		}),
		lockpicking({
			o(179496, {	-- Dented Footlocker
				coord = { 72.6, 45.4, MAP.TANARIS },
				requireSkill = LOCKPICKING,
				learnedAt = 225,
			}),
		}),
		n(PROFESSIONS, {
			prof(ENGINEERING, {
				n(8736, {	-- Buzzek Bracketswing <Master Engineer>
					coord = { 52.2, 27.6, MAP.TANARIS },
					sym = {
						SymSelector.select("ENGINEERING_ARTISAN"),
						{"pop"},
					},
				}),
				n(8126, {	-- Nixx Sprocketspring <Master Goblin Engineer>
					coord = { 52.4, 27.2, MAP.TANARIS },
					sym = {
						SymSelector.select("ENGINEERING_GOBLIN_ENGINEERING"),
						{"pop"},
					},
				}),
			}),
			prof(MINING, {
				n(8128, {	-- Pikkle <Miner>
					coord = { 51.0, 28.0, MAP.TANARIS },
					sym = {
						SymSelector.select("MINING_APPRENTICE"),
						SymSelector.select("MINING_JOURNEYMAN"),
						SymSelector.select("MINING_EXPERT"),
						SymSelector.select("MINING_ARTISAN"),
						{"pop"},
					},
				}),
			}),
		}),
		n(QUESTS, {
			{
				allianceQuestData = q(4508, {	-- Calm Before the Storm (1/2) [A]
					maps = { MAP.DARNASSUS },
				}),
				hordeQuestData = q(4509, {	-- Calm Before the Storm (1/2) [H]
					maps = { MAP.ORGRIMMAR },
				}),
				providers = {
					{ "n", 5594 },	-- Alchemist Pestlezugg <Alchemy Supplies>
					{ "i", 11844 },	-- Pestlezugg's Un'Goro Report
				},
				sourceQuest = 4507,	-- Pawn Captures Queen
				coord = { 50.8, 27.0, MAP.TANARIS },
				lvl = 50,
			},
			{
				allianceQuestData = q(162, {	-- Rise of the Silithid [A]
					maps = { MAP.DARNASSUS },
				}),
				hordeQuestData = q(32, {	-- Rise of the Silithid [H]
					maps = { MAP.ORGRIMMAR },
				}),
				qg = 7724,	-- Senior Surveyor Fizzledowser
				sourceQuest = 113,	-- Insect Part Analysis (2/2)
				coord = { 50.2, 27.5, MAP.TANARIS },
				lvl = 39,
			},
			q(2750, {	-- A Bad Egg
				sourceQuest = 2741,	-- The Super Egg-O-Matic
				qg = 7763,	-- Curgle Cranklehop
				coord = { 52.2, 26.8, MAP.TANARIS },
				repeatable = true,
				lvl = 42,
				groups = {
					objective(1, {	-- 0/1 Bad Egg
						cost = {{ "i", 8646, 1 }},	-- Bad Egg
					}),
				},
			}),
			q(7652, {	-- A Blue Light Bargain
				qg = 14567,	-- Derotain Mudsipper
				coord = { 51.4, 28.7, MAP.TANARIS },
				requireSkill = BLACKSMITHING,
				learnedAt = 265,
				lvl = 50,
			}),
			q(2748, {	-- A Fine Egg
				sourceQuest = 2741,	-- The Super Egg-O-Matic
				qg = 7763,	-- Curgle Cranklehop
				coord = { 52.2, 26.8, MAP.TANARIS },
				repeatable = true,
				lvl = 42,
				groups = {
					objective(1, {	-- 0/1 Fine Egg
						cost = {{ "i", 8644, 1 }},	-- Fine Egg
					}),
					i(9540),	-- Box of Spells
				},
			}),
			q(2771, {	-- A Good Head On Your Shoulders
				sourceQuest = 2764,	-- Galvan's Finest Pupil
				qg = 7804,	-- Trenton Lighthammer
				coord = { 51.4, 28.7, MAP.TANARIS },
				requireSkill = BLACKSMITHING,
				learnedAt = 210,
				lvl = 40,
				groups = {
					objective(1, {	-- 0/2 Mithril Coif
						cost = {{ "i", 7931, 2 }},	-- 2x Mithril Coif
					}),
					objective(2, {	-- 0/1 Ornate Mithril Shoulders
						cost = {{ "i", 7928, 1 }},	-- Ornate Mithril Shoulders
					}),
					recipe(9980),	-- Ornate Mithril Helm
				},
			}),
			q(2747, {	-- An Extraordinary Egg
				sourceQuest = 2741,	-- The Super Egg-O-Matic
				qg = 7763,	-- Curgle Cranklehop
				coord = { 52.2, 26.8, MAP.TANARIS },
				repeatable = true,
				lvl = 42,
				groups = {
					objective(1, {	-- 0/1 Extraordinary Egg
						cost = {{ "i", 8643, 1 }},	-- Extraordinary Egg
					}),
					i(9541),	-- Box of Goodies
				},
			}),
			q(2749, {	-- An Ordinary Egg
				sourceQuest = 2741,	-- The Super Egg-O-Matic
				qg = 7763,	-- Curgle Cranklehop
				coord = { 52.2, 26.8, MAP.TANARIS },
				repeatable = true,
				lvl = 42,
				groups = {
					objective(1, {	-- 0/1 Ordinary Egg
						cost = {{ "i", 8645, 1 }},	-- Ordinary Egg
					}),
					i(9539),	-- Box of Rations
				},
			}),
			q(841, {	-- Another Power Source?
				qg = 7407,	-- Chief Engineer Bilgewhizzle <Gadgetzan Water Co.>
				coord = { 52.4, 28.4, MAP.TANARIS },
				races = HORDE_ONLY,
				repeatable = true,
				lvl = 38,
				groups = {
					objective(1, {	-- 0/10 Wastewander Water Pouch
						cost = {{ "i", 8483, 10 }},	-- 10x Wastewander Water Pouch
					}),
					i(8524),	-- Model 4711-FTZ Power Source
				},
			}),
			q(84135, {	-- Beach Bot
				provider = { "o", 456682 },	-- Half-Buried Mech
				coord = { 59.2, 91.5, MAP.TANARIS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 55,
			}),
			q(84212, {	-- Bookin' it Back
				sourceQuest = 84211,	-- Poacher's Den
				qg = 228216,	-- Nami
				coord = { 61.2, 37.0, MAP.WINTERSPRING },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 58,
			}),
			q(4496, {	-- Bungle in the Jungle
				sourceQuests = {
					4494,	-- March of the Silithid [Horde]
					4493,	-- March of the Silithid [Alliance]
				},
				qg = 5594,	-- Alchemist Pestlezugg
				coord = { 50.8, 27.0, MAP.TANARIS },
				maps = { MAP.UNGORO_CRATER },
				lvl = 50,
				groups = {
					objective(1, {	-- 0/1 Gorishi Scent Gland
						provider = { "i", 11837 },	-- Gorishi Scent Gland
						crs = {
							6553,	-- Gorishi Reaver
							6554,	-- Gorishi Stinger
							6555,	-- Gorishi Tunneler
							6551,	-- Gorishi Wasp
							6552,	-- Gorishi Worker
						},
					}),
					objective(2, {	-- 0/5 Un'Goro Soil
						provider = { "i", 11018 },	-- Un'Goro Soil
					}),
				},
			}),
			q(95753, {	-- Challenge of the Desert Wolf
				sourceQuest = 95751,	-- Odd Totems
				qg = 222856,	-- Odd Totem
				coord = { 43.0, 41.2, MAP.TANARIS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				classes = { SHAMAN },
				races = ALLIANCE_SHAMANS,
				lvl = 37,
			}),
			q(6610, {	-- Clamlette Surprise
				sourceQuests = {
					6611,	-- To Gadgetzan You Go!
					6612,	-- I Know A Guy...
				},
				qgs = {
					8125,	-- Dirge Quikcleave
				},
				coord = { 52.6, 28.1, MAP.TANARIS },
				requireSkill = COOKING,
				learnedAt = 225,
				lvl = 35,
				groups = {
					objective(1, {	-- 0/12 Giant Egg
						cost = {{ "i", 12207, 12 }},	-- 12x Giant Egg
					}),
					objective(2, {	-- 0/10 Zesty Clam Meat
						cost = {{ "i", 7974, 10 }},	-- 10x Zesty Clam Meat
					}),
					objective(3, {	-- 0/20 Alterac Swiss
						cost = {{ "i", 8932, 20 }},	-- 20x Alterac Swiss
					}),
					i(16971),	-- Clamlette Surprise
					recipe(18260, {	-- Cooking (Artisan)
						rank = 4,
					}),
				},
			}),
			q(2882, {	-- Cuergo's Gold
				qs = 9254,	-- Cuergo's Treasure Map (QS!)
				provider = { "o", 142189 },	-- Inconspicuous Landmark
				coord = { 55.4, 92.2, MAP.TANARIS },
				cost = {
					{ "i", 9251, 1 },	-- Upper Map Fragment
					{ "i", 9253, 1 },	-- Middle Map Fragment
					{ "i", 9252, 1 },	-- Lower Map Fragment
				},
				repeatable = true,
				lvl = 40,
				groups = {
					objective(1, {	-- 0/1 Cuergo's Key
						cost = {{ "i", 9275, 1 }},	-- Cuergo's Key
						crs = {
							7899,	-- Treasure Hunting Pirate
							7901,	-- Treasure Hunting Swashbuckler
							7902,	-- Treasure Hunting Buccaneer
						},
					}),
					i(9265, {	-- Cuergo's Hidden Treasure
						groups = {
							i(9360),	-- Cuergo's Gold
							i(9361),	-- Cuergo's Gold with Worm
							i(9359),	-- Wirt's Third Leg (Patch 9.1.5: Renamed to 'Southsea Lamp')
						},
					}),
				},
			}),
			q(2874, {	-- Deliver to MacKinley
				sourceQuest = 2873,	-- Stoley's Shipment
				qg = 7881,	-- Stoley
				qi = 9245,	-- Stoley's Bottle (PQI!)
				coord = { 67.1, 24.0, MAP.TANARIS },
				maps = { MAP.STRANGLETHORN_VALE },
				lvl = 40,
				groups = {
					i(9636),	-- Swashbuckler Sash
					i(9637),	-- Shinkicker Boots
				},
			}),
			q(2661, {	-- Delivery for Marin
				sourceQuest = 2641,	-- Sprinkle's Secret Ingredient
				qg = 7583,	-- Sprinkle
				qi = 8528,	-- Violet Powder
				coord = { 51.0, 26.8, MAP.TANARIS },
				lvl = 44,
			}),
			q(3321, {	-- Did You Lose This?
				sourceQuests = {
					2771,	-- A Good Head On Your Shoulders
					2773,	-- The Mithril Kid
					2772,	-- The World At Your Feet
				},
				qg = 7804,	-- Trenton Lighthammer
				coord = { 51.4, 28.7, MAP.TANARIS },
				requireSkill = BLACKSMITHING,
				learnedAt = 210,
				lvl = 40,
				groups = {
					i(10418),	-- Glimmering Mithril Insignia
				},
			}),
			q(97530, {	-- Dunemaul Dues
				qg = 7882,	-- Security Chief Bilgewhizzle
				coord = { 67.0, 23.8, MAP.TANARIS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 40,
				groups = {
					objective(1, {	-- 0/1 Brilliantly Polished Bangle
						provider = { "i", 278186 },	-- Brilliantly Polished Bangle
						crs = {
							5472,	-- Dunemaul Enforcer
							5474,	-- Dunemaul Brute
							5471,	-- Dunemaul Ogre
							5473,	-- Dunemaul Ogre Mage
							5475,	-- Dunemaul Warlock
						},
					}),
					i(281282),	-- A Little Somethin'
				},
			}),
			q(351, {	-- Find OOX-17/TN!
				description = [[~L.THE_ITEM_THAT_STARTS_THIS_QUEST_CAN_BE_DESCRIPTION]],
				qs = 8623,	-- OOX-17/TN Distress Beacon (QS!)
				lvl = 43,
			}),
			q(84138, {	-- Frosty Favors
				sourceQuest = 84137,	-- Mechanical Romance
				qg = 228956,	-- Sebastian Jurgens
				coord = { 59.2, 99.6, MAP.KALIMDOR },
				maps = { MAP.WINTERSPRING },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 55,
			}),
			q(992, {	-- Gadgetzan Water Survey
				qg = 7724,	-- Senior Surveyor Fizzledowser
				coord = { 50.2, 27.5, MAP.TANARIS },
				lvl = 38,
				groups = {
					objective(1, {	-- 0/1 Tapped Dowsing Widget
						providers = {
							{ "i", 8585 },	-- Tapped Dowsing Widget
							{ "i", 8584 },	-- Untapped Dowsing Widget
						},
						coord = { 39.0, 29.0, MAP.TANARIS },
					}),
				},
			}),
			q(3161, {	-- Gahz'ridian
				qg = 7771,	-- Marvon Rivetseeker
				coord = { 52.6, 45.8, MAP.TANARIS },
				lvl = 43,
				groups = {
					objective(1, {	-- 0/30 Gahz'ridian Ornament
						providers = {
							{ "i",   8443 },	-- Gahz'ridian Ornament
							{ "o", 140971 },	-- Gahz'ridian
						},
					}),
					i(9978),	-- Gahz'ridian Detector
					i(10827),	-- Surveyor's Tunic
					i(10826),	-- Staff of Lore
				},
			}),
			q(97536, {	-- Gnomish Garbage
				qg = 14743,	-- Jhordy Lapforge <Engineer>
				qi = 278194,	-- Crate of Radioactive Refuse (PQI!)
				coord = { 52.2, 26.8, MAP.TANARIS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 40,
			}),
			q(97534, {	-- Gritty Business
				qg = 11756,	-- Quinn
				coord = { 51.2, 27.8, MAP.TANARIS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 40,
				groups = {
					objective(1, {	-- 0/7 Desert Debris
						providers = {
							{ "i", 278191 },	-- Desert Debris
							{ "o", 666694 },	-- Gnomish Garbage
						},
						coords = {
							{ 46.0, 24.2, MAP.TANARIS },
							{ 47.9, 27.4, MAP.TANARIS },
							{ 48.8, 28.3, MAP.TANARIS },
							{ 51.0, 30.4, MAP.TANARIS },
							{ 51.1, 31.9, MAP.TANARIS },
							{ 52.6, 25.6, MAP.TANARIS },
							{ 52.9, 30.4, MAP.TANARIS },
							{ 52.9, 31.1, MAP.TANARIS },
							{ 53.7, 27.9, MAP.TANARIS },
							{ 54.0, 26.3, MAP.TANARIS },
							{ 54.1, 29.2, MAP.TANARIS },
							{ 54.4, 25.3, MAP.TANARIS },
							{ 54.8, 26.0, MAP.TANARIS },
							{ 55.2, 28.0, MAP.TANARIS },
							{ 56.4, 25.6, MAP.TANARIS },
							{ 57.5, 24.7, MAP.TANARIS },
							{ 59.5, 23.2, MAP.TANARIS },
							{ 61.2, 24.2, MAP.TANARIS },
							{ 61.5, 25.3, MAP.TANARIS },
						},
					}),
				},
			}),
			q(3022, {	-- Handle With Care
				qg = 7763,	-- Curgle Cranklehop
				qi = 9507,	-- A Carefully-packed Crate
				coord = { 52.2, 26.8, MAP.TANARIS },
				maps = { MAP.TELDRASSIL },
				races = ALLIANCE_ONLY,
				lvl = 42,
			}),
			q(7653, {	-- Imperial Plate Belt
				sourceQuest = 7652,	-- A Blue Light Bargain
				qg = 14567,	-- Derotain Mudsipper
				coord = { 51.4, 28.7, MAP.TANARIS },
				requireSkill = BLACKSMITHING,
				learnedAt = 265,
				lvl = 50,
				groups = {
					objective(1, {	-- 0/20 Thorium Bar
						cost = {{ "i", 12359, 20 }},	-- 20x Thorium Bar
					}),
					i(12688),	-- Plans: Imperial Plate Belt (RECIPE!)
				},
			}),
			q(7654, {	-- Imperial Plate Boots
				sourceQuest = 7652,	-- A Blue Light Bargain
				qg = 14567,	-- Derotain Mudsipper
				coord = { 51.4, 28.7, MAP.TANARIS },
				requireSkill = BLACKSMITHING,
				learnedAt = 265,
				lvl = 50,
				groups = {
					objective(1, {	-- 0/40 Thorium Bar
						cost = {{ "i", 12359, 40 }},	-- 40x Thorium Bar
					}),
					i(12700),	-- Plans: Imperial Plate Boots (RECIPE!)
				},
			}),
			q(7655, {	-- Imperial Plate Bracer
				sourceQuest = 7652,	-- A Blue Light Bargain
				qg = 14567,	-- Derotain Mudsipper
				coord = { 51.4, 28.7, MAP.TANARIS },
				requireSkill = BLACKSMITHING,
				learnedAt = 265,
				lvl = 50,
				groups = {
					objective(1, {	-- 0/20 Thorium Bar
						cost = {{ "i", 12359, 20 }},	-- 20x Thorium Bar
					}),
					i(12690),	-- Plans: Imperial Plate Bracers (RECIPE!)
				},
			}),
			q(7656, {	-- Imperial Plate Chest
				sourceQuest = 7652,	-- A Blue Light Bargain
				qg = 14567,	-- Derotain Mudsipper
				coord = { 51.4, 28.7, MAP.TANARIS },
				requireSkill = BLACKSMITHING,
				learnedAt = 265,
				lvl = 50,
				groups = {
					objective(1, {	-- 0/60 Thorium Bar
						cost = {{ "i", 12359, 60 }},	-- 60x Thorium Bar
					}),
					i(12705),	-- Plans: Imperial Plate Chest (RECIPE!)
				},
			}),
			q(7657, {	-- Imperial Plate Helm
				sourceQuest = 7652,	-- A Blue Light Bargain
				qg = 14567,	-- Derotain Mudsipper
				coord = { 51.4, 28.7, MAP.TANARIS },
				requireSkill = BLACKSMITHING,
				learnedAt = 265,
				lvl = 50,
				groups = {
					objective(1, {	-- 0/50 Thorium Bar
						cost = {{ "i", 12359, 50 }},	-- 50x Thorium Bar
					}),
					i(12701),	-- Plans: Imperial Plate Helm (RECIPE!)
				},
			}),
			q(7658, {	-- Imperial Plate Leggings
				sourceQuest = 7652,	-- A Blue Light Bargain
				qg = 14567,	-- Derotain Mudsipper
				coord = { 51.4, 28.7, MAP.TANARIS },
				requireSkill = BLACKSMITHING,
				learnedAt = 265,
				lvl = 50,
				groups = {
					objective(1, {	-- 0/60 Thorium Bar
						cost = {{ "i", 12359, 60 }},	-- 60x Thorium Bar
					}),
					i(12715),	-- Plans: Imperial Plate Leggings (RECIPE!)
				},
			}),
			q(7659, {	-- Imperial Plate Shoulders
				sourceQuest = 7652,	-- A Blue Light Bargain
				qg = 14567,	-- Derotain Mudsipper
				coord = { 51.4, 28.7, MAP.TANARIS },
				requireSkill = BLACKSMITHING,
				learnedAt = 265,
				lvl = 50,
				groups = {
					objective(1, {	-- 0/20 Thorium Bar
						cost = {{ "i", 12359, 20 }},	-- 20x Thorium Bar
					}),
					i(12687),	-- Plans: Imperial Plate Shoulders (RECIPE!)
				},
			}),
			q(2606, {	-- In Good Taste
				sourceQuest = 2605,	-- The Thirsty Goblin
				qg = 7564,	-- Marin Noggenfogger
				qi = 8603,	-- Thistleshrub Dew
				coord = { 51.8, 28.6, MAP.TANARIS },
				lvl = 44,
			}),
			q(110, {	-- Insect Part Analysis (1/2)
				sourceQuest = 10,	-- The Scrimshank Redemption
				qg = 7724,	-- Senior Surveyor Fizzledowser
				coord = { 50.2, 27.5, MAP.TANARIS },
				lvl = 39,
			}),
			q(113, {	-- Insect Part Analysis (2/2)
				sourceQuest = 110,	-- Insect Part Analysis (1/2)
				qg = 5594,	-- Alchemist Pestlezugg <Alchemy Supplies>
				qi = 8594,	-- Insect Analysis Report
				coord = { 50.9, 27.0, MAP.TANARIS },
				lvl = 39,
			}),
			q(3914, {	-- Linken's Sword
				sourceQuest = 3913,	-- A Grave Situation
				provider = { "o", 148504 },	-- A Conspicuous Gravestone
				qi = 11162,	-- Linken's Superior Sword (PQI!)
				coord = { 53.9, 29.0, MAP.TANARIS },
				maps = { MAP.UNGORO_CRATER },
				lvl = 47,
			}),
			q(84137, {	-- Mechanical Romance
				sourceQuest = 84135,	-- Beach Bot
				provider = { "o", 456682 },	-- Half-Buried Mech
				qi = 226856,	-- Guided Buoyancy Accelerant (PQI!)
				coord = { 59.2, 91.5, MAP.TANARIS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 55,
			}),
			q(3644, {	-- Membership Card Renewal
				sourceQuest = 3639,	-- Show Your Work
				qg = 8126,	-- Nixx Sprocketspring <Master Goblin Engineer>
				coord = { 54.4, 27.2, MAP.TANARIS },
				cost = { { "g", 20000 } },	-- 2g
				requireSkill = ENGINEERING,
				learnedAt = 200,
				repeatable = true,
				lvl = 30,
				groups = {
					i(10791),	-- Goblin Engineer Membership Card
				},
			}),
			q(1691, {	-- More Wastewander Justice
				sourceQuest = 1690,	-- Wastewander Justice
				qg = 7407,	-- Chief Engineer Bilgewhizzle
				coord = { 52.5, 28.5, MAP.TANARIS },
				lvl = 40,
				groups = {
					objective(1, {	-- 0/8 Wastewander Rogue slain
						provider = { "n", 5615 },	-- Wastewander Rogue
					}),
					objective(2, {	-- 0/6 Wastewander Assassin slain
						provider = { "n", 5623 },	-- Wastewander Assassin
					}),
					objective(3, {	-- 0/10 Wastewander Shadow Mage slain
						provider = { "n", 5617 },	-- Wastewander Shadow Mage
					}),
				},
			}),
			q(2662, {	-- Noggenfogger Elixir
				sourceQuest = 2661,	-- Delivery for Marin
				qg = 7564,	-- Marin Noggenfogger
				coord = { 51.8, 28.6, MAP.TANARIS },
				lvl = 44,
				sym = {{ "select", "itemID", 8529 }},	-- Noggenfogger Elixir
			}),
			q(82, {	-- Noxious Lair Investigation
				sourceQuest = 992,	-- Gadgetzan Water Survey
				qg = 7724,	-- Senior Surveyor Fizzledowser
				coord = { 50.2, 27.5, MAP.TANARIS },
				lvl = 39,
				groups = {
					objective(1, {	-- 0/5 Centipaar Insect Parts
						provider = { "i", 8587 },	-- Centipaar Insect Parts
						crs = {
							5460,	-- Centipaar Sandreaver
							5456,	-- Centipaar Stinger
							5457,	-- Centipaar Swarmer
							5459,	-- Centipaar Tunneler
							5455,	-- Centipaar Wasp
							5458,	-- Centipaar Worker
						},
					}),
				},
			}),
			q(97540, {	-- Oasis
				qg = 5955,	-- Tooga
				coords = {
					{ 41.2, 54.3, MAP.TANARIS },	-- Oasis
					{ 66.6, 25.6, MAP.TANARIS },	-- End of the escort
				},
				description = OFFERED_BY_TOOGA_DURING_TOOGAS_QUEST_AFTER_A_DESCRIPTION,
				lvl = 40,
				lockCriteria = { 1, "questID", 1560 },	-- Tooga's Quest
				offeredDuring = 1560,	-- Tooga's Quest
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			q(95751, {	-- Odd Totems
				-- TODO: Wowhead doesn't list the quest giver yet.
				timeline = { TIMELINE.ADDED_1_60_1 },
				classes = { SHAMAN },
				lvl = 45,
			}),
			q(4507, {	-- Pawn Captures Queen
				sourceQuest = 4496,	-- Bungle in the Jungle
				qg = 5594,	-- Alchemist Pestlezugg <Alchemy Supplies>
				coord = { 50.9, 27.0, MAP.TANARIS },
				maps = { MAP.UNGORO_CRATER },
				lvl = 50,
				groups = {
					objective(1, {	-- 0/1 Gorishi Queen Brain
						providers = {
							{ "i",  11835 },	-- Gorishi Queen Brain
							{ "i",  11833 },	-- Gorishi Queen Lure
							{ "o", 174792 },	-- Gorishi Silithid Crystal
						},
						coord = { 44.6, 81.6, MAP.UNGORO_CRATER },
						cr = 10041,	-- Gorishi Hive Queen
					}),
				},
			}),
			q(8365, {	-- Pirate Hats Ahoy!
				qg = 15165,	-- Haughty Modiste
				coord = { 66.6, 22.3, MAP.TANARIS },
				lvl = 40,
				groups = {
					objective(1, {	-- 0/20 Southsea Pirate Hat
						provider = { "i", 20519 },	-- Southsea Pirate Hat
						crs = {
							7883,	-- Andre Firebeard
							8203,	-- Kregg Keelhaul
							7857,	-- Southsea Dock Worker
							7856,	-- Southsea Freebooter
							15685,	-- Southsea Kidnapper
							7855,	-- Southsea Pirate
							7858,	-- Southsea Swashbuckler
						},
					}),
				},
			}),
			q(84211, {	-- Poacher's Den
				sourceQuest = 84146,	-- Red Bag Blues
				provider = { "o", 457056 },	-- Red Bag
				coord = { 53.1, 24.3, MAP.BURNING_STEPPES },
				maps = { MAP.WINTERSPRING },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 58,
				groups = {
					objective(1, {	-- 0/5 Vertically Composited Patch Hampler
						providers = {
							{ "i", 226698 },	-- Vertically Composited Patch Hampler
							{ "o", 456814 },	-- Vertically Composited Patch Hampler
						},
						crs = {
							228610,	-- Blackrock Bootlegger
							228609,	-- Sulfuron Smuggler
						},
					}),
					objective(2, {	-- 0/5 Brass-fitted Flam-Tamp Flange
						providers = {
							{ "i", 226699 },	-- Brass-fitted Flam-Tamp Flange
							{ "o", 456815 },	-- Brass-fitted Flam-Tamp Flange
						},
						crs = {
							228610,	-- Blackrock Bootlegger
							228609,	-- Sulfuron Smuggler
						},
					}),
					i(227285),	-- Fantastic Inventions (QI!)
					i(227286),	-- Warmed Rumsey Rum with Cream
				},
			}),
			q(84146, {	-- Red Bag Blues
				sourceQuest = 84138,	-- Frosty Favors
				qg = 228216,	-- Nami
				coord = { 61.2, 37.0, MAP.WINTERSPRING },
				maps = { MAP.BURNING_STEPPES },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 55,
				groups = {
					i(226697),	-- Red Bag
				},
			}),
			q(648, {	-- Rescue OOX-17/TN!
				sourceQuest = 351,	-- Find OOX-17/TN!
				qg = 7784,	-- Homing Robot OOX-17/TN
				coord = { 60.2, 64.6, MAP.TANARIS },
				lvl = 43,
				groups = {
					objective(1, {	-- Escort OOX-17/TN to Steamwheedle Port
						provider = { "n", 7784 },	-- Homing Robot OOX-17/TN
					}),
					i(9643),	-- Optomatic Deflector
					i(270102, {	-- Projectile Redirectors
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
					i(270103, {	-- Reloading Assist Armbands
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
					i(9644),	-- Thermotastic Egg Timer
				},
			}),
			q(864, {	-- Return to Apothecary Zinge
				sourceQuest = 654,	-- Tanaris Field Sampling
				qg = 7407,	-- Chief Engineer Bilgewhizzle <Gadgetzan Water Co.>
				qi = 8527,	-- Sealed Field Testing Kit
				coord = { 52.4, 28.4, MAP.TANARIS },
				maps = { MAP.UNDERCITY },
				races = HORDE_ONLY,
				lvl = 38,
				groups = {
					i(11502),	-- Loreskin Shoulders
					i(9635),	-- Master Apothecary Cape
					i(9634),	-- Skilled Handling Gloves
				},
			}),
			q(84213, {	-- Rift Away
				sourceQuest = 84212,	-- Bookin' it Back
				qg = 228956,	-- Sebastian Jurgens
				coord = { 59.2, 99.6, MAP.KALIMDOR },
				maps = { MAP.TIRISFAL_GLADES, MAP.WESTFALL },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 58,
				groups = {
					objective(1, {	-- 0/1 Demo the technology
						providers = {
							{ "n", 212252 },	-- Harvest Golem V000-A
							{ "n", 228287 },	-- Sebastian Jurgens <Mad Doctor>
							{ "n", 228771 },	-- Electromantic Resonance Transducer
							{ "i", 276782 },	-- Distant Communication Device
						},
						coord = { 53.5, 39.9, MAP.WESTFALL },
					}),
					i(276782),	-- Distant Communication Device
					i(243177),	-- Ingenious Toy
					i(208424),	-- Sun Shades
				},
			}),
			q(3520, {	-- Screecher Spirits
				qg = 8579,	-- Yeh'kinya
				coord = { 67.0, 22.4, MAP.TANARIS },
				maps = { MAP.FERALAS },
				lvl = 40,
				groups = {
					objective(1, {	-- 0/3 Screecher Spirit
						providers = {
							{ "n", 8612 },	-- Screecher Spirit
							{ "i", 10699 },	-- Yeh'kinya's Bramble
						},
						crs = {
							5307,	-- Vale Screecher
							5308,	-- Rogue Vale Screecher
						},
					}),
				},
			}),
			q(2876, {	-- Ship Schedules
				qs = 9250,	-- Ship Schedule (QS!)
				lvl = 40,
			}),
			q(3639, {	-- Show Your Work
				sourceQuest = 3638,	-- The Pledge of Secrecy
				altQuests = {
					3641,	-- Show Your Work
					3643,	-- Show Your Work
				},
				qg = 8126,	-- Nixx Sprocketspring <Master Goblin Engineer>
				coord = { 54.4, 27.2, MAP.TANARIS },
				cost = {
					{ "i", 4392, 2 },	-- Advanced Target Dummy
					{ "i", 4407, 1 },	-- Accurate Scope
					{ "i", 10559, 6 },	-- Mithril Tube
				},
				requireSkill = ENGINEERING,
				learnedAt = 200,
				lvl = 30,
			}),
			q(379, {	-- Slake That Thirst
				sourceQuest = 243,	-- Into the Field
				qg = 7407,	-- Chief Engineer Bilgewhizzle <Gadgetzan Water Co.>
				coord = { 52.4, 28.4, MAP.TANARIS },
				races = HORDE_ONLY,
				lvl = 38,
				groups = {
					objective(1, {	-- 0/5 Wastewander Water Pouch
						cost = {{ "i", 8483, 5 }},	-- 5x Wastewander Water Pouch
					}),
					i(8524),	-- Model 4711-FTZ Power Source
				},
			}),
			q(8366, {	-- Southsea Shakedown
				qg = 7882,	-- Security Chief Bilgewhizzle
				coord = { 67.1, 23.9, MAP.TANARIS },
				lvl = 40,
				groups = {
					objective(1, {	-- 0/10 Southsea Pirate slain
						provider = { "n", 7855 },	-- Southsea Pirate
					}),
					objective(2, {	-- 0/10 Southsea Freebooter slain
						provider = { "n", 7856 },	-- Southsea Freebooter
					}),
					objective(3, {	-- 0/10 Southsea Dock Worker slain
						provider = { "n", 7857 },	-- Southsea Dock Worker
					}),
					objective(4, {	-- 0/10 Southsea Swashbuckler slain
						provider = { "n", 7858 },	-- Southsea Swashbuckler
					}),
					i(20640),	-- Southsea Head Bucket
					i(20641),	-- Southsea Mojo Boots
				},
			}),
			q(2641, {	-- Sprinkle's Secret Ingredient
				sourceQuest = 2606,	-- In Good Taste
				qg = 7583,	-- Sprinkle
				coord = { 51.1, 26.9, MAP.TANARIS },
				maps = { MAP.THE_HINTERLANDS },
				lvl = 44,
				groups = {
					objective(1, {	-- 0/1 Violet Tragan
						providers = {
							{ "i",   8526 },	-- Violet Tragan
							{ "o", 141853 },	-- Violet Tragan
						},
						coord = { 40.0, 59.0, MAP.THE_HINTERLANDS },
					}),
				},
			}),
			q(2872, {	-- Stoley's Debt
				qg = 2501,	-- "Sea Wolf" MacKinley
				coord = { 27.8, 77.0, MAP.STRANGLETHORN_VALE },
				isBreadcrumb = true,
				lvl = 40,
			}),
			q(2873, {	-- Stoley's Shipment
				sourceQuest = 2872,	-- Stoley's Debt
				qg = 7881,	-- Stoley
				coord = { 67.1, 24.0, MAP.TANARIS },
				lvl = 40,
				groups = {
					objective(1, {	-- 0/1 Stoley's Shipment
						providers = {
							{ "i",   9244 },	-- Stoley's Shipment
							{ "o", 142181 },	-- Stolen Cargo
						},
						coord = { 72.2, 46.7, MAP.TANARIS },
					}),
				},
			}),
			q(4504, {	-- Super Sticky
				qg = 7876,	-- Tran'rek
				coord = { 51.6, 26.8, MAP.TANARIS },
				maps = { MAP.UNGORO_CRATER },
				lvl = 48,
				groups = {
					objective(1, {	-- 0/12 Super Sticky Tar
						provider = { "i", 11834 },	-- Super Sticky Tar
						crs = {
							6517,	-- Tar Beast
							6527,	-- Tar Creeper
							6519,	-- Tar Lord
							6518,	-- Tar Lurker
						},
					}),
				},
			}),
			q(654, {	-- Tanaris Field Sampling
				sourceQuests = {
					379,	-- Slake That Thirst
					-- 841,	-- Another Power Source?	-- Not required in 30403
				},
				qs = 8524,	-- Model 4711-FTZ Power Source (QS!)
				qi = 8523,	-- Field Testing Kit (PQI!)
				coord = { 52.4, 28.4, MAP.TANARIS },
				races = HORDE_ONLY,
				lvl = 38,
				groups = {
					objective(1, {	-- 0/8 Acceptable Basilisk Sample
						providers = {
							{ "i", 9440 },	-- Acceptable Basilisk Sample
							{ "i", 9437 },	-- Untested Basilisk Sample
						},
						crs = {
							5419,	-- Glasshide Basilisk
							5420,	-- Glasshide Gazer
							5421,	-- Glasshide Petrifier
						},
					}),
					objective(2, {	-- 0/8 Acceptable Hyena Sample
						providers = {
							{ "i", 9441 },	-- Acceptable Hyena Sample
							{ "i", 9439 },	-- Untested Hyena Sample
						},
						crs = {
							5426,	-- Blisterpaw Hyena
							8208,	-- Murderous Blisterpaw
							5427,	-- Rabid Blisterpaw
							5425,	-- Starving Blisterpaw
						},
					}),
					objective(3, {	-- 0/8 Acceptable Scorpid Sample
						providers = {
							{ "i", 9438 },	-- Acceptable Scorpid Sample
							{ "i", 9442 },	-- Untested Scorpid Sample
						},
						crs = {
							7803,	-- Scorpid Duneburrower
							5424,	-- Scorpid Dunestalker
							5422,	-- Scorpid Hunter
							5423,	-- Scorpid Tail Lasher
						},
					}),
				},
			}),
			q(5863, {	-- The Dunemaul Compound
				qg = 11758,	-- Andi Lynn
				coord = { 52.8, 27.4, MAP.TANARIS },
				lvl = 44,
				groups = {
					objective(1, {	-- 0/10 Dunemaul Brute slain
						provider = { "n", 5474 },	-- Dunemaul Brute
					}),
					objective(2, {	-- 0/10 Dunemaul Enforcer slain
						provider = { "n", 5472 },	-- Dunemaul Enforcer
					}),
					objective(3, {	-- 0/1 Gor'marok the Ravager slain
						provider = { "n", 12046 },	-- Gor'marok the Ravager
					}),
					i(16738),	-- Witherseed Gloves
					i(16739),	-- Rugwood Mantle
				},
			}),
			q(2773, {	-- The Mithril Kid
				sourceQuest = 2764,	-- Galvan's Finest Pupil
				qg = 7804,	-- Trenton Lighthammer
				coord = { 51.4, 28.7, MAP.TANARIS },
				requireSkill = BLACKSMITHING,
				learnedAt = 210,
				lvl = 40,
				groups = {
					objective(1, {	-- 0/2 Heavy Mithril Breastplate
						cost = {{ "i", 7930, 2 }},	-- 2x Heavy Mithril Breastplate
					}),
					objective(2, {	-- 0/1 Ornate Mithril Gloves
						cost = {{ "i", 7927, 1 }},	-- Ornate Mithril Gloves
					}),
					recipe(9972),	-- Ornate Mithril Breastplate
				},
			}),
			q(3638, {	-- The Pledge of Secrecy
				sourceQuests = {
					3526,	-- Goblin Engineering
					3629,	-- Goblin Engineering
					3633,	-- Goblin Engineering
					4181,	-- Goblin Engineering
				},
				altQuests = {
					3640,	-- The Pledge of Secrecy
					3642,	-- The Pledge of Secrecy
				},
				qg = 8126,	-- Nixx Sprocketspring <Master Goblin Engineer>
				coord = { 54.4, 27.2, MAP.TANARIS },
				requireSkill = ENGINEERING,
				learnedAt = 200,
				lvl = 30,
				groups = {
					objective(1, {	-- 0/1 Nixx's Pledge of Secrecy
						providers = {
							{ "i", 11270 },	-- Nixx's Pledge of Secrecy
							{ "i", 10792 },	-- Nixx's Pledge of Secrecy
						},
					}),
				},
			}),
			q(10, {	-- The Scrimshank Redemption
				sourceQuest = 82,	-- Noxious Lair Investigation
				qg = 7724,	-- Senior Surveyor Fizzledowser
				coord = { 50.2, 27.5, MAP.TANARIS },
				lvl = 39,
				groups = {
					objective(1, {	-- 0/1 Scrimshank's Surveying Gear
						providers = {
							{ "i",   8593 },	-- Scrimshank's Surveying Gear
							{ "o", 144053 },	-- Scrimshank's Surveying Gear
						},
						coord = { 56.0, 71.0, MAP.TANARIS },
					}),
				},
			}),
			q(3444, {	-- The Stone Circle
				sourceQuests = {
					3445,	-- The Sunken Temple [Alliance]
					3380,	-- The Sunken Temple [Horde]
				},
				qg = 7771,	-- Marvon Rivetseeker
				coord = { 52.6, 45.8, MAP.TANARIS },
				maps = { MAP.THE_BARRENS },
				lvl = 46,
				groups = {
					objective(1, {	-- 0/1 Stone Circle
						providers = {
							{ "i",  10556 },	-- Stone Circle
							{ "o", 149036 },	-- Marvon's Chest
						},
						coord = { 62.5, 38.5, MAP.THE_BARRENS },
					}),
				},
			}),
			q(3445, {	-- The Sunken Temple [Alliance]
				qg = 7900,	-- Angelas Moonbreeze
				coord = { 31.8, 45.6, MAP.FERALAS },
				races = ALLIANCE_ONLY,
				lvl = 46,
			}),
			q(3380, {	-- The Sunken Temple [Horde]
				qg = 8115,	-- Witch Doctor Uzer'i
				coord = { 74.4, 43.4, MAP.FERALAS },
				races = HORDE_ONLY,
				lvl = 46,
			}),
			q(2741, {	-- The Super Egg-O-Matic
				provider = { "o", 142071 },	-- Egg-O-Matic
				coord = { 52.4, 27.0, MAP.TANARIS },
				maps = { MAP.FERALAS },
				lvl = 42,
				groups = {
					objective(1, {	-- 0/1 Hippogryph Egg
						cost = {{ "i", 8564, 1 }},	-- Hippogryph Egg
					}),
					i(8647, {	-- Egg Crate
						groups = {
							i(8646),	-- Bad Egg
							i(8643),	-- Extraordinary Egg
							i(8644),	-- Fine Egg
							i(8645),	-- Ordinary Egg
						},
					}),
				},
			}),
			q(8893, {	-- The Super Egg-O-Matic
				sourceQuest = 2741,	-- The Super Egg-O-Matic
				provider = { "o", 142071 },	-- Egg-O-Matic
				coord = { 52.4, 27.0, MAP.TANARIS },
				maps = { MAP.FERALAS },
				repeatable = true,
				lvl = 42,
				groups = {
					objective(1, {	-- 0/1 Hippogryph Egg
						cost = {{ "i", 8564, 1 }},	-- Hippogryph Egg
					}),
					i(8647, {	-- Egg Crate
						groups = {
							i(8646),	-- Bad Egg
							i(8643),	-- Extraordinary Egg
							i(8644),	-- Fine Egg
							i(8645),	-- Ordinary Egg
						},
					}),
				},
			}),
			q(2944, {	-- The Super Snapper FX
				sourceQuest = 2941,	-- The Borrower
				qg = 7763,	-- Curgle Cranklehop
				coord = { 52.2, 26.8, MAP.TANARIS },
				maps = { MAP.THE_HINTERLANDS, MAP.TELDRASSIL },
				races = ALLIANCE_ONLY,
				lvl = 42,
				groups = {
					objective(1, {	-- 0/1 Snapshot of Gammerita
						providers = {
							{ "i", 9330 },	-- Snapshot of Gammerita
							{ "i", 9328 },	-- Super Snapper FX
						},
						coord = { 79.0, 62.0, MAP.THE_HINTERLANDS },
						cr = 7977,	-- Gammerita
					}),
				},
			}),
			q(2605, {	-- The Thirsty Goblin
				qg = 7564,	-- Marin Noggenfogger
				coord = { 51.8, 28.6, MAP.TANARIS },
				lvl = 44,
				groups = {
					objective(1, {	-- 0/1 Laden Dew Gland
						provider = { "i", 8428 },	-- Laden Dew Gland
						coord = { 29.8, 66.8, MAP.TANARIS },
						cr = 5481,	-- Thistleshrub Dew Collector
					}),
				},
			}),
			q(2772, {	-- The World At Your Feet
				sourceQuest = 2764,	-- Galvan's Finest Pupil
				qg = 7804,	-- Trenton Lighthammer
				coord = { 51.4, 28.7, MAP.TANARIS },
				requireSkill = BLACKSMITHING,
				lvl = 40,
				groups = {
					objective(1, {	-- 0/2 Heavy Mithril Boots
						cost = {{ "i", 7933, 2 }},	-- 2x Heavy Mithril Boots
					}),
					objective(2, {	-- 0/1 Ornate Mithril Pants
						cost = {{ "i", 7926, 1 }},	-- Ornate Mithril Pants
					}),
					recipe(9979),	-- Ornate Mithril Boots
				},
			}),
			q(3362, {	-- Thistleshrub Valley
				qg = 7876,	-- Tran'rek
				coord = { 51.6, 26.8, MAP.TANARIS },
				lvl = 45,
				groups = {
					objective(1, {	-- 0/8 Gnarled Thistleshrub slain
						provider = { "n", 5490 },	-- Gnarled Thistleshrub
					}),
					objective(2, {	-- 0/8 Thistleshrub Rootshaper slain
						provider = { "n", 5485 },	-- Thistleshrub Rootshaper
					}),
				},
			}),
			q(1560, {	-- Tooga's Quest
				qg = 5955,	-- Tooga
				coords = {
					{ 29.6, 60.6, MAP.TANARIS },
					{ 30.6, 70.9, MAP.TANARIS },
					{ 29.9, 73.7, MAP.TANARIS },
				},
				lvl = 40,
				groups = {
					objective(1, {	-- Lead Tooga to Torta
						provider = { "n", 6015 },	-- Torta
						coord = { 66.6, 25.6, MAP.TANARIS },
					}),
					i(9638),	-- Chelonian Cuffs
					i(9642),	-- Band of the Great Tortoise
				},
			}),
			q(2864, {	-- Tran'rek
				qg = 773,	-- Krazek
				coord = { 27.0, 77.2, MAP.STRANGLETHORN_VALE },
				isBreadcrumb = true,
				lvl = 40,
			}),
			q(2875, {	-- WANTED: Andre Firebeard
				providers = {
					{ "o", 150075 },	-- Wanted Poster
					{ "o", 142122 },	-- Wanted Poster
					{ "n", 7882 },	-- Security Chief Bilgewhizzle
				},
				coords = {
					{ 51.9, 27.0, MAP.TANARIS },
					{ 66.8, 22.3, MAP.TANARIS },
					{ 67.0, 23.8, MAP.TANARIS },
				},
				lvl = 40,
				groups = {
					objective(1, {	-- 0/1 Firebeard's Head
						provider = { "i", 9246 },	-- Firebeard's Head
						coord = { 73.4, 47.0, MAP.TANARIS },
						cr = 7883,	-- Andre Firebeard
					}),
				},
			}),
			q(2781, {	-- WANTED: Caliph Scorpidsting
				providers = {
					{ "o", 150075 },	-- Wanted Poster
					{ "o", 142122 },	-- Wanted Poster
					{ "n", 7407 },	-- Chief Engineer Bilgewhizzle <Gadgetzan Water Co.>
				},
				coords = {
					{ 51.9, 27.0, MAP.TANARIS },
					{ 66.8, 22.3, MAP.TANARIS },
					{ 52.4, 28.4, MAP.TANARIS },
				},
				lvl = 39,
				groups = {
					objective(1, {	-- 0/1 Caliph Scorpidsting's Head
						provider = { "i", 8723 },	-- Caliph Scorpidsting's Head
						coord = { 61.6, 35.6, MAP.TANARIS },
						cr = 7847,	-- Caliph Scorpidsting
					}),
				},
			}),
			q(9268, {	-- War at Sea
				qg = 16417,	-- Rumsen Fizzlebrack
				coord = { 50.4, 26.2, MAP.TANARIS },
				maxReputation = { FACTION_GADGETZAN, NEUTRAL },	-- Gadgetzan, must be less than Neutral
				repeatable = true,
				lvl = 40,
				groups = {
					objective(1, {	-- 0/40 Mageweave Cloth
						cost = {{ "i", 4338, 40 }},	-- 40x Mageweave Cloth
					}),
					objective(2, {	-- 0/4 Strong Flux
						cost = {{ "i", 3466, 4 }},	-- 4x Strong Flux
					}),
				},
			}),
			q(1690, {	-- Wastewander Justice
				qg = 7407,	-- Chief Engineer Bilgewhizzle
				coord = { 52.5, 28.5, MAP.TANARIS },
				lvl = 40,
				groups = {
					objective(1, {	-- 0/10 Wastewander Bandit slain
						provider = { "n", 5618 },	-- Wastewander Bandit
					}),
					objective(2, {	-- 0/10 Wastewander Thief slain
						provider = { "n", 5616 },	-- Wastewander Thief
					}),
				},
			}),
			q(1707, {	-- Water Pouch Bounty
				qg = 7408,	-- Spigot Operator Luglunket
				coord = { 52.4, 28.4, MAP.TANARIS },
				lvl = 40,
				groups = {
					objective(1, {	-- 0/5 Wastewander Water Pouch
						cost = {{ "i", 8483, 5 }},	-- 5x Wastewander Water Pouch
					}),
					i(8484),	-- Gadgetzan Water Co. Care Package
				},
			}),
			q(1878, {	-- Water Pouch Bounty
				sourceQuest = 1707,	-- Water Pouch Bounty
				qg = 7408,	-- Spigot Operator Luglunket
				coord = { 52.4, 28.4, MAP.TANARIS },
				repeatable = true,
				lvl = 40,
				groups = {
					objective(1, {	-- 0/5 Wastewander Water Pouch
						cost = {{ "i", 8483, 5 }},	-- 5x Wastewander Water Pouch
					}),
					i(8484),	-- Gadgetzan Water Co. Care Package
				},
			}),
		}),
		n(RARES, {
			n(8202, {	-- Cyclok the Mad
				coords = {
					{ 39.0, 54.0, MAP.TANARIS },
					{ 42.0, 54.0, MAP.TANARIS },
					{ 46.0, 66.2, MAP.TANARIS },
					{ 40.6, 72.8, MAP.TANARIS },
				},
				groups = {
					i(286572, {	-- Ogre Casting Cloak
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(8207, {	-- Emberwing [CATA+] / Greater Firebird
				coords = {
					{ 42.2, 36.4, MAP.TANARIS },
					{ 44.6, 35.6, MAP.TANARIS },
					{ 46.4, 33.0, MAP.TANARIS },
					{ 48.0, 35.6, MAP.TANARIS },
					{ 47.0, 38.8, MAP.TANARIS },
					{ 49.6, 38.4, MAP.TANARIS },
					{ 50.8, 39.0, MAP.TANARIS },
					{ 53.4, 39.4, MAP.TANARIS },
				},
				groups = {
					i(286569, {	-- Firebird Leggings
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(8205, {	-- Haarka the Ravenous
				coords = {
					{ 53.6, 70.2, MAP.TANARIS },
					{ 54.6, 73.6, MAP.TANARIS },
					{ 56.2, 73.6, MAP.TANARIS },
					{ 57.0, 71.4, MAP.TANARIS },
					{ 57.0, 68.8, MAP.TANARIS },
				},
				groups = {
					i(286570, {	-- Silithid Flesh Bindings
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(8200, {	-- Jin'Zallah the Sandbringer
				coords = {
					{ 37.8, 24.8, MAP.TANARIS },
					{ 42.2, 22.6, MAP.TANARIS },
					{ 40.0, 28.6, MAP.TANARIS },
				},
				groups = {
					i(286552, {	-- Sandcaster's Mantle
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(8203, {	-- Kregg Keelhaul
				isBounty = true,
				coords = {
					{ 72.8, 46.6, MAP.TANARIS },
					{ 74.8, 47.6, MAP.TANARIS },
					{ 76.0, 45.0, MAP.TANARIS },
				},
			}),
			n(8208, {	-- Murderous Blisterpaw
				isBounty = true,
				coords = {
					{ 48.0, 27.0, MAP.TANARIS },
					{ 48.6, 31.6, MAP.TANARIS },
					{ 50.0, 32.6, MAP.TANARIS },
					{ 52.2, 32.8, MAP.TANARIS },
					{ 55.0, 33.4, MAP.TANARIS },
					{ 56.4, 36.6, MAP.TANARIS },
				},
			}),
			n(8201, {	-- Omgorn the Lost
				coords = {
					{ 38.4, 54.2, MAP.TANARIS },
					{ 38.8, 50.6, MAP.TANARIS },
					{ 40.0, 49.8, MAP.TANARIS },
					{ 42.0, 51.4, MAP.TANARIS },
					{ 43.2, 53.6, MAP.TANARIS },
					{ 42.4, 56.4, MAP.TANARIS },
					{ 39.2, 58.6, MAP.TANARIS },
					{ 37.4, 56.2, MAP.TANARIS },
					{ 39.8, 71.6, MAP.TANARIS },
					{ 41.6, 74.4, MAP.TANARIS },
					{ 46.6, 61.8, MAP.TANARIS },
					{ 47.0, 63.6, MAP.TANARIS },
					{ 48.8, 65.2, MAP.TANARIS },
					{ 46.8, 66.8, MAP.TANARIS },
					{ 44.0, 66.4, MAP.TANARIS },
					{ 45.6, 63.6, MAP.TANARIS },
				},
				groups = {
					i(17055),	-- Changuk Smasher
				},
			}),
			n(8204, {	-- Soriid the Devourer
				coords = {
					{ 31.6, 45.0, MAP.TANARIS },
					{ 32.6, 44.2, MAP.TANARIS },
					{ 34.8, 43.2, MAP.TANARIS },
					{ 34.8, 46.0, MAP.TANARIS },
				},
				groups = {
					i(286571, {	-- Silithid Hauberk
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(8206, {	-- Soul of Tanaris
				coords = {
					{ 49.8, 33.6, MAP.TANARIS },
					{ 50.6, 40.4, MAP.TANARIS },
					{ 52.6, 44.4, MAP.TANARIS },
					{ 52.8, 49.6, MAP.TANARIS },
					{ 55.6, 45.4, MAP.TANARIS },
					{ 57.6, 49.2, MAP.TANARIS },
				},
				groups = {
					i(286556, {	-- Winds of Tanaris
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(8199, {	-- Warleader Krazzilak
				coords = {
					{ 37.0, 24.2, MAP.TANARIS },
					{ 38.6, 24.2, MAP.TANARIS },
					{ 41.0, 27.4, MAP.TANARIS },
					{ 42.6, 22.8, MAP.TANARIS },
					{ 44.2, 24.8, MAP.TANARIS },
				},
				groups = {
					i(286554, {	-- Warleader's Signet
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(222243, {	-- Zopilote
				coords = {
					{ 43.0, 32.6, MAP.TANARIS },
					{ 46.3, 30.5, MAP.TANARIS },
					{ 47.4, 31.7, MAP.TANARIS },
					{ 51.0, 35.0, MAP.TANARIS },
					{ 55.6, 40.0, MAP.TANARIS },
				},
				timeline = { TIMELINE.ADDED_1_60_1 },
				isBounty = true,
			}),
		}),
		n(TREASURES, {
			o(441248, {	-- Book
				coord = { 72.6, 47.8, MAP.TANARIS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = {
					i(220346),	-- Legends of the Tidesages
				},
			}),
			o(142184, {	-- Captain's Chest
				description = [[~L.THE_CAPTAINS_CHEST_IS_FOUND_IN_THE_CAPTAINS_DESCRIPTION]],
				coord = { 76.5, 45.8, MAP.TANARIS },
				cost = { { "i", 9249, 1 } },	-- 1x Captain's Key
				groups = {
					i(9359),	-- Southsea Lamp (Patch 9.1.5: Renamed from 'Wirt's Third Leg')
				},
			}),
		}),
		n(VENDORS, {
			n(5594, {	-- Alchemist Pestlezugg <Alchemy Supplies>
				coord = { 50.8, 27.0, MAP.TANARIS },
				groups = {
					i(6057, {	-- Recipe: Nature Protection Potion (RECIPE!)
						isLimited = true,
					}),
					i(9303),	-- Recipe: Philosopher's Stone (RECIPE!)
					i(12958),	-- Recipe: Transmute Arcanite (RECIPE!)
					i(9304),	-- Recipe: Transmute Iron to Gold (RECIPE!)
					i(9305, {	-- Recipe: Transmute Mithril to Truesilver (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(8131, {	-- Blizrik Buckshot <Gunsmith>
				coord = { 50.8, 27.6, MAP.TANARIS },
				sym = {{ "select", "itemID",
					3024,	-- BKP 2700 "Enforcer"
					3025,	-- BKP 42 "Ultra"
					3023,	-- Large Bore Blunderbuss
				}},
				groups = {
					i(18650, {	-- Schematic: EZ-Thro Dynamite II (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(8125, {	-- Dirge Quikcleave <Butcher>
				coord = { 52.6, 28.0, MAP.TANARIS },
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_FOOD_DRINK,	-- Drink
						SymSelector.VENDOR_FOOD_MEAT,	-- Meat
					},
					{ "pop" },
				},
				groups = {
					i(18046),	-- Recipe: Tender Wolf Steak (RECIPE!)
				},
			}),
			n(8137, {	-- Gikkix <Fisherman>
				coord = { 66.6, 22.1, MAP.TANARIS },
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_FOOD_DRINK,	-- Drink
						SymSelector.VENDOR_FOOD_FISH,	-- Fish
					},
					{ "pop" },
				},
				groups = {
					i(13942),	-- Recipe: Grilled Squid (RECIPE!)
					i(13945),	-- Recipe: Nightfin Soup (RECIPE!)
					i(13946),	-- Recipe: Poached Sunscale Salmon (RECIPE!)
					i(13939),	-- Recipe: Spotted Yellowtail (RECIPE!)
				},
			}),
			n(7733, {	-- Innkeeper Fizzgrimble <Innkeeper>
				coord = { 52.4, 27.8, MAP.TANARIS },
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_FOOD_DRINK,	-- Drink
						SymSelector.VENDOR_FOOD_MEAT,	-- Meat
					},
					{ "pop" },
				},
				groups = {
					i(18046),	-- Recipe: Tender Wolf Steak (RECIPE!)
				},
			}),
			n(8139, {	-- Jabbey <General Goods>
				coord = { 67.0, 22.0, MAP.TANARIS },
				sym = {{ "select", "itemID",
					11284,	-- Accurate Slugs
					4498,	-- Brown Leather Satchel
					3137,	-- Deadly Throwing Axe
					15326,	-- Gleaming Throwing Axe
					4497,	-- Heavy Brown Bag
					2519,	-- Heavy Shot
					3108,	-- Heavy Throwing Dagger
					1179,	-- Ice Cold Milk
					11285,	-- Jagged Arrow
					3107,	-- Keen Throwing Knife
					1205,	-- Melon Juice
					1645,	-- Moonberry Juice
					3030,	-- Razor Arrow
					159,	-- Refreshing Spring Water
					2515,	-- Sharp Arrow
					3135,	-- Sharp Throwing Axe
					4470,	-- Simple Wood
					3033,	-- Solid Shot
					11291,	-- Star Wood
					1708,	-- Sweet Nectar
					15327,	-- Wicked Throwing Dagger
				}},
				groups = {
					i(16767, {	-- Recipe: Undermine Clam Chowder (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(14743, {	-- Jhordy Lapforge <Engineer>
				requireSkill = GNOMISH_ENGINEERING,
				description = [[~L.GNOMISH_ENGINEERS_CAN_SPEAK_TO_JHORDY_TO_LEARN_DESCRIPTION]],
				coord = { 52.17, 27.88, MAP.TANARIS },
				groups = {
					r(23489),	-- Ultrasafe Transporter - Gadgetzan
				},
			}),
			n(5411, {	-- Krinkle Goodsteel <Blacksmithing Supplies>
				coord = { 51.5, 28.8, MAP.TANARIS },
				groups = {
					i(6047, {	-- Plans: Golden Scale Coif (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(7564, {	-- Marin Noggenfogger
				coord = { 51.8, 28.6, MAP.TANARIS },
				groups = {
					i(8529),	-- Noggenfogger Elixir
				},
			}),
			n(16014, {	-- Mux Manascrambler
				coord = { 52.4, 28.3, MAP.TANARIS },
				groups = {
					n(SPECIAL, {
						description = [[~L.AVAILABLE_IF_A_SPECIFIC_QUEST_HAS_BEEN_COMPLETED_5F337_DESCRIPTION]],
						sourceQuests = {
							8978,	-- Return to Mokvar
							8977,	-- Return to Deliana
						},
						sourceQuestNumRequired = 1,
						u_sqs = true,	-- remove the u flag if sourcequests are completed
						groups = {
							i(22115),	-- Extra-Dimensional Ghost Revealer
						},
					}),
				},
			}),
			n(265576, {	-- Rettrick <Gadgetzan Quartermaster>
				coord = { 51.6, 28.6, MAP.TANARIS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = {
					i(274753),	-- Jhordy's Misplaced Screwdriver
					i(274750),	-- Reflective Wristguards
					i(274752),	-- Sandstorm Cover
					i(274023),	-- Stolen Wastewander Cowl
					i(274751),	-- Sunburn Spaulders
					i(274754),	-- Suspicious Spare Part
				},
			}),
			n(6568, {	-- Vizzklick <Tailoring Supplies>
				coord = { 51.0, 27.3, MAP.TANARIS },
				groups = {
					i(7088, {	-- Pattern: Crimson Silk Robe (RECIPE!)
						isLimited = true,
					}),
					i(21358),	-- Pattern: Soul Pouch (RECIPE!)
				},
			}),
			n(8129, {	-- Wrinkle Goodsteel <Superior Armor Crafter>
				coord = { 50.8, 27.6, MAP.TANARIS },
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_AUGMENTED_CHAIN,	-- Augmented Chain
						SymSelector.VENDOR_BRIGANDINE,	-- Brigandine
						SymSelector.VENDOR_PLATEMAIL,	-- Platemail
					},
					{ "pop" },
					{ "select", "itemID",
						2451,	-- Crested Heater Shield
						2448,	-- Heavy Pavise
						17189,	-- Metal Buckler
						17190,	-- Ornate Buckler
					},
				},
			}),
		}),
		n(ZONE_DROPS, {
			i(11206, {	-- Formula: Enchant Cloak - Lesser Agility (RECIPE!)
				crs = {
					5623,	-- Wastewander Assassin
					7805,	-- Wastewander Scofflaw
				},
			}),
			i(8623, {	-- OOX-17/TN Distress Beacon
				description = [[~L.THIS_ITEM_HAS_A_CHANCE_TO_DROP_FROM_1B6E6_DESCRIPTION]],
			}),
			i(252908, {	-- Pattern: Supple Scorpid Boots (RECIPE!)
				cr = 5471,	-- Dunemaul Ogre
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(8399, {	-- Pattern: Tough Scorpid Boots (RECIPE!)
				cr = 5615,	-- Wastewander Rogue
			}),
			i(8397, {	-- Pattern: Tough Scorpid Bracers (RECIPE!)
				cr = 5617,	-- Wastewander Shadow Mage
			}),
			i(8395, {	-- Pattern: Tough Scorpid Breastplate (RECIPE!)
				cr = 5618,	-- Wastewander Bandit
			}),
			i(8398, {	-- Pattern: Tough Scorpid Gloves (RECIPE!)
				cr = 5616,	-- Wastewander Thief
			}),
			i(8402, {	-- Pattern: Tough Scorpid Helm (RECIPE!)
				crs = {
					7883,	-- Andre Firebeard
					5623,	-- Wastewander Assassin
					7805,	-- Wastewander Scofflaw
				},
			}),
			i(8401, {	-- Pattern: Tough Scorpid Leggings (RECIPE!)
				cr = 5615,	-- Wastewander Rogue
			}),
			i(8400, {	-- Pattern: Tough Scorpid Shoulders (RECIPE!)
				crs = {
					7883,	-- Andre Firebeard
					5623,	-- Wastewander Assassin
					7805,	-- Wastewander Scofflaw
				},
			}),
			i(9276, {	-- Pirate's Footlocker
				crs = {
					7857,	-- Southsea Dock Worker
					7856,	-- Southsea Freebooter
					15685,	-- Southsea Kidnapper
					7855,	-- Southsea Pirate
					7858,	-- Southsea Swashbuckler
				},
				groups = {
					i(9250),	-- Ship Schedule
					i(9251),	-- Upper Map Fragment
					i(9253),	-- Middle Map Fragment
					i(9252),	-- Lower Map Fragment
					i(9249, {	-- Captain's Key
						description = [[~L.UNLOCKS_THE_CAPTAINS_CHEST_LOCATED_IN_ONE_OF_DESCRIPTION]],
					}),
					i(9359),	-- Southsea Lamp (Patch 9.1.5: Renamed from 'Wirt's Third Leg')
				},
			}),
			i(251397, {	-- Plans: Shining Mithril Gauntlet (RECIPE!)
				cr = 7855,	-- Southsea Pirate
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(264215, {	-- Schematic: SAF-T Bomb (RECIPE!)
				cr = 5616,	-- Wastewander Thief
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(264219, {	-- Schematic: Tru-Trigger Frag Bomb (RECIPE!)
				cr = 5474,	-- Dunemaul Brute
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(8483, {	-- Wastewander Water Pouch
				crs = {
					5623,	-- Wastewander Assassin
					5618,	-- Wastewander Bandit
					5615,	-- Wastewander Rogue
					7805,	-- Wastewander Scofflaw
					5617,	-- Wastewander Shadow Mage
					5616,	-- Wastewander Thief
				},
			}),
		}),
	},
});

root(ROOTS.HiddenQuestTriggers, {
	q(84415, {	-- Completed with Poacher's Den (84211), by spell 461322 or 461323
		timeline = { TIMELINE.ADDED_1_60_1 },
	}),
});
