---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local DISMOUNT_AND_CLICK_THROUGH_DIALOGUE_TO_OBTAIN_QUEST_DESCRIPTION = createLocalizationString({
	readable = "Dismount, and click through dialogue to obtain quest.",
	constant = "DISMOUNT_AND_CLICK_THROUGH_DIALOGUE_TO_OBTAIN_QUEST_DESCRIPTION",
	export = true,
	text = {
		en = "Dismount, and click through dialogue to obtain quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "下坐骑，然后点击对话选项获取任务。",
		-- TODO: tw = "",
	},
});
local TAKES_DAYS_TO_TURN_INTO_THIS_DESCRIPTION = createLocalizationString({
	readable = "Takes 3 days to turn into this.",
	constant = "TAKES_DAYS_TO_TURN_INTO_THIS_DESCRIPTION",
	export = true,
	text = {
		en = "Takes 3 days to turn into this.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要3天才能转化为这个。",
		-- TODO: tw = "",
	},
});

maproot(DRAGON_ISLES, EMERALD_DREAM, {
	timeline = { ADDED_10_2_0 },
	groups = {
		n(QUESTS, {
			header(HEADERS.Achievement, 19026, {	-- Defenders of the Dream
				------ Chapter 1 ------
				q(76317, {	-- Call of the Dream
					groups = {
						objective(1, {	-- 0/1 Shandris's Scouting Report
							provider = { "i", 208181 },	-- Shandris's Scouting Report
						}),
					},
				}),
				q(76318, {	-- Emerald Welcome
					sourceQuests = { 76317 },	-- Call of the Dream
					provider = { "n", 187590 },	-- Merithra
					coord = { 18.7, 51.8, OHNAHRAN_PLAINS },
					groups = {
						objective(1, {	-- 0/1 Cross into the Emerald Dream
							provider = { "n", 206405 },	-- Cross into Emerald Dream
						}),
						objective(2, {	-- 0/1 Speak to Merithra
							provider = { "n", 206425 },	-- Merithra <The Dreamer>
							coord = { 69.4, 54.0, EMERALD_DREAM },
						}),
						i(210412),	-- Flourishing Whimsydrake (MOUNT!)
					},
				}),
				q(76319, {	-- Feast or Flaming
					sourceQuests = { 76318 },	-- Emerald Welcome
					provider = { "n", 206425 },	-- Merithra
					coord = { 69.4, 54.0, EMERALD_DREAM },
					groups = {
						objective(1, {	-- 0/1 Summon Your Dragonriding Mount or mount Faerie Drake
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
						objective(3, {	-- 0/12 Flames Eaten
							provider = { "n", 206513 },	-- Flame Tear
						}),
					},
				}),
				q(76320, {	-- Wild Gods in Our Midst
					sourceQuests = { 76319 },	-- Feast or Flaming
					provider = { "n", 206510 },	-- Cenarius
					coord = { 64.3, 58.2, EMERALD_DREAM },
					groups = {
						objective(1, {	-- 0/1 Goldrinn's aid requested
							provider = { "n", 206527 },	-- Goldrinn <Ancient>
							coord = { 62.6, 66.2, EMERALD_DREAM },
						}),
						objective(2, {	-- 0/1 Q'onzu's aid requested
							provider = { "n", 206530 },	-- Q'onzu <Loa of Change>
							coord = { 65.6, 70.2, EMERALD_DREAM },
						}),
						objective(3, {	-- 0/1 Elder Cassaphine's aid requested
							provider = { "n", 206571 },	-- Elder Cassaphine <Sister of the Grove>
							coord = { 63.4, 71.8, EMERALD_DREAM },
						}),
					},
				}),
				q(76321, {	-- Burning Assault
					sourceQuests = { 76320 },	-- Wild Gods in Our Midst
					provider = { "n", 206583 },	-- Cenarius
					coord = { 63.4, 71.6, EMERALD_DREAM },
					groups = {
						objective(1, {	-- 0/100% Slay Fyrakk's forces
							providers = {
								{ "n", 206722 },	-- Invading Sparkhewer
								{ "n", 206805 },	-- Invading Flameclaw
								{ "n", 206717 },	-- Invading Earthshaker
								{ "n", 206752 },	-- Invading Squallcaster
								{ "n", 206975 },	-- Invading Flamespeaker
								{ "n", 206628 },	-- Apostle Fenarelle
								{ "n", 206727 },	-- Zaqali Spearhead
								{ "n", 210103 },	-- Invading Flametail
								{ "n", 206684 },	-- Stormbrand Ko'mal
							},
						}),
					},
				}),
				q(76322, {	-- The Face of Our Enemies
					sourceQuests = { 76320 },	-- Wild Gods in Our Midst
					provider = { "n", 206583 },	-- Cenarius
					coord = { 63.4, 71.6, EMERALD_DREAM },
					groups = {
						objective(1, {	-- 0/1 Stormbrand Ko'mal slain
							provider = { "n", 206684 },	-- Stormbrand Ko'mal
							coord = { 64.2, 68.0, EMERALD_DREAM },
						}),
						objective(2, {	-- 0/1 Apostle Fenarelle slain
							provider = { "n", 206628 },	-- Apostle Fenarelle
							coord = { 61.4, 68.8, EMERALD_DREAM },
						}),
						objective(3, {	-- 0/1 Aronus Scene Seen
							providers = {
								{ "n", 206684 },	-- Stormbrand Ko'mal
								{ "n", 206687 },	-- Aronus
							},
							coord = { 64.2, 68.0, EMERALD_DREAM },
						}),
						objective(4, {	-- 0/1 Cassaphine Scene Seen
							providers = {
								{ "n", 206625 },	-- Elder Cassaphine <Sister of the Grove>
								{ "n", 206628 },	-- Apostle Fenarelle
							},
							coords = {
								{ 61.4, 68.6, EMERALD_DREAM },
								{ 61.4, 68.8, EMERALD_DREAM },
							},
						}),
					},
				}),
				q(77818, {	-- The Cruel
					sourceQuests = {
						76321,	-- Burning Assault
						76322,	-- The Face of Our Enemies
					},
					provider = { "n", 206688 },	-- Merithra
					coord = { 62.8, 68.6, EMERALD_DREAM },
					groups = {
						objective(1, {	-- 0/1 Help Merithra close the flame portal
							provider = { "n", 209900 },	-- Flame Portal
							coord = { 62.6, 68.4, EMERALD_DREAM },
						}),
						objective(2, {	-- 0/1 Merithra Scene Seen
							provider = { "n", 206688 },	-- Merithra <The Dreamer>
							coord = { 62.8, 68.6, EMERALD_DREAM },
						}),
						objective(3, {	-- 0/1 Take the Dream Portal
							provider = { "n", 206703 },	-- Dream Portal
							coord = { 62.8, 69.0, EMERALD_DREAM },
						}),
					},
				}),
				q(76323, {	-- Amirdrassil
					sourceQuests = { 77818 },	-- The Cruel
					provider = { "n", 206806 },	-- Merithra
					coord = { 61.5, 60.4, EMERALD_DREAM },
				}),
				q(76324, {	-- Lost to the Flame
					sourceQuests = { 76323 },	-- Amirdrassil
					provider = { "n", 206809 },	-- Merithra
					coord = { 53.8, 63.9, EMERALD_DREAM },
					groups = {
						objective(1, {	-- 0/1 Elder Cassaphine slain
							provider = { "n", 206818 },	-- Elder Cassaphine <Sister of the Flame>
							coord = { 50.6, 71.8, EMERALD_DREAM },
						}),
						i(209923),	-- Chartreuse Champion's Blade
						i(209919),	-- Chartreuse Champion's Bulwark
						i(209937),	-- Chartreuse Champion's Gavel
						i(209938),	-- Chartreuse Champion's Greatsword
						i(209924),	-- Chartreuse Champion's Warspear
						i(209925),	-- Fearless Faerie's Dirk
						i(209922),	-- Fearless Faerie's Glaive
						i(209942),	-- Fearless Faerie's Kris
						i(209932),	-- Fearless Faerie's Mace
						i(209921),	-- Spirited Stag's Branch
						i(209934),	-- Spirited Stag's Chopper
						i(209943),	-- Spirited Stag's Claymore
						i(209941),	-- Spirited Stag's Curve
						i(209935),	-- Spirited Stag's Handaxe
						i(209933),	-- Spirited Stag's Longbow
						i(209940),	-- Spirited Stag's Spire
						i(209931),	-- Summer Soother's Cane
						i(209920),	-- Summer Soother's Implement
						i(209936),	-- Summer Soother's Mallet
						i(209939),	-- Summer Soother's Wand
					},
				}),
				q(76325, {	-- Between Fyrakk and a Hard Place
					sourceQuests = { 76324 },	-- Lost to the Flame
					provider = { "n", 206979 },	-- Merithra
					coord = { 51.0, 70.0, EMERALD_DREAM },
					groups = {
						objective(1, {	-- 0/1 Speak to Merithra
							provider = { "n", 206979 },	-- Merithra <The Dreamer>
							coord = { 50.8, 70.0, EMERALD_DREAM },
						}),
					},
				}),
				q(76326, {	-- Home in the Dream
					sourceQuests = { 76325 },	-- Between Fyrakk and a Hard Place
					provider = { "n", 206979 },	-- Merithra
					coord = { 51.0, 70.0, EMERALD_DREAM },
				}),
				q(77283, {	-- A Multi-Front Battle
					sourceQuests = { 76326 },	-- Home in the Dream
					provider = { "n", 206896 },	-- Merithra
					coord = { 50.7, 62.9, EMERALD_DREAM },
					groups = {
						objective(1, {	-- 0/1 Saelienne found
							provider = { "n", 207627 },	-- Saelienne <Innkeeper>
							coord = { 49.8, 61.6, EMERALD_DREAM },
						}),
					},
				}),
				------ Chapter 2 ------
				q(77436, {	-- The Burning Barrow
					sourceQuests = { 77283 },	-- A Multi-Front Battle
					provider = { "n", 206896 },	-- Merithra
					coord = { 50.7, 62.9, EMERALD_DREAM },
				}),
				q(76433, {	-- Ashen Soil
					sourceQuests = { 77436 },	-- The Burning Barrow
					provider = { "n", 206247 },	-- Tyrande Whisperwind
					coord = { 51.3, 42.9, EMERALD_DREAM },
				}),
				q(76434, {	-- Not Yet Lost
					sourceQuests = { 77436 },	-- The Burning Barrow
					provider = { "n", 206247 },	-- Tyrande Whisperwind
					coord = { 51.3, 42.9, EMERALD_DREAM },
					groups = {
						objective(1, {	-- 0/100% Burning Barrow assisted
							providers = {
								{ "n", 207016 },	-- Flame-Warped Sister
								{ "n", 206860 },	-- Smoldering Hierophant
								{ "n", 207068 },	-- Emberbloom
								{ "n", 208027 },	-- Emberbloom
							},
							coords = {
								{ 51.4, 42.8, EMERALD_DREAM },
								{ 51.2, 42.8, EMERALD_DREAM },
								{ 51.2, 42.6, EMERALD_DREAM },
							},
						}),
						i(210236),	-- Chartreuse Champion's Cloak
						i(209917),	-- Fearless Faerie's Shroud
						i(210235),	-- Spirited Stag's Cape
						i(209918),	-- Summer Soother's Wrap
					},
				}),
				q(76435, {	-- The Smoldering Copse
					sourceQuests = {
						76433,	-- Ashen Soil
						76434,	-- Not Yet Lost
					},
					provider = { "n", 206247 },	-- Tyrande Whisperwind
					coord = { 51.4, 42.7, EMERALD_DREAM },
				}),
				q(76437, {	-- Burning Ground
					sourceQuests = { 76435 },	-- The Smoldering Copse
					provider = { "n", 207160 },	-- Tyrande Whisperwind
					coord = { 40.7, 47.5, EMERALD_DREAM },
					groups = {
						objective(1, {	-- 0/8 Captured denizens rescued
							providers = {
								{ "n", 207153 },	-- Captured Runebear
								{ "n", 207154 },	-- Captured Darter
								{ "n", 211205 },	-- Captured Sister
							},
							coords = {
								{ 34.0, 47.4, EMERALD_DREAM },
								{ 36.4, 49.6, EMERALD_DREAM },
								{ 36.4, 50.0, EMERALD_DREAM },
							},
						}),
						i(209908),	-- Chartreuse Champion's Bracers
						i(209903),	-- Chartreuse Champion's Girdle
						i(209906),	-- Fearless Faerie's Belt
						i(209910),	-- Fearless Faerie's Wristbands
						i(209909),	-- Spirited Stag's Cuffs
						i(209905),	-- Spirited Stag's Waistguard
						i(209907),	-- Summer Soother's Bands
						i(209904),	-- Summer Soother's Sash
					},
				}),
				q(76441, {	-- Grim Reprisal
					sourceQuests = { 76435 },	-- The Smoldering Copse
					provider = { "n", 207160 },	-- Tyrande Whisperwind
					coord = { 40.7, 47.5, EMERALD_DREAM },
					groups = {
						objective(1, {	-- 0/100% Disrupt the Smoldering Copse
							providers = {
								{ "o", 405364 },	-- Smoldering Supplies
								{ "n", 207101 },	-- Molten Runebear
								{ "n", 206858 },	-- Smoldering Thaumaturge
								{ "n", 206859 },	-- Smoldering Enforcer
								{ "n", 210492 },	-- Fanatical Ritualist
							},
						}),
					},
				}),
				q(76442, {	-- Forlorn Hope
					sourceQuests = {
						76437,	-- Burning Ground
						76441,	-- Grim Reprisal
					},
					provider = { "n", 207160 },	-- Tyrande Whisperwind
					coord = { 53.6, 50.9, EMERALD_DREAM },
					groups = {
						objective(2, {	-- 0/1 Sylvanesh the Ascended slain
							provider = { "n", 207107 },	-- Sylvanesh the Ascended
							coord = { 35.4, 49.4, EMERALD_DREAM },
						}),
						i(209900),	-- Chartreuse Champion's Shoulderplates
						i(209899),	-- Fearless Faerie's Shoulderpads
						i(209902),	-- Spirited Stag's Epaulets
						i(209901),	-- Summer Soother's Shoulders
					},
				}),
				q(76443, {	-- The Looming Cinder
					sourceQuests = { 76442 },	-- Forlorn Hope
					provider = { "n", 211193 },	-- Tyrande Whisperwind
					coord = { 36.1, 50.8, EMERALD_DREAM },
					groups = {
						i(210730),	-- Mark of the Dream Wardens
					},
				}),
				------ Chapter 3 ------
				q(76403, {	-- Mayhem Incarnate
					sourceQuests = { 76443 },	-- The Looming Cinder
					provider = { "n", 208506 },	-- Vyranoth
					coord = { 50.8, 62.7, EMERALD_DREAM },
				}),
				q(76343, {	-- Best Laid Plans
					sourceQuests = { 76403 },	-- Mayhem Incarnate
					provider = { "n", 206612 },	-- Vyranoth
					coord = { 36.8, 25.8, EMERALD_DREAM },
					groups = {
						objective(2, {	-- 0/1 A
							provider = { "o", 407586 },	-- Proto-dragon Tablet
							coord = { 37.2, 22.8, EMERALD_DREAM },
						}),
						objective(3, {	-- 0/1 B
							provider = { "o", 407589 },	-- Proto-dragon Tablet
							coord = { 34.7, 20.2, EMERALD_DREAM },
						}),
						objective(4, {	-- 0/1 C
							provider = { "o", 407594 },	-- Proto-dragon Tablet
							coord = { 36.3, 21.1, EMERALD_DREAM },
						}),
						objective(5, {	-- 0/1 D
							provider = { "o", 407587 },	-- Proto-dragon Tablet
							coord = { 36.1, 20.3, EMERALD_DREAM },
						}),
					},
				}),
				q(76342, {	-- Light 'Em Up!
					sourceQuests = { 76403 },	-- Mayhem Incarnate
					provider = { "n", 206619 },	-- Buri <Claw of Vyranoth>
					coord = { 36.8, 26.0, EMERALD_DREAM },
					groups = {
						objective(1, {	-- 0/100% Hinder Primalist forces
							providers = {
								{ "n", 206597 },	-- Flamesworn Cinderspeaker
								{ "n", 206603 },	-- Flamesworn Boulderfist
								{ "n", 209851 },	-- Flamesworn Ashblade
								{ "n", 206601 },	-- Flamesworn Stonewarden
								{ "n", 208418 },	-- Flamecrested Portalweaver <Druids of the Flame>
								{ "n", 208419 },	-- Flamecrested Portalweaver <Druids of the Flame>
								{ "n", 210999 },	-- Flamecrested Portalweaver <Overachiever>
								{ "o", 406426 },	-- Runestone
								{ "n", 212820 },	-- Cracking Sediment
								{ "n", 212822 },	-- Seething Spitfire
							},
						}),
						i(209889),	-- Chartreuse Champion's Gauntlets
						i(209883),	-- Chartreuse Champion's Sabatons
						i(209929),	-- Fearless Faerie's Boots
						i(209888),	-- Fearless Faerie's Gloves
						i(209891),	-- Spirited Stag's Handguards
						i(209928),	-- Spirited Stag's Treads
						i(209890),	-- Summer Soother's Mitts
						i(209927),	-- Summer Soother's Slippers
					},
				}),
				q(76344, {	-- Primalist Directive
					sourceQuests = {
						76343,	-- Best Laid Plans
						76342,	-- Light 'Em Up!
					},
					provider = { "n", 206619 },	-- Buri <Claw of Vyranoth>
					coord = { 36.8, 26.0, EMERALD_DREAM },
				}),
				q(76345, {	-- Finding Terro / Alex: this quest pop only when 76344 is in quest log, but not completed
					sourceQuests = { 76344 },	-- Primalist Directive
					provider = { "n", 206612 },	-- Vyranoth
					coord = { 36.8, 25.8, EMERALD_DREAM },
					groups = {
						objective(1, {	-- 0/1 Investigate Scorching Chasm
							providers = {
								{ "n", 207306 },	-- Blazing Flameheart
								{ "n", 207307 },	-- Hulking Cliffstomper
							},
							coords = {
								{ 32.4, 23.4, EMERALD_DREAM },
								{ 32.2, 25.4, EMERALD_DREAM },
							},
						}),
						objective(3, {	-- 0/1 Igneous Stonemauler slain
							provider = { "n", 210043 },	-- Igneous Stonemauler <Ascended Earth Primalist>
							coord = { 40.0, 20.2, EMERALD_DREAM },
						}),
						i(209915),	-- Perennial Pompon Pendant
						i(209916),	-- Sunrise Circlet
					},
				}),
				q(76532, {	-- Assault on the Wellspring
					sourceQuests = {
						76344,	-- Primalist Directive
						76345,	-- Finding Terro
					},
					provider = { "n", 210178 },	-- Buri <Claw of Vyranoth>
					coord = { 39.5, 22.8, EMERALD_DREAM },
				}),
				q(76348, {	-- Big Bright Beautiful Barrier
					sourceQuests = { 76532 },	-- Assault on the Wellspring
					provider = { "n", 208378 },	-- Suzska
					coord = { 27.6, 32.1, EMERALD_DREAM },
					groups = {
						objective(1, {	-- 0/6 Barrier fragments
							provider = { "o", 405607 },	-- Barrier Fragment
							coord = { 27.8, 31.0, EMERALD_DREAM },
						}),
						i(209895),	-- Chartreuse Champion's Legplates
						i(209898),	-- Fearless Faerie's Trousers
						i(209897),	-- Spirited Stag's Legguards
						i(209896),	-- Summer Soother's Leggings
					},
				}),
				q(76347, {	-- Power, Eruption, and Lies
					sourceQuests = { 76348 },	-- Big Bright Beautiful Barrier
					provider = { "n", 208725 },	-- Suzska
					coord = { 33.5, 30.3, EMERALD_DREAM },
					groups = {
						objective(1, {	-- 0/1 Lethka slain
							provider = { "n", 208740 },	-- Lethka <Claw of Vyranoth>
							coord = { 30.2, 22.4, EMERALD_DREAM },
						}),
						i(209885),	-- Chartreuse Champion's Chestplate
						i(209926),	-- Chartreuse Champion's Warhelm
						i(209894),	-- Fearless Faerie's Guise
						i(209887),	-- Fearless Faerie's Vest
						i(209886),	-- Spirited Stag's Chestguard
						i(209893),	-- Spirited Stag's Helm
						i(209884),	-- Summer Soother's Gown
						i(209892),	-- Summer Soother's Hood
					},
				}),
				q(77178, {	-- Tactical Withdrawal
					sourceQuests = { 76347 },	-- Power, Eruption, and Lies
					provider = { "n", 210733 },	-- Vyranoth
					coord = { 33.7, 25.2, EMERALD_DREAM },
					groups = {
						i(210757),	-- Scales of Remorse
					},
				}),
				------ Chapter 4 ------
				q(76327, {	-- Eye of Ysera
					sourceQuests = { 77178 },	-- Tactical Withdrawal
					provider = { "n", 206408 },	-- Ysera
					coord = { 50.8, 62.9, EMERALD_DREAM },
				}),
				q(76328, {	-- A New Brute
					sourceQuests = { 76327 },	-- Eye of Ysera
					provider = { "n", 206416 },	-- Merithra
					coord = { 52.1, 29.1, EMERALD_DREAM },
					qi = 208124,	-- The Dreamer's Essence (PQI!)
					groups = {
						objective(7, {	-- 0/1 Check in on Ysera
							provider = { "n", 206408 },	-- Ysera
							coord = { 52.8, 28.0, EMERALD_DREAM },
						}),
						i(209914),	-- Bramble Bark Band
						i(209912),	-- Luscious Leaf Loop
						i(209913),	-- Summer Sky Signet
					},
				}),
				q(78646, {	-- Fire Watch
					sourceQuests = { 76328 },	-- A New Brute
					provider = { "n", 206406 },	-- Merithra
					coord = { 52.7, 28.1, EMERALD_DREAM },
				}),
				q(76330, {	-- Disarm Specialist
					sourceQuests = { 78646 },	-- Fire Watch
					provider = { "n", 206406 },	-- Merithra
					coord = { 52.1, 24.2, EMERALD_DREAM },
					groups = {
						objective(1, {	-- 0/6 Suffusion Shaper slain
							provider = { "n", 208676 },	-- Suffusion Shaper
							coord = { 46.4, 22.0, EMERALD_DREAM },
						}),
						objective(2, {	-- 0/8 Suffusion Supplies destroyed
							provider = { "i", 208184 },	-- Dreamy Dust
						}),
					},
				}),
				q(76329, {	-- In and Out Scout
					sourceQuests = { 78646 },	-- Fire Watch
					provider = { "n", 206406 },	-- Merithra
					coord = { 52.1, 24.2, EMERALD_DREAM },
					groups = {
						i(210016),	-- Somnowl's Shroud (QI!)
						-- modID 27 bonusID 9546
						i(210236),	-- Chartreuse Champion's Cloak
						i(209917),	-- Fearless Faerie's Shroud
						i(210235),	-- Spirited Stag's Cape
						i(209918),	-- Summer Soother's Wrap
					},
				}),
				q(76334, {	-- Good Counsel
					sourceQuests = {
						76330,	-- Disarm Specialist
						76329,	-- In and Out Scout
					},
					provider = { "n", 206406 },	-- Merithra
					coords = {
						{ 52.1, 24.2, EMERALD_DREAM },
						{ 53.0, 28.1, EMERALD_DREAM },
					},
				}),
				q(76332, {	-- Putting Roots Down
					sourceQuests = { 76334 },	-- Good Counsel
					provider = { "n", 206406 },	-- Merithra
					coord = { 53.0, 28.1, EMERALD_DREAM },
					groups = {
						objective(1, {	-- 0/8 Noxious seeds planted
							provider = { "o", 404234 },	-- Tilled Soil
							coord = { 54.2, 27.9, EMERALD_DREAM },
						}),
						-- modID 27 bonusID 9546
						i(209908),	-- Chartreuse Champion's Bracers
						i(209910),	-- Fearless Faerie's Wristbands
						i(209909),	-- Spirited Stag's Cuffs
						i(209907),	-- Summer Soother's Bands
					},
				}),
				q(76331, {	-- Merithra's Gambit
					sourceQuests = { 76332 },	-- Putting Roots Down
					provider = { "n", 206406 },	-- Merithra
					coord = { 53.0, 28.1, EMERALD_DREAM },
				}),
				q(76335, {	-- Might of the Forest
					sourceQuests = { 76331 },	-- Merithra's Gambit
					provider = { "n", 206406 },	-- Merithra
					coord = { 52.9, 28.0, EMERALD_DREAM },
					groups = {
						objective(1, {	-- 0/100% Djaradin forces slain and traps activated
							providers = {
								{ "n", 208948 },	-- Zaqali Magister
								{ "n", 211756 },	-- Zaqali Portalkeeper
								{ "n", 208946 },	-- Zaqali Linebreaker
								{ "n", 208949 },	-- Zaqali Ironshield
								{ "n", 211763 },	-- Zaqali Ironshield
								{ "n", 208950 },	-- Agitated Ember
								{ "n", 211755 },	-- Moltenjaw Shalewing
								{ "n", 211651 },	-- Moltenjaw Sporebat
							},
						}),
					},
				}),
				q(76333, {	-- Triple Threat
					sourceQuests = { 76331 },	-- Merithra's Gambit
					provider = { "n", 206406 },	-- Merithra
					coord = { 52.9, 28.0, EMERALD_DREAM },
					groups = {
						objective(1, {	-- 0/1 The Anvil slain
							provider = { "n", 206478 },	-- The Anvil
							coord = { 56.8, 28.2, EMERALD_DREAM },
						}),
						objective(2, {	-- 0/1 Moltenbinder slain
							provider = { "n", 206477 },	-- Moltenbinder
							coord = { 54.2, 25.4, EMERALD_DREAM },
						}),
						objective(3, {	-- 0/1 Galok Wingslicer slain
							provider = { "n", 209047 },	-- Galok Wingslicer
							coord = { 56.6, 23.6, EMERALD_DREAM },
						}),
						-- modID 27 bonusID 9546
						i(209926),	-- Chartreuse Champion's Warhelm
						i(209894),	-- Fearless Faerie's Guise
						i(209893),	-- Spirited Stag's Helm
						i(209892),	-- Summer Soother's Hood
					},
				}),
				q(76336, {	-- Flight and Fight
					sourceQuests = {
						76335,	-- Might of the Forest
						76333,	-- Triple Threat (TODO: up without this quest, actually, dunno)
					},
					provider = { "n", 206416 },	-- Merithra
					coord = { 57.2, 26.1, EMERALD_DREAM },
					groups = {
						objective(1, {	-- 0/1 Summon your Dragonriding Mount or mount Green Dragon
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
						-- modID 27 bonusID 9546
						i(209889),	-- Chartreuse Champion's Gauntlets
						i(209888),	-- Fearless Faerie's Gloves
						i(209891),	-- Spirited Stag's Handguards
						i(209890),	-- Summer Soother's Mitts
					},
				}),
				q(76337, {	-- The Ember Still Smolders
					sourceQuests = { 76336 },	-- Flight and Fight
					provider = { "n", 206406 },	-- Merithra
					coord = { 51.9, 29.4, EMERALD_DREAM },
					groups = {
						i(210847),	-- Tears of the Eye
					},
				}),
				------ Chapter 5 ------
				q(76384, {	-- The Bloom Begins
					sourceQuests = { 76337 },	-- The Ember Still Smolders
					provider = { "n", 206896 },	-- Merithra
					coord = { 50.7, 62.8, EMERALD_DREAM },
				}),
				q(76416, {	-- Forward Unto Fire
					sourceQuests = { 76384 },	-- The Bloom Begins
					provider = { "n", 208503 },	-- Alexstrasza the Life-Binder
					coord = { 50.7, 62.8, EMERALD_DREAM },
				}),
				q(76386, {	-- A Clash of Ice and Fire
					sourceQuests = { 76416 },	-- Forward Unto Fire
					provider = { "n", 208553 },	-- Vyranoth
					coord = { 38.8, 39.1, EMERALD_DREAM },
					groups = {
						objective(2, {	-- 0/1 Calderamor slain
							provider = { "n", 207136 },	-- Calderamor
							coord = { 35.4, 40.0, EMERALD_DREAM },
						}),
						objective(3, {	-- 0/1 Ignarion slain
							provider = { "n", 209360 },	-- Ignarion
							coord = { 33.4, 40.8, EMERALD_DREAM },
						}),
						objective(4, {	-- 0/15 Wildfire forces slain
							providers = {
								{ "n", 207139 },	-- Wildfire Summoner
								{ "n", 207143 },	-- Wildfire Ironfur
								{ "n", 209200 },	-- Wildfire Primalist
								{ "n", 210626 },	-- Wildfire Elemental
								{ "n", 207141 },	-- Wildfire Scorpid
								{ "n", 207144 },	-- Wildfire Amberpaw
								{ "n", 210685 },	-- Wildfire Blazekin
							},
						}),
						i(208544),	-- Frozenheart's Wrath (QI!)
						-- modID 27 bonusID 9546
						i(209903),	-- Chartreuse Champion's Girdle
						i(209883),	-- Chartreuse Champion's Sabatons
						i(209906),	-- Fearless Faerie's Belt
						i(209929),	-- Fearless Faerie's Boots
						i(209928),	-- Spirited Stag's Treads
						i(209905),	-- Spirited Stag's Waistguard
						i(209904),	-- Summer Soother's Sash
						i(209927),	-- Summer Soother's Slippers
					},
				}),
				q(76385, {	-- Hazardous Horticulture
					sourceQuests = { 76416 },	-- Forward Unto Fire
					provider = { "n", 208551 },	-- Merithra
					coord = { 38.9, 39.0, EMERALD_DREAM },
				}),
				q(76436, {	-- A Scrap of Hope
					sourceQuests = {
						76386,	-- A Clash of Ice and Fire
						76385,	-- Hazardous Horticulture
					},
					provider = { "n", 208550 },	-- Alexstrasza the Life-Binder
					coord = { 38.7, 39.1, EMERALD_DREAM },
					groups = {
						objective(1, {	-- 0/8 Scrap of Parchment
							provider = { "i", 210023 },	-- Scrap of Parchment
							crs = {
								207087,	-- Zaqali Treesmasher
								207089,	-- Zaqali Devastator
								211058,	-- Primalist Chainmaster
							},
						}),
					},
				}),
				q(76387, {	-- Defense of the Ancients
					sourceQuests = {
						76386,	-- A Clash of Ice and Fire
						76385,	-- Hazardous Horticulture
					},
					provider = { "n", 208552 },	-- Tyrande Whisperwind
					coord = { 38.6, 39.1, EMERALD_DREAM },
					groups = {
						-- modID 27 bonusID 9546
						i(209885),	-- Chartreuse Champion's Chestplate
						i(209887),	-- Fearless Faerie's Vest
						i(209886),	-- Spirited Stag's Chestguard
						i(209884),	-- Summer Soother's Gown
					},
				}),
				q(76388, {	-- Fighting Fire With Fire
					sourceQuests = {
						76436,	-- A Scrap of Hope
						76387,	-- Defense of the Ancients
					},
					provider = { "n", 208550 },	-- Alexstrasza the Life-Binder
					coord = { 38.6, 39.0, EMERALD_DREAM },
					groups = {
						-- modID 27 bonusID 9546
						i(209895),	-- Chartreuse Champion's Legplates
						i(209898),	-- Fearless Faerie's Trousers
						i(209897),	-- Spirited Stag's Legguards
						i(209896),	-- Summer Soother's Leggings
					},
				}),
				q(76398, {	-- Aerial Supremacy
					sourceQuests = { 76388 },	-- Fighting Fire With Fire
					provider = { "n", 208567 },	-- Merithra
					coord = { 34.9, 35.4, EMERALD_DREAM },
					groups = {
						objective(1, {	-- 0/1 Summon your Dragonriding Mount or mount Green Dragon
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
					},
				}),
				q(76389, {	-- The Age of Mortals
					sourceQuests = { 76388 },	-- Fighting Fire With Fire
					provider = { "n", 208568 },	-- Tyrande Whisperwind
					coord = { 34.9, 35.3, EMERALD_DREAM },
					groups = {
						objective(1, {	-- 0/100% Empower heroes and slay enemies on the Field of Flames
							providers = {
								{ "n", 207272 },	-- Chosen of the Prophet
								{ "n", 207276 },	-- Primalist Stormchaser
								{ "n", 210121 },	-- Primalist Earthshaker
								{ "n", 210567 },	-- Firehide Proto-Dragon
								{ "n", 210668 },	-- Primalist Flamewarden
								{ "n", 212326 },	-- Primalist Flamewarden
								{ "n", 207273 },	-- Zaqali Berserker
								{ "n", 207523 },	-- Scorching Blazekin
								{ "n", 210122 },	-- Primalist Flamewarden
								{ "n", 210665 },	-- Primalist Flamewarden
								{ "n", 210669 },	-- Primalist Flamewarden
								{ "n", 212687 },	-- Primalist Earthshaker
							},
						}),
						i(208752),	-- Horn of Cenarius (QI!)
						-- modID 27 bonusID 9546
						i(209900),	-- Chartreuse Champion's Shoulderplates
						i(209899),	-- Fearless Faerie's Shoulderpads
						i(209902),	-- Spirited Stag's Epaulets
						i(209901),	-- Summer Soother's Shoulders
					},
				}),
				q(76401, {	-- Echo of the Firelands
					sourceQuests = {
						76398,	-- Aerial Supremacy
						76389,	-- The Age of Mortals
					},
					provider = { "n", 208572 },	-- Alexstrasza the Life-Binder
					coord = { 35.0, 33.5, EMERALD_DREAM },
					groups = {
						-- modID 27 bonusID 9546
						i(209923),	-- Chartreuse Champion's Blade
						i(209919),	-- Chartreuse Champion's Bulwark
						i(209937),	-- Chartreuse Champion's Gavel
						i(209938),	-- Chartreuse Champion's Greatsword
						i(209924),	-- Chartreuse Champion's Warspear
						i(209925),	-- Fearless Faerie's Dirk
						i(209922),	-- Fearless Faerie's Glaive
						i(209942),	-- Fearless Faerie's Kris
						i(209932),	-- Fearless Faerie's Mace
						i(209921),	-- Spirited Stag's Branch
						i(209934),	-- Spirited Stag's Chopper
						i(209943),	-- Spirited Stag's Claymore
						i(209941),	-- Spirited Stag's Curve
						i(209935),	-- Spirited Stag's Handaxe
						i(209933),	-- Spirited Stag's Longbow
						i(209940),	-- Spirited Stag's Spire
						i(209931),	-- Summer Soother's Cane
						i(209920),	-- Summer Soother's Implement
						i(209936),	-- Summer Soother's Mallet
						i(209939),	-- Summer Soother's Wand
					},
				}),
				------ Chapter 6 ------
				q(76402, {	-- Amirdrassil, the Dream's Hope: Fyrakk
					sourceQuests = { 76401 },	-- Echo of the Firelands
					provider = { "n", 206921 },	-- Alexstrasza the Life-Binder
					coord = { 28.0, 31.2, EMERALD_DREAM },
					groups = {
						i(210916),	-- Ember of Fyrakk [2.5k Dream Warden rep]
						i(206960),	-- Enchanted Wyrm's Dreaming Crest
					},
				}),
				q(77780, {	-- A Blossom Witnessed
					sourceQuests = { 76401 },	-- Echo of the Firelands
					qgs = {
						211634,	-- Tyrande Whisperwind
						208505,	-- Tyrande Whisperwind
					},
					coords = {
						{ 27.5, 31.4, EMERALD_DREAM },
						{ 50.8, 62.8, EMERALD_DREAM },
					},
					-- also requires kill of Fyrakk
				}),
				q(76276, {	-- A Changed Land
					sourceQuests = { 77780 },	-- A Blossom Witnessed
					provider = { "n", 206397 },	-- Merithra of the Dream
					coord = { 14.8, 55.8, OHNAHRAN_PLAINS },
					groups = {
						objective(3, {	-- 0/1 Cataloger's Film
							providers = {
								{ "i", 209806 },	-- Cataloger's Film
								{ "o", 409338 },	-- Washed-Up Pack
							},
							coord = { 21.7, 61.8, OHNAHRAN_PLAINS },
						}),
						objective(4, {	-- 0/1 Film returned to Wulferd
							provider = { "n", 206468 },	-- Cataloger Wulferd
							coord = { 21.6, 62.2, OHNAHRAN_PLAINS },
						}),
						-- modID 27 bonusID 9546
						i(209915),	-- Perennial Pompon Pendant
						i(209916),	-- Sunrise Circlet
					},
				}),
				q(77329, {	-- Auspicious Gathering
					sourceQuests = { 76276 },	-- A Changed Land
					provider = { "n", 206397 },	-- Merithra of the Dream
					coord = { 14.8, 55.8, OHNAHRAN_PLAINS },
				}),
				q(77201, {	-- A Personal Offering
					sourceQuests = { 77329 },	-- Auspicious Gathering (TODO: may be required finishing 76213 in addition?)
					provider = { "n", 208537 },	-- Tyrande Whisperwind
					coord = { 50.8, 61.4, AMIRDRASSIL },
					races = { NIGHTELF },
					groups = {
						iensemble(209604),	-- Ensemble: Raiment of Amirdrassil
					},
				}),
				q(77200, {	-- Offerings for the Well
					sourceQuests = { 77329 },	-- Auspicious Gathering
					provider = { "n", 208537 },	-- Tyrande Whisperwind
					coord = { 50.8, 61.4, AMIRDRASSIL },
					groups = {
						objective(1, {	-- 0/1 Soil of the Dreamgrove
							provider = { "i", 208221 },	-- Soil of the Dreamgrove
						}),
						objective(2, {	-- 0/1 Anaya's Pendant
							provider = { "i", 208230 },	-- Anaya's Pendant
						}),
						objective(3, {	-- 0/1 Talisman of Hope
							provider = { "i", 208231 },	-- Talisman of Hope
						}),
						objective(4, {	-- 0/1 Singed Darnassian Tabard
							provider = { "i", 208232 },	-- Singed Darnassian Tabard
						}),
					},
				}),
				q(76280, {	-- New Moon
					sourceQuests = { 77200 },	-- Offerings for the Well
					provider = { "n", 208537 },	-- Tyrande Whisperwind
					coord = { 50.8, 61.4, AMIRDRASSIL },
				}),
				q(76281, {	-- Something Worth Celebrating
					sourceQuests = { 76280 },	-- New Moon
					provider = { "n", 208537 },	-- Tyrande Whisperwind
					coord = { 50.8, 61.5, AMIRDRASSIL },
					groups = {
						objective(1, {	-- 0/1 Speak with Tyrande to join the party
							provider = { "n", 208537 },	-- Tyrande Whisperwind
							coord = { 50.8, 61.4, AMIRDRASSIL },
						}),
						objective(3, {	-- 0/12 Tables served
							provider = { "n", 210897 },	-- Table
							coord = { 53.0, 61.6, AMIRDRASSIL },
						}),
					},
				}),
				q(76282, {	-- A Disquieting Feeling
					sourceQuests = { 76280 },	-- New Moon (TODO: 76281 is required for phase?)
					provider = { "n", 209042 },	-- Kalecgos
					coord = { 54.2, 57.9, AMIRDRASSIL },
					groups = {
						objective(2, {	-- 0/1 Goat's Milk in a Skull Mug
							provider = { "i", 209316 },	-- Goat's Milk in a Skull Mug
						}),
						objective(3, {	-- 0/1 Maruukai Pale Ale
							provider = { "i", 209326 },	-- Maruukai Pale Ale
						}),
						objective(4, {	-- 0/1 Karazhan Twist
							provider = { "i", 209317 },	-- Karazhan Twist
						}),
						objective(5, {	-- 0/1 Azure Leywine
							provider = { "i", 209324 },	-- Azure Leywine
						}),
						objective(6, {	-- 0/1 Emerald Dreamtime
							provider = { "i", 209323 },	-- Emerald Dreamtime
						}),
						objective(7, {	-- 0/1 Niffen Strong-Sniffer Stout
							provider = { "i", 209322 },	-- Niffen Strong-Sniffer Stout
						}),
						objective(8, {	-- 0/1 Hornswog's Breath
							provider = { "i", 209319 },	-- Hornswog's Breath
						}),
						objective(9, {	-- 0/1 Dalaran Dazzler
							provider = { "i", 209318 },	-- Dalaran Dazzler
						}),
						objective(10, {	-- 0/1 Soil of the Dreamgrove
							provider = { "i", 208221 },	-- Soil of the Dreamgrove
						}),
						-- modID 27 bonusID 9546
						i(209914),	-- Bramble Bark Band
						i(209912),	-- Luscious Leaf Loop
						i(209913),	-- Summer Sky Signet
					},
				}),
				q(77781, {	-- A Different Enthusiasm
					sourceQuests = { 76280 },	-- New Moon (TODO: 76281 is required for phase?)
					provider = { "n", 206849 },	-- Merithra of the Dream
					coord = { 54.2, 57.9, AMIRDRASSIL },
				}),
				q(76283, {	-- Andu-falah-dor
					sourceQuests = { 76281 },	-- New Moon (TODO: 76282 & 77781 also required?)
					provider = { "n", 206849 },	-- Merithra of the Dream
					coord = { 54.2, 57.9, AMIRDRASSIL },
					groups = {
						i(210920),	-- Gift of Amirdrassil [2.5k Dream Warden rep]
					},
				}),
			}),
			-- non-story quests below for now
			q(76460, {	-- A Dragon in Hand is Worth Two in the Roost
				--[[
				sourceQuests = {
					76337,	-- The Ember Still Smolders (TODO: need to confirm)
					77887,	-- 'World Quest Unlock' (spellID 421687)
				},
				sourceQuestNumRequired = 1,
				]]--
				provider = { "n", 207350 },	-- Wrathion
				coord = { 50.8, 62.8, EMERALD_DREAM },
			}),
			q(76461, {	-- Draconic Diplomacy
				sourceQuests = { 76460 },	-- A Dragon in Hand is Worth Two in the Roost
				provider = { "n", 207350 },	-- Wrathion
				coord = { 50.8, 62.8, EMERALD_DREAM },
			}),
			q(77195, {	-- A Dragon's Eye View
				sourceQuests = { 76461 },	-- Draconic Diplomacy
				provider = { "n", 207350 },	-- Wrathion
				coords = {
					{ 33.7, 62.0, THALDRASZUS },
					{ 50.8, 62.8, EMERALD_DREAM },
				},
			}),
			q(76462, {	-- Cavern Cleaning
				sourceQuests = { 77195 },	-- A Dragon's Eye View
				provider = { "n", 207351 },	-- Vyranoth
				coord = { 61.2, 73.2, THALDRASZUS },
				groups = {
					objective(1, {	-- 0/1 Hecutta slain
						provider = { "n", 207300 },	-- Hecutta
						coord = { 62.0, 73.0, THALDRASZUS },
					}),
					objective(2, {	-- 0/5 Destroy Tarantula Eggs
						provider = { "o", 413184 },	-- Tarantula Egg
						coord = { 61.7, 73.2, THALDRASZUS },
					}),
				},
			}),
			q(77197, {	-- An Eggcellent Idea
				sourceQuests = { 76462 },	-- Cavern Cleaning
				provider = { "n", 207350 },	-- Wrathion
				coord = { 61.2, 73.1, THALDRASZUS },
			}),
			q(76463, {	-- Delectable Delicacies
				sourceQuests = { 77197 },	-- An Eggcellent Idea
				provider = { "n", 185904 },	-- Mother Elion
				coord = { 61.5, 68.7, THE_WAKING_SHORES },
				groups = {
					objective(1, {	-- 0/10 Juicy Beetle Bits
						provider = { "i", 208060 },	-- Juicy Beetle Bits
						coord = { 57.0, 70.4, THE_WAKING_SHORES },
						cr = 207567,	-- Juicy Beetle
					}),
				},
			}),
			q(77198, {	-- Home in Time for Tea
				sourceQuests = { 76463 },	-- Delectable Delicacies
				provider = { "n", 207352 },	-- Mordenaku
				coord = { 61.5, 68.7, THE_WAKING_SHORES },
				groups = {
					i(211353),	-- Roasted Ram Special
				},
			}),
			q(76464, {	-- The Thorignir
				sourceQuests = { 77198 },	-- Home in Time for Tea
				provider = { "n", 207351 },	-- Vyranoth
				coord = { 46.7, 47.8, VALDRAKKEN },
			}),
			q(76465, {	-- Dragon Keeping
				sourceQuests = { 76464 },	-- The Thorignir
				provider = { "n", 207351 },	-- Vyranoth
				coord = { 51.1, 83.8, STORMHEIM },
				maps = {
					THALDRASZUS,
					2230,	-- Halls Of Valor scenario map
					2231,	-- Halls Of Valor scenario map
				},
				groups = {
					objective(1, {	-- 0/1 Speak with Vyranoth to go to the Halls of Valor
						provider = { "n", 207351 },	-- Vyranoth <The Frozenheart>
						coord = { 61.2, 73.2, THALDRASZUS },
					}),
					i(206156),	-- Grotto Netherwing Drake (MOUNT!)
					i(210959),	-- Pact of the Netherwing
				},
			}),
			--
			q(77948, {	-- Burning Out
				--[[
				sourceQuests = {
					xx,	-- TODO: no requirement
					77887,	-- 'World Quest Unlock' (spellID 421687)
				},
				sourceQuestNumRequired = 1,
				]]--
				provider = { "n", 210196 },	-- Solarys Thorngale
				coord = { 52.0, 63.6, EMERALD_DREAM },
				groups = {
					objective(1, {	-- 0/1 Find Lyandris Thorngale
						provider = { "n", 210257 },	-- Lyandris Thorngale
						coord = { 38.0, 47.2, EMERALD_DREAM },
					}),
					objective(2, {	-- 0/1 Find Thaeldus Thorngale
						provider = { "n", 210256 },	-- Thaeldus Thorngale
						coord = { 34.4, 44.2, EMERALD_DREAM },
					}),
					objective(3, {	-- 0/1 Find Kery'nael Thorngale
						provider = { "n", 210251 },	-- Kery'nael Thorngale
						coord = { 38.8, 43.6, EMERALD_DREAM },
					}),
					i(210633),	-- Kal'andu (PET!)
				},
			}),
			q(77978, {	-- A Passed Torch
				sourceQuests = { 77948 },	-- Burning Out (if you complete Burning Out before you grab this quest, it becomes unobtainable as of 8.September.2023)
				provider = { "o", 409077 },	-- Singed Leaflet
				coord = { 38.0, 47.2, EMERALD_DREAM },
				groups = {
					objective(1, {	-- 0/6 Singed Leaflet
						providers = {
							{ "i", 209048 },	-- Singed Leaflet
							{ "o", 408809 },	-- Singed Leaflet
						},
						coords = {
							{ 34.9, 44.9, EMERALD_DREAM },
							{ 35.1, 46.6, EMERALD_DREAM },
							{ 36.4, 48.2, EMERALD_DREAM },
							{ 36.7, 45.3, EMERALD_DREAM },
							{ 36.9, 46.6, EMERALD_DREAM },
						},
					}),
					objective(2, {	-- 0/8 Druids of the Flame Slain
						providers = {
							{ "n", 206858 },	-- Smoldering Thaumaturge
							{ "n", 207101 },	-- Molten Runebear
							{ "n", 209882 },	-- Incendiary Runebear
							{ "n", 206859 },	-- Smoldering Enforcer
							{ "n", 207096 },	-- Smoldering Raven
							{ "n", 210492 },	-- Fanatical Ritualist
						},
					}),
					i(210921),	-- Bounty of the Fallen Defector
				},
			}),
			--[[ Rewards moved into two previous quests and this one removed?
			q(78096, {	-- A Silver Lining
				sourceQuests = { 77948 },	-- Burning Out
				provider = { "n", 210251 },	-- Kery'nael Thorngale
				coord = { 50.8, 63.6, EMERALD_DREAM },
			}),]]--
			--
			q(76566, {	-- The Dryad Garden
				sourceQuests = { 78904 },	-- HQT - `Local Stories Quest Unlock`
				provider = { "n", 209318 },	-- Cenarius
				coord = { 50.8, 62.1, EMERALD_DREAM },
				isBreadcrumb = true,
			}),
			q(78065, {	-- The Q'onzu Query
				sourceQuests = { 78904 },	-- HQT - `Local Stories Quest Unlock`
				provider = { "n", 209318 },	-- Cenarius
				coord = { 50.8, 62.1, EMERALD_DREAM },
			}),
			q(78163, {	-- Q'onzu's Qualification
				sourceQuests = { 78065 },	-- The Q'onzu Query
				provider = { "n", 210646 },	-- Follower of Q'onzu
				coord = { 34.7, 69.0, EMERALD_DREAM },
				groups = {
					i(211373, {	-- Bag of Many Wonders
						i(211372),	-- Q'onzu's Consolation Prize
					}),
				},
			}),
			q(78064, {	-- Q'onzu's Perception
				sourceQuests = { 78163 },	-- Q'onzu's Qualification
				provider = { "n", 210524 },	-- Q'onzu
				coord = { 34.7, 69.3, EMERALD_DREAM },
			}),
			q(78162, {	-- Q'onzu's Distraction
				sourceQuests = { 78064 },	-- Q'onzu's Perception
				provider = { "n", 210524 },	-- Q'onzu
				coord = { 34.7, 69.3, EMERALD_DREAM },
				groups = {
					objective(1, {	-- 0/8 Weakened podlings transmogrified
						provider = { "i", 210227 },	-- Q'onzu's Faerie Feather
					}),
				},
			}),
			q(78066, {	-- The Answers You've Earned
				sourceQuests = { 78162 },	-- Q'onzu's Distraction
				provider = { "n", 210524 },	-- Q'onzu
				coord = { 34.7, 69.3, EMERALD_DREAM },
				-- Note: the end of the quest makes it seem like there will be more to this questline later
				groups = {
					i(210645),	-- Feather of Friends (CI!)
					i(211374, {	-- Tangled Yarn of Secrets
						i(211377, {	-- Tangled Yarn of Secrets
							i(211378, {	-- Tangled Yarn of Secrets
								i(211379, {	-- Tangled Yarn of Secrets
									i(211380, {	-- Tangled Yarn of Secrets
										i(210950),	-- Insight of Q'onzu
									}),
								}),
							}),
						}),
					}),
				},
			}),
			--
			q(78262, {	-- It Starts With a Stone
				--[[
				sourceQuests = {
					xx,	-- TODO: no requirement?
					77887,	-- 'World Quest Unlock' (spellID 421687)
				},
				sourceQuestNumRequired = 1,
				]]--
				provider = { "n", 211328 },	-- Vaskarn
				coord = { 49.8, 61.6, EMERALD_DREAM },
				timeline = { REMOVED_10_2_6_SEASON_FOUR },
			}),
			q(78271, {	-- Dreaming of Crests
				sourceQuests = { 78262 },	-- It Starts With a Stone
				provider = { "n", 211328 },	-- Vaskarn
				coord = { 49.8, 61.6, EMERALD_DREAM },
				timeline = { REMOVED_10_2_6_SEASON_FOUR },
				groups = {
					i(210180),	-- Emerald Flightstone
					i(210917),	-- Pouch of Whelpling's Dreaming Crests
				},
			}),
			--
			q(77662, {	-- A Call to Aid
				sourceQuests = { 78904 },	-- HQT - `Local Stories Quest Unlock`
				provider = { "n", 209516 },	-- Delaryn Summermoon
				coord = { 50.1, 61.0, EMERALD_DREAM },
			}),
			q(77739, {	-- Smother the Flames
				sourceQuests = { 77662 },	-- A Call to Aid
				provider = { "n", 209083 },	-- Shandris Feathermoon
				coord = { 49.6, 46.2, EMERALD_DREAM },
				groups = {
					objective(1, {	-- 0/1 Wolf Spirit Stone
						provider = { "i", 209428 },	-- Wolf Spirit Stone
						cr = 210643,	-- Sister Eydlin
					}),
					objective(2, {	-- 0/1 Leaf Spirit Stone
						provider = { "i", 208770 },	-- Leaf Spirit Stone
						coord = { 50.6, 43.6, EMERALD_DREAM },
						cr = 210641,	-- Sister Jodnar
					}),
					objective(3, {	-- 0/1 Bear Spirit Stone
						provider = { "i", 209430 },	-- Bear Spirit Stone
						coord = { 49.4, 43.8, EMERALD_DREAM },
						cr = 210640,	-- Sister Fae'da
					}),
					objective(4, {	-- 0/1 Moon Spirit Stone
						provider = { "i", 209429 },	-- Moon Spirit Stone
						coord = { 51.2, 44.0, EMERALD_DREAM },
						cr = 210642,	-- Sister Sylasta
					}),
				},
			}),
			q(77664, {	-- One Last Step
				sourceQuests = { 77739 },	-- Smother the Flames
				provider = { "n", 209677 },	-- Shandris Feathermoon (player instance NPC)
				groups = {
					objective(1, {	-- 0/1 Raelas Firewind slain
						provider = { "n", 209152 },	-- Raelas Firewind
						coord = { 49.8, 42.8, EMERALD_DREAM },
					}),
					i(210957),	-- Rune of the Fire Druids
				},
			}),
			q(77665, {	-- Bound to You
				sourceQuests = { 77664 },	-- One Last Step
				provider = { "n", 209082 },	-- Lilian Voss
				coord = { 55.2, 42.4, EMERALD_DREAM },
				groups = {
					objective(1, {	-- 0/1 Ask Shae'lune about the stones
						provider = { "n", 209159 },	-- Shae'lune
						coord = { 55.2, 42.2, EMERALD_DREAM },
					}),
					objective(2, {	-- 0/1 Lilian Voss slain
						provider = { "n", 209332 },	-- Lilian Voss
						coord = { 51.6, 42.2, EMERALD_DREAM },
					}),
					objective(3, {	-- 0/1 Ask Cyanthesa to cleanse the stones
						provider = { "n", 209241 },	-- Cyanthesa
						coord = { 51.6, 42.2, EMERALD_DREAM },
					}),
					objective(4, {	-- 0/1 First Spirit Released
						provider = { "n", 210426 },	-- Spirit Stone
					}),
					objective(5, {	-- 0/1 Second Spirit Released
						provider = { "n", 210428 },	-- Spirit Stone
					}),
					objective(6, {	-- 0/1 Third Spirit Released
						provider = { "n", 210429 },	-- Spirit Stone
					}),
					objective(7, {	-- 0/1 Defeat the Angered Dream Spirit
						provider = { "n", 210454 },	-- Angered Dream Spirit
						coord = { 51.6, 42.2, EMERALD_DREAM },
					}),
					objective(8, {	-- 0/1 Fourth Spirit Released
						provider = { "n", 210430 },	-- Spirit Stone
					}),
				},
			}),
			q(77673, {	-- Under the Surface
				sourceQuests = { 77665 },	-- Bound to You
				provider = { "n", 209328 },	-- Lilian Voss
				coord = { 55.3, 42.3, EMERALD_DREAM },
				groups = {
					objective(1, {	-- 0/1 Clues found
						provider = { "o", 408084 },	-- Shandris's Mission Journal
						coord = { 55.4, 42.1, EMERALD_DREAM },
					}),
					objective(2, {	-- 0/1 Ask Keeper Sillas if he saw Shandris
						provider = { "n", 209161 },	-- Keeper Sillas
						coord = { 55.2, 42.2, EMERALD_DREAM },
					}),
					objective(3, {	-- 0/1 Search for more clues
						provider = { "o", 408069 },	-- Hasty Tracks
						coord = { 56.2, 45.1, EMERALD_DREAM },
					}),
					objective(4, {	-- 0/1 Follow the tracks
						provider = { "o", 411013 },	-- Confusing Tracks
						coord = { 54.0, 47.1, EMERALD_DREAM },
					}),
					objective(5, {	-- 0/1 Find more tracks
						provider = { "o", 408072 },	-- Heavy Tracks
						coord = { 52.0, 46.6, EMERALD_DREAM },
					}),
				},
			}),
			q(77674, {	-- Wounds of the Past
				sourceQuests = { 77673 },	-- Under the Surface
				provider = { "n", 209323 },	-- Lilian Voss
				coord = { 50.3, 48.0, EMERALD_DREAM },
				groups = {
					objective(1, {	-- 0/1 Speak to Shandris
						provider = { "n", 209287 },	-- Shandris Feathermoon
						coord = { 50.2, 48.0, EMERALD_DREAM },
					}),
					objective(2, {	-- 0/1 Spirit retreated
						provider = { "n", 210304 },	-- Anguished Dream Spirit
						coord = { 50.2, 48.0, EMERALD_DREAM },
					}),
				},
			}),
			q(77675, {	-- A Better Future.. Together
				sourceQuests = { 77674 },	-- Wounds of the Past
				provider = { "n", 209328 },	-- Lilian Voss
				coord = { 55.3, 42.3, EMERALD_DREAM },
				groups = {
					objective(1, {	-- 0/1 Talk to Shae'lune about the ritual
						provider = { "n", 209159 },	-- Shae'lune
						coord = { 55.2, 42.2, EMERALD_DREAM },
					}),
					objective(2, {	-- 0/2 Somnium Bark
						providers = {
							{ "i", 209050 },	-- Somnium Bark
							{ "o", 408853 },	-- Somnium Bark
						},
						coords = {
							{ 55.2, 45.3, EMERALD_DREAM },
							{ 56.0, 44.2, EMERALD_DREAM },
							{ 56.4, 45.9, EMERALD_DREAM },
						},
					}),
					objective(3, {	-- 0/5 Sleeping Glory
						providers = {
							{ "i", 209051 },	-- Sleeping Glory
							{ "o", 408855 },	-- Sleeping Glory
						},
						coords = {
							{ 55.4, 45.4, EMERALD_DREAM },
							{ 56.1, 44.3, EMERALD_DREAM },
							{ 56.7, 46.1, EMERALD_DREAM },
						},
					}),
					objective(4, {	-- 0/1 Ritual Remedy
						providers = {
							{ "i", 209054 },	-- Ritual Remedy
							{ "o", 408862 },	-- Moon Water Ritual Bowl
						},
						coord = { 55.2, 42.3, EMERALD_DREAM },
					}),
					objective(5, {	-- 0/1 Help Shandris drink the remedy
						provider = { "n", 209324 },	-- Shandris Feathermoon
						coord = { 55.2, 42.2, EMERALD_DREAM },
					}),
					i(208937),	-- A Muddy Journal
					i(211366),	-- Drops of Moon Water
				},
			}),
			--
			q(77316, {	-- Trouble at the Tree
				sourceQuests = { 78904 },	-- HQT - `Local Stories Quest Unlock`
				provider = { "n", 208669 },	-- Lady Moonberry
				coord = { 49.8, 62.5, EMERALD_DREAM },
				groups = {
					objective(1, {	-- 0/6 Very Important Tree Supplies
						provider = { "i", 208977 },	-- Very Important Tree Supplies
						crs = {
							208718,	-- Sneaky Spriggan
							208721,	-- Scheming Spriggan
						},
					}),
				},
			}),
			q(77317, {	-- Hatted Hibernation
				sourceQuests = { 77316 },	-- Trouble at the Tree
				provider = { "n", 208669 },	-- Lady Moonberry
				coord = { 49.8, 62.5, EMERALD_DREAM },
				qi = 208985,	-- Silly Hat (PQI!)
				groups = {
					objective(4, {	-- 0/2 Cat Druid
						provider = { "n", 210314 },	-- Dreaming Druid
						coord = { 51.2, 63.4, EMERALD_DREAM },
					}),
					objective(5, {	-- 0/2 Bear Druid
						provider = { "n", 210315 },	-- Dreaming Druid
						coord = { 50.8, 62.0, EMERALD_DREAM },
					}),
					objective(6, {	-- 0/1 Moose Druid
						provider = { "n", 210316 },	-- Dreaming Druid
						coord = { 51.2, 62.0, EMERALD_DREAM },
					}),
				},
			}),
			q(77318, {	-- Merithra Says
				sourceQuests = { 77317 },	-- Hatted Hibernation
				provider = { "n", 208669 },	-- Lady Moonberry
				coord = { 49.8, 62.5, EMERALD_DREAM },
				groups = {
					objective(1, {	-- 0/1 Get Merithra disguise from Lady Moonberry
						provider = { "n", 208669 },	-- Lady Moonberry
						coord = { 49.8, 62.4, EMERALD_DREAM },
					}),
					iensemble(210996),	-- Moonberry's Many Mischief Makers
					i(210997),	-- Spare Party Hat
				},
			}),
			--
			q(77896, {	-- A Sleepy Search
				sourceQuests = { 78904 },	-- HQT - `Local Stories Quest Unlock`
				provider = { "n", 210133 },	-- Icarius
				coord = { 50.3, 63.4, EMERALD_DREAM },
			}),
			q(77911, {	-- Build-A-Blanket
				sourceQuests = { 77896 },	-- A Sleepy Search
				provider = { "n", 210164 },	-- Thaalean
				coord = { 58.1, 77.3, EMERALD_DREAM },
				groups = {
					objective(1, {	-- 0/6 Velvety Lasher Leaves
						provider = { "i", 208930 },	-- Velvety Lasher Leaves
						crs = {
							210185,	-- Enraged Velvet Lasher
							210186,	-- Enraged Velveteen Lasher
						},
					}),
				},
			}),
			q(77922, {	-- Fluffy Filler Retrieval
				sourceQuests = { 77896 },	-- A Sleepy Search
				provider = { "n", 210164 },	-- Thaalean
				coord = { 58.1, 77.3, EMERALD_DREAM },
				groups = {
					objective(1, {	-- 0/8 Silky Sage
						providers = {
							{ "i", 208931 },	-- Silky Sage
							{ "o", 408130 },	-- Voluptuous Vines
						},
						coords = {
							{ 57.2, 79.5, EMERALD_DREAM },
							{ 57.6, 80.5, EMERALD_DREAM },
							{ 58.2, 79.4, EMERALD_DREAM },
							{ 58.2, 79.5, EMERALD_DREAM },
							{ 58.6, 81.1, EMERALD_DREAM },
							{ 58.8, 79.2, EMERALD_DREAM },
							{ 59.8, 78.7, EMERALD_DREAM },
							{ 60.0, 81.0, EMERALD_DREAM },
							{ 60.3, 80.3, EMERALD_DREAM },
							{ 61.0, 79.4, EMERALD_DREAM },
							{ 61.3, 81.2, EMERALD_DREAM },
							{ 61.6, 80.3, EMERALD_DREAM },
						},
					}),
				},
			}),
			q(77955, {	-- Heated Hearthstone Hustle
				sourceQuests = {
					77911,	-- Build-A-Blanket
					77922,	-- Fluffy Filler Retrieval
				},
				provider = { "n", 210164 },	-- Thaalean
				coord = { 58.1, 77.3, EMERALD_DREAM },
				groups = {
					objective(1, {	-- 0/1 Heated Hearthstone
						provider = { "i", 208949 },	-- Heated Hearthstone
						coord = { 59.8, 69.6, EMERALD_DREAM },
						cr = 210235,	-- The Stonewarmer
					}),
				},
			}),
			q(77958, {	-- Sleepy Druid in Emerald Dream
				sourceQuests = { 77955 },	-- Heated Hearthstone Hustle
				provider = { "n", 210164 },	-- Thaalean
				coord = { 58.1, 77.3, EMERALD_DREAM },
				groups = {
					i(210864),	-- Improvised Leafbed (TOY!)
					i(210952),	-- Spare Heated Hearthstone
				},
			}),
			--
			q(76567, {	-- Grousing Garden
				sourceQuests = { 76566 },	-- The Dryad Garden
				provider = { "n", 207779 },	-- Ethidris Creekward
				coord = { 53.7, 74.6, EMERALD_DREAM },
			}),
			q(76568, {	-- Pineshrew Panic
				-- sourceQuests = { 76566 },	-- The Dryad Garden
				provider = { "n", 207779 },	-- Ethidris Creekward
				coord = { 53.7, 74.6, EMERALD_DREAM },
				groups = {
					objective(1, {	-- 0/20 Pineshrew seeds shaken
						provider = { "n", 207788 },	-- Pineshrew Seedsnatcher
						coord = { 54.2, 76.2, EMERALD_DREAM },
					}),
					objective(3, {	-- 0/1 Big Snaggleclaw retrieved
						provider = { "n", 209291 },	-- Big Snaggleclaw
						coord = { 54.0, 77.2, EMERALD_DREAM },
					}),
					objective(4, {	-- 0/1 Tell Ethidris about the dryad
						provider = { "n", 207779 },	-- Ethidris Creekward
						coord = { 53.8, 74.6, EMERALD_DREAM },
					}),
				},
			}),
			q(76569, {	-- Druid-Guardian Conference
				sourceQuests = { 76568 },	-- Pineshrew Panic
				provider = { "n", 207779 },	-- Ethidris Creekward
				coord = { 53.7, 74.6, EMERALD_DREAM },
				-- TODO: Might also require 76567
				groups = {
					i(211371),	-- Dryad-Keeper Credentials
				}
			}),
			q(76570, {	-- The Family Business
				sourceQuests = { 76569 },	-- Druid-Guardian Conference
				provider = { "n", 207779 },	-- Ethidris Creekward
				coord = { 53.7, 74.6, EMERALD_DREAM },
				groups = {
					objective(1, {	-- 0/6 Lasher Heart
						provider = { "i", 208732 },	-- Lasher Heart
						crs = {
							207809,	-- Sickly Lasher
							207997,	-- Meddling Podling
							210210,	-- Surging Podling
							221025,	-- Meddling Podling
							221028,	-- Sickly Lasher
						},
					}),
				},
			}),
			q(76571, {	-- Growth Experience
				sourceQuests = { 76569 },	-- Druid-Guardian Conference
				provider = { "n", 207781 },	-- Melyrine Petalshade
				coord = { 53.8, 74.5, EMERALD_DREAM },
				groups = {
					objective(1, {	-- 0/5 Flowers grown
						provider = { "o", 404664 },	-- Prepared Soil
						coord = { 58.3, 73.0, EMERALD_DREAM },
					}),
				},
			}),
			q(76572, {	-- A Poisonous Promotion
				sourceQuests = {
					76570,	-- The Family Business
					76571,	-- Growth Experience
				},
				provider = { "n", 210813 },	-- Dionaessa (player instanced NPC)
				groups = {
					objective(1, {	-- 0/1 Sickened Growth slain
						provider = { "n", 207926 },	-- Sickened Growth
						coord = { 58.2, 72.2, EMERALD_DREAM },
					}),
				},
			}),
			q(77802, {	-- What Do I Call You?
				sourceQuests = { 76572 },	-- A Poisonous Promotion
				provider = { "n", 209788 },	-- Dionaessa
				coord = { 53.8, 74.6, EMERALD_DREAM },
				groups = {
					i(210958),	-- Crown of the Dryad Guardian
				},
			}),
			--
			q(77310, {	-- Memory of the Dreamer
				sourceQuests = { 78904 },	-- HQT - `Local Stories Quest Unlock`
				provider = { "n", 210022 },	-- Keeper Adranas
				coord = { 58.7, 23.9, EMERALD_DREAM },
			}),
			q(77311, {	-- Healing Helper
				sourceQuests = { 77310 },	-- Memory of the Dreamer
				provider = { "n", 208713 },	-- Alexstrasza the Life-Binder
				coord = { 58.6, 23.9, EMERALD_DREAM },
				groups = {
					objective(1, {	-- 0/1 Root Restoration Fruit
						providers = {
							{ "i", 208884 },	-- Root Restoration Fruit
							{ "o", 408066 },	-- Root Restoration Fruit
						},
						coord = { 58.6, 24.3, EMERALD_DREAM },
					}),
				},
			}),
			q(77312, {	-- Nature Persists
				sourceQuests = { 77311 },	-- Healing Helper
				provider = { "n", 208713 },	-- Alexstrasza the Life-Binder
				coord = { 58.6, 23.9, EMERALD_DREAM },
				groups = {
					objective(1, {	-- 0/6 Sprouted Seedling
						providers = {
							{ "i", 208676 },	-- Sprouted Seedling
							{ "o", 406895 },	-- Violet Forget-Me-Not
						},
					}),
				},
			}),
			q(77313, {	-- A Solemn Summons
				sourceQuests = { 77311 },	-- Healing Helper
				provider = { "n", 208714 },	-- Ysera
				coord = { 58.6, 23.8, EMERALD_DREAM },
				groups = {
					objective(2, {	-- 0/1 Admiral Peppers summoned
						provider = { "n", 209390 },	-- Admiral Peppers
						coord = { 55.2, 28.4, EMERALD_DREAM },
					}),
					objective(3, {	-- 0/1 Sprucecrown summoned
						provider = { "n", 209394 },	-- Sprucecrown
						coord = { 52.4, 24.4, EMERALD_DREAM },
					}),
					objective(4, {	-- 0/1 Alfie summoned
						provider = { "n", 209407 },	-- Alfie Turner
						coord = { 56.8, 29.4, EMERALD_DREAM },
					}),
					objective(5, {	-- 0/1 Adranas summoned
						provider = { "n", 209398 },	-- Keeper Adranas
						coord = { 57.6, 28.0, EMERALD_DREAM },
					}),
					objective(6, {	-- 0/1 Talathar summoned
						provider = { "n", 208730 },	-- Talathar Brightsong
						coord = { 57.0, 26.2, EMERALD_DREAM },
					}),
					objective(7, {	-- 0/1 Rani summoned
						provider = { "n", 209405 },	-- Rani
						coord = { 52.8, 25.4, EMERALD_DREAM },
					}),
				},
			}),
			q(77314, {	-- Requiem in a Dream
				sourceQuests = {
					77312,	-- Nature Persists
					77313,	-- A Solemn Summons
				},
				provider = { "n", 208714 },	-- Ysera
				coord = { 58.6, 23.8, EMERALD_DREAM },
				groups = {
					objective(2, {	-- 0/1 Tilled Earth 01
						provider = { "o", 409722 },	-- Tilled Earth
						coord = { 58.7, 23.9, EMERALD_DREAM },
					}),
					objective(3, {	-- 0/1 Tilled Earth 02
						provider = { "o", 409728 },	-- Tilled Earth
						coord = { 58.9, 23.9, EMERALD_DREAM },
					}),
					objective(4, {	-- 0/1 Tilled Earth 03
						provider = { "o", 409729 },	-- Tilled Earth
						coord = { 58.7, 23.8, EMERALD_DREAM },
					}),
					objective(5, {	-- 0/1 Tilled Earth 04
						provider = { "o", 409730 },	-- Tilled Earth
						coord = { 58.9, 23.8, EMERALD_DREAM },
					}),
					objective(6, {	-- 0/1 Tilled Earth 05
						provider = { "o", 409732 },	-- Tilled Earth
						coord = { 58.8, 23.7, EMERALD_DREAM },
					}),
					objective(7, {	-- 0/1 Tilled Earth 06
						provider = { "o", 409733 },	-- Tilled Earth
						coord = { 58.8, 24.0, EMERALD_DREAM },
					}),
					i(210954),	-- Sprout of Rebirth
				},
			}),
			q(77315, {	-- Ancient Memories
				sourceQuests = { 77314 },	-- Requiem in a Dream
				provider = { "n", 208714 },	-- Ysera
				coord = { 58.6, 23.8, EMERALD_DREAM },
				groups = {
					objective(1, {	-- 0/1 Lingering Torment slain
						provider = { "n", 209564 },	-- Lingering Torment
						coord = { 54.8, 18.2, EMERALD_DREAM },
					}),
					i(211370),	-- Branch of Gracus
				},
			}),
			q(78041, {	-- Sky Mother's Ire
				sourceQuests = { 78066 },	-- The Answers You've Earned
				provider = { "n", 209318 },	-- Cenarius
				coord = { 50.8, 62.1, EMERALD_DREAM },
			}),
			q(78042, {	-- Aviana's Assessment
				sourceQuests = { 78041 },	-- Sky Mother's Ire
				provider = { "n", 210587 },	-- Aviana
				coord = { 65.8, 37.6, EMERALD_DREAM },
				groups = {
					objective(1, {	-- 0/20 Bloodied Armor Scrap
						provider = { "i", 209875 },	-- Bloodied Armor Scrap
						crs = {
							210591,	-- Searing Herbalist
							210592,	-- Searing Rootguard
						},
					}),
					i(208775),	-- Ashphodel Research Notes (QI!)
				},
			}),
			q(78043, {	-- Q'Onzu's Quandary
				sourceQuests = { 78041 },	-- Sky Mother's Ire
				provider = { "n", 210585 },	-- Q'onzu <Loa of Change>
				coord = { 65.9, 37.8, EMERALD_DREAM },
				groups = {
					objective(1, {	-- 0/5 Dreamkin intel gathered
						provider = { "n", 210679 },	-- Flame-Disguised Dreamkin <Friend of Q'onzu>
						coord = { 60.8, 44.0, EMERALD_DREAM },
					}),
					objective(2, {	-- 0/1 Mark of Q'onzu
						provider = { "i", 209952 },	-- Mark of Q'onzu
					}),
				},
			}),
			q(77788, {	-- Ashphodel Research Notes
				sourceQuests = { 78041 },	-- Sky Mother's Ire / or Aviana's Assessment
				qs = 208775,	-- Ashphodel Research Notes (QS!)
				-- coord = { 65.9, 37.8, EMERALD_DREAM },
				groups = {
					objective(1, {	-- 0/1 Sample of Cinder Pollen
						providers = {
							{ "i", 210453 },	-- Sample of Cinder Pollen
							{ "o", 410764 },	-- Sample of Cinder Pollen
						},
						coord = { 60.9, 44.9, EMERALD_DREAM },
					}),
					objective(2, {	-- 0/1 Show Q'onzu the pollen and the research notes
						provider = { "i", 208775 },	-- Ashphodel Research Notes
						crs = {
							210591,	-- Searing Herbalist
							210592,	-- Searing Rootguard
						},
					}),
					i(211395),	-- Ashphodel Research Notes (QI!)
					--
					i(210951),	-- Treacherous Research Notes
				},
			}),
			q(78044, {	-- Appalling Pollen
				sourceQuests = {
					78042,	-- Aviana's Assessment
					78043,	-- Q'Onzu's Quandary
					77788,	-- Ashphodel Research Notes
				},
				provider = { "n", 210585 },	-- Q'onzu <Loa of Change>
				coord = { 65.9, 37.8, EMERALD_DREAM },
				groups = {
					i(210176),	-- Q'onzu's Vision Charm (QI!)
				},
			}),
			q(78045, {	-- Uproot the Cause
				sourceQuests = {
					78042,	-- Aviana's Assessment
					78043,	-- Q'Onzu's Quandary
					77788,	-- Ashphodel Research Notes
				},
				provider = { "n", 210587 },	-- Aviana
				coord = { 65.8, 37.6, EMERALD_DREAM },
				groups = {
					objective(1, {	-- 0/8 Uprooted Ashphodel
						providers = {
							{ "i", 210136 },	-- Uprooted Ashphodel
							{ "o", 410244 },	-- Burning Ashphodel
						},
					}),
				},
			}),
			q(78046, {	-- Overseer Oversight
				sourceQuests = {
					78044,	-- Appalling Pollen
					78045,	-- Uproot the Cause
				},
				provider = { "n", 210587 },	-- Aviana
				coord = { 65.8, 37.6, EMERALD_DREAM },
				groups = {
					objective(1, {	-- 0/1 Overseer Chardryn slain
						provider = { "n", 210912 },	-- Overseer Chardryn
						coord = { 63.4, 38.4, EMERALD_DREAM },
					}),
					i(211369),	-- Charred Staff of the Overseer
					-- i(210663),	-- Circle of Nature's Youth (COSMETIC!)
				},
			}),
			--
			q(78381, {	-- Dreams Unified
				sourceQuests = {
					77283,	-- A Multi-Front Battle
					77887,	-- 'World Quest Unlock' (spellID 421687)
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 208669 },	-- Lady Moonberry
				coord = { 49.8, 62.5, EMERALD_DREAM },
				groups = {
					objective(1, {	-- 0/1 Splintered Spark of Dreams
						provider = { "i", 208396 },	-- Splintered Spark of Dreams
					}),
					i(208396),	-- Splintered Spark of Dreams
				},
			}),
			-- Sprout weekly?
			q(77677, {	-- Some Water...
				description = DISMOUNT_AND_CLICK_THROUGH_DIALOGUE_TO_OBTAIN_QUEST_DESCRIPTION,
				-- sourceQuests = {
				-- 	77283,	-- A Multi-Front Battle
				-- 	77887,	-- 'World Quest Unlock' (spellID 421687)
				-- },
				-- sourceQuestNumRequired = 1,
				provider = { "n", 209292 },	-- Sprout
				coord = { 48.6, 67.8, EMERALD_DREAM },
				groups = {
					objective(6, {	-- 0/1 Unfilled Bucket
						provider = { "i", 208779 },	-- Unfilled Bucket
					}),
					objective(7, {	-- 0/1 Filled Bucket
						provider = { "i", 208780 },	-- Filled Bucket
					}),
				},
			}),
			q(78398, {	-- A Dash of Minerals...
				sourceQuests = { 77677 },	-- Some Water...
				qgs = {
					209571,	-- Professor Ash <Herbalism Trainer>
					208337,	-- Professor Ash <Herbalism Trainer>
				},
				coord = { 48.7, 68.0, EMERALD_DREAM },
				groups = {
					objective(1, {	-- 0/5 Fish Bones
						provider = { "i", 210457 },	-- Fish Bones
						coord = { 50.6, 28.4, EMERALD_DREAM },
						cr = 209580,	-- Fathomless Lurker
					}),
				},
			}),
			q(77697, {	-- The Right Food...
				sourceQuests = { 78398 },	-- A Dash of Minerals...
				provider = { "n", 209458 },	-- Dewy Sapling
				coord = { 48.6, 67.8, EMERALD_DREAM },
				groups = {
					objective(8, {	-- 0/5 Tel'Abim Banana
						provider = { "i", 4537 },	-- Tel'Abim Banana
					}),
					objective(9, {	-- 0/5 Lasher Plant Matter
						provider = { "i", 208644 },	-- Lasher Plant Matter
						crs = {
							207809,	-- Sickly Lasher
							208750,	-- Verdant Emerald Lasher
							210185,	-- Enraged Velvet Lasher
							210186,	-- Enraged Velveteen Lasher
							210771,	-- Fenblossom Lasher
							210772,	-- Fenblossom Lashling
							210893,	-- Thornwhip Lasher
							221028,	-- Sickly Lasher
						},
					}),
					objective(10, {	-- 0/1 Ash's Recipes to Delight and Nourish Your Plant Pals
						provider = { "i", 208757 },	-- Ash's Recipes to Delight and Nourish Your Plant Pals
					}),
					objective(11, {	-- 0/1 Combined Fertilizer Ingredients
						provider = { "i", 208646 },	-- Combined Fertilizer Ingredients
					}),
					objective(13, {	-- 0/1 Primed Emerald Dream Fertilizer (QI!)
						cost = {{ "i", 208647, 1 }},	-- Primed Emerald Dream Fertilizer (QI!)
					}),
					i(208644, {	-- Lasher Plant Matter (QI!)
						providers = {
							{ "n", 210772 },	-- Fenblossom Lashling
							{ "n", 208750 },	-- Verdant Emerald Lasher
						},
						coord = { 57.7, 55.4, EMERALD_DREAM },
					}),
					o(408997, {	-- Turtle Egg
						coords = {
							{ 43.5, 80.9, EMERALD_DREAM },
							{ 43.1, 79.6, EMERALD_DREAM },
							{ 43.0, 77.2, EMERALD_DREAM },
						},
						groups = {
							i(209416),	-- Turtle Eggshell Shards (QI!)
						},
					}),
					i(208646, {	-- Combined Fertilizer Ingredients (QI!)
						cost = {
							{ "i", 4537, 5 },	-- 5x Tel'Abim Banana / @ 49.6, 61.6, 2200
							{ "i", 209416, 3 },	-- 3x Turtle Eggshell Shards / @ 41.9, 76.0, 2200 from objectID 408997 (Turtle Egg)
							{ "i", 208644, 5 },	-- 5x Lasher Plant Matter / @ active Emerald Frenzy from any lasher
						},
					}),
					i(208647, {	-- Primed Emerald Dream Fertilizer (QI!)
						description = TAKES_DAYS_TO_TURN_INTO_THIS_DESCRIPTION,
						cost = { { "i", 208646, 1 } },	-- Combined Fertilizer Ingredients (QI!)
					}),
				},
			}),
			q(77711, {	-- And a Pinch of Magic
				sourceQuests = { 77697 },	-- The Right Food...
				provider = { "n", 209571 },	-- Professor Ash
				coord = { 48.7, 68.0, EMERALD_DREAM },
				groups = {
					i(208705),	-- Druidic Totem (QI!)
				},
			}),
			q(77762, {	-- A Little Hope is Never without Worth
				sourceQuests = { 77711 },	-- And a Pinch of Magic
				provider = { "n", 209571 },	-- Professor Ash
				coord = { 48.7, 68.0, EMERALD_DREAM },
				groups = {
					i(211131),	-- Delicately Curated Blossoms [750 Dream Warden rep]
					i(210774),	-- Ochre Dreamtalon (MOUNT!)
				},
			}),
			n(BONUS_OBJECTIVES, {
				-- from 'big' rares bonus objective
				i(211303),	-- Dryad's Supply Pouch
				--
				q(78890, {	-- Emerald Frenzy
					-- sourceQuests = {  },	-- ?
					coord = { 55.5, 50.0, EMERALD_DREAM },	-- 47.1, 30.3
					repeatable = true,
				}),
				-- probably move big rares here, since they have seems like weekly lockout?
			}),
		}),
	},
});
root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.DF, {
	m(DRAGON_ISLES, {
		m(EMERALD_DREAM, {
			n(QUESTS, {
				timeline = { ADDED_10_2_0 },
				groups = {
					-- pop during main story
					q(77413),	-- Shandris's Scouting Report (itemID 208181) (spellID 418275)
					q(77572),	-- 'Make player eligible for superbloom' (spellID 425375)
					q(77887),	-- 'World Quest Unlock' (spellID 421687)
					q(78904),	-- 'Local Stories Quest Unlock' (spellID 429258) (after qID 77178 'Tactical Withdrawal')
					------ Stay awhile and listen ------ (TODO upgrade to proper HQT in Emerald Dream)
					hqt(77769),	-- 'Stay a while and listen' Delaryn Summermoon (n: 206930) during qID 76281 (Something Worth Celebrating)
					hqt(77768),	-- 'Stay a while and listen' Tyrande Whisperwind (n: 206402) during qID 76281 (Something Worth Celebrating)
					hqt(77771),	-- 'Stay a while and listen' Lady Jaina Proudmoore (n: 206943) during qID 76281 (Something Worth Celebrating)
					hqt(77770),	-- 'Stay a while and listen' Lady Jaina Proudmoore (n: 209610) during qID 76283 (Andu-falah-dor)
					hqt(77772),	-- 'Stay a while and listen' Watcher Koranos (n: 209334) during qID 76283 (Andu-falah-dor)
					-- Dryad Garden
					q(77808),	-- Quest "What Do I Call You?": Pick the title of "Mother"
					q(77809),	-- Quest "What Do I Call You?": Pick the title of "Father"
					q(77810),	-- Quest "What Do I Call You?": Pick the title of "Commander"
					q(77811),	-- Quest "What Do I Call You?": Pick the title of "Guardian"
					-- Require Legion Class Hall (and seems like completely finished quest chain from it?) for each unique class line (otherwise there will be only 4 above)
					q(77834),	-- Quest "What Do I Call You?": Pick the title of "Archdruid" (druid)
					q(78238),	-- Quest "What Do I Call You?": Pick the title of "Archmage" (mage)
					q(78235),	-- Quest "What Do I Call You?": Pick the title of "Battlelord" (warrior)
					q(77812),	-- Quest "What Do I Call You?": Pick the title of "Deathlord"(dk)
					-- q(),	-- Quest "What Do I Call You?": Pick the title of "Farseer" (shaman)
					q(78258),	-- Quest "What Do I Call You?": Pick the title of "Grandmaster" (monk)
					q(78246),	-- Quest "What Do I Call You?": Pick the title of "High Priest" (priest)
					q(78257),	-- Quest "What Do I Call You?": Pick the title of "Highlord" (paladin)
					-- q(),	-- Quest "What Do I Call You?": Pick the title of "Huntmaster" (hunter)
					-- q(),	-- Quest "What Do I Call You?": Pick the title of "Illidari" (dh, doesn't exist?)
					-- q(),	-- Quest "What Do I Call You?": Pick the title of "Master Assassin" (rogue, doesn't exist?)
					-- q(),	-- Quest "What Do I Call You?": Pick the title of "Netherlord" (warlock)
					q(78259),	-- Quest "What Do I Call You?": Pick the title of "Shadowbane" (rogue)
					-- q(),	-- Quest "What Do I Call You?": Pick the title of "Slayer" (dh?)
					--
					q(78977),	-- pop after finishing qID 78890 (Emerald Frenzy) first time (daily), seems like it is fired when give you reward
					-- Sprout
					q(77712),	-- talk with Smoldering Sprout (n: 209253) first time which transform itself into Blackened Sprout
					q(77713),	-- talk with Blackened Sprout (n: 209468) transform itself into Sprout (n: 209292) and unlock quests
					q(77717),	-- lockout after turn in quest and flower show timer (progress bar)
					q(77767),	-- after turn in qID 77711 (And a Pinch of Magic), when Professor Ash come to flower (spellIDs 421103 & 420717)
					q(77759),	-- after turn in qID 77711 (And a Pinch of Magic), when animation start pop around flower (spellID 420720)
					--
				},
			}),
		}),
	}),
}));
