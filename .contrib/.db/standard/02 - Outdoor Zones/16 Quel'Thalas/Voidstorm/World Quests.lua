---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local THIS_ACHIEVEMENT_HAS_A_LOT_OF_BUGS_KEEP_DESCRIPTION = createLocalizationString({
	readable = "This achievement has a lot of bugs. Keep reporting to blizzard if you dont get it.",
	constant = "THIS_ACHIEVEMENT_HAS_A_LOT_OF_BUGS_KEEP_DESCRIPTION",
	export = true,
	text = {
		en = "This achievement has a lot of bugs. Keep reporting to blizzard if you dont get it.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这个成就有很多漏洞。如果没有获得，请继续向暴雪反馈。",
		-- TODO: tw = "",
	},
});

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.VOIDSTORM, {
	n(WORLD_QUESTS, {
	--	sourceQuests = {
	--	},
		groups = bubbleDownFiltered({
			isWorldQuest = true,
		},FILTERFUNC_questID,{
			pvp(q(92576, {	-- Undercover Hunt
				coord = { 56.0, 1.0, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
			})),
			pvp(q(89267, {	-- Mysterious Entity
				coord = { 34.5, 51.9, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
			})),
			pvp(q(89347, {	-- Overcoming the Unknown: Devouring Elite
				coord = { 55.5, 32.4, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
				groups = {
					--TODO: when I fly into area pop q(94005),	-- Stellar Stash
				},
			})),
			pvp(q(88679, {	-- Encountering the Unexpected
				-- coord = { 45.7, 36.6, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
			})),
			pvp(q(89377, {	-- Undercover Hunt
				coord = { 45.7, 36.6, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
			})),
			q(92566, {	-- Armies of Darkness [A]
				coord = { 76.0, 75.3, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Complacent Voidwalker trained
						provider = { "n", 252328 },	-- Complacent Voidwalker
					}),
				},
			}),
			q(92571, {	-- Armies of Darkness [H]
				coord = { 23.4, 54.3, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Complacent Voidwalker trained
						provider = { "n", 252350 },	-- Complacent Voidwalker
					}),
				},
			}),
			q(92731, {	-- Artificing Aggression
				coord = { 51.6, 70.2, MAP.MIDNIGHT.VOIDSTORM },
			}),
			q(94425, {	-- Bleed the Spire
				coord = { 48.8, 59.8, MAP.MIDNIGHT.VOIDSTORM },
				groups = {
					objective(3, {	-- 0/8 Summoning Pylons shattered
						provider = { "o", 618960 },	-- Summoning Pylon
						coord = { 49.3, 59.1, MAP.MIDNIGHT.VOIDSTORM },
					}),
				},
			}),
			q(93577, {	-- Captured Instinct
				coord = { 36.5, 49.1, MAP.MIDNIGHT.VOIDSTORM },
				groups = {
					objective(1, {	-- 0/1 Ride the Cataloger's Disc
						provider = { "n", 255543 },	-- Cataloger's Disc
					}),
				},
			}),
			q(93573, {	-- Deciphering Darkness
				coord = { 41.8, 75.3, MAP.MIDNIGHT.VOIDSTORM },
			}),
			q(93904, {	-- Defying Gravity
				coord = { 48.0, 78.4, MAP.MIDNIGHT.VOIDSTORM },
				groups = {
					objective(1, {	-- 0/100% Void Power Collected
						providers = {
							{ "n", 247110 },	-- Void Tear
							{ "n", 246687 },	-- Shadow Essence
							{ "n", 247094 },	-- Shadow Essence
						},
					}),
					objective(2, {	-- 0/1 Activate the Gravity Anomaly to travel up
						provider = { "n", 245756 },	-- Gravity Anomaly
					}),
				},
			}),
			q(93571, {	-- Dispersing Shadows
				coord = { 31.0, 53.41, MAP.MIDNIGHT.VOIDSTORM },
				groups = {
					objective(1, {	-- 0/1 Scytheryp the Slicer slain
						provider = { "n", 243142 },	-- Scytheryp the Slicer
						coord = { 27.8, 53.4, MAP.MIDNIGHT.VOIDSTORM },
					}),
					objective(2, {	-- 0/1 Vathen the Rebel slain
						provider = { "n", 243141 },	-- Vathen the Rebel
						coord = { 26.2, 53.2, MAP.MIDNIGHT.VOIDSTORM },
					}),
					objective(3, {	-- 0/1 Voidgrasper slain
						provider = { "n", 243140 },	-- Voidgrasper
						coord = { 28.2, 50.4, MAP.MIDNIGHT.VOIDSTORM },
					}),
				},
			}),
			q(93507, {	-- Disrupting the Void
				coord = { 38.8, 45.1, MAP.MIDNIGHT.VOIDSTORM },
				groups = {
					objective(1, {	-- 0/100% Shadowguard operation disrupted
						providers = {
							{ "n", 244606 },	-- Shadowguard Technician
							{ "n", 244610 },	-- Shadowguard Infuser
							{ "n", 244608 },	-- Shadowguard Engineer
							{ "n", 245467 },	-- Shadowguard Adept
							{ "n", 244621 },	-- Shadowguard Automaton
							{ "n", 245461 },	-- Shadowguard Voidweaver
							{ "n", 245614 },	-- Arcane Elemental
							{ "o", 543725 },	-- Volatile Energy Reservoir
							{ "o", 543716 },	-- Fragile Energy Piping
							{ "o", 543427 },	-- Fragile Energy Piping
							{ "o", 548730 },	-- Fragile Energy Piping
							{ "o", 543422 },	-- Fragile Energy Piping
						},
					}),
				},
			}),
			q(91419, {	-- Elemental Dominance
				-- coord = { 36.1, 60.3, MAP.MIDNIGHT.VOIDSTORM },
			}),
			q(87759, {	-- Encapsulated Void
				-- coord = { 36.1, 60.3, MAP.MIDNIGHT.VOIDSTORM },
			}),
			q(92546, {	-- Encroaching Predators
				coord = { 36.1, 60.3, MAP.MIDNIGHT.VOIDSTORM },
				groups = {
					objective(1, {	-- 0/8 Encroaching Shredclaw slain
						providers = {
							{ "n", 252107 },	-- Encroaching Shredclaw
							{ "n", 252108 },	-- Encroaching Packleader
						},
						coords = {
							{ 35.0, 58.2, MAP.MIDNIGHT.VOIDSTORM },
							{ 34.8, 58.2, MAP.MIDNIGHT.VOIDSTORM },
						},
					}),
				},
			}),
			q(88992, {	-- Envisioned Mastery
				objective(1, {	-- 0/100% Kill Shadowguards or Kill Players
					providers = {
						{ "n", 240645 },	-- Abhorrent Shadowguard
						{ "n", 240647 },	-- Malignant Shadowguard
					},
				}),
				-- coord = { 36.1, 60.3, MAP.MIDNIGHT.VOIDSTORM },
			}),
			q(93397, {	-- Gnawing Hunger
				coord = { 57.7, 72.7, MAP.MIDNIGHT.VOIDSTORM },
				groups = {
					objective(2, {	-- 0/5 Slavering Ultradon slain
						provider = { "n", 235498 },	-- Slavering Ultradon
						coord = { 59.6, 79.0, MAP.MIDNIGHT.VOIDSTORM },
					}),
					objective(3, {	-- 0/1 Rotten Carrion
						providers = {
							{ "i", 258146 },	-- Rotten Carrion
							{ "o", 612079 },	-- Foul Carcass
							{ "o", 612081 },	-- Foul Carcass
						},
					}),
				},
			}),
			q(93905, {	-- Ongoing Stoppage
				coord = { 37.4, 75.1, MAP.MIDNIGHT.VOIDSTORM },
				groups = {
					objective(1, {	-- 0/100% Manaforge Disrupted
						providers = {
							{ "o", 509568 },	-- Unstable Collector
							{ "n", 236857 },	-- Manaforge Siphoner
							{ "n", 238581 },	-- Recommissioned Mech
							{ "n", 236860 },	-- Devouring Enforcer
							{ "n", 237886 },	-- Manaforge Warder
							{ "n", 236859 },	-- Manaforge Netherdrifter
							{ "n", 238588 },	-- Manaforge Engineer
							{ "n", 242995 },	-- Forlorn Inventor <Automaton Refiner>
							{ "n", 239613 },	-- Conscripted Engineer
							{ "o", 527969 },	-- Vulnerable Piping
							{ "o", 528315 },	-- Vulnerable Piping
							{ "o", 528316 },	-- Vulnerable Piping
						},
					}),
				},
			}),
			q(93517, {	-- Otherworldly Intelligence
				coord = { 47.3, 70.3, MAP.MIDNIGHT.VOIDSTORM },
				groups = {
					objective(1, {	-- 0/10 Shadowguard Intelligence
						provider = { "i", 259029 },	-- Shadowguard Intelligence
						crs = {
							239422,	-- Overcroft Militant
							239438,	-- Overcroft Skypiercer
							239439,	-- Overcroft Automaton
							239440,	-- Overcroft Ascendant
							239441,	-- Overcroft Technician
							244634,	-- Overcroft Engineer
							244635,	-- Overcroft Adept
							244836,	-- Overcroft Inquisitor
						},
					}),
					i(259029, {	-- Shadowguard Intelligence (QI!)
						sourceID = 301830,
						collectible = false,
					}),
				},
			}),
			q(93579, {	-- Path of Purgation
				coord = { 30.8, 47.3, MAP.MIDNIGHT.VOIDSTORM },
				groups = {
					objective(1, {	-- 0/100% Slay enemies to gather Void Essence
						provider = { "n", 255672 },	-- Fallow Altar <Requires 10 Void Essence>
					}),
				},
			}),
			q(93244, {	-- Special Assignment: Agents of the Shield
				coord = { 40.9, 86.3, MAP.MIDNIGHT.VOIDSTORM },
				groups = {
					objective(1, {	-- 0/1 Overflow Diverter
						provider = { "i", 263510 },	-- Overflow Diverter
						crs = {
							236924,	-- Stasis Channeler
							239611,	-- Assimilated Netherdrifter
							239613,	-- Conscripted Engineer
							242995,	-- Forlorn Inventor <Automaton Refiner>
						},
					}),
					objective(2, {	-- 0/1 Amalgam's power rerouted
						provider = { "n", 256951 },	-- Arcane Amalgam
						coord = { 38.4, 84.6, MAP.MIDNIGHT.VOIDSTORM },
					}),
					objective(3, {	-- 0/1 Unbound's power rerouted
						provider = { "n", 256950 },	-- Energized Unbound
						coord = { 38.0, 85.8, MAP.MIDNIGHT.VOIDSTORM },
					}),
					objective(4, {	-- 0/1 Dweller's power rerouted
						provider = { "n", 256949 },	-- Arcane Dweller
						coord = { 38.8, 86.6, MAP.MIDNIGHT.VOIDSTORM },
					}),
					objective(5, {	-- 0/1 Surge's power rerouted
						provider = { "n", 256945 },	-- Energy Surge
						coord = { 39.4, 85.4, MAP.MIDNIGHT.VOIDSTORM },
					}),
				},
			}),
			q(93438, {	-- Special Assignment: Precision Excision
				coord = { 35.8, 70.4, MAP.MIDNIGHT.VOIDSTORM },
				groups = {
					ach(62105, {	-- Lysikas Would Be Proud
						description = THIS_ACHIEVEMENT_HAS_A_LOT_OF_BUGS_KEEP_DESCRIPTION,
					}),
				},
			}),
			q(92746, {	-- The Twist of the Stormfields
				coord = { 40.3, 59.4, MAP.MIDNIGHT.VOIDSTORM },
			}),
			q(93524, {	-- Trench Run
				coord = { 51.2, 67.2, MAP.MIDNIGHT.VOIDSTORM },
				groups = {
					objective(1, {	-- 0/20 Knock down Voracious Harrower
						provider = { "n", 255212 },	-- Voracious Harrower
						coord = { 50.2, 66.2, MAP.MIDNIGHT.VOIDSTORM },
					}),
				},
			}),
			q(92549, {	-- Void From Above
				coord = { 64.6, 62.2, MAP.MIDNIGHT.VOIDSTORM },
				groups = {
					objective(1, {	-- 0/20 Void Anomalies Dispersed
						provider = { "n", 252160 },	-- Void Target
					}),
				},
			}),
			q(93578, {	-- Where Shadows Gather
				coord = { 44.0, 75.0, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
				groups = {
					objective(1, {	-- 0/100% Disrupt the battlefield combatants
						providers = {
							{ "o", 616568 },	-- Gut-Piercing Spear
							{ "o", 616570 },	-- Head-Hewing Sword
							{ "o", 616575 },	-- Void Gate
						},
					}),
				},
			}),
		}),
	}),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.MID, {
	m(MAP.MIDNIGHT.QUELTHALAS, {
		m(MAP.MIDNIGHT.VOIDSTORM, {
			n(QUESTS, {
				hqt(94795),	-- Special Assignment: Agents of the Shield was unlocked
				hqt(94743),	-- Special Assignment: Precision Excision was unlocked
			}),
		}),
	}),
}));
