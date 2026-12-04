---------------------------------------------------
--          Z O N E S           M O D U L E      --
---------------------------------------------------

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.SILVERMOON_CITY, {
	o(549189, {	-- The Great Vault
		coord = { 50.3, 65.1, MAP.MIDNIGHT.SILVERMOON_CITY },
		groups = {
			i(258556, {timeline = { ADDED_12_0_1_SEASONSTART, REMOVED_12_1_0 }}),	-- Thalassian Token of Merit (S1)
			i(269862, {timeline = { ADDED_12_1_0, REMOVED_12_2_0 }}),	-- Thalassian Token of Merit (S2)
			i(284394, {timeline = { ADDED_12_2_0, REMOVED_13_0_0 }}),	-- Thalassian Token of Merit (S3)
		},
	}),
});
