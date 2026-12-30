---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local STRANGE_LUMP_OF_WAX_IS_A_SOMEWHAT_RARE_DESCRIPTION = createLocalizationString({
	readable = "Strange Lump of Wax is a somewhat rare drop from the continent of Khaz Algar",
	constant = "STRANGE_LUMP_OF_WAX_IS_A_SOMEWHAT_RARE_DESCRIPTION",
	export = true,
	text = {
		en = "Strange Lump of Wax is a somewhat rare drop from the continent of Khaz Algar",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "奇怪的蜡块是卡兹阿加大陆上较为稀有的掉落物。",
		-- TODO: tw = "",
	},
});

maproot(KHAZ_ALGAR, THE_RINGING_DEEPS, {
	n(QUESTS, {
		header(HEADERS.Achievement, 19560, {	-- The Ringing Deeps
			------ Chapter 1 ------
			q(80434, {	-- Into the Deeps
				sourceQuests = { 78546 },	-- Recompense
				provider = { "n", 217887 },	-- Moira Thaurissan
				coord = { 32.0, 59.8, DORNOGAL },
			}),
			q(78555, {	-- Underground and Overwhelmed
				sourceQuests = { 80434 },	-- Into the Deeps
				provider = { "n", 212592 },	-- Speaker Brinthe
				coord = { 42.1, 28.3, THE_RINGING_DEEPS },
				groups = {
					o(425875, {	-- Priority Transport Crate
						i(216720),	-- Valuable Parts (QI!)
					}),
				},
			}),
			q(78557, {	-- Getting Off Track
				sourceQuests = { 80434 },	-- Into the Deeps
				provider = { "n", 218290 },	-- Foreman Uzjax
				coord = { 42.1, 28.3, THE_RINGING_DEEPS },
			}),
			q(78837, {	-- Pomp and Dire Circumstance
				sourceQuests = {
					78557,	-- Getting Off Track
					78555,	-- Underground and Overwhelmed
				},
				provider = { "n", 212592 },	-- Speaker Brinthe
				coord = { 42.1, 28.3, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Ask Speaker Brinthe about the High Speaker
						provider = { "n", 212592 },	-- Speaker Brinthe
						coord = { 38.0, 28.4, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(78838, {	-- Cogs in the Machine
				sourceQuests = { 78837 },	-- Pomp and Dire Circumstance
				provider = { "n", 212741 },	-- Speaker Brinthe
				coord = { 47.2, 34.2, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Meet Igram Underwing
						provider = { "n", 215563 },	-- Igram Underwing <Flight Master>
						coord = { 42.6, 33.4, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(2, {	-- 0/1 Meet Speaker Jurlax
						provider = { "n", 213875 },	-- Speaker Jurlax
						coord = { 42.8, 32.4, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(3, {	-- 0/1 Meet Watcher Toki
						provider = { "n", 213869 },	-- Watcher Toki
						coord = { 43.8, 34.8, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(78631, {	-- Speaking to the Speakers
				sourceQuests = { 78838 },	-- Cogs in the Machine
				provider = { "n", 212741 },	-- Speaker Brinthe
				coord = { 47.2, 34.2, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/3 KC: Defender Reassured slain
						provider = { "n", 215591 },	-- KC: Defender Reassured
					}),
				},
			}),
			q(78635, {	-- Death and Waxes
				sourceQuests = { 78631 },	-- Speaking to the Speakers
				provider = { "n", 212269 },	-- Skitter
				coord = { 57.7, 29.2, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/12 Flickerflame Candle
						providers = {
							{ "i", 210878 },	-- Flickerflame Candle
							{ "o", 411755 },	-- Flickerflame Candles
						},
						coord = { 54.3, 26.3, THE_RINGING_DEEPS },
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
						_nocoordshift = true,
					}),
					i(219361),	-- Earthen Traveler's Cord
					i(219363),	-- Earthen Traveler's Waders
					i(219368),	-- Earthen Traveler's Grips
					i(219375),	-- Earthen Traveler's Mantle
				},
			}),
			q(78634, {	-- Leave No Stone Behind
				sourceQuests = { 78631 },	-- Speaking to the Speakers
				provider = { "n", 212519 },	-- Speaker Brinthe
				coord = { 57.7, 29.1, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/4 Earthen Identification Plaque
						provider = { "i", 210873 },	-- Earthen Identification Plaque
					}),
					i(212178),	-- Faded Memory Gem (QS!)/(QI!)
					i(217695),	-- Earthen Identification Plaque 3481a662 (QI!)
					i(217694),	-- Earthen Identification Plaque 1103a572 (QI!)
					i(217696),	-- Earthen Identification Plaque 2672b138 (QI!)
					i(217699),	-- Earthen Identification Plaque 0985e438 (QI!)
				},
			}),
			q(78839, {	-- Kobold Shoulder
				sourceQuests = { 78631 },	-- Speaking to the Speakers
				provider = { "n", 212519 },	-- Speaker Brinthe
				coord = { 57.7, 29.1, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/24 Flickerflame kobolds slain
						providers = {
							{ "n", 212515 },	-- Flickerflame Scrabbler
							{ "n", 212528 },	-- Flickerflame Geomancer
							{ "n", 212542 },	-- Flickerflame Overseer
							{ "n", 212629 },	-- Flickerflame Sticker
							{ "n", 212524 },	-- Flickerflame Candlekeeper
							{ "n", 212536 },	-- Flickerflame Kobold
							{ "n", 212548 },	-- Flickerflame Enforcer
							{ "n", 219341 },	-- Flickerflame Candleflyer
						},
					}),
				},
			}),
			q(78637, {	-- Cracking Cogchewer
				sourceQuests = {
					78635,	-- Death and Waxes
					78634,	-- Leave No Stone Behind
				},
				provider = { "n", 212269 },	-- Skitter
				coord = { 57.7, 29.2, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Cogchewer's Keys
						provider = { "i", 211865 },	-- Cogchewer's Keys
						coord = { 51.8, 21.2, THE_RINGING_DEEPS },
						cr = 212617,	-- Cogchewer
						_nocoordshift = true,
					}),
				},
			}),
			q(78638, {	-- Engineering Destruction
				sourceQuests = {
					78635,	-- Death and Waxes
					78634,	-- Leave No Stone Behind
				},
				provider = { "n", 212519 },	-- Speaker Brinthe
				coord = { 57.7, 29.1, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/8 Enter the storage depot
						providers = {
							{ "n", 212593 },	-- Abandoned Mining Rig
							{ "n", 212597 },	-- Sparklit Rust Crusher
						},
						coord = { 51.8, 24.4, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(78636, {	-- Retaking the Mines
				sourceQuests = {
					78637,	-- Cracking Cogchewer
					78638,	-- Engineering Destruction
				},
				provider = { "n", 212519 },	-- Speaker Brinthe
				coord = { 57.7, 29.1, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 KC: Gate Interacted With slain
						provider = { "n", 215069 },	-- KC: Gate Interacted With
					}),
					objective(2, {	-- 0/1 Gate opened
						provider = { "n", 214937 },	-- KC: Gate Opened
					}),
					objective(3, {	-- 0/1 Wickbreaker slain
						provider = { "n", 215077 },	-- Wickbreaker
						coord = { 55.2, 22.2, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					i(219014),	-- Vengeful Fire Spirit
					i(218307),	-- Wildfire Wick
				},
			}),
			q(78640, {	-- Manifesto Destiny
				sourceQuests = { 78636 },	-- Retaking the Mines
				provider = { "n", 215672 },	-- Skitter
				coord = { 59.5, 21.8, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/70 Pamphlets distributed
						provider = { "n", 213215 },	-- KC: Pamphlet Delivered
					}),
				},
			}),
			q(78639, {	-- Ko-Boldening
				sourceQuests = { 78640 },	-- Manifesto Destiny
				provider = { "n", 212991 },	-- Skitter
				coord = { 61.5, 32.0, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/10 Oppressed Kobolds freed
						provider = { "n", 213100 },	-- Oppressed Kobold
						coord = { 60.2, 30.8, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					i(219378),	-- Earthen Traveler's Shoulderpads
					i(219365),	-- Earthen Traveler's Sash
					i(219367),	-- Earthen Traveler's Striders
					i(219374),	-- Earthen Traveler's Gauntlets
				},
			}),
			q(79205, {	-- Not Waste, Not Want
				sourceQuests = { 78640 },	-- Manifesto Destiny
				provider = { "n", 212991 },	-- Skitter
				coord = { 61.5, 32.0, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/24 Useful-Looking Scrap
						providers = {
							{ "i", 212177 },	-- Useful-Looking Scrap
							{ "o", 417136 },	-- Intriguing Scrap
							{ "o", 417137 },	-- Intriguing Scrap
							{ "o", 417138 },	-- Intriguing Scrap
							{ "o", 411878 },	-- Intriguing Scrap
						},
					}),
					objective(2, {	-- 0/3 Unstable Cinderbrew Barrel
						providers = {
							{ "i", 217015 },	-- Unstable Cinderbrew Barrel
							{ "o", 428699 },	-- Sizzling Barrel
						},
					}),
				},
			}),
			q(78641, {	-- Tackling Torchsnarl
				sourceQuests = {
					78639,	-- Ko-Boldening
					79205,	-- Not Waste, Not Want
				},
				provider = { "n", 212991 },	-- Skitter
				coord = { 61.5, 32.0, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Torchsnarl defeated
						provider = { "n", 212993 },	-- Torchsnarl
						coord = { 63.0, 28.4, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(79267, {	-- Wax On, Pot Off
				sourceQuests = {
					78639,	-- Ko-Boldening
					79205,	-- Not Waste, Not Want
				},
				provider = { "n", 212992 },	-- Speaker Brinthe
				coord = { 61.5, 32.0, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/6 Wax pots ruined
						providers = {
							{ "n", 219813 },	-- KC: Wax Ruined 1
							{ "n", 219814 },	-- KC: Wax Ruined 2
							{ "n", 219815 },	-- KC: Wax Ruined 3
							{ "n", 219816 },	-- KC: Wax Ruined 4
							{ "n", 219817 },	-- KC: Wax Ruined 5
							{ "n", 219818 },	-- KC: Wax Ruined 6
						},
					}),
				},
			}),
			q(78642, {	-- New Candle, New Hope
				sourceQuests = {
					78641,	-- Tackling Torchsnarl
					79267,	-- Wax On, Pot Off
				},
				provider = { "n", 212991 },	-- Skitter
				coord = { 61.5, 32.0, THE_RINGING_DEEPS },
				maps = { 2304 },	-- DarkFlame Scenario (Darkflame Cleft)
				groups = {
					objective(2, {	-- 0/1 Candle Crown
						providers = {
							{ "i", 210882 },	-- Candle Crown
							{ "o", 413703 },	-- Discarded Loot
						},
					}),
					objective(3, {	-- 0/1 The Candle Keys
						provider = { "i", 212575 },	-- The Candle Keys
						cr = 213883,	-- Dripear the Waxy
					}),
					--
					i(219464),	-- Earthen Traveler's Boomstick
					i(219466),	-- Earthen Traveler's Chopper
					i(219462),	-- Earthen Traveler's Claymore
					i(219465),	-- Earthen Traveler's Crossbow
					i(219458),	-- Earthen Traveler's Dagger
					i(219467),	-- Earthen Traveler's Fist
					i(219461),	-- Earthen Traveler's Gavel
					i(219460),	-- Earthen Traveler's Handaxe
					i(219463),	-- Earthen Traveler's Javelin
					i(219457),	-- Earthen Traveler's Saber
					i(219459),	-- Earthen Traveler's Staff
					i(258264, {	-- Kobold Candle Trio (DECOR!)
						timeline = { ADDED_11_2_7 },
					}),
				},
			}),
			q(80082, {	-- Back to Gundargaz
				sourceQuests = { 78642 },	-- New Candle, New Hope
				provider = { "n", 212992 },	-- Speaker Brinthe
				coord = { 61.5, 32.0, THE_RINGING_DEEPS },
			}),
			------ Chapter 2 ------
			q(80079, {	-- A Wrench in the Works
				sourceQuests = { 80082 },	-- Back to Gundargaz
				provider = { "n", 218714 },	-- Moira Thaurissan
				coord = { 47.1, 33.2, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/4 Grievance heard
						provider = { "n", 218712 },	-- KC: Grievance Heard
					}),
				},
			}),
			q(78685, {	-- The Tunnel's End
				sourceQuests = { 80079 },	-- A Wrench in the Works
				provider = { "n", 218715 },	-- Speaker Brinthe
				coord = { 47.1, 33.2, THE_RINGING_DEEPS },
			}),
			q(78696, {	-- We Don't Go to Taelloch
				sourceQuests = { 78685 },	-- The Tunnel's End
				provider = { "n", 213612 },	-- Magni Bronzebeard
				coord = { 60.4, 59.9, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/6 Kill Encroaching Wildlife
						providers = {
							{ "n", 219902 },	-- Territorial Deepflayer
							{ "n", 219909 },	-- Emboldened Fog Wither
							{ "n", 219913 },	-- Invasive Witherling
							{ "n", 221192 },	-- Territorial Deepflayer
						},
						coords = {
							{ 56.8, 60.6, THE_RINGING_DEEPS },
							{ 57.4, 60.4, THE_RINGING_DEEPS },
							{ 59.8, 60.8, THE_RINGING_DEEPS },
						},
						_nocoordshift = true,
					}),
					i(219359),	-- Earthen Traveler's Vestment
					i(219364),	-- Earthen Traveler's Breeches
					i(219369),	-- Earthen Traveler's Coif
					i(219373),	-- Earthen Traveler's Breastplate
				},
			}),
			------ Stay awhile and listen ------
			hqt(84620, {	-- Stay awhile and listen: Magni Bronzebeard
				name = "Stay awhile and listen: Magni Bronzebeard",
				sourceQuests = { 78696 },	-- We Don't Go to Taelloch
				provider = { "n", 213633 },	-- Magni Bronzebeard
				coord = { 62.3, 58.0, THE_RINGING_DEEPS },
			}),
			--
			q(78697, {	-- Ghost of a Company Town
				sourceQuests = { 78696 },	-- We Don't Go to Taelloch
				provider = { "n", 213634 },	-- Dagran Thaurissan II
				coord = { 62.3, 58.1, THE_RINGING_DEEPS },
				groups = {
					objective(7, {	-- 0/1 required: interact market stall
						provider = { "o", 433866 },	-- Full Mug
						coord = { 59.9, 58.5, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(15, {	-- 0/1 required: interact tools
						provider = { "o", 433904 },	-- Earthen Hammer
						coord = { 61.1, 58.6, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(78700, {	-- Controlled Demolition
				sourceQuests = { 78697 },	-- Ghost of a Company Town
				qgs = {
					216479,	-- Magni Bronzebeard (static ID)
					214890,	-- Magni Bronzebeard (when near player)
				},
				coord = { 66.2, 58.4, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/18 Skardyn slain
						providers = {
							{ "n", 213565 },	-- Cursed Miner
							{ "n", 219245 },	-- Reconstructed Skardyn
							{ "n", 219302 },	-- Corrupted Spellshaper
							{ "n", 219439 },	-- Skardyn Hauler
							{ "n", 224537 },	-- Corrupted Voidfinder
							{ "n", 213566 },	-- Skardyn Husk
							{ "n", 219287 },	-- Hijacked Ironstrider
							{ "n", 219408 },	-- Reconstructed Skardyn
							{ "n", 223414 },	-- Unstable Skardyn
							{ "n", 219290 },	-- Hijacked Ironstrider
							{ "n", 219410 },	-- Skardyn Husk
							{ "n", 223469 },	-- Voidtouched Speaker
						},
					}),
					i(219380),	-- Earthen Traveler's Shawl
					i(219383),	-- Earthen Traveler's Cloak
				},
			}),
			q(78701, {	-- The Truth in Chalk
				sourceQuests = { 78697 },	-- Ghost of a Company Town
				qgs = {
					216480,	-- Dagran Thaurissan II (static ID)
					214892,	-- Dagran Thaurissan II (when near player)
				},
				coord = { 66.1, 58.3, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 First slate found
						provider = { "o", 429347 },	-- Earthen Slate
						coord = { 61.8, 60.3, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(2, {	-- 0/1 Second slate found
						provider = { "o", 429348 },	-- Earthen Slate
						coord = { 57.4, 62.6, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(3, {	-- 0/1 Third slate found
						provider = { "o", 429349 },	-- Earthen Slate
						coord = { 60.3, 65.2, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(4, {	-- 0/1 Fourth slate found
						provider = { "o", 433499 },	-- Earthen Slate
						coord = { 63.0, 64.1, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(78703, {	-- Buried in Stone
				sourceQuests = {
					78700,	-- Controlled Demolition
					78701,	-- The Truth in Chalk
				},
				provider = { "n", 214892 },	-- Dagran Thaurissan II
			}),
			q(78704, {	-- Find the Foreman
				sourceQuests = { 78703 },	-- Buried in Stone
				provider = { "n", 214890 },	-- Magni Bronzebeard
				groups = {
					i(219362),	-- Earthen Traveler's Cuffs
					i(219366),	-- Earthen Traveler's Bindings
					i(219371),	-- Earthen Traveler's Bracers
					i(219376),	-- Earthen Traveler's Armplates
				},
			}),
			q(78705, {	-- What She Saw
				sourceQuests = { 78704 },	-- Find the Foreman
				provider = { "n", 214892 },	-- Dagran Thaurissan II
			}),
			q(78706, {	-- The High Speaker's Secret
				sourceQuests = { 78705 },	-- What She Saw
				provider = { "n", 219452 },	-- Magni Bronzebeard
				coord = { 68.5, 64.3, THE_RINGING_DEEPS },
			}),
			------ Chapter 3 ------
			q(78738, {	-- Absent Speaker
				sourceQuests = { 78706 },	-- The High Speaker's Secret
				provider = { "n", 212741 },	-- Speaker Brinthe
				coord = { 47.2, 34.2, THE_RINGING_DEEPS },
			}),
			------ Stay awhile and listen ------
			hqt(84699, {	-- Stay awhile and listen: Moira Thaurissan
				name = "Stay awhile and listen: Moira Thaurissan",
				sourceQuests = { 78738 },	-- Absent Speaker
				provider = { "n", 213763 },	-- Moira Thaurissan
				coord = { 47.0, 20.7, THE_RINGING_DEEPS },
			}),
			--
			q(78742, {	-- Battle of the Earthenworks
				sourceQuests = { 78738 },	-- Absent Speaker
				provider = { "n", 213763 },	-- Moira Thaurissan
				coord = { 47.1, 20.7, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/100% Fight The High Speaker's followers in The Earthenworks
						providers = {
							{ "n", 212878 },	-- Dogmatic Machine Speaker <Disciple of Eirich>
							{ "n", 212876 },	-- Dogmatic Soot-Seer <Disciple of Eirich>
							{ "n", 212884 },	-- Dogmatic Forgecaster <Disciple of Eirich>
							{ "n", 213543 },	-- Assembly Worker
							{ "n", 213951 },	-- Earthenwork Ironstrider
							{ "n", 213962 },	-- Swarming Cogwalker
							{ "n", 219635 },	-- High Speaker's Construct <Disciple of Eirich>
						},
					}),
					i(219360),	-- Earthen Traveler's Leggings
					i(219377),	-- Earthen Traveler's Vest
					i(219370),	-- Earthen Traveler's Greaves
					i(219372),	-- Earthen Traveler's Helm
				},
			}),
			q(78741, {	-- Sympathetic Speakers
				sourceQuests = { 78738 },	-- Absent Speaker
				provider = { "n", 213569 },	-- Speaker Brinthe
				coord = { 47.1, 20.7, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Confront Foreman Gesa
						provider = { "n", 213674 },	-- Foreman Gesa
						coord = { 46.0, 21.0, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(2, {	-- 0/1 Confront Foreman Otan
						provider = { "n", 213673 },	-- Foreman Otan
						coord = { 41.6, 14.0, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(3, {	-- 0/1 Confront Foreman Uzjax
						provider = { "n", 213672 },	-- Foreman Uzjax
						coord = { 44.8, 17.4, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(81798, {	-- Return to Moira
				sourceQuests = {
					78741,	-- Sympathetic Speakers
					78742,	-- Battle of the Earthenworks
				},
				provider = { "n", 213672 },	-- Foreman Uzjax
				coord = { 49.0, 17.5, THE_RINGING_DEEPS },
				isBreadcrumb = true,
			}),
			q(78760, {	-- Dark Iron from Above
				sourceQuests = {
					78741,	-- Sympathetic Speakers
					78742,	-- Battle of the Earthenworks
					81798,	-- Return to Moira
				},
				provider = { "n", 213763 },	-- Moira Thaurissan
				coord = { 47.1, 20.7, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Speak with Moira
						provider = { "n", 213763 },	-- Moira Thaurissan <Queen of the Dark Iron>
						coord = { 42.8, 20.6, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(2, {	-- 0/1 Supervisor Varric slain
						provider = { "n", 223263 },	-- Supervisor Varric
						coord = { 45.4, 14.4, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(3, {	-- 0/1 Mount Varric's Damaged Ironstrider
						provider = { "n", 223328 },	-- Varric's Damaged Ironstrider
					}),
					objective(4, {	-- 0/100% Attacking forces defeated
						providers = {
							{ "n", 223904 },	-- Zealous Ironguard
							{ "n", 223911 },	-- Zealot's Guardbot
							{ "n", 213962 },	-- Swarming Cogwalker
						},
						coord = { 42.6, 14.0, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(78761, {	-- Into the Machine
				sourceQuests = { 78760 },	-- Dark Iron from Above
				provider = { "n", 213796 },	-- Moira Thaurissan
				coord = { 46.7, 10.3, THE_RINGING_DEEPS },
				maps = { 2368 },	-- Hall of Awakening
				groups = {
					objective(2, {	-- 0/1 Flame Launcher
						provider = { "n", 217761 },	-- Flame Launcher
					}),
					i(219018),	-- Esteemed Earthen Emblem
					i(253020, {	-- Earthen Etched Throne (DECOR!)
						timeline = { ADDED_11_2_7 },
					}),
				},
			}),
			q(79354, {	-- The Machine Speakers
				sourceQuests = { 78761 },	-- Into the Machine
				provider = { "n", 212742 },	-- Moira Thaurissan
				coord = { 47.2, 34.1, THE_RINGING_DEEPS },
			}),
			q(81689, {	-- Orientation: Gundargaz
				sourceQuests = { 79354 },	-- The Machine Speakers
				provider = { "n", 212742 },	-- Moira Thaurissan
				coord = { 47.2, 34.1, THE_RINGING_DEEPS },
				-- also look like not story quest, tbf... Very Weird...
				groups = {
					objective(1, {	-- 0/1 Speak to Waxmonger Squick
						provider = { "n", 221390 },	-- Waxmonger Squick <Renown Quartermaster>
						coord = { 43.2, 32.8, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40799.01, {	-- The Caretaker of Brunwin's Terrace
			q(80392, {	-- The Caretaker of Brunwin's Terrace
				sourceQuests = {
					80434,	-- Into the Deeps
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 219784 },	-- Batzvara
				coord = { 51.3, 30.2, THE_RINGING_DEEPS },
				groups = {
					objective(2, {	-- 0/10 Sweetsnuffler slain
						provider = { "n", 219799 },	-- Sweetsnuffler
						coord = { 49.4, 34.8, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(80408, {	-- Shimmermist Falls
				sourceQuests = { 80392 },	-- The Caretaker of Brunwin's Terrace
				provider = { "n", 224362 },	-- Batzvara
				coord = { 50.8, 40.6, THE_RINGING_DEEPS },
			}),
			q(80401, {	-- A Perfect Sponge
				sourceQuests = { 80408 },	-- Shimmermist Falls
				provider = { "n", 219899 },	-- Batzvara
				coord = { 46.3, 36.8, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Perfect Lashroom Cap
						provider = { "i", 218131 },	-- Perfect Lashroom Cap
						coord = { 39.0, 36.0, THE_RINGING_DEEPS },
						cr = 214958,	-- Creeping Lashroom
						_nocoordshift = true,
					}),
				},
			}),
			q(80402, {	-- Buckets and Blooms
				sourceQuests = { 80408 },	-- Shimmermist Falls
				provider = { "n", 219899 },	-- Batzvara
				coord = { 46.3, 36.8, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/8 Caustic Bloom
						providers = {
							{ "i", 218187 },	-- Caustic Bloom
							{ "o", 434873 },	-- Caustic Bloom
						},
					}),
					objective(2, {	-- 0/1 Missing Bucket
						provider = { "i", 218355 },	-- Missing Bucket
						coord = { 38.0, 38.0, THE_RINGING_DEEPS },
						cr = 222653,	-- Bytta <The Bucket Nabber>
						_nocoordshift = true,
					}),
				},
			}),
			q(80404, {	-- Mossy Earthen
				sourceQuests = {
					80401,	-- A Perfect Sponge
					80402,	-- Buckets and Blooms
				},
				provider = { "n", 219899 },	-- Batzvara
				coord = { 46.3, 36.8, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/4 Tend to mossy earthen
						provider = { "i", 218353 },	-- Caustic Solvent
					}),
				},
			}),
			q(80689, {	-- Tending to Ausgazur
				sourceQuests = { 80404 },	-- Mossy Earthen
				provider = { "n", 219899 },	-- Batzvara
				coord = { 46.3, 36.8, THE_RINGING_DEEPS },
			}),
			q(80405, {	-- Too Much Drip
				sourceQuests = { 80689 },	-- Tending to Ausgazur
				provider = { "n", 220784 },	-- Batzvara
				coord = { 44.1, 40.2, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Examine Ausgazur
						provider = { "n", 219900 },	-- Ausgazur
						coord = { 39.8, 40.0, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(2, {	-- 0/1 Investigate the cooling wax
						provider = { "o", 439251 },	-- Cooling Wax Puddle
						coord = { 39.9, 40.0, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(3, {	-- 0/1 Follow the trail of cooling wax
						provider = { "o", 439311 },	-- Cooling Wax Puddle
						coord = { 40.3, 39.2, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(4, {	-- 0/1 Stolen Gem
						provider = { "i", 219216 },	-- Stolen Gem
						coord = { 42.8, 41.0, THE_RINGING_DEEPS },
						cr = 219788,	-- Waterworks Gem-Thief
						_nocoordshift = true,
					}),
				},
			}),
			q(80406, {	-- Seeking Ausgazur's Gems
				sourceQuests = { 80405 },	-- Too Much Drip
				provider = { "n", 220784 },	-- Batzvara
				coord = { 44.1, 40.2, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/4 Gem of Ausgazur
						provider = { "i", 219015 },	-- Gem of Ausgazur
						crs = {
							219786,	-- Waterworks Gem-Nabber
							219788,	-- Waterworks Gem-Thief
							219789,	-- Waterworks Gem-Snatcher
						},
					}),
				},
			}),
			q(80407, {	-- Glintwick the Gem Grabber
				sourceQuests = {
					80406,	-- Seeking Ausgazur's Gems
					80405,	-- Too Much Drip
				},
				provider = { "n", 220784 },	-- Batzvara
				coord = { 44.1, 40.2, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Unfaceted Purple Gemstone
						provider = { "i", 219213 },	-- Unfaceted Purple Gemstone
						coord = { 40.0, 46.8, THE_RINGING_DEEPS },
						cr = 219797,	-- Glintwick
						_nocoordshift = true,
					}),
					i(228658),	-- Batzvara's Gratitude
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40799.02, {	-- Broken Tools
			q(78562, {	-- Discarded and Broken
				sourceQuests = {
					78838,	-- Cogs in the Machine
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 212695 },	-- Machinist Kittrin
				coord = { 48.2, 33.4, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Machinist's Gauge
						providers = {
							{ "i", 210733 },	-- Machinist's Gauge
							{ "o", 411623 },	-- Machinist Plinth
						},
					}),
					objective(2, {	-- 0/1 Machinist's Calipers
						providers = {
							{ "i", 210732 },	-- Machinist's Calipers
							{ "o", 411622 },	-- Machinist Plinth
						},
					}),
					objective(3, {	-- 0/1 Machinist's Wrench
						providers = {
							{ "i", 210734 },	-- Machinist's Wrench
							{ "o", 411624 },	-- Machinist Plinth
						},
					}),
				},
			}),
			q(78563, {	-- The Weight of a World
				sourceQuests = { 78562 },	-- Discarded and Broken
				provider = { "n", 212695 },	-- Machinist Kittrin
				coord = { 48.2, 33.4, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Machinist's Calibrated Weight
						provider = { "i", 210740 },	-- Machinist's Calibrated Weight
						coord = { 40.4, 31.4, THE_RINGING_DEEPS },
						cr = 206844,	-- Oath-Eater
						_nocoordshift = true,
					}),
				},
			}),
			q(78564, {	-- Reforged Purpose
				sourceQuests = { 78563 },	-- The Weight of a World
				provider = { "n", 212695 },	-- Machinist Kittrin
				coord = { 48.2, 33.4, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Speak with Kittrin
						provider = { "n", 212695 },	-- Machinist Kittrin
						coord = { 44.0, 33.4, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(3, {	-- 0/1 All tools repaired
						provider = { "n", 214841 },	-- Tools Repaired
					}),
					i(210740),	-- Machinist's Calibrated Weight (QI!)
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40799.03, {	-- Routine Maintenance
			q(82773, {	-- A Functional Favor
				sourceQuests = {
					80434,	-- Into the Deeps,
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 224602 },	-- Speaker Danagh
				coord = { 59.0, 64.2, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/6 Galvanic Gland
						provider = { "i", 224271 },	-- Galvanic Gland
						crs = {
							224753,	-- Juvenile Lurker
							224779,	-- Galvanized Lurker
						},
					}),
				},
			}),
			q(82774, {	-- Antifogmatic
				sourceQuests = { 82773 },	-- A Functional Favor
				provider = { "n", 224602 },	-- Speaker Danagh
				coord = { 59.0, 64.2, THE_RINGING_DEEPS },
				qi = 224438,	-- Antifogmatic (PQI!)
				groups = {
					objective(1, {	-- 0/6 Thick Fog dispersed
						provider = { "n", 226144 },	-- Thick Fog
					}),
				},
			}),
			q(82785, {	-- Ghosts in the Machine
				sourceQuests = { 82774 },	-- Antifogmatic
				provider = { "n", 224602 },	-- Speaker Danagh
				coord = { 59.0, 64.2, THE_RINGING_DEEPS },
				groups = {
					objective(2, {	-- 0/1 Ward removed
						provider = { "n", 224010 },	-- Arbauch's Ward
					}),
				},
			}),
			q(82990, {	-- Undoing the Damage
				sourceQuests = { 82785 },	-- Ghosts in the Machine
				provider = { "n", 224602 },	-- Speaker Danagh
				coord = { 58.3, 62.0, THE_RINGING_DEEPS },
			}),
			q(82786, {	-- Duty of Care
				sourceQuests = { 82990 },	-- Undoing the Damage
				provider = { "n", 224602 },	-- Speaker Danagh
				coord = { 59.0, 64.1, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Power rerouted
						provider = { "o", 451937 },	-- Backup Substation Terminal
						coord = { 45.6, 47.9, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(82969, {	-- Stone Tracing
				sourceQuests = { 82990 },	-- Undoing the Damage
				provider = { "n", 216311 },	-- Clive DefGando
				coord = { 58.9, 64.1, THE_RINGING_DEEPS },
				groups = {
					i(224451),	-- Triangulation Matrix (QI!)
				},
			}),
			q(82814, {	-- Decommissioning Darkness
				sourceQuests = {
					82786,	-- Duty of Care
					82969,	-- Stone Tracing
				},
				provider = { "n", 224618 },	-- Danagh's Cogwalker
				groups = {
					objective(1, {	-- 0/1 Corrupted Golem slain
						provider = { "n", 224791 },	-- Corrupted Golem
						coord = { 44.6, 62.0, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(2, {	-- 0/1 Arbauch's Memory Gem
						provider = { "i", 224555 },	-- Arbauch's Memory Gem
						coord = { 44.6, 62.0, THE_RINGING_DEEPS },
						cr = 224791,	-- Corrupted Golem
						_nocoordshift = true,
					}),
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40799.04, {	-- Dread in the Den
			q(80508, {	-- Dread in the Den
				sourceQuests = {
					80434,	-- Into the Deeps,
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 222234 },	-- Scrit
				coord = { 62.6, 45.6, THE_RINGING_DEEPS },
			}),
			q(80509, {	-- A Suit of Slime
				sourceQuests = { 80508 },	-- Dread in the Den
				provider = { "n", 222234 },	-- Scrit
				coord = { 69.6, 41.1, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/20 Sticky Wax
						provider = { "i", 220218 },	-- Sticky Wax
						crs = {
							220210,	-- Waxy Runoff
							223206,	-- Congealed Wax-Hulk
						},
					}),
				},
			}),
			q(80510, {	-- Healing the Headwaters
				sourceQuests = { 80508 },	-- Dread in the Den
				provider = { "n", 222234 },	-- Scrit
				coord = { 69.6, 41.1, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/6 Polluting Scrap removed
						provider = { "n", 221915 },	-- Polluting Scrap
					}),
				},
			}),
			q(80511, {	-- Casing the Camp
				sourceQuests = {
					80509,	-- A Suit of Slime
					80510,	-- Healing the Headwaters
				},
				provider = { "n", 222234 },	-- Scrit
				coord = { 69.6, 41.1, THE_RINGING_DEEPS },
			}),
			q(80512, {	-- Beat the Best
				sourceQuests = { 80511 },	-- Casing the Camp
				provider = { "n", 222239 },	-- Scrit
				groups = {
					objective(1, {	-- 0/1 Brekk defeated
						provider = { "n", 220230 },	-- Brekk
						coord = { 61.4, 39.6, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(2, {	-- 0/1 Squinch defeated
						provider = { "n", 220228 },	-- Squinch
						coord = { 63.4, 39.4, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(3, {	-- 0/1 Flindersnik defeated
						provider = { "n", 220231 },	-- Flindersnik
						coord = { 63.2, 38.0, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(80513, {	-- Snouty Sabotage
				sourceQuests = { 80511 },	-- Casing the Camp
				provider = { "n", 222239 },	-- Scrit
				groups = {
					objective(1, {	-- 0/4 Cinder-Flash Candles placed
						providers = {
							{ "o", 434001 },	-- Pilfered Supplies
							{ "o", 444342 },	-- Pilfered Supplies
							{ "o", 434009 },	-- Hitching Post
							{ "o", 444345 },	-- Hitching Post
						},
						coords = {
							{ 62.0, 39.7, THE_RINGING_DEEPS },
							{ 62.4, 39.1, THE_RINGING_DEEPS },
							{ 63.4, 38.4, THE_RINGING_DEEPS },
							{ 62.5, 37.8, THE_RINGING_DEEPS },
						},
						_nocoordshift = true,
					}),
					objective(2, {	-- 0/2 Bug Leashes loosened
						providers = {
							{ "o", 433996 },	-- Pilfered Supplies
							{ "o", 434033 },	-- Purloined Goods
							{ "o", 444352 },	-- Hitching Post
						},
						coords = {
							{ 62.7, 38.8, THE_RINGING_DEEPS },
							{ 62.4, 38.4, THE_RINGING_DEEPS },
							{ 63.7, 39.6, THE_RINGING_DEEPS },
						},
						_nocoordshift = true,
					}),
				},
			}),
			q(80514, {	-- Break out Berrund!
				sourceQuests = {
					80512,	-- Beat the Best
					80513,	-- Snouty Sabotage
				},
				provider = { "n", 222239 },	-- Scrit
				groups = {
					objective(1, {	-- 0/1 Speak to Berrund
						provider = { "n", 223730 },	-- Berrund the Gleaming
						coord = { 62.6, 39.2, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(80515, {	-- Put the Shine On
				sourceQuests = { 80514 },	-- Break out Berrund!
				provider = { "n", 222234 },	-- Scrit
				coord = { 69.6, 41.1, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/6 Candlefly Luminescence
						provider = { "n", 222652 },	-- Brilliant Candlefly
						coord = { 67.8, 37.6, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(2, {	-- 0/6 Candlefly Luminescence
						provider = { "i", 220485 },	-- Candlefly Luminescence
					}),
				},
			}),
			q(80516, {	-- Bump off the Boss
				sourceQuests = { 80515 },	-- Put the Shine On
				provider = { "n", 220220 },	-- Berrund the Gleaming
				coord = { 69.6, 40.9, THE_RINGING_DEEPS },
				groups = {
					objective(2, {	-- 0/1 Boss Whiskerlash slain
						provider = { "n", 220385 },	-- Boss Whiskerlash <Glumtooth Gang Leader>
						coord = { 69.4, 34.8, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					i(258265, {	-- Kobold Wagon (DECOR!)
						timeline = { ADDED_11_2_7 },
					}),
					i(228657),	-- Scrit's Handmade Girdle
					i(228655),	-- Scrit's Handmade Gloves
					i(228654),	-- Scrit's Handmade Shoes
					i(228656),	-- Scrit's Handmade Shoulders
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40799.05, {	-- Envenomed Invasion
			q(79367, {	-- A Nebb in Need
				sourceQuests = {
					80434,	-- Into the Deeps,
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 215737 },	-- Nebb
				coord = { 65.9, 42.6, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Bundle of Candles
						providers = {
							{ "i", 217116 },	-- Bundle of Candles
							{ "o", 429003 },	-- Crate of Candles
						},
					}),
				},
			}),
			q(79368, {	-- Hair of the Spider
				sourceQuests = { 79367 },	-- A Nebb in Need
				provider = { "n", 215737 },	-- Nebb
				coord = { 65.9, 42.6, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/12 Undercrawler Venom
						provider = { "i", 213178 },	-- Undercrawler Venom
						crs = {
							215739,	-- Invasive Undercrawler
							215769,	-- Invasive Hatchling
							215771,	-- Encroaching Undercrawler
							217484,	-- Bursting Hatchling
						},
					}),
				},
			}),
			q(79369, {	-- Protecting the Harvest
				sourceQuests = { 79367 },	-- A Nebb in Need
				provider = { "n", 217152 },	-- Snubjaw
				coord = { 65.9, 42.7, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/20 Grub Egg
						providers = {
							{ "i", 213209 },	-- Grub Egg
							{ "o", 421820 },	-- Grub Eggs
							{ "o", 422559 },	-- Grub Eggs
						},
						coords = {
							{ 62.3, 43.0, THE_RINGING_DEEPS },
							{ 62.4, 41.8, THE_RINGING_DEEPS },
						},
						cr = 217379,	-- Infested Jawgrub
						_nocoordshift = true,
					}),
				},
			}),
			q(79481, {	-- Tending to the Terrified
				sourceQuests = { 79367 },	-- A Nebb in Need
				provider = { "n", 217152 },	-- Snubjaw
				coord = { 65.9, 42.7, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/6 Terrified Grubtender freed
						provider = { "n", 216383 },	-- Terrified Grubtender
						coord = { 63.0, 42.4, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(79370, {	-- A Poultice for Poison
				sourceQuests = {
					79368,	-- Hair of the Spider
					79369,	-- Protecting the Harvest
					79481,	-- Tending to the Terrified
				},
				provider = { "n", 215737 },	-- Nebb
				coord = { 65.9, 42.6, THE_RINGING_DEEPS },
				qi = 213539,	-- Nebb's Poultice (PQI!)
				groups = {
					objective(1, {	-- 0/1 Poultice applied to Snubjaw
						provider = { "n", 217154 },	-- Snubjaw
						coord = { 61.6, 42.6, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(79371, {	-- A Royal Cure
				sourceQuests = { 79370 },	-- A Poultice for Poison
				provider = { "n", 215737 },	-- Nebb
				coord = { 65.9, 42.6, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Queen Rickiticka's Venom
						provider = { "i", 213218 },	-- Queen Rickiticka's Venom
						coord = { 64.2, 39.8, THE_RINGING_DEEPS },
						cr = 215772,	-- Queen Rickiticka
						_nocoordshift = true,
					}),
					objective(3, {	-- 0/1 Snubjaw cured
						provider = { "n", 217163 },	-- Snubjaw
						coord = { 61.6, 42.6, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(4, {	-- 0/1 Nebb's Improved Poultice
						provider = { "i", 217159 },	-- Nebb's Improved Poultice
					}),
				},
			}),
			q(79372, {	-- A Clutch of Hope
				sourceQuests = { 79371 },	-- A Royal Cure
				provider = { "o", 423581 },	-- Broodmother's Egg
				coord = { 68.1, 39.0, THE_RINGING_DEEPS },
				qi = 215164,	-- Broodmother's Egg (PQI!)
			}),
		}),
		header(HEADERS.AchCriteria, 40799.06, {	-- Fearbreaker
			q(79256, {	-- A Hint of Fear
				sourceQuests = { 78761 },	-- Into the Machine
				provider = { "n", 212742 },	-- Moira Thaurissan
				coord = { 47.2, 34.1, THE_RINGING_DEEPS },
			}),
			q(79258, {	-- Mineral Water Woes
				sourceQuests = { 79256 },	-- A Hint of Fear
				provider = { "n", 215788 },	-- Berrund the Gleaming
				coord = { 55.0, 63.3, THE_RINGING_DEEPS },
			}),
			q(79259, {	-- Put On a Good Face
				sourceQuests = { 79256 },	-- A Hint of Fear
				provider = { "n", 215781 },	-- Moira Thaurissan
				coord = { 55.0, 63.3, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/12 Lashroom Dust
						provider = { "i", 212490 },	-- Lashroom Dust
						crs = {
							215792,	-- Vigorous Lashroom
							215793,	-- Vigorous Lashroom
							217314,	-- Gorged Lashroom
						},
					}),
				},
			}),
			q(79260, {	-- Epicenter
				sourceQuests = {
					79258,	-- Mineral Water Woes
					79259,	-- Put On a Good Face
				},
				provider = { "n", 215822 },	-- Berrund the Gleaming
				coord = { 54.0, 66.6, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Verdant Hulk approached
						provider = { "n", 215813 },	-- Verdant Hulk
						coord = { 49.0, 66.0, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(79261, {	-- Boiling Mad
				sourceQuests = { 79260 },	-- Epicenter
				provider = { "n", 215821 },	-- Moira Thaurissan
				coord = { 54.4, 65.4, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/3 Berrund tracked
						providers = {
							{ "o", 419693 },	-- Seismic Contusion
							{ "o", 423109 },	-- Seismic Contusion
							{ "o", 423110 },	-- Seismic Contusion
						},
						coords = {
							{ 50.8, 59.9, THE_RINGING_DEEPS },
							{ 49.7, 58.4, THE_RINGING_DEEPS },
							{ 50.2, 55.0, THE_RINGING_DEEPS },
						},
						_nocoordshift = true,
					}),
				},
			}),
			q(79263, {	-- Fault Lines
				sourceQuests = { 79261 },	-- Boiling Mad
				provider = { "n", 215824 },	-- Moira Thaurissan
				coord = { 56.1, 50.0, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Find Cave Entrance
						provider = { "n", 220860 },	-- Cave Entrance
					}),
				},
			}),
			q(79262, {	-- Clean Up House
				sourceQuests = { 79261 },	-- Boiling Mad // but require 79263 in quest log
				provider = { "n", 215824 },	-- Moira Thaurissan
				coord = { 56.1, 50.0, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/10 Agitated creatures slain
						providers = {
							{ "n", 215830 },	-- Agitated Scorpid
							{ "n", 215831 },	-- Agitated Borer Spawn
						},
						coords = {
							{ 52.2, 45.8, THE_RINGING_DEEPS },
							{ 52.6, 44.8, THE_RINGING_DEEPS },
						},
						_nocoordshift = true,
					}),
				},
			}),
			q(79264, {	-- These Strong Hands
				sourceQuests = {
					79262,	-- Clean Up House	// probably not required
					79263,	-- Fault Lines
				},
				provider = { "n", 215836 },	-- Berrund the Gleaming
				coord = { 57.2, 45.5, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Witness Moira Thaurissan
						provider = { "n", 215837 },	-- Moira Thaurissan <Queen of the Dark Iron>
						coord = { 53.0, 45.6, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(79265, {	-- Fearbreaker
				sourceQuests = { 79264 },	-- These Strong Hands
				provider = { "n", 217598 },	-- Moira Thaurissan
				coord = { 57.2, 45.6, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Fearbreaker used
						provider = { "n", 217695 },	-- Fearbreaker
					}),
					objective(2, {	-- 0/100% Skardyn slain and Earthen rescued
						providers = {
							{ "n", 215842 },	-- Skardyn Reaver
							{ "n", 215843 },	-- Skardyn Degenerator
							{ "n", 216084 },	-- Injured Earthen
							{ "n", 215844 },	-- Skardyn Devastator
							{ "n", 221307 },	-- Voidstone Behemoth
						},
					}),
					objective(3, {	-- 0/1 Holdout 01
						provider = { "o", 423436 },	-- Fearbreaker
						coord = { 56.3, 50.7, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(4, {	-- 0/1 Holdout 02
						provider = { "o", 423577 },	-- Fearbreaker
						coord = { 53.7, 53.2, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(5, {	-- 0/1 Holdout 03
						provider = { "o", 423583 },	-- Fearbreaker
						coord = { 54.8, 54.4, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(6, {	-- 0/1 Holdout 04
						provider = { "o", 423584 },	-- Fearbreaker
						coord = { 56.8, 54.7, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(79266, {	-- The Bronzebeard Legacy
				sourceQuests = { 79265 },	-- Fearbreaker
				provider = { "n", 216085 },	-- Moira Thaurissan
				coord = { 61.8, 46.6, THE_RINGING_DEEPS },
				groups = {
					i(224449),	-- Fearbreaker's Echo
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40799.07, {	-- Into the Fog
			q(81556, {	-- Foreign Fog
				sourceQuests = {
					80434,	-- Into the Deeps,
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 221043 },	-- Noli Marlen
				coord = { 58.4, 62.3, THE_RINGING_DEEPS },
			}),
			q(81557, {	-- Fog Tags
				sourceQuests = { 81556 },	-- Foreign Fog
				provider = { "n", 221043 },	-- Noli Marlen
				coord = { 58.4, 62.3, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/6 Trackers attached to fog beasts
						provider = { "i", 219469 },	-- Fog Beast Tracker
					}),
				},
			}),
			q(81558, {	-- Unnatural Predators
				sourceQuests = { 81556 },	-- Foreign Fog
				provider = { "n", 221043 },	-- Noli Marlen
				coord = { 58.4, 62.3, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/8 Deepflayer Hunter slain
						provider = { "n", 221198 },	-- Deepflayer Hunter
						coord = { 55.2, 57.6, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(81559, {	-- Fog Follower
				sourceQuests = {
					81557,	-- Fog Tags
					81558,	-- Unnatural Predators
				},
				provider = { "n", 221043 },	-- Noli Marlen
				coord = { 58.4, 62.3, THE_RINGING_DEEPS },
			}),
		}),
		header(HEADERS.AchCriteria, 40799.08, {	-- Magma-nificence
			-- TODO: CHECK THIS QUESTLINE AGAIN...
			q(83092, {	-- An Igneous End
				sourceQuests = {
					80434,	-- Into the Deeps,
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 225582 },	-- Foreman Duinth
				coord = { 41.1, 21.4, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/6 Earthen freed
						provider = { "n", 225471 },	-- Entombed Earthen
						coord = { 37.0, 19.4, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(83160, {	-- Cinderbrew Reserve
				sourceQuests = {
					80434,	-- Into the Deeps,
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 225616 },	-- Cogwin
				coord = { 41.4, 22.5, THE_RINGING_DEEPS },
				groups = {
					i(253172, {	-- Gundargaz Grand Keg (DECOR!)
						timeline = { ADDED_11_2_7 },
					}),
				},
			}),
			q(83152, {	-- Magmanagement
				sourceQuests = {
					80434,	-- Into the Deeps,
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 225582 },	-- Foreman Duinth
				coord = { 41.1, 21.4, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/12 Magma elementals slain
						providers = {
							{ "n", 225389 },	-- Slag Bubble
							{ "n", 225390 },	-- Risen Magma
						},
						coord = { 37.4, 18.8, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(83153, {	-- Sampling Steam
				sourceQuests = {
					80434,	-- Into the Deeps,
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 225583 },	-- Machinist Kilton
				coord = { 41.1, 21.4, THE_RINGING_DEEPS },
				groups = {
					i(219464),	-- Earthen Traveler's Boomstick
					i(269978, {	-- Earthen Traveler's Breaker
						timeline = { ADDED_12_0_1 },
					}),
					i(219466),	-- Earthen Traveler's Chopper
					i(219462),	-- Earthen Traveler's Claymore
					i(219465),	-- Earthen Traveler's Crossbow
					i(269974, {	-- Earthen Traveler's Crusher
						timeline = { ADDED_12_0_1 },
					}),
					i(219458),	-- Earthen Traveler's Dagger
					i(219467),	-- Earthen Traveler's Fist
					i(219461),	-- Earthen Traveler's Gavel
					i(219460),	-- Earthen Traveler's Handaxe
					i(219463),	-- Earthen Traveler's Javelin
					i(219457),	-- Earthen Traveler's Saber
					i(219456),	-- Earthen Traveler's Scepter
					i(219455),	-- Earthen Traveler's Shield
					i(219459),	-- Earthen Traveler's Staff
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40799.09, {	-- Kobold Candles
			q(82946, {	-- Rollin' Down In the Deeps
				sourceQuests = {
					80082,	-- Back to Gundargaz
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 216164 },	-- Gnawbles
				coord = { 47.7, 35.3, THE_RINGING_DEEPS },
				isDaily = true,
				groups = {
					i(227792),	-- Everyday Cache
				},
			}),
			q(79343, {	-- Everyday I'm Snufflin'
				description = STRANGE_LUMP_OF_WAX_IS_A_SOMEWHAT_RARE_DESCRIPTION,
				sourceQuests = {
					80082,	-- Back to Gundargaz
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				qs = 228228,	-- Strange Lump of Wax (QS!)
				coord = { 47.7, 35.3, THE_RINGING_DEEPS },
			}),
			q(79683, {	-- Home is Where the Candle Is
				sourceQuests = {
					80082,	-- Back to Gundargaz
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				qgs = {
					222803,	-- Skitter
					213152,	-- Skitter
				},
				coord = { 47.1, 33.3, THE_RINGING_DEEPS },
				groups = {
					i(223625),	-- Cinderwold Sizzlestinger (PET!)
				},
			}),
			q(81999, {	-- New Home, New Candle!
				-- sourceQuests = { 80082 },	-- Back to Gundargaz
				provider = { "n", 216567 },	-- Janky
				coord = { 47.8, 35.4, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Meet Janky in the Cinderwold
						provider = { "o", 443523 },	-- Elevator Lever
						coord = { 49.2, 44.4, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(79552, {	-- Hot Wax
				sourceQuests = { 81999 },	-- New Home, New Candle!
				provider = { "n", 219674 },	-- Janky
				coord = { 72.1, 42.1, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/12 Fire Bee Wax
						providers = {
							{ "i", 216670 },	-- Fire Bee Wax
							{ "o", 430215 },	-- Molten Wax
						},
					}),
				},
			}),
			q(79998, {	-- Mite Not Right
				sourceQuests = { 81999 },	-- New Home, New Candle!
				provider = { "n", 219674 },	-- Janky
				coord = { 72.1, 42.1, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/100% Janky's Smoke Pump Activated
						provider = { "n", 222276 },	-- Infesting Cindermite
						coord = { 71.8, 41.6, ISLE_OF_DORN },
					}),
				},
			}),
			q(80000, {	-- Beebiter
				sourceQuests = {
					79552,	-- Hot Wax
					79998,	-- Mite Not Right
				},
				provider = { "n", 219674 },	-- Janky
				coord = { 72.1, 42.1, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/1 Beebiter slain
						provider = { "n", 222284 },	-- Beebiter
						coord = { 69.8, 41.8, ISLE_OF_DORN },
					}),
				},
			}),
			q(80202, {	-- Hot Pollenate-o
				sourceQuests = {
					79552,	-- Hot Wax
					79998,	-- Mite Not Right
				},
				provider = { "n", 219674 },	-- Janky
				coord = { 72.1, 42.1, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/100% Pollen Rich Cinderbloom touched
						provider = { "n", 219672 },	-- KC: Pollen Delivered
					}),
				},
			}),
			q(79565, {	-- Janky Candles
				sourceQuests = {
					80000,	-- Beebiter
					80202,	-- Hot Pollenate-o
				},
				provider = { "n", 219674 },	-- Janky
				coord = { 72.1, 42.1, ISLE_OF_DORN },
				groups = {
					objective(1, {	-- 0/1 Speak with Bosh
						provider = { "n", 218407 },	-- KC: Talked to Bosh
					}),
					objective(2, {	-- 0/1 Speak with Innkeeper Brax about Bosh's tab
						provider = { "n", 218409 },	-- KC: Talked to Innkeeper
					}),
					objective(3, {	-- 0/1 Speak with Foreman Shalea about the construction
						provider = { "n", 218410 },	-- KC: Talked to Foreman Shalea
					}),
					objective(4, {	-- 0/1 Speak to Machinist Valyka about the tools
						provider = { "n", 219733 },	-- KC: Talked to Valyka
					}),
					objective(5, {	-- 0/1 Speak to Foreman Svart about the coal shipment
						provider = { "n", 219736 },	-- KC: Talked to Svart
					}),
					objective(6, {	-- 0/12 Elementally Active Coal
						providers = {
							{ "i", 224253 },	-- Elementally Active Coal
							{ "o", 430551 },	-- Coal Shipment
						},
					}),
					objective(7, {	-- 0/1 Coal deliverd to Valyka
						provider = { "n", 218406 },	-- KC: Coal Delivered
					}),
					objective(8, {	-- 0/1 Freshly Smithed Tools
						provider = { "i", 217395 },	-- Freshly Smithed Tools
					}),
					objective(9, {	-- 0/1 Order delivered to Shalea
						provider = { "n", 218405 },	-- KC: Pick Delivered
					}),
					objective(12, {	-- 0/1 Begrudgingly Poured Cinderbrew
						provider = { "i", 224262 },	-- Begrudgingly Poured Cinderbrew
					}),
					objective(13, {	-- 0/1 Merchant Stall Parts
						provider = { "i", 216681 },	-- Merchant Stall Parts
					}),
					--
					i(258267, {	-- Candle-Festooned Wooden Awning (DECOR!)
						timeline = { ADDED_11_2_7 },
					}),
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40799.10, {	-- Kobold Work Crew
			q(80058, {	-- Kobold Kleanup
				-- sourceQuests = { 80082 },	-- Back to Gundargaz
				provider = { "n", 216568 },	-- Fourman Grimes
				coord = { 47.8, 35.4, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/3 Overgrowth pulled
						provider = { "n", 218666 },	-- Encroaching Overgrowth
					}),
					objective(2, {	-- 0/6 Rubble cleared
						provider = { "n", 218653 },	-- KC: Rubble Cleared
					}),
					objective(3, {	-- 0/8 Stoneskitterer caught
						provider = { "n", 218638 },	-- Infesting Stoneskitterer
						coord = { 43.6, 34.6, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(79556, {	-- On the Job Training
				sourceQuests = { 80058 },	-- Kobold Kleanup
				provider = { "n", 217131 },	-- Fourman Grimes
				coord = { 47.3, 31.9, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Steamwarden Hurlt spoken to
						provider = { "n", 216600 },	-- Steamwarden Hurlt
						coord = { 43.0, 31.6, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(79680, {	-- Pipe Patching
				sourceQuests = { 79556 },	-- On the Job Training
				provider = { "n", 217131 },	-- Fourman Grimes
				coord = { 47.3, 31.9, THE_RINGING_DEEPS },
			}),
			q(79681, {	-- Plumber Power
				sourceQuests = { 79556 },	-- On the Job Training
				provider = { "n", 217131 },	-- Fourman Grimes
				coord = { 47.3, 31.9, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Tunnel Rat Crew Boss spoken to
						provider = { "n", 218474 },	-- Tunnel Rat Crew Boss
						coord = { 44.2, 31.0, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(79682, {	-- Critical Pressure!
				sourceQuests = {
					79680,	-- Pipe Patching
					79681,	-- Plumber Power
				},
				provider = { "n", 217131 },	-- Fourman Grimes
				coord = { 47.3, 31.9, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Pressure relieved
						provider = { "n", 218512 },	-- KC: Pressure Relieved
					}),
					objective(2, {	-- 0/1 Geothermus slain
						provider = { "n", 217416 },	-- Geothermus
						coord = { 43.8, 32.2, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					-- currency(2902),	-- The Assembly of the Deeps Commendation, one-time Warband bonus
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40799.11, {	-- Kobold Story Time
			q(79504, {	-- Dripsy Forgot Her Candle
				sourceQuests = {
					80434,	-- Into the Deeps,
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 216438 },	-- Granny Scribbles
				coord = { 48.0, 35.7, THE_RINGING_DEEPS },
				-- Instance ID 2601
				-- maps = { x },	-- could be scenario mapID but it is not here?
				groups = {
					objective(1, {	-- 0/1 Ask Granny Scribbles about Dripsy
						provider = { "n", 222661 },	-- KC: Talk to Granny Scribbles
					}),
					objective(2, {	-- 0/12 Shiny Rock or Sweetmeat
						provider = { "i", 224294 },	-- Shiny Rock or Sweetmeat
					}),
					objective(3, {	-- 0/1 KC: Moved From Start Position slain
						provider = { "n", 220419 },	-- KC: Moved From Start Position
					}),
					o(421525, {	-- Shinies
						i(217997),	-- Shiny Rock (QI!)
					}),
					i(217998),	-- Sweetmeat (QI!)
				},
			}),
			q(79505, {	-- Chomps and the Cave-In
				sourceQuests = { 79504 },	-- Dripsy Forgot Her Candle
				provider = { "n", 216438 },	-- Granny Scribbles
				coord = { 48.0, 35.7, THE_RINGING_DEEPS },
				-- Instance ID 2601
				-- maps = { x },	-- could be scenario mapID
				groups = {
					objective(1, {	-- 0/1 Ask Granny Scribbles about Chomps
						provider = { "n", 222662 },	-- KC: Talk to Granny Scribbles
					}),
					objective(2, {	-- 0/1 KC: Moved From Start Position slain
						provider = { "n", 220419 },	-- KC: Moved From Start Position
					}),
					objective(3, {	-- 0/1 Dig up high
						provider = { "n", 220549 },	-- KC: Dug Too High
					}),
					objective(4, {	-- 0/8 Trapped Kobolds freed
						provider = { "n", 220532 },	-- Trapped Kobold
						coord = { 60.6, 39.2, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(79507, {	-- The Day the Stoneheads Came
				sourceQuests = { 79505 },	-- Chomps and the Cave-In
				provider = { "n", 216438 },	-- Granny Scribbles
				coord = { 48.0, 35.7, THE_RINGING_DEEPS },
				-- Instance ID 2601
				-- maps = { x },	-- could be scenario mapID
				groups = {
					objective(1, {	-- 0/1 Ask Granny Scribbles about the Day the Stoneheads Came
						provider = { "n", 222663 },	-- KC: Talk to Granny Scribbles
					}),
					objective(2, {	-- 0/1 KC: Moved From Start Position slain
						provider = { "n", 220419 },	-- KC: Moved From Start Position
					}),
					objective(3, {	-- 0/1 Softsnout's Favorite Shovel
						providers = {
							{ "i", 218249 },	-- Softsnout's Favorite Shovel
							{ "o", 436933 },	-- Softsnout's Favourite Shovel
						},
					}),
					objective(4, {	-- 0/100% Save what can be saved
						providers = {
							{ "n", 220705 },	-- KC: Helped
							{ "n", 220792 },	-- Stonehead Koboldcrusher
							{ "n", 220748 },	-- KC: Helped Small
						},
						coord = { 52.0, 22.4, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					o(421597, {	-- Village Center
						i(224403),	-- Heirloom Wax (QI!)
					}),
					o(421599, {	-- Local Industry
						i(224402),	-- Krafting Tools (QI!)
					}),
					o(421594, {	-- Gainful Employment
						i(224401),	-- Run Far Food (QI!)
					}),
					o(421592, {	-- Life Savings
						i(224400),	-- See Where Running Candles (QI!)
					}),
				},
			}),
			q(79508, {	-- Mipsy Mole-Rider
				sourceQuests = { 79507 },	-- The Day the Stoneheads Came
				provider = { "n", 216438 },	-- Granny Scribbles
				coord = { 48.0, 35.7, THE_RINGING_DEEPS },
				-- Instance ID 2601
				-- maps = { x },	-- could be scenario mapID
				groups = {
					objective(1, {	-- 0/1 Ask Granny Scribbles about Mipsy
						provider = { "n", 222664 },	-- KC: Talk to Granny Scribbles
					}),
					objective(2, {	-- 0/1 KC: Moved From Start Position slain
						provider = { "n", 220419 },	-- KC: Moved From Start Position
					}),
					objective(3, {	-- 0/1 Hungry Mole mounted
						provider = { "n", 220945 },	-- KC: Hungry Mole Bothered
					}),
					objective(4, {	-- 0/1 Juicy Grub collected
						provider = { "n", 217011 },	-- Juicy Grub
						coord = { 67.6, 39.4, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(5, {	-- 0/1 Hungry Mole mounted
						provider = { "n", 217013 },	-- Hungry Mole
						coord = { 67.4, 39.8, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(6, {	-- 0/10 Mole riding course completed
						provider = { "n", 220893 },	-- KC: Mole Course Flag
					}),
				},
			}),
			q(79510, {	-- The Wickless Candle
				sourceQuests = { 79508 },	-- Mipsy Mole-Rider
				provider = { "n", 216438 },	-- Granny Scribbles
				coord = { 48.0, 35.7, THE_RINGING_DEEPS },
				-- Instance ID 2601
				-- maps = { x },	-- could be scenario mapID
				groups = {
					objective(1, {	-- 0/1 Ask Granny Scribbles about the Wickless Candle
						provider = { "n", 222665 },	-- KC: Talk to Granny Scribbles
					}),
					objective(2, {	-- 0/1 KC: Moved From Start Position slain
						provider = { "n", 220419 },	-- KC: Moved From Start Position
					}),
					objective(3, {	-- 0/1 Climbing started
						provider = { "n", 221018 },	-- KC: Start Climbing
					}),
					objective(4, {	-- 0/1 KC: Climb Mid slain
						provider = { "n", 221022 },	-- KC: Climb Mid
					}),
					objective(5, {	-- 0/1 KC: Climb High slain
						provider = { "n", 221021 },	-- KC: Climb High
					}),
					objective(7, {	-- 0/1 Prooftelling Flower
						providers = {
							{ "i", 219224 },	-- Prooftelling Flower
							{ "o", 421735 },	-- Prooftelling Flower
						},
					}),
					--
					i(258262, {	-- Kobold Digger's Chair (DECOR!)
						timeline = { ADDED_11_2_7 },
					}),
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40799.12, {	-- Rampage at Nibelgaz Mine
			q(79148, {	-- The Nibelgaz Refinery
				sourceQuests = {
					80434,	-- Into the Deeps,
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 215208 },	-- Orsenth
				coord = { 51.0, 14.9, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/6 Rescue Refinery Workers
						provider = { "i", 218356 },	-- Healing Clay
					}),
				},
			}),
			q(79149, {	-- Rampage in the Refinery
				sourceQuests = {
					80434,	-- Into the Deeps,
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 215234 },	-- Ferdagor
				coord = { 51.4, 14.3, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/10 Rampaging Elemental slain
						providers = {
							{ "n", 215232 },	-- Rampaging Elemental
							{ "n", 216025 },	-- Rampaging Elemental
						},
						coords = {
							{ 46.2, 12.2, THE_RINGING_DEEPS },
							{ 51.6, 12.4, THE_RINGING_DEEPS },
						},
						_nocoordshift = true,
					}),
				},
			}),
			q(79679, {	-- Muddled Mind in the Mine
				sourceQuests = {
					79149,	-- Rampage in the Refinery
					79148,	-- The Nibelgaz Refinery
				},
				provider = { "n", 215208 },	-- Orsenth
				coord = { 51.0, 14.9, THE_RINGING_DEEPS },
			}),
			q(79193, {	-- Spinning Spore Spines
				sourceQuests = { 79679 },	-- Muddled Mind in the Mine
				provider = { "n", 215209 },	-- Munderut
				coord = { 52.8, 8.8, THE_RINGING_DEEPS },
				groups = {
					i(212529),	-- Spore Spines (QI!)
				},
			}),
			q(79194, {	-- To the Source
				sourceQuests = { 79193 },	-- Spinning Spore Spines
				provider = { "n", 217474 },	-- Keldaz
				coord = { 51.1, 14.8, THE_RINGING_DEEPS },
			}),
			q(79944, {	-- Raging Rifts
				sourceQuests = { 79194 },	-- To the Source
				provider = { "n", 223000 },	-- Keldaz
				coord = { 55.3, 11.1, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/4 Defeat Elemental Rifts
						provider = { "n", 217914 },	-- Elemental Rift
						coord = { 50.8, 12.6, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					i(226672),	-- Band of Elemental Chaos
				},
			}),
			q(79327, {	-- The Glittering Shard
				sourceQuests = { 79944 },	-- Raging Rifts
				qs = 212595,	-- Glittering Shard (QS!)
				coord = { 57.0, 16.0, THE_RINGING_DEEPS },
			}),
		}),
		header(HEADERS.AchCriteria, 40799.13, {	-- Abysmal Extraction
			q(83155, {	-- Tired of Tripping
				sourceQuests = {
					80434,	-- Into the Deeps,
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 225608 },	-- Prospera Cogwail
				coord = { 63.7, 79.2, THE_RINGING_DEEPS },
			}),
			q(83159, {	-- A Little Off the Top
				sourceQuests = { 83155 },	-- Tired of Tripping
				provider = { "n", 225608 },	-- Prospera Cogwail
				coord = { 63.7, 79.2, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Alhainr's Skull
						provider = { "i", 224779 },	-- Alhainr's Skull
						coord = { 58.8, 92.4, THE_RINGING_DEEPS },
						cr = 225610,	-- Alhainr
						_nocoordshift = true,
					}),
				},
			}),
			q(83162, {	-- Put it Back, Put it Back!
				sourceQuests = { 83159 },	-- A Little Off the Top
				provider = { "n", 226336 },	-- Prospera Cogwail
				coord = { 63.7, 79.2, THE_RINGING_DEEPS },
				groups = {
					objective(2, {	-- 0/1 Get a ride from Prospera
						provider = { "n", 226367 },	-- Prospera Cogwail
						coord = { 59.6, 79.2, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(3, {	-- 0/1 Get the skull out of town
						provider = { "o", 452690 },	-- Alhainr's Skull
						coord = { 56.9, 94.2, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40799.14, {	-- Revenge in the Rumbling Wastes
			q(81655, {	-- Juicy Krolusk Meat
				sourceQuests = {
					80434,	-- Into the Deeps,
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 220417 },	-- Kagfritha
				coord = { 62.2, 46.9, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/4 Juicy Krolusk Meat
						provider = { "i", 219493 },	-- Juicy Krolusk Meat
						crs = {
							221358,	-- Waste Krolusk
							225388,	-- Krolusk Whelpling
						},
					}),
				},
			}),
			q(81669, {	-- Sticks and Bones
				sourceQuests = { 81655 },	-- Juicy Krolusk Meat
				provider = { "n", 220417 },	-- Kagfritha
				coord = { 62.2, 46.9, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/6 Burn Deepsflayer Nests
						provider = { "o", 439784 },	-- Deepsflayer Nest
						coord = { 58.5, 48.7, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(81672, {	-- In a Pinch
				sourceQuests = {
					81655,	-- Juicy Krolusk Meat
					81669,	-- Sticks and Bones
				},
				provider = { "n", 220417 },	-- Kagfritha
				coord = { 62.2, 46.9, THE_RINGING_DEEPS },
				qi = 219510,	-- Scorpion Bait (PQI!)
				groups = {
					objective(1, {	-- 0/1 Place the meaty bait
						provider = { "o", 439800 },	-- Meaty Bait
						coord = { 57.8, 50.6, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(2, {	-- 0/1 Smaragthr slain
						provider = { "n", 220362 },	-- Smaragthr
						coord = { 57.8, 50.4, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40799.15, {	-- Tired of Rest
			q(80576, {	-- Listener Lost
				sourceQuests = {
					80434,	-- Into the Deeps,
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 220600 },	-- Haimaz
				coord = { 60.4, 45.7, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Find Brennok
						provider = { "n", 220597 },	-- Brennok
						coord = { 57.8, 45.4, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(80676, {	-- Defragmenting Memory
				sourceQuests = { 80576 },	-- Listener Lost
				provider = { "n", 220597 },	-- Brennok
				coord = { 63.4, 43.4, THE_RINGING_DEEPS },
				groups = {
					i(220999),	-- Missing Page (QI!)
				},
			}),
			q(81613, {	-- Let's Not Worry Her
				sourceQuests = { 80676 },	-- Defragmenting Memory
				provider = { "n", 220597 },	-- Brennok
				coord = { 63.4, 43.4, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Return to Haimaz
						provider = { "n", 220600 },	-- Haimaz
						coord = { 56.2, 45.6, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(80577, {	-- Readying the Recitation
				sourceQuests = { 81613 },	-- Let's Not Worry Her
				provider = { "n", 220600 },	-- Haimaz
				coord = { 62.0, 45.5, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Stuck Minecart moved
						provider = { "n", 222727 },	-- Stuck Mine Cart
					}),
					objective(2, {	-- 0/3 Mislaid Tool
						providers = {
							{ "i", 224008 },	-- Mislaid Tool
							{ "o", 449135 },	-- Mislaid Tool
							{ "o", 449140 },	-- Mislaid Tool
						},
					}),
					objective(3, {	-- 0/1 Plaque cleaned
						provider = { "o", 442376 },	-- Stubborn Moss
						coord = { 58.6, 44.3, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(82224, {	-- Check on the Compiler
				sourceQuests = { 80577 },	-- Readying the Recitation
				provider = { "n", 220600 },	-- Haimaz
				coord = { 62.8, 44.2, THE_RINGING_DEEPS },
				isBreadcrumb = true,
			}),
			q(80578, {	-- The Common Costume
				sourceQuests = {
					82224,	-- Check on the Compiler
					81613,	-- Let's Not Worry Her
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 220597 },	-- Brennok
				coord = { 61.9, 45.5, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Speak to Resting Miners
						provider = { "n", 221011 },	-- Resting Miner
						coord = { 57.6, 46.0, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(2, {	-- 0/1 Miner's Clothes
						providers = {
							{ "i", 221472 },	-- Miner's Clothes
							{ "o", 442658 },	-- Spare Miner's Clothes
						},
					}),
				},
			}),
			q(80593, {	-- A Sip of Cinder
				sourceQuests = {
					80577,	-- Readying the Recitation
					-- 80578,	-- The Common Costume // unsure about this one
				},
				provider = { "n", 220600 },	-- Haimaz
				coord = { 62.0, 45.5, THE_RINGING_DEEPS },
				groups = {
					objective(2, {	-- 0/1 Cask-cruncher killed
						provider = { "n", 222973 },	-- Cask-Cruncher
						coord = { 52.8, 53.4, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					o(437628, {	-- Nearly-empty Cask
						i(221000),	-- Nearly-empty Cask (QI!)
					}),
					i(221001),	-- Cinderbrew Flask (QI!)
				},
			}),
			q(80682, {	-- One Last Story
				sourceQuests = { 80593 },	-- A Sip of Cinder
				provider = { "n", 220597 },	-- Brennok
				coord = { 61.9, 45.5, THE_RINGING_DEEPS },
			}),
			q(82144, {	-- On the Road
				sourceQuests = { 80682 },	-- One Last Story
				provider = { "n", 220600 },	-- Haimaz
				coord = { 57.4, 43.1, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Brennok rescued
						provider = { "n", 223091 },	-- Grimlurk
						coord = { 52.4, 40.8, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					i(228673),	-- Compiler's Chain Clasp
					i(228674),	-- Compiler's Greaves
					i(228668),	-- Compiler's Handwraps
					i(228671),	-- Compiler's Shoulderguards
					i(253040, {	-- Coreway Sentinel Lamppost (DECOR!)
						timeline = { ADDED_11_2_7 },
					}),
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40799.16, {	-- Frolicking in the Fetid Grotto
			q(81693, {	-- Desperately Seeking Skorthuz
				sourceQuests = {
					80434,	-- Into the Deeps,
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 220415 },	-- Hrandaz
				coord = { 62.4, 48.0, THE_RINGING_DEEPS },
			}),
			q(81712, {	-- Lisky Business
				sourceQuests = { 81693 },	-- Desperately Seeking Skorthuz
				provider = { "n", 220446 },	-- Skorthuz
				coord = { 64.9, 41.5, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Find Lisky
						provider = { "n", 220448 },	-- Lisky
						coord = { 61.4, 39.2, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(81713, {	-- Oozemodious
				sourceQuests = {
					81693,	-- Desperately Seeking Skorthuz
					81712,	-- Lisky Business
				},
				provider = { "n", 220446 },	-- Skorthuz
				coord = { 64.9, 41.5, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/6 Tentacular Slime slain
						provider = { "n", 220364 },	-- Tentacular Slime
						coord = { 60.8, 39.6, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(2, {	-- 0/1 Oozemodius slain
						provider = { "n", 220410 },	-- Oozemodius
						coord = { 62.4, 39.4, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
		}),
		header(HEADERS.Item, 221765, {	-- Stonevault Mechsuit
			q(84020, {	-- A Mech in Need
				qs = 226683,	-- Malfunctioning Mechsuit (QS!)
				coord = { 47.0, 32.4, THE_RINGING_DEEPS },
			}),
			q(84021, {	-- Machine Without Cogs
				sourceQuest = 84020,	-- A Mech in Need
				provider = { "n", 213875  },	-- Speaker Jurlax
				coord = { 47.0, 32.4, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Overclocked Gear-a-Rang Launcher
						cost = {{ "i", 219301, 1 }},	-- Overclocked Gear-a-Rang Launcher
					}),
				},
			}),
			q(84023, {	-- Orienting Ourselves
				sourceQuest = 84021,	-- Machine Without Cogs
				provider = { "n", 213875  },	-- Speaker Jurlax
				coord = { 47.0, 32.4, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Synergistic Brewterializer
						cost = {{ "i", 219299, 1 }},	-- Synergistic Brewterializer
					}),
				},
			}),
			q(84024, {	-- Clutching Control
				sourceQuest = 84023,	-- Orienting Ourselves
				provider = { "n", 213875  },	-- Speaker Jurlax
				coord = { 47.0, 32.4, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Burin of the Candle King
						cost = {{ "i", 219306, 1 }},	-- Burin of the Candle King
					}),
				},
			}),
			q(84025, {	-- Repurposed, Restored
				sourceQuest = 84024,	-- Clutching Control
				provider = { "n", 213875  },	-- Speaker Jurlax
				coord = { 47.0, 32.4, THE_RINGING_DEEPS },
				groups = {
					i(221765, {	-- Stonevault Mechsuit (MOUNT!)
						-- tagged with cost here so that it shows under the start of the quest chain item as well
						cost = { { "i", 226683, 1 } },	-- Malfunctioning Mechsuit
					}),
				},
			}),
		}),
		-- Area where Janky quest leads (New Home, New Candle)
		q(82952, {	-- An Opportunity to Relax
			sourceQuests = {
				80434,	-- Into the Deeps,
				TWW_ACCOUNT_CAMPAIGN_QUEST,
			},
			sourceQuestNumRequired = 1,
			provider = { "n", 224966 },	-- Mindi Maxlof
			coord = { 53.8, 43.8, THE_RINGING_DEEPS },
			groups = {
				objective(1, {	-- 0/6 Flyers Handed Out
					provider = { "i", 224417 },	-- Stack of Flyers
				}),
			},
		}),
		q(82956, {	-- To Opportunity Point
			sourceQuests = { 82952 },	-- An Opportunity to Relax
			provider = { "n", 224966 },	-- Mindi Maxlof
			coord = { 53.8, 43.8, THE_RINGING_DEEPS },
			groups = {
				i(224551),	-- Drink Voucher (QI!)
			},
		}),
		q(82195, {	-- Rust and Redemption
			sourceQuests = {
				80434,	-- Into the Deeps,
				TWW_ACCOUNT_CAMPAIGN_QUEST,
			},
			sourceQuestNumRequired = 1,
			provider = { "o", 443532 },	-- Rusted Lever
			coord = { 53.3, 44.6, THE_RINGING_DEEPS },
			groups = {
				objective(1, {	-- 0/3 Pure Crawler Extract
					provider = { "i", 221970 },	-- Pure Crawler Extract
					crs = {
						223069,	-- Underdrip Crawler
						223085,	-- Crawler Sproutling
					},
				}),
			},
		}),
		-- ?
		q(83165, {	-- Badly Behaved Bot
			-- sourceQuests = { x },	-- ?
			provider = { "n", 223759 },	-- Sinruna
			coord = { 60.2, 57.0, THE_RINGING_DEEPS },
		}),
		------ Class Specific ------
		q(78895, {	-- A Shadow Over Gundargaz
			sourceQuests = { 78838 },	-- Cogs in the Machine
			provider = { "n", 213869 },	-- Watcher Toki
			coord = { 48.0, 34.8, THE_RINGING_DEEPS },
			classes = { DEMONHUNTER, WARLOCK },
			groups = {
				objective(1, {	-- 0/1 Investigate the Market
					provider = { "o", 414045 },	-- Fresh Demon Blood
					coord = { 44.0, 34.4, THE_RINGING_DEEPS },
					_nocoordshift = true,
				}),
				objective(2, {	-- 0/1 Investigate the Junction
					provider = { "o", 414047 },	-- Fresh Demon Blood
					coord = { 44.4, 29.4, THE_RINGING_DEEPS },
					_nocoordshift = true,
				}),
				objective(3, {	-- 0/1 Investigate the Tunnel
					provider = { "o", 414048 },	-- Fresh Demon Blood
					coord = { 43.5, 29.4, THE_RINGING_DEEPS },
					_nocoordshift = true,
				}),
				objective(4, {	-- 0/1 Daughter of Alizabal slain
					provider = { "n", 214142 },	-- Daughter of Alizabal
					coord = { 43.4, 29.4, THE_RINGING_DEEPS },
					_nocoordshift = true,
				}),
				i(219919),	-- Blade of Hatred [Demon Hunter]
				i(219923),	-- Blade of Hatred [Warlock]
			},
		}),
		q(78877, {	-- Bless These Homes
			-- sourceQuests = { x },	-- ?
			provider = { "n", 213875 },	-- Speaker Jurlax
			coord = { 47.0, 32.4, THE_RINGING_DEEPS },
			classes = { PRIEST, PALADIN },
			groups = {
				objective(1, {	-- 0/8 Bless Gundargaz Incense
					provider = { "n", 226091 },	-- Machine Incense
				}),
			},
		}),
		q(78874, {	-- Conjured Help
			-- sourceQuests = { x },	-- ?
			provider = { "n", 213840 },	-- Innkeeper Brax <Innkeeper>
			coord = { 48.0, 32.2, THE_RINGING_DEEPS },
			classes = { MAGE },
			groups = {
				objective(1, {	-- 0/1 Bring Innkeeper Brax 80 Conjured Mana Buns
					provider = { "n", 213840 },	-- Innkeeper Brax <Innkeeper>
					coord = { 43.8, 32.2, THE_RINGING_DEEPS },
					_nocoordshift = true,
				}),
			},
		}),
		q(78879, {	-- Evoking the Forge
			-- sourceQuests = { x },	-- ?
			provider = { "n", 213841 },	-- Foreman Svart
			coord = { 47.4, 28.4, THE_RINGING_DEEPS },
			classes = { EVOKER },
		}),
		q(78827, {	-- Go Take Candle!
			-- sourceQuests = { x },	-- ?
			provider = { "o", 413694 },	-- Suspicious Vent
			coord = { 48.1, 32.0, THE_RINGING_DEEPS },
			classes = { ROGUE },
			groups = {
				objective(1, {	-- 0/6 Steal candles
					provider = { "o", 413713 },	-- Candle
					coord = { 44.0, 31.9, THE_RINGING_DEEPS },
					_nocoordshift = true,
				}),
			},
		}),
		q(78860, {	-- More Candles!
			sourceQuests = { 78827 },	-- Go Take Candle!
			provider = { "o", 413694 },	-- Suspicious Vent
			coord = { 48.1, 32.0, THE_RINGING_DEEPS },
			classes = { ROGUE },
			groups = {
				objective(1, {	-- 0/12 Steal candles
					provider = { "o", 413854 },	-- Candle
					coord = { 44.0, 31.9, THE_RINGING_DEEPS },
					_nocoordshift = true,
				}),
			},
		}),
		q(83326, {	-- The Final Candle
			sourceQuests = { 78860 },	-- More Candles!
			provider = { "o", 413694 },	-- Suspicious Vent
			coord = { 48.1, 32.0, THE_RINGING_DEEPS },
			classes = { ROGUE },
			groups = {
				objective(1, {	-- 0/1 Steal the Big Candle
					provider = { "o", 413870 },	-- The Big Candle
					coord = { 44.8, 32.5, THE_RINGING_DEEPS },
					_nocoordshift = true,
				}),
			},
		}),
		------ Miscellaneous ------
		q(78918, {	-- Brax's Brass Knuckles
			sourceQuests = {
				80434,	-- Into the Deeps,
				TWW_ACCOUNT_CAMPAIGN_QUEST,
			},
			sourceQuestNumRequired = 1,
			provider = { "n", 213840 },	-- Innkeeper Brax
			coord = { 48.0, 32.2, THE_RINGING_DEEPS },
			groups = {
				objective(1, {	-- 0/1 Brax's Brass Knuckles
					provider = { "i", 211493 },	-- Brax's Brass Knuckles
					crs = {
						214448,	-- Terrace Basilisk
						214958,	-- Creeping Lashroom
						214962,	-- Undercrawler
						215702,	-- Disturbed Kelp
						219799,	-- Sweetsnuffler
						223069,	-- Underdrip Crawler
					},
				}),
				objective(2, {	-- 0/6 Pacify Rowdy Patrons
					provider = { "n", 214479 },	-- Rowdy Patron
					coord = { 44.0, 32.4, THE_RINGING_DEEPS },
					_nocoordshift = true,
				}),
				i(219379),	-- Brax's Brass Knuckle
			},
		}),
		q(79206, {	-- Broken Memories
			sourceQuests = { 78634 },	-- Leave No Stone Behind
			qs = 212178,	-- Faded Memory Gem (QS!)
		}),
		q(78900, {	-- On Cold, Dark Wings
			sourceQuests = {
				78838,	-- Cogs in the Machine
				TWW_ACCOUNT_CAMPAIGN_QUEST,
			},
			sourceQuestNumRequired = 1,
			provider = { "n", 213869 },	-- Watcher Toki
			coord = { 48.0, 34.8, THE_RINGING_DEEPS },
			groups = {
				objective(1, {	-- 0/1 The Ringing Death slain
					provider = { "n", 214162 },	-- The Ringing Death
					coord = { 47.2, 35.4, THE_RINGING_DEEPS },
					_nocoordshift = true,
				}),
			},
		}),
		q(82226, {	-- Papers? Please!
			sourceQuests = {
				80434,	-- Into the Deeps,
				TWW_ACCOUNT_CAMPAIGN_QUEST,
			},
			sourceQuestNumRequired = 1,
			provider = { "n", 223184 },	-- Garv Gearwhistle
			coord = { 64.9, 78.6, THE_RINGING_DEEPS },
			groups = {
				objective(1, {	-- 0/6 Troublemakers dealt with
					providers = {
						{ "n", 223180 },	-- Arriving Prospector
						{ "n", 223185 },	-- Arriving Prospector
					},
					coord = { 60.6, 78.4, THE_RINGING_DEEPS },
					_nocoordshift = true,
				}),
			},
		}),
		q(83331, {	-- Preserve and Pretend
			sourceQuests = { 80434 },	-- Into the Deeps,
			provider = { "n", 226255 },	-- Chive
			coord = { 58.3, 32.1, THE_RINGING_DEEPS },
			groups = {
				objective(3, {	-- 0/1 History A interacted
					provider = { "o", 454284 },	-- Dig Spot
					coord = { 54.7, 32.2, THE_RINGING_DEEPS },
					_nocoordshift = true,
				}),
				objective(5, {	-- 0/1 History B interacted
					provider = { "o", 454531 },	-- Dig Spot
					coord = { 55.4, 32.5, THE_RINGING_DEEPS },
					_nocoordshift = true,
				}),
				objective(7, {	-- 0/1 History C interacted
					provider = { "o", 454532 },	-- Dig Spot
					coord = { 55.8, 31.6, THE_RINGING_DEEPS },
					_nocoordshift = true,
				}),
				objective(9, {	-- 0/1 History D interacted
					provider = { "o", 454533 },	-- Dig Spot
					coord = { 54.9, 31.6, THE_RINGING_DEEPS },
					_nocoordshift = true,
				}),
				objective(11, {	-- 0/1 History E interacted
					provider = { "o", 454534 },	-- Dig Spot
					coord = { 55.3, 31.1, THE_RINGING_DEEPS },
					_nocoordshift = true,
				}),
				objective(13, {	-- 0/1 History F interacted
					provider = { "o", 454535 },	-- Dig Spot
					coord = { 54.7, 33.2, THE_RINGING_DEEPS },
					_nocoordshift = true,
				}),
			},
		}),
		n(BONUS_OBJECTIVES, sharedData({
			lockCriteria = { 1, "lvl", 80 },
		},{
			q(82615, {	-- Reclaiming the Waterworks
				coord = { 44.7, 44.5, THE_RINGING_DEEPS },
				groups = {
					objective(2, {	-- 0/4 Waterworks Brute slain
						provider = { "n", 222979 },	-- Waterworks Brute
						coord = { 41.0, 45.0, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(4, {	-- 0/4 Unstable Dynamite
						providers = {
							{ "i", 223888 },	-- Unstable Dynamite
							{ "o", 446357 },	-- Chest of Dynamite
						},
						coord = { 42.5, 42.4, THE_RINGING_DEEPS },
						cr = 223918,	-- Waterworks Dynamo
						_nocoordshift = true,
					}),
				},
			}),
			q(79257, {	-- Grotto Grievances
				coord = { 54.6, 71.2, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/100% Living Grotto contained
						providers = {
							{ "n", 215793 },	-- Vigorous Lashroom
							{ "n", 215792 },	-- Vigorous Lashroom
							{ "n", 215810 },	-- Spring Elemental
							{ "n", 215811 },	-- Spring Elemental
							{ "n", 217394 },	-- Noxious Sporesponge
							{ "n", 217314 },	-- Gorged Lashroom
						},
					}),
				},
			}),
			q(81981, {	-- What Army?
				sourceQuests = {
					80514,	-- Break out Berrund!
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				coord = { 70.7, 39.8, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/100% Disrupt the Glumtooth Gang
						providers = {
							{ "n", 222176 },	-- Glumtooth Bug-Beater
							{ "n", 220256 },	-- Glumtooth Trapper
							{ "n", 220232 },	-- Glumtooth Rider
							{ "n", 223329 },	-- Captured Undercrawler
							{ "o", 445061 },	-- Kobold Trap
							{ "o", 433984 },	-- Kobold Cage
						},
					}),
				},
			}),
		})),
	}),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.TWW, {
	m(KHAZ_ALGAR, {
		m(THE_RINGING_DEEPS, {
			n(QUESTS, {
				-- During questing
				q(83613),	-- [DNT] Zone 2 Bread Crumb Completed Organically (spellID 456929), after turn in questID 80434 (Into the Deeps)
				q(79635),	-- [DNT] The Assembly of the Deeps Renown Unlock (spellID 448654)
				-- Side quests
				q(82652),	-- 'Stay a while and listen' - Brennok, in the end of whole speech during questID 80682 (One Last Story)
				-- A Suit of Slime (80509) Choices
				q(81927),	-- interact a things from table (left-ish one)
				q(81925),	-- Choosing Flappy Bits
				q(81926),	-- Choosing Pokey Bits
				-- ?
				q(82991),	-- Talking to Ferno (225018) inside Camp Murrock, When bind hearthstone location to Camp Murroch tavern
				q(82116),	-- First option selected with ZZ-01-47 during 79023 'Small Friend, Big Plans' (2nd/3rd options have no HQT)
				hqt(84585, name(HEADERS.Object, 457120, {	-- Rappelling Anchor
					coord = { 51.0, 47.6, THE_RINGING_DEEPS },
				})),
			}),
		}),
	}),
}));
