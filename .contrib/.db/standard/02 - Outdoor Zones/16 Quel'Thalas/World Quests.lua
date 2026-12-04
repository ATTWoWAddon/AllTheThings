---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(MAP.MIDNIGHT.QUELTHALAS, {
	n(WORLD_QUESTS, {
		-- Note: Opposite of TWW, Midnight kept the same IDs for Shards and Keys throughout the expansion
		currency(3310, {	-- Coffer Key Shard
			timeline = { ADDED_12_0_1_LAUNCH },
		}),
		currency(RESTORED_COFFER_KEY, {
			timeline = { ADDED_12_0_1_LAUNCH },
			cost = { { "c", 3310, 100 } },	-- 100x Coffer Key Shard
		}),
	}),
});
