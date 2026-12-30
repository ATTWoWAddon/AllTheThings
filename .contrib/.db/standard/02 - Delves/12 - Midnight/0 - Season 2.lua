---------------------------------------------------
--          D E L V E S      M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local USE_BEFORE_STARTING_YOUR_PREY_QUEST_TO_WORK_DESCRIPTION = createLocalizationString({
	readable = "Use before starting your Prey quest to work properly.",
	constant = "USE_BEFORE_STARTING_YOUR_PREY_QUEST_TO_WORK_DESCRIPTION",
	export = true,
	text = {
		en = "Use before starting your Prey quest to work properly.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在开始你的“猎物”任务之前使用，才能正常生效。",
		-- TODO: tw = "",
	},
});

local DELVES_MID_S2 = createHeader({
	readable = "Delves MID S2",
	icon = 1604168,
	text = {
		en = "Delves MID S2",
		-- TODO: de = "",
		es = "Profundidades MID T2",
		mx = "Abismos MID T2",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		ru = "Вылазки MID 2 сезон",
		cn = "至暗之夜地下堡第二季",
		tw = "至暗之夜探究第二季",
	},
});
local ALL_REGULAR_DELVES_MID = {
	ATAL_AMAN,
	COLLEGIATE_CALAMITY,
	PARHELION_PLAZA,
	SHADOWGUARD_POINT,
	SUNKILLER_SANCTUM,
	THE_DARKWAY,
	THE_GRUDGE_PIT,
	THE_GULF_OF_MEMORY,
	THE_SHADOW_ENCLAVE,
	--TORMENTS_RISE,
	TWILIGHT_CRYPTS,
	-- #if AFTER 12.1.0
	GNARLDOR_ISLE,
	THE_RING_OF_GLORY,
	-- VENOMFALL_DEEPS,
	-- #endif
	-- #if AFTER 12.1.5
	--LABYRINTH_KINDOJAN
	-- #endif
};
local ALL_THE_DELVES_MID = {
	ATAL_AMAN,
	COLLEGIATE_CALAMITY,
	PARHELION_PLAZA,
	SHADOWGUARD_POINT,
	SUNKILLER_SANCTUM,
	THE_DARKWAY,
	THE_GRUDGE_PIT,
	THE_GULF_OF_MEMORY,
	THE_SHADOW_ENCLAVE,
	TORMENTS_RISE,
	TWILIGHT_CRYPTS,
	-- #if AFTER 12.1.0
	GNARLDOR_ISLE,
	THE_RING_OF_GLORY,
	VENOMFALL_DEEPS,
	-- #endif
	-- #if AFTER 12.1.5
	LABYRINTH_KINDOJAN
	-- #endif
};
local mapped = function(t)
	if not t.maps then
		t.maps = ALL_REGULAR_DELVES_MID
	end
	return t
end
root(ROOTS.Delves, expansion(EXPANSION.MID, {
	n(DELVES_MID_S2, {
		timeline = { ADDED_12_1_0, REMOVED_12_2_0 },
		groups = {
			n(ACHIEVEMENTS, {
				mapped(ach(62889)),	-- Midnight Delves: Tier 4 (Season 2)
				mapped(ach(62890)),	-- Midnight Delves: Tier 5 (Season 2)
				mapped(ach(62891)),	-- Midnight Delves: Tier 6 (Season 2)
				mapped(ach(62892)),	-- Midnight Delves: Tier 7 (Season 2)
				mapped(ach(62893)),	-- Midnight Delves: Tier 8 (Season 2)
				mapped(ach(62894)),	-- Midnight Delves: Tier 9 (Season 2)
				mapped(ach(62895)),	-- Midnight Delves: Tier 10 (Season 2)
				mapped(ach(62897, {	-- Midnight Delves: Tier 11 (Season 2)
					title(550),	-- High Explorer <Name>
				})),
				ach(63433, {	-- Midnight: Journey's End (Season 2)
					title(774),	-- Snake Eater <Name>
				}),
			}),
			n(CURIO, {
				--Combat
				i(249223),	-- Corrosive Bilespear
				i(271132),	-- Essence Trap
				i(249219),	-- Ouroboric Curse
				i(271133, { timeline = { ADDED_12_1_5 } }),	-- Viperwind Idol
				--Utility
				i(249227),	-- Dundun's Favor
				i(271135, { timeline = { ADDED_12_1_5 } }),	-- Dusty Loa Totem
				i(249228),	-- Soul-Cracking Dreamcatcher
				i(271130),	-- Venom Infusion
			}),
			mapped(n(DELVE_COMPLETION, {
				n(ARMOR, {symselector=SymSelector.MID_DELVES_S2_ARMOR}),
				n(WEAPONS, {symselector=SymSelector.MID_DELVES_S2_WEAPONS}),
				n(ARMOR, {
					filter(BACK_F, {
						providers = DATAGROUP.MID.DELVES.JEWELRY_PROVIDERS,
						groups = {
							i(272227),	-- Galerider's Veil
							i(272226),	-- Miststalker's Shroud
							i(272230),	-- Pledgebearer's Pall
							i(272225),	-- Pyrewalker's Mantle
						},
					}),
					filter(CLOTH, {
						providers = DATAGROUP.MID.DELVES.ARMOR_PROVIDERS,
						groups = {
							i(272232),	-- Pyrewalker's Buskins
							i(272231),	-- Pyrewalker's Doublet
							i(272233),	-- Pyrewalker's Gloves
							i(272236),	-- Pyrewalker's Mantlet
							i(272234),	-- Pyrewalker's Miter
							i(272237),	-- Pyrewalker's Obi
							i(272235),	-- Pyrewalker's Treads
							i(272238),	-- Pyrewalker's Wraps
						},
					}),
					filter(FINGER_F, {
						providers = DATAGROUP.MID.DELVES.JEWELRY_PROVIDERS,
						groups = {
							i(272148),	-- Anguine Gyre
							i(272147),	-- Colubrine Band
							i(272149),	-- Hex Loop
							i(272150),	-- Ouroboric Signet
						},
					}),
					filter(LEATHER, {
						providers = DATAGROUP.MID.DELVES.ARMOR_PROVIDERS,
						groups = {
							i(272239),	-- Miststalker's Brigandine
							i(272245),	-- Miststalker's Cinch
							i(272242),	-- Miststalker's Cowl
							i(272243),	-- Miststalker's Cuisses
							i(272241),	-- Miststalker's Grips
							i(272244),	-- Miststalker's Spaulders
							i(272240),	-- Miststalker's Striders
							i(272246),	-- Miststalker's Wristbands
						},
					}),
					filter(MAIL, {
						providers = DATAGROUP.MID.DELVES.ARMOR_PROVIDERS,
						groups = {
							i(272247),	-- Galerider's Byrnie
							i(272249),	-- Galerider's Chain Clasps
							i(272248),	-- Galerider's Chausses
							i(272251),	-- Galerider's Chausses
							i(272250),	-- Galerider's Gaze
							i(272253),	-- Galerider's Mail Skirt
							i(272252),	-- Galerider's Mantle
							i(272254),	-- Galerider's Mesh Wraps
						},
					}),
					filter(NECK_F, {
						providers = DATAGROUP.MID.DELVES.JEWELRY_PROVIDERS,
						groups = {
							i(272229),	-- Serpentine Talisman
							i(272228),	-- Whispering Periapt
						},
					}),
					filter(PLATE, {
						providers = DATAGROUP.MID.DELVES.ARMOR_PROVIDERS,
						groups = {
							i(272255),	-- Pledgebearer's Cuirass
							i(272257),	-- Pledgebearer's Gauntlets
							i(272261),	-- Pledgebearer's Girdle
							i(272258),	-- Pledgebearer's Mask
							i(272260),	-- Pledgebearer's Pauldrons
							i(272259),	-- Pledgebearer's Poleyns
							i(272256),	-- Pledgebearer's Sabatons
							i(272262),	-- Pledgebearer's Splints
						},
					}),
					filter(TRINKET_F, {
						providers = DATAGROUP.MID.DELVES.ARMOR_PROVIDERS,
						groups = {
							i(274494),	-- Chiral Marrowgrafter
							i(251789),	-- Consecrated Chalice
							i(251790),	-- Desecrated Chalice
							i(274493),	-- Effigy of Ula'tek's Faithful
							i(251786),	-- Ever-Collapsing Void Fissure
							i(251792),	-- Glorious Crusader's Keepsake
							i(264694),	-- Ultradon Cuirass
							i(251785),	-- Void-Reaper's Libram
						},
					}),
					filter(SHIELDS, {
						providers = DATAGROUP.MID.DELVES.WEAPON_PROVIDERS,
						groups = {
							i(272276),	-- Wailing Bulwark
						},
					}),
				}),
				filter(MISC, {
					i(276547, {	-- Afflicted Soul
						description = USE_BEFORE_STARTING_YOUR_PREY_QUEST_TO_WORK_DESCRIPTION,
					}),
					i(279290, {	-- Fang Lover's (CI!)
						providers = {
							{ "o",584518 },	-- Bountiful Heavy Trunk (verified)
						},
					}),
					i(276548, {	-- Tormented Soul
						description = USE_BEFORE_STARTING_YOUR_PREY_QUEST_TO_WORK_DESCRIPTION,
					}),
					i(274374, {	-- Trovehunter's Bounty
						providers = {
							{ "o",584518 },	-- Bountiful Heavy Trunk (verified)
							{ "o",656489 },	-- Azta'rec Cache (verified)
						},
					}),
				}),
				filter(QUEST_ITEMS, {
					-- Currently unaware of objectIDs so treated just as reward
					i(287078, { timeline = { ADDED_12_1_5 } }),	-- Ancient Amani Tablet (QS!)
					i(274965),	-- Ancient Curio (Combat) (QI!/QS!)
					i(274970),	-- Ancient Curio (Utility) (QI!/QS!)
					i(277506),	-- Codex of the Soul Coilers (QS!)
					i(279012),	-- Cracked Keystone (QI!/QS!/CI!)
				}),
				n(WEAPONS, {
					providers = DATAGROUP.MID.DELVES.WEAPON_PROVIDERS,
					groups = {
						i(251884),	-- Abyss Sabre
						i(272270),	-- Bonedust Pestle
						i(272280),	-- Exhumed Soul-Cleaver
						i(272266),	-- Forgotten Eidolon's Dagger
						i(272272),	-- Harrowed Partisan
						i(251935),	-- Lightgrasp Worldroot
						i(272268),	-- Mask-Etcher
						i(251885),	-- Radiant Foil
						i(272274),	-- Realm Splitter
						i(272278),	-- Recurve Wisp-Shooter
						i(272269),	-- Soulsealer's Headstone
						i(272275),	-- Soulsinger's Horn
						i(272271),	-- Spiritbound Focus
						i(272277),	-- Spirit-Reaver
						i(272283),	-- Swordsman's Emanation
						i(272267),	-- Unconfined Labrys
						i(272273),	-- Enshrined Ceremonial Scepter
					},
				}),
			})),
			n(FACTIONS, {
				faction(2796),	-- Delves: Season 2
			}),
			n(QUESTS, {
				q(97454, {	-- Seasonal Refresher: Midnight
					qg = 242381,	-- Valeera Sanguinar
					coord = { 52.5, 78.3, MAP.MIDNIGHT.SILVERMOON_CITY },
					groups = {
						objective(1, {	-- 0/1 Delver's Guide reviewed
							provider = { "n", 254565 },	-- Delver's Guide
							coord = { 52.4, 78.2, MAP.MIDNIGHT.SILVERMOON_CITY },
						}),
					},
				}),
				q(97321, {	-- Slithering Spoils
					sourceQuest = 97454,	-- Seasonal Refresher: Midnight
					qg = 242381,	-- Valeera Sanguinar
					coord = { 52.5, 78.3, MAP.MIDNIGHT.SILVERMOON_CITY },
					groups = {
						objective(1, {	-- 0/1 Listen to Valeera's story
							provider = { "n", 242381 },	-- Valeera Sanguinar
							coord = { 52.4, 78.0, MAP.MIDNIGHT.SILVERMOON_CITY },
						}),
						objective(2, {	-- 0/6 Slithersoul Spoils
							providers = {
								{ "i", 277934 },	-- Slithersoul Spoils
								{ "o", 661347 },	-- Slithersoul Spoils
							},
						}),
						objective(3, {	-- 0/6 Sizzling Venom
							provider = { "i", 277949 },	-- Sizzling Venom
							crs = {
								268908,	-- Coiling Writhewatcher
								268909,	-- Crushcoil Warrior
								268910,	-- Venomcaller Acolyte
								268911,	-- Frilled Spitter
								268912,	-- Steelscale Defender
							},
						}),
						objective(4, {	-- 0/1 Venomfall Font sample
							provider = { "o", 661396 },	-- Venomfall Font
						}),
					},
				}),
				q(97482, {	-- Fangs for the Memories
					sourceQuest = 97321,	-- Slithering Spoils
					qg = 242381,	-- Valeera Sanguinar
					coord = { 52.5, 78.3, MAP.MIDNIGHT.SILVERMOON_CITY },
					maps = { VENOMFALL_DEEPS },
					groups = {
						objective(1, {	-- 0/1 Azta'rec slain in Venomfall Deeps
							providers = {
								{ "n", 262455 },	-- Azta'rec
								{ "n", 265500 },	-- Azta'rec
							},
						}),
						i(275988),	-- Corrosive Victory (TOY!)
					},
				}),
				q(96612, {	-- Ancient Curiosity: Combat
					qs = 274965,	-- Ancient Curio (QI!/QS!) (QS!)
					maps = ALL_REGULAR_DELVES_MID,
				}),
				q(96615, {	-- Ancient Curiosity: Utility
					qs = 274970,	-- Ancient Curio (QI!/QS!) (QS!)
					maps = ALL_REGULAR_DELVES_MID,
				}),
				q(97616, {	-- Corrosive Gifts: Corrosive Power
					qs = 277506,	-- Codex of the Soul Coilers (QS!)
					maps = ALL_REGULAR_DELVES_MID,
				--	While the reward is correct, its a 1time quest reward and you need like 500+ of them if you all trade them in for corrosive coins. ~Gold Aug 2026
				--	groups = { i(273000) },	-- Corrosive Soul
				}),
				q(97910, {	-- Cracked Keystone
					qs = 279012,	-- Cracked Keystone (QS!)
					maps = ALL_REGULAR_DELVES_MID,
					groups = {
						objective(3, {	-- 0/1 Cracked Keystone
							providers = {
								{ "i", 279012 },	-- Cracked Keystone
								{ "o", 584518 },	-- Bountiful Heavy Trunk
							},
						}),
					},
				}),
			}),
			n(REWARDS, sharedDataSelf({timeline = { ADDED_12_1_5, REMOVED_12_2_0 }}, {
				i(280562),	-- Ascendant Venomstone
				i(279284),	-- Nebulous Voidcache: Delver's Trove
			})),
			mapped(n(TREASURES, {
				o(656489, {	-- Azta'rec Cache
					questID = 92887,
					isWeekly = true,
					cost = { { "i", 275910, 1 } },	-- Scalebound Herald's Flute
					sym = {{"select","itemID",
						262391,	-- Ominous Dominus (PET!)
						264971,	-- Annihilation Rod (COSMETIC!)
						264970,	-- Oblivion's Edge (COSMETIC!)
						265368,	-- Twilight Destroyer (COSMETIC!)
						265366,	-- Twilight Executioner (COSMETIC!)
						265367,	-- Twilight Fang (COSMETIC!)
					}},
				}),
			})),
			n(VENDORS, {
				n(242398, {	-- Naleidea Rivergleam
					coord = { 52.8, 77.9, MAP.MIDNIGHT.SILVERMOON_CITY },
					groups = {
						i(275978, {	-- Delver's Starter Kit (CI!)
							--cost = { { "c", UNDERCOIN, 0 } },
						}),
					},
				}),
			}),
		},
	}),
}))

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.MID, {
	n(DELVES, {
		n(DELVES_MID_S2, {
			timeline = { ADDED_12_1_0 },
			groups = {
				q(95039),	-- triggered when buying Delver's Cosmetic Surprise Bag [275986]
				q(98787),	-- triggered with completion of Slithering Spoils [97321]
				--q(97041),	-- Azta'rec crests??
			},
		}),
	}),
}))
