-- Upgrade Module
local _, app = ...;

-- Concepts:
-- Encapsulates the functionality for handling and checking Upgrade information

-- Global locals
local floor, 	 type,tonumber,ipairs,pairs,rawget
	= math.floor,type,tonumber,ipairs,pairs,rawget

-- App locals
local IsRetrieving = app.Modules.RetrievingData.IsRetrieving

-- Upgrade API Implementation
-- Access via AllTheThings.Modules.Upgrade
local api = {};
app.Modules.Upgrade = api;

-- Module locals
local CreateItem, DGU, TransmogLastRefresh, GetGroupItemIDWithModID, GetSourceID, CreateItemSource, CleanLink
local Runner = app.CreateRunner("upgrade");
Runner.SetPerFrameDefault(1)

app.AddEventHandler("OnLoad", function()
	CreateItem = app.CreateItem;
	DGU = app.DirectGroupUpdate
	GetGroupItemIDWithModID = app.GetGroupItemIDWithModID
	GetSourceID = app.GetSourceID
	CreateItemSource = app.CreateItemSource
	CleanLink = app.Modules.Item.CleanLink
	if not CleanLink then
		error("Upgrade Module requires Modules.Item.CleanLink definition!")
	end
end)

-- Static mapping of BonusID -> Next Unlock BonusID for a corresponding Item. Unlock will most-likely always be an Appearance
-- Thanks @Addon:ItemUpgradeTip for this compiled list of BonusIDs! Wish Blizzard did this for us by default...
-- https://github.com/filliph/ItemUpgradeTip/blob/master/upgradeHandlers/Flightstones.lua
local BonusIDNextUnlock = {

	-- 10.0.7
	-- Primalist 1/3 (Vendor)
	[9340] = 9344,
	-- Primalist 1/3
	[9342] = 9344,
	-- Primalist 2/3
	[9343] = 9344,
	-- Primalist 3/3
	[9344] = 0,

	-- 10.1
	-- Prior to 10.2 these existed, then Blizzard decided to hate us for no reason
	--[[
	-- Explorer 1/8
	[9294] = 9298,
	-- Explorer 2/8
	[9295] = 9298,
	-- Explorer 3/8
	[9296] = 9298,
	-- Explorer 4/8
	[9297] = 9298,
	-- Explorer 5/8
	[9298] = 0,
	-- Explorer 6/8
	[9299] = 0,
	-- Explorer 7/8
	[9300] = 0,
	-- Explorer 8/8
	[9301] = 0,
	-- Adventurer 1/8
	[9302] = 9306,
	-- Adventurer 2/8
	[9303] = 9306,
	-- Adventurer 3/8
	[9304] = 9306,
	-- Adventurer 4/8
	[9305] = 9306,
	-- Adventurer 5/8
	[9306] = 0,
	-- Adventurer 6/8
	[9307] = 0,
	-- Adventurer 7/8
	[9308] = 0,
	-- Adventurer 8/8
	[9309] = 0,
	-- Veteran 1/8
	[9313] = 9317,
	-- Veteran 2/8
	[9314] = 9317,
	-- Veteran 3/8
	[9315] = 9317,
	-- Veteran 4/8
	[9316] = 9317,
	-- Veteran 5/8
	[9317] = 0,
	-- Veteran 6/8
	[9318] = 0,
	-- Veteran 7/8
	[9319] = 0,
	-- Veteran 8/8
	[9320] = 0,
	-- Champion 1/8
	[9321] = 9325,
	-- Champion 2/8
	[9322] = 9325,
	-- Champion 3/8
	[9323] = 9325,
	-- Champion 4/8
	[9324] = 9325,
	-- Champion 5/8
	[9325] = 0,
	-- Champion 6/8
	[9327] = 0,
	-- Champion 7/8
	[9328] = 0,
	-- Champion 8/8
	[9329] = 0,
	-- Hero 1/5
	[9330] = 9334,
	-- Hero 2/5
	[9331] = 9334,
	-- Hero 3/5
	[9332] = 9334,
	-- Hero 4/5
	[9333] = 9334,
	-- Hero 5/5
	[9334] = 0,
	-- Myth 1/3
	[9380] = 0,
	-- Myth 2/3
	[9381] = 0,
	-- Myth 3/3
	[9382] = 0,
	--]]

	-- 10.2

	-- Explorer
	-- These convert to S2 LFR tier which does not upgrade
	-- [9544] = 9548,
	-- [9545] = 9548,
	-- [9546] = 9548,
	-- [9547] = 9548,
	-- [9548] = 0,
	-- [9549] = 0,
	-- [9550] = 0,
	-- [9551] = 0,

	-- Adventurer
	-- These convert to S2 LFR tier which does not upgrade
	-- [9536] = 9540,
	-- [9537] = 9540,
	-- [9538] = 9540,
	-- [9539] = 9540,
	-- [9540] = 0,
	-- [9541] = 0,
	-- [9542] = 0,
	-- [9543] = 0,

	-- Veteran
	-- [9552] = 9556,
	-- [9553] = 9556,
	-- [9554] = 9556,
	-- [9555] = 9556,
	-- [9556] = 0,
	-- [9557] = 0,
	-- [9558] = 0,
	-- [9559] = 0,

	-- Champion
	-- [9560] = 9564,
	-- [9561] = 9564,
	-- [9562] = 9564,
	-- [9563] = 9564,
	-- [9564] = 0,
	-- [9565] = 0,
	-- [9566] = 0,
	-- [9567] = 0,

	-- Hero
	-- [9568] = 9572,
	-- [9569] = 9572,
	-- [9570] = 9572,
	-- [9571] = 9572,
	-- [9572] = 0,
	-- [9581] = 0,

	-- Myth
	-- [9573] = 0,
	-- [9574] = 0,
	-- [9575] = 0,
	-- [9576] = 0,

	-- 10.2.6 (ref - raidbots bonuses.json)

	-- Explorer
	-- in case this will be needed but probably not
	-- [10321] = 10325,
	-- [10322] = 10325,
	-- [10323] = 10325,
	-- [10324] = 10325,
	-- [10325] = 0,
	-- [10326] = 0,
	-- [10327] = 0,
	-- [10328] = 0,

	-- Adventurer
	-- in case this will be needed but probably not
	-- [10305] = 10309,
	-- [10306] = 10309,
	-- [10307] = 10309,
	-- [10308] = 10309,
	-- [10309] = 0,
	-- [10310] = 0,
	-- [10311] = 0,
	-- [10312] = 0,

	-- Veteran
	-- [10341] = 10345,
	-- [10342] = 10345,
	-- [10343] = 10345,
	-- [10344] = 10345,
	-- [10345] = 0,
	-- [10346] = 0,
	-- [10347] = 0,
	-- [10348] = 0,

	-- Champion
	-- [10313] = 10317,
	-- [10314] = 10317,
	-- [10315] = 10317,
	-- [10316] = 10317,
	-- [10317] = 0,
	-- [10318] = 0,
	-- [10319] = 0,
	-- [10320] = 0,

	-- Hero
	-- [10329] = 10333,
	-- [10330] = 10333,
	-- [10331] = 10333,
	-- [10332] = 10333,
	-- [10333] = 0,
	-- [10334] = 0,

	-- Myth
	-- [10335] = 0,
	-- [10336] = 0,
	-- [10337] = 0,
	-- [10338] = 0,

	-- Awakened 12
	-- [10407] = 10411,
	-- [10408] = 10411,
	-- [10409] = 10411,
	-- [10410] = 10411,
	-- [10411] = 10415,
	-- [10412] = 10415,
	-- [10413] = 10415,
	-- [10414] = 10415,

	-- Awakened 14
	-- [10490] = 10494,
	-- [10491] = 10494,
	-- [10492] = 10494,
	-- [10493] = 10494,
	-- [10494] = 10498,
	-- [10495] = 10498,
	-- [10496] = 10498,
	-- [10497] = 10498,

	-- 11.0
	-- Adventurer
	-- [10297] = 0,
	-- [10296] = 0,
	-- [10295] = 0,
	-- [10294] = 0,
	-- [10293] = 0,
	-- [10292] = 0,
	-- [10291] = 0,
	-- [10290] = 0,

	-- Veteran
	-- [10281] = 10277,
	-- [10280] = 10277,
	-- [10279] = 10277,
	-- [10278] = 10277,
	-- [10277] = 0,
	-- [10276] = 0,
	-- [10275] = 0,
	-- [10274] = 0,

	-- Champion
	-- [10273] = 10269,
	-- [10272] = 10269,
	-- [10271] = 10269,
	-- [10270] = 10269,
	-- [10269] = 0,
	-- [10268] = 0,
	-- [10267] = 0,
	-- [10266] = 0,

	-- Hero
	-- [10265] = 10261,
	-- [10264] = 10261,
	-- [10263] = 10261,
	-- [10262] = 10261,
	-- [10261] = 0,
	-- [10256] = 0,

	-- Myth
	-- [10260] = 0,
	-- [10259] = 0,
	-- [10258] = 0,
	-- [10257] = 0,
	-- [10298] = 0,
	-- [10299] = 0,

	-- 11.1
	-- Veteran [https://wago.tools/db2/ItemBonus?build=11.1.0.59538&filter%5BValue_0%5D=439&filter%5BType%5D=34&page=1&sort%5BParentItemBonusListID%5D=asc]
	-- [11969] = 11973,
	-- [11970] = 11973,
	-- [11971] = 11973,
	-- [11972] = 11973,
	-- [11973] = 0,
	-- [11974] = 0,
	-- [11975] = 0,
	-- [11976] = 0,

	-- Champion [https://wago.tools/db2/ItemBonus?build=11.1.0.59538&filter%5BValue_0%5D=440&filter%5BType%5D=34&page=1&sort%5BParentItemBonusListID%5D=asc]
	-- [11977] = 11982,
	-- [11978] = 11982,
	-- [11979] = 11982,
	-- [11980] = 11982,
	-- [11981] = 0,	-- should be this bonusID, but it's currently assigned to the wrong ItemBonusListGroupID
	-- [11982] = 0,
	-- [11983] = 0,
	-- [11984] = 0,

	-- Hero [https://wago.tools/db2/ItemBonus?build=11.1.0.59538&filter%5BType%5D=34&filter%5BValue_0%5D=441&page=1&sort%5BParentItemBonusListID%5D=asc]
	-- [11985] = 11989,
	-- [11986] = 11989,
	-- [11987] = 11989,
	-- [11988] = 11989,
	-- [11989] = 0,
	-- [11990] = 0,
	-- [12371] = 0,
	-- [12372] = 0,

	-- Myth [https://wago.tools/db2/ItemBonus?build=11.1.0.59538&filter%5BType%5D=34&filter%5BValue_0%5D=442&page=1&sort%5BParentItemBonusListID%5D=asc]
	-- [11991] = 0,
	-- [11992] = 0,
	-- [11993] = 0,
	-- [11994] = 0,
	-- [11995] = 0,
	-- [11996] = 0,
	-- [12375] = 0,
	-- [12376] = 0,

	-- 11.2
	-- Explorer
	-- 12265-12272

	-- Adventurer
	-- 12274-12281

	-- Veteran
	-- [12282] = 12286,
	-- [12283] = 12286,
	-- [12284] = 12286,
	-- [12285] = 12286,
	-- 12286-12289

	-- Champion
	-- [12290] = 12294,
	-- [12291] = 12294,
	-- [12292] = 12294,
	-- [12293] = 12294,
	-- 12294-12297

	-- Hero
	-- [12350] = 12354,
	-- [12351] = 12354,
	-- [12352] = 12354,
	-- [12353] = 12354,
	-- 12354-12355

	-- Myth
	-- 12356-12361

	-- 12.0 - [https://wago.tools/db2/ItemBonus?build=12.0.1.66431&filter%5BType%5D=34&filter%5BValue_1%5D=97&page=3&sort%5BParentItemBonusListID%5D=asc]
	-- Explorer [970-607]

	-- Adventurer [971-608]

	-- Veteran [972-609]
	-- [12777] = 12782,
	-- [12778] = 12782,
	-- [12779] = 12782,
	-- [12780] = 12782,
	-- [12781] = 12782,
	-- [12782] = 12782,
	-- [12783] = 12782,
	-- [12784] = 12782,

	-- Champion [973-610]
	-- [12785] = 12790,
	-- [12786] = 12790,
	-- [12787] = 12790,
	-- [12788] = 12790,
	-- [12789] = 12790,
	-- [12790] = 12790,
	-- [12791] = 12790,
	-- [12792] = 12790,

	-- Hero [974-611]
	-- [12793] = 12798,
	-- [12794] = 12798,
	-- [12795] = 12798,
	-- [12796] = 12798,
	-- [12797] = 12798,
	-- [12798] = 12798,
	-- [12799] = 12798
	-- [12800] = 12798

	-- Myth [978-612]
	-- 12801
	-- 12802
	-- 12803
	-- 12804
	-- 12805
	-- 12806
	-- 12807
	-- 12808

	-- 12.1 - [https://wago.tools/db2/ItemBonus?build=12.1.0.69283&filter%5BType%5D=34&filter%5BValue_1%5D=97&page=3&sort%5BParentItemBonusListID%5D=asc]
	-- Explorer [970-619]

	-- Adventurer [971-614]

	-- Veteran [972-615]
	[12825] = 12830,
	[12826] = 12830,
	[12827] = 12830,
	[12828] = 12830,
	[12829] = 12830,
	[12830] = 12830,
	-- [12831] = 12830,
	-- [12832] = 12830,

	-- Champion [973-616]
	[12833] = 12838,
	[12834] = 12838,
	[12835] = 12838,
	[12836] = 12838,
	[12837] = 12838,
	[12838] = 12838,
	-- [12839] = 12838,
	-- [12840] = 12838,

	-- Hero [974-617]
	[12841] = 12846,
	[12842] = 12846,
	[12843] = 12846,
	[12844] = 12846,
	[12845] = 12846,
	[12846] = 12846,
	-- [12847] = 12846,
	-- [12848] = 12846,

	-- Myth [978-618]
	-- 12849
	-- 12850
	-- 12851
	-- 12852
	-- 12853
	-- 12854
	-- 12855
	-- 12856
}
-- Which bonusID nested upgrades are allowed to be nested under an already-upgraded listing
local NestedUpgradesAllowedByBonusID = {
	-- [10415] = true,	-- Awakened 12 3/3
	-- [10498] = true,	-- Awakened 14 3/3
}

local function GetFirstValueAndKey(t, keys)
	if not t or not keys then return end

	local k, tk
	for i=1,#keys do
		k = keys[i]
		tk = t[k]
		if tk then return tk, k end
	end
end
local function GetNextItemUnlockBonusIDByString(item)
	local itemVals = {(":"):split(CleanLink(item))}

	-- BonusID count
	local bonusCount = tonumber(itemVals[14])
	-- app.PrintDebug("Upgrade",item,"BonusCount",bonusCount)
	if not bonusCount or bonusCount < 1 then return end

	local bonusID, upgrades
	for i=15,14 + bonusCount,1 do
		bonusID = tonumber(itemVals[i])
		if bonusID then
			upgrades = BonusIDNextUnlock[bonusID]
			-- app.PrintDebug("Upgrade:BonusID",bonusID,upgrades)
			if upgrades then return upgrades, bonusID end
		end
	end
end
local function GetNextItemUnlockBonusIDByTable(item)
	if not item.sourceID then return end

	local upgrades = BonusIDNextUnlock[item.bonusID or 0]
	if upgrades then
		-- app.PrintDebug("upgrade.bonusID",upgrades,app:SearchLink(item))
		return upgrades
	end

	local bonuses = item.bonuses
	if bonuses then
		upgrades = GetFirstValueAndKey(BonusIDNextUnlock, bonuses)
		if upgrades then
			-- app.PrintDebug("upgrade.bonuses",upgrades,app:SearchLink(item))
			return upgrades
		end
		return
	end

	local link = item.link or item.rawlink or item.silentLink
	if link then
		return GetNextItemUnlockBonusIDByString(link)
	end
end
BonusIDNextUnlock.string = GetNextItemUnlockBonusIDByString
BonusIDNextUnlock.table = GetNextItemUnlockBonusIDByTable

local function GetNextItemUnlockBonusID(item)
	-- item can be string(raw), string(link), table
	local getUnlocks = BonusIDNextUnlock[type(item) or ""]
	if not getUnlocks then app.print("failed to get unlocks function",item) return; end

	return getUnlocks(item);
end
api.GetNextItemUnlockBonusID = GetNextItemUnlockBonusID;

local ItemSourceCache = {}
local function GetUpgrade(t, up)
	local itemID = t.itemID
	local upmodID = floor(up);
	local upbonusID = floor((up - upmodID) * 100000 + 0.5);
	local modItemID = GetGroupItemIDWithModID(nil, itemID, upmodID, upbonusID)
	local itemSource = ItemSourceCache[modItemID]
	-- app.PrintDebug("UPGRADE<=CACHE",itemID,"+",upmodID,upbonusID,"=>",modItemID,"==",itemSource and itemSource.hash)
	if not itemSource then
		local tup = {
			itemID = itemID,
			modID = upmodID > 0 and upmodID or nil,
			bonusID = upbonusID > 0 and upbonusID or nil
		}
		local item = CreateItem(itemID, tup)
		local link = item.link or item.rawlink
		local sourceID, success = GetSourceID(link, true)
		if sourceID then itemSource = CreateItemSource(sourceID, t.itemID, tup) end
		if not itemSource then
			-- app.PrintDebug("GU:no upgrade created",link,t.modItemID,"=>",up)
			-- weird but if the item is cached and returns no sourceID, it's just the same appearance it seems
			if success then
				-- app.PrintDebug("appears to be identical appearance",item.hash)
				return
			end
			-- this case always means we expected an upgrade, but got none, which means the upgrade item
			-- is not yet loaded in the Client and cannot return the proper SourceID because Blizzard.
			return false
		end
		ItemSourceCache[modItemID] = itemSource
		-- app.PrintDebug("UPGRADE=>CACHE",modItemID,"==",itemSource.hash)
	end

	-- if the upgrade is identical sourceID, ignore it
	if itemSource.sourceID == t.sourceID then
		-- app.PrintDebug("GU:upgrade is same",t.hash,t.modItemID,"=+>",itemSource.hash,itemSource.modItemID)
		return
	end

	-- cache the upgrade within the item itself
	t._up = itemSource;
	-- app.PrintDebug("GU:",itemSource.__type,t.isUpgrade,t.modItemID,itemSource.modItemID)
	return itemSource
end
api.GetUpgrade = GetUpgrade;

-- Returns the different and upgraded version of 't' (via 'up' field only)
local function HasUpgrade(t)

	-- '.up' is the modID.bonusID portion of the respective upgrade item defined in ATT
	local up = t.up;
	-- app.PrintDebug("HU:",t.hash,t.modItemID,up,t._up,"|")
	if not up then
		-- app.PrintDebug("no upgrade",t.modItemID)
		return
	end

	-- find or create the upgrade for cached reference
	return t._up or GetUpgrade(t, up)
end

local UpgradeSources = setmetatable({}, app.MetaTable.AutoTable)

local function SetupUpgrade(t)
	local upgrade = HasUpgrade(t);
	if upgrade then
		t.isUpgrade = upgrade.collectible and not upgrade.collected
		-- app.PrintDebug("SetupUpgrade",t.isUpgrade,app:SearchLink(t),"=>",app:SearchLink(upgrade))
		-- store the upgrade source for ad-hoc updates
		local upgradehash = upgrade.hash
		local sources = UpgradeSources[upgradehash]
		sources[#sources + 1] = t
		Runner.Run(DGU, t)
		return
	end
	-- if it had no upgrade and no link, it isn't cached in game which means
	-- blizz returns wrong data in some appearance API calls. very nice.
	-- queue this group up to try again since we are only running this logic on groups which we *know*
	-- have upgrades
	if IsRetrieving(t.link) then
		-- app.PrintDebug("re-try upgrade",t.hash,t.link)
		-- in situations where the upgrade item cannot be loaded/found quickly, we unfortunately will just give up
		if not t.CanRetry then return end
		Runner.Run(SetupUpgrade, t)
	end
end
local function CheckIsUpgrade(t)
	local upgrade = HasUpgrade(t);
	if upgrade then
		t.isUpgrade = upgrade.collectible and not upgrade.collected
		-- app.PrintDebug("CheckIsUpgrade",t.isUpgrade,app:SearchLink(t),"=>",app:SearchLink(upgrade))
		Runner.Run(DGU, t)
		return
	end
	-- if it had no upgrade and no link, it isn't cached in game which means
	-- blizz returns wrong data in some appearance API calls. very nice.
	-- queue this group up to try again since we are only running this logic on groups which we *know*
	-- have upgrades
	if IsRetrieving(t.link) then
		-- app.PrintDebug("re-try upgrade",t.hash,t.link)
		-- in situations where the upgrade item cannot be loaded/found quickly, we unfortunately will just give up
		if not t.CanRetry then return end
		Runner.Run(CheckIsUpgrade, t)
	end
end

local function OnSearchResultUpdate(t)
	-- app.PrintDebug("UpdateUpgradeGroup",app:SearchLink(t))
	local sources = rawget(UpgradeSources, t.hash)
	if not sources then return end
	for _,upgradeSource in ipairs(sources) do
		-- app.PrintDebug("UpdateUpgradeGroup.source",app:SearchLink(upgradeSource))
		CheckIsUpgrade(upgradeSource)
	end
end
app.AddEventHandler("OnSearchResultUpdate", OnSearchResultUpdate)

local function UpdateUpgradeGroups(refs)
	-- app.PrintDebug("Upgrade Updates",#refs)
	for i=1,#refs do
		SetupUpgrade(refs[i])
	end
end
local function UpdateStart()
	app.print("Upgrade Updates Starting...")
end
local function UpdateEnd()
	app.print("Upgrade Updates Done")
end
local function UpdateUpgrades()

	-- all upgrades are based on Transmog, so skip checking if Transmog is not enabled and was not previously enabled
	if not TransmogLastRefresh and not app.Settings.Collectibles.Transmog then
		-- app.PrintDebug("Skip Upgrade Logic")
		return
	end
	TransmogLastRefresh = app.Settings.Collectibles.Transmog

	-- cancel all existing running upgrade updates
	Runner.Reset()

	if app.Debugging then
		Runner.OnEnd(UpdateEnd)
		Runner.Run(UpdateStart)
	end

	wipe(UpgradeSources)
	-- Get all up entries
	for up,refs in pairs(app.SearchForFieldContainer("up")) do
		Runner.Run(UpdateUpgradeGroups, refs)
	end

	-- Any re-try updates can try faster
	Runner.SetPerFrame(50)
end

-- Returns the different and upgraded version of 't' (via item link/bonuses or 'up' field)
local function NextUpgrade(t)

	-- app.PrintDebug("NU:",t.hash,t.modItemID)
	-- try basic upgrade logic first (checking 'up' field)
	local upgrade = HasUpgrade(t)
	if upgrade then return upgrade end

	-- is this a non-default item table which has no upgrade unlock?
	local unlockBonusID = GetNextItemUnlockBonusIDByTable(t)
	if not unlockBonusID or unlockBonusID < 1 then
		-- app.PrintDebug("isUpgraded via item",t.modItemID)
		return;
	end

	-- parent is pre-upgrade of itself and not specifically allowed further upgrades, then no upgrade for this
	if not NestedUpgradesAllowedByBonusID[unlockBonusID] then
		local p = t.parent
		local pup = p and p._up;
		-- app.PrintDebug("parent?",p,pup and pup.hash,t.hash)
		if pup and pup.hash == t.hash then
			-- app.PrintDebug("parent is upgrade source",p.modItemID,t.modItemID)
			return;
		end
	end

	-- '.up' is the modID.bonusID portion of the respective upgrade item
	-- find or create the upgrade for cached reference
	return GetUpgrade(t, unlockBonusID / 100000);
end

-- Returns whether 't' has an upgrade AND it is uncollected
api.CollectibleAsUpgrade = function(t)
	local upgrade = t._up or NextUpgrade(t);
	return upgrade and not upgrade.collected;
end

-- Event Handling
app.AddEventHandler("OnRecalculate_NewSettings", UpdateUpgrades)

app.AddEventHandler("OnLoad", function()
	local Fill = app.Modules.Fill
	if not Fill then return end

	local CreateObject = app.__CreateObject
	-- When to stop waiting for the upgrade of an Item which the game has not returned (by modItemID)
	local UpgradeWaitUntil, UPGRADE_WAIT_SEC = {}, 5
	Fill.AddFiller("UPGRADE",
	function(group, FillData)
		local nextUpgrade = NextUpgrade(group)
		if not nextUpgrade then
			-- we expected a valid upgrade but one failed to generate, mark the group as working in case it is being displayed in tooltip
			if nextUpgrade == false then
				-- For some Items the game never returns the upgrade. A 'working' search result is not cached but built again
				-- for every refresh of its tooltip, so only wait for the upgrade of an Item for a few seconds
				local key = group.modItemID or group.itemID or group.hash
				local now = GetTime()
				local waitUntil = UpgradeWaitUntil[key]
				if not waitUntil then
					waitUntil = now + UPGRADE_WAIT_SEC
					UpgradeWaitUntil[key] = waitUntil
				end
				if now < waitUntil then
					-- app.PrintDebug("mark working",FillData.Root.hash,app:SearchLink(FillData.Root))
					FillData.Root.working = true
				else
					local Timing = app.Timing
					if Timing and Timing.Enabled then Timing.Count("Upgrade never loaded: " .. tostring(key)) end
				end
			end
			return
		end

		if not nextUpgrade.collected then
			group.filledUpgrade = true
		end

		nextUpgrade = CreateObject(nextUpgrade)
		nextUpgrade.filledType = "UPGRADE"
		nextUpgrade.up = nil
		-- app.PrintDebug("filledUpgrade=",nextUpgrade.sourceID,nextUpgrade.modItemID,nextUpgrade.collected,"<",group.sourceID,group.modItemID)
		return { nextUpgrade }
	end,
	{
		SettingsIcon = app.asset("Interface_Upgrade"),
		SettingsTooltip = app.L.FILL_UPGRADE_DATA_CHECKBOX_TOOLTIP
	})
end)
