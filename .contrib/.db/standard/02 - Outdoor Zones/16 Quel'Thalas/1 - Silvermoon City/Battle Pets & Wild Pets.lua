---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local INTERACT_WITH_TO_REMOVE_STACKS_OF_BARRIER_INTEGRITY_DESCRIPTION = createLocalizationString({
	readable = "Interact with to remove stacks of Barrier Integrity while dodging arcane swirls, after...",
	constant = "INTERACT_WITH_TO_REMOVE_STACKS_OF_BARRIER_INTEGRITY_DESCRIPTION",
	export = true,
	text = {
		en = "Interact with to remove stacks of Barrier Integrity while dodging arcane swirls, after 100 removed stacks, interact with J'imothy to get the pet. Despawns and reappears elsewhere after a minute, multiple people can participate.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "一边躲避奥术旋涡，一边与其互动以移除“屏障完整度”层数；移除 100 层后，与吉莫希互动即可获得该宠物。它会在一分钟后消失并在其他地方重新出现，多名玩家可以共同参与。",
		-- TODO: tw = "",
	},
});

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.SILVERMOON_CITY, {
	filter(BATTLE_PETS, {
		i(258660, {	-- Silvermoon Broom (PET!)
			crs = { 254885 },	-- Silvermoon Broom
			coords = {	-- Do not separate currently added coords. These are per spotted pet that wanders between these. If you find a new one, just add below.
				-- Falconwing Square, swipes the floor between these 4 points around the structure
				{ 28.7, 75.6, MAP.MIDNIGHT.SILVERMOON_CITY },
				{ 29.0, 81.4, MAP.MIDNIGHT.SILVERMOON_CITY },
				{ 31.8, 81.2, MAP.MIDNIGHT.SILVERMOON_CITY },
				{ 32.4, 75.4, MAP.MIDNIGHT.SILVERMOON_CITY },
				--
			},
		}),
		n(273760, {	-- Ensorcelled Cryptid
			description = INTERACT_WITH_TO_REMOVE_STACKS_OF_BARRIER_INTEGRITY_DESCRIPTION,
			coords = {
				{ 28.8, 46.7, MAP.MIDNIGHT.SILVERMOON_CITY },
				{ 51.3, 53.8, MAP.MIDNIGHT.SILVERMOON_CITY },
				{ 58.3, 41.9, MAP.MIDNIGHT.SILVERMOON_CITY },
			},
			timeline = { ADDED_12_1_0 },
			groups = {
				n(273762, {	--  J'imothy
					i(282417),	-- Stubby Whistle (PET!)
				}),
			},
		}),
	}),
});
