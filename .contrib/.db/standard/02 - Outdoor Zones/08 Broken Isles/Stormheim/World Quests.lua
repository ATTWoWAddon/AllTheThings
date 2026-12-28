---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(BROKEN_ISLES, STORMHEIM, {
	n(WORLD_QUESTS, sharedData({
		isWorldQuest = true,
	},{
		q(43964),	-- A Jarl's Feast
		petbattle(q(42067)),	-- All Howl, No Bite
		petbattle(q(41948)),	-- All Pets Go to Heaven
		q(45439),	-- An Invasion of... Murlocs? (Invasion wq)
		q(43951),	-- An Overdue Debt
		q(41443, {	-- Ancient Leystone Deposits
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/10 Ancient Leystone Ore
					provider = { "i", 141243 },	-- Ancient Leystone Ore
				}),
			},
		}),
		q(46006),	-- Arkuthaz (invasion WQ)
		q(41451),	-- Assault on Hrydshal
		q(46008),	-- Balnazoth (Invasion WQ)
		q(42025, {	-- Bareback Brawl
			objective(1, {	-- 0/100% Conquer Beasts or Slay Enemies
				providers = {
					{ "n", 107020 },	-- Storm's Reach Cliffwalker
					{ "n", 109942 },	-- Storm's Reach Greatstag
					{ "n", 109994 },	-- Stormtalon
					{ "n", 107463 },	-- Storm's Reach Worg
					{ "n", 109967 },	-- Storm's Reach Warbear
				},
			}),
			ach(11476),	-- Saddle Sore
		}),
		q(45072),	-- Barrels o' Fun
		petbattle(q(41935)),	-- Beasts of Burden
		q(46010),	-- Bonecrusher Korgolath (Invasion wq)
		q(41534, {	-- Brambly Fjarnskaggl
			requireSkill = HERBALISM,
			groups = {
				objective(1, {	-- 0/10 Brambly Fjarnskaggl
					provider = { "i", 140959 },	-- Brambly Fjarnskaggl
				}),
			},
		}),
		q(41490, {	-- Brimstone Destroyer
			requireSkill = MINING,
			sym = SYM.LEGION.LEGION_MINING_INFERNAL_BRIMSTONE_R3,	-- Infernal Brimstone [Rank 3]
		}),
		q(41489, {	-- Brimstone Destroyer
			requireSkill = MINING,
			sym = SYM.LEGION.LEGION_MINING_INFERNAL_BRIMSTONE_R3,	-- Infernal Brimstone [Rank 3]
		}),
		q(41488, {	-- Brimstone Destroyer
			requireSkill = MINING,
			sym = SYM.LEGION.LEGION_MINING_INFERNAL_BRIMSTONE_R3,	-- Infernal Brimstone [Rank 3]
		}),
		q(41938),	-- Brothers of Skovald
		q(46011),	-- Colossal Infernal (Invasion wq)
		q(46216, {	-- Congealed Corruption (Invasion WQ)
			groups = {
				objective(1, {	-- 0/12 Fel Reaver Core Fragment
					providers = {
						{ "i", 144402 },	-- Fel Reaver Core Fragment
						{ "o", 267929 },	-- Salvage Sack
					},
					coord = { 31.2, 32.8, STORMHEIM },
					crs = {
						119066,	-- Fragmented Felblight
						119070,	-- Congealed Felblight
						119123,	-- Amorphius
					},
				}),
				objective(2, {	-- 0/10 Demons slain
					providers = {
						{ "n", 119143 },	-- Filthy Scavenger
						{ "n", 119155 },	-- Felbound Guardian
						{ "n", 119123 },	-- Amorphius
					},
					coords = {
						{ 31.2, 32.8, STORMHEIM },
						{ 31.4, 32.8, STORMHEIM },
						{ 30.6, 32.8, STORMHEIM },
					},
				}),
			},
		}),
		q(41950),	-- Cry More Thunder!
		q(46179),	-- Crushing the Legion (Invasion WQ)
		q(43745),	-- Culling the Storm
		q(42820),	-- DANGER: Aegir Wavecrusher
		q(42861),	-- DANGER: Boulderfall, the Eroded
		q(42864),	-- DANGER: Captain Dargun
		q(42785),	-- DANGER: Den Mother Ylva
		q(42806),	-- DANGER: Fjorlag, the Grave's Chill (rare wq)
		q(42798),	-- DANGER: Huntress Estrid (rare wq)
		q(42964),	-- DANGER: Lagertha
		q(42963),	-- DANGER: Rulf Bonesnapper (rare wq)
		q(42991),	-- DANGER: Runeseer Sigvid (rare wq)
		q(42953),	-- DANGER: Soulbinder Halldora (rare wq)
		q(41444, {	-- Dark Leystone Deposits
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/10 Dark Leystone Ore
					provider = { "i", 141244 },	-- Dark Leystone Ore
				}),
			},
		}),
		q(41459, {	-- Dense Leystone Outcropping
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/1 Dense Leystone Ore
					provider = { "i", 141242 },	-- Dense Leystone Ore
				}),
			},
		}),
		q(43710),	-- Dark Runes
		q(44893),	-- Direbeak Swarm!
		q(41794, {	-- Drakestalker
			objective(1, {	-- 0/30 Stormwing Scale
				provider = { "i", 136369 },	-- Stormwing Scale
				crs = {
					99223,	-- Adult Squallhunter <Brood of Nithogg>
					107258,	-- Juvenile Squallhunter <Brood of Nithogg>
					107469,	-- Rampaging Squallhunter <Brood of Nithogg>
				},
			}),
		}),
		q(42173),	-- Electrosnack
		q(43772),	-- Enigmatic
		q(45786),	-- Feast of the Hounds (Invasion WQ)
		q(46012),	-- Fel Commander Urgoz (Invasion wq)
		q(41570, {	-- Felhide
			requireSkill = SKINNING,
		}),
		q(41569, {	-- Felhide
			requireSkill = SKINNING,
		}),
		q(41568, {	-- Felhide
			requireSkill = SKINNING,
		}),
		q(41520, {	-- Felwort
			requireSkill = HERBALISM,
		}),
		q(41521, {	-- Felwort
			requireSkill = HERBALISM,
		}),
		q(41519, {	-- Felwort
			requireSkill = HERBALISM,
		}),
		q(46013),	-- Firecaller Rok'duun (Invasion wq)
		q(41296, {	-- Fjarnskaggl Cluster
			requireSkill = HERBALISM,
		}),
		q(41547, {	-- Fjarnskaggl Cluster
			requireSkill = HERBALISM,
		}),
		q(41299, {	-- Flourishing Fjarnskaggl
			requireSkill = HERBALISM,
			groups = {
				objective(1, {	-- 0/10 Flourishing Fjarnskaggl
					provider = { "i", 140958 },	-- Flourishing Fjarnskaggl
				}),
			},
		}),
		q(46014),	-- Gelthrog (Invasion WQ)
		q(41427),	-- Get Vrekt
		q(42004),	-- Ghostship
		q(44923),	-- Helarjar Landing: Vrekt
		q(41614, {	-- Huge Stormrays
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/10 Huge Stormray
					provider = { "i", 134571 },	-- Huge Stormray
				}),
			},
		}),
		q(41275, {	-- Huge Stormrays
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/10 Huge Stormray
					provider = { "i", 134571 },	-- Huge Stormray
				}),
			},
		}),
		q(41615, {	-- Huge Stormrays
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/10 Huge Stormray
					provider = { "i", 134571 },	-- Huge Stormray
				}),
			},
		}),
		q(46015),	-- Idra'zuul (Invasion wq)
		petbattle(q(41944)),	-- Jarrun's Ladder
		q(43769),	-- Ley Race
		q(41505, {	-- Leystone Basilisks
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/60 Leystone-Encrusted Spike
					provider = { "i", 134104 },	-- Leystone-Encrusted Spike
				}),
			},
		}),
		q(41506, {	-- Leystone Basilisks
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/60 Leystone-Encrusted Spike
					provider = { "i", 134104 },	-- Leystone-Encrusted Spike
				}),
			},
		}),
		q(41507, {	-- Leystone Basilisks
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/60 Leystone-Encrusted Spike
					provider = { "i", 134104 },	-- Leystone-Encrusted Spike
				}),
			},
		}),
		q(45049),	-- Like the Wind
		q(41602, {	-- Lively Stormrays
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/10 Lively Stormray
					provider = { "i", 134570 },	-- Lively Stormray
				}),
			},
		}),
		q(41274, {	-- Lively Stormrays
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/10 Lively Stormray
					provider = { "i", 134570 },	-- Lively Stormray
				}),
			},
		}),
		q(41603, {	-- Lively Stormrays
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/10 Lively Stormray
					provider = { "i", 134570 },	-- Lively Stormray
				}),
			},
		}),
		q(46016),	-- Magdrezoth (Invasion wq)
		petbattle(q(40278)),	-- My Beasts's Bidding
		q(44943),	-- Now That's Just Clawful!
		petbattle(q(41958)),	-- Oh, Ominitron
		q(43751, {	-- Oh, Ship! (A)
			races = ALLIANCE_ONLY,
			groups = {
				objective(2, {	-- 0/1 Dread-Captain Graham slain
					provider = { "n", 111760 },	-- Dread-Captain Graham <Captain of the Deathbringer>
					coord = { 54.6, 65.4, STORMHEIM },
				}),
			},
		}),
		q(43752, {	-- Oh, Ship! (H)
			races = HORDE_ONLY,
			groups = {
				objective(2, {	-- 0/1 Captain Nuthals slain
					provider = { "n", 111455 },	-- Captain Nuthals <Gilneas Brigade>
					coord = { 44.8, 15.4, STORMHEIM },
				}),
			},
		}),
		q(41340, {	-- Perfect Storm Drake Scale
			requireSkill = SKINNING,
			groups = {
				objective(1, {	-- 0/12 Perfect Storm Drake Scale
					provider = { "i", 134814 },	-- Perfect Storm Drake Scale
				}),
			},
		}),
		q(43786),	-- Pesty Nests
		q(41535, {	-- Prickly Fjarnskaggl
			requireSkill = HERBALISM,
			groups = {
				objective(1, {	-- 0/10 Prickly Fjarnskaggl
					provider = { "i", 140960 },	-- Prickly Fjarnskaggl
				}),
			},
		}),
		q(41460, {	-- Primal Leystone Outcropping
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/1 Primal Leystone Ore
					provider = { "i", 141245 },	-- Primal Leystone Ore
				}),
			},
		}),
		q(41536, {	-- Pungent Fjarnskaggl
			requireSkill = HERBALISM,
			groups = {
				objective(1, {	-- 0/10 Pungent Fjarnskaggl
					provider = { "i", 140961 },	-- Pungent Fjarnskaggl
				}),
			},
		}),
		q(41925),	-- Razing Hel
		q(42177),	-- Reclaiming Morheim
		q(41926),	-- Returning Champion
		q(42176),	-- Rise of Skovald
		q(41276, {	-- Rocket Boot Fishing
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/1 Get Rocket Boots from Pazzo Gimbletorque
					provider = { "n", 111617 },	-- Pazzo Gimbletorque
					coord = { 77.0, 54.0, STORMHEIM },
				}),
				objective(2, {	-- 0/10 East Ocean Barracuda
					provider = { "i", 134572 },	-- East Ocean Barracuda
				}),
			},
		}),
		q(41927),	-- Ruining the Runewood
		q(43722),	-- Sacred Bones
		q(46017),	-- Shel'drozul (Invasion wq)
		q(42178),	-- Shock Absorber
		q(41300, {	-- Singed Fjarnskaggl
			requireSkill = HERBALISM,
			groups = {
				objective(1, {	-- 0/10 Singed Fjarnskaggl
					provider = { "i", 135500 },	-- Singed Fjarnskaggl
				}),
			},
		}),
		q(41555, {	-- Slab of Bacon
			requireSkill = COOKING,
			groups = {
				objective(1, {	-- 0/1 Thick Slab of Bacon
					provider = { "i", 135511 },	-- Thick Slab of Bacon
					crs = {
						103681,	-- Well-Fed Ironhorn Bull
						103784,	-- Well-Fed Lion Seal
						103785,	-- Well-Fed Bear
						103786,	-- Well-Fed Musken
						103787,	-- Baconlisk
					},
				}),
			},
		}),
		q(41556, {	-- Slab of Bacon
			requireSkill = COOKING,
			groups = {
				objective(1, {	-- 0/1 Thick Slab of Bacon
					provider = { "i", 135511 },	-- Thick Slab of Bacon
					crs = {
						103681,	-- Well-Fed Ironhorn Bull
						103784,	-- Well-Fed Lion Seal
						103785,	-- Well-Fed Bear
						103786,	-- Well-Fed Musken
						103787,	-- Baconlisk
					},
				}),
			},
		}),
		q(41261, {	-- Slab of Bacon
			requireSkill = COOKING,
			groups = {
				objective(1, {	-- 0/1 Thick Slab of Bacon
					provider = { "i", 135511 },	-- Thick Slab of Bacon
					crs = {
						103681,	-- Well-Fed Ironhorn Bull
						103784,	-- Well-Fed Lion Seal
						103785,	-- Well-Fed Bear
						103786,	-- Well-Fed Musken
						103787,	-- Baconlisk
					},
				}),
			},
		}),
		q(41278, {	-- Slippery Stormrays
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/1 Boom Bait
					providers = {
						{ "i", 135496 },	-- Boom Bait
						{ "o", 247875 },	-- Boom Bait
					},
				}),
				objective(2, {	-- 0/24 Stunned Stormray
					provider = { "i", 135489 },	-- Stunned Stormray
				}),
			},
		}),
		q(41343, {	-- Solid Crabshell Fragment
			requireSkill = SKINNING,
			groups = {
				objective(1, {	-- 0/12 Solid Crabshell Fragment
					provider = { "i", 134817 },	-- Solid Crabshell Fragment
				}),
			},
		}),
		q(45390),	-- Souls of the Vrykul (Invasion WQ)
		q(43827, {	-- Stormwing the Portals
			i(129161),	-- Stormforged Horn (QI!)
		}),
		q(41445, {	-- Stormy Leystone Deposits
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/10 Stormy Leystone Ore
					provider = { "i", 141240 },	-- Stormy Leystone Ore
				}),
			},
		}),
		q(41442, {	-- Striking Leystone Deposits
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/10 Striking Leystone Ore
					provider = { "i", 141235 },	-- Striking Leystone Ore
				}),
			},
		}),
		q(41298),	-- Supplies Needed: Fjarnskaggl
		q(41317),	-- Supplies Needed: Leystone
		q(41345),	-- Supplies Needed: Stormscales
		q(41984),	-- The Creeping Mists
		q(41949),	-- The Drekirjar Return
		q(43721),	-- The Helarjar Have Surfaced
		q(42013),	-- The Helmouth
		q(43771),	-- The Magic of Flight
		q(46264),	-- Their Eyes Are Upon Us (Invasion wq)
		q(46021),	-- Thel'draz (Invasion wq)
		q(41342, {	-- Thick Bear Hide
			requireSkill = SKINNING,
			groups = {
				objective(1, {	-- 0/12 Thick Bear Hide
					provider = { "i", 134816 },	-- Thick Bear Hide
				}),
			},
		}),
		q(42183, {	-- To Battle! (A)
			races = ALLIANCE_ONLY,
			groups = {
				objective(1, {	-- 0/10 Dread-Rider forsaken slain
					providers = {
						{ "n", 93987 },	-- Apothecary Curseheart <Royal Apothecary Society>
						{ "n", 94337 },	-- Dread-Rider Plaguebringer
						{ "n", 95073 },	-- Forsaken Dreadwing
						{ "n", 109640 },	-- Dread-Rider Plaguebringer
						{ "n", 93988 },	-- Enthralled Remains <Apothecary Curseheart's Companion>
					},
				}),
			},
		}),
		q(42182, {	-- To Battle! (H)
			races = HORDE_ONLY,
			groups = {
				objective(1, {	-- 0/10 Greywatch slain
					providers = {
						{ "n", 93860 },	-- Greywatch Infiltrator <Gilneas Brigade>
						{ "n", 94825 },	-- Greywatch Infiltrator <Gilneas Brigade>
						{ "n", 109635 },	-- Greywatch Saboteur <Gilneas Brigade>
						{ "n", 94614 },	-- Greywatch Saboteur <Gilneas Brigade>
						{ "n", 109633 },	-- Greywatch Infiltrator <Gilneas Brigade>
					},
				}),
			},
		}),
		q(41930),	-- Valor Calls
		q(41666, {	-- Vantus Rune Work Order: Nythendra
			requireSkill = INSCRIPTION,
			groups = {
				objective(1, {	-- 0/1 Vantus Rune: Nythendra
					provider = { "i", 128988 },	-- Vantus Rune: Nythendra
				}),
				i(137768),	-- Vantus Rune Technique: Nythendra [Rank 3] (RECIPE!)
			},
		}),
		q(43963, {	-- Vampirates!
			objective(1, {	-- 0/10 Empowered Runestone
				provider = { "i", 140277 },	-- Empowered Runestone
				crs = {
					108029,	-- Plundering Corsair <The Red Blade>
					108030,	-- Blood-Crazed Swashbuckler <The Red Blade>
					108032,	-- Captain Broketooth <The Red Blade>
				},
			}),
			i(140294),	-- Cursed Clothing (QI!)
			i(140285),	-- Family Blade (QI!)
		}),
		q(43454),	-- WANTED: Egyl the Enduring
		q(43620),	-- WANTED: Egyl the Enduring (rare wq)
		q(43434),	-- WANTED: Fathnyr
		q(43621),	-- WANTED: Fathnyr (rare wq)
		q(43436),	-- WANTED: Glimar Ironfist
		q(43622),	-- WANTED: Glimar Ironfist (rare wq)
		q(43453),	-- WANTED: Hannval the Butcher
		q(43623),	-- WANTED: Hannval the Butcher (rare wq)
		q(43452),	-- WANTED: Isel the Hammer
		q(43624),	-- WANTED: Isel the Hammer (rare wq)
		q(43438),	-- WANTED: Nameless King
		q(43625),	-- WANTED: Nameless King (rare wq)
		q(43437),	-- WANTED: Thane Irglov
		q(43626),	-- WANTED: Thane Irglov (rare wq)
		q(43450),	-- WANTED: Tiptog the Lost
		q(43627),	-- WANTED: Tiptog the Lost (rare wq)
		q(43451),	-- WANTED: Urgev the Flayer
		q(43628),	-- WANTED: Urgev the Flayer (rare wq)
		q(43599, {	-- Warden Tower Assault: Blackhawk's Bulwark [A]
			races = ALLIANCE_ONLY,
			groups = {
				objective(1, {	-- 0/100% Kill Horde Forces or Players
					providers = {
						{ "n", 103210 },	-- Forsaken Defender <Queensguard>
						{ "n", 103245 },	-- Forsaken Befouler <Queensguard>
						{ "n", 103446 },	-- Forsaken Frostflinger <Queensguard>
						{ "n", 117942 },	-- Fallen Befouler <Queensguard>
						{ "n", 103215 },	-- Forsaken Deathwarder <Queensguard>
						{ "n", 103307 },	-- Forsaken Plaguebringer <Queensguard>
						{ "n", 103449 },	-- Forsaken Coldwitch <Queensguard>
						{ "n", 103729 },	-- Forsaken Archer <Queensguard>
						{ "n", 117943 },	-- Fallen Frostflinger <Queensguard>
						{ "n", 103218 },	-- Forsaken Deceiver <Queensguard>
						{ "n", 103430 },	-- Festering Abomination <Queensguard>
						{ "n", 103453 },	-- Forsaken Rector <Queensguard>
					},
				}),
			},
		}),
		q(43598, {	-- Warden Tower Assault: Blackhawk's Bulwark (H)
			races = HORDE_ONLY,
			groups = {
				objective(1, {	-- 0/100% Kill Alliance Forces or Players
					providers = {
						{ "n", 102864 },	-- Gilnean Protector <Gilneas Brigade>
						{ "n", 102868 },	-- Gilnean Armsman <Gilneas Brigade>
						{ "n", 102873 },	-- Gilnean Cleric <Gilneas Brigade>
						{ "n", 102877 },	-- Gilnean Feralheart <Gilneas Brigade>
						{ "n", 117936 },	-- Fallen Feralheart <Gilneas Brigade>
						{ "n", 102865 },	-- Gilnean Shieldwarder <Gilneas Brigade>
						{ "n", 102869 },	-- Gilnean Warmonger <Gilneas Brigade>
						{ "n", 102874 },	-- Gilnean Lightbearer <Gilneas Brigade>
						{ "n", 102878 },	-- Gilnean Wildsoul <Gilneas Brigade>
						{ "n", 117937 },	-- Fallen Armsman <Gilneas Brigade>
						{ "n", 102866 },	-- Gilnean Swiftclaw <Gilneas Brigade>
						{ "n", 102871 },	-- Gilnean Shotgunner <Gilneas Brigade>
					},
				}),
			},
		}),
		q(43601, {	-- Warden Tower Assault: Whisperwind's Citadel [A]
			races = ALLIANCE_ONLY,
			groups = {
				objective(1, {	-- 0/100% Kill Horde Forces or Players
					providers = {
						{ "n", 103210 },	-- Forsaken Defender <Queensguard>
						{ "n", 103245 },	-- Forsaken Befouler <Queensguard>
						{ "n", 103446 },	-- Forsaken Frostflinger <Queensguard>
						{ "n", 117942 },	-- Fallen Befouler <Queensguard>
						{ "n", 103215 },	-- Forsaken Deathwarder <Queensguard>
						{ "n", 103307 },	-- Forsaken Plaguebringer <Queensguard>
						{ "n", 103449 },	-- Forsaken Coldwitch <Queensguard>
						{ "n", 103729 },	-- Forsaken Archer <Queensguard>
						{ "n", 117943 },	-- Fallen Frostflinger <Queensguard>
						{ "n", 103218 },	-- Forsaken Deceiver <Queensguard>
						{ "n", 103430 },	-- Festering Abomination <Queensguard>
						{ "n", 103453 },	-- Forsaken Rector <Queensguard>
					},
				}),
			},
		}),
		q(43600, {	-- Warden Tower Assault: Whisperwind's Citadel (H)
			races = HORDE_ONLY,
			groups = {
				objective(1, {	-- 0/100% Kill Alliance Forces or Players
					providers = {
						{ "n", 102864 },	-- Gilnean Protector <Gilneas Brigade>
						{ "n", 102868 },	-- Gilnean Armsman <Gilneas Brigade>
						{ "n", 102873 },	-- Gilnean Cleric <Gilneas Brigade>
						{ "n", 102877 },	-- Gilnean Feralheart <Gilneas Brigade>
						{ "n", 117936 },	-- Fallen Feralheart <Gilneas Brigade>
						{ "n", 102865 },	-- Gilnean Shieldwarder <Gilneas Brigade>
						{ "n", 102869 },	-- Gilnean Warmonger <Gilneas Brigade>
						{ "n", 102874 },	-- Gilnean Lightbearer <Gilneas Brigade>
						{ "n", 102878 },	-- Gilnean Wildsoul <Gilneas Brigade>
						{ "n", 117937 },	-- Fallen Armsman <Gilneas Brigade>
						{ "n", 102866 },	-- Gilnean Swiftclaw <Gilneas Brigade>
						{ "n", 102871 },	-- Gilnean Shotgunner <Gilneas Brigade>
					},
				}),
			},
		}),
		q(41497, {	-- Wild Leystone Seams
			isWorldQuest = true,
			groups = {
				objective(1, {	-- 0/6 Wild Leystone Ore
					provider = { "i", 141241 },	-- Wild Leystone Ore
				}),
			},
		}),
		q(41678, {	-- Work Order: Gunpack
			requireSkill = ENGINEERING,
			groups = {
				objective(1, {	-- 0/1 Gunpack
					provider = { "i", 132513 },	-- Gunpack
				}),
				i(137722),	-- Schematic: Gunpack [Rank 3] (RECIPE!)
			},
		}),
		q(41636, {	-- Work Order: Leystone Breastplate
			requireSkill = BLACKSMITHING,
			groups = {
				objective(1, {	-- 0/1 Leystone Breastplate
					provider = { "i", 123891 },	-- Leystone Breastplate
				}),
				i(123939),	-- Plans: Leystone Breastplate [Rank 3] (RECIPE!)
			},
		}),
		q(41654, {	-- Work Order: Queen's Opal Loop
			requireSkill = JEWELCRAFTING,
			groups = {
				objective(1, {	-- 0/1 Queen's Opal Loop
					provider = { "i", 136711 },	-- Queen's Opal Loop
				}),
				i(137865),	-- Design: Queen's Opal Loop [Rank 3] (RECIPE!)
			},
		}),
		q(41297, {	-- Work Order: Fjarnskaggl
			requireSkill = HERBALISM,
			groups = {
				objective(1, {	-- 0/40 Fjarnskaggl
					provider = { "i", 124104 },	-- Fjarnskaggl
				}),
			},
		}),
		q(41313, {	-- Work Order: Leystone
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/40 Leystone Ore
					provider = { "i", 123918 },	-- Leystone Ore
					crs = {
						103514,	-- Leystone Basilisk
						104877,	-- Leystone Basilisk
					},
				}),
			},
		}),
		q(41648, {	-- Work Order: Silkweave Bracers
			requireSkill = TAILORING,
			groups = {
				objective(1, {	-- 0/1 Silkweave Bracers
					provider = { "i", 126994 },	-- Silkweave Bracers
				}),
				i(137961),	-- Pattern: Silkweave Bracers [Rank 3] (RECIPE!)
			},
		}),
		q(41660, {	-- Work Order: Skaggldrynk
			requireSkill = ALCHEMY,
			groups = {
				objective(1, {	-- 0/5 Skaggldrynk
					provider = { "i", 127840 },	-- Skaggldrynk
				}),
				i(127923),	-- Recipe: Skaggldrynk [Rank 2] (RECIPE!)
			},
		}),
		q(41277, {	-- Work Order: Stormrays
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/40 Stormray
					provider = { "i", 124110 },	-- Stormray
					crs = {
						178133,	-- Murkbrine Wavejumper
						178139,	-- Murkbrine Shellcrusher
						178141,	-- Murkbrine Scalebinder
						178142,	-- Murkbrine Fishmancer
						178163,	-- Murkbrine Shorerunner
					},
				}),
			},
		}),
		q(41344, {	-- Work Order: Stormscales
			requireSkill = SKINNING,
			groups = {
				objective(1, {	-- 0/40 Stormscale
					provider = { "i", 124115 },	-- Stormscale
					crs = {
						107258,	-- Juvenile Squallhunter <Brood of Nithogg>
						107667,	-- Crimson Rockshell
						111387,	-- Deep Water Clacker
					},
				}),
			},
		}),
		q(41642, {	-- Work Order: Warhide Footpads
			requireSkill = LEATHERWORKING,
			groups = {
				objective(1, {	-- 0/1 Warhide Footpads
					provider = { "i", 128877 },	-- Warhide Footpads
				}),
				i(137880),	-- Pattern: Warhide Footpads [Rank 3] (RECIPE!)
			},
		}),
		q(41672, {	-- Work Order: Word of Haste
			requireSkill = ENCHANTING,
			groups = {
				objective(1, {	-- 0/1 Enchant Ring - Word of Haste
					provider = { "i", 128538 },	-- Enchant Ring - Word of Haste
				}),
				i(128597),	-- Formula: Enchant Ring - Word of Haste [Rank 3] (RECIPE!)
			},
		}),
		q(41936),	-- You Have Been Challenged
	})),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.LEGION, {
	m(BROKEN_ISLES, {
		m(STORMHEIM, {
			n(WORLD_QUESTS, {
				q(44880),	-- Stormheim - WQ rare: Direbeak Matriarch
				q(45507),	-- Stormheim - WQ rare: Fjorlag
				q(42721),	-- Stormheim - WQ rare: Urgev the Flaye
			}),
		}),
	}),
}));
