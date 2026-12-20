---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------
maproot(BROKEN_ISLES, ARGUS, EREDATH, {
	n(WORLD_QUESTS, sharedData({
		isWorldQuest = true,
	}, {
		q(48729, {	-- Ataxon
			sym = {{"select","npcID",126887}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Ataxon slain
					provider = { "n", 126887 },	-- Ataxon
					coord = { 30.2, 40.4, EREDATH },
				}),
			},
		}),
		q(48701, {	-- Baruut the Bloodthirsty
			sym = {{"select","npcID",126862}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Baruut the Bloodthirsty slain
					provider = { "n", 126862 },	-- Baruut the Bloodthirsty
					coord = { 43.8, 60.2, EREDATH },
				}),
			},
		}),
		q(47705),	-- Behind Legion Lines
		q(49047),	-- Bucky
		q(48101),	-- Bully Pulpit
		q(47456),	-- Calming the Void
		q(48727, {	-- Captain Faruq
			sym = {{"select","npcID",126869}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Captain Faruq slain
					provider = { "n", 126869 },	-- Captain Faruq
					coord = { 27.2, 30.4, EREDATH },
				}),
			},
		}),
		q(48739, {	-- Commander Xethgar
			sym = {{"select","npcID",126910}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Commander Xethgar slain
					provider = { "n", 126910 },	-- Commander Xethgar
					coord = { 56.6, 14.8, EREDATH },
				}),
			},
		}),
		q(48096, {	-- Core Mechanics
			groups = {
				objective(1, {	-- 0/8 Crystalline Construct Core
					provider = { "i", 152689 },	-- Crystalline Construct Core
					crs = {
						122353,	-- Ancient Argus Construct
						122368,	-- Haywire Argus Construct
					},
				}),
				objective(2, {	-- 0/8 Damaged Argus Construct slain
					provider = { "n", 128357 },	-- Damaged Argus Construct
					coord = { 54.6, 64.4, EREDATH },
				}),
			},
		}),
		q(48095),	-- Dark Experimentation
		q(49051),	-- Corrupted Blood of Argus
		q(48722, {	-- Feasel the Muffin Thief
			sym = {{"select","npcID",126864}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Feasel the Muffin Thief slain
					provider = { "n", 126864 },	-- Feasel the Muffin Thief
					coord = { 41.2, 11.8, EREDATH },
				}),
			},
		}),
		q(47135),	-- For Their Own Good
		q(48098),	-- Garden Pests
		q(48097, {	-- Gatekeeper's Review: Cunning
			groups = {
				objective(1, {	-- 0/1 Fragment of Acuity
					providers = {
						{ "i", 151126 },	-- Fragment of Acuity
						{ "o", 276395 },	-- Cache of Acuity
						{ "o", 271668 },	-- Cache of Acuity
					},
				}),
				objective(2, {	-- 0/1 Fragment of Wit
					providers = {
						{ "i", 151127 },	-- Fragment of Wit
						{ "o", 276396 },	-- Cache of Wit
						{ "o", 271669 },	-- Cache of Wit
					},
				}),
				objective(3, {	-- 0/1 Fragment of Guile
					providers = {
						{ "i", 151128 },	-- Fragment of Guile
						{ "o", 276397 },	-- Cache of Guile
						{ "o", 271670 },	-- Cache of Guile
					},
				}),
			},
		}),
		q(48103),	-- Gatekeeper's Review: Tenacity
		petbattle(q(49049)),	-- Gloamwing
		q(48731, {	-- Herald of Chaos
			sym = {{"select","npcID",126896}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Herald of Chaos slain
					provider = { "n", 126896 },	-- Herald of Chaos
					coord = { 35.8, 58.8, EREDATH },
				}),
			},
		}),
		q(48175),	-- Hidden in the Hollows
		q(48099),	-- Hostile Echology
		q(48737, {	-- Instructor Tarahna
			sym = {{"select","npcID",126900}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Instructor Tarahna slain
					provider = { "n", 126900 },	-- Instructor Tarahna
					coord = { 61.8, 50.2, EREDATH },
				}),
			},
		}),
		q(48733, {	-- Jed'hin Champion Vorusk
			sym = {{"select","npcID",126899}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Jed'hin Champion Vorusk slain
					provider = { "n", 126899 },	-- Jed'hin Champion Vorusk
					coord = { 48.2, 40.8, EREDATH },
				}),
			},
		}),
		q(48386),	-- Jed'hin Tournament
		q(48698, {	-- Kaara the Pale
			sym = {{"select","npcID",126860}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Kaara the Pale slain
					provider = { "n", 126860 },	-- Kaara the Pale
					coord = { 37.8, 54.8, EREDATH },
				}),
			},
		}),
		q(49052),	-- Mar'cuus
		q(47828, {	-- Memories of the Fallen
			groups = {
				objective(1, {	-- 0/30 Crystallized Memory
					providers = {
						{ "i", 151555 },	-- Crystallized Memory
						{ "o", 272010 },	-- Crystallized Memory
					},
				}),
				o(272009, {	-- Preserved Crystal Collection
					i(151555),	-- Crystallized Memory (QI!)
				}),
			},
		}),
		q(48106),	-- No Love Lost
		q(48734, {	-- Overseer Y'Beda
			sym = {{"select","npcID",124440}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Overseer Y'Beda slain
					provider = { "n", 124440 },	-- Overseer Y'Beda
					coord = { 58.8, 37.8, EREDATH },
				}),
			},
		}),
		q(48736, {	-- Overseer Y'Morna
			sym = {{"select","npcID",125498}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Overseer Y'Morna slain
					provider = { "n", 125498 },	-- Overseer Y'Morna
					coord = { 60.6, 29.8, EREDATH },
				}),
			},
		}),
		q(48735, {	-- Overseer Y'Sorna
			sym = {{"select","npcID",125497}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Overseer Y'Sorna slain
					provider = { "n", 125497 },	-- Overseer Y'Sorna
					coord = { 56.8, 28.2, EREDATH },
				}),
			},
		}),
		q(48105, {	-- Peer Review
			groups = {
				objective(1, {	-- 0/1 Talk to Y'mera
					provider = { "n", 123413 },	-- Archmage Y'mera
					coord = { 63.2, 39.8, EREDATH },
				}),
				objective(2, {	-- 0/10 Ancient Augari Essence
					providers = {
						{ "n", 128358 },	-- Resonating Augari Novitiate
						{ "n", 128359 },	-- Resonating Augari Summoner
						{ "n", 128360 },	-- Ancient Augari Essence
					},
					coords = {
						{ 62.6, 43.2, EREDATH },
						{ 63.0, 49.6, EREDATH },
					},
				}),
				objective(3, {	-- 0/1 Y'mera's Attuning Crystal
					provider = { "i", 153249 },	-- Y'mera's Attuning Crystal
				}),
			},
		}),
		q(47844, {	-- Recurring Madness
			groups = {
				objective(1, {	-- 0/1 Talk to Grand Lector Enaara
					provider = { "n", 123667 },	-- Grand Lector Enaara
					coord = { 43.2, 67.6, EREDATH },
				}),
				objective(2, {	-- 0/5 Void Manifestations cleansed
					provider = { "n", 124398 },	-- Void Manifestation
					coord = { 42.4, 68.0, EREDATH },
				}),
				objective(3, {	-- 0/1 Lightbound Crystal
					provider = { "i", 151570 },	-- Lightbound Crystal
				}),
			},
		}),
		q(48732, {	-- Sabuul
			sym = {{"select","npcID",126898}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Sabuul slain
					provider = { "n", 126898 },	-- Sabuul
					coord = { 43.8, 48.4, EREDATH },
				}),
			},
		}),
		q(48102, {	-- Scale Samples
			groups = {
				objective(1, {	-- 0/5 Delicate Panthara Scales
					provider = { "i", 152411 },	-- Delicate Panthara Scales
					coord = { 66.2, 52.4, EREDATH },
					cr = 123508,	-- Manafeeder Panthara
				}),
			},
		}),
		q(47858, {	-- Security: Engaged
			groups = {
				objective(1, {	-- 0/3 Household Vigilant activated
					provider = { "n", 125842 },	-- Household Vigilant
					coord = { 60.2, 33.6, EREDATH },
				}),
				objective(2, {	-- 0/3 Vigilant Power Crystal
					provider = { "i", 152357 },	-- Vigilant Power Crystal
					crs = {
						124430,	-- Vilefiend Tracker
						124432,	-- Antoran Drudge
						124435,	-- Antoran Fiendmaster
						124444,	-- Demonfly Acidmaw
						124448,	-- Antoran Despoiler
					},
				}),
			},
		}),
		q(49050),	-- Shadeflicker
		q(47833, {	-- Shadowcaster Voruun
			sym = {{"select","npcID",122838}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Shadowcaster Voruun slain
					provider = { "n", 122838 },	-- Shadowcaster Voruun
					coord = { 44.8, 71.4, EREDATH },
				}),
			},
		}),
		q(48740, {	-- Skreeg the Devourer
			sym = {{"select","npcID",126912}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Skreeg the Devourer slain
					provider = { "n", 126912 },	-- Skreeg the Devourer
					coord = { 49.8, 10.0, EREDATH },
				}),
			},
		}),
		q(48936, {	-- Slithon the Last
			sym = {{"select","npcID",126913}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Slithon the Last slain
					provider = { "n", 126913 },	-- Slithon the Last
					coord = { 48.6, 52.6, EREDATH },
				}),
			},
		}),
		petbattle(q(49048)),	-- Snozz
		q(48730, {	-- Sorolis the Ill-Fated
			sym = {{"select","npcID",126889}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Sorolis the Ill-Fated slain
					provider = { "n", 126889 },	-- Sorolis the Ill-Fated
					coord = { 70.2, 46.0, EREDATH },
				}),
			},
		}),
		q(48694, {	-- Soultwisted Monstrosity
			sym = {{"select","npcID",126815}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Soultwisted Monstrosity slain
					provider = { "n", 126815 },	-- Soultwisted Monstrosity
					coord = { 53.0, 67.8, EREDATH },
				}),
			},
		}),
		q(48100),	-- The Defense of Eredath
		q(48726, {	-- Turek the Lucid
			sym = {{"select","npcID",126868}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Turek the Lucid slain
					provider = { "n", 126868 },	-- Turek the Lucid
					coord = { 38.2, 64.6, EREDATH },
				}),
			},
		}),
		q(48728, {	-- Umbraliss
			sym = {{"select","npcID",126885}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Umbraliss slain
					provider = { "n", 126885 },	-- Umbraliss <Voidstalker Matriarch>
					coord = { 34.6, 37.2, EREDATH },
				}),
			},
		}),
		q(48725, {	-- Venomtail Skyfin
			sym = {{"select","npcID",126867}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Venomtail Skyfin slain
					provider = { "n", 126867 },	-- Venomtail Skyfin
					coord = { 33.6, 47.6, EREDATH },
				}),
			},
		}),
		q(48724, {	-- Vigilant Kuro
			sym = {{"select","npcID",126866}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Vigilant Kuro slain
					provider = { "n", 126866 },	-- Vigilant Kuro
					coord = { 63.6, 64.2, EREDATH },
				}),
			},
		}),
		q(48723, {	-- Vigilant Thanos
			sym = {{"select","npcID",126865}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Vigilant Thanos slain
					provider = { "n", 126865 },	-- Vigilant Thanos
					coord = { 36.4, 23.8, EREDATH },
				}),
			},
		}),
		q(48094, {	-- Void Clot
			groups = {
				i(152415),	-- Clotted Void Crystal (QI!)
			},
		}),
		q(48696, {	-- Wrangler Kravos
			sym = {{"select","npcID",126852}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Wrangler Kravos slain
					provider = { "n", 126852 },	-- Wrangler Kravos
					coord = { 55.2, 60.2, EREDATH },
				}),
			},
		}),
		q(48738, {	-- Zul'tan the Numerous
			sym = {{"select","npcID",126908}},	-- Select the WQ NPC
			groups = {
				objective(1, {	-- 0/1 Zul'tan the Numerous slain
					provider = { "n", 126908 },	-- Zul'tan the Numerous
					coord = { 66.4, 28.6, EREDATH },
				}),
			},
		}),
	})),
});
