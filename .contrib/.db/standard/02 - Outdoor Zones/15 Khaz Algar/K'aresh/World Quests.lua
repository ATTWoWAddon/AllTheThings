---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local ONLY_THE_FIRST_BAG_OF_THE_WEEK_ON_DESCRIPTION = createLocalizationString({
	readable = "Only the first Bag of the Week on your entire B.Net Account can contain a Pet or a Mount!",
	constant = "ONLY_THE_FIRST_BAG_OF_THE_WEEK_ON_DESCRIPTION",
	export = true,
	text = {
		en = "|cFFE50D12Only the first Bag of the Week on your entire B.Net Account can contain a Pet or a Mount!|r",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|cFFE50D12整个战网账号每周只有第一个袋子可能开出宠物或坐骑！|r",
		-- TODO: tw = "",
	},
});

maproot(KHAZ_ALGAR, KARESH, {
	n(WORLD_QUESTS, {
		groups = bubbleDownFiltered({
			isWorldQuest = true,
		},FILTERFUNC_questID,{
			header(HEADERS.Achievement, 42737, {	-- Capstoned
				q(89294, {	-- Special Assignment: Aligned Views
					coord = { 77.2, 48.9, KARESH },
					groups = {
						objective(3, {	-- 0/30 Wastelanders slain
							providers = {
								{ "n", 243371 },	-- Sufaadi Pactspeaker
								{ "n", 243372 },	-- Sufaadi Headhunter
								{ "n", 243373 },	-- Sufaadi Enforcer
							},
							coords = {
								{ 77.2, 49.0, KARESH },
								{ 77.0, 49.4, KARESH },
							},
						}),
						i(244842, {	-- Fabled Veteran's Cache
							sym = {	-- [K'aresh Zone Rewards content]
								{"select","mapID",KARESH},{"pop"},
								{"where","headerID",ZONE_REWARDS},{"pop"},
								{"where","headerID",ARMOR},{"finalize"},

								{"select","mapID",KARESH},{"pop"},
								{"where","headerID",ZONE_REWARDS},{"pop"},
								{"where","headerID",WEAPONS},
							},
						}),
					},
				}),
				q(89293, {	-- Special Assignment: Overshadowed
					coord = { 56.3, 27.3, KARESH },
					groups = {
						objective(2, {	-- 0/1 Shadowguard Sentinel Duwal slain
							provider = { "n", 242707 },	-- Shadowguard Sentinel Duwal
							coord = { 58.4, 28.2, KARESH },
						}),
						objective(3, {	-- 0/1 Shadowguard Sentinel Za'drin slain
							provider = { "n", 242705 },	-- Shadowguard Sentinel Za'drin
							coord = { 61.4, 28.0, KARESH },
						}),
						i(244842, {	-- Fabled Veteran's Cache
							sym = {	-- [K'aresh Zone Rewards content]
								{"select","mapID",KARESH},{"pop"},
								{"where","headerID",ZONE_REWARDS},{"pop"},
								{"where","headerID",ARMOR},{"finalize"},

								{"select","mapID",KARESH},{"pop"},
								{"where","headerID",ZONE_REWARDS},{"pop"},
								{"where","headerID",WEAPONS},
							},
						}),
					},
				}),
			}),
			pvp(q(89241, {	-- Up and Up
				coord = { 72.6, 12.4, KARESH },
			})),
			q(85855, {	-- Anything to Declare?
				coord = { 55.1, 63.4, KARESH },
				groups = {
					objective(1, {	-- 0/100% Help out at the docks
						providers = {
							{ "o", 499296 },	-- Unchecked Cargo
							{ "n", 233761 },	-- Rambunctious Dust
						},
						coord = { 54.2, 63.7, KARESH },
					}),
				},
			}),
			q(85460, {	-- Ecological Succession
				coord = { 74.1, 32.6, KARESH },
				isWeekly = true,	-- TODO: remove after Blizzard fix it flag
				groups = {
					objective(1, {	-- 0/100% Help the Oasis
						provider = { "n", 234845 },	-- Sthaarbs <the Mindroiler>
						coord = { 74.0, 32.6, KARESH },
					}),
					objective(3, {	-- 0/1 Return anima from a devourer assault
						provider = { "n", 234845 },	-- Sthaarbs <the Mindroiler>
						coord = { 74.0, 32.6, KARESH },
					}),
					objective(4, {	-- 0/1 Watering Jug
						providers = {
							{ "i", 232323 },	-- Watering Jug
							{ "o", 483713 },	-- Watering Jug
						},
					}),
					i(241353),	-- Hydrobite (QI!)
					--
					i(245611, {	-- Wriggling Pinnacle Cache
						description = ONLY_THE_FIRST_BAG_OF_THE_WEEK_ON_DESCRIPTION,
						sym = {	-- K'aresh Zone Reward
							{"select","mapID",KHAZ_ALGAR},{"pop"},
							{"where","mapID",KARESH},{"pop"},
							{"where","headerID",ZONE_REWARDS},{"pop"},
						},
						groups = {
							i(245274),	-- Cerulean Lapbug (PET!)
							i(245273),	-- Copper Lapbug (PET!)
							i(242734),	-- Curious Slateback (MOUNT!)
							i(244916),	-- Cyan Siphonmite (PET!)
							i(244907),	-- Dread Horrorling (PET!)
							i(245252),	-- Graceful Cosmic Ray Pup (PET!)
							i(244909),	-- Impartial Watcher (PET!)
							i(245253),	-- Inquisitive Cosmic Ray Pup (PET!)
							i(244468),	-- Scrappy Thorntail (PET!)
							i(245215),	-- Shimmering Inchshifter (PET!)
							i(244467),	-- Veridian Thorntail (PET!)
							i(245212),	-- Vitriolic Inchshifter (PET!)
							i(244914),	-- Xanthous Siphonmite (PET!)
						},
					}),
				},
			}),
			q(85834, {	-- Endangered Specimens
				coord = { 43.6, 57.4, KARESH },
			}),
			q(84962, {	-- Exigent Extermination
				coord = { 65.9, 48.5, KARESH },
				groups = {
					objective(2, {	-- 0/8 Entropic Egg
						providers = {
							{ "i", 232601 },	-- Entropic Egg
							{ "o", 499099 },	-- Entropic Egg
						},
					}),
					objective(3, {	-- 0/1 Engorged Siltfeaster slain
						provider = { "n", 230546 },	-- Engorged Siltfeaster
						coord = { 70.0, 48.0, KARESH },
					}),
				},
			}),
			q(86367, {	-- Grub Stompin'
				coord = { 70.1, 54.3, KARESH },
				groups = {
					objective(1, {	-- 0/6 Void-touched grubs stomped
						provider = { "n", 234693 },	-- Void-touched Grub
						coord = { 69.8, 53.8, KARESH },
					}),
				},
			}),
			q(85822, {	-- Making a Market
				coord = { 58.8, 58.9, KARESH },
				groups = {
					objective(1, {	-- 0/8 Wastelander Artifact
						providers = {
							{ "i", 232628 },	-- Wastelander Artifact
							{ "o", 495603 },	-- Loose Sand
							{ "o", 495605 },	-- Sealed Coffer
						},
					}),
					objective(2, {	-- 0/20 Wastelander Artifact
						providers = {
							{ "i", 232578 },	-- Wastelander Artifact
							{ "o", 495603 },	-- Loose Sand
							{ "o", 495605 },	-- Sealed Coffer
						},
					}),
					objective(3, {	-- 0/20 Wastelander Artifact
						providers = {
							{ "i", 232625 },	-- Wastelander Artifact
							{ "o", 495603 },	-- Loose Sand
							{ "o", 495605 },	-- Sealed Coffer
						},
					}),
					objective(4, {	-- 0/20 Wastelander Artifact
						providers = {
							{ "i", 232626 },	-- Wastelander Artifact
							{ "o", 495603 },	-- Loose Sand
							{ "o", 495605 },	-- Sealed Coffer
						},
					}),
					objective(5, {	-- 0/20 Wastelander Artifact
						providers = {
							{ "i", 232627 },	-- Wastelander Artifact
							{ "o", 495603 },	-- Loose Sand
							{ "o", 495605 },	-- Sealed Coffer
						},
					}),
				},
			}),
			q(86709, {	-- Mana Falling from the Skies
				coord = { 47.5, 23.5, KARESH },
				groups = {
					objective(1, {	-- 0/100% Mana collected
						provider = { "n", 236464 },	-- Uncollected Mana
					}),
					objective(2, {	-- 0/1 Shadow Point: Apotheosis barraged
						provider = { "n", 236499 },	-- Shadow Point: Apotheosis
					}),
					objective(3, {	-- 0/1 Shadow Point: Darkmend barraged
						provider = { "n", 236497 },	-- Shadow Point: Darkmend
					}),
					objective(4, {	-- 0/1 Shadow Point: Torment barraged
						provider = { "n", 236498 },	-- Shadow Point: Torment
					}),
				},
			}),
			q(86610, {	-- Nor Void of Night
				coord = { 59.0, 83.4, KARESH_TAZAVESH },
				groups = {
					objective(1, {	-- 0/1 Check in with Katy Stampwhistle
						provider = { "n", 235886 },	-- Katy Stampwhistle
						coord = { 46.2, 67.6, KARESH_TAZAVESH },
					}),
				},
			}),
			q(88774, {	-- Out of Energy
				coord = { 50.1, 20.0, KARESH },
				groups = {
					objective(1, {	-- 0/100% Shadowguard's Operation Interrupted
						providers = {
							{ "n", 239908 },	-- Shadowguard Surveyor
							{ "n", 239909 },	-- Shadowguard Lookout
							{ "o", 523783 },	-- Condenser Control Console
							{ "o", 523794 },	-- Energy Condenser
						},
						coords = {
							{ 51.2, 19.6, KARESH },
							{ 50.8, 18.6, KARESH },
							{ 51.3, 19.7, KARESH },
							{ 50.8, 20.1, KARESH },
						},
					}),
				},
			}),
			q(86584, {	-- Overwhelm Them with Mandatory Time Off
				coord = { 57.7, 33.6, KARESH_TAZAVESH },
				groups = {
					objective(1, {	-- 0/100% Docks handled
						providers = {
							{ "o", 476259 },	-- Broker Crate
							{ "n", 239597 },	-- Illusion Device
						},
						coords = {
							{ 55.3, 37.7, KARESH_TAZAVESH },
							{ 57.0, 37.2, KARESH_TAZAVESH },
						},
					}),
				},
			}),
			q(85812, {	-- Raid the Raiders
				coord = { 74.7, 51.1, KARESH },
				groups = {
					objective(2, {	-- 0/6 Missing Shipment
						providers = {
							{ "i", 232574 },	-- Missing Shipment
							{ "o", 495583 },	-- Missing Shipment
						},
					}),
				},
			}),
			q(86696, {	-- Shadow Re-Disruption
				coord = { 46.9, 25.3, KARESH },
				groups = {
					objective(1, {	-- 0/100% Shadow Point re-disrupted
						providers = {
							{ "o", 470362 },	-- Shadowguard Power Pylon
							{ "n", 230482 },	-- Observer
							{ "n", 231584 },	-- Shadowguard Adept
							{ "n", 231587 },	-- Shadowguard Phaseblade
							{ "n", 231588 },	-- Shadowguard Voidcaller
							{ "n", 231586 },	-- Shadowguard Bulwark
							{ "n", 231585 },	-- Shadowguard Colossus
							{ "n", 231174 },	-- Captured Wastelander
						},
					}),
				},
			}),
			q(86409, {	-- Stalking the Crags
				coord = { 76.2, 57.5, KARESH },
			}),
			q(86395, {	-- Stealing the Stolen
				coord = { 85.8, 55.5, KARESH },
				groups = {
					objective(1, {	-- 0/5 Stolen Stolen Weapon
						providers = {
							{ "i", 233543 },	-- Stolen Stolen Weapon
							{ "o", 503220 },	-- Weapon Rack
						},
					}),
				},
			}),
			q(86800, {	-- Swipe 'Em
				coord = { 53.8, 49.4, KARESH },
				groups = {
					objective(1, {	-- 0/40 Shadowguard Tool
						providers = {
							{ "i", 235413 },	-- Shadowguard Tool
							{ "o", 507470 },	-- Tool Rack
						},
					}),
				},
			}),
			q(86391, {	-- Taking Back our Power
				coord = { 62.5, 37.2, KARESH },
				groups = {
					objective(1, {	-- 0/5 Pylons Activated
						provider = { "n", 234716 },	-- Power Harvesting Pylon
						coord = { 63.2, 47.8, KARESH },
					}),
				},
			}),
			q(86707, {	-- The Shadowguard Resurgence
				coord = { 38.9, 65.5, KARESH_TAZAVESH },
				groups = {
					objective(1, {	-- 0/100% Shadowguard resurgence repelled
						providers = {
							{ "n", 236856 },	-- Tazavesh Civilian
							{ "n", 236833 },	-- Market Guardian
						},
						coords = {
							{ 43.6, 84.6, KARESH_TAZAVESH },
							{ 42.4, 82.8, KARESH_TAZAVESH },
						},
					}),
					objective(2, {	-- 0/1 Northeast Barrier Projector placed
						provider = { "o", 507058 },	-- Northeast Barrier Projector placed
						coord = { 41.3, 63.1, KARESH_TAZAVESH },
					}),
					objective(3, {	-- 0/1 Northwest Barrier Projector placed
						provider = { "o", 567735 },	-- Northwest Barrier Projector
						coord = { 30.6, 63.1, KARESH_TAZAVESH },
					}),
					objective(4, {	-- 0/1 South Barrier Projector placed
						provider = { "o", 567736 },	-- South Barrier Projector placed
						coord = { 44.1, 84.7, KARESH_TAZAVESH },
					}),
				},
			}),
			q(89274, {	-- The Ugly Mirror
				coord = { 61.0, 28.1, KARESH },
				groups = {
					objective(1, {	-- 0/1 Inspect the transmogrifier
						provider = { "o", 527765 },	-- Damaged Transmogrifier
						coord = { 60.9, 28.1, KARESH },
					}),
				},
			}),
			q(88818, {	-- Void Sweeper
				coord = { 46.5, 59.8, KARESH },
				groups = {
					objective(1, {	-- 0/1 Talk to Sporesweeper Om'clog
						provider = { "n", 239927 },	-- Sporesweeper Om'clog <Proffesional Void Sweeper>
						coord = { 47.8, 56.8, KARESH },
					}),
					objective(2, {	-- 0/20 Void Spores eaten
						provider = { "n", 239925 },	-- Void Spore
						coord = { 47.4, 57.4, KARESH },
					}),
				},
			}),
			q(86372, {	-- Wasting the Wastelanders
				coord = { 62.9, 41.2, KARESH },
				groups = {
					objective(1, {	-- 0/100% Wastelanders Wasted
						provider = { "n", 230621 },	-- Wastelander Dunewraith
						coord = { 63.8, 41.2, KARESH },
					}),
				},
			}),
			q(86305, {	-- Watch me Make these Bugs Expire
				coord = { 49.3, 64.3, KARESH },
				qi = 249417,	-- Flamethrower (PQI!)
				groups = {
					objective(1, {	-- 0/8 Glutted Creeper slain
						provider = { "n", 234282 },	-- Glutted Creeper
						coord = { 46.6, 63.6, KARESH },
					}),
				},
			}),
		}),
	}),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.TWW, {
	m(KHAZ_ALGAR, {
		m(KARESH, {
			timeline = { ADDED_11_2_0 },
			groups = {
				n(WORLD_QUESTS, {
					q(91075),	-- Triggered after completing 'Ecological Succession' (first time)
					q(91179, name(HEADERS.Item, 244865,{isWeekly=true})),	-- Pinnacle Cache #1 of the week
					q(91180, name(HEADERS.Item, 244865,{isWeekly=true})),	-- Pinnacle Cache #2 of the week
					q(91193),	-- Special Assignment: Capstone 1 - Unlock
					q(91203),	-- Special Assignment: Capstone 2 - Unlock
					-- Restored Coffer Key (Pop from any weekly activity, orders (of activity) doesn't matter)
					q(91175, name(HEADERS.Currency,3028,{isWeekly=true})),	-- 1st
					q(91176, name(HEADERS.Currency,3028,{isWeekly=true})),	-- 2nd
					q(91177, name(HEADERS.Currency,3028,{isWeekly=true})),	-- 3rd
					q(91178, name(HEADERS.Currency,3028,{isWeekly=true})),	-- 4th
				}),
			},
		}),
	}),
}));
