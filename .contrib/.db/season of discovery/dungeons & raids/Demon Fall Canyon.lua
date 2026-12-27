-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

instanceroot(2784, applyclassicphase(SOD_PHASE_FOUR, {	-- Demon Fall Canyon
	gameMapID = 2784,	-- Demon Fall Canyon
	lore = "Demon Fall Canyon is historically the location of the final battle between Grom Hellscream and Mannoroth as featured in Warcraft III.",
	zoneTextAreaID = 435,	-- Demon Fall Canyon
	sourceQuest = 84384,	-- Demonic Deceptions
	provider = { "i", 228172 },	-- Shadowtooth Illusion Ward
	coord = { 84.5, 75.0, ASHENVALE },
	timeline = { ADDED_1_15_3 },
	lvl = 55,
	groups = {
		e(3023, {	-- Grimroot <The Mourning Guardian>
			dungeonEncounterID = 3023,	-- Grimroot
			creatureID = 226923,
			groups = {
				i(228082),	-- Warsong Axe
				i(228079),	-- Cloak of Leaves
				i(228080),	-- Resin Loop
				i(228081),	-- Germinating Poisonseed
				i(228083),	-- Gloaming Treeheart
				applyclassicphase(SOD_PHASE_SEVEN, i(235787, {	-- Ancient Ironwood Branch (QI!)
					timeline = { ADDED_1_15_6 },
				})),
			},
		}),
		e(3028, {	-- The Destructor's Wraith
			dungeonEncounterID = 3028,	-- Destructor's Wraith
			creatureID = 228022,
			groups = {
				i(228075),	-- Spear of Destiny
				i(228077),	-- Dreambough
				i(228074),	-- Hands of Temptation
				i(228076),	-- Burning Ring of Fire
				i(228078),	-- Accursed Chalice
				i(18665),	-- The Eye of Shadow
			},
		}),
		e(3029, {	-- Zilbagob
			dungeonEncounterID = 3029,	-- Zilbagob
			creatureID = 226922,
			groups = {
				i(228086),	-- Repurposed Shredderblade
				i(228088),	-- Shredder Operator's Dogtags
				i(228085),	-- Phaseshifted Legion Band
				i(228087),	-- Supercharged Silver Moebius
				i(228084),	-- Miniaturized Fire Extinguisher
			},
		}),
		applyclassicphase(SOD_PHASE_FIVE, e(3080, {	-- Azgaloth <Lord of the Pit>
			dungeonEncounterID = 3080,	-- Azgaloth
			creatureID = 232632,
			timeline = { ADDED_1_15_4 },
			groups = {
				i(231913),	-- Eye of the Observer
				i(231911),	-- Signet of the Legion General
				i(231910),	-- Heart of Azgaloth
				i(231912),	-- Blade of the Pit
				i(231460),	-- Planebreaker of Azgaloth
				i(4213, {	-- Grimoire of Doom
					classes = { WARLOCK },
					groups = {
						recipe(18540),	-- Ritual of Doom
					},
				}),
			},
		})),
		e(3030, {	-- Pyranis
			dungeonEncounterID = 3030,	-- Pyranis
			creatureID = 227140,
			groups = {
				i(228090),	-- Cenarion Ritual Dagger
				i(228092),	-- Druidic Mantle
				i(228091),	-- Thorned Boots
				i(228093),	-- Dark Heart of Darkness
				i(228089),	-- Woodcarved Moonstalker
			},
		}),
		e(3024, {	-- Diathorus the Seeker
			dungeonEncounterID = 3024,	-- Diathorus the Seeker
			creatureID = 227019,
			groups = {
				i(228094),	-- Dreadlord's Blade
				i(228107),	-- Fallen Huntress' Longbow
				i(228106),	-- Shield of Life and Death
				i(228104),	-- Robes of Elune
				i(228103),	-- Nathrezim's Greaves
				i(18665),	-- The Eye of Shadow
			},
		}),
		e(3031, {	-- Hellscream's Phantom
			dungeonEncounterID = 3031,	-- Hellscream's Phantom
			creatureID = 227028,
			groups = {
				i(228410),	-- Dreadblade of the Destructor
				i(228108),	-- Shadow of Gorehowl
				i(228111),	-- Mask of the Godslayer
				i(228112),	-- Nightmare Gown
				i(228109),	-- Legguards of Sacrifice
				i(228113),	-- Cold Embrace
				i(228126, {	-- Aperitive Epiphany
					classes = { PRIEST },
					groups = {
						recipe(402857),	-- Engrave Cloak - Vampiric Touch
					},
				}),
			},
		}),
	},
}));
