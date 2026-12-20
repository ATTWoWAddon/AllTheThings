---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------
maproot(SHADOWLANDS, ZERETH_MORTIS, {
	timeline = { ADDED_9_2_0 },
	groups = {
		n(WORLD_QUESTS, sharedData({
			sourceQuest = 64230,	-- Cyphers of the First Ones
			isWorldQuest = true,
		}, {
			q(65081, {	-- An Apple A Day
				coord = { 47.9, 88.7, ZERETH_MORTIS },
				groups = {
					objective(1, {	-- 0/1 Attack Crispin to dislodge apples
						provider = { "n", 182409 },	-- Crispin
						coord = { 48.8, 93.6, ZERETH_MORTIS },
					}),
					objective(2, {	-- 0/12 Catalyzed Apple
						providers = {
							{ "i", 187949 },	-- Catalyzed Apple
							{ "o", 373466 },	-- Catalyzed Apple
						},
						coord = { 47.1, 93.3, ZERETH_MORTIS },
						cr = 182409,	-- Crispin
					}),
				},
			}),
			q(65232, { coord = { 57.2, 66.5, ZERETH_MORTIS } }),	-- Annelid-ilation
			q(65119, {	-- Automa Ops
				coord = { 56.8, 32.7, ZERETH_MORTIS },
				groups = {
					objective(2, {	-- 0/1 Targeting Relic
						providers = {
							{ "i", 188137 },	-- Targeting Relic
							{ "o", 373505 },	-- Targeting Relic
						},
						coord = { 57.6, 32.2, ZERETH_MORTIS },
					}),
					objective(3, {	-- 0/100% Mawsworn forces destroyed
						providers = {
							{ "n", 181403 },	-- Mawsworn Inquisitor
							{ "n", 181407 },	-- Mawsworn Striker
							{ "n", 182430 },	-- Fettered Gunner
							{ "n", 181406 },	-- Mawsworn Provoker
							{ "n", 181408 },	-- Mawsworn Herald
							{ "n", 181064 },	-- Stygian Behemoth
							{ "n", 181044 },	-- Mawsworn Defiler
							{ "n", 181186 },	-- Mawsworn Oppressor
							{ "n", 185741 },	-- Stygian Behemoth
							{ "n", 181061 },	-- Mawsworn Plunderer
							{ "n", 185737 },	-- Mawsworn Oppressor <[BESTIARY CREATURE - CHANGE ME]>
							{ "n", 181412 },	-- Mawsworn Hulk
						},
					}),
				},
			}),
			q(65117, { coord = { 44.1, 30.8, ZERETH_MORTIS } }),	-- Bad Samples
			q(65230, { coord = { 47.4, 80.3, ZERETH_MORTIS } }),	-- Bot-any
			q(64974, {	-- Clean Up, Automa Aisle
				coord = { 57.6, 47.5, ZERETH_MORTIS },
				groups = {
					objective(1, {	-- 0/100% Plain of Actualization cleared
						providers = {
							{ "n", 181839 },	-- Defective Colossus
							{ "n", 181834 },	-- Defective Protector
							{ "n", 181862 },	-- Defective Reformatter
							{ "n", 181837 },	-- Surplus Protector
							{ "n", 181905 },	-- Surplus Protector
							{ "n", 178135 },	-- Failed Bulwark
							{ "n", 181838 },	-- Failed Colossus
							{ "n", 178134 },	-- Failed Protector
							{ "n", 181870 },	-- Malfunctioned Constructor
						},
					}),
					objective(2, {	-- 0/1 Malfunctioned Constructor slain
						provider = { "n", 181870 },	-- Malfunctioned Constructor
						coord = { 61.4, 42.8, ZERETH_MORTIS },
					}),
					objective(3, {	-- 0/1 Explosive Core
						providers = {
							{ "i", 187841 },	-- Explosive Core
							{ "o", 373529 },	-- Tranquil Concordance
						},
						coord = { 38.9, 48.5, ZERETH_MORTIS },
						cr = 181862,	-- Defective Reformatter
					}),
					i(187841),	-- Explosive Core
				},
			}),
			q(65244, { coord = { 42.1, 71.0, ZERETH_MORTIS } }),	-- Devourable
			q(64960, {	-- Feed the Annelids
				coord = { 56.8, 31.9, ZERETH_MORTIS },
				groups = {
					objective(1, {	-- 0/1 Irresistible Goop
						provider = { "i", 187816 },	-- Irresistible Goop
					}),
					objective(3, {	-- 0/1 Piece of Goop
						provider = { "i", 187820 },	-- Piece of Goop
						crs = {
							181685,	-- Tarachnid
							181687,	-- Tarachnid Hatchling
						},
					}),
				},
			}),
			q(65102, {	-- Fish Eyes
				coord = { 47.8, 64.0, ZERETH_MORTIS },
				groups = {
					objective(1, {	-- 0/1 Use Fishing Portal to capture Souldrinker
						provider = { "i", 187999 },	-- Fishing Portal
					}),
					objective(2, {	-- 0/6 Blind Souldrinker slain
						provider = { "n", 182686 },	-- Blind Souldrinker
						coord = { 47.6, 63.8, ZERETH_MORTIS },
					}),
					objective(3, {	-- 0/1 Octolus slain
						provider = { "n", 182690 },	-- Octolus <Lidless Corrupter>
						coord = { 47.4, 64.0, ZERETH_MORTIS },
					}),
					i(187999),	-- Fishing Portal
				},
			}),
			q(65089, {	-- Frog'it
				coord = { 60.0, 68.8, ZERETH_MORTIS },
				sym = { { "select", "objectID", 373561 } },	-- Forgotten Proto-Vault
				groups = {
					objective(1, {	-- 0/1 Bounding Bufonid mounted
						provider = { "i", 187987 },	-- Call Bounding Bufonid
					}),
					objective(2, {	-- 0/30 Stolen Amocite Symbols recovered
						provider = { "n", 181052 },	-- Stolen Amocite Symbol
					}),
				},
			}),
			q(65231, {	-- Plundered Knowledge
				coord = { 67.2, 39.1, ZERETH_MORTIS },
				groups = {
					objective(1, {	-- 0/12 Ancient Archive
						providers = {
							{ "i", 188522 },	-- Ancient Archive
							{ "o", 375663 },	-- Primeval Snare
						},
						coord = { 49.9, 47.1, ZERETH_MORTIS },
					}),
				},
			}),
			q(65115, {	-- Researching the Solution
				coord = { 44.6, 30.9, ZERETH_MORTIS },
				groups = {
					objective(1, {	-- 0/8 Enigmatic Scrolls
						providers = {
							{ "i", 188118 },	-- Enigmatic Scrolls
							{ "o", 373485 },	-- Enigmatic Scrolls
						},
						coords = {
							{ 40.2, 24.4, ZERETH_MORTIS },
							{ 40.4, 26.4, ZERETH_MORTIS },
							{ 41.3, 23.8, ZERETH_MORTIS },
							{ 42.0, 26.5, ZERETH_MORTIS },
							{ 42.3, 23.8, ZERETH_MORTIS },
							{ 42.9, 27.7, ZERETH_MORTIS },
							{ 43.0, 26.3, ZERETH_MORTIS },
							{ 43.4, 22.1, ZERETH_MORTIS },
							{ 43.4, 23.7, ZERETH_MORTIS },
							{ 44.2, 27.1, ZERETH_MORTIS },
						},
					}),
					objective(2, {	-- 0/12 Warped Creatures slain
						providers = {
							{ "n", 181112 },	-- Warped Mastermind
							{ "n", 181114 },	-- Warped Pack Hunter
							{ "n", 181116 },	-- Dematerializing Worldeater
							{ "n", 182798 },	-- Twisted Warpcrafter
							{ "n", 181113 },	-- Warped Orb Smasher
							{ "n", 181115 },	-- Engorged Mite
							{ "n", 182728 },	-- Twisted World Burster
						},
					}),
				},
			}),
			q(65262, { coord = { 43.5, 63.7, ZERETH_MORTIS } }),	-- Save the Vombata
			q(65252, { coord = { 37.9, 39.9, ZERETH_MORTIS } }),	-- Stomp It Now
			q(65234, {	-- Sweet On Them
				coord = { 63.0, 58.0, ZERETH_MORTIS },
				groups = {
					objective(1, {	-- 0/40 Hexagonal Nectar
						providers = {
							{ "i", 188529 },	-- Hexagonal Nectar
							{ "o", 373616 },	-- Ripening Nectar
						},
						coords = {
							{ 61.9, 59.9, ZERETH_MORTIS },
							{ 62.4, 56.7, ZERETH_MORTIS },
							{ 62.4, 61.0, ZERETH_MORTIS },
							{ 63.4, 60.8, ZERETH_MORTIS },
							{ 63.7, 59.1, ZERETH_MORTIS },
							{ 63.9, 62.1, ZERETH_MORTIS },
							{ 64.0, 57.4, ZERETH_MORTIS },
							{ 64.5, 60.3, ZERETH_MORTIS },
						},
					}),
				},
			}),
		})),
		n(WORLD_QUESTS, sharedData({ isWorldQuest = true, sourceQuests = { 64230 }, sharedDescription = "Requires Cachial" }, {
			q(65406, { coord = { 65.7, 41.0, ZERETH_MORTIS } }),	-- Connecting It All
			q(65417, { coord = { 55.0, 48.0, ZERETH_MORTIS } }),	-- Connecting It All
			q(65416, { coord = { 53.0, 45.6, ZERETH_MORTIS } }),	-- Connecting It All
			q(65408, { coord = { 53.2, 86.8, ZERETH_MORTIS } }),	-- Pattern Recognition
			q(65402, { coord = { 32.0, 52.6, ZERETH_MORTIS } }),	-- Pattern Recognition
			q(65407, { coord = { 52.4, 57.1, ZERETH_MORTIS } }),	-- Pattern Recognition
			q(65414, { coord = { 63.1, 36.5, ZERETH_MORTIS } }),	-- Perplexing Problem
			q(65415, { coord = { 47.6, 39.0, ZERETH_MORTIS } }),	-- Perplexing Problem
			q(65405, { coord = { 57.2, 65.7, ZERETH_MORTIS } }),	-- Perplexing Problem
			q(65412, { coord = { 51.3, 25.8, ZERETH_MORTIS } }),	-- Puzzling It Out
			q(65413, { coord = { 55.9, 84.0, ZERETH_MORTIS } }),	-- Puzzling It Out
			q(65404, { coord = { 59.1, 36.7, ZERETH_MORTIS } }),	-- Puzzling It Out
			q(65410, { coord = { 55.7, 50.0, ZERETH_MORTIS } }),	-- Puzzling Situation
			q(65411, { coord = { 35.2, 59.1, ZERETH_MORTIS } }),	-- Puzzling Situation
			q(65403, { coord = { 38.4, 70.4, ZERETH_MORTIS } }),	-- Puzzling Situation
		})),
	},
});
