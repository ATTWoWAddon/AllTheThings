---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local COLLECT_THE_BROKEN_FISHING_POLE_TORN_FISHING_NET_DESCRIPTION = createLocalizationString({
	readable = "Collect the Broken Fishing Pole, Torn Fishing Net and Old Harpoon around to summon him....",
	constant = "COLLECT_THE_BROKEN_FISHING_POLE_TORN_FISHING_NET_DESCRIPTION",
	export = true,
	text = {
		en = "Collect the Broken Fishing Pole, Torn Fishing Net and Old Harpoon around to summon him.\n\nRewards you with 950 Reputation if you are summoner or 60 Reputation with a normal tag.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "收集周围的破损鱼竿、破烂渔网和旧鱼叉来召唤他。\n\n如果你是召唤者，奖励950点声望；普通参战则奖励60点声望。",
		-- TODO: tw = "",
	},
});
local CAN_BE_SPAWNED_WHEN_THE_THREE_TOYS_ARE_DESCRIPTION = createLocalizationString({
	readable = "Can be spawned when the three toys are present on the stump nearby- use the hammer at 5...",
	constant = "CAN_BE_SPAWNED_WHEN_THE_THREE_TOYS_ARE_DESCRIPTION",
	export = true,
	text = {
		en = "Can be spawned when the three toys are present on the stump nearby- use the hammer at 58.6, 43.4.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "当附近树桩上出现三个玩具时即可刷新——在58.6, 43.4处使用锤子。",
		-- TODO: tw = "",
	},
});
local IN_ORDER_TO_FULLY_KILL_THIS_RARE_AND_DESCRIPTION = createLocalizationString({
	readable = "In order to fully kill this rare and not have her reset on you, you have to kill two Mu...",
	constant = "IN_ORDER_TO_FULLY_KILL_THIS_RARE_AND_DESCRIPTION",
	export = true,
	text = {
		en = "In order to fully kill this rare and not have her reset on you, you have to kill two Mucklings in the area. They like to get stuck in rocks.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "为了彻底击杀这只稀有怪而不让她重置，你必须击杀该区域内的两只泥崽。它们容易卡在岩石里。",
		-- TODO: tw = "",
	},
});
local COLLECT_ARCANE_ENERGY_AROUND_THE_SMALL_MOUNTAIN_AFTER_DESCRIPTION = createLocalizationString({
	readable = "Collect 10 arcane energy around the small mountain & after turning them in, click the A...",
	constant = "COLLECT_ARCANE_ENERGY_AROUND_THE_SMALL_MOUNTAIN_AFTER_DESCRIPTION",
	export = true,
	text = {
		en = "Collect 10 arcane energy around the small mountain & after turning them in, click the Arcane Pedestal to summon the mob.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "收集小山周围的10份奥术能量，提交后点击奥术基座以召唤怪物。",
		-- TODO: tw = "",
	},
});
local COLLECT_A_LITTLE_BLUE_CRYSTAL_CALLED_SINGING_FRAGMENT_DESCRIPTION = createLocalizationString({
	readable = "Collect a little blue crystal called Singing Fragment north of Olias & bring it to him...",
	constant = "COLLECT_A_LITTLE_BLUE_CRYSTAL_CALLED_SINGING_FRAGMENT_DESCRIPTION",
	export = true,
	text = {
		en = "Collect a little blue crystal called Singing Fragment north of Olias & bring it to him to summon Trilvarus.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "收集奥利亚斯北边一块名为“歌唱碎片”的蓝色小水晶，带给他以召唤特里瓦鲁斯。",
		-- TODO: tw = "",
	},
});

maproot(DRAGON_ISLES, THE_AZURE_SPAN, {
	timeline = { ADDED_10_0_2_LAUNCH },
	groups = {
		n(RARES, sharedData({ isDaily = true }, {
			n(194270, {	-- Arcane Devourer
				coord = { 53.0, 35.6, THE_AZURE_SPAN },
				questID = 73866,
			}),
			n(194210, {	-- Azure Pathfinder
				coord = { 60.7, 31.7, THE_AZURE_SPAN },
				questID = 73867,
			}),
			n(193116, {	-- Beogoka
				coord = { 73.0, 26.6, THE_AZURE_SPAN },
				questID = 73868,
				groups = {
					i(200673),	-- Beogoka's Tooth and Claw
				},
			}),
			n(193178, {	-- Blightfur
				description = [[~L.SPEAK_TO_NEARBY_NPC_TO_SPAWN_DESCRIPTION]],
				cr = 193633,	-- Golkrin
				coord = { 13.4, 22.4, THE_AZURE_SPAN },
				questID = 74058,
				groups = {
					bo(69858, true),
					i(197404),	-- Renewed Proto-Drake: Finned Tail (MM!)
				},
			}),
			n(197353, {	-- Blisterhide <The Infested>
				coord = { 14.5, 31.1, THE_AZURE_SPAN },
				questID = 73985,
			}),
			n(193259, {	-- Blue Terror
				coord = { 16.7, 28.4, THE_AZURE_SPAN },
				questID = 73870,
				groups = {
					i(197595),	-- Windborne Velocidrake: Finned Ears (MM!)
				},
			}),
			n(194392, {	-- Brackle
				coord = { 8.7, 48.6, THE_AZURE_SPAN },
				questID = 73871,
			}),
			n(186962, {	-- Cascade
				coord = { 23.7, 33.7, THE_AZURE_SPAN },
				questID = 72836,
				isDaily = IGNORED_VALUE,
			}),
			n(193157, {	-- Dragonhunter Gorund
				coords = {
					-- #if AFTER 11.0.7
					{ 24.5, 47.3, THE_AZURE_SPAN },
					-- #else
					{ 27.8, 45.8, THE_AZURE_SPAN },
					-- #endif
				},
				questID = 73873,
				timeline = { ADDED_10_0_2_LAUNCH, REMOVED_10_2_5, ADDED_11_0_7 },
				groups = {
					i(200302),	-- Magmaforged Scimitar
				},
			}),
			n(193691, {	-- Fisherman Tinnak <Angered Ghost>
				minReputation = { FACTION_ISKAARA_TUSKARR, 7 },
				description = COLLECT_THE_BROKEN_FISHING_POLE_TORN_FISHING_NET_DESCRIPTION,
				coord = { 49.5, 36.1, THE_AZURE_SPAN },
				questID = 72730,
				isDaily = IGNORED_VALUE,
				groups = {
					i(198070),	-- Tattered Seavine (IF!)
				},
			}),
			n(193214, {	-- Forgotten Creation
				coord = { 38.2, 59.0, THE_AZURE_SPAN },
				questID = 72840,
				isDaily = IGNORED_VALUE,
			}),
			n(193698, {	-- Frigidpelt Den Mother
				coord = { 64.7, 29.9, THE_AZURE_SPAN },
				questID = 73876,
			}),
			n(191356, {	-- Frostpaw
				description = CAN_BE_SPAWNED_WHEN_THE_THREE_TOYS_ARE_DESCRIPTION,
				coord = { 58.2, 43.7, THE_AZURE_SPAN },
				questID = 73877,
			}),
			n(197354, {	-- Gnarls
				coord = { 14.1, 37.5, THE_AZURE_SPAN },
				questID = 73996,
			}),
			n(201557, {	-- Graniteclaw
				coord = { 57.9, 68.5, THE_AZURE_SPAN },
				questID = 74532,
				timeline = { ADDED_10_0_5 },
				groups = {
					bo(74459, true),
					i(203658),	-- Graniteclaw's Vest
				},
			}),
			-- n(193251),	-- Gruffy // under DF/Timed Based Rare
			-- n(193269),	-- Grumbletrunk // under DF/Timed Based Rare
			n(197356, {	-- High Shaman Rotknuckle
				coord = { 16.2, 33.6, THE_AZURE_SPAN },
				questID = 74004,
			}),
			n(190244, {	-- Mahg the Trampler
				coord = { 36.8, 35.8, THE_AZURE_SPAN },
				questID = 73883,
				groups = {
					i(200157),	-- Pathmaker
				},
			}),
			n(201558, {	-- Malgain Rockknell
				coord = { 56.0, 67.6, THE_AZURE_SPAN },
				questID = 74531,
				timeline = { ADDED_10_0_5 },
				groups = {
					bo(74461, true),
					i(203660),	-- Rockknell's Groundpounders
				},
			}),
			n(198004, {	-- Mange the Outcast
				coord = { 40.4, 48.4, THE_AZURE_SPAN },
				questID = 73884,
			}),
			n(193201, {	-- Mucka the Raker
				description = IN_ORDER_TO_FULLY_KILL_THIS_RARE_AND_DESCRIPTION,
				coord = { 57.2, 53.6, THE_AZURE_SPAN },
				questID = 73885,
			}),
			n(193225, {	-- Notfar the Unbearable
				crs = { 198703 },	-- Gutrot Slime
				coord = { 20.6, 49.4, THE_AZURE_SPAN },
				questID = 73887,
				groups = {
					i(200160),	-- Notfar's Favorite Food (TOY!)
				},
			}),
			n(193693, {	-- Rusthide
				-- coord = { X, Y, THE_AZURE_SPAN },
				-- questID = ,
				-- groups = {
				-- },
			}),
			n(192749, {	-- Sharpfang
				coord = { 36.8, 32.5, THE_AZURE_SPAN },
				questID = 72846,
				isDaily = IGNORED_VALUE,
			}),
			n(201559, {	-- Shiobhan Waterborn
				coord = { 60.0, 68.0, THE_AZURE_SPAN },
				questID = 74533,
				timeline = { ADDED_10_0_5 },
				groups = {
					bo(74462, true),
					i(203661),	-- Watercaller's Mantle
				},
			}),
			-- n(193149),	-- Skag the Thrower // under DF/Timed Based Rare
			n(197344, {	-- Snarglebone
				coord = { 11.1, 32.2, THE_AZURE_SPAN },
				questID = 74032,
			}),
			n(193238, {	-- Spellwrought Snowman
				description = COLLECT_ARCANE_ENERGY_AROUND_THE_SMALL_MOUNTAIN_AFTER_DESCRIPTION,
				coords = {
					{ 55.0, 34.0, THE_AZURE_SPAN },	-- Rare
					{ 53.9, 35.6, THE_AZURE_SPAN },	-- Arcane Pedestal
				},
				crs = {
					193242,	-- Arcane Pedestal
					193255,	-- Archmage Cleary
				},
				questID = 74082,
				groups = {
					bo(73064, true),
					i(200211),	-- Snowman's Icy Gaze
				},
			}),
			n(193288, {	-- Summoned Destroyer
				coord = { 70.1, 33.2, THE_AZURE_SPAN },
				questID = 72848,
				isDaily = IGNORED_VALUE,
			}),
			n(193167, {	-- Swagraal the Swollen
				-- coord = { X, Y, THE_AZURE_SPAN },
				-- questID = ,
				-- groups = {
				-- },
			}),
			n(193196, {	-- Trilvarus Loreweaver
				description = COLLECT_A_LITTLE_BLUE_CRYSTAL_CALLED_SINGING_FRAGMENT_DESCRIPTION,
				crs = {
					193782,	-- Olias Rivershaw
				},
				coords = {
					{ 70.2, 25.2, THE_AZURE_SPAN },	-- Rare
					{ 70.2, 26.2, THE_AZURE_SPAN },	-- Crystal Spot
				},
				questID = 74087,
				groups = {
					bo(69861, true),
					i(200549),	-- Restored Titan Artifact
				},
			}),
			n(193223, {	-- Vakril <The Strongest Tuskarr?>
				coord = { 17.0, 41.3, THE_AZURE_SPAN },
				questID = 72853,
				isDaily = IGNORED_VALUE,
				groups = {
					i(201728),	-- Vakril's Strongbox
				},
			}),
			n(201556, {	-- Waterpots
				coord = { 57.2, 64.6, THE_AZURE_SPAN },
				questID = 74535,
				timeline = { ADDED_10_0_5 },
				groups = {
					bo(74460, true),
					i(203659),	-- Waterpot's Halfpot Deflector
				},
			}),
			n(193632, {	-- Wilrive
				coord = { 59.4, 55.2, THE_AZURE_SPAN },
				questID = 73900,
			}),
		})),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.DF, {
	m(DRAGON_ISLES, {
		m(THE_AZURE_SPAN, {
			n(RARES, {
				q(73886),	-- Killing both Mucklings for Mucka the Raker
				q(71240),	-- Triggered on killing various rares, maybe first one-time Rare killed on a character
			}),
		}),
	}),
}));
