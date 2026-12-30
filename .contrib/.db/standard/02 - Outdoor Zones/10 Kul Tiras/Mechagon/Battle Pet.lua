---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local RARE_PET_SHARES_SPAWNS_WITH_RUSTYROOT_SNOOTER_DESCRIPTION = createLocalizationString({
	readable = "Rare pet. Shares spawns with Rustyroot Snooter.",
	constant = "RARE_PET_SHARES_SPAWNS_WITH_RUSTYROOT_SNOOTER_DESCRIPTION",
	export = true,
	text = {
		en = "Rare pet. Shares spawns with |cFFFFD700Rustyroot Snooter|r.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "稀有宠物。与|cFFFFD700锈根喷鼻猪|r共享刷新。",
		-- TODO: tw = "",
	},
});
local RARE_PET_SHARES_SPAWNS_WITH_JUNKHEAP_ROACH_DESCRIPTION = createLocalizationString({
	readable = "Rare pet. Shares spawns with Junkheap Roach.",
	constant = "RARE_PET_SHARES_SPAWNS_WITH_JUNKHEAP_ROACH_DESCRIPTION",
	export = true,
	text = {
		en = "Rare pet. Shares spawns with |cFFFFD700Junkheap Roach|r.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "稀有宠物。与|cFFFFD700废料堆蟑螂|r共享刷新。",
		-- TODO: tw = "",
	},
});
local RARE_PET_SHARES_SPAWNS_WITH_FLEETING_FROG_DESCRIPTION = createLocalizationString({
	readable = "Rare pet. Shares spawns with Fleeting Frog.",
	constant = "RARE_PET_SHARES_SPAWNS_WITH_FLEETING_FROG_DESCRIPTION",
	export = true,
	text = {
		en = "Rare pet. Shares spawns with |cFFFFD700Fleeting Frog|r.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "稀有宠物。与|cFFFFD700闪现蛙|r共享刷新。",
		-- TODO: tw = "",
	},
});

maproot(KUL_TIRAS, MECHAGON, {
	timeline = { ADDED_8_2_0 },
	groups = {
		petbattle(filter(BATTLE_PETS, {
			n(QUESTS, {
				q(56442, {	-- Broken Unit 6
					qs = 169621,	-- Broken Unit 6 (QS!)
					coord = { 39.5, 40.2, MECHAGON },
					crs = { 154928 },	-- Unit 6
				}),
				q(56440, {	-- Can of Critter Spray
					qs = 169619,	-- Can of Critter Spray (QS!)
					coord = { 65.4, 57.6, MECHAGON },
					crs = { 154926 },	-- CK-9 Micro-Oppression Unit
				}),
				q(56441, {	-- Cluckbox
					qs = 169620,	-- Cluckbox (QS!)
					coord = { 51.1, 45.4, MECHAGON },
					crs = { 154927 },	-- Unit 35
				}),
				q(56438, {	-- Flashing Siren
					qs = 169617,	-- Flashing Siren (QS!)
					coord = { 60.6, 56.9, MECHAGON },
					crs = { 154924 },	-- Goldenbot XD
				}),
				q(56439, {	-- Mechanical Egg Sac
					qs = 169618,	-- Mechanical Egg Sac (QS!)
					coord = { 59.2, 50.9, MECHAGON },
					crs = { 154925 },	-- Creakclank
				}),
				q(56443, {	-- Mechanical Eye
					qs = 169622,	-- Mechanical Eye (QS!)
					coord = { 72.1, 72.9, MECHAGON },
					crs = { 154929 },	-- Unit 17
				}),
				q(56437, {	-- Rusty Tube
					qs = 169616,	-- Rusty Tube (QS!)
					coord = { 60.7, 46.5, MECHAGON },
					crs = { 154923 },	-- Sputtertube
				}),
				q(56436, {	-- Small Skull
					qs = 169615,	-- Small Skull (QS!)
					coord = { 64.7, 64.6, MECHAGON },
					crs = { 154922 },	-- Gnomefeaster
				}),
			}),
			pet(2662, {	-- Duskytooth Snooter (PET!)
				description = RARE_PET_SHARES_SPAWNS_WITH_RUSTYROOT_SNOOTER_DESCRIPTION
			}),
			pet(2664, {	-- Experimental Roach (PET!)
				description = RARE_PET_SHARES_SPAWNS_WITH_JUNKHEAP_ROACH_DESCRIPTION
			}),
			pet(2665),	-- Fleeting Frog (PET!)
			pet(2663),	-- Junkheap Roach (PET!)
			pet(2676),	-- Malfunctioning Microbot (PET!)
			pet(2670),	-- Mechagon Marmot (PET!)
			pet(2667),	-- Motorized Croaker (PET!)
			pet(2669),	-- Rustbolt Clucker (PET!)
			pet(2661),	-- Rustyroot Snooter (PET!)
			pet(2673),	-- Scrapyard Tunneler (PET!)
			pet(2671),	-- Specimen 97 (PET!)
			pet(2666, {	-- Yellow Junkhopper (PET!)
				description = RARE_PET_SHARES_SPAWNS_WITH_FLEETING_FROG_DESCRIPTION
			}),
		})),
	},
});
