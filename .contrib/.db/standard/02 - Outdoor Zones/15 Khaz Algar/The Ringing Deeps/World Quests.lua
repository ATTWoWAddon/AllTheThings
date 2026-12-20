---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(KHAZ_ALGAR, THE_RINGING_DEEPS, {
	n(WORLD_QUESTS, {
		sourceQuests = {
			79197,	-- Surface Bound
			TWW_ACCOUNT_CAMPAIGN_QUEST,
		},
		groups = bubbleDownFiltered({
			isWorldQuest = true,
		},FILTERFUNC_questID,{
			petbattle(q(82293, {	-- The Power of Friendship
				provider = { "n", 223444 },	-- Friendhaver Grem
				coord = { 61.6, 37.6, THE_RINGING_DEEPS },
			})),
			petbattle(q(82300, {	-- Major Malfunction
				provider = { "n", 222535 },	-- Haywire Servobot
				coord = { 66.9, 58.1, THE_RINGING_DEEPS },
			})),
			pvp(q(80208, {	-- Digging into Trouble
				coord = { 61.7, 82.0, THE_RINGING_DEEPS },
			})),
			pvp(q(80323, {	-- Foggy Faceoff
				coord = { 64.9, 51.2, THE_RINGING_DEEPS },
			})),
			q(82552, {	-- All Worked Up
				coord = { 47.0, 20.5, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/100% Earthenworks Disruptions Thwarted
						providers = {
							{ "n", 219635 },	-- High Speaker's Construct <Disciple of Eirich>
							{ "n", 212884 },	-- Dogmatic Forgecaster <Disciple of Eirich>
							{ "n", 212878 },	-- Dogmatic Machine Speaker <Disciple of Eirich>
							{ "n", 212876 },	-- Dogmatic Soot-Seer <Disciple of Eirich>
							{ "n", 213951 },	-- Earthenwork Ironstrider
						},
					}),
				},
			}),
			q(82523, {	-- Candle Kingbreaker
				coord = { 64.3, 33.6, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/100% Liberate the Warrens
						providers = {
							{ "n", 213100 },	-- Oppressed Kobold
							{ "n", 212985 },	-- Waxtail Scavenger
							{ "n", 223956 },	-- KC: Pamphlet Delivered
						},
						coords = {
							{ 60.2, 30.8, THE_RINGING_DEEPS },
							{ 59.4, 34.8, THE_RINGING_DEEPS },
						},
						_nocoordshift = true,
					}),
					i(223896),	-- Liberated Scrap (QI!)
				},
			}),
			q(82256, {	-- Capturing the Cataract's Creatures
				coord = { 52.9, 47.8, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Ride the Cataloger's Disc
						provider = { "n", 223341 },	-- Cataloger's Disc
					}),
				},
			}),
			q(83715, {	-- Claimed Salvage
				coord = { 59.7, 80.6, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/12 Goblins Slain
						providers = {
							{ "n", 220744 },	-- Overworked Cook
							{ "n", 220756 },	-- Thirsty Salvager
							{ "n", 224759 },	-- Weary Laborer
							{ "n", 227374 },	-- Goblin Slain
						},
						coords = {
							{ 54.2, 76.8, THE_RINGING_DEEPS },
							{ 55.0, 77.6, THE_RINGING_DEEPS },
							{ 55.4, 78.4, THE_RINGING_DEEPS },
						},
						_nocoordshift = true,
					}),
					objective(2, {	-- 0/6 Ancient Titan Salvage
						providers = {
							{ "i", 226020 },	-- Ancient Titan Salvage
							{ "o", 455204 },	-- Salvage Crate
						},
					}),
				},
			}),
			q(81750, {	-- Cloud Farming
				coord = { 55.2, 71.3, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Summon your Skyriding Mount or mount Trained Shalewing
						providers = {
							{ "n", 209167 },	-- Green Dragon
							{ "n", 211776 },	-- Green Dragon
							{ "n", 218484 },	-- Red Drake
							{ "n", 208306 },	-- Faerie Drake
							{ "n", 209956 },	-- Faerie Drake
							{ "n", 217220 },	-- Red Drake
							{ "n", 221699 },	-- Trained Shalewing
						},
					}),
					objective(2, {	-- 0/30 Clouds farmed
						provider = { "n", 221515 },	-- Cloud Farmed
					}),
				},
			}),
			q(84429, {	-- Construct Containment
				coord = { 57.9, 37.9, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Slow and slay the Lava Laden Crystal Construct
						provider = { "n", 226968 },	-- Lava-Laden Crystal Construct
						coord = { 54.2, 37.6, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(82580, {	-- Courier Mission: Ore Recovery
				coord = { 64.8, 64.0, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Pick up an ore bucket
						provider = { "o", 449712 },	-- Pick up an ore bucket
						coord = { 60.5, 64.0, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					ach(40630),	-- For the Collective
					ach(40623),	-- I Only Need One Trip
				},
			}),
			q(83930, {	-- Deworming Solution
				coord = { 57.4, 39.5, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/12 Worms Slain
						providers = {
							{ "n", 215733 },	-- Deeps Larva
							{ "n", 215735 },	-- Deeps Spitter
							{ "n", 227802 },	-- Worm Slain
						},
						coords = {
							{ 52.4, 39.4, THE_RINGING_DEEPS },
							{ 54.4, 34.8, THE_RINGING_DEEPS },
						},
						_nocoordshift = true,
					}),
				},
			}),
			q(83538, {	-- Excavation Liberation
				coord = { 62.0, 84.9, THE_RINGING_DEEPS },
			}),
			q(83537, {	-- Geothermal Gem Treatment
				coord = { 41.5, 20.3, THE_RINGING_DEEPS },
			}),
			q(82238, {	-- Lava Glob Lobbin'
				coord = { 52.2, 16.7, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/8 Cinderbud Destroyed
						provider = { "i", 222963 },	-- Lava Globs
					}),
					i(222963),	-- Lava Globs (QI!)
				},
			}),
			q(83079, {	-- Mineral Buildup
				coord = { 45.8, 42.8, THE_RINGING_DEEPS },
			}),
			q(81656, {	-- Nothing to Waste
				coord = { 59.2, 52.2, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/12 Skardyn slain
						providers = {
							{ "n", 215842 },	-- Skardyn Reaver
							{ "n", 215844 },	-- Skardyn Devastator
							{ "n", 221307 },	-- Voidstone Behemoth
							{ "n", 215843 },	-- Skardyn Degenerator
							{ "n", 220273 },	-- Rampaging Blight <Evolved Monstrosity>
							{ "n", 221346 },	-- Skardyn Slain
						},
					}),
					objective(2, {	-- 0/6 Mining Tools
						providers = {
							{ "i", 219468 },	-- Mining Tools
							{ "o", 419657 },	-- Abandoned Tools
						},
					}),
				},
			}),
			q(82518, {	-- Pipe Patcher
				coord = { 51.1, 33.9, THE_RINGING_DEEPS },
			}),
			q(83101, {	-- Reaching for Resources
				coord = { 55.2, 50.8, THE_RINGING_DEEPS },
				groups = {
					ach(40507),	-- Hanging Tight
				},
			}),
			q(81767, {	-- Scrounge that Scrap!
				coord = { 68.8, 44.5, THE_RINGING_DEEPS },
			}),
			q(81811, {	-- Skyrider Racing - Cataract River Cruise
				coord = { 64.8, 64.0, THE_RINGING_DEEPS },
			}),
			q(81810, {	-- Skyrider Racing - Chittering Concourse
				coord = { 67.8, 34.8, THE_RINGING_DEEPS },
			}),
			q(81807, {	-- Skyrider Racing - Earthenworks Weave
				coord = { 40.9, 11.3, THE_RINGING_DEEPS },
			}),
			q(81813, {	-- Skyrider Racing - Opportunity Point Amble
				coord = { 63.3, 75.0, THE_RINGING_DEEPS },
			}),
			q(81808, {	-- Skyrider Racing - Ringing Deeps Ramble
				coord = { 42.3, 27.4, THE_RINGING_DEEPS },
			}),
			q(81812, {	-- Skyrider Racing - Taelloch Twist
				coord = { 66.6, 68.7, THE_RINGING_DEEPS },
			}),
			q(83080, {	-- Taelloch Cleanup
				coord = { 64.8, 58.3, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/100% Kill skardyn and collect earthen memory gems
						providers = {
							{ "o", 452199 },	-- Earthen Memory Gem Fragment
							{ "n", 223416 },	-- Tainted Fragment
						},
						coords = {
							{ 59.4, 58.1, THE_RINGING_DEEPS },
							{ 60.0, 58.2, THE_RINGING_DEEPS },
						},
						_nocoordshift = true,
					}),
				},
			}),
			q(83028, {	-- Thieving Snufflers
				coord = { 53.7, 34.9, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/6 Pilfered Cinderbrew recovered
						provider = { "n", 225339 },	-- Pilfered Cinderbrew
					}),
					objective(2, {	-- 0/12 Sweetsnuffler slain
						provider = { "n", 219799 },	-- Sweetsnuffler
						coord = { 49.4, 34.8, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(83048, {	-- Wayward Walkers
				coord = { 42.3, 31.4, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/8 Lost Cogwalker returned
						provider = { "n", 225375 },	-- Lost Cogwalker
						coord = { 39.2, 36.8, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(82519, {	-- You Go Take Candle
				coord = { 58.8, 24.9, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/12 Flickerflame Candle
						providers = {
							{ "i", 210878 },	-- Flickerflame Candle
							{ "o", 411755 },	-- Flickerflame Candles
						},
						crs = {
							212515,	-- Flickerflame Scrabbler
							212524,	-- Flickerflame Candlekeeper
							212528,	-- Flickerflame Geomancer
							212536,	-- Flickerflame Kobold
							212542,	-- Flickerflame Overseer
							212548,	-- Flickerflame Enforcer
							212629,	-- Flickerflame Sticker
							219341,	-- Flickerflame Candleflyer
						},
					}),
				},
			}),
			--
			q(81691, {	-- Special Assignment: Shadows Below
				coord = { 68.2, 48.4, THE_RINGING_DEEPS },
				groups = {
					objective(2, {	-- 0/1 Radiant Fuel Cache
						providers = {
							{ "i", 224913 },	-- Radiant Fuel Cache
							{ "o", 451222 },	-- Radiant Fuel Cache
						},
						coord = { 63.1, 49.5, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(3, {	-- 0/1 Radiant Fuel Cache
						providers = {
							{ "i", 224941 },	-- Radiant Fuel Cache
							{ "o", 446580 },	-- Radiant Fuel Cache
						},
						coord = { 65.2, 49.9, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(7, {	-- 0/10 Trapped Emergency Militia slain
						provider = { "n", 223938 },	-- Trapped Emergency Militia
						coord = { 62.8, 52.0, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(12, {	-- 0/1 Droghung slain
						provider = { "n", 221316 },	-- Droghung <The Shadow Below>
						coord = { 63.4, 48.2, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(13, {	-- 0/45 Radiant Fuel Shard
						provider = { "i", 224292 },	-- Radiant Fuel Shard
						crs = {
							221518,	-- Deathspore Bud
							224788,	-- Coalesced Shadeling
						},
					}),
					i(219522),	-- Radiant Fuel Crystal (QI!)
				},
			}),
			q(82155, {	-- Special Assignment: Shadows Below
				-- coord = { x, y, THE_RINGING_DEEPS },
			}),
			q(83229, {	-- Special Assignment: When the Deeps Stir
				coord = { 52.9, 14.7, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/4 Awakened Elementals defeated
						providers = {
							{ "n", 225894 },	-- Awakened Sulfuric Devastator
							{ "n", 225895 },	-- Awakened Flamecoil Serpent
							{ "n", 225896 },	-- Awakened Volcanic Fury
							{ "n", 225898 },	-- Awakened Colossus
						},
						coords = {
							{ 52.4, 10.0, THE_RINGING_DEEPS },
							{ 45.8, 11.4, THE_RINGING_DEEPS },
							{ 44.8, 9.0, THE_RINGING_DEEPS },
							{ 48.8, 16.8, THE_RINGING_DEEPS },
						},
						_nocoordshift = true,
					}),
				},
			}),
			q(82156, {	-- Special Assignment: When the Deeps Stir
				-- coord = { x, y, THE_RINGING_DEEPS },
			}),
		}),
	}),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.TWW, {
	m(KHAZ_ALGAR, {
		m(THE_RINGING_DEEPS, {
			n(WORLD_QUESTS, {
				q(83501),	-- Triggers with 'Hanging Tight' (achievementID 40507)
			}),
		}),
	}),
}));
