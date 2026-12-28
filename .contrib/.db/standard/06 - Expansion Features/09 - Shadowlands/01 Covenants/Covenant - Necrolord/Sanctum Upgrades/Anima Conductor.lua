-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

local GRATEFUL_CURRENCY = currency(GRATEFUL);
local AMALGAMTED_FORWORNS_JOURNAL = i(184298);
local TEMPERED_BONEPLASTE_WAISTGUARD = i(184291);
local GIEGER = n(162741, {	-- Gieger <Experimental Construct>
	description = "A member of the |cFF40bf40Necrolord Covenant|r must channel anima to the House of Constructs to summon him.",
	questID = 58872,
	isDaily = true,
	coord = { 31.4, 35.4, MALDRAXXUS },
	cr = 162815,	-- Final Thread
	groups = {
		i(182080),	-- Predatory Plagueroc (MOUNT!)
		AMALGAMTED_FORWORNS_JOURNAL,
		i(183754),	-- Stitchflesh's Design Notes
	},
});
local SABRIEL = n(168147, {	-- Sabriel the Bonecleaver
	description = "Can be killed and looted by any Covenant, but a member of the |cFF40bf40Necrolord Covenant|r must channel anima to the Theater of Pain and pick up the daily quest |cFF349cffSpoiling For A Fight|r to add Sabriel to the arena's rotation.",
	isDaily = true,
	questID = 58784,
	coord = { 50.4, 48.2, MALDRAXXUS },
	crs = { 168148 },	-- Drolkrad
	groups = {
		i(181815),	-- Armored Bonehoof Tauralus (MOUNT!)
		TEMPERED_BONEPLASTE_WAISTGUARD,
	},
});

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.SL, bubbleDown({ customCollect = "SL_COV_NEC" }, {
	n(NECROLORD, {
		n(SANCTUM_UPGRADES, {
			icon = 3641396,
			groups = {
				n(ANIMA_CONDUCTOR, {
					icon = 3854015,
					groups = sharedData({ icon = 3854015 }, {
						n(REWARDS, {
							groups = {
								currency(GRATEFUL, {
									customCollect = IGNORED_VALUE,
									description = "Grateful Offerings can be collected once you have unlocked the Anima Conductor in for your covenant.\n Once unlocked, you can loot them from Covenant Callings (higher Conductor => more Offerings), Patterns Within Patterns Weekly Quest in Zereth Morthis and from special rares & treasures, based on the channeling of your Anima Conductor.",
								}),
							},
						}),
						n(TIER_ONE, {
							n(QUESTS, {
								q(63057, {	-- Restoring Power
									provider = { "n", 161909 },	-- Arkadia Moa
									coord = { 52.4, 38.4, SEAT_OF_THE_PRIMUS },
									groups = {
										objective(1, {	-- 0/1 Anima Conductor activated
											provider = { "o", 364979 },	-- Prime Scroll
											coord = { 50.7, 37.4, SEAT_OF_THE_PRIMUS },
										}),
									},
								}),
								q(60722, {	-- Tower Power
									sourceQuests = { 63057 },	-- Restoring Power
									provider = { "n", 167205 },	-- Yondare Hex
									coord = { 49.0, 36.0, SEAT_OF_THE_PRIMUS },
								}),
							}),
							n(RARES, {
								GIEGER,
							}),
							n(TREASURES, {
								o(355035, {	-- Chosen Runecoffer [Treasure: House of the Chosen]
									description = "Becomes accessible when selecting the Anima Conduit to 'The House of the Chosen'\nRequires clicking the 3 Runes in the area to unlock",
									questID = 61647,
									isDaily = true,
									coord = { 38.0, 65.6, MALDRAXXUS },
									groups = {
										o(1278968766, {	-- Rune	-- TODO: proper objectID?
											questID = 61648,
											isDaily = true,
										}),
										o(1278968767, {	-- Rune	-- TODO: proper objectID?
											questID = 61649,
											isDaily = true,
										}),
										o(1278968768, {	-- Rune	-- TODO: proper objectID?
											questID = 61650,
											isDaily = true,
										}),
										i(183622),	-- Grand Runespeaker's Staff
									},
								}),
							}),
						}),
						n(TIER_TWO, {
							n(QUESTS, sharedData({ isDaily = true }, {
								q(62563, {	-- Back Again!
									provider = { "n", 160523 },	-- Cyrin Smirk
									coord = { 51.4, 16.2, MALDRAXXUS },
									groups = {
										objective(1, {	-- 0/1 Gorgantus the Gutter slain
											provider = { "n", 171814 },	-- Gorgantus the Gutter
											coord = { 50.4, 15.8, MALDRAXXUS },
										}),
									},
								}),
								q(62403, {	-- Boared to Death
									provider = { "n", 167603 },	-- Fixer Bixie
									coord = { 49.0, 36.0, MALDRAXXUS },
									groups = {
										objective(1, {	-- 0/25 Bloody Tusks
											provider = { "i", 183620 },	-- Bloody Tusks
											crs = {
												158752,	-- Predatory Bloodtusk
												165473,	-- Bloodtusk Alpha
												168342,	-- Roaming Crackedskull
												174513,	-- Bumper
											},
										}),
									},
								}),
								q(62390, {	-- Body Count
									provider = { "n", 167603 },	-- Fixer Bixie
									coord = { 49.0, 36.0, MALDRAXXUS },
									groups = {
										objective(1, {	-- 0/30 Abomination Parts
											providers = {
												{ "i", 183600 },	-- Abomination Parts
												{ "o", 358343 },	-- Spare Part
												{ "o", 358342 },	-- Spare Part
												{ "o", 358341 },	-- Barrel of Parts
											},
											coords = {
												{ 25.6, 34.7, MALDRAXXUS },
												{ 25.7, 37.0, MALDRAXXUS },
												{ 27.2, 32.4, MALDRAXXUS },
												{ 27.4, 34.3, MALDRAXXUS },
												{ 31.6, 31.4, MALDRAXXUS },
												{ 32.7, 29.1, MALDRAXXUS },
												{ 33.9, 26.2, MALDRAXXUS },
												{ 34.7, 29.3, MALDRAXXUS },
												{ 35.2, 24.0, MALDRAXXUS },
												{ 49.4, 20.8, MALDRAXXUS },
											},
										}),
									},
								}),
								q(62364, {	-- Dire Learning
									provider = { "n", 167603 },	-- Fixer Bixie
									coord = { 49.0, 36.0, MALDRAXXUS },
									groups = {
										objective(1, {	-- 0/15 Tome of Rituals destroyed
											provider = { "n", 174098 },	-- Tome of Rituals
										}),
									},
								}),
								q(62363, {	-- Heavy Lifting
									provider = { "n", 167603 },	-- Fixer Bixie
									coord = { 49.0, 36.0, MALDRAXXUS },
									groups = {
										objective(1, {	-- 0/20 House of the Chosen warriors slain
											providers = {
												{ "n", 157654 },	-- Chosen Trainee
												{ "n", 164824 },	-- Chosen Protector
												{ "n", 166437 },	-- Nasho <Second of Vyraz>
												{ "n", 170901 },	-- Secutor Ancrest
												{ "n", 172397 },	-- Runebladed Reaper
												{ "n", 158794 },	-- Secutor Borges
												{ "n", 164834 },	-- Veteran Boneshield
												{ "n", 170562 },	-- Forgemaster Ingo
												{ "n", 170929 },	-- Chosen Vindicator
												{ "n", 173026 },	-- Chosen Infantry
												{ "n", 160264 },	-- Ossein Strongarm
												{ "n", 164885 },	-- Overseer Minaera
											},
										}),
									},
								}),
								q(58211, {	-- Pumped Up
									provider = { "n", 168675 },	-- Varzisk Lidless
									coord = { 51.2, 16.8, MALDRAXXUS },
									qi = 173881,	-- Sludge Pump (PQI!)
									groups = {
										objective(1, {	-- 0/15 Salvaged Gear
											provider = { "i", 173892 },	-- Salvaged Gear
										}),
									},
								}),
								q(58260, {	-- Queens and Future Kings
									provider = { "n", 167603 },	-- Fixer Bixie
									coord = { 49.0, 36.0, MALDRAXXUS },
									groups = {
										objective(2, {	-- 0/5 Marrowbore Queen slain
											provider = { "n", 159747 },	-- Marrowbore Queen
											coord = { 54.8, 19.4, MALDRAXXUS },
										}),
										objective(3, {	-- 0/10 Marrowbore Larva
											providers = {
												{ "i", 173942 },	-- Marrowbore Larva
												{ "o", 339500 },	-- Marrowbore Eggs
											},
											coord = { 51.4, 12.4, MALDRAXXUS },
											crs = {
												159708,	-- Marrowbore Feaster
												159714,	-- Marrowbore Creeper
												159747,	-- Marrowbore Queen
											},
										}),
									},
								}),
								q(57964, {	-- Revenge Is Easy
									provider = { "n", 160523 },	-- Cyrin Smirk
									coord = { 51.4, 16.2, MALDRAXXUS },
									groups = {
										objective(1, {	-- 0/15 Bonefused forces slain
											providers = {
												{ "n", 158905 },	-- Breaker Vopath
												{ "n", 160058 },	-- Carv Magrav
												{ "n", 160230 },	-- Taskmaster Joyless
												{ "n", 161121 },	-- Bonefused Pillager
												{ "n", 165604 },	-- Overseer Haskill <Salvage Supervisor>
												{ "n", 158971 },	-- Bonefused Rampager
												{ "n", 160059 },	-- Taskmaster Xox <Master Taskmaster>
												{ "n", 160750 },	-- Loose Stitch <Salvage Master>
												{ "n", 164764 },	-- Bonefused Pillager
												{ "n", 173996 },	-- Bonefused Rampager
												{ "n", 158977 },	-- Bonefused Pillager
												{ "n", 160204 },	-- Taskmaster Bloata
											},
										}),
									},
								}),
								q(60482, {	-- See With My Eyes
									provider = { "n", 168675 },	-- Varzisk Lidless
									coord = { 51.2, 16.8, MALDRAXXUS },
									qi = 178993,	-- Sightless Vision (PQI!)
									groups = {
										objective(1, {	-- 0/10 Hidden Weapons
											provider = { "i", 178992 },	-- Hidden Weapons
										}),
									},
								}),
								q(60505, {	-- Spider's Lair
									provider = { "n", 168675 },	-- Varzisk Lidless
									coord = { 51.2, 16.8, MALDRAXXUS },
									groups = {
										objective(1, {	-- 0/8 Razorweb Weaver slain
											providers = {
												{ "n", 168644 },	-- Razorweb Weaver
												{ "n", 168712 },	-- Razorweb Lurker
												{ "n", 168737 },	-- Razorweb Matriarch
												{ "n", 168723 },	-- Manipulator Zalisar
											},
											coords = {
												{ 54.0, 12.2, MALDRAXXUS },
												{ 54.0, 12.6, MALDRAXXUS },
											},
										}),
									},
								}),
								q(62362, {	-- Volatile Reactions
									provider = { "n", 167603 },	-- Fixer Bixie
									coord = { 49.0, 36.0, MALDRAXXUS },
									groups = {
										objective(1, {	-- 0/15 Animated Catalyst
											provider = { "i", 183436 },	-- Animated Catalyst
										}),
									},
								}),
							})),
							n(WORLD_QUESTS, sharedData({ isWorldQuest = true }, {
								q(61699, {	-- Not Much to Goo On
									coord = { 66.0, 66.0, MALDRAXXUS },
									groups = {
										objective(1, {	-- 0/100% House of Plagues reclaimed
											providers = {
												{ "n", 166335 },	-- Slime Giant
												{ "n", 166358 },	-- Green Slime
											},
											coords = {
												{ 65.2, 66.4, MALDRAXXUS },
												{ 62.8, 68.2, MALDRAXXUS },
											},
										}),
										i(177844),	-- Plague Sample (QI!)
									},
								}),
								q(61841, {	-- Not Much to Goo On
									coord = { 66.0, 66.0, MALDRAXXUS },
									groups = {
										objective(1, {	-- 0/10 Green Slime slain
											provider = { "n", 166358 },	-- Green Slime
											coord = { 62.8, 68.2, MALDRAXXUS },
										}),
										objective(2, {	-- 0/1 Compressed Plague slain
											provider = { "n", 157509 },	-- Compressed Plague
											coord = { 71.2, 70.2, MALDRAXXUS },
										}),
									},
								}),
							})),
						}),
						n(TIER_THREE, {
							n(RARES, {
								q(58454, {	-- Spoiling For A Fight
									provider = { "n", 159830 },	-- Au'narim
									coord = { 53.6, 47.6, MALDRAXXUS },
									isDaily = true,
									groups = {
										objective(1, {	-- 0/1 Sabriel the Bonecleaver slain
											provider = { "n", 168147 },	-- Sabriel the Bonecleaver
											coord = { 50.4, 48.0, MALDRAXXUS },
										}),
									},
								}),
								SABRIEL,
							}),
						}),
					}),
				}),
			},
		}),
	}),
})));

for _,t in ipairs({GIEGER,SABRIEL,GRATEFUL_CURRENCY,AMALGAMTED_FORWORNS_JOURNAL,TEMPERED_BONEPLASTE_WAISTGUARD}) do
	t.customCollect = nil;
end

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.SL, {
	n(NECROLORD,  bubbleDown({ customCollect = "SL_COV_NEC" }, {
		n(SANCTUM_UPGRADES, {
			n(ANIMA_CONDUCTOR, {
				q(61187),	-- Rank 3 Buff - Skeleton Command
				q(61185),	-- Rank 3 Buff - Arctic Flesh
				q(61186),	-- Rank 3 Buff - Primed Maldracite
				q(61588),	-- House of the Chosen
				q(60781),	-- House of Constructs
				q(60774),	-- Theater of Pain
				q(60780),	-- House of Eyes
				q(60782),	-- House of Rituals
				q(60773),	-- House of Plagues
			}),
		}),
	})),
}));
