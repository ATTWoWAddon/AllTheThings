---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(DRAGON_ISLES, THE_AZURE_SPAN, {
	timeline = { ADDED_10_0_2_LAUNCH },
	groups = {
		n(WORLD_QUESTS, {
			sourceQuests = {
				71232,	-- Renown of the Dragon Isles
				DF_ACCOUNT_CAMPAIGN_QUEST,
			},
			groups = sharedData({
				isWorldQuest = true,
			}, {
				petbattle(q(74836, {	-- A New Vocation
					coord = { 19.52, 24.61, THE_AZURE_SPAN },
					timeline = { ADDED_10_0_7 },
				})),
				q(70629, {	-- Assaulting the Shore
					coord = { 9.6, 42.4, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/100% Pacify the Gorlocs
							providers = {
								{ "n", 187279 },	-- Brinetooth Spawnwatcher
								{ "n", 187273 },	-- Brinetooth Jabber
								{ "n", 187271 },	-- Brinetooth Gnasher
								{ "n", 187281 },	-- Brinetooth Hunter
								{ "n", 188115 },	-- Brinetooth Wavecrasher
								{ "n", 187285 },	-- Brinetooth Bruiser
								{ "o", 381055 },	-- Stolen Goods
								{ "o", 381092 },	-- Gorloc Eggs
							},
						}),
					},
				}),
				q(71212, {	-- Attackin' the Brackenhide
					coord = { 12.0, 33.4, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/100% Disrupt the Brackenhide
							providers = {
								{ "n", 197137 },	-- Witherling
								{ "n", 197143 },	-- Wild Lasher
								{ "n", 207778 },	-- Wild Lasher
								{ "n", 197141 },	-- Infected Lasher
								{ "n", 197118 },	-- Claw Fighter
								{ "n", 197136 },	-- Wither Biter
								{ "n", 197139 },	-- Decaying Slime
								{ "n", 197119 },	-- Trickclaw Mystic
								{ "n", 197123 },	-- Vicious Hyena
								{ "n", 197132 },	-- Gutstabber
								{ "n", 197138 },	-- Disease Slasher
								{ "n", 197121 },	-- Bonebolt Hunter
							},
						}),
					},
				}),
				q(70639, {	-- Azure Banners
					coord = { 70.3, 22.7, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/10 Banners planted
							provider = { "n", 195885 },	-- [DND] Banner Target
						}),
					},
				}),
				q(69942, {	-- Brackenhide Mysteries
					coord = { 18.4, 36.4, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/5 Astral Essence
							provider = { "o", 379030 },	-- Decaying Spirit
							coord = { 19.5, 36.1, THE_AZURE_SPAN },
						}),
					},
				}),
				q(70529, {	-- Bring Them Home
					coord = { 33.8, 46.7, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/6 Caged Tuskarr Freed
							provider = { "n", 195321 },	-- Caged Tuskarr
							coord = { 34.2, 46.0, THE_AZURE_SPAN },
						}),
						objective(2, {	-- 0/100% Darktooth Gnolls Slain
							providers = {
								{ "n", 195272 },	-- Darktooth Renderer
								{ "n", 195269 },	-- Darktooth Skirmisher
								{ "n", 195264 },	-- Darktooth Battler
								{ "n", 195273 },	-- Darktooth Howler
								{ "n", 195267 },	-- Darktooth Spirit-Caller
							},
						}),
					},
				}),
				q(70016, {	-- Calming the Land
					coord = { 72.5, 54.0, THE_AZURE_SPAN },
				}),
				q(70720, {	-- Can't Have These
					coord = { 12.4, 42.4, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/5 Artifact Fragment
							providers = {
								{ "i", 199704 },	-- Artifact Fragment
								{ "o", 381283 },	-- Iskhdormi Artifact
							},
							coords = {
								{ 12.2, 41.8, THE_AZURE_SPAN },
								{ 12.4, 40.7, THE_AZURE_SPAN },
								{ 12.5, 43.1, THE_AZURE_SPAN },
							},
						}),
						objective(2, {	-- 0/100% Sundered Flame's forces slain
							providers = {
								{ "n", 196121 },	-- Sundered Sentinel <The Sundered Flame>
								{ "n", 196119 },	-- Dragonspawn Spell Weaver <The Sundered Flame>
								{ "n", 196123 },	-- Tarasek Warrior <The Sundered Flame>
							},
							coords = {
								{ 12.4, 41.8, THE_AZURE_SPAN },
								{ 12.6, 43.0, THE_AZURE_SPAN },
								{ 12.8, 43.0, THE_AZURE_SPAN },
							},
						}),
						i(199692),	-- Artifact Locator (QI!)
					},
				}),
				q(70787, {	-- Caught In a Dusk Storm
					coord = { 27.3, 45.7, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/8 Dragonscale Researcher Rescued
							provider = { "n", 196487 },	-- Dragonscale Researcher
							coord = { 26.8, 46.6, THE_AZURE_SPAN },
						}),
						i(199917),	-- Dragon Bone Fragment (QI!)
					},
				}),
				q(70631, {	-- Clearing the Skies
					coord = { 53.1, 32.8, THE_AZURE_SPAN },
				}),
				q(70068, {	-- Cobalt Catastrophe
					coord = { 49.3, 23.5, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/100% Sundered Flame disrupted
							providers = {
								{ "n", 190947 },	-- Altered Wymling
								{ "n", 190780 },	-- Arcane Elemental
								{ "n", 190776 },	-- Arcane Commander
								{ "n", 190952 },	-- Arcane Wyrm
								{ "n", 184461 },	-- Tarasek Marauder <The Sundered Flame>
								{ "n", 184453 },	-- Brutal Motivator <The Sundered Flame>
								{ "n", 184444 },	-- Oppressive Artificer <The Sundered Flame>
								{ "n", 184440 },	-- Dracthyr Elite <Reclaimers>
								{ "n", 190779 },	-- Arcane Golem
								{ "n", 190778 },	-- Keen Skywatcher <The Sundered Flame>
							},
						}),
					},
				}),
				q(70440, {	-- Dead Eyes
					coord = { 33.6, 44.4, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Chief Dead Eye slain
							provider = { "n", 195337 },	-- Chief Dead Eye
							coord = { 34.8, 45.4, THE_AZURE_SPAN },
						}),
						objective(2, {	-- 0/100% Darktooth Gnolls Slain
							providers = {
								{ "n", 195272 },	-- Darktooth Renderer
								{ "n", 195269 },	-- Darktooth Skirmisher
								{ "n", 195264 },	-- Darktooth Battler
								{ "n", 195273 },	-- Darktooth Howler
								{ "n", 195267 },	-- Darktooth Spirit-Caller
							},
						}),
					},
				}),
				q(70015, {	-- Decay Cleanup
					coord = { 19.9, 36.3, THE_AZURE_SPAN },
				}),
				petbattle(q(74835, {	-- Enok the Stinky
					coord = { 23.41, 53.56, THE_AZURE_SPAN },
					timeline = { ADDED_10_0_7 },
				})),
				q(70612, {	-- Feed Three-Falls
					coord = { 17.8, 27.6, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/10 Vorquin Meat
							provider = { "i", 193219 },	-- Vorquin Meat
							crs = {
								190944,	-- Vorquin Strider
								194433,	-- Vorquin Foal
							},
						}),
						objective(2, {	-- 0/4 Moose Flank
							provider = { "i", 194030 },	-- Moose Flank
							crs = {
								190726,	-- Striped Bruffalon
								195375,	-- Red Furred Bull
								195376,	-- Red Furred Cow
								195378,	-- Red Furred Calf
								197930,	-- Red Furred Bull
								197948,	-- Red Furred Cow
								197949,	-- Red Furred Calf
							},
						}),
					},
				}),
				q(70152, {	-- Fishing Frenzy!
					coord = { 70.8, 35.3, THE_AZURE_SPAN },
					groups = {
						i(200530),	-- Sweet Steamed Meat (QI!)
					},
				}),
				q(72022, {	-- Fishing Frenzy!
					coord = { 58.7, 34.5, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/8 Frozen Steak
							provider = { "i", 200756 },	-- Frozen Steak
							coord = { 58.8, 34.6, THE_AZURE_SPAN },
							cr = 197862,	-- Icy Blue Crab <Lunker>
						}),
					},
				}),
				q(70064, {	-- For Imbu!
					coord = { 58.4, 66.4, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/100% Imbu liberated
							providers = {
								{ "n", 190996 },	-- Primal Earthshaper
								{ "n", 190995 },	-- Primal Watercaller
								{ "n", 190737 },	-- Earthenforged Invader
								{ "n", 190738 },	-- Primalsworn Furbolg
								{ "n", 191182 },	-- Storrek the Manipulator
								{ "n", 191133 },	-- Loyal Water Spirit
								{ "n", 191420 },	-- Injured Imbu Waterseer
								{ "n", 196165 },	-- Gethdazr
								{ "n", 196199 },	-- Im'bunata <Spirit of Water>
								{ "n", 191129 },	-- Awakened Revenant
							},
						}),
						i(199646),	-- Imbu Tuskarr Bandages (QI!)
					},
				}),
				q(69941, {	-- Frozen Victims
					coord = { 50.9, 60.5, THE_AZURE_SPAN },
				}),
				q(70112, {	-- Furbolg Threat
					coord = { 60.2, 52.8, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/15 Rustpine furbolg slain
							providers = {
								{ "n", 187396 },	-- Rustpine Immolator
								{ "n", 187539 },	-- Rustpine Loamcrafter
								{ "n", 188803 },	-- Rustpine Rager
								{ "n", 191155 },	-- Rustpine Loamcrafter
								{ "n", 187405 },	-- Rustpine Rager
								{ "n", 188664 },	-- Rustpine Loamcrafter
								{ "n", 191152 },	-- Rustpine Fireflinger
							},
						}),
					},
				}),
				q(70011, {	-- Furry Friends
					coord = { 58.2, 52.7, THE_AZURE_SPAN },
				}),
				q(70071, {	-- Gathering the Magic
					coord = { 37.6, 61.0, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Energy tapped into
							provider = { "n", 196223 },	-- Crystalline Energy Conduit
						}),
					},
				}),
				q(70047, {	-- Icy Prisons
					coord = { 58.6, 43.7, THE_AZURE_SPAN }
				}),
				q(70622, {	-- Resupply Three-Falls
					coord = { 20.1, 27.8, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/6 Thick Bear Fur
							provider = { "i", 199176 },	-- Thick Bear Fur
							crs = {
								190731,	-- Thickmane Bear
								194436,	-- Juvenile Thickmane Bear
								194439,	-- Thickmane Matriarch
							},
						}),
						i(199178),	-- Bronze Horn Flower (QI!)
						i(199180),	-- Dragon's Blood Berry (QI!)
						i(199179),	-- Dragon Foil (QI!)
					},
				}),
				q(70035, {	-- Ruriq's River Rapids Ride
					coord = { 44.55, 54.7, THE_AZURE_SPAN }
				}),
				q(70625, {	-- Spellforged Creations
					coord = { 49.1, 18.6, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/1 Spellforged Creation slain
							providers = {
								{ "n", 184456 },	-- Spellforged Brute
								{ "n", 194402 },	-- Spellforged Destroyer
								{ "n", 194408 },	-- Spellforged Annihilator
								{ "n", 194401 },	-- Spellforged Horror
								{ "n", 194403 },	-- Conjured Nightmare
							},
						}),
					},
				}),
				petbattle(q(71202, {	-- Mini Manafiend Melee
					coord = { 40.6, 59.1, THE_AZURE_SPAN }
				})),
				petbattle(q(71145, {	-- The Grand Master
					coord = { 13.5, 50.0, THE_AZURE_SPAN },
				})),
				q(70037, {	-- Unpowered Tools [Cobalt]
					coord = { 47.4, 24.6, THE_AZURE_SPAN },
					groups = {
						objective(1, {	-- 0/6 Tools Empowered
							provider = { "n", 193792 },	-- Unpowered Tool
							coord = { 47.2, 24.4, THE_AZURE_SPAN },
						}),
					},
				}),
				pvp(q(72019, {	-- Seeing through the Enemy: Nezascar
					coord = { 29.7, 29.8, THE_AZURE_SPAN },
				})),
				pvp(q(70439, {	-- Wild Arcana [Cobalt]
					coord = { 51.3, 24.6, THE_AZURE_SPAN },
				})),
			}),
		}),
	},
});
