---------------------------------------------------
--          Z O N E S       M O D U L E          --
---------------------------------------------------

-- Descriptions used by this file.
local ONLY_FROM_LAYER_OR_HIGHER_DESCRIPTION = createLocalizationString({
	readable = "Only from Layer 13 or higher",
	constant = "ONLY_FROM_LAYER_OR_HIGHER_DESCRIPTION",
	export = true,
	text = {
		en = "Only from Layer 13 or higher",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "仅从第13层或更高层掉落。",
		-- TODO: tw = "",
	},
});

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.SL, {
	m(TORGHAST, {
		n(176761, {	-- Adamant Vault
			n(COMMON_BOSS_DROPS, sharedData({ timeline = { ADDED_9_1_0 } }, {
				crs = {
					179433,	-- Vault Aegis
					176578,	-- Vault Sentinel
					179526,	-- Troz'igal the Oppressor
				},
				groups = {
					i(187093),	-- Gilded Ornamental Mantle
					i(187091),	-- Gilded Twin-Scythe Shoulders
					i(187876),	-- Saurolisk Hatchling Soul (AV)
					i(185049),	-- Saurolisk Soul (AV)
					i(187417),	-- Adamant Vaults Cell (TOY!)
					i(187081),	-- Blackflame Skull Crescent
					i(186549),	-- Gilded Darknight (PET!)
					i(187094),	-- Gilded Spike Fortresses
					i(187092),	-- Gilded Shoulder-Shields
					i(187084),	-- Jailer's Eye Crescent
					i(187025),	-- Painbringer's Back-Prison
					-- Power
					i(187186),	-- Orb of Deception
					i(187234),	-- Coalesced Power
				},
			})),
		}),
		n(COMMON_BOSS_DROPS, sharedData({ timeline = { ADDED_9_2_0 } }, {
			i(188688, {	-- Burnished Eye Crescent
				crs = {
					155945,	-- Gherus the Chained
				},
			}),
			i(188687, {	-- Burnished Skull Crescent
				crs = {
					153382,	-- Maw of the Maw
				},
			}),
			i(188686, {	-- Burnished Soul Restraint
				crs = {
					171422,	-- Arch-Suppressor Laguas
					155945,	-- Gherus the Chained
				},
			}),
			i(188700, {	-- Colossal Umbrahide Mawrat (MOUNT!)
				description = ONLY_FROM_LAYER_OR_HIGHER_DESCRIPTION,
				crs = {
					171422,	-- Arch-Suppressor Laguas
				},
			}),
		})),
		n(COMMON_BOSS_DROPS, sharedData({ timeline = { ADDED_9_1_0 } }, {
			i(187096, {	-- Adamant Vault Shoulderplates
				crs = {
					155945,	-- Gherus the Chained
				},
			}),
			i(187075, {	-- Box of Rattling Chains (TOY!)
				crs = {
					151331,	-- Cellblock Sentinel
					170418,	-- Goxul the Devourer
					157122,	-- Patrician Cromwell
					159190,	-- Synod
				},
			}),
			i(187044, {	-- Deathbringer's Epaulets
				crs = {
					151331,	-- Cellblock Sentinel
					170418,	-- Goxul the Devourer
					153382,	-- Maw of the Maw
					159190,	-- Synod
				},
			}),
			i(187030, {	-- Deathsworn Shoulderguards
				crs = {
					151329,	-- Warden Skoldus
					153174,	-- Watchers of Death
				},
			}),
			i(187039, {	-- Malleare's Stygian Pauldrons
				crs = {
					171422,	-- Arch-Suppressor Laguas
					151331,	-- Cellblock Sentinel
					153165,	-- Custodian Thonar
					170418,	-- Goxul the Devourer
					157122,	-- Patrician Cromwell
					159190,	-- Synod
				},
			}),
			i(187042, {	-- Occultist's Ornamental Gorget
				crs = {
					151331,	-- Cellblock Sentinel
					153165,	-- Custodian Thonar
					155945,	-- Gherus the Chained
					170418,	-- Goxul the Devourer
					159190,	-- Synod
					151329,	-- Warden Skoldus
				},
			}),
			i(187046, {	-- Pauldrons of Immaculate Laceration
				crs = {
					151331,	-- Cellblock Sentinel
					153382,	-- Maw of the Maw
					151329,	-- Warden Skoldus
				},
			}),
			i(187041, {	-- Shoulders of Unbreakable Demise
				crs = {
					155250,	-- Decayspeaker
					159190,	-- Synod
				},
			}),
			i(187038, {	-- Shoulders of Vehement Slicing
				crs = {
					151331,	-- Cellblock Sentinel
					157122,	-- Patrician Cromwell
					159190,	-- Synod
					159755,	-- The Grand Malleare
				},
			}),
			i(187027, {	-- Skoldus' Shoulder Skewers
				crs = {
					151331,	-- Cellblock Sentinel
					153165,	-- Custodian Thonar
					170418,	-- Goxul the Devourer
					159190,	-- Synod
					151329,	-- Warden Skoldus
				},
			}),
			i(187032, {	-- Spaulders of Prophetic Death
				crs = {
					151331,	-- Cellblock Sentinel
					170418,	-- Goxul the Devourer
					151329,	-- Warden Skoldus
					159190,	-- Synod
				},
			}),
			i(187043, {	-- Spiked Citadel Shoulderguards
				crs = {
					151331,	-- Cellblock Sentinel
					153165,	-- Custodian Thonar
					155250,	-- Decayspeaker
					170418,	-- Goxul the Devourer
					159190,	-- Synod
					159755,	-- The Grand Malleare
					151329,	-- Warden Skoldus
				},
			}),
			i(187031, {	-- Towering Mantle of the Maw
				crs = {
					153165,	-- Custodian Thonar
					169859,	-- Observer Zelgar <The Third Eye>
				},
			}),
			i(187040, {	-- Twin-Scythe Spaulders
				crs = {
					169859,	-- Observer Zelgar
				},
			}),
			i(187045, {	-- Veiled Tormentor's Mantle
				crs = {
					151331,	-- Cellblock Sentinel
					153165,	-- Custodian Thonar
					159190,	-- Synod
					151329,	-- Warden Skoldus
				},
			}),
		})),
		n(COMMON_BOSS_DROPS, {
			currency(1828),	-- Soul Ash
			i(183193, {	-- Ashen Chomper (PET!)
				crs = {
					151331,	-- Cellblock Sentinel
					153165,	-- Custodian Thonar
					151329,	-- Warden Skoldus
				},
			}),
			i(183192, {	-- Frenzied Mawrat (PET!)
				crs = {
					151331,	-- Cellblock Sentinel
					153165,	-- Custodian Thonar
					151329,	-- Warden Skoldus
				},
			}),
			i(183116, {	-- Hissing Deathroach (PET!)
				crs = {
					156239,	-- Dark Ascended Corrus
					155250,	-- Decayspeaker
					155251,	-- Elder Longbranch
				},
			}),
			i(183191, {	-- Maw Crawler (PET!)
				crs = {
					153165,	-- Custodian Thonar
					155945,	-- Gherus the Chained
					153451,	-- Kosarus the Fallen
					169859,	-- Observer Zelgar
					156015,	-- Writhing Soulmass
				},
			}),
			i(183194, {	-- Maw Stalker (PET!)
				crs = {
					171422,	-- Arch-Suppressor Laguas
					151331,	-- Cellblock Sentinel
					169859,	-- Observer Zelgar
					159755,	-- The Grand Malleare
				},
			}),
			i(183117, {	-- Severs (PET!)
				crs = {
					171422,	-- Arch-Suppressor Laguas
					155945,	-- Gherus the Chained
					170418,	-- Goxul the Devourer
					157122,	-- Patrician Cromwell
					159190,	-- Synod
				},
			}),
			i(178585),	-- The Forgotten Key (QI!)
			i(183195, {	-- Torghast Lurker (PET!)
				crs = {
					153011,	-- Binder Baritas
					170418,	-- Goxul the Devourer
					153382,	-- Maw of the Maw
					152995,	-- Warden of Souls
					153174,	-- Watchers of Death
				},
			}),
			i(183115, {	-- Tower Deathroach (PET!)
				crs = {
					156239,	-- Dark Ascended Corrus
					155250,	-- Decayspeaker
					155251,	-- Elder Longbranch
				},
			}),
		}),
	}),
}));
