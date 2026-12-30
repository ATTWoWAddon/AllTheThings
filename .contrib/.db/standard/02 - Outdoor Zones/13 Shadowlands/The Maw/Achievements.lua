---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local MOST_OF_THE_MAW_LORE_ITEMS_CAN_BE_DESCRIPTION = createLocalizationString({
	readable = "Most of the Maw Lore items can be found by killing Assassins, rares, or normal mobs. Th...",
	constant = "MOST_OF_THE_MAW_LORE_ITEMS_CAN_BE_DESCRIPTION",
	export = true,
	text = {
		en = "Most of the Maw Lore items can be found by killing Assassins, rares, or normal mobs. The remaining ones drop from specific mobs, rares, or treasures that can be found throughout the Maw.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "大多数噬渊传说物品可以通过击杀刺客、稀有怪物或普通怪物获得。其余的则从噬渊各处特定的怪物、稀有怪物或宝藏中掉落。",
		-- TODO: tw = "",
	},
});
local IF_YOU_HAVE_COMPLETED_FOCUSING_THE_EYE_YOU_DESCRIPTION = createLocalizationString({
	readable = "If you have completed Focusing the Eye, you can still obtain this achievement by killin...",
	constant = "IF_YOU_HAVE_COMPLETED_FOCUSING_THE_EYE_YOU_DESCRIPTION",
	export = true,
	text = {
		en = "If you have completed |cFFFFD700Focusing the Eye|r, you can still obtain this achievement by killing |cFF883325Mawsworn Blackguard|r in The Maw.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果你已完成|cFFFFD700聚焦之眼|r，仍然可以通过击杀噬渊中的|cFF883325渊誓黑卫|r来获得此成就。",
		-- TODO: tw = "",
	},
});

maproot(SHADOWLANDS, THE_MAW, {
	timeline = { ADDED_9_0_2_LAUNCH },
	groups = {
		n(ACHIEVEMENTS, {
			ach(14744, {	-- Better to Be Lucky Than Dead
				crit(49841, {	-- Adjutant Dekaris
					_npcs = { 157964 },
				}),
				crit(49842, {	-- Apholeias, Herald of Loss
					_npcs = { 170301 },
				}),
				crit(49843, {	-- Borr-Geth
					_npcs = { 157833 },
				}),
				crit(49844, {	-- Conjured Death
					_npcs = { 171317 },
				}),
				crit(49845, {	-- Darithis the Bleak
					_npcs = { 160770 },
				}),
				crit(49846, {	-- Darklord Taraxis
					_npcs = { 158025 },
				}),
				crit(49847, {	-- Dolos
					_npcs = { 170711 },
				}),
				crit(49848, {	-- Eketra
					_npcs = { 170774 },
				}),
				crit(49849, {	-- Ekphoras, Herald of Grief
					_npcs = { 169827 },
				}),
				crit(49850, {	-- Eternas the Tormentor
					_npcs = { 154330 },
				}),
				crit(49851, {	-- Exos, Herald of Domination
					_npcs = { 170303 },
				}),
				crit(49852, {	-- Morguliax
					_npcs = { 162849 },
				}),
				crit(49853, {	-- Nascent Devourer
					_npcs = { 158278 },
				}),
				crit(49854, {	-- Obolos
					_npcs = { 164064 },
				}),
				crit(49855, {	-- Orophea
					_npcs = { 172577 },
				}),
				crit(49856, {	-- Shadeweaver Zeris
					_npcs = { 170634 },
				}),
				crit(49857, {	-- Soulforger Rhovus
					_npcs = { 166398 },
				}),
				crit(49858, {	-- Talaporas, Herald of Pain
					_npcs = { 170302 },
				}),
				crit(49859, {	-- Thanassos
					_npcs = { 170731 },
				}),
				crit(49860, {	-- Yero the Skittish
					_npcs = { 172862 },
				}),
				crit(50621, {	-- Ikras the Devourer
					_npcs = { 175012 },
				}),
			}),
			ach(14743, {	-- Deadly Serious
				crit(49841, {	-- Adjutant Dekaris
					_npcs = { 157964 },
				}),
				crit(49842, {	-- Apholeias, Herald of Loss
					_npcs = { 170301 },
				}),
				crit(49843, {	-- Borr-Geth
					_npcs = { 157833 },
				}),
				crit(49844, {	-- Conjured Death
					_npcs = { 171317 },
				}),
				crit(49845, {	-- Darithis the Bleak
					_npcs = { 160770 },
				}),
				crit(49846, {	-- Darklord Taraxis
					_npcs = { 158025 },
				}),
				crit(49847, {	-- Dolos
					_npcs = { 170711 },
				}),
				crit(49848, {	-- Eketra
					_npcs = { 170774 },
				}),
				crit(49849, {	-- Ekphoras, Herald of Grief
					_npcs = { 169827 },
				}),
				crit(49850, {	-- Eternas the Tormentor
					_npcs = { 154330 },
				}),
				crit(49851, {	-- Exos, Herald of Domination
					_npcs = { 170303 },
				}),
				crit(49852, {	-- Morguliax
					_npcs = { 162849 },
				}),
				crit(49853, {	-- Nascent Devourer
					_npcs = { 158278 },
				}),
				crit(49854, {	-- Obolos
					_npcs = { 164064 },
				}),
				crit(49855, {	-- Orophea
					_npcs = { 172577 },
				}),
				crit(49856, {	-- Shadeweaver Zeris
					_npcs = { 170634 },
				}),
				crit(49857, {	-- Soulforger Rhovus
					_npcs = { 166398 },
				}),
				crit(49858, {	-- Talaporas, Herald of Pain
					_npcs = { 170302 },
				}),
				crit(49859, {	-- Thanassos
					_npcs = { 170731 },
				}),
				crit(49860, {	-- Yero the Skittish
					_npcs = { 172862 },
				}),
				crit(50621, {	-- Ikras the Devourer
					_npcs = { 175012 },
				}),
			}),
			ach(14761, {	-- Deciphering Death's Intentions
				description = MOST_OF_THE_MAW_LORE_ITEMS_CAN_BE_DESCRIPTION,
				groups = {
					crit(49894, {	-- Constellan Writ
						_quests = { 63132 },
					}),
					crit(49895, {	-- Shifting Cryptogram
						_quests = { 63133 },
					}),
					crit(49896, {	-- Mawsworn Patrol Map
						_quests = { 63134 },
					}),
					crit(49897, {	-- Coldheart Flight Routes
						_quests = { 63135 },
					}),
					crit(49898, {	-- Chaotic Runes
						_quests = { 63136 },
					}),
					crit(49899, {	-- Puzzling Cryptogram
						_quests = { 63137 },
					}),
					crit(49900, {	-- Worn Obleron Etching
						_quests = { 63140 },
					}),
					crit(49901, {	-- Soulforge Blueprints
						_quests = { 63142 },
					}),
					crit(49902, {	-- Shadebound Testimonial
						_quests = { 63145 },
					}),
					crit(49903, {	-- Venthyr Concordat
						_quests = { 63152 },
					}),
					crit(49904, {	-- Discarded Torments
						_quests = { 63153 },
					}),
					crit(49908, {	-- Box of Torments
						_quests = { 63157 },
					}),
					crit(49910, {	-- Words of the Warden
						_quests = { 63159 },
					}),
					crit(49911, {	-- Korrath's Grimoire: Gyadrek
						_quests = { 63162 },
					}),
					crit(49912, {	-- Korrath's Grimoire: Belidir
						_quests = { 63161 },
					}),
					crit(49913, {	-- Korrath's Grimoire: Aleketh
						_quests = { 63160 },
					}),
					crit(49914, {	-- Tormentor's Notes
						_quests = { 63163 },
					}),
					crit(49905, {	-- Shadehound Armor Plating
						_quests = { 63154 },
					}),
					crit(49906, {	-- Indecipherable Map
						_quests = { 63155 },
					}),
					crit(49907, {	-- Mawsworn Shackles
						_quests = { 63156 },
					}),
					crit(49909, {	-- Wailing Coin
						_quests = { 63158 },
					}),
					crit(49915, {	-- Mawsworn Orders
						_quests = { 63164 },
					}),
				},
			}),
			ach(14663),	-- Explore The Maw
			ach(14895, {	-- 'Ghast Five (automated)
				crit(51251, {		-- Vessel of Unfortunate Spirits
					provider = { "i", 184620 },
				}),
				crit(51253, {		-- Extradimensional Pockets
					provider = { "i", 184615 },
				}),
				crit(51255, {		-- Encased Riftwalker Essence
					provider = { "i", 184613 },
				}),
				crit(51254, {		-- Animated Levitating Chain
					provider = { "i", 184653 },
				}),
				crit(51258, {		-- Animaflow Stabilizer
					provider = { "i", 180949 },
				}),
				crit(51256, {		-- Soul-Stabilizing Salve
					provider = { "i", 184588 },
				}),
				crit(51252, {		-- Ritual Prism of Fortune
					provider = { "i", 184621 },
				}),
				crit(51248, {		-- Bangle of Seniority
					provider = { "i", 184617 },
				}),
				crit(51257, {		-- Talisman of Destined Defiance
					provider = { "i", 184605 },
				}),
				crit(51249, {	-- Rank Insignia: Acquisitionist
					provider = { "i", 184618 },
				}),
				crit(51464, {	-- Possibility Matrix
					provider = { "i", 180952,  },
				}),
				crit(51250, {	-- Loupe of Unusual Charm
					provider = { "i", 184619 },
				}),
				crit(51573, {	-- Broker Traversal Enhancer
					provider = { "i", 184901 },
				}),
			}),
			ach(14745, {	-- Grand Theft Shadehound
				crs = {
					173139,	-- Bridled Shadehound (random spawn)
					173149,	-- Bridled Shadehound (after killing NPC riding it)
					176390,	-- Bridled Shadehound (random spawn?  found one up around 44, 45. you just click to ride and it doesn't have a cast bar to hop on)
				},
			}),
			ach(14659, {	-- Handling His Henchmen
				crit(49475, {	-- Drifting Sorrow
					_npcs = { 158314 },
				}),
				crit(49476, {	-- Dartanos <Flayer of Souls>
					_npcs = { 162452 },
				}),
				crit(49479, {	-- Razkazzar <Lord of Axes>
					_npcs = { 162829 },
				}),
				crit(49480, {	-- Orrholyn <Lord of Bloodletting>
					_npcs = { 162845 },
				}),
				crit(49481, {	-- Huwerath
					_npcs = { 162965 },
				}),
				crit(49482, {	-- Soulsmith Yol-Mattar
					_npcs = { 165047 },
				}),
				crit(49483, {	-- Warren Mongrel [This NPC has no info or comment on wowhead nor ATT... >.<]
					-- _npcs = { 165973 },	-- NPC doesn't exist
					timeline = { CREATED_9_0_1 },
				}),
				crit(49484, {	-- Cyrixia <The Willbreaker>
					_npcs = { 168693 },
				}),
				crit(49485, {	-- Agonix
					_npcs = { 169102 },
				}),
				crit(49486, {	-- Krala <Death's Wings>
					_npcs = { 170692 },
				}),
				crit(49487, {	-- Akros <Death's Hammer>
					_npcs = { 170787 },
				}),
				crit(49488, {	-- Malevolent Stygia
					_npcs = { 171316 },
				}),
				crit(49489, {	-- Sanngror the Torturer
					_npcs = { 172521 },
				}),
				crit(49490, {	-- Houndmaster Vasanok
					_npcs = { 172523 },
				}),
				crit(49491, {	-- Skittering Broodmother
					_npcs = { 172524 },
				}),
				crit(49492, {	-- Valis the Cruel
					_npcs = { 173086 },
				}),
				crit(50408, {	-- Odalrik
					_npcs = { 172207 },
				}),
				crit(50409, {	-- Stygian Incinerator
					_npcs = { 156203 },
				}),
				crit(50410, {	-- Dath Rezara <Lord of Blades>
					_npcs = { 162844 },
				}),
				crit(51058, {	-- Ratgusher <10,000 Mawrats in a Suit of Armor>
					_npcs = { 175821 },
				}),
			}),
			ach(14738, {	-- Hunting Party
				crit(49251, {	-- Complete Hunt: Shadehounds
					_quests = { 63180 },
				}),
				crit(49238, {	-- Complete Hunt: Soul Eaters
					_quests = { 63199 },
				}),
				crit(49248, {	-- Complete Hunt: Death Elemental
					_quests = { 63198 },
				}),
				crit(51060, {	-- Complete Hunt: Winged Soul Eaters
					_quests = { 63194 },
				}),
			}),
			ach(14660, {	-- It's About Sending a Message
				crit(49475, {	-- Drifting Sorrow
					_npcs = { 158314 },
				}),
				crit(49476, {	-- Dartanos <Flayer of Souls>
					_npcs = { 162452 },
				}),
				crit(49479, {	-- Razkazzar <Lord of Axes>
					_npcs = { 162829 },
				}),
				crit(49480, {	-- Orrholyn <Lord of Bloodletting>
					_npcs = { 162845 },
				}),
				crit(49481, {	-- Huwerath
					_npcs = { 162965 },
				}),
				crit(49482, {	-- Soulsmith Yol-Mattar
					_npcs = { 165047 },
				}),
				crit(49484, {	-- Cyrixia <The Willbreaker>
					_npcs = { 168693 },
				}),
				crit(49485, {	-- Agonix
					_npcs = { 169102 },
				}),
				crit(49486, {	-- Krala <Death's Wings>
					_npcs = { 170692 },
				}),
				crit(49487, {	-- Akros <Death's Hammer>
					_npcs = { 170787 },
				}),
				crit(49488, {	-- Malevolent Stygia
					_npcs = { 171316 },
				}),
				crit(49489, {	-- Sanngror the Torturer
					_npcs = { 172521 },
				}),
				crit(49490, {	-- Houndmaster Vasanok
					_npcs = { 172523 },
				}),
				crit(49491, {	-- Skittering Broodmother
					_npcs = { 172524 },
				}),
				crit(49492, {	-- Valis the Cruel
					_npcs = { 173086 },
				}),
				crit(50408, {	-- Odalrik
					_npcs = { 172207 },
				}),
				crit(50409, {	-- Stygian Incinerator
					_npcs = { 156203 },
				}),
				crit(50410, {	-- Dath Rezara <Lord of Blades>
					_npcs = { 162844 },
				}),
				crit(51058, {	-- Ratgusher <10,000 Mawrats in a Suit of Armor>
					_npcs = { 175821 },
				}),
			}),
			ach(14658, {	-- Soulkeeper's Burden
				crs = {
					174129,	-- Agonized Soul
					175897,	-- Aimless Soul
					174182,	-- Caged Soul
					175938,	-- Drained Soul
					178270,	-- Helya's Grasp (for Imprisoned Soul)
					176149,	-- Imprisoned Soul
					175910,	-- Scavenged Soul
					176313,	-- Scavenged Soul
					176145,	-- Stone Prison (for Imprisoned Souls)
					176175,	-- Tormented Soul
					174158,	-- Wailing Soul
					175804,	-- Wounded Soul
				},
			}),
			achpart(14894, 14895),	-- To 'Ghast, Two Curios (2 of these criteria)
			achWithRep(14656, FACTION_VENARI),	-- Trading Partners
			ach(15648, sharedDataSelf({ timeline = { ADDED_9_2_5 } }, {	-- Walking in Maw-mphis
				-- Meta Achievement
				sym = {{"meta_achievement",
					14895,	-- 'Ghast Five
					14744,	-- Better to Be Lucky Than Dead
					14660,	-- It's About Sending a Message
					14738,	-- Hunting Party
					14658,	-- Soulkeeper's Burden
					14663,	-- Explore The Maw
					14656,	-- Trading Partners
				}},
				groups = {
					title(462),	-- <Name>, Maw Walker
				},
			})),
			ach(14742, {	-- Who Sent You?
				description = IF_YOU_HAVE_COMPLETED_FOCUSING_THE_EYE_YOU_DESCRIPTION,
				crs = {
					161856,	-- Assassin <Mawsworn Blackguard>
					161846,	-- Assassin <Mawsworn Inquisitor>
					161854,	-- Assassin <Mawsworn Reaver>
					161849,	-- Assassin <Mawsworn Stalker>
					183173,	-- Mawsworn Blackguard
				},
			}),
		}),
	},
});
