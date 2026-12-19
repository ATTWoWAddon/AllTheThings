-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.SL, {
	n(VENTHYR, {
		customCollect = "SL_COV_VEN",
		maps = {
			SINFALL_REACHES,
			SINFALL_DEPTHS,
		},
		groups = {
			n(COVENANT_CALLINGS, sharedData({
				sourceQuests = {
					59324,	-- Our True Purpose
					62921,	-- Our True Purpose
				},
				repeatable = true,
				customCollect = "SL_COV_VEN",
			}, {
				q(62691, {	-- A Calling in Revendreth
					description = "Will only be offered as the initial 'Calling' during the Covenant introduction.",
					sourceQuests = { 62695 },	-- A Call to Service
					provider = { "n", 165302 },	-- Rendle
					coord = { 61.6, 75.6, SINFALL_DEPTHS },
					groups = { i(181556) },	-- Tribute of the Court
				}),
				q(60422, {	-- A Call to Ardenweald
					provider = { "n", 158653 },	-- Prince Renathal
					coord = { 51.2, 37.7, SINFALL_REACHES },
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
				q(60427, {	-- A Call to Bastion
					provider = { "n", 158653 },	-- Prince Renathal
					coord = { 51.8, 37.4, SINFALL_REACHES },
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
						i(181372),	-- Tribute of the Ascended
					},
				}),
				q(60431, {	-- A Call to Maldraxxus
					provider = { "n", 158653 },	-- Prince Renathal
					coord = { 51.2, 37.8, SINFALL_REACHES },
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
				q(60463, {	-- Anima Appeal
					-- provider = { "n",  },	--
					-- coord = { X, Y, SINFALL_DEPTHS },
					groups = { i(181556) },	-- Tribute of the Court
				}),
				q(60389, {	-- Aiding Ardenweald
					provider = { "n", 165302 },	-- Rendle
					coord = { 62.2, 76.3, SINFALL_DEPTHS },
					groups = { i(181475) },	-- Bounty of the Grove Wardens
				}),
				q(60394, {	-- Aiding Bastion
					provider = { "n", 165302 },	-- Rendle
					coord = { 62.0, 76.2, SINFALL_DEPTHS },
					groups = { i(181372) },	-- Tribute of the Ascended
				}),
				q(60397, {	-- Aiding Maldraxxus
					provider = { "n", 165302 },	-- Rendle
					coord = { 62.0, 76.1, SINFALL_DEPTHS },
					groups = { i(181732) },	-- Tribute of the Ambitious
				}),
				q(60399, {	-- Aiding Revendreth
					provider = { "n", 165302 },	-- Rendle
					coord = { 62.2, 76.3, SINFALL_DEPTHS },
					groups = { i(181556) },	-- Tribute of the Court
				}),
				q(60460, {	-- Anima Salvage
					provider = { "n", 164738 },	-- Tenaval
					coord = { 45.4, 28.5, SINFALL_REACHES },
					qi = 184561,	-- Anima Embers (QI!)
					groups = { i(181556) },	-- Tribute of the Court
				}),
				q(60441, {	-- Challenges in Ardenweald
					provider = { "n", 165291 },	-- The Accuser
					coord = { 55.6, 76.6, SINFALL_DEPTHS },
					groups = { i(181476) },	-- Tribute of the Wild Hunt
				}),
				q(60444, {	-- Challenges in Bastion
					provider = { "n", 165291 },	-- The Accuser
					coord = { 55.9, 78.0, SINFALL_DEPTHS },
					groups = { i(181741) },	-- Tribute of the Paragon
				}),
				q(60446, {	-- Challenges in Maldraxxus
					provider = { "n", 165291 },	-- The Accuser
					coord = { 55.6, 76.6, SINFALL_DEPTHS },
					groups = { i(181733) },	-- Tribute of the Duty-Bound
				}),
				q(60448, {	-- Challenges in Revendreth
					provider = { "n", 165291 },	-- The Accuser
					coord = { 55.6, 76.6, SINFALL_DEPTHS },
					groups = { i(181557) },	-- Favor of the Court
				}),
				q(60417, {	-- Rare Resources
					provider = { "n", 158713 },	-- The Curator
					coord = { 61.3, 66.7, SINFALL_DEPTHS },
					groups = {
						objective(1, {	-- 0/3 Coin of Brokerage
							provider = { "i", 179327 },	-- Coin of Brokerage
						}),
						i(181556),	-- Tribute of the Court
					},
				}),
				q(60456, {	-- Storm the Maw
					provider = { "n", 164738 },	-- Tenaval
					coord = { 45.4, 28.5, SINFALL_REACHES },
					groups = { i(181557) },	-- Favor of the Court
				}),
				q(60410, {	-- Training Our Forces
					provider = { "n", 164741 },	-- Tactician Sakaa
					coord = { 57.8, 59.5, SINFALL_REACHES },
					groups = { i(181556) },	-- Tribute of the Court
				}),
				q(60401, {	-- Training in Ardenweald
					provider = { "n", 164741 },	-- Tactician Sakaa
					coord = { 57.8, 58.7, SINFALL_REACHES },
					groups = { i(181475) },	-- Bounty of the Grove Wardens
				}),
				q(60406, {	-- Training in Bastion
					provider = { "n", 164741 },	-- Tactician Sakaa
					coord = { 57.8, 59.5, SINFALL_REACHES },
					groups = { i(181372) },	-- Tribute of the Ascended
				}),
				q(60409, {	-- Training in Maldraxxus
					provider = { "n", 164741 },	-- Tactician Sakaa
					coord = { 57.8, 59.5, SINFALL_REACHES },
					groups = { i(181732) },	-- Tribute of the Ambitious
				}),
				q(60432, {	-- Troubles at Home
					provider = { "n", 158653 },	-- Prince Renathal
					coord = { 51.8, 37.4, SINFALL_REACHES },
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
			})),
		},
	}),
}));
