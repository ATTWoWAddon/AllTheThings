-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

root(ROOTS.Instances, expansion(EXPANSION.LEGION, {
	inst(777, {	-- Assault on Violet Hold (Legion)
		gameMapID = 1544,	-- Assault on Violet Hold (Legion)
		journalInstanceID = 777,	-- Assault on Violet Hold (Legion)
		description = "The bosses are random on all difficulties except Mythic.",
		mapID = 732,
		coord = { 66.2, 68.3, LEGION_DALARAN },
		lvl = 105,
		groups = {
			d(DIFFICULTY.DUNGEON.MULTI.NORMAL_PLUS, {
				n(VH_FINAL_WAVE_BOSS, {
					cr(102387, e(1697, {	-- Sael'orn
						dungeonEncounterID = 1851,	-- Sael'orn
						journalEncounterID = 1697,	-- Sael'orn
						groups = {
							ach(10798),	-- Assault on Violet Hold
							i(137824),	-- Design: Maelstrom Band [Rank 2] (RECIPE!)
							i(137882),	-- Pattern: Warhide Shoulderguard [Rank 3] (RECIPE!)
							i(136700),	-- Schematic: "The Felic" (RECIPE!)
							i(140037),	-- Technique: Unwritten Legend (RECIPE!)
						},
					})),
					cr(102446, e(1711, {	-- Fel Lord Betrug
						dungeonEncounterID = 1856,	-- Fel Lord Betrug
						journalEncounterID = 1711,	-- Fel Lord Betrug
						groups = {
							ach(10798),	-- Assault on Violet Hold
							i(137824),	-- Design: Maelstrom Band [Rank 2] (RECIPE!)
							i(137882),	-- Pattern: Warhide Shoulderguard [Rank 3] (RECIPE!)
							i(136700),	-- Schematic: "The Felic" (RECIPE!)
							i(140037),	-- Technique: Unwritten Legend (RECIPE!)
						},
					})),
				}),
			}),
			d(DIFFICULTY.DUNGEON.NORMAL, {
				n(VH_WAVE_6_BOSS, {
					cr(102431, e(1702, {	-- Blood-Princess Thal'ena
						dungeonEncounterID = 1855,	-- Blood-Princess Thal'ena
						journalEncounterID = 1702,	-- Blood-Princess Thal'ena
						groups = {
							i(137461),	-- Breathless Choker
							i(137460),	-- Constricting Chain Harness
							i(137462),	-- Jewel of Insatiable Desire
							i(134457),	-- Sash of the Twilight Princess
							i(134422),	-- Satin Throatclutchers
							i(134404),	-- Stole of Malefic Repose
							i(134516),	-- Tassets of Ravenous Euphoria
							i(137471),	-- Drop of True Blood
							i(137478),	-- Reflection of Sorrow
						},
					})),
					cr(101995, e(1693, {	-- Festerface
						dungeonEncounterID = 1848,	-- Festerface
						journalEncounterID = 1693,	-- Festerface
						groups = {
							i(137438),	-- Band of Decaying Rubies
							i(137435),	-- Blightbile Waistband
							i(137479),	-- Cowl of Promising News
							i(134414),	-- Fetid Gutcover Apron
							i(134468),	-- Gloves of Flesh-Shaping
							i(137436),	-- Pustulous Girdle
							i(137437),	-- Slimeflow Breastplate
							i(134454),	-- Spaulders of Unstable Experiments
							i(137434),	-- Split-Vein Bracers
							i(137439),	-- Tiny Oozeling in a Jar
							i(137465),	-- Festerface's Rotted Gut
						},
					})),
					cr(101976, e(1688, {	-- Millificent Manastorm
						dungeonEncounterID = 1847,	-- Millificent Manastorm
						journalEncounterID = 1688,	-- Millificent Manastorm
						groups = {
							i(137442),	-- Compact Trifold Wristbands
							i(134450),	-- D-Lux Slipstream Pants
							i(134534),	-- Dingy Wedding Band
							i(137446),	-- Elementium Bomb Squirrel Generator
							i(134502),	-- Exo-Mesh Carpalform Armplates Mk. VII
							i(137445),	-- Insurmountable Skullfortress
							i(134430),	-- Magnificent Aeroglide Shoulderpads
							i(137441),	-- Millificent's Turboview Specs
							i(137443),	-- Mithril Melon Vault
							i(137444),	-- Plasma-Drilled Steel Toes
							i(137470),	-- Rocket Chicken Rocket Fuel
							i(137469),	-- Thorium-Plated Egg
						},
					})),
				}),
				n(VH_WAVE_12_BOSS, {
					cr(101951, e(1694, {	-- Shivermaw
						dungeonEncounterID = 1845,	-- Shivermaw
						journalEncounterID = 1694,	-- Shivermaw
						groups = {
							i(134493),	-- Band of Crystalline Bone
							i(134434),	-- Cinch of Freezing Fog
							i(134523),	-- Etched Dragonbone Warboots
							i(134445),	-- Frostcarver Grips
							i(134411),	-- Iceblood Shroud
							i(137440),	-- Shivermaw's Jawbone
							i(134476),	-- Wyrmwing Kilt
							i(137468),	-- Bonecrushing Hail
							i(137466),	-- Frostwyrm Heart
						},
					})),
					cr(101950, e(1686, {	-- Mindflayer Kaahrj
						dungeonEncounterID = 1846,	-- Mindflayer Kaahrj
						journalEncounterID = 1686,	-- Mindflayer Kaahrj
						groups = {
							i(134498),	-- Chain of a Hundred Maws
							i(137431),	-- Despair-Bound Armplates
							i(134425),	-- Hood of Ancient Evil
							i(134479),	-- Mantle of the Abyss
							i(137433),	-- Obelisk of the Void
							i(137432),	-- Ring of Mind-Shielding
							i(134439),	-- Tunic of the Underworld
							i(137464),	-- Tendril of Darkness
						},
					})),
					cr(102246, e(1696, {	-- Anub'esset
						dungeonEncounterID = 1852,	-- Anub'esset
						journalEncounterID = 1696,	-- Anub'esset
						groups = {
							i(137424),	-- Burrow-Dweller Leggings
							i(137428),	-- Chestguard of Ravaged Chitin
							i(137427),	-- Corpse Feast Headwrap
							i(137425),	-- Cryptwalker Bracers
							i(134485),	-- Cuffs of the Nerubian Empire
							i(137430),	-- Impenetrable Nerubian Husk
							i(134506),	-- Legplates of the Swarm
							i(134418),	-- Scarab-Caller Grips
							i(134489),	-- Seal of Malicious Deceit
							i(137429),	-- Serrated Mandible Grips
							i(137463),	-- Fealty of Nerub
						},
					})),
				}),
				n(VH_FINAL_WAVE_BOSS, {
					cr(102387, e(1697, {	-- Sael'orn
						i(134436),	-- Armbands of Slaughter
						i(134482),	-- Cinch of Frozen Fear
						i(134521),	-- Dread-Stricken Shoulderguards
						i(134371),	-- Felbat Leather Gloves
						i(137447),	-- Lair Matron's Spaulders
						i(137450),	-- Leggings of Acidic Venom
						i(134527),	-- Loop of Eightfold Eyes
						i(134390),	-- Mardum Chain Vest
						i(134393),	-- Netherwhisper Gloves
						i(134357),	-- Portalguard Waistplate
						i(137452),	-- Thrumming Gossamer
						i(134541),	-- Tightweb Choker
						i(137448),	-- Toxin-Stitched Footwraps
						i(137451),	-- Vision of the Spider Queen
						i(137449),	-- Wicked Broodmother's Chestguard
						i(137474),	-- Loyalty of the Matriarch
						i(137473),	-- Phase Spider Mandible
					})),
					cr(102446, e(1711, {	-- Fel Lord Betrug
						i(134466),	-- Begrudging Trudgers
						i(137456),	-- Belt of Mighty Links
						i(137459),	-- Chaos Talisman
						i(137458),	-- Chaos-Forged Necklace
						i(137457),	-- Chestplate of the Obstinate Conqueror
						i(134368),	-- Felbat Leather Wristwraps
						i(137454),	-- Footguards of Stayed Execution
						i(134515),	-- Greaves of Ruinous Dominion
						i(137453),	-- Legwraps of Rampant Turmoil
						i(134389),	-- Mardum Chain Pauldrons
						i(134395),	-- Netherwhisper Robes
						i(134360),	-- Portalguard Shoulders
						i(134407),	-- Rugged Marauder Cape
						i(137455),	-- Spaulders of Tense Sinew
						i(134446),	-- Vigilant Bondbreaker Headdress
						i(137472),	-- Betrug's Vigor
						i(137476),	-- Brand of Tyranny
					})),
				}),
			}),
			d(DIFFICULTY.DUNGEON.HEROIC, {
				lvl = 110,
				groups = {
					n(VH_WAVE_6_BOSS, {
						cr(102431, e(1702, {	-- Blood-Princess Thal'ena
							i(137461),	-- Breathless Choker
							i(137460),	-- Constricting Chain Harness
							i(137462),	-- Jewel of Insatiable Desire
							i(134457),	-- Sash of the Twilight Princess
							i(134422),	-- Satin Throatclutchers
							i(134404),	-- Stole of Malefic Repose
							i(134516),	-- Tassets of Ravenous Euphoria
							i(137471),	-- Drop of True Blood
							i(137478),	-- Reflection of Sorrow
						})),
						cr(101995, e(1693, {	-- Festerface
							i(137438),	-- Band of Decaying Rubies
							i(137435),	-- Blightbile Waistband
							i(137479),	-- Cowl of Promising News
							i(134414),	-- Fetid Gutcover Apron
							i(134468),	-- Gloves of Flesh-Shaping
							i(137436),	-- Pustulous Girdle
							i(137437),	-- Slimeflow Breastplate
							i(134454),	-- Spaulders of Unstable Experiments
							i(137434),	-- Split-Vein Bracers
							i(137439),	-- Tiny Oozeling in a Jar
							i(137465),	-- Festerface's Rotted Gut
						})),
						cr(101976, e(1688, {	-- Millificent Manastorm
							i(137442),	-- Compact Trifold Wristbands
							i(134450),	-- D-Lux Slipstream Pants
							i(134534),	-- Dingy Wedding Band
							i(137446),	-- Elementium Bomb Squirrel Generator
							i(134502),	-- Exo-Mesh Carpalform Armplates Mk. VII
							i(137445),	-- Insurmountable Skullfortress
							i(134430),	-- Magnificent Aeroglide Shoulderpads
							i(137441),	-- Millificent's Turboview Specs
							i(137443),	-- Mithril Melon Vault
							i(137444),	-- Plasma-Drilled Steel Toes
							i(137470),	-- Rocket Chicken Rocket Fuel
							i(137469),	-- Thorium-Plated Egg
						})),
					}),
					n(VH_WAVE_12_BOSS, {
						cr(101951, e(1694, {	-- Shivermaw
							i(134493),	-- Band of Crystalline Bone
							i(134434),	-- Cinch of Freezing Fog
							i(134523),	-- Etched Dragonbone Warboots
							i(134445),	-- Frostcarver Grips
							i(134411),	-- Iceblood Shroud
							i(137440),	-- Shivermaw's Jawbone
							i(134476),	-- Wyrmwing Kilt
							i(137468),	-- Bonecrushing Hail
							i(137466),	-- Frostwyrm Heart
						})),
						cr(101950, e(1686, {	-- Mindflayer Kaahrj
							i(134498),	-- Chain of a Hundred Maws
							i(137431),	-- Despair-Bound Armplates
							i(134425),	-- Hood of Ancient Evil
							i(134479),	-- Mantle of the Abyss
							i(137433),	-- Obelisk of the Void
							i(137432),	-- Ring of Mind-Shielding
							i(134439),	-- Tunic of the Underworld
							i(137464),	-- Tendril of Darkness
						})),
						cr(102246, e(1696, {	-- Anub'esset
							i(137424),	-- Burrow-Dweller Leggings
							i(137428),	-- Chestguard of Ravaged Chitin
							i(137427),	-- Corpse Feast Headwrap
							i(137425),	-- Cryptwalker Bracers
							i(134485),	-- Cuffs of the Nerubian Empire
							i(137430),	-- Impenetrable Nerubian Husk
							i(134506),	-- Legplates of the Swarm
							i(134418),	-- Scarab-Caller Grips
							i(134489),	-- Seal of Malicious Deceit
							i(137429),	-- Serrated Mandible Grips
							i(137463),	-- Fealty of Nerub
						})),
					}),
					n(VH_FINAL_WAVE_BOSS, {
						cr(102387, e(1697, {	-- Sael'orn
							ach(10799),	-- Heroic: Assault on Violet Hold
							i(134436),	-- Armbands of Slaughter
							i(134482),	-- Cinch of Frozen Fear
							i(134521),	-- Dread-Stricken Shoulderguards
							i(134371),	-- Felbat Leather Gloves
							i(137447),	-- Lair Matron's Spaulders
							i(137450),	-- Leggings of Acidic Venom
							i(134527),	-- Loop of Eightfold Eyes
							i(134390),	-- Mardum Chain Vest
							i(134393),	-- Netherwhisper Gloves
							i(134357),	-- Portalguard Waistplate
							i(137452),	-- Thrumming Gossamer
							i(134541),	-- Tightweb Choker
							i(137448),	-- Toxin-Stitched Footwraps
							i(137451),	-- Vision of the Spider Queen
							i(137449),	-- Wicked Broodmother's Chestguard
							i(137474),	-- Loyalty of the Matriarch
							i(137473),	-- Phase Spider Mandible
						})),
						cr(102446, e(1711, {	-- Fel Lord Betrug
							ach(10799),	-- Heroic: Assault on Violet Hold
							i(134466),	-- Begrudging Trudgers
							i(137456),	-- Belt of Mighty Links
							i(137459),	-- Chaos Talisman
							i(137458),	-- Chaos-Forged Necklace
							i(137457),	-- Chestplate of the Obstinate Conqueror
							i(134368),	-- Felbat Leather Wristwraps
							i(137454),	-- Footguards of Stayed Execution
							i(134515),	-- Greaves of Ruinous Dominion
							i(137453),	-- Legwraps of Rampant Turmoil
							i(134389),	-- Mardum Chain Pauldrons
							i(134395),	-- Netherwhisper Robes
							i(134360),	-- Portalguard Shoulders
							i(134407),	-- Rugged Marauder Cape
							i(137455),	-- Spaulders of Tense Sinew
							i(134446),	-- Vigilant Bondbreaker Headdress
							i(137472),	-- Betrug's Vigor
							i(137476),	-- Brand of Tyranny
						})),
					}),
				},
			}),
			d(DIFFICULTY.DUNGEON.MYTHIC, {
				ItemAppearanceModifierID = 0,
				lvl = 110,
				groups = {
					n(VH_WAVE_6_BOSS, {
						cr(102431, e(1702, {	-- Blood-Princess Thal'ena
							i(137461),	-- Breathless Choker
							i(137460),	-- Constricting Chain Harness
							i(137462),	-- Jewel of Insatiable Desire
							i(134457),	-- Sash of the Twilight Princess
							i(134422),	-- Satin Throatclutchers
							i(134404),	-- Stole of Malefic Repose
							i(134516),	-- Tassets of Ravenous Euphoria
							i(137471),	-- Drop of True Blood
							i(137478),	-- Reflection of Sorrow
						})),
						cr(101995, e(1693, {	-- Festerface
							ach(10554, {	-- I Made a Food!
								crs = { 102169 },	-- Black Bile
							}),
							i(137438),	-- Band of Decaying Rubies
							i(137435),	-- Blightbile Waistband
							i(137479),	-- Cowl of Promising News
							i(134414),	-- Fetid Gutcover Apron
							i(134468),	-- Gloves of Flesh-Shaping
							i(137436),	-- Pustulous Girdle
							i(137437),	-- Slimeflow Breastplate
							i(134454),	-- Spaulders of Unstable Experiments
							i(137434),	-- Split-Vein Bracers
							i(137439),	-- Tiny Oozeling in a Jar
							i(137465),	-- Festerface's Rotted Gut
						})),
						cr(101976, e(1688, {	-- Millificent Manastorm
							ach(10553),	-- You're Just Making It WORSE!
							i(137442),	-- Compact Trifold Wristbands
							i(134450),	-- D-Lux Slipstream Pants
							i(134534),	-- Dingy Wedding Band
							i(137446),	-- Elementium Bomb Squirrel Generator
							i(134502),	-- Exo-Mesh Carpalform Armplates Mk. VII
							i(137445),	-- Insurmountable Skullfortress
							i(134430),	-- Magnificent Aeroglide Shoulderpads
							i(137441),	-- Millificent's Turboview Specs
							i(137443),	-- Mithril Melon Vault
							i(137444),	-- Plasma-Drilled Steel Toes
							i(137470),	-- Rocket Chicken Rocket Fuel
							i(137469),	-- Thorium-Plated Egg
						})),
					}),
					n(VH_WAVE_12_BOSS, {
						cr(102246, e(1696, {	-- Anub'esset
							i(137424),	-- Burrow-Dweller Leggings
							i(137428),	-- Chestguard of Ravaged Chitin
							i(137427),	-- Corpse Feast Headwrap
							i(137425),	-- Cryptwalker Bracers
							i(134485),	-- Cuffs of the Nerubian Empire
							i(137430),	-- Impenetrable Nerubian Husk
							i(134506),	-- Legplates of the Swarm
							i(134418),	-- Scarab-Caller Grips
							i(134489),	-- Seal of Malicious Deceit
							i(137429),	-- Serrated Mandible Grips
							i(137463),	-- Fealty of Nerub
						})),
						cr(101950, e(1686, {	-- Mindflayer Kaahrj
							i(134498),	-- Chain of a Hundred Maws
							i(137431),	-- Despair-Bound Armplates
							i(134425),	-- Hood of Ancient Evil
							i(134479),	-- Mantle of the Abyss
							i(137433),	-- Obelisk of the Void
							i(137432),	-- Ring of Mind-Shielding
							i(134439),	-- Tunic of the Underworld
							i(137464),	-- Tendril of Darkness
						})),
						cr(101951, e(1694, {	-- Shivermaw
							i(134493),	-- Band of Crystalline Bone
							i(134434),	-- Cinch of Freezing Fog
							i(134523),	-- Etched Dragonbone Warboots
							i(134445),	-- Frostcarver Grips
							i(134411),	-- Iceblood Shroud
							i(137440),	-- Shivermaw's Jawbone
							i(134476),	-- Wyrmwing Kilt
							i(137468),	-- Bonecrushing Hail
							i(137466),	-- Frostwyrm Heart
						})),
					}),
					n(VH_FINAL_WAVE_BOSS, {
						cr(102387, e(1697, {	-- Sael'orn
							ach(10800),	-- Mythic: Assault on Violet Hold
							ach(10860),	-- Mythic: Assault on Violet Hold Guild Run
							i(134436),	-- Armbands of Slaughter
							i(134482),	-- Cinch of Frozen Fear
							i(134521),	-- Dread-Stricken Shoulderguards
							i(134371),	-- Felbat Leather Gloves
							i(137447),	-- Lair Matron's Spaulders
							i(137450),	-- Leggings of Acidic Venom
							i(134527),	-- Loop of Eightfold Eyes
							i(134390),	-- Mardum Chain Vest
							i(134393),	-- Netherwhisper Gloves
							i(134357),	-- Portalguard Waistplate
							i(137452),	-- Thrumming Gossamer
							i(134541),	-- Tightweb Choker
							i(137448),	-- Toxin-Stitched Footwraps
							i(137451),	-- Vision of the Spider Queen
							i(137449),	-- Wicked Broodmother's Chestguard
							i(137474),	-- Loyalty of the Matriarch
							i(137473),	-- Phase Spider Mandible
						})),
						cr(102446, e(1711, {	-- Fel Lord Betrug
							ach(10800),	-- Mythic: Assault on Violet Hold
							ach(10860),	-- Mythic: Assault on Violet Hold Guild Run
							i(134466),	-- Begrudging Trudgers
							i(137456),	-- Belt of Mighty Links
							i(137459),	-- Chaos Talisman
							i(137458),	-- Chaos-Forged Necklace
							i(137457),	-- Chestplate of the Obstinate Conqueror
							i(134368),	-- Felbat Leather Wristwraps
							i(137454),	-- Footguards of Stayed Execution
							i(134515),	-- Greaves of Ruinous Dominion
							i(137453),	-- Legwraps of Rampant Turmoil
							i(134389),	-- Mardum Chain Pauldrons
							i(134395),	-- Netherwhisper Robes
							i(134360),	-- Portalguard Shoulders
							i(134407),	-- Rugged Marauder Cape
							i(137455),	-- Spaulders of Tense Sinew
							i(134446),	-- Vigilant Bondbreaker Headdress
							i(137472),	-- Betrug's Vigor
							i(137476),	-- Brand of Tyranny
						})),
					}),
				},
			}),
		},
	}),
}));
