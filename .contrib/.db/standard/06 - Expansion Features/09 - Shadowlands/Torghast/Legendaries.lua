---------------------------------------------------
--          Z O N E S       M O D U L E          --
---------------------------------------------------

-- Descriptions used by this file.
local THESE_MEMORIES_ONLY_DROP_FROM_LAYER_OR_ABOVE_DESCRIPTION = createLocalizationString({
	readable = "These memories only drop from Layer 3 or above, except for Phantasma Lure.",
	constant = "THESE_MEMORIES_ONLY_DROP_FROM_LAYER_OR_ABOVE_DESCRIPTION",
	export = true,
	text = {
		en = "These memories only drop from Layer 3 or above, except for Phantasma Lure.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "除幻影诱饵外，这些回忆仅从第3层或更高层掉落。",
		-- TODO: tw = "",
	},
});
local THIS_MEMORY_IS_THE_ONLY_EXCEPTION_AND_WILL_DESCRIPTION = createLocalizationString({
	readable = "This memory is the only exception and will only drop from Layer 6 or above.",
	constant = "THIS_MEMORY_IS_THE_ONLY_EXCEPTION_AND_WILL_DESCRIPTION",
	export = true,
	text = {
		en = "This memory is the only exception and will only drop from Layer 6 or above.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "此回忆是唯一的例外，仅从第6层或更高层掉落。",
		-- TODO: tw = "",
	},
});

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.SL, {
	m(TORGHAST, {
		SL_Legendaries({
			description = THESE_MEMORIES_ONLY_DROP_FROM_LAYER_OR_ABOVE_DESCRIPTION,
			groups = {
				i(183247, {	-- Memory of a Stable Phantasma Lure
					description = THIS_MEMORY_IS_THE_ONLY_EXCEPTION_AND_WILL_DESCRIPTION,
				}),
				header(HEADERS.Achievement, 14463, {	-- Skoldus Hall
					icon = 2178518,
					groups = {
						i(182634),	-- Memory of a Frozen Champion's Rage
						i(183221),	-- Memory of the Dark Flame Spirit
						i(183226),	-- Memory of the Balance of All Things
						i(183254),	-- Memory of a Dire Command
						i(183270),	-- Memory of an Arcane Bombardment
						i(183292),	-- Memory of Clouded Focus
						i(183342),	-- Memory of Akaari's Soul Fragment
						i(183359),	-- Memory of Jonat
						i(183364),	-- Memory of Sacrolash's Dark Strike
						i(183383),	-- Memory of an Enduring Blow
					},
				}),
				header(HEADERS.Achievement, 14473, {	-- Fracture Chambers
					icon = 1392920,
					groups = {
						i(182640),	-- Memory of a Reanimated Shambler
						i(183217),	-- Memory of my Darker Nature
						i(183239),	-- Memory of an Unending Growth
						i(183263),	-- Memory of Poisonous Injectors
						i(183291),	-- Memory of Yu'lon
						i(183307),	-- Memory of a Holy Sigil
						i(183327),	-- Memory of the Painbreaker Psalm
						i(183343),	-- Memory of the Deathly Shadows
						i(183351),	-- Memory of an Elemental Equilibrium
						i(183371),	-- Memory of the Horned Nightmare
					},
				}),
				header(HEADERS.Achievement, 14478, {	-- The Soulforges
					icon = 1392929,
					groups = {
						i(183219),	-- Memory of Soul of Fire
						i(183232),	-- Memory of a Symmetrical Eye
						i(183255),	-- Memory of the Flamewaker
						i(183276),	-- Memory of the Molten Sky
						i(183294),	-- Memory of the Jade Ignition
						i(183302),	-- Memory of the Sunwell's Bloom
						i(183321),	-- Memory of the Penitent One
						i(183339),	-- Memory of a Concealed Blunderbuss
						i(183360),	-- Memory of the Primal Tide Core
						i(183377),	-- Memory of the Ymirjar
						i(183382),	-- Memory of a Battlelord
					},
				}),
				header(HEADERS.Achievement, 14483, {	-- Coldheart Interstitia
					icon = 1392911,
					groups = {
						i(182632),	-- Memory of Absolute Zero
						i(183236),	-- Memory of Ursoc
						i(183280),	-- Memory of Fragments of Ice
						i(183287),	-- Memory of Charred Passions
						i(183305),	-- Memory of the Shock Barrier
						i(183322),	-- Memory of a Divine Image
						i(183337),	-- Memory of the Zoldyck Insignia
						i(183355),	-- Memory of the Frost Witch
						i(183363),	-- Memory of Azj'Aqir's Agony
						i(183393),	-- Memory of an Unbreakable Will
					},
				}),
				header(HEADERS.Achievement, 14488, {	-- Mort'regar
					icon = 2178500,
					groups = {
						i(182628),	-- Memory of Bryndaor
						i(183237),	-- Memory of the Sleeper
						i(183262),	-- Memory of the Butcher's Bone Fragments
						i(183281),	-- Memory of Slick Ice
						i(183286),	-- Memory of Shaohao
						i(183308),	-- Memory of the Endless Kings
						i(183320),	-- Memory of the Kiss of Death
						i(183335),	-- Memory of the Doomblade
						i(183357),	-- Memory of the Witch Doctor
						i(183388),	-- Memory of a Reckless Defense
					},
				}),
				header(HEADERS.Achievement, 14493, {	-- The Upper Reaches
					icon = 2178509,
					groups = {
						i(182631),	-- Memory of a Vampiric Aura
						i(183230),	-- Memory of the Apex Predator
						i(183259),	-- Memory of the Unblinking Vigil
						i(183273),	-- Memory of a Temporal Warp
						i(183312),	-- Memory of a Relentless Inquisitor
						i(183328),	-- Memory of Talbadar
						i(183372),	-- Memory of the Grim Inquisitor
						i(183390),	-- Memory of a Reprisal
					},
				}),
			},
		}),
	}),
}));
