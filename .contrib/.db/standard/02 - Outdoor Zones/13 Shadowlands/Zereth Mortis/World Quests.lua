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
				qi = 187949,	-- Catalyzed Apple (QI!)
			}),
			q(65232, { coord = { 57.2, 66.5, ZERETH_MORTIS } }),	-- Annelid-ilation
			q(65119, {	-- Automa Ops
				coord = { 56.8, 32.7, ZERETH_MORTIS },
				groups = {
					o(373505, {	-- Targeting Relic
						coord = { 57.6, 32.2, ZERETH_MORTIS },
						groups = { i(188137) },	-- Targeting Relic (QI!)
					}),
				},
			}),
			q(65117, { coord = { 44.1, 30.8, ZERETH_MORTIS } }),	-- Bad Samples
			q(65230, { coord = { 47.4, 80.3, ZERETH_MORTIS } }),	-- Bot-any
			q(64974, {	-- Clean Up, Automa Aisle
				coord = { 57.6, 47.5, ZERETH_MORTIS },
				groups = { i(187841) },	-- Explosive Core
			}),
			q(65244, { coord = { 42.1, 71.0, ZERETH_MORTIS } }),	-- Devourable
			q(64960, {	-- Feed the Annelids
				coord = { 56.8, 31.9, ZERETH_MORTIS },
				qis = {
					187816,	-- Irresistible Goop (QI!)
					187820,	-- Piece of Goop (QI!)
				},
			}),
			q(65102, {	-- Fish Eyes
				coord = { 47.8, 64.0, ZERETH_MORTIS },
				groups = { i(187999) },	-- Fishing Portal
			}),
			q(65089, {	-- Frog'it
				coord = { 60.0, 68.8, ZERETH_MORTIS },
				sym = { { "select", "objectID", 373561 } },	-- Forgotten Proto-Vault
				qi = 187987,	-- Call Bounding Bufonid (QI!)
			}),
			q(65231, {	-- Plundered Knowledge
				coord = { 67.2, 39.1, ZERETH_MORTIS },
				qi = 188522,	-- Ancient Archive (QI!)
			}),
			q(65115, {	-- Researching the Solution
				coord = { 44.6, 30.9, ZERETH_MORTIS },
				qi = 188118,	-- Enigmatic Scrolls (QI!)
			}),
			q(65262, { coord = { 43.5, 63.7, ZERETH_MORTIS } }),	-- Save the Vombata
			q(65252, { coord = { 37.9, 39.9, ZERETH_MORTIS } }),	-- Stomp It Now
			q(65234, {	-- Sweet On Them
				coord = { 63.0, 58.0, ZERETH_MORTIS },
				qi = 188529,	-- Hexagonal Nectar (QI!)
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
