-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.SL, {
	n(NECROLORD, {
		customCollect = "SL_COV_NEC",
		maps = { SEAT_OF_THE_PRIMUS },
		groups = {
			n(COVENANT_CALLINGS, sharedData({
				sourceQuests = { 59609 },	-- No Rest For the Dead
				repeatable = true,
				customCollect = "SL_COV_NEC",
			}, {
				q(62694, {	-- A Calling in Maldraxxus
					description = "Will only be offered as the initial 'Calling' during the Covenant introduction.",
					sourceQuests = { 62835 },	-- A Call to Service
					provider = { "n", 158339 },	-- Sergeant Romark
					coord = { 47.7, 29.1, SEAT_OF_THE_PRIMUS },
					groups = {
						i(181732),	-- Tribute of the Ambitious
					},
				}),
				q(60423, {	-- A Call to Ardenweald
					provider = { "n", 167210 },	-- Tabulator Killham
					coord = { 59.6, 43.5, SEAT_OF_THE_PRIMUS },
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
				q(60426, {	-- A Call to Bastion
					provider = { "n", 167210 },	-- Tabulator Killham
					coord = { 59.6, 43.5, SEAT_OF_THE_PRIMUS },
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
						i(181732),	-- Tribute of the Ambitious
					},
				}),
				q(60433, {	-- A Call to Revendreth
					provider = { "n", 167210 },	-- Tabulator Killham
					coord = { 59.6, 43.5, SEAT_OF_THE_PRIMUS },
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
						i(181732),	-- Tribute of the Ambitious
					},
				}),
				q(60390, {	-- Aiding Ardenweald
					provider = { "n", 158339 },	-- Sergeant Romark
					coord = { 54.2, 68.8, MALDRAXXUS },
					groups = {
						i(181732),	-- Tribute of the Ambitious
					},
				}),
				q(60393, {	-- Aiding Bastion
					provider = { "n", 158339 },	-- Sergeant Romark
					coord = { 54.2, 68.8, MALDRAXXUS },
					groups = {
						i(181732),	-- Tribute of the Ambitious
					},
				}),
				q(60396, {	-- Aiding Maldraxxus
					provider = { "n", 158339 },	-- Sergeant Romark
					coords = {
						{ 54.2, 68.8, MALDRAXXUS },
						{ 47.8, 29.1, SEAT_OF_THE_PRIMUS },
					},
					groups = {
						i(181732),	-- Tribute of the Ambitious
					},
				}),
				q(60398, {	-- Aiding Revendreth
					provider = { "n", 158339 },	-- Sergeant Romark
					coords = {
						{ 54.2, 68.8, MALDRAXXUS },
						{ 47.8, 29.1, SEAT_OF_THE_PRIMUS },
					},
					groups = {
						i(181732),	-- Tribute of the Ambitious
					},
				}),
				q(60464, {	-- Anima Appeal
					provider = { "n", 167205 },	-- Yondare Hex
					-- coord = { , MALDRAXXUS },
					groups = {
						i(181732),	-- Tribute of the Ambitious
					},
				}),
				q(60459, {	-- Anima Salvage
					provider = { "n", 167207 },	-- Sabbath Nightshade
					coord = { 43.2, 47.8, SEAT_OF_THE_PRIMUS },
					groups = {
						i(184561),	-- Anima Embers (QI!)
						i(181732),	-- Tribute of the Ambitious
					},
				}),
				q(60440, {	-- Challenges in Ardenweald
					provider = { "n", 167208 },	-- Grandmaster Vole
					coord = { 56.5, 44.0, SEAT_OF_THE_PRIMUS },
					groups = {
						i(181733),	-- Tribute of the Duty-Bound
					},
				}),
				q(60443, {	-- Challenges in Bastion
					provider = { "n", 167208 },	-- Grandmaster Vole
					coord = { 56.5, 44.0, SEAT_OF_THE_PRIMUS },
					groups = {
						i(181733),	-- Tribute of the Duty-Bound
					},
				}),
				q(60445, {	-- Challenges in Maldraxxus
					provider = { "n", 167208 },	-- Grandmaster Vole
					coord = { 56.5, 44.0, SEAT_OF_THE_PRIMUS },
					groups = {
						i(181733),	-- Tribute of the Duty-Bound
					},
				}),
				q(60449, {	-- Challenges in Revendreth
					provider = { "n", 167208 },	-- Grandmaster Vole
					coord = { 56.5, 44.0, SEAT_OF_THE_PRIMUS },
					groups = {
						i(181733),	-- Tribute of the Duty-Bound
					},
				}),
				q(60416, {	-- Rare Resources
					provider = { "n", 167201 },	-- Gatherer Zaya
					coord = { 46.8, 38.6, SEAT_OF_THE_PRIMUS },
					groups = {
						objective(1, {	-- 0/3 Coin of Brokerage
							provider = { "i", 179327 },	-- Coin of Brokerage
						}),
						i(181732),	-- Tribute of the Ambitious
					},
				}),
				q(60455, {	-- Storm the Maw
					provider = { "n", 167207 },	-- Sabbath Nightshade
					coord = { 43.2, 47.8, SEAT_OF_THE_PRIMUS },
					groups = {
						i(181733),	-- Tribute of the Duty-Bound
					},
				}),
				q(60408, {	-- Training Our Forces
					provider = { "n", 167209 },	-- Niall Kugal
					coord = { 51.8, 28.8, SEAT_OF_THE_PRIMUS },
					groups = {
						i(181732),	-- Tribute of the Ambitious [Live Reward]
					},
				}),
				q(60402, {	-- Training in Ardenweald
					provider = { "n", 167209 },	-- Niall Kugal
					coord = { 51.8, 28.8, SEAT_OF_THE_PRIMUS },
					groups = {
						i(181732),	-- Tribute of the Ambitious
					},
				}),
				q(60405, {	-- Training in Bastion
					provider = { "n", 167209 },	-- Niall Kugal
					coord = { 51.8, 28.8, SEAT_OF_THE_PRIMUS },
					groups = {
						i(181732),	-- Tribute of the Ambitious
					},
				}),
				q(60411, {	-- Training in Revendreth
					provider = { "n", 167209 },	-- Niall Kugal
					coord = { 51.8, 28.8, SEAT_OF_THE_PRIMUS },
					groups = {
						i(181556),	-- Tribute of the Court
					},
				}),
				q(60429, {	-- Troubles at Home
					provider = { "n", 167210 },	-- Tabulator Killham <Battle Reckoner>
					coord = { 59.7, 43.7, SEAT_OF_THE_PRIMUS },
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
						i(181733),	-- Tribute of the Duty-Bound
					},
				}),
			})),
		},
	}),
}));
