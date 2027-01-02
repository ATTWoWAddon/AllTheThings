---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Currently all covenant assault quests show up in /attwq.
-- Because each 'world quest' is used as a header, this makes the entirety of possible covenant assault contents show up in /attwq.
-- This is good AND bad, in the sense that it shows you "hey, there is stuff you are missing here" but it's not necessarily clear that we do not know whether or not the stuff is up.
-- You can't see which quests are available in the assault until after you start it, which means there's no way to get the actually active assault quests *only* to show up in /attwq.
-- The choice is basically "show everything" or "show only that the assault is up and no other information." My preference is to show everything.
-- Perhaps a compromise would be to add a description on each header explaining this but my brain is not functional enough atm to figure out what that description should say.

-- Descriptions used by this file.
local CAN_BE_REWARDED_FROM_ANY_MAW_ASSAULT_DESCRIPTION = createLocalizationString({
	readable = "Can be rewarded from any Maw Assault.",
	constant = "CAN_BE_REWARDED_FROM_ANY_MAW_ASSAULT_DESCRIPTION",
	export = true,
	text = {
		en = "Can be rewarded from any Maw Assault.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "任意噬渊突袭均可奖励此物品。",
		-- TODO: tw = "",
	},
});
local SPEAK_TO_ORATOR_KLOE_AND_TELL_HER_YOU_DESCRIPTION = createLocalizationString({
	readable = "Speak to Orator Kloe and tell her you will help find the missing Vulpin. Follow the foo...",
	constant = "SPEAK_TO_ORATOR_KLOE_AND_TELL_HER_YOU_DESCRIPTION",
	export = true,
	text = {
		en = "Speak to Orator Kloe and tell her you will help find the missing Vulpin. Follow the footprints and reassure Sly 3 times (over the course of 3 Kyrian Assaults) to earn the achievement and pet.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "与演说者克洛伊对话，告诉她你会帮忙寻找失踪的灵狐。沿着脚印前进，并安抚斯莱3次（需要经历3次格里恩突袭），即可获得成就和宠物。",
		-- TODO: tw = "",
	},
});
local THERE_ARE_A_FEW_MAWSWORN_CACHES_THAT_ARE_DESCRIPTION = createLocalizationString({
	readable = "There are a few Mawsworn Caches that are accessible just via grappling, but this achiev...",
	constant = "THERE_ARE_A_FEW_MAWSWORN_CACHES_THAT_ARE_DESCRIPTION",
	export = true,
	text = {
		en = "There are a few Mawsworn Caches that are accessible just via grappling, but this achievement is much easier to complete when using the Overcharged Centurion from the |cFF349cffPutting A Plan Together|r quest.\n\nUse the Centurion's |cFFFFFFFFPurestep Ascension|r ability to scale walls and get to the Mawsworn Caches.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "有一些渊誓宝箱单靠抓钩就能到达，但使用任务|cFF349cff《携手制定计划》|r中的过载百夫长会让这个成就容易得多。\n\n使用百夫长的|cFFFFFFFF净步飞升|r技能翻越墙壁，到达渊誓宝箱处。",
		-- TODO: tw = "",
	},
});
local MAD_MAW_CONSTRUCT_WILL_SPAWN_IN_OR_AROUND_DESCRIPTION = createLocalizationString({
	readable = "Mad Maw Construct will spawn in or around Perdition Hold once you've looted another Qua...",
	constant = "MAD_MAW_CONSTRUCT_WILL_SPAWN_IN_OR_AROUND_DESCRIPTION",
	export = true,
	text = {
		en = "Mad Maw Construct will spawn in or around Perdition Hold once you've looted another |cFF1eff00Quartered Ancient Ring|r. Once it spawns, you have a short amount of time to kill it before it despawns.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在拾取另一块|cFF1eff00四分之一枚远古戒指|r后，疯狂的噬渊构造体会在破灭堡内或周边刷新。它刷新后，你只有很短的时间在它消失前将其击杀。",
		-- TODO: tw = "",
	},
});
local THIS_RING_CAN_BE_FOUND_IN_PERDITION_HOLD_DESCRIPTION = createLocalizationString({
	readable = "This ring can be found in Perdition Hold once you've looted another Quartered Ancient R...",
	constant = "THIS_RING_CAN_BE_FOUND_IN_PERDITION_HOLD_DESCRIPTION",
	export = true,
	text = {
		en = "This ring can be found in Perdition Hold once you've looted another |cFF1eff00Quartered Ancient Ring|r.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在拾取另一块|cFF1eff00四分之一枚远古戒指|r后，可以在破灭堡找到这枚指环。",
		-- TODO: tw = "",
	},
});
local THIS_ITEM_WILL_START_DROPPING_DURING_OR_AFTER_DESCRIPTION = createLocalizationString({
	readable = "This item will start dropping during or after the quest Putting A Plan Together.",
	constant = "THIS_ITEM_WILL_START_DROPPING_DURING_OR_AFTER_DESCRIPTION",
	export = true,
	text = {
		en = "This item will start dropping during or after the quest |cFF349cffPutting A Plan Together|r.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "该物品会在任务|cFF349cff《携手制定计划》|r进行期间或完成后开始掉落。",
		-- TODO: tw = "",
	},
});
local THE_THINGS_IN_THIS_SECTION_ARE_ONLY_ACCESSIBLE_EEA1A_DESCRIPTION = createLocalizationString({
	readable = "The things in this section are only accessible when you are in the Rift, a version of t...",
	constant = "THE_THINGS_IN_THIS_SECTION_ARE_ONLY_ACCESSIBLE_EEA1A_DESCRIPTION",
	export = true,
	text = {
		en = "The things in this section are only accessible when you are in the Rift, a version of the Maw populated by shades.\n\nIn Korthia, this phase can be accessed by using a |cFF1eff00Repaired Riftkey|r on a |cFFFFFFFFMaw Rift|r. To get there in the Maw, you can either walk to the Maw after entering a |cFFFFFFFFMaw Rift|r in Korthia, or use the |cFFFFFFFFUnbalanced Riftstone|r from the Night Fae covenant assault quest |cFF349cffA Shady Place|r.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "本节中的内容只有在裂隙中才能获取；裂隙是噬渊的一个位面，其中遍布幽影。\n\n在刻希亚，可以使用|cFF1eff00已修复的裂隙钥匙|r开启|cFFFFFFFF噬渊裂隙|r，从而进入该位面。若想从噬渊进入，你可以先进入刻希亚的|cFFFFFFFF噬渊裂隙|r，然后步行前往噬渊；也可以使用|cFFFFFFFF失衡的裂隙石|r，它来自法夜盟约突袭任务|cFF349cff《幽暗之地》|r。",
		-- TODO: tw = "",
	},
});
local REQUIRES_ENTERING_THE_RIFT_EITHER_VIA_THE_A_DESCRIPTION = createLocalizationString({
	readable = "Requires entering the Rift, either via the A Shady Place quest or a Maw Rift in Korthia.",
	constant = "REQUIRES_ENTERING_THE_RIFT_EITHER_VIA_THE_A_DESCRIPTION",
	export = true,
	text = {
		en = "Requires entering the Rift, either via the |cFF349cffA Shady Place|r quest or a Maw Rift in Korthia.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要进入裂隙，可通过任务|cFF349cff《幽暗之地》|r或刻希亚的噬渊裂隙进入。",
		-- TODO: tw = "",
	},
});

maproot(SHADOWLANDS, THE_MAW, {
	n(COVENANT_ASSAULTS, {
		n(ACHIEVEMENTS, {
			timeline = { ADDED_9_1_0 },
			groups = {
				ach(15032, {	-- Breaking Their Hold
					crit(52000, {	-- Dead On Their Feet
						sourceQuests = { 63455 },	-- Dead On Their Feet
					}),
					crit(52001, {	-- Here's an Axe, Get to Work!
						sourceQuests = { 63625 },	-- Here's an Axe, Get to Work!
					}),
					crit(52002, {	-- You and What Army
						sourceQuests = { 63773 },	-- You and What Army
					}),
					crit(52003, {	-- An Embarrassment of Corpses
						sourceQuests = { 63774 },	-- An Embarrassment of Corpses
					}),
					crit(52004, {	-- Putting A Plan Together
						sourceQuests = { 63545 },	-- Putting A Plan Together
					}),
					crit(52005, {	-- Centurions March!
						sourceQuests = { 63753 },	-- Centurions March!
					}),
					crit(52006, {	-- Pulling His Chain
						sourceQuests = { 63621 },	-- Pulling His Chain
					}),
					crit(52007, {	-- Splash Damage
						sourceQuests = { 59004 },	-- Splash Damage
					}),
					crit(52008, {	-- Get to the Point
						sourceQuests = { 63664 },	-- Get to the Point
					}),
					crit(52009, {	-- Somebody Feed Kevin
						sourceQuests = { 63669 },	-- Somebody Feed Kevin
					}),
				}),
				ach(15035, {	-- On the Offensive
					-- Meta Achievement
					sym = {{"meta_achievement",
						15000,	-- United Front
						15001,	-- Jailer's Personal Stash
						15037,	-- This Army
						15039,	-- Up For Grabs
						15041,	-- The Zovaal Shuffle
						15043,	-- Hoarder of Torghast
						15004,	-- A Sly Fox
						15042,	-- Tea for the Troubled
						15044,	-- Krrprripripkraak's Heroes
					}},
				}),
				ach(15036, {	-- Rooting Out the Evil
					crit(52031, {	-- Clean Out the Crucible
						sourceQuests = { 63968 },	-- Clean Out the Crucible
					}),
					crit(52032, {	-- Looming Darkness
						sourceQuests = { 63969 },	-- Looming Darkness
					}),
					crit(52033, {	-- No Soul Left Behind
						sourceQuests = { 63970 },	-- No Soul Left Behind
					}),
					crit(52034, {	-- Snail Stomping
						sourceQuests = { 63971 },	-- Snail Stomping
					}),
					crit(52035, {	-- Just Don't Ask Me to Spell It
						sourceQuests = { 63972 },	-- Just Don't Ask Me to Spell It
					}),
					crit(52036, {	-- Double Dromans
						sourceQuests = { 63973 },	-- Double Dromans
					}),
					crit(52037, {	-- That's Going to Sting
						sourceQuests = { 63974 },	-- That's Going to Sting
					}),
					crit(52038, {	-- The Soul Blade
						sourceQuests = { 63945 },	-- The Soul Blade
					}),
					crit(52039, {	-- A Shady Place
						sourceQuests = { 63951 },	-- A Shady Place
					}),
					crit(52040, {	-- Heavy-Handed Tactics
						sourceQuests = { 63952 },	-- Heavy-Handed Tactics
					}),
				}),
				ach(15033, {	-- Taking the Tremaculum
					crit(52017, {	-- Terrorizing the Tremaculum
						sourceQuests = { 63833 },	-- Terrorizing the Tremaculum
					}),
					crit(52018, {	-- Weapons of the Tremaculum
						sourceQuests = { 63834 },	-- Weapons of the Tremaculum
					}),
					crit(52019, {	-- That's a Good Trick
						sourceQuests = { 63842 },	-- That's a Good Trick
					}),
					crit(52020, {	-- Fangcrack's Fan Club
						sourceQuests = { 63836 },	-- Fangcrack's Fan Club
					}),
					crit(52021, {	-- A Tea for Every Occasion
						sourceQuests = { 63837 },	-- A Tea for Every Occasion
					}),
					crit(52022, {	-- Duelist's Challenge
						sourceQuests = { 63838 },	-- Duelist's Challenge
					}),
					crit(52023, {	-- If Even One is Worthy
						sourceQuests = { 63839 },	-- If Even One is Worthy
					}),
					crit(52024, {	-- They Grow Up So Quickly
						sourceQuests = { 63840 },	-- They Grow Up So Quickly
					}),
					crit(52025, {	-- The Skyhunt
						sourceQuests = { 63841 },	-- The Skyhunt
					}),
					crit(52026, {	-- Wrath of the Party Herald
						sourceQuests = { 63835 },	-- Wrath of the Party Herald
					}),
				}),
				ach(15000, {	-- United Front
					crit(51720, {	-- Necrolord Assault
						sourceQuests = { 63543 },	-- Necrolord Assault
					}),
					crit(51721, {	-- Venthyr Assault
						sourceQuests = { 63822 },	-- Venthyr Assault
					}),
					crit(51722, {	-- Night Fae Assault
						sourceQuests = { 63823 },	-- Night Fae Assault
					}),
					crit(51723, {	-- Kyrian Assault
						sourceQuests = { 63824 },	-- Kyrian Assault
					}),
				}),
				ach(15034, {	-- Wings Against the Flames
					crit(52010, {	-- Mine's Bigger
						sourceQuests = { 63828 },	-- Mine's Bigger
					}),
					crit(52011, {	-- Heart and Soul
						sourceQuests = { 63843 },	-- Heart and Soul
					}),
					crit(52012, {	-- No One Floats Down Here
						sourceQuests = { 63829 },	-- No One Floats Down Here
					}),
					crit(52013, {	-- Encouraging Words
						sourceQuests = { 63827 },	-- Encouraging Words
					}),
					crit(52014, {	-- Courage of the Soul
						sourceQuests = { 63858 },	-- Courage of the Soul
					}),
					crit(52015, {	-- Saved By The Bells
						sourceQuests = { 63859 },	-- Saved By The Bells
					}),
					crit(52016, {	-- United In Pride
						sourceQuests = { 63863 },	-- United In Pride
					}),
					crit(52041, {	-- The Ember Count
						sourceQuests = { 63846 },	-- The Ember Count
					}),
					crit(52042, {	-- Kill The Flame
						sourceQuests = { 63853 },	-- Kill The Flame
					}),
					crit(52043, {	-- The Dreadful Blend
						sourceQuests = { 63864 },	-- The Dreadful Blend
					}),
				}),
			},
		}),
		n(REWARDS, {
			timeline = { ADDED_9_1_0 },
			groups = {
				i(187410, {	-- Death's Advance Battlefield Drape
					description = CAN_BE_REWARDED_FROM_ANY_MAW_ASSAULT_DESCRIPTION,
				}),
			},
		}),
		q(63824, {	-- Kyrian Assault
			sourceQuests = { 63902 },	-- Good News, Everyone!
			provider = { "n", 177900 },	-- Xandria
			coord = { 42.8, 44.8, THE_MAW },
			timeline = { ADDED_9_1_0 },
			isWeekly = true,
			groups = {
				objective(4, {	-- 0/100% Summoning Ritual disrupted
					providers = {
						{ "n", 178395 },	-- Forge Summoner
						{ "n", 178657 },	-- Ascendant of Flame
						{ "n", 177938 },	-- Mawforged Construct
						{ "n", 178417 },	-- Flameforged Colossus
					},
					coords = {
						{ 34.4, 38.4, THE_MAW },
						{ 45.0, 53.0, THE_MAW },
					},
				}),
				objective(5, {	-- 0/1 Flameforged Colossus slain
					provider = { "n", 178443 },	-- Flameforged Colossus
					coord = { 35.8, 43.8, THE_MAW },
				}),
				objective(7, {	-- 0/1 Draka's Battlehorn
					provider = { "i", 185720 },	-- Draka's Battlehorn
				}),
				i(185993, {	-- Ascended War Chest
					sym = {
						{"select","itemID",187410},	-- Death's Advance Battlefield Drape
					},
					groups = {
						i(186546),	-- Copperback Etherwyrm (PET!)
						i(187185),	-- Vesper of Faith (TOY!)
					},
				}),
				n(QUESTS, sharedData({ isWeekly = true }, {
					q(63858, {	-- Courage of the Soul
						provider = { "n", 178227 },
						coord = { 42.4, 44.1, THE_MAW },
						groups = {
							objective(1, {	-- 0/15 Jailer's forces eliminated
								providers = {
									{ "n", 157824 },	-- Protector of Flame
									{ "n", 177918 },	-- Ascendant of Flame
									{ "n", 178645 },	-- Mawsworn Outrider
									{ "n", 170157 },	-- Stygian Runesmith
									{ "n", 177929 },	-- Mawsworn Myrmidon
									{ "n", 178369 },	-- Domonous <Spreader of Flame>
									{ "n", 178646 },	-- Flameforged Summoner
									{ "n", 177915 },	-- Mawsworn Rager
									{ "n", 177938 },	-- Mawforged Construct
									{ "n", 178643 },	-- Mawsworn Outrider
								},
							}),
						},
					}),
					q(63827, {	-- Encouraging Words
						provider = { "n", 177900 },	-- Xandria
						coord = { 42.7, 44.7, THE_MAW },
						qi = 185775,	-- Codex of Renewed Vigor (PQI!)
						groups = {
							objective(1, {	-- 0/8 Exhausted Protector invigorated
								provider = { "n", 177909 },	-- Exhausted Protector
								coord = { 34.4, 39.4, THE_MAW },
							}),
						},
					}),
					q(63843, {	-- Heart and Soul
						provider = { "n", 177226 },	-- Artemede
						coord = { 42.3, 44.3, THE_MAW },
						groups = {
							objective(3, {	-- 0/6 Mawsworn Myrmidon slain
								provider = { "n", 177929 },	-- Mawsworn Myrmidon
								coord = { 39.0, 49.6, THE_MAW },
							}),
							objective(4, {	-- 0/25 Trueheart Spear
								providers = {
									{ "i", 185829 },	-- Trueheart Spear
									{ "o", 368222 },	-- Trueheart Spear
									{ "o", 368218 },	-- Trueheart Spear
								},
								coords = {
									{ 33.0, 40.4, THE_MAW },
									{ 34.3, 36.1, THE_MAW },
									{ 35.1, 40.6, THE_MAW },
									{ 35.7, 45.4, THE_MAW },
									{ 36.6, 33.0, THE_MAW },
									{ 37.6, 47.3, THE_MAW },
									{ 39.4, 36.0, THE_MAW },
									{ 40.0, 44.9, THE_MAW },
									{ 40.2, 40.4, THE_MAW },
									{ 40.4, 50.7, THE_MAW },
								},
							}),
						},
					}),
					q(63853, {	-- Kill The Flame
						provider = { "n", 178005 },	-- Theotar
						coord = { 43.0, 44.5, THE_MAW },
						groups = {
							objective(1, {	-- 0/1 Infernus the Infinite slain
								provider = { "n", 178070 },	-- Infernus the Infinite
								coord = { 36.6, 37.6, THE_MAW },
							}),
						},
					});
					q(63828, {	-- Mine's Bigger
						provider = { "n", 177175 },	-- Mikanikos
						coord = { 42.5, 45.0, THE_MAW },
						groups = {
							objective(1, {	-- 0/1 Ride Centurion Demolisher
								provider = { "n", 178127 },	-- Centurion Demolisher
								coord = { 42.4, 45.8, THE_MAW },
							}),
							objective(2, {	-- 0/100% Jailer's Constructs destroyed
								providers = {
									{ "n", 178207 },	-- Construct Commander
									{ "n", 178193 },	-- Flameforged Destroyer
									{ "n", 178195 },	-- Mawforged Construct
								},
								coords = {
									{ 42.2, 49.8, THE_MAW },
									{ 42.0, 47.2, THE_MAW },
									{ 40.0, 46.6, THE_MAW },
								},
							}),
						},
					}),
					q(63829, {	-- No One Floats Down Here
						provider = { "n", 177900 },	-- Xandria
						coord = { 42.7, 44.7, THE_MAW },
						groups = {
							objective(1, {	-- 0/8 Trapped Aspirant rescued
								provider = { "n", 177977 },	-- Trapped Aspirant
								coord = { 40.6, 43.8, THE_MAW },
							}),
						},
					}),
					q(63859, {	-- Saved By The Bells
						provider = { "n", 177900 },	-- Xandria
						coord = { 42.7, 44.7, THE_MAW },
						groups = {
							objective(1, {	-- 0/1 Reinforcement Bell South
								provider = { "n", 178250 },	-- Reinforcement Bell South
								coord = { 37.2, 49.4, THE_MAW },
							}),
							objective(2, {	-- 0/1 Reinforcement Bell West
								provider = { "n", 178275 },	-- Reinforcement Bell West
								coord = { 33.4, 42.2, THE_MAW },
							}),
							objective(3, {	-- 0/1 Reinforcement Bell East
								provider = { "n", 178274 },	-- Reinforcement Bell East
								coord = { 39.0, 41.2, THE_MAW },
							}),
						},
					}),
					q(63864, {	-- The Dreadful Blend
						provider = { "n", 178005 },	-- Theotar
						coord = { 42.9, 44.4, THE_MAW },
						groups = {
							objective(2, {	-- 0/30 Volatile Emberspark slain
								provider = { "n", 178486 },	-- Volatile Emberspark
								coord = { 39.0, 40.2, THE_MAW },
							}),
						},
					}),
					q(63846, {	-- The Ember Count
						provider = { "n", 178091 },	-- Vulca
						coord = { 43.1, 44.3, THE_MAW },
						groups = {
							objective(2, {	-- 0/4 Soulsteel Ember
								providers = {
									{ "i", 185839 },	-- Soulsteel Ember
									{ "o", 368253 },	-- Soulsteel Ember
								},
								coords = {
									{ 32.5, 41.3, THE_MAW },
									{ 34.4, 36.2, THE_MAW },
									{ 35.0, 44.8, THE_MAW },
									{ 36.2, 37.2, THE_MAW },
									{ 36.4, 43.6, THE_MAW },
									{ 38.9, 39.8, THE_MAW },
									{ 41.8, 42.2, THE_MAW },
								},
							}),
							objective(3, {	-- 0/4 Enraged Forgeshard slain
								provider = { "n", 178055 },	-- Enraged Forgeshard
								coord = { 35.6, 42.2, THE_MAW },
							}),
							ach(15041, {	-- The Zovaal Shuffle
								coords = {
									{ 41.8, 42.2, THE_MAW },
									{ 38.8, 39.7, THE_MAW },
									{ 36.2, 37.2, THE_MAW },
									{ 34.4, 36.2, THE_MAW },
									{ 35.9, 45.2, THE_MAW },
								},
								crs = { 178033 },	-- Gubbins
							}),
						},
					}),
					q(63863, {	-- United In Pride
						provider = { "n", 178353 },	-- Pelodis
						coord = { 42.9, 45.5, THE_MAW },
						groups = {
							objective(1, {	-- 0/1 Gatamatos slain
								provider = { "n", 178354 },	-- Gatamatos
								coord = { 43.0, 45.4, THE_MAW },
							}),
							objective(2, {	-- 0/1 Andira slain
								provider = { "n", 178357 },	-- Andira
								coord = { 43.0, 45.2, THE_MAW },
							}),
							objective(4, {	-- 0/1 Domonous slain
								provider = { "n", 178369 },	-- Domonous <Spreader of Flame>
								coord = { 33.0, 36.8, THE_MAW },
							}),
							objective(5, {	-- 0/1 Furous slain
								provider = { "n", 178368 },	-- Furous <Ascendant of Steel>
								coord = { 35.8, 41.8, THE_MAW },
							}),
							objective(6, {	-- 0/1 Malfestus slain
								provider = { "n", 178367 },	-- Malfestus <Cage Master>
								coord = { 44.8, 47.4, THE_MAW },
							}),
						},
					}),
				})),
				n(SPECIAL, {
					n(179096, {	-- Sly
						description = SPEAK_TO_ORATOR_KLOE_AND_TELL_HER_YOU_DESCRIPTION,
						crs = { 179068 },	-- Orator Kloe
						coord = { 42.1, 44.5, THE_MAW },	-- Orator Kloe
						questID = 64019,
						isWeekly = true,
						groups = {
							q(64024, {	-- 1st Find
								name = "1st Find",
								coord = { 40.7, 51.6, THE_MAW },
							}),
							q(64022, {	-- 2nd Find
								name = "2nd Find",
								coord = { 38.0, 39.7, THE_MAW },
							}),
							q(64023, {	-- 3rd Find
								name = "3rd Find",
								coord = { 32.9, 44.2, THE_MAW },
							}),
							ach(15004, {	-- A Sly Fox
								i(186539),	-- Sly (PET!)
							}),
						},
					}),
				}),
				n(TREASURES, {
					o(368935, {	-- Sinfall Screecher Cage
						crs = { 179189 },	-- Chain of Domination
						coord = { 30.0, 43.1, THE_MAW },
						questID = 64039,
						groups = {
							i(186544),	-- Sinfall Screecher (PET!)
						},
					}),
					o(368950, {	-- Stolen Anima Vessel
						coords = {
							{ 32.6, 40.9, THE_MAW },
							{ 32.6, 43.3, THE_MAW },
						},
						questID = 64057,
						isWeekly = true,
					}),
					o(368951, {	-- Stolen Anima Vessel
						coords = {
							{ 34.1, 35.7, THE_MAW },
							{ 45.4, 47.7, THE_MAW },
						},
						questID = 64058,
						isWeekly = true,
					}),
				}),
			},
		}),
		q(63543, {	-- Necrolord Assault
			sourceQuests = { 63902 },	-- Good News, Everyone!
			provider = { "n", 177072 },	-- Baroness Draka
			coord = { 33.8, 54.8, THE_MAW },
			timeline = { ADDED_9_1_0 },
			isWeekly = true,
			groups = {
				objective(5, {	-- 0/1 Ritualist Vexicon slain
					provider = { "n", 177551 },	-- Ritualist Vexicon
					coord = { 23.2, 66.0, THE_MAW },
				}),
				objective(6, {	-- 0/1 Ritualist Asmea slain
					provider = { "n", 177573 },	-- Ritualist Asmea
					coord = { 26.8, 71.0, THE_MAW },
				}),
				objective(7, {	-- 0/1 Evelana The Dread slain
					provider = { "n", 177529 },	-- Evelana The Dread <Harbinger of Anguish>
				}),
				objective(8, {	-- 0/1 Draka's Battlehorn
					provider = { "i", 185720 },	-- Draka's Battlehorn
				}),
				i(185992, {	-- War Chest of the Undying Army
					sym = {
						{"select","itemID",187410},	-- Death's Advance Battlefield Drape
					},
					groups = {
						i(186103),	-- Undying Darkhound (MOUNT!)
						i(186557),	-- Fodder (PET!)
					},
				}),
				n(ACHIEVEMENTS, {
					ach(15039, {	-- Up For Grabs
						description = THERE_ARE_A_FEW_MAWSWORN_CACHES_THAT_ARE_DESCRIPTION,
						crs = { 177092 },	-- Overcharged Centurion
					}),
				}),
				n(QUESTS, sharedData({ isWeekly = true }, {
					q(63774, {	-- An Embarrassment Of Corpses
						provider = { "n", 177720 },	-- Rathan
						coord = { 33.5, 55.4, THE_MAW },
					}),
					q(63753, {	-- Centurions March!
						sourceQuests = { 63772 },	-- Waiting in the Wings
						qg = 177175,	-- Mikanikos <Forgelite Prime>
						coord = { 37.0, 63.5, THE_MAW },
						groups = {
							objective(1, {	-- 0/5 Anima Mote
								providers = {
									{ "i", 185733 },	-- Anima Mote
									{ "o", 367983 },	-- Anima Canister
								},
								coords = {
									{ 31.7, 68.2, THE_MAW },
									{ 32.9, 68.4, THE_MAW },
									{ 33.0, 68.5, THE_MAW },
									{ 33.4, 66.2, THE_MAW },
									{ 33.5, 66.2, THE_MAW },
									{ 33.9, 71.6, THE_MAW },
									{ 34.0, 67.2, THE_MAW },
									{ 34.9, 68.2, THE_MAW },
									{ 35.4, 66.0, THE_MAW },
									{ 35.5, 66.0, THE_MAW },
									{ 36.4, 65.3, THE_MAW },
									{ 36.5, 65.3, THE_MAW },
								},
							}),
							objective(3, {	-- 0/100% Centurion assisted
								providers = {
									{ "n", 175697 },	-- Mawsworn Veteran
									{ "n", 177623 },	-- Mawsworn Challenger
									{ "n", 175700 },	-- Mawsworn Eviscerator
									{ "n", 177873 },	-- Rune-hardened Eviscerator
									{ "n", 177621 },	-- Mawsworn Myrmidon
								},
							}),
						},
					}),
					q(63594, {	-- Clearing the Walls
						sourceQuests = { 63545 },	-- Putting A Plan Together
						qs = 186573,	-- Defense Map (QS!)
						groups = {
							objective(1, {	-- 0/6 Deadsoul Pylon destroyed
								provider = { "n", 177453 },	-- Deadsoul Pylon
							}),
							i(186601),	-- Quartered Ancient Ring
						},
					}),
					q(63455, {	-- Dead On Their Feet
						provider = { "n", 177076 },	-- Margrave Sin'dane
						coord = { 33.6, 54.9, THE_MAW },
						qi = 184876,	-- Cohesion Crystal (PQI!)
						groups = {
							objective(1, {	-- 0/10 Defiant Souls bound to bodies
								provider = { "n", 176742 },	-- Defiant Soul
								coord = { 35.6, 56.6, THE_MAW },
							}),
						},
					}),
					q(63664, {	-- Get to the Point
						provider = { "n", 177126 },	-- Secutor Mevix
						coord = { 33.2, 57.0, THE_MAW },
					}),
					q(63625, {	-- Here's an Axe, Get to Work!
						provider = { "n", 177072 },	-- Baroness Draka
						coord = { 33.8, 54.8, THE_MAW },
						groups = {
							objective(1, {	-- 0/15 Mawsworn forces slain
								providers = {
									{ "n", 170518 },	-- Mawsworn Demolisher
									{ "n", 175700 },	-- Mawsworn Eviscerator
									{ "n", 177128 },	-- Mawsworn Champion
									{ "n", 177188 },	-- Mawsworn Vanquisher
									{ "n", 177623 },	-- Mawsworn Challenger
									{ "n", 170634 },	-- Shadeweaver Zeris
									{ "n", 175702 },	-- Mawsworn Neophyte
									{ "n", 177146 },	-- Mawsworn Necrobinder
									{ "n", 177199 },	-- Mawsworn Outrider
									{ "n", 177857 },	-- Rune-hardened Demolisher
									{ "n", 177899 },	-- Mawsworn Outrider
									{ "n", 170694 },	-- Spectral Assassin
								},
							}),
							objective(2, {	-- 0/1 Containment Orb
								provider = { "i", 184513 },	-- Containment Orb
							}),
						},
					}),
					q(63621, {	-- Pulling His Chain
						sourceQuests = { 63772 },	-- Waiting in the Wings
						provider = { "n", 177226 },	-- Artemede
						coord = { 37.0, 63.3, THE_MAW },
						groups = {
							objective(1, {	-- 0/1 Keeper of Chains slain
								provider = { "n", 177118 },	-- Keeper of Chains
								coord = { 40.2, 60.2, THE_MAW },
							}),
							objective(2, {	-- 0/1 Containment Orb
								provider = { "i", 184513 },	-- Containment Orb
							}),
						},
					}),
					q(63545, {	-- Putting A Plan Together
						sourceQuests = { 63772 },	-- Waiting in the Wings
						provider = { "n", 177175 },	-- Mikanikos
						coord = { 37.0, 63.5, THE_MAW },
						groups = {
							objective(1, {	-- 0/15 Automaton Bolts
								providers = {
									{ "i", 185685 },	-- Automaton Bolts
									{ "o", 367965 },	-- Automaton Bolts
								},
								coords = {
									{ 35.6, 64.8, THE_MAW },
									{ 36.4, 58.9, THE_MAW },
									{ 36.9, 61.6, THE_MAW },
									{ 37.1, 64.8, THE_MAW },
									{ 37.4, 67.7, THE_MAW },
									{ 37.6, 59.8, THE_MAW },
									{ 38.0, 62.5, THE_MAW },
									{ 39.0, 58.6, THE_MAW },
									{ 39.0, 65.5, THE_MAW },
									{ 39.4, 60.4, THE_MAW },
								},
							}),
							objective(3, {	-- 0/1 Containment Orb
								provider = { "i", 184513 },	-- Containment Orb
							}),
						},
					}),
					q(63669, {	-- Somebody Feed Kevin
						provider = { "n", 163295 },	-- Plague Deviser Marileth
						coord = { 32.9, 56.8, THE_MAW },
						groups = {
							objective(3, {	-- 0/100% Kevin mounted
								providers = {
									{ "n", 177853 },	-- Mawsworn Myrmidon
									{ "n", 179363 },	-- Mawsworn Demolisher
									{ "n", 177852 },	-- Mawsworn Eviscerator
									{ "n", 177851 },	-- Mawsworn Veteran
								},
								coords = {
									{ 30.0, 59.4, THE_MAW },
									{ 32.6, 58.6, THE_MAW },
									{ 29.6, 58.6, THE_MAW },
									{ 32.0, 57.4, THE_MAW },
								},
							}),
						},
					}),
					q(59004, {	-- Splash Damage
						provider = { "n", 163295 },	-- Plague Deviser Marileth
						coord = { 32.9, 56.8, THE_MAW },
						groups = {
							objective(1, {	-- 0/50 Anima Charged Rune
								providers = {
									{ "i", 185729 },	-- Anima Charged Rune
									{ "o", 367979 },	-- Anima Charged Rune
									{ "o", 367980 },	-- Anima Charged Rune
								},
								coords = {
									{ 59.0, 61.0, THE_MAW },
									{ 30.1, 57.3, THE_MAW },
									{ 33.2, 59.7, THE_MAW },
								},
								crs = {
									170628,	-- Mawsworn Myrmidon
									175707,	-- Mawsworn Instructor
									176170,	-- Mawsworn Myrmidon
									177621,	-- Mawsworn Myrmidon
									177813,	-- Mawchained Demolisher
									177857,	-- Rune-hardened Demolisher
									177861,	-- Rune-hardened Instructor
									177862,	-- Rune-hardened Myrmidon
									177863,	-- Rune-hardened Myrmidon
									177873,	-- Rune-hardened Eviscerator
								},
							}),
							objective(3, {	-- 0/1 Rune Remover
								provider = { "i", 185485 },	-- Rune Remover
							}),
						},
					}),
					q(63772, {	-- Waiting in the Wings
						provider = { "n", 177072 },	-- Baroness Draka
						coord = { 33.8, 54.8, THE_MAW },
						groups = {
							objective(1, {	-- 0/1 Containment Orb
								provider = { "i", 184513 },	-- Containment Orb
							}),
						},
					}),
					q(63773, {	-- You and What Army
						provider = { "n", 177072 },	-- Baroness Draka
						coord = { 33.8, 54.8, THE_MAW },
						groups = {
							objective(2, {	-- 0/3 Mawchained Rampager slain
								provider = { "n", 177833 },	-- Mawchained Rampager
								coord = { 38.6, 65.6, THE_MAW },
							}),
							objective(3, {	-- 0/5 Mawchained Demolisher slain
								provider = { "n", 177813 },	-- Mawchained Demolisher
								coord = { 36.2, 64.2, THE_MAW },
							}),
							ach(15037, {	-- This Army
								crit(52044, {	-- Cutter Fin
									crs = { 177771 },	-- Cutter Fin
								}),
								crit(52045, {	-- Kearnen the Blade
									crs = { 177769 },	-- Kearnen the Blade
								}),
								crit(52046, {	-- Winslow Swan
									crs = { 177764 },	-- Winslow Swan
								}),
								crit(52047, {	-- Boil Master Yetch
									crs = { 177767 },	-- Boil Master Yetch
								}),
								crit(52048, {	-- Flytrap
									crs = { 158300 },	-- Flytrap
								}),
							}),
						},
					}),
				})),
				n(SPECIAL, {
					i(186603, {	-- Nilganihmaht's Stone Ring
						cost = {
							{ "i", 186600, 1 },	-- Quartered Ancient Ring (looted from Mawsworn Cache)
							{ "i", 186601, 1 },	-- Quartered Ancient Ring (bouncy Centurion ring)
							{ "i", 186602, 1 },	-- Quartered Ancient Ring (Mad Maw Construct)
							{ "i", 186604, 1 },	-- Quartered Ancient Ring (looted from ground)
						},
					}),
					i(186602, {	-- Quartered Ancient Ring
						description = MAD_MAW_CONSTRUCT_WILL_SPAWN_IN_OR_AROUND_DESCRIPTION,
						coords = {
							{ 27.0, 57.0, THE_MAW },
							{ 33.0, 57.0, THE_MAW },
							{ 33.0, 71.0, THE_MAW },
						},
						crs = { 179601 },	-- Maw Mad Construct
					}),
					o(369143, {	-- Quartered Ancient Ring
						description = THIS_RING_CAN_BE_FOUND_IN_PERDITION_HOLD_DESCRIPTION,
						coords = {
							{ 30.8, 58.3, THE_MAW },
							{ 33.7, 66.2, THE_MAW },
							{ 34.6, 59.7, THE_MAW },
						},
						groups = {
							i(186604),	-- Quartered Ancient Ring
						},
					}),
				}),
				n(TREASURES, {
					o(368205, {	-- Mawsworn Cache
						coords = {
							{ 30.3, 55.8, THE_MAW },
							{ 32.2, 67.4, THE_MAW },
						},
						questID = 63815,
						isDaily = true,
						groups = {
							i(186573, {	-- Defense Map
								description = THIS_ITEM_WILL_START_DROPPING_DURING_OR_AFTER_DESCRIPTION,
							}),
						},
					}),
					o_repeated({	-- Mawsworn Cache
						-- Contains
						i(187240),	-- Field Warden's Watchful Eye
						i(187026),	-- Field Warden's Torture Kit
						i(187023),	-- Instructor's Mantle
						i(186600),	-- Quartered Ancient Ring
						i(187011),	-- Mawsworn Enforcer's Shoulder-Spires
						i(187021),	-- Punisher's Spiked Mantle
						i(187015),	-- Soulfeeder's Shoulderguards
						-- Objects
						o(369141, {	-- Mawsworn Cache
							coords = {
								{ 27.7, 61.6, THE_MAW },	-- found ring here once 9.1 went live, not sure if other coord is still accurate
								{ 35.1, 69.7, THE_MAW },
							},
							questID = 64209,
							isDaily = true,
						}),
						o(368206, {	-- Mawsworn Cache
							coord = { 30.1, 64.9, THE_MAW },
							questID = 63816,
							isDaily = true,
						}),
						o(368207, {	-- Mawsworn Cache
							coord = { 34.1, 61.6, THE_MAW },
							questID = 63817,
							isDaily = true,
						}),
						o(368208, {	-- Mawsworn Cache
							coord = { 33.5, 70.4, THE_MAW },
							questID = 63818,
							isDaily = true,
						}),
						o(368213, {	-- Mawsworn Cache
							coord = { 32.8, 65.0, THE_MAW },
							questID = 63825,
							isDaily = true,
						}),
						o(368214, {	-- Mawsworn Cache
							coords = {
								{ 32.0, 56.3, THE_MAW },
								{ 33.8, 57.3, THE_MAW },
							},
							questID = 63826,
							isDaily = true,
						}),
					}),
					o(368946, {	-- Stolen Anima Vessel
						coords = {
							{ 30.6, 58.4, THE_MAW },
							{ 34.2, 64.6, THE_MAW },
							{ 36.7, 68.0, THE_MAW },
						},
						questID = 64044,
						isWeekly = true,
					}),
				}),
			},
		}),
		q(63823, {	-- Night Fae Assault
			sourceQuests = { 63902 },	-- Good News, Everyone!
			provider = { "n", 178828 },	-- Lord Herne
			coord = { 22.4, 43.3, THE_MAW },
			timeline = { ADDED_9_1_0 },
			isWeekly = true,
			groups = {
				objective(7, {	-- 0/1 Lord Herne rescued
					provider = { "n", 178983 },	-- Lord Herne <The Wild Hunt>
					coord = { 22.0, 50.6, THE_MAW },
				}),
				objective(8, {	-- 0/1 Bonesmith Heirmir rescued
					provider = { "n", 178947 },	-- Bonesmith Heirmir
					coord = { 22.8, 51.8, THE_MAW },
				}),
				objective(9, {	-- 0/1 Margrave Sin'dane rescued
					provider = { "n", 178984 },	-- Margrave Sin'dane
					coord = { 22.0, 55.0, THE_MAW },
				}),
				objective(10, {	-- 0/1 Thiernax rescued
					provider = { "n", 178985 },	-- Thiernax
					coord = { 21.4, 53.8, THE_MAW },
				}),
				objective(11, {	-- 0/1 Darkmist Ascendant Relyana slain
					provider = { "n", 178877 },	-- Darkmist Ascendant Relyana
					coord = { 19.0, 57.8, THE_MAW },
				}),
				i(185991, {	-- War Chest of the Wild Hunt
					sym = {
						{"select","itemID",187410},	-- Death's Advance Battlefield Drape
					},
					groups = {
						i(186000),	-- Wild Hunt Legsplitter (MOUNT!)
						i(186547),	-- Invasive Buzzer (PET!)
						i(185052),	-- Hippo Soul (SS!)
					},
				}),
				n(QUESTS, sharedData({ isWeekly = true }, {
					q(63951, {	-- A Shady Place
						provider = { "n", 178890 },	-- Margrave Sin'dane
						coord = { 22.5, 43.2, THE_MAW },
						qi = 187012,	-- Unbalanced Riftstone (PQI!)
						groups = {
							objective(8, {	-- 0/8 Hungering Manifestations slain in the rift
								provider = { "n", 178757 },	-- Hungering Manifestation
								coord = { 21.4, 43.6, THE_MAW },
							}),
							objective(9, {	-- 0/4 Riftbound Vorkai freed
								provider = { "n", 178780 },	-- Riftbound Vorkai
							}),
						},
					}),
					q(63968, {	-- Clean Out the Crucible
						provider = { "n", 178828 },	-- Lord Herne
						coord = { 22.4, 43.2, THE_MAW },
						groups = {
							objective(1, {	-- 0/30 Crucible of the Damned enemies slain
								providers = {
									{ "n", 164047 },	-- Crucible Guard
									{ "n", 175857 },	-- Crystalline Paingolem
									{ "n", 178786 },	-- Mawsworn Soulbreaker
									{ "n", 179283 },	-- Provoked Collector
									{ "n", 179380 },	-- Gkeca <Herald of Regret>
									{ "n", 169605 },	-- Mawsworn Collector
									{ "n", 176131 },	-- Crucible Magus
									{ "n", 178855 },	-- Lady Nalis <Will Breaker>
									{ "n", 179217 },	-- Mawsworn Regulator
									{ "n", 179284 },	-- Provoked Regulator
									{ "n", 179409 },	-- Throgtu <Herald of Misery>
									{ "n", 171179 },	-- Crucible Soulseeker
								},
							}),
						},
					}),
					q(63973, {	-- Double Dromans
						provider = { "n", 179067 },	-- Dreamweaver
						coord = { 22.7, 43.7, THE_MAW },
						groups = {
							objective(2, {	-- 0/1 Help Droman Tashmur defeat Lord Dretnal
								provider = { "n", 179254 },	-- Lord Dretnal <The Final Pain>
								coord = { 16.4, 50.6, THE_MAW },
							}),
						},
					}),
					q(63952, {	-- Heavy-Handed Tactics
						provider = { "n", 178745 },	-- Emeni
						coord = { 22.9, 42.4, THE_MAW },
						groups = {
							objective(1, {	-- 0/8 Mawsworn Soulbreaker slain
								providers = {
									{ "n", 178786 },	-- Mawsworn Soulbreaker
									{ "n", 178855 },	-- Lady Nalis <Will Breaker>
								},
								coords = {
									{ 22.2, 37.6, THE_MAW },
									{ 22.8, 37.0, THE_MAW },
								},
							}),
							objective(2, {	-- 0/4 Crystalline Guardian slain
								providers = {
									{ "n", 175857 },	-- Crystalline Paingolem
									{ "n", 178878 },	-- Crystalline Guardian
									{ "n", 178855 },	-- Lady Nalis <Will Breaker>
									{ "n", 178859 },	-- Glassmaker
								},
								coords = {
									{ 22.6, 36.0, THE_MAW },
									{ 21.0, 38.6, THE_MAW },
									{ 22.8, 37.0, THE_MAW },
									{ 20.2, 33.4, THE_MAW },
								},
							}),
						},
					}),
					q(63972, {	-- Just Don't Ask Me to Spell It
						provider = { "n", 179066 },	-- Choofa
						coord = { 22.2, 43.3, THE_MAW },
						groups = {
							ach(15044, {	-- Krrprripripkraak's Heroes
								crit(52078, {	-- Elder Gwenna
									crs = { 179555 },	-- Elder Gwenna
									coord = { 20.4, 43.9, THE_MAW },
								}),
								crit(52079, {	-- Foreman Thorodir
									crs = { 179554 },	-- Foreman Thorodir
									coord = { 20.6, 32.8, THE_MAW },
								}),
								crit(52080, {	-- Te'zan
									crs = { 179553 },	-- Te'zan
									coord = { 25.6, 39.0, THE_MAW },
								}),
								crit(52081, {	-- Warden Casad
									crs = { 179561 },	-- Warden Casad
									coord = { 23.7, 42.4, THE_MAW },
								}),
								crit(52082, {	-- Kivarr
									description = [[~L.INSIDE_THE_CAVE_DESCRIPTION]],
									crs = { 179557 },	-- Kivarr
									coord = { 20.8, 39.3, THE_MAW },
								}),
								crit(52083, {	-- Guardian Kota
									crs = { 179559 },	-- Guardian Kota
									coord = { 21.9, 45.7, THE_MAW },
								}),
							}),
						},
					}),
					q(63969, {	-- Looming Darkness
						provider = { "n", 178828 },	-- Lord Herne
						coord = { 22.4, 43.3, THE_MAW },
						groups = {
							objective(1, {	-- 0/1 Mawsworn Ritual Book
								provider = { "i", 186300 },	-- Mawsworn Ritual Book
								crs = {
									176131,	-- Crucible Magus
									178786,	-- Mawsworn Soulbreaker
									179285,	-- Provoked Magus
								},
							}),
							objective(2, {	-- 0/10 Mawsworn Missive Scrap
								provider = { "i", 186309 },	-- Mawsworn Missive Scrap
								crs = {
									164047,	-- Crucible Guard
									176198,	-- Mawsworn Shackler
									179217,	-- Mawsworn Regulator
									179260,	-- Mawsworn Regulator
									179284,	-- Provoked Regulator
								},
							}),
							objective(3, {	-- 0/15 Dark Marrow
								provider = { "i", 186310 },	-- Dark Marrow
								crs = {
									169780,	-- Resonant Misery
									171179,	-- Crucible Soulseeker
									178572,	-- Furious Shade
								},
							}),
						},
					}),
					q(63970, {	-- No Soul Left Behind
						provider = { "n", 178884 },	-- Thiernax
						coord = { 22.9, 43.2, THE_MAW },
					}),
					q(63971, {	-- Snail Stomping
						provider = { "n", 178885 },	-- Lady Moonberry
						coord = { 22.7, 43.7, THE_MAW },
						groups = {
							i(186199),	-- Lady Moonberry's Wand (QI!)
						},
					}),
					q(63974, {	-- That's Going to Sting
						provider = { "n", 179065 },	-- Niya
						coord = { 22.2, 43.6, THE_MAW },
						groups = {
							objective(1, {	-- 0/1 Angry Needler Nest
								providers = {
									{ "i", 186569 },	-- Angry Needler Nest
									{ "o", 369014 },	-- Angry Needler Nest
								},
								coord = { 22.3, 43.8, THE_MAW },
							}),
							objective(3, {	-- 0/1 Gkeca, Herald of Regret slain
								provider = { "n", 179380 },	-- Gkeca <Herald of Regret>
								coord = { 17.4, 55.0, THE_MAW },
							}),
							objective(4, {	-- 0/1 Throgtu, Herald of Misery slain
								provider = { "n", 179409 },	-- Throgtu <Herald of Misery>
								coord = { 20.8, 52.2, THE_MAW },
							}),
							objective(5, {	-- 0/1 Duarri, Herald of Betrayal slain
								provider = { "n", 179411 },	-- Duarri <Herald of Betrayal>
								coord = { 25.8, 47.4, THE_MAW },
							}),
						},
					}),
					q(63945, {	-- The Soul Blade
						provider = { "n", 178690 },	-- Bonesmith Heirmir
						coord = { 22.2, 43.5, THE_MAW },
						qi = 186097,	-- Heirmir's Runeblade (PQI!)
						groups = {
							objective(2, {	-- 0/1 Eye of Gorgoa slain
								provider = { "n", 178860 },	-- Eye of Gorgoa
								coord = { 19.4, 41.8, THE_MAW },
							}),
						},
					}),
				})),
				header(HEADERS.Spell, 354778, {	-- The Rift
					description = THE_THINGS_IN_THIS_SECTION_ARE_ONLY_ACCESSIBLE_EEA1A_DESCRIPTION,
					cost = {
						{ "i", 186969, 1 },	-- Collapsing Riftstone
						{ "i", 186731, 1 },	-- Repaired Riftkey
					},
					groups = {
						n(ACHIEVEMENTS, {
							ach(15001, {	-- Jailer's Personal Stash
								description = REQUIRES_ENTERING_THE_RIFT_EITHER_VIA_THE_A_DESCRIPTION,
							}),
						}),
						n(TREASURES, {
							i(186190, {	-- Etherwyrm Cage Key
								coord = { 19.1, 43.6, THE_MAW },
								isDaily = true,
								crs = { 179030 },	-- Elusive Keybinder
							}),
							o(368645, {	-- Rift Hidden Cache
								coords = {
									{ 20.5, 47.4, THE_MAW },
									{ 22.6, 46.2, THE_MAW },
								},
								questID = 63993,
								isDaily = true,
								groups = {
									i(187251),	-- Shaded Skull Shoulderguards
								},
							}),
							o(368646, {	-- Rift Hidden Cache
								coord = { 25.3, 49.1, THE_MAW },
								questID = 63995,
								isDaily = true,
								groups = {
									i(187251),	-- Shaded Skull Shoulderguards
								},
							}),
							o(368347, {	-- Rift Hidden Cache
								coords = {
									{ 20.7, 29.8, THE_MAW },	-- in a small cave
									{ 25.1, 27.1, THE_MAW },
								},
								questID = 63996,
								isDaily = true,
								groups = {
									i(187251),	-- Shaded Skull Shoulderguards
								},
							}),
							o(368648, {	-- Rift Hidden Cache
								description = [[~L.AT_THE_BACK_OF_THE_CAVE_DESCRIPTION]],
								coord = { 25.6, 32.6, THE_MAW },
								questID = 63997,
								isDaily = true,
								groups = {
									i(187251),	-- Shaded Skull Shoulderguards
								},
							}),
							o(368649, {	-- Rift Hidden Cache
								coords = {
									{ 19.0, 33.4, THE_MAW },
									{ 19.0, 43.9, THE_MAW },
								},
								questID = 63998,
								isDaily = true,
								groups = {
									i(187251),	-- Shaded Skull Shoulderguards
								},
							}),
							o(368650, {	-- Rift Hidden Cache
								coord = { 29.7, 42.8, THE_MAW },
								questID = 63999,
								isDaily = true,
								groups = {
									i(187251),	-- Shaded Skull Shoulderguards
								},
							}),
							o(369227, {	-- Stolen Anima Vessel
								coords = {
									{ 46.0, 83.1, THE_MAW },	-- Cave entrance
									{ 47.8, 86.5, THE_MAW },	-- Object
								},
								questID = 64265,
								isWeekly = true,
							}),
							o(369236, {	-- Stolen Anima Vessel
								coord = { 27.5, 49.5, THE_MAW },
								questID = 64270,
								isWeekly = true,
							}),
						}),
					},
				}),
				n(TREASURES, {
					o(368653, {	-- Etherwyrm Cage
						description = [[~L.AT_THE_BACK_OF_THE_CAVE_DESCRIPTION]],
						coord = { 20.7, 39.7, THE_MAW },
						questID = 64000,
						isDaily = true,
						cost = { { "i", 186190, 1 } },	-- Etherwyrm Cage Key
						groups = {
							i(186191),	-- Infused Etherwyrm (PET!)
						},
					}),
					o(368952, {	-- Stolen Anima Vessel
						coords = {
							{ 25.3, 38.3, THE_MAW },
							{ 25.3, 33.2, THE_MAW },
						},
						questID = 64059,
						isWeekly = true,
					}),
					o(368953, {	-- Stolen Anima Vessel
						coords = {
							{ 19.0, 50.2, THE_MAW },
							{ 22.6, 48.6, THE_MAW },
						},
						questID = 64060,
						isWeekly = true,
					}),
				}),
			},
		}),
		q(64554, {	-- Venthyr Assault (as reported via the world quest API, sometimes?)
			sourceQuests = { 63902 },	-- Good News, Everyone!
			altQuests = { 63822 },	-- Venthyr Assault
			provider = { "n", 178006 },	-- Prince Renathal
			coord = { 29.9, 17.1, THE_MAW },
			timeline = { ADDED_9_1_0 },
			isWeekly = true,
		}),
		q(63822, {	-- Venthyr Assault
			sourceQuests = { 63902 },	-- Good News, Everyone!
			altQuests = { 64554 },	-- Venthyr Assault (as reported via the world quest API)
			provider = { "n", 178006 },	-- Prince Renathal
			coord = { 29.9, 17.1, THE_MAW },
			timeline = { ADDED_9_1_0 },
			isWeekly = true,
			groups = {
				i(185990, {	-- Harvester's War Chest
					sym = {
						{"select","itemID",187410},	-- Death's Advance Battlefield Drape
					},
					groups = {
						i(185996),	-- Harvester's Dredwing Saddle (MOUNT!)
					},
				}),
				n(QUESTS, sharedData({ isWeekly = true }, {
					q(63837, {	-- A Tea for Every Occasion
						provider = { "n", 178178 },	-- Theotar
						coord = { 29.6, 17.9, THE_MAW },
						groups = {
							objective(3, {	-- 0/1 Iven slain
								provider = { "n", 179478 },	-- Iven
								coord = { 32.6, 14.8, THE_MAW },
							}),
							objective(4, {	-- 0/1 Vulca slain
								provider = { "n", 179477 },	-- Vulca
								coord = { 27.2, 19.8, THE_MAW },
							}),
							objective(5, {	-- 0/1 Lost Sybille slain
								provider = { "n", 179476 },	-- Lost Sybille
								coord = { 31.2, 20.2, THE_MAW },
							}),
							objective(6, {	-- 0/1 Kael'thas Sunstrider slain
								provider = { "n", 179475 },	-- Kael'thas Sunstrider <Lord of the Blood Elves>
								coord = { 27.2, 18.6, THE_MAW },
							}),
							objective(7, {	-- 0/1 The Countess slain
								provider = { "n", 179473 },	-- The Countess
								coord = { 25.0, 17.4, THE_MAW },
							}),
							objective(8, {	-- 0/1 Archivist Fane slain
								provider = { "n", 179471 },	-- Archivist Fane
								coord = { 26.6, 19.8, THE_MAW },
							}),
							objective(9, {	-- 0/1 Laurent slain
								provider = { "n", 179466 },	-- Laurent
								coord = { 31.4, 14.2, THE_MAW },
							}),
							objective(10, {	-- 0/1 Simone slain
								provider = { "n", 179465 },	-- Simone
								coord = { 26.8, 14.8, THE_MAW },
							}),
							ach(15042, {	-- Tea for the Troubled
								crit(52065, {	-- Simone
									crs = { 179465 },	-- Simone
									coord = { 26.7, 14.6, THE_MAW },
								}),
								crit(52066, {	-- Laurent
									crs = { 179466 },	-- Laurent
									coord = { 31.6, 14.2, THE_MAW },
								}),
								crit(52067, {	-- Archivist Fane
									crs = { 179471 },	-- Archivist Fane
									coord = { 26.6, 20.0, THE_MAW },
								}),
								crit(52068, {	-- The Countess
									crs = { 179473 },	-- The Countess
									coord = { 24.8, 17.4, THE_MAW },
								}),
								crit(52069, {	-- Kael'thas Sunstrider
									crs = { 179475 },	-- Kael'thas Sunstrider
									coord = { 27.0, 18.5, THE_MAW },
								}),
								crit(52070, {	-- Lost Sybille
									crs = { 179476 },	-- Lost Sybille
									coord = { 31.3, 20.5, THE_MAW },
								}),
								crit(52071, {	-- Vulca
									crs = { 179477 },	-- Vulca
									coord = { 27.3, 20.2, THE_MAW },
								}),
								crit(52072, {	-- Iven
									crs = { 179478 },	-- Iven
									coord = { 32.7, 14.8, THE_MAW },
								}),
							}),
						},
					}),
					q(63838, {	-- Duelist's Challenge
						provider = { "n", 178105 },	-- Nadjia the Mistblade
						coord = { 31.5, 15.0, THE_MAW },
						groups = {
							objective(2, {	-- 0/1 Shackler Champion slain
								provider = { "n", 178576 },	-- Shackler Champion
								coord = { 25.8, 14.8, THE_MAW },
							}),
							objective(3, {	-- 0/1 Deadeye Champion slain
								provider = { "n", 178575 },	-- Deadeye Champion
								coord = { 25.8, 16.0, THE_MAW },
							}),
							objective(4, {	-- 0/1 Willbreaker Champion slain
								provider = { "n", 178577 },	-- Willbreaker Champion
								coord = { 26.0, 13.8, THE_MAW },
							}),
							objective(5, {	-- 0/1 Overseer Champion slain
								provider = { "n", 178578 },	-- Overseer Champion
								coord = { 25.0, 14.8, THE_MAW },
							}),
						},
					}),
					q(63836, {	-- Fangcrack's Fan Club
						provider = { "n", 178112 },	-- Rendle
						coord = { 31.2, 15.3, THE_MAW },
						groups = {
							objective(1, {	-- 0/12 Surprised Torghast enemies slain
								providers = {
									{ "n", 178125 },	-- Lumbering Creation
									{ "n", 178143 },	-- Flameforge Master
									{ "n", 178146 },	-- Skeletal Remains
									{ "n", 178148 },	-- Oddly Large Mawrat
									{ "n", 178144 },	-- Coldheart Binder
									{ "n", 178147 },	-- Deadsoul Scavenger
									{ "n", 178149 },	-- Mawrat
								},
							}),
							ach(15043, {	-- Hoarder of Torghast
								crs = { 178118 },	-- Fangcrack
								coord = { 31.1, 13.0, THE_MAW },
							}),
							n(179520, {	-- Broker Ve'kot
								-- Technically accurate but such a rare occurrence & possibility that it's not worth listing
								-- every 4th week + 1hr+ spawn time chance with 30 sec despawn... kek
								-- coord = { 31.0, 13.2, THE_MAW },
								-- groups = {
								-- 	i(186969, {	-- Collapsing Riftstone
								-- 		cost = { { "c", 1767, 100 } },	-- 100 Stygia
								-- 	}),
								-- },
							}),
						},
					}),
					q(63839, {	-- If Even One is Worthy
						qg = 178063,	-- The Accuser
						coord = { 30.9, 16.0, THE_MAW },
					}),
					q(63833, {	-- Terrorizing the Tremaculum
						provider = { "n", 178006 },	-- Prince Renathal
						coord = { 29.9, 17.1, THE_MAW },
						groups = {
							objective(1, {	-- 0/30 Tremaculum enemies slain
								providers = {
									{ "n", 162452 },	-- Dartanos <Flayer of Souls>
									{ "n", 168233 },	-- Ghastly Willbreaker
									{ "n", 171307 },	-- Grathalax <Master of Extraction>
									{ "n", 175425 },	-- Mawsworn Darkcaster
									{ "n", 178146 },	-- Skeletal Remains
									{ "n", 178212 },	-- Mawsworn Soulseeker
									{ "n", 178575 },	-- Deadeye Champion
									{ "n", 182201 },	-- Mawsworn Darkcaster
									{ "n", 167322 },	-- Mawsworn Shackler
									{ "n", 168673 },	-- Starving Shadehound
									{ "n", 171313 },	-- Willbreaker Acolyte
									{ "n", 178013 },	-- Nascent Shade
								},
							}),
						},
					}),
					q(63842, {	-- That's a Good Trick
						provider = { "n", 178172 },	-- Lady Moonberry
						coord = { 29.9, 17.1, THE_MAW },
						groups = {
							i(186102),	-- Lady Moonberry's Wand (QI!)
						},
					}),
					q(63841, {	-- The Skyhunt
						provider = { "n", 178180 },	-- Hunt-Captain Korayn
						coord = { 29.3, 18.1, THE_MAW },
						groups = {
							objective(1, {	-- 0/1 Use Korayn's Spear to ground a Mawsworn Hunter
								provider = { "i", 185949 },	-- Korayn's Spear
							}),
							objective(2, {	-- 0/8 Mawsworn Skylurker slain
								provider = { "n", 178349 },	-- Mawsworn Skylurker
								coord = { 25.8, 21.2, THE_MAW },
							}),
						},
					}),
					q(63840, {	-- They Grow Up So Quickly
						provider = { "n", 178179 },	-- Niya
						coord = { 29.5, 18.0, THE_MAW },
						groups = {
							i(186089),	-- Niya's Staff (QI!)
						},
					}),
					q(63834, {	-- Weapons of the Tremaculum
						provider = { "n", 178066 },	-- General Draven
						coord = { 30.0, 17.1, THE_MAW },
						groups = {
							objective(1, {	-- 0/6 Mawsworn Weapon
								provider = { "i", 185911 },	-- Mawsworn Weapon
								crs = {
									167322,	-- Mawsworn Shackler
									167323,	-- Mawsworn Deadeye
									168680,	-- Mawsworn Overseer
									175425,	-- Mawsworn Darkcaster
									178054,	-- Mawsworn Crusher
									178107,	-- Mawsworn Crusher
									178144,	-- Coldheart Binder
									178349,	-- Mawsworn Skylurker
									178575,	-- Deadeye Champion
									178576,	-- Shackler Champion
									178578,	-- Overseer Champion
								},
							}),
							objective(2, {	-- 0/6 Ghastly Crown
								provider = { "i", 185912 },	-- Ghastly Crown
								crs = {
									168233,	-- Ghastly Willbreaker
									178143,	-- Flameforge Master
									178490,	-- Ghastly Willbreaker
									178577,	-- Willbreaker Champion
								},
							}),
							objective(3, {	-- 0/6 Shade Eyes
								provider = { "i", 185913 },	-- Shade Eyes
								crs = {
									178789,	-- Soulstarved Shadower
									178820,	-- Famished Darkness
								},
							}),
						},
					}),
					q(63835, {	-- Wrath of the Party Herald
						provider = { "n", 178078 },	-- The Curator
						coord = { 30.3, 16.8, THE_MAW },
					}),
				})),
				n(TREASURES, {
					o(368948, {	-- Stolen Anima Vessel
						coords = {
							{ 25.2, 12.5, THE_MAW },
							{ 27.9, 19.4, THE_MAW },
						},
						questID = 64055,
						isWeekly = true,
					}),
					o(368949, {	-- Stolen Anima Vessel
						coords = {
							{ 26.1, 19.6, THE_MAW },
							{ 29.7, 11.6, THE_MAW },
						},
						questID = 64056,
						isWeekly = true,
					}),
				}),
			},
		}),
	}),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.SL, {
	m(SHADOWLANDS, {
		m(THE_MAW, {
			n(COVENANT_ASSAULTS, {
				timeline = { ADDED_9_1_0 },
				groups = {
					-- TODO: Stolen Anima Vessels probably need to be added at some point, but I'm not really sure how they work
					-- Example: NF ones are all the fuck over, in and out of the rift, some have multiple coords, can't tell when/how they reset, etc. So I am just throwing them here for now.
					-- Kyrian
					q(63820),	-- triggered when completing the final step of 'Kyrian Assault' (questID 63824) (spellID 351106)
					q(64077),	-- triggered when completing the final step of 'Kyrian Assault' (questID 63824)

					-- Necrolord
					q(63807),	-- selecting Boil Master Yetch to accompany you on You and What Army (spellID 350868)
					q(63809),	-- selecting Cutter Fin to accompany you on You and What Army (spellID 350870)
					q(63806),	-- selecting Flytrap to accompany you on You and What Army (spellID 350869)
					q(63808),	-- selecting Kearnen the Blade to accompany you on You and What Army (spellID 350866)
					q(63805),	-- selecting Winslow Swain to accompany you on You and What Army (spellID 350867)
					-- q(64147, name(HEADERS.NPC, 177767)),	-- triggered when turning in 'Pulling His Chain' (questID 63621) // Boil Master Yetch
					-- q(64148, name(HEADERS.NPC, 177771)),	-- triggered when completing 'Pulling His Chain' (questID 63621) // Cutter Fin
					-- q(64149, name(HEADERS.NPC, 177764)),	-- Completing any quest with Winslow Swan during necrolord assault (might be achievement "this army" pop) // Winslow Swain
					-- q(64150, name(HEADERS.NPC, 158300)),	-- turning in 'Centurion's March' (questID 63753) // Flytrap
					-- q(64151, name(HEADERS.NPC, 177769)),	-- Completed at the same time as 63669 (Somebody Feed Kevin) // Kearnen the Blade
					q(63544),	-- triggered when completing 'Necrolord Assault' (questID 63543) (spellID 349796)

					-- Night Fae
					q(63821),	-- triggered when completing 'Night Fae Assault' (questID 63823) (spellID 351107)

					-- Venthyr
					q(63938),	-- triggered when returning Shadow to Reldorn on "They Grow Up So Quickly"
					q(63939),	-- triggered when returning Goo Goo to Reldorn on "They Grow Up So Quickly"
					q(63940),	-- triggered when returning Roots to Reldorn on "They Grow Up So Quickly"
					q(63941),	-- triggered when returning Creep to Reldorn on "They Grow Up So Quickly"
					q(63942),	-- triggered when returning Bubbles to Reldorn on "They Grow Up So Quickly"
					q(63943),	-- triggered when returning Stinky to Reldorn on "They Grow Up So Quickly"
					q(64253),	-- triggered when walking through a Maw Mirror on the last part of the 'Venthyr Assault' (questID 63822) (spellID 355359)
					q(63819),	-- triggered when completing 'Venthyr Assault' (questID 63822) (spellID 351105)

					-- Stolen Anima Vessels
					q(64575),	-- After anima vessel, in Maw (rifted)
					q(64701),	-- Stolen Anima Supplies 2nd trigger ?
					q(64045),	-- The Maw repeatable treasure, Stolen Anima Vessel
					q(64003, {isDaily = true}),	-- looting Etherwyrm Cage Key (186190)

					-- Achievement The Zovaal Shuffle
					q(64153),	-- dancing near a forge for The Zovaal Shuffle
					q(64154),	-- dancing near a forge for The Zovaal Shuffle
					q(64155),	-- dancing near a forge for The Zovaal Shuffle
					q(64156),	-- dancing near a forge for The Zovaal Shuffle
					q(64157),	-- dancing near a forge for The Zovaal Shuffle
					q(64158),	-- dancing near a forge for The Zovaal Shuffle
					q(64160),	-- dancing near a forge for The Zovaal Shuffle
					q(64161),	-- dancing near a forge for The Zovaal Shuffle
				},
			}),
		}),
	}),
}));
