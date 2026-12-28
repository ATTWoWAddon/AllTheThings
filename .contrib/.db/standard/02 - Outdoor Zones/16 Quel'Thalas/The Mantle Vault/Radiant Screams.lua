---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

local RADIANT_SCREAMS = createHeader({
	readable = "Radiant Screams",
	icon = 5788297,
	questLineID = 6355,
});

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.THE_MANTLE_VAULT, {
	n(RADIANT_SCREAMS, {
		n(ACHIEVEMENTS, {
			ach(64735),	-- His Fashion Sense is Radiant
			ach(64601),	-- Radiant Screams: Bloodletting Required
			ach(64600),	-- Radiant Screams: Contaminant Eradication
			ach(64599),	-- Radiant Screams: Contaminant Quarantine
			ach(64619),	-- Radiant Screams: Debilitation Enduring
			ach(64597),	-- Radiant Screams: Fresh Incision
			ach(64598),	-- Radiant Screams: Halt the Outbreak
			ach(64618),	-- Radiant Screams: Its Name is Known
			ach(64594),	-- Radiant Screams: Memories Awoken
			ach(64602),	-- Radiant Screams: Mithridatism
			ach(64616),	-- Radiant Screams: Mitigate the Pain
			ach(64608),	-- Radiant Screams: Pain of Boils
			ach(64613),	-- Radiant Screams: Pain of Change
			ach(64610),	-- Radiant Screams: Pain of Clot
			ach(64611),	-- Radiant Screams: Pain of Fatigue
			ach(64612),	-- Radiant Screams: Pain of Hunger
			ach(64607),	-- Radiant Screams: Pain of Heights
			ach(64606),	-- Radiant Screams: Pain of Plaque
			ach(64614),	-- Radiant Screams: Pain of Self
			ach(64609),	-- Radiant Screams: Pain of Strain
			ach(64615),	-- Radiant Screams: Pain of Weakness
			ach(64605),	-- Radiant Screams: Pain of Wounds
			ach(64617, {	-- Radiant Screams: The All Purpose Medicine
				title_female(1363),	-- Scream Queen <Name>
				title_male(1364),	-- Scream King <Name>
			}),
			ach(64604),	-- Radiant Screams: The First Cut
			ach(64595),	-- Radiant Screams: Thorough Examinations
			ach(64603),	-- Radiant Screams: Underlying Condition
			ach(64596),	-- Radiant Screams: Wounds Excised
		}),
		n(VENDORS, {
			n(267987, {	-- Surveyor Drazein <Vault Integrity Analyst>
				sourceQuest = 95777,	-- These Are Earthen Resources
				coord = { 51.3, 73.0, MAP.MIDNIGHT.THE_MANTLE_VAULT },
				groups = {
					filter(BATTLE_PETS, {
						i(289499, {	-- Ruby Rockborer (PET!)
							sourceAchievement = 64616,	-- Radiant Screams: Mitigate the Pain
							cost = { { "c", VOIDLIGHT_MARL, 1000 } },
						}),
					}),
					filter(COSMETIC, {
						iensemble(290659, {	-- Ensemble: Annihilator's Armor
							sourceAchievement = 64596,	-- Radiant Screams: Wounds Excised
							cost = { { "c", VOIDLIGHT_MARL, 1500 } },
						}),
						iensemble(290658, {	-- Ensemble: Shadowlord's Vestments
							sourceAchievement = 64595,	-- Radiant Screams: Thorough Examinations
							cost = { { "c", VOIDLIGHT_MARL, 1500 } },
						}),
					}),
					n(DECOR, {
						i(292012, {	-- Azerite Crystal Cluster (DECOR!)
							sourceAchievement = 64601,	-- Radiant Screams: Bloodletting Required
							cost = { { "c", VOIDLIGHT_MARL, 150 } },
						}),
						i(292002, {	-- Azerite Crystal Rocks (DECOR!)
							sourceAchievement = 64597,	-- Radiant Screams: Fresh Incision
							cost = { { "c", VOIDLIGHT_MARL, 150 } },
						}),
						i(292004, {	-- Azerite Crystal Rubble (DECOR!)
							sourceAchievement = 64599,	-- Radiant Screams: Contaminant Quarantine
							cost = { { "c", VOIDLIGHT_MARL, 150 } },
						}),
						i(292010, {	-- Large Azerite Shards
							sourceAchievement = 64598,	-- Radiant Screams: Halt the Outbreak
							cost = { { "c", VOIDLIGHT_MARL, 250 } },
						}),
						i(291998, {	-- Large Azerite Wound (DECOR!)
							sourceAchievement = 64602,	-- Radiant Screams: Mithridatism
							cost = { { "c", VOIDLIGHT_MARL, 250 } },
						}),
						i(291996, {	-- Small Azerite Wound (DECOR!)
							sourceAchievement = 64600,	-- Radiant Screams: Contaminant Eradication
							cost = { { "c", VOIDLIGHT_MARL, 250 } },
						}),
					}),
					filter(MOUNTS, {
						i(289794, {	-- Crystalwing Screecher (MOUNT!)
							sourceAchievement = 64619,	-- Radiant Screams: Debilitation Enduring
							cost = { { "c", VOIDLIGHT_MARL, 2500 } },
						}),
						i(276461, {	-- Radiant Woundshard (MOUNT!)
							sourceAchievement = 64618,	-- Radiant Screams: Its Name is Known
							cost = { { "c", VOIDLIGHT_MARL, 2500 } },
						}),
					}),
				},
			}),
		}),
	}),
});
