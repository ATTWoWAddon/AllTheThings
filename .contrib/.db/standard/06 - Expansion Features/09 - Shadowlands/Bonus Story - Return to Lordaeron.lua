-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.SL, {
	header(HEADERS.Achievement, 15579, {	-- Return to Lordaeron
		timeline = { ADDED_9_2_5 },
		groups = {
			q(65656, {	-- Call to Lordaeron
				provider = { "n", 173386 },	-- Calia Menethil
				coords = {
					{ 41.2, 69.3, ORIBOS },
					{ 50.6, 75.5, ORGRIMMAR },
				},
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak to Forsaken Dreadmage for a teleport
						provider = { "n", 186199 },	-- Forsaken Dreadmage
						coord = { 50.8, 75.6, ORGRIMMAR },
					}),
				},
			}),
			q(65655, {	-- Eyes of the Wolf
				provider = { "n", 185525 },	-- Genn Greymane <King of Gilneas>
				coord = { 41.9, 63.5, ORIBOS },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak to Gilnean Greymage for a teleport
						provider = { "n", 185914 },	-- Gilnean Greymage
						coord = { 41.2, 62.8, ORIBOS },
					}),
				},
			}),
			q(65657, {	-- Assemble the Forsaken
				sourceQuests = {
					65656,	-- Call to Lordaeron
					65655,	-- Eyes of the Wolf
				},
				provider = { "n", 185512 },	-- Calia Menethil
				coord = { 60.8, 51.4, 2070 },
				groups = {
					objective(1, {	-- 0/1 Speak to Dark Ranger Velonara
						provider = { "n", 185514 },	-- Dark Ranger Velonara
						coord = { 62.0, 50.6, TIRISFAL_GLADES },
					}),
					objective(2, {	-- 0/1 Speak to Lilian Voss
						provider = { "n", 185793 },	-- Lilian Voss
						coord = { 57.6, 49.2, TIRISFAL_GLADES },
					}),
					objective(3, {	-- 0/1 Speak to Master Apothecary Faranell
						provider = { "n", 185794 },	-- Master Apothecary Faranell
						coord = { 63.2, 55.4, TIRISFAL_GLADES },
					}),
				},
			}),
			q(65658, {	-- This Land is Ours
				sourceQuest = 65657,	-- Assemble the Forsaken
				provider = { "n", 185514 },	-- Dark Ranger Velonara
				coord = { 62.0, 50.5, 2070 },
				groups = {
					objective(1, {	-- 0/8 Blighted Soldiers and Shadowmages slain
						providers = {
							{ "n", 185789 },	-- Blighted Soldier
							{ "n", 185790 },	-- Blighted Soldier
							{ "n", 185916 },	-- Blighted Shadowmage
						},
						coords = {
							{ 61.8, 50.0, TIRISFAL_GLADES },
							{ 62.0, 50.2, TIRISFAL_GLADES },
							{ 62.2, 49.0, TIRISFAL_GLADES },
						},
					}),
				},
			}),
			q(65659, {	-- The Blight Congress
				sourceQuest = 65658,	-- This Land is Ours
				provider = { "n", 185513 },	-- Lilian Voss
				coord = { 60.9, 51.3, 2070 },
				groups = {
					objective(1, {	-- 0/1 Speak with Lilian to begin
						provider = { "n", 185513 },	-- Lilian Voss
						coord = { 60.8, 51.4, TIRISFAL_GLADES },
					}),
					objective(3, {	-- 0/1 Speak to Calia
						provider = { "n", 185512 },	-- Calia Menethil
						coord = { 60.8, 51.4, TIRISFAL_GLADES },
					}),
				},
			}),
			q(65660, {	-- Walk of Faith
				sourceQuest = 65659,	-- The Blight Congress
				provider = { "n", 185797 },	-- Calia Menethil
				coord = { 62.0, 55.7, 2070 },
				groups = {
					objective(1, {	-- 0/1 Speak to Calia to Begin
						provider = { "n", 185797 },	-- Calia Menethil
						coord = { 62.0, 55.6, TIRISFAL_GLADES },
					}),
					objective(4, {	-- 0/1 Blighted Lieutenant slain
						provider = { "n", 185912 },	-- Blighted Lieutenant
						coord = { 61.8, 58.4, TIRISFAL_GLADES },
					}),
					objective(5, {	-- 0/1 Escape the Blight with Calia
						provider = { "n", 185910 },	-- Calia Menethil
						coord = { 62.0, 55.6, TIRISFAL_GLADES },
					}),
				},
			}),
			q(65661, {	-- Consulting Our Allies
				sourceQuest = 65660,	-- Walk of Faith
				provider = { "n", 185513 },	-- Lilian Voss
				coord = { 61.9, 55.6, 2070 },
			}),
			q(65662, {	-- House of Plagues
				sourceQuests = { 65661 },	-- Consulting Our Allies
				provider = { "n", 177782 },	-- Margrave Sin'dane
				coord = { 74.8, 33.6, MALDRAXXUS },
			}),
			q(65664, {	-- Essence of Plague
				sourceQuests = { 65662 },	-- House of Plagues
				provider = { "n", 185517 },	-- Plague Deviser Marileth
				coord = { 71.2, 71.5, MALDRAXXUS },
			}),
			q(65663, {	-- Feed the Eater
				sourceQuests = { 65662 },	-- House of Plagues
				provider = { "n", 185803 },	-- Calia Menethil
				coord = { 71.1, 71.4, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/100% House of Plagues cleared
						providers = {
							{ "n", 185808 },	-- Concentrated Plague
							{ "n", 185813 },	-- Undiluted Plague
							{ "n", 185886 },	-- Plagueroc
						},
						coords = {
							{ 70.6, 72.6, MALDRAXXUS },
							{ 68.6, 78.0, MALDRAXXUS },
							{ 68.4, 79.6, MALDRAXXUS },
						},
					}),
				},
			}),
			q(65665, {	-- Embodiment
				sourceQuests = {
					65663,	-- Feed the Eater
					65664,	-- Essence of Plague
				},
				provider = { "n", 185825 },	-- Plague Deviser Marileth
				coord = { 68.7, 81.8, MALDRAXXUS },
				groups = {
					objective(1, {	-- 0/1 Lordaeron Blight slain
						provider = { "n", 185828 },	-- Lordaeron Blight <Manifested Plague>
						coord = { 68.2, 84.4, MALDRAXXUS },
					}),
				},
			}),
			q(65666, {	-- Return to Brill
				sourceQuests = { 65665 },	-- Embodiment
				provider = { "n", 185829 },	-- Lilian Voss
				coord = { 68.6, 81.8, MALDRAXXUS },
				qi = 191029,	-- Lilian's Hearthstone (PQI!)
				groups = {
					objective(1, {	-- 0/1 Speak to Master Apothecary Faranell
						provider = { "n", 185831 },	-- Master Apothecary Faranell
						coord = { 65.8, 60.0, TIRISFAL_GLADES },
					}),
				},
			}),
			q(65667, {	-- The Remedy of Lordaeron
				sourceQuest = 65666,	-- Return to Brill
				provider = { "n", 185839 },	-- Calia Menethil
				coord = { 65.8, 60.4, 2070 },
				groups = {
					objective(1, {	-- 0/1 Mount Shadowbat
						provider = { "n", 185832 },	-- Shadowbat
						coord = { 65.6, 59.8, TIRISFAL_GLADES },
					}),
					objective(2, {	-- 0/100% Drop Plague Eaters in Ruins of Lordaeron
						providers = {
							{ "n", 186156 },	-- Batrider Target
							{ "n", 185841 },	-- Amalgam <Blight of Lordaeron>
						},
						coord = { 61.8, 70.8, TIRISFAL_GLADES },
					}),
				},
			}),
			q(65668, {	-- The Desolate Council
				sourceQuest = 65667,	-- The Remedy of Lordaeron
				provider = { "n", 185852 },	-- Lilian Voss
				coord = { 61.9, 67.7, 2070 },
			}),
			q(66090, {	-- Path of the Dark Rangers (A)
				sourceQuest = 65668,	-- The Desolate Council
				provider = { "n", 185851 },	-- Dark Ranger Velonara
				coord = { 61.9, 67.8, 2070 },
				races = ALLIANCE_ONLY,
			}),
			q(66091, {	-- Path of the Dark Rangers (H)
				sourceQuest = 65668,	-- The Desolate Council
				provider = { "n", 185851 },	-- Dark Ranger Velonara
				coord = { 61.9, 67.8, 2070 },
				races = HORDE_ONLY,
			}),
			q(65788, {	-- A Walk with Ghosts
				sourceQuest = 66091,	-- Path of the Dark Rangers (H)
				provider = { "n", 185852 },	-- Lilian Voss
				coord = { 61.8, 67.8, 2070 },
				races = HORDE_ONLY,
				groups = {
					ach(15579, {	-- Return to Lordaeron
						title(460),	-- <Name> of Lordaeron
					}),
				},
			}),
			q(65669, {	-- Report to Greymane
				sourceQuest = 66090,	-- Path of the Dark Rangers (A)
				provider = { "n", 185848 },	-- Calia Menethil
				coord = { 61.9, 67.8, 2070 },
				races = ALLIANCE_ONLY,
				qi = 191034,	-- Letter to Greymane (PQI!)
				groups = {
					objective(1, {	-- 0/1 Deliver Calia's letter to Genn Greymane
						provider = { "n", 185525 },	-- Genn Greymane <King of Gilneas>
						coord = { 41.4, 63.2, ORIBOS },
					}),
					ach(15579, {	-- Return to Lordaeron
						title(460),	-- <Name> of Lordaeron
					}),
				},
			}),
		},
	}),
}));
