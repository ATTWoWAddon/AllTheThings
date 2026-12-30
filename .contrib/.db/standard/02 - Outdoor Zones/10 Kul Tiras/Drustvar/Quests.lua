---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local THIS_QUEST_APPEARS_TO_DROP_FROM_WHICHEVER_SISTER_DESCRIPTION = createLocalizationString({
	readable = "This quest appears to drop from whichever Sister you kill last.",
	constant = "THIS_QUEST_APPEARS_TO_DROP_FROM_WHICHEVER_SISTER_DESCRIPTION",
	export = true,
	text = {
		en = "This quest appears to drop from whichever Sister you kill last.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "此任务似乎会由你最后击杀的那位姐妹掉落。",
		-- TODO: tw = "",
	},
});
local YOU_MUST_ACCEPT_THE_QUEST_SEEING_SPIRITS_IN_DESCRIPTION = createLocalizationString({
	readable = "You must accept the quest Seeing Spirits in order for this Bonus Objective to activate.",
	constant = "YOU_MUST_ACCEPT_THE_QUEST_SEEING_SPIRITS_IN_DESCRIPTION",
	export = true,
	text = {
		en = "You must accept the quest |cffffff00Seeing Spirits|r in order for this Bonus Objective to activate.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "你必须接受任务|cffffff00看见幽灵|r，此奖励目标才会激活。",
		-- TODO: tw = "",
	},
});
local YOU_MUST_ACCEPT_THE_QUEST_SIGNS_AND_PORTENTS_DESCRIPTION = createLocalizationString({
	readable = "You must accept the quest Signs and Portents in order for this Bonus Objective to activ...",
	constant = "YOU_MUST_ACCEPT_THE_QUEST_SIGNS_AND_PORTENTS_DESCRIPTION",
	export = true,
	text = {
		en = "You must accept the quest |cffffff00Signs and Portents|r in order for this Bonus Objective to activate.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "你必须接受任务|cffffff00征兆与预兆|r，此奖励目标才会激活。",
		-- TODO: tw = "",
	},
});

maproot(KUL_TIRAS, DRUSTVAR, {
	timeline = { ADDED_8_0_1 },
	groups = {
		n(QUESTS, {	-- [Alliance]
			q(50970, {	-- A Farmer's Fate
				sourceQuests = { 48622 },	-- The Vanishing Lord
				provider = { "n", 135976 },	-- Morwin Gladeheart
				coord = { 29.9, 40.4, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- May have additional/different source quest(s); needs confirmation.
				-- Not required for "Drust Do It."
			}),
			q(49443, {	-- A Lesson in Witch Hunting
				sourceQuests = { 48986 },	-- Take the High Road
				provider = { "n", 129642 },	-- Lucille Waycrest
				coord = { 36.8, 50.1, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Candle lit
						provider = { "o", 278378 },	-- Candle
						coord = { 36.9, 50.0, DRUSTVAR },
					}),
					objective(3, {	-- 0/1 Lucille's Sewing Kit
						providers = {
							{ "i", 156515 },	-- Lucille's Sewing Kit
							{ "o", 279388 },	-- Lucille's Pack
						},
						coord = { 36.9, 50.1, DRUSTVAR },
					}),
				},
			}),
			q(50327, {	-- A Little 'Pick Me Up'
				sourceQuests = {
					50306,	-- Odds and Ends
					50265,	-- Saving Master Ashton
				},
				provider = { "n", 133126 },	-- Marten Webb
				coord = { 20.6, 57.4, DRUSTVAR },
				races = ALLIANCE_ONLY,
			}),
			q(50174, {	-- All Wrapped Up
				sourceQuests = { 50149 },	-- A Weather Eye
				provider = { "n", 132374 },	-- Elsie Wright
				coord = { 34.6, 30.71, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- May be available earlier; needs confirmation.
				groups = {
					objective(1, {	-- 0/8 Miners rescued
						provider = { "n", 132377 },	-- Bleak Hills Miner
						coord = { 35.6, 31.6, DRUSTVAR },
					}),
				},
			}),
			q(50903, {	-- A Missing Master
				sourceQuests = { 49939 },	-- So Long, Sister
				provider = { "n", 131469 },	-- Marten Webb
				coord = { 25.5, 70.1, DRUSTVAR },
				races = ALLIANCE_ONLY,
			}),
			q(48538, {	-- An Airtight Alibi
				sourceQuests = { 48523 },	-- The Murderous Matron
				provider = { "n", 126310 },	-- Evelyn Pare
				coord = { 70.0, 60.2, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Awarded "An Airtight Alibi" criteria.
			}),
			q(49259, {	-- And Justice For All
				sourceQuests = { 48538 },	-- An Airtight Alibi
				provider = { "n", 125380 },	-- Lucille Waycrest
				coord = { 70.0, 42.8, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Lucille untied
						provider = { "n", 125380 },	-- Lucille Waycrest
						coord = { 70.0, 42.8, DRUSTVAR },
					}),
					i(155126),	-- Reade's Waraxe
					i(155152),	-- Witchrend Greatsword
					i(155148),	-- Silverwood Spire
					i(155583),	-- Hexward Spellblade
					i(158647),	-- Everit's Morning Star
					i(155130),	-- Hag-Hunter Crossbow
					i(155584),	-- Crone Sticker
					i(158646),	-- Curseform Sickle
					i(155143),	-- Marshal's Halberd
					i(159536),	-- Gol Osigr Hammer
					--
					h(i(161302)),	-- Scorching Sands Mace
					h(i(161298)),	-- Strong Juju Bloodhexxer
				},
			}),
			q(50988, {	-- An Economic Opportunity
				provider = { "n", 136234 },	-- Cesi Loosecannon
				coord = { 22.8, 46.2, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Tranquil Charm
						provider = { "i", 159143 },	-- Tranquil Charm
					}),
				},
			}),
			q(50175, {	-- An Eight-Legged Curse
				sourceQuests = { 50149 },	-- A Weather Eye
				provider = { "n", 132374 },	-- Elsie Wright
				coord = { 34.6, 30.71, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- May be available earlier; needs confirmation.
				groups = {
					objective(1, {	-- 0/20 Bilefang spiders slain
						providers = {
							{ "n", 132317 },	-- Bilefang Hunter
							{ "n", 132318 },	-- Bilefang Skitterer
							{ "n", 132399 },	-- Bilefang Skitterer
						},
						coords = {
							{ 36.6, 32.0, DRUSTVAR },
							{ 33.8, 30.0, DRUSTVAR },
						},
					}),
				},
			}),
			q(53463, {	-- An Eight-Legged Curse
				provider = { "n", 143871 },	-- Foreman Cogbutton
				coord = { 34.6, 30.6, DRUSTVAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Bilefang spiders slain
						providers = {
							{ "n", 132317 },	-- Bilefang Hunter
							{ "n", 132318 },	-- Bilefang Skitterer
							{ "n", 132399 },	-- Bilefang Skitterer
						},
						coords = {
							{ 36.6, 32.0, DRUSTVAR },
							{ 33.8, 30.0, DRUSTVAR },
						},
					}),
				},
			}),
			q(49807, {	-- A New Order
				sourceQuests = {
					49803,	-- Changing of the Guard
					49804,	-- Sharp Thinking
					-- Definitely requires "Changing of the Guard;" may not require others. Needs confirmation.
					-- Awarded "A New Order" criteria.
				},
				provider = { "n", 129642 },	-- Lucille Waycrest
				coord = { 36.8, 50.1, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Recruits inducted
						providers = {
							{ "n", 131103 },	-- Captain Joan Cleardawn <Waycrest Guard>
							{ "n", 131111 },	-- Lieutenant Sterntide <Waycrest Guard>
							{ "n", 122110 },	-- Falconer Notley <Waycrest Guard>
							{ "n", 122112 },	-- Ensign Yorrick <Waycrest Guard>
							{ "n", 122115 },	-- Ensign Mace <Waycrest Guard>
						},
					}),
					objective(2, {	-- 0/1 Lucille's orders issued
						provider = { "i", 156532 },	-- Inquisitor's Regalia
					}),
					azeriteItem(155107),	-- Banisher Cowl
					azeriteItem(155104),	-- Waycrest Militia Helmet
					azeriteItem(160888),	-- Banisher Jerkin
					azeriteItem(160890),	-- Waycrest Militia Battleplate
					azeriteItem(160889),	-- Crone-Seeker's Chainmail
					azeriteItem(155106),	-- Crone-Seeker's Helm
					azeriteItem(160891, { timeline = { CREATED_8_0_1 }}),	-- Wickerwoven Robe
					azeriteItem(160887),	-- Wickerwoven Vestments
					azeriteItem(155105),	-- Wickerwoven Crown
					azewrongItem(175301),	-- Banisher Cowl (no azerite version)
					azewrongItem(175298),	-- Waycrest Militia Helmet (no azerite version)
					azewrongItem(175380),	-- Banisher Jerkin (no azerite version)
					azewrongItem(175382),	-- Waycrest Militia Battleplate (no azerite version)
					azewrongItem(175381),	-- Crone-Seeker's Chainmail (no azerite version)
					azewrongItem(175300),	-- Crone-Seeker's Helm (no azerite version)
					azewrongItem(175379),	-- Wickerwoven Vestments (no azerite version)
					azewrongItem(175299),	-- Wickerwoven Crown (no azerite version)
				},
			}),
			q(50253, {	-- An Improvised Arsenal
				sourceQuests = {
					50151,	-- A Steady Ballast
					50173,	-- Precious Metals
				},
				provider = { "n", 131638 },	-- Lucille Waycrest
				coord = { 31.4, 30.2, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak with Angus Ballaster
						provider = { "n", 132193 },	-- Angus Ballaster <Blacksmith>
						coord = { 24.4, 37.0, DRUSTVAR },
					}),
					objective(5, {	-- 0/1 Battered Hand Cannon
						providers = {
							{ "i", 156853 },	-- Battered Hand Cannon
							{ "o", 281137 },	-- Assorted Salvage
						},
						coord = { 31.9, 29.7, DRUSTVAR },
					}),
				},
			}),
			q(50450, {	-- An Offensive Harvest
				sourceQuests = { 50449 },	-- Reeking Refuge
				provider = { "n", 133839 },	-- Harris Hocking
				coord = { 27.0, 25.2, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/7 Aromatic Onion
						providers = {
							{ "i", 157807 },	-- Aromatic Onion
							{ "o", 281379 },	-- Aromatic Onion
						},
						coords = {
							{ 27.3, 24.6, DRUSTVAR },
							{ 27.3, 25.7, DRUSTVAR },
						},
					}),
				},
			}),
			q(48113, {	-- A Pungent Solution
				sourceQuests = { 48111 },	-- Trial by Superstition
				provider = { "n", 125380 },	-- Lucille Waycrest
				coord = { 70.0, 42.8, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Juicy Onion
						providers = {
							{ "i", 151934 },	-- Juicy Onion
							{ "o", 272769 },	-- Onion
						},
						coords = {
							{ 65.4, 42.4, DRUSTVAR },
							{ 65.4, 42.5, DRUSTVAR },
							{ 65.5, 42.5, DRUSTVAR },
							{ 66.3, 41.8, DRUSTVAR },
							{ 66.5, 42.5, DRUSTVAR },
							{ 66.6, 42.1, DRUSTVAR },
						},
					}),
				},
			}),
			q(48522, {	-- A Revealing Missive
				description = THIS_QUEST_APPEARS_TO_DROP_FROM_WHICHEVER_SISTER_DESCRIPTION,
				sourceQuests = { 48520 },	-- The Three Sisters
				qs = 152587,	-- Levae's Missive (QS!)
				races = ALLIANCE_ONLY,
				crs = {
					126144,	-- Sister Ashwell
					126522,	-- Sister Early
					126523,	-- Sister Mooring
				},
			}),
			q(48682, {	-- A Simple Sacrifice
				sourceQuests = { 48679 },	-- Mind the Hives
				provider = { "n", 127396 },	-- Initiate Peony
				coord = { 59.0, 22.3, DRUSTVAR },
				races = ALLIANCE_ONLY,
			}),
			q(51018, {	-- Asking for a Friend
				sourceQuests = { 50978 },	-- Out With the Old Boss
				provider = { "n", 136184 },	-- Kane Carlyle
				coord = { 20.8, 46.0, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Not required for "Drust Do It."
				groups = {
					objective(2, {	-- 0/1 Century Sauce
						provider = { "i", 159678 },	-- Century Sauce
					}),
				},
			}),
			q(48941, {	-- A Slight Detour
				sourceQuests = { 49259 },	-- And Justice For All
				provider = { "n", 125380 },	-- Lucille Waycrest
				coord = { 69.6, 43.3, DRUSTVAR },
				races = ALLIANCE_ONLY,
			}),
			q(50151, {	-- A Steady Ballast
				sourceQuests = { 50149 },	-- A Weather Eye
				provider = { "n", 131636 },	-- Marshal Everit Reade
				coord = { 31.36, 30.31, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Angus Ballaster found
						provider = { "n", 132193 },	-- Angus Ballaster <Blacksmith>
						coord = { 24.4, 37.0, DRUSTVAR },
					}),
				},
			}),
			q(50454, {	-- A Traitor's Death
				sourceQuests = { 50453 },	-- Barrier Buster (must be ON quest to pick up this one)
				provider = { "n", 131636 },	-- Marshal Everit Reade
				coord = { 31.3, 30.2, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Captain Goodspeed slain
						provider = { "n", 133841 },	-- Captain Goodspeed
						coord = { 29.0, 19.2, DRUSTVAR },
					}),
					i(158599),	-- Wickerwoven Grips
					i(158600),	-- Banisher Handwraps
					i(158601),	-- Crone-Seeker's Handguards
					i(158602),	-- Waycrest Militia Handguards
					i(155462),	-- Wickerwoven Legwraps
					i(155471),	-- Banisher Trousers
					i(155479),	-- Crone-Seeker's Chausses
					i(155487),	-- Waycrest Militia Legplates
				},
			}),
			q(50036, {	-- A Weapon of Old
				sourceQuests = { 50092 },	-- Curiously Strong
				provider = { "n", 131448 },	-- Warren Ashton
				coord = { 25.2, 67.1, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak with Warren Ashton
						provider = { "n", 131448 },	-- Warren Ashton <Master Alchemist>
						coord = { 25.2, 67.2, DRUSTVAR },
					}),
				},
			}),
			q(50149, {	-- A Weather Eye
				sourceQuests = { 50003 },	-- The First Watch
				provider = { "n", 131636 },	-- Marshal Everit Reade
				coord = { 31.2, 29.9, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Falconer's Whistle
						provider = { "i", 156855 },	-- Falconer's Whistle
					}),
				},
			}),
			q(53462, {	-- All Wrapped Up
				provider = { "n", 143871 },
				coord = { 34.6, 30.6, DRUSTVAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Miners rescued
						provider = { "n", 132377 },	-- Bleak Hills Miner
						coord = { 35.6, 31.6, DRUSTVAR },
					}),
				},
			}),
			q(50453, {	-- Barrier Buster
				sourceQuests = { 50446 },	-- Witchrending
				provider = { "n", 132193 },	-- Angus Ballaster
				coord = { 31.7, 29.5, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Blasting Powder
						providers = {
							{ "i", 157800 },	-- Blasting Powder
							{ "o", 281387 },	-- Blasting Powder
						},
						coords = {
							{ 29.0, 19.1, DRUSTVAR },
							{ 29.2, 21.1, DRUSTVAR },
							{ 29.3, 22.6, DRUSTVAR },
							{ 29.5, 20.1, DRUSTVAR },
						},
					}),
				},
			}),
			q(47947, {	-- Big Bad Wolves
				sourceQuests = { 47945 },	-- To Market, To Market
				provider = { "n", 124786 },	-- Thomas Staughton
				coord = { 63.2, 27.1, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Spellbound beasts slain
						providers = {
							{ "n", 124814 },	-- Hexed Howler
							{ "n", 128513 },	-- Animated Guardian
						},
						coord = { 63.4, 30.2, DRUSTVAR },
					}),
				},
			}),
			q(48883, {	-- Big Gulls Won't Die
				sourceQuests = { 48880, 48904 },	-- Mean Gulls & Take the Bait
				provider = { "n", 127558 },	-- Art Hughie
				coord = { 71.7, 50.4, DRUSTVAR },
				-- May also require "The Reel Deal;" needs confirmation.
				groups = {
					objective(1, {	-- 0/1 Brinebeak slain
						provider = { "n", 127553 },	-- Brinebeak
						coord = { 71.4, 49.2, DRUSTVAR },
					}),
					i(155459),	-- Anglin' Art's Sandals
					i(155468),	-- Anglin' Art's Treads
					i(155476),	-- Anglin' Art's Waders
					i(155484),	-- Anglin' Art's Stompers
					i(160578),	-- Anglin' Art's Bag o' Fish
				},
			}),
			q(50266, {	-- Bittersweet
				sourceQuests = { 50265 },	-- Saving Master Ashton (must be ON quest to pick this one up)
				provider = { "n", 133101 },	-- Samantha Sweet
				coord = { 21.1, 55.0, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(6, {	-- 0/1 Return Samantha's gear
						provider = { "n", 133101 },	-- Samantha Sweet
						coord = { 21.2, 55.2, DRUSTVAR },
					}),
				},
			}),
			q(50761, {	-- Blood in the Chapel
				sourceQuests = { 50760 },	-- From This Day Forward
				provider = { "n", 132994 },	-- Lord Arthur Waycrest
				coord = { 23.2, 12.6, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Not required for "Drust Do It."
				groups = {
					objective(1, {	-- 0/10 Red Hand Assassin slain
						provider = { "n", 134926 },	-- Red Hand Assassin
						coord = { 23.2, 12.8, DRUSTVAR },
					}),
				},
			}),
			q(52075, {	-- Boned
				sourceQuests = { 52074 },	-- Deliverance
				provider = { "n", 139912 },	-- Ranger Wons
				coord = { 61.9, 59.2, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Not required for "Drust Do It."
				groups = {
					objective(1, {	-- 0/8 Vengeful Bones slain
						provider = { "n", 128703 },	-- Vengeful Bones
						coord = { 59.4, 66.0, DRUSTVAR },
					}),
				},
			}),
			q(50238, {	-- Bramblethorn
				sourceQuests = { 49939 },	-- So Long, Sister
				provider = { "n", 132966 },	-- Lynn Sweet
				coord = { 26.9, 71.3, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Not required for "Drust Do It."
				groups = {
					objective(1, {	-- 0/1 Lord Sharptooth
						provider = { "i", 156830 },	-- Lord Sharptooth
						coord = { 24.8, 68.6, DRUSTVAR },
						cr = 132734,	-- Bramblethorn
					}),
				},
			}),
			q(50001, {	-- Breaking Hag
				sourceQuests = { 49896 },	-- To Falconhurst
				provider = { "n", 131879 },	-- Inquisitor Cleardawn
				coord = { 26.9, 65.8, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/15 Briarwood Monsters slain
						providers = {
							{ "n", 131372 },	-- Briarwood Hound
							{ "n", 131388 },	-- Briarwood Subjugator
							{ "n", 133036 },	-- Briarwood Sentry
							{ "n", 131373 },	-- Briarwood Invader
							{ "n", 131883 },	-- Briarwood Invader
							{ "n", 135486 },	-- Briarwood Evoker
						},
					}),
				},
			}),
			q(50457, {	-- Break on Through
				sourceQuests = { 50453 },	-- Barrier Buster
				provider = { "n", 131642 },	-- Inquisitor Sterntide
				coord = { 30.6, 21.6, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Awarded "Break on Through" criteria."
			}),
			q(50090, {	-- Building Defenses
				sourceQuests = { 50903 },	-- A Missing Master
				provider = { "n", 131442 },	-- Leandro Royston
				coord = { 25.5, 70.1, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Not required for "Drust Do It."
				groups = {
					i(160189),	-- Wickerwoven Footwraps
					i(160190),	-- Banisher Footwraps
					i(160191),	-- Crone-Seeker's Treads
					i(160192),	-- Waycrest Militia Boots
					i(158611),	-- Wickerwoven Woolies
					i(158612),	-- Banisher Pantaloons
					i(158613),	-- Crone-Seeker's Pants
					i(158614),	-- Waycrest Militia Legguards
				},
			}),
			q(52484, {	-- Buried Power
				sourceQuests = { 52482 },	-- The Old Bear
				provider = { "n", 141894 },	-- Ulfar
				coord = { 45.2, 45.8, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Drust Runestone
						provider = { "i", 162526 },	-- Drust Runestone
					}),
				},
			}),
			q(49803, {	-- Changing of the Guard
				sourceQuests = { 49443 },	-- A Lesson in Witch Hunting
				provider = { "n", 129643 },	-- Marshal Everit Reade
				coord = { 36.9, 50.0, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Captain Cleardawn recruited
						provider = { "n", 131103 },	-- Captain Joan Cleardawn <Waycrest Guard>
						coord = { 36.8, 50.0, DRUSTVAR },
					}),
					objective(2, {	-- 0/1 Ensign Yorrick recruited
						provider = { "n", 122112 },	-- Ensign Yorrick <Waycrest Guard>
						coord = { 36.8, 50.0, DRUSTVAR },
					}),
					objective(3, {	-- 0/1 Lieutenant Sterntide recruited
						provider = { "n", 131111 },	-- Lieutenant Sterntide <Waycrest Guard>
						coord = { 36.8, 50.0, DRUSTVAR },
					}),
					objective(4, {	-- 0/1 Ensign Mace recruited
						provider = { "n", 122115 },	-- Ensign Mace <Waycrest Guard>
						coord = { 36.8, 50.0, DRUSTVAR },
					}),
					objective(5, {	-- 0/1 Falconer Notley recruited
						provider = { "n", 122110 },	-- Falconer Notley <Waycrest Guard>
						coord = { 36.8, 50.0, DRUSTVAR },
					}),
				},
			}),
			q(48683, {	-- Changing Seasons
				sourceQuests = { 48682 },	-- A Simple Sacrifice
				provider = { "n", 127418 },	-- Edwin Maldus
				coord = { 56.5, 23.9, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Follow Edwin
						providers = {
							{ "n", 126979 },	-- Edwin Maldus
							{ "n", 127418 },	-- Edwin Maldus
						},
						coords = {
							{ 59.4, 22.0, DRUSTVAR },
							{ 56.4, 24.0, DRUSTVAR },
						},
					}),
					objective(2, {	-- 0/1 Wicker Man burned
						provider = { "n", 127292 },	-- Wicker Man
					}),
					i(158592),	-- Wickerwood Torch
					i(158594),	-- Barbthorn Bulwark
					i(158615),	-- Wickerwoven Belt
					i(158616),	-- Banisher Waistcord
					i(158617),	-- Crone-Seeker's Cinch
					i(158618),	-- Waycrest Militia Greatbelt
				},
			}),
			q(48521, {	-- Charming the Lifeless
				sourceQuests = { 48519 },	-- Hope They Can't Swim
				provider = { "o", 273814 },	-- Bladed Charm
				coord = { 70.0, 62.8, DRUSTVAR },
				races = ALLIANCE_ONLY,
				qi = 152590,	-- Wicker Charm (PQI!)
				groups = {
					objective(1, {	-- 0/1 Dormant Ravager controlled
						provider = { "n", 130606 },	-- Dormant Ravager
						coord = { 70.0, 63.0, DRUSTVAR },
					}),
				},
			}),
			q(49295, {	-- Clear-Cutting
				sourceQuests = { 48171 },	-- The Curse of Fletcher's Hollow
				provider = { "n", 126310 },	-- Evelyn Pare
				coord = { 70.0, 60.2, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Curseformed Familiar slain
						provider = { "n", 126151 },	-- Curseformed Familiar
						coord = { 69.4, 60.4, DRUSTVAR },
					}),
				},
			}),
			q(49898, {	-- Clear Victory
				sourceQuests = { 49807 },	-- A New Order
				provider = { "n", 135085 },	-- Captain Lilian Nottley
				coord = { 39.7, 57.9, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/15 Drust Skeletons slain
						providers = {
							{ "n", 130849 },	-- Fallen Defender
							{ "n", 137758 },	-- Drust Evoker
						},
						coord = { 39.6, 57.8, DRUSTVAR },
					}),
				},
			}),
			q(50445, {	-- Controlling the Situation
				sourceQuests = { 50370 },	-- Deeper Into the Woods
				provider = { "n", 133105 },	-- Warren Ashton
				coord = { 24.5, 56.6, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Control Charm
						provider = { "i", 157821 },	-- Control Charm
						coords = {
							{ 57.6, 30.0, DRUSTVAR },
							{ 24.7, 50.7, DRUSTVAR },
						},
						cr = 137587,	-- Haunted Servitor
					}),
					i(158557),	-- Heartsbane Charm
				},
			}),
			q(47981, {	-- Cracking the Curse
				sourceQuests = { 47979 },	-- Witch Hunt (must be ON this quest and sit on the stool for this quest to become available)
				provider = { "o", 272422 },	-- Gentle's Spellbook
				coord = { 60.5, 31.4, DRUSTVAR },
				races = ALLIANCE_ONLY,
			}),
			q(48524, {	-- Culling the Coven
				sourceQuests = {
					48522,	-- A Revealing Missive
					48521,	-- Charming the Lifeless
					48520,	-- The Three Sisters
				},
				provider = { "n", 126310 },	-- Evelyn Pare
				coord = { 70.0, 60.2, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/25 Heartsbane minions slain
						providers = {
							{ "n", 126410 },	-- Heartsbane Acolyte
							{ "n", 129059 },	-- Curseformed Servitor
							{ "n", 131669 },	-- Jagged Hound
							{ "n", 137851 },	-- Blighted Essence
							{ "n", 129058 },	-- Curseformed Thrasher
							{ "n", 129656 },	-- Thornhound
							{ "n", 137850 },	-- Blighted Fiend
						},
					}),
				},
			}),
			q(47950, {	-- Cured Ham
				sourceQuests = { 47949 },	-- That's Not My Fetish
				provider = { "n", 124786 },	-- Thomas Staughton
				coord = { 63.2, 27.1, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- May have additional source quests; needs confirmation.
				groups = {
					objective(1, {	-- 0/1 Pig Effigy burned
						provider = { "i", 153432 },	-- Pig Fetish
					}),
					objective(2, {	-- 0/1 Pig Fetish
						provider = { "i", 151793 },	-- Pig Fetish
					}),
				},
			}),
			q(50092, {	-- Curiously Strong
				sourceQuests = { 50903 },	-- A Missing Master
				provider = { "n", 131448 },	-- Warren Ashton
				coord = { 25.3, 67.8, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Fires extinguished
						providers = {
							{ "n", 132696 },	-- Small Fire
							{ "n", 132719 },	-- Large Fire
						},
					}),
					i(156828),	-- Frost Potion (QI!)
				},
			}),
			q(51020, {	-- Cutthroat Business Practices
				sourceQuests = { 50988 },	-- An Economic Opportunity
				provider = { "n", 136227 },	-- Fixi Slyshiv
				coord = { 20.8, 46.1, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Not required for "Drust Do It."
				groups = {
					objective(1, {	-- 0/1 Gary Cofferdam slain
						provider = { "n", 136294 },	-- Gary Cofferdam <Irontide Raiders>
						coord = { 21.4, 43.6, DRUSTVAR },
					}),
				},
			}),
			q(50370, {	-- Deeper Into the Woods
				sourceQuests = { 50327 },	-- A Little 'Pick Me Up'
				provider = { "n", 133098 },	-- Inquisitor Cleardawn
				coord = { 20.6, 57.4, DRUSTVAR },
				races = ALLIANCE_ONLY,
			}),
			q(52074, {	-- Deliverance
				sourceQuests = { 48947 },	-- Gol Koval
				provider = { "n", 125457 },	-- Rebecca Hale
				coord = { 64.5, 54.8, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Not required for "Drust Do It."
				groups = {
					i(161124),	-- Emergency Supplies (QI!)
				},
			}),
			q(50152, {	-- Digging for Scraps
				sourceQuests = { 50149 },	-- A Weather Eye
				provider = { "n", 131641 },	-- Inquisitor Yorrick
				coord = { 26.2, 36.0, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- May be available earlier; needs confirmation.
				groups = {
					objective(1, {	-- 0/10 Quality Salvage
						providers = {
							{ "i", 156663 },	-- Quality Salvage
							{ "o", 281103 },	-- Quality Salvage
							{ "o", 281104 },	-- Quality Salvage
							{ "o", 281105 },	-- Quality Salvage
						},
						coords = {
							{ 25.9, 36.4, DRUSTVAR },
							{ 25.3, 36.7, DRUSTVAR },
							{ 24.5, 35.9, DRUSTVAR },
						},
						cr = 131530,	-- Hexthralled Guardsman
					}),
				},
			}),
			q(48963, {	-- Diversionary Tactics
				sourceQuests = {
					48943,	-- Salvage Rights
					48942,	-- Yeti to Rumble
				},
				provider = { "n", 127715 },	-- Lucille Waycrest
				coord = { 44.7, 28.5, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- May only require "Yeti to Rumble;" needs confirmation.
				groups = {
					objective(1, {	-- 0/1 Frostmange slain
						provider = { "n", 127794 },	-- Frostmange
						coord = { 45.2, 28.6, DRUSTVAR },
					}),
				},
			}),
			q(49890, {	-- Drustfall
				sourceQuests = {
					48517,	-- Honorable Discharge
					48184,	-- Pieces of History
				},
				provider = { "n", 130933 },	-- Inquisitor Cleardawn
				coord = { 36.5, 61.3, DRUSTVAR },	-- may change if the stones aren't always in the same order?
				races = ALLIANCE_ONLY,
				-- Awarded "Clear Victory" criteria. Presumably this should be awarded by the "Clear Victory" quest, but "Drustfall" must also be required for the criteria.
				groups = {
					objective(2, {	-- 0/1 Runekeeper Construct slain
						provider = { "n", 130946 },	-- Runekeeper Construct
						coord = { 40.4, 62.6, DRUSTVAR },
					}),
					i(158581),	-- Shimmering Quicksilver Drape
					i(155573),	-- Rowanwood Loop
				},
			}),
			q(50451, {	-- Eating Through the Defenses
				sourceQuests = { 50449 },	-- Reeking Refuge
				provider = { "n", 133839 },	-- Harris Hocking
				coord = { 27.0, 25.2, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Scavenging Boar slain
						provider = { "n", 133822 },	-- Scavenging Boar
						coord = { 27.8, 25.0, DRUSTVAR },
					}),
				},
			}),
			q(52149, {	-- Everburning
				sourceQuests = {
					50533,	-- Stick It To 'Em!
					50639,	-- Waycrest Manor: The Fallen Mother
				},
				provider = { "n", 129642 },	-- Lucille Waycrest
				coord = { 36.8, 50.1, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak to Lucille to begin ceremony
						provider = { "n", 129642 },	-- Lucille Waycrest
						coord = { 36.8, 50.0, DRUSTVAR },
					}),
					objective(2, {	-- 0/1 Present Regalia
						provider = { "i", 161247 },	-- Marshal's Regalia
					}),
				},
			}),
			q(51001, {	-- Every Day I'm Smugglin'
				sourceQuests = { 50978 },	-- Out With the Old Boss
				provider = { "n", 136140 },	-- Clonk Greaseybit
				coord = { 20.9, 43.6, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Not required for "Drust Do It."
				groups = {
					objective(1, {	-- 0/5 Smuggled Goods
						providers = {
							{ "i", 159680 },	-- Smuggled Goods
							{ "o", 287160 },	-- Smuggled Goods
						},
						coords = {
							{ 17.2, 45.9, DRUSTVAR },
							{ 18.4, 45.4, DRUSTVAR },
							{ 18.8, 46.5, DRUSTVAR },
							{ 18.9, 47.7, DRUSTVAR },
						},
					}),
				},
			}),
			q(50063, {	-- Fighting with Fire
				sourceQuests = { 50036 },	-- A Weapon of Old
				provider = { "n", 131448 },	-- Warren Ashton
				coord = { 25.2, 67.1, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Awarded "Fighting with Fire" criteria.
				qi = 156710,	-- Liquid Fire Flask (PQI!)
				groups = {
					objective(1, {	-- 0/3 Briarwood Bulwark slain
						provider = { "n", 133072 },	-- Briarwood Bulwark
						coord = { 24.2, 66.2, DRUSTVAR },
					}),
					i(155162),	-- Band of Wortcunning
					i(155159),	-- Waycrest Inquisitor's Cloak
				},
			}),
			q(50760, {	-- From This Day Forward
				sourceQuests = { 50759 },	-- Running Late
				provider = { "n", 134953 },	-- Alexander Treadward
				coord = { 23.3, 12.5, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Not required for "Drust Do It."
			}),
			q(47980, {	-- Furious Familiars
				sourceQuests = { 47979 },	-- Witch Hunt (must be ON this quest and sit on the stool for this quest to become available)
				provider = { "n", 125093 },	-- Fallhaven Villager
				coord = { 60.8, 30.6, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Enthralled Wildlife slain
						providers = {
							{ "n", 124885 },	-- Bewitched Darkmaw
							{ "n", 124890 },	-- Ensorcelled Bonepicker
						},
						coords = {
							{ 58.8, 29.8, DRUSTVAR },
							{ 59.4, 28.2, DRUSTVAR },
						},
					}),
				},
			}),
			q(48947, {	-- Gol Koval
				sourceQuests = { 49259 },	-- And Justice For All
				provider = { "n", 127743 },	-- Auntie Amanda Hale
				coord = { 69.5, 43.7, DRUSTVAR },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,	-- for "Deliverance"
				-- Not required for "Drust Do It."
			}),
			q(50953, {	-- Greenstalker
				sourceQuests = { 51543 },	-- Saplings in the Snow
				provider = { "n", 135861 },	-- Adalyn Forestwatcher
				coord = { 33.4, 65.1, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Not required for "Drust Do It."
				groups = {
					objective(1, {	-- 0/1 Greenstalker slain
						providers = {
							{ "n", 135868 },	-- Greenstalker
							{ "n", 135869 },	-- Greenstalker
						},
						coord = { 34.4, 61.6, DRUSTVAR },
					}),
				},
			}),
			q(48165, {	-- Harmful If Swallowed
				sourceQuests = { 48111 },	-- Trial by Superstition
				provider = { "n", 125380 },	-- Lucille Waycrest
				coord = { 70.0, 42.8, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Intact Venom Gland
						provider = { "i", 151935 },	-- Intact Venom Gland
						coord = { 69.8, 39.8, DRUSTVAR },
						cr = 125452,	-- Shallows Saurolisk
					}),
				},
			}),
			q(52485, {	-- Hatred's Focus
				sourceQuests = { 52482 },	-- The Old Bear
				provider = { "n", 141894 },	-- Ulfar
				coord = { 45.2, 45.8, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Unearth Korvash's Bones
						provider = { "o", 294027 },	-- Korvash's Bones
						coord = { 39.3, 65.4, DRUSTVAR },
					}),
					objective(2, {	-- 0/1 Korvash's Skull
						provider = { "i", 162527 },	-- Korvash's Skull
						coord = { 39.2, 65.4, DRUSTVAR },
						cr = 142097,	-- Korvash
					}),
				},
			}),
			q(50585, {	-- Hexecutioner
				sourceQuests = { 50457 },	-- Break on Through
				provider = { "n", 131636 },	-- Marshal Everit Reade
				coord = { 31.0, 20.2, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/13 Heartsbane witches slain
						providers = {
							{ "n", 134237 },	-- Heartsbane Disciple
							{ "n", 134239 },	-- Coven Hexcaller
							{ "n", 134240 },	-- Coven Headmistress
							{ "n", 134310 },	-- Heartsbane Disciple
						},
						coords = {
							{ 31.0, 16.8, DRUSTVAR },
							{ 30.4, 17.6, DRUSTVAR },
							{ 35.6, 11.8, DRUSTVAR },
							{ 32.6, 19.8, DRUSTVAR },
						},
					}),
				},
			}),
			q(50456, {	-- Hexed Hatchlings
				sourceQuests = { 50446 },	-- Witchrending
				provider = { "n", 131640 },	-- Inquisitor Notley
				coord = { 31.2, 22.7, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- May be available earlier; needs confirmation.
				-- Not required for "Drust Do It."
				qi = 157845,	-- Falconer's Whistle (PQI!)
				groups = {
					objective(1, {	-- 0/7 Wicker Charms destroyed
						provider = { "n", 134051 },	-- Wicker Charm
					}),
				},
			}),
			q(49806, {	-- Hidden Dealings
				sourceQuests = { 49804 },	-- Sharp Thinking
				qs = 156517,	-- Hastily Drawn Map (QS!)
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Sister Littlefield slain
						provider = { "n", 131364 },	-- Sister Littlefield <Heartsbane Coven>
					}),
				},
			}),
			q(50177, {	-- Hold the Barricade!
				sourceQuests = {
					50001,	-- Breaking Hag
					50251,	-- Spell Bound
				},
				provider = { "n", 131879 },	-- Inquisitor Cleardawn
				coord = { 25.7, 70.2, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak with Inquisitor Cleardawn
						provider = { "n", 131879 },	-- Inquisitor Cleardawn <Order of Embers>
						coord = { 25.8, 70.2, DRUSTVAR },
					}),
					i(160202),	-- Banisher Bands
					i(158624),	-- Banisher Strap
					i(160203),	-- Crone-Seeker's Bands
					i(158625),	-- Crone-Seeker's Girdle
					i(160204),	-- Waycrest Militia Bindings
					i(158626),	-- Waycrest Militia Cinch
					i(158623),	-- Wickerwoven Cinch
					i(160201),	-- Wickerwoven Wristwraps
					--
					h(i(159072)),	-- Death-Pledged Armguards
					h(i(159068)),	-- Death-Pledged Waistguard
					h(i(159070)),	-- Loa Speaker's Cuffs
					h(i(159067)),	-- Loa Speaker's Waistwrap
					h(i(159073)),	-- Ritual Flayer's Bracers
					h(i(159069)),	-- Ritual Flayer's Cord
					h(i(159066)),	-- Nazmani Warplate Belt
					h(i(159071)),	-- Nazmani Warplate Armsplints
				},
			}),
			q(48517, {	-- Honorable Discharge
				sourceQuests = { 48504 },	-- Through the Old Roads
				provider = { "n", 129983 },	-- Inquisitor Cleardawn
				coord = { 40.2, 56.4, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Weary Spirit released
						provider = { "n", 135055 },	-- Weary Spirit
						coord = { 38.4, 59.0, DRUSTVAR },
					}),
				},
			}),
			q(48519, {	-- Hope They Can't Swim
				sourceQuests = {
					49295,	-- Clear-Cutting
					48518,	-- Save Who We Can
				},
				provider = { "n", 126310 },	-- Evelyn Pare
				coord = { 70.0, 60.2, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					i(155158),	-- Alderwood Loop
					i(155120),	-- Banisher Belt
					i(155119),	-- Crone-Seeker's Belt
					i(155117),	-- Waycrest Militia Girdle
					i(155118),	-- Wickerwoven Sash
				},
			}),
			q(53109, {	-- House Waycrest
				sourceQuests = { 52149 },	-- Everburning
				provider = { "n", 142651 },	-- Lucille Waycrest
				coord = { 36.0, 51.1, DRUSTVAR },
				races = ALLIANCE_ONLY,
			}),
			q(51134, {	-- If Bones Could Talk
				sourceQuests = { 48941 },	-- A Slight Detour
				qs = 159748,	-- Rune-Etched Bone (QS!)
				races = ALLIANCE_ONLY,
				-- Needs confirmation	-- the quest didn't auto-pop and I didn't notice the item in my bags until later. This source is based on a wowhead comment.
				-- Not required for "Drust Do It."
				groups = {
					objective(1, {	-- 0/1 Pristine Rune-Etched Bone
						provider = { "i", 159746 },	-- Pristine Rune-Etched Bone
						coord = { 45.4, 30.0, DRUSTVAR },
						cr = 136490,	-- Awakened Dead
					}),
				},
			}),
			q(48882, {	-- I Like Fish Guts and I Cannot Lie
				sourceQuests = { 48880 },	-- Mean Gulls (must be ON quest for this one to appear)
				provider = { "o", 276513 },	-- Intact Mudfish
				coord = { 70.7, 50.8, DRUSTVAR },
				qi = 152845,	-- Mudfish Innards (PQI!)
			}),
			q(49805, {	-- Implements of Ill Intent
				sourceQuests = { 49443 },	-- A Lesson in Witch Hunting
				provider = { "o", 279337 },	-- Heartsbane Grimoire
				coord = { 37.7, 50.3, DRUSTVAR },
				races = ALLIANCE_ONLY,
			}),
			q(48110, {	-- In Case of Ambush
				sourceQuests = { 48283 },	-- Standing Accused
				provider = { "n", 125385 },	-- Marshal Everit Reade
				coord = { 69.7, 43.1, DRUSTVAR },
				races = ALLIANCE_ONLY,
			}),
			q(50481, {	-- In the Hall of the Drust King
				sourceQuests = {
					50445,	-- Controlling the Situation
					50329,	-- Matrons of the Crimsonwood
					50325,	-- Stopping the Grand Rite
					50530,	-- Witch Way Out
					-- Definitely requires "Matrons of the Crimsonwood;" may not require others. Needs confirmation.
				},
				provider = { "n", 133098 },	-- Inquisitor Cleardawn
				coord = { 24.5, 56.6, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Gorak Tul slain
						provider = { "n", 134004 },	-- Gorak Tul <Lord of the Blighted Lands>
						coord = { 27.4, 59.6, DRUSTVAR },
					}),
				},
			}),
			q(52487, {	-- Into Darkness
				sourceQuests = { 52486 },	-- Waycrest Manor: Draining the Heartsbane
				provider = { "n", 129642 },	-- Lucille Waycrest
				coord = { 36.9, 50.1, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Meet with Katherine
						provider = { "n", 141785 },	-- Katherine Proudmoore
						coord = { 44.8, 62.6, BORALUS },
					}),
				},
			}),
			q(50172, {	-- Into the Crimsonwood
				sourceQuests = { 50063 },	-- Fighting with Fire
				provider = { "n", 131879 },	-- Inquisitor Cleardawn
				coord = { 25.1, 67.4, DRUSTVAR },
				races = ALLIANCE_ONLY,
			}),
			q(47428, {	-- Kitty?
				sourceQuests = { 47289 },	-- Teddies and Tea
				provider = { "n", 122169 },	-- Abby Lewis
				coords = {	-- Based on which toy you pick up last.
					{ 55.6, 38.6, DRUSTVAR },	-- Mr. Munchykins
					{ 55.4, 39.7, DRUSTVAR },	-- Trunksy
					{ 56.3, 38.2, DRUSTVAR },	-- Mayor Striggs
				},
				-- Not required for "Drust Do It."
			}),
			q(50455, {	-- Leaving the Nest
				sourceQuests = { 50446 },	-- Witchrending
				provider = { "n", 131640 },	-- Inquisitor Notley
				coord = { 31.2, 22.7, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- May be available earlier; needs confirmation.
				-- Not required for "Drust Do It."
				groups = {
					objective(2, {	-- 0/5 Falconer's Key
						providers = {
							{ "i", 157840 },	-- Falconer's Key
							{ "o", 281326 },	-- Falcon Cage
						},
						coords = {
							{ 31.8, 25.5, DRUSTVAR },
							{ 31.9, 24.2, DRUSTVAR },
							{ 31.6, 24.9, DRUSTVAR },
							{ 31.4, 24.2, DRUSTVAR },
							{ 31.3, 24.8, DRUSTVAR },
						},
					}),
				},
			}),
			q(51472, {	-- Life Preserver
				sourceQuests = { 50953 },	-- Greenstalker
				provider = { "n", 137732 },	-- Zallestrasza
				coord = { 33.5, 65.1, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Not required for "Drust Do It."
				groups = {
					i(155097),	-- Wickerwoven Sandals
					i(155099),	-- Banisher Boots
					i(155098),	-- Crone-Seeker's Boots
					i(155096),	-- Waycrest Militia Sabatons
					i(155460),	-- Wickerwoven Mitts
					i(155469),	-- Banisher Grips
					i(155477),	-- Crone-Seeker's Strikers
					i(155485),	-- Waycrest Militia Crushers
					--
					h(i(155317)),	-- Death-Pledged Sabatons
					h(i(155316)),	-- Loa Speaker's Treads
					h(i(155318)),	-- Ritual Flayer's Boots
					h(i(155315)),	-- Nazmani Warboots
				},
			}),
			q(48477, {	-- Looking for One More
				sourceQuests = { 48476 },	-- Split Party
				provider = { "n", 126240 },	-- Bridget Fairwater
				coord = { 59.8, 48.9, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Not required for "Drust Do It."
				groups = {
					objective(1, {	-- 0/1 Sister Westwood slain
						provider = { "n", 126245 },	-- Sister Westwood
						coord = { 59.0, 50.6, DRUSTVAR },
					}),
				},
			}),
			q(50967, {	-- Lost in the Woods
				sourceQuests = { 48622 },	-- The Vanishing Lord
				provider = { "n", 135976 },	-- Morwin Gladeheart
				coord = { 29.9, 40.4, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- May have additional/different source quest(s); needs confirmation.
				-- Not required for "Drust Do It."
			}),
			q(50329, {	-- Matrons of the Crimsonwood
				sourceQuests = { 50370 },	-- Deeper Into the Woods
				provider = { "n", 133105 },	-- Warren Ashton
				coord = { 24.5, 56.6, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Matron Elsbeth Garrick slain
						providers = {
							{ "n", 133103 },	-- Matron Elsbeth Garrick
							{ "n", 137593 },	-- Matron Elsbeth Garrick
						},
						coord = { 19.6, 53.6, DRUSTVAR },
					}),
					objective(2, {	-- 0/1 Matron Stefania Denholm slain
						providers = {
							{ "n", 137594 },	-- Matron Stefania Denholm
							{ "n", 137595 },	-- Matron Stefania Denholm
						},
						coord = { 19.6, 53.6, DRUSTVAR },
					}),
					objective(3, {	-- 0/1 Matron Wilona Blackwood slain
						providers = {
							{ "n", 137596 },	-- Matron Wilona Blackwood
							{ "n", 137597 },	-- Matron Wilona Blackwood
						},
						coord = { 19.6, 53.6, DRUSTVAR },
					}),
					i(158175),	-- Weakening Potion (QI!)
				},
			}),
			q(48880, {	-- Mean Gulls
				provider = { "n", 127558 },	-- Art Hughie
				coord = { 71.7, 50.4, DRUSTVAR },
				groups = {
					objective(1, {	-- 0/10 Ravenous Gull slain
						provider = { "n", 127530 },	-- Ravenous Gull
						coord = { 71.0, 52.0, DRUSTVAR },
					}),
				},
			}),
			q(48792, {	-- Menace to Society
				sourceQuests = { 48948 },	-- The North Pass Caverns
				provider = { "n", 127015 },	-- Thaddeus "Gramps" Rifthold
				coord = { 53.9, 27.0, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Bonegnasher trogg slain
						providers = {
							{ "n", 127092 },	-- Bonegnasher Skullcrusher
							{ "n", 127127 },	-- Bonegnasher Earthcaller
						},
						coords = {
							{ 52.0, 24.0, DRUSTVAR },
							{ 51.6, 22.0, DRUSTVAR },
						},
					}),
				},
			}),
			q(48679, {	-- Mind the Hives
				sourceQuests = { 48678 },	-- Questionable Offerings
				provider = { "n", 127080 },	-- Lord Autumnvale
				coord = { 59.4, 21.9, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Save Edwin
						providers = {
							{ "n", 126979 },	-- Edwin Maldus
							{ "n", 127418 },	-- Edwin Maldus
						},
						coords = {
							{ 59.4, 22.0, DRUSTVAR },
							{ 56.4, 24.0, DRUSTVAR },
						},
					}),
				},
			}),
			q(48804, {	-- Mistakes Were Made
				sourceQuests = { 48793 },	-- The Adventurer's Society
				provider = { "n", 127157 },	-- Marcus Howlingdale
				coord = { 51.4, 23.2, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Jonathan Presterby saved
						provider = { "n", 127158 },	-- Jonathan "Johnny" Presterby <Adventurer's Society>
						coord = { 52.6, 21.0, DRUSTVAR },
					}),
					objective(2, {	-- 0/1 Amelia Tidecrest saved
						provider = { "n", 127159 },	-- Amelia Tidecrest <Adventurer's Society>
						coord = { 51.6, 21.4, DRUSTVAR },
					}),
					objective(3, {	-- 0/1 Euphemia Batten-Chase saved
						provider = { "n", 127160 },	-- Euphemia Batten-Chase <Adventurer's Society>
						coord = { 50.6, 22.0, DRUSTVAR },
					}),
				},
			}),
			q(52483, {	-- Nightmare Catcher
				sourceQuests = { 52482 },	-- The Old Bear
				provider = { "n", 141894 },	-- Ulfar
				coord = { 45.2, 45.8, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/4 Intact Drust Bone
						provider = { "i", 162524 },	-- Intact Drust Bone
						crs = {
							130849,	-- Fallen Defender
							137758,	-- Drust Evoker
						},
					}),
					objective(2, {	-- 0/9 Ancient Sinew
						provider = { "i", 162525 },	-- Ancient Sinew
						crs = {
							130849,	-- Fallen Defender
							137758,	-- Drust Evoker
						},
					}),
				},
			}),
			q(50306, {	-- Odds and Ends
				sourceQuests = { 50172 },	-- Into the Crimsonwood
				provider = { "n", 133126 },	-- Marten Webb
				coord = { 20.6, 57.4, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/4 Organic Matter Sample
						provider = { "i", 156950 },	-- Organic Matter Sample
						coord = { 21.1, 57.6, DRUSTVAR },
						cr = 133116,	-- Timber Mongrel
					}),
					objective(2, {	-- 0/3 Bag of Reagents
						provider = { "i", 156951 },	-- Bag of Reagents
						coords = {
							{ 21.3, 57.1, DRUSTVAR },
							{ 22.0, 55.9, DRUSTVAR },
							{ 21.9, 57.0, DRUSTVAR },
						},
						cr = 133111,	-- Hexwood Seer
					}),
					i(158595),	-- Ashenwood Defender
					i(160194),	-- Banisher Grasps
					i(160195),	-- Crone-Seeker's Mitts
					i(158593),	-- Drust-Speaker's Pathfinder
					i(160196),	-- Waycrest Militia Grips
					i(160193),	-- Wickerwoven Mittens
					--
					h(i(155373)),	-- Golden Lilypad
					h(i(159079)),	-- Captivating Glowfly Lantern
				},
			}),
			q(48170, {	-- Once Bitten, Twice Shy
				sourceQuests = { 48111 },	-- Trial by Superstition
				provider = { "n", 125380 },	-- Lucille Waycrest
				coord = { 70.0, 42.8, DRUSTVAR },
				races = ALLIANCE_ONLY,
			}),
			q(50763, {	-- One Last Request
				sourceQuests = { 50762 },	-- The Lady's Fate
				provider = { "n", 135200 },	-- Alexander Treadward
				coord = { 23.3, 17.4, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Not required for "Drust Do It."
				qi = 158654,	-- Treadward's Ring (PQI!)
			}),
			q(50911, {	-- One Man Against the Horde
					-- sourceQuests = {  },	-- UNKNOWN - this quest was bugged/not appearing when I quested through the zone, so not sure if it has a specific prereq or only access to Kul Tiras in general
				-- Not required for "Drust Do It."
				provider = { "n", 135673 },	-- Scout McKellis
				coord = { 34.6, 39.7, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Horde slain
						providers = {
							{ "n", 135541 },	-- Bilgewater Incinerator
							{ "n", 135549 },	-- Krazzlefrazz Officer
							{ "n", 135554 },	-- Krazzlefrazz Guard
							{ "n", 135561 },	-- Bilgewater Worker
						},
						coords = {
							{ 39.2, 37.4, DRUSTVAR },
							{ 35.8, 37.4, DRUSTVAR },
							{ 38.0, 38.2, DRUSTVAR },
						},
					}),
				},
			}),
			q(50978, {	-- Out With the Old Boss
				sourceQuests = {
					51020,	-- Cutthroat Business Practices
					51019,	-- She's Got it Where it Counts
					-- Definitely requires Cutthroat Business Practices; may not require other. Needs confirmation.
				},
				provider = { "n", 136234 },	-- Cesi Loosecannon
				coord = { 20.6, 46.1, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Not required for "Drust Do It."
				groups = {
					objective(1, {	-- 0/1 Richard Tornsail slain
						provider = { "n", 136474 },	-- Richard Tornsail <Irontide Raiders>
						coord = { 19.4, 43.8, DRUSTVAR },
					}),
					i(158640),	-- Boss o' the Port
					i(158642),	-- Tornsail Skull Cracker
					i(158639),	-- Innkeep's Slyshiv
					i(160207),	-- Freeport Falchion
					i(158644),	-- Bilgewater Beatstick
					i(158649),	-- Kane's Flayer
					i(158643),	-- Anyport Repeater
					i(158648),	-- Boss Cesi's Gavel
					i(158645),	-- Smuggler's Pass
					--
					h(i(161303)),	-- Scorching Sands Bludgeon
				},
			}),
			q(53430, {	-- Order Of Embers Crossbow
				provider = { "o", 297939 },	-- Order Of Embers Crossbow
				coord = { 42.6, 25.1, DRUSTVAR },
				groups = {
					objective(1, {	-- 0/1 Old Crossbow
						cost = {{ "i", 163749, 1 }},	-- Old Crossbow
					}),
				},
			}),
			q(53431, {	-- Order Of Embers Flask
				provider = { "o", 297942 },	-- Order Of Embers Flask
				coord = { 42.6, 25.1, DRUSTVAR },
				groups = {
					objective(1, {	-- 0/1 Old Flask
						cost = {{ "i", 163746, 1 }},	-- Old Flask
					}),
				},
			}),
			q(53433, {	-- Order Of Embers Hat
				provider = { "o", 297941 },	-- Order Of Embers Hat
				coord = { 42.6, 25.1, DRUSTVAR },
				groups = {
					objective(1, {	-- 0/1 Old Hat
						cost = {{ "i", 163748, 1 }},	-- Old Hat
					}),
				},
			}),
			q(53432, {	-- Order Of Embers Knife
				provider = { "o", 297940 },	-- Order Of Embers Knife
				coord = { 42.6, 25.2, DRUSTVAR },
				groups = {
					objective(1, {	-- 0/1 Old Knife
						cost = {{ "i", 163747, 1 }},	-- Old Knife
					}),
				},
			}),
			q(50758, {	-- Painful Memories
				sourceQuests = { 50754 },	-- To Have Loved and Lost
				provider = { "n", 135200 },	-- Alexander Treadward
				coord = { 23.2, 17.4, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Not required for "Drust Do It."
				groups = {
					objective(2, {	-- 0/1 Treadward's Ring
						providers = {
							{ "i", 158654 },	-- Treadward's Ring
							{ "o", 282657 },	-- Skeleton
							{ "o", 282389 },	-- Forgotten Bones
						},
						coords = {
							{ 24.3, 14.9, DRUSTVAR },
							{ 23.3, 12.7, DRUSTVAR },
						},
					}),
				},
			}),
			q(48184, {	-- Pieces of History
				sourceQuests = { 48504 },	-- Through the Old Roads
				provider = { "n", 129983 },	-- Inquisitor Cleardawn
				coord = { 40.2, 56.4, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 First Stone examined
						provider = { "n", 131193 },	-- Carved Stone Clue One
					}),
					objective(2, {	-- 0/1 Second Stone examined
						provider = { "n", 131196 },	-- Carved Stone Clue Two
					}),
					objective(3, {	-- 0/1 Third Stone examined
						provider = { "n", 131198 },	-- Carved Stone Clue Three
					}),
					objective(4, {	-- 0/1 Fourth Stone examined
						provider = { "n", 131223 },	-- Carved Stone Clue Four
					}),
					objective(5, {	-- 0/1 Fifth Stone examined
						provider = { "n", 135221 },	-- Carved Stone Clue Five
					}),
				},
			}),
			q(47948, {	-- Pork Chop
				sourceQuests = { 47945 },	-- To Market, To Market
				provider = { "n", 124786 },	-- Thomas Staughton
				coord = { 63.2, 27.1, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Roland Hacksaw slain
						provider = { "n", 124882 },	-- Roland Hacksaw <Butcher>
						coord = { 63.8, 30.8, DRUSTVAR },
					}),
					i(155150),	-- Swinestained Saber
					i(158641),	-- Pork-Chopper Pike
					i(155139),	-- Mad-Butcher's Mallet
					i(155153),	-- Elder Crone's Ladle
					i(155131),	-- Hacksaw Carving Knife
					i(155127),	-- Fallhaven Hatchet
					i(155128),	-- Roland's Tenderizer
					i(155136),	-- Autumnvale Long Rifle
				},
			}),
			q(50452, {	-- Potent Protection
				sourceQuests = {
					50450,	-- An Offensive Harvest
					50451,	-- Eating Through the Defenses
				},
				provider = { "n", 133839 },	-- Harris Hocking
				coord = { 27.0, 25.2, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					i(157846),	-- Sack of Aromatic Onions (QI!)
					i(155564),	-- Mercy's Psalter
				},
			}),
			q(50929, {	-- Powder to the People
					-- sourceQuests = {  },	-- UNKNOWN - this quest was bugged/not appearing when I quested through the zone, so not sure if it has a specific prereq or only access to Kul Tiras in general
				-- Not required for "Drust Do It."
				provider = { "n", 135673 },	-- Scout McKellis
				coord = { 34.6, 39.7, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Azerite Powder
						providers = {
							{ "i", 159076 },	-- Azerite Powder
							{ "o", 284422 },	-- Crate of Azerite
						},
						coords = {
							{ 36.3, 33.8, DRUSTVAR },
							{ 36.4, 35.4, DRUSTVAR },
							{ 37.4, 37.1, DRUSTVAR },
							{ 37.9, 35.6, DRUSTVAR },
							{ 38.4, 34.4, DRUSTVAR },
							{ 38.5, 36.7, DRUSTVAR },
						},
					}),
				},
			}),
			q(50173, {	-- Precious Metals
				sourceQuests = { 50149 },	-- A Weather Eye
				provider = { "n", 131638 },	-- Lucille Waycrest
				coord = { 31.4, 30.2, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Silver Nugget
						providers = {
							{ "i", 156722 },	-- Silver Nugget
							{ "o", 280802 },	-- Silver Nugget
						},
						coords = {
							{ 34.2, 30.4, DRUSTVAR },
							{ 35.2, 30.4, DRUSTVAR },
							{ 35.4, 28.9, DRUSTVAR },
							{ 35.4, 32.3, DRUSTVAR },
							{ 35.5, 29.0, DRUSTVAR },
							{ 35.7, 32.8, DRUSTVAR },
							{ 36.0, 31.5, DRUSTVAR },
							{ 36.7, 32.1, DRUSTVAR },
						},
					}),
				},
			}),
			q(53461, {	-- Precious Metals
				provider = { "n", 143878 },	-- Reez Grimelock
				coord = { 36.4, 25.8, DRUSTVAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Silver Nugget
						providers = {
							{ "i", 156722 },	-- Silver Nugget
							{ "o", 280802 },	-- Silver Nugget
						},
						coords = {
							{ 34.2, 30.4, DRUSTVAR },
							{ 35.2, 30.4, DRUSTVAR },
							{ 35.4, 28.9, DRUSTVAR },
							{ 35.4, 32.3, DRUSTVAR },
							{ 35.5, 29.0, DRUSTVAR },
							{ 35.7, 32.8, DRUSTVAR },
							{ 36.0, 31.5, DRUSTVAR },
							{ 36.7, 32.1, DRUSTVAR },
						},
					}),
				},
			}),
			q(48678, {	-- Questionable Offerings
				sourceQuests = { 48677 },	-- Wicker Worship
				provider = { "n", 127080 },	-- Lord Autumnvale
				coord = { 59.4, 21.9, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Witness Autumnvale's Ritual
						provider = { "n", 127080 },	-- Lord Autumnvale <The Wickerites>
						coord = { 59.4, 22.0, DRUSTVAR },
					}),
				},
			}),
			q(49242, {	-- Quill or Be Quilled
				sourceQuests = { 48111 },	-- Trial by Superstition
				provider = { "n", 128494 },	-- Adela Hawthorne
				coord = { 66.9, 42.1, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- May be available slightly earlier; needs confirmation.
				groups = {
					objective(1, {	-- 0/6 Invasive Quillrat slain
						provider = { "n", 125401 },	-- Invasive Quillrat
						coord = { 66.4, 42.4, DRUSTVAR },
					}),
				},
			}),
			q(48180, {	-- Really Big Problem
				sourceQuests = {
					48622,	-- The Vanishing Lord
					52074,	-- Deliverance
				},
				provider = { "n", 140048 },	-- Arthur Tradewind
				coord = { 58.4, 63.1, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- May have other/later sourceQuests; needs confirmation.
				-- Not required for "Drust Do It."
				groups = {
					objective(1, {	-- 0/1 Ancient Sentinel slain
						provider = { "n", 126542 },	-- Ancient Sentinel
						coord = { 58.6, 64.0, DRUSTVAR },
					}),
				},
			}),
			q(50449, {	-- Reeking Refuge
				sourceQuests = { 50253 },	-- An Improvised Arsenal
				provider = { "n", 131639 },	-- Inquisitor Mace
				coord = { 28.5, 25.6, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- May be available earlier; needs confirmation.
			}),
			q(50447, {	-- Remembering the Fallen
				sourceQuests = { 50253 },	-- An Improvised Arsenal
				provider = { "n", 134009 },	-- Corlain Townsperson
				coord = { 29.2, 29.8, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- May be available earlier; needs confirmation.
				qi = 157806,	-- Personal Keepsake (PQI!)
			}),
			q(50912, {	-- Remix to Ignition
				-- sourceQuests = {  },	-- UNKNOWN - this quest was bugged/not appearing when I quested through the zone, so not sure if it has a specific prereq or only access to Kul Tiras in general
				provider = { "o", 284426 },	-- Buried Mining Machine
				coord = { 34.7, 40.0, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Goldspark's Ignition Key
						provider = { "i", 160101 },	-- Goldspark's Ignition Key
						coord = { 38.6, 33.6, DRUSTVAR },
						cr = 135693,	-- Drelix Goldspark
					}),
				},
			}),
			-- Not required for "Drust Do It."
			q(48179, {	-- Rescue Rangers
				sourceQuests = { 52074 },	-- Deliverance
				provider = { "n", 139912 },	-- Ranger Wons
				coord = { 61.9, 59.2, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Not required for "Drust Do It."
				groups = {
					objective(1, {	-- 0/10 Injured healed
						providers = {
							{ "n", 125506 },	-- Jasper Whitewater
							{ "n", 128761 },	-- Injured Companion
							{ "n", 129083 },	-- Edwin Ironwood
							{ "n", 129089 },	-- Rose Black
							{ "n", 129091 },	-- Cassandra Pine
							{ "n", 128742 },	-- Injured Ranger
							{ "n", 129082 },	-- Injured Thornspeaker
							{ "n", 129084 },	-- Justin Wargsbane
							{ "n", 129090 },	-- Lynn Hightide
						},
					}),
					i(158607),	-- Wickerwoven Pants
					i(158608),	-- Banisher Pants
					i(158609),	-- Crone-Seeker's Links
					i(158610),	-- Waycrest Militia Chausses
					i(155466),	-- Wickerwoven Bracers
					i(155474),	-- Banisher Armbands
					i(155482),	-- Crone-Seeker's Armguards
					i(155490),	-- Waycrest Militia Vambraces
				},
			}),
			q(48805, {	-- Research Recovery
				sourceQuests = { 48793 },	-- The Adventurer's Society
				provider = { "o", 276251 },	-- Excavation Inventory
				coord = { 51.8, 22.8, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 "Relic of the Makers"
						providers = {
							{ "i", 152704 },	-- "Relic of the Makers"
							{ "o", 276259 },	-- &quot;Relic of the Makers&quot;
						},
						coord = { 50.8, 20.3, DRUSTVAR },
					}),
					objective(2, {	-- 0/1 "Genuine Titan Disc"
						providers = {
							{ "i", 152703 },	-- "Genuine Titan Disc"
							{ "o", 276258 },	-- &quot;Genuine Titan Disc&quot;
						},
						coord = { 51.6, 22.0, DRUSTVAR },
					}),
					objective(3, {	-- 0/1 "Ancient Potsherds"
						providers = {
							{ "i", 152699 },	-- "Ancient Potsherds"
							{ "o", 276257 },	-- &quot;Ancient Potsherds&quot;
						},
						coord = { 51.1, 22.4, DRUSTVAR },
					}),
				},
			}),
			q(50584, {	-- Ruinous Rituals
				sourceQuests = { 50457 },	-- Break on Through
				provider = { "n", 131636 },	-- Marshal Everit Reade
				coord = { 31.0, 20.2, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/4 Blighted Horror slain
						provider = { "n", 137568 },	-- Blighted Horror
						coord = { 31.0, 19.2, DRUSTVAR },
					}),
				},
			}),
			q(52488, {	-- Runic Resistance
				sourceQuests = { 52487 },	-- Into Darkness
				provider = { "n", 142287 },	-- Katherine Proudmoore
				coord = { 27.5, 58.8, DRUSTVAR },
				races = ALLIANCE_ONLY,
			}),
			q(50759, {	-- Running Late
				sourceQuests = { 50758 },	-- Painful Memories
				provider = { "n", 134953 },	-- Alexander Treadward
				coord = { 23.3, 12.5, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Not required for "Drust Do It."
				groups = {
					objective(1, {	-- 0/1 Speak to Lord Waycrest
						provider = { "n", 132994 },	-- Lord Arthur Waycrest
						coord = { 24.2, 15.0, DRUSTVAR },
					}),
					objective(2, {	-- 0/1 Lord Waycrest's Notes
						providers = {
							{ "i", 158719 },	-- Lord Waycrest's Notes
							{ "o", 282432 },	-- Rug
						},
						coord = { 24.3, 15.0, DRUSTVAR },
					}),
				},
			}),
			q(48943, {	-- Salvage Rights
				sourceQuests = { 48941 },	-- A Slight Detour
				provider = { "n", 127715 },	-- Lucille Waycrest
				coord = { 46.1, 33.4, DRUSTVAR },
				races = ALLIANCE_ONLY,
			}),
			q(51543, {	-- Saplings in the Snow
				sourceQuests = { 48622 },	-- The Vanishing Lord
				provider = { "n", 135861 },	-- Adalyn Forestwatcher
				coord = { 33.4, 65.1, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- May have additional/later sourceQuests; needs confirmation.
				-- Picked up after turning in "Drustfall."
				-- Not required for "Drust Do It."
				groups = {
					objective(1, {	-- 0/6 Mountain Sapling
						provider = { "i", 160406 },	-- Mountain Sapling
					}),
				},
			}),
			q(47946, {	-- Save Their Bacon
				sourceQuests = { 47945 },	-- To Market, To Market
				provider = { "n", 124786 },	-- Thomas Staughton
				coord = { 63.2, 27.1, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Trevor Hightide freed
						provider = { "n", 124844 },	-- Trevor Hightide
						coord = { 64.2, 28.2, DRUSTVAR },
					}),
					objective(2, {	-- 0/1 Travis Daybreak freed
						provider = { "n", 129488 },	-- Travis Daybreak
						coord = { 63.6, 29.2, DRUSTVAR },
					}),
					objective(3, {	-- 0/1 Kyle Sailford freed
						provider = { "n", 129489 },	-- Kyle Sailford
						coord = { 64.6, 30.2, DRUSTVAR },
					}),
					objective(4, {	-- 0/1 Burke Stevenson freed
						provider = { "n", 129490 },	-- Burke Stevenson
						coord = { 64.0, 31.4, DRUSTVAR },
					}),
				},
			}),
			q(48518, {	-- Save Who We Can
				sourceQuests = { 48171 },	-- The Curse of Fletcher's Hollow
				provider = { "n", 126310 },	-- Evelyn Pare
				coord = { 70.0, 60.2, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Frightened Woodsman rallied
						provider = { "n", 126159 },	-- Frightened Woodsman
						coord = { 70.6, 59.2, DRUSTVAR },
					}),
				},
			}),
			q(50265, {	-- Saving Master Ashton
				sourceQuests = { 50172 },	-- Into the Crimsonwood
				provider = { "n", 133098 },	-- Inquisitor Cleardawn
				coord = { 20.6, 57.4, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Master Ashton freed
						provider = { "n", 133105 },	-- Warren Ashton <Master Alchemist>
						coord = { 20.6, 57.4, DRUSTVAR },
					}),
					objective(2, {	-- 0/1 Cage Key
						provider = { "i", 156859 },	-- Cage Key
						coords = {
							{ 21.9, 57.0, DRUSTVAR },
							{ 21.1, 57.6, DRUSTVAR },
						},
						cr = 133112,	-- Hexwood Binder
					}),
				},
			}),
			q(48475, {	-- Seeing Spirits
				sourceQuests = { 48622 },	-- The Vanishing Lord
				provider = { "n", 126210 },	-- Caretaker Allen
				coord = { 62.5, 42.9, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- May have additional sourceQuests; needs confirmation. Picked up after turning in "And Justice For All."
				-- Not required for "Drust Do It."
				groups = {
					objective(1, {	-- 0/10 Gravebloom
						provider = { "i", 152480 },	-- Gravebloom
					}),
					i(152481),	-- Gravebloom Salve (QI!)
				},
			}),
			q(49804, {	-- Sharp Thinking
				sourceQuests = { 49443 },	-- A Lesson in Witch Hunting
				provider = { "n", 129642 },	-- Lucille Waycrest
				coord = { 36.8, 50.1, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Corlain Refugee tested
						providers = {
							{ "n", 129575 },	-- Corlain Refugee
							{ "n", 129641 },	-- Corlain Refugee
						},
						coord = { 37.8, 50.2, DRUSTVAR },
					}),
					i(156518),	-- Lucille's Sewing Needle (QI!)
					i(163607),	-- Lucille's Sewing Needle (TOY!)
				},
			}),
			q(51019, {	-- She's Got it Where it Counts
				sourceQuests = { 50988 },	-- An Economic Opportunity
				provider = { "n", 136233 },	-- Klause Fairwind
				coord = { 19.8, 44.3, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Not required for "Drust Do It."
				groups = {
					objective(1, {	-- 0/1 Miranda freed
						provider = { "n", 136143 },	-- Miranda
						coord = { 20.6, 43.6, DRUSTVAR },
					}),
				},
			}),
			q(47968, {	-- Signs and Portents
				sourceQuests = { 48622, },	-- The Vanishing Lord
				provider = { "o", 272179 },	-- Mayor's Bulletin
				coord = { 56.1, 35.2, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					i(179385),	-- Neglected Luck Pendant (added in SL)
				},
			}),
			q(49939, {	-- So Long, Sister
				sourceQuests = { 50177 },	-- Hold the Barricade!
				provider = { "n", 131879 },	-- Inquisitor Cleardawn
				coord = { 25.7, 70.2, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Sister Noella Briarwood slain
						provider = { "n", 132395 },	-- Sister Noella Briarwood
						coord = { 25.0, 71.8, DRUSTVAR },
					}),
				},
			}),
			q(50251, {	-- Spell Bound
				sourceQuests = { 50001 },	-- Breaking Hag
				provider = { "n", 131579 },	-- Captive Villager
				coord = { 26.1, 66.4, DRUSTVAR },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,	-- Quest is not obtainable after a certain point in the quest chain
				groups = {
					objective(2, {	-- 0/30 Captive Villager slain
						provider = { "n", 131579 },	-- Captive Villager
						coord = { 26.2, 66.4, DRUSTVAR },
					}),
				},
			}),
			q(48476, {	-- Split Party
				sourceQuests = { 48475 },	-- Seeing Spirits
				provider = { "n", 126225 },	-- Aaron Cresterly
				coord = { 60.7, 46.6, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Not required for "Drust Do It."
			}),
			q(48283, {	-- Standing Accused
				sourceQuests = { 48108 },	-- The Waycrest Daughter
				provider = { "n", 125394 },	-- Constable Henry Framer
				coord = { 70.1, 42.9, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak with Lucille Waycrest
						provider = { "n", 125380 },	-- Lucille Waycrest
						coord = { 70.0, 42.8, DRUSTVAR },
					}),
				},
			}),
			q(50533, {	-- Stick It To 'Em!
				sourceQuests = { 50481 },	-- In the Hall of the Drust King
				provider = { "n", 134301 },	-- Inquisitor Cleardawn
				coord = { 27.0, 57.9, DRUSTVAR },	-- Coordinates may vary slightly; the NPCs follow you when outside the cave.
				races = ALLIANCE_ONLY,
				-- Awarded "Stick It To 'Em!" criteria & overall "Drust Do It." achievement.
				groups = {
					objective(2, {	-- 0/100% Destroy Witch Forces
						providers = {
							{ "n", 134185 },	-- Hexwood Seer
							{ "n", 134187 },	-- Hexwood Binder
							{ "n", 134208 },	-- Crimson Evoker
							{ "n", 134186 },	-- Timber Mongrel
							{ "n", 134188 },	-- Timber Mongrel
							{ "n", 134211 },	-- Heartwood Soldier
						},
					}),
					i(158064),	-- Greater Control Charm (QI!)
				},
			}),
			q(50325, {	-- Stopping the Grand Rite
				sourceQuests = { 50370 },	-- Deeper Into the Woods
				provider = { "n", 133098 },	-- Inquisitor Cleardawn
				coord = { 24.5, 56.6, DRUSTVAR },
				races = ALLIANCE_ONLY,
			}),
			q(50588, {	-- Storming the Manor
				sourceQuests = {
					50585,	-- Hexecutioner
					50584,	-- Ruinous Rituals
					50583,	-- To the Other Side
					-- Definitely requires Hexecutioner; may not require others. Needs confirmation.
					-- Awarded "Storming the Manor" criteria.
				},
				provider = { "n", 131638 },	-- Lucille Waycrest
				coord = { 31.0, 20.2, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Marshal Everit Reade slain
						provider = { "n", 134366 },	-- Marshal Everit Reade <Waycrest Guard>
						coord = { 32.8, 15.4, DRUSTVAR },
					}),
					azeriteItem(155112),	-- Wickerwoven Robe
					azeriteItem(155115),	-- Wickerwoven Amice
					azeriteItem(155095),	-- Banisher Tunic
					azeriteItem(155113),	-- Banisher Shoulderpads
					azeriteItem(155094),	-- Crone-Seeker's Breastplate
					azeriteItem(155116),	-- Crone-Seeker's Shoulderguards
					azeriteItem(155093),	-- Waycrest Militia Breastplate (Plate reward confirmed by Iyanden 10-13-18)
					azeriteItem(155114),	-- Waycrest Militia Spaulders (Plate reward confirmed by Iyanden 10-13-18)
					azewrongItem(175361),	-- Wickerwoven Robe (no azerite version)
					azewrongItem(175324),	-- Wickerwoven Amice (no azerite version)
					azewrongItem(175360),	-- Banisher Tunic (no azerite version)
					azewrongItem(175322),	-- Banisher Shoulderpads (no azerite version)
					azewrongItem(175359),	-- Crone-Seeker's Breastplate (no azerite version)
					azewrongItem(175325),	-- Crone-Seeker's Shoulderguards (no azerite version)
					azewrongItem(175358),	-- Waycrest Militia Breastplate (no azerite version)
					azewrongItem(175323),	-- Waycrest Militia Spaulders (no azerite version)
				},
			}),
					-- 51851	-- Storming the Manor \	-- Not sure why, but there are three versions of this quest on wowhead.
					-- 51852	-- Storming the Manor /	-- Not sure why, but there are three versions of this quest on wowhead.
			q(50960, {	-- Sweete's Orders
				provider = { "o", 286016 },	-- Ship's Log
				coord = { 27.4, 11.6, DRUSTVAR },
				races = ALLIANCE_ONLY,
				lvl = 20,
				qi = 159156,	-- Sweete's Orders (PQI!)
			}),
			q(48904, {	-- Take the Bait
				provider = { "n", 127558 },	-- Art Hughie
				coord = { 71.7, 50.4, DRUSTVAR },
				groups = {
					objective(1, {	-- 0/15 Snapclaw Meat
						provider = { "i", 152865 },	-- Snapclaw Meat
						crs = {
							127526,	-- Scavenging Snapclaw
							127630,	-- Agitated Snapclaw
						},
					}),
				},
			}),
			q(48986, {	-- Take the High Road
				sourceQuests = { 48946 },	-- The Order of Embers
				provider = { "n", 127715 },	-- Lucille Waycrest
				coord = { 42.5, 25.2, DRUSTVAR },
				races = ALLIANCE_ONLY,
			}),
			q(44785, {	-- Tea Party (A)
				sourceQuests = { 45079 },	-- The Village of Glenbrook
				provider = { "n", 122493 },	-- Annie Warren
				coord = { 54.7, 49.1, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Not required for "Drust Do It."
				groups = {
					objective(3, {	-- 0/1 Conjured Horror slain
						provider = { "n", 122673 },	-- Conjured Horror
						coord = { 58.0, 47.8, DRUSTVAR },
					}),
					i(155567),	-- Mr. Munchykins
					i(155569),	-- Mayor Striggs
					i(155565),	-- Trunksy
				},
			}),
			q(53465, {	-- Tea Party (H)
				sourceQuests = { 53464 },	-- The Village of Glenbrook
				provider = { "n", 143908 },	-- Mangled Body
				coord = { 54.6, 49.0, DRUSTVAR },
				races = HORDE_ONLY,
				groups = {
					objective(3, {	-- 0/1 Conjured Horror slain
						provider = { "n", 122673 },	-- Conjured Horror
						coord = { 58.0, 47.8, DRUSTVAR },
					}),
				},
			}),
			q(47289, {	-- Teddies and Tea
				sourceQuests = { 48622 },	-- The Vanishing Lord
				provider = { "n", 121603 },	-- Abby Lewis
				coord = { 54.4, 39.3, DRUSTVAR },
				-- May have additional sourceQuests; needs confirmation. Picked up after turning in "And Justice For All."
				-- Not required for "Drust Do It."
				groups = {
					objective(1, {	-- 0/1 Mr. Munchykins
						providers = {
							{ "i", 154894 },	-- Mr. Munchykins
							{ "o", 278417 },	-- Mr. Munchykins
						},
						coord = { 55.6, 38.4, DRUSTVAR },
					}),
					objective(2, {	-- 0/1 Trunksy
						providers = {
							{ "i", 154874 },	-- Trunksy
							{ "o", 278416 },	-- Trunksy
						},
						coord = { 55.4, 39.7, DRUSTVAR },
					}),
					objective(3, {	-- 0/1 Mayor Striggs
						providers = {
							{ "i", 154875 },	-- Mayor Striggs
							{ "o", 278418 },	-- Mayor Striggs
						},
						coord = { 56.3, 38.2, DRUSTVAR },
					}),
				},
			}),
			q(48853, {	-- Terminal Degree
				sourceQuests = { 48804 },	-- Mistakes Were Made
				provider = { "n", 127157 },	-- Marcus Howlingdale
				coord = { 50.6, 24.3, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Cragg the Stoneshaker slain
						provider = { "n", 127125 },	-- Cragg the Stoneshaker <Bonegnasher Chief>
						coord = { 49.8, 23.6, DRUSTVAR },
					}),
					objective(2, {	-- 0/1 Nigel Rifthold freed
						provider = { "n", 127156 },	-- Nigel Rifthold <Adventurer's Society>
						coord = { 49.4, 23.4, DRUSTVAR },
					}),
					i(160262),	-- Relic of the Makers
				},
			}),
			q(47949, {	-- That's Not My Fetish
				sourceQuests = { 47945 },	-- To Market, To Market
				provider = { "o", 277459 },	-- Pig Effigy
				coord = { 63.3, 30.1, DRUSTVAR },
				races = ALLIANCE_ONLY,
			}),
			q(48793, {	-- The Adventurer's Society
				sourceQuests = {
					47982,	-- The Final Effigy
					48948,	-- The North Pass Caverns
				},
				provider = { "n", 127015 },	-- Thaddeus "Gramps" Rifthold
				coord = { 53.9, 27.0, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/1 A Beginner's Guide to Archaeology
						providers = {
							{ "i", 152677 },	-- A Beginner's Guide to Archaeology
							{ "o", 276254 },	-- Beginner's Guide to Archaeology
						},
						coord = { 53.4, 23.3, DRUSTVAR },
					}),
					objective(3, {	-- 0/1 Is it a Rock? How to Identify Relics
						providers = {
							{ "i", 152685 },	-- Is it a Rock? How to Identify Relics
							{ "o", 276255 },	-- Is it a Rock? How to Identify Relics
						},
						coord = { 53.0, 22.4, DRUSTVAR },
					}),
					objective(4, {	-- 0/1 Half-eaten Journal
						providers = {
							{ "i", 152676 },	-- Half-eaten Journal
							{ "o", 276253 },	-- Half-eaten Journal
						},
						coord = { 51.8, 24.2, DRUSTVAR },
					}),
				},
			}),
			q(48198, {	-- The Burden of Proof
				sourceQuests = { 48113, 48165, 48170 },	-- A Pungent Solution, Harmful If Swallowed, & Once Bitten, Twice Shy
				provider = { "n", 125380 },	-- Lucille Waycrest
				coord = { 70.0, 42.8, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Awarded "The Burden of Proof" criteria.
				groups = {
					objective(1, {	-- 0/1 Speak with Constable Framer
						provider = { "n", 125394 },	-- Constable Henry Framer
						coord = { 70.0, 42.8, DRUSTVAR },
					}),
					i(155102),	-- Wickerwoven Gloves
					i(155100),	-- Banisher Gloves
					i(155103),	-- Crone-Seeker's Gloves
					i(155101),	-- Waycrest Militia Gauntlets
					i(155570),	-- Ravenfeather Drape
				},
			}),
			q(48171, {	-- The Curse of Fletcher's Hollow
				sourceQuests = { 48198 },	-- The Burden of Proof
				provider = { "n", 125380 },	-- Lucille Waycrest
				coord = { 70.0, 42.8, DRUSTVAR },
				races = ALLIANCE_ONLY,
			}),
			q(50586, {	-- The Fall of Corlain
				sourceQuests = { 50457 },	-- Break on Through
				provider = { "o", 281673 },	-- Corlain Citizen's Journal
				coord = { 30.7, 19.5, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = { i(160109) },	-- The Fall of Corlain
			}),
			q(47982, {	-- The Final Effigy
				sourceQuests = { 47981 },	-- Cracking the Curse
				provider = { "o", 278675 },	-- Cursed Effigy
				coord = { 55.8, 35.0, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Awarded "The Final Effigy" criteria
				groups = {
					objective(2, {	-- 0/1 Deathcursed Terror slain
						provider = { "n", 128345 },	-- Deathcursed Terror
						coord = { 55.8, 35.0, DRUSTVAR },
					}),
					i(155109),	-- Wickerwoven Leggings
					i(155111),	-- Banisher Breeches
					i(155110),	-- Crone-Seeker's Legguards
					i(155108),	-- Waycrest Militia Greaves
					i(155121),	-- Wickerwoven Cuffs
					i(155124),	-- Banisher Bracers
					i(155123),	-- Crone-Seeker's Bracers
					i(155122),	-- Waycrest Militia Bracers
				},
			}),
			q(50003, {	-- The First Watch
				sourceQuests = { 49926 },	-- The Road to Corlain
				provider = { "n", 131636 },	-- Marshal Everit Reade
				coord = { 32.0, 30.9, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Sister Adela slain
						provider = { "n", 131671 },	-- Sister Adela
						coord = { 31.2, 29.8, DRUSTVAR },
					}),
					i(155163),	-- Rise-Breacher's Band
					i(155156),	-- First-Watcher's Lantern
					i(155155),	-- Waycrest Inquisitor's Shield
				},
			}),
			q(53110, {	-- The High Thornspeaker
				sourceQuests = {
					52075,	-- Boned
					48179,	-- Rescue Rangers
					48183,	-- The Hills Are Alive
					48182,	-- Total Cairnage
					-- Definitely requires "The Hills Are Alive;" may not require others	-- needs confirmation.
				},
				provider = { "n", 139926 },	-- Thornspeaker Birchgrove
				coord = { 61.8, 59.3, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Not required for "Drust Do It."
				groups = {
					objective(1, {	-- 0/1 Meet Arthur Tradewind
						provider = { "n", 143161 },	-- Arthur Tradewind <The Thornspeakers>
						coord = { 43.6, 39.0, DRUSTVAR },
					}),
				},
			}),
			q(48183, {	-- The Hills Are Alive
				sourceQuests = { 52074 },	-- Deliverance
				provider = { "n", 139926 },	-- Thornspeaker Birchgrove
				coord = { 61.9, 59.2, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Not required for "Drust Do It."
				groups = {
					objective(1, {	-- 0/6 Runic Power Core
						provider = { "i", 152394 },	-- Runic Power Core
						coord = { 57.6, 30.0, DRUSTVAR },
						crs = {
							126355,	-- Awoken Guardian
							126542,	-- Ancient Sentinel
						},
					}),
				},
			}),
			q(50762, {	-- The Lady's Fate
				sourceQuests = { 50761 },	-- Blood in the Chapel
				provider = { "n", 132994 },	-- Lord Arthur Waycrest
				coord = { 23.2, 12.6, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Not required for "Drust Do It."
				groups = {
					objective(1, {	-- 0/1 Lady Waycrest found
						provider = { "n", 133006 },	-- Lady Meredith Waycrest
						coord = { 24.2, 15.0, DRUSTVAR },
					}),
					objective(2, {	-- 0/1 Roland the Knife slain
						provider = { "n", 134992 },	-- Roland the Knife <The Red Hand>
						coord = { 24.2, 15.0, DRUSTVAR },
					}),
					objective(3, {	-- 0/1 Assassin's Orders
						providers = {
							{ "i", 158914 },	-- Assassin's Orders
							{ "o", 282662 },	-- Assassin's Orders
						},
						coord = { 24.3, 15.0, DRUSTVAR },
					}),
				},
			}),
			q(48523, {	-- The Murderous Matron
				sourceQuests = {
					48522,	-- A Revealing Missive
					48521,	-- Charming the Lifeless
					48520,	-- The Three Sisters
				},
				provider = { "n", 126310 },	-- Evelyn Pare
				coord = { 70.0, 60.2, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Matron Levae slain
						provider = { "n", 126441 },	-- Matron Levae
						coord = { 68.6, 67.2, DRUSTVAR },
					}),
				},
			}),
			q(48948, {	-- The North Pass Caverns
				sourceQuests = { 47982 },	-- The Final Effigy
				provider = { "n", 128457 },	-- Maude Rifthold
				coord = { 55.1, 35.1, DRUSTVAR },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
			}),
			q(52482, {	-- The Old Bear
				sourceQuests = { 52481 },	-- Of Myth and Fable
				provider = { "n", 129642 },	-- Lucille Waycrest
				coord = { 36.9, 50.1, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak with Ulfar
						provider = { "n", 141894 },	-- Ulfar <High Thornspeaker>
						coord = { 45.2, 45.8, DRUSTVAR },
					}),
				},
			}),
			q(48946, {	-- The Order of Embers
				sourceQuests = { 48945 },	-- The Ruins of Gol Var
				provider = { "n", 127715 },	-- Lucille Waycrest
				coord = { 42.5, 25.2, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Awarder "The Order of Embers" criteria.
				groups = {
					objective(1, {	-- 0/1 Tome of Silver and Ash
						providers = {
							{ "i", 153053 },	-- Tome of Silver and Ash
							{ "o", 277323 },	-- Tome of Silver and Ash
						},
						coord = { 42.6, 25.3, DRUSTVAR },
					}),
				},
			}),
			q(48881, {	-- The Reel Deal
				sourceQuests = { 48880 },	-- Mean Gulls (must be ON quest for this one to appear)
				provider = { "o", 276515 },	-- Fishing Rod
				coord = { 71.1, 52.3, DRUSTVAR },
				groups = {
					objective(1, {	-- 0/5 Fishing Rod reeled in
						provider = { "n", 127548 },	-- Fishing Rod
					}),
					i(152868, {	-- Anglin' Art's Mudfish Bait
						i(7307),	-- Flesh Eating Worm
					}),
				},
			}),
			q(49926, {	-- The Road to Corlain
				sourceQuests = { 49807 },	-- A New Order
				provider = { "n", 129643 },	-- Marshal Everit Reade
				coord = { 36.9, 50.0, DRUSTVAR },
				races = ALLIANCE_ONLY,
			}),
			q(48945, {	-- The Ruins of Gol Var
				sourceQuests = { 48944 },	-- Unlocking History
				provider = { "n", 127715 },	-- Lucille Waycrest
				coord = { 44.9, 27.5, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Escort Lucille into Gol Var
						provider = { "n", 128113 },	-- Lucille Waycrest
					}),
				},
			}),
			q(48520, {	-- The Three Sisters
				sourceQuests = { 48519 },	-- Hope They Can't Swim
				provider = { "n", 126310 },	-- Evelyn Pare
				coord = { 70.0, 60.2, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Sister Ashwell slain
						provider = { "n", 126144 },	-- Sister Ashwell
						coord = { 68.6, 63.6, DRUSTVAR },
					}),
					objective(2, {	-- 0/1 Sister Early slain
						provider = { "n", 126522 },	-- Sister Early
						coord = { 70.4, 63.0, DRUSTVAR },
					}),
					objective(3, {	-- 0/1 Sister Mooring slain
						provider = { "n", 126523 },	-- Sister Mooring
						coord = { 70.0, 62.0, DRUSTVAR },
					}),
				},
			}),
			q(53434, {	-- The Vanishing Lord
				altQuests = { 48622 },	-- The Vanishing Lord
				qgs = {
					143746,	-- Guardsman Kitcher <Waycrest Guard>
					143745,	-- Guardsman Bray <Waycrest Guard>
				},
				coords = {
					{ 60.90, 15.46, DRUSTVAR },	-- Guardsman Kitcher <Waycrest Guard>
					{ 71.76, 40.61, DRUSTVAR },	-- Guardsman Bray <Waycrest Guard>
				},
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Meet with Cyril White
						provider = { "n", 130419 },	-- Cyril White <Mayor of Fallhaven>
						coord = { 56.2, 35.2, DRUSTVAR },
					}),
				},
			}),
			q(45079, {	-- The Village of Glenbrook (A)
				sourceQuests = { 47428 },	-- Kitty?
				provider = { "o", 270917 },	-- Glenbrook Register
				coord = { 55.6, 41.1, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Not required for "Drust Do It."
				groups = {
					objective(1, {	-- 0/1 Mary Hayes
						provider = { "n", 122490 },	-- Mary Hayes
					}),
					objective(2, {	-- 0/1 Jonathan Hayes
						provider = { "n", 122491 },	-- Jonathan Hayes
						coord = { 57.0, 46.4, DRUSTVAR },
					}),
					objective(3, {	-- 0/1 Samuel Hawthorne
						provider = { "n", 122492 },	-- Samuel Hawthorne
					}),
				},
			}),
			q(53464, {	-- The Village of Glenbrook (H)
				sourceQuests = { 47428 },	-- Kitty?
				provider = { "o", 270917 },	-- Glenbrook Register
				coord = { 55.6, 41.1, DRUSTVAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Mary Hayes
						provider = { "n", 122490 },	-- Mary Hayes
					}),
					objective(2, {	-- 0/1 Jonathan Hayes
						provider = { "n", 122491 },	-- Jonathan Hayes
						coord = { 57.0, 46.4, DRUSTVAR },
					}),
					objective(3, {	-- 0/1 Samuel Hawthorne
						provider = { "n", 122492 },	-- Samuel Hawthorne
					}),
				},
			}),
			q(48108, {	-- The Waycrest Daughter
				sourceQuests = { 47982 },	-- The Final Effigy
				provider = { "n", 124417 },	-- Cyril White
				coord = { 55.8, 35.0, DRUSTVAR },
				races = ALLIANCE_ONLY,
			}),
			q(47978, {	-- The Wayward Crone
				sourceQuests = { 47968 },	-- Signs and Portents
				provider = { "o", 278669 },	-- Fallhaven Ledger
				coord = { 55.6, 35.73, DRUSTVAR },
				races = ALLIANCE_ONLY,
			}),
			q(48109, {	-- The Woods Have Eyes
				sourceQuests = { 48283 },	-- Standing Accused
				provider = { "n", 125385 },	-- Marshal Everit Reade
				coord = { 69.7, 43.1, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/4 Watchful Raven slain
						provider = { "n", 125411 },	-- Watchful Raven
						coord = { 69.0, 43.4, DRUSTVAR },
					}),
					objective(2, {	-- 0/6 Darkmaw Prowler slain
						provider = { "n", 125464 },	-- Darkmaw Prowler
						coord = { 68.4, 43.0, DRUSTVAR },
					}),
				},
			}),
			q(50965, {	-- Those Who Remain
				sourceQuests = { 48622 },	-- The Vanishing Lord
				qs = 160027,	-- Ashenwood Relic (QS!)
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Ashenwood Relic
						provider = { "i", 159350 },	-- Ashenwood Relic
						crs = {
							135901,	-- Bloodbough Funggarian
							135902,	-- Bloodbough Fungalmancer
						},
					}),
				},
			}),
			q(51445, {	-- Thros, the Blighted Lands
				sourceQuests = { 52488 },	-- Runic Resistance
				provider = { "n", 141785 },	-- Katherine Proudmoore
				coord = { 27.5, 58.8, DRUSTVAR },
				maps = { 1045 },	-- Thros, The Blighted Lands
				races = ALLIANCE_ONLY,
				groups = {
					ach(12997, {	-- The Pride of Kul Tiras
						races = ALLIANCE_ONLY,
						groups = {
							i(252654, {	-- Proudmoore Green Drape (DECOR!)
								timeline = { ADDED_11_2_7 },
							}),
						},
					}),
				},
			}),
			q(48504, {	-- Through the Old Roads
				sourceQuests = { 49926 },	-- The Road to Corlain (must be ON quest to pick this up)
				provider = { "n", 135021 },	-- Inquisitor Cleardawn
				coord = { 37.3, 50.3, DRUSTVAR },
				races = ALLIANCE_ONLY,
			}),
			q(49896, {	-- To Falconhurst!
				sourceQuests = { 49890 },	-- Drustfall
				provider = { "n", 130933 },	-- Inquisitor Cleardawn
				coord = { 40.5, 62.4, DRUSTVAR },
				races = ALLIANCE_ONLY,
			}),
			q(50754, {	-- To Have Loved and Lost
				sourceQuests = { 50253 },	-- An Improvised Arsenal
				provider = { "n", 131638 },	-- Lucille Waycrest
				coord = { 31.4, 30.2, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Not required for "Drust Do It."
			}),
			q(47945, {	-- To Market, To Market
				sourceQuests = { 47982 },	-- The Final Effigy
				provider = { "n", 128467 },	-- Elijah Eggleton
				coord = { 55.5, 34.8, DRUSTVAR },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
			}),
			q(48182, {	-- Total Cairnage
				sourceQuests = { 52074 },	-- Deliverance
				provider = { "n", 139926 },	-- Thornspeaker Birchgrove
				coord = { 61.9, 59.2, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Not required for "Drust Do It."
				groups = {
					objective(2, {	-- 0/1 Cairne one
						provider = { "o", 273050 },	-- Minor Ancient Cairn
						coord = { 60.9, 61.1, DRUSTVAR },
					}),
					objective(3, {	-- 0/1 Cairne two
						provider = { "o", 278735 },	-- Minor Ancient Cairn
						coord = { 62.4, 64.7, DRUSTVAR },
					}),
					objective(4, {	-- 0/1 Cairne three
						provider = { "o", 278736 },	-- Minor Ancient Cairn
						coord = { 59.4, 63.8, DRUSTVAR },
					}),
					objective(5, {	-- 0/1 Cairne Four
						provider = { "o", 278738 },	-- Minor Ancient Cairn
						coord = { 59.4, 66.2, DRUSTVAR },
					}),
				},
			}),
			q(50583, {	-- To the Other Side
				sourceQuests = { 50457 },	-- Break on Through
				provider = { "n", 131638 },	-- Lucille Waycrest
				coord = { 30.9, 20.2, DRUSTVAR },
				races = ALLIANCE_ONLY,
			}),
			q(48111, {	-- Trial by Superstition
				sourceQuests = { 48110, 48109 },	-- In Case of Ambush & The Woods Have Eyes
				provider = { "n", 125380 },	-- Lucille Waycrest
				coord = { 70.0, 42.8, DRUSTVAR },
				races = ALLIANCE_ONLY,
			}),
			q(50897, {	-- Turn the Heat Around
				qs = 158918,	-- Bilgewater Patented Flamethrower (QS!)
				coord = { 38.5, 35.5, DRUSTVAR },	-- General area where QS! can be looted
				races = ALLIANCE_ONLY,
				cr = 135541,	-- Bilgewater Incinerator
				-- Not required for "Drust Do It."
				qi = 158928,	-- Bilgewater Patented Flamethrower (PQI!)
				groups = {
					objective(1, {	-- 0/6 Mining Supplies destroyed
						provider = { "n", 135619 },	-- Bilgewater Mining Machine
					}),
					objective(2, {	-- 0/1 Bilgewater Patented Flamethrower
						provider = { "i", 158918 },	-- Bilgewater Patented Flamethrower
						coord = { 39.2, 37.4, DRUSTVAR },
						cr = 135541,	-- Bilgewater Incinerator
					}),
				},
			}),
			q(48944, {	-- Unlocking History
				sourceQuests = { 48963 },	-- Diversionary Tactics
				provider = { "n", 127715 },	-- Lucille Waycrest
				coord = { 45.0, 27.7, DRUSTVAR },
				races = ALLIANCE_ONLY,
			}),
			q(51547, {	-- WANTED: Rindlewoe
				sourceQuests = { 47982 },	-- The Final Effigy
				provider = { "o", 290419 },	-- Wanted Poster
				coord = { 55.7, 34.9, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Rindlewoe slain
						provider = { "n", 129783 },	-- Rindlewoe
						coord = { 52.4, 27.8, DRUSTVAR },
					}),
				},
			}),
			q(51356, {	-- WANTED: Sister Lilias
				sourceQuests = { 50253 },	-- An Improvised Arsenal
				provider = { "o", 288622 },	-- Wanted Poster
				coord = { 31.7, 30.7, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Not required for "Drust Do It."
				groups = {
					objective(1, {	-- 0/1 Sister Lilias' Head
						provider = { "i", 160026 },	-- Sister Lilias' Head
						coord = { 27.0, 19.8, DRUSTVAR },
						cr = 137371,	-- Sister Lilias <Heartsbane Coven>
					}),
				},
			}),
			q(51390, {	-- WANTED: The Crimson Cutthroats
				sourceQuests = { 49939 },	-- So Long, Sister
				provider = { "o", 289365 },	-- Wanted Poster
				coord = { 26.4, 72.2, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- Not required for "Drust Do It."
				groups = {
					objective(1, {	-- 0/1 Mareen Sherwood slain
						provider = { "n", 137551 },	-- Mareen Sherwood <The Crimson Cutthroats>
						coord = { 29.6, 65.6, DRUSTVAR },
					}),
					objective(2, {	-- 0/1 Wallis Crowder slain
						provider = { "n", 137550 },	-- Wallis Crowder <The Crimson Cutthroats>
						coord = { 29.6, 65.4, DRUSTVAR },
					}),
					objective(3, {	-- 0/1 Thorn Sutton slain
						provider = { "n", 137548 },	-- Thorn Sutton <The Crimson Cutthroats>
						coord = { 29.6, 65.6, DRUSTVAR },
					}),
				},
			}),
			q(52033, {	-- WANTED: The Rime Huntress
				sourceQuests = { 48622 },	-- The Vanishing Lord
				provider = { "o", 292523 },	-- Wanted Poster
				coord = { 41.2, 40.9, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- May have additional sourceQuests; needs confirmation. Picked up after turning in "The Order of Embers."
				-- Not required for "Drust Do It."
				groups = {
					objective(1, {	-- 0/1 The Rime Huntress slain
						provider = { "n", 136697 },	-- The Rime Huntress
						coord = { 45.0, 39.6, DRUSTVAR },
					}),
				},
			}),
			q(51240, {	-- WANTED: Anchorface
				provider = { "o", 288214 },	-- Wanted Poster
				coord = { 19.57, 43.65, DRUSTVAR },
				groups = {
					objective(1, {	-- 0/1 Anchorface slain
						provider = { "n", 137011 },	-- Anchorface
						coord = { 18.4, 43.4, DRUSTVAR },
					}),
				},
			}),
			q(53459, {	-- WANTED: Sister Lilias
				sourceQuests = { 51234 },	-- Krazzlefrazz Outpost
				provider = { "o", 298858 },	-- Wanted Poster
				coord = { 37.51, 25.8, DRUSTVAR },
				races = HORDE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Sister Lilias' Head
						provider = { "i", 160026 },	-- Sister Lilias' Head
						coord = { 27.0, 19.8, DRUSTVAR },
						cr = 137371,	-- Sister Lilias <Heartsbane Coven>
					}),
				},
			}),
			q(53455, {	-- WANTED: The Crimson Cutthroats
				provider = { "o", 288214 },	-- Wanted Poster
				coord = { 19.57, 43.65, DRUSTVAR },
				groups = {
					objective(1, {	-- 0/1 Mareen Sherwood slain
						provider = { "n", 137551 },	-- Mareen Sherwood <The Crimson Cutthroats>
						coord = { 29.6, 65.6, DRUSTVAR },
					}),
					objective(2, {	-- 0/1 Wallis Crowder slain
						provider = { "n", 137550 },	-- Wallis Crowder <The Crimson Cutthroats>
						coord = { 29.6, 65.4, DRUSTVAR },
					}),
					objective(3, {	-- 0/1 Thorn Sutton slain
						provider = { "n", 137548 },	-- Thorn Sutton <The Crimson Cutthroats>
						coord = { 29.6, 65.6, DRUSTVAR },
					}),
				},
			}),
			q(53456, {	-- WANTED: The Rime Huntress
				sourceQuests = { 51234 },	-- Krazzlefrazz Outpost
				provider = { "o", 298858 },	-- Wanted Poster
				coord = { 37.51, 25.8, DRUSTVAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 The Rime Huntress slain
						provider = { "n", 136697 },	-- The Rime Huntress
						coord = { 45.0, 39.6, DRUSTVAR },
					}),
				},
			}),
			q(53458, {	-- WANTED: The Rindlewoe
				sourceQuests = { 51234 },	-- Krazzlefrazz Outpost
				provider = { "o", 298858 },	-- Wanted Poster
				coord = { 37.51, 25.8, DRUSTVAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Rindlewoe slain
						provider = { "n", 129783 },	-- Rindlewoe
						coord = { 52.4, 27.8, DRUSTVAR },
					}),
				},
			}),
			q(52486, {	-- Waycrest Manor: Draining the Heartsbane
				sourceQuests = {
					52484,	-- Buried Power
					52485,	-- Hatred's Focus
					52483,	-- Nightmare Catcher
				},
				provider = { "n", 141159 },	-- Ulfar
				coord = { 45.2, 45.8, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Gorak Tul defeated
						provider = { "n", 131864 },	-- Gorak Tul <Lord of the Blighted Lands>
					}),
				},
			}),
			q(50639, {	-- Waycrest Manor: The Fallen Mother
				sourceQuests = { 50588 },	-- Storming the Manor
				provider = { "n", 131638 },	-- Lucille Waycrest
				coord = { 32.8, 15.3, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Lady Waycrest slain
						provider = { "n", 131545 },	-- Lady Waycrest
					}),
				},
			}),
			q(48677, {	-- Wicker Worship
				sourceQuests = { 48622 },	-- The Vanishing Lord
				provider = { "n", 127296 },	-- David Maldus
				coord = { 62.5, 23.9, DRUSTVAR },
				races = ALLIANCE_ONLY,
				-- May have other/different source quest(s); needs confirmation.
			}),
			q(47979, {	-- Witch Hunt
				sourceQuests = { 47978 },	-- The Wayward Crone
				provider = { "n", 124922 },	-- Helena Gentle
				coord = { 60.5, 31.6, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Helena Gentle slain
						provider = { "n", 124953 },	-- Helena Gentle
						coord = { 57.8, 28.0, DRUSTVAR },
					}),
				},
			}),
			q(50446, {	-- Witchrending
				sourceQuests = { 50253 },	-- An Improvised Arsenal
				provider = { "n", 131638 },	-- Lucille Waycrest
				coord = { 31.4, 30.2, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Matron Ceridwen slain
						provider = { "n", 133307 },	-- Matron Ceridwen
						coord = { 29.2, 27.8, DRUSTVAR },
					}),
					objective(2, {	-- 0/1 Matron Adeline slain
						provider = { "n", 133350 },	-- Matron Adeline
						coord = { 30.2, 29.0, DRUSTVAR },
					}),
					objective(3, {	-- 0/1 Matron Letitia slain
						provider = { "n", 133351 },	-- Matron Letitia
						coord = { 27.2, 29.2, DRUSTVAR },
					}),
					i(156926),	-- Witchrend (QI!)
					i(158584),	-- Wickerwoven Sandals
					i(158585),	-- Banisher Walkers
					i(158586),	-- Crone-Seeker's Walkers
					i(158587),	-- Waycrest Militia Stompers
					i(158627),	-- Wickerwoven Bands
					i(158628),	-- Banisher Wristwraps
					i(158629),	-- Crone-Seeker's Shackles
					i(158630),	-- Waycrest Militia Armplates
				},
			}),
			q(50530, {	-- Witch Way Out?
				sourceQuests = { 50370 },	-- Deeper Into the Woods
				provider = { "n", 133098 },	-- Inquisitor Cleardawn
				coord = { 24.5, 56.6, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Captive Villagers freed
						providers = {
							{ "n", 133099 },	-- Captive Villager
							{ "n", 133100 },	-- Captive Villager
						},
						coords = {
							{ 24.8, 59.0, DRUSTVAR },
							{ 26.0, 52.6, DRUSTVAR },
						},
					}),
				},
			}),
			q(48942, {	-- Yeti to Rumble
				sourceQuests = { 48941 },	-- A Slight Detour
				provider = { "n", 127715 },	-- Lucille Waycrest
				coord = { 46.1, 33.4, DRUSTVAR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Chillfur Yeti slain
						provider = { "n", 127682 },	-- Chillfur Yeti
						coord = { 45.6, 34.0, DRUSTVAR },
					}),
				},
			}),
			n(BONUS_OBJECTIVES, {
				-- #if AFTER MID
				description = [[~L.HOUSING_ENDEAVORS_E_G_THE_TORTOLLAN_ENDEAVOR_CAN_DESCRIPTION]],
				-- #endif
				groups = sharedData({
					lockCriteria = { 1, "lvl", 50 },
					races = ALLIANCE_ONLY,
				},{
					q(48525, {	-- Break Them to Splinters
						sourceQuest = 48519,	-- Hope They Can't Swim
						groups = {
							objective(1, {	-- 0/100% Reclaim Fletcher's Hollow
								providers = {
									{ "n", 126506 },	-- Ensorcelled Pig Heart
									{ "n", 126629 },	-- Captured Villager
									{ "n", 126151 },	-- Curseformed Familiar
									{ "n", 137748 },	-- Grotesque Thrall
									{ "n", 130083 },	-- Curseformed Ravager
									{ "n", 137842 },	-- Grotesque Thrall
								},
							}),
						},
					}),
					q(48474, {	-- Crypt Keepers
						description = YOU_MUST_ACCEPT_THE_QUEST_SEEING_SPIRITS_IN_DESCRIPTION,
						sourceQuest = 48475,	-- Seeing Spirits
						groups = {
							objective(1, {	-- 0/100% Cemetery cleansed
								providers = {
									{ "n", 126264 },	-- Enraged Spirit
									{ "n", 126263 },	-- Soulgorged Gravestalker
									{ "o", 273797 },	-- Neglected Headstone
								},
								coords = {
									{ 60.0, 45.6, DRUSTVAR },
									{ 60.6, 45.5, DRUSTVAR },
								},
							}),
						},
					}),
					q(47969, {	-- Fallhaven's Curse
						description = YOU_MUST_ACCEPT_THE_QUEST_SIGNS_AND_PORTENTS_DESCRIPTION,
						sourceQuest = 47968,	-- Signs and Portents
						groups = {
							objective(1, {	-- 0/100% Combat the curse
								providers = {
									{ "n", 124170 },	-- Fallhaven Pig
									{ "n", 124382 },	-- Bonepicker Raven
									{ "n", 124173 },	-- Blightfly Swarm
									{ "n", 124548 },	-- Betsy <Shelvey's Prized Pig>
								},
								coords = {
									{ 58.2, 33.8, DRUSTVAR },
									{ 53.2, 35.2, DRUSTVAR },
									{ 58.4, 33.4, DRUSTVAR },
								},
							}),
						},
					}),
					q(48181),	-- Nooooope
					q(48680, {	-- Not the Bees!
						sourceQuest = 48678,	-- Questionable Offerings
						groups = {
							objective(1, {	-- 0/100% Drive back the Barbthorn Swarm
								providers = {
									{ "n", 127038 },	-- Barbthorn Hive
									{ "n", 126974 },	-- Barbthorn Worker
									{ "n", 126973 },	-- Barbthorn Drone
									{ "n", 127333 },	-- Barbthorn Queen
									{ "o", 290145 },	-- Abandoned Effigy
									{ "o", 290146 },	-- Abandoned Effigy
								},
							}),
						},
					}),
					q(50959),	-- Plundering Pirates
					q(50448, {	-- Reclaiming Corlain
						sourceQuest = 50253,	-- An Improvised Arsenal
						groups = {
							objective(1, {	-- 0/100% Combat the Heartsbane Coven
								providers = {
									{ "n", 131530 },	-- Hexthralled Guardsman
									{ "n", 131534 },	-- Hexthralled Guardsman
									{ "n", 131529 },	-- Hexthralled Crossbowman
									{ "n", 131538 },	-- Heartsbane Sister
									{ "n", 131547 },	-- Splintered Servitor
									{ "n", 131548 },	-- Splintered Fiend
									{ "n", 133365 },	-- Dormant Servitor
									{ "o", 281356 },	-- Cursed Effigy
									{ "o", 281186 },	-- Wicker Bundle
								},
							}),
						},
					}),
					q(45972, {	-- The Accursed Thicket
						sourceQuest = 47428,	-- Kitty?
						groups = {
							objective(1, {	-- 0/100% Purge the woods
								providers = {
									{ "n", 129764 },	-- Hexcrazed Doe
									{ "n", 122961 },	-- Cursed Game-Hawk
									{ "n", 128361 },	-- Hexcrazed Greatstag
									{ "o", 271176 },	-- Bewitching Fetish
									{ "o", 271186 },	-- Disturbing Charm
									{ "o", 277191 },	-- Disturbing Charm
									{ "o", 277192 },	-- Disturbing Charm
									{ "o", 277193 },	-- Disturbing Charm
									{ "n", 129835 },	-- Gorehorn <Trophy Buck>
									{ "n", 129877 },	-- Ensorcelled Hare
									{ "n", 129904 },	-- Cottontail Matron
								},
							}),
						},
					}),
					q(50091, {	-- Village Repair
						sourceQuest = 49939,	-- So Long, Sister
						groups = {
							objective(1, {	-- 0/100% Destroy signs of witchcraft
								providers = {
									{ "n", 131372 },	-- Briarwood Hound
									{ "n", 131388 },	-- Briarwood Subjugator
									{ "n", 133036 },	-- Briarwood Sentry
									{ "n", 131373 },	-- Briarwood Invader
									{ "n", 131883 },	-- Briarwood Invader
									{ "n", 135486 },	-- Briarwood Evoker
								},
							}),
						},
					}),
				}),
			}),
--[[	raw quest list to check against
			-- Unknown
			q(50195, {	-- Bilgemaul's Brigade
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Captain Bilgemaul slain
						provider = { "n", 132432 },	-- Captain Bilgemaul
					}),
				},
			}),
			q(48604, {	-- Home Again, Home Again
				races = ALLIANCE_ONLY,
			}),
			q(54627),	-- Paragon of the Order of Embers
			q(48515, {	-- Silver Blades
				races = ALLIANCE_ONLY,
				qi = 155906,	-- Tarnished Silver Blade (PQI!)
			}),
			q(50206, {	-- Strike Back
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Dread-Admiral Tattersail slain
						provider = { "n", 132451 },	-- Dread-Admiral Tattersail <Admiral of the Banshee's Wail>
					}),
				},
			}),
			q(48808, {	-- Thesis Statement
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/3 Thesis Paper Page
						provider = { "i", 152705 },	-- Thesis Paper Page
						coord = { 51.8, 24.2, DRUSTVAR },
						cr = 127699,	-- Tamed Boar
					}),
				},
			}),
]]--
		}),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.BFA, {
	m(KUL_TIRAS, {
		m(DRUSTVAR, {
			n(QUESTS, {
				q(52934),	-- Spell 277753 & 278578 granting access to NPC 127156 during quest 48853
				q(53964),	-- triggered when turning in #51445, "Thros, the Blighted Lands"
			}),
		}),
	}),
}));
