---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(KUL_TIRAS, MECHAGON, {
	timeline = { ADDED_8_2_0 },
	groups = {
		n(WORLD_QUESTS, sharedData({
			lvl = { 50 },
			isWorldQuest = true,
		}, {
			petbattle(q(56396, {	-- Creakclank
				filterID = BATTLE_PETS,
			})),
			petbattle(q(56397, {	-- CK-9 Micro-Oppression Unit
				filterID = BATTLE_PETS,
			})),
			petbattle(q(56393, {	-- Gnomefeaster
				filterID = BATTLE_PETS,
			})),
			petbattle(q(56395, {	-- Goldenbot XD
				filterID = BATTLE_PETS,
			})),
			q(56139, {	-- Junkyard Treasures
				groups = {
					i(168832),	-- Galvanic Oscillator
				},
			}),
			q(55901, {	-- Rustbolt Rebellion
				groups = {
					i(168832),	-- Galvanic Oscillator
				},
			}),
			q(56141, {	-- Security First
				groups = {
					objective(1, {	-- 0/3 Rare Enemies slain in Mechagon
						providers = {
							{ "n", 149847 },	-- Crazed Trogg
							{ "n", 150937 },	-- Seaspit
							{ "n", 151308 },	-- Boggac Skullbash
							{ "n", 151672 },	-- Mecharantula
							{ "n", 151933 },	-- Malfunctioning Beastbot
							{ "n", 152007 },	-- Killsaw
							{ "n", 152570 },	-- Crazed Trogg
							{ "n", 153205 },	-- Gemicide
							{ "n", 154153 },	-- Enforcer KX-T57
							{ "n", 154701 },	-- Gorged Gear-Cruncher
							{ "n", 150342 },	-- Earthbreaker Gulroc
							{ "n", 151124 },	-- Mechagonian Nullifier
						},
					}),
					i(168832),	-- Galvanic Oscillator
				},
			}),
			petbattle(q(56394, {	-- Sputtertube
				filterID = BATTLE_PETS,
			})),
			petbattle(q(56399, {	-- Unit 6
				filterID = BATTLE_PETS,
			})),
			petbattle(q(56400, {	-- Unit 17
				filterID = BATTLE_PETS,
			})),
			petbattle(q(56398, {	-- Unit 35
				filterID = BATTLE_PETS,
			})),
		})),
	},
});
