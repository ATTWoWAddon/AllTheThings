-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local DROPS_FROM_SICKLETHORNS_WHILE_DOING_QUEST_WHO_ARE_DESCRIPTION = createLocalizationString({
	readable = "Drops from Sicklethorns while doing quest 'Who Are You Fooling?'",
	constant = "DROPS_FROM_SICKLETHORNS_WHILE_DOING_QUEST_WHO_ARE_DESCRIPTION",
	export = true,
	text = {
		en = "Drops from Sicklethorns while doing quest 'Who Are You Fooling?'",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在执行任务“你骗谁呢？”时由镰棘掉落。",
		-- TODO: tw = "",
	},
});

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

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.SL, bubbleDown({ customCollect = "SL_COV_KYR" }, {
	n(KYRIAN, {
		n(QUESTS, {
			q(63211, {	-- Report to Adrestes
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
			q(60491, {	-- Among the Kyrian
				sourceQuests = {
					57878,	-- Choosing Your Purpose [Story]
					62000,	-- Choosing Your Purpose [Skip]
					63211,	-- Report to Adrestes [Skip]
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 171787 },	-- Polemarch Adrestes
				coord = { 36.1, 64.1, ORIBOS },
				groups = {
					objective(2, {	-- 0/1 Pathscribe Roh-Avonavi slain
						provider = { "n", 162666 },	-- Pathscribe Roh-Avonavi <Flight Master>
					}),
				},
			}),
			q(58997, {	-- A Bittersweet Prize
				sourceQuests = { 58995 },	-- I Dreamed A Dream
				provider = { "n", 163328 },	-- Pelagos
				coord = { 45.2, 65.4, ARDENWEALD },
			}),
			q(62698, {	-- A Call to Service
				sourceQuests = { 62790 },	-- The Path Provides
				provider = { "n", 176100 },	-- Iona Skyblade
				coord = { 42.7, 69.8, ARCHONS_RISE },
			}),
			q(62795, {	-- A Conduit for Good
				sourceQuests = { 60504 },	-- Strengthen the Bond
				provider = { "n", 160212 },	-- Soulguide Daelia
				coord = { 59.5, 34.2, SANCTUM_OF_BINDING },
			}),
			q(58791, {	-- A Day in the Life
				sourceQuests = { 58790 },
				provider = { "n", 162558 },	-- Alithea
				coord = { 32.5, 39.7, REDRIDGE_MOUNTAINS },
				groups = {
					objective(1, {	-- 0/1 Ben Howell's life witnessed
						provider = { "n", 162591 },	-- Ben Howell
						coord = { 32.6, 39.8, REDRIDGE_MOUNTAINS },
					}),
				},
			}),
			q(61697, {	-- A New Age
				sourceQuests = { 61135 },	-- Heart of the Crest
				provider = { "n", 174177 },	-- Polemarch Adrestes
				coord = { 43.7, 66.6, ARCHONS_RISE },
				groups = {
					i(180766),	-- Eternal Phalynx of Courage (MOUNT!)
					i(180633),	-- Grubby (PET!)
					i(181295),	-- Selfless Wings of the Ascended
				},
			}),
			q(58178, {	-- A Partner for Eternity
				sourceQuests = { 58180 },	-- Phaestus, Genesis of Aeons
				provider = { "n", 160280 },	-- Mikanikos
				coord = { 50.1, 20.5, BASTION },
			}),
			q(61767, {	-- A Perilous Journey
				sourceQuests = { 61785 },	-- An Expected Visitor
				provider = { "n", 154627 },	-- Xandria
				coord = { 61.8, 37.5, ARCHONS_RISE },
			}),
			q(60492, {	-- A Proper Reception
				sourceQuests = { 60491 },	-- Among the Kyrian
				provider = { "n", 168742 },	-- Polemarch Adrestes
				coord = { 56.8, 31.4, BASTION },
				groups = {
					objective(1, {	-- 0/1 Speak with Polemarch Adrestes
						provider = { "n", 168742 },	-- Polemarch Adrestes
						coord = { 56.6, 31.4, BASTION },
					}),
				},
			}),
			q(57122, {	-- A Step Too Far
				sourceQuests = { 57121 },	-- The Power of the Maw
				provider = { "n", 170375 },	-- Kleia
				coord = { 33.8, 55.7, THE_MAW },
				groups = {
					objective(1, {	-- 0/5 Captured Forsworn freed
						provider = { "n", 170575 },	-- Captured Forsworn
						coord = { 30.2, 63.0, THE_MAW },
					}),
				},
			}),
			q(62555, {	-- A Touch of Humility
				sourceQuests = { 57125 },	-- Time to Reflect
				provider = { "n", 160037 },	-- Polemarch Adrestes
				coord = { 55.6, 42.0, ARCHONS_RISE },
			}),
			q(57905, {	-- A Unique Opportunity
				sourceQuests = { 62792 },	-- Into the Reservoir
				provider = { "n", 167745 },	-- Haephus
				coord = { 42.6, 53.1, ARCHONS_RISE },
			}),
			q(58566, {	-- Actions Speak Louder than Words
				sourceQuests = { 58565 },	-- Land of Light
				provider = { "n", 161553 },	-- Mindscorched Alwin
				coord = { 31.9, 47.5, REVENDRETH },
				groups = {
					objective(1, {	-- 0/1 Speak to Mindscorched Alwin
						provider = { "n", 161553 },	-- Mindscorched Alwin
						coord = { 40.0, 59.0, REVENDRETH },
					}),
					objective(2, {	-- 0/1 Mindscorched Alwin followed
						provider = { "n", 162113 },	-- Mindscorched Alwin
					}),
				},
			}),
			q(61778, {	-- Aerial Advantage
				sourceQuests = { 61776 },	-- Trouble on the Western Front
				provider = { "n", 167810 },	-- Emeni
				coord = { 28.5, 37.5, MALDRAXXUS },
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
			q(57114, {	-- Aerial Reconnaissance
				sourceQuests = { 57113 },	-- Lysonia's Trail
				provider = { "n", 156361 },	-- Kleia
				coord = { 61.8, 43.6, BASTION },
			}),
			q(61775, {	-- An Early End
				sourceQuests = {
					61770,	-- The Butchers of Bastion
					61771,	-- Justice from Above
					61772,	-- Dark Developments
				},
				provider = { "n", 168743 },	-- Apolon
				coord = { 35.3, 25.9, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/6 Inert Butchers destroyed
						provider = { "n", 173261 },	-- Inert Butcher
						coord = { 35.8, 28.6, MALDRAXXUS },
					}),
				},
			}),
			q(59919, {	-- An Earned Bond
				sourceQuests = { 58847 },	-- Kyrestia's Grace
				provider = { "n", 160037 },	-- Polemarch Adrestes
				coord = { 55.6, 42.0, ARCHONS_RISE },
				lockCriteria = { 1, "questID", 65147 },	-- No Ordinary Steward
				groups = {
					follower(1258),	-- Mikanikos
				},
			}),
			q(61785, {	-- An Expected Visitor
				description = [[~L.REQUIRES_RENOWN_ABAE6_DESCRIPTION]],
				sourceQuests = { 58181 },	-- Building the Base
				provider = { "n", 160037 },	-- Polemarch Adrestes
				coord = { 55.6, 42.2, ARCHONS_RISE },
			}),
			q(58795, {	-- Ascended
				sourceQuests = { 58793 },	-- Faith Through the Darkness
				provider = { "n", 160037 },	-- Polemarch Adrestes
				coord = { 47.8, 53.6, ARCHONS_RISE },
				groups = {
					objective(1, {	-- 0/1 Meet with Pelagos
						provider = { "n", 167716 },	-- Pelagos
						coord = { 45.6, 55.4, ARCHONS_RISE },
					}),
					objective(2, {	-- 0/1 Clora ushered
						provider = { "n", 162556 },	-- Clora
						coord = { 32.6, 21.2, BASTION },
					}),
					objective(4, {	-- 0/1 Forgelite Sophone ushered
						provider = { "n", 162557 },	-- Forgelite Sophone
						coord = { 32.6, 21.2, BASTION },
					}),
					objective(6, {	-- 0/1 Kleia ushered
						provider = { "n", 162542 },	-- Kleia
						coord = { 32.6, 39.8, REDRIDGE_MOUNTAINS },
					}),
					i(178157),	-- Selfless Watcher's Legguards
					i(177054),	-- Selfless Bearer's Legs
					i(179944),	-- Selfless Forgelite's Breeches
					i(174293),	-- Selfless Collector's Legguards
				},
			}),
			q(58557, {	-- Assistance from Sinfall
				description = [[~L.REQUIRES_RENOWN_52EFB_DESCRIPTION]],
				sourceQuests = { 61878 },	-- Crest of Greatness
				provider = { "n", 160037 },	-- Polemarch Adrestes
				coord = { 45.0, 56.9, ARCHONS_RISE },
				groups = {
					objective(1, {	-- 0/1 Speak with The Curator in Darkhaven
						provider = { "n", 161544 },	-- The Curator <Harvester of Avarice>
						coord = { 56.4, 41.4, REVENDRETH },
					}),
				},
			}),
			q(58844, {	-- Before the Dawn
				sourceQuests = { 58854 },	-- Convene the Paragons
				provider = { "n", 160037 },	-- Polemarch Adrestes
				coord = { 55.6, 42.0, ARCHONS_RISE },
				groups = {
					objective(5, {	-- 0/1 Pelagos Shadeweaver slain
						provider = { "n", 170063 },	-- Pelagos Shadeweaver
					}),
				},
			}),
			q(58181, {	-- Building the Base
				sourceQuests = { 58183 },	-- Friend to the Forgelite
				provider = { "n", 160280 },	-- Mikanikos
				coord = { 45.2, 56.7, ARCHONS_RISE },
				groups = {
					i(180763),	-- Phalynx of Courage (MOUNT!)
				},
			}),
			q(61774, {	-- Burn Before Reading
				sourceQuests = {
					61770,	-- The Butchers of Bastion
					61771,	-- Justice from Above
					61772,	-- Dark Developments
				},
				provider = { "n", 168744 },	-- Artemede
				coord = { 35.1, 26.8, MALDRAXXUS },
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
			q(58788, {	-- Censers of Guidance
				sourceQuests = { 58787 },	-- Trial of Ascension
				provider = { "n", 162542 },	-- Kleia
				coord = { 33.2, 26.1, BASTION },
				groups = {
					objective(1, {	-- 0/10 Incense of Guidance
						provider = { "i", 174821 },	-- Incense of Guidance
						crs = {
							162611,	-- Darkvowed Recruit
							162612,	-- Forsworn War-Captain
							163392,	-- Gracefallen Tactician
							166755,	-- Loyal Acolyte
						},
					}),
				},
			}),
			q(61777, {	-- Charging The Blade
				sourceQuests = { 61776 },	-- Trouble on the Western Front
				provider = { "n", 166211 },	-- Alexandros Mograine
				coord = { 28.8, 38.1, MALDRAXXUS },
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
			q(58562, {	-- Collecting Dust
				sourceQuests = {
					58558,	-- Overhead Intelligence
					58559,	-- Eyes of the Master
					58560,	-- Gothic Fashion
				},
				provider = { "n", 161544 },	-- The Curator
				coord = { 56.3, 41.4, REVENDRETH },
				groups = {
					objective(2, {	-- 0/30 Death Lotus Petal
						provider = { "i", 174357 },	-- Death Lotus Petal
					}),
				},
			}),
			q(57120, {	-- Compassion, Blade of Humility
				sourceQuests = { 57114 },	-- Aerial Reconnaissance
				provider = { "o", 353472 },	-- Radiant Sword
				coord = { 64.7, 45.6, BASTION },
				groups = {
					objective(1, {	-- 0/100% Compassion charged
						providers = {
							{ "n", 156364 },	-- Congealed Pride
							{ "n", 156434 },	-- Crippling Pride
						},
						coord = { 63.2, 42.8, BASTION },
					}),
				},
			}),
			q(58854, {	-- Convene the Paragons
				description = [[~L.REQUIRES_RENOWN_8731B_DESCRIPTION]],
				sourceQuests = { 62555 },	-- A Touch of Humility
				provider = { "n", 160037 },	-- Polemarch Adrestes
				coord = { 55.6, 42.0, ARCHONS_RISE },
				groups = {
					objective(1, {	-- 0/1 Summon the Paragons
						provider = { "o", 341829 },	-- Echo of Aeons
						coord = { 55.9, 41.6, ARCHONS_RISE },
					}),
				},
			}),
			q(61878, {	-- Crest of Greatness
				sourceQuests = { 61877 },	-- Return to the Hold
				provider = { "n", 173313 },	-- Xandria
				coord = { 38.9, 59.8, ARCHONS_RISE },
				qi = 182341,	-- Fleshshaper's Heart (PQI!)
			}),
			q(57897, {	-- Dangerous to Go Alone
				sourceQuests = { 62794 },	-- Enhancing the Hold
				provider = { "n", 167745 },	-- Haephus
				coord = { 42.6, 53.1, ARCHONS_RISE },
			}),
			q(63002, {	-- Dangerous to Go Alone
				-- TODO: verify coordinates and SQs for this version (possibly when you bypass the 'tour' of Elysian Hold and say you already know your way around?)
				-- sourceQuests = {  },	--
				provider = { "n", 160037 },	-- Polemarch Adrestes
				coord = { 55.6, 42.0, ARCHONS_RISE },
			}),
			q(61772, {	-- Dark Developments
				sourceQuests = { 61769 },	-- Fight and Flight
				provider = { "o", 357246 },	-- Tattered Scroll
				coord = { 33.5, 24.1, MALDRAXXUS },
				groups = {
					i(181285),	-- Abhorrent Design (QI!)
				},
			}),
			q(61773, {	-- Descended
				sourceQuests = {
					61770,	-- The Butchers of Bastion
					61771,	-- Justice from Above
					61772,	-- Dark Developments
				},
				provider = { "n", 166333 },	-- Xandria
				coord = { 35.5, 26.4, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/1 Woeblade slain
						provider = { "n", 168697 },	-- Woeblade <The Atrocity>
						coord = { 33.6, 31.0, MALDRAXXUS },
					}),
					i(177056),	-- Selfless Bearer's Waist
					i(174295),	-- Selfless Collector's Girdle
					i(179946),	-- Selfless Forgelite's Belt
					i(178159),	-- Selfless Watcher's Girdle
				},
			}),
			q(58182, {	-- Dismantling the Opposition
				sourceQuests = { 58178 },	-- A Partner for Eternity
				provider = { "n", 160280 },	-- Mikanikos
				coord = { 50.1, 20.5, BASTION },
				groups = {
					objective(2, {	-- 0/30 Forsworn forces slain
						providers = {
							{ "n", 160355 },	-- Converted Clawguard
							{ "n", 160358 },	-- Darksworn Forgehand
							{ "n", 169275 },	-- Forsworn Punisher
							{ "n", 174470 },	-- Praetorian Artificer
							{ "n", 160356 },	-- Praetorian Artificer
							{ "n", 160359 },	-- Forsworn Overseer
							{ "n", 174467 },	-- Converted Clawguard
							{ "n", 174472 },	-- Forsworn Overseer
							{ "n", 160357 },	-- Forsworn Punisher
							{ "n", 174468 },	-- Darksworn Forgehand
						},
					}),
					objective(3, {	-- 0/2 Forsworn Colossus slain
						provider = { "n", 160408 },	-- Forsworn Colossus
						coord = { 53.0, 16.8, BASTION },
					}),
				},
			}),
			q(57118, {	-- Distorted by the Maw
				sourceQuests = {
					57115,	-- Sacred Scrolls of Humility
					57116,	-- Succumbing to Pride
					57120,	-- Compassion, Blade of Humility
				},
				provider = { "n", 156327 },	-- Voitha
				coord = { 66.0, 47.0, BASTION },
			}),
			q(57895, {	-- Elysian Hold
				sourceQuests = { 60492 },	-- A Proper Reception
				provider = { "n", 168906 },	-- Polemarch Adrestes
				coord = { 58.4, 28.9, BASTION },
			}),
			q(62794, {	-- Enhancing the Hold
				sourceQuests = { 62837 },	-- Hopeful News
				provider = { "n", 167745 },	-- Haephus
				coord = { 42.6, 53.1, ARCHONS_RISE },
				-- TODO: verify SQ. should be this, or It's All Coming Together
				-- does not rely on 62796 [Return to Adrestes]
				-- Specific requirement unknown, available immediately after returning from the maw
				groups = {
					i(177053),	-- Selfless Bearer's Hands
					i(174292),	-- Selfless Collector's Gauntlets
					i(179942),	-- Selfless Forgelite's Gloves
					i(178156),	-- Selfless Watcher's Gauntlets
				},
			}),
			q(58937, {	-- Evil Grubbies
				sourceQuests = { 58905 },	-- Picking Up Pelagos
				qgs = {
					162392,	-- Willowblossom
					163060,	-- Willowblossom
				},
				coord = { 50.5, 68.9, ARDENWEALD },
				groups = {
					objective(2, {	-- 0/3 Devourer Essence
						provider = { "i", 174938 },	-- Devourer Essence
					}),
					i(179941),	-- Selfless Forgelite's Boots
					i(178155),	-- Selfless Watcher's Warboots
					i(174291),	-- Selfless Collector's Warboots
					i(177052),	-- Selfless Bearer's Feet
				},
			}),
			q(58559, {	-- Eyes of the Master
				sourceQuests = { 58557 },	-- Assistance from Sinfall
				provider = { "n", 161540 },	-- Kleia
				coord = { 60.2, 60.8, REVENDRETH },
				groups = {
					objective(1, {	-- 0/1 Evaala the All-Seeing slain
						provider = { "n", 165039 },	-- Evaala the All-Seeing
						coord = { 50.8, 51.6, REVENDRETH },
					}),
					objective(2, {	-- 0/1 Guardian Mastrus slain
						provider = { "n", 165041 },	-- Guardian Mastrus
						coord = { 53.0, 44.8, REVENDRETH },
					}),
					objective(3, {	-- 0/1 Keraal the Ripper slain
						provider = { "n", 165056 },	-- Keraal the Ripper
						coord = { 48.2, 54.2, REVENDRETH },
					}),
				},
			}),
			q(58793, {	-- Faith Through the Darkness
				sourceQuests = { 58792 },	-- Where a Soul Belongs
				provider = { "n", 162542 },	-- Kleia
				coord = { 43.6, 51.6, ORIBOS_RING },
			}),
			q(57117, {	-- Fallen to Their Vices
				sourceQuests = {
					57115,	-- Sacred Scrolls of Humility
					57116,	-- Succumbing to Pride
					57120,	-- Compassion, Blade of Humility
				},
				provider = { "n", 156327 },	-- Voitha
				coord = { 66.0, 47.0, BASTION },
				groups = {
					objective(1, {	-- 0/15 Forsworn forces slain
						providers = {
							{ "n", 169955 },	-- Prideful Hoplite
							{ "n", 169966 },	-- Vicebound Peltast
							{ "n", 169980 },	-- Dusksteel Phalynx
						},
						coords = {
							{ 66.8, 45.8, BASTION },
							{ 68.8, 44.2, BASTION },
							{ 66.0, 44.8, BASTION },
						},
					}),
					i(181291),	-- Selfless Sigil of the Archon
				},
			}),
			q(61769, {	-- Fight and Flight
				sourceQuests = { 61768 },	-- Stronger Together
				provider = { "n", 171483 },	-- Baroness Draka
				coord = { 36.3, 36.6, MALDRAXXUS },
			}),
			q(58948, {	-- Food on the Table
				sourceQuests = { 58791 },	-- A Day in the Life
				provider = { "n", 162953 },	-- Sarah Howell
				coord = { 21.6, 42.0, REDRIDGE_MOUNTAINS },
				groups = {
					objective(1, {	-- 0/4 Rabbit Meat
						provider = { "i", 174935 },	-- Rabbit Meat
						coord = { 19.8, 43.6, REDRIDGE_MOUNTAINS },
						cr = 163096,	-- Redridge Rabbit
					}),
				},
			}),
			q(58797, {	-- Forged by Trial
				sourceQuests = { 58796 },	-- The Forsworn Onslaught
				provider = { "n", 163650 },	-- Kleia
				coord = { 51.6, 47.7, ARCHONS_RISE },
				lockCriteria = { 1, "questID", 65168 },	-- My Wings Are Yours
				groups = {
					objective(1, {	-- 0/1 Soulbind with Kleia
						provider = { "n", 163650 },	-- Kleia
						coord = { 51.6, 47.8, ARCHONS_RISE },
					}),
					follower(1260),	-- Kleia
				},
			}),
			q(58183, {	-- Friend to the Forgelite
				sourceQuests = { 58182 },	-- Dismantling the Opposition
				provider = { "n", 160280 },	-- Mikanikos
				coord = { 50.1, 20.5, BASTION },
			}),
			q(62832, {	-- Friends in Dark Places
				sourceQuests = { 57905 },	-- A Unique Opportunity
				provider = { "n", 160212 },	-- Soulguide Daelia
				coord = { 59.5, 34.2, SANCTUM_OF_BINDING },
			}),
			q(58816, {	-- Getting Backstage
				sourceQuests = {
					58856,	-- Who Are You Fooling?
					58832,	-- Trinkle Trinkle Little Twerp
				},
				provider = { "n", 162679 },	-- Willowblossom
				groups = {
					objective(4, {	-- 0/1 Wreath of Night's Veil Flowers
						providers = {
							{ "i", 174845 },	-- Wreath of Night's Veil Flowers
							{ "o", 341814 },	-- Wreath of Night's Veil Flowers
						},
					}),
					objective(5, {	-- 0/1 "Enrich" Lady Moonberry's Soap
						provider = { "n", 165736 },	-- Lady Moonberry's Soap
					}),
				},
			}),
			q(58938, {	-- Gorm Ruin Everything
				sourceQuests = { 58905 },	-- Picking Up Pelagos
				qgs = {
					162392,	-- Willowblossom
					163060,	-- Willowblossom
				},
				coord = { 50.5, 68.9, ARDENWEALD },
				groups = {
					objective(1, {	-- 0/10 Mature gorm slain
						providers = {
							{ "n", 163186 },	-- Gorm Secretor
							{ "n", 163316 },	-- Gorm Rampager
						},
						coords = {
							{ 53.6, 75.8, ARDENWEALD },
							{ 51.4, 75.2, ARDENWEALD },
						},
					}),
				},
			}),
			q(58560, {	-- Gothic Fashion
				sourceQuests = { 58557 },	-- Assistance from Sinfall
				provider = { "n", 165011 },	-- Pelagos
				coord = { 50.6, 52.1, REVENDRETH },
				groups = {
					objective(2, {	-- 0/1 Crimson Cravat
						providers = {
							{ "i", 174336 },	-- Crimson Cravat
							{ "o", 340308 },	-- Garment Trunk
						},
						coords = {
							{ 48.1, 52.6, REVENDRETH },
							{ 49.5, 54.5, REVENDRETH },
							{ 50.4, 48.8, REVENDRETH },
							{ 52.1, 47.3, REVENDRETH },
							{ 52.9, 43.3, REVENDRETH },
							{ 53.0, 44.8, REVENDRETH },
							{ 55.3, 43.7, REVENDRETH },
						},
						crs = {
							161191,	-- Chalice Resident
							161195,	-- Chalice Resident
							161274,	-- District Aristocrat
						},
					}),
					objective(3, {	-- 0/1 Iron Skull Belt Buckle
						providers = {
							{ "i", 176052 },	-- Iron Skull Belt Buckle
							{ "o", 340308 },	-- Garment Trunk
						},
						coords = {
							{ 48.1, 52.6, REVENDRETH },
							{ 49.5, 54.5, REVENDRETH },
							{ 50.4, 48.8, REVENDRETH },
							{ 52.1, 47.3, REVENDRETH },
							{ 52.9, 43.3, REVENDRETH },
							{ 53.0, 44.8, REVENDRETH },
							{ 55.3, 43.7, REVENDRETH },
						},
						crs = {
							161191,	-- Chalice Resident
							161195,	-- Chalice Resident
							161274,	-- District Aristocrat
						},
					}),
					objective(4, {	-- 0/1 Pleated Cape
						providers = {
							{ "i", 176053 },	-- Pleated Cape
							{ "o", 340308 },	-- Garment Trunk
						},
						coords = {
							{ 48.1, 52.6, REVENDRETH },
							{ 49.5, 54.5, REVENDRETH },
							{ 50.4, 48.8, REVENDRETH },
							{ 52.1, 47.3, REVENDRETH },
							{ 52.9, 43.3, REVENDRETH },
							{ 53.0, 44.8, REVENDRETH },
							{ 55.3, 43.7, REVENDRETH },
						},
						crs = {
							161191,	-- Chalice Resident
							161195,	-- Chalice Resident
							161274,	-- District Aristocrat
						},
					}),
					objective(5, {	-- 0/1 Thigh High Boots
						providers = {
							{ "i", 176054 },	-- Thigh High Boots
							{ "o", 340308 },	-- Garment Trunk
						},
						coords = {
							{ 48.1, 52.6, REVENDRETH },
							{ 49.5, 54.5, REVENDRETH },
							{ 50.4, 48.8, REVENDRETH },
							{ 52.1, 47.3, REVENDRETH },
							{ 52.9, 43.3, REVENDRETH },
							{ 53.0, 44.8, REVENDRETH },
							{ 55.3, 43.7, REVENDRETH },
						},
						crs = {
							161191,	-- Chalice Resident
							161195,	-- Chalice Resident
							161274,	-- District Aristocrat
						},
					}),
					objective(6, {	-- 0/1 Lace-Up Bracers
						providers = {
							{ "i", 176055 },	-- Lace-Up Bracers
							{ "o", 340308 },	-- Garment Trunk
						},
						coord = { 53.0, 44.8, REVENDRETH },
						crs = {
							161191,	-- Chalice Resident
							161195,	-- Chalice Resident
							161274,	-- District Aristocrat
						},
					}),
				},
			}),
			q(61779, {	-- Grave Intent
				sourceQuests = { 61776 },	-- Trouble on the Western Front
				provider = { "n", 167173 },	-- Baroness Vashj
				coord = { 28.6, 37.6, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/1 Southwestern projector destroyed
						provider = { "o", 357250 },	-- Astral Projector
						coord = { 25.0, 37.4, MALDRAXXUS },
					}),
					objective(2, {	-- 0/1 Northwestern projector destroyed
						provider = { "o", 357249 },	-- Astral Projector
						coord = { 25.6, 33.1, MALDRAXXUS },
					}),
					objective(3, {	-- 0/1 Northeastern projector destroyed
						provider = { "o", 357248 },	-- Astral Projector
						coord = { 27.9, 33.1, MALDRAXXUS },
					}),
				},
			}),
			q(61135, {	-- Heart of the Crest
				sourceQuests = { 58997 },	-- A Bittersweet Prize
				provider = { "n", 160037 },	-- Polemarch Adrestes
				coord = { 55.6, 42.0, ARCHONS_RISE },
				_drop = { "g" },	-- fix Grubby showing up as a reward when it is not a reward for this quest
				qi = 180778,	-- Vessel of Ardenweald (PQI!)
			}),
			q(57124, {	-- Her Will, Inflicted
				sourceQuests = {
					57122,	-- A Step Too Far
					57123,	-- Kyrian No More
				},
				provider = { "n", 170375 },	-- Kleia
				coord = { 33.5, 56.4, THE_MAW },
				groups = {
					objective(2, {	-- 0/1 Pride of Lysonia slain
						provider = { "n", 169410 },	-- Pride of Lysonia
						coord = { 25.2, 67.0, THE_MAW },
					}),
					i(177051),	-- Selfless Bearer's Chest
					i(174290),	-- Selfless Collector's Chestplate
					i(179940),	-- Selfless Forgelite's Vest
					i(178154),	-- Selfless Watcher's Chestplate
				},
			}),
			q(58995, {	-- I Dreamed A Dream
				sourceQuests = { 58857 },	-- Seeds Away!
				provider = { "n", 163328 },	-- Pelagos
				coord = { 45.2, 65.4, ARDENWEALD },
				groups = {
					objective(2, {	-- 0/1 Pelagos slain
						provider = { "n", 163328 },	-- Pelagos
						coord = { 45.2, 65.4, ARDENWEALD },
					}),
					objective(3, {	-- 0/1 Vessel of Ardenweald
						providers = {
							{ "i", 175153 },	-- Vessel of Ardenweald
							{ "o", 344608 },	-- Vessel of Ardenweald
						},
						coord = { 45.3, 65.6, ARDENWEALD },
					}),
				},
			}),
			q(62792, {	-- Into the Reservoir
				sourceQuests = { 62791 },	-- Our Most Precious Resource
				provider = { "n", 167745 },	-- Haephus
				coord = { 42.6, 53.1, ARCHONS_RISE },
			}),
			q(58179, {	-- Instruments of Perfection
				sourceQuests = { 58175 },	-- The Eternal Forge
				provider = { "n", 160648 },	-- Sika
				coord = { 50.1, 20.6, BASTION },
				groups = {
					objective(1, {	-- 0/1 Soulsteel Clamps
						providers = {
							{ "i", 173882 },	-- Soulsteel Clamps
							{ "o", 339352 },	-- Soulsteel Clamps
						},
						coord = { 51.1, 18.4, BASTION },
					}),
					objective(2, {	-- 0/1 Sparkling Driftglobe Core
						providers = {
							{ "i", 173909 },	-- Sparkling Driftglobe Core
							{ "o", 339436 },	-- Sparkling Driftglobe Core
						},
						coord = { 53.0, 18.2, BASTION },
					}),
					objective(3, {	-- 0/1 Gracepetal Incense Burner
						providers = {
							{ "i", 173910 },	-- Gracepetal Incense Burner
							{ "o", 339461 },	-- Gracepetal Incense Burner
						},
						coord = { 49.9, 17.3, BASTION },
					}),
				},
			}),
			q(62793, {	-- It's All Coming Together
				sourceQuests = { 62796 },	-- Return to Adrestes
				provider = { "n", 160037 },	-- Polemarch Adrestes
				coord = { 55.6, 42.0, ARCHONS_RISE },
				_drop = { "g" },	-- make items stop showing up that are not actually rewarded by this quest
			}),
			q(61771, {	-- Justice from Above
				sourceQuests = { 61769 },	-- Fight and Flight
				provider = { "n", 166333 },	-- Xandria
				coord = { 35.5, 26.4, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/5 Maldracite Core destroyed
						provider = { "o", 357247 },	-- Maldracite Core
						coord = { 32.9, 24.1, MALDRAXXUS },
					}),
				},
			}),
			q(57123, {	-- Kyrian No More
				sourceQuests = { 57121 },	-- The Power of the Maw
				provider = { "n", 170375 },	-- Kleia
				coord = { 33.8, 55.7, THE_MAW },
				groups = {
					objective(1, {	-- 0/15 Mawsworn forces slain within Perdition Hold
						providers = {
							{ "n", 170628 },	-- Mawsworn Myrmidon
							{ "n", 175700 },	-- Mawsworn Eviscerator
							{ "n", 175719 },	-- Mawsworn Taskmaster
							{ "n", 175908 },	-- Mawsworn Myrmidon
							{ "n", 177128 },	-- Mawsworn Champion
							{ "n", 177188 },	-- Mawsworn Vanquisher
							{ "n", 177551 },	-- Ritualist Vexicon
							{ "n", 177623 },	-- Mawsworn Challenger
							{ "n", 177831 },	-- Mawchained Deadeye
							{ "n", 177863 },	-- Rune-hardened Myrmidon
							{ "n", 178212 },	-- Mawsworn Soulseeker
							{ "n", 170513 },	-- Mawsworn Soulseeker
						},
					}),
				},
			}),
			q(63345, {	-- Kyrian Tactician
				description = [[~L.REQUIRES_RENOWN_8731B_DESCRIPTION]],
				provider = { "n", 176100 },	-- Iona Skyblade
				coord = { 42.7, 70.3, ARCHONS_RISE },
				timeline = { ADDED_9_0_2_LAUNCH, REMOVED_9_1_0 },
			}),
			q(64086, {	-- Kyrian Tactician #2
				description = [[~L.REQUIRES_RENOWN_76604_DESCRIPTION]],
				provider = { "n", 176100 },	-- Iona Skyblade
				coord = { 42.7, 70.3, ARCHONS_RISE },
			}),
			q(63344, {	-- Kyrian Veteran
				description = [[~L.REQUIRES_RENOWN_286FB_DESCRIPTION]],
				provider = { "n", 176100 },	-- Iona Skyblade
				coord = { 42.7, 70.3, ARCHONS_RISE },
				timeline = { ADDED_9_0_2_LAUNCH, REMOVED_9_1_0 },
			}),
			q(64323, {	-- Kyrian Veteran #2
				description = [[~L.REQUIRES_RENOWN_B1AD9_DESCRIPTION]],
				provider = { "n", 176100 },	-- Iona Skyblade
				coord = { 42.7, 70.3, ARCHONS_RISE },
			}),
			q(58847, {	-- Kyrestia's Grace
				sourceQuests = { 58846 },	-- The Greater Good
				provider = { "n", 166693 },	-- Polemarch Adrestes
				coord = { 67.4, 15.2, BASTION },
				_drop = { "g" },	-- make a bunch of vendor items stop showing up that are not actually rewarded by this quest
				groups = LFR_WEAPON_GROUP,
			}),
			q(58951, {	-- Lakeshire's Last Stand
				sourceQuests = { 58950 },	-- Lumber for Lakeshire
				provider = { "n", 163111 },	-- Magistrate Solomon
				coord = { 28.9, 41.1, REDRIDGE_MOUNTAINS },
			}),
			q(58565, {	-- Land of Light
				sourceQuests = { 58564 },	-- Sins of the Past
				provider = { "n", 161544 },	-- The Curator
				coord = { 58.1, 27.5, REVENDRETH },
				groups = {
					objective(1, {	-- 0/1 Purple Nightflyer ridden
						provider = { "n", 165355 },	-- Purple Nightflyer
						coord = { 57.0, 27.0, REVENDRETH },
					}),
				},
			}),
			q(58568, {	-- Light Respite
				sourceQuests = { 58565 },	-- Land of Light
				provider = { "n", 161540 },	-- Kleia
				coord = { 31.9, 47.7, REVENDRETH },
				groups = {
					objective(1, {	-- 0/25 Brushberry
						provider = { "i", 174497 },	-- Brushberry
					}),
				},
			}),
			q(58950, {	-- Lumber for Lakeshire
				sourceQuests = {
					58948,	-- Food on the Table
					58949,	-- Millie's Garden
				},
				provider = { "n", 162953 },	-- Sarah Howell
				coord = { 21.6, 42.0, REDRIDGE_MOUNTAINS },
				qi = 174997,	-- Bundle of Lumber (PQI!)
			}),
			q(57207, {	-- Lysonia's Plan
				sourceQuests = {
					57118,	-- Distorted by the Maw
					57117,	-- Fallen to Their Vices
				},
				provider = { "n", 156361 },	-- Kleia
				coord = { 68.3, 41.6, BASTION },
			}),
			q(57113, {	-- Lysonia's Trail
				description = [[~L.REQUIRES_RENOWN_14D0A_DESCRIPTION]],
				sourceQuests = { 61697 },	-- A New Age
				provider = { "n", 160037 },	-- Polemarch Adrestes
				coord = { 55.6, 42.0, ARCHONS_RISE },
			}),
			q(58775, {	-- Meet the Queen
				description = [[~L.REQUIRES_RENOWN_6F503_DESCRIPTION]],
				sourceQuests = { 58571 },	-- The Seal of Contrition
				provider = { "n", 160037 },	-- Polemarch Adrestes
				coord = { 55.6, 42.0, ARCHONS_RISE },
				groups = {
					objective(1, {	-- 0/1 Speak with Lord Herne at the Heart of the Forest
						provider = { "n", 158544 },	-- Lord Herne <The Wild Hunt>
						coord = { 47.8, 53.6, ARDENWEALD },
					}),
					objective(2, {	-- 0/1 Tell Pelagos you're ready
						provider = { "n", 165671 },	-- Pelagos
						coord = { 44.4, 59.4, THE_TRUNK },
					}),
					objective(3, {	-- 0/1 Listen to the Winter Queen's reply
						provider = { "n", 156634 },	-- Winter Queen
						coord = { 45.4, 65.6, ARDENWEALD },
					}),
					objective(4, {	-- 0/1 Craftmaster Fanda slain
						provider = { "n", 165046 },	-- Craftmaster Fanda <Artisan of Tirna Glayn>
					}),
					objective(5, {	-- 0/1 Speak with Attendant Shimmerwing to exit the Heart of the Forest
						provider = { "n", 165550 },	-- Attendant Shimmerwing <Queen's Audience Chamber Staff>
						coord = { 36.8, 62.4, THE_TRUNK },
					}),
				},
			}),
			q(58949, {	-- Millie's Garden
				sourceQuests = { 58791 },	-- A Day in the Life
				provider = { "n", 162953 },	-- Sarah Howell
				coord = { 21.6, 42.0, REDRIDGE_MOUNTAINS },
			}),
			q(58789, {	-- Misguiding Mentors
				sourceQuests = { 58787 },	-- Trial of Ascension
				provider = { "n", 162544 },	-- Achillon
				coord = { 33.2, 26.2, BASTION },
				groups = {
					objective(1, {	-- 0/1 Strategist Palladia slain
						provider = { "n", 162613 },	-- Strategist Palladia
						coord = { 32.6, 23.2, BASTION },
					}),
					objective(2, {	-- 0/1 Instructor Herus slain
						provider = { "n", 162614 },	-- Instructor Herus
						coord = { 33.8, 21.8, BASTION },
					}),
					i(177058),	-- Selfless Bearer's Cloak
					i(174297),	-- Selfless Collector's Greatcloak
					i(179948),	-- Selfless Forgelite's Drape
					i(178161),	-- Selfless Watcher's Cloak
				},
			}),
			q(65168, {	-- My Wings Are Yours
				sourceQuests = { 62795 },	-- A Conduit for Good
				provider = { "n", 183278 },	-- Kleia
				coord = { 58.7, 36.2, SANCTUM_OF_BINDING },
				timeline = { ADDED_9_1_5 },
				lockCriteria = { 1, "questID", 58797 },	-- Forged by Trial
				groups = {
					follower(1260),	-- Kleia
				},
			}),
			q(62237, {	-- Mysterious Soul Mirror
				sourceQuests = { 57904 },	-- Our Eternal Charge
				qs = 183054,	-- Mysterious Soul Mirror (QS!)
			}),
			q(65147, {	-- No Ordinary Steward
				sourceQuests = { 62795 },	-- A Conduit for Good
				provider = { "n", 183192 },	-- Mikanikos
				coord = { 59.5, 37.4, SANCTUM_OF_BINDING },
				timeline = { ADDED_9_1_5 },
				lockCriteria = { 1, "questID", 59919 },	-- An Earned Bond
				groups = {
					follower(1258),	-- Mikanikos
				},
			}),
			q(62789, {	-- Of Great Renown
				sourceQuests = { 57895 },	-- Elysian Hold
				provider = { "n", 160037 },	-- Polemarch Adrestes
				coord = { 55.5, 42.1, ARCHONS_RISE },
			}),
			q(57904, {	-- Our Eternal Charge
				sourceQuests = { 62795 },	-- A Conduit for Good
				provider = { "n", 160212 },	-- Soulguide Daelia
				coord = { 59.5, 34.2, SANCTUM_OF_BINDING },
			}),
			q(62791, {	-- Our Most Precious Resource
				description = [[~L.BECOMES_AVAILABLE_AFTER_YOU_COMPLETE_YOUR_FIRST_CALLING_DESCRIPTION]],
				provider = { "n", 160387 },	-- Hermestes
				coord = { 40.9, 40.9, ARCHONS_RISE },
			}),
			q(62557, {	-- Our Realm Reclaimed
				sourceQuests = { 59919 },	-- An Earned Bond
				provider = { "n", 160037 },	-- Polemarch Adrestes
				coord = { 55.6, 42.0, ARCHONS_RISE },
			}),
			q(58558, {	-- Overhead Intelligence
				sourceQuests = { 58557 },	-- Assistance from Sinfall
				provider = { "n", 161544 },	-- The Curator
				coord = { 60.3, 60.8, REVENDRETH },
				groups = {
					objective(2, {	-- 0/1 Inane Drabblings
						provider = { "i", 176082 },	-- Inane Drabblings
						cr = 161621,	-- Chalice Courier
					}),
					objective(3, {	-- 0/1 A Personal Affront
						provider = { "i", 176083 },	-- A Personal Affront
						cr = 161621,	-- Chalice Courier
					}),
					objective(4, {	-- 0/1 List of Demands
						provider = { "i", 176084 },	-- List of Demands
						coord = { 49.6, 51.0, REVENDRETH },
						cr = 161621,	-- Chalice Courier
					}),
					objective(5, {	-- 0/1 Rumors of Favor
						provider = { "i", 174333 },	-- Rumors of Favor
						cr = 161621,	-- Chalice Courier
					}),
				},
			}),
			q(58570, {	-- Parting Words
				sourceQuests = { 58569 },	-- The Folly of Envy
				provider = { "n", 161540 },	-- Kleia
				coord = { 39.9, 59.0, REVENDRETH },
			}),
			q(58180, {	-- Phaestus, Genesis of Aeons
				sourceQuests = {
					58179,	-- Instruments of Perfection
					58177,	-- Refining Ego
					58176,	-- Stewards of a Feather
				},
				provider = { "n", 160280 },	-- Mikanikos
				coord = { 50.1, 20.5, BASTION },
				groups = {
					objective(1, {	-- 0/1 Phaestus, Genesis of Aeons
						provider = { "i", 174061 },	-- Phaestus, Genesis of Aeons
						coord = { 49.0, 15.6, BASTION },
						cr = 160409,	-- Overseer Atticus
					}),
					i(177057),	-- Selfless Bearer's Wrists
					i(174296),	-- Selfless Collector's Wristguards
					i(179947),	-- Selfless Forgelite's Wristwraps
					i(178160),	-- Selfless Watcher's Wristwraps
				},
			}),
			q(58905, {	-- Picking Up Pelagos
				sourceQuests = { 58816 },	-- Getting Backstage
				provider = { "n", 162679 },	-- Willowblossom
				-- no coords, is your 'pet'
				groups = {
					objective(1, {	-- 0/1 Pelagos slain
						provider = { "n", 163328 },	-- Pelagos
						coord = { 45.2, 65.4, ARDENWEALD },
					}),
				},
			}),
			q(61780, {	-- Power of the Chosen
				sourceQuests = {
					61778,	-- Aerial Advantage
					61777,	-- Charging The Blade
					61779,	-- Grave Intent
				},
				provider = { "n", 166211 },	-- Alexandros Mograine
				coord = { 28.7, 38.1, MALDRAXXUS },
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
			q(61782, {	-- Pursuit of Justice
				sourceQuests = { 61781 },	-- The End is Now
				provider = { "n", 172002 },	-- Xandria
				coord = { 31.7, 30.3, MALDRAXXUS },
				groups = {
					objective(2, {	-- 0/1 Margrave Gharmal slain
						provider = { "n", 167437 },	-- Margrave Gharmal
						coord = { 30.8, 28.8, MALDRAXXUS },
					}),
					i(177055),	-- Selfless Bearer's Shoulders
					i(174294),	-- Selfless Collector's Spaulders
					i(179945),	-- Selfless Forgelite's Spaulders
					i(178158),	-- Selfless Watcher's Shoulders
				},
			}),
			q(58177, {	-- Refining Ego
				sourceQuests = { 58175 },	-- The Eternal Forge
				provider = { "n", 160280 },	-- Mikanikos
				coord = { 50.1, 20.5, BASTION },
				groups = {
					objective(1, {	-- 0/8 Purified Metal
						provider = { "i", 173880 },	-- Purified Metal
					}),
					objective(2, {	-- 0/8 Tainted Centurion Component
						providers = {
							{ "i", 173879 },	-- Tainted Centurion Component
							{ "o", 357163 },	-- Volatile Centurion Core
						},
						coord = { 52.3, 19.9, BASTION },
						crs = {
							160355,	-- Converted Clawguard
							160356,	-- Praetorian Artificer
							160357,	-- Forsworn Punisher
							160426,	-- Converted Clawguard
							160427,	-- Praetorian Artificer
							160460,	-- Forsworn Punisher
							160877,	-- Forsworn Vanguard
							174467,	-- Converted Clawguard
						},
					}),
				},
			}),
			q(61982, {	-- Replenish the Reservoir
				sourceQuests = { 57904 },	-- Our Eternal Charge
				provider = { "n", 167745 },	-- Haephus
				coord = { 42.6, 53.1, ARCHONS_RISE },
				isWeekly = true,
			}),
			q(61332, {	-- Return Lost Souls (5 Souls)
				provider = { "n", 160212 },	-- Soulguide Daelia
				coord = { 59.5, 34.2, SANCTUM_OF_BINDING },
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
			q(62861, {	-- Return Lost Souls (10 Souls)
				description = [[~L.REQUIRES_RENOWN_FF115_DESCRIPTION]],
				provider = { "n", 160212 },	-- Soulguide Daelia
				coord = { 59.5, 34.2, SANCTUM_OF_BINDING },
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
			q(62862, {	-- Return Lost Souls (15 Souls)
				description = [[~L.REQUIRES_RENOWN_74695_DESCRIPTION]],
				provider = { "n", 160212 },	-- Soulguide Daelia
				coord = { 59.5, 34.2, SANCTUM_OF_BINDING },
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
			q(62863, {	-- Return Lost Souls (20 Souls)
				description = [[~L.REQUIRES_RENOWN_A7C4B_DESCRIPTION]],
				provider = { "n", 160212 },	-- Soulguide Daelia
				coord = { 59.5, 34.2, SANCTUM_OF_BINDING },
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
			q(65103, {	-- Return More Lost Souls
				sourceQuests = { 62863 },	-- Return Lost Souls
				provider = { "n", 160212 },	-- Soulguide Daelia
				coord = { 59.5, 34.2, SANCTUM_OF_BINDING },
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
			q(62796, {	-- Return to Adrestes
				sourceQuests = { 62837 },	-- Hopeful News
				provider = { "n", 164079 },	-- Highlord Bolvar Fordragon
				coord = { 39.9, 68.6, ORIBOS },
			}),
			q(61877, {	-- Return to the Hold
				sourceQuests = { 61876 },	-- Take Heart
				provider = { "n", 173193 },	-- Xandria
				coord = { 31.0, 29.1, MALDRAXXUS },
			}),
			q(57115, {	-- Sacred Scrolls of Humility
				sourceQuests = { 57114 },	-- Aerial Reconnaissance
				provider = { "n", 156327 },	-- Voitha
				coord = { 66.0, 47.0, BASTION },
				groups = {
					objective(1, {	-- 0/5 Sacred Scroll
						providers = {
							{ "i", 170550 },	-- Sacred Scroll
							{ "o", 353768 },	-- Sacred Scroll
						},
						coord = { 64.3, 45.2, BASTION },
						cr = 169955,	-- Prideful Hoplite
					}),
				},
			}),
			q(58857, {	-- Seeds Away!
				sourceQuests = { 58939 },	-- The Blue Seed
				provider = { "n", 162392 },	-- Willowblossom
				coord = { 50.8, 77.4, ARDENWEALD },
				groups = {
					objective(1, {	-- 0/1 Speak with Willowblossom
						provider = { "n", 162392 },	-- Willowblossom
						coord = { 44.0, 51.8, ARDENWEALD },
					}),
					objective(2, {	-- 0/100% Gorm swarm vanquished
						providers = {
							{ "n", 165190 },	-- Enraged Gorm Rampager
							{ "n", 165418 },	-- Enraged Eggtender
							{ "n", 165420 },	-- Evolving Mite
						},
						coord = { 51.4, 77.2, ARDENWEALD },
					}),
				},
			}),
			q(58561, {	-- Shards of the Countess
				sourceQuests = {
					58559,	-- Eyes of the Master
					58560,	-- Gothic Fashion
					58558,	-- Overhead Intelligence
				},
				provider = { "n", 161540 },	-- Kleia
				coord = { 56.3, 41.4, REVENDRETH },
				groups = {
					objective(6, {	-- 0/1 Shard of the Countess
						provider = { "i", 174359 },	-- Shard of the Countess
						coord = { 56.2, 39.8, REVENDRETH },
						cr = 161624,	-- Duchess Minodora <House Primrose>
					}),
					objective(7, {	-- 0/1 Shard of the Countess
						provider = { "i", 174374 },	-- Shard of the Countess
						coord = { 56.2, 39.8, REVENDRETH },
						cr = 161624,	-- Duchess Minodora <House Primrose>
					}),
					objective(8, {	-- 0/1 Shard of the Countess
						provider = { "i", 174375 },	-- Shard of the Countess
						coord = { 56.2, 39.8, REVENDRETH },
						cr = 161624,	-- Duchess Minodora <House Primrose>
					}),
				},
			}),
			q(58564, {	-- Sins of the Past
				sourceQuests = { 58563 },	-- Through Glass
				provider = { "n", 161544 },	-- The Curator
				coord = { 77.8, 39.6, REVENDRETH },
				qi = 174454,	-- The Countess's Sinstone (PQI!)
			}),
			q(58567, {	-- Skulking in the Darkness
				sourceQuests = { 58565 },	-- Land of Light
				provider = { "n", 161540 },	-- Kleia
				coord = { 31.9, 47.7, REVENDRETH },
				groups = {
					objective(1, {	-- 0/8 Outcast venthyr slain
						providers = {
							{ "n", 162035 },	-- Scorched Thug
							{ "n", 162044 },	-- Scorched Sorcerer
						},
						coord = { 39.2, 53.6, REVENDRETH },
					}),
				},
			}),
			q(62238, {	-- Soul Led Astray
				sourceQuests = { 62237 },	-- Mysterious Soul Mirror
				provider = { "n", 173771 },	-- Thenios
				coord = { 40.4, 19.9, BASTION },
			}),
			q(57898, {	-- Soul Meets Body
				sourceQuests = { 57897 },	-- Dangerous to Go Alone
				provider = { "n", 160212 },	-- Soulguide Daelia
				coord = { 59.5, 34.2, SANCTUM_OF_BINDING },
			}),
			q(58176, {	-- Stewards of a Feather
				sourceQuests = { 58175 },	-- The Eternal Forge
				provider = { "n", 160648 },	-- Sika
				coord = { 50.1, 20.6, BASTION },
				groups = {
					objective(1, {	-- 0/5 Captured Forgehands rescued
						provider = { "n", 160360 },	-- Captured Forgehand
						coord = { 49.8, 17.4, BASTION },
					}),
				},
			}),
			q(60504, {	-- Strengthen the Bond
				sourceQuests = { 57898 },	-- Soul Meets Body
				provider = { "n", 160212 },	-- Soulguide Daelia
				coord = { 59.5, 34.2, SANCTUM_OF_BINDING },
				groups = appendGroups(CONDUIT_GROUP, {
					i(181974),	-- Courageous Ascension
					i(182321),	-- Enfeebled Mark
					i(182345),	-- Elysian Dirge
					i(181600),	-- Ire of the Ascended
					i(182295),	-- Proliferation
					i(183471),	-- Deep Allegiance
					i(182440),	-- Piercing Verdict
					i(182646),	-- Repeat Decree
					i(183492),	-- Reverberation
					i(182778),	-- Ringing Clarity
					i(182960),	-- Soul Tithe
					i(181759),	-- Strike with Clarity
				}),
			}),
			q(61768, {	-- Stronger Together
				sourceQuests = { 61767 },	-- A Perilous Journey
				provider = { "n", 173222 },	-- Xandria
				coord = { 37.7, 29.4, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/1 Speak to Xandria
						provider = { "n", 173222 },	-- Xandria <Paragon of Courage>
						coord = { 37.6, 29.4, MALDRAXXUS },
					}),
				},
			}),
			q(57116, {	-- Succumbing to Pride
				sourceQuests = { 57114 },	-- Aerial Reconnaissance
				provider = { "n", 156361 },	-- Kleia
				coord = { 65.8, 46.9, BASTION },
			}),
			q(61876, {	-- Take Heart
				sourceQuests = { 61782 },	-- Pursuit of Justice
				provider = { "n", 173193 },	-- Xandria
				coord = { 31.0, 29.1, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/1 Fleshshaper's Heart
						providers = {
							{ "i", 182334 },	-- Fleshshaper's Heart
							{ "o", 357258 },	-- Fleshshaper's Heart
						},
						coord = { 30.9, 29.1, MALDRAXXUS },
					}),
				},
			}),
			q(58939, {	-- The Blue Seed
				sourceQuests = {
					58938,	-- Gorm Ruin Everything
					58937,	-- Evil Grubbies
				},
				provider = { "n", 165110 },	-- Pelagos
				-- no coords, is your 'pet'
				groups = {
					objective(1, {	-- 0/1 Cave entrance located
						provider = { "n", 165121 },	-- Cave Entrance
					}),
					objective(2, {	-- 0/1 Bramble blockage destroyed
						provider = { "n", 165122 },	-- Bramble Blockage
					}),
					objective(3, {	-- 0/1 Ripened Anima Seed
						providers = {
							{ "i", 176446 },	-- Ripened Anima Seed
							{ "o", 348723 },	-- Ripened Anima Seed
						},
					}),
				},
			}),
			q(61770, {	-- The Butchers of Bastion
				sourceQuests = { 61769 },	-- Fight and Flight
				provider = { "n", 168743 },	-- Apolon
				coord = { 35.3, 25.9, MALDRAXXUS },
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
			q(61781, {	-- The End is Now
				sourceQuests = { 61780 },	-- Power of the Chosen
				provider = { "n", 166211 },	-- Alexandros Mograine
				coord = { 28.8, 38.1, MALDRAXXUS },
			}),
			q(58175, {	-- The Eternal Forge
				sourceQuests = { 58798 },	-- The Spires of Ascension
				provider = { "n", 160037 },	-- Polemarch Adrestes
				coord = { 55.5, 42.0, ARCHONS_RISE },
				-- Requires Kyrian, Renown 8
			}),
			q(58569, {	-- The Folly of Envy
				sourceQuests = {
					58566,	-- Actions Speak Louder than Words
					58568,	-- Light Respite
					58567,	-- Skulking in the Darkness
				},
				provider = { "n", 161553 },	-- Mindscorched Alwin
				coord = { 39.9, 59.0, REVENDRETH },
				groups = {
					objective(1, {	-- 0/1 Duke Vielle slain
						provider = { "n", 162109 },	-- Duke Vielle
						coord = { 40.0, 60.0, REVENDRETH },
					}),
					objective(2, {	-- 0/1 Seal of Contrition
						providers = {
							{ "i", 174498 },	-- Seal of Contrition
							{ "o", 348930 },	-- Seal of Contrition
						},
						coord = { 39.8, 60.0, REVENDRETH },
					}),
				},
			}),
			q(58796, {	-- The Forsworn Onslaught
				sourceQuests = { 58795 },	-- Ascended
				provider = { "n", 163650 },	-- Kleia
				coord = { 51.6, 47.7, ARCHONS_RISE },
				groups = {
					objective(1, {	-- 0/100% Repel the Forsworn invasion
						providers = {
							{ "n", 163277 },	-- Forsworn Invader
							{ "n", 163278 },	-- Fallen Battle-Medic
							{ "n", 163281 },	-- Darkvowed Scryer
							{ "n", 163286 },	-- Forsworn Darkblade
							{ "n", 163435 },	-- Terrified Caretaker
							{ "n", 163655 },	-- Wounded Kyrian
						},
					}),
				},
			}),
			q(58846, {	-- The Greater Good
				sourceQuests = { 58844 },	-- Before the Dawn
				provider = { "n", 164473 },	-- Polemarch Adrestes
				coord = { 31.4, 23.4, BASTION },
			}),
			q(63029, {	-- The Highlord Calls
				sourceQuests = { 57904 },	-- Our Eternal Charge
				provider = { "n", 160037 },	-- Polemarch Adrestes
				coord = { 55.6, 42.0, ARCHONS_RISE },
			}),
			q(62790, {	-- The Path Provides
				sourceQuests = { 62789 },	-- Of Great Renown
				provider = { "n", 176100 },	-- Iona Skyblade
				coord = { 42.7, 69.8, ARCHONS_RISE },
			}),
			q(57121, {	-- The Power of the Maw
				sourceQuests = { 57207 },	-- Lysonia's Plan
				provider = { "n", 156474 },	-- Chyrus
				coord = { 69.0, 40.7, BASTION },
			}),
			q(58571, {	-- The Seal of Contrition
				sourceQuests = { 58570 },	-- Parting Words
				provider = { "n", 162149 },	-- Mikanikos
				coord = { 45.7, 56.5, ARCHONS_RISE },
				qi = 174498,	-- Seal of Contrition (PQI!)
				groups = {
					i(177050),	-- Selfless Bearer's Head
					i(174289),	-- Selfless Collector's GreatHelm
					i(179943),	-- Selfless Forgelite's Helm
					i(178153),	-- Selfless Watcher's Helm
				}
			}),
			q(58798, {	-- The Spires of Ascension
				sourceQuests = { 58797 },	-- Forged by Trial
				qgs = {
					163650,	-- Kleia
					160390,	-- Kleia
				},
				coords = {
					{ 38.6, 43.3, ARCHONS_RISE },
					{ 59.9, 36.2, SANCTUM_OF_BINDING },
				},
				_drop = { "g" },	-- drop anima trash
			}),
			q(58563, {	-- Through Glass
				sourceQuests = {
					58561,	-- Shards of the Countess
					58562,	-- Collecting Dust
				},
				provider = { "n", 161544 },	-- The Curator
				coord = { 55.2, 34.7, REVENDRETH },
				qi = 174382,	-- Death Lotus Powder (PQI!)
				groups = {
					objective(1, {	-- 0/1 Speak with the Curator
						provider = { "n", 161544 },	-- The Curator <Harvester of Avarice>
						coord = { 56.4, 41.4, REVENDRETH },
					}),
					objective(5, {	-- 0/1 Pelagos slain
						provider = { "n", 161816 },	-- Pelagos
					}),
					objective(6, {	-- 0/1 Warden Eriken slain
						provider = { "n", 161947 },	-- Warden Eriken
						coord = { 78.2, 38.8, REVENDRETH },
					}),
					objective(7, {	-- 0/1 The Countess's Sinstone
						providers = {
							{ "i", 174454 },	-- The Countess's Sinstone
							{ "o", 340640 },	-- The Countess's Sinstone
						},
						coord = { 78.4, 39.1, REVENDRETH },
					}),
					i(181286),	-- Halo of the Selfless
				},
			}),
			q(57125, {	-- Time to Reflect
				sourceQuests = { 57124 },	-- Her Will, Inflicted
				provider = { "n", 169850 },	-- Uther
				coord = { 25.6, 65.1, THE_MAW },
				groups = {
					objective(1, {	-- 0/1 Speak to Kleia
						provider = { "n", 156361 },	-- Kleia
						coord = { 61.8, 43.6, BASTION },
					}),
				},
			}),
			q(58790, {	-- To Cross the Veil
				sourceQuests = {
					58788,	-- Censers of Guidance
					58789,	-- Misguiding Mentors
				},
				provider = { "n", 162542 },	-- Kleia
				coord = { 32.1, 21.2, BASTION },
				groups = {
					objective(6, {	-- 0/1 Talk to Kleia
						provider = { "n", 162542 },	-- Kleia
						coord = { 32.6, 39.8, REDRIDGE_MOUNTAINS },
					}),
					objective(7, {	-- 0/1 Veil Gateway taken
						provider = { "n", 162604 },	-- Veil Gateway
					}),
				},
			}),
			q(58787, {	-- Trial of Ascension
				description = [[~L.REQUIRES_RENOWN_015B8_DESCRIPTION]],
				provider = { "n", 160037 },	-- Polemarch Adrestes
				coord = { 55.6, 42.0, ARCHONS_RISE },
			}),
			q(58832, {	-- Trinkle Trinkle Little Twerp
				description = DROPS_FROM_SICKLETHORNS_WHILE_DOING_QUEST_WHO_ARE_DESCRIPTION,
				sourceQuests = { 58775 },	-- Meet the Queen
				qs = 175982,	-- Sicklethorn To-Do List (QS!)
				coord = { 40.4, 54.7, ARDENWEALD },
				crs = {
					161878,	-- Sicklethorn Slicer
					163363,	-- Sicklethorn Zapper
				},
				groups = {
					objective(1, {	-- 0/1 Trinkle the Silk Eater slain
						provider = { "n", 162657 },	-- Trinkle the Silk Eater
						coord = { 38.8, 59.0, ARDENWEALD },
					}),
				},
			}),
			q(61776, {	-- Trouble on the Western Front
				sourceQuests = {
					61775,	-- An Early End
					61774,	-- Burn Before Reading
					61773,	-- Descended
				},
				provider = { "n", 168743 },	-- Apolon
				coord = { 35.4, 26.4, MALDRAXXUS },
			}),
			q(58792, {	-- Where a Soul Belongs
				sourceQuests = { 58951 },	-- Lakeshire's Last Stand
				provider = { "n", 162558 },	-- Alithea
				coord = { 32.5, 39.7, REDRIDGE_MOUNTAINS },
				qi = 175011,	-- Vesper of Veilflight (PQI!)
				groups = {
					objective(3, {	-- 0/1 Talk to Kleia
						provider = { "n", 162542 },	-- Kleia
						coord = { 32.6, 39.8, REDRIDGE_MOUNTAINS },
					}),
				},
			}),
			q(58856, {	-- Who Are You Fooling?
				sourceQuests = { 58775 },	-- Meet the Queen
				provider = { "n", 162392 },	-- Willowblossom
				coord = { 44.0, 51.8, ARDENWEALD },
				groups = {
					objective(1, {	-- 0/1 Grubby found
						provider = { "n", 162662 },	-- Grubby
						coord = { 43.8, 65.8, ARCHONS_RISE },
					}),
					objective(2, {	-- 0/4 Conspicuous Object slain
						provider = { "n", 164994 },	-- Conspicuous Object
						coord = { 38.1, 57.6, ARDENWEALD },
					}),
					objective(3, {	-- 0/1 Sicklethorn Trickster Powder
						provider = { "i", 174843 },	-- Sicklethorn Trickster Powder
						crs = {
							161878,	-- Sicklethorn Slicer
							163363,	-- Sicklethorn Zapper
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
	n(KYRIAN,  bubbleDown({ customCollect = "SL_COV_KYR" }, {
		n(QUESTS, {
			q(59727),	-- Triggered when adding purple petals to Moonberry's soap during quest 58816 'Getting Backstage'
			q(59728),	-- Triggered when adding red petals to Moonberry's soap during quest 58816 'Getting Backstage'
			q(59729),	-- Triggered when adding green petals to Moonberry's soap during quest 58816 'Getting Backstage'
			q(63216),	-- triggers when turning in #57897, "Dangerous to Go Alone"
			q(62755),	-- triggers when turning in #57904, "Our Eternal Charge"
			q(61589),	-- triggered when turning in #57903, "Power in the Sky," possibly connected to channeling anima to Purity's Pinnacle
			q(63451),	-- triggers when turning in "Return Lost Souls" (spellID 345276 & 345277 & 345278 & 348836)
		}),
	})),
}));
