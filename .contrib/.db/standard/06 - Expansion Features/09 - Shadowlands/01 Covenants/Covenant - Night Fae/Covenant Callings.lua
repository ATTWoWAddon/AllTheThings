-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.SL, {
	n(NIGHT_FAE, {
		customCollect = "SL_COV_NFA",
		maps = {
			THE_TRUNK,	-- Heart of the Forest
			THE_ROOTS,	-- Heart of the Forest
			THE_CANOPY,	-- Heart of the Forest
		},
		groups = {
			n(COVENANT_CALLINGS, sharedData({
				sourceQuests = { 62899 },	-- The Endless Forest
				repeatable = true,
				customCollect = "SL_COV_NFA",
			}, {
				q(62693, {	-- A Calling in Ardenweald
					description = "Will only be offered as the initial 'Calling' during the Covenant introduction.",
					sourceQuests = { 62697 },	-- A Call to Service
					provider = { "n", 165702 },	-- Blodwyn
					coord = { 53.8, 6.2, THE_TRUNK },
					groups = { i(181475) },	-- Bounty of the Grove Wardens
				}),
				q(60418, {	-- A Call to Bastion
					provider = { "n", 167193 },	-- Featherlight
					coords = {
						{ 59.9, 31.7, THE_TRUNK },
						{ 65.1, 53.8, THE_ROOTS },
					},
					groups = {
						objective(1, {	-- 0/100% Bastion Defended
							providers = {
								{ "n", 158659 },	-- Herculon <Aspirant Assessor>
								{ "n", 161527 },	-- Sigilback
								{ "n", 163460 },	-- Dionae
								{ "n", 170659 },	-- Basilofos, King of the Hill
								{ "n", 171010 },	-- Corrupted Clawguard
								{ "n", 171040 },	-- Xixin the Ravening
								{ "n", 171300 },	-- Malfunctioning Clawguard
								{ "n", 160629 },	-- Baedos
								{ "n", 161528 },	-- Aethon
								{ "n", 167078 },	-- Wingflayer the Cruel
								{ "n", 170932 },	-- Cloudfeather Guardian
								{ "n", 171011 },	-- Demi the Relic Hoarder
							},
						}),
						i(181475),	-- Bounty of the Grove Wardens
					},
				}),
				q(60421, {	-- A Call to Revendreth
					provider = { "n", 167193 },	-- Featherlight
					coords = {
						{ 59.9, 32.4, THE_TRUNK },
						{ 65.1, 53.8, THE_ROOTS },
					},
					groups = {
						objective(1, {	-- 0/100% Revendreth Defended
							providers = {
								{ "n", 155779 },	-- Tomb Burster <Dread Crawler Queen>
								{ "n", 160393 },	-- Soulstalker Doina
								{ "n", 161310 },	-- Executioner Adrastia
								{ "n", 165152 },	-- Leeched Soul
								{ "n", 165786 },	-- High Inquisitor Vetar
								{ "n", 166993 },	-- Huntmaster Petrus
								{ "n", 171705 },	-- Court Crusher
								{ "n", 171749 },	-- Sloppy
								{ "n", 158060 },	-- Vinyeti <Vignette Placeholder>
								{ "n", 160640 },	-- Innervus
								{ "n", 161825 },	-- Vinyeti <Vignette Placeholder>
								{ "n", 165206 },	-- Endlurker
							},
						}),
						i(181556),	-- Tribute of the Court
					},
				}),
				q(60420, {	-- A Call to Maldraxxus
					provider = { "n", 167193 },	-- Featherlight
					coords = {
						{ 59.9, 32.1, THE_TRUNK },
						{ 65.1, 53.8, THE_ROOTS },
					},
					groups = {
						objective(1, {	-- 0/100% Maldraxxus Defended
							providers = {
								{ "n", 157058 },	-- Corpsecutter Moroc
								{ "n", 157308 },	-- Corrupted Sediment
								{ "n", 157312 },	-- Oily Invertebrate
								{ "n", 160059 },	-- Taskmaster Xox <Master Taskmaster>
								{ "n", 162528 },	-- Smorgas the Feaster
								{ "n", 162690 },	-- Nerissa Heartless
								{ "n", 162797 },	-- Deepscar <Pit Hound>
								{ "n", 260900 },	-- Soulfused Champion
								{ "n", 157125 },	-- Zargox the Reborn
								{ "n", 157309 },	-- Violet Mistake
								{ "n", 158406 },	-- Scunner
								{ "n", 161105 },	-- Indomitable Schmitd
							},
						}),
						i(181732),	-- Tribute of the Ambitious
					},
				}),
				q(60381, {	-- Aiding Ardenweald
					provider = { "n", 167195 },	-- Blodwyn
					coord = { 53.7, 6.20, THE_TRUNK },
					groups = { i(181475) },	-- Bounty of the Grove Wardens
				}),
				q(60384, {	-- Aiding Bastion
					provider = { "n", 167195 },	-- Blodwyn
					coord = { 53.7, 6.53, THE_TRUNK },
					groups = { i(181372) },	-- Tribute of the Ascended
				}),
				q(60383, {	-- Aiding Maldraxxus
					provider = { "n", 167195 },	-- Blodwyn
					coord = { 53.1, 6.1, THE_TRUNK },
					groups = { i(181475) },	-- Bounty of the Grove Wardens
				}),
				q(60382, {	-- Aiding Revendreth
					provider = { "n", 167195 },	-- Blodwyn
					coord = { 53.7, 6.42, THE_TRUNK },
					groups = { i(181556) },	-- Tribute of the Court
				}),
				q(60462, {	-- Anima Appeal
					provider = { "n", 167196 },	-- Sesselie
					coord = { 48.9, 39.3, ARDENWEALD },
					groups = { i(181475) },	-- Bounty of the Grove Wardens
				}),
				q(60457, {	-- Anima Salvage
					provider = { "n", 158553 },	-- Flutterby
					coord = { 33.9, 43.5, ARDENWEALD },
					groups = {
						i(184561),	-- Anima Embers (QI!)
						i(181476),	-- Tribute of the Wild Hunt
					},
				}),
				q(60438, {	-- Challenges in Ardenweald
					provider = { "n", 167206 },	-- Yanlar
					coords = {
						{ 37.1, 25.5, THE_TRUNK },
						{ 33.2, 44.5, THE_ROOTS },
					},
					groups = { i(181476) },	-- Tribute of the Wild Hunt
				}),
				q(60437, {	-- Challenges in Bastion
					provider = { "n", 167206 },	-- Yanlar
					coords = {
						{ 37.1, 25.5, THE_TRUNK },
						{ 33.2, 44.5, THE_ROOTS },
					},
					groups = { i(181741) },	-- Tribute of the Paragon
				}),
				q(60436, {	-- Challenges in Maldraxxus
					provider = { "n", 167206 },	-- Yanlar
					coords = {
						{ 37.1, 25.5, THE_TRUNK },
						{ 33.2, 44.5, THE_ROOTS },
					},
					groups = { i(181733) },	-- Tribute of the Duty-Bound
				}),
				q(60435, {	-- Challenges in Revendreth
					provider = { "n", 167206 },	-- Yanlar
					coords = {
						{ 37.1, 25.5, THE_TRUNK },
						{ 33.2, 44.5, THE_ROOTS },
					},
					groups = { i(181476) },	-- Tribute of the Wild Hunt
				}),
				q(60414, {	-- Rare Resources
					provider = { "n", 168513 },	-- Elder Shaper An'wyn
					coords = {
						{ 43.6, 52.4, ARDENWEALD },
						{ 15.4, 30.0, THE_TRUNK },
					},
					groups = {
						objective(1, {	-- 0/3 Coin of Brokerage
							providers = {
								{ "i", 179327 },	-- Coin of Brokerage
								{ "o", 353233 },	-- Enchanted Chest
								{ "o", 353306 },	-- Decayed Husk
								{ "o", 353323 },	-- Decayed Husk
								{ "o", 353324 },	-- Decayed Husk
							},
							coords = {
								{ 22.5, 61.9, ARDENWEALD },
								{ 54.4, 49.7, ARDENWEALD },
								{ 42.4, 31.2, ARDENWEALD },
								{ 72.8, 29.0, ARDENWEALD },
							},
						}),
						i(181475),	-- Bounty of the Grove Wardens
					},
				}),
				q(60452, {	-- Storm the Maw
					provider = { "n", 158553 },	-- Flutterby
					coord = { 33.9, 43.5, THE_TRUNK },
					groups = { i(181476) },	-- Tribute of the Wild Hunt
				}),
				q(60388, {	-- Training Our Forces
					provider = { "n", 158544 },	-- Lord Herne
					coord = { 38.5, 70.7, THE_TRUNK },
					groups = { i(181475) },	-- Bounty of the Grove Wardens
				}),
				q(60387, {	-- Training in Bastion
					provider = { "n", 158544 },	-- Lord Herne
					coord = { 40.1, 71.5, THE_TRUNK },
					groups = { i(181372) },	-- Tribute of the Ascended
				}),
				q(60386, {	-- Training in Maldraxxus
					provider = { "n", 158544 },	-- Lord Herne
					coord = { 42.0, 73.5, THE_TRUNK },
					groups = { i(181732) },	-- Tribute of the Ambitious
				}),
				q(60385, {	-- Training in Revendreth
					provider = { "n", 158544 },	-- Lord Herne
					coord = { 40.9, 72.4, THE_TRUNK },
					groups = { i(181556) },	-- Tribute of the Court
				}),
				q(60419, {	-- Troubles at Home
					provider = { "n", 167193 },	-- Featherlight
					coord = { 59.7, 31.3, THE_TRUNK },
					groups = {
						objective(1, {	-- 0/100% Ardenweald Defended
							providers = {
								{ "n", 160448 },	-- Hunter Vivanna <The Wild Hunt>
								{ "n", 164093 },	-- Macabre
								{ "n", 164391 },	-- Old Ardeite
								{ "n", 166139 },	-- Glimmerdust, As Kil'jaeden <of The Burning Legion>
								{ "n", 166146 },	-- Niya, As Xavius <Some Kind of Evil Sylvar>
								{ "n", 167851 },	-- Egg-Tender Leh'go
								{ "n", 161481 },	-- Vinyeti <Vignette Placeholder>
								{ "n", 164107 },	-- Gormtamer Tizo
								{ "n", 165053 },	-- Mymaen
								{ "n", 166140 },	-- Senthii, As Gul'dan <From an Alternate Timeline>
								{ "n", 167721 },	-- The Slumbering Emperor
								{ "n", 163188 },	-- Gormboar
							},
						}),
						i(181475),	-- Bounty of the Grove Wardens
					},
				}),
			})),
		},
	}),
}));
