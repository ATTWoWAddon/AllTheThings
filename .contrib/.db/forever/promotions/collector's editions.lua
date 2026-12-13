---------------------------------------------------
--     P R O M O T I O N S   M O D U L E     --
---------------------------------------------------
root(ROOTS.Promotions, n(COLLECTORS_EDITION, bubbleDownSelf({ u = REAL_MONEY }, {
	n(WORLD_OF_WARCRAFT_FOREVER_COLLECTORS, {
		description = "These rewards are available to anyone who purchased a World of Warcraft: Forever Skyborne Heroic Pack, Skyborne Epic Pack or Warcraft Forever Collection.",
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			n(HEROIC_EDITION, {	-- Skyborne Heroic Pack
				i(280544),	-- Cerulean Prideclaw (MOUNT!)
				iensemble(271755),	-- Ensemble: Shen'dorei Skyseer's Garb (COSMETIC!)
				i(280740),	-- Shen'dorei Windwell (TOY!)
				i(280623),	-- Veteran Adventurer's Rucksack (COSMETIC!)
			}),
			n(EPIC_EDITION, {	-- Skyborne Epic Pack
				i(281168),	-- Diablo Stone (PET!)
				iensemble(279182),	-- Ensemble: Veteran Adventurer's Outdoor Wear (COSMETIC!)
				i(280404),	-- Lordaeron Forever Tabard (COSMETIC!)
				i(280614),	-- Pachimari (PET!)
				i(281166),	-- Panda Collar (PET!)
				i(280729),	-- Shen'dorei Tabard (COSMETIC!)
				i(280611),	-- Veteran Adventurer's Loyal Companion (MOUNT!)
				i(281167),	-- Zergling Leash (PET!)
			}),
		},
	}),
	expansion(EXPANSION.CLASSIC, {
		n(REWARDS, {
			timeline = { TIMELINE.REMOVED_1_60_1 },
			description = "These rewards were made available to anyone who purchased an original Collector's Edition of World of Warcraft.\n\nThere may still be copies online, but expect to lose a sizable chunk of real world currency for it.",
			groups = {
				i(13584),	-- Mini Diablo (PET!)
				i(13583),	-- Panda Cub (PET!)
				i(13582),	-- Zergling (PET!)
			},
		}),
	}),
})));
