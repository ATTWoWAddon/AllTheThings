-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

------ Encounter Constants ------
local HALKIAS = 2406;
local ECHELON = 2387;
local ALEEZ = 2411;
local CHAMBERLAIN = 2413;

------ EncounterToCRS ------
local EncounterToCRS = {
	[HALKIAS] = { 165408 },	-- Halkias
	[ECHELON] = { 164185 },	-- Echelon
	[ALEEZ] = { 165410 },	-- High Adjudicator Aleez
	[CHAMBERLAIN] = { 164218 },	-- Lord Chamberlain
};

------ Boss Functions ------
local InstanceHelper = CreateInstanceHelper(EncounterToCRS)
InstanceHelper.DungeonEncounterIDs = {
	[HALKIAS] = 2401,	-- Halkias, the Sin-Stained Goliath
	[ECHELON] = 2380,	-- Echelon
	[ALEEZ] = 2403,	-- High Adjudicator Aleez
	[CHAMBERLAIN] = 2381,	-- Lord Chamberlain
}
InstanceHelper.JournalEncounterIDs = {
	[HALKIAS] = 2406,	-- Halkias, the Sin-Stained Goliath
	[ECHELON] = 2387,	-- Echelon
	[ALEEZ] = 2411,	-- High Adjudicator Aleez
	[CHAMBERLAIN] = 2413,	-- Lord Chamberlain
}
local BossOnly, Difficulty =
InstanceHelper.BossOnly, InstanceHelper.Difficulty

root(ROOTS.Instances, expansion(EXPANSION.SL, {
	inst(1185, {	-- Halls of Atonement
		gameMapID = 2287,	-- Halls of Atonement
		journalInstanceID = 1185,	-- Halls of Atonement
		coord = { 78.4, 48.9, REVENDRETH },
		maps = {
			1663,	-- Halls of Atonement
			1664,	-- The Nave of Pain
			1665,	-- Sanctury of Souls
			--1734,	-- Revendreth (also on Castle Nathria; made the minilist merge both)
		},
		groups = {
			n(QUESTS, {}),	-- Do Not Remove
			Difficulty(DIFFICULTY.DUNGEON.MULTI.NORMAL_PLUS).AddGroups({
				BossOnly(HALKIAS, {
					i(181848),	-- Accelerated Cold
					i(181845),	-- Exaltation
					i(181736),	-- Flame Accretion
					i(178818),	-- Halkias's Towering Pillars
					i(178817),	-- Hood of Refracted Shadows
					i(183380),	-- Memory of a Seismic Reverberation
					i(182629),	-- Memory of the Crimson Runes
					i(178830),	-- Shardskin Sabatons
					i(178827),	-- Sin Stained
					i(246276, { timeline = { ADDED_11_2_0 } }),	-- Sinlight Shoulderpads
					i(178813),	-- Sinlight Shroud
					i(182681),	-- Vengeful Shock
					i(246273, { timeline = { ADDED_11_2_0 } }),	-- Vest of Refracted Shadows
				}),
				BossOnly(ECHELON, {
					i(246344, { timeline = { ADDED_11_2_0 } }),	-- Cursed Stone Idol
					i(183511),	-- Deeper Daggers
					i(181735),	-- Hack and Slash
					i(183487),	-- Layered Mane
					i(183349),	-- Memory of the Deeptremor Stone
					i(178825),	-- Pulsating Stoneheart
					i(182127),	-- Shake the Foundations
					i(178819),	-- Skyterror's Stonehide Leggings
					i(178815),	-- Soaring Decimator's Hauberk
					i(183184),	-- Stinging Strike
					i(178833),	-- Stonefiend Shaper's Mitts
					i(178834),	-- Stoneguardian's Morningstar
					i(178812),	-- Wing Commander's Helmet
				}),
				BossOnly(ALEEZ, {
					i(181963),	-- Blood Bond
					i(178814),	-- Breastplate of Otherworldly Influence
					i(178822),	-- Cord of the Dark Word
					i(178832),	-- Gloves of Haunting Fixation
					i(178821),	-- Mantle of Ephemeral Visages
					i(183306),	-- Memory of the Righteous Bulwark
					i(246284, { timeline = { ADDED_11_2_0 } }),	-- Nathrian Reliquary
					i(178828),	-- Nathrian Tabernacle
					i(181505),	-- Resplendent Mist
					i(178826),	-- Sunblood Amethyst
					i(181867),	-- Swift Penitence
					i(182675),	-- Untempered Dedication
				}),
				BossOnly(CHAMBERLAIN, {
					ach(14370),	-- Halls of Atonement
					i(182598),	-- Demon Muzzle
					i(181461),	-- Ice Bite
					i(183241),	-- Memory of the Dark Titan
					i(183275),	-- Memory of the Firestorm
					i(178829),	-- Nathrian Ferula
					i(178816),	-- Nathrian Usurper's Mask
					i(178820),	-- Pauldrons of Unleashed Pride
					i(183477),	-- Precise Alignment
					i(181944),	-- Resonant Words
					i(178824),	-- Signet of the False Accuser
					i(178831),	-- Slippers of Leavened Station
					i(246286, { timeline = { ADDED_11_2_0 } }),	-- Spaulders of Unleashed Pride
					i(182751),	-- Tyrant's Soul
					i(178823),	-- Waistcord of Dark Devotion
				}),
			}),
			Difficulty(DIFFICULTY.DUNGEON.MULTI.HEROIC_PLUS).AddGroups({
				BossOnly(CHAMBERLAIN, {
					ach(14410),	-- Heroic: Halls of Atonement
				}),
			}),
			Difficulty(DIFFICULTY.DUNGEON.MYTHIC).AddGroups({
				BossOnly(HALKIAS, {
					ach(14567),	-- Picking Up the Pieces
				}),
				BossOnly(ECHELON, {
					ach(14284),	-- Breaking Bad
				}),
				BossOnly(CHAMBERLAIN, {
					ach(14411),	-- Mythic: Halls of Atonement
					ach(14380),	-- Mythic: Halls of Atonement Guild Run
					ach(14352),	-- Nobody Puts Denathrius in a Corner
				}),
			}),
		},
	}),
}));
