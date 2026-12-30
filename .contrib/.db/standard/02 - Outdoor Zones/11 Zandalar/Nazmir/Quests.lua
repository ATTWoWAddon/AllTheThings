---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local YOU_MUST_COMPLETE_THIS_STORYLINE_FOR_SHOAK_TO_DESCRIPTION = createLocalizationString({
	readable = "You must complete this storyline for Shoak to appear in Gloom Hollow.",
	constant = "YOU_MUST_COMPLETE_THIS_STORYLINE_FOR_SHOAK_TO_DESCRIPTION",
	export = true,
	text = {
		en = "You must complete this storyline for Shoak to appear in Gloom Hollow.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "你必须完成此任务线，肖克才会出现在阴暗谷。",
		-- TODO: tw = "",
	},
});
local ALLIANCE_REWARDS_ARE_ONLY_EARNED_WHEN_COMPLETING_THIS_DESCRIPTION = createLocalizationString({
	readable = "Alliance rewards are only earned when completing this on a Horde character, not as Alli...",
	constant = "ALLIANCE_REWARDS_ARE_ONLY_EARNED_WHEN_COMPLETING_THIS_DESCRIPTION",
	export = true,
	text = {
		en = "Alliance rewards are only earned when completing this on a Horde character, not as Alliance.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "只有在部落角色上完成此内容时才能获得联盟奖励，使用联盟角色完成无法获得。",
		-- TODO: tw = "",
	},
});
local THIS_BONUS_OBJECTIVE_POPS_UP_AFTER_ACCEPTING_A_DESCRIPTION = createLocalizationString({
	readable = "This Bonus Objective pops up after accepting A Krag'wa's Chosen.",
	constant = "THIS_BONUS_OBJECTIVE_POPS_UP_AFTER_ACCEPTING_A_DESCRIPTION",
	export = true,
	text = {
		en = "This Bonus Objective pops up after accepting |cffffff00A Krag'wa's Chosen|r.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "接受|cffffff00克拉格瓦的天选者|r后，此奖励目标会出现。",
		-- TODO: tw = "",
	},
});
local THIS_BONUS_OBJECTIVE_POPS_UP_AFTER_ACCEPTING_A_C89EC_DESCRIPTION = createLocalizationString({
	readable = "This Bonus Objective pops up after accepting A Message of Blood and Fire.",
	constant = "THIS_BONUS_OBJECTIVE_POPS_UP_AFTER_ACCEPTING_A_C89EC_DESCRIPTION",
	export = true,
	text = {
		en = "This Bonus Objective pops up after accepting |cffffff00A Message of Blood and Fire|r.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "接受|cffffff00血与火的消息|r后，此奖励目标会出现。",
		-- TODO: tw = "",
	},
});

maproot(ZANDALAR, NAZMIR, {
	timeline = { ADDED_8_0_1 },
	groups = {
		n(QUESTS, {
			-- TODO: shit that needs solving:
			-- *something* unlocks "into the darkness" other than the pre-nazmir questline that starts from the dazar'alor scouting map. it was already available with no prereqs when i was in the middle of questing through zuldazar. figure out what quest triggers its availability, and figure out if it makes the scouting map questline invalid/if those should all be marked as breadcrumbs or with altQuests.
			-- figure out if "'til death do us part" is available any earlier than turning in "a tribute for death."  it wasn't available w/0 prereqs, just need to make sure we have the availability trigger correct.
			-- verify SQ for "the forlorn soul" also, picked up at the same time as above. actual non-breadcrumb SQ seems to be "A Tribute for Death," but could be something else?
			-- verify SQ for "a poisonous touch."  it wasn't available w/0 prereqs and i didn't see it until after turning in "staying hidden," but it may be available earlier.
			-- verify whether or not "crawg free zone" is needed for "it seems you've made a friend" by turning it in last of the 4 quests. i turned it in second to last, and the previous person who quested through turned in "bad juju"/"off with her head" last, so it seems those 3 are required)
			-- figure out if "what rots beneath" is a breadcrumb
			-- this question is also in the dazar'alor file, but verify SQ for "the blood gate."  it may become available after "ateena's fall," not "halting the empire's fall."  also, is "halting the empire's fall" (which sends you to baine, who offers this quest) a breadcrumb? "the blood gate" isn't hidden like quests typically are when you have their breadcrumb in their log, so i'm not sure if "halting" is optional/disappears/becomes unavailable after doing "the blood gate."  also, is it available with *only* having done nazmir, or do you also have to finish the main zuldazar questline as well?
			q(50934, {	-- A Chance Sighting
				sourceQuests = { 47696 },	-- Krag'wa the Terrible
				provider = { "n", 131993 },	-- Yash
				coord = { 66.9, 41.9, NAZMIR },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				groups = { i(153676) },	-- Vial of Liquid (QI!)
			}),
			q(47244, {	-- A Culling of Souls
				sourceQuests = { 47241 },	-- The Shadow of Death
				provider = { "n", 122102 },	-- Hanzabu
				coord = { 36.6, 54.0, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Blood Witch Najima slain
						provider = { "n", 122204 },	-- Blood Witch Najima
						coord = { 38.4, 50.0, NAZMIR },
					}),
				},
			}),
			q(49348, {	-- A Desecrated Temple
				sourceQuests = { 47880 },	-- A Tribute for Death
				provider = { "n", 122688 },	-- Bwonsamdi
				coord = { 39.5, 24.7, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Vile Desecration destroyed
						provider = { "n", 129086 },	-- Vile Desecration
					}),
				},
			}),
			q(47493, {	-- A Lonely Spirit
				sourceQuests = {
					49348,	-- A Desecrated Temple
					47247,	-- That Which Haunts the Dead
					47491,	-- Remnants of the Damned
				},
				provider = { "n", 122688 },	-- Bwonsamdi
				coord = { 39.5, 24.7, NAZMIR },
				races = HORDE_ONLY,
				isBreadcrumb = true,
			}),
			q(47622, {	-- A Magical Glow
				sourceQuests = { 47623 },	-- The Last Witch Doctor of Krag'wa
				provider = { "n", 120551 },	-- Krag'wa the Huge
				coord = { 75.3, 56.4, NAZMIR },
				races = HORDE_ONLY,
				qi = 151237,	-- Glowfly Bottle (PQI!)
				groups = {
					objective(1, {	-- 0/25 Beautiful Glowflies collected
						provider = { "n", 123121 },	-- Beautiful Glowfly
					}),
					i(158972),	-- Alluring Glowfly Lantern
					i(158975),	-- Gilded Lilypad
				},
			}),
			q(50085, {	-- A Message of Blood and Fire
				sourceQuests = { 50083 },	-- The Crawg Ma'da
				provider = { "n", 133338 },	-- Rokhan
				coord = { 48.3, 53.4, NAZMIR },
				races = HORDE_ONLY,
				qi = 156931,	-- Wand of Embers (PQI!)
				groups = {
					objective(1, {	-- 0/8 Blood Troll Huts burned
						provider = { "n", 133336 },	-- Blood Troll Structure
					}),
				},
			}),
			q(54964, {	-- A One-Way Ticket to the Heart
				sourceQuests = { 54940 },	-- Necessity is the MOTHER
				provider = { "n", 149823 },	-- Magni Bronzebeard
				coord = { 52.3, 68.6, 1382 },
				timeline = {
					ADDED_8_1_5,
					REMOVED_8_2_0,	-- Retired with the implementation of 8.2
					ADDED_9_2_0,	-- Reported available again 2022-03-21
				},
				groups = {
					objective(1, {	-- 0/1 Waygate opened
						provider = { "n", 150139 },	-- K'thxx the Void Hunter
					}),
				},
			}),
			q(48402, {	-- A Poisonous Touch
				sourceQuests = { 47525 },	-- Staying Hidden
				provider = { "n", 126039 },	-- Mag'ash the Poisonous
				coord = { 69.1, 50.4, NAZMIR },
				races = HORDE_ONLY,
				-- SQ needs confirmation. i didn't see it until after i finished "staying hidden" and picked up the next 2 quests for the area, but maybe it opens sooner. was NOT available with 0 prereqs prior to starting dazar'alor.
				groups = {
					objective(1, {	-- 0/5 Bloodhunter Trolls Poisoned
						provider = { "n", 126038 },	-- Bloodhunter Trolls Poisoned
					}),
				},
			}),
			q(47263, {	-- A Time of Revelation
				sourceQuests = { 47262 },	-- Ending the Blood Trolls
				provider = { "n", 130844 },	-- Princess Talanji
				coord = { 45.2, 71.1, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak with Talanji at the overlook
						provider = { "n", 131146 },	-- Princess Talanji
						coord = { 45.4, 68.6, NAZMIR },
					}),
				},
			}),
			q(47880, {	-- A Tribute for Death
				sourceQuests = { 47868 },	-- The Necropolis
				provider = { "n", 124513 },	-- Hanzabu
				coord = { 39.5, 32.6, NAZMIR },
				races = HORDE_ONLY,
			}),
			q(47621, {	-- A True Loa Feast
				sourceQuests = { 47623 },	-- The Last Witch Doctor of Krag'wa
				provider = { "n", 120551 },	-- Krag'wa the Huge
				coord = { 75.3, 56.4, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/35 Chunky Meat
						provider = { "i", 151040 },	-- Chunky Meat
						crs = {
							123090,	-- Angry Dreadcroc
							123096,	-- Frogmarsh Razormaw
							124631,	-- Frogmarsh Riverbeast
						},
					}),
				},
			}),
			q(49366, {	-- Aid the Wounded
				sourceQuests = { 50934 },	-- A Chance Sighting
				provider = { "o", 278197 },	-- Vial of Antidote
				coord = { 64.0, 50.3, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Antidote administered
						provider = { "i", 153676 },	-- Vial of Liquid
					}),
				},
			}),
			q(48857, {	-- All Hope is Lost
				sourceQuests = {
					48825,	-- Power Denied
					48823,	-- Projection Destruction
				},
				provider = { "n", 127212 },	-- Kal'dran
				coord = { 30.9, 52.0, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Calm down Kal'dran
						provider = { "n", 127212 },	-- Kal'dran <Talanji's Retainer>
						coord = { 31.0, 52.0, NAZMIR },
					}),
					objective(2, {	-- 0/1 Empowered Kal'dran slain
						provider = { "n", 127394 },	-- Empowered Kal'dran
						coord = { 29.2, 56.8, NAZMIR },
					}),
				},
			}),
			q(50976, {	-- An Ancient Curse
				provider = { "o", 287081 },	-- Ancient Tablet
				coord = { 52.9, 75.9, NAZMIR },
				groups = {
					objective(2, {	-- 0/1 Aiji the Accursed slain
						provider = { "n", 133505 },	-- Aiji the Accursed
						coord = { 53.0, 72.0, NAZMIR },
					}),
				},
			}),
			q(50933, {	-- An Unfortunate Event
				provider = { "n", 135784 },	-- Imperial Guard
				coord = { 29.2, 52.0, NAZMIR },
				races = HORDE_ONLY,
			}),
			q(50087, {	-- Ateena's Fall
				sourceQuests = { 52073 },	-- Petitioning Krag'wa
				provider = { "n", 133476 },	-- Princess Talanji
				coord = { 49.3, 57.1, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Grand Ma'da Ateena slain
						provider = { "n", 133472 },	-- Grand Ma'da Ateena <The Blood Matriarch>
						coord = { 50.6, 57.8, NAZMIR },
					}),
					azeriteItem(155335),	-- Death-Pledged Shoulderguards
					azeriteItem(159011),	-- Death-Pledged Hauberk
					azeriteItem(155334),	-- Loa Speaker's Epaulets
					azeriteItem(159029),	-- Loa Speaker's Vestments
					azeriteItem(159010),	-- Nazmani Warplate Chestpiece
					azeriteItem(155333),	-- Nazmani Warplate Spaulders
					azeriteItem(155332),	-- Ritual Flayer's Spaulders
					azeriteItem(159012),	-- Ritual Flayer's Jerkin
					azewrongItem(175337),	-- Death-Pledged Shoulderguards no azerite version
					azewrongItem(175376),	-- Death-Pledged Hauberk no azerite version
					azewrongItem(175336),	-- Loa Speaker's Epaulets no azerite version
					azewrongItem(175378),	-- Loa Speaker's Vestments no azerite version
					azewrongItem(175375),	-- Nazmani Warplate Chestpiece no azerite version
					azewrongItem(175335),	-- Nazmani Warplate Spaulders no azerite version
					azewrongItem(175334),	-- Ritual Flayer's Spaulders no azerite version
					azewrongItem(175377),	-- Ritual Flayer's Jerkin no azerite version
				},
			}),
			q(49380, {	-- Bad Juju
				sourceQuests = { 49366 },	-- Aid the Wounded
				provider = { "n", 129165 },	-- Guard Satao
				coord = { 63.1, 52.6, NAZMIR },
				races = HORDE_ONLY,
				qi = 153678,	-- Sample Bottle (PQI!)
				groups = {
					objective(1, {	-- 0/1 Western Blood Orb drained
						provider = { "n", 129414 },	-- Western Blood Orb
					}),
					objective(2, {	-- 0/1 Eastern Blood Orb drained
						provider = { "n", 131680 },	-- Eastern Blood Orb
					}),
					objective(3, {	-- 0/1 Southern Blood Orb drained
						provider = { "n", 131681 },	-- Southern Blood Orb
					}),
				},
			}),
			q(49779, {	-- Bad to the Bone
				sourceQuests = { 49778 },	-- Don't Go into the Light
				provider = { "n", 130930 },	-- Zaluto
				coord = { 24.1, 53.2, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Bone Raptor slain
						provider = { "n", 130735 },	-- Bone Raptor
						coord = { 24.4, 45.8, NAZMIR },
					}),
				},
			}),
			q(49067, {	-- Beseeching Bwonsamdi
				sourceQuests = { 49064 },	-- Torga, the Turtle Loa
				provider = { "n", 127961 },	-- Princess Talanji
				coord = { 56.5, 26.7, NAZMIR },
				races = HORDE_ONLY,
			}),
			q(49950, {	-- Blood Purification
				sourceQuests = {
					49938,	-- Corrupted Earth
					49935,	-- How to Repair a Titan Keeper
					49937,	-- Recovering Remnants
				},
				provider = { "n", 133941 },	-- Minor Corruption
				coord = { 69.2, 33.7, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/4 Corrupted Energy destroyed
						provider = { "n", 131286 },	-- Corrupted Energy
					}),
				},
			}),
			q(49440, {	-- Blood Troll on the Outside
				sourceQuests = { 49278 },	-- Spiritual Restoration
				provider = { "n", 122795 },	-- Witch Doctor Kejabu
				coord = { 39.5, 43.9, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Speak to Witch Doctor Kejabu to complete the ritual
						provider = { "n", 122795 },	-- Witch Doctor Kejabu
						coord = { 39.6, 43.8, NAZMIR },
					}),
					objective(3, {	-- 0/1 Jomubu's Juju Powder
						provider = { "i", 152785 },	-- Jomubu's Juju Powder
					}),
				},
			}),
			q(49941, {	-- Bone Procession
				sourceQuests = {
					49938,	-- Corrupted Earth
					49935,	-- How to Repair a Titan Keeper
					49937,	-- Recovering Remnants
				},
				provider = { "n", 131253 },	-- Titan Keeper Hezrel
				coord = { 68.6, 35.0, NAZMIR },
				races = HORDE_ONLY,
				qi = 156528,	-- Titan Manipulator (PQI!)
				groups = {
					objective(1, {	-- 0/15 Reanimated Monstrosity Bones
						provider = { "i", 156527 },	-- Reanimated Monstrosity Bones
						coord = { 69.4, 33.4, NAZMIR },
						cr = 131285,	-- Reanimated Monstrosity
					}),
					i(159078),	-- Potency Manipulator
				},
			}),
			q(48479, {	-- Bones for Protection
				sourceQuests = {
					48468,	-- Bwonsamdi's Deliverance
					48473,	-- Respecting the Rites
				},
				provider = { "n", 126079 },	-- Kol'jun Deathwalker
				coord = { 38.9, 59.9, NAZMIR },
				groups = {
					objective(1, {	-- 0/40 Cursed Bone
						provider = { "i", 153346 },	-- Cursed Bone
						crs = {
							126107,	-- Kel'vax Skeleton Shaper
							126112,	-- Kel'vax Warrior
							126113,	-- Kel'vax Brute
							126117,	-- Bound Scavenger
							128934,	-- Phylactery Guardian
						},
					}),
				},
			}),
			q(50079, {	-- Boom goes the Bomb
				sourceQuests = {
					50138,	-- The Battle of Bloodfire Ravine
					50078,	-- Undying Totems
				},
				provider = { "n", 132988 },	-- Patch
				coord = { 44.9, 68.3, NAZMIR },
				races = HORDE_ONLY,
				qi = 156847,	-- Seaforium Smoke Grenade (PQI!)
				groups = {
					objective(1, {	-- 0/1 First Barricade destroyed
						provider = { "n", 133020 },	-- Barricade
					}),
					objective(2, {	-- 0/1 Second Barricade destroyed
						provider = { "n", 133026 },	-- Barricade
					}),
					objective(3, {	-- 0/1 Third Barricade destroyed
						provider = { "n", 133027 },	-- Barricade
					}),
					i(159827),	-- Bomb-samdi Mojo Bombs
				},
			}),
			q(48468, {	-- Bwonsamdi's Deliverance
				provider = { "n", 130481 },	-- Shinga Deathwalker
				coord = { 39.0, 59.9, NAZMIR },
				groups = {
					objective(1, {	-- 0/10 Defiled corpses burned
						provider = { "i", 153178 },	-- Cremation Torch
					}),
				}
			}),
			q(49781, {	-- Catch Me if you Can
				sourceQuests = {
					49779,	-- Bad To The Bone
					49780,	-- Recovering Ancient Fire
				},
				provider = { "n", 130930 },	-- Zaluto
				coord = { 24.1, 53.2, NAZMIR },
				races = HORDE_ONLY,
				qi = 156481,	-- Jin'Tiki's Empowered Fetish (PQI!)
				groups = {
					objective(1, {	-- 0/1 Ride Zaluto's raptor to defeat Zulajin
						provider = { "n", 134395 },	-- Riding Raptor
						coord = { 24.2, 53.2, NAZMIR },
					}),
					i(155556),	-- Jin'Tiki's Signet
					i(159046),	-- Loa Speaker's Footpads
					i(159048),	-- Ritual Flayer's Treads
					i(159047),	-- Death-Pledged Striders
					i(159045),	-- Nazmani Warplate Boots
				},
			}),
			q(49185, {	-- Catching Up
				sourceQuests = {
					49082,	-- Upward and Onward
					47250,	-- We'll Meet Again
				},
				provider = { "n", 127961 },	-- Princess Talanji
				coord = { 39.4, 44.0, NAZMIR },
				races = HORDE_ONLY,
			}),
			q(49080, {	-- Cease all Summoning
				sourceQuests = { 49067 },	-- Beseeching Bwonsamdi
				provider = { "n", 127961 },	-- Princess Talanji
				coord = { 56.5, 26.7, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Summoner Yarz slain
						provider = { "n", 127935 },	-- Summoner Yarz
						coord = { 61.0, 18.2, NAZMIR },
					}),
					i(158981),	-- Death-Pledged Footguards
					i(158974),	-- Fen Summoner's Cloak
					i(158980),	-- Loa Speaker's Slippers
					i(158979),	-- Nazmani Warplate Footguards
					i(158982),	-- Ritual Flayer's Striders
				},
			}),
			q(48856, {	-- Conduit Interruption
				sourceQuests = {
					48825,	-- Power Denied
					48823,	-- Projection Destruction
				},
				provider = { "n", 127215 },	-- Shadow Hunter Da'jul
				coord = { 31.0, 52.0, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Zardrax Conduit slain
						provider = { "n", 127255 },	-- Zardrax Conduit
						coord = { 29.8, 57.4, NAZMIR },
					}),
				},
			}),
			q(54147, {	-- Confront the Val'kyr
				sourceQuests = { 53781 },	-- Eyir
				provider = { "n", 146877 },	-- Princess Talanji
				coord = { 61.2, 68.1, STORMHEIM },
				races = HORDE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/1 Escort the Spirit of Vol'jin to Eyir
						provider = { "n", 146865 },	-- Restless Spirit
					}),
				},
			}),
			q(49980, {	-- Containment Procedure
				sourceQuests = {
					49955,	-- Not Fit for This Plane
					49957,	-- Protocol Recovery
					49956,	-- Void is Prohibited
				},
				provider = { "n", 131253 },	-- Titan Keeper Hezrel
				coord = { 72.5, 29.4, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak to Titan Keeper Hezrel
						provider = { "n", 131253 },	-- Titan Keeper Hezrel
						coord = { 68.6, 35.0, NAZMIR },
					}),
					objective(2, {	-- 0/1 Grand Ma'da Ateena defeated
						provider = { "n", 131515 },	-- Grand Ma'da Ateena <The Blood Matriarch>
						coord = { 72.8, 29.0, NAZMIR },
					}),
					i(159085),	-- Ancient Loa-Blessed Mace
					i(159086),	-- Corrupted Tribe Headsmasher
					i(159083),	-- Degraded Empire Shortblade
					i(159082),	-- Fallen Nation Recurve
					i(159081),	-- Fallen Nation Carver
					i(159084),	-- Handscythe of the First City
					i(159088),	-- Nazmani Hexblade
					i(159087),	-- Nazmani Longstaff
					--
					a(i(161299)),	-- Stoat-Trapper's Bladefist
				},
			}),
			q(49938, {	-- Corrupted Earth
				sourceQuests = { 49932 },	-- Slumber No More
				provider = { "n", 131253 },	-- Titan Keeper Hezrel
				coord = { 66.9, 38.8, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Blood-Infused Lasher slain
						provider = { "n", 131168 },	-- Blood-Infused Lasher
						coord = { 66.4, 37.6, NAZMIR },
					}),
				},
			}),
			q(49379, {	-- Crawg Free Zone
				sourceQuests = { 49370 },	-- Rescue the Chronicler
				provider = { "n", 129164 },	-- Chronicler Jabari
				coord = { 62.7, 53.5, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Battle Crawg slain
						provider = { "n", 128780 },	-- Battle Crawg
						coord = { 61.6, 56.4, NAZMIR },
					}),
				},
			}),
			q(48573, {	-- Crocolisk Life
				sourceQuests = { 48669 },	-- Urok, Terror of the Wetlands
				provider = { "n", 126713 },	-- Sur'jan
				coord = { 38.8, 77.7, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Snapjaw mojo absorbed
						provider = { "i", 152596 },	-- Sur'jan's Ritual Dagger
					}),
				},
			}),
			q(49132, {	-- Crushing the Skullcrushers
				sourceQuests = { 49126 },	-- Forcing Fate's Hand
				provider = { "n", 127960 },	-- Lashk
				coord = { 58.5, 13.8, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/4 Loa-Gutter Skullcrusher slain
						provider = { "n", 127919 },	-- Loa-Gutter Skullcrusher
						coord = { 56.0, 19.4, NAZMIR },
					}),
				},
			}),
			q(49479, {	-- Didn't Stop to Think if They Should
				sourceQuests = {
					-- not linking "Reuniting the Company" here to avoid infinite loop, since "No Mercy" isn't available until you're on "Reuniting"
					48498,	-- No Mercy for Sithis
					48497,	-- Show of Force
				},
				provider = { "n", 126346 },	-- Chadwick Paxton
				coord = { 25.9, 36.1, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Skycaller Gem empowered
						provider = { "i", 154892 },	-- Skycaller Gem
						cr = 126316,	-- Fangcaller Sithis
					}),
				},
			}),
			q(49778, {	-- Don't Go into the Light
				sourceQuests = {
					49776,	-- No Problem Tar Can't Solve
					49777,	-- On The Run
					49774,	-- Won't Leaf Him to Die
				},
				provider = { "n", 131231 },	-- Jin'Tiki
				coord = { 24.1, 53.1, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Zaluto Cured
						provider = { "n", 130930 },	-- Zaluto <Imperial Guard Captain>
						coord = { 24.2, 53.2, NAZMIR },
					}),
					objective(2, {	-- 0/1 Camoflauge Kit
						provider = { "i", 156519 },	-- Camoflauge Kit
					}),
				},
			}),
			q(49569, {	-- Down by the Riverside
				sourceQuests = {
					47602,	-- Ready For Action
					49985,	-- Return to Gloom Hollow
				},
				provider = { "n", 126213 },	-- Princess Talanji
				coord = { 67.4, 42.2, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak with Patch to board the barge
						provider = { "n", 130056 },	-- Patch <Gob Squad>
						coord = { 65.6, 45.0, NAZMIR },
					}),
				},
			}),
			q(49071, {	-- Dreadtick Combustion
				sourceQuests = { 49067 },	-- Beseeching Bwonsamdi
				provider = { "n", 127960 },	-- Lashk
				coord = { 56.5, 26.7, NAZMIR },
				races = HORDE_ONLY,
				qi = 153024,	-- Scroll of Combustion (PQI!)
				groups = {
					objective(1, {	-- 0/5 Dreadtick Leechers blown up
						provider = { "n", 127925 },	-- Dreadtick Leecher
						coord = { 58.8, 22.0, NAZMIR },
					}),
				},
			}),
			q(49378, {	-- Earn Their Trust
				sourceQuests = { 49370 },	-- Rescue the Chronicler
				provider = { "n", 129164 },	-- Chronicler Jabari
				coord = { 62.7, 53.5, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Crawgling bonded
						provider = { "n", 128808 },	-- Crawgling
						coord = { 62.2, 52.8, NAZMIR },
					}),
				},
			}),
			q(47262, {	-- Ending the Blood Trolls
				sourceQuests = {
					47264,	-- Leave None Standing
					47130,	-- Improper Burial
				},
				provider = { "n", 121241 },	-- Princess Talanji
				coord = { 45.6, 74.8, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Grand Ma'da Ateena slain
						provider = { "n", 121504 },	-- Grand Ma'da Ateena <The Blood Matriarch>
						coord = { 45.0, 71.8, NAZMIR },
					}),
				},
			}),
			q(47660, {	-- Fallen Idols
				sourceQuests = { 47525 },	-- Staying Hidden
				provider = { "n", 124376 },	-- Witch Doctor Zentimo
				coord = { 68.6, 46.6, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Stolen Idol of Krag'wa
						provider = { "i", 151113 },	-- Stolen Idol of Krag'wa
					}),
					o_repeated({
						i(151113),	-- Stolen Idol of Krag'wa
						o(271648),	-- Stolen Idol of Krag'wa
						o(293211),	-- Stolen Idol of Krag'wa
					}),
				},
			}),
			q(47601, {	-- Field Evaluation
				sourceQuests = {
					47711,	-- Head of the Viper
					47598,	-- Pilfering and Fencing
					47596,	-- There Is No Plan "B"
				},
				provider = { "n", 123544 },	-- Patch
				coord = { 82.4, 27.3, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/40 Naga forces slain
						provider = { "n", 123657 },	-- Main Objective
					}),
					objective(3, {	-- 0/10 Objective 1 slain
						provider = { "n", 123797 },	-- Objective 1
					}),
					objective(4, {	-- 0/1 Grobathan slain
						provider = { "n", 123486 },	-- Grobathan
					}),
					i(158993),	-- Death-Pledged Legguards
					i(158992),	-- Loa Speaker's Trousers
					i(158991),	-- Nazmani Warplate Wargreaves
					i(158994),	-- Ritual Flayer's Legwraps
					i(155382),	-- Spare Stabilizer Band
				},
			}),
			q(49126, {	-- Forcing Fate's Hand
				sourceQuests = { 49125 },	-- Negative Blood
				provider = { "n", 127958 },	-- Kisha
				coord = { 65.6, 17.9, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Hand of Fate summoned in Blood Coast
						provider = { "n", 131613 },	-- Hand of Fate
					}),
					objective(2, {	-- 0/50 Undead destroyed
						providers = {
							{ "n", 127902 },	-- Enslaved Remains
							{ "n", 127903 },	-- Reanimated Horror
							{ "n", 138816 },	-- Loa-Gutter Summoner
						},
						coords = {
							{ 64.6, 18.0, NAZMIR },
							{ 63.2, 16.0, NAZMIR },
							{ 63.2, 15.0, NAZMIR },
						},
					}),
					i(158973),	-- Band of Destiny
					i(153058),	-- Scroll of Fate's Hand (PQI!)
				},
			}),
			q(48492, {	-- Getting a Leg Up
				sourceQuests = { 49477 },	-- Surprise Backup
				provider = { "n", 126289 },	-- Chadwick Paxton (with no legs)
				coord = { 28.6, 43.8, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Chadwick Paxton's legs recovered
						providers = {
							{ "n", 126297 },	-- Chadwick's Legs
							{ "n", 126299 },	-- Paxton's Legs
							{ "n", 129661 },	-- Chadwick's Torso
						},
					}),
					objective(2, {	-- 0/1 Chadwick Paxton fixed
						provider = { "n", 126289 },	-- Chadwick Paxton
						coord = { 28.6, 43.8, NAZMIR },
					}),
					objective(3, {	-- 0/1 Chadwick's Torso slain
						provider = { "n", 129661 },	-- Chadwick's Torso
					}),
				},
			}),
			q(47245, {	-- Getting the Message
				sourceQuests = { 49902 },	-- To Gloom Hollow
				provider = { "n", 131213 },	-- Rokhan
				coord = { 67.3, 42.3, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Disturbance investigated
						provider = { "o", 272409 },	-- Message Rocket
						coord = { 68.4, 43.9, NAZMIR },
					}),
				},
			}),
			q(50808, {	-- Halting the Empire's Fall
				sourceQuests = { 51244 },	-- What Rots Beneath
				provider = { "n", 137113 },	-- Rokhan
				coord = { 51.8, 65.5, NAZMIR },
				races = HORDE_ONLY,
				-- is this a breadcrumb?
				groups = {
					objective(1, {	-- 0/1 Rokhan flight path
						provider = { "n", 137113 },	-- Rokhan
						coord = { 51.8, 65.6, NAZMIR },
					}),
					i(245491, {	-- Bwonsamdi's Golden Gong (DECOR!)
						timeline = { ADDED_11_2_7 },
					}),
				},
			}),
			q(47711, {	-- Head of the Viper
				sourceQuests = {
					47599,	-- Revenge: Served Hot
					47597,	-- No Goblin Left Behind
				},
				provider = { "n", 123544 },	-- Patch
				coord = { 82.3, 27.2, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Lord Slithin slain
						provider = { "n", 123550 },	-- Lord Slithin
						coord = { 78.6, 25.4, NAZMIR },
					}),
				},
			}),
			q(49079, {	-- Hir'eek, the Bat Loa
				sourceQuests = {
					49078,	-- Poisoning the Brood
					48800,	-- Mark of the Bat
				},
				provider = { "n", 129378 },	-- Jo'chunga
				coord = { 33.3, 45.8, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak with Jo'chunga within the blood ritual pool
						provider = { "i", 153694 },	-- Poisoned Dagger
					}),
					objective(2, {	-- 0/1 Hir'eek weakened
						provider = { "n", 129395 },	-- Hir'eek <Lord of the Midnight Sky>
						coord = { 31.8, 46.6, NAZMIR },
					}),
				},
			}),
			q(48890, {	-- How to Be a Blood Troll
				sourceQuests = { 48699 },	-- Sneaking into Zalamar
				provider = { "n", 127391 },	-- Bloodseeker Jo'chunga
				coord = { 33.3, 45.8, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Unproven Drudge tested
						providers = {
							{ "n", 126933 },	-- Unproven Drudge
							{ "n", 127075 },	-- Prisoner Binding
						},
						coord = { 32.2, 47.6, NAZMIR },
					}),
				},
			}),
			q(49935, {	-- How to Repair a Titan Keeper
				sourceQuests = { 49932 },	-- Slumber No More
				provider = { "n", 131253 },	-- Titan Keeper Hezrel
				coord = { 66.9, 38.8, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Keeper Shavras's Core
						providers = {
							{ "i", 156521 },	-- Keeper Shavras's Core
							{ "o", 281417 },	-- Keeper Shavras's Core
						},
						coord = { 69.3, 39.8, NAZMIR },
					}),
					objective(2, {	-- 0/1 Keeper Bolcan's Core
						provider = { "i", 156522 },	-- Keeper Bolcan's Core
						coord = { 66.2, 33.8, NAZMIR },
						cr = 131256,	-- Titan Keeper Bolcan
					}),
				},
			}),
			q(48855, {	-- Humbling the Terrors
				sourceQuests = {
					48825,	-- Power Denied
					48823,	-- Projection Destruction
				},
				provider = { "n", 127215 },	-- Shadow Hunter Da'jul
				coord = { 31.0, 52.0, NAZMIR },
				races = HORDE_ONLY,
				qi = 153483,	-- Modified Blood Fetish (PQI!)
				groups = {
					objective(1, {	-- 0/3 Reconstructed Terror slain
						provider = { "n", 127253 },	-- Reconstructed Terror
						coord = { 30.0, 57.2, NAZMIR },
					}),
				},
			}),
			q(47659, {	-- Hunt the Hunter
				sourceQuests = { 47525 },	-- Staying Hidden
				provider = { "n", 124376 },	-- Witch Doctor Zentimo
				coord = { 68.6, 46.7, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Warmother Boatema slain
						provider = { "n", 123328 },	-- Warmother Boatema
						coord = { 68.2, 51.4, NAZMIR },
					}),
					i(155383),	-- Bloody Warmother's Greatcloak
					i(159040),	-- Death-Pledged Bindings
					i(159038),	-- Loa Speaker's Bands
					i(159039),	-- Nazmani Warplate Armguards
					i(159041),	-- Ritual Flayer's Armbands
					--
					a(i(158632)),	-- Banisher Bindings
					a(i(158633)),	-- Crone-Seeker's Bindings
					a(i(158634)),	-- Waycrest Militia Wristguards
					a(i(158631)),	-- Wickerwoven Bindings
				},
			}),
			q(49314, {	-- Hunting Zardrax
				sourceQuests = {
					47250,	-- We'll Meet Again
					49082,	-- Upward and Onward
				},
				provider = { "n", 122795 },	-- Witch Doctor Kejabu
				coord = { 39.5, 43.8, NAZMIR },
				races = HORDE_ONLY,
				isBreadcrumb = true,
			}),
			q(47130, {	-- Improper Burial
				sourceQuests = { 47105 },	-- Into The Darkness
				qgs = {
					121241,	-- Princess Talanji
					130844,	-- Princess Talanji
				},
				coord = { 47.2, 79.8, NAZMIR },
				races = HORDE_ONLY,
				qi = 154724,	-- Ceremonial Torch (PQI!)
				groups = {
					objective(1, {	-- 0/5 Dead Zandalari burned
						provider = { "n", 121296 },	-- Dead Zandalari
						coord = { 48.6, 79.8, NAZMIR },
					}),
					i(155322),	-- Death-Pledged Gauntlets
					i(155329),	-- Death-Pledged Leggings
					i(155321),	-- Loa Speaker's Gloves
					i(155328),	-- Loa Speaker's Leggings
					i(155320),	-- Nazmani Warplate Gauntlets
					i(155327),	-- Nazmani Warplate Greaves
					i(155330),	-- Ritual Flayer's Breeches
					i(155319),	-- Ritual Flayer's Gloves
				},
			}),
			q(47105, {	-- Into The Darkness
				sourceQuests = { 48535 },	-- Nazmir, the Forbidden Swamp
				provider = { "n", 120904 },	-- Princess Talanji
				coord = { 43.0, 86.0, NAZMIR },
				races = HORDE_ONLY,
			}),


			q(48801, {	-- Isolating Zalamar
				sourceQuests = { 48699 },	-- Sneaking into Zalamar
				provider = { "n", 127391 },	-- Bloodseeker Jo'chunga
				coord = { 33.3, 45.8, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Wardrummer Saljo removed
						provider = { "n", 127999 },	-- Wardrummer Saljo
						coord = { 31.4, 43.2, NAZMIR },
					}),
					objective(2, {	-- 0/1 Wardrummer Sheej removed
						provider = { "n", 129380 },	-- Wardrummer Sheej
						coord = { 35.2, 46.8, NAZMIR },
					}),
					objective(3, {	-- 0/1 Wardrummer Gix removed
						provider = { "n", 129381 },	-- Wardrummer Gix
						coord = { 31.2, 49.6, NAZMIR },
					}),
					objective(4, {	-- 0/1 Kruga's Poisoned Claw
						provider = { "i", 152989 },	-- Kruga's Poisoned Claw
					}),
				},
			}),
			q(49382, {	-- It Seems You've Made a Friend
				sourceQuests = {
					49380,	-- Bad Juju
					-- 49379,	-- Crawg Free Zone (may be required)
					49378,	-- Earn Their Trust
					49377,	-- Off With Her Head
				},
				provider = { "n", 129164 },	-- Chronicler Jabari
				coord = { 63.1, 52.7, NAZMIR },
				races = HORDE_ONLY,
				-- verify whether or not "crawg free zone" is needed
				groups = {
					objective(1, {	-- 0/1 Krag'wa sought out
						provider = { "n", 131747 },	-- See Krag'wa
					}),
					i(156566),	-- Dart (PET!)
				},
			}),
			q(49136, {	-- Jungo, Herald of G'huun
				sourceQuests = {
					49132,	-- Crushing the Skullcrushers,
					49131,	-- Sanctifying Ground,
					49130,	-- Loa-Free Diet
				},
				provider = { "n", 127961 },	-- Princess Talanji
				coord = { 56.5, 26.7, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Jungo, Herald of G'huun slain
						provider = { "n", 128184 },	-- Jungo, Herald of G'huun
						coord = { 61.0, 18.0, NAZMIR },
					}),
				},
			}),
			q(47919, {	-- Just Say No to Cannibalism
				sourceQuests = { 47924 },	-- Profanity Filter
				qgs = {
					125024,	-- Kajosh
					124933,	-- Kajosh
				},
				coord = { 51.7, 33.2, NAZMIR },
				groups = {
					objective(1, {	-- 0/1 Corpse Monger Nog'shra slain
						provider = { "n", 124978 },	-- Corpse Monger Nog'shra
						coord = { 49.2, 33.2, NAZMIR },
					}),
					objective(2, {	-- 0/1 Corpse Monger Yon'gi slain
						provider = { "n", 124977 },	-- Corpse Monger Yon'gi
						coord = { 50.4, 35.4, NAZMIR },
					}),
					objective(3, {	-- 0/1 Corpse Monger Jal'aka slain
						provider = { "n", 124976 },	-- Corpse Monger Jal'aka
						coord = { 49.6, 38.4, NAZMIR },
					}),
				},
			}),
			q(48478, {	-- Kel'vax's Home
				sourceQuests = {
					48468,	-- Bwonsamdi's Deliverance
					48473,	-- Respecting the Rites
				},
				provider = { "n", 126080 },	-- Shinga Deathwalker
				coord = { 39.0, 59.9, NAZMIR },
				qi = 154130,	-- Spirit Powder (PQI!)
				groups = {	-- quest is neutral, but rewards are Horde-only
					objective(1, {	-- 0/1 Repaired Phylactery
						providers = {
							{ "i", 152468 },	-- Repaired Phylactery
							{ "o", 278337 },	-- Repaired Phylactery
						},
						coord = { 40.9, 52.0, NAZMIR },
					}),
					objective(2, {	-- 0/1 Ancient Phylactery
						providers = {
							{ "i", 154136 },	-- Ancient Phylactery
							{ "o", 278341 },	-- Ancient Phylactery
						},
						coord = { 39.4, 57.4, NAZMIR },
					}),
					objective(3, {	-- 0/1 Pristine Phylactery
						providers = {
							{ "i", 154137 },	-- Pristine Phylactery
							{ "o", 278342 },	-- Pristine Phylactery
						},
						coord = { 38.4, 54.5, NAZMIR },
					}),
					i(158943, {	-- Nazmani Warplate Treads
						races = HORDE_ONLY,
					}),
					i(158944, {	-- Loa Speaker's Footwraps
						races = HORDE_ONLY,
					}),
					i(158945, {	-- Death-Pledged Treads
						races = HORDE_ONLY,
					}),
					i(158946, {	-- Ritual Flayer's Footpads
						races = HORDE_ONLY,
					}),
					i(155519, {	-- Loa Speaker's Cuffs
						races = HORDE_ONLY,
					}),
					i(155343, {	-- Ritual Flayer's Bindings
						races = HORDE_ONLY,
					}),
					i(155521, {	-- Death-Pledged Bracers
						races = HORDE_ONLY,
					}),
					i(155341, {	-- Nazmani Warplate Vambraces
						races = HORDE_ONLY,
					}),
				},
			}),
			q(47998, {	-- Killing Cannibals
				sourceQuests = { 47924 },	-- Profanity Filter
				provider = { "n", 124933 },	-- Kajosh
				coord = { 51.7, 33.2, NAZMIR },
				groups = {
					objective(1, {	-- 0/10 Natha'vor Cannibal slain
						provider = { "n", 124688 },	-- Natha'vor Cannibal
						coord = { 49.4, 36.4, NAZMIR },
					}),
				},
			}),
			q(47697, {	-- Krag'wa's Aid
				sourceQuests = { 47696 },	-- Krag'wa the Terrible
				provider = { "n", 124641 },	-- Shadow Hunter Mutumba
				coord = { 75.1, 56.5, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Return to Gloom Hollow
						provider = { "n", 124675 },	-- Gloom Hollow
					}),
				},
			}),
			q(48090, {	-- Krag'wa's Chosen
				sourceQuest = 47918,	-- To Serve Krag'wa
				provider = { "n", 125317 },	-- Shadow Hunter Narez
				coord = { 77.7, 53.2, NAZMIR },
				races = HORDE_ONLY,
				qi = 158071,	-- Empowerment Potion (PQI!)
				groups = {
					objective(1, {	-- 0/1 Wag'shash the Bold rescued
						provider = { "n", 125329 },	-- Wag'shash the Bold
						coord = { 82.4, 55.8, NAZMIR },
					}),
					objective(2, {	-- 0/1 Krol'dra the Wise rescued
						provider = { "n", 125507 },	-- Krol'dra the Wise
						coord = { 80.4, 50.2, NAZMIR },
					}),
					objective(3, {	-- 0/1 Wok'grug the Clever rescued
						provider = { "n", 125508 },	-- Wok'grug the Clever
						coord = { 79.4, 53.8, NAZMIR },
					}),
				},
			}),
			q(47696, {	-- Krag'wa the Terrible
				sourceQuests = { 47540 },	-- Totemic Restoration
				provider = { "n", 120551 },	-- Krag'wa the Huge
				coord = { 75.3, 56.4, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/100 Blood troll forces slain
						providers = {
							{ "n", 123440 },	-- Bloodhunter War Slave
							{ "n", 123442 },	-- Unliving Battlebeast <Ren'Zuli's Mount>
							{ "n", 126089 },	-- Bloodhunter Warrior
							{ "n", 123439 },	-- Bloodhunter War-Witch
							{ "n", 123441 },	-- Bloodhunter Warmother
							{ "n", 123443 },	-- Bloodbound Raptor
							{ "n", 124628 },	-- Ren'Zuli <The Loahunter>
						},
					}),
					i(159015),	-- Death-Pledged Boots
					i(158986),	-- Death-Pledged Gloves
					i(158985),	-- Loa Speaker's Handwraps
					i(159014),	-- Loa Speaker's Sandals
					i(158984),	-- Nazmani Warplate Battlegloves
					i(159013),	-- Nazmani Warplate Stompers
					i(159016),	-- Ritual Flayer's Footwraps
					i(158983),	-- Ritual Flayer's Grips
					--
					a(i(158589)),	-- Banisher Striders
					a(i(158590)),	-- Crone-Seeker's Striders
					a(i(158591)),	-- Waycrest Militia Footguards
					a(i(158588)),	-- Wickerwoven Walkers
				},
			}),
			q(47264, {	-- Leave None Standing
				sourceQuests = { 47105 },	-- Into The Darkness
				provider = { "n", 130844 },	-- Princess Talanji
				coord = { 47.2, 79.8, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Blood trolls slain
						providers = {
							{ "n", 120606 },	-- Blood Troll Hexxer
							{ "n", 120607 },	-- Blood Troll Brutalizer
						},
						coords = {
							{ 48.6, 79.8, NAZMIR },
							{ 48.2, 78.4, NAZMIR },
						},
					}),
				},
			}),
			q(49130, {	-- Loa-Free Diet
				sourceQuests = { 49126 },	-- Forcing Fate's Hand
				provider = { "n", 127958 },	-- Kisha
				coord = { 58.5, 13.8, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Parts of Torga
						provider = { "i", 153070 },	-- Parts of Torga
						crs = {
							127921,	-- Loa-Gutter Butcher
							128048,	-- Loa-Gutter Darter
						},
					}),
				},
			}),
			q(48800, {	-- Mark of the Bat
				sourceQuests = {
					48890,	-- How to Be a Blood Troll
					48801,	-- Isolating Zalamar
				},
				provider = { "n", 127391 },	-- Bloodseeker Jo'chunga
				coord = { 33.3, 45.8, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Yialu's Talisman
						provider = { "i", 153671 },	-- Yialu's Talisman
						coord = { 33.6, 49.2, NAZMIR },
						cr = 126891,	-- Blood Witch Yialu
					}),
					objective(2, {	-- 0/1 Vashera's Talisman
						provider = { "i", 153672 },	-- Vashera's Talisman
						coord = { 30.8, 45.2, NAZMIR },
						cr = 126888,	-- Blood Witch Vashera
					}),
					objective(3, {	-- 0/1 Zu'Anji's Talisman
						provider = { "i", 153674 },	-- Zu'Anji's Talisman
						coord = { 32.6, 49.2, NAZMIR },
						cr = 126890,	-- Blood Priestess Zu'Anji
					}),
					i(159075),	-- Bloodhex Talisman
					i(158970),	-- Death-Pledged Vambraces
					i(158968),	-- Loa Speaker's Wraps
					i(158969),	-- Nazmani Warplate Bracers
					i(158971),	-- Ritual Flayer's Wristguards
				},
			}),
			q(48590, {	-- My Head and Shoulders
				sourceQuests = {
					48576,	-- Safe Flying
					48577,	-- Terrorizing Their Eggs
					48578,	-- There's No Eye in Skyterror
				},
				provider = { "n", 126713 },
				coord = { 34.0, 78.6, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Sur'jan's Helm
						provider = { "i", 156621 },	-- Sur'jan's Helm
					}),
					objective(2, {	-- 0/1 Sur'jan's Left Shoulderpad
						provider = { "i", 156620 },	-- Sur'jan's Left Shoulderpad
					}),
					objective(3, {	-- 0/1 Sur'jan's Right Shoulderpad
						provider = { "i", 156619 },	-- Sur'jan's Right Shoulderpad
					}),
				},
			}),
			q(54940, {	-- Necessity is the MOTHER
				sourceQuests = { 54939 },	-- Stubborn as a Bronzebeard
				provider = { "n", 149823 },
				coord = { 47.6, 16.2, 1381 },
				timeline = {
					ADDED_8_1_5,
					REMOVED_8_2_0,	-- Retired with the implementation of 8.2
					ADDED_9_2_0,	-- Reported available again 2022-03-21
				},
				maps = { 1382 },	-- Uldir (Scenario)
				groups = {
					objective(1, {	-- 0/1 East Console activated
						provider = { "o", 321736 },	-- Waygate Console
					}),
					objective(2, {	-- 0/1 West Console activated
						provider = { "o", 322588 },	-- Waygate Console
					}),
				},
			}),
			q(49125, {	-- Negative Blood
				sourceQuests = { 49120 },	-- Speaking with the Dead
				provider = { "n", 127958 },	-- Kisha
				coord = { 56.5, 26.7, NAZMIR },
				races = HORDE_ONLY,
				qi = 160559,	-- Scroll of Purification (PQI!)
				groups = {
					objective(1, {	-- 0/8 Corrupted Loa Blood destroyed
						provider = { "n", 138536 },	-- Corrupted Loa Blood
						coord = { 62.0, 24.4, NAZMIR },
					}),
					objective(2, {	-- 0/1 Damaged Scroll of Fate's Hand
						providers = {
							{ "i", 156568 },	-- Damaged Scroll of Fate's Hand
							{ "o", 280347 },	-- Scroll of Fate's Hand
						},
						coord = { 62.3, 24.6, NAZMIR },
					}),
				},
			}),
			q(47597, {	-- No Goblin Left Behind
				sourceQuests = { 47631 },	-- Rendezvous with the Libation
				provider = { "n", 123178 },	-- Patch
				coord = { 74.5, 38.9, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Grit rescued
						provider = { "n", 123233 },	-- Grit <Gob Squad>
						coord = { 77.0, 32.6, NAZMIR },
					}),
					objective(2, {	-- 0/1 Newt rescued
						provider = { "n", 123234 },	-- Newt <Gob Squad>
					}),
					objective(3, {	-- 0/1 Volt rescued
						provider = { "n", 123237 },	-- Volt <Gob Squad>
					}),
				},
			}),
			q(48498, {	-- No Mercy for Sithis
				sourceQuests = { 48496 },	-- Reuniting the Company
				provider = { "n", 126377 },	-- Ingrid Bellix
				coord = { 26.6, 37.9, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Skycaller Gem
						provider = { "i", 154892 },	-- Skycaller Gem
						coord = { 25.6, 37.8, NAZMIR },
						cr = 126316,	-- Fangcaller Sithis
					}),
				},
			}),
			q(49776, {	-- No Problem Tar Can't Solve
				sourceQuests = { 50933 },	-- An Unfortunate Event
				provider = { "n", 131231 },	-- Jin'Tiki
				coord = { 24.1, 53.1, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Sticky Tar
						provider = { "i", 155913 },	-- Sticky Tar
						coord = { 20.6, 51.6, NAZMIR },
						cr = 130720,	-- Tar Ooze
					}),
				},
			}),
			q(49955, {	-- Not Fit for This Plane
				sourceQuests = {
					49950,	-- Blood Purification
					49941,	-- Bone Procession
					49949,	-- Unwelcome Undead
				},
				provider = { "n", 131253 },	-- Titan Keeper Hezrel
				coord = { 68.6, 35.0, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Faceless Ones destroyed
						providers = {
							{ "n", 131150 },	-- Faceless Corruptor
							{ "n", 131151 },	-- Faceless Destroyer
							{ "n", 131152 },	-- Faceless Subjugator
						},
						coords = {
							{ 70.6, 32.4, NAZMIR },
							{ 71.2, 30.0, NAZMIR },
							{ 70.6, 30.8, NAZMIR },
						},
					}),
				},
			}),
			q(49377, {	-- Off With Her Head
				sourceQuests = { 49366 },	-- Aid the Wounded
				provider = { "n", 129165 },	-- Guard Satao
				coord = { 63.1, 52.6, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Nagla's Head
						provider = { "i", 153572 },	-- Nagla's Head
						coord = { 62.0, 57.0, NAZMIR },
						cr = 128770,	-- Warmother Nagla
					}),
					i(159089),	-- Amaki Scalper
					i(159095),	-- Bloodhunter Greatblade
					i(159091),	-- Bloodrite Sticker
					i(159094),	-- Bloodsinger Wand
					i(159090),	-- Crawgmother's Shortbow
					i(159092),	-- Grim Ritual Mace
					i(159093),	-- Marrow Drained Bonestaff
					i(159096),	-- Nagla's Headcracker
					--
					a(i(161293)),	-- Thrashneck Greatblade
				},
			}),
			q(48854, {	-- Offer of Power
				sourceQuests = { 49314 },	-- Hunting Zardrax
				provider = { "n", 127216 },	-- Zardrax the Empowerer
				coord = { 30.9, 52.0, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Listen to Zardrax
						provider = { "n", 127216 },	-- Zardrax the Empowerer
						coord = { 31.0, 52.0, NAZMIR },
					}),
					objective(2, {	-- 0/1 Break free of Zardrax's control
						provider = { "n", 127384 },	-- Zardrax the Empowerer
						coord = { 31.0, 52.0, NAZMIR },
					}),
				},
			}),
			q(49777, {	-- On the Run
				sourceQuests = { 50933 },	-- An Unfortunate Event
				provider = { "n", 130930 },	-- Zaluto
				coord = { 24.1, 53.1, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Razjuto exiled
						provider = { "n", 131135 },	-- Razjuto
						coord = { 21.4, 55.0, NAZMIR },
					}),
					objective(2, {	-- 0/1 Mojoba exiled
						provider = { "n", 131132 },	-- Mojoba
						coord = { 23.4, 47.6, NAZMIR },
					}),
					objective(3, {	-- 0/1 Teshyambi exiled
						provider = { "n", 131129 },	-- Teshyambi
						coord = { 21.2, 50.4, NAZMIR },
					}),
				},
			}),
			q(48869, {	-- Payback's a Lich
				sourceQuests = {
					48857,	-- All Hope is Lost
					48856,	-- Conduit Interruption
					48855,	-- Humbling the Terrors
				},
				provider = { "n", 127215 },	-- Shadow Hunter Da'jul
				coord = { 30.9, 52.1, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Zardrax the Empowerer slain
						provider = { "n", 127298 },	-- Zardrax the Empowerer
						coord = { 31.4, 57.6, NAZMIR },
					}),
					i(155378),	-- Zardax's Tattered Drape
					i(155374),	-- Death Defier's Aegis
					i(155375),	-- Ghoulish Blood Idol
				},
			}),
			q(52073, {	-- Petitioning Krag'wa
				sourceQuests = { 50082 },	-- Target of Opportunity
				provider = { "n", 133125 },	-- Princess Talanji
				coord = { 45.2, 60.5, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Petition Krag'wa for aid
						provider = { "n", 140283 },	-- Krag'wa the Huge
						coord = { 45.2, 60.6, NAZMIR },
					}),
					objective(3, {	-- 0/1 Krag'wa ridden
						provider = { "n", 140314 },	-- Krag'wa Ridden
					}),
				},
			}),
			q(47598, {	-- Pilfering and Fencing
				sourceQuests = {
					47599,	-- Revenge: Served Hot
					47597,	-- No Goblin Left Behind
				},
				provider = { "n", 123545 },	-- Newt
				coord = { 82.2, 27.3, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Ancient Titan Relics
						provider = { "i", 151202 },	-- Ancient Titan Relics
						crs = {
							123588,	-- Vilescale Warrior
							125229,	-- Vilescale Tidebinder
							125240,	-- Vilescale Hydromancer
							125242,	-- Vilescale Scavenger
						},
					}),
				},
			}),
			q(49078, {	-- Poisoning the Brood
				sourceQuests = {
					48890,	-- How to Be a Blood Troll
					48801,	-- Isolating Zalamar
				},
				provider = { "n", 127391 },	-- Bloodseeker Jo'chunga
				coord = { 33.3, 45.8, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Tamed Warspawn poisoned
						provider = { "i", 153012 },	-- Poisoned Mojo Flask
					}),
				},
			}),
			q(48825, {	-- Power Denied
				sourceQuests = { 48854 },	-- Offer of Power
				provider = { "n", 127212 },	-- Kal'dran
				coord = { 30.9, 52.0, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Blood Fetish
						provider = { "i", 153482 },	-- Blood Fetish
						coord = { 33.0, 58.6, NAZMIR },
						cr = 127225,	-- Hexxer Nana'kwug
					}),
				},
			}),
			q(47924, {	-- Profanity Filter
				provider = { "n", 124666 },	-- Kajosh
				coord = { 55.1, 36.7, NAZMIR },
				qi = 151849,	-- Scroll of Inferno (PQI!)
				groups = {
					objective(1, {	-- 0/5 Profane Totem destroyed
						provider = { "n", 124949 },	-- Profane Totem
					}),
				},
			}),
			q(49957, {	-- Protocol Recovery
				sourceQuests = {
					49950,	-- Blood Purification
					49941,	-- Bone Procession
					49949,	-- Unwelcome Undead
				},
				provider = { "n", 131253 },	-- Titan Keeper Hezrel
				coord = { 68.6, 35.0, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Containment Protocol
						provider = { "i", 156537 },	-- Containment Protocol
						coord = { 72.6, 29.2, NAZMIR },
						cr = 131153,	-- Overlord Kraxis
					}),
				},
			}),
			q(48574, {	-- Pulling Fangs
				sourceQuests = { 48669 },	-- Urok, Terror of the Wetlands
				provider = { "n", 126713 },	-- Sur'jan
				coord = { 38.8, 77.7, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/40 Saurid Teeth
						provider = { "i", 152595 },	-- Saurid Teeth
						crs = {
							126689,	-- Sickly Saurid
							127000,	-- Sickly Saurid
						},
					}),
				},
			}),
			q(50076, {	-- Rally the Warriors
				sourceQuests = { 49569 },	-- Down by the Riverside
				provider = { "n", 121288 },	-- Princess Talanji
				coord = { 39.3, 78.1, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Talanji's Speech Heard
						provider = { "n", 121288 },	-- Princess Talanji
						coord = { 39.2, 79.0, NAZMIR },
					}),
				},
			}),
			q(47602, {	-- Ready For Action
				sourceQuests = { 47601 },	-- Field Evaluation
				provider = { "n", 123878 },	-- Patch
				coord = { 81.4, 26.2, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Obtain ride from Newt's Emergency Rocket
						provider = { "n", 125244 },	-- Newt's Emergency Rocket
						coord = { 81.4, 26.2, NAZMIR },
					}),
					objective(2, {	-- 0/1 Newt's Rocket Ready
						provider = { "n", 125245 },	-- Newt <Gob Squad>
						coord = { 81.4, 26.2, NAZMIR },
					}),
					objective(3, {	-- 0/1 Return to Talanji
						provider = { "n", 121288 },	-- Princess Talanji
						coord = { 39.2, 79.0, NAZMIR },
					}),
				},
			}),
			q(49780, {	-- Recovering Ancient Fire
				sourceQuests = { 49778 },	-- Don't Go into the Light
				provider = { "n", 131231 },	-- Jin'Tiki
				coord = { 24.1, 53.1, NAZMIR },
				races = HORDE_ONLY,
				qi = 156480,	-- Jin'Tiki's Fetish (PQI!)
				groups = {
					objective(1, {	-- 0/4 Fire mojo absorbed
						providers = {
							{ "n", 131202 },	-- Statue 01
							{ "n", 134402 },	-- Statue 02
							{ "n", 134403 },	-- Statue 03
							{ "n", 134404 },	-- Statue 04
						},
					}),
				},
			}),
			q(49937, {	-- Recovering Remnants
				sourceQuests = { 49932 },	-- Slumber No More
				provider = { "n", 131253 },	-- Titan Keeper Hezrel
				coord = { 66.9, 38.8, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/25 Titan Plating
						provider = { "i", 156524 },	-- Titan Plating
						coord = { 69.8, 39.2, NAZMIR },
						cr = 131169,	-- Nazwathan Spectre
					}),
				},
			}),
			q(47491, {	-- Remnants of the Damned
				sourceQuests = { 47880 },	-- A Tribute for Death
				provider = { "n", 122688 },	-- Bwonsamdi
				coord = { 39.5, 24.7, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Decaying Bloodstone
						providers = {
							{ "i", 150753 },	-- Decaying Bloodstone
							{ "o", 278691 },	-- Sarcophagus Lid
						},
						coord = { 39.6, 34.9, NAZMIR },
					}),
				},
			}),
			q(47631, {	-- Rendezvous with the Libation
				sourceQuests = { 47245 },	-- Getting the Message
				provider = { "n", 131213 },	-- Rokhan
				coord = { 67.4, 42.4, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Patch located
						provider = { "n", 123178 },	-- Patch <Gob Squad>
						coord = { 74.6, 38.8, NAZMIR },
					}),
				},
			}),
			q(49370, {	-- Rescue the Chronicler
				sourceQuests = { 49366 },	-- Aid the Wounded
				provider = { "n", 129165 },	-- Guard Satao
				coord = { 63.1, 52.6, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Chronicler Jabari released
						provider = { "n", 129164 },	-- Chronicler Jabari
						coord = { 62.6, 53.4, NAZMIR },
					}),
				},
			}),
			q(48473, {	-- Respecting the Rites
				provider = { "n", 130481 },	-- Shinga Deathwalker
				coord = { 39.0, 59.9, NAZMIR },
				groups = {
					objective(1, {	-- 0/5 Ritual Torches lit
						provider = { "o", 277693 },	-- Ritual Torch
						coord = { 40.2, 62.3, NAZMIR },
					}),
					objective(2, {	-- 0/1 Ritual Powder
						providers = {
							{ "i", 157793 },	-- Ritual Powder
							{ "o", 281361 },	-- Ritual Powder
						},
						coord = { 41.3, 62.7, NAZMIR },
					}),
				}
			}),
			q(48499, {	-- Return to Dust
				sourceQuests = { 49479 },	-- Didn't Stop to Think if They Should
				provider = { "n", 126346 },	-- Chadwick Paxton
				coord = { 25.9, 36.1, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Enraged Sethrak slain
						providers = {
							{ "n", 126406 },	-- Enraged Sethrak Ravager
							{ "n", 126407 },	-- Enraged Sethrak Warden
							{ "n", 129865 },	-- Enraged Sethrak Warden
						},
						coords = {
							{ 27.0, 38.8, NAZMIR },
							{ 27.0, 39.0, NAZMIR },
						},
					}),
					i(153519),	-- Skycaller Gem (QI!)
				},
			}),
			q(49985, {	-- Return to Gloom Hollow
				sourceQuests = { 49980 },	-- Containment Procedure
				provider = { "n", 131253 },	-- Titan Keeper Hezrel
				coord = { 72.4, 29.3, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Ride Titan Keeper Hezrel back to Gloom Hollow
						provider = { "n", 131501 },	-- Titan Keeper Hezrel
						coord = { 71.8, 30.2, NAZMIR },
					}),
				},
			}),
			q(48496, {	-- Reuniting the Company
				sourceQuests = { 48492 },	-- Getting a Leg Up
				provider = { "n", 126346 },	-- Chadwick Paxton
				coord = { 28.6, 43.8, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Anna Bizrim rescued
						provider = { "o", 273585 },	-- Sethrak Cage
						coord = { 26.3, 40.4, NAZMIR },
					}),
					objective(2, {	-- 0/1 Timothy Zartlin rescued
						provider = { "o", 273679 },	-- Sethrak Cage
						coord = { 27.5, 38.7, NAZMIR },
					}),
					objective(3, {	-- 0/1 Clayton Backston rescued
						provider = { "o", 273680 },	-- Sethrak Cage
						coord = { 27.5, 41.2, NAZMIR },
					}),
					objective(4, {	-- 0/1 Ingrid Bellix rescued
						provider = { "o", 273678 },	-- Sethrak Cage
						coord = { 26.6, 38.1, NAZMIR },
					}),
					i(158950),	-- Death-Pledged Grips
					i(155342),	-- Death-Pledged Wristguards
					i(158949),	-- Loa Speaker's Grips
					i(155340),	-- Loa Speaker's Wristwraps
					i(155520),	-- Nazmani Warplate Bracelets
					i(158948),	-- Nazmani Warplate Handguards
					i(158947),	-- Ritual Flayer's Handguards
					i(155522),	-- Ritual Flayer's Wristwraps
				},
			}),
			q(47599, {	-- Revenge: Served Hot
				sourceQuests = { 47631 },	-- Rendezvous with the Libation
				qgs = {
					123526,	-- Ticker
					123436,	-- Ticker
				},
				coord = { 74.7, 39.0, NAZMIR },
				races = HORDE_ONLY,
				qi = 151363,	-- Ticker's Rocket Launcher (PQI!)
				groups = {
					objective(1, {	-- 0/4 Vilescale Behemoth slain
						provider = { "n", 123461 },	-- Vilescale Behemoth
						coord = { 80.8, 33.6, NAZMIR },
					}),
					i(159002),	-- Death-Pledged Girdle
					i(159001),	-- Loa Speaker's Cinch
					i(159000),	-- Nazmani Warplate Waistguard
					i(159003),	-- Ritual Flayer's Waistwrap
					i(159077),	-- Ticker's Spare Catalyst
				},
			}),
			q(48576, {	-- Safe Flying
				sourceQuests = {
					48573,	-- Crocolisk Life
					48574,	-- Pulling Fangs
				},
				provider = { "n", 126713 },	-- Sur'jan
				coord = { 34.0, 78.7, NAZMIR },
				races = HORDE_ONLY,
				qi = 152610,	-- Sur'jan's Grappling Hook (PQI!)
				groups = {
					objective(1, {	-- 0/8 Primal Skyterror slain
						provider = { "n", 126702 },	-- Primal Skyterror
						coord = { 35.8, 85.4, NAZMIR },
					}),
				},
			}),
			q(49131, {	-- Sanctifying Ground
				sourceQuests = { 49126 },	-- Forcing Fate's Hand
				provider = { "n", 127961 },	-- Princess Talanji
				coord = { 58.5, 13.8, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/4 Sanctifying Totem placed
						provider = { "n", 128179 },	-- Sanctifying Totem
						coord = { 55.6, 21.5, NAZMIR },
					}),
				},
			}),
			q(47925, {	-- Shoak's on the Menu
				description = YOU_MUST_COMPLETE_THIS_STORYLINE_FOR_SHOAK_TO_DESCRIPTION,
				sourceQuests = { 47924 },	-- Profanity Filter
				qgs = {
					125024,	-- Kajosh
					124933,	-- Kajosh
				},
				coord = { 51.7, 33.2, NAZMIR },
				groups = {
					objective(2, {	-- 0/1 Shoak slain
						provider = { "n", 124774 },	-- Shoak
						coord = { 49.4, 39.2, NAZMIR },
					}),
					n(FACTION_HEADER_ALLIANCE, {
						description = ALLIANCE_REWARDS_ARE_ONLY_EARNED_WHEN_COMPLETING_THIS_DESCRIPTION,
						races = ALLIANCE_ONLY,
						groups = {
							i(155473),	-- Banisher Cinch
							i(155481),	-- Crone-Seeker's Chain
							i(155489),	-- Waycrest Militia Belt
							i(155465),	-- Wickerwoven Cord
							i(155462),	-- Wickerwoven Legwraps
						},
					}),
					n(FACTION_HEADER_HORDE, bubbleDownSelf({races = HORDE_ONLY},{
						races = HORDE_ONLY,
						groups = {
							i(158957),	-- Death-Pledged Greaves
							i(158966),	-- Death-Pledged Links
							i(158956),	-- Loa Speaker's Pants
							i(158965),	-- Loa Speaker's Sash
							i(158955),	-- Nazmani Warplate Legguards
							i(158964),	-- Nazmani Warplate Waistplate
							i(158958),	-- Ritual Flayer's Trousers
							i(158967),	-- Ritual Flayer's Waistband
						},
					})),
				},
			}),
			q(48497, {	-- Show of Force
				sourceQuests = { 48492 },	-- Getting a Leg Up
				provider = { "n", 126346 },	-- Chadwick Paxton
				coord = { 28.6, 43.8, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Sethrak forces slain
						providers = {
							{ "n", 126288 },	-- Sethrak Ravager
							{ "n", 126314 },	-- Sethrak Warden
							{ "n", 126342 },	-- Sethrak Skycaller
							{ "n", 129901 },	-- Sethrak Warbringer
						},
						coords = {
							{ 27.4, 39.8, NAZMIR },
							{ 28.0, 40.4, NAZMIR },
						},
					}),
				},
			}),
			q(49932, {	-- Slumber No More
				sourceQuests = {
					47697,	-- Krag'wa's Aid
					47602,	-- Ready For Action
				},
				provider = { "n", 131978 },	-- Lashk
				coord = { 67.4, 41.9, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Deactivated titan keeper awakened
						provider = { "n", 131299 },	-- Deactivated Titan Keeper
					}),
					objective(2, {	-- 0/1 Damaged Core
						providers = {
							{ "i", 156593 },	-- Damaged Core
							{ "o", 280480 },	-- Titan Keeper Data Core
						},
						coord = { 66.9, 38.8, NAZMIR },
					}),
				},
			}),
			q(48699, {	-- Sneaking into Zalamar
				sourceQuests = { 49440 },	-- Blood Troll on the Outside
				provider = { "n", 122795 },	-- Witch Doctor Kejabu
				coord = { 39.6, 43.9, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Find Bloodseeker Jo'chunga
						provider = { "n", 127128 },	-- Bloodseeker Jo'chunga
						coord = { 32.4, 46.2, NAZMIR },
					}),
					objective(2, {	-- 0/1 Jomubu's Juju Powder
						provider = { "i", 152785 },	-- Jomubu's Juju Powder
					}),
				},
			}),
			q(47249, {	-- Soulbound
				sourceQuests = {
					49432,	-- The Forlorn Soul
					49348,	-- A Desecrated Temple
					47491,	-- Remnants of the Damned
					-- may also require this quest. definitely doesn't require "'til death do us part"
					-- 47247,	-- That Which Haunts the Dead
				},
				provider = { "n", 122688 },	-- Bwonsamdi
				coord = { 39.5, 24.7, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Grand Ma'da Ateena slain
						provider = { "n", 122711 },	-- Grand Ma'da Ateena <The Blood Matriarch>
						coord = { 39.4, 30.2, NAZMIR },
					}),
					i(155347),	-- Bloodrite Headchopper
					i(155344),	-- Ceremonial Limb Chopper
					i(155350),	-- Death Sworn Blade
					i(155348),	-- Death's Hunter Greatbow
					i(155365),	-- Grave Watcher's Longstaff
					i(155346),	-- Mambo Hex Axe
					i(155369),	-- Spooky-Mon Choppa
					i(155351),	-- Strong Juju Bloodletter
				},
			}),
			q(49070, {	-- Souls for the Death Loa
				sourceQuests = { 49067 },	-- Beseeching Bwonsamdi
				provider = { "n", 128096 },	-- Bwonsamdi
				coord = { 56.5, 26.7, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Blood troll souls claimed
						providers = {
							{ "n", 127928 },	-- Loa-Gutter Drudge
							{ "n", 127978 },	-- Loa-Gutter Hexxer
						},
						coords = {
							{ 59.4, 20.2, NAZMIR },
							{ 59.0, 22.8, NAZMIR },
						},
					}),
				},
			}),
			q(49120, {	-- Speaking with the Dead
				sourceQuests = {
					49080,	-- Cease all Summoning
					49071,	-- Dreadtick Combustion
					49070,	-- Souls for the Death Loa
				},
				provider = { "n", 128096 },	-- Bwonsamdi
				coord = { 56.5, 26.7, NAZMIR },
				races = HORDE_ONLY,
			}),
			q(49278, {	-- Spiritual Restoration
				sourceQuests = { 47244 },	-- A Culling of Souls
				provider = { "n", 124428 },	-- Hanzabu
				coord = { 39.5, 43.9, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/3 Drained Spirits restored
						providers = {
							{ "n", 128875 },	-- Drained Spirit
							{ "n", 128898 },	-- Drained Spirit
							{ "n", 128902 },	-- Drained Spirit
							{ "n", 134363 },	-- Drained Spirit
							{ "n", 128885 },	-- Tiki of the Hearth
							{ "n", 128899 },	-- Tiki of the Storehouse
							{ "n", 134365 },	-- Tiki of Stables
						},
					}),
					i(153514),	-- Hanzabu's Charm (QI!)
				},
			}),
			q(47525, {	-- Staying Hidden
				sourceQuests = { 49902 },	-- To Gloom Hollow
				provider = { "n", 122991 },	-- Shadow Hunter Mutumba
				coord = { 67.3, 42.1, NAZMIR },
				races = HORDE_ONLY,
			}),
			q(54939, {	-- Stubborn as a Bronzebeard
				sourceQuests = { 54938 },	-- A Brother's Help
				provider = { "n", 149867 },	-- Magni Bronzebeard
				coord = { 57.8, 50.4, NAZMIR },
				timeline = {
					ADDED_8_1_5,
					REMOVED_8_2_0,	-- Retired with the implementation of 8.2
					ADDED_9_2_0,	-- Reported available again 2022-03-21
				},
				groups = {
					objective(1, {	-- 0/1 Brann's Flying Machine boarded
						provider = { "n", 149869 },	-- Brann's Flying Machine
						coord = { 58.0, 50.6, NAZMIR },
					}),
				},
			}),
			q(49477, {	-- Surprise Backup
				provider = { "o", 278577 },	-- Torn Horde Missive
				coord = { 34.0, 39.6, NAZMIR },
				races = HORDE_ONLY,
				isBreadcrumb = true,
			}),
			q(50444, {	-- Taking the Loa Road
				sourceQuests = {
					51145,	-- Curse of Jani [Alliance]
					47442,	-- Curse of Jani [Horde]
				},
				provider = { "n", 136608 },	-- Jani
				coord = { 53.9, 74.1, NAZMIR },
				groups = {
					objective(2, {	-- 0/1 Cursed Coin planted
						provider = { "o", 281406 },	-- Cursed Coin
						coord = { 59.7, 68.7, NAZMIR },
					}),
				},
			}),
			q(50082, {	-- Target of Opportunity
				sourceQuests = {
					50079,	-- Boom goes the Bomb
					50081,	-- The Road of Pain
				},
				provider = { "n", 133125 },	-- Princess Talanji
				coord = { 44.1, 62.8, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Meet with Talanji
						provider = { "n", 133401 },	-- Princess Talanji
						coord = { 44.2, 62.8, NAZMIR },
					}),
					i(159036),	-- Death-Pledged Chain
					i(159027),	-- Death-Pledged Breeches
					i(159035),	-- Loa Speaker's Cincture
					i(159026),	-- Loa Speaker's Legwraps
					i(159034),	-- Nazmani Warplate Greatbelt
					i(159025),	-- Nazmani Warplate Legplates
					i(159037),	-- Ritual Flayer's Girdle
					i(159028),	-- Ritual Flayer's Pants
					--
					a(i(158620)),	-- Banisher Waistwrap
					a(i(158621)),	-- Crone-Seeker's Cincture
					a(i(158622)),	-- Waycrest Militia Buckle
					a(i(158619)),	-- Wickerwoven Waistband
				},
			}),
			q(48577, {	-- Terrorizing Their Eggs
				sourceQuests = {
					48573,	-- Crocolisk Life
					48574,	-- Pulling Fangs
				},
				provider = { "n", 126713 },	-- Sur'jan
				coord = { 34.0, 78.7, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Skyterror egg destroyed
						provider = { "o", 273827 },	-- Skyterror Egg
						coord = { 33.7, 86.1, NAZMIR },
					}),
				},
			}),
			q(47247, {	-- That Which Haunts the Dead
				sourceQuests = { 47880 },	-- A Tribute for Death
				provider = { "n", 122688 },	-- Bwonsamdi
				coord = { 39.5, 24.7, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Warlord Malaja slain
						provider = { "n", 122664 },	-- Warlord Malaja
						coord = { 43.2, 30.0, NAZMIR },
					}),
					objective(2, {	-- 0/1 Hex Priestess Tizeja slain
						provider = { "n", 122666 },	-- Hex Priestess Tizeja
						coord = { 36.2, 29.8, NAZMIR },
					}),
					i(155338),	-- Death-Pledged Belt
					i(159052),	-- Death-Pledged Grasps
					i(155337),	-- Loa Speaker's Cord
					i(159051),	-- Loa Speaker's Grasps
					i(155336),	-- Nazmani Warplate Girdle
					i(159050),	-- Nazmani Warplate Grasps
					i(155339),	-- Ritual Flayer's Belt
					i(159049),	-- Ritual Flayer's Grasps
				},
			}),
			q(47188, {	-- The Aid of the Loa
				sourceQuests = { 47263 },	-- A Time of Revelation
				provider = { "n", 121288 },	-- Princess Talanji
				coord = { 39.2, 79.0, NAZMIR },
				races = HORDE_ONLY,
			}),
			q(50138, {	-- The Battle of Bloodfire Ravine
				sourceQuests = { 50076 },	-- Rally the Warriors
				provider = { "n", 121288 },	-- Princess Talanji
				coord = { 39.3, 77.6, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Meet Talanji at Bloodfire Ravine
						provider = { "n", 132131 },	-- Princess Talanji
					}),
					objective(2, {	-- 0/8 Blood Trolls slain
						providers = {
							{ "n", 132132 },	-- Objective
							{ "n", 132316 },	-- Bloodfire Hexxer
							{ "n", 132710 },	-- Bloodfire Venomspitter
							{ "n", 132315 },	-- Bloodfire Battle-Slave
							{ "n", 132678 },	-- Bloodfire Necromancer
							{ "n", 132230 },	-- Warmother Molaka
						},
					}),
				},
			}),
			q(48584, {	-- The Blood of My Enemies
				sourceQuests = {
					48576,	-- Safe Flying
					48577,	-- Terrorizing Their Eggs
					48578,	-- There's No Eye in Skyterror
				},
				provider = { "n", 126713 },
				coord = { 34.0, 78.6, NAZMIR },
				races = HORDE_ONLY,
				qi = 156618,	-- Sur'jan's Dreadtick Gasser (PQI!)
				groups = {
					objective(1, {	-- 0/45 Coagulated Dreadtick Blood
						provider = { "i", 152611 },	-- Coagulated Dreadtick Blood
						crs = {
							126749,	-- Dreadtick Latcher
							134057,	-- Dreadtick Latcher
						},
					}),
				},
			}),
			q(50083, {	-- The Crawg Ma'da
				sourceQuests = { 50082 },	-- Target of Opportunity
				provider = { "n", 133471 },	-- Rokhan
				coord = { 45.4, 58.6, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Crawg Poison Gland
						provider = { "i", 156868 },	-- Crawg Poison Gland
						coord = { 47.4, 54.8, NAZMIR },
						cr = 133173,	-- Vicious War Crawg
					}),
					objective(2, {	-- 0/1 Amaka the Crawg Ma'da slain
						providers = {
							{ "n", 133172 },	-- Amaka the Crawg Ma'da
							{ "n", 140538 },	-- Amaka the Crawg Ma'da
						},
						coord = { 47.0, 54.0, NAZMIR },
					}),
				},
			}),
			q(48480, {	-- The Fall of Kel'vax
				sourceQuests = {
					48479,	-- Bones for Protection
					48478,	-- Kel'vax's Home
				},
				provider = { "n", 126080 },	-- Shinga Deathwalker
				coord = { 39.0, 59.9, NAZMIR },
				groups = {
					objective(1, {	-- 0/1 Kel'vax Deathwalker slain
						provider = { "n", 126126 },	-- Kel'vax Deathwalker
						coord = { 41.8, 57.6, NAZMIR },
					}),
				},
			}),
			q(49432, {	-- The Forlorn Soul
				sourceQuests = {
					47880,	-- A Tribute for Death
					47493,	-- A Lonely Spirit (breadcrumb)
				},
				provider = { "n", 126588 },	-- Keula
				coord = { 42.5, 31.3, NAZMIR },
				races = HORDE_ONLY,
				-- SQ needs verification.
				groups = {
					objective(2, {	-- 0/1 Matron Shaazula subdued
						provider = { "n", 126616 },	-- The Matron Shaazula
						coord = { 39.6, 34.8, NAZMIR },
					}),
				},
			}),
			q(47623, {	-- The Last Witch Doctor of Krag'wa
				sourceQuests = {
					47659,	-- Hunt the Hunter
					47660,	-- Fallen Idols
				},
				provider = { "n", 120551 },	-- Krag'wa the Huge
				coord = { 75.3, 56.3, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Scepter of Rebirth
						provider = { "i", 157805 },	-- Scepter of Rebirth
					}),
					objective(2, {	-- 0/1 Ritual performed
						provider = { "n", 123128 },	-- Ritual Performed
					}),
				},
			}),
			q(47868, {	-- The Necropolis
				sourceQuests = { 49278 },	-- Spiritual Restoration
				provider = { "n", 124428 },	-- Hanzabu
				coord = { 39.5, 43.9, NAZMIR },
				races = HORDE_ONLY,
			}),
			q(50081, {	-- The Road of Pain
				sourceQuests = {
					50138,	-- The Battle of Bloodfire Ravine
					50078,	-- Undying Totems
				},
				provider = { "n", 132333 },	-- Princess Talanji
				coord = { 44.9, 68.6, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Zandalari Soldiers healed
						provider = { "n", 132985 },	-- Zandalari Soldier
						coord = { 45.0, 67.0, NAZMIR },
					}),
				},
			}),
			q(47241, {	-- The Shadow of Death
				sourceQuests = { 47188 },	-- The Aid of the Loa
				provider = { "n", 121288 },	-- Princess Talanji
				coord = { 39.2, 79.0, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(4, {	-- 0/1 Hanzabu slain
						provider = { "n", 122956 },	-- Hanzabu
					}),
				},
			}),
			q(51302, {	-- The Underrot: Sealing G'huun's Corruption
				sourceQuests = { 51244 },	-- What Rots Beneath
				provider = { "n", 137112 },	-- Titan Keeper Hezrel
				coord = { 51.7, 65.7, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Unbound Abomination slain
						provider = { "n", 133007 },	-- Unbound Abomination
					}),
				},
			}),
			q(47596, {	-- There Is No Plan "B"
				sourceQuests = {
					47599,	-- Revenge: Served Hot
					47597,	-- No Goblin Left Behind
				},
				provider = { "n", 123548 },	-- Ticker
				coord = { 82.3, 27.2, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Damaged A.M.O.D. Barrel
						providers = {
							{ "i", 151208 },	-- Damaged A.M.O.D. Barrel
							{ "o", 271746 },	-- Damaged Artillery Barrel
						},
						coord = { 77.7, 25.5, NAZMIR },
					}),
					objective(2, {	-- 0/1 Broken Elevating Gears
						providers = {
							{ "i", 151209 },	-- Broken Elevating Gears
							{ "o", 271747 },	-- Broken Elevating Gears
						},
						coord = { 79.2, 27.5, NAZMIR },
					}),
					objective(3, {	-- 0/1 Shattered Firing Mechanism
						providers = {
							{ "i", 151210 },	-- Shattered Firing Mechanism
							{ "o", 271748 },	-- Shattered Firing Mechanism
						},
						coord = { 79.5, 22.2, NAZMIR },
					}),
				},
			}),
			q(48578, {	-- There's No Eye in Skyterror
				sourceQuests = {
					48573,	-- Crocolisk Life
					48574,	-- Pulling Fangs
				},
				provider = { "n", 126713 },	-- Sur'jan
				coord = { 34.0, 78.7, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Jarkadiax's Eye
						provider = { "i", 152600 },	-- Jarkadiax's Eye
						coord = { 34.0, 86.0, NAZMIR },
						cr = 126703,	-- Jarkadiax
					}),
					i(155377),	-- Drained Bone Band
					i(159074),	-- Jarkadiax's Other Eye
				},
			}),
			q(47248, {	-- 'Til Death Do Us Part
				sourceQuests = { 47880 },	-- A Tribute for Death
				provider = { "n", 122706 },	-- Theurgist Salazae
				coord = { 36.7, 27.4, NAZMIR },
				races = HORDE_ONLY,
				-- SQ needs verification.
				groups = {
					objective(1, {	-- 0/1 Valjabu's Tusk Ring
						providers = {
							{ "i", 150754 },	-- Valjabu's Tusk Ring
							{ "o", 270991 },	-- Ancient Urn
						},
						coord = { 40.4, 26.4, NAZMIR },
					}),
				},
			}),
			q(49902, {	-- To Gloom Hollow
				sourceQuests = { 49160 },	-- Torga's Eternal Return
				provider = { "n", 127958 },	-- Kisha
				coord = { 56.5, 26.7, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/3 Tortollans recruited
						providers = {
							{ "n", 131208 },	-- Crez
							{ "n", 131209 },	-- Korkush
							{ "n", 131210 },	-- Yash
						},
						coords = {
							{ 55.6, 39.6, NAZMIR },
							{ 60.2, 46.0, NAZMIR },
							{ 63.8, 47.6, NAZMIR },
						},
					}),
				},
			}),
			q(49081, {	-- To Kill a Loa
				sourceQuests = { 49079 },	-- Hir'eek, the Bat Loa
				provider = { "n", 128276 },	-- Jo'chunga
				coord = { 31.3, 46.8, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Hir'eek slain
						provider = { "n", 128074 },	-- Hir'eek <Lord of the Midnight Sky>
						coord = { 29.2, 46.4, NAZMIR },
					}),
					azeriteItem(155313),	-- Death-Pleged Chestguard
					azeriteItem(155325),	-- Death-Pledged Helm
					azeriteItem(155324),	-- Loa Speaker's Hood
					azeriteItem(155510),	-- Loa Speaker's Robes
					azeriteItem(155326),	-- Ritual Flayer's Mask
					azeriteItem(155314),	-- Ritual Flayer's Vest
					azeriteItem(155312),	-- Nazmani Warplate Chestplate
					azeriteItem(155323),	-- Nazmani Warplate Faceguard
					azewrongItem(175368),	-- Death-Pleged Chestguard (no azerite version)
					azewrongItem(175308),	-- Death-Pledged Helm (no azerite version)
					azewrongItem(175307),	-- Loa Speaker's Hood (no azerite version)
					azewrongItem(175374),	-- Loa Speaker's Robes (no azerite version)
					azewrongItem(175309),	-- Ritual Flayer's Mask (no azerite version)
					azewrongItem(175369),	-- Ritual Flayer's Vest (no azerite version)
					azewrongItem(175367),	-- Nazmani Warplate Chestplate (no azerite version)
					azewrongItem(175306),	-- Nazmani Warplate Faceguard (no azerite version)
				},
			}),
			q(47918, {	-- To Serve Krag'wa
				sourceQuests = { 47696 },	-- Krag'wa the Terrible
				provider = { "n", 120551 },	-- Krag'wa the Huge
				coord = { 75.4, 56.6, NAZMIR },
				races = HORDE_ONLY,
				isBreadcrumb = true,
			}),
			q(49064, {	-- Torga, the Turtle Loa
				sourceQuests = { 49185 },	-- Catching Up
				provider = { "n", 127960 },	-- Lashk
				coord = { 39.4, 44.0, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Meet Kisha
						provider = { "n", 127958 },	-- Kisha
						coord = { 55.6, 39.4, NAZMIR },
					}),
				},
			}),
			q(49160, {	-- Torga's Eternal Return
				sourceQuests = { 49136 },	-- Jungo, Herald of G'huun
				provider = { "n", 127960 },	-- Lashk
				coord = { 56.5, 26.7, NAZMIR },
				races = HORDE_ONLY,
				qi = 153131,	-- Scroll of Eternal Return (PQI!)
				groups = {
					objective(1, {	-- 0/1 Torga's spirit put to rest
						provider = { "n", 128235 },	-- Torga
						coord = { 56.4, 26.6, NAZMIR },
					}),
				},
			}),
			q(47540, {	-- Totemic Restoration
				sourceQuests = {
					47622,	-- A Magical Glow
					47621,	-- A True Loa Feast
				},
				provider = { "n", 120551 },	-- Krag'wa the Huge
				coord = { 75.3, 56.4, NAZMIR },
				races = HORDE_ONLY,
			}),
			q(50078, {	-- Undying Totems
				sourceQuests = { 50076 },	-- Rally the Warriors
				provider = { "n", 132624 },	-- Zandalari War Priest
				coord = { 42.3, 72.5, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/3 Reanimating Totems destroyed
						provider = { "n", 132342 },	-- Reanimating Totem
					}),
				},
			}),
			q(49949, {	-- Unwelcome Undead
				sourceQuests = {
					49938,	-- Corrupted Earth
					49935,	-- How to Repair a Titan Keeper
					49937,	-- Recovering Remnants
				},
				provider = { "n", 131253 },	-- Titan Keeper Hezrel
				coord = { 68.6, 35.0, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/15 Nazwathan undead slain
						providers = {
							{ "n", 131155 },	-- Nazwathan Guardian
							{ "n", 131156 },	-- Nazwathan Hulk
							{ "n", 131157 },	-- Nazwathan Blood Bender
						},
						coords = {
							{ 69.0, 34.0, NAZMIR },
							{ 71.8, 34.2, NAZMIR },
							{ 68.8, 31.6, NAZMIR },
						},
					}),
				},
			}),
			q(49082, {	-- Upward and Onward
				sourceQuests = { 49081 },	-- To Kill a Loa
				provider = { "n", 128276 },	-- Jo'chunga
				coord = { 31.2, 46.7, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Witch Doctor Kejabu informed
						provider = { "n", 122795 },	-- Witch Doctor Kejabu
						coord = { 39.6, 43.8, NAZMIR },
					}),
				},
			}),
			q(48669, {	-- Urok, Terror of the Wetlands
				sourceQuests = { 47188 },	-- The Aid of the Loa
				provider = { "n", 126713 },	-- Sur'jan
				coord = { 38.8, 77.7, NAZMIR },
				races = HORDE_ONLY,
			}),
			q(48591, {	-- Urok's True Death
				sourceQuests = {
					48590,	-- My Head and Shoulders
					48584,	-- The Blood of My Enemies
				},
				provider = { "n", 131872 },	-- Sur'jan
				coord = { 28.8, 72.5, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Urok slain
						provider = { "n", 123757 },	-- Urok
						coord = { 25.8, 73.6, NAZMIR },
					}),
				},
			}),
			q(48092, {	-- Vengeance of the Frogs
				sourceQuest = 47918,	-- To Serve Krag'wa
				provider = { "n", 125317 },	-- Shadow Hunter Narez
				coord = { 77.7, 53.2, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Priestess Zaldraxia slain
						provider = { "n", 125328 },	-- Priestess Zaldraxia
						coord = { 85.2, 54.8, NAZMIR },
					}),
				},
			}),
			q(49956, {	-- Void is Prohibited
				sourceQuests = {
					49950,	-- Blood Purification
					49941,	-- Bone Procession
					49949,	-- Unwelcome Undead
				},
				provider = { "n", 131253 },	-- Titan Keeper Hezrel
				coord = { 68.6, 35.0, NAZMIR },
				races = HORDE_ONLY,
				qi = 156542,	-- Void Disruptor (PQI!)
				groups = {
					objective(1, {	-- 0/4 Void Portal sealed
						provider = { "n", 131458 },	-- Void Portal
					}),
				},
			}),
			q(52480, {	-- WANTED: Ayame (A)
				provider = { "o", 293568 },	-- Wanted Poster
				coord = { 62.3, 41.3, NAZMIR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Ayame's Head
						provider = { "i", 162118 },	-- Ayame's Head
						coord = { 58.2, 33.8, NAZMIR },
						cr = 133980,	-- Ayame <The Creeping Death>
					}),
				},
			}),
			q(52477, {	-- WANTED: Ayame (H)
				provider = { "o", 293567 },	-- Wanted Poster
				coord = { 67.2, 40.8, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Ayame's Head
						provider = { "i", 162118 },	-- Ayame's Head
						coord = { 58.2, 33.8, NAZMIR },
						cr = 133980,	-- Ayame <The Creeping Death>
					}),
				},
			}),
			q(51139, {	-- WANTED: Tojek (A)
				provider = { "o", 287327 },	-- Scouting Report
				coord = { 62.1, 41.0, NAZMIR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Tojek slain
						provider = { "n", 136381 },	-- Tojek <The Iron Horned>
						coord = { 27.0, 67.0, NAZMIR },
					}),
				},
			}),
			q(51089, {	-- WANTED: Tojek (H)
				provider = { "o", 287232 },	-- Scouting Report
				coord = { 39.5, 79.9, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Tojek slain
						provider = { "n", 136381 },	-- Tojek <The Iron Horned>
						coord = { 27.0, 67.0, NAZMIR },
					}),
				},
			}),
			q(47250, {	-- We'll Meet Again
				sourceQuests = { 47249 },	-- Soulbound
				provider = { "n", 122766 },	-- Bwonsamdi
				coord = { 39.5, 30.0, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					i(245489, {	-- Zuldazar Stool (DECOR!)
						timeline = { ADDED_11_2_7 },
					}),
				},
			}),
			q(51244, {	-- What Rots Beneath
				sourceQuests = { 50087 },	-- Ateena's Fall
				provider = { "n", 140656 },	-- Rokhan
				coord = { 50.5, 58.3, NAZMIR },
				races = HORDE_ONLY,
				-- is this a breadcrumb?
				groups = {
					objective(2, {	-- 0/1 Titan Keeper Hezrel spoken to
						provider = { "n", 137112 },	-- Titan Keeper Hezrel
						coord = { 51.8, 65.8, NAZMIR },
					}),
				},
			}),
			q(49774, {	-- Won't Leaf Him to Die
				sourceQuests = { 50933 },	-- An Unfortunate Event
				provider = { "n", 131231 },	-- Jin'Tiki
				coord = { 24.1, 53.1, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Sweetleaf
						providers = {
							{ "i", 155912 },	-- Sweetleaf
							{ "o", 279293 },	-- Sweetleaf Bush
						},
					}),
				},
			}),
			q(53781, {	-- Eyir
				sourceQuests = { 54145 },	-- The Loa of Death
				provider = { "n", 122688 },	-- Bwonsamdi
				coord = { 39.5, 24.6, NAZMIR },
				races = HORDE_ONLY,
				lvl = 120,
			}),
			q(53780, {	-- Jailor of the Damned
				sourceQuests = { 54145 },	-- The Loa of Death
				provider = { "n", 122688 },	-- Bwonsamdi
				coord = { 39.5, 24.6, NAZMIR },
				races = HORDE_ONLY,
				lvl = 120,
				groups = {
					objective(1, {	-- 0/1 Bwonsamdi's Death Gate to Icecrown used
						provider = { "o", 311151 },	-- Bwondsamdi's Death Gate to Icecrown
						coord = { 39.6, 24.8, NAZMIR },
					}),
					objective(2, {	-- 0/1 Speak with Talanji in Icecrown
						provider = { "n", 146984 },	-- Princess Talanji
					}),
					objective(3, {	-- 0/1 Scourge Transporter used
						provider = { "o", 315955 },	-- Scourge Transporter
					}),
					objective(4, {	-- 0/1 Lich King confronted
						provider = { "n", 146986 },	-- The Lich King
					}),
					objective(5, {	-- 0/1 Escape the Frozen Throne
						provider = { "o", 311159 },	-- Bwondsamdi's Death Gate
					}),
				},
			}),
			q(53782, {	-- Mysteries of Death
				sourceQuests = {
					54147,	-- Confront The Val'kyr
					53780,	-- Jailor of the Damned
				},
				provider = { "n", 122688 },	-- Bwonsamdi
				coord = { 39.5, 24.6, NAZMIR },
				races = HORDE_ONLY,
				lvl = 120,
			}),
			q(48823, {	-- Projection Destruction
				sourceQuests = { 48854 },	-- Offer of Power
				provider = { "n", 127215 },	-- Shadow Hunter Da'jul
				coord = { 31.0, 52.0, NAZMIR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Da'jul's Fire Mojo
						provider = { "i", 152727 },	-- Da'jul's Fire Mojo
					}),
					objective(2, {	-- 0/3 Skeletal Mound destroyed
						providers = {
							{ "n", 127347 },	-- Skeletal Mound 02
							{ "n", 127357 },	-- Skeletal Mound
							{ "n", 127346 },	-- Skeletal Mound 01
							{ "n", 127348 },	-- Skeletal Mound 03
						},
					}),
				},
			}),
			q(54145, {	-- The Loa of Death
				sourceQuests = { 53779 },	-- The Lies of a Loa
				provider = { "n", 146824 },	-- Princess Talanji
				coord = { 39.5, 27.0, NAZMIR },
				races = HORDE_ONLY,
				lvl = 120,
			}),
			n(BONUS_OBJECTIVES, {
				-- #if AFTER MID
				description = [[~L.HOUSING_ENDEAVORS_E_G_THE_TORTOLLAN_ENDEAVOR_CAN_DESCRIPTION]],
				-- #endif
				groups = sharedData({
					lockCriteria = { 1, "lvl", 50 },
					races = HORDE_ONLY,
				},{
					-- TODO: probably can't do after a certain level?
					q(48934, {	-- Mark of the Damned
						sourceQuests = {
							47247,	-- That Which Haunts the Dead
							47491,	-- Remnants of the Damned
						},
						groups = {
							objective(1, {	-- 0/100% Corrupted Spirits disrupted
								providers = {
									{ "n", 123039 },	-- Corrupted Spirit
									{ "n", 126661 },	-- Oathbound Guardian
									{ "n", 127737 },	-- Acolyte of Tizeja
									{ "n", 126650 },	-- Corrupted Acolyte
									{ "n", 127719 },	-- Ancient Warrior Spirit
									{ "n", 122754 },	-- Gee'dae the Cursed
									{ "n", 127711 },	-- Seeping Corruption
									{ "n", 127738 },	-- Seeping Corruption
								},
							}),
						},
					}),
					q(47996, {	-- Mawfiend Extermination
						sourceQuests = {
							47924,	-- Profanity Filter
						},
						groups = {
							objective(1, {	-- 0/100% Mawfiend threat elimated
								providers = {
									{ "n", 126014 },	-- Young Mawfiend
									{ "n", 125992 },	-- Stalking Mawfiend
									{ "n", 126055 },	-- Tamed Mawfiend
									{ "n", 126017 },	-- Mawfiend Food
								},
								coords = {
									{ 53.6, 32.4, NAZMIR },
									{ 52.6, 33.6, NAZMIR },
								},
							}),
						},
					}),
					q(48093, {	-- Nagating the Threat
						description = THIS_BONUS_OBJECTIVE_POPS_UP_AFTER_ACCEPTING_A_DESCRIPTION,
						groups = {
							objective(1, {	-- 0/100% Disrupt Naga Encampment
								providers = {
									{ "n", 125393 },	-- Vilescale Guardian
									{ "n", 125392 },	-- Vilescale Mana Taster
									{ "o", 272754 },	-- Frog Container
									{ "n", 125978 },	-- Frogseeker Slave
									{ "n", 125437 },	-- Vilescale Monstrosity
								},
							}),
						},
					}),
					q(48588, {	-- Purge the Infection
						sourceQuests = {
							48584,	-- The Blood of My Enemies
							48590,	-- My Head and Shoulders
						},
						groups = {
							objective(1, {	-- 0/100% Infected saurolisks and eggs destroyed
								providers = {
									{ "n", 131855 },	-- Infected Saurolisk Egg
									{ "n", 127132 },	-- Infected Saurolisk
								},
								coord = { 31.0, 74.4, NAZMIR },
							}),
						},
					}),
					q(50080, {	-- Raiding the Raiders
						description = THIS_BONUS_OBJECTIVE_POPS_UP_AFTER_ACCEPTING_A_C89EC_DESCRIPTION,
						sourceQuests = { 50083 },	-- The Crawg Ma'da
						groups = {
							objective(1, {	-- 0/100% Assault Koramar
								providers = {
									{ "n", 133181 },	-- Nazmani Ritualist
									{ "n", 133347 },	-- Nazmani Ravager
									{ "n", 135074 },	-- Nazmani Drudge IGC
									{ "n", 133279 },	-- Nazmani Drudge
									{ "n", 135020 },	-- Nazmani Ritualist IGC
									{ "n", 133122 },	-- Nazmani Warrior
									{ "n", 133358 },	-- Sanguine Disciple
									{ "n", 133357 },	-- Tamed Bloodswarmer
									{ "n", 133304 },	-- Zandalari Captive
								},
							}),
							i(157029),	-- Bag of Zandalari Supplies (QI!)
						},
					}),
					q(48852, {	-- Stopping Zardrax
						sourceQuests = { 48854 },	-- Offer of Power
						groups = {
							objective(1, {	-- 0/100% Weaken Zardrax's Followers
								providers = {
									{ "n", 127224 },	-- Empowered Worshipper
									{ "n", 127247 },	-- Returned Predator
									{ "n", 127246 },	-- Empowered Totem
								},
								coords = {
									{ 30.6, 54.8, NAZMIR },
									{ 32.4, 57.0, NAZMIR },
								},
							}),
						},
					}),
					q(47756, {	-- The Libation's Liberation
						sourceQuests = {
							47631,	-- Rendezvous with the Libation
						},
						groups = {
							objective(1, {	-- 0/100% Vilescale Naga defeated
								providers = {
									{ "n", 123539 },	-- Injured Sailor
									{ "n", 123450 },	-- Vilescale Fathom-Hunter
									{ "n", 123453 },	-- Vilescale Sorceress
									{ "n", 123832 },	-- Vilescale Slaver
								},
								coords = {
									{ 79.6, 31.6, NAZMIR },
									{ 77.6, 36.0, NAZMIR },
									{ 76.6, 36.4, NAZMIR },
								},
							}),
						},
					}),
					q(51689, {	-- Tortollan Rescue
						sourceQuests = {
							49125,	-- Negative Blood
						},
						groups = {
							objective(1, {	-- 0/100% Thwart blood troll plans
								providers = {
									{ "n", 127910 },	-- Crawg Rider
									{ "n", 128005 },	-- Blood Crawg
									{ "n", 128371 },	-- Loa-Gutter Impaler
									{ "n", 127915 },	-- Loa-Gutter Scavenger
									{ "n", 128267 },	-- Crawg Rider
									{ "n", 128001 },	-- Tortollan Captive
								},
							}),
						},
					}),
					q(49406, {	-- Zalamar Slaughter
						sourceQuests = {
							49078,	-- Poisoning the Brood
							48800,	-- Mark of the Bat
						},
						groups = {
							objective(1, {	-- 0/100% Zalamar Disrupted
								providers = {
									{ "n", 126807 },	-- Obedient Drudge
									{ "n", 126931 },	-- Warspawn Rider
									{ "n", 127142 },	-- Zalamar Warrior
									{ "n", 126846 },	-- Warspawn Rider
									{ "n", 127060 },	-- Blood Crawg
									{ "n", 127145 },	-- Zalamar Bloodsinger
									{ "n", 127176 },	-- Crawg Spawnling
									{ "o", 276269 },	-- Blood Troll Cage
									{ "o", 276506 },	-- Mojo Brewing Cauldron
									{ "n", 129335 },	-- Zandalari Sacrifice
								},
							}),
						},
					}),
				}),
			}),
		}),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.BFA, {
	m(ZANDALAR, {
		m(NAZMIR, {
			n(QUESTS, {
				q(49179),	-- triggered after speaking to Witch Doctor Kejabu after killing Hir'eek, on quest "Upward and "Onward"
				q(47531),	-- triggered when turning in "Krag'wa the Terrible"
				q(47703),	-- triggered while on #47631, "Rendezvous with the Libation"
				q(50465),	-- triggered with #49950, "Blood Purification"
				q(52294),	-- triggers with Krag'wa after accepting "The Last Witch Doctor of Krag'wa"
				q(47698),	-- Nazmir - Ticker is summoned
				q(49294),	-- Nazmir - triggers when Hanzabu talks about the Zo'bal shrine
				q(48779),	-- Nazmir - triggers after activating all the spirits in Zo'bal during "Spiritual Restoration"
				q(48781),	-- Nazmir - Hir'eek is summoned in Zalamar
				q(49367, {	-- Nazmir dialogue around the Necropolis: "What is happening?  I was sick in my bed... and now... where am I?"
					isWorldQuest = true,	-- without this field, this quest inexplicably shows up in /attwq for some characters
				}),
				q(49368, {	-- Nazmir dialogue around the Necropolis: "De voice... he is calling to us... we must obey!"
					isWorldQuest = true,	-- for some reason, this shows up in /attwq for characters who haven't done it. haunted!
				}),
				q(49369, {	-- Nazmir dialogue around the Necropolis: "Do you hear it?  It's Bwonsamdi's call!  Eternity is near!"
					isWorldQuest = true,	-- unsure if this erroneously shows up in /attwq like the others; if so, it needs to be marked as a WQ
				}),
				q(49695, {	-- immediately after channeling on the drum finishes during "A Tribute For Death"
					isWorldQuest = true,	-- haunted HQT that shows in /attwq
				}),
				-- q(54773),	-- Warmode version of March on the Marsh
			}),
		}),
	}),
}));
