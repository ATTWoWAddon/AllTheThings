---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(BROKEN_ISLES, ARGUS, ANTORAN_WASTES, {
	n(WORLD_QUESTS, sharedData({
		isWorldQuest = true,
	}, {
		q(48832, {	-- Admiral Rel'var
			sym = {{"select","npcID",127090}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Admiral Rel'var slain
					provider = { "n", 127090 },	-- Admiral Rel'var
					coord = { 73.6, 71.8, ANTORAN_WASTES },
				}),
			},
		}),
		q(48837, {	-- All-Seer Xanarian
			sym = {{"select","npcID",127096}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 All-Seer Xanarian slain
					provider = { "n", 127096 },	-- All-Seer Xanarian
					coord = { 76.0, 56.2, ANTORAN_WASTES },
				}),
			},
		}),
		q(48931),	-- Behemoths Awakened
		q(49054),	-- Bloat
		q(47561, {	-- Blistermaw
			sym = {{"select","npcID",122958}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Blistermaw slain
					provider = { "n", 122958 },	-- Blistermaw
					coord = { 61.8, 37.2, ANTORAN_WASTES },
				}),
			},
		}),
		q(48867, {	-- Chief Alchemist Munculus
			sym = {{"select","npcID",127376}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Chief Alchemist Munculus slain
					provider = { "n", 127376 },	-- Chief Alchemist Munculus
					coord = { 61.2, 21.2, ANTORAN_WASTES },
				}),
			},
		}),
		q(48637, {	-- Cleansing Fire
			groups = {
				objective(1, {	-- 0/10 Spiders killed
					providers = {
						{ "n", 126109 },	-- Venomhide Weaver
						{ "n", 126111 },	-- Brood of Ven'orn
					},
					coords = {
						{ 65.4, 55.6, ANTORAN_WASTES },
						{ 64.6, 56.6, ANTORAN_WASTES },
					},
				}),
				objective(2, {	-- 0/6 Spider Nests burned
					provider = { "n", 127557 },	-- Spider Nest
					coord = { 65.2, 49.4, ANTORAN_WASTES },
				}),
				i(152648),	-- Brightsoul Scepter (QI!)
			},
		}),
		q(48831, {	-- Commander Texlaz
			sym = {{"select","npcID",127084}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Commander Texlaz slain
					provider = { "n", 127084 },	-- Commander Texlaz
					coord = { 82.6, 65.8, ANTORAN_WASTES },
				}),
			},
		}),
		q(48777),	-- Den of Fiends
		petbattle(q(49055)),	-- Earseeker
		q(47566, {	-- Gar'zoth
			sym = {{"select","npcID",122999}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Gar'zoth slain
					provider = { "n", 122999 },	-- Gar'zoth
					coord = { 56.0, 45.8, ANTORAN_WASTES },
				}),
			},
		}),
		q(48780),	-- Gladius
		q(48835, {	-- Houndmaster Kerrax
			sym = {{"select","npcID",127288}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Houndmaster Kerrax slain
					provider = { "n", 127288 },	-- Houndmaster Kerrax
					coord = { 63.8, 22.0, ANTORAN_WASTES },
				}),
			},
		}),
		q(48830, {	-- Inquisitor Vethroz
			sym = {{"select","npcID",126946}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Inquisitor Vethroz slain
					provider = { "n", 126946 },	-- Inquisitor Vethroz
					coord = { 60.6, 48.0, ANTORAN_WASTES },
				}),
			},
		}),
		q(48828, {	-- Lieutenant Xakaar
			sym = {{"select","npcID",126254}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Lieutenant Xakaar slain
					provider = { "n", 126254 },	-- Lieutenant Xakaar <Hand of Svirax>
					coord = { 62.2, 53.4, ANTORAN_WASTES },
				}),
			},
		}),
		q(48983),	-- Mining Regulation
		petbattle(q(49057)),	-- Minixis
		q(47552, {	-- Mistress Il'thendra
			sym = {{"select","npcID",122947}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Mistress Il'thendra slain
					provider = { "n", 122947 },	-- Mistress Il'thendra
					coord = { 57.4, 33.4, ANTORAN_WASTES },
				}),
			},
		}),
		q(48875),	-- Mix It Up
		q(48783),	-- Nobody Expects Them
		q(49058),	-- One-of-Many
		q(49056),	-- Pilfer
		q(48467, {	-- Puscilla
			sym = {{"select","npcID",126040}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Puscilla slain
					provider = { "n", 126040 },	-- Puscilla
					coord = { 64.0, 20.8, ANTORAN_WASTES },
				}),
			},
		}),
		q(48833),	-- Ritual Completion
		q(48958, {	-- Ritual Interruption
			groups = {
				objective(1, {	-- 0/8 Banishment Stone Shard
					provider = { "i", 152465 },	-- Banishment Stone Shard
					crs = {
						127103,	-- Nether Acolyte
						127109,	-- Wrathguard Overseer
					},
				}),
				objective(2, {	-- 0/1 Banish the Everburning Doombringer
					provider = { "n", 127811 },	-- Everburning Doombringer
					coord = { 57.6, 16.0, ANTORAN_WASTES },
				}),
			},
		}),
		q(48526),	-- Scuttled
		q(48662),	-- Short Fuses
		q(48514),	-- Slumbering Behemoths
		q(48691, {	-- Soul Chain
			qi = 152971,	-- Talisman of the Prophet (PQI!)
			groups = {
				objective(1, {	-- 0/8 Broken Souls freed
					provider = { "n", 126944 },	-- Broken Soul
					coord = { 57.0, 32.2, ANTORAN_WASTES },
				}),
			},
		}),
		q(48358),	-- Supplies Needed: Empyrium
		q(48360),	-- Supplies Needed: Fiendish Leather
		q(48374),	-- Supplies Needed: Lightweave Cloth
		q(48640, {	-- The Immortal Squadron
			groups = {
				objective(1, {	-- 0/2 Immortal Netherwalker slain
					providers = {
						{ "n", 126244 },	-- Immortal Netherwalker
						{ "n", 127598 },	-- Immortal Netherwalker
					},
					coords = {
						{ 77.4, 72.6, ANTORAN_WASTES },
						{ 52.4, 44.6, ANTORAN_WASTES },
					},
				}),
				objective(2, {	-- 0/3 Immortal Squadron Fighters targeted
					provider = { "n", 127012 },	-- Immortal Squadron Fighter
					coord = { 79.2, 64.6, ANTORAN_WASTES },
				}),
				i(152657),	-- Target Designator (QI!)
			},
		}),
		q(48952),	-- Throw Them a Bone
		q(48827, {	-- Varga
			sym = {{"select","npcID",126208}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Varga slain
					provider = { "n", 126208 },	-- Varga
					coord = { 65.0, 51.2, ANTORAN_WASTES },
				}),
			},
		}),
		q(48466, {	-- Ven'orn
			sym = {{"select","npcID",126115}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Ven'orn slain
					provider = { "n", 126115 },	-- Ven'orn
					coord = { 63.2, 57.2, ANTORAN_WASTES },
				}),
			},
		}),
		q(48866, {	-- Void Warden Valsuran
			sym = {{"select","npcID",127300}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Void Warden Valsuran slain
					provider = { "n", 127300 },	-- Void Warden Valsuran
					coord = { 55.4, 21.8, ANTORAN_WASTES },
				}),
			},
		}),
		q(48465, {	-- Vrax'thul
			sym = {{"select","npcID",126199}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Vrax'thul slain
					provider = { "n", 126199 },	-- Vrax'thul
					coord = { 53.0, 36.4, ANTORAN_WASTES },
				}),
			},
		}),
		q(49053),	-- Watcher
		q(48836, {	-- Watcher Aival
			sym = {{"select","npcID",127291}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Watcher Aival slain
					provider = { "n", 127291 },	-- Watcher Aival
					coord = { 53.0, 29.0, ANTORAN_WASTES },
				}),
			},
		}),
		q(48624),	-- Who Let The Dogs Out?
		q(48349),	-- Work Order: Empyrium
		q(48359),	-- Work Order: Fiendish Leather
		q(48363),	-- Work Order: Florid Malachite
		q(48364),	-- Work Order: Hesselian
		q(48373),	-- Work Order: Lightweave Cloth
		q(48834, {	-- Worldsplitter Skuul
			sym = {{"select","npcID",127118}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Worldsplitter Skuul slain
					provider = { "n", 127118 },	-- Worldsplitter Skuul
					coord = { 51.0, 55.0, ANTORAN_WASTES },
				}),
			},
		}),
		q(48829, {	-- Wrath-Lord Yarez
			sym = {{"select","npcID",126338}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Wrath-Lord Yarez slain
					provider = { "n", 126338 },	-- Wrath-Lord Yarez
					coord = { 61.4, 65.0, ANTORAN_WASTES },
				}),
			},
		}),
	})),
});
