-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

-- TODO with InstanceHelper
-- InstanceHelper.BossObjects = {
-- 	[MPLUS] = { 546729 },	-- Treasure Chest
-- }

-- Descriptions used by this file.
local YOU_MUST_COMPLETE_SEAT_OF_THE_TRIUMVIRATE_THE_DESCRIPTION = createLocalizationString({
	readable = "You must complete Seat of the Triumvirate: The Crest of Knowledge before this item will...",
	constant = "YOU_MUST_COMPLETE_SEAT_OF_THE_TRIUMVIRATE_THE_DESCRIPTION",
	export = true,
	text = {
		en = "You must complete |cffffff00Seat of the Triumvirate: The Crest of Knowledge|r before this item will drop.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "你必须完成任务|cffffff00执政团之座：知识之冠|r，此物品才会掉落。",
		-- TODO: tw = "",
	},
});

root(ROOTS.Instances, expansion(EXPANSION.LEGION, {
	inst(945, {	-- Seat of the Triumvirate
		mapID = 903,
		coord = { 22.2, 55.9, EREDATH },
		timeline = { ADDED_7_3_0 },
		lvl = 110,
		groups = {
			n(TREASURES, {
				o(277384, {	-- Abandoned Treasure
					isRepeatable = true,
					groups = { i(152854) },	-- Nethershorn Lantern
				}),
			}),
			n(QUESTS, {
				q(48230, {	-- Fragment of the Past
					description = YOU_MUST_COMPLETE_SEAT_OF_THE_TRIUMVIRATE_THE_DESCRIPTION,
					sourceQuest = 47654,	-- Seat of the Triumvirate: The Crest of Knowledge
					qs = 152204,	-- Glowing Key Fragment (QS!)
					maps = { EREDATH },
					crs = {
						122316,	-- Saprish
						126152,	-- General Zah'd
						122423,	-- Grand Shadow-Weaver
						127791,	-- Grand Shadow-Weaver
						121670,	-- Shadowguard Adept
						127797,	-- Shadowguard Champion
						122403,	-- Shadowguard Champion
						121672,	-- Shadowguard Phaseblade
						122413,	-- Shadowguard Riftstalker
						127796,	-- Shadowguard Riftstalker
						124171,	-- Shadowguard Subjugator
						122404,	-- Shadowguard Voidbender
						122421,	-- Umbral War-Adept
						122056,	-- Viceroy Nezhar
					},
					groups = {
						objective(1, {	-- 0/1 Glowing Key Fragment
							provider = { "i", 152204 },	-- Glowing Key Fragment
							crs = {
								122056,	-- Viceroy Nezhar
								122316,	-- Saprish <Ethereum-Lord of the Shadowguard>
								122401,	-- Shadowguard Trickster
								122403,	-- Shadowguard Champion
								122404,	-- Dire Voidbender
								122413,	-- Ruthless Riftstalker
								122421,	-- Umbral War-Adept
								122423,	-- Grand Shadow-Weaver
								124171,	-- Merciless Subjugator
							},
						}),
					},
				}),
				q(48864, {	-- The Broken Blacksmith
					sourceQuest = 48230,	-- Fragment of the Past
					qg = 123668,	-- Captain Fareeya <The Crescent Glaive>
					coords = {
						{ 51.5, 69.0, THE_VINDICAAR_EREDATH_UPPER },
						{ 51.7, 74.4, THE_VINDICAAR_KROKUUN_UPPER },
						{ 62.6, 39.4, EREDATH },
					},
					qi = 152205,	-- Glowing key Fragment (QI!)
				}),
				q(48271, {	-- Recovering the Pieces
					sourceQuest = 48864,	-- The Broken Blacksmith
					qg = 125246,	-- Gaal <Blacksmith>
					coord = { 56.9, 68.6, KROKUUN },
					groups = {
						objective(1, {	-- 0/10 Armory Key Fragment
							provider = { "i", 152201 },	-- Armory Key Fragment
						}),
					},
				}),
				q(48261, {	-- The Power to Reforge
					sourceQuest = 48864,	-- The Broken Blacksmith
					qg = 125246,	-- Gaal <Blacksmith>
					coord = { 56.9, 68.6, KROKUUN },
					groups = {
						objective(1, {	-- 0/15 Dendrite Cluster
							provider = { "i", 152200 },	-- Dendrite Cluster
						}),
					},
				}),
				q(48803, {	-- Forging a Key to the Past
					sourceQuests = {
						48271,	-- Recovering the Pieces
						48261,	-- The Power to Reforge
					},
					qg = 125246,	-- Gaal <Blacksmith>
					coord = { 56.9, 68.6, KROKUUN },
				}),
				q(48231, {	-- The Seat of the Triumvirate: Armor of the Triumvirate
					sourceQuest = 48803,	-- Forging a Key to the Past
					qg = 125246,	-- Gaal <Blacksmith>
					coord = { 56.9, 68.6, KROKUUN },
					qi = 152203,	-- Reforged Armory Key (PQI!)
					groups = {
						objective(3, {	-- 0/1 Armor of the Triumvirate
							providers = {
								{ "i", 152202 },	-- Armor of the Triumvirate
								{ "o", 272918 },	-- Gilded Triumvirate Chest
							},
						}),
						objective(4, {	-- 0/1 Defeat L'ura
							provider = { "n", 124729 },	-- L'ura
						}),
						--
						iensemble(152242),	-- Ensemble: Burnished Triumvirate Armor
						iensemble(152241),	-- Ensemble: Light-Woven Triumvirate Regalia
						iensemble(152243),	-- Ensemble: Sterling Triumvirate Chainmail
						iensemble(152244),	-- Ensemble: Venerated Triumvirate Battleplate
					},
				}),
			}),
			n(WORLD_QUESTS, {
				q(48959, {	-- Seat of the Triumvirate: Dark Fissures
					isWorldQuest = true,
					lvl = 110,
					groups = {
						objective(1, {	-- 0/4 Dark Fissure closed
							provider = { "n", 127767 },	-- Dark Fissure
						}),
						objective(2, {	-- 0/1 L'ura slain
							provider = { "n", 124729 },	-- L'ura
						}),
					},
				}),
				q(48953, {	-- Seat of the Triumvirate: Darkcaller
					isWorldQuest = true,
					lvl = 110,
					groups = {
						objective(1, {	-- 0/1 Darkcaller slain
							provider = { "n", 122457 },	-- Darkcaller
						}),
						objective(2, {	-- 0/1 L'ura slain
							provider = { "n", 124729 },	-- L'ura
						}),
					},
				}),
				q(48985, {	-- Seat of the Triumvirate: Twilight-Harbinger Tharuul
					isWorldQuest = true,
					lvl = 110,
					groups = {
						objective(1, {	-- 0/1 Twilight-Harbinger Tharuul slain
							provider = { "n", 127906 },	-- Twilight-Harbinger Tharuul
						}),
						objective(2, {	-- 0/1 L'ura slain
							provider = { "n", 124729 },	-- L'ura
						}),
					},
				}),
				q(48957, {	-- Seat of the Triumvirate: Void-Blade Zedaat
					isWorldQuest = true,
					lvl = 110,
					groups = {
						objective(1, {	-- 0/1 Void-Blade Zedaat slain
							provider = { "n", 127911 },	-- Void-Blade Zedaat
						}),
						objective(2, {	-- 0/1 L'ura slain
							provider = { "n", 124729 },	-- L'ura
						}),
					},
				}),
				q(48951, {	-- Seat of the Triumvirate: Voidmaw
					isWorldQuest = true,
					lvl = 110,
					groups = {
						objective(1, {	-- 0/1 Voidmaw slain
							provider = { "n", 122456 },	-- Voidmaw
						}),
						objective(2, {	-- 0/1 L'ura slain
							provider = { "n", 124729 },	-- L'ura
						}),
					},
				}),
			}),
			n(ZONE_DROPS, {
				i(152204, {	-- Glowing Key Fragment (QS!)
					maps = { EREDATH },
					crs = {
						122316,	-- Saprish
						126152,	-- General Zah'd
						122423,	-- Grand Shadow-Weaver
						127791,	-- Grand Shadow-Weaver
						121670,	-- Shadowguard Adept
						127797,	-- Shadowguard Champion
						122403,	-- Shadowguard Champion
						121672,	-- Shadowguard Phaseblade
						122413,	-- Shadowguard Riftstalker
						127796,	-- Shadowguard Riftstalker
						124171,	-- Shadowguard Subjugator
						122404,	-- Shadowguard Voidbender
						122421,	-- Umbral War-Adept
						122056,	-- Viceroy Nezhar
					},
				}),
			}),
			d(DIFFICULTY.DUNGEON.MULTI.HEROIC_PLUS, {
				n(127882, {	-- Vixx the Collector
					i(153004),	-- Unstable Portal Emitter (TOY!)
					i(152982, {		-- Vixx's Chest of Tricks (TOY!)
						title(365, {	-- <Name> the Collector
							collectible = false,
						}),
					}),
				}),
				cr(122313, e(1979, {	-- Zuraal the Ascended
					i(213015, {	-- Grimoire of the Eredathian Darkglare (CI!)
						timeline = { ADDED_10_2_5 },
					}),
					i(258514, {timeline = { ADDED_12_0_1_LAUNCH, REMOVED_12_1_0 }}),	-- Umbral Spire of Zuraal
				})),
				cr(122316, e(1980, {	-- Saprish
					i(258516, {timeline = { ADDED_12_0_1_LAUNCH, REMOVED_12_1_0 }}),	-- Wand of Saprish's Gaze
				})),
				cr(122056, e(1981, {	-- Viceroy Nezhar
					i(258524, {timeline = { ADDED_12_0_1_LAUNCH, REMOVED_12_1_0 }}),	-- Grips of the Dark Viceroy
					i(258523, {timeline = { ADDED_12_0_1_LAUNCH, REMOVED_12_1_0 }}),	-- Nezhar's Netherclaw
				})),
				cr(122314, e(1982, {	-- L'ura
					crs = { 124729 },	-- L'ura
					groups = {
						ach(12007),	-- Heroic: Seat of the Triumvirate
						i(241044, {	-- Argussian Crate (DECOR!)
							timeline = { ADDED_11_2_7 },
						}),
						i(153037),	-- Technique: Glyph of Dark Absolution (RECIPE!)
						i(258525, {timeline = { ADDED_12_0_1_LAUNCH, REMOVED_12_1_0 }}),	-- Scepter of the Endless Night
					},
				})),
			}),
			d(DIFFICULTY.DUNGEON.HEROIC, {
				cr(122313, e(1979, {	-- Zuraal the Ascended
					i(151312),	-- Ampoule of Pure Void
					i(151315),	-- Bracers of Dark Binding
					i(151329),	-- Breastplate of the Dark Touch
					i(151300),	-- Handwraps of the Ascended
					i(151308),	-- Eredath Seal of Nobility
					i(151331),	-- Pauldrons of the Broken
					i(151304),	-- Subjugator's Leggings
					i(151320),	-- Void-Coated Stompers
					i(151336),	-- Voidlashed Hood
					i(151326),	-- Waistguard of Bound Energy
					i(151291),	-- Frozen Void Shard
					i(151293),	-- Orb of the Abandoned Magi
				})),
				cr(122316, e(1980, {	-- Saprish
					i(151321),	-- Darkfang Scale Wristguards
					i(151327),	-- Girdle of the Shadowguard
					i(151318),	-- Gloves of the Dark Shroud
					i(151323),	-- Pauldrons of the Void Hunter
					i(151337),	-- Shadow-Weaver's Crown
					i(151314),	-- Shifting Stalker Hide Pants
					i(151330),	-- Trap Jammers
					i(151307),	-- Void Stalker's Contract
					i(151303),	-- Voidbender's Robe
					i(151294),	-- Coalesced Void
					i(151295),	-- Darkstorm Arrowhead
				})),
				cr(122056, e(1981, {	-- Viceroy Nezhar
					i(151316),	-- Cinch of the Umbral Lasher
					i(151333),	-- Crown of the Dark Envoy
					i(151305),	-- Entropic Wristwraps
					i(151317),	-- Footpads of Seeping Dread
					i(151338),	-- Leggings of Shifting Darkness
					i(151309),	-- Necklace of the Twisting Void
					i(151310),	-- Reality Breacher
					i(151299),	-- Viceroy's Umbral Mantle
					i(151325),	-- Void-Linked Robe
					i(151332),	-- Voidclaw Gauntlets
					i(151297),	-- Carved Argunite Idol
					i(151290),	-- Darktide Fervor
					i(151288),	-- Void-Resistant Seedpod
				})),
				cr(122314, e(1982, {	-- L'ura
					crs = { 124729 },	-- L'ura
					groups = {
						i(151311),	-- Band of the Triumvirate
						i(151302),	-- Cord of Unraveling Reality
						i(151340),	-- Echo of L'ura
						i(151301),	-- Slippers of Growing Despair
						i(151324),	-- Helm of Shadowy Descent
						i(151339),	-- Legplates of Ultimate Sacrifice
						i(151319),	-- Twilight's Edge Spaulders
						i(151328),	-- Vambraces of Lost Hope
						i(151313),	-- Vest of the Void's Embrace
						i(151322),	-- Void-Touched Grips
						i(151289),	-- Badge of the Fallen Vindicator
						i(151296),	-- Blood of the Vanquished
						i(151292),	-- Sanctified Eredar Lock
					},
				})),
			}),
			d(DIFFICULTY.DUNGEON.MYTHIC, {
				ItemAppearanceModifierID = 0,
				groups = {
					cr(122313, e(1979, {	-- Zuraal the Ascended
						ach(12004, {	-- Welcome the Void
							crs = { 126283 },	-- Urjad
							timeline = { REMOVED_12_0_1_LAUNCH },
						}),
						i(151312),	-- Ampoule of Pure Void
						i(151315),	-- Bracers of Dark Binding
						i(151329),	-- Breastplate of the Dark Touch
						i(151300),	-- Handwraps of the Ascended
						i(151308),	-- Eredath Seal of Nobility
						i(151331),	-- Pauldrons of the Broken
						i(151304),	-- Subjugator's Leggings
						i(151320),	-- Void-Coated Stompers
						i(151336),	-- Voidlashed Hood
						i(151326),	-- Waistguard of Bound Energy
						i(151291),	-- Frozen Void Shard
						i(151293),	-- Orb of the Abandoned Magi
					})),
					cr(122316, e(1980, {	-- Saprish
						ach(12005, {	-- Let it All Out
							crs = { 126312 },	-- Sealed Void Cache
							timeline = { REMOVED_12_0_1_LAUNCH },
						}),
						i(151321),	-- Darkfang Scale Wristguards
						i(151327),	-- Girdle of the Shadowguard
						i(151318),	-- Gloves of the Dark Shroud
						i(151323),	-- Pauldrons of the Void Hunter
						i(151337),	-- Shadow-Weaver's Crown
						i(151314),	-- Shifting Stalker Hide Pants
						i(151330),	-- Trap Jammers
						i(151307),	-- Void Stalker's Contract
						i(151303),	-- Voidbender's Robe
						i(151294),	-- Coalesced Void
						i(151295),	-- Darkstorm Arrowhead
					})),
					cr(122056, e(1981, {	-- Viceroy Nezhar
						i(151316),	-- Cinch of the Umbral Lasher
						i(151333),	-- Crown of the Dark Envoy
						i(151305),	-- Entropic Wristwraps
						i(151317),	-- Footpads of Seeping Dread
						i(151338),	-- Leggings of Shifting Darkness
						i(151309),	-- Necklace of the Twisting Void
						i(151310),	-- Reality Breacher
						i(151299),	-- Viceroy's Umbral Mantle
						i(151325),	-- Void-Linked Robe
						i(151332),	-- Voidclaw Gauntlets
						i(151297),	-- Carved Argunite Idol
						i(151290),	-- Darktide Fervor
						i(151288),	-- Void-Resistant Seedpod
					})),
					cr(122314, e(1982, {	-- L'ura
						ach(12009, {	-- Darker Side
							timeline = { REMOVED_12_0_1_LAUNCH },
						}),
						ach(12008),	-- Mythic: Seat of the Triumvirate
						i(151311),	-- Band of the Triumvirate
						i(151302),	-- Cord of Unraveling Reality
						i(151340),	-- Echo of L'ura
						i(151301),	-- Slippers of Growing Despair
						i(151324),	-- Helm of Shadowy Descent
						i(151339),	-- Legplates of Ultimate Sacrifice
						i(151319),	-- Twilight's Edge Spaulders
						i(151328),	-- Vambraces of Lost Hope
						i(151313),	-- Vest of the Void's Embrace
						i(151322),	-- Void-Touched Grips
						i(151289),	-- Badge of the Fallen Vindicator
						i(151296),	-- Blood of the Vanquished
						i(151292),	-- Sanctified Eredar Lock
					})),
				},
			}),
		},
	}),
}));
