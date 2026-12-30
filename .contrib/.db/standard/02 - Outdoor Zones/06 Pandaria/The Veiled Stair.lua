-- Descriptions used by this file.
local LOCATED_ON_A_BARREL_ON_THE_SECOND_FLOOR_DESCRIPTION = createLocalizationString({
	readable = "Located on a barrel on the second floor of the inn",
	constant = "LOCATED_ON_A_BARREL_ON_THE_SECOND_FLOOR_DESCRIPTION",
	export = true,
	text = {
		en = "Located on a barrel on the second floor of the inn",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "位于旅店二楼的一个木桶上",
		-- TODO: tw = "",
	},
});

---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- #if AFTER WOD
-- The Blacktalon Quartermaster only sells these to characters with the matching Wrathion chapter achievement from the
-- original Mists of Pandaria quest chain. Keep the Legendary Cloak exception only if an account character has it;
-- MoP: Remix characters can reach Ordos and the legendary cloaks, but not these.
local BLACKTALON_QUARTERMASTER_OnUpdate = [[function(t)
	local achievements = ATTAccountWideData.Achievements
	local ids = t.sourceAchievements or { t.sourceAchievement }
	for i=1,#ids do
		local id = ids[i]
		if achievements[id] then
			t.u = ]] .. TEMP_MOP_LEGENDARY_CLOAK_PHASE .. [[;
			return
		end
	end
	t.u = ]] .. REMOVED_FROM_GAME .. [[;
end]];
-- #endif

maproot(PANDARIA, THE_VEILED_STAIR, {
	icon = 656543,
	groups = {
		battlepets({
			pet(706),	-- Bandicoon (PET!)
			pet(708),	-- Malayan Quillrat (PET!)
			pet(709),	-- Malayan Quillrat Pup (PET!)
		}),
		explorationHeader({
			visit_exploration(6372,{coord={49.7,63.5,THE_VEILED_STAIR}}),	-- Gate of Endless Spring
			visit_exploration(6377,{coord={55.7,55.4,THE_VEILED_STAIR}}),	-- Hatescale Burrow
			visit_exploration(6382,{coord={69.4,78.6,THE_VEILED_STAIR}}),	-- Mason's Folly
			exploration(6380),	-- Path of a Hundred Steps
			exploration(6375),	-- Tavern in the Mists
			exploration(6373),	-- The Secret Aerie
			exploration(6381),	-- The Spring Road
		}),
		n(FLIGHT_PATHS, {
			fp(1029, {	-- Tavern in the Mists
				cr = 61759,	-- Shin the Weightless <Flight Master>
				coord = { 56.6, 75.8, THE_VEILED_STAIR },
			}),
		}),
		n(QUESTS, {
			q(31287, {	-- Educating Saurok
				qg = 63484,	-- Len the Whisperer
				coord = { 53.51, 65.75, THE_VEILED_STAIR },
				lvl = lvlsquish(87, 87, 20),
				groups = {
					objective(1, {	-- 0/1 Leechfingers slain
						provider = { "n", 63494 },	-- Leechfingers <Shaman of the Hatescale>
						coord = { 51.0, 43.6, THE_VEILED_STAIR },
					}),
				},
			}),
			q(31286, {	-- Robbing Robbers of Robbers
				qg = 63484,	-- Len the Whisperer
				coord = { 53.51, 65.75, THE_VEILED_STAIR },
				lvl = lvlsquish(87, 87, 20),
				groups = {
					objective(1, {	-- 0/7 Black Market Merchandise
						providers = {
							{ "i",  85981 },	-- Black Market Merchandise
							{ "o", 213519 },	-- Cursed Hozen Totem
							{ "o", 213517 },	-- Evil Monkey Idol
							{ "o", 213520 },	-- Priceless Mogu Artifact
							{ "o", 213516 },	-- Smuggled Brewfather Statue
							{ "o", 213518 },	-- Smuggled Cannon
						},
						coord = { 49.1, 47.4, THE_VEILED_STAIR },
					}),
				},
			}),
			q(31285, {	-- The Spring Drifter
				qg = 63367,	-- Brewmaster Boof
				coord = { 51.90, 43.73, THE_VEILED_STAIR },
				maps = { KUN_LAI_SUMMIT },
				lvl = lvlsquish(87, 87, 20),
				groups = {
					objective(1, {	-- Survive a ride on the Spring Drifter
						provider = { "n", 63517 },	-- The Spring Drifter
						coord = { 52.0, 43.6, THE_VEILED_STAIR },
					}),
				},
			}),
		}),
		-- #if BEFORE 6.0.2
		n(RARES, {
			applyclassicphase(MOP_PHASE_LANDFALL, n(70126, {	-- Willy Wilder
				coord = { 63.8, 75.6, THE_VEILED_STAIR },
				timeline = { ADDED_5_2_0 },	-- CRIEVE NOTE: Added in 5.2, but available in 5.5.1 (Landfall) for MOP Classic
				groups = {
					i(93227, {	-- Blood-Soaked Invitation
						timeline = { ADDED_5_1_0, REMOVED_6_0_2 },
					}),
				},
			})),
		}),
		-- #endif
		n(TREASURES, {
			o(214325, {	-- Forgotten Lockbox
				questID = 31867,	-- Forgotten Lockbox
				coord = { 54.66, 71.67, THE_VEILED_STAIR },
				description = LOCATED_ON_A_BARREL_ON_THE_SECOND_FLOOR_DESCRIPTION,
			}),
			o(213845, {	-- The Hammer of Folly
				questID = 31428,
				coord = { 74.92, 76.47, THE_VEILED_STAIR },
				groups = {
					i(86473),	-- The Hammer of Folly
				},
			}),
		}),
		n(VENDORS, {
			n(70436, {	-- Blacktalon Quartermaster <Supplier to the Black Prince>
				coord = { 54.2, 72.9, THE_VEILED_STAIR },
				timeline = { ADDED_5_2_0 },
				groups = appendGroups(
					applyclassicphase(MOP_PHASE_ONE_MOGUSHAN_VAULTS, bubbleDown({
						sourceAchievement = 7533,	-- Chapter I: Trial of the Black Prince
						timeline = { ADDED_5_0_4 },
						cost = 100000000,	-- 10,000g
						-- #if AFTER WOD
						u = TEMP_MOP_LEGENDARY_CLOAK_PHASE,
						OnUpdate = BLACKTALON_QUARTERMASTER_OnUpdate,
						-- #endif
					}, {
						i(89873),	-- Crystallized Dread
						i(89882),	-- Crystallized Horror
						i(89881),	-- Crystallized Terror
					})),
					-- #if ANYCLASSIC
					applyclassicphase(MOP_PHASE_LANDFALL, {
						i(254313, {	-- Grand Commendation of the Black Prince
							minReputation = { FACTION_THE_BLACK_PRINCE, REVERED },
							timeline = { ADDED_5_5_1 },
						}),
					}),
					-- #endif
					applyclassicphase(MOP_PHASE_LANDFALL, bubbleDown({
						sourceAchievements = {
							7534,	-- Chapter II: Wrathion's War
							8008,	-- Chapter II: Wrathion's War
						},
						timeline = { ADDED_5_1_0 },
						cost = 25000000,	-- 2,500g
						-- #if AFTER WOD
						u = TEMP_MOP_LEGENDARY_CLOAK_PHASE,
						OnUpdate = BLACKTALON_QUARTERMASTER_OnUpdate,
						-- #endif
					}, {
						i(93403),	-- Eye of the Black Prince
					})),
					applyclassicphase(MOP_PHASE_RISE_OF_THE_THUNDER_KING, bubbleDown({
						sourceQuest = 32595,	-- The Crown of Heaven
						timeline = { ADDED_5_2_0 },
						cost = { { "i", 76132, 5 } },	-- Primal Diamond
						-- #if AFTER WOD
						u = TEMP_MOP_LEGENDARY_CLOAK_PHASE,
						-- #endif
					}, {
						i(95346),	-- Capacitive Primal Diamond
						i(95345),	-- Courageous Primal Diamond
						i(95344),	-- Indomitable Primal Diamond
						i(95347),	-- Sinister Primal Diamond
					})),
					applyclassicphase(MOP_PHASE_ESCALATION, bubbleDown({
						sourceAchievement = 7536,	-- Chapter IV: Celestial Blessings
						timeline = { ADDED_5_3_0 },
						cost = 100000000,	-- 10,000g
						-- #if AFTER WOD
						u = TEMP_MOP_LEGENDARY_CLOAK_PHASE,
						OnUpdate = BLACKTALON_QUARTERMASTER_OnUpdate,
						-- #endif
					}, {
						i(98149),	-- Cranewing Cloak
						i(98150),	-- Jadefire Drape
						i(98335),	-- Oxhoof Greatcloak
						i(98146),	-- Oxhorn Bladebreaker
						i(98147),	-- Tigerclaw Cape
						i(98148),	-- Tigerfang Wrap
					})),
					applyclassicphase(MOP_PHASE_SIEGE_OF_ORGRIMMAR, {
						i(102457, {	-- Timeless Essence of the Black Dragonflight
							sourceAchievement = 8325,	-- Chapter V: Judgment of the Black Prince
							timeline = { ADDED_5_4_0 },
							-- #if AFTER WOD
							u = TEMP_MOP_LEGENDARY_CLOAK_PHASE,
							OnUpdate = BLACKTALON_QUARTERMASTER_OnUpdate,
							-- #endif
						}),
					}),
				{}),
			}),
		}),
	},
});
