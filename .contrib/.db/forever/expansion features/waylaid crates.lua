-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local USE_A_FORGED_DELIVERY_RECEIPT_FROM_AN_UNCERTIFIED_DESCRIPTION = createLocalizationString({
	readable = "Use a Forged Delivery Receipt from an Uncertified Scribe on an empty Waylaid Crate to m...",
	constant = "USE_A_FORGED_DELIVERY_RECEIPT_FROM_AN_UNCERTIFIED_DESCRIPTION",
	export = true,
	text = {
		en = "Use a Forged Delivery Receipt from an Uncertified Scribe on an empty Waylaid Crate to make a Notarized Shipping Container, then return it to your faction's trade representatives.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "对空的被劫货箱使用从无证抄写员处获得的伪造送货收据，制作一个公证货运箱，然后把它交给你的阵营贸易代表。",
		-- TODO: tw = "",
	},
});
local THE_SHIPPING_LABEL_APPEARS_IN_YOUR_INVENTORY_ONCE_DESCRIPTION = createLocalizationString({
	readable = "The shipping label appears in your inventory once you seal a waylaid crate for the firs...",
	constant = "THE_SHIPPING_LABEL_APPEARS_IN_YOUR_INVENTORY_ONCE_DESCRIPTION",
	export = true,
	text = {
		en = "The shipping label appears in your inventory once you seal a waylaid crate for the first time.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "首次封好一个被劫货箱后，货运标签会出现在你的背包中。",
		-- TODO: tw = "",
	},
});
local FULFILL_CRAFTSMANS_WRITS_WRITS_FULFILLED_AFTER_THE_DEC_DESCRIPTION = createLocalizationString({
	readable = "Fulfill 3 Craftsman's Writs. Writs fulfilled after the Dec 8, 2026 hotfix count even be...",
	constant = "FULFILL_CRAFTSMANS_WRITS_WRITS_FULFILLED_AFTER_THE_DEC_DESCRIPTION",
	export = true,
	text = {
		en = "Fulfill 3 Craftsman's Writs. Writs fulfilled after the Dec 8, 2026 hotfix count even before you're on this quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "完成 3 份工匠令状。在 2026 年 12 月 8 日热修复后完成的令状，即使当时你尚未接到此任务也会计入。",
		-- TODO: tw = "",
	},
});
local TURN_IN_MORE_STOCKED_WAYLAID_CRATES_DESCRIPTION = createLocalizationString({
	readable = "Turn in 3 more stocked Waylaid Crates.",
	constant = "TURN_IN_MORE_STOCKED_WAYLAID_CRATES_DESCRIPTION",
	export = true,
	text = {
		en = "Turn in 3 more stocked Waylaid Crates.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "再上交 3 个装有货物的被劫货箱。",
		-- TODO: tw = "",
	},
});

local WAYLAID_CRATES_HEADER = createHeader({
	readable = "Waylaid Crates",
	icon = 132765,
	text = {
		en = "Waylaid Crates",
		-- TODO: de = "",
		es = "Cajones saqueados",
		mx = "Cajones arrebatados",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "遭劫的板条箱",
		tw = "遭攔截的木箱",
	},
	description = {
		en = "Waylaid Crates drop from creatures of level 10 and above all over Azeroth. Read the label to identify the shipment, then fill it with any one of the listed bundles to make a Sealed Crate, and deliver it to your faction's trade representative for Merchant's Favor.",
		-- TODO: de = "",
		es = "Los Cajones saqueados se obtienen de criaturas de nivel 10 o superior por todo Azeroth. Lee la etiqueta para identificar el envío, llénalo con uno de los lotes indicados para crear un Cajón sellado y entrégalo al representante comercial de tu facción para obtener el Favor de mercader.",
		mx = "Los Cajones arrebatados se obtienen de criaturas de nivel 10 o superior por todo Azeroth. Lee la etiqueta para identificar el envío, llénalo con uno de los lotes indicados para crear un Cajón sellado y entrégalo al representante comercial de tu facción para obtener el Favor del mercader.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "遭劫的板条箱会从艾泽拉斯各地 10 级及以上的生物身上掉落。阅读标签以确认货物种类，再放入清单内任意一组物资，制成密封的板条箱，再将其交付给你阵营的贸易代表，以换取商人青睐。",
		tw = "艾澤拉斯各地 10 級以上的生物都有機會掉落遭攔截的木箱。閱讀標籤確認貨物內容，從清單中任選一組物資，按所需數量裝入木箱，再把箱子封好。將密封的木箱交給所屬陣營的貿易代表，即可獲得商人貢獻點。",
	},
});
root(ROOTS.ExpansionFeatures, {
	n(TRADE_LOGISTICS, {
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			n(WAYLAID_CRATES_HEADER, {
				n(QUESTS, {
					q(91899, {	-- A Sealed Crate
						qs = 248765,	-- Sealed Apprentice Crate (QS!)
						aqd = {
							qg = 256390,	-- Marcy Baker <Inventory Intake>
							coord = { 9.75, 71.02, MAP.REDRIDGE_MOUNTAINS },
						},
						hqd = {
							qg = 256386,	-- Dokimi <Inventory Intake>
							coord = { 50.15, 29.35, MAP.THE_BARRENS },
						},
						repeatable = true,
						groups = {
							currency(3402),	-- Merchant's Favor x5
						},
					}),
					q(91900, {	-- A Sealed Crate
						qs = 248766,	-- Sealed Journeyman Crate (QS!)
						aqd = {
							qg = 256390,	-- Marcy Baker <Inventory Intake>
							coord = { 9.75, 71.02, MAP.REDRIDGE_MOUNTAINS },
						},
						hqd = {
							qg = 256386,	-- Dokimi <Inventory Intake>
							coord = { 50.15, 29.35, MAP.THE_BARRENS },
						},
						repeatable = true,
						groups = {
							currency(3402),	-- Merchant's Favor x10
						},
					}),
					q(91901, {	-- A Sealed Crate
						qs = 248767,	-- Sealed Expert Crate (QS!)
						aqd = {
							qg = 256390,	-- Marcy Baker <Inventory Intake>
							coord = { 9.75, 71.02, MAP.REDRIDGE_MOUNTAINS },
						},
						hqd = {
							qg = 256386,	-- Dokimi <Inventory Intake>
							coord = { 50.15, 29.35, MAP.THE_BARRENS },
						},
						repeatable = true,
						groups = {
							currency(3402),	-- Merchant's Favor x15
						},
					}),
					q(91902, {	-- A Sealed Crate
						qs = 248768,	-- Sealed Artisan Crate (QS!)
						aqd = {
							qg = 256390,	-- Marcy Baker <Inventory Intake>
							coord = { 9.75, 71.02, MAP.REDRIDGE_MOUNTAINS },
						},
						hqd = {
							qg = 256386,	-- Dokimi <Inventory Intake>
							coord = { 50.15, 29.35, MAP.THE_BARRENS },
						},
						repeatable = true,
						groups = {
							currency(3402),	-- Merchant's Favor x20
						},
					}),
					q(91904, {	-- A Sealed Crate
						qs = 248770,	-- Sealed Apprentice Crate (QS!)
						aqd = {
							qg = 256390,	-- Marcy Baker <Inventory Intake>
							coord = { 9.75, 71.02, MAP.REDRIDGE_MOUNTAINS },
						},
						hqd = {
							qg = 256386,	-- Dokimi <Inventory Intake>
							coord = { 50.15, 29.35, MAP.THE_BARRENS },
						},
						repeatable = true,
						groups = {
							currency(3402),	-- Merchant's Favor x10
						},
					}),
					q(91905, {	-- A Sealed Crate
						qs = 248771,	-- Sealed Journeyman Crate (QS!)
						aqd = {
							qg = 256390,	-- Marcy Baker <Inventory Intake>
							coord = { 9.75, 71.02, MAP.REDRIDGE_MOUNTAINS },
						},
						hqd = {
							qg = 256386,	-- Dokimi <Inventory Intake>
							coord = { 50.15, 29.35, MAP.THE_BARRENS },
						},
						repeatable = true,
						groups = {
							currency(3402),	-- Merchant's Favor x20
						},
					}),
					q(91906, {	-- A Sealed Crate
						qs = 248772,	-- Sealed Expert Crate (QS!)
						aqd = {
							qg = 256390,	-- Marcy Baker <Inventory Intake>
							coord = { 9.75, 71.02, MAP.REDRIDGE_MOUNTAINS },
						},
						hqd = {
							qg = 256386,	-- Dokimi <Inventory Intake>
							coord = { 50.15, 29.35, MAP.THE_BARRENS },
						},
						repeatable = true,
						groups = {
							currency(3402),	-- Merchant's Favor x30
						},
					}),
					q(91907, {	-- A Sealed Crate
						qs = 248773,	-- Sealed Artisan Crate (QS!)
						aqd = {
							qg = 256390,	-- Marcy Baker <Inventory Intake>
							coord = { 9.75, 71.02, MAP.REDRIDGE_MOUNTAINS },
						},
						hqd = {
							qg = 256386,	-- Dokimi <Inventory Intake>
							coord = { 50.15, 29.35, MAP.THE_BARRENS },
						},
						repeatable = true,
						groups = {
							currency(3402),	-- Merchant's Favor x40
						},
					}),
					q(93862, {	-- Crate Return
						description = USE_A_FORGED_DELIVERY_RECEIPT_FROM_AN_UNCERTIFIED_DESCRIPTION,
						aqd = {
							qg = 256390,	-- Marcy Baker <Inventory Intake>
							coord = { 9.75, 71.02, MAP.REDRIDGE_MOUNTAINS },
							maxReputation = { AZEROTH_COMMERCE_AUTHORITY, EXALTED },
						},
						hqd = {
							qg = 256386,	-- Dokimi <Inventory Intake>
							coord = { 50.15, 29.35, MAP.THE_BARRENS },
							maxReputation = { DUROTAR_SUPPLY_AND_LOGISTICS, EXALTED },
						},
						repeatable = true,
						groups = {
							objective(1, {	-- Notarized Shipping Container
								provider = { "i", 262917 },	-- Notarized Shipping Container
							}),
						},
					}),
					q(98247, {	-- Shipping Label (A)
						description = THE_SHIPPING_LABEL_APPEARS_IN_YOUR_INVENTORY_ONCE_DESCRIPTION,
						qs = 280179,	-- Shipping Label (QS!)
						qg = 256390,	-- Marcy Baker <Inventory Intake>
						coord = { 9.6, 71.0, MAP.REDRIDGE_MOUNTAINS },
						races = ALLIANCE_ONLY,
						lvl = 10,
						groups = {
							currency(3402),	-- Merchant's Favor x50
						},
					}),
					q(98248, {	-- Shipping Label (H)
						description = THE_SHIPPING_LABEL_APPEARS_IN_YOUR_INVENTORY_ONCE_DESCRIPTION,
						qs = 280180,	-- Shipping Label (QS!)
						qg = 256386,	-- Dokimi <Inventory Intake>
						coord = { 50.0, 29.2, MAP.THE_BARRENS },
						races = HORDE_ONLY,
						lvl = 10,
						groups = {
							currency(3402),	-- Merchant's Favor x50
						},
					}),
					q(100362, {	-- Special Deliveries (A)
						description = FULFILL_CRAFTSMANS_WRITS_WRITS_FULFILLED_AFTER_THE_DEC_DESCRIPTION,
						sourceQuest = 100360,	-- You're Hired! (A)
						qg = 256390,	-- Marcy Baker <Inventory Intake>
						coord = { 9.6, 71.0, MAP.REDRIDGE_MOUNTAINS },
						races = ALLIANCE_ONLY,
						groups = {
							currency(3402),	-- Merchant's Favor x30
							i(262888),	-- Sealed Journeyman's Writ
							i(262889),	-- Sealed Expert's Writ
							i(262890),	-- Sealed Artisan's Writ
						},
					}),
					q(100363, {	-- Special Deliveries (H)
						description = FULFILL_CRAFTSMANS_WRITS_WRITS_FULFILLED_AFTER_THE_DEC_DESCRIPTION,
						sourceQuest = 100361,	-- You're Hired! (H)
						qg = 256386,	-- Dokimi <Inventory Intake>
						coord = { 50.0, 29.2, MAP.THE_BARRENS },
						races = HORDE_ONLY,
						groups = {
							currency(3402),	-- Merchant's Favor x30
							i(262888),	-- Sealed Journeyman's Writ
							i(262889),	-- Sealed Expert's Writ
							i(262890),	-- Sealed Artisan's Writ
						},
					}),
					q(100360, {	-- You're Hired! (A)
						description = TURN_IN_MORE_STOCKED_WAYLAID_CRATES_DESCRIPTION,
						sourceQuest = 98247,	-- Shipping Label (A)
						qg = 256390,	-- Marcy Baker <Inventory Intake>
						coord = { 9.6, 71.0, MAP.REDRIDGE_MOUNTAINS },
						races = ALLIANCE_ONLY,
						groups = {
							currency(3402),	-- Merchant's Favor x25
							i(262888),	-- Sealed Journeyman's Writ
						},
					}),
					q(100361, {	-- You're Hired! (H)
						description = TURN_IN_MORE_STOCKED_WAYLAID_CRATES_DESCRIPTION,
						sourceQuest = 98248,	-- Shipping Label (H)
						qg = 256386,	-- Dokimi <Inventory Intake>
						coord = { 50.0, 29.2, MAP.THE_BARRENS },
						races = HORDE_ONLY,
						groups = {
							currency(3402),	-- Merchant's Favor x25
							i(262888),	-- Sealed Journeyman's Writ
						},
					}),
				}),
				i(248549),	-- Waylaid Crate
				n(GATHERING_HEADER, {
					-- Apprentice
					i(248685, {	-- Waylaid Crate: Apprentice Curiosities
						i(248765),	-- Sealed Apprentice Crate
					}),
					i(248682, {	-- Waylaid Crate: Apprentice Herbs
						i(248765),	-- Sealed Apprentice Crate
					}),
					i(248683, {	-- Waylaid Crate: Apprentice Ore
						i(248765),	-- Sealed Apprentice Crate
					}),
					i(248684, {	-- Waylaid Crate: Apprentice Textiles
						i(248765),	-- Sealed Apprentice Crate
					}),
					-- Journeyman
					i(248689, {	-- Waylaid Crate: Journeyman Curiosities
						i(248766),	-- Sealed Journeyman Crate
					}),
					i(248686, {	-- Waylaid Crate: Journeyman Herbs
						i(248766),	-- Sealed Journeyman Crate
					}),
					i(248687, {	-- Waylaid Crate: Journeyman Ore
						i(248766),	-- Sealed Journeyman Crate
					}),
					i(248688, {	-- Waylaid Crate: Journeyman Textiles
						i(248766),	-- Sealed Journeyman Crate
					}),
					-- Expert
					i(248690, {	-- Waylaid Crate: Earthly Expert Herbs
						i(248767),	-- Sealed Expert Crate
					}),
					i(248694, {	-- Waylaid Crate: Expert Curiosities
						i(248767),	-- Sealed Expert Crate
					}),
					i(248692, {	-- Waylaid Crate: Expert Ore
						i(248767),	-- Sealed Expert Crate
					}),
					i(248693, {	-- Waylaid Crate: Expert Textiles
						i(248767),	-- Sealed Expert Crate
					}),
					i(248691, {	-- Waylaid Crate: Flowering Expert Herbs
						i(248767),	-- Sealed Expert Crate
					}),
					-- Artisan
					i(248699, {	-- Waylaid Crate: Artisan Curiosities
						i(248768),	-- Sealed Artisan Crate
					}),
					i(248697, {	-- Waylaid Crate: Artisan Ore
						i(248768),	-- Sealed Artisan Crate
					}),
					i(248698, {	-- Waylaid Crate: Artisan Textiles
						i(248768),	-- Sealed Artisan Crate
					}),
					i(248695, {	-- Waylaid Crate: Earthly Artisan Herbs
						i(248768),	-- Sealed Artisan Crate
					}),
					i(248696, {	-- Waylaid Crate: Flowering Artisan Herbs
						i(248768),	-- Sealed Artisan Crate
					}),
				}),
				n(createHeader({	-- Crafted
					readable = "Crafted",
					icon = 131034,
					text = {
						en = "Crafted",
						-- TODO: de = "",
						es = "Fabricado",
						mx = "Fabricado",
						-- TODO: fr = "",
						-- TODO: it = "",
						-- TODO: ko = "",
						-- TODO: pt = "",
						-- TODO: ru = "",
						cn = "制造",
						tw = "製作",
					},
				}), {
					-- Apprentice
					i(248702, {	-- Waylaid Crate: Apprentice Fabrics
						i(248770),	-- Sealed Apprentice Crate
					}),
					i(248703, {	-- Waylaid Crate: Apprentice Ingots
						i(248770),	-- Sealed Apprentice Crate
					}),
					i(248704, {	-- Waylaid Crate: Apprentice Parts
						i(248770),	-- Sealed Apprentice Crate
					}),
					-- Journeyman
					i(248705, {	-- Waylaid Crate: Journeyman Fabrics
						i(248771),	-- Sealed Journeyman Crate
					}),
					i(248706, {	-- Waylaid Crate: Journeyman Ingots
						i(248771),	-- Sealed Journeyman Crate
					}),
					i(248707, {	-- Waylaid Crate: Journeyman Parts
						i(248771),	-- Sealed Journeyman Crate
					}),
					-- Expert
					i(248708, {	-- Waylaid Crate: Expert Fabrics
						i(248772),	-- Sealed Expert Crate
					}),
					i(248709, {	-- Waylaid Crate: Expert Ingots
						i(248772),	-- Sealed Expert Crate
					}),
					i(248710, {	-- Waylaid Crate: Expert Parts
						i(248772),	-- Sealed Expert Crate
					}),
					-- Artisan
					i(248711, {	-- Waylaid Crate: Artisan Fabrics
						i(248773),	-- Sealed Artisan Crate
					}),
					i(248712, {	-- Waylaid Crate: Artisan Ingots
						i(248773),	-- Sealed Artisan Crate
					}),
					i(248713, {	-- Waylaid Crate: Artisan Parts
						i(248773),	-- Sealed Artisan Crate
					}),
				}),
				-- TODO: The rare Sealed crates (248775-248779) and the Sealed Elite Crates (248769, 248774) have no known source or quest yet.
			}),
		},
	}),
});
