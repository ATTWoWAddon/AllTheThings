---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local YOU_DO_NOT_NEED_TO_HAVE_DONE_THE_DESCRIPTION = createLocalizationString({
	readable = "You do not need to have done the Undermine campaign on that character to see this chest.",
	constant = "YOU_DO_NOT_NEED_TO_HAVE_DONE_THE_DESCRIPTION",
	export = true,
	text = {
		en = "You do not need to have done the Undermine campaign on that character to see this chest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "无需在该角色上完成安德麦战役即可看到此宝箱。",
		-- TODO: tw = "",
	},
});

maproot(KHAZ_ALGAR, UNDERMINE, {
	n(QUESTS, {
		header(HEADERS.Achievement, 40900, {	-- Undermined
			header(HEADERS.AchCriteria, 40900.01, {	-- Chapter 1: Trust Issues
				q(83137, {	-- When Opportunity Explodes
					-- sourceQuests = { xx },	-- TODO: build 58626 - completing level up campaign
					provider = { "n", 225571 },	-- Renzik "The Shiv"
					coord = { 42.2, 27.0, DORNOGAL },
				}),
				q(83139, {	-- Mixed Messages
					sourceQuests = { 83137 },	-- When Opportunity Explodes
					provider = { "n", 227531 },	-- Monte Gazlowe
					coord = { 63.0, 78.4, THE_RINGING_DEEPS },
					groups = {
						objective(1, {	-- 0/1 Speak to Tollbooth Entrepreneur
							provider = { "n", 225536 },	-- Tollbooth Entrepreneur
							coord = { 63.0, 78.2, THE_RINGING_DEEPS },
							_nocoordshift = true,
						}),
						objective(2, {	-- 0/3 Locate Mining Camp
							providers = {
								{ "n", 225588 },	-- Aberee <Venture Engineer>
								{ "n", 227711 },	-- Trella <Steamwheedle Admin>
								{ "n", 229022 },	-- Stelliya <Gutterside Drill Operator>
								{ "n", 227710 },	-- Ishqikle <Venture Engineer>
								{ "n", 243037 },	-- Stelliya <Gutterside Drill Operator>
							},
						}),
						objective(4, {	-- 0/1 Ishqikle slain
							provider = { "n", 227710 },	-- Ishqikle <Venture Engineer>
							coord = { 65.8, 75.2, THE_RINGING_DEEPS },
							_nocoordshift = true,
						}),
						objective(5, {	-- 0/1 Trella slain
							provider = { "n", 227711 },	-- Trella <Steamwheedle Admin>
							coord = { 66.0, 75.4, THE_RINGING_DEEPS },
							_nocoordshift = true,
						}),
					},
				}),
				q(83140, {	-- Hostile Work Environment
					sourceQuests = { 83139 },	-- Mixed Messages
					provider = { "n", 225587 },	-- Monte Gazlowe
					coord = { 65.9, 75.5, THE_RINGING_DEEPS },
					groups = {
						objective(1, {	-- 0/5 Darkfuse Muscle slain
							provider = { "n", 225681 },	-- Darkfuse Muscle
							coord = { 72.0, 74.6, THE_RINGING_DEEPS },
							_nocoordshift = true,
						}),
						objective(2, {	-- 0/5 Darkfuse Manager slain
							provider = { "n", 225680 },	-- Darkfuse Manager
							coord = { 70.6, 76.6, THE_RINGING_DEEPS },
							_nocoordshift = true,
						}),
						objective(3, {	-- 0/2 Compliance Enforcer slain
							provider = { "n", 225695 },	-- Compliance Enforcer
							coord = { 70.6, 76.6, THE_RINGING_DEEPS },
							_nocoordshift = true,
						}),
					},
				}),
				q(83141, {	-- Miner Investigations
					sourceQuests = { 83139 },	-- Mixed Messages
					provider = { "n", 227691 },	-- Orweyna
					coord = { 65.9, 75.4, THE_RINGING_DEEPS },
					groups = {
						objective(1, {	-- 0/1 Ask about shipments
							provider = { "o", 452686 },	-- Suspicious Canister
							coord = { 70.8, 76.7, THE_RINGING_DEEPS },
							_nocoordshift = true,
						}),
						objective(2, {	-- 0/1 Worker Timecard inspected
							provider = { "o", 455813 },	-- Worker Timecard
							coord = { 72.2, 78.6, THE_RINGING_DEEPS },
							_nocoordshift = true,
						}),
						i(232752),	-- Suspiciously Stained Greaves
						i(232747),	-- Suspiciously Stained Legguards
						i(232741),	-- Suspiciously Stained Shoulderguards
						i(232756),	-- Suspiciously Stained Wristwraps
					},
				}),
				q(83142, {	-- Order of Magnitude
					sourceQuests = { 83139 },	-- Mixed Messages (TODO: unsure)
					provider = { "o", 456062 },	-- Dirty Scroll
					coord = { 72.1, 78.5, THE_RINGING_DEEPS },
					qi = 224772,	-- Bounty from Gallywix (PQI!)
				}),
				q(83143, {	-- Good Honest Work
					sourceQuests = {
						83140,	-- Hostile Work Environment
						83141,	-- Miner Investigations
						83142,	-- Order of Magnitude
					},
					provider = { "n", 228017 },	-- Zirdo
					coord = { 72.5, 79.1, THE_RINGING_DEEPS },
					groups = {
						objective(3, {	-- 0/1 Extractor Drill X-78 tested
							provider = { "n", 230249 },	-- Extractor Drill X-78
							coord = { 72.2, 80.2, THE_RINGING_DEEPS },
							_nocoordshift = true,
						}),
						objective(4, {	-- 0/1 Continue Zirdo's tour
							provider = { "n", 225590 },	-- Zirdo <Micromanager/Tour Guide>
							coord = { 72.2, 80.4, THE_RINGING_DEEPS },
							_nocoordshift = true,
						}),
					},
				}),
				q(83144, {	-- Bloodletting
					sourceQuests = { 83143 },	-- Good Honest Work
					provider = { "n", 225596 },	-- Orweyna
					coord = { 71.9, 80.5, THE_RINGING_DEEPS },
					groups = {
						objective(4, {	-- 0/6 Forming Pusglob slain
							provider = { "n", 225739 },	-- Forming Pusglob
							coord = { 69.2, 83.0, THE_RINGING_DEEPS },
							_nocoordshift = true,
						}),
						objective(5, {	-- 0/2 Giant Gorewalker slain
							provider = { "n", 225740 },	-- Giant Gorewalker
							coord = { 69.8, 81.8, THE_RINGING_DEEPS },
							_nocoordshift = true,
						}),
						i(232417),	-- Circle of Cleansing
						i(232418),	-- Ring of Purification
					},
				}),
				q(84683, {	-- Into the Gutter
					sourceQuests = { 83144 },	-- Bloodletting
					provider = { "n", 225591 },	-- Pamsy
					coord = { 69.6, 84.2, THE_RINGING_DEEPS },
				}),
				q(83145, {	-- Paranoia Prevention
					sourceQuests = { 84683 },	-- Into the Gutter
					provider = { "n", 225597 },	-- Monte Gazlowe
					coord = { 71.4, 83.5, THE_RINGING_DEEPS },
					groups = {
						objective(1, {	-- 0/1 Speak with Keeble
							provider = { "n", 228138 },	-- Keeble <Bilgewater Blacksmith>
							coord = { 71.8, 84.0, THE_RINGING_DEEPS },
							_nocoordshift = true,
						}),
						objective(2, {	-- 0/1 Speak with "Conspiracy Theory" Binni
							provider = { "n", 232473 },	-- "Conspiracy Theory" Binni
							coord = { 72.2, 82.2, THE_RINGING_DEEPS },
							_nocoordshift = true,
						}),
						objective(3, {	-- 0/1 Stop the drill
							provider = { "n", 233331 },	-- Extractor Drill X-71
							coord = { 72.2, 82.4, THE_RINGING_DEEPS },
							_nocoordshift = true,
						}),
					},
				}),
				q(85409, {	-- Snitches Get Stitches
					sourceQuests = { 84683 },	-- Into the Gutter
					provider = { "n", 225772 },	-- Pamsy
					coord = { 71.5, 83.5, THE_RINGING_DEEPS },
					groups = {
						objective(1, {	-- 0/6 Greedy Turncoat slain
							provider = { "n", 225768 },	-- Greedy Turncoat <Venture Co.>
							coord = { 72.0, 82.8, THE_RINGING_DEEPS },
							_nocoordshift = true,
						}),
						i(232353),	-- Silent Strike Chestguard
						i(232398),	-- Silent Strike Gloves
						i(232396),	-- Silent Strike Helmet
						i(232394),	-- Silent Strike Leggings
					},
				}),
				q(83146, {	-- Pamsy's Prized Pump
					sourceQuests = {
						83145,	-- Paranoia Prevention
						85409,	-- Snitches Get Stitches
					},
					provider = { "n", 232491 },	-- Pamsy
					coord = { 72.3, 82.3, THE_RINGING_DEEPS },
				}),
				q(83147, {	-- Bloody Business
					sourceQuests = { 83146 },	-- Pamsy's Prized Pump
					provider = { "n", 228894 },	-- Orweyna
					coord = { 70.6, 88.7, THE_RINGING_DEEPS },
					groups = {
						objective(1, {	-- 0/100% Kill Blood Monstrosities
							providers = {
								{ "n", 228300 },	-- Enveloping Bloodeater
								{ "n", 230930 },	-- Engorged Bloodtick
								{ "n", 232594 },	-- Bloated Abscess
								{ "n", 233937 },	-- Guttergorger
								{ "n", 235372 },	-- Guttergorger
								{ "n", 234002 },	-- Bloodmad Orderly
								{ "n", 234004 },	-- Bloodmad Researcher
								{ "n", 234003 },	-- Bloodmad Operator
							},
						}),
					},
				}),
				q(85444, {	-- Found Family
					sourceQuests = { 83146 },	-- Pamsy's Prized Pump
					provider = { "n", 228214 },	-- Pamsy
					coord = { 70.6, 88.6, THE_RINGING_DEEPS },
					groups = {
						objective(1, {	-- 0/1 Razi saved
							provider = { "n", 232455 },	-- Razi <Pamsy's Crew>
							coord = { 70.2, 92.4, THE_RINGING_DEEPS },
							_nocoordshift = true,
						}),
						objective(2, {	-- 0/1 Keets saved
							provider = { "n", 232454 },	-- Keets <Pamsy's Crew>
							coord = { 68.6, 90.2, THE_RINGING_DEEPS },
							_nocoordshift = true,
						}),
						objective(3, {	-- 0/1 Glizza saved
							provider = { "n", 232453 },	-- Glizza <Pamsy's Crew>
							coord = { 71.0, 95.0, THE_RINGING_DEEPS },
							_nocoordshift = true,
						}),
					},
				}),
				q(83149, {	-- Avenge Them
					sourceQuests = {
						83147,	-- Bloody Business
						85444,	-- Found Family
					},
					provider = { "n", 225599 },	-- Renzik "The Shiv"
					coord = { 70.5, 88.8, THE_RINGING_DEEPS },
					groups = {
						objective(1, {	-- 0/1 Gozzic Cogcrane slain
							provider = { "n", 233251 },	-- Gozzic Cogcrane <Darkfuse Overboss>
							coord = { 72.4, 97.2, THE_RINGING_DEEPS },
							_nocoordshift = true,
						}),
						objective(2, {	-- 0/1 Correspondence from Zirdo
							provider = { "i", 231089 },	-- Correspondence from Zirdo
							coord = { 72.4, 97.2, THE_RINGING_DEEPS },
							cr = 233251,	-- Gozzic Cogcrane <Darkfuse Overboss>
							_nocoordshift = true,
						}),
					},
				}),
				q(83148, {	-- X-Treme Chill
					sourceQuests = {
						83147,	-- Bloody Business
						85444,	-- Found Family
					},
					provider = { "n", 225598 },	-- Monte Gazlowe
					coord = { 70.5, 88.7, THE_RINGING_DEEPS },
					groups = {
						objective(1, {	-- 0/12 Chillburst Canister
							providers = {
								{ "i", 224846 },	-- Chillburst Canister
								{ "o", 452923 },	-- Chillburst Canister
							},
						}),
					},
				}),
				q(83150, {	-- Expanding the Plan
					sourceQuests = {
						83149,	-- Avenge Them
						83148,	-- X-Treme Chill
					},
					provider = { "n", 225598 },	-- Monte Gazlowe
					coord = { 70.5, 88.7, THE_RINGING_DEEPS },
					groups = {
						objective(1, {	-- 0/1 Ride Pamsy's Rocketboard
							provider = { "n", 228750 },	-- Pamsy's Rocketboard
						}),
						i(232441),	-- Boreal Battleaxe
						i(232442),	-- Boreal Blade
						i(238250),	-- Boreal Cleaver
						i(235660),	-- Boreal Glaive
						i(238249),	-- Boreal Greatsword
						i(232446),	-- Boreal Rifle
						i(232447),	-- Boreal Shank
						i(232425),	-- Boreal Spear
						i(232435),	-- Boreal Spellstaff
						i(232444),	-- Boreal Spellsword
						i(232445),	-- Boreal Thumper
					},
				}),
				q(85410, {	-- Undermine's Long Shadow
					sourceQuests = { 83150 },	-- Expanding the Plan
					provider = { "n", 225599 },	-- Renzik "The Shiv"
					coord = { 70.3, 89.5, THE_RINGING_DEEPS },
					groups = {
						objective(1, {	-- 0/1 Speak to Razi
							provider = { "n", 232545 },	-- Razi <Pamsy's Crew>
							coord = { 70.2, 89.4, THE_RINGING_DEEPS },
							_nocoordshift = true,
						}),
						objective(2, {	-- 0/1 Speak to Keets
							provider = { "n", 232546 },	-- Keets <Pamsy's Crew>
							coord = { 70.2, 89.4, THE_RINGING_DEEPS },
							_nocoordshift = true,
						}),
						objective(3, {	-- 0/1 Speak to Glizza
							provider = { "n", 232547 },	-- Glizza <Pamsy's Crew>
							coord = { 70.4, 89.0, THE_RINGING_DEEPS },
							_nocoordshift = true,
						}),
					},
				}),
				q(83151, {	-- Down Undermine
					sourceQuests = { 85410 },	-- Undermine's Long Shadow
					provider = { "n", 225599 },	-- Renzik "The Shiv"
					coord = { 70.3, 89.5, THE_RINGING_DEEPS },
					groups = {
						objective(2, {	-- 0/1 Speak to Gazlowe
							provider = { "n", 228887 },	-- Monte Gazlowe <Bilgewater Trade-Prince>
							coord = { 70.2, 89.6, THE_RINGING_DEEPS },
							_nocoordshift = true,
						}),
						objective(3, {	-- 0/1 Ride Pamsy's Rocketboard
							provider = { "n", 228983 },	-- Pamsy's Rocketboard
						}),
					},
				}),
			}),
			header(HEADERS.AchCriteria, 40900.02, {	-- Chapter 2: Undermine Awaits
				q(83096, {	-- Welcome to Undermine
					sourceQuests = { 83151 },	-- Down Undermine
					provider = { "n", 225500 },	-- Grimla Fizzlecrank
					coord = { 24.1, 51.3, UNDERMINE },
					groups = {
						objective(2, {	-- 0/1 Speak to Paks Topskimmer
							provider = { "n", 231045 },	-- Paks Topskimmer <Hotel Concierge>
							coord = { 43.4, 51.4, UNDERMINE },
						}),
						objective(3, {	-- 0/1 Speak to Gas Grimeshank
							provider = { "n", 225531 },	-- Gas Grimeshank <Shipping and Handling>
							coord = { 42.6, 51.2, UNDERMINE },
						}),
						objective(4, {	-- 0/1 Speak to Smaks Topskimmer
							provider = { "n", 231409 },	-- Smaks Topskimmer <Renown Quartermaster>
							coord = { 43.6, 50.8, UNDERMINE },
						}),
						objective(5, {	-- 0/1 Speak to Kaydee Racketring
							provider = { "n", 231049 },	-- Kaydee Racketring <Cartel Recruiter>
							coord = { 42.8, 52.0, UNDERMINE },
						}),
					},
				}),
				q(83109, {	-- The Grimla Express
					sourceQuests = { 83096 },	-- Welcome to Undermine
					provider = { "n", 225500 },	-- Grimla Fizzlecrank
					coord = { 39.9, 53.3, UNDERMINE },
				}),
				q(85941, {	-- Attitude Adjustment
					sourceQuests = { 83109 },	-- The Grimla Express
					provider = { "n", 229246 },	-- Grimla Fizzlecrank
					coord = { 45.2, 42.1, UNDERMINE },
					groups = {
						objective(1, {	-- 0/12 Darkfuse slain
							providers = {
								{ "n", 225851 },	-- Darkfuse Enforcer
								{ "n", 225853 },	-- Darkfuse Harasser
								{ "n", 225852 },	-- Darkfuse Growler
								{ "n", 225854 },	-- Darkfuse Oppressor
							},
							coords = {
								{ 50.6, 41.4, UNDERMINE },
								{ 48.6, 41.0, UNDERMINE },
								{ 54.6, 30.6, UNDERMINE },
								{ 51.4, 34.0, UNDERMINE },
							},
						}),
					},
				}),
				q(86297, {	-- Morale Reflects Leadership
					sourceQuests = { 83109 },	-- The Grimla Express
					provider = { "n", 229223 },	-- Monte Gazlowe
					coord = { 45.5, 41.7, UNDERMINE },
				}),
				q(83163, {	-- Split Venture
					sourceQuests = {
						85941,	-- Attitude Adjustment
						86297,	-- Morale Reflects Leadership
					},
					provider = { "n", 229246 },	-- Grimla Fizzlecrank
					coord = { 45.2, 42.1, UNDERMINE },
					groups = {
						objective(2, {	-- 0/1 Talk to Pamsy
							provider = { "n", 225618 },	-- Pamsy <Venture Co.>
							coord = { 43.6, 60.8, UNDERMINE },
						}),
						objective(3, {	-- 0/1 Confront Nikki the Fixer
							provider = { "n", 229508 },	-- Nikki the Fixer <Venture Co.>
							coord = { 43.6, 60.8, UNDERMINE },
						}),
						objective(4, {	-- 0/4 Aid Venture Co Goblins
							providers = {
								{ "n", 225623 },	-- Waxle Bangsaw
								{ "n", 225634 },	-- Mux Skullskipper
								{ "n", 225649 },	-- Magsy Bootstrap
								{ "n", 225651 },	-- Evwix Bentrocket
							},
							coords = {
								{ 44.6, 60.6, UNDERMINE },
								{ 42.6, 63.0, UNDERMINE },
								{ 43.4, 61.2, UNDERMINE },
								{ 43.6, 59.6, UNDERMINE },
							},
						}),
						i(238251),	-- Grateful Goblin's Blade
						i(232452),	-- Grateful Goblin's Cudgel
						i(232449),	-- Grateful Goblin's Dagger
						i(269979, {	-- Grateful Goblin's Glaive
							timeline = { ADDED_12_0_1 },
						}),
						i(232451),	-- Grateful Goblin's Mallet
						i(232448),	-- Grateful Goblin's Shield
						i(232450),	-- Grateful Goblin's Sword
						i(232453),	-- Grateful Goblin's Wand (agility wand?)
						i(235661),	-- Grateful Goblin's Water Bottle
					},
				}),
				q(83167, {	-- Eyes from Above
					sourceQuests = { 83163 },	-- Split Venture
					provider = { "n", 225618 },	-- Pamsy
					coord = { 43.7, 61.0, UNDERMINE },
					groups = {
						objective(1, {	-- 0/8 Spy-Copter Footage Roll
							provider = { "i", 232902 },	-- Spy-Copter Footage Roll
							coord = { 43.6, 60.8, UNDERMINE },
							cr = 234102,	-- Darkfuse Spy-Copter <Eyes of Gallywix>
						}),
					},
				}),
				q(83168, {	-- A Trail of Black Blood
					sourceQuests = { 83163 },	-- Split Venture
					provider = { "n", 225659 },	-- Orweyna
					coord = { 43.4, 61.0, UNDERMINE },
					groups = {
						objective(1, {	-- 0/1 Ethereal Warning Letter
							providers = {
								{ "i", 232944 },	-- Ethereal Warning Letter
								{ "o", 500345 },	-- Ethereal Warning Letter
							},
							coord = { 33.6, 48.6, UNDERMINE },
						}),
						objective(2, {	-- 0/1 Shipment Labels investigated
							provider = { "o", 452691 },	-- Labeled Black Blood Shipment
							coord = { 33.6, 48.0, UNDERMINE },
						}),
					},
				}),
				q(83169, {	-- Long Way from Booty Bay
					sourceQuests = { 83163 },	-- Split Venture
					provider = { "n", 229233 },	-- Monte Gazlowe
					coord = { 33.0, 48.0, UNDERMINE },
					groups = {
						objective(1, {	-- 0/1 Speak with Baron Revilgaz
							provider = { "n", 225686 },	-- Baron Revilgaz <Blackwater Trade-Prince>
							coord = { 30.8, 39.4, UNDERMINE },
						}),
					},
				}),
				q(83171, {	-- Eye Sores for Sore Eyes
					sourceQuests = { 83169 },	-- Long Way from Booty Bay
					provider = { "n", 225686 },	-- Baron Revilgaz
					coord = { 30.7, 39.4, UNDERMINE },
					groups = {
						objective(1, {	-- 0/8 Darkfuse Recruitment Posters burned
							provider = { "o", 452699 },	-- Darkfuse Recruitment Poster
							coord = { 30.9, 39.9, UNDERMINE },
						}),
						i(232761),	-- Desperate Goblin's Belt
						i(232750),	-- Desperate Goblin's Spaulders
						i(232740),	-- Desperate Goblin's Gloves
						i(232748),	-- Desperate Goblin's Boots
					},
				}),
				q(83170, {	-- Not Again!
					sourceQuests = { 83169 },	-- Long Way from Booty Bay
					provider = { "n", 225686 },	-- Baron Revilgaz
					coord = { 30.7, 39.4, UNDERMINE },
					groups = {
						objective(1, {	-- 0/6 Arrogant Intruder slain
							provider = { "n", 225823 },	-- Arrogant Intruder
							coord = { 37.2, 40.0, UNDERMINE },
						}),
						objective(2, {	-- 0/6 Propaganda Pusher slain
							provider = { "n", 225826 },	-- Propaganda Pusher
							coord = { 29.6, 41.6, UNDERMINE },
						}),
						objective(3, {	-- 0/2 Recruitment Enforcer slain
							provider = { "n", 225827 },	-- Recruitment Enforcer
							coord = { 36.2, 44.8, UNDERMINE },
						}),
					},
				}),
				q(83172, {	-- Black Blood Baton Pass
					sourceQuests = {
						83171,	-- Eye Sores for Sore Eyes
						83170,	-- Not Again!
					},
					provider = { "n", 229242 },	-- Renzik "The Shiv"
					coord = { 30.8, 39.2, UNDERMINE },
				}),
				q(83173, {	-- Clearing Out the Depot
					sourceQuests = { 83172 },	-- Black Blood Baton Pass
					provider = { "n", 229243 },	-- Renzik "The Shiv"
					coord = { 61.7, 71.8, UNDERMINE },
					groups = {
						objective(1, {	-- 0/100% Clear the Heaps Depot
							providers = {
								{ "n", 225779 },	-- Depot Bruiser
								{ "n", 225780 },	-- Depot Igniter
								{ "n", 225789 },	-- Guarding Junktooth
								{ "n", 225790 },	-- Heaps Crusher
								{ "n", 231170 },	-- Crusher Operator
								{ "n", 225705 },	-- Zirdo <Overseer of the Heaps>
								{ "o", 500871 },	-- Black Blood Shipment
							},
						}),
					},
				}),
				q(83174, {	-- Our Good Pal
					sourceQuests = { 83172 },	-- Black Blood Baton Pass
					provider = { "n", 229235 },	-- Monte Gazlowe
					coord = { 61.7, 72.0, UNDERMINE },
					groups = {
						objective(1, {	-- 0/1 Zirdo slain
							provider = { "n", 225705 },	-- Zirdo <Overseer of the Heaps>
							coord = { 65.4, 81.4, UNDERMINE },
						}),
						i(232399),	-- Zirdo's Dirty Greaves
						i(232393),	-- Zirdo's Dirty Grips
						i(232395),	-- Zirdo's Dirty Headgear
						i(232397),	-- Zirdo's Dirty Mantle
					},
				}),
				q(83175, {	-- Another Piece of the Puzzle
					sourceQuests = { 83172 },	-- Black Blood Baton Pass
					provider = { "o", 500619 },	-- Zirdo's Ledger
					coord = { 65.6, 80.8, UNDERMINE },
					qi = 224797,	-- Zirdo's Ledger (PQI!)
				}),
				q(83176, {	-- Just a Hunch
					sourceQuests = {
						83175,	-- Another Piece of the Puzzle (probably not required?)
						83173,	-- Clearing Out the Depot
						83174,	-- Our Good Pal
					},
					provider = { "n", 229243 },	-- Renzik "The Shiv"
					coord = { 61.7, 71.8, UNDERMINE },
					groups = {
						objective(1, {	-- 0/1 Listen to Renzik
							provider = { "n", 229243 },	-- Renzik "The Shiv" <SI:7 Operative>
							coord = { 61.6, 71.8, UNDERMINE },
						}),
						objective(5, {	-- 0/1 Check in with Renzik
							provider = { "n", 230460 },	-- Renzik "The Shiv" <SI:7 Operative>
							coord = { 53.0, 59.4, UNDERMINE },
						}),
						i(245310, {	-- Reinforced Goblin Umbrella (DECOR!)
							timeline = { ADDED_11_2_7 },
						}),
					},
				}),
			}),
			header(HEADERS.AchCriteria, 40900.03, {	-- Chapter 3: Uncovering the Truth
				q(83114, {	-- Red Tape
					sourceQuests = { 83176 },	-- Just a Hunch
					provider = { "n", 229236 },	-- Monte Gazlowe
					coord = { 42.3, 51.4, UNDERMINE },
				}),
				q(83115, {	-- In the Mix
					sourceQuests = { 83114 },	-- Red Tape
					provider = { "n", 225570 },	-- Monte Gazlowe
					coord = { 18.1, 50.9, UNDERMINE },
				}),
				q(83116, {	-- Potion Commotion
					sourceQuests = { 83115 },	-- In the Mix
					provider = { "n", 225624 },	-- Marin Noggenfogger
					coord = { 27.4, 70.8, UNDERMINE },
					groups = {
						objective(1, {	-- 0/1 Semi-Deluxe Noggenfogger Elixirs
							providers = {
								{ "i", 226157 },	-- Semi-Deluxe Noggenfogger Elixirs
								{ "o", 452866 },	-- Semi-Deluxe Noggenfogger Elixirs
								{ "o", 495146 },	-- Semi-Deluxe Noggenfogger Elixirs
							},
							coord = { 27.6, 70.9, UNDERMINE },
						}),
					},
				}),
				q(83117, {	-- Chasing a Lead
					sourceQuests = { 83116 },	-- Potion Commotion
					provider = { "n", 225625 },	-- Monte Gazlowe
					coord = { 27.4, 71.0, UNDERMINE },
				}),
				q(83118, {	-- Check the Schedule
					sourceQuests = { 83117 },	-- Chasing a Lead
					provider = { "n", 225635 },	-- Monte Gazlowe
					coord = { 46.0, 78.6, UNDERMINE },
					groups = {
						objective(1, {	-- 0/3 Employee Schedule
							providers = {
								{ "i", 226380 },	-- Employee Schedule
								{ "o", 452867 },	-- Employee Schedule
							},
							coords = {
								{ 46.7, 86.1, UNDERMINE },
								{ 48.0, 85.9, UNDERMINE },
								{ 49.5, 87.9, UNDERMINE },
							},
						}),
					},
				}),
				q(83119, {	-- It's Worth a Shot
					sourceQuests = { 83117 },	-- Chasing a Lead
					provider = { "n", 225637 },	-- Grimla Fizzlecrank
					coord = { 45.9, 78.9, UNDERMINE },
					groups = {
						i(226358),	-- Spare Venture Co. Uniform (QI!)
					},
				}),
				q(83120, {	-- Stealing the Keys
					sourceQuests = {
						83118,	-- Check the Schedule
						83119,	-- It's Worth a Shot
					},
					provider = { "n", 225638 },	-- Grimla Fizzlecrank
					coord = { 53.4, 71.0, UNDERMINE },
					groups = {
						objective(1, {	-- 0/1 Lead Foreman Krome slain
							provider = { "n", 225630 },	-- Lead Foreman Krome <Venture Co.>
							coord = { 51.8, 72.0, UNDERMINE },
						}),
						objective(2, {	-- 0/1 Sputtering Taserblade
							providers = {
								{ "i", 226391 },	-- Sputtering Taserblade
								{ "o", 456073 },	-- Sputtering Taserblade
							},
						}),
						--
						i(232400),	-- Guardbreaker's Boots
						i(232355),	-- Guardbreaker's Chestplate
						i(232404),	-- Guardbreaker's Helm
						i(232402),	-- Guardbreaker's Wristwraps
					},
				}),
				q(83933, {	-- The Kaja'Coast
					sourceQuests = { 83120 },	-- Stealing the Keys
					provider = { "n", 225639 },	-- Monte Gazlowe
					coord = { 53.3, 71.0, UNDERMINE },
				}),
				q(84121, {	-- Blowing a Path Through
					sourceQuests = { 83933 },	-- The Kaja'Coast
					provider = { "n", 227937 },	-- Renzik "The Shiv"
					coord = { 22.1, 54.4, ZULDAZAR },
				}),
				q(84122, {	-- Cut the Cameras
					sourceQuests = { 83933 },	-- The Kaja'Coast
					provider = { "n", 225645 },	-- Monte Gazlowe
					coord = { 22.2, 54.4, ZULDAZAR },
					qi = 226823,	-- Bilgewater Auto-Grappler (PQI!)
					groups = {
						objective(1, {	-- 0/6 Handful of B.I.R.D. Parts
							provider = { "i", 226824 },	-- Handful of B.I.R.D. Parts
							crs = {
								225860,	-- Surveillance B.I.R.D.
								228107,	-- Premium Surveillance B.I.R.D.
							},
						}),
					},
				}),
				q(83121, {	-- Asset Management
					sourceQuests = {
						84121,	-- Blowing a Path Through
						84122,	-- Cut the Cameras
					},
					provider = { "n", 228132 },	-- Renzik "The Shiv"
					coord = { 22.0, 57.6, ZULDAZAR },
					groups = {
						objective(1, {	-- 0/6 Venture Supervisor slain
							provider = { "n", 225847 },	-- Venture Supervisor
						}),
						n(225847, {	-- Venture Supervisor
							i(226854),	-- Crumpled Paystub (QS!)
						}),
					},
				}),
				q(83122, {	-- Crashing the Market
					sourceQuests = {
						84121,	-- Blowing a Path Through
						84122,	-- Cut the Cameras
					},
					provider = { "n", 225648 },	-- Monte Gazlowe
					coord = { 22.0, 57.7, ZULDAZAR },
					groups = {
						objective(1, {	-- 0/5 Kaja'mite Stockpiles destroyed
							provider = { "o", 452893 },	-- Kaja'mite Stockpile
						}),
					},
				}),
				-- 2 quest above unlock stay awhile and listen with Gazlowe and Renzik but no HQT
				q(83123, {	-- A Miner Mistake
					sourceQuests = {
						84121,	-- Blowing a Path Through
						84122,	-- Cut the Cameras
					},
					qs = 226854,	-- Crumpled Paystub (QS!)
					groups = {
						objective(1, {	-- 0/1 Read the note on the paystub
							provider = { "i", 232464 },	-- Crumpled Paystub
						}),
					},
				}),
				q(83124, {	-- B.I.R.D. Watching
					sourceQuests = {
						83123,	-- A Miner Mistake
						83121,	-- Asset Management
						83122,	-- Crashing the Market
					},
					provider = { "n", 225648 },	-- Monte Gazlowe
					coord = { 22.0, 57.7, ZULDAZAR },
				}),
				q(83125, {	-- Price Hike
					sourceQuests = { 83124 },	-- B.I.R.D. Watching
					provider = { "n", 225648 },	-- Monte Gazlowe
					coord = { 22.0, 57.7, ZULDAZAR },
					groups = {
						objective(1, {	-- 0/1 Overseer Dritz slain
							provider = { "n", 225647 },	-- Overseer Dritz <Darkfuse Enforcement>
						}),
						i(232883),	-- Turbo-Drain 5000
					},
				}),
			}),
			header(HEADERS.AchCriteria, 40900.04, {	-- Chapter 4: Breaking the Shackles
				q(83126, {	-- Ethereal Invasion
					sourceQuests = { 83125 },	-- Price Hike
					qgs = {
						225669,	-- Alleria Windrunner
						232660,	-- Alleria Windrunner (mobile)
					},
					coord = { 29.4, 69.4, UNDERMINE },
				}),
				q(85449, {	-- Phase Shift
					sourceQuests = { 83125 },	-- Price Hike
					qgs = {
						225669,	-- Alleria Windrunner
						232660,	-- Alleria Windrunner (mobile)
					},
					coord = { 29.4, 69.4, UNDERMINE },
				}),
				q(85450, {	-- Evacuation Plan
					sourceQuests = {
						83126,	-- Ethereal Invasion
						85449,	-- Phase Shift
					},
					provider = { "n", 232660 },	-- Alleria Windrunner (mobile)
				}),
				q(83127, {	-- Racing the Clock
					sourceQuests = { 85450 },	-- Evacuation Plan
					provider = { "n", 229261 },	-- Monte Gazlowe
					coord = { 26.9, 72.0, UNDERMINE },
				}),
				q(83128, {	-- Get Our People Out
					sourceQuests = { 83127 },	-- Racing the Clock
					provider = { "n", 225719 },	-- Monte Gazlowe
					coord = { 55.6, 63.5, UNDERMINE },
					groups = {
						objective(4, {	-- 0/100% Hobart rescued
							provider = { "n", 228221 },	-- Ethereal Heartseeker
							coord = { 57.0, 57.2, UNDERMINE },
						}),
						i(232405),	-- Cinch of the Liberator
						i(232403),	-- Sabatons of the Liberator
						i(232401),	-- Shoulderguards of the Liberator
						i(232354),	-- Robe of the Liberator
					},
				}),
				q(83129, {	-- Nowhere Left to Hide
					sourceQuests = { 83128 },	-- Get Our People Out
					provider = { "n", 225730 },	-- Monte Gazlowe
					coord = { 58.6, 59.4, UNDERMINE },
				}),
				q(83130, {	-- Sour Victory
					sourceQuests = { 83128 },	-- Get Our People Out
					provider = { "n", 234048 },	-- Monte Gazlowe
					coord = { 61.6, 62.4, UNDERMINE },
				}),
			}),
			header(HEADERS.AchCriteria, 40900.05, {	-- Chapter 5: Ignite the Fuel of Change
				q(83138, {	-- End of the Day
					sourceQuests = { 83130 },	-- Sour Victory
					provider = { "n", 225756 },	-- Monte Gazlowe
					coord = { 38.9, 24.7, UNDERMINE },
				}),
				q(83194, {	-- Under Fire
					sourceQuests = { 83138 },	-- End of the Day
					provider = { "n", 225757 },	-- Monte Gazlowe
					coord = { 39.6, 24.2, UNDERMINE },
				}),
				q(85174, {	-- Get Out There
					sourceQuests = { 83194 },	-- Under Fire
					provider = { "n", 225523 },	-- Monte Gazlowe
					coord = { 39.6, 24.2, UNDERMINE },
				}),
				q(83196, {	-- Disperse!
					sourceQuests = { 85174 },	-- Get Out There
					provider = { "n", 226660 },	-- Dirk Greasedealer
					coord = { 48.6, 40.7, UNDERMINE },
					groups = {
						objective(1, {	-- 0/20 Darkfuse Riot Forces slain
							providers = {
								{ "n", 225674 },	-- Darkfuse Riotstomper
								{ "n", 232172 },	-- Darkfuse Watcherbot
								{ "n", 233334 },	-- Venture Cratemover
								{ "n", 232166 },	-- Darkfuse Smashcaster
								{ "n", 232649 },	-- Darkfuse Smashcaster
								{ "n", 234725 },	-- Venture Cratemover
							},
						}),
						objective(2, {	-- 0/1 Anti-Darkfuse Pamphlets
							provider = { "i", 228196 },	-- Anti-Darkfuse Pamphlets
						}),
					},
				}),
				q(83195, {	-- Rally the People
					sourceQuests = { 85174 },	-- Get Out There
					provider = { "n", 226660 },	-- Dirk Greasedealer
					coord = { 48.6, 40.7, UNDERMINE },
					groups = {
						objective(2, {	-- 0/5 Deface Darkfuse Propaganda
							provider = { "o", 452518 },	-- Revolution Graffiti
							coord = { 44.6, 38.2, UNDERMINE },
						}),
						objective(4, {	-- 0/1 Anti-Darkfuse Pamphlets
							provider = { "i", 228196 },	-- Anti-Darkfuse Pamphlets
						}),
					},
				}),
				q(83197, {	-- Who Owns the Streets?
					sourceQuests = {
						83196,	-- Disperse!
						83195,	-- Rally the People
					},
					provider = { "n", 234551 },	-- Monte Gazlowe
					coord = { 50.8, 34.5, UNDERMINE },
					groups = {
						objective(3, {	-- 0/1 Gatgloop slain
							provider = { "n", 225676 },	-- Gatgloop
							coord = { 50.0, 32.4, UNDERMINE },
						}),
						objective(4, {	-- 0/9 Vile Refuse slain
							provider = { "n", 225677 },	-- Vile Refuse
							coord = { 50.2, 32.4, UNDERMINE },
						}),
					},
				}),
				q(83198, {	-- Backyard Navy
					sourceQuests = { 83197 },	-- Who Owns the Streets?
					provider = { "n", 225868 },	-- Baron Revilgaz
					coord = { 58.4, 33.1, UNDERMINE },
					groups = {
						objective(1, {	-- 0/6 Blackwater Cannonball
							providers = {
								{ "i", 228975 },	-- Blackwater Cannonball
								{ "o", 482270 },	-- Blackwater Ordinance
							},
							coords = {
								{ 60.2, 23.0, UNDERMINE },
								{ 61.7, 24.5, UNDERMINE },
								{ 61.8, 24.3, UNDERMINE },
								{ 61.9, 17.6, UNDERMINE },
							},
						}),
						objective(2, {	-- 0/6 Darkfuse Joyrider sunk
							provider = { "n", 225690 },	-- Darkfuse Joyrider
							coord = { 61.8, 24.4, UNDERMINE },
						}),
					},
				}),
				q(83199, {	-- Been Savin' This One
					sourceQuests = { 83197 },	-- Who Owns the Streets?
					provider = { "n", 225867 },	-- Marin Noggenfogger
					coord = { 58.4, 33.2, UNDERMINE },
					groups = {
						objective(1, {	-- 0/12 Sliced Lime
							providers = {
								{ "i", 226203 },	-- Sliced Lime
								{ "o", 480708 },	-- Overpriced Tropical Punch
							},
							coords = {
								{ 58.0, 27.6, UNDERMINE },
								{ 58.7, 26.2, UNDERMINE },
								{ 59.9, 26.0, UNDERMINE },
								{ 60.7, 20.2, UNDERMINE },
								{ 60.7, 20.5, UNDERMINE },
								{ 61.6, 17.4, UNDERMINE },
								{ 61.7, 17.6, UNDERMINE },
								{ 61.9, 20.1, UNDERMINE },
								{ 64.9, 19.6, UNDERMINE },
							},
						}),
						objective(2, {	-- 0/5 Frustrated Vacationer slain
							provider = { "n", 233232 },	-- Frustrated Vacationer
							coord = { 60.8, 19.4, UNDERMINE },
						}),
						objective(3, {	-- 0/1 Lime
							provider = { "i", 226217 },	-- Lime
							coord = { 63.8, 17.4, UNDERMINE },
							cr = 225692,	-- Darkfuse "Waiter"
						}),
						o(480708, {	-- Overpriced Tropical Punch
							coords = {
								{ 58.0, 27.6, UNDERMINE },
								{ 58.7, 26.2, UNDERMINE },
								{ 59.9, 26.0, UNDERMINE },
								{ 60.7, 20.2, UNDERMINE },
								{ 60.7, 20.5, UNDERMINE },
								{ 61.6, 17.4, UNDERMINE },
								{ 61.7, 17.6, UNDERMINE },
								{ 61.9, 20.1, UNDERMINE },
								{ 64.9, 19.6, UNDERMINE },
							},
							groups = {
								i(226219),	-- Kaja'mite Fragment (QI!)
							},
						}),
					},
				}),
				q(83200, {	-- A Vast, Ye Swabs
					sourceQuests = {
						83198,	-- Backyard Navy
						83199,	-- Been Savin' This One
					},
					provider = { "n", 225870 },	-- Fleet Master Seahorn
					coord = { 63.9, 17.1, UNDERMINE },
					groups = {
						objective(3, {	-- 0/1 Noggenfogger Deluxe with Lime
							provider = { "i", 226372 },	-- Noggenfogger Deluxe with Lime
						}),
					},
				}),
				q(85724, {	-- Repel the Invaders
					sourceQuests = { 83200 },	-- A Vast, Ye Swabs
					provider = { "n", 233296 },	-- Fleet Master Seahorn
					coord = { 63.9, 17.1, UNDERMINE },
					groups = {
						objective(1, {	-- 0/1 Dockmaster Skeez slain
							provider = { "n", 225706 },	-- Dockmaster Skeez <Darkfuse Smuggler>
							coord = { 61.0, 10.2, UNDERMINE },
						}),
						objective(2, {	-- 0/1 Noggenfogger Deluxe with Lime
							provider = { "i", 226372 },	-- Noggenfogger Deluxe with Lime
						}),
						i(232486),	-- Noggenfogger Ultimate Deluxe
					},
				}),
				q(85562, {	-- Tougher Than We Thought
					sourceQuests = { 83200 },	-- A Vast, Ye Swabs
					provider = { "n", 233296 },	-- Fleet Master Seahorn
					coord = { 63.9, 17.1, UNDERMINE },
					groups = {
						objective(1, {	-- 0/12 Black Blood Smugglers slain
							providers = {
								{ "n", 227798 },	-- Darkfuse Dockworker
								{ "n", 233357 },	-- Dockside Racketeer
								{ "n", 233364 },	-- Darkfuse Muscle
							},
							coords = {
								{ 62.2, 15.0, UNDERMINE },
								{ 63.0, 16.2, UNDERMINE },
								{ 65.2, 15.4, UNDERMINE },
							},
						}),
						objective(2, {	-- 0/1 Noggenfogger Deluxe with Lime
							provider = { "i", 226372 },	-- Noggenfogger Deluxe with Lime
						}),
					},
				}),
				q(83201, {	-- Expedited Delivery
					sourceQuests = {
						85724,	-- Repel the Invaders
						85562,	-- Tougher Than We Thought
					},
					provider = { "n", 235849 },	-- Fleet Master Seahorn (mobile)
				}),
				q(83202, {	-- Punching Up
					sourceQuests = { 83201 },	-- Expedited Delivery
					provider = { "n", 225871 },	-- Grimla Fizzlecrank
					coord = { 45.2, 57.5, UNDERMINE },
					groups = {
						objective(1, {	-- 0/1 Foreman Luddy slain
							provider = { "n", 225724 },	-- Foreman Luddy <Venture Co.>
							coord = { 44.6, 68.2, UNDERMINE },
						}),
						objective(2, {	-- 0/1 Underboss Paulie slain
							provider = { "n", 225725 },	-- Underboss Paulie <Venture Co.>
							coord = { 48.6, 65.6, UNDERMINE },
						}),
						objective(3, {	-- 0/1 Fusetwister Trish slain
							provider = { "n", 225728 },	-- Fusetwister Trish <Venture Co.>
							coord = { 49.8, 59.6, UNDERMINE },
						}),
					},
				}),
				q(83203, {	-- Weapons Hot
					sourceQuests = { 83201 },	-- Expedited Delivery
					provider = { "n", 225873 },	-- Orweyna
					coord = { 45.2, 57.5, UNDERMINE },
					groups = {
						objective(1, {	-- 0/100% Black Blood Weapons Eliminated
							providers = {
								{ "o", 494518 },	-- Black Blood Shipment
								{ "o", 495435 },	-- Black Blood Grenades
								{ "n", 233448 },	-- Bloodfueled Sapper
								{ "n", 233433 },	-- Bloodfused Hoverturret
								{ "n", 233432 },	-- Bloodarmed Tester <Venture Co.>
								{ "n", 233576 },	-- Loyalist Scrapper <Venture Co.>
							},
						}),
					},
				}),
				q(83205, {	-- Production Halted
					sourceQuests = {
						83202,	-- Punching Up
						83203,	-- Weapons Hot
					},
					provider = { "n", 234728 },	-- Orweyna
					coord = { 48.5, 77.3, UNDERMINE },
					groups = {
						objective(4, {	-- 0/1 Bloody Amalgam slain
							provider = { "n", 234675 },	-- Bloody Amalgam
							coord = { 57.0, 80.8, UNDERMINE },
						}),
					},
				}),
				q(83204, {	-- The Thingamajig
					sourceQuests = {
						83202,	-- Punching Up
						83203,	-- Weapons Hot
					},
					provider = { "n", 233390 },	-- Pamsy
					coord = { 48.5, 77.6, UNDERMINE },
					groups = {
						objective(1, {	-- 0/4 Reactive Plating
							provider = { "i", 228792 },	-- Reactive Plating
							coord = { 58.2, 74.0, UNDERMINE },
							cr = 225814,	-- Bloodfueled Junker
						}),
						objective(3, {	-- 0/1 Coolant Core
							providers = {
								{ "i", 233513 },	-- Coolant Core
								{ "o", 503745 },	-- Heat-Beater 2001
							},
							coords = {
								{ 58.2, 73.4, UNDERMINE },
								{ 58.2, 74.5, UNDERMINE },
							},
						}),
						objective(4, {	-- 0/2 Kaja'fused Coupling
							provider = { "i", 233512 },	-- Kaja'fused Coupling
						}),
						objective(5, {	-- 0/1 Dented Bloodhose
							provider = { "i", 234489 },	-- Dented Bloodhose
							coord = { 52.6, 79.0, UNDERMINE },
							cr = 225824,	-- Loyalist Tankfiller <Venture Co.>
						}),
					},
				}),
				q(86417, {	-- Ready Check
					sourceQuests = {
						83205,	-- Production Halted
						83204,	-- The Thingamajig
					},
					provider = { "n", 225876 },	-- Grimla Fizzlecrank
					coord = { 56.4, 67.7, UNDERMINE },
				}),
				q(83206, {	-- We Own the Streets
					sourceQuests = { 86417 },	-- Ready Check
					provider = { "n", 230268 },	-- Monte Gazlowe
					coord = { 56.3, 67.2, UNDERMINE },
					groups = {
						objective(1, {	-- 0/50 Pent-Up Citizen slain
							provider = { "n", 234941 },	-- Pent-Up Citizen
							coord = { 53.0, 62.2, UNDERMINE },
						}),
						objective(2, {	-- 0/50 Rebellious Citizen slain
							provider = { "n", 230266 },	-- Rebellious Citizen
							coord = { 46.4, 53.4, UNDERMINE },
						}),
						objective(10, {	-- 0/17 Abandoned Strike Breaker slain
							provider = { "n", 230378 },	-- Abandoned Strike Breaker
							coord = { 51.6, 56.8, UNDERMINE },
						}),
						objective(11, {	-- 0/50 Loudly Concerned Citizen slain
							provider = { "n", 235357 },	-- Loudly Concerned Citizen
							coord = { 48.2, 53.6, UNDERMINE },
						}),
						i(232356),	-- Chainmail of the Undermine Revolutionary
						i(232406),	-- Headgear of the Undermine Revolutionary
						i(232407),	-- Boots of the Undermine Revolutionary
						i(232408),	-- Legguards of the Undermine Revolutionary
					},
				}),
				q(83207, {	-- My Top Gal
					sourceQuests = { 83206 },	-- We Own the Streets
					provider = { "n", 225878 },	-- Monte Gazlowe
					coord = { 56.5, 44.7, UNDERMINE },
					groups = {
						objective(2, {	-- 0/1 Nikki the Fixer slain
							provider = { "n", 230303 },	-- Nikki the Fixer <Venture Co.>
							coord = { 56.8, 44.6, UNDERMINE },
						}),
						i(235516),	-- The Severance Package (COSMETIC!)
					},
				}),
				q(85780, {	-- Right Where We Want Him
					sourceQuests = { 83207 },	-- My Top Gal
					provider = { "n", 235238 },	-- Monte Gazlowe
					coord = { 56.5, 44.7, UNDERMINE },
					groups = {
						i(245303, {	-- Rocket-Unpowered Rocket (DECOR!)
							timeline = { ADDED_11_2_7 },
						}),
					},
				}),
			}),
			header(HEADERS.AchCriteria, 40900.06, {	-- Chapter 6: Homecoming
				timeline = { ADDED_11_1_0_SEASONSTART },
				groups = {
					q(86204, {	-- Liberation of Undermine: The House Loses
						sourceQuest = 85780,	-- Right Where We Want Him
						provider = { "n", 233482 },	-- Monte Gazlowe
						coord = { 43.6, 51.1, UNDERMINE },
						groups = {
							i(230936),	-- Enchanted Runed Undermine Crest
							i(236954),	-- Void-Touched Valorstone
						},
					}),
					q(87321, {	-- Things Left Undone
						sourceQuest = 86204,	-- Liberation of Undermine: The House Loses
						provider = { "n", 238006 },	-- Marin Noggenfogger
						coord = { 27.4, 71.0, UNDERMINE },
					}),
					q(85190, {	-- Settled Dust
						sourceQuest = 87321,	-- Things Left Undone
						provider = { "n", 232822 },	-- Monte Gazlowe
						coord = { 42.6, 51.6, UNDERMINE },
					}),
					q(85191, {	-- Cut After Cut
						sourceQuest = 85190,	-- Settled Dust
						provider = { "n", 234783 },	-- Master Mathias Shaw
						coord = { 30.0, 86.1, WESTFALL },
						groups = {
							objective(2, {	-- 0/1 Well-Worn Throwing Knives
								providers = {
									{ "i", 233655 },	-- Well-Worn Throwing Knives
									{ "o", 503301 },	-- Well-Worn Throwing Knives
								},
								coord = { 30.1, 86.4, WESTFALL },
							}),
							objective(3, {	-- 0/1 Pristine Fishing Gear
								providers = {
									{ "i", 233656 },	-- Pristine Fishing Gear
									{ "o", 503302 },	-- Unused Fishing Gear
								},
								coord = { 29.8, 85.5, WESTFALL },
							}),
							objective(4, {	-- 0/1 Old Copy of "Undermine Weekly"
								providers = {
									{ "i", 233657 },	-- Old Copy of "Undermine Weekly"
									{ "o", 503303 },	-- Old Copy of "Undermine Weekly"
								},
								coord = { 30.5, 85.8, WESTFALL },
							}),
						},
					}),
					q(85192, {	-- Coming Home
						sourceQuest = 85191,	-- Cut After Cut
						provider = { "n", 234783 },	-- Master Mathias Shaw
						coord = { 30.0, 86.1, WESTFALL },
					}),
					q(87297, {	-- Cashing the Check
						sourceQuest = 85192,	-- Coming Home
						provider = { "n", 234801 },	-- Monte Gazlowe
						coord = { 39.1, 23.3, UNDERMINE },
						groups = {
							i(243321, {	-- Cartel Head's Schmancy Desk (DECOR!)
								timeline = { ADDED_11_2_7 },
							}),
						},
					}),
					------ Stay awhile and listen ------
					hqt(87351, {	-- Stay awhile and listen: Monte Gazlowe <Bilgewater Trade-Prince>
						name = "Stay awhile and listen: Monte Gazlowe",
						sourceQuest = 87297,	-- Cashing the Check
						provider = { "n", 238002 },	-- Monte Gazlowe <Bilgewater Trade-Prince>
						coord = { 43.5, 51.0, UNDERMINE },
					}),
					hqt(87375, {	-- Stay awhile and listen: Grimla Fizzlecrank <Venture Co.>
						name = "Stay awhile and listen: Grimla Fizzlecrank",
						sourceQuest = 87297,	-- Cashing the Check
						provider = { "n", 238004 },	-- Grimla Fizzlecrank <Venture Co.>
						coord = { 43.5, 51.1, UNDERMINE },
					}),
					o(508377, {	-- Renzik's Lockbox
						description = YOU_DO_NOT_NEED_TO_HAVE_DONE_THE_DESCRIPTION,
						sourceQuest = 85190,	-- Settled Dust
						coord = { 30.7, 86.1, WESTFALL },
						questID = 86904,
						classes = ROGUE,
						groups = {
							i(235629),	-- Renzik's Journal
							i(237267),	-- Spare Uncrowned Vest
						},
					}),
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40894.01, {	-- The Highst
			q(84214, {	-- The Job
				sourceQuests = { 83176 },	-- Just a Hunch
				provider = { "o", 456747 },	-- Gig Sheets
				coord = { 42.7, 52.8, UNDERMINE },
				isBreadcrumb = true,
			}),
			q(84215, {	-- The Crew
				sourceQuests = { 84214 },	-- The Job
				provider = { "n", 228286 },	-- Skedgit Cinderbangs
				coord = { 43.2, 82.8, UNDERMINE },
			}),
			q(84216, {	-- The Play
				sourceQuests = { 84215 },	-- The Crew
				provider = { "n", 228286 },	-- Skedgit Cinderbangs
				coord = { 43.2, 82.8, UNDERMINE },
			}),
			q(84217, {	-- The Highst
				sourceQuests = { 84215 },	-- The Crew
				provider = { "n", 228333 },	-- Skedgit Cinderbangs
				coord = { 51.0, 37.2, UNDERMINE },
				groups = {
					objective(1, {	-- 0/1 Ride Service Balloon
						provider = { "n", 228318 },	-- Moneymaker Service Balloon
						coord = { 51.0, 37.2, UNDERMINE },
					}),
					objective(2, {	-- 0/1 Find Safe
						provider = { "o", 456781 },	-- Darkfuse Safe
						coord = { 66.7, 23.5, UNDERMINE },
					}),
					objective(3, {	-- 0/4 Boomballs planted
						provider = { "o", 456783 },	-- Boomball
						coord = { 66.7, 23.7, UNDERMINE },
					}),
				},
			}),
			q(84218, {	-- The Getaway
				sourceQuests = { 84217 },	-- The Highst
				provider = { "n", 228341 },	-- Skedgit Cinderbangs
				coord = { 61.6, 32.3, UNDERMINE },
				groups = {
					objective(2, {	-- 0/100% Badguys Boomer Balled
						providers = {
							{ "n", 230857 },	-- Darkfuse Rider
							{ "n", 230856 },	-- Darkfuse Pursuit Mech
						},
						coords = {
							{ 55.2, 47.4, UNDERMINE },
							{ 59.2, 49.4, UNDERMINE },
						},
					}),
					i(232734),	-- Enshrouded Cloak
					i(232735),	-- Silent Veil
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40894.02, {	-- Fore!
			q(84140, {	-- Can-Do-Caddy
				sourceQuests = { 83176 },	-- Just a Hunch
				provider = { "n", 228158 },	-- Ripsnoodle
				coord = { 65.2, 59.8, UNDERMINE },
				groups = {
					objective(1, {	-- 0/9 Coursehare slain
						provider = { "n", 228192 },	-- Coursehare
						coord = { 67.0, 64.6, UNDERMINE },
					}),
				},
			}),
			q(84141, {	-- Scam Cans
				sourceQuests = { 83176 },	-- Just a Hunch
				provider = { "n", 228158 },	-- Ripsnoodle
				coord = { 65.2, 59.8, UNDERMINE },
				groups = {
					objective(1, {	-- 0/4 Scam Cans removed
						provider = { "o", 456714 },	-- Scam Can
						coord = { 67.1, 64.6, UNDERMINE },
					}),
				},
			}),
			q(84142, {	-- The Hole Deal
				sourceQuests = {
					84140,	-- Can-Do-Caddy
					84141,	-- Scam Cans
				},
				provider = { "n", 228158 },	-- Ripsnoodle
				coord = { 65.2, 59.8, UNDERMINE },
				groups = {
					i(232760),	-- Elite Golfer's Legguards
					i(232742),	-- Elite Golfer's Armbands
					i(232751),	-- Elite Golfer's Belt
					i(232749),	-- Elite Golfer's Headgear
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40894.03, {	-- Hazards of Slimediving
			q(83088, {	-- Caustic Collectables
				sourceQuests = { 83130 },	-- Sour Victory
				provider = { "n", 225481 },	-- Slimediver Kazzandra
				coord = { 40.6, 87.0, UNDERMINE },
				groups = {
					objective(1, {	-- 0/6 Stinging Residue
						provider = { "i", 226223 },	-- Stinging Residue
						coord = { 41.4, 85.0, UNDERMINE },
						cr = 225430,	-- Acidic Salvage
					}),
				},
			}),
			q(83089, {	-- Giving Goblins Goggles
				sourceQuests = { 83130 },	-- Sour Victory
				provider = { "n", 225481 },	-- Slimediver Kazzandra
				coord = { 40.6, 87.0, UNDERMINE },
				groups = {
					objective(1, {	-- 0/5 Goggles distributed
						providers = {
							{ "n", 225435 },	-- Senior Slimediver Glinkee
							{ "n", 227884 },	-- Slimediver Kwetzil
							{ "n", 227885 },	-- Senior Slimediver Welqart
							{ "n", 227886 },	-- Slimediver Fen
							{ "n", 227888 },	-- Slimediver Twudol
						},
					}),
				},
			}),
			q(83091, {	-- Shield Your Eyes
				sourceQuests = {
					83088,	-- Caustic Collectables
					83089,	-- Giving Goblins Goggles
				},
				provider = { "n", 225481 },	-- Slimediver Kazzandra
				coord = { 40.6, 87.0, UNDERMINE },
				groups = {
					objective(1, {	-- 0/1 Causticaria slain
						provider = { "n", 225433 },	-- Causticaria
						coord = { 34.4, 80.2, UNDERMINE },
					}),
					i(232777),	-- Slimediver's Girdle
					i(232772),	-- Slimediver's Trousers
					i(232780),	-- Slimediver's Gloves
					i(232785),	-- Slimediver's Vest
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40894.04, {	-- Oh, Rats!
			q(83484, {	-- Oh, Rats!
				sourceQuests = { 83130 },	-- Sour Victory
				provider = { "n", 226728 },	-- Humphrey Shortswig
				coord = { 38.1, 88.4, UNDERMINE },
				groups = {
					objective(2, {	-- 0/1 Alice's Location Discovered
						provider = { "n", 229496 },	-- Allie the Rat Found
					}),
					objective(3, {	-- 0/1 Alice Grillspark Found
						provider = { "n", 229496 },	-- Allie the Rat Found
					}),
					i(228614),	-- Comprehend Rat Language Potion (QI!)
				},
			}),
			q(83485, {	-- Potent Potables
				sourceQuests = { 83484 },	-- Oh, Rats!
				provider = { "n", 226710 },	-- Alice Grillspark
				coord = { 33.0, 84.3, UNDERMINE },
				groups = {
					i(228614),	-- Comprehend Rat Language Potion (QI!)
				},
			}),
			q(83486, {	-- Remote Work
				sourceQuests = { 83485 },	-- Potent Potables
				provider = { "o", 454456 },	-- Note
				coord = { 32.4, 55.9, UNDERMINE },
				groups = {
					objective(1, {	-- 0/1 Getry found near Kaja'Coast
						provider = { "n", 229692 },	-- Getry Sellswill
					}),
					i(232783),	-- Sewer Wanderer's Belt
					i(232781),	-- Sewer Wanderer's Bracers
					i(232776),	-- Sewer Wanderer's Gloves
					i(232770),	-- Sewer Wanderer's Shoulderpads
				},
			}),
			q(83487, {	-- Occupational Hazard
				sourceQuests = { 83486 },	-- Remote Work
				provider = { "o", 466110 },	-- Getry's Pack
				coord = { 20.9, 58.8, ZULDAZAR },
				groups = {
					objective(1, {	-- 0/8 Redberry
						providers = {
							{ "i", 231369 },	-- Redberry
							{ "o", 454311 },	-- Redberry
							{ "o", 454312 },	-- Redberry
						},
					}),
				},
			}),
			q(85711, {	-- Unsolicited Feedback
				sourceQuests = { 83487 },	-- Occupational Hazard
				provider = { "n", 226728 },	-- Humphrey Shortswig
				coord = { 38.1, 88.4, UNDERMINE },
				groups = {
					i(232895),	-- Spotty (PET!)
					i(245325, {	-- Undermine Market Stall (DECOR!)
						timeline = { ADDED_11_2_7 },
					}),
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40894.05, {	-- The Perfect Wedding
			q(85438, {	-- Or Else
				-- sourceQuests = { xx },	-- TODO: ??
				provider = { "n", 233235 },	-- Gerry Clogcraw
				coord = { 44.0, 50.1, UNDERMINE },
			}),
			q(83417, {	-- Out-laws
				sourceQuests = { 85438 },	-- Or Else
				provider = { "n", 226518 },	-- Papa Kraz Torquewrench
				coord = { 25.3, 41.9, UNDERMINE },
				groups = {
					objective(1, {	-- 0/1 Talk to Vrizek
						provider = { "n", 226520 },	-- Vrizek
						coord = { 25.4, 41.8, UNDERMINE },
					}),
					objective(2, {	-- 0/1 Volo the Leg-Breaker slain
						provider = { "n", 226516 },	-- Volo the Leg-Breaker
						coord = { 49.0, 42.2, UNDERMINE },
					}),
					objective(3, {	-- 0/1 Lenny the Loanshark slain
						provider = { "n", 226517 },	-- Lenny the Loanshark
						coord = { 49.0, 42.2, UNDERMINE },
					}),
				},
			}),
			q(83419, {	-- The Perfect Guest List
				sourceQuests = { 85438 },	-- Or Else
				provider = { "n", 226522 },	-- Neenee Torquewrench
				coord = { 25.3, 41.8, UNDERMINE },
				groups = {
					objective(1, {	-- 0/1 Invite Auntie Starkwatt
						provider = { "n", 226678 },	-- Auntie Starkwatt
						coord = { 30.8, 55.8, UNDERMINE },
					}),
					objective(2, {	-- 0/1 Invite Uncle Greedbit
						provider = { "n", 226677 },	-- Uncle Greedbit
						coord = { 33.8, 37.0, UNDERMINE },
					}),
					objective(3, {	-- 0/1 Invite Fezzer Rocketfang
						provider = { "n", 226679 },	-- Fezzer Rocketfang
						coord = { 39.4, 35.6, UNDERMINE },
					}),
					objective(4, {	-- 0/1 Invite Cousin Hagglewrench
						provider = { "n", 226680 },	-- Cousin Hagglewrench
						coord = { 46.2, 32.6, UNDERMINE },
					}),
					objective(5, {	-- 0/1 Invite Jet Sparkbomb
						provider = { "n", 226718 },	-- Jet Sparkbomb <Gobsta-gram Influencer>
						coord = { 60.2, 31.4, UNDERMINE },
					}),
				},
			}),
			q(83418, {	-- The Perfect Coat
				sourceQuests = { 83417 },	-- Out-laws
				provider = { "n", 226518 },	-- Papa Kraz Torquewrench
				coord = { 25.3, 41.9, UNDERMINE },
				groups = {
					objective(2, {	-- 0/1 Speak with Grelik Greaseguard
						provider = { "n", 226555 },	-- Grelik Greaseguard <Exotic Beasts>
						coord = { 39.8, 12.4, UNDERMINE },
					}),
					objective(3, {	-- 0/1 Blazefeather Peacock slain
						provider = { "n", 226561 },	-- Blazefeather Peacock
						coord = { 39.8, 12.4, UNDERMINE },
					}),
					objective(4, {	-- 0/1 Feathered Pelt
						provider = { "i", 225971 },	-- Feathered Pelt
						coord = { 39.8, 12.4, UNDERMINE },
						cr = 226561,	-- Blazefeather Peacock
					}),
				},
			}),
			q(83420, {	-- Catering to Perfection
				sourceQuests = { 83419 },	-- The Perfect Guest List
				provider = { "n", 226522 },	-- Neenee Torquewrench
				coord = { 25.3, 41.8, UNDERMINE },
				groups = {
					objective(1, {	-- 0/1 Speak with Chef Hardslice
						provider = { "n", 226717 },	-- Chef Hardslice <Culinary Genius>
						coord = { 25.8, 44.2, UNDERMINE },
					}),
					i(226192),	-- Electric Eel Meat (QI!)
				},
			}),
			q(83421, {	-- The Perfect Wedding
				sourceQuests = {
					83420,	-- Catering to Perfection
					83418,	-- The Perfect Coat
				},
				provider = { "n", 226518 },	-- Papa Kraz Torquewrench
				coord = { 25.3, 42.0, UNDERMINE },
				groups = {
					objective(1, {	-- 0/1 Speak with Kraz Torquewrench
						provider = { "n", 226518 },	-- Papa Kraz Torquewrench
						coord = { 25.4, 41.8, UNDERMINE },
					}),
					i(232737),	-- Necklace of Eternal Love
					i(232736),	-- Pendant of Enduring Promise
				},
			}),
			q(87008, {	-- Ad-Hoc Wedding Planner
				sourceQuests = { 83421 },	-- The Perfect Wedding
				provider = { "n", 226518 },	-- Papa Kraz Torquewrench
				coord = { 26.2, 43.6, UNDERMINE },
				groups = {
					objective(1, {	-- 0/1 Speak with Neenee
						provider = { "n", 226522 },	-- Neenee Torquewrench
						coord = { 25.4, 41.8, UNDERMINE },
					}),
					objective(2, {	-- 0/1 Speak with Vrizek
						provider = { "n", 226520 },	-- Vrizek
						coord = { 25.4, 41.8, UNDERMINE },
					}),
					i(245308, {	-- "Elegant" Lawn Flamingo (DECOR!)
						timeline = { ADDED_11_2_7 },
					}),
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40894.06, {	-- Copyright Infringement
			q(83442, {	-- Tossed and Torqued
				sourceQuests = { 83176 },	-- Just a Hunch
				provider = { "n", 226569 },	-- Snap Vellumgrease
				coord = { 32.2, 31.0, UNDERMINE },
				groups = {
					objective(3, {	-- 0/1 Taunting Note
						providers = {
							{ "i", 230203 },	-- Taunting Note
							{ "o", 454411 },	-- Taunting Note
						},
						coord = { 31.5, 30.7, UNDERMINE },
					}),
				},
			}),
			q(83445, {	-- Something Smells
				sourceQuests = { 83442 },	-- Tossed and Torqued
				provider = { "n", 226569 },	-- Snap Vellumgrease
				coord = { 32.2, 31.0, UNDERMINE },
				groups = {
					objective(1, {	-- 0/1 Speak with Snap Vellumgrease
						provider = { "n", 226703 },	-- Snap Vellumgrease
						coord = { 27.2, 35.4, UNDERMINE },
					}),
					objective(2, {	-- 0/1 Prototype Smellersweller activated
						provider = { "o", 467190 },	-- Prototype Smellersweller
						coord = { 27.3, 35.5, UNDERMINE },
					}),
				},
			}),
			q(83446, {	-- Cease and Desist
				sourceQuests = { 83445 },	-- Something Smells
				provider = { "n", 226703 },	-- Snap Vellumgrease
				coord = { 27.2, 35.4, UNDERMINE },
				groups = {
					objective(1, {	-- 0/100% Grill manufacturing halted
						providers = {
							{ "n", 226714 },	-- Grillmaster Evaluator
							{ "n", 226713 },	-- Prideful Machinist
							{ "o", 454413 },	-- Half-Finished Grill
						},
						coords = {
							{ 27.0, 33.2, UNDERMINE },
							{ 27.2, 34.2, UNDERMINE },
							{ 27.4, 34.3, UNDERMINE },
						},
					}),
					i(232755),	-- Chainmail of Lost Inspiration
					i(232758),	-- Gauntlets of Lost Inspiration
					i(232739),	-- Sash of Lost Inspiration
					i(232746),	-- Spaulders of Lost Inspiration
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40894.07, {	-- The G.O.L.E.M. of Progress
			q(84672, {	-- Garbage Day
				sourceQuests = { 83130 },	-- Sour Victory
				provider = { "n", 230555 },	-- Pitz Lowe
				coord = { 27.6, 62.1, UNDERMINE },
				groups = {
					i(229824),	-- Banana Peel (QI!)
					i(229825),	-- Dented Can of Kaja-Cola (QI!)
					i(229805),	-- Last Week's Undermine Inquirer (QI!)
				},
			}),
			q(84667, {	-- The G.O.L.E.M. of Progress
				sourceQuests = { 83130 },	-- Sour Victory
				provider = { "n", 230554 },	-- Old Man Lowe
				coord = { 27.4, 62.4, UNDERMINE },
			}),
			q(84673, {	-- World's Okayest Inventor
				sourceQuests = {
					84672,	-- Garbage Day
					84667,	-- The G.O.L.E.M. of Progress
				},
				provider = { "n", 231517 },	-- Pitz Lowe
				coord = { 37.2, 52.9, UNDERMINE },
			}),
			q(84674, {	-- The G.O.L.E.M. Goes Berserk!
				sourceQuests = { 84673 },	-- World's Okayest Inventor
				provider = { "n", 231517 },	-- Pitz Lowe
				coord = { 37.2, 52.9, UNDERMINE },
				groups = {
					objective(1, {	-- 0/100% G.O.L.E.M.'s chaos calmed
						providers = {
							{ "n", 230741 },	-- Slimed Child
							{ "n", 230745 },	-- Terrorized Citizen
							{ "n", 232181 },	-- Haphazardly-Strewn Trash
						},
						coords = {
							{ 40.8, 59.0, UNDERMINE },
							{ 36.6, 59.6, UNDERMINE },
						},
					}),
				},
			}),
			q(84675, {	-- Showdown in the Attic
				sourceQuests = { 84674 },	-- The G.O.L.E.M. Goes Berserk!
				provider = { "n", 232180 },	-- Old Man Lowe
				coord = { 39.7, 61.4, UNDERMINE },
				groups = {
					objective(1, {	-- 0/1 Find Pitz
						provider = { "n", 232200 },	-- Pitz Lowe
						coord = { 39.2, 60.4, UNDERMINE },
					}),
					objective(2, {	-- 0/1 G.O.L.E.M. slain
						provider = { "n", 230719 },	-- G.O.L.E.M.
						coord = { 39.2, 60.4, UNDERMINE },
					}),
					objective(3, {	-- 0/1 Pitz's Masterwork Invention
						provider = { "i", 230731 },	-- Pitz's Masterwork Invention
					}),
					i(233202),	-- G.O.L.E.M Jr. (TOY!)
					i(260700, {	-- Gob-chanical Trash Heap (DECOR!)
						timeline = { ADDED_11_2_7 },
					}),
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40894.08, {	-- The Verdigrease Knight
			q(79559, {	-- The Verdigrease Knight
				sourceQuests = { 83139 },	-- Mixed Messages
				provider = { "n", 230841 },	-- The Verdigrease Knight
				coord = { 68.1, 80.4, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 The Verdigrease Knight slain
						provider = { "n", 230841 },	-- The Verdigrease Knight
						coord = { 68.0, 80.4, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(84621, {	-- Squire's Spurs
				sourceQuests = { 79559 },	-- The Verdigrease Knight
				provider = { "n", 218864 },	-- Gullhead
				coord = { 66.8, 78.6, THE_RINGING_DEEPS },
				groups = {
					o(465646, {	-- Draconic Trophy
						coord = { 67.0, 78.4, THE_RINGING_DEEPS },
					}),
					o(465672, {	-- Gleaming Stonehead's Dented Armor
						coord = { 67.3, 78.7, THE_RINGING_DEEPS },
					}),
					o(465679, {	-- Questing Beast's Skull
						coord = { 67.2, 78.5, THE_RINGING_DEEPS },
					}),
					o(465675, {	-- Rusting Clanker
						coord = { 67.2, 78.7, THE_RINGING_DEEPS },
					}),
				},
			}),
			q(84821, {	-- Biological Quintainment
				sourceQuests = { 84621 },	-- Squire's Spurs
				provider = { "n", 218866 },	-- Walkmay
				coord = { 66.8, 78.5, THE_RINGING_DEEPS },
			}),
			q(79561, {	-- Lord of the Giants
				sourceQuests = { 84621 },	-- Squire's Spurs
				provider = { "n", 218866 },	-- Walkmay
				coord = { 66.8, 78.5, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Greasebaddaden slain
						provider = { "n", 216574 },	-- Greasebaddaden
						coord = { 68.2, 84.4, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					i(232759),	-- Apprentice Knight's Sabatons
					i(232743),	-- Apprentice Knight's Shirt
					i(232754),	-- Apprentice Knight's Wristguards
					i(232745),	-- Apprentice Knight's Belt
				},
			}),
			q(80144, {	-- The Holey Grail
				sourceQuests = {
					84821,	-- Biological Quintainment
					79561,	-- Lord of the Giants
				},
				provider = { "n", 218878 },	-- Marline
				coord = { 66.8, 78.4, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Fishcan found
						provider = { "n", 218948 },	-- Fishcan
						coord = { 69.8, 71.0, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(2, {	-- 0/1 Holey Grail
						provider = { "i", 228771 },	-- Holey Grail
						coord = { 70.0, 71.2, THE_RINGING_DEEPS },
						cr = 219011,	-- Gulping Mudskip
						_nocoordshift = true,
					}),
				},
			}),
			q(80096, {	-- The Shovel in the Stone
				sourceQuests = {
					84821,	-- Biological Quintainment
					79561,	-- Lord of the Giants
				},
				provider = { "n", 218878 },	-- Marline
				coord = { 66.8, 78.4, THE_RINGING_DEEPS },
				groups = {
					objective(4, {	-- 0/1 Excavator
						provider = { "i", 216915 },	-- Excavator
						coord = { 68.8, 73.8, THE_RINGING_DEEPS },
						cr = 219003,	-- The Stone
						_nocoordshift = true,
					}),
				},
			}),
			q(79564, {	-- The Verdigrease Knight Returns
				sourceQuests = {
					80144,	-- The Holey Grail
					80096,	-- The Shovel in the Stone
				},
				provider = { "n", 216566 },	-- The Verdigrease Knight
				coord = { 66.9, 78.6, THE_RINGING_DEEPS },
			}),
			q(79563, {	-- Lady of the Lake
				sourceQuests = { 79564 },	-- The Verdigrease Knight Returns
				provider = { "n", 218837 },	-- Arfur
				coord = { 66.7, 78.5, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Beseech the Lady of the Lake
						provider = { "n", 218967 },	-- Lady of the Lake
						coord = { 68.0, 77.4, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					objective(2, {	-- 0/1 Lady of the Lake slain
						provider = { "n", 216577 },	-- Lady of the Lake
						coord = { 68.0, 77.8, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					i(232738),	-- Green Knight's Boots
					i(232757),	-- Green Knight's Chestplate
					i(232753),	-- Green Knight's Helm
					i(232744),	-- Green Knight's Wristguards
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40894.09, {	-- Hard Ways at the Gallagio TODO
			q(83519, {	-- But What About the Casino?
				sourceQuest = 87297,	-- Cashing the Check
				provider = { "n", 226273 },	-- Monte Gazlowe
				coord = { 63.7, 44.6, UNDERMINE },
			}),
			q(83569, {	-- Death and Taxes
				sourceQuest = 83519,	-- But What About the Casino?
				provider = { "n", 226273 },	-- Monte Gazlowe
				coord = { 67.1, 44.5, UNDERMINE },
				groups = {
					o(453944, {	-- Marty's Bookcase
						coord = { 38.1, 33.4, UNDERMINE },
						groups = { i(237268) },	-- How to Get Out of Parking Tickets More Than Once
					}),
				},
			}),
			q(84221, {	-- Paperwork Makes the Mine Go Under
				sourceQuest = 83569,	-- Death and Taxes
				provider = { "n", 228369 },	-- Marty Zoomcart <Public Defender>
				coord = { 38.7, 33.8, UNDERMINE },
				groups = {
					i(232764),	-- Pendant of Shrouded Secrets
					i(232765),	-- Truthseeker's Necklace
				},
			}),
			q(84242, {	-- Diving into the Heaps
				sourceQuest = 84221,	-- Paperwork Makes the Mine Go Under
				provider = { "n", 228369 },	-- Marty Zoomcart <Public Defender>
				coord = { 38.9, 34.0, UNDERMINE },
			}),
			q(83522, {	-- Debting For A Living
				sourceQuest = 84242,	-- Diving into the Heaps
				provider = { "n", 226277 },	-- Marty Zoomcart <Public Defender>
				coord = { 50.7, 70.2, UNDERMINE },
			}),
			q(83524, {	-- Gold In Them There Trash
				sourceQuest = 83522,	-- Debting For A Living
				provider = { "n", 228420 },	-- Tarbonara Fizzlecrank
				coord = { 52.7, 73.1, UNDERMINE },
				groups = {
					i(232766),	-- Band of the Last Hope
					i(232767),	-- Ring of the Last Gambit
					i(234188),	-- Slot Chits (QI!)
				},
			}),
			q(83528, {	-- All Part of the Game
				sourceQuest = 83524,	-- Gold In Them There Trash
				provider = { "n", 228474 },	-- Kayjay
				coord = { 55.7, 75.9, UNDERMINE },
				groups = {
					i(227548),	-- Fantastic Davey's Debt Marker (QI!)
					i(227547),	-- Kayjay's Debt Marker (QI!)
				},
			}),
			q(83527, {	-- Winning is for Losers, Anyway
				sourceQuest = 83524,	-- Gold In Them There Trash
				provider = { "n", 228473 },	-- Fantastic Davey
				coord = { 55.8, 75.8, UNDERMINE },
				groups = {
					i(227541),	-- Miner's Debt Marker (QI!)
				},
			}),
			q(84249, {	-- A Vat in the Pan
				sourceQuests = {
					83528,	-- All Part of the Game
					83527,	-- Winning is for Losers, Anyway
				},
				provider = { "n", 232823 },	-- Marty Zoomcart <Public Defender>
				coord = { 56.4, 65.5, UNDERMINE },
			}),
			q(83540, {	-- Work the Line
				sourceQuest = 84249,	-- A Vat in the Pan
				provider = { "n", 226932 },	-- Marty Zoomcart <Public Defender>
				coord = { 32.7, 80.3, UNDERMINE },
				groups = {
					objective(2, {	-- 0/1 Use the DeLux L-A-Vator
						provider = { "o", 477378 },	-- DeLux L-A-Vator
						coord = { 32.4, 80.8, UNDERMINE },
					}),
					objective(4, {	-- 0/1 Noggenfogger's Recommendation
						provider = { "i", 227663 },	-- Noggenfogger's Recommendation
					}),
				},
			}),
			q(83541, {	-- Review Bombed
				sourceQuest = 83540,	-- Work the Line
				provider = { "n", 226934 },	-- Jojo Gobdre (wanders)
				coord = { 36.9, 88.1, UNDERMINE },
				groups = { i(227666) },	-- Diner Review Cards (QI!)
			}),
			q(83542, {	-- Quick Gills for Gold Now
				sourceQuest = 83541,	-- Review Bombed
				provider = { "n", 226934 },	-- Jojo Gobdre (wanders)
				coord = { 36.9, 88.1, UNDERMINE },
				groups = {
					objective(3, {	-- 0/1 Gobdre's Prized Pan
						provider = { "i", 227674 },	-- Gobdre's Prized Pan
					}),
				},
			}),
			q(84244, {	-- Blackwater Beach Blast
				sourceQuest = 83542,	-- Quick Gills for Gold Now
				provider = { "n",  231812 },	-- Marty Zoomcart <Public Defender>
				coord = { 36.8, 87.8, UNDERMINE },
			}),
			q(83534, {	-- Ain't No Warm Up Act
				sourceQuest = 84244,	-- Blackwater Beach Blast
				provider = { "n", 226899 },	-- Chancellor Gnome
				coord = { 57.1, 35.2, UNDERMINE },
			}),
			q(83535, {	-- Plunder Party Rockin' Rumble
				sourceQuest = 83534,	-- Ain't No Warm Up Act
				provider = { "n", 232005 },	-- Chancellor Gnome
				coord = { 71.0, 23.9, UNDERMINE },
				groups = {
					i(232769),	-- Stagecrasher's Gloves
					i(232784),	-- Stagecrasher's Legguards
					i(232778),	-- Stagecrasher's Shoulderguards
					i(232774),	-- Stagecrasher's Wristband
				},
			}),
			q(85189, {	-- Our Day in Court
				sourceQuest = 83535,	-- Plunder Party Rockin' Rumble
				provider = { "n", 226894 },	-- Marty Zoomcart <Public Defender>
				coord = { 55.7, 35.0, UNDERMINE },
			}),
			q(83546, {	-- Responsibility
				sourceQuest = 85189,	-- Our Day in Court
				provider = { "n", 227018 },	-- Marty Zoomcart <Public Defender>
				coord = { 38.8, 33.9, UNDERMINE },
			}),
			q(83558, {	-- Casino Court
				sourceQuest = 83546,	-- Responsibility
				provider = { "n", 227032 },	-- Marty Zoomcart <Public Defender>
				coord = { 56.8, 44.3, UNDERMINE },
				groups = {
					i(232782),	-- Trigger-Sniffer's Greaves
					i(232786),	-- Trigger-Sniffer's Handwraps
					i(232768),	-- Trigger-Sniffer's Hood
					i(232773),	-- Trigger-Sniffer's Spaulders
					i(237131),	-- X-Plo-Dar 64k ENHANCE Results
				},
			}),
			q(83563, {	-- Coffee is for Closers
				sourceQuest = 83558,	-- Casino Court
				provider = { "n", 227032 },	-- Marty Zoomcart <Public Defender>
				coord = { 56.8, 44.3, UNDERMINE },
			}),
			q(83566, {	-- Oh, That Casino!
				sourceQuest = 83563,	-- Coffee is for Closers
				provider = { "n", 226894 },	-- Marty Zoomcart <Public Defender>
				coord = { 56.8, 44.3, UNDERMINE },
				groups = { i(234125) },	-- Public Defender's Coat
			}),
		}),
		header(HEADERS.AchCriteria, 40894.10, {	-- Property Devalued
			q(84376, {	-- Property Devalued
				-- sourceQuests = { xx },	-- TODO: ??, up for alts without doing anything in zone
				provider = { "o", 461478 },	-- For Rent Sign
				coord = { 41.8, 65.9, UNDERMINE },	-- either more spots need to add or to mobile object?
				isBreadcrumb = true,	-- TODO: remove if it is not
				groups = {
					objective(2, {	-- 0/1 Mama Keara slain
						provider = { "n", 228857 },	-- Mama Keara
						coord = { 39.6, 68.4, UNDERMINE },
					}),
				},
			}),
			q(84378, {	-- Renter's Insurance
				sourceQuests = { 84376 },	-- Property Devalued
				provider = { "n", 228857 },	-- Mama Keara
				coord = { 39.6, 68.5, UNDERMINE },
				groups = {
					objective(1, {	-- 0/12 Underrider slain
						providers = {
							{ "n", 228863 },	-- Underrider Pillager
							{ "n", 230665 },	-- Underrider Pyromaniac
							{ "n", 230731 },	-- Underrider Brawler
							{ "n", 230626 },	-- Underrider Roadhog
						},
						coords = {
							{ 46.2, 69.8, UNDERMINE },
							{ 46.6, 68.4, UNDERMINE },
							{ 46.0, 67.2, UNDERMINE },
							{ 44.4, 67.2, UNDERMINE },
						},
					}),
				},
			}),
			q(84379, {	-- Tenant Trouble
				sourceQuests = { 84376 },	-- Property Devalued
				provider = { "n", 228860 },	-- "Gabby" Gabi
				coord = { 39.6, 68.3, UNDERMINE },
			}),
			q(84380, {	-- Weapons Cash
				sourceQuests = { 84376 },	-- Property Devalued
				provider = { "o", 461492 },	-- Weapons Cache
				coord = { 44.7, 66.1, UNDERMINE },
				qi = 229392,	-- Crumpled Delivery Note (PQI!)
			}),
			q(84381, {	-- Renegotiations
				sourceQuests = {
					84378,	-- Renter's Insurance
					84379,	-- Tenant Trouble
					84380,	-- Weapons Cash
				},
				provider = { "n", 228857 },	-- Mama Keara
				coord = { 39.5, 68.4, UNDERMINE },
				groups = {
					objective(1, {	-- 0/1 Jarvis Bonebreaker slain
						provider = { "n", 228883 },	-- Jarvis Bonebreaker <Head of Goblin Resources>
						coord = { 39.8, 72.4, UNDERMINE },
					}),
					objective(2, {	-- 0/1 Barrelbottom Deed
						provider = { "i", 229419 },	-- Barrelbottom Deed
						coord = { 40.0, 72.4, UNDERMINE },
						cr = 229471,	-- Moz Barrelbottom <Malevolent Landlord>
					}),
					objective(3, {	-- 0/1 Moz Barrelbottom slain
						provider = { "n", 229471 },	-- Moz Barrelbottom <Malevolent Landlord>
						coord = { 40.0, 72.4, UNDERMINE },
					}),
					--
					i(235146),	-- Maniac Biker's Wristguards
					i(235147),	-- Maniac Biker's Shoulderguards
					i(235149),	-- Maniac Biker's Boots
					i(235148),	-- Maniac Biker's Legguards
				},
			}),
			q(86408, {	-- My Hole in the Wall / (Unknown when this was renamed from) Home Sweet Home
				sourceQuests = { 84381 },	-- Renegotiations
				provider = { "n", 228857 },	-- Mama Keara
				coord = { 39.5, 68.5, UNDERMINE },
				groups = {
					objective(1, {	-- 0/1 Inspect the Barrelbottom Apartment Log
						provider = { "n", 234778 },	-- Barrelbottom Apartments Log
					}),
					i(245306, {	-- Cozy Four-Pipe Bed (DECOR!)
						timeline = { ADDED_11_2_7 },
					}),
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40894.11, {	-- G.E.T.A.
			q(84885, {	-- Working for G.E.T.A.
				sourceQuests = { 83130 },	-- Sour Victory
				providers = {
					{ "o", 456747 },	-- Gig Sheets (TODO: possibly more sourced since saw in different places)
					{ "o", 467447 },	-- G.E.T.A. Needs You!
				},
				coord = { 42.7, 52.8, UNDERMINE },	-- TODO: ^
			}),
			q(84892, {	-- G.E.T.A. The Crocodilian
				sourceQuests = { 84885 },	-- Working for G.E.T.A.
				provider = { "n", 228393 },	-- Bruxie Slyhook
				coord = { 32.9, 52.0, UNDERMINE },
				groups = {
					objective(1, {	-- 0/1 Sewer Entrance reached
						provider = { "o", 469759 },	-- Bait
						coord = { 25.6, 41.7, UNDERMINE },
					}),
					objective(3, {	-- 0/1 Crocodilian's Head
						provider = { "i", 233113 },	-- Crocodilian's Head
						coord = { 25.8, 41.6, UNDERMINE },
						cr = 231177,	-- Crocodilian
					}),
				},
			}),
			q(84891, {	-- G.E.T.A. The Radioactive Rat
				sourceQuests = { 84885 },	-- Working for G.E.T.A.
				provider = { "n", 228393 },	-- Bruxie Slyhook
				coord = { 32.9, 52.0, UNDERMINE },
				groups = {
					objective(1, {	-- 0/1 Sewer Entrance reached
						provider = { "o", 469575 },	-- Bait
						coord = { 37.1, 36.5, UNDERMINE },
					}),
					objective(3, {	-- 0/1 Radioactive Rat's Head
						provider = { "i", 233066 },	-- Radioactive Rat's Head
						coord = { 37.6, 36.2, UNDERMINE },
						cr = 228494,	-- Radioactive Rat
					}),
				},
			}),
			q(84893, {	-- G.E.T.A. The Captain
				sourceQuests = {
					84892,	-- G.E.T.A. The Crocodilian
					84891,	-- G.E.T.A. The Radioactive Rat
				},
				provider = { "n", 228393 },	-- Bruxie Slyhook
				coord = { 32.9, 52.0, UNDERMINE },
				groups = {
					objective(1, {	-- 0/1 Sewer Entrance reached
						provider = { "o", 469765 },	-- Bait
						coord = { 56.0, 64.4, UNDERMINE },
					}),
					objective(3, {	-- 0/1 The Captain's Head
						provider = { "i", 233114 },	-- The Captain's Head
						coord = { 56.0, 64.6, UNDERMINE },
						cr = 228465,	-- The Captain
					}),
					--
					i(232775),	-- Helm of the Certified Hunter
					i(232771),	-- Belt of the Certified Hunter
					i(232779),	-- Boots of the Certified Hunter
					i(232787),	-- Wristwraps of the Certified Hunter
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40894.12, {	-- Kaja'Curiosity
			q(84298, {	-- HELP WANTED: Kaja'Curiosity
				sourceQuests = { 83130 },	-- Sour Victory
				provider = { "o", 456747 },	-- Gig Sheets
				coord = { 42.7, 52.8, UNDERMINE },
			}),
			q(84301, {	-- Mineral Madness
				sourceQuests = { 84298 },	-- HELP WANTED: Kaja'Curiosity
				provider = { "n", 228566 },	-- Jazz Mokkitz
				coord = { 19.9, 56.4, ZULDAZAR },
				groups = {
					objective(1, {	-- 0/12 Raw Kaja'mite Chunk
						provider = { "i", 227708 },	-- Raw Kaja'mite Chunk
						crs = {
							228555,	-- Jittery Shardling
							228558,	-- Agitated Kaja'mental
						},
					}),
				},
			}),
			q(84300, {	-- Refine, Repair, Repeat
				sourceQuests = { 84298 },	-- HELP WANTED: Kaja'Curiosity
				provider = { "n", 228566 },	-- Jazz Mokkitz
				coord = { 19.9, 56.4, ZULDAZAR },
			}),
			q(84302, {	-- Creative Iteration
				sourceQuests = {
					84301,	-- Mineral Madness
					84300,	-- Refine, Repair, Repeat
				},
				qgs = {
					229204,	-- Jazz Mokkitz	// TODO: PTR quest giver id is different?
					228566,	-- Jazz Mokkitz
				},
				coord = { 22.5, 59.3, ZULDAZAR },
				groups = {
					objective(1, {	-- 0/100% Toss Jazz his spanner
						provider = { "o", 466482 },	-- Scattered Bolt
					}),
				},
			}),
			q(84304, {	-- A Gem-Splitting Headache
				sourceQuests = { 84302 },	-- Creative Iteration
				provider = { "n", 228566 },	-- Jazz Mokkitz
				coord = { 22.5, 59.3, ZULDAZAR },
				groups = {
					objective(1, {	-- 0/1 Shrink the Gemsplitter
						provider = { "i", 228948 },	-- Jazz's Shrink Ray
					}),
					objective(2, {	-- 0/1 Raging Kaja'mite Gemsplitter slain
						provider = { "n", 228588 },	-- Raging Kaja'mite Gemsplitter
					}),
					objective(3, {	-- 0/1 Massive Kaja'mite Chunk
						provider = { "i", 228549 },	-- Massive Kaja'mite Chunk
						cr = 228588,	-- Raging Kaja'mite Gemsplitter
					}),
					--
					i(232762),	-- Dust-Covered Cloak
					i(232763),	-- Kaja-Infused Cloak
				},
			}),
			q(84303, {	-- Experimental Application
				sourceQuests = { 84300 },	-- Creative Iteration
				provider = { "n", 228566 },	-- Jazz Mokkitz
				coord = { 22.5, 59.3, ZULDAZAR },
				groups = {
					objective(1, {	-- 0/8 Elementals Shrunk
						provider = { "i", 228948 },	-- Jazz's Shrink Ray
					}),
					objective(2, {	-- 0/6 Agitated Kaja'crawler slain
						provider = { "n", 228556 },	-- Agitated Kaja'crawler
					}),
				},
			}),
			q(84439, {	-- Kaja'Conclusions
				sourceQuests = {
					84304,	-- A Gem-Splitting Headache
					84303,	-- Experimental Application
				},
				provider = { "n", 228566 },	-- Jazz Mokkitz
				coord = { 19.8, 56.4, ZULDAZAR },
				qi = 228215,	-- Jazz's Report (PQI!)
			}),
		}),
		header(HEADERS.AchCriteria, 40894.13, {	-- Sanity's Rest
			q(86271, {	-- Sanity's Rest
				sourceQuests = { 83139 },	-- Mixed Messages
				provider = { "n", 233420 },	-- Benny Gooserocket
				coord = { 68.4, 96.5, THE_RINGING_DEEPS },
			}),
			q(86272, {	-- Counteracting the Black Blood
				sourceQuests = { 86271 },	-- Sanity's Rest
				provider = { "n", 234293 },	-- Stitchoaf
				coord = { 67.4, 96.9, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/3 Ingredients added
						providers = {
							{ "o", 504669 },	-- Mouthwash Bottle
							{ "o", 504670 },	-- Leftover Food
						},
						coords = {
							{ 67.5, 96.7, THE_RINGING_DEEPS },
							{ 67.4, 96.8, THE_RINGING_DEEPS },
						},
						_nocoordshift = true,
					}),
					objective(2, {	-- 0/1 "Cure" picked up
						provider = { "o", 504666 },	-- Cauldron
						coord = { 67.5, 96.8, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(86273, {	-- Visit to the Shop
				sourceQuests = { 86272 },	-- Counteracting the Black Blood
				provider = { "n", 234293 },	-- Stitchoaf
				coord = { 67.5, 96.9, THE_RINGING_DEEPS },
			}),
			q(86274, {	-- Automation Solution
				sourceQuests = { 86273 },	-- Visit to the Shop
				provider = { "n", 234294 },	-- Trixxie Boltcrank
				coord = { 67.3, 98.2, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/10 Metal Scrap
						providers = {
							{ "i", 233015 },	-- Metal Scrap
							{ "o", 500640 },	-- Metal Scrap
						},
					}),
				},
			}),
			q(86275, {	-- Bug Exterminator Needed
				sourceQuests = { 86273 },	-- Visit to the Shop
				provider = { "n", 234294 },	-- Trixxie Boltcrank
				coord = { 67.3, 98.2, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/20 Bloodfeaster slain
						provider = { "n", 234315 },	-- Bloodfeaster
						coord = { 67.0, 96.8, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
				},
			}),
			q(86575, {	-- Rocket Roll
				sourceQuests = {
					86274,	-- Automation Solution
					86275,	-- Bug Exterminator Needed
				},
				provider = { "n", 234294 },	-- Trixxie Boltcrank
				coord = { 67.3, 98.1, THE_RINGING_DEEPS },
			}),
			q(86276, {	-- Out in the Fields
				sourceQuests = { 86575 },	-- Rocket Roll
				provider = { "n", 233420 },	-- Benny Gooserocket
				coord = { 68.4, 96.5, THE_RINGING_DEEPS },
			}),
			q(86697, {	-- The Cleanup Crew
				sourceQuests = { 86575 },	-- Rocket Roll
				provider = { "n", 233420 },	-- Benny Gooserocket
				coord = { 68.4, 96.5, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/100% Enemies killed in the Writhing Fields
						providers = {
							{ "n", 230930 },	-- Engorged Bloodtick
							{ "n", 232594 },	-- Bloated Abscess
							{ "n", 233937 },	-- Guttergorger
							{ "n", 228300 },	-- Enveloping Bloodeater
							{ "n", 234382 },	-- Maddened Eyestalk
						},
					}),
				},
			}),
			q(86277, {	-- "Worm" Food No More
				sourceQuests = { 86575 },	-- Rocket Roll
				provider = { "n", 233420 },	-- Benny Gooserocket
				coord = { 68.4, 96.5, THE_RINGING_DEEPS },
				groups = {
					objective(1, {	-- 0/1 Maddened Eyestalk slain
						provider = { "n", 234382 },	-- Maddened Eyestalk
						coord = { 71.4, 95.2, THE_RINGING_DEEPS },
						_nocoordshift = true,
					}),
					i(235621),	-- Bug Exterminator's Belt
					i(235619),	-- Bug Exterminator's Gloves
					i(235620),	-- Bug Exterminator's Pants
					i(235622),	-- Bug Exterminator's Shoulderguards
				},
			}),
		}),

		-- Misc TODO please sort this
		-- Open portal in/from Dornogal
		q(86535, {	-- Test Run
			sourceQuests = { 83151 },	-- Down Undermine (TODO: speculation)
			provider = { "n", 235402 },	-- Rustol
			coord = { 27.6, 54.2, UNDERMINE },
		}),
		-- New dungeon
		q(86728, {	-- Operation: Floodgate: Disposing of the Garbage
			-- sourceQuests = { 83151 },	-- Down Undermine
			provider = { "n", 231045 },	-- Paks Topskimmer
			coord = { 43.5, 51.7, UNDERMINE },
		}),
		-- DRIVE
		q(84352, {	-- No More Walkin' Here
			sourceQuests = { 83167 },	-- Eyes from Above (TODO: speculation)
			provider = { "n", 225531 },	-- Gas Grimeshank
			coord = { 42.6, 51.1, UNDERMINE },
			groups = {
				-- i(232523),	-- G-99 Breakneck (MOUNT!) // It is only spellID and not actually an item, does not go to mount journal
			},
		}),
		q(87581, {	-- No More Walkin' Here
			sourceQuests = { 83167 },	-- Eyes from Above
			provider = { "n", 238946 },	-- Gas Grimeshank
			coord = { 43.2, 59.4, UNDERMINE },
			groups = {
				-- i(232523),	-- G-99 Breakneck (MOUNT!) // It is only spellID and not actually an item, does not go to mount journal
			},
		}),
		q(86618, {	-- License Not Required
			sourceQuests = { 84352 },	-- No More Walkin' Here
			provider = { "n", 227210 },	-- Nanny Talullah
			coord = { 37.4, 48.8, UNDERMINE },
		}),
		-- C.H.E.T.T.
		q(87374, {	-- C.H.E.T.T.ing In
			sourceQuests = { 83151 },	-- Down Undermine (TODO: speculation)
			provider = { "n", 238029 },	-- C.H.E.T.T.
			coord = { 43.3, 50.5, UNDERMINE },
		}),
		-- Gorillon
		q(87406, {	-- Inoperative Gorillion / Inoperative Mega-Mecha Gorilla (post 11.2.0)
			qs = 236961,	-- Inoperative Gorillion / Inoperative Mega-Mecha Gorilla (post 11.2.0) (QS!)
			groups = {
				i(232843),	-- Gorillion / Mega-Mecha Gorilla (post 11.2.0) (PET!)
			},
		}),
		-- Darkfuse Unlock
		q(86961, {	-- Diversified Investments
			sourceQuest = 86204,	-- Liberation of Undermine: The House Loses
			provider = { "o", 509486 },	-- Overly-Sealed Letter
			coord = { 43.3, 51.5, UNDERMINE },
		}),
		-- TODO: need to find a better place for it?
		-- Weekly Rep stuff
		q(85869, {	-- Many Jobs, Handle It!
			-- sourceQuests = { xx },	-- TODO: up for alts without doing any quest or intro / HQT faction unlock
			provider = { "n", 231409 },	-- Smaks Topskimmer
			coord = { 43.8, 50.8, UNDERMINE },
			isWeekly = true,
		}),
		-- Side Gig stuff (weekly for new area in Ringing Deeps/Kaja-Coast)
		-- doesn't required to sign up contract (choose faction)
		-- possible sourceQuest is some hqt for progressing campaign chapters at least once, not available immediately
		-- Kaja'coast unlocked after questID 83130
		q(85944, {	-- Side Gig: Blood Type
			-- sourceQuests = { xx },	-- HQT: Undermine renown faction unlock
			provider = { "n", 231062 },	-- Torky Greasepalm
			coord = { 16.7, 52.2, UNDERMINE },
			isWeekly = true,
			groups = {
				objective(1, {	-- 0/8 Darkfuse Research Notes
					providers = {
						{ "i", 232863 },	-- Darkfuse Research Notes
						{ "o", 499928 },	-- Darkfuse Research Notes
					},
					coord = { 72.3, 90.3, THE_RINGING_DEEPS },
					crs = {
						234000,	-- Darkfuse Blood Researcher
						234001,	-- Darkfuse Blood Technician
					},
					_nocoordshift = true,
				}),
			},
		}),
		q(85945, {	-- Side Gig: Blood-B-Gone
			-- sourceQuests = { xx },	-- HQT: Undermine renown faction unlock
			provider = { "n", 231062 },	-- Torky Greasepalm
			coord = { 16.7, 52.2, UNDERMINE },
			isWeekly = true,
			groups = {
				objective(1, {	-- 0/8 Blood slimes cleaned
					provider = { "i", 232897 },	-- Blood-B-Gone
				}),
			},
		}),
		q(86178, {	-- Side Gig: Cleanin' the Coast
			-- sourceQuests = { xx },	-- HQT: Undermine renown faction unlock
			provider = { "n", 231065 },	-- Freddi Powergrind
			coord = { 19.7, 53.0, UNDERMINE },
			isWeekly = true,
			groups = {
				objective(1, {	-- 0/10 Kaja'mental slain
					providers = {
						{ "n", 228556 },	-- Agitated Kaja'crawler
						{ "n", 228558 },	-- Agitated Kaja'mental
					},
				}),
			},
		}),
		q(85913, {	-- Side Gig: Cleanup Detail
			-- sourceQuests = { xx },	-- HQT: Undermine renown faction unlock
			provider = { "n", 231063 },	-- Solden Blitzfuse
			coord = { 16.7, 52.3, UNDERMINE },
			isWeekly = true,
			groups = {
				objective(1, {	-- 0/100% Kill blood monstrosities
					providers = {
						{ "n", 228300 },	-- Enveloping Bloodeater
						{ "n", 230930 },	-- Engorged Bloodtick
						{ "n", 232594 },	-- Bloated Abscess
					},
					coords = {
						{ 70.4, 93.0, THE_RINGING_DEEPS },
						{ 69.4, 93.6, THE_RINGING_DEEPS },
						{ 68.4, 91.2, THE_RINGING_DEEPS },
					},
					_nocoordshift = true,
				}),
			},
		}),
		q(85914, {	-- Side Gig: Coolant Matters
			-- sourceQuests = { xx },	-- HQT: Undermine renown faction unlock
			provider = { "n", 231063 },	-- Solden Blitzfuse
			coord = { 16.7, 52.3, UNDERMINE },
			isWeekly = true,
			groups = {
				objective(1, {	-- 0/1 Ride Pamsy's Rocketboard
					provider = { "n", 228750 },	-- Pamsy's Rocketboard
				}),
			},
		}),
		q(85553, {	-- Side Gig: Feeling Crabby
			-- sourceQuests = { xx },	-- HQT: Undermine renown faction unlock
			provider = { "n", 231064 },	-- Captain Crudeshank
			coord = { 19.8, 52.9, UNDERMINE },
			isWeekly = true,
			groups = {
				objective(1, {	-- 0/15 Powdery Crab Meat
					provider = { "i", 235339 },	-- Powdery Crab Meat
					crs = {
						229647,	-- Cranky Bombling
						229650,	-- Resourceful Bombshell
					},
				}),
			},
		}),
		q(86180, {	-- Side Gig: Infested Waters
			-- sourceQuests = { xx },	-- HQT: Undermine renown faction unlock
			provider = { "n", 231065 },	-- Freddi Powergrind
			coord = { 19.7, 53.0, UNDERMINE },
			isWeekly = true,
			groups = {
				objective(1, {	-- 0/1 Swallowed Kaja'mite
					provider = { "i", 236773 },	-- Swallowed Kaja'mite
					cr = 237934,	-- Kaja-Carrying Razormaw
				}),
			},
		}),
		q(85554, {	-- Side Gig: It's Always Sunny Side Up
			-- sourceQuests = { xx },	-- HQT: Undermine renown faction unlock
			provider = { "n", 231064 },	-- Captain Crudeshank
			coord = { 19.8, 52.9, UNDERMINE },
			isWeekly = true,
			groups = {
				objective(1, {	-- 0/8 Pterrordax Eggs "ethically" collected
					provider = { "o", 506721 },	-- Pterrordax Egg
				}),
				o(506696, {	-- Buried Treasure
					i(235346),	-- Shiny Treasure (QI!)
				}),
			},
		}),
		q(85960, {	-- Side Gig: Lost in the Sauce
			-- sourceQuests = { xx },	-- HQT: Undermine renown faction unlock
			provider = { "n", 231063 },	-- Solden Blitzfuse
			coord = { 16.7, 52.3, UNDERMINE },
			isWeekly = true,
			groups = {
				objective(1, {	-- 0/100% Obtain 25+ stacks of Unseeming Shift
					provider = { "n", 234079 },	-- Lost Goblin
					coord = { 69.4, 93.6, THE_RINGING_DEEPS },
					_nocoordshift = true,
				}),
			},
		}),
		q(86179, {	-- Side Gig: Lucky Break's Big Break
			-- sourceQuests = { xx },	-- HQT: Undermine renown faction unlock
			provider = { "n", 231065 },	-- Freddi Powergrind
			coord = { 19.7, 53.0, UNDERMINE },
			isWeekly = true,
			groups = {
				objective(1, {	-- 0/6 Support beams placed
					provider = { "o", 513694 },	-- Support Beam
				}),
			},
		}),
		q(86177, {	-- Side Gig: The Tides Provide
			-- sourceQuests = { xx },	-- HQT: Undermine renown faction unlock
			provider = { "n", 231064 },	-- Captain Crudeshank
			coord = { 19.8, 52.9, UNDERMINE },
			isWeekly = true,
			groups = {
				objective(1, {	-- 0/5 Shiny Treasure
					providers = {
						{ "i", 235346 },	-- Shiny Treasure
						{ "o", 506696 },	-- Buried Treasure
					},
				}),
			},
		}),
		q(85962, {	-- Side Gig: Unseemly Reagents
			-- sourceQuests = { xx },	-- HQT: Undermine renown faction unlock
			provider = { "n", 231062 },	-- Torky Greasepalm
			coord = { 16.7, 52.2, UNDERMINE },
			isWeekly = true,
			groups = {
				i(232907),	-- Unseemly Growth (QI!)
				o(500096),	-- Unseemly Growth
			},
		}),
		-- Delves
		q(87582, {	-- Delves: Site of Madness
			sourceQuests = { 83096 },	-- Welcome to Undermine
			provider = { "n", 231045 },	-- Paks Topskimmer
			coord = { 43.5, 51.6, UNDERMINE },
		}),
		q(87583, {	-- Delves: The Sluice Contains the Juice
			sourceQuests = { 83096 },	-- Welcome to Undermine
			provider = { "n", 231045 },	-- Paks Topskimmer
			coord = { 43.5, 51.6, UNDERMINE },
		}),
		-- Unsure
		q(87496, {	-- Benefit Packages
			sourceQuests = { 83096 },	-- Welcome to Undermine (TODO: it is up during this quest so should fire inaccurate?)
			provider = { "n", 231049 },	-- Kaydee Racketring
			coord = { 42.8, 52.2, UNDERMINE },
		}),
		-- pop after learning Handcrank/Steamboil or Handcrank AND Steamboil
		q(89250, {	-- Burning Rubber
			-- sourceQuests = { XXX },
			-- provider = { "i", xxx },	-- TODO: ???
		}),
	}),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.TWW, {
	m(KHAZ_ALGAR, {
		m(UNDERMINE, {
			timeline = { ADDED_11_1_0 },
			groups = {
				n(QUESTS, {
					-- During main story
					q(85463),	-- [DNT] The Cartels of Undermine Renown Unlock (spellID 1213980)
					-- Special Assignment Unlock trackers
					q(85489, {repeatable=true}),	-- Special Assignment: Capstone 1 - Unlock (for Special Assignment: Boom! Headshot! (questID 85487))
					q(85490, {repeatable=true}),	-- Special Assignment: Capstone 2 - Unlock (for Special Assignment: Security Detail (questID 85488))
					-- ??
					q(85813),	-- Pipe Valve @ 39.1, 59.1 (spellID 471248 - [DNT] Flag Tracking Quest - Flame Gasket Closed)
					q(86608),	-- pop after wq 85466 (Hob or Cold) - some kind of counter/tracker for something?
					-- When you pick up one of 4 cartel faction for a week
					q(84951),	-- Bilgewater Cartel Weekly Contract
					q(84954),	-- Blackwater Cartel Weekly Contract
					q(84952),	-- Steamwheedle Cartel Weekly Contract
					q(84953),	-- Venture Co. Weekly Contract
				}),
			},
		}),
	}),
}));
