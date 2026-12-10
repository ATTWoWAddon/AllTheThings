-----------------------------------------------------
--  D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------
instanceroot(78790, {	-- Barrow Deeps
	--lore = "",
	icon = 409547,
	zoneTextAreaIDs = {
		16871,	-- The Barrow Deeps
		17180,	-- The Barrow Deeps
	},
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
		n(259904, {	-- Elder Tangleclaw
			i(278669),	-- Blackmaw Chopper
			i(277175),	-- Corrupted Tangleclaw Shard
			i(278961),	-- Earthshaker Sabatons
			i(278947),	-- Hands of the Ancestors
			i(278962),	-- Omenfur Pelt
			i(278668),	-- The Tangleclaw
			i(278963),	-- Totem of Elders
		}),
		n(259902, {	-- Khalith the Dreadspinner
			i(279496),	-- Broodweaver's Sabatons
			i(277174),	-- Corrupted Dreadspinner Shard
			i(278934),	-- Dreadspun Legwraps
			i(278938),	-- Venomclasp Gauntlets
		}),
		n(259907, {	-- Amethrax
			i(277179),	-- Corrupted Amethrax Shard
			i(278662),	-- Garb of Endless Gleam
			i(278921),	-- Ring of Violet Diamonds
		}),
		n(259866, {	-- Well of Sorrow
			i(278931),	-- Breastplate of the Drowned Moon
			i(277178),	-- Corrupted Sorrowful Shard
		}),
		n(259867, {	-- Chillhowl
			i(277172),	-- Corrupted Chillhowl Shard
			i(278666),	-- Crystalstring Hornbow
			i(278657),	-- Deepwell Armguards
			i(18204),	-- Eskhandar's Pelt
			i(278611),	-- Legguards of Bitter Cold
			i(278656),	-- Snowrunners
			i(278616),	-- Winterhide Cinch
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
