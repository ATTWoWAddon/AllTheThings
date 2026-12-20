---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

local GENESIS = 188957;
local AMBYSTAN_LATTICE = 187634;
local AURELID_LATTICE = 187636;
local BUFONID_LATTICE = 187633;
local CREVID_LATTICE = 187635;
local GEOMENTAL_LATTICE = 189146;
local HELICID_LATTICE = 189145;
local LEPROID_LATTICE = 189147;
local LUPINE_LATTICE = 190388;
local POULTRID_LATTICE = 189148;
local PROTO_AVIAN_LATTICE = 189149;
local RAPTORA_LATTICE = 189150;
local SCARABID_LATTICE = 189151;
local TARRACHNID_LATTICE = 189152;
local UNFORMED_LATTICE = 189153;
local VESPOID_LATTICE = 189154;
local VIPERID_LATTICE = 189155;
local VOMBATA_LATTICE = 189156;

maproot(SHADOWLANDS, ZERETH_MORTIS, {
	timeline = { ADDED_9_2_0 },
	groups = {
		prof(PROTOFORM_SYNTHESIS, {
			n(ACHIEVEMENTS, {
				achpart(15406, 15411),	-- Synthesized!
				achpart(15407, 15411),	-- Synthe-fived!
				achpart(15410, 15411),	-- Synthe-superfived!
				ach(15411),	-- Synthe-supersized!
			}),
			n(QUESTS, {
				-- Unlock Pet Forge Available with Dealic Understanding
				q(65419, {	-- Protoform Synthesis
					description = "Require Dealic Understanding.",
					provider = { "n", 181059 },	-- Pocopoc
					groups = {
						objective(2, {	-- 0/1 Enter the Synthesis Forge chamber
							provider = { "n", 184172 },	-- Synthesis Forge
							coord = { 60.6, 59.4, ZERETH_MORTIS },
						}),
						recipe(364571),	-- Archetype of Animation
						recipe(364580),	-- Archetype of Cunning
						recipe(363894),	-- Archetype of Discovery
						recipe(364572),	-- Archetype of Focus
						recipe(364585),	-- Archetype of Malice
						recipe(364549),	-- Archetype of Metamorphosis
						recipe(364568),	-- Archetype of Motion
						recipe(364576),	-- Archetype of Multiplicity
						recipe(364581),	-- Archetype of Predation
						recipe(364573),	-- Archetype of Renewal
						recipe(364570),	-- Archetype of Satisfaction
						recipe(364584),	-- Archetype of Serenity
						recipe(364551),	-- Archetype of Survival
						recipe(364578),	-- Archetype of Vigilance
					},
				}),
				-- Unlock Mount Forge Available with Sopranian Understanding
				q(64829, {	-- Finding Tahli
					description = "Requires Sorpranian Understanding.",
					provider = { "n", 180630 },	-- Elder Amir
					coord = { 61.4, 51.5, ZERETH_MORTIS },
				}),
				q(64745, {	-- Selfless Preservation
					sourceQuests = { 64829 },	-- Finding Tahli
					provider = { "n", 181273 },	-- Tahli
					coord = { 63.9, 40.8, ZERETH_MORTIS },
					groups = {
						objective(2, {	-- 0/1 Stolen Artifact
							provider = { "i", 188798 },	-- Stolen Artifact
							coord = { 62.4, 36.2, ZERETH_MORTIS },
							cr = 184002,	-- Ilgaz the Plunderer
						}),
					},
				}),
				q(64761, {	-- Core Competency
					sourceQuests = { 64745 },	-- Selfless Preservation
					provider = { "n", 181273 },	-- Tahli
					coord = { 61.2, 37.6, ZERETH_MORTIS },
					groups = {
						i(187941),	-- Depleted Automa Core (QI!)
					},
				}),
				q(64759, {	-- Junk's Not Dead
					sourceQuests = { 64745 },	-- Selfless Preservation
					provider = { "n", 181273 },	-- Tahli
					coord = { 61.2, 37.6, ZERETH_MORTIS },
				}),
				q(64762, {	-- Revival of the Fittest
					sourceQuests = {
						64761,	-- Core Competency
						64759,	-- Junk's Not Dead
					},
					provider = { "n", 181273 },	-- Tahli
					coord = { 61.2, 37.6, ZERETH_MORTIS },
				}),
				q(64763, {	-- Maintenance Mode
					sourceQuests = { 64762 },	-- Revival of the Fittest
					provider = { "n", 180610 },	-- Kodah
					coord = { 61.2, 37.6, ZERETH_MORTIS },
					groups = {
						objective(2, {	-- 0/4 Attunement Codex
							provider = { "i", 189492 },	-- Attunement Codex
							crs = {
								181044,	-- Mawsworn Defiler
								181061,	-- Mawsworn Plunderer
								181186,	-- Mawsworn Oppressor
							},
						}),
					},
				}),
				q(64766, {	-- Access Request
					sourceQuests = { 64762 },	-- Revival of the Fittest
					provider = { "n", 180610 },	-- Kodah
					coord = { 61.2, 37.6, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/1 Restoration Matrix
							provider = { "i", 187628 },	-- Restoration Matrix
							coord = { 67.2, 39.6, ZERETH_MORTIS },
							cr = 181045,	-- Dominated Architect
						}),
					},
				}),
				q(64767, {	-- The Final Song
					sourceQuests = {
						64763,	-- Maintenance Mode
						64766,	-- Access Request
					},
					provider = { "n", 180610 },	-- Kodah
					coord = { 68.8, 29.7, ZERETH_MORTIS },
				}),
				q(65420, {	-- Judgment Call
					sourceQuests = { 64767 },	-- The Final Song
					provider = { "n", 181273 },	-- Tahli
					coord = { 70.1, 28.4, ZERETH_MORTIS },
				}),
				q(65426, {	-- The Lost Component
					sourceQuests = { 65420 },	-- Judgment Call
					provider = { "n", 181273 },	-- Tahli
					coord = { 61.5, 51.6, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/1 Protoform Catalyst
							providers = {
								{ "i", 189499 },	-- Protoform Catalyst
								{ "o", 375227 },	-- Protoform Catalyst
							},
							coord = { 61.3, 51.6, ZERETH_MORTIS },
						}),
					},
				}),
				q(65427, {	-- A New Architect
					sourceQuests = { 65426 },	-- The Lost Component
					provider = { "n", 181135 },	-- Servitor Interface
					coord = { 70.2, 28.6, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/1 Cervid Lattice
							providers = {
								{ "i", 189500 },	-- Cervid Lattice
								{ "o", 375223 },	-- Repository Vault
							},
							coord = { 70.6, 27.3, ZERETH_MORTIS },
						}),
						objective(2, {	-- 0/3 Protoform Tool
							providers = {
								{ "i", 189501 },	-- Protoform Tool
								{ "o", 375222 },	-- Protoform Tool
							},
							coords = {
								{ 70.1, 27.7, ZERETH_MORTIS },
								{ 70.7, 29.1, ZERETH_MORTIS },
								{ 71.3, 27.8, ZERETH_MORTIS },
							},
						}),
						i(189500),	-- Cervid Lattice
						i(189457),	-- Schematic: Deathrunner (RECIPE!)
					},
				}),
				-- Schematics
				-- Pets
				-- TODO: make waypoint plotting automatically check coords on provider objects / Parser report superfluous coords in Debug?
				q(65327, {	-- Schematic Reassimilation: Ambystan Darter
					sourceQuests = { 65419 },	-- Protoform Synthesis
					qs = 189418,	-- Schematic: Ambystan Darter (QS!)
					coord = { 78.1, 53.1, ZERETH_MORTIS },
					groups = {
						recipe(364527),	-- Ambystan Darter
					},
				}),
				q(65332, {	-- Schematic Reassimilation: Fierce Scarabid
					sourceQuests = { 65419 },	-- Protoform Synthesis
					qs = 189434,	-- Schematic: Fierce Scarabid (QS!)
					coord = { 61.2, 42.6, ZERETH_MORTIS },
					groups = {
						recipe(364665),	-- Fierce Scarabid
					},
				}),
				q(65357, {	-- Schematic Reassimilation: Leaping Leporid
					sourceQuests = { 65419 },	-- Protoform Synthesis
					qs = 189444,	-- Schematic: Leaping Leporid (QS!)
					coord = { 58.3, 74.3, ZERETH_MORTIS },
					groups = {
						recipe(364703),	-- Leaping Leporid
					},
				}),
				q(65358, {	-- Schematic Reassimilation: Microlicid
					sourceQuests = { 65419 },	-- Protoform Synthesis
					qs = 189445,	-- Schematic: Microlicid (QS!)
					coord = { 28.1, 50.0, ZERETH_MORTIS },
					groups = {
						recipe(364697),	-- Microlicid
					},
				}),
				q(65333, {	-- Schematic Reassimilation: Multichicken
					sourceQuests = { 65419 },	-- Protoform Synthesis
					qs = 189435,	-- Schematic: Multichicken (QS!)
					coord = { 53.8, 72.5, ZERETH_MORTIS },
					groups = {
						recipe(364679),	-- Multichicken
					},
				}),
				q(65348, {	-- Schematic Reassimilation: Omnipotential Core
					sourceQuests = { 65419 },	-- Protoform Synthesis
					qs = 189440,	-- Schematic: Omnipotential Core (QS!)
					coord = { 42.8, 40.6, 2029 },
					groups = {
						recipe(364689),	-- Omnipotential Core
					},
				}),
				q(65354, {	-- Schematic Reassimilation: Prototickles
					sourceQuests = { 65419 },	-- Protoform Synthesis
					qs = 189442,	-- Schematic: Prototickles (QS!)
					coord = { 52.3, 75.4, ZERETH_MORTIS },
					groups = {
						recipe(364691),	-- Prototickles
					},
				}),
				q(65351, {	-- Schematic Reassimilation: Resonant Echo
					sourceQuests = { 65419 },	-- Protoform Synthesis
					qs = 189441,	-- Schematic: Resonant Echo (QS!)
					groups = {
						recipe(364690),	-- Resonant Echo
					},
				}),
				q(65359, {	-- Schematic Reassimilation: Shelly
					sourceQuests = { 65419 },	-- Protoform Synthesis
					qs = 189446,	-- Schematic: Shelly (QS!)
					coord = { 57.9, 78.0, ZERETH_MORTIS },
					groups = {
						recipe(364698),	-- Shelly
					},
				}),
				q(65336, {	-- Schematic Reassimilation: Stabilized Geomental
					sourceQuests = { 65419 },	-- Protoform Synthesis
					qs = 189437,	-- Schematic: Stabilized Geomental (QS!)
					groups = {
						recipe(364688),	-- Stabilized Geomental
					},
				}),
				q(65355, {	-- Schematic Reassimilation: Terror Jelly
					sourceQuests = { 65419 },	-- Protoform Synthesis
					qs = 189443,	-- Schematic: Terror Jelly (QS!)
					coord = { 67.2, 32.6, ZERETH_MORTIS },
					groups = {
						recipe(364695),	-- Terror Jelly
					},
				}),
				q(65361, {	-- Schematic Reassimilation: Tunneling Vombata
					sourceQuests = { 65419 },	-- Protoform Synthesis
					qs = 189448,	-- Schematic: Tunneling Vombata (QS!)
					coord = { 74.7, 50.5, 2028 },
					groups = {
						recipe(364700),	-- Tunneling Vombata
					},
				}),
				q(65334, {	-- Schematic Reassimilation: Violent Poultrid
					sourceQuests = { 65419 },	-- Protoform Synthesis
					qs = 189436,	-- Schematic: Violent Poultrid (QS!)
					groups = {
						recipe(364687),	-- Violent Poultrid
					},
				}),
				q(65360, {	-- Schematic Reassimilation: Viperid Menace
					sourceQuests = { 65419 },	-- Protoform Synthesis
					qs = 189447,	-- Schematic: Viperid Menace (QS!)
					coord = { 58.9, 77.0, ZERETH_MORTIS },
					groups = {
						recipe(364699),	-- Viperid Menace
					},
				}),
				-- Mounts
				q(65401, {	-- Schematic Reassimilation: Adorned Vombata
					sourceQuests = { 65427 },	-- A New Architect
					qs = 189478,	-- Schematic: Adorned Vombata (QS!)
					coord = { 37.2, 78.2, ZERETH_MORTIS },
					groups = {
						recipe(365068),	-- Adorned Vombata
					},
				}),
				q(65385, {	-- Schematic Reassimilation: Bronze Helicid
					sourceQuests = { 65427 },	-- A New Architect
					qs = 189462,	-- Schematic: Bronze Helicid (QS!)
					groups = {
						recipe(365073),	-- Bronze Helicid
					},
				}),
				q(65396, {	-- Schematic Reassimilation: Bronzewing Vespoid
					sourceQuests = { 65427 },	-- A New Architect
					qs = 189473,	-- Schematic: Bronzewing Vespoid (QS!)
					coord = { 48.8, 40.3, ZERETH_MORTIS },
					groups = {
						recipe(365047),	-- Bronzewing Vespoid
					},
				}),
				q(65397, {	-- Schematic Reassimilation: Buzz
					sourceQuests = { 65427 },	-- A New Architect
					qs = 189474,	-- Schematic: Buzz (QS!)
					groups = {
						recipe(365048),	-- Buzz
					},
				}),
				q(65399, {	-- Schematic Reassimilation: Curious Crystalsniffer
					sourceQuests = { 65427 },	-- A New Architect
					qs = 189476,	-- Schematic: Curious Crystalsniffer (QS!)
					groups = {
						recipe(365064),	-- Curious Crystalsniffer
					},
				}),
				q(65400, {	-- Schematic Reassimilation: Darkened Vombata
					sourceQuests = { 65427 },	-- A New Architect
					qs = 189477,	-- Schematic: Darkened Vombata (QS!)
					coord = { 64.2, 35.6, ZERETH_MORTIS },
					groups = {
						recipe(365065),	-- Darkened Vombata
					},
				}),
				q(65380, {	-- Schematic Reassimilation: Deathrunner
					sourceQuests = { 65427 },	-- A New Architect
					qs = 189457,	-- Schematic: Deathrunner (QS!)
					coord = { 70.2, 28.6, ZERETH_MORTIS },
					groups = {
						recipe(365045),	-- Deathrunner
					},
				}),
				q(65381, {	-- Schematic Reassimilation: Desertwing Hunter
					sourceQuests = { 65427 },	-- A New Architect
					qs = 189458,	-- Schematic: Desertwing Hunter (QS!)
					coord = { 62.0, 43.5, ZERETH_MORTIS },
					groups = {
						recipe(365050),	-- Desertwing Hunter
					},
				}),
				q(65398, {	-- Schematic Reassimilation: Forged Spiteflyer
					sourceQuests = { 65427 },	-- A New Architect
					qs = 189475,	-- Schematic: Forged Spiteflyer (QS!)
					coord = { 53.3, 25.7, ZERETH_MORTIS },
					groups = {
						recipe(365049),	-- Forged Spiteflyer
					},
				}),
				q(65388, {	-- Schematic Reassimilation: Genesis Crawler
					sourceQuests = { 65427 },	-- A New Architect
					qs = 189465,	-- Schematic: Genesis Crawler (QS!)
					coord = { 31.5, 50.3, ZERETH_MORTIS },
					groups = {
						recipe(365055),	-- Genesis Crawler
					},
				}),
				q(65391, {	-- Schematic Reassimilation: Goldplate Bufonid
					sourceQuests = { 65427 },	-- A New Architect
					qs = 189468,	-- Schematic: Goldplate Bufonid (QS!)
					groups = {
						recipe(365058),	-- Goldplate Bufonid
					},
				}),
				q(65680, {	-- Schematic Reassimilation: Heartbond Lupine
					sourceQuests = { 65427 },	-- A New Architect
					qs = 190585,	-- Schematic: Heartbond Lupine (QS!)
					coord = { 52.8, 63.6, ZERETH_MORTIS },
					groups = {
						recipe(367704),	-- Heartbond Lupine
					},
				}),
				q(65390, {	-- Schematic Reassimilation: Ineffable Skitterer
					sourceQuests = { 65427 },	-- A New Architect
					qs = 189467,	-- Schematic: Ineffable Skitterer (QS!)
					groups = {
						recipe(365057),	-- Ineffable Skitterer
					},
				}),
				q(65382, {	-- Schematic Reassimilation: Mawdapted Raptora
					sourceQuests = { 65427 },	-- A New Architect
					qs = 189459,	-- Schematic: Mawdapted Raptora (QS!)
					groups = {
						recipe(365051),	-- Mawdapted Raptora
					},
				}),
				q(65375, {	-- Schematic Reassimilation: Pale Regal Cervid
					qs = 189455,	-- Schematic: Pale Regal Cervid (QS!)
					timeline = { ADDED_11_0_2 },	-- Added few years later as a fix for not auto-receiving the recipe
					-- #if BEFORE 11.0.7
					-- Quest item is now buyable from the vendor after 11.0.7
					lockCriteria = { 1,
						"spellID", 365040,	-- Pale Regal Cervid (RECIPE!)
						"achID", 15402,	-- Cyphers of the First Ones
					},
					-- #endif
					groups = {
						recipe(365040),	-- Pale Regal Cervid
					},
				}),
				q(65393, {	-- Schematic Reassimilation: Prototype Leaper
					sourceQuests = { 65427 },	-- A New Architect
					qs = 189469,	-- Schematic: Prototype Leaper (QS!)
					coord = { 67.0, 69.4, ZERETH_MORTIS },
					groups = {
						recipe(365062),	-- Prototype Leaper
					},
				}),
				q(65383, {	-- Schematic Reassimilation: Raptora Swooper
					sourceQuests = { 65427 },	-- A New Architect
					qs = 189460,	-- Schematic: Raptora Swooper (QS!)
					coord = { 67.4, 40.2, ZERETH_MORTIS },
					groups = {
						recipe(365052),	-- Raptora Swooper
					},
				}),
				q(65394, {	-- Schematic Reassimilation: Russet Bufonid
					sourceQuests = { 65427 },	-- A New Architect
					qs = 189471,	-- Schematic: Russet Bufonid (QS!)
					groups = {
						recipe(365063),	-- Russet Bufonid
					},
				}),
				q(65387, {	-- Schematic Reassimilation: Scarlet Helicid
					sourceQuests = { 65427 },	-- A New Architect
					qs = 189464,	-- Schematic: Scarlet Helicid (QS!)
					coord = { 47.7, 9.6, ZERETH_MORTIS },
					groups = {
						recipe(365076),	-- Scarlet Helicid
					},
				}),
				q(65384	, {	-- Schematic Reassimilation: Serenade
					sourceQuests = { 65427 },	-- A New Architect
					qs = 189461,	-- Schematic: Serenade (QS!)
					groups = {
						recipe(365072),	-- Serenade
					},
				}),
				q(65379, {	-- Schematic Reassimilation: Sundered Zerethsteed
					sourceQuests = { 65427 },	-- A New Architect
					qs = 189456,	-- Schematic: Sundered Zerethsteed (QS!)
					coord = { 60.6, 30.5, ZERETH_MORTIS },
					groups = {
						recipe(365042),	-- Sundered Zerethsteed
					},
				}),
				q(65389, {	-- Schematic Reassimilation: Tarachnid Creeper
					sourceQuests = { 65427 },	-- A New Architect
					qs = 189466,	-- Schematic: Tarachnid Creeper (QS!)
					coord = { 62.9, 22.0, ZERETH_MORTIS },
					groups = {
						recipe(365056),	-- Tarachnid Creeper
					},
				}),
				q(65386	, {	-- Schematic Reassimilation: Unsuccessful Prototype Fleetpod
					sourceQuests = { 65427 },	-- A New Architect
					qs = 189463,	-- Schematic: Unsuccessful Prototype Fleetpod (QS!)
					-- coord = { , , ZERETH_MORTIS },
					groups = {
						recipe(365074),	-- Unsuccessful Prototype Fleetpod
					},
				}),
				q(65395, {	-- Schematic Reassimilation: Vespoid Flutterer
					sourceQuests = { 65427 },	-- A New Architect
					qs = 189472,	-- Schematic: Vespoid Flutterer (QS!)
					coord = { 50.3, 27.1, ZERETH_MORTIS },
					groups = {
						recipe(365046),	-- Vespoid Flutterer
					},
				}),
			}),
			n(TREASURES, {
				o(375391, {	-- Protoform Schematic
					description = "Hidden atop the ramp.",
					coord = { 48.93, 40.47, 2029 },
					groups = {
						i(189473),	-- Schematic: Bronzewing Vespoid
					},
				}),
				o(375388, {	-- Protoform Schematic
					description = "Inside the top cage.",
					coord = { 64.2, 35.6, ZERETH_MORTIS },
					groups = {
						i(189477),	-- Schematic: Darkened Vombata
					},
				}),
				o(375393, {	-- Protoform Schematic
					description = "On top a pillar. Need door of shadows/flying.",
					coord = { 62.0, 43.5, ZERETH_MORTIS },
					groups = {
						i(189458),	-- Schematic: Desertwing Hunter
					},
				}),
				o(375748, {	-- Protoform Schematic
					description = "Under the platform.",
					coord = { 61.2, 42.6, ZERETH_MORTIS },
					groups = {
						i(189434),	-- Schematic: Fierce Scarabid
					},
				}),
				o(375389, {	-- Protoform Schematic
					description = "Inside the vespoid nest.",
					coord = { 62.0, 43.5, ZERETH_MORTIS },
					groups = {
						i(189475),	-- Schematic: Forged Spiteflyer
					},
				}),
				o(375694, {	-- Protoform Schematic
					description = "On top of the build and behind a pillar.",
					coord = { 31.5, 50.3, ZERETH_MORTIS },
					groups = {
						i(189465),	-- Schematic: Genesis Crawler
					},
				}),
				o(375900, {	-- Protoform Schematic
					description = "Inside a Cave.",
					coord = { 53.8, 72.5, ZERETH_MORTIS },
					groups = {
						i(189435),	-- Schematic: Multichicken
					},
				}),
				o(375383, {	-- Protoform Schematic
					description = "On top of the tree circle.",
					coord = { 58.3, 74.3, ZERETH_MORTIS },
					groups = {
						i(189444),	-- Schematic: Leaping Leporid
					},
				}),
				o(375498, {	-- Protoform Schematic
					description = "Mount or stand at precisely 52.3, 75.3. Behind the chain. Hard to spot.",
					coord = { 52.3, 75.4, ZERETH_MORTIS },
					groups = {
						i(189442),	-- Schematic: Prototickles
					},
				}),
				o(375903, {	-- Protoform Schematic
					coord = { 67.0, 69.4, ZERETH_MORTIS },
					groups = {
						i(189469),	-- Schematic: Prototype Leaper
					},
				}),
				o(375371, {	-- Protoform Schematic
					description = "Inside the building.",
					coord = { 67.4, 40.2, ZERETH_MORTIS },
					groups = {
						i(189460),	-- Schematic: Raptora Swooper
					},
				}),
				o(375486, {	-- Protoform Schematic
					description = "This can only be reached with help of Warlock/Door of Shadows/Dimensional Translators/Fiery Brimstone (Toy).",
					coord = { 57.9, 78.0, ZERETH_MORTIS },
					groups = {
						i(189446),	-- Schematic: Shelly
					},
				}),
				o(375889, {	-- Protoform Schematic
					coord = { 60.6, 30.5, ZERETH_MORTIS },
					groups = {
						i(189456),	-- Schematic: Sundered Zerethsteed
					},
				}),
				o(375370, {	-- Protoform Schematic
					description = "Inside the building.",
					coord = { 62.9, 22.0, ZERETH_MORTIS },
					groups = {
						i(189466),	-- Schematic: Tarachnid Creeper
					},
				}),
				o(375387, {	-- Protoform Schematic
					description = "On top of the pillar.",
					coord = { 67.2, 32.6, ZERETH_MORTIS },
					groups = {
						i(189443),	-- Schematic: Terror Jelly
					},
				}),
				o(375693, {	-- Protoform Schematic
					description = "Inside Locarian Esper, next to the rumble.",
					coord = { 74.7, 50.5, 2028 },
					groups = {
						i(189448),	-- Schematic: Tunneling Vombata
					},
				}),
				o(375390, {	-- Protoform Schematic
					description = "On one of the first locus platforms in the sand.",
					coord = { 50.3, 27.1, ZERETH_MORTIS },
					groups = {
						i(189472),	-- Schematic: Vespoid Flutterer
					},
				}),
				o(375479, {	-- Protoform Schematic
					description = "Underwater left to Ancient Bufonid",
					coord = { 78.1, 53.1, ZERETH_MORTIS },
					groups = {
						i(189418),	-- Schematic: Ambystan Darter
					},
				}),
				o(375981, {	-- Protoform Schematic
					description = "Atop the arch.",
					coord = { 47.7, 9.6, ZERETH_MORTIS },
					groups = {
						i(189464),	-- Schematic: Scarlet Helicid
					},
				}),
				o(375502, {	-- Protoform Schematic
					description = "Hidden in tree leaves, on branch with small orb above water.",
					coord = { 28.1, 50.0, ZERETH_MORTIS },
					groups = {
						i(189445),	-- Schematic: Microlicid
					},
				}),
				o(375270, {	-- Protoform Schematic
					description = "Requires Aealic Understanding and Chapter 6.\nUnlock Rondure Locus Arrangement at 50.5, 27.6 (close to Tertius Locus).\nGather 60 Cosmic energy and go to Interior Locus then use Arcae Locus to Rondure Alcove.\n\nHidden behind the top of the door frame near a large orb.\nDisappears when looted by another player recently.",
					coord = { 42.8, 40.6, 2029 },
					groups = {
						i(189440),	-- Schematic: Omnipotential Core
					},
				}),
				o(375746, {	-- Protoform Schematic
					description = "Requires Sopranian Understanding and Chapter 6.\nUnlock Camber Locus Arrangement at 47.7 34.5, on the back side of the Vessel's room (accessible from flying or via the Ultimus Locus).\nGather 60 Cosmic energy and go to Interior Locus then use Arcae Locus to Camber Alcove.\n\nSuccefully completing this minigame will reward a schematic.",
					coord = { 49.0, 73.1, 2029 },
					questID = 65651,
					groups = {
						i(189463),	-- Schematic: Unsuccessful Prototype Fleetpod
					},
				}),
			}),
			n(VENDORS, {
				n(181135, {	-- Servitor Interface
					coord = { 70.2, 28.6, ZERETH_MORTIS },
					groups = {
						i(189455, {	-- Schematic: Pale Regal Cervid
							sourceAchievement = 15402,	-- Cyphers of the First Ones
							timeline = { ADDED_11_0_7 },
						}),
					},
				}),
			}),
			n(CRAFTABLES, {
				filter(BATTLE_PETS, {
					i(189363, {	-- Ambystan Darter (PET!)
						_cost = {
							{ "i", GENESIS, 250 },
							{ "i", AMBYSTAN_LATTICE, 1 },
							{ "i", 189160, 1 },	-- 1x Glimmer of Focus
						},
					}),
					i(189369, {	-- Archetype of Animation (PET!)
						_cost = {
							{ "i", GENESIS, 300 },
							{ "i", GEOMENTAL_LATTICE, 1 },
							{ "i", 189157, 1 },	-- 1x Glimmer of Animation
						},
					}),
					i(189380, {	-- Archetype of Cunning (PET!)
						_cost = {
							{ "i", GENESIS, 300 },
							{ "i", VIPERID_LATTICE, 1 },
							{ "i", 189158, 1 },	-- 1x Glimmer of Cunning
						},
					}),
					i(187795, {	-- Archetype of Discovery (PET!)
						_cost = {
							{ "i", GENESIS, 300 },
							{ "i", VOMBATA_LATTICE, 1 },
							{ "i", 189159, 1 },	-- 1x Glimmer of Discovery
						},
					}),
					i(187713, {	-- Archetype of Focus (PET!)
						_cost = {
							{ "i", GENESIS, 300 },
							{ "i", UNFORMED_LATTICE, 1 },
							{ "i", 189160, 1 },	-- 1x Glimmer of Focus
						},
					}),
					i(189383, {	-- Archetype of Malice (PET!)
						_cost = {
							{ "i", GENESIS, 300 },
							{ "i", VESPOID_LATTICE, 1 },
							{ "i", 189161, 1 },	-- 1x Glimmer of Malice
						},
					}),
					i(187928, {	-- Archetype of Metamorphosis (PET!)
						_cost = {
							{ "i", GENESIS, 300 },
							{ "i", AMBYSTAN_LATTICE, 1 },
							{ "i", 189162, 1 },	-- 1x Glimmer of Metamorphosis
						},
					}),
					i(187803, {	-- Archetype of Motion (PET!)
						_cost = {
							{ "i", GENESIS, 300 },
							{ "i", PROTO_AVIAN_LATTICE, 1 },
							{ "i", 189163, 1 },	-- 1x Glimmer of Motion
						},
					}),
					i(189375, {	-- Archetype of Multiplicity (PET!)
						_cost = {
							{ "i", GENESIS, 300 },
							{ "i", LEPROID_LATTICE, 1 },
							{ "i", 189164, 1 },	-- 1x Glimmer of Multiplicity
						},
					}),
					i(189381, {	-- Archetype of Predation (PET!)
						_cost = {
							{ "i", GENESIS, 300 },
							{ "i", TARRACHNID_LATTICE, 1 },
							{ "i", 189165, 1 },	-- 1x Glimmer of Predation
						},
					}),
					i(189371, {	-- Archetype of Renewal (PET!)
						_cost = {
							{ "i", GENESIS, 300 },
							{ "i", AURELID_LATTICE, 1 },
							{ "i", 189166, 1 },	-- 1x Glimmer of Renewal
						},
					}),
					i(189367, {	-- Archetype of Satisfaction (PET!)
						_cost = {
							{ "i", GENESIS, 300 },
							{ "i", POULTRID_LATTICE, 1 },
							{ "i", 189167, 1 },	-- 1x Glimmer of Satisfaction
						},
					}),
					i(189382, {	-- Archetype of Serenity (PET!)
						_cost = {
							{ "i", GENESIS, 300 },
							{ "i", BUFONID_LATTICE, 1 },
							{ "i", 189168, 1 },	-- 1x Glimmer of Serenity
						},
					}),
					i(189364, {	-- Archetype of Survival (PET!)
						_cost = {
							{ "i", GENESIS, 300 },
							{ "i", SCARABID_LATTICE, 1 },
							{ "i", 189169, 1 },	-- 1x Glimmer of Survival
						},
					}),
					i(189377, {	-- Archetype of Vigilance (PET!)
						_cost = {
							{ "i", GENESIS, 300 },
							{ "i", HELICID_LATTICE, 1 },
							{ "i", 189170, 1 },	-- 1x Glimmer of Vigilance
						},
					}),
					i(189365, {	-- Fierce Scarabid (PET!)
						_cost = {
							{ "i", GENESIS, 400 },
							{ "i", SCARABID_LATTICE, 1 },
							{ "i", 189163, 1 },	-- 1x Glimmer of Motion
						},
					}),
					i(189374, {	-- Leaping Leporid (PET!)
						_cost = {
							{ "i", GENESIS, 250 },
							{ "i", LEPROID_LATTICE, 1 },
							{ "i", 189166, 1 },	-- 1x Glimmer of Renewal
						},
					}),
					i(189376, {	-- Microlicid (PET!)
						_cost = {
							{ "i", GENESIS, 150 },
							{ "i", HELICID_LATTICE, 1 },
							{ "i", 189167, 1 },	-- 1x Glimmer of Satisfaction
						},
					}),
					i(189368, {	-- Multichicken (PET!)
						_cost = {
							{ "i", GENESIS, 350 },
							{ "i", POULTRID_LATTICE, 1 },
							{ "i", 189164, 1 },	-- 1x Glimmer of Multiplicity
						},
					}),
					i(187734, {	-- Omnipotential Core (PET!)
						_cost = {
							{ "i", GENESIS, 350 },
							{ "i", UNFORMED_LATTICE, 1 },
							{ "i", 189157, 1 },	-- 1x Glimmer of Animation
						},
					}),
					i(189373, {	-- Prototickles (PET!)
						_cost = {
							{ "i", GENESIS, 450 },
							{ "i", AURELID_LATTICE, 1 },
							{ "i", 189159, 1 },	-- 1x Glimmer of Discovery
						},
					}),
					i(187733, {	-- Resonant Echo (PET!)
						_cost = {
							{ "i", GENESIS, 250 },
							{ "i", UNFORMED_LATTICE, 1 },
							{ "i", 189169, 1 },	-- 1x Glimmer of Survival
						},
					}),
					i(189378, {	-- Shelly (PET!)
						_cost = {
							{ "i", GENESIS, 400 },
							{ "i", HELICID_LATTICE, 1 },
							{ "i", 189168, 1 },	-- 1x Glimmer of Serenity
						},
					}),
					i(189370, {	-- Stabilized Geomental (PET!)
						_cost = {
							{ "i", GENESIS, 400 },
							{ "i", GEOMENTAL_LATTICE, 1 },
							{ "i", 189162, 1 },	-- 1x Glimmer of Metamorphosis
						},
					}),
					i(189372, {	-- Terror Jelly (PET!)
						_cost = {
							{ "i", GENESIS, 400 },
							{ "i", AURELID_LATTICE, 1 },
							{ "i", 189165, 1 },	-- 1x Glimmer of Predation
						},
					}),
					i(187798, {	-- Tunneling Vombata (PET!)
						_cost = {
							{ "i", GENESIS, 350 },
							{ "i", VOMBATA_LATTICE, 1 },
							{ "i", 189158, 1 },	-- 1x Glimmer of Cunning
						},
					}),
					i(189366, {	-- Violent Poultrid (PET!)
						_cost = {
							{ "i", GENESIS, 200 },
							{ "i", POULTRID_LATTICE, 1 },
							{ "i", 189161, 1 },	-- 1x Glimmer of Malice
						},
					}),
					i(189379, {	-- Viperid Menace (PET!)
						_cost = {
							{ "i", GENESIS, 150 },
							{ "i", VIPERID_LATTICE, 1 },
							{ "i", 189170, 1 },	-- 1x Glimmer of Vigilance
						},
					}),
				}),
				filter(MOUNTS, {
					i(187632, {	-- Adorned Vombata (MOUNT!)
						_cost = {
							{ "i", GENESIS, 450 },
							{ "i", VOMBATA_LATTICE, 1 },
							{ "i", 189174, 1 },	-- 1x Lens of Focused Intention
						},
					}),
					i(187670, {	-- Bronze Helicid (MOUNT!)
						_cost = {
							{ "i", GENESIS, 400 },
							{ "i", HELICID_LATTICE, 1 },
							{ "i", 189179, 1 },	-- 1x Unalloyed Bronze Ingot
						},
					}),
					i(187663, {	-- Bronzewing Vespoid (MOUNT!)
						_cost = {
							{ "i", GENESIS, 350 },
							{ "i", VESPOID_LATTICE, 1 },
							{ "i", 189179, 1 },	-- 1x Unalloyed Bronze Ingot
						},
					}),
					i(187665, {	-- Buzz (MOUNT!)
						_cost = {
							{ "i", GENESIS, 500 },
							{ "i", VESPOID_LATTICE, 1 },
							{ "i", 189176, 1 },	-- 1x Protoform Sentience Crown
						},
					}),
					i(187630, {	-- Curious Crystalsniffer (MOUNT!)
						_cost = {
							{ "i", GENESIS, 400 },
							{ "i", VOMBATA_LATTICE, 1 },
							{ "i", 189172, 1 },	-- 1x Crystallized Echo of the First Song
						},
					}),
					i(187631, {	-- Darkened Vombata (MOUNT!)
						_cost = {
							{ "i", GENESIS, 450 },
							{ "i", VOMBATA_LATTICE, 1 },
							{ "i", 189175, 1 },	-- 1x Mawforged Bridle
						},
					}),
					i(187638, {	-- Deathrunner (MOUNT!)
						_cost = {
							{ "i", GENESIS, 450 },
							{ "i", CREVID_LATTICE, 1 },
							{ "i", 189178, 1 },	-- 1x Tools of Incomprehensible Experimentation
						},
					}),
					i(187666, {	-- Desertwing Hunter (MOUNT!)
						_cost = {
							{ "i", GENESIS, 400 },
							{ "i", RAPTORA_LATTICE, 1 },
							{ "i", 189180, 1 },	-- 1x Wind's Infinite Call
						},
					}),
					i(187664, {	-- Forged Spiteflyer (MOUNT!)
						_cost = {
							{ "i", GENESIS, 450 },
							{ "i", VESPOID_LATTICE, 1 },
							{ "i", 189173, 1 },	-- 1x Eternal Ragepearl
						},
					}),
					i(187677, {	-- Genesis Crawler (MOUNT!)
						_cost = {
							{ "i", GENESIS, 400 },
							{ "i", TARRACHNID_LATTICE, 1 },
							{ "i", 189171, 1 },	-- 1x Bauble of Pure Innovation
						},
					}),
					i(187683, {	-- Goldplate Bufonid (MOUNT!)
						_cost = {
							{ "i", GENESIS, 400 },
							{ "i", BUFONID_LATTICE, 1 },
							{ "i", 189171, 1 },	-- 1x Bauble of Pure Innovation
						},
					}),
					i(190580, {	-- Heartbond Lupine (MOUNT!)
						_cost = {
							{ "i", GENESIS, 500 },
							{ "i", LUPINE_LATTICE, 1 },
							{ "i", 189172, 1 },	-- 1x Crystallized Echo of the First Song
						},
					}),
					i(187679, {	-- Ineffable Skitterer (MOUNT!)
						_cost = {
							{ "i", GENESIS, 500 },
							{ "i", TARRACHNID_LATTICE, 1 },
							{ "i", 189176, 1 },	-- 1x Protoform Sentience Crown
						},
					}),
					i(187667, {	-- Mawdapted Raptora (MOUNT!)
						_cost = {
							{ "i", GENESIS, 350 },
							{ "i", RAPTORA_LATTICE, 1 },
							{ "i", 189175, 1 },	-- 1x Mawforged Bridle
						},
					}),
					i(187639, {	-- Pale Regal Cervid (MOUNT!)
						_cost = {
								{ "i", GENESIS, 400 },
								{ "i", CREVID_LATTICE, 1 },
								{ "i", 189176, 1 },	-- 1x Protoform Sentience Crown
							},
					}),
					i(188809, {	-- Prototype Leaper (MOUNT!)
						_cost = {
							{ "i", GENESIS, 350 },
							{ "i", BUFONID_LATTICE, 1 },
							{ "i", 189178, 1 },	-- 1x Tools of Incomprehensible Experimentation
						},
					}),
					i(187668, {	-- Raptora Swooper (MOUNT!)
						_cost = {
							{ "i", GENESIS, 450 },
							{ "i", RAPTORA_LATTICE, 1 },
							{ "i", 189173, 1 },	-- 1x Eternal Ragepearl
						},
					}),
					i(188810, {	-- Russet Bufonid (MOUNT!)
						_cost = {
							{ "i", GENESIS, 350 },
							{ "i", BUFONID_LATTICE, 1 },
							{ "i", 189174, 1 },	-- 1x Lens of Focused Intention
						},
					}),
					i(187641, {	-- Sundered Zerethsteed (MOUNT!)
						_cost = {
							{ "i", GENESIS, 300 },
							{ "i", CREVID_LATTICE, 1 },
							{ "i", 189175, 1 },	-- 1x Mawforged Bridle
						},
					}),
					i(187669, {	-- Serenade (MOUNT!)
						_cost = {
							{ "i", GENESIS, 500 },
							{ "i", HELICID_LATTICE, 1 },
							{ "i", 189172, 1 },	-- 1x Crystallized Echo of the First Song
						},
					}),
					i(187672, {	-- Scarlet Helicid (MOUNT!)
						_cost = {
							{ "i", GENESIS, 350 },
							{ "i", HELICID_LATTICE, 1 },
							{ "i", 189177, 1 },	-- 1x Revelation Key
						},
					}),
					i(187678, {	-- Tarachnid Creeper (MOUNT!)
						_cost = {
							{ "i", GENESIS, 450 },
							{ "i", TARRACHNID_LATTICE, 1 },
							{ "i", 189177, 1 },	-- 1x Revelation Key
						},
					}),
					i(187671, {	-- Unsuccessful Prototype Fleetpod (MOUNT!)
						_cost = {
							{ "i", GENESIS, 300 },
							{ "i", HELICID_LATTICE, 1 },
							{ "i", 189178, 1 },	-- 1x Tools of Incomprehensible Experimentation
						},
					}),
					i(187660, {	-- Vespoid Flutterer (MOUNT!)
						_cost = {
							{ "i", GENESIS, 400 },
							{ "i", VESPOID_LATTICE, 1 },
							{ "i", 189180, 1 },	-- 1x Wind's Infinite Call
						},
					}),
				}),
			}),
		}),
	},
});
