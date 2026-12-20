-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

local CONDUIT_GROUP = {
	-- DK
	i(182113),	-- Fleeting Wind
	i(182133),	-- Insatiable Appetite
	-- DH
	i(182317),	-- Shattered Restoration
	i(182324),	-- Felfire Haste
	-- Druid
	i(183466),	-- Innate Resolve
	i(183467),	-- Tireless Pursuit
	-- Hunter
	i(182584),	-- Cheetah's Vigor
	i(182469),	-- Rejuvenating Wind
	-- Mage
	i(181707),	-- Diverted Energy
	i(181467),	-- Flow of Time
	-- Monk
	i(181512),	-- Dizzying Tumble
	i(181373),	-- Harm Denial
	-- Paladin
	i(182336),	-- Golden Path
	i(182448),	-- Light's Barding
	-- Priest
	i(181840),	-- Light's Inspiration
	i(181962),	-- Mental Recovery
	-- Rogue
	i(183500),	-- Fade to Nothing
	i(183496),	-- Nimble Fingers
	-- Shaman
	i(182106),	-- Refreshing Waters
	i(182108),	-- Thunderous Paws
	-- Warlock
	i(182460),	-- Accrued Vitality
	i(182466),	-- Shade of Terror
	-- Warrior
	i(181469),	-- Indelible Victory
	i(180847),	-- Inspiring Presence
};
local LFR_WEAPON_GROUP = {
	i(183893, {modID = 4, }),	-- Abominable Anima Spherule
	i(183892, {modID = 4, }),	-- Mystic Anima Spherule
	i(183891, {modID = 4, }),	-- Venerated Anima Spherule
	i(183890, {modID = 4, }),	-- Zenith Anima Spherule
	i(183888, {modID = 4, }),	-- Apogee Anima Bead
	i(183889, {modID = 4, }),	-- Thaumaturgic Anima Bead
};

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.SL, bubbleDown({ customCollect = "SL_COV_NEC" }, {
	n(NECROLORD, {
		n(QUESTS, {
			q(63212, {	-- Report to Mevix
				sourceQuests = {
					-- TODO: confirm
					57878,	-- Choosing Your Purpose [Story]
					62000,	-- Choosing Your Purpose [Skip]
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 159478 },	-- Tal-Inara
				coord = { 39.2, 69.7, ORIBOS },
				isBreadcrumb = true,
			}),
			q(58609, {	-- Taking The Seat
				sourceQuests = {
					57878,	-- Choosing Your Purpose [Story]
					62000,	-- Choosing Your Purpose [Skip]
					63212,	-- Report to Mevix [Skip]
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 171821 },	-- Baroness Draka
				coord = { 42.9, 74.1, ORIBOS },
			}),
			q(62835, {	-- A Call to Service
				sourceQuests = { 62834 },	-- Glorious Ambition
				provider = { "n", 175998 },	-- Elspeth Larink
				coord = { 46.7, 40.4, SEAT_OF_THE_PRIMUS },
			}),
			q(58472, {	-- A Farewell to Arms
				sourceQuests = { 58523 },	-- You're Dead To Me
				provider = { "n", 161694 },	-- The Accuser
				coord = { 73.8, 57.4, REVENDRETH },
				groups = {
					objective(1, {	-- 0/100% Death's End disrupted
						providers = {
							{ "n", 161294 },	-- Carved Sniffer <Retained Lookout's Pet>
							{ "n", 161178 },	-- Retained Trafficker
							{ "n", 161180 },	-- Maldraxxi Defector
							{ "n", 169876 },	-- Retained Lookout
							{ "n", 161179 },	-- Retained Supplier
							{ "n", 161246 },	-- Heftor
							{ "n", 161248 },	-- Big Shiny
							{ "n", 161257 },	-- Stacka
							{ "o", 339789 },	-- Necrotic Staff
							{ "n", 161275 },	-- Maldraxxi Anima Crystal
						},
					}),
				},
			}),
			q(62297, {	-- A Fatal Failure
				sourceQuests = { 61742 },	-- A Fitting Guise
				provider = { "n", 174020 },	-- Captain Prateq
				coord = { 70.4, 27.7, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/7 Fatal Coalescence slain
						provider = { "n", 172606 },	-- Fatal Coalescence
						coord = { 71.0, 27.4, MALDRAXXUS },
					}),
					i(183394, {	-- Discarded Grimoire (CI!)
						description = "This may drop for any character on your account once the toy 'Acolyte's Guise' has been learned by a Necrolord character.",
					}),
				},
			}),
			q(61742, {	-- A Fitting Guise
				sourceQuests = {
					62414,	-- Burying Suspicion
					61741,	-- Pilfered Power
					61740,	-- Playing Favorites
				},
				provider = { "n", 173422 },	-- Balmedar's Oculus
			}),
			q(61759, {	-- A Helpful Hand
				sourceQuests = { 61758 },	-- Improvised Implements
				coord = { 54.2, 67.9, 1652 },	-- Vault of Souls
				groups = {
					objective(2, {	-- 0/1 Open the cells
						provider = { "o", 357170 },	-- Lever
					}),
				},
			}),
			q(62833, {	-- A Hero of Great Renown
				sourceQuests = { 61359 },	-- Power of the Primus
				provider = { "n", 165182 },	-- Baroness Draka
				coord = { 49.7, 43.4, SEAT_OF_THE_PRIMUS },
				-- TODO: Draka offers an alternate 'skip' option with this quest... not sure what that triggers
			}),
			q(65157, {	-- A Hardened Bond
				sourceQuests = { 62848 },	-- Conduits, What Are They For?
				provider = { "n", 161905 },	-- Bonesmith Heirmir
				coord = { 42.8, 31.9, SEAT_OF_THE_PRIMUS },
				timeline = { ADDED_9_1_5 },
				groups = {
					follower(1262),	-- Bonesmith Heirmir
				},
			}),
			q(61388, {	-- A Journey Made Together
				sourceQuests = { 59597 },	-- Come On, We're Simpatico!
				provider = { "n", 161904 },	-- Plague Deviser Marileth
				coord = { 38.8, 32.4, SEAT_OF_THE_PRIMUS },
				groups = appendGroups(CONDUIT_GROUP, {
					i(181770),	-- Bone Marrow Hops
					i(182706),	-- Brooding Pool
					i(182292),	-- Brutal Grasp
					i(183472),	-- Evolved Swarm
					i(182961),	-- Fatal Decimation
					i(181981),	-- Festering Transfusion
					i(181553),	-- Gift of the Lich
					i(182339),	-- Necrotic Barrage
					i(182770),	-- Righteous Might
					i(183493),	-- Sudden Fractures
					i(182346),	-- Tumbling Waves
					i(182442),	-- Veteran's Repute
				}),
			}),
			q(58504, {	-- Accusatory Missive
				description = "Requires Renown 17.",
				sourceQuests = { 62161 },	-- Blood from a Bone
				provider = { "n", 161907 },	-- Baroness Draka
				coord = { 49.8, 50.6, SEAT_OF_THE_PRIMUS },
			}),
			q(59659, {	-- Aerial Absolution
				sourceQuests = { 59653 },	-- Don't Cross Courage
				provider = { "n", 165412 },	-- Xandria <Paragon of Courage>
				coord = { 36.0, 55.3, BASTION },
				groups = {
					objective(1, {	-- 0/1 Befouler Naux slain
						provider = { "n", 165636 },	-- Befouler Naux
						coord = { 33.2, 55.2, BASTION },
					}),
					objective(2, {	-- 0/1 Befouler Ahnqat slain
						provider = { "n", 165664 },	-- Befouler Ahnqat
						coord = { 32.6, 59.2, BASTION },
					}),
					objective(3, {	-- 0/1 Befouler Ghorout slain
						provider = { "n", 165665 },	-- Befouler Ghorout
						coord = { 31.8, 55.2, BASTION },
					}),
				},
			}),
			q(60114, {	-- Aerial Advantage
				sourceQuests = { 60050 },	-- Trouble on the Western Front
				provider = { "n", 167810 },	-- Emeni
				coord = { 28.1, 37.5, MALDRAXXUS },
				qi = 180899,	-- Riding Hook (PQI!)
				groups = {
					objective(1, {	-- 0/1 Battlesewn Roc hooked
						provider = { "n", 171782 },	-- Battlesewn Roc
						coord = { 28.0, 37.4, MALDRAXXUS },
					}),
					objective(2, {	-- 0/6 Battlesewn Roc slain
						provider = { "n", 171776 },	-- Battlesewn Roc
						coord = { 26.4, 34.2, MALDRAXXUS },
					}),
				},
			}),
			q(59709, {	-- Afterlife Goes On
				sourceQuests = { 59700 },	-- The Last Labor
				qgs = {
					165412,	-- Xandria <Paragon of Courage>
					165752,	-- Xandria <Paragon of Courage>
				},
				coord = { 29.7, 53.1, BASTION },
			}),
			q(59921, {	-- All I Ever Will Be
				sourceQuests = { 59748 },	-- No Peace In Death
				provider = { "n", 165794 },	-- Xandria <Paragon of Courage>
				coord = { 46.5, 63.0, BASTION },
				groups = {
					objective(4, {	-- 0/1 Alexandros's Burden slain
						provider = { "n", 166754 },	-- Alexandros's Burden
						coord = { 44.6, 64.4, BASTION },
					}),
				},
			}),
			q(57470, {	-- An Abominable Discovery
				sourceQuests = { 60067 },	-- Pursuit of Justice
				provider = { "n", 173308 },	-- Baroness Draka
				coord = { 31.0, 29.4, MALDRAXXUS },
			}),
			q(61412, {	-- An Early End
				sourceQuests = {
					61396,	-- Dark Developments
					60043,	-- Justice from Above
					59916,	-- The Butchers of Bastion
				},
				provider = { "n", 168743 },	-- Apolon
				coord = { 35.3, 25.9, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/6 Inert Butchers destroyed
						provider = { "n", 172218 },	-- Inert Butcher
						coord = { 35.8, 28.6, MALDRAXXUS },
					}),
				},
			}),
			q(62839, {	-- Anima is Strength
				sourceQuests = { 62835 },	-- A Call to Service
				provider = { "n", 158339 },	-- Sergeant Romark
				coord = { 47.7, 29.1, SEAT_OF_THE_PRIMUS },
			}),
			q(58820, {	-- Bindings of Fleshcrafting
				sourceQuests = {
					59722,	-- Grand Theft Necropolis
					61869,	-- Search the Place
				},
				provider = { "n", 161907 },	-- Baroness Draka
				coord = { 49.7, 50.7, SEAT_OF_THE_PRIMUS },
				groups = {
					objective(1, {	-- 0/1 Bindings returned to Primus statue
						provider = { "n", 173110 },	-- Bindings of Fleshcrafting
					}),
					i(182275),	-- Bladesworn Conjurer's Wristwraps
					i(182257),	-- Bladesworn Harbinger's Vambraces
					i(182284),	-- Bladesworn Tactician's Bracers
					i(182266),	-- Bladesworn Wraith's Armguards
				},
			}),
			q(61755, {	-- Blinding the Brokers
				sourceQuests = { 61753 },	-- Explosive Schemes
				provider = { "n", 173422 },	-- Balmedar's Oculus
				groups = {
					objective(1, {	-- 0/8 Broker witnesses slain
						providers = {
							{ "n", 173652 },	-- Broker Tradesman <Cartel Ba>
							{ "n", 173669 },	-- Caravan Guard <Cartel Ba>
						},
						coord = { 58.2, 30.8, MALDRAXXUS },
					}),
				},
			}),
			q(62161, {	-- Blood from a Bone
				sourceQuests = { 57636 },	-- Pride of Place
				provider = { "n", 161907 },	-- Baroness Draka
				coord = { 49.8, 50.6, SEAT_OF_THE_PRIMUS },
			}),
			q(62845, {	-- Bringing It All Together
				sourceQuests = { 62844 },	-- Return to Draka
				provider = { "n", 161907 },	-- Baroness Draka
				coord = { 49.7, 50.1, SEAT_OF_THE_PRIMUS },
				groups = {
					i(182272),	-- Bladesworn Conjurer's Leggings
					i(182254),	-- Bladesworn Harbinger's Greaves
					i(182281),	-- Bladesworn Tactician's Chausses
					i(182263),	-- Bladesworn Wraith's Breeches
				},
			}),
			q(61180, {	-- Burn Before Reading
				sourceQuests = {
					61396,	-- Dark Developments
					60043,	-- Justice from Above
					59916,	-- The Butchers of Bastion
				},
				provider = { "n", 168744 },	-- Artemede
				coord = { 35.2, 26.9, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/6 Stitchflesh Design
						provider = { "i", 180845 },	-- Stitchflesh Design
						crs = {
							172210,	-- Madstitch Fleshcrafter
							172217,	-- Cankerous Hurler
							172221,	-- Wretched Assistant
						},
					}),
				},
			}),
			q(62414, {	-- Burying Suspicion
				sourceQuests = { 61739 },	-- The Wayward Baron
				provider = { "n", 173422 },	-- Balmedar's Oculus
				coord = { 59.3, 32.9, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/10 Lichsworn forces
						providers = {
							{ "n", 172557 },	-- Lichsworn Guardian
							{ "n", 172601 },	-- Necrotic Sorcerer
							{ "n", 173489 },	-- Stitched Abomination
							{ "n", 172596 },	-- Necrotic Acolyte
							{ "n", 172627 },	-- Animated Drudge
							{ "n", 174389 },	-- Lichsworn Failures
						},
					}),
				},
			}),
			q(61751, {	-- Cage Free Spores
				sourceQuests = { 61749 },	-- Necessary Ingredients
				provider = { "n", 173492 },	-- Jor'dan the Powerful
				coord = { 69.9, 32.7, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/6 Intact Spore Cluster
						provider = { "i", 182678 },	-- Intact Spore Cluster
						coord = { 70.6, 32.8, MALDRAXXUS },
						cr = 173582,	-- Escaped Blightray
					}),
				},
			}),
			q(61252, {	-- Call In a Favor
				sourceQuests = { 61230 },	-- Outside Influence
				provider = { "n", 174343 },	-- Khaliiq <Vashj's Devoted>
				coord = { 54.2, 16.2, MALDRAXXUS },
				groups = {
					i(181162),	-- Beacon Trigger (QI!)
				},
			}),
			q(58833, {	-- Calling in All Favors
				description = "Requires Renown 20.",
				sourceQuests = { 62391 },	-- Mobilize Maldraxxus
				provider = { "n", 161907 },	-- Baroness Draka
				coord = { 49.6, 50.6, SEAT_OF_THE_PRIMUS },
			}),
			q(61746, {	-- Cantrip Collections
				sourceQuests = { 61745 },	-- Mistress of Tomes
				provider = { "n", 172924 },	-- Baroness Ninadar
				coord = { 66.3, 26.3, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/6 Overdue Scroll
						providers = {
							{ "i", 182609 },	-- Overdue Scroll
							{ "o", 355040 },	-- Rune of Rituals
						},
						coord = { 63.8, 33.2, MALDRAXXUS },
						cr = 173503,	-- Studious Acolyte
					}),
				},
			}),
			q(62317, {	-- Casting Doubt
				sourceQuests = { 61748 },	-- The Hall of Tomes
				provider = { "o", 358319 },	-- Sorcerer's Note
				coord = { 46.5, 31.5, 1652 },	-- Vault of Souls
				groups = {
					objective(1, {	-- 0/1 Sorcerer Vutral slain
						provider = { "n", 174031 },	-- Sorcerer Vutral
					}),
					i(183397, {	-- Sorcerer's Blade (CI!)
						description = "This may drop for any character on your account once the toy 'Acolyte's Guise' has been learned by a Necrolord character.",
					}),
				},
			}),
			q(61757, {	-- Caught in the Act
				sourceQuests = { 61756 },	-- Designed to Fail
				provider = { "n", 172923 },	-- Kel'Thuzad
				coord = { 44.1, 26.9, 1652 },	-- Vault of Souls
				groups = {
					objective(1, {	-- 0/2 Burn the Spore Clusters
						provider = { "o", 357168 },	-- Ritual Burner
					}),
					objective(3, {	-- 0/4 Open the Anima Coffers
						provider = { "o", 357756 },	-- Anima Coffer
					}),
					objective(4, {	-- 0/1 Witness Kel'Thuzad's ritual
						provider = { "n", 172923 },	-- Kel'Thuzad
						coord = { 70.2, 26.6, MALDRAXXUS },
					}),
				},
			}),
			q(60044, {	-- Charging The Blade
				sourceQuests = { 60050 },	-- Trouble on the Western Front
				provider = { "n", 166211 },	-- Alexandros Mograine
				coord = { 28.8, 38.2, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/100% Runeblade charged
						providers = {
							{ "n", 166425 },	-- Empowered Warflesh
							{ "n", 167075 },	-- Battlesewn Flesh
							{ "n", 166427 },	-- Stitchyard Surgeon
							{ "n", 167306 },	-- Blight Artist Novikov
							{ "n", 167305 },	-- Filth Analyst Ludvig
							{ "n", 167304 },	-- Toxin Engineer Krax
							{ "n", 166719 },	-- Rancid Gutterfiend
							{ "n", 166676 },	-- Voracious Slopslurper
							{ "n", 166519 },	-- Scavenging Flayedwing
							{ "n", 166426 },	-- Stitchyard Apprentice
						},
					}),
				},
			}),
			q(59596, {	-- Collective Soul
				sourceQuests = { 62846 },	-- Sanctum Improvements
				altQuests = { 63003 },	-- Collective Soul
				provider = { "n", 161909 },	-- Arkadia Moa <Sanctum Upgrades>
				coord = { 52.4, 38.4, SEAT_OF_THE_PRIMUS },
			}),
			q(63003, {	-- Collective Soul
				sourceQuests = { 62846 },	-- Sanctum Improvements
				altQuests = { 59596 },	-- Collective Soul
				provider = { "n", 161907 },	-- Baroness Draka
				coord = { 49.7, 50.4, SEAT_OF_THE_PRIMUS },
			}),
			q(59597, {	-- Come On, We're Simpatico!
				sourceQuests = { 59596, 63003 },	-- Collective Soul
				provider = { "n", 161904 },	-- Plague Deviser Marileth
				coord = { 38.8, 32.4, SEAT_OF_THE_PRIMUS },
				groups = {
					follower(1261),	-- Plague Deviser Marileth
				},
			}),
			q(62848, {	-- Conduits, What Are They For?
				sourceQuests = { 61388 },	-- A Journey Made Together
				provider = { "n", 161904 },	-- Plague Deviser Marileth
				coord = { 38.8, 32.4, SEAT_OF_THE_PRIMUS },
			}),
			q(61551, {	-- Crush 'Em All
				sourceQuests = { 61548 },	-- Set Me Free
				provider = { "n", 172573 },	-- Khaliiq
				coord = { 28.5, 47.7, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/1 Enforcer Borgulla slain
						provider = { "n", 172800 },	-- Enforcer Borgulla
						coord = { 29.4, 44.8, MALDRAXXUS },
					}),
					i(182268),	-- Bladesworn Conjurer's Cowl
					i(182250),	-- Bladesworn Harbinger's Greathelm
					i(182277),	-- Bladesworn Tactician's Faceguard
					i(182259),	-- Bladesworn Wraith's Visage
				}
			}),
			q(60112, {	-- Cut to the Bone
				sourceQuests = { 61518 },	-- Follow Me
				provider = { "n", 172574 },	-- Navigator Xennir
				coord = { 31.8, 40.2, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/5 Ossein Workers eliminated
						providers = {
							{ "n", 160250 },	-- Relentless Hauler
							{ "n", 161928 },	-- Ossein Boneshaper
						},
						coords = {
							{ 28.0, 46.2, MALDRAXXUS },
							{ 31.2, 41.8, MALDRAXXUS },
						},
					}),
					objective(2, {	-- 0/10 Violent Animate slain
						provider = { "n", 157096 },	-- Violent Animate
						coord = { 26.0, 45.4, MALDRAXXUS },
					}),
				},
			}),
			q(61396, {	-- Dark Developments
				sourceQuests = { 59910 },	-- Fight and Flight
				providers = {
					{ "o", 357246 },	-- Tattered Scroll
					{ "o", 355825 },	-- Tattered Scroll
				},
				coord = { 33.5, 24.1, MALDRAXXUS },
				groups = { i(181285) },	-- Abhorrent Design (QI!)
			}),
			q(59645, {	-- Death Rains
				sourceQuests = { 59625 },	-- The Only Cure
				provider = { "n", 165591 },	-- Alexandros Mograine <The Ashbringer>
				coord = { 40.7, 55.3, BASTION },	-- if you haven't already picked up Peace by Piece / No Hesitation, No Surrender
				groups = {
					objective(1, {	-- 0/30 Maldraxxi renegades slain
						providers = {
							{ "n", 165506 },	-- Stitched Defender
							{ "n", 165634 },	-- Flayedwing Transporter
							{ "n", 165843 },	-- Shieldguard Okineda
							{ "n", 165503 },	-- Guarded Defiler
							{ "n", 165507 },	-- Bolstered Remnants
							{ "n", 165635 },	-- Skeletal Fleshclotter
							{ "n", 165504 },	-- Resilient Monstrosity
							{ "n", 165508 },	-- Maldraxxi Shieldguard
							{ "n", 165639 },	-- Osseous Fleshclotter
						},
					}),
				},
			}),
			q(60510, {	-- Descended
				sourceQuests = {
					61396,	-- Dark Developments
					60043,	-- Justice from Above
					59916,	-- The Butchers of Bastion
				},
				provider = { "n", 166333 },	-- Xandria
				coord = { 35.6, 26.5, MALDRAXXUS },
				_drop = { "g" },	-- make 4 items stop showing up that are not actually rewarded by this quest
				groups = {
					objective(1, {	-- 0/1 Woeblade slain
						provider = { "n", 168697 },	-- Woeblade <The Atrocity>
						coord = { 33.6, 31.0, MALDRAXXUS },
					}),
				},
			}),
			q(61756, {	-- Designed to Fail
				sourceQuests = {
					61754,	-- No Crate Unturned
					61755,	-- Blinding the Brokers
				},
				provider = { "n", 173172 },	-- Balmedar
				coord = { 66.2, 32.1, MALDRAXXUS },
				qi = 182779,	-- Bundle of "Modified" Reagents (PQI!)
			}),
			q(59922, {	-- Do Not Forget
				sourceQuests = { 59921 },	-- All I Ever Will Be
				provider = { "n", 165794 },	-- Xandria <Paragon of Courage>
				coord = { 46.5, 63.0, BASTION },
			}),
			q(59653, {	-- Don't Cross Courage
				sourceQuests = {
					59648,	-- Peace by Piece
					59650,	-- No Hesitation, No Surrender
					59645,	-- Death Rains
				},
				provider = { "n", 165412 },	-- Xandria <Paragon of Courage>
				coord = { 38.9, 55.2, BASTION },
			}),
			q(58599, {	-- Drive A Dredge Between Them
				sourceQuests = { 58523 },	-- You're Dead To Me
				provider = { "n", 161474 },	-- Baroness Draka
				groups = {
					objective(1, {	-- 0/1 Stacka slain
						provider = { "n", 161257 },	-- Stacka
						coord = { 80.2, 64.4, REVENDRETH },
					}),
					objective(2, {	-- 0/1 Big Shiny slain
						provider = { "n", 161248 },	-- Big Shiny
						coord = { 80.8, 57.8, REVENDRETH },
					}),
					objective(3, {	-- 0/1 Heftor slain
						provider = { "n", 161246 },	-- Heftor
						coord = { 77.0, 61.0, REVENDRETH },
					}),
					objective(4, {	-- 0/3 Dredgers Killed
						providers = {
							{ "n", 161246 },	-- Heftor
							{ "n", 161248 },	-- Big Shiny
							{ "n", 161257 },	-- Stacka
						},
						coords = {
							{ 77.0, 61.0, REVENDRETH },
							{ 80.8, 57.8, REVENDRETH },
							{ 80.2, 64.4, REVENDRETH },
						},
					}),
				},
			}),
			q(59555, {	-- Enemy at the Door
				description = "Requires Renown 5.",
				sourceQuests = { 62448 },	-- Securing the House
				provider = { "n", 161907 },	-- Baroness Draka
				coord = { 49.6, 50.7, SEAT_OF_THE_PRIMUS },
				groups = {
					objective(1, {	-- 0/1 Ride Ragewing
						provider = { "n", 165125 },	-- Ragewing
						coord = { 52.8, 67.6, MALDRAXXUS },
					}),
					objective(2, {	-- 0/60 Enemy forces slain
						providers = {
							{ "n", 165132 },	-- Steelspine Vanguard
							{ "n", 166107 },	-- Necromantic Scourer
							{ "n", 166108 },	-- Death Elemental
						},
					}),
					objective(3, {	-- 0/10 Siege Ballista destroyed
						provider = { "n", 165124 },	-- Siege Ballista
						coord = { 47.8, 66.1, MALDRAXXUS },
					}),
					i(182077),	-- War-Bred Tauralus (MOUNT!)
				},
			}),
			q(61747, {	-- Errant Enchantments
				sourceQuests = { 61745 },	-- Mistress of Tomes
				provider = { "n", 172924 },	-- Baroness Ninadar
				coord = { 66.3, 26.3, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/4 Errant Tome
						provider = { "i", 182615 },	-- Errant Tome
					}),
					objective(2, {	-- 0/6 Mischievous Quill
						provider = { "i", 182616 },	-- Mischievous Quill
					}),
					objective(3, {	-- 0/4 Errant Tome slain
						provider = { "n", 173563 },	-- Errant Tome
						coord = { 66.0, 26.2, MALDRAXXUS },
					}),
					objective(4, {	-- 0/6 Mischievous Quill slain
						provider = { "n", 173564 },	-- Mischievous Quill
						coord = { 64.8, 26.8, MALDRAXXUS },
					}),
				},
			}),
			q(61753, {	-- Explosive Schemes
				sourceQuests = { 61752 },	-- The Final Reagent
				provider = { "n", 173172 },	-- Balmedar
				coord = { 66.2, 32.1, MALDRAXXUS },
			}),
			q(61226, {	-- Extra Limbs
				sourceQuests = {
					59265,	-- Prying Eyes
					57649,	-- Whisper of Hope
				},
				provider = { "n", 158529 },	-- Whisperer Vyn
				coord = { 49.9, 17.8, MALDRAXXUS },
			}),
			q(58007, {	-- Eyes on the Problem
				sourceQuests = { 59555 },	-- Enemy at the Door
				provider = { "n", 161907 },	-- Baroness Draka
				coord = { 49.7, 50.6, SEAT_OF_THE_PRIMUS },
			}),
			q(62169, {	-- Eyes to the Sky
				description = "Requires Renown 8.",
				sourceQuests = { 57648, },	-- The Impossible Plan
				provider = { "n", 161907 },	-- Baroness Draka
				coord = { 49.6, 50.4, SEAT_OF_THE_PRIMUS },
			}),
			q(59910, {	-- Fight and Flight
				sourceQuests = { 61145 },	-- Take The Fight To Them
				qgs = {
					161907,	-- Baroness Draka
					171483,	-- Baroness Draka
				},
				coord = { 36.3, 36.6, MALDRAXXUS },
			}),
			q(61518, {	-- Follow Me
				sourceQuests = { 61485 },	-- I'll Only Say This Once
				provider = { "n", 172574 },	-- Navigator Xennir
				coord = { 31.2, 49.4, MALDRAXXUS },
			}),
			q(57530, {	-- Gharmal's Tower
				sourceQuests = { 57470 },	-- An Abominable Discovery
				provider = { "n", 173194 },	-- Alexandros Mograine
				coord = { 27.5, 23.9, MALDRAXXUS },
			}),
			q(62834, {	-- Glorious Ambition
				sourceQuests = { 62833 },	-- A Hero of Great Renown
				provider = { "n", 175998 },	-- Elspeth Larink
				coord = { 46.7, 40.4, SEAT_OF_THE_PRIMUS },
			}),
			q(59722, {	-- Grand Theft Necropolis
				sourceQuests = { 61594 },	-- This Way Out
				provider = { "n", 164679 },	-- Whisperer Vyn
				-- coordinates vary because it's on a moving ship/necropolis
			}),
			q(61567, {	-- Grave Intent
				sourceQuests = { 60050 },	-- Trouble on the Western Front
				provider = { "n", 167173 },	-- Baroness Vashj
				coord = { 28.7, 37.6, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/1 Southwestern projector destroyed
						provider = { "o", 356598 },	-- Astral Projector
						coord = { 25.0, 37.4, MALDRAXXUS },
					}),
					objective(2, {	-- 0/1 Northwestern projector destroyed
						provider = { "o", 356887 },	-- Astral Projector
						coord = { 25.6, 33.0, MALDRAXXUS },
					}),
					objective(3, {	-- 0/1 Northeastern projector destroyed
						provider = { "o", 356888 },	-- Astral Projector
						coord = { 27.9, 33.1, MALDRAXXUS },
					}),
				},
			}),
			q(61750, {	-- Heart of the Forest
				sourceQuests = { 61749 },	-- Necessary Ingredients
				provider = { "n", 173492 },	-- Jor'dan the Powerful
				coord = { 69.9, 32.7, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/1 Veilwing's Heart
						provider = { "i", 182676 },	-- Veilwing's Heart
						coord = { 68.8, 23.0, MALDRAXXUS },
						cr = 173608,	-- Elusive Veilwing
					}),
				},
			}),
			q(62388, {	-- House of Rituals
				sourceQuests = { 58624 },	-- Pauldrons of Imperium
				provider = { "n", 161907 },	-- Baroness Draka
				coord = { 49.8, 50.6, SEAT_OF_THE_PRIMUS },
			}),
			q(61485, {	-- I'll Only Say This Once
				sourceQuests = { 57778 },	-- The Maldraxxian Job
				provider = { "n", 160518 },	-- Whisperer Vyn
				coord = { 50.7, 15.6, MALDRAXXUS },
			}),
			q(61758, {	-- Improvised Implements
				sourceQuests = { 61757 },	-- Caught in the Act
				coord = { 54.2, 67.9, 1652 },	-- Vault of Souls
				groups = {
					objective(1, {	-- 0/1 Find something to help you escape
						provider = { "o", 357834 },	-- Hand
					}),
				},
			}),
			q(62840, {	-- Into the Reservoir
				sourceQuests = { 62839 },	-- Anima is Strength
				provider = { "n", 161909 },	-- Arkadia Moa
				coord = { 52.4, 38.4, SEAT_OF_THE_PRIMUS },
			}),
			q(58608, {	-- It's Treason, Then
				sourceQuests = {
					58472,	-- A Farewell to Arms
					58599,	-- Drive A Dredge Between Them
				},
				provider = { "n", 161474 },	-- Baroness Draka
				groups = {
					objective(1, {	-- 0/1 Lady Ouix'Ara slain
						provider = { "n", 161770 },	-- Lady Ouix'Ara
						coord = { 78.8, 62.8, REVENDRETH },
					}),
					objective(2, {	-- 0/1 Pauldrons of Imperium
						providers = {
							{ "i", 182386 },	-- Pauldrons of Imperium
							{ "o", 357345 },	-- Empowered Chest
						},
						coord = { 78.0, 62.3, REVENDRETH },
					}),
				},
			}),
			q(60043, {	-- Justice from Above
				sourceQuests = { 59910 },	-- Fight and Flight
				provider = { "n", 166333 },	-- Xandria
				coord = { 35.6, 26.5, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/5 Maldracite Core destroyed
						provider = { "o", 350922 },	-- Maldracite Core
						coord = { 34.5, 23.9, MALDRAXXUS },
					}),
				},
			}),
			q(61569, {	-- Keys to the Ruin
				sourceQuests = { 61551 },	-- Crush 'Em All
				provider = { "n", 172805 },	-- Whisperer Vyn
				coord = { 30.2, 43.6, MALDRAXXUS },
				groups = {
					objective(3, {	-- 0/1 Vo'treus the Keyguard slain
						provider = { "n", 172873 },	-- Vo'treus the Keyguard
						coord = { 29.6, 44.4, MALDRAXXUS },
					}),
				},
			}),
			q(61586, {	-- Machinations of War
				sourceQuests = { 59894 },	-- The Golden Dawn
				provider = { "n", 166535 },	-- Baroness Draka
				coord = { 50.4, 70.6, MALDRAXXUS },
			}),
			q(62308, {	-- Mantle of Mastery
				sourceQuests = {
					61755,	-- Blinding the Brokers
					61754,	-- No Crate Unturned
				},
				provider = { "n", 172813 },	-- Ton'hamil
				coord = { 67.9, 30.6, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/1 Carcaeus slain
						provider = { "n", 174127 },	-- Carcaeus
						coord = { 68.2, 29.8, MALDRAXXUS },
					}),
					i(183399, {	-- Ritualist's Mantle (CI!)
						description = "This may drop for any character on your account once the toy 'Acolyte's Guise' has been learned by a Necrolord character.",
					}),
				},
			}),
			q(61745, {	-- Mistress of Tomes
				sourceQuests = { 61744 },	-- The Baron's Plan
				provider = { "n", 172923 },	-- Kel'Thuzad
				coord = { 44.0, 27.3, 1652 },	-- Vault of Souls
			}),
			q(62391, {	-- Mobilize Maldraxxus
				sourceQuests = { 61761 },	-- The Better Part of Valor
				provider = { "n", 161907 },	-- Baroness Draka
				coord = { 49.6, 50.6, SEAT_OF_THE_PRIMUS },
			}),
			q(61749, {	-- Necessary Ingredients
				sourceQuests = { 61748 },	-- The Hall of Tomes
				provider = { "n", 172923 },	-- Kel'Thuzad
				coord = { 44.3, 28.3, 1652 },	-- Vault of Souls
			}),
			q(63343, {	-- Necrolord Tactician
				description = "Requires Renown 22.",
				provider = { "n", 175998 },	-- Elspeth Larink
				coord = { 46.5, 40.2, SEAT_OF_THE_PRIMUS },
				timeline = { ADDED_9_0_2_LAUNCH, REMOVED_9_1_0 },
			}),
			q(64084, {	-- Necrolord Tactician
				description = "Requires Renown 59.",
				provider = { "n", 175998 },	-- Elspeth Larink
				coord = { 46.5, 40.2, SEAT_OF_THE_PRIMUS },
			}),
			q(63342, {	-- Necrolord Veteran
				description = "Requires Renown 7.",
				provider = { "n", 175998 },	-- Elspeth Larink
				coord = { 46.5, 40.2, SEAT_OF_THE_PRIMUS },
				timeline = { ADDED_9_0_2_LAUNCH, REMOVED_9_1_0 },
			}),
			q(64324, {	-- Necrolord Veteran #2
				description = "Requires Renown 43.",
				provider = { "n", 175998 },	-- Elspeth Larink
				coord = { 46.5, 40.2, SEAT_OF_THE_PRIMUS },
			}),
			q(60110, {	-- Never Had a Friend Like Me
				sourceQuests = { 60049 },	-- At Your Service
				provider = { "n", 161906 },	-- Emeni <The Slaughter Daughter>
				coord = { 38.3, 36.7, SEAT_OF_THE_PRIMUS },
				groups = {
					follower(1263),	-- Emeni
				},
			}),
			q(61754, {	-- No Crate Unturned
				sourceQuests = { 61753 },	-- Explosive Schemes
				provider = { "n", 173422 },	-- Balmedar's Oculus
				_drop = { "g" },	-- make items stop showing up that are not actually rewarded by this quest
				groups = {
					objective(2, {	-- 0/8 Assorted Curios
						providers = {
							{ "i", 182734 },	-- Assorted Curios
							{ "o", 357633 },	-- Broker Shipment
						},
					}),
					objective(3, {	-- 0/1 Domination Blade
						providers = {
							{ "i", 182735 },	-- Domination Blade
							{ "o", 357633 },	-- Broker Shipment
						},
					}),
				},
			}),
			q(57644, {	-- No Friend Left Behind
				sourceQuests = { 61226 },	-- Extra Limbs
				provider = { "n", 158604 },	-- Navigator Xennir
				coord = { 52.0, 16.9, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/6 Venomous Solvent
						provider = { "i", 181237 },	-- Venomous Solvent
						crs = {
							159737,	-- Boneweave Ambusher
							159916,	-- Boneweave Rampager
							175532,	-- Boneweave Ambusher
						},
					}),
					objective(2, {	-- 0/1 Twigin rescued
						provider = { "n", 160571 },	-- Twigin
						coord = { 56.8, 20.0, MALDRAXXUS },
					}),
					objective(3, {	-- 0/1 Xennir's aid obtained
						provider = { "i", 183118 },	-- Venomous Solvent
					}),
				},
			}),
			q(59650, {	-- No Hesitation, No Surrender
				sourceQuests = { 59625 },	-- The Only Cure
				provider = { "n", 165412 },	-- Xandria <Paragon of Courage>
				coord = { 40.7, 55.0, BASTION },
				groups = {
					objective(2, {	-- 0/1 Examine the Bulwark
						provider = { "o", 348942 },	-- Necrotic Bulwark
						coord = { 39.7, 49.3, BASTION },
					}),
					objective(3, {	-- 0/1 Disable the Bulwark
						provider = { "n", 165843 },	-- Shieldguard Okineda
						coord = { 39.6, 49.6, BASTION },
					}),
				},
			}),
			q(59748, {	-- No Peace In Death
				sourceQuests = { 59709 },	-- Afterlife Goes On
				provider = { "n", 165795 },	-- Alexandros Mograine <The Ashbringer>
				coord = { 41.6, 55.1, BASTION },
			}),
			q(59609, {	-- No Rest For the Dead
				sourceQuests = { 62848 },	-- Conduits, What Are They For?
				provider = { "n", 161904 },	-- Plague Deviser Marileth
				coord = { 38.8, 32.4, SEAT_OF_THE_PRIMUS },
			}),
			q(61397, {	-- Opportunity Strikes
				sourceQuests = { 62840 },	-- Into the Reservoir
				provider = { "n", 161909 },	-- Arkadia Moa
				coord = { 52.4, 38.4, SEAT_OF_THE_PRIMUS },
			}),
			q(61230, {	-- Outside Influence
				sourceQuests = {
					59265,	-- Prying Eyes
					57649,	-- Whisper of Hope
				},
				provider = { "n", 171875 },	-- Khaliiq <Vashj's Devoted>
				coord = { 50.0, 17.9, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/1 Toc's Key
						provider = { "i", 173312 },	-- Toc's Key
						coord = { 48.6, 19.2, MALDRAXXUS },
						cr = 159636,	-- Toc the Incessant
					}),
					objective(2, {	-- 0/1 Loose Stitch's Key
						provider = { "i", 175796 },	-- Loose Stitch's Key
						cr = 160750,	-- Loose Stitch <Salvage Master>
					}),
				},
			}),
			q(58624, {	-- Pauldrons of Imperium
				sourceQuests = { 58608 },	-- It's Treason, Then
				provider = { "n", 161865 },	-- Baroness Draka
				coord = { 78.1, 62.2, REVENDRETH },
				groups = {
					objective(1, {	-- 0/1 Pauldrons of Imperium returned to Primus statue
						provider = { "n", 173513 },	-- Pauldrons of Imperium
					}),
					i(182273),	-- Bladesworn Conjurer's Mantle
					i(182255),	-- Bladesworn Harbinger's Pauldrons
					i(182282),	-- Bladesworn Tactician's Spaulders
					i(182264),	-- Bladesworn Wraith's Shoulders
				},
			}),
			q(59648, {	-- Peace by Piece
				sourceQuests = { 59625 },	-- The Only Cure
				provider = { "n", 165412 },	-- Xandria <Paragon of Courage>
				coord = { 40.7, 55.0, BASTION },
			}),
			q(61741, {	-- Pilfered Power
				sourceQuests = { 61739 },	-- The Wayward Baron
				provider = { "n", 173422 },	-- Balmedar's Oculus
				coord = { 59.3, 32.9, MALDRAXXUS },
			}),
			q(61740, {	-- Playing Favorites
				sourceQuests = { 61739 },	-- The Wayward Baron
				provider = { "n", 173422 },	-- Balmedar's Oculus
				coord = { 59.3, 32.9, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/1 Acolyte Nelesis slain
						provider = { "n", 173433 },	-- Acolyte Nelesis
						coord = { 63.2, 27.4, MALDRAXXUS },
					}),
				},
			}),
			q(61246, {	-- Power of the Chosen
				sourceQuests = {
					60114,	-- Aerial Advantage
					60044,	-- Charging The Blade
					61567,	-- Grave Intent
				},
				provider = { "n", 166211 },	-- Alexandros Mograine
				coord = { 28.8, 38.2, MALDRAXXUS },
				_drop = { "g" },	-- make 4 items stop showing up that are not actually rewarded by this quest
				groups = {
					objective(2, {	-- 0/4 Bilebloat Juggernaut destroyed
						providers = {
							{ "n", 171922 },	-- Bilebloat Juggernaut
							{ "n", 173089 },	-- Bilebloat Juggernaut
							{ "n", 173090 },	-- Bilebloat Juggernaut
							{ "n", 173091 },	-- Bilebloat Juggernaut
						},
						coords = {
							{ 26.6, 36.8, MALDRAXXUS },
							{ 26.6, 32.8, MALDRAXXUS },
							{ 25.4, 35.0, MALDRAXXUS },
							{ 27.8, 34.8, MALDRAXXUS },
						},
					}),
				},
			}),
			q(61359, {	-- Power of the Primus
				sourceQuests = { 59556 },	-- Welcome To Our House
				provider = { "n", 165182 },	-- Baroness Draka
				coord = { 49.7, 43.4, SEAT_OF_THE_PRIMUS },
			}),
			q(57636, {	-- Pride of Place
				sourceQuests = { 57475 },	-- The Mantle Returned
				provider = { "n", 161907 },	-- Baroness Draka
				coord = { 49.8, 50.6, SEAT_OF_THE_PRIMUS },
				groups = {
					objective(1, {	-- 0/1 Mantle returned to Primus Statue
						provider = { "n", 173584 },	-- Mantle of Eternal Victory
					}),
					i(182276),	-- Bladesworn Conjurer's Cape
					i(182258),	-- Bladesworn Harbinger's Greatcloak
					i(182285),	-- Bladesworn Tactician's Drape
					i(182267),	-- Bladesworn Wraith's Cloak
				},
			}),
			q(57473, {	-- Prized Possession
				sourceQuests = { 57530 },	-- Gharmal's Tower
				provider = { "n", 173194 },	-- Alexandros Mograine
				coord = { 27.3, 23.8, MALDRAXXUS },
				groups= {
					i(182658),	-- Mantle of Eternal Victory (QI!)
				},
				groups = {
					objective(1, {	-- 0/1 Mantle of Eternal Victory
						providers = {
							{ "i", 182658 },	-- Mantle of Eternal Victory
							{ "o", 357331 },	-- Chest
						},
						coord = { 27.4, 23.8, MALDRAXXUS },
						cr = 167437,	-- Margrave Gharmal
					}),
				},
			}),
			q(59265, {	-- Prying Eyes
				sourceQuests = { 58007 },	-- Eyes on the Problem
				provider = { "n", 164619 },	-- Baroness Vashj
				coord = { 50.8, 24.4, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/20 Betrayer's Eye
						provider = { "i", 175795 },	-- Betrayer's Eye
						crs = {
							158977,	-- Bonefused Pillager
							159105,	-- Collector Kash
							159636,	-- Toc the Incessant
							160059,	-- Taskmaster Xox <Master Taskmaster>
							160204,	-- Taskmaster Bloata
							160226,	-- Taskmaster Mortis
							160230,	-- Taskmaster Joyless
							164798,	-- Bonefused Hauler
							173996,	-- Bonefused Rampager
						},
					}),
				},
			}),
			q(60067, {	-- Pursuit of Justice
				sourceQuests = { 60098 },	-- The End is Now
				provider = { "n", 172002 },	-- Xandria
				coord = { 31.8, 30.3, MALDRAXXUS },
				groups = {
					objective(2, {	-- 0/1 Margrave Gharmal slain
						provider = { "n", 167437 },	-- Margrave Gharmal
						coord = { 30.8, 28.8, MALDRAXXUS },
					}),
				},
			}),
			q(61335, {	-- Rage Against the Cage
				sourceQuests = { 61227 },	-- The Other Foot
				provider = { "n", 159814 },	-- Ansid the Mechanic
				coord = { 48.6, 18.5, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/1 Toc's Key
						provider = { "i", 173312 },	-- Toc's Key
						coord = { 48.6, 19.2, MALDRAXXUS },
						cr = 159636,	-- Toc the Incessant
					}),
					objective(2, {	-- 0/1 Ansid released
						provider = { "o", 338640 },	-- Prisoner Cage
						coord = { 48.6, 18.7, MALDRAXXUS },
					}),
				},
			}),
			q(62320, {	-- Regalia de Rigueur
				sourceQuests = { 61749 },	-- Necessary Ingredients
				provider = { "n", 174120 },	-- Moret the Vogue
				coord = { 71.7, 32.9, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/10 Amethystine Powder
						providers = {
							{ "i", 183400 },	-- Amethystine Powder
							{ "o", 358326 },	-- Amethystine Powder
						},
					}),
					i(183401, {	-- Amethystine Dye (CI!)
						description = "This may drop for any character on your account once the toy 'Acolyte's Guise' has been learned by a Necrolord character.",
					}),
				},
			}),
			q(61983, {	-- Replenish the Reservoir
				sourceQuests = { 59609 },	-- No Rest For the Dead
				provider = { "n", 161909 },	-- Arkadia Moa <Sanctum Upgrades>
				coord = { 52.4, 38.4, SEAT_OF_THE_PRIMUS },
				isWeekly = true,
			}),
			q(62844, {	-- Return to Draka
				sourceQuests = { 62837 },	-- Hopeful News
				provider = { "n", 164079 },	-- Highlord Bolvar Fordragon
				coord = { 40.0, 68.4, ORIBOS },
				isBreadcrumb = true,
			}),
			q(62846, {	-- Sanctum Improvements
				sourceQuests = { 62845 },	-- Bringing It All Together
				provider = { "n", 161909 },	-- Arkadia Moa <Sanctum Upgrades>
				coord = { 52.4, 38.4, SEAT_OF_THE_PRIMUS },
			}),
			q(61869, {	-- Search the Place
				sourceQuests = { 61594 },	-- This Way Out
				provider = { "n", 164679 },	-- Whisperer Vyn
				-- coordinates vary because it's on a moving ship/necropolis
				groups = {
					objective(1, {	-- 0/1 Bindings of Fleshcrafting
						providers = {
							{ "i", 182249 },	-- Bindings of Fleshcrafting
							{ "o", 357094 },	-- Foreman's Chest
						},
					}),
				},
			}),
			q(62448, {	-- Securing the House
				sourceQuests = { 60272 },	-- The Weak Link
				provider = { "n", 161907 },	-- Baroness Draka
				coord = { 49.7, 50.6, SEAT_OF_THE_PRIMUS },
			}),
			q(61323, {	-- See What You've Done
				sourceQuests = {
					61335,	-- Rage Against the Cage
					57644,	-- No Friend Left Behind
					61252,	-- Call In a Favor
				},
				provider = { "n", 158529 },	-- Whisperer Vyn
				coord = { 49.9, 17.8, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/1 Gorgantus the Gutter slain
						provider = { "n", 171814 },	-- Gorgantus the Gutter
						coord = { 50.4, 15.8, MALDRAXXUS },
					}),
					objective(2, {	-- 0/1 Beacon Trigger
						provider = { "i", 181162 },	-- Beacon Trigger
					}),
					i(182265),	-- Bladesworn Wraith's Belt
					i(182274),	-- Bladesworn Conjurer's Cinch
					i(182283),	-- Bladesworn Tactician's Girdle
					i(182256),	-- Bladesworn Harbinger's Warbelt
				},
			}),
			q(61548, {	-- Set Me Free
				sourceQuests = { 60112 },	-- Cut to the Bone
				provider = { "n", 172573 },	-- Khaliiq
				coord = { 27.2, 45.2, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/1 Ossein Key
						provider = { "i", 181785 },	-- Ossein Key
						coord = { 27.4, 47.8, MALDRAXXUS },
						cr = 160264,	-- Ossein Strongarm
					}),
				},
			}),
			q(65165, {	-- Soul Support
				sourceQuests = { 62848 },	-- Conduits, What Are They For?
				provider = { "n", 183248 },	-- Construct Attendant
				coord = { 37.9, 36.2, SEAT_OF_THE_PRIMUS },
				timeline = { ADDED_9_1_5 },
				groups = {
					follower(1263),	-- Emeni
				},
			}),
			q(62406, {	-- Staff of the Primus
				sourceQuests = { 59020 },	-- The Third Fall of Kel'Thuzad
				provider = { "n", 161907 },	-- Baroness Draka
				coord = { 49.6, 50.6, SEAT_OF_THE_PRIMUS },
				groups = LFR_WEAPON_GROUP,
				groups = {
					objective(1, {	-- 0/1 Staff returned to Primus statue
						provider = { "n", 173624 },	-- Staff of the Primus
					}),
				},
			}),
			q(59678, {	-- Sustain, In Vain
				sourceQuests = { 59653 },	-- Don't Cross Courage
				provider = { "n", 165591 },	-- Alexandros Mograine <The Ashbringer>
				groups = {
					objective(1, {	-- 0/6 Necrotic Portal disabled
						provider = { "o", 349090 },	-- Necrotic Portal
						coord = { 34.1, 54.4, BASTION },
					}),
				},
			}),
			q(61145, {	-- Take The Fight To Them
				sourceQuests = { 61586 },	-- Machinations of War
				provider = { "n", 161907 },	-- Baroness Draka
				coord = { 49.7, 50.7, SEAT_OF_THE_PRIMUS },
			}),
			q(61744, {	-- The Baron's Plan
				sourceQuests = { 61743 },	-- The Pupil Returns
				provider = { "n", 172923 },	-- Kel'Thuzad
				coord = { 50.0, 52.0, 1652 },	-- Vault of Souls
				groups = {
					objective(1, {	-- 0/1 Walk with Kel'Thuzad
						provider = { "n", 172923 },	-- Kel'Thuzad
						coord = { 70.2, 26.6, MALDRAXXUS },
					}),
				},
			}),
			q(61761, {	-- The Better Part of Valor
				sourceQuests = { 61760 },	-- The Traitor Unmasked
				provider = { "n", 173831 },	-- Balmedar
				coord = { 69.9, 27.0, MALDRAXXUS },
				groups = {
					i(183847),	-- Acolyte's Guise (TOY!)
				},
			}),
			q(59916, {	-- The Butchers of Bastion
				sourceQuests = { 59910 },	-- Fight and Flight
				provider = { "n", 168743 },	-- Apolon
				coord = { 35.3, 26.0, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/10 House of Constructs forces slain
						providers = {
							{ "n", 166470 },	-- Animated Scraps
							{ "n", 166477 },	-- Repurposed Parts
							{ "n", 166503 },	-- Abhorrent Butcher
							{ "n", 172199 },	-- Maniacal Infuser
						},
						coords = {
							{ 32.8, 24.0, MALDRAXXUS },
							{ 34.0, 25.8, MALDRAXXUS },
						},
					}),
				},
			}),
			q(60098, {	-- The End is Now
				sourceQuests = { 61246 },	-- Power of the Chosen
				provider = { "n", 166211 },	-- Alexandros Mograine
				coord = { 28.8, 38.2, MALDRAXXUS },
			}),
			q(61752, {	-- The Final Reagent
				sourceQuests = {
					61751,	-- Cage Free Spores
					61750,	-- Heart of the Forest
				},
				provider = { "n", 173492 },	-- Jor'dan the Powerful
				coord = { 69.9, 32.7, MALDRAXXUS },
				qi = 182679,	-- Bundle of Reagents (PQI!)
				groups = {
					i(182270),	-- Bladesworn Conjurer's Slippers
					i(182252),	-- Bladesworn Harbinger's Stompers
					i(182279),	-- Bladesworn Tactician's Sabatons
					i(182261),	-- Bladesworn Wraith's Boots
				},
			}),
			q(59894, {	-- The Golden Dawn
				sourceQuests = { 59922 },	-- Do Not Forget
				provider = { "n", 161988 },	-- Alexandros Mograine
				coord = { 49.0, 51.6, SEAT_OF_THE_PRIMUS },
				groups = {
					i(181803),	-- Bladesworn Battle Standard
				},
			}),
			q(61748, {	-- The Hall of Tomes
				sourceQuests = {
					61746,	-- Cantrip Collections
					61747,	-- Errant Enchantments
				},
				provider = { "n", 172924 },	-- Baroness Ninadar
				coord = { 66.3, 26.3, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/1 Winged Arcanum
						providers = {
							{ "i", 182642 },	-- Winged Arcanum
							{ "o", 357566 },	-- Winged Arcanum
						},
						coord = { 68.0, 23.5, MALDRAXXUS },
					}),
					objective(2, {	-- 0/1 Paths of the First Ones
						providers = {
							{ "i", 182643 },	-- Paths of the First Ones
							{ "o", 357567 },	-- Paths of the First Ones
						},
						coord = { 68.2, 23.3, MALDRAXXUS },
					}),
					objective(3, {	-- 0/1 Greater Wards and Barriers, Volume IV
						providers = {
							{ "i", 182644 },	-- Greater Wards and Barriers, Volume IV
							{ "o", 357568 },	-- Greater Wards and Barriers, Volume IV
						},
						coord = { 67.9, 23.2, MALDRAXXUS },
					}),
					objective(4, {	-- 0/1 Binding of the Banished One
						providers = {
							{ "i", 182645 },	-- Binding of the Banished One
							{ "o", 357569 },	-- Binding of the Banished One
						},
						coord = { 68.1, 23.0, MALDRAXXUS },
					}),
				},
			}),
			q(63032, {	-- The Highlord Calls
				sourceQuests = { 59609 },	-- No Rest For the Dead
				provider = { "n", 161907 },	-- Baroness Draka
				coord = { 49.7, 50.6, SEAT_OF_THE_PRIMUS },
			}),
			q(57648, {	-- The Impossible Plan
				sourceQuests = { 61323 },	-- See What You've Done
				provider = { "n", 160518 },	-- Whisperer Vyn
				coord = { 50.7, 15.5, MALDRAXXUS },
			}),
			q(59700, {	-- The Last Labor
				sourceQuests = { 59698 },	-- Wipe the Slate Clean
				qgs = {
					165412,	-- Xandria <Paragon of Courage>
					165716,	-- Xandria <Paragon of Courage>
				},
				coord = { 30.0, 55.2, BASTION },
				groups = {
					objective(2, {	-- 0/1 Baroness Antolyte slain
						provider = { "n", 165675 },	-- Baroness Antolyte
						coord = { 29.4, 52.6, BASTION },
					}),
					i(182271),	-- Bladesworn Conjurer's Gloves
					i(182253),	-- Bladesworn Harbinger's Crushers
					i(182280),	-- Bladesworn Tactician's Gauntlets
					i(182262),	-- Bladesworn Wraith's Stranglers
				},
			}),
			q(57778, {	-- The Maldraxxian Job
				sourceQuests = { 62169, },	-- Eyes to the Sky
				provider = { "n", 161907 },	-- Baroness Draka
				coord = { 49.7, 50.6, SEAT_OF_THE_PRIMUS },
			}),
			q(57475, {	-- The Mantle Returned
				sourceQuests = { 57473 },	-- Prized Possession
				provider = { "n", 173194 },	-- Alexandros Mograine
				coord = { 27.3, 23.8, MALDRAXXUS },
			}),
			q(59625, {	-- The Only Cure
				description = "Requires Renown 11.",
				sourceQuests = { 58820 },	-- Bindings of Fleshcrafting
				provider = { "n", 161988 },	-- Alexandros Mograine
				coord = { 49.0, 51.6, SEAT_OF_THE_PRIMUS },
			}),
			q(61227, {	-- The Other Foot
				sourceQuests = {
					59265,	-- Prying Eyes
					57649,	-- Whisper of Hope
				},
				provider = { "n", 164646 },	-- Baroness Vashj
				coord = { 49.9, 17.8, MALDRAXXUS },
			}),
			q(61743, {	-- The Pupil Returns
				sourceQuests = { 61742 },	-- A Fitting Guise
				provider = { "n", 173172 },	-- Balmedar
				coord = { 66.2, 32.1, MALDRAXXUS },
			}),
			q(63624, {	-- The Roads We Walk
				sourceQuests = { 63623 },	-- Filling an Empty Throne
				provider = { "n", 177975 },	-- The Primus
				coord = { 49.7, 51.4, SEAT_OF_THE_PRIMUS },
				lockCriteria = { 1, "questID", 63659 },	-- Dreadlords!
				customCollect = "SL_COV_NEC",	-- Necrolord
				-- Not really a breadcrumb quest, but if you complete the chain NOT as Necrolord, you are unable to come back and do this quest
				groups = {
					objective(2, {	-- 0/1 Speak with Draka
						provider = { "n", 177976 },	-- Baroness Draka
						coord = { 49.8, 36.8, SEAT_OF_THE_PRIMUS },
					}),
					objective(3, {	-- 0/1 Speak with Vashj
						provider = { "n", 177934 },	-- Baroness Vashj
						coord = { 47.0, 42.0, SEAT_OF_THE_PRIMUS },
					}),
					objective(4, {	-- 0/1 Speak with Alexandros
						provider = { "n", 178035 },	-- Alexandros Mograine <The Ashbringer>
						coord = { 51.4, 41.0, SEAT_OF_THE_PRIMUS },
					}),
				},
			}),
			q(62843, {	-- The Soul Contact
				sourceQuests = { 61397 },	-- Opportunity Strikes
				provider = { "n", 167748 },	-- Osbourne Black <Soul Warden>
				coord = { 46.5, 42.2, SEAT_OF_THE_PRIMUS },
			}),
			q(59020, {	-- The Third Fall of Kel'Thuzad
				sourceQuests = { 58833 },	-- Calling in All Favors
				provider = { "n", 174179 },	-- Baroness Draka
				coord = { 62.2, 41.0, MALDRAXXUS },
				maps = { 1689 },	-- Maldraxxus (scenario version)
				groups = {
					i(181822),	-- Armored War-Bred Tauralus (MOUNT!)
				},
			}),
			q(61760, {	-- The Traitor Unmasked
				sourceQuests = { 61759 },	-- A Helpful Hand
				provider = { "n", 173172 },	-- Balmedar
				coord = { 52.5, 63.8, 1652 },	-- Vault of Souls
				groups = {
					objective(1, {	-- 0/1 Confront Kel'Thuzad
						provider = { "n", 172923 },	-- Kel'Thuzad
						coord = { 70.2, 26.6, MALDRAXXUS },
					}),
					objective(2, {	-- 0/1 Sapphiron slain
						provider = { "n", 173832 },	-- Sapphiron
						coord = { 69.8, 27.2, MALDRAXXUS },
					}),
					i(182269),	-- Bladesworn Conjurer's Tunic
					i(182251),	-- Bladesworn Harbinger's Chestguard
					i(182278),	-- Bladesworn Tactician's Hauberk
					i(182260),	-- Bladesworn Wraith's Jerkin
				},
			}),
			q(61739, {	-- The Wayward Baron
				description = "Requires Renown 20.",
				sourceQuests = { 62388 },	-- House of Rituals
				provider = { "n", 173172 },	-- Balmedar
				coord = { 49.7, 49.8, SEAT_OF_THE_PRIMUS },
				groups = {
					objective(1, {	-- 0/1 Locate Balmedar's Supplies
						provider = { "o", 357426 },	-- Balmedar's Supplies
						coord = { 59.4, 33.0, MALDRAXXUS },
					}),
				},
			}),
			q(61594, {	-- This Way Out
				sourceQuests = { 61569 },	-- Keys to the Ruin
				provider = { "n", 172573 },	-- Khaliiq
				coord = { 29.6, 44.0, MALDRAXXUS },
			}),
			q(60050, {	-- Trouble on the Western Front
				sourceQuests = {
					61412,	-- An Early End
					61180,	-- Burn Before Reading
					60510,	-- Descended
				},
				provider = { "n", 168860 },	-- Kynthia
				coord = { 35.4, 26.5, MALDRAXXUS },
			}),
			q(59556, {	-- Welcome To Our House
				sourceQuests = { 58609 },	-- Taking The Seat
				provider = { "n", 158453 },	-- Baroness Draka
				coord = { 49.5, 21.9, SEAT_OF_THE_PRIMUS },
			}),
			q(57649, {	-- Whisper of Hope
				sourceQuests = { 58007 },	-- Eyes on the Problem
				provider = { "n", 164619 },	-- Baroness Vashj
				coord = { 50.8, 24.4, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/5 Rally survivors with Mark of Vashj
						provider = { "i", 172371 },	-- Mark of Vashj
					}),
				},
			}),
			q(59698, {	-- Wipe the Slate Clean
				sourceQuests = {
					59659,	-- Aerial Absolution
					59678,	-- Sustain, In Vain
				},
				qgs = {
					165716,	-- Xandria <Paragon of Courage>
					165412,	-- Xandria <Paragon of Courage>
				},
				coord = { 30.0, 55.2, BASTION },
				groups = {
					objective(1, {	-- 0/100% Mete justice
						providers = {
							{ "n", 165693 },	-- Skeletal Fleshclotter
							{ "n", 165696 },	-- Guarded Defiler
							{ "n", 165698 },	-- Bolstered Remnants
							{ "n", 165695 },	-- Stitched Defender
							{ "n", 165697 },	-- Resilient Monstrosity
						},
					}),
				},
			}),
			q(58523, {	-- You're Dead To Me
				sourceQuests = { 58504 },	-- Accusatory Missive
				provider = { "n", 161461 },	-- The Accuser
				coord = { 72.0, 41.2, REVENDRETH },
			}),
			q(60111, {	-- Forging A Friendship
				sourceQuests = { 62406 },	-- Staff of the Primus
				provider = { "n", 161905 },	-- Bonesmith Heirmir
				coord = { 42.8, 32.2, SEAT_OF_THE_PRIMUS },
				groups = {
					follower(1262),	-- Bonesmith Heirmir
				},
			}),
			q(61333, {	-- Return Lost Souls (5 soul version)
				sourceQuests = { 59609 },	-- No Rest For the Dead
				provider = { "n", 167748 },	-- Osbourne Black <Soul Warden>
				coord = { 46.5, 42.2, SEAT_OF_THE_PRIMUS },
				timeline = { ADDED_9_0_2_LAUNCH, REMOVED_9_1_5 },
				isWeekly = true,
				groups = {
					objective(1, {	-- 0/5 Rescue Souls from the Maw
						providers = {
							{ "n", 174440 },	-- Astarii Starseeker
							{ "n", 174457 },	-- Denalan
							{ "n", 174466 },	-- Ilthalaine
							{ "n", 174474 },	-- Lost Soul
							{ "n", 174456 },	-- Jandria
							{ "n", 174465 },	-- Ferryn
							{ "n", 174469 },	-- Anaris Windwood
							{ "n", 174476 },	-- Lost Soul
						},
					}),
				},
			}),
			q(62864, {	-- Return Lost Souls (10 soul version)
				description = "Requires Renown 15.",
				-- sourceQuests = {  },	-- TODO
				provider = { "n", 167748 },	-- Osbourne Black <Soul Warden>
				coord = { 46.5, 42.2, SEAT_OF_THE_PRIMUS },
				timeline = { ADDED_9_0_2_LAUNCH, REMOVED_9_1_5 },
				isWeekly = true,
				groups = {
					objective(1, {	-- 0/10 Rescue Souls from the Maw
						providers = {
							{ "n", 174440 },	-- Astarii Starseeker
							{ "n", 174457 },	-- Denalan
							{ "n", 174466 },	-- Ilthalaine
							{ "n", 174474 },	-- Lost Soul
							{ "n", 174456 },	-- Jandria
							{ "n", 174465 },	-- Ferryn
							{ "n", 174469 },	-- Anaris Windwood
							{ "n", 174476 },	-- Lost Soul
						},
					}),
				},
			}),
			q(62865, {	-- Return Lost Souls (15 soul version)
				description = "Requires Renown 24.",
				-- sourceQuests = {  },	-- TODO
				provider = { "n", 167748 },	-- Osbourne Black <Soul Warden>
				coord = { 46.5, 42.2, SEAT_OF_THE_PRIMUS },
				timeline = { ADDED_9_0_2_LAUNCH, REMOVED_9_1_5 },
				isWeekly = true,
				groups = {
					objective(1, {	-- 0/15 Rescue Souls from the Maw
						providers = {
							{ "n", 174440 },	-- Astarii Starseeker
							{ "n", 174457 },	-- Denalan
							{ "n", 174466 },	-- Ilthalaine
							{ "n", 174474 },	-- Lost Soul
							{ "n", 174456 },	-- Jandria
							{ "n", 174465 },	-- Ferryn
							{ "n", 174469 },	-- Anaris Windwood
							{ "n", 174476 },	-- Lost Soul
						},
					}),
				},
			}),
			q(62866, {	-- Return Lost Souls (20 soul version)
				description = "Requires Renown 32.",
				sourceQuests = { 62846 },	-- Sanctum Improvements
				provider = { "n", 167748 },	-- Osbourne Black <Soul Warden>
				coord = { 46.5, 42.2, SEAT_OF_THE_PRIMUS },
				isWeekly = true,
				groups = {
					objective(1, {	-- 0/20 Rescue Souls from the Maw
						providers = {
							{ "n", 174440 },	-- Astarii Starseeker
							{ "n", 174457 },	-- Denalan
							{ "n", 174466 },	-- Ilthalaine
							{ "n", 174474 },	-- Lost Soul
							{ "n", 174456 },	-- Jandria
							{ "n", 174465 },	-- Ferryn
							{ "n", 174469 },	-- Anaris Windwood
							{ "n", 174476 },	-- Lost Soul
						},
					}),
				},
			}),
			q(65104, {	-- Return More Lost Souls
				sourceQuests = { 62866 },	-- Return Lost Souls
				provider = { "n", 167748 },	-- Osbourne Black <Soul Warden>
				coord = { 46.5, 42.2, SEAT_OF_THE_PRIMUS },
				repeatable = true,
				groups = {
					objective(1, {	-- 0/20 Rescue Souls from the Maw
						providers = {
							{ "n", 174440 },	-- Astarii Starseeker
							{ "n", 174457 },	-- Denalan
							{ "n", 174466 },	-- Ilthalaine
							{ "n", 174474 },	-- Lost Soul
							{ "n", 174456 },	-- Jandria
							{ "n", 174465 },	-- Ferryn
							{ "n", 174469 },	-- Anaris Windwood
							{ "n", 174476 },	-- Lost Soul
						},
					}),
				},
			}),
		}),
	}),
})));

for _,g in ipairs({CONDUIT_GROUP,LFR_WEAPON_GROUP}) do
	for	_,t in ipairs(g) do
		t.customCollect = nil;
	end
end

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.SL, {
	n(NECROLORD,  bubbleDown({ customCollect = "SL_COV_NEC" }, {
		n(QUESTS, {
			-- Campaign quests
			q(62982),	-- triggers when searching the storeroom on "Gharmal's Tower" (#57530)
			q(62983),	-- triggers when searching the alchemical laboratory on "Gharmal's Tower" (#57530)
			--
			q(57622),	-- Triggered when completing 58609 'Taking the Seat' on a Skip+Necrolord character
			q(62752),	-- Triggered when completion 59609 'No Rest For the Dead'
			-- q(57602),	-- triggered after summoning Atticus in Maldraxxus for quest Supply Chain
			q(57615),	-- triggered after summoning Atticus/Neena in Maldraxxus (spellID 353995 & 351967)
			q(58434),	-- triggered when summoning Chordy in Ardenweald for #61510, "A Bountiful Haul"
			q(60783),	-- triggered when turning in #60722, "Tower Power"/Completing Campaign: Promises of the Praetor
			q(61516),	-- When completing 'Things They Leave Behind' (61511) for the first time
			q(63453),	-- triggers when turning in "Return Lost Souls" (spellID 348838 & 348841 & 348844 & 348847)
			q(61591),	-- Triggered after completing Specter Of War: Visectus (60283) for the first time
			q(62929),	-- Triggered when freeing Neena from cage to make "Every Dog Has Its Day" (questID 59615) available (spellID 345404)
			q(62247),	-- Triggered when Toothpick dug up a "Burried Chest"
			q(62290),	-- Triggered when turning in 'Corpse Run' (61523)
			q(62215),	-- Triggered when turning in Training Program (62216)
			q(59266),	-- triggered when i picked up the last eye for "Prying Eyes"
			q(60166),	-- Triggered after raising portcullis to access Miru Soulblossom in Etheric Vault
			-- Unknown
			-- q(60773),	-- Renown 30/Channeling anima
			-- q(60873),	-- Flying around in necrolord base
		}),
	})),
}));
