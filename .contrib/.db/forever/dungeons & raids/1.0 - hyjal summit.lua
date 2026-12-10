-----------------------------------------------------
--  D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------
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
		n(QUESTS, {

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
		e(3339, {	-- Time-Lost Battalion
			creatureID = 263564,	-- Time-Lost Battalion Controller
			groups = {
				i(278256, {	-- Belt of Endless Marches
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278255, {	-- Echoesworn Brigandine
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278254),	-- Footwraps of the Fallen Watch
				i(278268, {	-- Girdle of Living Granite
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278258, {	-- Greathelm of the Colossus
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278267, {	-- Legguards of the Last Stand
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278266),	-- Legionstriders
				i(278520),	-- Moonscribe Trousers
				i(278526, {	-- Pauldrons of Zin-Azshari
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278218, {	-- Rumination
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278257, {	-- Spiritbound Wristguards
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278263, {	-- Spritewing Mantle
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(279489, {	-- Starcaller Cord
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278264, {	-- Vaelorian's Clutches
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278260, {	-- Wraithfang Knives
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
			},
		}),
		e(3340, {	-- Sylvestris and Stormwraith
			creatureID = 257638,	-- Sylvestris Dusksong
			groups = {
				i(278296, {	-- Aerieguard Breastplate
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278272),	-- Belt of Restorative Gales
				i(278275),	-- Cuirass of the Broken Oath
				i(278294),	-- Dusksong Dungarees
				i(18203),	-- Eskhandar's Right Claw
				i(278219),	-- Featherstorm Longbow
				i(278295, {	-- Girdle of Soothing Winds
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278277, {	-- Huntmaster's Gauntlets
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278278),	-- Libram of the Wild Sky
				i(278273),	-- Roostkeeper's Visage
				i(278546),	-- Shockseed Amulet
				i(278220),	-- Stormwraith's Talon
				i(278274, {	-- Summitrider Footpads
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278280),	-- Tempestwing Circlet
				i(278297, {	-- Thundercrest Pauldrons
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
			},
		}),
		e(3341, {	-- Priestess of the Eclipse
			creatureID = 249787,	-- Anara Chillwind
			groups = {
				i(278300),	-- Astral Bindings
				i(278500, {	-- Convergence Plate
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278302),	-- Crown of the Crescent Hunt
				i(278221),	-- Eventide Blade
				i(278310),	-- Gauntlets of Lunar Resolve
				i(278524),	-- Moon Guard Warhelm
				i(278308, {	-- Moonsplitter Cord
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278306),	-- Moonstep Slippers
				i(278301),	-- Phasewalkers
				i(278304),	-- Prism of Duality
				i(278311),	-- Ring of Last Light
				i(278299),	-- Robe of Veiled Stars
				i(278303),	-- Shattering Star Girdle
				i(278309),	-- Starfall Leggings
				i(278307),	-- Starshaper Vestments
				i(278305),	-- Wand of Pale Light
			},
		}),
		e(3342, {	-- The Restoration of Ala'ro
			creatureID = 253861,	-- Elder Minderel
			groups = {
				i(278314, {	-- Chain of the Dark Elder
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278313),	-- Cowl of Winter's Grace
				i(278542),	-- Dreamsap Wristguards
				i(278480),	-- Foreststalker Treads
				i(278316, {	-- Froststride Sabatons
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278312),	-- Frozen Shoulderpads
				i(278318),	-- Headdress of Enduring Faith
				i(278315, {	-- Helm of the Unbreakable
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278319),	-- Leggings of the White Summit
				i(278317),	-- Shroud of Vitality
				i(278541),	-- Vest of Unshackled Beasts
				i(278320),	-- Waistband of Ala'ro
			},
		}),
		e(3343, {	-- Tracker Stillwind
			creatureID = 250074,
			groups = {
				i(278412),	-- Cloak of the Unerring
				i(279042),	-- Corrupted Boots of the Harbinger
				i(279041),	-- Corrupted Boots of the Sentinel
				i(279040),	-- Corrupted Boots of the Warden
				i(278451, {	-- Crown of Vigilance
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278390),	-- Godhunter Grips
				i(16665),	-- Tome of Tranquilizing Shot
				i(278389),	-- Wildweave Pants
				i(278224, {	-- Yjn'raathma, Sword of the Still Wind
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
			},
		}),
		e(3344, {	-- Ancient of Decay
			creatureID = 250076,
			groups = {
				i(278251),	-- Blightbark Hauberk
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
				i(278441, {	-- Dreamless Sky Epaulets
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278504),	-- Gharalis' Nightmare
				i(278228),	-- Halberd of Regret
				i(278432),	-- Helm of the Empty Vessel
				i(278436),	-- Leggings of Borrowed Flesh
				i(278433, {	-- Loop of Lingering Echoes
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278439),	-- Monolith Sabatons
				i(278431),	-- Pauldrons of the Hollow God
				i(278430, {	-- Rothide Handguards
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278438, {	-- Soulwake Gauntlets
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278434),	-- Specterskin Bracers
				i(279491),	-- Stagspeaker Sash
				i(278442),	-- Sunken Spaulders
				i(278440, {	-- Totem of The Undergrove
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
			},
		}),
		e(3346, {	-- Kathris the Haunted
			creatureID = 250077,
			groups = {
				i(279030),	-- Corrupted Pauldrons of the Harbinger
				i(279029),	-- Corrupted Pauldrons of the Sentinel
				i(279028),	-- Corrupted Pauldrons of the Warden
				i(278450),	-- Phantomspeaker Mask
				i(278463, {	-- Shriekstep Slippers
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278229),	-- Soulrip Staff
				i(278449),	-- Tunic of the Restless
				i(278445),	-- Vambraces of Bound Spirit
				i(278453),	-- Whisperchain Amulet
			},
		}),
		e(3347, {	-- Council of Thorns
			crs = {
				250084,	-- Baelin Ashleaf
				263142,	-- Baelin Ashleaf
				263143,	-- Baelin Ashleaf
			},
			groups = {
				i(278269, {	-- Basaltus' Seal
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278455, {	-- Footwraps of Serenity
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278443, {	-- Leggings of Ancient Council
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278259, {	-- Phantom Commander Cloak
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278456, {	-- Rootbinder's Boots
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
			},
		}),
		e(3348, {	-- Nythus the Dreambound
			creatureID = 250078,
			groups = {
				i(278395, {	-- Band of the Bound Wyrm
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278405),	-- Despair's End
				i(278394),	-- Drake Root Pauldrons
				i(278429),	-- Dreambound Husk
				i(278464),	-- Gloves of Bitter Service
				i(278475),	-- Gorget of Remorse
				i(278474, {	-- Legplates of Mourning
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278461, {	-- Secare'alas, Edge of Shattering Skies
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278473),	-- Sky-Shorn Bracers
			},
		}),
		e(3349, {	-- The Wild King
			creatureID = 250079,	-- Valdrus Blackthorne
			groups = {
				i(279026, {	-- Corrupted Chestguard of the Harbinger
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(279025, {	-- Corrupted Chestguard of the Sentinel
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(279024, {	-- Corrupted Chestguard of the Warden
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(280213, {	-- Darkened Apotheosis Signet
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
				i(278477, {	-- Sorlandris, Branch of a Thousand Shapes
					timeline = { TIMELINE.CREATED_1_60_1 },
				}),
			},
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
