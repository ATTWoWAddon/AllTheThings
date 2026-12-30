---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local CAN_DROP_FROM_ANY_OF_THE_REPEATABLE_TREASURES_DESCRIPTION = createLocalizationString({
	readable = "Can drop from any of the repeatable Treasures in the various BFA zones.",
	constant = "CAN_DROP_FROM_ANY_OF_THE_REPEATABLE_TREASURES_DESCRIPTION",
	export = true,
	text = {
		en = "Can drop from any of the repeatable Treasures in the various BFA zones.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可以从争霸艾泽拉斯各区域的任意可重复宝藏中掉落。",
		-- TODO: tw = "",
	},
});

root(ROOTS.Zones, {
	m(ZANDALAR, {
		n(ZONE_REWARDS, {
			i(163856, {	-- Ancient Pilgrimage Scrollcasing
				description = CAN_DROP_FROM_ANY_OF_THE_REPEATABLE_TREASURES_DESCRIPTION,
			}),
			i(163857, {	-- Azerite Armor Cache
				sym = {
					{"sub", "bfa_azerite_armor_chest" },
				},
			}),
			i(158116),	-- Bonehex Claws
			i(158125),	-- Bonehex Warmaul
			i(158126),	-- Dazar'alor Polearm
			i(158124),	-- Dinobone Cracker
			i(162458),	-- Gilded Hex-Maw
			i(162455),	-- Golden Empire Buckler
			i(158135),	-- Golden EmpirBroadsword
			i(158136),	-- Golden Empire Hexer
			i(162457),	-- Loa-Bound Defender
			i(162459),	-- Loa-Pledged Rod
			i(158110),	-- Razorbone Carver
			i(158118),	-- Razorbone Claws
			i(158123),	-- Razorbone Skullcracker
			i(158127),	-- Razorbone Spear
			i(158120),	-- Salt Coast Headcracker
			i(158117),	-- Salt Coast Knuckles
			i(158134),	-- Salt Coast Piercer
			i(158122),	-- Spirit Bog Scepter
			i(158108, {	-- Whisperfen Chopper
				races = HORDE_ONLY,
			}),
			i(158111, {	-- Whisperfen Hewer
				races = HORDE_ONLY,
			}),
			i(158128, {	-- Whisperfen Polearm
				races = HORDE_ONLY,
			}),
			i(158131, {	-- Whisperfen Staff
				races = HORDE_ONLY,
			}),
			i(158112),	-- Zandalari Greatbow
			i(158133),	-- Zandalari Machete
			i(158129),	-- Zandalari Warstaff
			i(158115),	-- Zem'lan Cutter
			i(158109),	-- Zem'lan Hacker
			i(158132),	-- Zem'lan Slicer
			i(158121),	-- Zocalo Crusher
			i(158130),	-- Zocalo Pummeler
			i(158114),	-- Zocalo Stabber
			i(158154),	-- Emblem of Zandalar
			i(158153),	-- Gilded Loa Figurine
			i(158152),	-- Golden Empire Signet
			i(158151),	-- Zandalari Band
			i(158155),	-- Dinobone Charm
		}),
	}),
});
