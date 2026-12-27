-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

THE_FOUR_HORSEMEN = createHeader({
	readable = "The Four Horsemen",
	icon = 132264,
	text = {
		en = "The Four Horsemen",
		de = "Die Vier Reiter",
		es = "Los Cuatro Jinetes",
		mx = "Los Cuatro Jinetes",
		fr = "Les quatre cavaliers",
		it = "I Cavalieri dell'Apocalisse",
		ko = "4인 기사단",
		pt = "Os Quatro Cavaleiros",
		ru = "Четыре Всадника",
		cn = "天启四骑士",
		tw = "四騎士",
	},
});

ExportDB.OnUpdateDB.OMARIONS_HANDBOOK = [[~function(t)
	t.visible = true;
	t.collectible = nil;
	if _.MODE_DEBUG_OR_ACCOUNT or _.IsQuestFlaggedCompleted(9233) or C_QuestLog.IsOnQuest(9233) then
		return false;
	else
		for spellID,skills in pairs(_.CurrentCharacter.ActiveSkills) do
			if (spellID == 2018 or spellID == 2108 or spellID == 3908) and skills[1] > 270 then
				t.collectible = false;
				t.visible = false;
				return true;
			end
		end
	end
end]];

root(ROOTS.Instances, expansion(EXPANSION.CLASSIC,
-- #if BEFORE WRATH
applyclassicphase(PHASE_SIX,
-- #endif
{
	inst(754, {	-- Naxxramas
		gameMapID = 533,	-- Naxxramas (original raid)
		_drop = { "journalInstanceID" },	-- The Naxxramas journal entry belongs to the Wrath raid.
		-- #if BEFORE MOP
		lore = "An ancient Nerubian ziggurat, Naxxramas was torn free from the ground by agents of the Lich King to serve as Kel'Thuzad's base of operations as he spreads the plague throughout Lordaeron.\n\nDue to Kel'Thuzad fighting a war against the Scarlet Crusade, the Argent Dawn, the Forsaken and the humans of the Alliance, as well as constant incursions of adventurers from every race and nation into the Scourge-controlled Plaguelands on a daily basis, his forces have been severely taxed to maintain the security of his necropolis. But now that the gates of Naxxramas are open, Kel'Thuzad's new forces are rapidly sweeping away all opposition to the Scourge.",
		-- #endif
		-- #if BEFORE WRATH
		zoneTextAreaID = 3456,	-- Naxxramas
		attunement = {
			{ "q", 9121 },	-- The Dread Citadel - Naxxramas [Honored]
			{ "q", 9122 },	-- The Dread Citadel - Naxxramas [Revered]
			{ "q", 9123 },	-- The Dread Citadel - Naxxramas [Exalted]
		},
		-- #endif
		mapID = NAXXRAMAS,
		timeline = { ADDED_1_11_0, REMOVED_3_0_2 },
		maps = { NAXXRAMAS_LEVEL2, NAXXRAMAS_LEVEL3, NAXXRAMAS_LEVEL4, NAXXRAMAS_LEVEL5, NAXXRAMAS_LEVEL6 },
		-- #if AFTER CATA
		sharedLockout = 1,
		-- #endif
		isRaid = true,
		-- #if BEFORE WRATH
		lvl = 60,
		-- #endif
		groups = {
			-- #if AFTER WRATH
			applyclassicphase(PHASE_SIX, d(9, {	-- 40 Player (Legacy)
				sourceQuest = 9121,	-- The Dread Citadel - Naxxramas [Honored]
				-- #if AFTER LEGION
				ignoreBonus = true,
				-- #endif
				lvl = 60,
				groups = {
			-- #endif
					header(HEADERS.Item, 22631, {	-- Atiesh, Greatstaff of the Guardian (Priest)
						-- #if BEFORE WRATH
						lore = "Atiesh is one of the most coveted legendaries in the game. In addition to being Best-In-Slot for some specs, it also provides a Unique Party-Wide Buff:\n\nWarlock: 33 Spell Power and Healing\nMage: 2% Crit\nPriest: 62 Healing\nDruid: 11 Mp5",
						-- #endif
						classes = { PRIEST, MAGE, WARLOCK, DRUID },
						maps = { CAVERNS_OF_TIME },
						isRaid = true,
						groups = {
							ach(425, {	-- Atiesh, Greatstaff of the Guardian
								providers = {
									{ "i", 22631 },	-- Atiesh, Greatstaff of the Guardian (Priest)
									{ "i", 22589 },	-- Atiesh, Greatstaff of the Guardian (Mage)
									{ "i", 22630 },	-- Atiesh, Greatstaff of the Guardian (Warlock)
									{ "i", 22632 },	-- Atiesh, Greatstaff of the Guardian (Druid)
								},
								classes = { PRIEST, MAGE, WARLOCK, DRUID },
							}),
							q(9251, {	-- Atiesh, the Befouled Greatstaff
								sourceQuest = 9250,	-- Frame of Atiesh
								qg = 15192,	-- Anachronos
								maps = { TEMPLE_OF_AHNQIRAJ },
								classes = { PRIEST, MAGE, WARLOCK, DRUID },
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Staff Head of Atiesh
										provider = { "i", 22733 },	-- Staff Head of Atiesh
									}),
									objective(2, {	-- 0/1 Base of Atiesh
										provider = { "i", 22734 },	-- Base of Atiesh
									}),
								},
							}),
							q(9257, {	-- Atiesh, Greatstaff of the Guardian [Priest]
								sourceQuest = 9251,	-- Atiesh, the Befouled Greatstaff
								qg = 15192,	-- Anachronos
								maps = { STRATHOLME },
								classes = { PRIEST },
								groups = {
									objective(1, {	-- 0/1 Atiesh Cleansed
										provider = { "i", 22737 },	-- Atiesh, Greatstaff of the Guardian
									}),
									i(22631),	-- Atiesh, Greatstaff of the Guardian (Priest)
								},
							}),
							q(9270, {	-- Atiesh, Greatstaff of the Guardian [Mage]
								sourceQuest = 9251,	-- Atiesh, the Befouled Greatstaff
								qg = 15192,	-- Anachronos
								maps = { STRATHOLME },
								classes = { MAGE },
								groups = {
									objective(1, {	-- 0/1 Atiesh Cleansed
										provider = { "i", 22737 },	-- Atiesh, Greatstaff of the Guardian
									}),
									i(22589),	-- Atiesh, Greatstaff of the Guardian (Mage)
								},
							}),
							q(9271, {	-- Atiesh, Greatstaff of the Guardian [Warlock]
								sourceQuest = 9251,	-- Atiesh, the Befouled Greatstaff
								qg = 15192,	-- Anachronos
								maps = { STRATHOLME },
								classes = { WARLOCK },
								groups = {
									objective(1, {	-- 0/1 Atiesh Cleansed
										provider = { "i", 22737 },	-- Atiesh, Greatstaff of the Guardian
									}),
									i(22630),	-- Atiesh, Greatstaff of the Guardian (Warlock)
								},
							}),
							q(9269, {	-- Atiesh, Greatstaff of the Guardian [Druid]
								sourceQuest = 9251,	-- Atiesh, the Befouled Greatstaff
								qg = 15192,	-- Anachronos
								maps = { STRATHOLME },
								classes = { DRUID },
								groups = {
									objective(1, {	-- 0/1 Atiesh Cleansed
										provider = { "i", 22737 },	-- Atiesh, Greatstaff of the Guardian
									}),
									i(22632),	-- Atiesh, Greatstaff of the Guardian (Druid)
								},
							}),
							q(9250, {	-- Frame of Atiesh
								description = "Collect 40 of the Splinters to craft the Frame of Atiesh. This starts the quest chain for Atiesh. You will need to coordinate with your guild to get priority on Splinters.",
								qs = 22727,	-- Frame of Atiesh (QS!)
								cost = { { "i", 22726, 40 } },	-- Splinter of Atiesh
								classes = { PRIEST, MAGE, WARLOCK, DRUID },
								lvl = 60,
							}),
						},
					}),

					-- #if ANYCLASSIC
					n(ACHIEVEMENTS, {
						applyclassicphase(SOM_PHASE_ONE, ach(15637, {	-- The Immortal (Season of Mastery)
							timeline = { ADDED_1_14_3, REMOVED_1_15_0 },	-- Was only available in Season of Mastery
						})),
						applyclassicphase(SOM_PHASE_ONE, i(191481, {	-- Tabard of Mastery
							description = "This was obtained from killing Kel'Thuzad in Naxxramas40 on 'Season of Mastery' realms, while entire raid having the buff Undying Vanquisher that meant no one died before killing Kel'Thuzad in that raid lockout, (you could obtain Rune of Teleportation: Frostwyrm's Lair to bypass most of the raid making it so you only had to kill Sapphiron and Kel'Thuzad to obtain this as well)\n\nSince 'Season of Mastery' servers are no longer available, this tabard is now unobtainable in classic, maybe it comes back in 'Season of Discovery?' who knows.",
							timeline = { ADDED_1_14_3, REMOVED_1_15_0 },	-- Not be available in SOD.
						})),
					}),
					-- #endif
					n(QUESTS, {
						cl(WARRIOR, {
							q(9037, {	-- Dreadnaught Helmet
								sourceQuest = 9033,	-- Echoes of War
								qg = 16112,	-- Korfax, Champion of the Light <Brotherhood of the Light>
								coord = { 81.8, 58.1, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Helmet
										cost = {{ "i", 22353, 1 }},	-- Desecrated Helmet
									}),
									objective(2, {	-- 0/15 Wartorn Plate Scrap
										cost = {{ "i", 22375, 15 }},	-- 15x Wartorn Plate Scrap
									}),
									objective(3, {	-- 0/5 Arcanite Bar
										cost = {{ "i", 12360, 5 }},	-- 5x Arcanite Bar
									}),
									objective(4, {	-- 0/1 Nexus Crystal
										cost = {{ "i", 20725, 1 }},	-- Nexus Crystal
									}),
									i(22418),	-- Dreadnaught Helmet
								},
							}),
							q(9038, {	-- Dreadnaught Pauldrons
								sourceQuest = 9033,	-- Echoes of War
								qg = 16112,	-- Korfax, Champion of the Light <Brotherhood of the Light>
								coord = { 81.8, 58.1, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Pauldrons
										cost = {{ "i", 22354, 1 }},	-- Desecrated Pauldrons
									}),
									objective(2, {	-- 0/12 Wartorn Plate Scrap
										cost = {{ "i", 22375, 12 }},	-- 12x Wartorn Plate Scrap
									}),
									objective(3, {	-- 0/2 Arcanite Bar
										cost = {{ "i", 12360, 2 }},	-- 2x Arcanite Bar
									}),
									objective(4, {	-- 0/3 Cured Rugged Hide
										cost = {{ "i", 15407, 3 }},	-- 3x Cured Rugged Hide
									}),
									i(22419),	-- Dreadnaught Pauldrons
								},
							}),
							q(9034, {	-- Dreadnaught Breastplate
								sourceQuest = 9033,	-- Echoes of War
								qg = 16112,	-- Korfax, Champion of the Light <Brotherhood of the Light>
								coord = { 81.8, 58.1, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Breastplate
										cost = {{ "i", 22349, 1 }},	-- Desecrated Breastplate
									}),
									objective(2, {	-- 0/25 Wartorn Plate Scrap
										cost = {{ "i", 22375, 25 }},	-- 25x Wartorn Plate Scrap
									}),
									objective(3, {	-- 0/4 Arcanite Bar
										cost = {{ "i", 12360, 4 }},	-- 4x Arcanite Bar
									}),
									objective(4, {	-- 0/2 Nexus Crystal
										cost = {{ "i", 20725, 2 }},	-- 2x Nexus Crystal
									}),
									i(22416),	-- Dreadnaught Breastplate
								},
							}),
							q(9042, {	-- Dreadnaught Bracers
								sourceQuest = 9033,	-- Echoes of War
								qg = 16112,	-- Korfax, Champion of the Light <Brotherhood of the Light>
								coord = { 81.8, 58.1, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Bracers
										cost = {{ "i", 22355, 1 }},	-- Desecrated Bracers
									}),
									objective(2, {	-- 0/6 Wartorn Plate Scrap
										cost = {{ "i", 22375, 6 }},	-- 6x Wartorn Plate Scrap
									}),
									objective(3, {	-- 0/1 Arcanite Bar
										cost = {{ "i", 12360, 1 }},	-- Arcanite Bar
									}),
									objective(4, {	-- 0/1 Nexus Crystal
										cost = {{ "i", 20725, 1 }},	-- Nexus Crystal
									}),
									i(22423),	-- Dreadnaught Bracers
								},
							}),
							q(9040, {	-- Dreadnaught Gauntlets
								sourceQuest = 9033,	-- Echoes of War
								qg = 16112,	-- Korfax, Champion of the Light <Brotherhood of the Light>
								coord = { 81.8, 58.1, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Gauntlets
										cost = {{ "i", 22357, 1 }},	-- Desecrated Gauntlets
									}),
									objective(2, {	-- 0/8 Wartorn Plate Scrap
										cost = {{ "i", 22375, 8 }},	-- 8x Wartorn Plate Scrap
									}),
									objective(3, {	-- 0/1 Arcanite Bar
										cost = {{ "i", 12360, 1 }},	-- Arcanite Bar
									}),
									objective(4, {	-- 0/5 Cured Rugged Hide
										cost = {{ "i", 15407, 5 }},	-- 5x Cured Rugged Hide
									}),
									i(22421),	-- Dreadnaught Gauntlets
								},
							}),
							q(9041, {	-- Dreadnaught Waistguard
								sourceQuest = 9033,	-- Echoes of War
								qg = 16112,	-- Korfax, Champion of the Light <Brotherhood of the Light>
								coord = { 81.8, 58.1, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Waistguard
										cost = {{ "i", 22356, 1 }},	-- Desecrated Waistguard
									}),
									objective(2, {	-- 0/8 Wartorn Plate Scrap
										cost = {{ "i", 22375, 8 }},	-- 8x Wartorn Plate Scrap
									}),
									objective(3, {	-- 0/1 Arcanite Bar
										cost = {{ "i", 12360, 1 }},	-- Arcanite Bar
									}),
									objective(4, {	-- 0/5 Cured Rugged Hide
										cost = {{ "i", 15407, 5 }},	-- 5x Cured Rugged Hide
									}),
									i(22422),	-- Dreadnaught Waistguard
								},
							}),
							q(9036, {	-- Dreadnaught Legplates
								sourceQuest = 9033,	-- Echoes of War
								qg = 16112,	-- Korfax, Champion of the Light <Brotherhood of the Light>
								coord = { 81.8, 58.1, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Legplates
										cost = {{ "i", 22352, 1 }},	-- Desecrated Legplates
									}),
									objective(2, {	-- 0/20 Wartorn Plate Scrap
										cost = {{ "i", 22375, 20 }},	-- 20x Wartorn Plate Scrap
									}),
									objective(3, {	-- 0/4 Arcanite Bar
										cost = {{ "i", 12360, 4 }},	-- 4x Arcanite Bar
									}),
									objective(4, {	-- 0/3 Cured Rugged Hide
										cost = {{ "i", 15407, 3 }},	-- 3x Cured Rugged Hide
									}),
									i(22417),	-- Dreadnaught Legplates
								},
							}),
							q(9039, {	-- Dreadnaught Sabatons
								sourceQuest = 9033,	-- Echoes of War
								qg = 16112,	-- Korfax, Champion of the Light <Brotherhood of the Light>
								coord = { 81.8, 58.1, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Sabatons
										cost = {{ "i", 22358, 1 }},	-- Desecrated Sabatons
									}),
									objective(2, {	-- 0/12 Wartorn Plate Scrap
										cost = {{ "i", 22375, 12 }},	-- 12x Wartorn Plate Scrap
									}),
									objective(3, {	-- 0/2 Arcanite Bar
										cost = {{ "i", 12360, 2 }},	-- 2x Arcanite Bar
									}),
									objective(4, {	-- 0/3 Cured Rugged Hide
										cost = {{ "i", 15407, 3 }},	-- 3x Cured Rugged Hide
									}),
									i(22420),	-- Dreadnaught Sabatons
								},
							}),
						}),
						cl(PALADIN, {
							q(9045, {	-- Redemption Headpiece
								sourceQuest = 9033,	-- Echoes of War
								qg = 16115,	-- Commander Eligor Dawnbringer <Brotherhood of the Light>
								coord = { 81.5, 58.2, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Headpiece
										cost = {{ "i", 22360, 1 }},	-- Desecrated Headpiece
									}),
									objective(2, {	-- 0/15 Wartorn Plate Scrap
										cost = {{ "i", 22375, 15 }},	-- 15x Wartorn Plate Scrap
									}),
									objective(3, {	-- 0/5 Arcanite Bar
										cost = {{ "i", 12360, 5 }},	-- 5x Arcanite Bar
									}),
									objective(4, {	-- 0/2 Cured Rugged Hide
										cost = {{ "i", 15407, 2 }},	-- 2x Cured Rugged Hide
									}),
									i(22428),	-- Redemption Headpiece
								},
							}),
							q(9046, {	-- Redemption Spaulders
								sourceQuest = 9033,	-- Echoes of War
								qg = 16115,	-- Commander Eligor Dawnbringer <Brotherhood of the Light>
								coord = { 81.5, 58.2, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Spaulders
										cost = {{ "i", 22361, 1 }},	-- Desecrated Spaulders
									}),
									objective(2, {	-- 0/12 Wartorn Plate Scrap
										cost = {{ "i", 22375, 12 }},	-- 12x Wartorn Plate Scrap
									}),
									objective(3, {	-- 0/2 Arcanite Bar
										cost = {{ "i", 12360, 2 }},	-- 2x Arcanite Bar
									}),
									objective(4, {	-- 0/2 Nexus Crystal
										cost = {{ "i", 20725, 2 }},	-- 2x Nexus Crystal
									}),
									i(22429),	-- Redemption Spaulders
								},
							}),
							q(9043, {	-- Redemption Tunic
								sourceQuest = 9033,	-- Echoes of War
								qg = 16115,	-- Commander Eligor Dawnbringer <Brotherhood of the Light>
								coord = { 81.5, 58.2, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Tunic
										cost = {{ "i", 22350, 1 }},	-- Desecrated Tunic
									}),
									objective(2, {	-- 0/25 Wartorn Plate Scrap
										cost = {{ "i", 22375, 25 }},	-- 25x Wartorn Plate Scrap
									}),
									objective(3, {	-- 0/4 Arcanite Bar
										cost = {{ "i", 12360, 4 }},	-- 4x Arcanite Bar
									}),
									objective(4, {	-- 0/3 Cured Rugged Hide
										cost = {{ "i", 15407, 3 }},	-- 3x Cured Rugged Hide
									}),
									i(22425),	-- Redemption Tunic
								},
							}),
							q(9050, {	-- Redemption Wristguards
								sourceQuest = 9033,	-- Echoes of War
								qg = 16115,	-- Commander Eligor Dawnbringer <Brotherhood of the Light>
								coord = { 81.5, 58.2, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Wristguards
										cost = {{ "i", 22362, 1 }},	-- Desecrated Wristguards
									}),
									objective(2, {	-- 0/6 Wartorn Plate Scrap
										cost = {{ "i", 22375, 6 }},	-- 6x Wartorn Plate Scrap
									}),
									objective(3, {	-- 0/1 Arcanite Bar
										cost = {{ "i", 12360, 1 }},	-- Arcanite Bar
									}),
									objective(4, {	-- 0/2 Cured Rugged Hide
										cost = {{ "i", 15407, 2 }},	-- 2x Cured Rugged Hide
									}),
									i(22424),	-- Redemption Wristguards
								},
							}),
							q(9048, {	-- Redemption Handguards
								sourceQuest = 9033,	-- Echoes of War
								qg = 16115,	-- Commander Eligor Dawnbringer <Brotherhood of the Light>
								coord = { 81.5, 58.2, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Handguards
										cost = {{ "i", 22364, 1 }},	-- Desecrated Handguards
									}),
									objective(2, {	-- 0/8 Wartorn Plate Scrap
										cost = {{ "i", 22375, 8 }},	-- 8x Wartorn Plate Scrap
									}),
									objective(3, {	-- 0/1 Arcanite Bar
										cost = {{ "i", 12360, 1 }},	-- Arcanite Bar
									}),
									objective(4, {	-- 0/5 Cured Rugged Hide
										cost = {{ "i", 15407, 5 }},	-- 5x Cured Rugged Hide
									}),
									i(22426),	-- Redemption Handguards
								},
							}),
							q(9049, {	-- Redemption Girdle
								sourceQuest = 9033,	-- Echoes of War
								qg = 16115,	-- Commander Eligor Dawnbringer <Brotherhood of the Light>
								coord = { 81.5, 58.2, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Girdle
										cost = {{ "i", 22363, 1 }},	-- Desecrated Girdle
									}),
									objective(2, {	-- 0/8 Wartorn Plate Scrap
										cost = {{ "i", 22375, 8 }},	-- 8x Wartorn Plate Scrap
									}),
									objective(3, {	-- 0/1 Arcanite Bar
										cost = {{ "i", 12360, 1 }},	-- Arcanite Bar
									}),
									objective(4, {	-- 0/3 Nexus Crystal
										cost = {{ "i", 20725, 3 }},	-- 3x Nexus Crystal
									}),
									i(22431),	-- Redemption Girdle
								},
							}),
							q(9044, {	-- Redemption Legguards
								sourceQuest = 9033,	-- Echoes of War
								qg = 16115,	-- Commander Eligor Dawnbringer <Brotherhood of the Light>
								coord = { 81.5, 58.2, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Legguards
										cost = {{ "i", 22359, 1 }},	-- Desecrated Legguards
									}),
									objective(2, {	-- 0/20 Wartorn Plate Scrap
										cost = {{ "i", 22375, 20 }},	-- 20x Wartorn Plate Scrap
									}),
									objective(3, {	-- 0/4 Arcanite Bar
										cost = {{ "i", 12360, 4 }},	-- 4x Arcanite Bar
									}),
									objective(4, {	-- 0/2 Nexus Crystal
										cost = {{ "i", 20725, 2 }},	-- 2x Nexus Crystal
									}),
									i(22427),	-- Redemption Legguards
								},
							}),
							q(9047, {	-- Redemption Boots
								sourceQuest = 9033,	-- Echoes of War
								qg = 16115,	-- Commander Eligor Dawnbringer <Brotherhood of the Light>
								coord = { 81.5, 58.2, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Boots
										cost = {{ "i", 22365, 1 }},	-- Desecrated Boots
									}),
									objective(2, {	-- 0/12 Wartorn Plate Scrap
										cost = {{ "i", 22375, 12 }},	-- 12x Wartorn Plate Scrap
									}),
									objective(3, {	-- 0/2 Arcanite Bar
										cost = {{ "i", 12360, 2 }},	-- 2x Arcanite Bar
									}),
									objective(4, {	-- 0/3 Cured Rugged Hide
										cost = {{ "i", 15407, 3 }},	-- 3x Cured Rugged Hide
									}),
									i(22430),	-- Redemption Boots
								},
							}),
						}),
						cl(HUNTER, {
							q(9056, {	-- Cryptstalker Headpiece
								sourceQuest = 9033,	-- Echoes of War
								qg = 16132,	-- Huntsman Leopold <The Scarlet Crusade>
								coord = { 82.5, 58.6, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Headpiece
										cost = {{ "i", 22360, 1 }},	-- Desecrated Headpiece
									}),
									objective(2, {	-- 0/15 Wartorn Chain Scrap
										cost = {{ "i", 22374, 15 }},	-- 15x Wartorn Chain Scrap
									}),
									objective(3, {	-- 0/4 Arcanite Bar
										cost = {{ "i", 12360, 4 }},	-- 4x Arcanite Bar
									}),
									objective(4, {	-- 0/2 Nexus Crystal
										cost = {{ "i", 20725, 2 }},	-- 2x Nexus Crystal
									}),
									i(22438),	-- Cryptstalker Headpiece
								},
							}),
							q(9057, {	-- Cryptstalker Spaulders
								sourceQuest = 9033,	-- Echoes of War
								qg = 16132,	-- Huntsman Leopold <The Scarlet Crusade>
								coord = { 82.5, 58.6, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Spaulders
										cost = {{ "i", 22361, 1 }},	-- Desecrated Spaulders
									}),
									objective(2, {	-- 0/12 Wartorn Chain Scrap
										cost = {{ "i", 22374, 12 }},	-- 12x Wartorn Chain Scrap
									}),
									objective(3, {	-- 0/2 Arcanite Bar
										cost = {{ "i", 12360, 2 }},	-- 2x Arcanite Bar
									}),
									objective(4, {	-- 0/3 Cured Rugged Hide
										cost = {{ "i", 15407, 3 }},	-- 3x Cured Rugged Hide
									}),
									i(22439),	-- Cryptstalker Spaulders
								},
							}),
							q(9054, {	-- Cryptstalker Tunic
								sourceQuest = 9033,	-- Echoes of War
								qg = 16132,	-- Huntsman Leopold <The Scarlet Crusade>
								coord = { 82.5, 58.6, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Tunic
										cost = {{ "i", 22350, 1 }},	-- Desecrated Tunic
									}),
									objective(2, {	-- 0/25 Wartorn Chain Scrap
										cost = {{ "i", 22374, 25 }},	-- 25x Wartorn Chain Scrap
									}),
									objective(3, {	-- 0/4 Arcanite Bar
										cost = {{ "i", 12360, 4 }},	-- 4x Arcanite Bar
									}),
									objective(4, {	-- 0/3 Cured Rugged Hide
										cost = {{ "i", 15407, 3 }},	-- 3x Cured Rugged Hide
									}),
									i(22436),	-- Cryptstalker Tunic
								},
							}),
							q(9061, {	-- Cryptstalker Wristguards
								sourceQuest = 9033,	-- Echoes of War
								qg = 16132,	-- Huntsman Leopold <The Scarlet Crusade>
								coord = { 82.5, 58.6, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Wristguards
										cost = {{ "i", 22362, 1 }},	-- Desecrated Wristguards
									}),
									objective(2, {	-- 0/6 Wartorn Chain Scrap
										cost = {{ "i", 22374, 6 }},	-- 6x Wartorn Chain Scrap
									}),
									objective(3, {	-- 0/1 Arcanite Bar
										cost = {{ "i", 12360, 1 }},	-- Arcanite Bar
									}),
									objective(4, {	-- 0/2 Cured Rugged Hide
										cost = {{ "i", 15407, 2 }},	-- 2x Cured Rugged Hide
									}),
									i(22443),	-- Cryptstalker Wristguards
								},
							}),
							q(9059, {	-- Cryptstalker Handguards
								sourceQuest = 9033,	-- Echoes of War
								qg = 16132,	-- Huntsman Leopold <The Scarlet Crusade>
								coord = { 82.5, 58.6, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Handguards
										cost = {{ "i", 22364, 1 }},	-- Desecrated Handguards
									}),
									objective(2, {	-- 0/8 Wartorn Chain Scrap
										cost = {{ "i", 22374, 8 }},	-- 8x Wartorn Chain Scrap
									}),
									objective(3, {	-- 0/1 Arcanite Bar
										cost = {{ "i", 12360, 1 }},	-- Arcanite Bar
									}),
									objective(4, {	-- 0/5 Cured Rugged Hide
										cost = {{ "i", 15407, 5 }},	-- 5x Cured Rugged Hide
									}),
									i(22441),	-- Cryptstalker Handguards
								},
							}),
							q(9060, {	-- Cryptstalker Girdle
								sourceQuest = 9033,	-- Echoes of War
								qg = 16132,	-- Huntsman Leopold <The Scarlet Crusade>
								coord = { 82.5, 58.6, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Girdle
										cost = {{ "i", 22363, 1 }},	-- Desecrated Girdle
									}),
									objective(2, {	-- 0/8 Wartorn Chain Scrap
										cost = {{ "i", 22374, 8 }},	-- 8x Wartorn Chain Scrap
									}),
									objective(3, {	-- 0/1 Arcanite Bar
										cost = {{ "i", 12360, 1 }},	-- Arcanite Bar
									}),
									objective(4, {	-- 0/3 Nexus Crystal
										cost = {{ "i", 20725, 3 }},	-- 3x Nexus Crystal
									}),
									i(22442),	-- Cryptstalker Girdle
								},
							}),
							q(9055, {	-- Cryptstalker Legguards
								sourceQuest = 9033,	-- Echoes of War
								qg = 16132,	-- Huntsman Leopold <The Scarlet Crusade>
								coord = { 82.5, 58.6, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Legguards
										cost = {{ "i", 22359, 1 }},	-- Desecrated Legguards
									}),
									objective(2, {	-- 0/20 Wartorn Chain Scrap
										cost = {{ "i", 22374, 20 }},	-- 20x Wartorn Chain Scrap
									}),
									objective(3, {	-- 0/3 Arcanite Bar
										cost = {{ "i", 12360, 3 }},	-- 3x Arcanite Bar
									}),
									objective(4, {	-- 0/5 Cured Rugged Hide
										cost = {{ "i", 15407, 5 }},	-- 5x Cured Rugged Hide
									}),
									i(22437),	-- Cryptstalker Legguards
								},
							}),
							q(9058, {	-- Cryptstalker Boots
								sourceQuest = 9033,	-- Echoes of War
								qg = 16132,	-- Huntsman Leopold <The Scarlet Crusade>
								coord = { 82.5, 58.6, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Boots
										cost = {{ "i", 22365, 1 }},	-- Desecrated Boots
									}),
									objective(2, {	-- 0/12 Wartorn Chain Scrap
										cost = {{ "i", 22374, 12 }},	-- 12x Wartorn Chain Scrap
									}),
									objective(3, {	-- 0/1 Arcanite Bar
										cost = {{ "i", 12360, 1 }},	-- Arcanite Bar
									}),
									objective(4, {	-- 0/3 Nexus Crystal
										cost = {{ "i", 20725, 3 }},	-- 3x Nexus Crystal
									}),
									i(22440),	-- Cryptstalker Boots
								},
							}),
						}),
						cl(ROGUE, {
							q(9079,	{	-- Bonescythe Helmet
								sourceQuest = 9033,	-- Echoes of War
								qg = 16131,	-- Rohan the Assassin <The Scarlet Crusade>
								coord = { 81.4, 58.5, EASTERN_PLAGUELANDS },
								cost = {
									{ "g", 750000 },	-- 75g
								},
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Helmet
										cost = {{ "i", 22353, 1 }},	-- Desecrated Helmet
									}),
									objective(2, {	-- 0/15 Wartorn Leather Scrap
										cost = {{ "i", 22373, 15 }},	-- 15x Wartorn Leather Scrap
									}),
									objective(3, {	-- 0/8 Cured Rugged Hide
										cost = {{ "i", 15407, 8 }},	-- 8x Cured Rugged Hide
									}),
									objective(4, {	-- 0/1 Nexus Crystal
										cost = {{ "i", 20725, 1 }},	-- Nexus Crystal
									}),
									i(22478),	-- Bonescythe Helmet
								},
							}),
							q(9080,	{	-- Bonescythe Pauldrons
								sourceQuest = 9033,	-- Echoes of War
								qg = 16131,	-- Rohan the Assassin <The Scarlet Crusade>
								coord = { 81.4, 58.5, EASTERN_PLAGUELANDS },
								cost = {
									{ "g", 500000 },	-- 50g
								},
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Pauldrons
										cost = {{ "i", 22354, 1 }},	-- Desecrated Pauldrons
									}),
									objective(2, {	-- 0/12 Wartorn Leather Scrap
										cost = {{ "i", 22373, 12 }},	-- 12x Wartorn Leather Scrap
									}),
									objective(3, {	-- 0/5 Cured Rugged Hide
										cost = {{ "i", 15407, 5 }},	-- 5x Cured Rugged Hide
									}),
									objective(4, {	-- 0/1 Nexus Crystal
										cost = {{ "i", 20725, 1 }},	-- Nexus Crystal
									}),
									i(22479),	-- Bonescythe Pauldrons
								},
							}),
							q(9077,	{	-- Bonescythe Breastplate
								sourceQuest = 9033,	-- Echoes of War
								qg = 16131,	-- Rohan the Assassin <The Scarlet Crusade>
								coord = { 81.4, 58.5, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Breastplate
										cost = {{ "i", 22349, 1 }},	-- Desecrated Breastplate
									}),
									objective(2, {	-- 0/25 Wartorn Leather Scrap
										cost = {{ "i", 22373, 25 }},	-- 25x Wartorn Leather Scrap
									}),
									objective(3, {	-- 0/2 Arcanite Bar
										cost = {{ "i", 12360, 2 }},	-- 2x Arcanite Bar
									}),
									objective(4, {	-- 0/6 Cured Rugged Hide
										cost = {{ "i", 15407, 6 }},	-- 6x Cured Rugged Hide
									}),
									i(22476),	-- Bonescythe Breastplate
								},
							}),
							q(9084,	{	-- Bonescythe Bracers
								sourceQuest = 9033,	-- Echoes of War
								qg = 16131,	-- Rohan the Assassin <The Scarlet Crusade>
								coord = { 81.4, 58.5, EASTERN_PLAGUELANDS },
								cost = {
									{ "g", 100000 },	-- 10g
								},
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Bracers
										cost = {{ "i", 22355, 1 }},	-- Desecrated Bracers
									}),
									objective(2, {	-- 0/6 Wartorn Leather Scrap
										cost = {{ "i", 22373, 6 }},	-- 6x Wartorn Leather Scrap
									}),
									objective(3, {	-- 0/1 Arcanite Bar
										cost = {{ "i", 12360, 1 }},	-- Arcanite Bar
									}),
									objective(4, {	-- 0/2 Cured Rugged Hide
										cost = {{ "i", 15407, 2 }},	-- 2x Cured Rugged Hide
									}),
									i(22483),	-- Bonescythe Bracers
								},
							}),
							q(9082,	{	-- Bonescythe Gauntlets
								sourceQuest = 9033,	-- Echoes of War
								qg = 16131,	-- Rohan the Assassin <The Scarlet Crusade>
								coord = { 81.4, 58.5, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Gauntlets
										cost = {{ "i", 22357, 1 }},	-- Desecrated Gauntlets
									}),
									objective(2, {	-- 0/8 Wartorn Leather Scrap
										cost = {{ "i", 22373, 8 }},	-- 8x Wartorn Leather Scrap
									}),
									objective(3, {	-- 0/1 Arcanite Bar
										cost = {{ "i", 12360, 1 }},	-- Arcanite Bar
									}),
									objective(4, {	-- 0/5 Cured Rugged Hide
										cost = {{ "i", 15407, 5 }},	-- 5x Cured Rugged Hide
									}),
									i(22481),	-- Bonescythe Gauntlets
								},
							}),
							q(9083,	{	-- Bonescythe Waistguard
								sourceQuest = 9033,	-- Echoes of War
								qg = 16131,	-- Rohan the Assassin <The Scarlet Crusade>
								coord = { 81.4, 58.5, EASTERN_PLAGUELANDS },
								cost = {
									{ "g", 150000 },	-- 15g
								},
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Waistguard
										cost = {{ "i", 22356, 1 }},	-- Desecrated Waistguard
									}),
									objective(2, {	-- 0/8 Wartorn Leather Scrap
										cost = {{ "i", 22373, 8 }},	-- 8x Wartorn Leather Scrap
									}),
									objective(3, {	-- 0/5 Cured Rugged Hide
										cost = {{ "i", 15407, 5 }},	-- 5x Cured Rugged Hide
									}),
									objective(4, {	-- 0/1 Nexus Crystal
										cost = {{ "i", 20725, 1 }},	-- Nexus Crystal
									}),
									i(22482),	-- Bonescythe Waistguard
								},
							}),
							q(9078,	{	-- Bonescythe Legplates
								sourceQuest = 9033,	-- Echoes of War
								qg = 16131,	-- Rohan the Assassin <The Scarlet Crusade>
								coord = { 81.4, 58.5, EASTERN_PLAGUELANDS },
								cost = {
									{ "g", 1000000 },	-- 100g
								},
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Legplates
										cost = {{ "i", 22352, 1 }},	-- Desecrated Legplates
									}),
									objective(2, {	-- 0/20 Wartorn Leather Scrap
										cost = {{ "i", 22373, 20 }},	-- 20x Wartorn Leather Scrap
									}),
									objective(3, {	-- 0/1 Arcanite Bar
										cost = {{ "i", 12360, 1 }},	-- Arcanite Bar
									}),
									objective(4, {	-- 0/8 Cured Rugged Hide
										cost = {{ "i", 15407, 8 }},	-- 8x Cured Rugged Hide
									}),
									i(22477),	-- Bonescythe Legplates
								},
							}),
							q(9081,	{	-- Bonescythe Sabatons
								sourceQuest = 9033,	-- Echoes of War
								qg = 16131,	-- Rohan the Assassin <The Scarlet Crusade>
								coord = { 81.4, 58.5, EASTERN_PLAGUELANDS },
								cost = {
									{ "g", 250000 },	-- 25g
								},
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Sabatons
										cost = {{ "i", 22358, 1 }},	-- Desecrated Sabatons
									}),
									objective(2, {	-- 0/12 Wartorn Leather Scrap
										cost = {{ "i", 22373, 12 }},	-- 12x Wartorn Leather Scrap
									}),
									objective(3, {	-- 0/3 Cured Rugged Hide
										cost = {{ "i", 15407, 3 }},	-- 3x Cured Rugged Hide
									}),
									objective(4, {	-- 0/2 Nexus Crystal
										cost = {{ "i", 20725, 2 }},	-- 2x Nexus Crystal
									}),
									i(22480),	-- Bonescythe Sabatons
								},
							}),
						}),
						cl(PRIEST, {
							q(9113, {	-- Circlet of Faith
								sourceQuest = 9033,	-- Echoes of War
								qg = 16113,	-- Father Inigo Montoy <Brotherhood of the Light>
								coord = { 81.5, 58.2, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Circlet
										cost = {{ "i", 22367, 1 }},	-- Desecrated Circlet
									}),
									objective(2, {	-- 0/15 Wartorn Cloth Scrap
										cost = {{ "i", 22376, 15 }},	-- 15x Wartorn Cloth Scrap
									}),
									objective(3, {	-- 0/3 Mooncloth
										cost = {{ "i", 14342, 3 }},	-- 3x Mooncloth
									}),
									objective(4, {	-- 0/3 Nexus Crystal
										cost = {{ "i", 20725, 3 }},	-- 3x Nexus Crystal
									}),
									i(22514),	-- Circlet of Faith
								},
							}),
							q(9114, {	-- Shoulderpads of Faith
								sourceQuest = 9033,	-- Echoes of War
								qg = 16113,	-- Father Inigo Montoy <Brotherhood of the Light>
								coord = { 81.5, 58.2, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Shoulderpads
										cost = {{ "i", 22368, 1 }},	-- Desecrated Shoulderpads
									}),
									objective(2, {	-- 0/12 Wartorn Cloth Scrap
										cost = {{ "i", 22376, 12 }},	-- 12x Wartorn Cloth Scrap
									}),
									objective(3, {	-- 0/2 Mooncloth
										cost = {{ "i", 14342, 2 }},	-- 2x Mooncloth
									}),
									objective(4, {	-- 0/3 Cured Rugged Hide
										cost = {{ "i", 15407, 3 }},	-- 3x Cured Rugged Hide
									}),
									i(22515),	-- Shoulderpads of Faith
								},
							}),
							q(9111, {	-- Robe of Faith
								sourceQuest = 9033,	-- Echoes of War
								qg = 16113,	-- Father Inigo Montoy <Brotherhood of the Light>
								coord = { 81.5, 58.2, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Robe
										cost = {{ "i", 22351, 1 }},	-- Desecrated Robe
									}),
									objective(2, {	-- 0/25 Wartorn Cloth Scrap
										cost = {{ "i", 22376, 25 }},	-- 25x Wartorn Cloth Scrap
									}),
									objective(3, {	-- 0/4 Mooncloth
										cost = {{ "i", 14342, 4 }},	-- 4x Mooncloth
									}),
									objective(4, {	-- 0/2 Nexus Crystal
										cost = {{ "i", 20725, 2 }},	-- 2x Nexus Crystal
									}),
									i(22512),	-- Robe of Faith
								},
							}),
							q(9118, {	-- Bindings of Faith
								sourceQuest = 9033,	-- Echoes of War
								qg = 16113,	-- Father Inigo Montoy <Brotherhood of the Light>
								coord = { 81.5, 58.2, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Bindings
										cost = {{ "i", 22369, 1 }},	-- Desecrated Bindings
									}),
									objective(2, {	-- 0/6 Wartorn Cloth Scrap
										cost = {{ "i", 22376, 6 }},	-- 6x Wartorn Cloth Scrap
									}),
									objective(3, {	-- 0/1 Arcane Crystal
										cost = {{ "i", 12363, 1 }},	-- Arcane Crystal
									}),
									objective(4, {	-- 0/1 Nexus Crystal
										cost = {{ "i", 20725, 1 }},	-- Nexus Crystal
									}),
									i(22519),	-- Bindings of Faith
								},
							}),
							q(9116, {	-- Gloves of Faith
								sourceQuest = 9033,	-- Echoes of War
								qg = 16113,	-- Father Inigo Montoy <Brotherhood of the Light>
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Gloves
										cost = {{ "i", 22371, 1 }},	-- Desecrated Gloves
									}),
									objective(2, {	-- 0/8 Wartorn Cloth Scrap
										cost = {{ "i", 22376, 8 }},	-- 8x Wartorn Cloth Scrap
									}),
									objective(3, {	-- 0/4 Mooncloth
										cost = {{ "i", 14342, 4 }},	-- 4x Mooncloth
									}),
									i(22517),	-- Gloves of Faith
								},
							}),
							q(9117, {	-- Belt of Faith
								sourceQuest = 9033,	-- Echoes of War
								qg = 16113,	-- Father Inigo Montoy <Brotherhood of the Light>
								coord = { 81.5, 58.2, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Belt
										cost = {{ "i", 22370, 1 }},	-- Desecrated Belt
									}),
									objective(2, {	-- 0/8 Wartorn Cloth Scrap
										cost = {{ "i", 22376, 8 }},	-- 8x Wartorn Cloth Scrap
									}),
									objective(3, {	-- 0/2 Arcane Crystal
										cost = {{ "i", 12363, 2 }},	-- 2x Arcane Crystal
									}),
									objective(4, {	-- 0/2 Mooncloth
										cost = {{ "i", 14342, 2 }},	-- 2x Mooncloth
									}),
									i(22518),	-- Belt of Faith
								},
							}),
							q(9112, {	-- Leggings of Faith
								sourceQuest = 9033,	-- Echoes of War
								qg = 16113,	-- Father Inigo Montoy <Brotherhood of the Light>
								coord = { 81.5, 58.2, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Leggings
										cost = {{ "i", 22366, 1 }},	-- Desecrated Leggings
									}),
									objective(2, {	-- 0/20 Wartorn Cloth Scrap
										cost = {{ "i", 22376, 20 }},	-- 20x Wartorn Cloth Scrap
									}),
									objective(3, {	-- 0/4 Mooncloth
										cost = {{ "i", 14342, 4 }},	-- 4x Mooncloth
									}),
									objective(4, {	-- 0/2 Nexus Crystal
										cost = {{ "i", 20725, 2 }},	-- 2x Nexus Crystal
									}),
									i(22513),	-- Leggings of Faith
								},
							}),
							q(9115, {	-- Sandals of Faith
								sourceQuest = 9033,	-- Echoes of War
								qg = 16113,	-- Father Inigo Montoy <Brotherhood of the Light>
								coord = { 81.5, 58.2, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Sandals
										cost = {{ "i", 22372, 1 }},	-- Desecrated Sandals
									}),
									objective(2, {	-- 0/12 Wartorn Cloth Scrap
										cost = {{ "i", 22376, 12 }},	-- 12x Wartorn Cloth Scrap
									}),
									objective(3, {	-- 0/2 Mooncloth
										cost = {{ "i", 14342, 2 }},	-- 2x Mooncloth
									}),
									objective(4, {	-- 0/3 Cured Rugged Hide
										cost = {{ "i", 15407, 3 }},	-- 3x Cured Rugged Hide
									}),
									i(22516),	-- Sandals of Faith
								},
							}),
						}),
						cl(SHAMAN, {
							q(9070, {	-- Earthshatter Headpiece
								sourceQuest = 9033,	-- Echoes of War
								qg = 16134,	-- Rimblat Earthshatter <The Earthen Ring>
								coord = { 81.1, 59.0, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Headpiece
										cost = {{ "i", 22360, 1 }},	-- Desecrated Headpiece
									}),
									objective(2, {	-- 0/15 Wartorn Chain Scrap
										cost = {{ "i", 22374, 15 }},	-- 15x Wartorn Chain Scrap
									}),
									objective(3, {	-- 0/4 Arcanite Bar
										cost = {{ "i", 12360, 4 }},	-- 4x Arcanite Bar
									}),
									objective(4, {	-- 0/2 Nexus Crystal
										cost = {{ "i", 20725, 2 }},	-- 2x Nexus Crystal
									}),
									i(22466),	-- Earthshatter Headpiece
								},
							}),
							q(9071, {	-- Earthshatter Spaulders
								sourceQuest = 9033,	-- Echoes of War
								qg = 16134,	-- Rimblat Earthshatter <The Earthen Ring>
								coord = { 81.1, 59.0, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Spaulders
										cost = {{ "i", 22361, 1 }},	-- Desecrated Spaulders
									}),
									objective(2, {	-- 0/12 Wartorn Chain Scrap
										cost = {{ "i", 22374, 12 }},	-- 12x Wartorn Chain Scrap
									}),
									objective(3, {	-- 0/2 Arcanite Bar
										cost = {{ "i", 12360, 2 }},	-- 2x Arcanite Bar
									}),
									objective(4, {	-- 0/2 Mooncloth
										cost = {{ "i", 14342, 2 }},	-- 2x Mooncloth
									}),
									i(22467),	-- Earthshatter Spaulders
								},
							}),
							q(9068, {	-- Earthshatter Tunic
								sourceQuest = 9033,	-- Echoes of War
								qg = 16134,	-- Rimblat Earthshatter <The Earthen Ring>
								coord = { 81.1, 59.0, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Tunic
										cost = {{ "i", 22350, 1 }},	-- Desecrated Tunic
									}),
									objective(2, {	-- 0/25 Wartorn Chain Scrap
										cost = {{ "i", 22374, 25 }},	-- 25x Wartorn Chain Scrap
									}),
									objective(3, {	-- 0/4 Arcanite Bar
										cost = {{ "i", 12360, 4 }},	-- 4x Arcanite Bar
									}),
									objective(4, {	-- 0/3 Cured Rugged Hide
										cost = {{ "i", 15407, 3 }},	-- 3x Cured Rugged Hide
									}),
									i(22464),	-- Earthshatter Tunic
								},
							}),
							q(9075, {	-- Earthshatter Wristguards
								sourceQuest = 9033,	-- Echoes of War
								qg = 16134,	-- Rimblat Earthshatter <The Earthen Ring>
								coord = { 81.1, 59.0, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Wristguards
										cost = {{ "i", 22362, 1 }},	-- Desecrated Wristguards
									}),
									objective(2, {	-- 0/6 Wartorn Chain Scrap
										cost = {{ "i", 22374, 6 }},	-- 6x Wartorn Chain Scrap
									}),
									objective(3, {	-- 0/1 Arcanite Bar
										cost = {{ "i", 12360, 1 }},	-- Arcanite Bar
									}),
									objective(4, {	-- 0/2 Cured Rugged Hide
										cost = {{ "i", 15407, 2 }},	-- 2x Cured Rugged Hide
									}),
									i(22471),	-- Earthshatter Wristguards
								},
							}),
							q(9073, {	-- Earthshatter Handguards
								sourceQuest = 9033,	-- Echoes of War
								qg = 16134,	-- Rimblat Earthshatter <The Earthen Ring>
								coord = { 81.1, 59.0, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Handguards
										cost = {{ "i", 22364, 1 }},	-- Desecrated Handguards
									}),
									objective(2, {	-- 0/8 Wartorn Chain Scrap
										cost = {{ "i", 22374, 8 }},	-- 8x Wartorn Chain Scrap
									}),
									objective(3, {	-- 0/1 Arcanite Bar
										cost = {{ "i", 12360, 1 }},	-- Arcanite Bar
									}),
									objective(4, {	-- 0/5 Cured Rugged Hide
										cost = {{ "i", 15407, 5 }},	-- 5x Cured Rugged Hide
									}),
									i(22469),	-- Earthshatter Handguards
								},
							}),
							q(9074, {	-- Earthshatter Girdle
								sourceQuest = 9033,	-- Echoes of War
								qg = 16134,	-- Rimblat Earthshatter <The Earthen Ring>
								coord = { 81.1, 59.0, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Girdle
										cost = {{ "i", 22363, 1 }},	-- Desecrated Girdle
									}),
									objective(2, {	-- 0/8 Wartorn Chain Scrap
										cost = {{ "i", 22374, 8 }},	-- 8x Wartorn Chain Scrap
									}),
									objective(3, {	-- 0/1 Arcanite Bar
										cost = {{ "i", 12360, 1 }},	-- Arcanite Bar
									}),
									objective(4, {	-- 0/3 Nexus Crystal
										cost = {{ "i", 20725, 3 }},	-- 3x Nexus Crystal
									}),
									i(22470),	-- Earthshatter Girdle
								},
							}),
							q(9069, {	-- Earthshatter Legguards
								sourceQuest = 9033,	-- Echoes of War
								qg = 16134,	-- Rimblat Earthshatter <The Earthen Ring>
								coord = { 81.1, 59.0, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Legguards
										cost = {{ "i", 22359, 1 }},	-- Desecrated Legguards
									}),
									objective(2, {	-- 0/20 Wartorn Chain Scrap
										cost = {{ "i", 22374, 20 }},	-- 20x Wartorn Chain Scrap
									}),
									objective(3, {	-- 0/3 Arcanite Bar
										cost = {{ "i", 12360, 3 }},	-- 3x Arcanite Bar
									}),
									objective(4, {	-- 0/5 Cured Rugged Hide
										cost = {{ "i", 15407, 5 }},	-- 5x Cured Rugged Hide
									}),
									i(22465),	-- Earthshatter Legguards
								},
							}),
							q(9072, {	-- Earthshatter Boots
								sourceQuest = 9033,	-- Echoes of War
								qg = 16134,	-- Rimblat Earthshatter <The Earthen Ring>
								coord = { 81.1, 59.0, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Boots
										cost = {{ "i", 22365, 1 }},	-- Desecrated Boots
									}),
									objective(2, {	-- 0/12 Wartorn Chain Scrap
										cost = {{ "i", 22374, 12 }},	-- 12x Wartorn Chain Scrap
									}),
									objective(3, {	-- 0/1 Arcanite Bar
										cost = {{ "i", 12360, 1 }},	-- Arcanite Bar
									}),
									objective(4, {	-- 0/3 Nexus Crystal
										cost = {{ "i", 20725, 3 }},	-- 3x Nexus Crystal
									}),
									i(22468),	-- Earthshatter Boots
								},
							}),
						}),
						cl(MAGE, {
							q(9097, {	-- Frostfire Circlet
								sourceQuest = 9033,	-- Echoes of War
								qg = 16116,	-- Archmage Angela Dosantos <Brotherhood of the Light>
								coord = { 81.5, 58.3, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Circlet
										cost = {{ "i", 22367, 1 }},	-- Desecrated Circlet
									}),
									objective(2, {	-- 0/15 Wartorn Cloth Scrap
										cost = {{ "i", 22376, 15 }},	-- 15x Wartorn Cloth Scrap
									}),
									objective(3, {	-- 0/3 Mooncloth
										cost = {{ "i", 14342, 3 }},	-- 3x Mooncloth
									}),
									objective(4, {	-- 0/3 Nexus Crystal
										cost = {{ "i", 20725, 3 }},	-- 3x Nexus Crystal
									}),
									i(22498),	-- Frostfire Circlet
								},
							}),
							q(9098, {	-- Frostfire Shoulderpads
								sourceQuest = 9033,	-- Echoes of War
								qg = 16116,	-- Archmage Angela Dosantos <Brotherhood of the Light>
								coord = { 81.5, 58.3, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Shoulderpads
										cost = {{ "i", 22368, 1 }},	-- Desecrated Shoulderpads
									}),
									objective(2, {	-- 0/12 Wartorn Cloth Scrap
										cost = {{ "i", 22376, 12 }},	-- 12x Wartorn Cloth Scrap
									}),
									objective(3, {	-- 0/2 Mooncloth
										cost = {{ "i", 14342, 2 }},	-- 2x Mooncloth
									}),
									objective(4, {	-- 0/3 Cured Rugged Hide
										cost = {{ "i", 15407, 3 }},	-- 3x Cured Rugged Hide
									}),
									i(22499),	-- Frostfire Shoulderpads
								},
							}),
							q(9095, {	-- Frostfire Robe
								sourceQuest = 9033,	-- Echoes of War
								qg = 16116,	-- Archmage Angela Dosantos <Brotherhood of the Light>
								coord = { 81.5, 58.3, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Robe
										cost = {{ "i", 22351, 1 }},	-- Desecrated Robe
									}),
									objective(2, {	-- 0/25 Wartorn Cloth Scrap
										cost = {{ "i", 22376, 25 }},	-- 25x Wartorn Cloth Scrap
									}),
									objective(3, {	-- 0/4 Mooncloth
										cost = {{ "i", 14342, 4 }},	-- 4x Mooncloth
									}),
									objective(4, {	-- 0/2 Nexus Crystal
										cost = {{ "i", 20725, 2 }},	-- 2x Nexus Crystal
									}),
									i(22496),	-- Frostfire Robe
								},
							}),
							q(9102, {	-- Frostfire Bindings
								sourceQuest = 9033,	-- Echoes of War
								qg = 16116,	-- Archmage Angela Dosantos <Brotherhood of the Light>
								coord = { 81.5, 58.3, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Bindings
										cost = {{ "i", 22369, 1 }},	-- Desecrated Bindings
									}),
									objective(2, {	-- 0/6 Wartorn Cloth Scrap
										cost = {{ "i", 22376, 6 }},	-- 6x Wartorn Cloth Scrap
									}),
									objective(3, {	-- 0/1 Arcane Crystal
										cost = {{ "i", 12363, 1 }},	-- Arcane Crystal
									}),
									objective(4, {	-- 0/1 Nexus Crystal
										cost = {{ "i", 20725, 1 }},	-- Nexus Crystal
									}),
									i(22503),	-- Frostfire Bindings
								},
							}),
							q(9100, {	-- Frostfire Gloves
								sourceQuest = 9033,	-- Echoes of War
								qg = 16116,	-- Archmage Angela Dosantos <Brotherhood of the Light>
								coord = { 81.5, 58.3, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Gloves
										cost = {{ "i", 22371, 1 }},	-- Desecrated Gloves
									}),
									objective(2, {	-- 0/8 Wartorn Cloth Scrap
										cost = {{ "i", 22376, 8 }},	-- 8x Wartorn Cloth Scrap
									}),
									objective(3, {	-- 0/4 Mooncloth
										cost = {{ "i", 14342, 4 }},	-- 4x Mooncloth
									}),
									i(22501),	-- Frostfire Gloves
								},
							}),
							q(9101, {	-- Frostfire Belt
								sourceQuest = 9033,	-- Echoes of War
								qg = 16116,	-- Archmage Angela Dosantos <Brotherhood of the Light>
								coord = { 81.5, 58.3, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Belt
										cost = {{ "i", 22370, 1 }},	-- Desecrated Belt
									}),
									objective(2, {	-- 0/8 Wartorn Cloth Scrap
										cost = {{ "i", 22376, 8 }},	-- 8x Wartorn Cloth Scrap
									}),
									objective(3, {	-- 0/2 Arcane Crystal
										cost = {{ "i", 12363, 2 }},	-- 2x Arcane Crystal
									}),
									objective(4, {	-- 0/2 Mooncloth
										cost = {{ "i", 14342, 2 }},	-- 2x Mooncloth
									}),
									i(22502),	-- Frostfire Belt
								},
							}),
							q(9096, {	-- Frostfire Leggings
								sourceQuest = 9033,	-- Echoes of War
								qg = 16116,	-- Archmage Angela Dosantos <Brotherhood of the Light>
								coord = { 81.5, 58.3, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Leggings
										cost = {{ "i", 22366, 1 }},	-- Desecrated Leggings
									}),
									objective(2, {	-- 0/20 Wartorn Cloth Scrap
										cost = {{ "i", 22376, 20 }},	-- 20x Wartorn Cloth Scrap
									}),
									objective(3, {	-- 0/4 Mooncloth
										cost = {{ "i", 14342, 4 }},	-- 4x Mooncloth
									}),
									objective(4, {	-- 0/2 Nexus Crystal
										cost = {{ "i", 20725, 2 }},	-- 2x Nexus Crystal
									}),
									i(22497),	-- Frostfire Leggings
								},
							}),
							q(9099, {	-- Frostfire Sandals
								sourceQuest = 9033,	-- Echoes of War
								qg = 16116,	-- Archmage Angela Dosantos <Brotherhood of the Light>
								coord = { 81.5, 58.3, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Sandals
										cost = {{ "i", 22372, 1 }},	-- Desecrated Sandals
									}),
									objective(2, {	-- 0/12 Wartorn Cloth Scrap
										cost = {{ "i", 22376, 12 }},	-- 12x Wartorn Cloth Scrap
									}),
									objective(3, {	-- 0/2 Mooncloth
										cost = {{ "i", 14342, 2 }},	-- 2x Mooncloth
									}),
									objective(4, {	-- 0/3 Cured Rugged Hide
										cost = {{ "i", 15407, 3 }},	-- 3x Cured Rugged Hide
									}),
									i(22500),	-- Frostfire Sandals
								},
							}),
						}),
						cl(WARLOCK, {
							q(9105, {	-- Plagueheart Circlet
								sourceQuest = 9033,	-- Echoes of War
								qg = 16133,	-- Mataus the Wrathcaster <The Scarlet Crusade>
								coord = { 81.4, 58.2, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Circlet
										cost = {{ "i", 22367, 1 }},	-- Desecrated Circlet
									}),
									objective(2, {	-- 0/15 Wartorn Cloth Scrap
										cost = {{ "i", 22376, 15 }},	-- 15x Wartorn Cloth Scrap
									}),
									objective(3, {	-- 0/3 Mooncloth
										cost = {{ "i", 14342, 3 }},	-- 3x Mooncloth
									}),
									objective(4, {	-- 0/3 Nexus Crystal
										cost = {{ "i", 20725, 3 }},	-- 3x Nexus Crystal
									}),
									i(22506),	-- Plagueheart Circlet
								},
							}),
							q(9106, {	-- Plagueheart Shoulderpads
								sourceQuest = 9033,	-- Echoes of War
								qg = 16133,	-- Mataus the Wrathcaster <The Scarlet Crusade>
								coord = { 81.4, 58.2, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Shoulderpads
										cost = {{ "i", 22368, 1 }},	-- Desecrated Shoulderpads
									}),
									objective(2, {	-- 0/12 Wartorn Cloth Scrap
										cost = {{ "i", 22376, 12 }},	-- 12x Wartorn Cloth Scrap
									}),
									objective(3, {	-- 0/2 Mooncloth
										cost = {{ "i", 14342, 2 }},	-- 2x Mooncloth
									}),
									objective(4, {	-- 0/3 Cured Rugged Hide
										cost = {{ "i", 15407, 3 }},	-- 3x Cured Rugged Hide
									}),
									i(22507),	-- Plagueheart Shoulderpads
								},
							}),
							q(9103, {	-- Plagueheart Robe
								sourceQuest = 9033,	-- Echoes of War
								qg = 16133,	-- Mataus the Wrathcaster <The Scarlet Crusade>
								coord = { 81.4, 58.2, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Robe
										cost = {{ "i", 22351, 1 }},	-- Desecrated Robe
									}),
									objective(2, {	-- 0/25 Wartorn Cloth Scrap
										cost = {{ "i", 22376, 25 }},	-- 25x Wartorn Cloth Scrap
									}),
									objective(3, {	-- 0/4 Mooncloth
										cost = {{ "i", 14342, 4 }},	-- 4x Mooncloth
									}),
									objective(4, {	-- 0/2 Nexus Crystal
										cost = {{ "i", 20725, 2 }},	-- 2x Nexus Crystal
									}),
									i(22504),	-- Plagueheart Robe
								},
							}),
							q(9110, {	-- Plagueheart Bindings
								sourceQuest = 9033,	-- Echoes of War
								qg = 16133,	-- Mataus the Wrathcaster <The Scarlet Crusade>
								coord = { 81.4, 58.2, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Bindings
										cost = {{ "i", 22369, 1 }},	-- Desecrated Bindings
									}),
									objective(2, {	-- 0/6 Wartorn Cloth Scrap
										cost = {{ "i", 22376, 6 }},	-- 6x Wartorn Cloth Scrap
									}),
									objective(3, {	-- 0/1 Arcane Crystal
										cost = {{ "i", 12363, 1 }},	-- Arcane Crystal
									}),
									objective(4, {	-- 0/1 Nexus Crystal
										cost = {{ "i", 20725, 1 }},	-- Nexus Crystal
									}),
									i(22511),	-- Plagueheart Bindings
								},
							}),
							q(9108, {	-- Plagueheart Gloves
								sourceQuest = 9033,	-- Echoes of War
								qg = 16133,	-- Mataus the Wrathcaster <The Scarlet Crusade>
								coord = { 81.4, 58.2, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Gloves
										cost = {{ "i", 22371, 1 }},	-- Desecrated Gloves
									}),
									objective(2, {	-- 0/8 Wartorn Cloth Scrap
										cost = {{ "i", 22376, 8 }},	-- 8x Wartorn Cloth Scrap
									}),
									objective(3, {	-- 0/4 Mooncloth
										cost = {{ "i", 14342, 4 }},	-- 4x Mooncloth
									}),
									i(22509),	-- Plagueheart Gloves
								},
							}),
							q(9109, {	-- Plagueheart Belt
								sourceQuest = 9033,	-- Echoes of War
								qg = 16133,	-- Mataus the Wrathcaster <The Scarlet Crusade>
								coord = { 81.4, 58.2, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Belt
										cost = {{ "i", 22370, 1 }},	-- Desecrated Belt
									}),
									objective(2, {	-- 0/8 Wartorn Cloth Scrap
										cost = {{ "i", 22376, 8 }},	-- 8x Wartorn Cloth Scrap
									}),
									objective(3, {	-- 0/2 Arcane Crystal
										cost = {{ "i", 12363, 2 }},	-- 2x Arcane Crystal
									}),
									objective(4, {	-- 0/2 Mooncloth
										cost = {{ "i", 14342, 2 }},	-- 2x Mooncloth
									}),
									i(22510),	-- Plagueheart Belt
								},
							}),
							q(9104, {	-- Plagueheart Leggings
								sourceQuest = 9033,	-- Echoes of War
								qg = 16133,	-- Mataus the Wrathcaster <The Scarlet Crusade>
								coord = { 81.4, 58.2, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Leggings
										cost = {{ "i", 22366, 1 }},	-- Desecrated Leggings
									}),
									objective(2, {	-- 0/20 Wartorn Cloth Scrap
										cost = {{ "i", 22376, 20 }},	-- 20x Wartorn Cloth Scrap
									}),
									objective(3, {	-- 0/4 Mooncloth
										cost = {{ "i", 14342, 4 }},	-- 4x Mooncloth
									}),
									objective(4, {	-- 0/2 Nexus Crystal
										cost = {{ "i", 20725, 2 }},	-- 2x Nexus Crystal
									}),
									i(22505),	-- Plagueheart Leggings
								},
							}),
							q(9107, {	-- Plagueheart Sandals
								sourceQuest = 9033,	-- Echoes of War
								qg = 16133,	-- Mataus the Wrathcaster <The Scarlet Crusade>
								coord = { 81.4, 58.2, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Sandals
										cost = {{ "i", 22372, 1 }},	-- Desecrated Sandals
									}),
									objective(2, {	-- 0/12 Wartorn Cloth Scrap
										cost = {{ "i", 22376, 12 }},	-- 12x Wartorn Cloth Scrap
									}),
									objective(3, {	-- 0/2 Mooncloth
										cost = {{ "i", 14342, 2 }},	-- 2x Mooncloth
									}),
									objective(4, {	-- 0/3 Cured Rugged Hide
										cost = {{ "i", 15407, 3 }},	-- 3x Cured Rugged Hide
									}),
									i(22508),	-- Plagueheart Sandals
								},
							}),
						}),
						cl(DRUID, {
							q(9088,	{	-- Dreamwalker Headpiece
								sourceQuest = 9033,	-- Echoes of War
								qg = 16135,	-- Rayne <Cenarion Circle>
								coord = { 81.2, 59.0, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Headpiece
										cost = {{ "i", 22360, 1 }},	-- Desecrated Headpiece
									}),
									objective(2, {	-- 0/15 Wartorn Leather Scrap
										cost = {{ "i", 22373, 15 }},	-- 15x Wartorn Leather Scrap
									}),
									objective(3, {	-- 0/6 Cured Rugged Hide
										cost = {{ "i", 15407, 6 }},	-- 6x Cured Rugged Hide
									}),
									objective(4, {	-- 0/2 Nexus Crystal
										cost = {{ "i", 20725, 2 }},	-- 2x Nexus Crystal
									}),
									i(22490),	-- Dreamwalker Headpiece
								},
							}),
							q(9089,	{	-- Dreamwalker Spaulders
								sourceQuest = 9033,	-- Echoes of War
								qg = 16135,	-- Rayne <Cenarion Circle>
								coord = { 81.2, 59.0, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Spaulders
										cost = {{ "i", 22361, 1 }},	-- Desecrated Spaulders
									}),
									objective(2, {	-- 0/12 Wartorn Leather Scrap
										cost = {{ "i", 22373, 12 }},	-- 12x Wartorn Leather Scrap
									}),
									objective(3, {	-- 0/5 Cured Rugged Hide
										cost = {{ "i", 15407, 5 }},	-- 5x Cured Rugged Hide
									}),
									objective(4, {	-- 0/1 Nexus Crystal
										cost = {{ "i", 20725, 1 }},	-- Nexus Crystal
									}),
									i(22491),	-- Dreamwalker Spaulders
								},
							}),
							q(9086,	{	-- Dreamwalker Tunic
								sourceQuest = 9033,	-- Echoes of War
								qg = 16135,	-- Rayne <Cenarion Circle>
								coord = { 81.2, 59.0, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Tunic
										cost = {{ "i", 22350, 1 }},	-- Desecrated Tunic
									}),
									objective(2, {	-- 0/25 Wartorn Leather Scrap
										cost = {{ "i", 22373, 25 }},	-- 25x Wartorn Leather Scrap
									}),
									objective(3, {	-- 0/6 Cured Rugged Hide
										cost = {{ "i", 15407, 6 }},	-- 6x Cured Rugged Hide
									}),
									objective(4, {	-- 0/2 Nexus Crystal
										cost = {{ "i", 20725, 2 }},	-- 2x Nexus Crystal
									}),
									i(22488),	-- Dreamwalker Tunic
								},
							}),
							q(9093,	{	-- Dreamwalker Wristguards
								sourceQuest = 9033,	-- Echoes of War
								qg = 16135,	-- Rayne <Cenarion Circle>
								coord = { 81.2, 59.0, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Wristguards
										cost = {{ "i", 22362, 1 }},	-- Desecrated Wristguards
									}),
									objective(2, {	-- 0/6 Wartorn Leather Scrap
										cost = {{ "i", 22373, 6 }},	-- 6x Wartorn Leather Scrap
									}),
									objective(3, {	-- 0/1 Arcane Crystal
										cost = {{ "i", 12363, 1 }},	-- Arcane Crystal
									}),
									objective(4, {	-- 0/2 Cured Rugged Hide
										cost = {{ "i", 15407, 2 }},	-- 2x Cured Rugged Hide
									}),
									i(22495),	-- Dreamwalker Wristguards
								},
							}),
							q(9091,	{	-- Dreamwalker Handguards
								sourceQuest = 9033,	-- Echoes of War
								qg = 16135,	-- Rayne <Cenarion Circle>
								coord = { 81.2, 59.0, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Handguards
										cost = {{ "i", 22364, 1 }},	-- Desecrated Handguards
									}),
									objective(2, {	-- 0/8 Wartorn Leather Scrap
										cost = {{ "i", 22373, 8 }},	-- 8x Wartorn Leather Scrap
									}),
									objective(3, {	-- 0/5 Cured Rugged Hide
										cost = {{ "i", 15407, 5 }},	-- 5x Cured Rugged Hide
									}),
									objective(4, {	-- 0/1 Nexus Crystal
										cost = {{ "i", 20725, 1 }},	-- Nexus Crystal
									}),
									i(22493),	-- Dreamwalker Handguards
								},
							}),
							q(9092,	{	-- Dreamwalker Girdle
								sourceQuest = 9033,	-- Echoes of War
								qg = 16135,	-- Rayne <Cenarion Circle>
								coord = { 81.2, 59.0, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Girdle
										cost = {{ "i", 22363, 1 }},	-- Desecrated Girdle
									}),
									objective(2, {	-- 0/8 Wartorn Leather Scrap
										cost = {{ "i", 22373, 8 }},	-- 8x Wartorn Leather Scrap
									}),
									objective(3, {	-- 0/3 Mooncloth
										cost = {{ "i", 14342, 3 }},	-- 3x Mooncloth
									}),
									objective(4, {	-- 0/2 Cured Rugged Hide
										cost = {{ "i", 15407, 2 }},	-- 2x Cured Rugged Hide
									}),
									i(22494),	-- Dreamwalker Girdle
								},
							}),
							q(9087,	{	-- Dreamwalker Legguards
								sourceQuest = 9033,	-- Echoes of War
								qg = 16135,	-- Rayne <Cenarion Circle>
								coord = { 81.2, 59.0, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Legguards
										cost = {{ "i", 22359, 1 }},	-- Desecrated Legguards
									}),
									objective(2, {	-- 0/20 Wartorn Leather Scrap
										cost = {{ "i", 22373, 20 }},	-- 20x Wartorn Leather Scrap
									}),
									objective(3, {	-- 0/8 Cured Rugged Hide
										cost = {{ "i", 15407, 8 }},	-- 8x Cured Rugged Hide
									}),
									objective(4, {	-- 0/1 Nexus Crystal
										cost = {{ "i", 20725, 1 }},	-- Nexus Crystal
									}),
									i(22489),	-- Dreamwalker Legguards
								},
							}),
							q(9090,	{	-- Dreamwalker Boots
								sourceQuest = 9033,	-- Echoes of War
								qg = 16135,	-- Rayne <Cenarion Circle>
								coord = { 81.2, 59.0, EASTERN_PLAGUELANDS },
								repeatable = true,
								lvl = 60,
								groups = {
									objective(1, {	-- 0/1 Desecrated Boots
										cost = {{ "i", 22365, 1 }},	-- Desecrated Boots
									}),
									objective(2, {	-- 0/12 Wartorn Leather Scrap
										cost = {{ "i", 22373, 12 }},	-- 12x Wartorn Leather Scrap
									}),
									objective(3, {	-- 0/3 Mooncloth
										cost = {{ "i", 14342, 3 }},	-- 3x Mooncloth
									}),
									objective(4, {	-- 0/2 Cured Rugged Hide
										cost = {{ "i", 15407, 2 }},	-- 2x Cured Rugged Hide
									}),
									i(22492),	-- Dreamwalker Boots
								},
							}),
						}),
						q(9033, {	-- Echoes of War
							sourceQuests = {
								9121,	-- The Dread Citadel - Naxxramas
								9122,	-- The Dread Citadel - Naxxramas
								9123,	-- The Dread Citadel - Naxxramas
							},
							qg = 16115,	-- Commander Eligor Dawnbringer <Brotherhood of the Light>
							coord = { 81.5, 58.2, EASTERN_PLAGUELANDS },
							lvl = 60,
							groups = {
								objective(1, {	-- 0/8 Deathknight Captain slain
									provider = { "n", 16145 },	-- Deathknight Captain
								}),
								objective(2, {	-- 0/3 Venom Stalker slain
									provider = { "n", 15976 },	-- Venom Stalker
								}),
								objective(3, {	-- 0/5 Living Monstrosity slain
									provider = { "n", 16021 },	-- Living Monstrosity
								}),
								objective(4, {	-- 0/5 Stoneskin Gargoyle slain
									provider = { "n", 16168 },	-- Stoneskin Gargoyle
								}),
							},
						}),
						q(9237, {	-- Glacial Cloak
							sourceQuest = 9233,	-- Omarion's Handbook
							qg = 16376,	-- Craftsman Wilhelm <Brotherhood of the Light>
							coord = { 81.0, 59.6, EASTERN_PLAGUELANDS },
							minReputation = { FACTION_ARGENT_DAWN, EXALTED },
							cost = {
								{ "g", 2000000 },	-- 200g
							},
							lvl = 60,
							-- #if BEFORE WRATH
							OnUpdate = [[_.OnUpdateDB.OMARIONS_HANDBOOK]],
							-- #endif
							groups = {
								objective(1, {	-- 0/5 Frozen Rune
									cost = {{ "i", 22682, 5 }},	-- 5x Frozen Rune
								}),
								objective(2, {	-- 0/4 Bolt of Runecloth
									cost = {{ "i", 14048, 4 }},	-- 4x Bolt of Runecloth
								}),
								objective(3, {	-- 0/2 Essence of Water
									cost = {{ "i", 7080, 2 }},	-- 2x Essence of Water
								}),
								objective(4, {	-- 0/4 Ironweb Spider Silk
									cost = {{ "i", 14227, 4 }},	-- 4x Ironweb Spider Silk
								}),
								i(22658),	-- Glacial Cloak
							},
						}),
						q(9239, {	-- Glacial Gloves
							sourceQuest = 9233,	-- Omarion's Handbook
							qg = 16376,	-- Craftsman Wilhelm <Brotherhood of the Light>
							coord = { 81.0, 59.6, EASTERN_PLAGUELANDS },
							cost = {
								{ "g", 2000000 },	-- 200g
							},
							classes = { PRIEST, MAGE, WARLOCK },
							lvl = 60,
							-- #if BEFORE WRATH
							OnUpdate = [[_.OnUpdateDB.OMARIONS_HANDBOOK]],
							-- #endif
							groups = {
								objective(1, {	-- 0/5 Frozen Rune
									cost = {{ "i", 22682, 5 }},	-- 5x Frozen Rune
								}),
								objective(2, {	-- 0/4 Bolt of Runecloth
									cost = {{ "i", 14048, 4 }},	-- 4x Bolt of Runecloth
								}),
								objective(3, {	-- 0/4 Essence of Water
									cost = {{ "i", 7080, 4 }},	-- 4x Essence of Water
								}),
								objective(4, {	-- 0/2 Ironweb Spider Silk
									cost = {{ "i", 14227, 2 }},	-- 2x Ironweb Spider Silk
								}),
								i(22654),	-- Glacial Gloves
							},
						}),
						q(9240, {	-- Glacial Vest
							sourceQuest = 9233,	-- Omarion's Handbook
							qg = 16376,	-- Craftsman Wilhelm <Brotherhood of the Light>
							coord = { 81.0, 59.6, EASTERN_PLAGUELANDS },
							minReputation = { FACTION_ARGENT_DAWN, EXALTED },
							cost = {
								{ "g", 3000000 },	-- 300g
							},
							classes = { PRIEST, MAGE, WARLOCK },
							lvl = 60,
							-- #if BEFORE WRATH
							OnUpdate = [[_.OnUpdateDB.OMARIONS_HANDBOOK]],
							-- #endif
							groups = {
								objective(1, {	-- 0/8 Frozen Rune
									cost = {{ "i", 22682, 8 }},	-- 8x Frozen Rune
								}),
								objective(2, {	-- 0/8 Bolt of Runecloth
									cost = {{ "i", 14048, 8 }},	-- 8x Bolt of Runecloth
								}),
								objective(3, {	-- 0/6 Essence of Water
									cost = {{ "i", 7080, 6 }},	-- 6x Essence of Water
								}),
								objective(4, {	-- 0/4 Ironweb Spider Silk
									cost = {{ "i", 14227, 4 }},	-- 4x Ironweb Spider Silk
								}),
								i(22652),	-- Glacial Vest
							},
						}),
						q(9238, {	-- Glacial Wrists
							sourceQuest = 9233,	-- Omarion's Handbook
							qg = 16376,	-- Craftsman Wilhelm <Brotherhood of the Light>
							coord = { 81.0, 59.6, EASTERN_PLAGUELANDS },
							cost = {
								{ "g", 2000000 },	-- 200g
							},
							classes = { PRIEST, MAGE, WARLOCK },
							lvl = 60,
							-- #if BEFORE WRATH
							OnUpdate = [[_.OnUpdateDB.OMARIONS_HANDBOOK]],
							-- #endif
							groups = {
								objective(1, {	-- 0/4 Frozen Rune
									cost = {{ "i", 22682, 4 }},	-- 4x Frozen Rune
								}),
								objective(2, {	-- 0/2 Bolt of Runecloth
									cost = {{ "i", 14048, 2 }},	-- 2x Bolt of Runecloth
								}),
								objective(3, {	-- 0/2 Essence of Water
									cost = {{ "i", 7080, 2 }},	-- 2x Essence of Water
								}),
								objective(4, {	-- 0/2 Ironweb Spider Silk
									cost = {{ "i", 14227, 2 }},	-- 2x Ironweb Spider Silk
								}),
								i(22655),	-- Glacial Wrists
							},
						}),
						q(9235, {	-- Icebane Bracers
							sourceQuest = 9233,	-- Omarion's Handbook
							qg = 16376,	-- Craftsman Wilhelm <Brotherhood of the Light>
							coord = { 81.0, 59.6, EASTERN_PLAGUELANDS },
							cost = {
								{ "g", 2000000 },	-- 200g
							},
							classes = { WARRIOR, PALADIN },
							lvl = 60,
							-- #if BEFORE WRATH
							OnUpdate = [[_.OnUpdateDB.OMARIONS_HANDBOOK]],
							-- #endif
							groups = {
								objective(1, {	-- 0/4 Frozen Rune
									cost = {{ "i", 22682, 4 }},	-- 4x Frozen Rune
								}),
								objective(2, {	-- 0/12 Thorium Bar
									cost = {{ "i", 12359, 12 }},	-- 12x Thorium Bar
								}),
								objective(3, {	-- 0/2 Arcanite Bar
									cost = {{ "i", 12360, 2 }},	-- 2x Arcanite Bar
								}),
								objective(4, {	-- 0/2 Essence of Water
									cost = {{ "i", 7080, 2 }},	-- 2x Essence of Water
								}),
								i(22671),	-- Icebane Bracers
							},
						}),
						q(9236, {	-- Icebane Breastplate
							sourceQuest = 9233,	-- Omarion's Handbook
							qg = 16376,	-- Craftsman Wilhelm <Brotherhood of the Light>
							coord = { 81.0, 59.6, EASTERN_PLAGUELANDS },
							minReputation = { FACTION_ARGENT_DAWN, EXALTED },
							cost = {
								{ "g", 3000000 },	-- 300g
							},
							classes = { WARRIOR, PALADIN },
							lvl = 60,
							-- #if BEFORE WRATH
							OnUpdate = [[_.OnUpdateDB.OMARIONS_HANDBOOK]],
							-- #endif
							groups = {
								objective(1, {	-- 0/8 Frozen Rune
									cost = {{ "i", 22682, 8 }},	-- 8x Frozen Rune
								}),
								objective(2, {	-- 0/16 Thorium Bar
									cost = {{ "i", 12359, 16 }},	-- 16x Thorium Bar
								}),
								objective(3, {	-- 0/2 Arcanite Bar
									cost = {{ "i", 12360, 2 }},	-- 2x Arcanite Bar
								}),
								objective(4, {	-- 0/4 Essence of Water
									cost = {{ "i", 7080, 4 }},	-- 4x Essence of Water
								}),
								i(22669),	-- Icebane Breastplate
							},
						}),
						q(9234, {	-- Icebane Gauntlets
							sourceQuest = 9233,	-- Omarion's Handbook
							qg = 16376,	-- Craftsman Wilhelm <Brotherhood of the Light>
							coord = { 81.0, 59.6, EASTERN_PLAGUELANDS },
							cost = {
								{ "g", 2000000 },	-- 200g
							},
							classes = { WARRIOR, PALADIN },
							lvl = 60,
							-- #if BEFORE WRATH
							OnUpdate = [[_.OnUpdateDB.OMARIONS_HANDBOOK]],
							-- #endif
							groups = {
								objective(1, {	-- 0/5 Frozen Rune
									cost = {{ "i", 22682, 5 }},	-- 5x Frozen Rune
								}),
								objective(2, {	-- 0/12 Thorium Bar
									cost = {{ "i", 12359, 12 }},	-- 12x Thorium Bar
								}),
								objective(3, {	-- 0/2 Arcanite Bar
									cost = {{ "i", 12360, 2 }},	-- 2x Arcanite Bar
								}),
								objective(4, {	-- 0/2 Essence of Water
									cost = {{ "i", 7080, 2 }},	-- 2x Essence of Water
								}),
								i(22670),	-- Icebane Gauntlets
							},
						}),
						q(9244, {	-- Icy Scale Bracers
							sourceQuest = 9233,	-- Omarion's Handbook
							qg = 16376,	-- Craftsman Wilhelm <Brotherhood of the Light>
							coord = { 81.0, 59.6, EASTERN_PLAGUELANDS },
							cost = {
								{ "g", 2000000 },	-- 200g
							},
							classes = { HUNTER, SHAMAN },
							lvl = 60,
							-- #if BEFORE WRATH
							OnUpdate = [[_.OnUpdateDB.OMARIONS_HANDBOOK]],
							-- #endif
							groups = {
								objective(1, {	-- 0/4 Frozen Rune
									cost = {{ "i", 22682, 4 }},	-- 4x Frozen Rune
								}),
								objective(2, {	-- 0/16 Heavy Scorpid Scale
									cost = {{ "i", 15408, 16 }},	-- 16x Heavy Scorpid Scale
								}),
								objective(3, {	-- 0/5 Essence of Water
									cost = {{ "i", 7080, 5 }},	-- 5x Essence of Water
								}),
								objective(4, {	-- 0/3 Cured Rugged Hide
									cost = {{ "i", 15407, 3 }},	-- 3x Cured Rugged Hide
								}),
								i(22665),	-- Icy Scale Bracers
							},
						}),
						q(9246, {	-- Icy Scale Breastplate
							sourceQuest = 9233,	-- Omarion's Handbook
							qg = 16376,	-- Craftsman Wilhelm <Brotherhood of the Light>
							coord = { 81.0, 59.6, EASTERN_PLAGUELANDS },
							minReputation = { FACTION_ARGENT_DAWN, EXALTED },
							cost = {
								{ "g", 3000000 },	-- 300g
							},
							classes = { HUNTER, SHAMAN },
							lvl = 60,
							-- #if BEFORE WRATH
							OnUpdate = [[_.OnUpdateDB.OMARIONS_HANDBOOK]],
							-- #endif
							groups = {
								objective(1, {	-- 0/8 Frozen Rune
									cost = {{ "i", 22682, 8 }},	-- 8x Frozen Rune
								}),
								objective(2, {	-- 0/24 Heavy Scorpid Scale
									cost = {{ "i", 15408, 24 }},	-- 24x Heavy Scorpid Scale
								}),
								objective(3, {	-- 0/7 Essence of Water
									cost = {{ "i", 7080, 7 }},	-- 7x Essence of Water
								}),
								objective(4, {	-- 0/5 Cured Rugged Hide
									cost = {{ "i", 15407, 5 }},	-- 5x Cured Rugged Hide
								}),
								i(22664),	-- Icy Scale Breastplate
							},
						}),
						q(9245, {	-- Icy Scale Gauntlets
							sourceQuest = 9233,	-- Omarion's Handbook
							qg = 16376,	-- Craftsman Wilhelm <Brotherhood of the Light>
							coord = { 81.0, 59.6, EASTERN_PLAGUELANDS },
							cost = {
								{ "g", 2000000 },	-- 200g
							},
							classes = { HUNTER, SHAMAN },
							lvl = 60,
							-- #if BEFORE WRATH
							OnUpdate = [[_.OnUpdateDB.OMARIONS_HANDBOOK]],
							-- #endif
							groups = {
								objective(1, {	-- 0/5 Frozen Rune
									cost = {{ "i", 22682, 5 }},	-- 5x Frozen Rune
								}),
								objective(2, {	-- 0/16 Heavy Scorpid Scale
									cost = {{ "i", 15408, 16 }},	-- 16x Heavy Scorpid Scale
								}),
								objective(3, {	-- 0/5 Essence of Water
									cost = {{ "i", 7080, 5 }},	-- 5x Essence of Water
								}),
								objective(4, {	-- 0/3 Cured Rugged Hide
									cost = {{ "i", 15407, 3 }},	-- 3x Cured Rugged Hide
								}),
								i(22666),	-- Icy Scale Gauntlets
							},
						}),
						q(9233, {	-- Omarion's Handbook
							description = "You must not have a profession above 270 skill for you to get this item from Omarion.",
							qs = 22719,	-- Omarion's Handbook (QS!)
							minReputation = { FACTION_ARGENT_DAWN, REVERED },
							lvl = 60,
							-- #if BEFORE WRATH
							OnUpdate = [[_.OnUpdateDB.OMARIONS_HANDBOOK]],
							-- #endif
						}),
						q(9241, {	-- Polar Bracers
							sourceQuest = 9233,	-- Omarion's Handbook
							qg = 16376,	-- Craftsman Wilhelm <Brotherhood of the Light>
							coord = { 81.0, 59.6, EASTERN_PLAGUELANDS },
							cost = {
								{ "g", 2000000 },	-- 200g
							},
							classes = { ROGUE, DRUID },
							lvl = 60,
							-- #if BEFORE WRATH
							OnUpdate = [[_.OnUpdateDB.OMARIONS_HANDBOOK]],
							-- #endif
							groups = {
								objective(1, {	-- 0/4 Frozen Rune
									cost = {{ "i", 22682, 4 }},	-- 4x Frozen Rune
								}),
								objective(2, {	-- 0/12 Enchanted Leather
									cost = {{ "i", 12810, 12 }},	-- 12x Enchanted Leather
								}),
								objective(3, {	-- 0/3 Essence of Water
									cost = {{ "i", 7080, 3 }},	-- 3x Essence of Water
								}),
								objective(4, {	-- 0/3 Cured Rugged Hide
									cost = {{ "i", 15407, 3 }},	-- 3x Cured Rugged Hide
								}),
								i(22663),	-- Polar Bracers
							},
						}),
						q(9242, {	-- Polar Gloves
							sourceQuest = 9233,	-- Omarion's Handbook
							qg = 16376,	-- Craftsman Wilhelm <Brotherhood of the Light>
							coord = { 81.0, 59.6, EASTERN_PLAGUELANDS },
							cost = {
								{ "g", 2000000 },	-- 200g
							},
							classes = { ROGUE, DRUID },
							lvl = 60,
							-- #if BEFORE WRATH
							OnUpdate = [[_.OnUpdateDB.OMARIONS_HANDBOOK]],
							-- #endif
							groups = {
								objective(1, {	-- 0/5 Frozen Rune
									cost = {{ "i", 22682, 5 }},	-- 5x Frozen Rune
								}),
								objective(2, {	-- 0/12 Enchanted Leather
									cost = {{ "i", 12810, 12 }},	-- 12x Enchanted Leather
								}),
								objective(3, {	-- 0/3 Essence of Water
									cost = {{ "i", 7080, 3 }},	-- 3x Essence of Water
								}),
								objective(4, {	-- 0/3 Cured Rugged Hide
									cost = {{ "i", 15407, 3 }},	-- 3x Cured Rugged Hide
								}),
								i(22662),	-- Polar Gloves
							},
						}),
						q(9243, {	-- Polar Tunic
							sourceQuest = 9233,	-- Omarion's Handbook
							qg = 16376,	-- Craftsman Wilhelm <Brotherhood of the Light>
							coord = { 81.0, 59.6, EASTERN_PLAGUELANDS },
							minReputation = { FACTION_ARGENT_DAWN, EXALTED },
							cost = {
								{ "g", 3000000 },	-- 300g
							},
							classes = { ROGUE, DRUID },
							lvl = 60,
							-- #if BEFORE WRATH
							OnUpdate = [[_.OnUpdateDB.OMARIONS_HANDBOOK]],
							-- #endif
							groups = {
								objective(1, {	-- 0/8 Frozen Rune
									cost = {{ "i", 22682, 8 }},	-- 8x Frozen Rune
								}),
								objective(2, {	-- 0/16 Enchanted Leather
									cost = {{ "i", 12810, 16 }},	-- 16x Enchanted Leather
								}),
								objective(3, {	-- 0/5 Essence of Water
									cost = {{ "i", 7080, 5 }},	-- 5x Essence of Water
								}),
								objective(4, {	-- 0/5 Cured Rugged Hide
									cost = {{ "i", 15407, 5 }},	-- 5x Cured Rugged Hide
								}),
								i(22661),	-- Polar Tunic
							},
						}),
						q(9230, {	-- Ramaladni's Icy Grasp
							sourceQuest = 9229,	-- The Fate of Ramaladni
							qg = 16112,	-- Korfax, Champion of the Light <Brotherhood of the Light>
							coord = { 81.8, 58.1, EASTERN_PLAGUELANDS },
							lvl = 60,
							groups = {
								objective(1, {	-- 0/1 Frozen Rune
									cost = {{ "i", 22682, 1 }},	-- Frozen Rune
								}),
								objective(2, {	-- 0/1 Blue Sapphire
									cost = {{ "i", 12361, 1 }},	-- Blue Sapphire
								}),
								objective(3, {	-- 0/1 Arcanite Bar
									cost = {{ "i", 12360, 1 }},	-- Arcanite Bar
								}),
								i(22707),	-- Ramaladni's Icy Grasp
							},
						}),
						q(9121, {	-- The Dread Citadel - Naxxramas [Honored]
							altQuests = {
								9122,	-- The Dread Citadel - Naxxramas [Revered]
								9123,	-- The Dread Citadel - Naxxramas [Exalted]
								9378,	-- Attunement [HIDDEN QUEST TRIGGER]
							},
							qg = 16116,	-- Archmage Angela Dosantos <Brotherhood of the Light>
							coord = { 81.5, 58.3, EASTERN_PLAGUELANDS },
							minReputation = { FACTION_ARGENT_DAWN, HONORED },
							cost = {
								{ "g", 600000 },	-- 60g
							},
							lvl = 60,
							groups = {
								objective(1, {	-- 0/5 Arcane Crystal
									cost = {{ "i", 12363, 5 }},	-- 5x Arcane Crystal
								}),
								objective(2, {	-- 0/2 Nexus Crystal
									cost = {{ "i", 20725, 2 }},	-- 2x Nexus Crystal
								}),
								objective(3, {	-- 0/1 Righteous Orb
									cost = {{ "i", 12811, 1 }},	-- Righteous Orb
								}),
							},
						}),
						q(9122, {	-- The Dread Citadel - Naxxramas [Revered]
							altQuests = {
								9121,	-- The Dread Citadel - Naxxramas [Honored]
								9123,	-- The Dread Citadel - Naxxramas [Exalted]
								9378,	-- Attunement [HIDDEN QUEST TRIGGER]
							},
							qg = 16116,	-- Archmage Angela Dosantos <Brotherhood of the Light>
							coord = { 81.5, 58.3, EASTERN_PLAGUELANDS },
							minReputation = { FACTION_ARGENT_DAWN, REVERED },
							cost = {
								{ "g", 300000 },	-- 30g
							},
							lvl = 60,
							groups = {
								objective(1, {	-- 0/2 Arcane Crystal
									cost = {{ "i", 12363, 2 }},	-- 2x Arcane Crystal
								}),
								objective(2, {	-- 0/1 Nexus Crystal
									cost = {{ "i", 20725, 1 }},	-- Nexus Crystal
								}),
							},
						}),
						q(9123, {	-- The Dread Citadel - Naxxramas [Exalted]
							altQuests = {
								9121,	-- The Dread Citadel - Naxxramas [Honored]
								9122,	-- The Dread Citadel - Naxxramas [Revered]
								9378,	-- Attunement [HIDDEN QUEST TRIGGER]
							},
							qg = 16116,	-- Archmage Angela Dosantos <Brotherhood of the Light>
							coord = { 81.5, 58.3, EASTERN_PLAGUELANDS },
							minReputation = { FACTION_ARGENT_DAWN, EXALTED },
							lvl = 60,
						}),
						q(9120, {	-- The Fall of Kel'Thuzad
							qs = 22520,	-- The Phylactery of Kel'Thuzad (QS!)
							lvl = 60,
							groups = {
								i(23206),	-- Mark of the Champion
								i(23207),	-- Mark of the Champion
							},
						}),
						q(9229, {	-- The Fate of Ramaladni
							sourceQuest = 9033,	-- Echoes of War
							qg = 16112,	-- Korfax, Champion of the Light <Brotherhood of the Light>
							coord = { 81.8, 58.1, EASTERN_PLAGUELANDS },
							lvl = 60,
							groups = {
								objective(1, {	-- 0/1 Fate of Ramaladni
									provider = { "i", 22708 },	-- Fate of Ramaladni
								}),
							},
						}),
						q(9232, {	-- The Only Song I Know...
							sourceQuest = 9033,	-- Echoes of War
							qg = 16376,	-- Craftsman Wilhelm <Brotherhood of the Light>
							coord = { 81.0, 59.6, EASTERN_PLAGUELANDS },
							cost = {
								{ "g", 300000 },	-- 30g
							},
							lvl = 60,
							groups = {
								objective(1, {	-- 0/2 Frozen Rune
									cost = {{ "i", 22682, 2 }},	-- 2x Frozen Rune
								}),
								objective(2, {	-- 0/2 Essence of Water
									cost = {{ "i", 7080, 2 }},	-- 2x Essence of Water
								}),
								objective(3, {	-- 0/2 Blue Sapphire
									cost = {{ "i", 12361, 2 }},	-- 2x Blue Sapphire
								}),
								i(22700),	-- Glacial Leggings
								i(22699),	-- Icebane Leggings
								i(22702),	-- Icy Scale Leggings
								i(22701),	-- Polar Leggings
							},
						}),
					}),
					n(ZONE_DROPS, {
						i(22708),	-- Fate of Ramaladni
						i(22374),	-- Wartorn Chain Scrap
						i(22376),	-- Wartorn Cloth Scrap
						i(22373),	-- Wartorn Leather Scrap
						i(22375),	-- Wartorn Plate Scrap
						i(23055, {	-- Word of Thawing
							description = "These can be used to loot the Frozen Runes scattered around the inside of Naxxramas.",
						}),
						i(23221),	-- Misplaced Servo Arm
						i(23044),	-- Harbinger of Doom
						i(23238),	-- Stygian Buckler
						i(23664),	-- Pauldrons of Elemental Fury
						i(23667),	-- Spaulders of the Grand Crusader
						i(23226),	-- Ghoul Skin Tunic
						i(23069),	-- Necro-Knight's Garb
						i(23666),	-- Belt of the Grand Crusader
						i(23663),	-- Girdle of Elemental Fury
						i(23665),	-- Leggings of Elemental Fury
						i(23668),	-- Leggings of the Grand Crusader
						i(23237),	-- Ring of the Eternal Flame
					}),
					n(TREASURES, {
						o(181287, {	-- Frozen Rune
							description = "Use a Word of Thawing on this to collect 3-6 Frozen Runes.",
							cost = { { "i", 23055, 1 } },	-- Word of Thawing
							groups = {
								i(22682),	-- Frozen Rune
							},
						}),
					}),
					n(COMMON_BOSS_DROPS, {
						-- Helms
						-- Thaddius Only

						-- Shoulders
						i(22354, {	-- Desecrated Pauldrons
							crs = {
								16028,	-- Patchwerk
								15931,	-- Grobbulus
								15932,	-- Gluth
							},
						}),
						i(22368, {	-- Desecrated Shoulderpads
							crs = {
								16028,	-- Patchwerk
								15931,	-- Grobbulus
								15932,	-- Gluth
							},
						}),
						i(22361, {	-- Desecrated Spaulders
							crs = {
								16028,	-- Patchwerk
								15931,	-- Grobbulus
								15932,	-- Gluth
							},
						}),

						-- Chest
						-- Four Horsemen Only

						-- Bracers
						i(22369, {	-- Desecrated Bindings
							crs = {
								15956,	-- Anub'Rekhan
								15953,	-- Grand Widow Faerlina
								15932,	-- Gluth
							},
						}),
						i(22355, {	-- Desecrated Bracers
							crs = {
								15956,	-- Anub'Rekhan
								15953,	-- Grand Widow Faerlina
								15932,	-- Gluth
							},
						}),
						i(22362, {	-- Desecrated Wristguards
							crs = {
								15956,	-- Anub'Rekhan
								15953,	-- Grand Widow Faerlina
								15932,	-- Gluth
							},
						}),

						-- Gloves
						-- Maexxna Only

						-- Belts
						i(22370, {	-- Desecrated Belt
							crs = {
								15954,	-- Noth the Plaguebringer
								15936,	-- Heigan the Unclean
								15932,	-- Gluth
							},
						}),
						i(22363, {	-- Desecrated Girdle
							crs = {
								15954,	-- Noth the Plaguebringer
								15936,	-- Heigan the Unclean
								15932,	-- Gluth
							},
						}),
						i(22356, {	-- Desecrated Waistguard
							crs = {
								15954,	-- Noth the Plaguebringer
								15936,	-- Heigan the Unclean
								15932,	-- Gluth
							},
						}),

						-- Legs
						-- Loatheb Only

						-- Boots
						i(22365, {	-- Desecrated Boots
							crs = {
								16061,	-- Instructor Razuvious
								16060,	-- Gothik the Harvester
								15932,	-- Gluth
							},
						}),
						i(22358, {	-- Desecrated Sabatons
							crs = {
								16061,	-- Instructor Razuvious
								16060,	-- Gothik the Harvester
								15932,	-- Gluth
							},
						}),
						i(22372, {	-- Desecrated Sandals
							crs = {
								16061,	-- Instructor Razuvious
								16060,	-- Gothik the Harvester
								15932,	-- Gluth
							},
						}),

						i(22726, {	-- Splinter of Atiesh
							classes = { PRIEST, MAGE, WARLOCK, DRUID },
							crs = {
								15956,	-- Anub'Rekhan
								15953,	-- Grand Widow Faerlina
								15952,	-- Maexxna
								15954,	-- Noth the Plaguebringer
								15936,	-- Heigan the Unclean
								16011,	-- Loatheb
								16061,	-- Instructor Razuvious
								16060,	-- Gothik the Harvester
								16062,	-- Highlord Mograine <The Ashbringer>
								16028,	-- Patchwerk
								15931,	-- Grobbulus
								15932,	-- Gluth
								15928,	-- Thaddius
							},
						}),
					}),
					n(NAXX_ARACHNID_QUARTER, {
						icon = 135442,
						groups = {
							n(15956, {	-- Anub'Rekhan
								-- #if BEFORE WRATH
								dungeonEncounterID = 1107,	-- Anub'Rekhan
								-- #endif
								groups = {
									i(22937),	-- Gem of Nerubis
									i(22935),	-- Touch of Frost
									i(22938),	-- Cryptfiend Silk Cloak
									i(22936),	-- Wristguards of Vengeance
									i(22939),	-- Band of Unanswered Prayers
								},
							}),
							n(15953, {	-- Grand Widow Faerlina
								-- #if BEFORE WRATH
								dungeonEncounterID = 1110,	-- Grand Widow Faerlina
								-- #endif
								groups = {
									i(22942),	-- The Widow's Embrace
									i(22806),	-- Widow's Remorse
									i(22943),	-- Malice Stone Pendant
									i(22940),	-- Icebane Pauldrons
									i(22941),	-- Polar Shoulder Pads
								},
							}),
							n(15952, {	-- Maexxna
								-- #if BEFORE WRATH
								dungeonEncounterID = 1116,	-- Maexxna
								-- #endif
								groups = {
									i(22357),	-- Desecrated Gauntlets
									i(22371),	-- Desecrated Gloves
									i(22364),	-- Desecrated Handguards
									i(22804),	-- Maexxna's Fang
									i(22807),	-- Wraith Blade
									i(22947),	-- Pendant of Forgotten Names
									i(23220),	-- Crystal Webbed Robe
									i(22954),	-- Kiss of the Spider
								},
							}),
						},
					}),
					n(NAXX_PLAGUE_QUARTER, {
						icon = 136182,
						groups = {
							n(15954, {	-- Noth the Plaguebringer
								-- #if BEFORE WRATH
								dungeonEncounterID = 1117,	-- Noth the Plaguebringer
								-- #endif
								groups = {
									i(22816),	-- Hatchet of Sundered Bone
									i(23029),	-- Noth's Frigid Heart
									i(23030),	-- Cloak of the Scourge
									i(23031),	-- Band of the Inevitable
									i(23028),	-- Hailstone Band
									i(23006),	-- Libram of Light
									i(23005),	-- Totem of Flowing Water
								},
							}),
							n(15936, {	-- Heigan the Unclean
								-- #if BEFORE WRATH
								dungeonEncounterID = 1112,	-- Heigan the Unclean
								-- #endif
								groups = {
									i(23019),	-- Icebane Helmet
									i(23033),	-- Icy Scale Coif
									i(23035),	-- Preceptor's Hat
									i(23036),	-- Necklace of Necropsy
									i(23068),	-- Legplates of Carnage
								},
							}),
							n(16011, {	-- Loatheb
								-- #if BEFORE WRATH
								dungeonEncounterID = 1115,	-- Loatheb
								-- #endif
								groups = {
									i(22366),	-- Desecrated Leggings
									i(22359),	-- Desecrated Legguards
									i(22352),	-- Desecrated Legplates
									i(22800),	-- Brimstone Staff
									i(23039),	-- The Eye of Nerub
									i(23038),	-- Band of Unnatural Forces
									i(23037),	-- Ring of Spiritual Fervor
									i(23042),	-- Loatheb's Reflection
								},
							}),
						},
					}),
					n(NAXX_MILITARY_QUARTER, {
						icon = 136225,
						groups = {
							n(16365, {	-- Master Craftsman Omarion <Brotherhood of the Light>
								lore = "Omarion is an artisan blacksmithing, leatherworking, and tailoring craftsman. Unfortunately he was gravely injured inside Naxxramas and doesn't have much time left. He is willing to teach other master crafters his knowledge so it doesn't die with him.\n\nOmarion can teach the following plans and patterns to master craftsmen who have the required reputation with the Argent Dawn.",
								timeline = { ADDED_1_11_1 },
								groups = {
									i(22719, {	-- Omarion's Handbook
										description = "Non-crafters can take his handbook to Craftsman Wilhelm at Light's Hope Chapel who can make all the items as well, as long as the players provide the materials and pay a hefty fee.",
										minReputation = { FACTION_ARGENT_DAWN, REVERED },
									}),
									r(28208, {	-- Glacial Cloak (RECIPE!)
										minReputation = { FACTION_ARGENT_DAWN, EXALTED },
										requireSkill = TAILORING,
									}),
									r(28205, {	-- Glacial Gloves (RECIPE!)
										minReputation = { FACTION_ARGENT_DAWN, REVERED },
										requireSkill = TAILORING,
									}),
									r(28207, {	-- Glacial Vest (RECIPE!)
										minReputation = { FACTION_ARGENT_DAWN, EXALTED },
										requireSkill = TAILORING,
									}),
									r(28209, {	-- Glacial Wrists (RECIPE!)
										minReputation = { FACTION_ARGENT_DAWN, REVERED },
										requireSkill = TAILORING,
									}),
									r(28244, {	-- Icebane Bracers (RECIPE!)
										minReputation = { FACTION_ARGENT_DAWN, REVERED },
										requireSkill = BLACKSMITHING,
									}),
									r(28242, {	-- Icebane Breastplate (RECIPE!)
										minReputation = { FACTION_ARGENT_DAWN, EXALTED },
										requireSkill = BLACKSMITHING,
									}),
									r(28243, {	-- Icebane Gauntlets (RECIPE!)
										minReputation = { FACTION_ARGENT_DAWN, REVERED },
										requireSkill = BLACKSMITHING,
									}),
									r(28224, {	-- Icy Scale Bracers (RECIPE!)
										minReputation = { FACTION_ARGENT_DAWN, REVERED },
										requireSkill = LEATHERWORKING,
									}),
									r(28222, {	-- Icy Scale Breastplate (RECIPE!)
										minReputation = { FACTION_ARGENT_DAWN, EXALTED },
										requireSkill = LEATHERWORKING,
									}),
									r(28223, {	-- Icy Scale Gauntlets (RECIPE!)
										minReputation = { FACTION_ARGENT_DAWN, REVERED },
										requireSkill = LEATHERWORKING,
									}),
									r(28221, {	-- Polar Bracers (RECIPE!)
										minReputation = { FACTION_ARGENT_DAWN, REVERED },
										requireSkill = LEATHERWORKING,
									}),
									r(28220, {	-- Polar Gloves (RECIPE!)
										minReputation = { FACTION_ARGENT_DAWN, REVERED },
										requireSkill = LEATHERWORKING,
									}),
									r(28219, {	-- Polar Tunic (RECIPE!)
										minReputation = { FACTION_ARGENT_DAWN, EXALTED },
										requireSkill = LEATHERWORKING,
									}),
								},
							}),
							n(16061, {	-- Instructor Razuvious
								-- #if BEFORE WRATH
								dungeonEncounterID = 1113,	-- Instructor Razuvious
								-- #endif
								groups = {
									i(23014),	-- Iblis, Blade of the Fallen Seraph
									i(23009),	-- Wand of the Whispering Dead
									i(23017),	-- Veil of Eclipse
									i(23219),	-- Girdle of the Mentor
									i(23018),	-- Signet of the Fallen Defender
									i(23004),	-- Idol of Longevity
								},
							}),
							n(16060, {	-- Gothik the Harvester
								-- #if BEFORE WRATH
								dungeonEncounterID = 1109,	-- Gothik the Harvester
								-- #endif
								groups = {
									i(23032),	-- Glacial Headdress
									i(23020),	-- Polar Helmet
									i(23023),	-- Sadist's Collar
									i(23021),	-- The Soul Harvester's Bindings
									i(23073),	-- Boots of Displacement
								},
							}),
							n(THE_FOUR_HORSEMEN, {
								-- #if BEFORE WRATH
								dungeonEncounterID = 1121,	-- The Four Horsemen
								-- #endif
								qgs = {
									16062,	-- Highlord Mograine <The Ashbringer>
									16065,	-- Lady Blaumeux
									16063,	-- Sir Zeliek
									16064,	-- Thane Korth'azz
								},
								provider = { "o", 181366 },	-- Four Horsemen Chest
								modelScale = 2,
								groups = {
									i(22349),	-- Desecrated Breastplate
									i(22351),	-- Desecrated Robe
									i(22350),	-- Desecrated Tunic
									-- #if ANYCLASSIC
									i(13262, {	-- Ashbringer
										lore = "This is here so that you can quickly compare the Corrupted Ashbringer with the original Ashbringer model. It was never available to players.\n\nThis weapon was eventually turned into an Artifact weapon with an updated model for the Legion expansion for Retribution Paladins.",
										timeline = { CREATED_1_11_1 },
										collectible = false,
									}),
									-- #endif
									i(22691),	-- Corrupted Ashbringer
									i(22809),	-- Maul of the Redeemed Crusader
									i(22811),	-- Soulstring
									i(23071),	-- Leggings of Apocalypse
									i(23025),	-- Seal of the Damned
									i(23027),	-- Warmth of Forgiveness
								},
							}),
						},
					}),
					n(NAXX_CONSTRUCT_QUARTER, {
						icon = 136118,
						groups = {
							n(16028, {	-- Patchwerk
								-- #if BEFORE WRATH
								dungeonEncounterID = 1118,	-- Patchwerk
								-- #endif
								modelScale = 2,
								groups = {
									i(22815),	-- Severance
									i(22818),	-- The Plague Bearer
									i(22820),	-- Wand of Fates
									i(22960),	-- Cloak of Suturing
									i(22961),	-- Band of Reanimation
								},
							}),
							n(15931, {	-- Grobbulus
								-- #if BEFORE WRATH
								dungeonEncounterID = 1111,	-- Grobbulus
								-- #endif
								modelScale = 3,
								groups = {
									i(22803),	-- Midnight Haze
									i(22988),	-- The End of Dreams
									i(22810),	-- Toxin Injector
									i(22968),	-- Glacial Mantle
									i(22967),	-- Icy Scale Spaulders
								},
							}),
							n(15932, {	-- Gluth
								-- #if BEFORE WRATH
								dungeonEncounterID = 1108,	-- Gluth
								-- #endif
								groups = {
									i(22813),	-- Claymore of Unholy Might
									i(23075),	-- Death's Bargain
									i(22994),	-- Digested Hand of Power
									i(22981),	-- Gluth's Missing Collar
									i(22983),	-- Rime Covered Mantle
								},
							}),
							n(15928, {	-- Thaddius
								-- #if BEFORE WRATH
								dungeonEncounterID = 1120,	-- Thaddius
								-- #endif
								groups = {
									i(22367),	-- Desecrated Circlet
									i(22360),	-- Desecrated Headpiece
									i(22353),	-- Desecrated Helmet
									i(22801),	-- Spire of Twilight
									i(22808),	-- The Castigator
									i(23000),	-- Plated Abomination Ribcage
									i(23070),	-- Leggings of Polarity
									i(23001),	-- Eye of Diminution
								},
							}),
						},
					}),
					n(NAXX_UPPER_NECROPOLIS, {
						icon = 134155,
						groups = {
							n(15989, {	-- Sapphiron
								-- #if BEFORE WRATH
								dungeonEncounterID = 1119,	-- Sapphiron
								-- #endif
								modelScale = 2,
								groups = {
									i(23242),	-- Claw of the Frost Wyrm
									i(23043),	-- The Face of Death
									i(23049),	-- Sapphiron's Left Eye
									i(23048),	-- Sapphiron's Right Eye
									i(23050),	-- Cloak of the Necropolis
									i(23045),	-- Shroud of Dominion
									i(23072, {	-- Fists of the Unrelenting
										-- #if BEFORE TBC
										description = "These were made available after the TBC Prepatch.",
										-- #endif
										timeline = { CREATED_1_11_1, ADDED_2_0_1, REMOVED_3_0_2 },
									}),
									i(23047),	-- Eye of the Dead
									i(23040),	-- Glyph of Deflection
									i(23041),	-- Slayer's Crest
									i(23046),	-- The Restrained Essence of Sapphiron
									i(23549),	-- Fortitude of the Scourge
									i(23548),	-- Might of the Scourge
									i(23545),	-- Power of the Scourge
									i(23547),	-- Resilience of the Scourge
								},
							}),
							n(15990, {	-- Kel'Thuzad
								-- #if BEFORE WRATH
								dungeonEncounterID = 1114,	-- Kel'Thuzad
								-- #endif
								groups = {
									-- #if ANYCLASSIC
									ach(15335, {	-- Survivor of the Damned (Season of Mastery)
										timeline = { ADDED_1_14_3, REMOVED_1_15_0 },	-- Was only available in Season of Mastery
									}),
									-- #endif
									i(22520),	-- The Phylactery of Kel'Thuzad
									i(22733, {	-- Staff Head of Atiesh
										classes = { PRIEST, MAGE, WARLOCK, DRUID },
									}),
									i(22821),	-- Doomfinger
									i(23054),	-- Gressil, Dawn of Ruin
									i(23056),	-- Hammer of the Twisting Nether
									i(22802),	-- Kingsfall
									i(22798),	-- Might of Menethil
									i(22812),	-- Nerubian Slavemaker
									i(22799),	-- Soulseeker
									i(23577),	-- The Hungering Cold
									i(22819),	-- Shield of Condemnation
									i(23057),	-- Gem of Trapped Innocents
									i(23053),	-- Stormrage's Talisman of Seething
									i(23060),	-- Bonescythe Ring
									i(23062),	-- Frostfire Ring
									i(23063),	-- Plagueheart Ring
									i(23061),	-- Ring of Faith
									i(23066),	-- Ring of Redemption
									i(23067),	-- Ring of the Cryptstalker
									i(23059),	-- Ring of the Dreadnaught
									i(23064),	-- Ring of the Dreamwalker
									i(23065),	-- Ring of the Earthshatterer
								},
							}),
						},
					}),
			-- #if AFTER WRATH
				},
			})),
			-- #endif
		},
	}),
}
-- #if BEFORE WRATH
)
-- #endif
));
