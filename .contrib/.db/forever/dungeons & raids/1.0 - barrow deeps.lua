-----------------------------------------------------
--  D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------
-- Fights with several bosses: the client only knows the names of the bosses, so the name of the fight is a header.
local TORMENT_OF_THE_SAYAAD = createHeader({
	readable = "Torment of the Sayaad",
	npcfill = true,
	icon = 136220,
	text = {
		en = "Torment of the Sayaad",
		de = "Qual der Sayaad",
		es = "Tormento de los sayaad",
		mx = "Tormento del sayaad",
		fr = "Tourment des Sayaads",
		ko = "세이야드의 고통",
		pt = "Tormento dos Sayaad",
		ru = "Мучения сайаадов",
		cn = "萨亚德的折磨",
		tw = "薩亞德的苦痛",
	},
});
instanceroot(78790, {	-- Barrow Deeps
	--lore = "",
	icon = 409547,
	zoneTextAreaIDs = {
		16871,	-- The Barrow Deeps
		17180,	-- The Barrow Deeps
	},
	--coord = { , MAP.AZSHARA },
	timeline = { TIMELINE.ADDED_1_60_1 },
	isRaid = true,
	lvl = 60,
	groups = {
		n(ACHIEVEMENTS, {
			ach(62035),	-- Conqueror of the Deeps
		}),
		n(FACTIONS, {
			faction(FACTION_FOREVER_THE_WATCHERS, {	-- The Watchers
				icon = 1394958,	-- inv_legion_faction_warden
			}),
		}),
		n(QUESTS, {
			q(96265, {	-- Secret of the Barrow Deeps (1/3)
				qs = 277154,	-- Corrupted Gemstone (QS!)
				provider = { "n", 268606 },	-- Thera Duskwhisper
				coord = { 52.8, 40.4, MAP.WINTERSPRING },
				minReputation = { FACTION_FOREVER_THE_WATCHERS, HONORED },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 60,
			}),
			q(96266, {	-- Secret of the Barrow Deeps (2/3)
				sourceQuest = 96265,	-- Secret of the Barrow Deeps (1/3)
				qg = 268606,	-- Thera Duskwhisper
				coord = { 52.8, 40.4, MAP.WINTERSPRING },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 60,
				groups = {
					objective(1, {	-- 0/2 Arcanite Bar
						cost = {{ "i", 12360, 2 }},	-- 2x Arcanite Bar
					}),
					objective(2, {	-- 0/1 Greater Eternal Essence
						cost = {{ "i", 16203, 1 }},	-- Greater Eternal Essence
					}),
					objective(3, {	-- 0/1 Intricate Filigree
						cost = {{ "i", 277153, 1 }},	-- Intricate Filigree
					}),
				},
			}),
			q(97252, {	-- Secret of the Barrow Deeps (3/3)
				sourceQuest = 96266,	-- Secret of the Barrow Deeps (2/3)
				qg = 268606,	-- Thera Duskwhisper
				coord = { 52.8, 40.4, MAP.WINTERSPRING },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 60,
				groups = {
					i(277136),	-- Brooch of the Wardens
				},
			}),
		}),
		i(277154, {	-- Corrupted Gemstone (QS!)
			cost = {
				{ "i", 277179, 1 },	-- 1x Corrupted Amethrax Shard
				{ "i", 277172, 1 },	-- 1x Corrupted Chillhowl Shard
				{ "i", 277174, 1 },	-- 1x Corrupted Dreadspinner Shard
				{ "i", 277178, 1 },	-- 1x Corrupted Sorrowful Shard
				{ "i", 277175, 1 },	-- 1x Corrupted Tangleclaw Shard
			},
		}),
		n(259904, {	-- Elder Tangleclaw
			i(278669),	-- Blackmaw Chopper
			i(277175),	-- Corrupted Tangleclaw Shard
			i(278960),	-- Crown of the Blackmaw
			i(278961),	-- Earthshaker Sabatons
			i(278958),	-- Greatbear Legguards
			i(278947),	-- Hands of the Ancestors
			i(278962),	-- Omenfur Pelt
			i(278959),	-- Skyhowl Spaulder
			i(278668),	-- The Tangleclaw
			i(278963),	-- Totem of Elders
			i(279497),	-- Warbelt of the Wildlord
		}),
		n(259902, {	-- Khalith the Dreadspinner
			i(279496),	-- Broodweaver's Sabatons
			i(277174),	-- Corrupted Dreadspinner Shard
			i(278934),	-- Dreadspun Legwraps
			i(278664),	-- Gallowsbough
			i(278942),	-- Gravesilk Mantle
			i(278936),	-- Mask of the Dreadmother
			i(278935),	-- Scarletfang Vest
			i(278939),	-- The Hanging Thread
			i(278660),	-- Twin Fang Mantle
			i(278938),	-- Venomclasp Gauntlets
			i(278659),	-- Webwoven Sash
		}),
		n(259907, {	-- Amethrax
			i(278663),	-- Cabochon-Stitched Leggings
			i(277179),	-- Corrupted Amethrax Shard
			i(278914),	-- Crystalheart Skullcap
			i(278658),	-- Crystalline Rampart
			i(278662),	-- Garb of Endless Gleam
			i(278918),	-- Gemcutter's Grips
			i(278919),	-- Pulsewalker Boots
			i(278921),	-- Ring of Violet Diamonds
			i(278614),	-- Strataspike
			i(278920),	-- Talusguard Legplates
			i(279494),	-- Vambraces of Echoing Stone
		}),
		n(259866, {	-- Well of Sorrow
			i(278931),	-- Breastplate of the Drowned Moon
			i(277178),	-- Corrupted Sorrowful Shard
			i(278661),	-- Hexcalibur
			i(279495),	-- Leggings of Overwhelming Power
			i(278928),	-- Manaflow Bracers
			i(278929),	-- Moonmist Mask
			i(278927),	-- Purified Loop
			i(278933),	-- Riptide Pendant
			i(278667),	-- Sorrow's Reflection
			i(278930),	-- Stillwater Striders
			i(278932),	-- Undertow Legplates
		}),
		n(259867, {	-- Chillhowl
			i(278607),	-- Auroral Epaulets
			i(279493),	-- Chillhowl's Dominion
			i(277172),	-- Corrupted Chillhowl Shard
			i(278615),	-- Crown of the Hollow Queen
			i(278666),	-- Crystalstring Hornbow
			i(278555),	-- Deepscar Knucklebreaker
			i(278657),	-- Deepwell Armguards
			i(18204),	-- Eskhandar's Pelt
			i(278611),	-- Legguards of Bitter Cold
			i(278656),	-- Snowrunners
			i(278616),	-- Winterhide Cinch
		}),
		n(259911, {	-- Del'lynar Songwood
			provider = { "o", 665113 },	-- Del'lynar's Effects
			groups = {
				i(278943),	-- Bracers of Elsewhere
				i(278940),	-- Circlet of Preserved Moments
				i(278937),	-- Flickerstep Treads
				i(278971),	-- Gloves of Distant Self
				i(278975),	-- Inverted Stopwatch
				i(279499),	-- Paradox Band
				i(278671),	-- Parallax
				i(278665),	-- Riftbite
				i(278941),	-- Songwood Grasps
				i(278945),	-- The Uncertain Circle
			},
		}),
		n(TORMENT_OF_THE_SAYAAD, {
			n(259905, {	-- Ravus
				i(279036),	-- Corrupted Gloves of the Harbinger
				i(279035),	-- Corrupted Gloves of the Sentinel
				i(279034),	-- Corrupted Gloves of the Warden
			}),
			n(259906, {	-- Darlissa
				i(278964),	-- Darlissa's Embrace
				i(278670),	-- Edge of Obsession
				i(278966),	-- Footpads of Secret Trysts
				i(278969),	-- Idol of Primal Attraction
				i(278967),	-- Kilt of Eternal Devotion
				i(279498),	-- Locket of Forbidden Love
				i(278965),	-- Lover's Guile
				i(278968),	-- Mantle of Desire
				i(278556),	-- Sayaadstep Sandals
				i(278916),	-- Waistguard of Hidden Splendor
			}),
		}),
		n(259912, {	-- Sonya Darkhallow <The Iron Raven>
			provider = { "o", 651023 },	-- Cache of the Warden
			groups = {
				i(278978),	-- Bracers of Unending Watch
				i(278957),	-- Buriza-Do Kyanon
				i(279039),	-- Corrupted Leggings of the Harbinger
				i(279038),	-- Corrupted Leggings of the Sentinel
				i(279037),	-- Corrupted Leggings of the Warden
				i(278976),	-- Footpads of Final Judgment
				i(278980),	-- Hunter's Trophy
				i(278977),	-- Nightwarden Bindings
				i(278981),	-- Signet of Darkhallow
				i(269027),	-- Sonya's Darkened Glaive
				i(279503),	-- Talons of the Iron Raven
				i(278944),	-- Waistguard of the Inexorable
				i(278979),	-- Warden's Resolve
			},
		}),
		n(259913, {	-- Umbrinoth
			i(278685),	-- Armplates of Dominion
			i(278951),	-- Darklash Girdle
			i(278946),	-- Deepburn Mantle
			i(278986),	-- Defiance Waistcord
			i(278608),	-- Demonhide Harness
			i(278678),	-- Drazhuul, Harvester of Empires
			i(278926),	-- Fallen World Girdle
			i(278985),	-- Felbrand
			i(278923),	-- Grips of Tortured Worlds
			i(278922),	-- Legion Commander Mantle
			i(278988),	-- Legionmaster's Handgrips
			i(278970),	-- Legwraps of Gathering Flame
			i(278924),	-- Mooncrusher Handguards
			i(278915),	-- Pauldrons of Shattered Summits
			i(278613),	-- Pit Lord Pauldrons
			i(278925),	-- Skullforged Pauldrons
			i(278913),	-- Umbrinoth's Heart
			i(278973),	-- Warhide Vest
			i(278989),	-- Worldbreaker Belt
		}),
		n(ZONE_DROPS, {
			i(278991, {	-- Ancient Verdict
				crs = {
					267967,	-- Vor'danaar Huntress
					267968,	-- Vor'danaar Sentinel
					267969,	-- Vor'danaar Priestess
					267979,	-- Vor'danaar Sentry
					268017,	-- Vor'danaar Wildkin
					268252,	-- Nightsaber
					269090,	-- Hungering Felhound
					271413,	-- Enslaved Felhunter
					271494,	-- Vor'danaar Jailer
				},
			}),
			i(278992),	-- Barrow Bastion
			i(18260),	-- Formula: Enchant Weapon - Healing Power (RECIPE!)
			i(18259),	-- Formula: Enchant Weapon - Spell Power (RECIPE!)
			i(279299),	-- Formula: Idol of Swiftness (RECIPE!)
			i(279300),	-- Formula: Idol of the Ursine Twins (RECIPE!)
			i(279297),	-- Formula: Libram of Infusion (RECIPE!)
			i(279296),	-- Formula: Steadfast Libram (RECIPE!)
			i(279295),	-- Formula: Torch of Light (RECIPE!)
			i(279298),	-- Formula: Totem of Urgency (RECIPE!)
			i(279319),	-- Pattern: Cloak of Earth and Sky (RECIPE!)
			i(279303),	-- Pattern: Elderwild Pants (RECIPE!)
			i(279301),	-- Pattern: Elderwild Waistcord (RECIPE!)
			i(279304),	-- Pattern: Eternity Pauldrons (RECIPE!)
			i(279318),	-- Pattern: Fel Cape (RECIPE!)
			i(279320),	-- Pattern: Felblood Soul Bag (RECIPE!)
			i(279316),	-- Pattern: Mana-infused Cord (RECIPE!)
			i(279306),	-- Pattern: Mourning Handguards (RECIPE!)
			i(279302),	-- Pattern: Outlaw's Collar (RECIPE!)
			i(279317),	-- Pattern: Rime-encrusted Boots (RECIPE!)
			i(279315),	-- Pattern: Robes of Fiery Devastation (RECIPE!)
			i(279305),	-- Pattern: Tranquil Wristguards (RECIPE!)
			i(279307),	-- Pattern: Wild Leather Armor Kit (RECIPE!)
			i(279314),	-- Plans: Azerothium Legplates (RECIPE!)
			i(279312),	-- Plans: Depleted Thorium Sabatons (RECIPE!)
			i(18264),	-- Plans: Elemental Sharpening Stone (RECIPE!)
			i(279311),	-- Plans: Evergreen Shield (RECIPE!)
			i(279309),	-- Plans: Forest Defender's Axe (RECIPE!)
			i(279310),	-- Plans: Greenhammer (RECIPE!)
			i(279313),	-- Plans: Heavy Thorium Gauntlets (RECIPE!)
			i(279308),	-- Plans: Ironwood Blade (RECIPE!)
			i(18257, {	-- Recipe: Major Rejuvenation Potion (RECIPE!)
				crs = {
					260152,	-- Frost Elemental
					260451,	-- Forlorn Sentinel
					266592,	-- Deepscar Wendigo
					271411,	-- Legashi Warlock
				},
			}),
			i(279512),	-- Ring of Feral Hunger
			i(279511),	-- Rootsilk Cuffs
			i(18291, {	-- Schematic: Force Reactive Disk (RECIPE!)
				crs = {
					260152,	-- Frost Elemental
					260575,	-- Deathvenom Spider
					266749,	-- Ice Elemental
					267528,	-- Blackmaw Avenger
					267535,	-- Blackmaw Ursa
				},
			}),
			i(279322),	-- Schematic: Hyper Deluxe Sniper Rifle Mk XVII (RECIPE!)
			i(279321),	-- Schematic: SAF-T Ultra Precision Scope (RECIPE!)
			i(275985, {	-- Unsullied Owl Statuette (QS!)
				crs = { 260152 },	-- Frost Elemental
			}),
		}),
	},
});
