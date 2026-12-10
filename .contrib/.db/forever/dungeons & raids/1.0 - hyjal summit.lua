-----------------------------------------------------
--  D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------
instanceroot(78789, {	-- Hyjal Summit
	--lore = "",
	icon = 409547,
	--zoneTextAreaID = ,	-- Hyjal Summit
	--coord = { , MAP.MOUNT_HYJAL },
	timeline = { TIMELINE.ADDED_1_60_1 },
	isRaid = true,
	lvl = 60,
	groups = {
		n(ACHIEVEMENTS, {
			ach(62034),	-- Conqueror of the Wilds
		}),
		n(QUESTS, {

		}),
		n(249790, {	-- Bandalar
			i(278509),	-- Vest of the Lightless Sky
		}),
		n(250070, {	-- Old Gloomlurker
			i(278416),	-- Belt of Faded Steps
			i(278514),	-- Shroud of Bygone Thrones
		}),
		n(250077, {	-- Kathris the Haunted
			i(279030),	-- Corrupted Pauldrons of the Harbinger
			i(279029),	-- Corrupted Pauldrons of the Sentinel
			i(279028),	-- Corrupted Pauldrons of the Warden
		}),
		n(250074, {	-- Tracker Stillwind
			i(279042),	-- Corrupted Boots of the Harbinger
			i(279041),	-- Corrupted Boots of the Sentinel
			i(279040),	-- Corrupted Boots of the Warden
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
