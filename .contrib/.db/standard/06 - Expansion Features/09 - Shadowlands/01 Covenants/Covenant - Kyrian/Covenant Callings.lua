-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.SL, {
	n(KYRIAN, {
		customCollect = "SL_COV_KYR",
		maps = { ARCHONS_RISE },
		groups = {
			n(COVENANT_CALLINGS, sharedData({
				sourceQuests = { 57904 },	-- Our Eternal Charge
				repeatable = true,
				customCollect = "SL_COV_KYR",
			},{
				q(62692, {	-- A Calling in Bastion
					description = "Will only be offered as the initial 'Calling' during the Covenant introduction.",
					sourceQuests = { 62698 },	-- A Call to Service
					provider = { "n", 160470 },	-- Adjutant Nikos
					coord = { 52.2, 47.0, BASTION },
					groups = {
						i(181372),	-- Tribute of the Ascended
					},
				}),
				q(60424, {	-- A Call to Ardenweald
					provider = { "n", 160037 },	-- Polemarch Adrestes
					coord = { 55.4, 42.3, ARCHONS_RISE },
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
				q(60434, {	-- A Call to Revendreth
					provider = { "n", 160037 },	-- Polemarch Adrestes
					coord = { 55.5, 42.1, ARCHONS_RISE },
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
				q(60430, {	-- A Call to Maldraxxus
					provider = { "n", 160037 },	-- Polemarch Adrestes
					coord = { 55.5, 42.2, ARCHONS_RISE },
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
				q(60391, {	-- Aiding Ardenweald
					provider = { "n", 160387 },	-- Hermestes
					coord = { 41.0, 41.2, ARCHONS_RISE },
					groups = {
						i(181475),	-- Bounty of the Grove Wardens
					},
				}),
				q(60392, {	-- Aiding Bastion
					provider = { "n", 160387 },	-- Hermestes
					coord = { 41.0, 41.1, ARCHONS_RISE },
					groups = {
						i(181372),	-- Tribute of the Ascended
					},
				}),
				q(60395, {	-- Aiding Maldraxxus
					provider = { "n", 160387 },	-- Hermestes
					coord = { 40.9, 41.0, ARCHONS_RISE },
					groups = {
						i(181732),	-- Tribute of the Ambitious
					},
				}),
				q(60400, {	-- Aiding Revendreth
					provider = { "n", 160387 },	-- Hermestes
					coord = { 40.9, 41.0, ARCHONS_RISE },
					groups = {
						i(181556),	-- Tribute of the Court
					},
				}),
				q(60465, {	-- Anima Appeal
					provider = { "n", 158773 },	-- Capheus
					coord = { 64.0, 20.0, BASTION },
					groups = {
						i(181372),	-- Tribute of the Ascended
					},
				}),
				q(60458, {	-- Anima Salvage
					provider = { "n", 160212 },	-- Soulguide Daelia
					coord = { 59.4, 34.7, SANCTUM_OF_BINDING },
					groups = {
						i(184561),	-- Anima Embers (QI!)
						i(181372),	-- Tribute of the Ascended
					},
				}),
				q(60439, {	-- Challenges in Ardenweald
					provider = { "n", 154627 },	-- Xandria
					coord = { 62.1, 37.6, ARCHONS_RISE },
					groups = {
						i(181476),	-- Tribute of the Wild Hunt
					},
				}),
				q(60442, {	-- Challenges in Bastion
					provider = { "n", 154627 },	-- Xandria
					coord = { 62.0, 37.4, ARCHONS_RISE },
					groups = {
						i(181741),	-- Tribute of the Paragon
					},
				}),
				q(60447, {	-- Challenges in Maldraxxus
					provider = { "n", 154627 },	-- Xandria
					coord = { 61.9, 37.4, ARCHONS_RISE },
					groups = {
						i(181733),	-- Tribute of the Duty-Bound
					},
				}),
				q(60450, {	-- Challenges in Revendreth
					provider = { "n", 154627 },	-- Xandria
					coord = { 62.0, 37.3, ARCHONS_RISE },
					groups = {
						i(181557),	-- Favor of the Court
					},
				}),
				q(60415, {	-- Rare Resources
					provider = { "n", 168519 },	-- Sika
					coord = { 33.6, 44.7, ARCHONS_RISE },
					groups = {
						objective(1, {	-- 0/3 Coin of Brokerage
							providers = {
								{ "i", 179327 },	-- Coin of Brokerage
								{ "o", 334343 },	-- Treasure of Wisdom
								{ "o", 334344 },	-- Treasure of Humility
								{ "o", 334345 },	-- Treasure of Courage
								{ "o", 334346 },	-- Treasure of Purity
							},
							coords = {
								{ 23.6, 25.4, BASTION },
								{ 24.7, 20.5, BASTION },
								{ 27.1, 19.4, BASTION },
								{ 26.8, 24.7, BASTION },
							},
						}),
						i(181372),	-- Tribute of the Ascended
					},
				}),
				q(60454, {	-- Storm the Maw
					provider = { "n", 160212 },	-- Soulguide Daelia
					coord = { 59.4, 34.4, SANCTUM_OF_BINDING },
					groups = {
						i(181741),	-- Tribute of the Paragon
					},
				}),
				q(60404, {	-- Training Our Forces
					provider = { "n", 168517 },	-- Kalisthene
					coord = { 37.3, 61.1, ARCHONS_RISE },
					groups = {
						i(181372),	-- Tribute of the Ascended
					},
				}),
				q(60403, {	-- Training in Ardenweald
					provider = { "n", 168517 },	-- Kalisthene
					coord = { 37.3, 61.0, ARCHONS_RISE },
					groups = {
						i(181475),	-- Bounty of the Grove Wardens
					},
				}),
				q(60407, {	-- Training in Maldraxxus
					provider = { "n", 168517 },	-- Kalisthene
					-- coord = { , BASTION },
					groups = {
						i(181372),	-- Tribute of the Ascended
					},
				}),
				q(60412, {	-- Training in Revendreth
					provider = { "n", 168517 },	-- Kalisthene
					coord = { 37.2, 61.0, ARCHONS_RISE },
					groups = {
						i(181556),	-- Tribute of the Court
					},
				}),
				q(60425, {	-- Troubles at Home
					provider = { "n", 160037 },	-- Polemarch Adrestes
					coord = { 55.3, 42.4, ARCHONS_RISE },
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
			})),
		},
	}),
}));
