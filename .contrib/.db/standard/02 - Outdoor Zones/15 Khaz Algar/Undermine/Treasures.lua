---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local ON_THE_ROOF_DESCRIPTION = createLocalizationString({
	readable = "On the roof.",
	constant = "ON_THE_ROOF_DESCRIPTION",
	export = true,
	text = {
		en = "On the roof.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在屋顶上。",
		-- TODO: tw = "",
	},
});
local TURN_THE_NEARBY_VALVE_TO_SPEW_THE_DICE_DESCRIPTION = createLocalizationString({
	readable = "Turn the nearby valve to spew the dice onto the walkway.",
	constant = "TURN_THE_NEARBY_VALVE_TO_SPEW_THE_DICE_DESCRIPTION",
	export = true,
	text = {
		en = "Turn the nearby valve to spew the dice onto the walkway.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "转动附近的阀门，将骰子喷到步道上。",
		-- TODO: tw = "",
	},
});
local UNDERGROUND_IN_THE_NEARBY_SEWER_DESCRIPTION = createLocalizationString({
	readable = "Underground in the nearby sewer.",
	constant = "UNDERGROUND_IN_THE_NEARBY_SEWER_DESCRIPTION",
	export = true,
	text = {
		en = "Underground in the nearby sewer.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "位于附近下水道的地下。",
		-- TODO: tw = "",
	},
});
local INSIDE_THE_CAVE_ON_A_TABLE_DESCRIPTION = createLocalizationString({
	readable = "Inside the cave on a table.",
	constant = "INSIDE_THE_CAVE_ON_A_TABLE_DESCRIPTION",
	export = true,
	text = {
		en = "Inside the cave on a table.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在洞穴内的一张桌子上。",
		-- TODO: tw = "",
	},
});
local YOU_WILL_ONLY_BE_ABLE_TO_OBTAIN_THE_DESCRIPTION = createLocalizationString({
	readable = "You will only be able to obtain the recipe if you already know the Classic cooking reci...",
	constant = "YOU_WILL_ONLY_BE_ABLE_TO_OBTAIN_THE_DESCRIPTION",
	export = true,
	text = {
		en = "You will only be able to obtain the recipe if you already know the Classic cooking recipe: Undermine Clam Chowder.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "只有已学会经典烹饪食谱“安德麦蚌肉杂烩”，才能获得这张食谱。",
		-- TODO: tw = "",
	},
});
local ON_THE_ROOF_FCE3E_DESCRIPTION = createLocalizationString({
	readable = "On the roof",
	constant = "ON_THE_ROOF_FCE3E_DESCRIPTION",
	export = true,
	text = {
		en = "On the roof",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在屋顶上",
		-- TODO: tw = "",
	},
});

maproot(KHAZ_ALGAR, UNDERMINE, {
	n(TREASURES, {
		o(469858, {	-- Shiny Trash Can
			-- entire map, basically
			-- trash items, crystals, valorstones
			-- currency(3226),	-- Market Research
		}),
		o(469857, {	-- Overflowing Dumpster
			-- entire map
			-- currency(3226),	-- Market Research
			i(234741),	-- Miscellaneous Mechanica
		}),
		--
		o(502908, {	-- A Threatening Letter
			coord = { 27.3, 70.6, UNDERMINE },
			questID = 86567,
		}),
		o(476066, {	-- Abandoned Toolbox
			description = ON_THE_ROOF_DESCRIPTION,
			coord = { 40.8, 21.3, UNDERMINE },
			questID = 85422,
		}),
		o(495592, {	-- Blackened Dice
			description = TURN_THE_NEARBY_VALVE_TO_SPEW_THE_DICE_DESCRIPTION,
			coord = { 39.0, 59.6, UNDERMINE },
			questID = 85814,
			groups = {
				i(235255),	-- Durable Dice
			},
		}),
		o(504096, {	-- Crumpled Schematics
			coord = { 42.3, 82.2, UNDERMINE },
			questID = 86487,
			groups = { i(235037) },	-- Crumpled Schematic: Wormhole Generator: Undermine (CI!)
		}),
		o(493305, {	-- Exploded Plunger
			coord = { 49.6, 90.2, UNDERMINE },
			questID = 85698,
			groups = {
				i(235238),	-- Exploded Plunger
			},
		}),
		o(502914, {	-- Extractor Drill X-78 Safety Guide
			coord = { 67.3, 98.1, THE_RINGING_DEEPS },
			questID = 86569,
		}),
		o(499090, {	-- Fireworks Hat
			provider = { "n", 233720 },	-- vignette
			coord = { 55.9, 51.7, UNDERMINE },
			questID = 85856,
			groups = {
				q(85838, {
					name = "Original spot",
					coord = { 57.9, 52.9, UNDERMINE },
				}),
				q(85839, {
					name = "Next spot",
					coord = { 55.9, 51.7, UNDERMINE },
				}),
				--
				i(235220),	-- Fireworks Hat (TOY!)
				i(235266),	-- Fireworked Hat
			},
		}),
		o(502893, {	-- First Half of Noggenfogger's Journal
			description = UNDERGROUND_IN_THE_NEARBY_SEWER_DESCRIPTION,
			coord = { 39.6, 26.9, UNDERMINE },
			questID = 86572,
		}),
		o(502903, {	-- Gallywix's Notes
			description = INSIDE_THE_CAVE_ON_A_TABLE_DESCRIPTION,
			sourceQuest = 83129,	-- Nowhere Left to Hide
			coord = { 60.9, 64.3, UNDERMINE },
			questID = 86573,
		}),
		o(493307, {	-- Inert Plunger?
			coord = { 49.7, 90.2, UNDERMINE },
			questID = 85694,
		}),
		i(236961, {	-- Inoperative Gorillion / Inoperative Mega-Mecha Gorilla (post 11.2.0) (QS!)
			cost = {
				{ "i", 234431, 1 },	-- Gorillion Batteries / Mega-Mecha Gorilla Batteries (post 11.2.0)
				{ "i", 234433, 1 },	-- Gorillion Chasis / Mega-Mecha Chasis (post 11.2.0)
				{ "i", 234432, 1 },	-- Gorillion Engine / Mega-Mecha Engine (post 11.2.0)
				{ "i", 234427, 1 },	-- Gorillion Fork / Mega-Mecha Fork (post 11.2.0)
				{ "i", 234430, 1 },	-- Gorillion Grease / Mega-Mecha Grease (post 11.2.0)
			},
		}),
		o(499119, {	-- Lonely Tub
			coord = { 59.3, 19.0, UNDERMINE },
			questID = 85860,
			groups = {
				q(85858, {
					name = "Use nearby fire extinguisher on the Lonely Tub.",
					coord = { 58.8, 18.0, UNDERMINE },
				}),
				i(235279),	-- Scorched Shorts (COSMETIC!)
			},
		}),
		o(477373, {	-- Marooned Floatmingo
			coord = { 63.8, 32.2, UNDERMINE },
			questID = 85494,
			groups = {
				i(235273),	-- Distracting Floatmingo
			},
		}),
		o(502917, {	-- Misplaced Work Order
			coord = { 65.6, 14.2, UNDERMINE },
			questID = 86568,	-- spellID 1214841
		}),
		o(474398, {	-- Muff's Auto-Locker
			coord = { 34.3, 82.7, UNDERMINE },
			questID = 85117,
			groups = {
				i(234433),	-- Gorillion Chasis
			},
		}),
		o(474393, {	-- Muff's Auto-Locker
			coord = { 71.3, 85.7, UNDERMINE },
			questID = 85114,
			groups = {
				i(234430),	-- Gorillion Grease
			},
		}),
		o(474397, {	-- Muff's Auto-Locker
			coord = { 56.6, 55.3, UNDERMINE },
			questID = 85116,
			groups = {
				i(234432),	-- Gorillion Engine
			},
		}),
		o(467468, {	-- Muff's Auto-Locker
			coord = { 23.8, 45.4, UNDERMINE },
			questID = 85072,
			groups = {
				i(234427),	-- Gorillion Fork
			},
		}),
		o(474396, {	-- Muff's Auto-Locker
			coord = { 75.1, 23.0, UNDERMINE },
			questID = 85115,
			groups = {
				i(234431),	-- Gorillion Batteries
			},
		}),
		o(476068, {	-- Papa's Prized Putter
			coord = { 74.6, 79.9, UNDERMINE },
			questID = 85424,
			groups = {
				i(234821),	-- Papa's Prized Putter
			},
		}),
		o(477363, {	-- Particularly Nice Lamp
			coord = { 39.4, 61.0, UNDERMINE },
			questID = 85492,
			groups = {
				i(235221),	-- Particularly Bright Lightbulb
			},
		}),
		o(476070, {	-- Potent Potable
			coord = { 69.6, 21.4, UNDERMINE },
			questID = 85426,
			groups = {
				i(235230),	-- Impotent Potable
			},
		}),
		o(499605, {	-- Rocket Drill Safety Manual
			coord = { 72.9, 73.2, THE_RINGING_DEEPS },
			questID = 86570,
		}),
		o(502902, {	-- Second Half of Noggenfogger's Journal
			coord = { 32.8, 58.9, UNDERMINE },
			questID = 86571,
		}),
		o(499207, {	-- Suspicious Book
			provider = { "n", 233775 },	-- vignette
			coord = { 49.8, 65.5, UNDERMINE },
			questID = 85868,
			groups = {
				-- TODO: probably need another look
				q(85866, {
					name = "Original spot",
					coord = { 49.8, 66.2, UNDERMINE },
				}),
				q(85867, {
					name = "Next spot",
					coord = { 49.5, 64.5, UNDERMINE },
				}),
				--
				i(235283),	-- Bashful Book
			},
		}),
		o(509567, {	-- The Undermine Guide to Authentic Cooking
			description = YOU_WILL_ONLY_BE_ABLE_TO_OBTAIN_THE_DESCRIPTION,
			coord = { 38.5, 88.5, UNDERMINE },
			groups = { i(235800) },	-- Recipe: Authentic Undermine Clam Chowder (RECIPE!)
		}),
		o(477376, {	-- Trick Deck of Cards
			coord = { 43.6, 51.5, UNDERMINE },
			questID = 85496,
		}),
		o(477374, {	-- Uncracked Cold Ones
			coord = { 53.3, 52.6, UNDERMINE },
			questID = 85495,
			groups = {
				i(234951),	-- Uncracked Cold Ones (TOY!)
			},
		}),
		o(490816, {	-- Unexploded Fireworks
			description = ON_THE_ROOF_FCE3E_DESCRIPTION,
			coord = { 48.4, 43.1, UNDERMINE },
			questID = 85683,
			groups = {
				i(235042),	-- Imminently Exploding Fireworks
			},
		}),
		o(476071, {	-- Unsupervised Takeout
			coord = { 26.7, 42.6, UNDERMINE },
			questID = 85425,
			groups = {
				i(233118),	-- Incontinental Takeout
				i(7341),	-- Cubic Zirconia Ring (probably placeholder?)
			},
		}),
	}),
});
