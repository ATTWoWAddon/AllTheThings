---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local ONLY_DROPS_AFTER_SMASHED_PORTAL_GENERATOR_HAS_BEEN_DESCRIPTION = createLocalizationString({
	readable = "Only drops after Smashed Portal Generator has been collected.",
	constant = "ONLY_DROPS_AFTER_SMASHED_PORTAL_GENERATOR_HAS_BEEN_DESCRIPTION",
	export = true,
	text = {
		en = "Only drops after |cFFFFFFFFSmashed Portal Generator|r has been collected.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "只有在收集到|cFFFFFFFF破损的传送门发生器|r后才会掉落。",
		-- TODO: tw = "",
	},
});

maproot(BROKEN_ISLES, ARGUS, ANTORAN_WASTES, {
	n(ZONE_DROPS, {
		header(HEADERS.NPC, 127943, {	-- Vishax's Portal
			i(152940, {	-- Arc Circuit
				description = ONLY_DROPS_AFTER_SMASHED_PORTAL_GENERATOR_HAS_BEEN_DESCRIPTION,
				crs = {
					127597,	-- Eredar War-Mind
					126233,	-- Eredar War-Mind
					127596,	-- Felsworn Myrmidon
					126168,	-- Felsworn Myrmidon
				},
			}),
			i(152941, {	-- Conductive Sheath
				description = ONLY_DROPS_AFTER_SMASHED_PORTAL_GENERATOR_HAS_BEEN_DESCRIPTION,
				crs = {
					127597,	-- Eredar War-Mind
					126233,	-- Eredar War-Mind
					127596,	-- Felsworn Myrmidon
					126168,	-- Felsworn Myrmidon
				},
			}),
			i(152891, {	-- Power Cell
				description = ONLY_DROPS_AFTER_SMASHED_PORTAL_GENERATOR_HAS_BEEN_DESCRIPTION,
				crs = {
					127597,	-- Eredar War-Mind
					126233,	-- Eredar War-Mind
					127596,	-- Felsworn Myrmidon
					126168,	-- Felsworn Myrmidon
				},
			}),
			i(152890, {	-- Smashed Portal Generator
				crs = {
					127598,	-- Immortal Netherwalker
					126244,	-- Immortal Netherwalker
				},
			}),
			i(152965, {	-- Vishax's Portal Generator (QS!)
				description = [[~L.COLLECT_SMASHED_PORTAL_GENERATOR_CONDUCTIVE_SHEATH_ARC_CIRCUIT_DESCRIPTION]],
				cost = {
					{ "i", 152890, 1 },	-- Smashed Portal Generator
					{ "i", 152940, 1 },	-- Arc Circuit
					{ "i", 152941, 1 },	-- Conductive Sheath
					{ "i", 152891, 1 },	-- Power Cell
				},
			}),
		}),
		i(152786, {	-- Call of the Devourer
			crs = {
				126193,	-- Antoran Defender
				126171,	-- Tormented Ritualist
			},
		}),
	}),
});
