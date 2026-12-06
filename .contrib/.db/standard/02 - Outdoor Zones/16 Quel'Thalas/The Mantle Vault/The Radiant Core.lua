---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.THE_MANTLE_VAULT, {
	header(HEADERS.Faction, FACTION_THE_RADIANT_CORE, {
		icon = 7958109,
		groups = {
			faction(FACTION_THE_RADIANT_CORE),
			n(ACHIEVEMENTS, {
				ach(63678, {	-- Amani Tribe Champion
					minReputation = { FACTION_THE_RADIANT_CORE, 20 },
				}),
			}),
			title(1354, {	-- <Name> the Radiant
				minReputation = { FACTION_THE_RADIANT_CORE, 20 },
			}),
			--[[n(QUESTS, sharedData({
				qg = X,	-- X <Renown Quartermaster>
				coord = { X, Y, MAP.MIDNIGHT.THE_MANTLE_VAULT },
			}, bubbleDownRep(FACTION_THE_RADIANT_CORE, {
				{		-- RENOWN 1 --
				}, {	-- RENOWN 2 --
				}, {	-- RENOWN 3 --
				}, {	-- RENOWN 4 --
				}, {	-- RENOWN 5 --
				}, {	-- RENOWN 6 --
				}, {	-- RENOWN 7 --
				}, {	-- RENOWN 8 --
				}, {	-- RENOWN 9 --
				}, {	-- RENOWN 10 --
				}, {	-- RENOWN 11 --
				}, {	-- RENOWN 12 --
				}, {	-- RENOWN 13 --
				}, {	-- RENOWN 14 --
				}, {	-- RENOWN 15 --
				}, {	-- RENOWN 16 --
				}, {	-- RENOWN 17 --
				}, {	-- RENOWN 18 --
				}, {	-- RENOWN 19 --
				}, {	-- RENOWN 20 --
					------ Paragon ------
				},
			}))),
			n(VENDORS, {
				n(X, {	-- X <Renown Quartermaster>
					coord = { X, Y, MAP.MIDNIGHT.THE_MANTLE_VAULT },
					groups = bubbleDownRep(FACTION_THE_RADIANT_CORE, {
						{		-- RENOWN 1 --
						}, {	-- RENOWN 2 --
						}, {	-- RENOWN 3 --
						}, {	-- RENOWN 4 --
						}, {	-- RENOWN 5 --
						}, {	-- RENOWN 6 --
						}, {	-- RENOWN 7 --
						}, {	-- RENOWN 8 --
						}, {	-- RENOWN 9 --
						}, {	-- RENOWN 10 --
						}, {	-- RENOWN 11 --
						}, {	-- RENOWN 12 --
						}, {	-- RENOWN 13 --
						}, {	-- RENOWN 14 --
						}, {	-- RENOWN 15 --
						}, {	-- RENOWN 16 --
						}, {	-- RENOWN 17 --
						}, {	-- RENOWN 18 --
						}, {	-- RENOWN 19 --
						}, {	-- RENOWN 20 --
						},
					}),
				}),
			}),--]]
		},
	}),
});
