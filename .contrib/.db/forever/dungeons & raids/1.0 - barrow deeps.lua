-----------------------------------------------------
--  D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------
instanceroot(78790, {	-- Barrow Deeps
	--lore = "",
	icon = 409547,
	--zoneTextAreaID = ,	-- Barrow Deeps
	--coord = { , MAP.AZSHARA },
	timeline = { TIMELINE.ADDED_1_60_1 },
	isRaid = true,
	lvl = 60,
	groups = {
		n(ACHIEVEMENTS, {
			ach(62035),	-- Conqueror of the Deeps
		}),
		n(FACTIONS, {
			faction(FACTION_FOREVER_THE_WATCHERS, {	-- The Watchers
				icon = 1394958,	-- inv_legion_faction_warden
			}),
		}),
		n(QUESTS, {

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
