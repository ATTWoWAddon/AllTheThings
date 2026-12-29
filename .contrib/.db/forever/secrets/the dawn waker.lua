-------------------------------------------
--     S E C R E T S     M O D U L E     --
-------------------------------------------
local DAWN_WAKER = createHeader({
	readable = "The Dawn Waker",
	icon = 7789512,	-- Eluvi'ana
	text = {
		en = "The Dawn Waker",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "黎明唤醒者",
		tw = "黎明喚醒者",	-- TODO: Verify the zhTW name of this secret.
	},
	description = {
		en = "A secret chain that starts with the Ancient Heirloom on Zephras Isle and leads across Kalimdor to cleanse a befouled water globe. It ends with Eluvi'tor and the Shen'dorei Wisp, though the wisp hints at more.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "一条秘密任务链，始于泽风岛上的远古传家宝，横跨卡利姆多，途中需要净化一颗被污染的水球。社区尚未找到它的终点，因此最后的步骤可能会有所变动。",	-- TODO: update: the chain's end (Eluvi'tor, Shen'dorei Wisp) has been found.
		tw = "這段隱藏任務從微風島上的古老傳家寶開始。你將橫越卡林多，途中需要淨化一顆受污染的水球。玩家社群尚未找出這段任務的結局，最後幾個步驟可能會有變動。",	-- TODO: Verify the zhTW name of the befouled water globe; update: the chain's end has been found.
	},
});
root(ROOTS.Secrets, {
	n(DAWN_WAKER, {
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			o(676051, {	-- Ancient Heirloom
				description = "Step 1: Skyborne get the Ancient Heirloom from Coming of Age (92460). Everyone else can loot it here, on the top floor of the building.",
				coord = { 41.7, 23.4, MAP.ZEPHRAS_ISLE },
				groups = {
					i(264908),	-- Ancient Heirloom
				},
			}),
			o(676059, {	-- Ancient Hilt
				description = "Step 2: Use a Night Watchman's Torch in the Ruins of Ban'aethal to uncover the Ancient Hilt, which starts The Ancient Hilt (93161).",
				coord = { 58.1, 24.1, MAP.ZEPHRAS_ISLE },
				cost = { { "i", 280612, 1 } },	-- Night Watchman's Torch
				groups = {
					i(272313),	-- Ancient Hilt
				},
			}),
			n(259012, {	-- Ealaane Nimbuswalker <Ban'aethal Refugee>
				description = "Step 3: Bring the Ancient Hilt to Ealaane, then find the Ancient Skyborne Blade (it moves between several spots on the island) and bring it back for Eluvi'ana.",
				coord = { 65.8, 74.4, MAP.ZEPHRAS_ISLE },
				groups = {
					i(264501),	-- Ancient Skyborne Blade
					i(276188),	-- Eluvi'ana
				},
			}),
			i(279275, {	-- Clouded Water Globe
				description = "Step 4 (Alliance): Combine 20 Mathystral Amulet Fragments from the naga in the Ruins of Mathystra, use the amulet to summon Baron Marinous, and loot the globe. Hand it to Onu in the Grove of the Ancients.",
				coord = { 59.0, 22.9, MAP.DARKSHORE },
				cr = 270294,	-- Baron Marinous
			}),
			i(16782, {	-- Strange Water Globe
				description = "Step 4 (Horde): Loot the globe from Baron Aquanis in Blackfathom Deeps. Hand it to Je'neu at Zoram'gar Outpost.",
				cr = 12876,	-- Baron Aquanis
			}),
			n(3616, {	-- Onu
				description = "Step 4 (Alliance): Once you've handed in the Clouded Water Globe, talk to Onu again to get the globe back.",
				sourceQuest = 98028,	-- Baron Marinous
				coord = { 43.6, 76.4, MAP.DARKSHORE },
				races = ALLIANCE_ONLY,
				groups = {
					i(282337),	-- Befouled Water Globe
				},
			}),
			n(12736, {	-- Je'neu Sancrea <The Earthen Ring>
				description = "Step 4 (Horde): Once you've handed in the Strange Water Globe, talk to Je'neu again to get the globe back.",
				sourceQuest = 6922,	-- Baron Aquanis
				coord = { 11.6, 34.2, MAP.ASHENVALE },
				races = HORDE_ONLY,
				groups = {
					i(282337),	-- Befouled Water Globe
				},
			}),
			n(273642, {	-- Highborne Spirit
				description = "Step 5: Wear the Ancient Heirloom and carry your water globe to Zoram Strand, where the Highborne Spirit appears. It sends you to the Tower of Althalaxx.",
				coord = { 15.6, 19.2, MAP.ASHENVALE },
			}),
			n(3660, {	-- Athrikus Narassin
				description = "Step 6: Kill Narassin at the top of the Tower of Althalaxx for the Azsharan Key, then open the strongbox behind him for Narassin's Tome. Return to the Highborne Spirit afterwards.",
				coord = { 56.4, 26.5, MAP.DARKSHORE },
				groups = {
					i(282406),	-- Azsharan Key
				},
			}),
			o(676349, {	-- Narassin's Strongbox
				coord = { 56.2, 26.4, MAP.DARKSHORE },
				cost = { { "i", 282406, 1 } },	-- Azsharan Key
				groups = {
					i(282404),	-- Narassin's Tome
				},
			}),
			n(253471, {	-- Mordent Evenshade
				description = "Step 7: Bring the Ancient Hilt, Eluvi'ana and Narassin's Tome to Mordent Evenshade. He names three items that can cleanse the globe: the Star of Elune, an Abyssal Mote and the Tears of Anguish.",
				coord = { 35.0, 46.5, MAP.SHENDRALAS },
			}),
			i(282548, {	-- Star of Elune
				description = "Step 8: The Shen'dralar Vault on the ground floor of the ogre temple in southern Feralas, and the four Ancient Switches around it, only appear while you wear the Ancient Heirloom. Four players must throw the switches at the same time so a fifth can open the vault.",
				coord = { 58.5, 71.6, MAP.FERALAS },
				-- TODO: object IDs of the Shen'dralar Vault and the Ancient Switches.
			}),
			i(282547, {	-- Abyssal Mote
				description = "Step 8: Loot it from the underwater Abyssal Chest in Azshara. You must have finished the chain that starts with Kirith and ends with Azsharite first.",
				sourceQuest = 3602,	-- Azsharite
				coord = { 66.0, 54.1, MAP.AZSHARA },
				-- TODO: object ID of the Abyssal Chest.
			}),
			i(282431, {	-- Tears of Anguish
				description = "Step 8: Drops from the Highborne ghosts at Lake Kel'theril after you've spoken with Mordent Evenshade. The drop isn't guaranteed.",
				coord = { 53.6, 43.2, MAP.WINTERSPRING },
				crs = {
					7524,	-- Anguished Highborne
					7523,	-- Suffering Highborne
				},
			}),
			o(677445, {	-- Shrine of Coalescence
				description = "Step 9: Bring the three items and your water globe to the shrine, then use the globe from your bags to cleanse it. Show the Cleansed Water Globe to Mordent Evenshade, who sends you to Prince Tortheldrin in Dire Maul.",
				coord = { 72.7, 37.2, MAP.MOUNT_HYJAL },
				groups = {
					i(282699),	-- Cleansed Water Globe
				},
			}),
			n(11486, {	-- Prince Tortheldrin
				description = "Step 10: Finish Libram of Binding (98685) with Lorekeeper Lydros in the Dire Maul library for the Arcanum of Binding, then use it on the Ancient Hilt. Prince Tortheldrin, who speaks of the blades Eluvi'ana and Eluvi'tor, then gives you the Scrawled Note.",
				maps = { MAP.DIRE_MAUL_COURT_OF_THE_HIGHBORNE },
				groups = {
					i(282315),	-- Ancient Hilt
					i(283387),	-- Scrawled Note
				},
			}),
			n(251461, {	-- Altairus
				description = "Step 11: A raid places the bound Ancient Hilt in front of Altairus. While his breath hits it, one player channels Eluvi'ana and another Quel'Serrar on the hilt. Eluvi'tor then appears for everyone with the bound hilt, and the Shen'dorei Wisp follows.",
				coord = { 58.1, 24.1, MAP.ZEPHRAS_ISLE },
				groups = {
					i(284042),	-- Eluvi'tor
					i(282291),	-- Shen'dorei Wisp (PET!)
				},
			}),
		},
	}),
});
