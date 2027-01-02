-- App locals
local _, app = ...;
local L = app.L;
local GetItemInfo = app.WOWAPI.GetItemInfo;
local GetItemInfoInstant = app.WOWAPI.GetItemInfoInstant;
local GetCoinTextureString = app.WOWAPI.GetCoinTextureString;

-- Global locals
local debugprofilestop, next, pairs, pcall, select, tinsert, tonumber, type,math_min,math_floor
	= debugprofilestop, next, pairs, pcall, select, tinsert, tonumber, type,math.min,math.floor

-- Module locals
local auctionData, priceA, priceB, oldLegacyFilter = {};
local GoldCap = 99999999999;
local function SortByPrice(a,b)
	priceA = a.price or 0;
	priceB = b.price or 0;
	if priceA == priceB then
		return a.itemID < b.itemID;
	else
		return priceA < priceB;
	end
end
-- Auction prices cover the whole stack: return the price of one unit (rounded up so it never reads as free)
local function GetUnitPrice(price, count)
	if count and count > 1 then
		return math.ceil(price / count);
	end
	return price;
end
-- Market prices: the cheapest auction is often bait (a unit or two posted far below value),
-- so the market price is the unit price you'd pay for the Nth cheapest unit instead, where N is
-- MARKET_UNITS, or half of everything listed when fewer units are up (so tiny markets still get a price).
local MARKET_UNITS = 10;
local marketData = {};
local function SortListings(a,b)
	return a[1] < b[1];
end
-- Adds a buyout auction (unit price, quantity) of itemID to the listings of the current scan
local function AddListing(listings, itemID, unitPrice, count)
	local itemListings = listings[itemID];
	if not itemListings then
		itemListings = {};
		listings[itemID] = itemListings;
	end
	itemListings[#itemListings + 1] = { unitPrice, count and count > 0 and count or 1 };
end
-- Turns the listings of a scan into market prices and stores them in AllTheThingsAuctionMarketData
local function ComputeMarketPrices(listings)
	marketData = {};
	local total, target, cumulative;
	for itemID,itemListings in pairs(listings) do
		table.sort(itemListings, SortListings);
		total = 0;
		for i=1,#itemListings do total = total + itemListings[i][2]; end
		target = math_min(MARKET_UNITS, math.ceil(total / 2));
		cumulative = 0;
		for i=1,#itemListings do
			cumulative = cumulative + itemListings[i][2];
			if cumulative >= target then
				marketData[itemID] = itemListings[i][1];
				break;
			end
		end
	end
	AllTheThingsAuctionMarketData = marketData;
end
-- Returns the market price per unit (copper) for the itemID from the last Auction House scan,
-- or its cheapest per-unit price if the scan predates market prices
app.GetAuctionPrice = function(itemID)
	if not itemID then return; end
	local price = (AllTheThingsAuctionMarketData or marketData)[itemID] or (AllTheThingsAuctionData or auctionData)[itemID];
	-- older scans stored item links here instead of prices
	if type(price) == "number" and price > 0 and price < GoldCap then
		return price;
	end
end

-- Item Variants
-- Some items share one itemID but have several appearances, e.g. a raid BoE with one per difficulty. For those, the
-- cheapest price of each appearance is kept as well: { [itemID] = { [sourceID] = unit price } }. It is saved in
-- AllTheThingsAD.AuctionVariants, next to the prices per itemID, so the list and Buy All know which one is for sale.
local auctionVariants = {};
local VariantSources = {};
-- Returns the sourceIDs ATT knows for the itemID as { [sourceID] = true }, or false unless there are several.
local function GetVariantSources(itemID)
	local sources = VariantSources[itemID];
	if sources ~= nil then return sources; end
	-- (game versions without appearances can't read them from links either)
	if not app.GetSourceID then return false; end
	local count, sourceID = 0, nil;
	sources = {};
	local results = app.GetRawField("itemID", itemID);
	if results then
		for _,o in ipairs(results) do
			sourceID = o.sourceID;
			if sourceID and o.itemID == itemID and not sources[sourceID] then
				sources[sourceID] = true;
				count = count + 1;
			end
		end
	end
	sources = count > 1 and sources or false;
	VariantSources[itemID] = sources;
	return sources;
end
-- Keeps the unit price of an auction if it's the cheapest one of its appearance. Returns false if the link can't
-- tell the appearance yet, which needs the item to be loaded.
local function AddVariantPrice(itemID, link, price)
	local sourceID = link and app.GetSourceID(link, true);
	if not sourceID then return false; end
	-- (an appearance ATT doesn't know can't be listed)
	if GetVariantSources(itemID)[sourceID] then
		local variants = auctionVariants[itemID];
		if not variants then
			variants = {};
			auctionVariants[itemID] = variants;
		end
		variants[sourceID] = math_min(variants[sourceID] or GoldCap, price);
	end
	return true;
end
-- Returns true if the auction link is the appearance Buy All wants. Jobs without a sourceID accept every auction of
-- their item (e.g. each random suffix teaches the same appearance). Links which can't be read never match.
local function IsWantedVariant(job, link)
	return not job.sourceID or (link and app.GetSourceID(link, true) == job.sourceID) or false;
end

-- API Differences
local CanFullScan, ReceiveAuctions, RunFullScan, OnClickForAuctionItem;
-- When the current full scan was sent (time()), until its data arrives
local ScanStartedAt;
if C_AuctionHouse then
	local C_AuctionHouse_ReplicateItems, C_AuctionHouse_GetNumReplicateItems, C_AuctionHouse_GetReplicateItemInfo, C_AuctionHouse_GetReplicateItemLink
		= C_AuctionHouse.ReplicateItems, C_AuctionHouse.GetNumReplicateItems, C_AuctionHouse.GetReplicateItemInfo, C_AuctionHouse.GetReplicateItemLink

	-- Only allow a scan once every 15 minutes.
	local cooldown = 0;
	CanFullScan = function()
		return cooldown - time() < 0;
	end
	--[[
	-- CRIEVE NOTE: Currently Classic has no need for the data, we could store it I guess, but we don't use it.
	function ProcessAuctions(auctions)
		for i,auction in ipairs(auctions) do
			-- https://warcraft.wiki.gg/wiki/API_C_AuctionHouse.GetReplicateItemInfo
			local itemID = auction[17];
			auctionData[itemID] =
				itemLink = C_AuctionHouse_GetReplicateItemLink(0),
				count = auction[3],
				price = auction[10]
			};
		end
	end
	ReceiveAuctions = function(callback)
		-- Gather the Auctions
		local numItems = C_AuctionHouse_GetNumReplicateItems();
		if numItems > 0 then
			local auctions = {};
			local continuables = {};
			for i=0,numItems-1 do
				auctions[i] = {C_AuctionHouse_GetReplicateItemInfo(i)};
				if not auctions[i][18] then
					local item = Item:CreateFromItemID(auctions[i][17]);
					continuables[item] = true;
					item:ContinueOnItemLoad(function()
						auctions[i] = {C_AuctionHouse_GetReplicateItemInfo(i)};
						continuables[item] = nil;
						if not next(continuables) then
							ProcessAuctions(auctions);
							callback(#auctions);
						end
					end);
				end
			end
		end
	end
	]]--
	-- Reads the appearance of the auctions whose item wasn't loaded during the scan, once it is.
	-- unread: { [itemID] = { { auction index, unit price }, ... } }, onRead: called after prices were added
	local currentScan = 0;
	local function ReadVariantsOnLoad(unread, onRead)
		if not (Item and Item.CreateFromItemID) then return; end
		local scan, queued = currentScan, nil;
		for itemID,auctions in pairs(unread) do
			Item:CreateFromItemID(itemID):ContinueOnItemLoad(function()
				-- a newer scan replaced these auctions
				if scan ~= currentScan then return; end
				local added;
				for _,auction in ipairs(auctions) do
					added = AddVariantPrice(itemID, C_AuctionHouse_GetReplicateItemLink(auction[1]), auction[2]) or added;
				end
				if not added or queued then return; end
				queued = true;
				-- several items load at about the same time: refresh once for all of them
				C_Timer.After(0.5, function()
					queued = nil;
					if scan == currentScan then onRead(); end
				end);
			end);
		end
	end
	ReceiveAuctions = function(callback, onVariantsRead)
		-- Gather the Auctions
		-- TODO: this is completely wrong for commodity items
		local numItems = C_AuctionHouse_GetNumReplicateItems();
		if numItems > 0 then
			app.PrintDebug("Received data for", numItems, "auctions");
			local auction, price, link;
			local listings, unread = {}, {};
			currentScan = currentScan + 1;
			wipe(auctionVariants);
			for i=0,numItems-1 do
				auction = {C_AuctionHouse_GetReplicateItemInfo(i)};
				local itemID = auction[17]
				local lowestPrice = auctionData[itemID] or GoldCap
				-- if itemID == app.DEBUGITEMID then
				-- 	app.PrintTable(auction)
				-- end
				-- buyoutPrice, then bidAmount, then minBid (an auction without a buyout reports a buyoutPrice of 0)
				price = auction[10]
				if price and price > 0 then
					-- only buyouts count toward the market price
					AddListing(listings, itemID, GetUnitPrice(price, auction[3]), auction[3])
				else
					price = auction[11]
					if not price or price <= 0 then
						price = auction[8] or GoldCap
					end
				end
				-- keep the price of a single unit, so stacks compare fairly
				price = GetUnitPrice(price, auction[3])
				auctionData[itemID] = math_min(lowestPrice, price)
				-- one itemID, several appearances: the link tells which one this is
				if itemID and C_AuctionHouse_GetReplicateItemLink and GetVariantSources(itemID) then
					link = C_AuctionHouse_GetReplicateItemLink(i);
					if not AddVariantPrice(itemID, link, price) then
						local auctions = unread[itemID];
						if not auctions then
							auctions = {};
							unread[itemID] = auctions;
						end
						auctions[#auctions + 1] = { i, price };
					end
				end
			end
			ComputeMarketPrices(listings);
			callback(numItems);
			ReadVariantsOnLoad(unread, onVariantsRead);
		end
	end
	RunFullScan = function(self)
		-- Register for the event and send the query.
		pcall(self.RegisterEvent, self, "REPLICATE_ITEM_LIST_UPDATE");
		C_AuctionHouse_ReplicateItems();
		cooldown = time() + 900;
	end
	OnClickForAuctionItem = function(self, button)
		local reference = self.ref;

		-- Attempt to search manually with the link.
		local link = reference.link or reference.silentLink;
		if link then
			AuctionHouseFrame.SearchBar.SearchBox:SetText("\"" .. GetItemInfo(link) .. "\"")
			AuctionHouseFrame.SearchBar:StartSearch();
		end
	end
else
	local CanSendAuctionQuery, GetNumAuctionItems, GetAuctionItemInfo
		= CanSendAuctionQuery, GetNumAuctionItems, GetAuctionItemInfo;
	CanFullScan = function()
		return select(2, CanSendAuctionQuery());
	end
	ReceiveAuctions = function(callback)
		local numItems = GetNumAuctionItems("list");
		if numItems > 0 then
			local index = 1;
			local auction, itemID, price, lowest;
			local listings = {};
			repeat
				-- Process the Auction
				auction = {GetAuctionItemInfo("list", index)};
				if auction[16] == 0 then	-- saleStatus
					itemID = auction[17];	-- itemId
					if itemID and itemID > 0 then
						-- buyoutPrice, then bidAmount, then minBid (an auction without a buyout reports a buyoutPrice of 0)
						price = auction[10];
						if price and price > 0 then
							-- only buyouts count toward the market price
							AddListing(listings, itemID, GetUnitPrice(price, auction[3]), auction[3]);
						else
							price = auction[11];
							if not price or price <= 0 then
								price = auction[8] or 0;
							end
						end
						-- keep the price of a single unit, so stacks compare fairly
						price = GetUnitPrice(price, auction[3]);
						-- keep the cheapest auction of each item
						lowest = auctionData[itemID];
						if not lowest or price < lowest then
							auctionData[itemID] = price;
						end
					end
				end
				index = index + 1;
			until index > numItems;
			ComputeMarketPrices(listings);
			callback(numItems);
		end
	end
	RunFullScan = function(self)
		-- Register for the event and send the query.
		pcall(self.RegisterEvent, self, "AUCTION_ITEM_LIST_UPDATE");
		QueryAuctionItems("", nil, nil, 0, nil, nil, true, false, nil);
		-- QueryAuctionItems(name, minLevel, maxLevel, page, isUsable, qualityIndex, getAll, exactMatch, filterData);
	end
	OnClickForAuctionItem = function(self, button)
		-- Do nothing, yet. Ideally we would attempt to buy the cheapest auction and update the price on the item.
	end
end

-- Implementation
-- Reads an amount of money typed into a popup: a plain number is gold (0.5 = 50s), or coin
-- amounts like "1g 50s", "1s" or "75c" (the game's own coin letters work as well). Returns copper.
local CoinUnits = { g = 10000, s = 100, c = 1 };
for symbol,value in pairs({ [GOLD_AMOUNT_SYMBOL or "g"] = 10000, [SILVER_AMOUNT_SYMBOL or "s"] = 100, [COPPER_AMOUNT_SYMBOL or "c"] = 1 }) do
	CoinUnits[symbol:lower()] = value;
end
local function ParseMoney(text)
	local amount = tonumber(text);
	if amount then return math_floor(amount * 10000 + 0.5); end
	local total, found = 0, nil;
	local rest = text:gsub("([%d%.]+)%s*([^%d%s%.]+)", function(number, unit)
		local value, multiplier = tonumber(number), CoinUnits[unit];
		if value and multiplier then
			total = total + value * multiplier;
			found = true;
			return "";
		end
	end);
	if found and not rest:find("%S") then return math_floor(total + 0.5); end
end
-- Writes copper the way ParseMoney reads it, e.g. "1g 50s"
local function FormatMoney(copper)
	local gold, silver, rest = math_floor(copper / 10000), math_floor(copper / 100) % 100, copper % 100;
	local parts = {};
	if gold > 0 then parts[#parts + 1] = gold .. "g"; end
	if silver > 0 then parts[#parts + 1] = silver .. "s"; end
	if rest > 0 or #parts == 0 then parts[#parts + 1] = rest .. "c"; end
	return table.concat(parts, " ");
end

local LastCmd;
local MaximumPrice = GoldCap;
local function ParseCommand(self, cmd, skipUpdate)
	if not cmd or cmd == "" then
		cmd = "cap";
	else
		cmd = cmd:lower();
	end
	LastCmd = cmd;

	local price;
	if cmd == "cap" or cmd == "goldcap" or cmd == "default" then
		price = GoldCap;
	elseif cmd == "all" then
		price = GetMoney();
	elseif cmd == "warband" and app.GameBuildVersion >= 110000 then
		price = C_Bank.FetchDepositedMoney(Enum.BankType.Account) + GetMoney();
	else
		price = ParseMoney(cmd) or 0;
	end
	if not price or price <= 0 or price > GoldCap then
		price = GoldCap;
	end

	if MaximumPrice ~= price then
		MaximumPrice = price;
		if not skipUpdate then
			self:Update(true);
		end
	end
end

-- How much more than its vendor sell price an auction may cost (GoldCap = no limit)
local MaximumAboveVendor = GoldCap;
local function ParseAboveVendorCommand(self, cmd)
	cmd = cmd and cmd:lower() or "";
	local price = ParseMoney(cmd);
	if not price or price < 0 or price > GoldCap then price = GoldCap; end
	if MaximumAboveVendor ~= price then
		MaximumAboveVendor = price;
		self:Update(true);
	end
end
-- Items which aren't in the item cache yet have no vendor price, so the Maximum Above Vendor Price and Hide Overpriced
-- Vendor Items can't be applied to them until they load: the window refreshes once they have.
local AuctionsWindow;
-- Each item is only waited for once: items the game can't load (it answers with success = false, or loads them
-- without a vendor price) would otherwise queue a refresh on every Update and keep the window refreshing forever.
local PendingVendorPrices, RequestedVendorPrices, VendorPriceRefreshQueued = {}, {}, nil;
-- The game can drop an item from its cache again after loading it (a scan asks for thousands of them), which would make
-- a price that was already known unknown later on: remember every vendor price once it was seen.
local VendorPrices = {};
local function GetVendorPrice(itemID)
	local vendorPrice = VendorPrices[itemID];
	if not vendorPrice then
		vendorPrice = select(11, GetItemInfo(itemID));
		VendorPrices[itemID] = vendorPrice;
	end
	return vendorPrice;
end
local VendorPriceFrame = CreateFrame("Frame");
VendorPriceFrame:RegisterEvent("GET_ITEM_INFO_RECEIVED");
VendorPriceFrame:SetScript("OnEvent", function(_, _, itemID, success)
	if not itemID or not PendingVendorPrices[itemID] then return end
	PendingVendorPrices[itemID] = nil;
	if not success or not GetVendorPrice(itemID) then return end
	if VendorPriceRefreshQueued or not AuctionsWindow then return end
	VendorPriceRefreshQueued = true;
	C_Timer.After(0.5, function()
		VendorPriceRefreshQueued = nil;
		AuctionsWindow:Update(true);
	end);
end);

-- Hide Overpriced Vendor Items: whether to leave out auctions which cost more than the vendor who sells the item
local HideOverpricedVendorItems;
-- The price of an item which that vendor sells for gold: ATT's own cost where it has one, true where the price has to be
-- estimated, or false when no vendor sells it to this character. Remembered for each item until the option is toggled.
local SoldByVendor = {};
-- Whether any player can walk up to a vendor and buy the given source of an item for nothing but gold.
-- Limited stock, reputation and PvP requirements, other currencies, removed or inactive content and the vendors of the
-- other faction don't count: the Auction House can be the only way to get those.
local function IsGoldVendorSource(source)
	local cost = source.cost;
	if cost and type(cost) ~= "number" then return false; end
	if source.isLimited then return false; end
	local HeaderConstants, Filters = app.HeaderConstants, app.Modules.Filter.Filters;
	local VENDORS, COMMON_VENDOR_ITEMS = rawget(HeaderConstants, "VENDORS"), rawget(HeaderConstants, "COMMON_VENDOR_ITEMS");
	local sold, headerID;
	local group = source;
	while group do
		if group.u or group.minReputation or group.pvp or not Filters.Phase(group) or not Filters.Event(group) then return false; end
		if group ~= source then
			if not Filters.Race(group) then return false; end
			if not sold then
				-- (what is listed below another item, a currency or a quest isn't sold by the vendor itself)
				if group.itemID or group.currencyID or group.questID then return false; end
				headerID = group.headerID;
				sold = headerID and (headerID == VENDORS or headerID == COMMON_VENDOR_ITEMS);
			end
		end
		group = group.sourceParent or group.parent;
	end
	return sold and true or false;
end
local function GetSoldByVendor(itemID)
	local sold = SoldByVendor[itemID];
	if sold == nil then
		sold = false;
		local sources = app.SearchForField("itemID", itemID);
		if sources then
			for i=1,#sources do
				local source = sources[i];
				if IsGoldVendorSource(source) then
					local cost = source.cost;
					if cost then
						-- the cheapest vendor counts
						sold = type(sold) == "number" and math_min(sold, cost) or cost;
					elseif not sold then
						sold = true;
					end
				end
			end
		end
		SoldByVendor[itemID] = sold;
	end
	return sold;
end
-- The game only tells addons what a vendor pays for an item. In its item data the price vendors charge is 5 times that for
-- weapons and armor, and 4 times for nearly everything else. Recipes and jewelry, shirts and tabards (armor as well) come
-- with either, so they use the higher one: that shows an auction which costs a little more, but never hides a cheaper one.
-- The game rounds the sell price down, which the extra copper makes up for.
local ITEM_CLASS_WEAPON, ITEM_CLASS_ARMOR, ITEM_CLASS_RECIPE = 2, 4, 9;
local function EstimateVendorCost(itemID, sellPrice)
	-- Without a sell price there is nothing to estimate from
	if sellPrice <= 0 then return GoldCap; end
	local classID = select(6, GetItemInfoInstant(itemID));
	local multiplier = (classID == ITEM_CLASS_WEAPON or classID == ITEM_CLASS_ARMOR or classID == ITEM_CLASS_RECIPE) and 5 or 4;
	return (sellPrice + 1) * multiplier - 1;
end
-- Returns the highest buyout allowed for an item, from the Maximum Price, the Maximum Above Vendor Price and Hide
-- Overpriced Vendor Items, and whether that limit is known. Items without a vendor price count their full price.
local function GetMaximumPriceForItem(itemID)
	if not itemID then return MaximumPrice, true; end
	local sold = HideOverpricedVendorItems and GetSoldByVendor(itemID);
	local maxPrice = MaximumPrice;
	if type(sold) == "number" then
		maxPrice = math_min(maxPrice, sold);
		sold = nil;
	end
	if MaximumAboveVendor >= GoldCap and not sold then return maxPrice, true; end
	local vendorPrice = GetVendorPrice(itemID);
	if not vendorPrice then
		if not RequestedVendorPrices[itemID] then
			RequestedVendorPrices[itemID] = true;
			PendingVendorPrices[itemID] = true;
		end
		-- Nothing may be bought before the vendor's price is known, unless the game can't load the item
		if sold and PendingVendorPrices[itemID] then return 0, false; end
		return math_min(maxPrice, MaximumAboveVendor), false;
	end
	if sold then maxPrice = math_min(maxPrice, EstimateVendorCost(itemID, vendorPrice)); end
	return math_min(maxPrice, vendorPrice + MaximumAboveVendor), true;
end

-- Buy All
-- Searches the Auction House for each queued item, finds its cheapest buyout,
-- and asks for confirmation (with the price) before buying it. Bid-only and own auctions are skipped.
-- Two backends: the Classic browse frame (QueryAuctionItems) and the modern Auction House (C_AuctionHouse),
-- which some Classic-era clients (e.g. Forever) use as well.
local StartBuyAll;
local BuyAllBackend;
-- The modern Auction House sells stackable items (e.g. ammo) as commodities: they have their own search results,
-- and are bought by quantity through a price quote (Start/ConfirmCommoditiesPurchase) instead of by auction.
-- Takes an item key from the browse results (GetItemCommodityStatus only accepts an item location).
local IsCommodity = app.ReturnFalse;
if C_AuctionHouse and C_AuctionHouse.GetItemKeyInfo then
	local GetItemKeyInfo = C_AuctionHouse.GetItemKeyInfo;
	IsCommodity = function(itemKey)
		local info = GetItemKeyInfo(itemKey);
		return info and info.isCommodity;
	end
end
if QueryAuctionItems and PlaceAuctionBid and GetAuctionItemInfo and GetNumAuctionItems then
	-- Classic Auction House: search by name (not exact, so random-suffix variants match), keep only this itemID,
	-- page through the results, buy by list index.
	local CanSendAuctionQuery, GetAuctionItemInfo, GetNumAuctionItems, PlaceAuctionBid, QueryAuctionItems, GetUnitName
		= CanSendAuctionQuery, GetAuctionItemInfo, GetNumAuctionItems, PlaceAuctionBid, QueryAuctionItems, GetUnitName;
	local PAGE_SIZE = NUM_AUCTION_ITEMS_PER_PAGE or 50;
	local MAX_PAGES = 20;
	-- Returns the buyout of the auction at index if it is an active, buyout-able auction of itemID that isn't ours
	local function GetBuyout(index, itemID)
		local _, _, _, _, _, _, _, _, _, buyoutPrice, _, _, _, owner, _, saleStatus, id = GetAuctionItemInfo("list", index);
		if id == itemID and saleStatus == 0 and buyoutPrice and buyoutPrice > 0 and (not owner or owner ~= GetUnitName("player")) then
			return buyoutPrice;
		end
	end
	BuyAllBackend = {
		Events = { "AUCTION_ITEM_LIST_UPDATE" },
		IsOpen = function()
			return AuctionFrame and AuctionFrame:IsShown();
		end,
		CanQuery = function()
			return CanSendAuctionQuery();
		end,
		-- Sends the first search for job.name.
		Search = function(job)
			job.page = 0;
			QueryAuctionItems(job.name, nil, nil, 0, nil, nil, false, false, nil);
		end,
		-- Called once the results settle. Returns "query", fn to send another query, or "done" (job.result holds the pick, if any).
		OnResults = function(job, maxPrice)
			local itemID = job.itemID;
			local numBatch, numTotal = GetNumAuctionItems("list");
			if job.locating then
				for index=1,numBatch do
					if GetBuyout(index, itemID) == job.best then
						job.result = { index = index, buyout = job.best };
						return "done";
					end
				end
				return "done";
			end
			local buyout;
			for index=1,numBatch do
				buyout = GetBuyout(index, itemID);
				if buyout and buyout <= maxPrice and (not job.best or buyout < job.best) then
					job.best, job.bestPage = buyout, job.page;
				end
			end
			if (job.page + 1) * PAGE_SIZE < (numTotal or 0) and job.page + 1 < MAX_PAGES then
				job.page = job.page + 1;
				return "query", function() QueryAuctionItems(job.name, nil, nil, job.page, nil, nil, false, false, nil); end;
			end
			if not job.best then return "done" end
			job.locating = true;
			if job.bestPage == job.page then
				return BuyAllBackend.OnResults(job, maxPrice);
			end
			job.page = job.bestPage;
			return "query", function() QueryAuctionItems(job.name, nil, nil, job.page, nil, nil, false, false, nil); end;
		end,
		-- Buys the chosen auction if it is still the same one; returns true when a bid was placed.
		Buy = function(job)
			local result = job.result;
			if GetBuyout(result.index, job.itemID) == result.buyout then
				PlaceAuctionBid("list", result.index, result.buyout);
				return true;
			end
		end,
	};
elseif C_AuctionHouse and C_AuctionHouse.SendBrowseQuery and C_AuctionHouse.SendSearchQuery and C_AuctionHouse.PlaceBid then
	-- Modern Auction House: browse by name to find the item key, then search that item sorted by price.
	local C_AuctionHouse = C_AuctionHouse;
	local PRICE_SORT = { { sortOrder = Enum.AuctionHouseSortOrder and Enum.AuctionHouseSortOrder.Price or 0, reverseSort = false } };
	local MAX_MORE = 10;
	-- One unit of a commodity is enough to learn its appearance.
	local COMMODITY_QUANTITY = 1;
	-- The price quote of the pending commodity purchase: { unit, total }, or false when the server had none.
	local commodityQuote;
	local quoteFrame = CreateFrame("Frame");
	pcall(quoteFrame.RegisterEvent, quoteFrame, "COMMODITY_PRICE_UPDATED");
	pcall(quoteFrame.RegisterEvent, quoteFrame, "COMMODITY_PRICE_UNAVAILABLE");
	quoteFrame:SetScript("OnEvent", function(_, event, unitPrice, totalPrice)
		if event == "COMMODITY_PRICE_UPDATED" then
			commodityQuote = { unitPrice, totalPrice };
		else
			commodityQuote = false;
		end
	end);
	BuyAllBackend = {
		Events = { "AUCTION_HOUSE_BROWSE_RESULTS_UPDATED", "ITEM_SEARCH_RESULTS_UPDATED", "COMMODITY_SEARCH_RESULTS_UPDATED",
			"COMMODITY_PRICE_UPDATED", "COMMODITY_PRICE_UNAVAILABLE" },
		IsOpen = function()
			return AuctionHouseFrame and AuctionHouseFrame:IsShown();
		end,
		CanQuery = function()
			return not C_AuctionHouse.IsThrottledMessageSystemReady or C_AuctionHouse.IsThrottledMessageSystemReady();
		end,
		Search = function(job)
			job.stage = "browse";
			C_AuctionHouse.SendBrowseQuery({ searchString = job.name, sorts = PRICE_SORT, filters = {}, itemClassFilters = {} });
		end,
		OnResults = function(job, maxPrice)
			local itemID = job.itemID;
			if job.stage == "browse" then
				-- Random-suffix items ("of the Bear", "of the Monkey", ...) share the itemID but each variant has
				-- its own item key, and any of them teaches the appearance: try them from the cheapest up.
				job.keys = {};
				for _,browse in ipairs(C_AuctionHouse.GetBrowseResults() or app.EmptyTable) do
					if browse.itemKey and browse.itemKey.itemID == itemID then
						if IsCommodity(browse.itemKey) then
							if browse.minPrice and browse.minPrice > maxPrice then return "done" end
							job.commodity, job.stage, job.more = true, "commodity", 0;
							local itemKey = browse.itemKey;
							return "query", function() C_AuctionHouse.SendSearchQuery(itemKey, PRICE_SORT, true); end;
						end
						job.keys[#job.keys + 1] = { itemKey = browse.itemKey, minPrice = browse.minPrice or 0 };
					end
				end
				if #job.keys < 1 then return "done" end
				table.sort(job.keys, function(a, b) return a.minPrice < b.minPrice end);
				job.keyIndex = 0;
				job.stage = "search";
				return BuyAllBackend.NextKey(job, maxPrice);
			end
			if job.stage == "commodity" then
				-- Commodity results are sorted by unit price: offer the cheapest that isn't only our own units.
				-- Its price is an estimate until the server quotes it, which needs a click (see Buy).
				local info, unitPrice;
				for index=1,C_AuctionHouse.GetNumCommoditySearchResults(itemID) do
					info = C_AuctionHouse.GetCommoditySearchResultInfo(itemID, index);
					if info and info.unitPrice and (info.quantity or 0) > (info.numOwnerItems or 0) then
						unitPrice = info.unitPrice;
						break;
					end
				end
				if not unitPrice and not C_AuctionHouse.HasFullCommoditySearchResults(itemID) and job.more < MAX_MORE then
					job.more = job.more + 1;
					return "query", function() C_AuctionHouse.RequestMoreCommoditySearchResults(itemID); end;
				end
				if unitPrice and unitPrice <= maxPrice then
					job.result = { commodity = true, estimate = true, buyout = unitPrice * COMMODITY_QUANTITY };
				end
				return "done";
			end
			if job.stage == "quote" then
				-- The server's price quote for the commodity purchase started by the first Buyout click
				local quote = commodityQuote;
				-- other results can settle first: keep waiting for the quote
				if quote == nil then return "query", app.EmptyFunction end
				if quote and quote[2] and quote[2] > 0 and quote[1] <= maxPrice then
					job.result.buyout, job.result.estimate = quote[2], nil;
				else
					C_AuctionHouse.CancelCommoditiesPurchase();
					job.result = nil;
				end
				return "done";
			end
			-- Item search results for the current variant: keep the cheapest buyout that isn't ours.
			local itemKey = job.itemKey;
			local info, buyout;
			for index=1,C_AuctionHouse.GetNumItemSearchResults(itemKey) do
				info = C_AuctionHouse.GetItemSearchResultInfo(itemKey, index);
				buyout = info and info.buyoutAmount;
				if buyout and buyout > 0 and buyout <= maxPrice and not info.containsOwnerItem and IsWantedVariant(job, info.itemLink)
					and (not job.result or buyout < job.result.buyout) then
					job.result = { auctionID = info.auctionID, buyout = buyout };
					job.foundOnKey = true;
				end
			end
			if not job.foundOnKey and not C_AuctionHouse.HasFullItemSearchResults(itemKey) and job.more < MAX_MORE then
				job.more = job.more + 1;
				return "query", function() C_AuctionHouse.RequestMoreItemSearchResults(itemKey); end;
			end
			return BuyAllBackend.NextKey(job, maxPrice);
		end,
		-- Searches the next variant, unless none of the remaining ones can beat the best buyout found so far.
		NextKey = function(job, maxPrice)
			job.keyIndex = job.keyIndex + 1;
			local key = job.keys[job.keyIndex];
			if not key or key.minPrice > maxPrice or (job.result and key.minPrice >= job.result.buyout) then
				return "done";
			end
			job.itemKey, job.more, job.foundOnKey = key.itemKey, 0, nil;
			return "query", function() C_AuctionHouse.SendSearchQuery(key.itemKey, PRICE_SORT, true); end;
		end,
		-- Returns true once bought, or "pending" while a commodity's price quote is on its way. Starting and
		-- confirming a commodity purchase both need a click, so commodities take two Buyout clicks.
		Buy = function(job)
			if job.result.commodity then
				if job.result.estimate then
					job.stage = "quote";
					commodityQuote = nil;
					C_AuctionHouse.StartCommoditiesPurchase(job.itemID, COMMODITY_QUANTITY);
					return "pending";
				end
				C_AuctionHouse.ConfirmCommoditiesPurchase(job.itemID, COMMODITY_QUANTITY);
			else
				C_AuctionHouse.PlaceBid(job.result.auctionID, job.result.buyout);
			end
			return true;
		end,
		-- Releases the price quote of a commodity that won't be bought.
		Cancel = function(job)
			if job and job.result and job.result.commodity then
				C_AuctionHouse.CancelCommoditiesPurchase();
			end
		end,
	};
end
if BuyAllBackend then
	local Backend = BuyAllBackend;
	local C_Timer_After, GetMoney, tremove = C_Timer.After, GetMoney, table.remove;
	local POPUP = "ALL_THE_THINGS_AUCTION_BUY_ALL";

	local queue, current, bought, total, running, token = {}, nil, 0, 0, false, 0;
	local eventFrame = CreateFrame("Frame");
	local ProcessNext, SearchJob;
	-- Retries of an unanswered query, and how long (seconds) to wait for an answer
	local MAX_RETRIES, WATCHDOG = 2, 6;
	-- A buyout this many times the scanned price gets a warning in the popup
	local PRICE_UP_RATIO = 1.5;

	local listening, lastQuery, waitToken = false, nil, 0;
	local function SetListening(listen)
		listening = listen;
		if not listen then waitToken = waitToken + 1; end	-- cancels the pending watchdog
		for _,event in ipairs(Backend.Events) do
			if listen then eventFrame:RegisterEvent(event) else eventFrame:UnregisterEvent(event) end
		end
	end
	local function Finish()
		local wasRunning = running;
		-- Clear the state first: hiding the popup below calls its OnHide, which must not finish again.
		running, current = false, nil;
		wipe(queue);
		SetListening(false);
		StaticPopup_Hide(POPUP);
		if wasRunning then
			app.print((L.AUCTIONS_BUY_ALL_DONE or "Buy All finished: bought %d of %d items."):format(bought, total));
		end
	end
	local function Next()
		C_Timer_After(0.3, ProcessNext);
	end
	local function ShowConfirm()
		current.handled = nil;
		local buyout = current.result.buyout;
		if buyout > GetMoney() then
			app.print((L.AUCTIONS_BUY_ALL_TOO_EXPENSIVE or "Not enough money to buy %s for %s, skipping."):format(current.link, GetCoinTextureString(buyout)));
			if Backend.Cancel then Backend.Cancel(current); end
			return Next();
		end
		local popup = StaticPopupDialogs[POPUP];
		if not popup then
			popup = {
				button1 = BUYOUT,
				button2 = L.AUCTIONS_BUY_ALL_SKIP or "Skip",
				button3 = L.AUCTIONS_BUY_ALL_STOP or "Stop",
				timeout = 0,
				whileDead = true,
				hideOnEscape = true,
				preferredIndex = 3,
				OnAccept = function(self, job)
					job.handled = true;
					-- The click on Buyout is the hardware event the purchase needs.
					local result = running and Backend.IsOpen() and Backend.Buy(job);
					if result == "pending" then
						-- Wait for the price quote, which shows the popup again with the quoted price.
						SetListening(true);
						C_Timer_After(WATCHDOG, function()
							if running and listening and current == job and job.stage == "quote" then
								SetListening(false);
								if Backend.Cancel then Backend.Cancel(job); end
								app.print((L.AUCTIONS_BUY_ALL_NO_BUYOUT or "No buyout within your Maximum Price found for %s, skipping."):format(job.link));
								Next();
							end
						end);
						return;
					end
					if result then
						bought = bought + 1;
						-- Mark the row as bought (green check) and skip it on later runs.
						local row = job.row;
						if row then
							row.trackable = true;
							row.saved = true;
							local window = app:GetWindow("Auctions", true);
							if window then window:Refresh(); end
						end
					end
					Next();
				end,
				OnCancel = function(self, job)
					job.handled = true;
					if Backend.Cancel then Backend.Cancel(job); end
					Next();
				end,
				OnAlt = function(self, job)
					job.handled = true;
					if Backend.Cancel then Backend.Cancel(job); end
					Finish();
				end,
				OnHide = function(self)
					-- Escape counts as Skip (OnCancel). Hidden without any button (e.g. replaced by another popup): stop Buy All.
					local job = self.data;
					if job and not job.handled and running then
						if Backend.Cancel then Backend.Cancel(job); end
						Finish();
					end
				end,
			};
			StaticPopupDialogs[POPUP] = popup;
		end
		-- Commodities take two popups: the first gets the server's price quote (that click starts the purchase),
		-- the second buys at the quoted price. Word both so the second one doesn't look like a repeat.
		local result, text = current.result;
		if result.estimate then
			popup.button1 = L.AUCTIONS_BUY_ALL_QUOTE_BUTTON or "Get Price";
			text = L.AUCTIONS_BUY_ALL_QUOTE or "%s is a commodity: the server has to confirm its price before you can buy it.\nCheapest: %s\n(%d of %d)";
		else
			popup.button1 = BUYOUT;
			text = result.commodity and (L.AUCTIONS_BUY_ALL_CONFIRM_QUOTED or "Price confirmed by the server.\nBuy %s\nfor %s?\n(%d of %d)")
				or L.AUCTIONS_BUY_ALL_CONFIRM or "Buy %s\nfor %s?\n(%d of %d)";
		end
		text = text:format(current.link, GetCoinTextureString(buyout), total - #queue, total);
		-- The scan can be old: the cheapest auction may be gone and the live price much higher, so call it out.
		local scanned = current.price;
		if scanned and scanned > 0 and buyout > scanned * PRICE_UP_RATIO then
			text = text .. "\n\n|cffff3333" .. (L.AUCTIONS_BUY_ALL_PRICE_UP or "Price went up: it was %s at the last scan."):format(GetCoinTextureString(scanned)) .. "|r";
		end
		popup.text = text;
		StaticPopup_Hide(POPUP);
		local dialog = StaticPopup_Show(POPUP, nil, nil, current);
		if not dialog then
			return Next();
		end
		-- Popups stack below any other visible popup (or the previous one still hiding), so pin ours
		-- to the first popup position to keep it in the same place for every item.
		dialog:ClearAllPoints();
		dialog:SetPoint("TOP", UIParent, "TOP", 0, -135);
	end
	local Query;
	-- A query can go unanswered (the server dropped it for being too soon, or the search failed).
	-- Resend it, and after a few tries skip the item so the run never stalls.
	local function Retry()
		local job = current;
		if not running or not job or not lastQuery then return end
		SetListening(false);
		token = token + 1;	-- drop any results still settling for the unanswered query
		job.retries = (job.retries or 0) + 1;
		if job.retries > MAX_RETRIES then
			app.print((L.AUCTIONS_BUY_ALL_NO_BUYOUT or "No buyout within your Maximum Price found for %s, skipping."):format(job.link or ("item:" .. job.itemID)));
			return Next();
		end
		local fn = lastQuery;
		C_Timer_After(1, function()
			if running and current == job then Query(fn); end
		end);
	end
	Query = function(fn)
		if not running then return end
		if not Backend.IsOpen() then return Finish() end
		if not Backend.CanQuery() then
			C_Timer_After(0.25, function() Query(fn) end);
			return;
		end
		SetListening(true);
		lastQuery = fn;
		fn();
		local myWait = waitToken;
		C_Timer_After(WATCHDOG, function()
			if myWait == waitToken and listening and running then Retry(); end
		end);
	end
	local function OnSettled()
		SetListening(false);
		if not running or not current then return end
		local job = current;
		local state, nextQuery = Backend.OnResults(job, GetMaximumPriceForItem(job.itemID));
		if state == "query" then
			return Query(nextQuery);
		end
		if job.result then
			return ShowConfirm();
		end
		app.print((L.AUCTIONS_BUY_ALL_NO_BUYOUT or "No buyout within your Maximum Price found for %s, skipping."):format(job.link));
		Next();
	end
	-- Retry when the server drops a query or a browse fails (modern Auction House only).
	local retryFrame = CreateFrame("Frame");
	pcall(retryFrame.RegisterEvent, retryFrame, "AUCTION_HOUSE_THROTTLED_MESSAGE_DROPPED");
	pcall(retryFrame.RegisterEvent, retryFrame, "AUCTION_HOUSE_BROWSE_FAILURE");
	retryFrame:SetScript("OnEvent", function()
		if running and listening then Retry(); end
	end);
	-- Result events fire several times while the results load, so wait until they settle.
	eventFrame:SetScript("OnEvent", function()
		waitToken = waitToken + 1;	-- results are arriving: no need for the watchdog
		token = token + 1;
		local myToken = token;
		C_Timer_After(0.3, function()
			if myToken == token then OnSettled(); end
		end);
	end);
	-- Searches for the job's item
	SearchJob = function(job)
		Query(function() Backend.Search(job) end);
	end
	ProcessNext = function()
		if not running then return end
		if not Backend.IsOpen() then return Finish() end
		current = tremove(queue, 1);
		if not current then return Finish() end
		local job = current;
		-- The search needs the item's base name (without a random suffix, so every variant matches):
		-- take it from the item cache, then the row's link, and otherwise load the item first
		-- (most items in a big list aren't cached yet).
		local name, link = GetItemInfo(job.itemID);
		job.link = job.link or link;
		if not name then
			name = job.link and job.link:match("|h%[(.+)%]|h");
		end
		if name then
			job.name = name;
			return SearchJob(job);
		end
		if not (Item and Item.CreateFromItemID) then
			return Next();
		end
		local item = Item:CreateFromItemID(job.itemID);
		local waiting = true;
		item:ContinueOnItemLoad(function()
			if not waiting or not running or current ~= job then return end
			waiting = false;
			job.name = item:GetItemName();
			job.link = item:GetItemLink() or job.link;
			if job.name then
				SearchJob(job);
			else
				Next();
			end
		end);
		-- Give up on items that never load.
		C_Timer_After(5, function()
			if waiting and running and current == job then
				waiting = false;
				app.print((L.AUCTIONS_BUY_ALL_NO_BUYOUT or "No buyout within your Maximum Price found for %s, skipping."):format(job.link or ("item:" .. job.itemID)));
				Next();
			end
		end);
	end
	-- Fills the queue with the missing appearances the Appearances list shows: the same price limits and filters,
	-- checked here instead of using the rows' visibility, which is only right once the window refreshed
	-- (like in UpdateGroup, an item which is needed as a cost isn't filtered).
	-- Returns how many candidates still wait for their vendor price, which the vendor price options need.
	local function BuildQueue(group)
		wipe(queue);
		local seen, pending = {}, 0;
		local itemID, price, maxPrice, known, sourceID, key;
		for _,o in ipairs(group.g or app.EmptyTable) do
			itemID, price = o.itemID, o.price;
			-- an item with several appearances: only buy the one of this row
			sourceID = itemID and GetVariantSources(itemID) and o.sourceID or nil;
			key = sourceID and ("s" .. sourceID) or itemID;
			-- Only things ATT tracks as collectible and still missing (some items have an appearance
			-- but aren't collectible, e.g. profession tools like the Arclight Spanner).
			if itemID and price and price > 0 and o.collectible and not o.collected and not o.saved and not seen[key] then
				maxPrice, known = GetMaximumPriceForItem(itemID);
				if price <= maxPrice then
					-- (without a vendor price the limit is the lowest it can be, so these are fine either way)
					if o.isCost or app.GroupFilter(o) then
						seen[key] = true;
						queue[#queue + 1] = { itemID = itemID, sourceID = sourceID, link = o.link, row = o, price = price };
					end
				elseif not known and price <= MaximumPrice and (o.isCost or app.GroupFilter(o)) then
					pending = pending + 1;
				end
			end
		end
		return pending;
	end
	local function BeginBuyAll()
		-- Show the same items in the list
		if AuctionsWindow then AuctionsWindow:Update(true); end
		total, bought = #queue, 0;
		if total < 1 then
			running = false;
			app.print(L.AUCTIONS_BUY_ALL_NOTHING or "There are no uncollected appearances within your Maximum Price to buy.");
			return;
		end
		-- Ask the game to load every queued item now: most of a big list isn't cached, and loading each one only
		-- when its turn comes made the end of a long run crawl (each wait up to 5 seconds)
		local RequestLoad = C_Item and C_Item.RequestLoadItemDataByID;
		if RequestLoad then
			for i=1,#queue do
				pcall(RequestLoad, queue[i].itemID);
			end
		end
		running = true;
		ProcessNext();
	end
	-- Buy All waits for missing vendor prices as long as they keep arriving, and starts without the rest once none did for
	-- PRICE_WAIT seconds (some items never load). While waiting, it says how many are left every PRICE_WAIT seconds.
	local PRICE_WAIT, PRICE_WAIT_STEP = 10, 0.5;
	StartBuyAll = function(group)
		if running then
			app.print(L.AUCTIONS_BUY_ALL_RUNNING or "Buy All is already running.");
			return;
		end
		if not Backend.IsOpen() then
			app.print(L.AUCTIONS_BUY_ALL_OPEN_AH or "Open the Auction House to use Buy All.");
			return;
		end
		-- Items whose vendor price isn't loaded yet aren't in the list until it loads (the window then refreshes),
		-- so wait for those first: Buy All must only buy what the list shows.
		local pending = BuildQueue(group);
		if pending < 1 then return BeginBuyAll(); end
		running = true;
		local function PrintLoading()
			app.print((rawget(L, "AUCTIONS_BUY_ALL_LOADING") or "Loading the vendor prices of %d items first..."):format(pending));
		end
		PrintLoading();
		-- waited: seconds since the last price arrived, sincePrint: seconds since the last message
		local waited, sincePrint, lastPending = 0, 0, pending;
		local function Wait()
			if not running then return end
			if not Backend.IsOpen() then return Finish() end
			waited, sincePrint = waited + PRICE_WAIT_STEP, sincePrint + PRICE_WAIT_STEP;
			pending = BuildQueue(group);
			if pending ~= lastPending then
				waited, lastPending = 0, pending;
			end
			if pending > 0 and waited < PRICE_WAIT then
				if sincePrint >= PRICE_WAIT then
					sincePrint = 0;
					PrintLoading();
				end
				return C_Timer_After(PRICE_WAIT_STEP, Wait);
			end
			BeginBuyAll();
		end
		C_Timer_After(PRICE_WAIT_STEP, Wait);
	end
	-- Stop if the Auction House closes mid-run.
	local closer = CreateFrame("Frame");
	pcall(closer.RegisterEvent, closer, "AUCTION_HOUSE_CLOSED");
	closer:SetScript("OnEvent", function()
		if running then Finish(); end
	end);
end

do	-- Auction Item Type
	local KEY = "itemID"
	-- Only update an Auction Item if it's within the price limits
	-- Learned appearances which are still needed as a cost for something else are listed under Miscellaneous (a second
	-- Auction Item with 'learnedCost') instead of Appearances ('isAppearance'), which is about what is left to learn.
	-- Hidden rows need visible = false: a nil reads the wrapped database entry's own visibility, which is true for a cost.
	local function OnUpdateAuctionItem(t, parent, UpdateGroup)
		if t.price > GetMaximumPriceForItem(t.itemID) then
			t.visible = false
			return true
		end
		if t.learnedCost then
			if t.collected and t.isCost then return end
			t.visible = false
			return true
		end
		if t.isAppearance and t.isCost and t.collected and not app.CollectedItemVisibilityFilter(t) then
			-- still counts toward the progress of Appearances
			if UpdateGroup then UpdateGroup(t, parent) end
			t.visible = false
			return true
		end
	end
	local function SummaryForAuctionItem(t)
		return t.price and GetCoinTextureString(t.price) or ""
	end
	-- Wraps the given Type Object as an Auction Item, allowing altered functionality representing this being an Auction result
	local CreateAuctionItem = app.CreateClass("AuctionItem", KEY, {
		IsClassIsolated = true,
		ImportFrom = "Item",
		ImportFields = { "link", "AsyncRefreshFunc" },
		OnClick = function() return OnClickForAuctionItem end,
		summaryText = function(t)
			local summary = app.GetProgressTextForRow(t).." "..SummaryForAuctionItem(t)
			t.summaryText = summary
			return summary
		end,
		-- only update if it meets the MaxPrice threshold
		OnUpdate = function(t) return OnUpdateAuctionItem end,
		-- ignore some other fields that don't make sense for auctions
		g = app.EmptyFunction,
		costCollectibles = app.EmptyFunction,
		collectibleAsCost = app.EmptyFunction,
		costsCount = app.EmptyFunction,
	})
	app.CreateAuctionItem = function(t, price)
		local c = app.WrapObject(CreateAuctionItem(t[KEY]), t)
		c.price = price or 0
		return c
	end
end
if app.IsRetail or app.IsForever then
	app.AddEventHandler("OnStartup", function()
		-- Retail now uses a Tab system which tries to share with other addons, so we don't allow auto-show here anymore
		app.Settings:SetTooltipSetting("Auto:AuctionList", false)
	end)
end

app:CreateWindow("Auctions", {
	SettingsGroup = "Progress",
	Commands = { "attauctions" },
	TooltipAnchor = "ANCHOR_RIGHT",
	IgnoreQuestUpdates = true,
	Preload = true,
	Defaults = {
		movable = false,
	},
	OnInit = function(self, handlers)
		AuctionsWindow = self;
		-- Rebuilds the list from the auction data
		local function RebuildList()
			wipe(self.data.g);
			self:Update(true);
		end
		local function ProcessAuctions()
			ScanStartedAt = nil;
			pcall(self.UnregisterEvent, self, "AUCTION_ITEM_LIST_UPDATE");
			pcall(self.UnregisterEvent, self, "REPLICATE_ITEM_LIST_UPDATE");
			local beginTime = debugprofilestop();
			ReceiveAuctions(function(count)
				app.print(format("Scanned %d auctions in %d milliseconds", count, debugprofilestop()-beginTime));

				-- Write back the valid auction data to saved variables.
				AllTheThingsAuctionData = auctionData;
				AllTheThingsAD.AuctionVariants = auctionVariants;
				RebuildList();
			end, RebuildList);
		end
		handlers.AUCTION_ITEM_LIST_UPDATE = ProcessAuctions;
		handlers.REPLICATE_ITEM_LIST_UPDATE = ProcessAuctions;
		-- Only visible windows are updated when something is collected or removed, and auctions are usually learned at the
		-- mailbox or a vendor, with the Auction House closed: have the list updated in full the next time it is shown
		local function UpdateOnNextShow()
			if not self:IsVisible() then self.HasPendingUpdate = true; end
		end
		self:AddEventHandler("OnThingCollected", UpdateOnNextShow);
		self:AddEventHandler("OnThingRemoved", UpdateOnNextShow);
		-- Closing the Auction House before the scan data arrives loses the scan (and its cooldown): say so
		local scanCloser = CreateFrame("Frame");
		pcall(scanCloser.RegisterEvent, scanCloser, "AUCTION_HOUSE_CLOSED");
		scanCloser:SetScript("OnEvent", function()
			if ScanStartedAt then
				ScanStartedAt = nil;
				app.print(L.AUCTIONS_SCAN_INTERRUPTED or "The Auction House was closed before the scan data arrived, so the scan may not finish. A new Full Scan is only allowed 15 minutes later.");
				self:Refresh();
			end
		end);
		handlers.ADDON_LOADED = function(self, addonName)
			if addonName == "Blizzard_AuctionUI" or addonName == "Blizzard_AuctionHouseUI" then
				self:SetParent(AuctionHouseFrame or AuctionFrame);
				self:UnregisterEvent("ADDON_LOADED");
				self:UpdatePosition();
			end
		end
		self:RegisterEvent("ADDON_LOADED");
		self.UpdatePosition = function(self)
			local auctionFrame = AuctionHouseFrame or AuctionFrame;
			if auctionFrame and not auctionFrame.__ATTSETUP then
				local origHide, origShow = auctionFrame.Hide, auctionFrame.Show;
				auctionFrame.__ATTSETUP = true;
				auctionFrame.Hide = function(...)
					origHide(...);
					self:UpdatePosition();
				end
				auctionFrame.Show = function(...)
					origShow(...);
					self:UpdatePosition();
				end
				if SideDressUpFrame and not SideDressUpFrame.__ATTSETUP then
					local origHide, origShow = SideDressUpFrame.Hide, SideDressUpFrame.Show;
					SideDressUpFrame.__ATTSETUP = true;
					SideDressUpFrame.Hide = function(...)
						origHide(...);
						self:UpdatePosition();
					end
					SideDressUpFrame.Show = function(...)
						origShow(...);
						self:UpdatePosition();
					end
				end
			end
			if auctionFrame and auctionFrame:IsShown() then
				local width = self:GetWidth();
				self:ClearAllPoints();
				if AuctionHouseFrame then
					self:SetPoint("TOP", auctionFrame, "TOP", 0, 0);
					self:SetPoint("BOTTOM", auctionFrame, "BOTTOM", 0, 0);
				else
					self:SetPoint("TOP", auctionFrame, "TOP", 0, -12);
					self:SetPoint("BOTTOM", auctionFrame, "BOTTOM", 0, 10);
				end
				if SideDressUpFrame then
					if SideDressUpFrame:IsShown() then
						self:SetPoint("LEFT", SideDressUpFrame, "RIGHT", 0, 0);
					else
						self:SetPoint("LEFT", auctionFrame, "RIGHT", 0, 0);
					end
				end
				self:SetWidth(width);
				if app.Settings:GetTooltipSetting("Auto:AuctionList") and app.IsClassic then
					self:Show();
				elseif AuctionHouseFrameTabSideBar and (app.IsRetail or app.IsForever) then
					AuctionHouseFrameTabSideBar:ClearAllPoints()
					AuctionHouseFrameTabSideBar:SetPoint("TOPLEFT", AuctionHouseFrame, "TOPRIGHT")
					AuctionHouseFrameTabSideBar:SetPoint("BOTTOMLEFT", AuctionHouseFrame, "BOTTOMRIGHT")
				end

				if (app.IsRetail or app.IsForever) and not app.Settings:GetTooltipSetting("Show:AuctionTab") then
					-- The player turned the Auction Module tab off: hide it (and the module) completely
					self:Hide()
					if app.AuctionHouseTab then
						app.AuctionHouseTab:SetChecked(false)
						app.AuctionHouseTab:Hide()
					end
					if AuctionHouseFrameTabSideBar and AuctionHouseFrameTabSideBar.selTab == 1 then
						AuctionHouseFrameTabSideBar.selTab = 0
					end
				elseif app.IsRetail or app.IsForever then
					self:SetResizable(false)
					self:SetWidth(350)
					self.CloseButton:Disable()	-- Hiding would be better, but it reasserts itself too often for that
					self:Hide()

					if not AuctionHouseFrameTabSideBar then	-- This runs in other addons as well, to create the shared parent frame
						AuctionHouseFrameTabSideBar = CreateFrame("Frame", nil, AuctionHouseFrame, "")
						AuctionHouseFrameTabSideBar:SetWidth(1)
						AuctionHouseFrameTabSideBar:SetPoint("TOPLEFT", AuctionHouseFrame, "TOPRIGHT")
						AuctionHouseFrameTabSideBar:SetPoint("BOTTOMLEFT", AuctionHouseFrame, "BOTTOMRIGHT")
						AuctionHouseFrameTabSideBar.Tabs = {}
						AuctionHouseFrameTabSideBar.selTab = 0
					end

					if not app.AuctionHouseTab then
						app.AuctionHouseTab = CreateFrame("Frame", nil, AuctionHouseFrameTabSideBar, "AllTheThings_Tab")
						app.AuctionHouseTab:SetPoint("TOPLEFT", AuctionHouseFrameTabSideBar, "TOPRIGHT", -2, -52)
						AuctionHouseFrameTabSideBar.Tabs[#AuctionHouseFrameTabSideBar.Tabs + 1] = app.AuctionHouseTab
					end
					app.AuctionHouseTab:Show()

					local function toggleAHTab()
						local newState = not self:IsShown()
						app.AuctionHouseTab:SetChecked(newState)
						app.AuctionHouseTab.Icon:SetTexture("Interface\\Addons\\AllTheThings\\assets\\logo_32x32")
						app.AuctionHouseTab.Icon:SetSize(24, 24)

						AuctionHouseFrameTabSideBar:ClearAllPoints()
						if newState then
							for i = 1, #AuctionHouseFrameTabSideBar.Tabs do
								if AuctionHouseFrameTabSideBar.selTab == i and i ~= 1 then
									AuctionHouseFrameTabSideBar.Tabs[i]:GetScript("OnMouseUp")(AuctionHouseFrameTabSideBar.Tabs[i])
								end
							end
							AuctionHouseFrameTabSideBar.selTab = 1
							self:SetVisible(true)

							AuctionHouseFrameTabSideBar:SetPoint("TOPLEFT", self, "TOPRIGHT")
							AuctionHouseFrameTabSideBar:SetPoint("BOTTOMLEFT", self, "BOTTOMRIGHT")
						else
							AuctionHouseFrameTabSideBar.selTab = 0
							self:SetVisible(false)

							AuctionHouseFrameTabSideBar:SetPoint("TOPLEFT", AuctionHouseFrame, "TOPRIGHT")
							AuctionHouseFrameTabSideBar:SetPoint("BOTTOMLEFT", AuctionHouseFrame, "BOTTOMRIGHT")
						end
					end
					app.AuctionHouseTab:SetCustomOnMouseUpHandler(toggleAHTab)
					app.AuctionHouseTab:SetChecked(false)
					app.AuctionHouseTab.Icon:SetTexture("Interface\\Addons\\AllTheThings\\assets\\logo_32x32")
					app.AuctionHouseTab.Icon:SetSize(24, 24)

					if not app.CreatedTabAuction then
						AuctionHouseFrame:HookScript("OnHide", function()
							-- AuctionHouseFrameTabSideBar:ClearAllPoints()
							-- AuctionHouseFrameTabSideBar:SetPoint("TOPLEFT", AuctionHouseFrame, "TOPRIGHT")
							-- AuctionHouseFrameTabSideBar:SetPoint("BOTTOMLEFT", AuctionHouseFrame, "BOTTOMRIGHT")
							AuctionHouseFrameTabSideBar.selTab = 0
							app.AuctionHouseTab:SetChecked(false)
							app.AuctionHouseTab.Icon:SetTexture("Interface\\Addons\\AllTheThings\\assets\\logo_32x32")
							app.AuctionHouseTab.Icon:SetSize(24, 24)
							self:Hide()
						end)

						app.CreatedTabAuction = true
					end
				end
			else
				self:Hide();
			end
		end
		self:SetMovable(false);
		self:SetData(app.CreateRawText(L.AUCTION_MODULE, {
			icon = 133784,
			description = L.AUCTIONS_TOOLTIP,
			SortType = "name",
			visible = true,
			expanded = true,
			back = 1,
			indent = 0,
			g = { },
			metas = { },
			options = {
				setmetatable({
					clickText = L.AUCTIONS_SCAN_CLICK_TEXT,
					clickDescription = L.AUCTIONS_SCAN_CLICK_DESC,
					scanningText = L.AUCTIONS_SCAN_COOLDOWN_TEXT,
					scanningDescription = L.AUCTIONS_SCAN_COOLDOWN_DESC,
					SortPriority = 1,
					icon = 132089,
					OnClick = function(row, button)
						return row.ref:StartScan(row);
					end,
					StartScan = function(ref, row)
						if ref.scanning then
							app.print("Scan already in progress. Please wait!");
							return;
						end
						if AucAdvanced and AucAdvanced.API then AucAdvanced.API.CompatibilityMode(1, ""); end

						if CanFullScan() then
							-- Clear out the old scan data.
							app.print(L.AUCTIONS_SCAN_STARTED or "Full Scan started: retrieving the scan data from the server can take a minute. Keep the Auction House open until it finishes!");
							wipe(self.data.g);
							wipe(auctionData);
							wipe(auctionVariants);
							self:Update(true);

							-- Register for the event and send the query.
							RunFullScan(self);
							ScanStartedAt = time();

							-- Update the Scan Button State
							row:StartATTCoroutine("UpdateScanButton", function()
								repeat
									if CanFullScan() then
										if ref.scanning then
											ref.scanning = nil;
											self:Refresh();
										end
										return true;
									else
										if not ref.scanning or ScanStartedAt then
											-- keeps the elapsed time ticking while the scan data is on its way
											ref.scanning = true;
											self:Refresh();
										end
										for i=0,60,1 do coroutine.yield(); end
									end
								until not ref.scanning;
							end);
						else
							app.print("Full Scan is still on Cooldown. Try again later.");
						end
					end,
					OnSetVisibility = app.ReturnTrue,
				}, { __index = function(t, key)
					if key == "info" then
						if ScanStartedAt then
							return app.CreateRawText((L.AUCTIONS_SCAN_IN_PROGRESS_TEXT or "Retrieving Scan Data... %ds"):format(time() - ScanStartedAt), {
								description = L.AUCTIONS_SCAN_IN_PROGRESS_DESC or "The server is sending the Full Scan. Keep the Auction House open until it finishes: closing it cancels the scan, and a new Full Scan is only allowed 15 minutes later.",
								trackable = true,
								saved = false,
							});
						elseif CanFullScan() then
							return app.CreateRawText(t.clickText, {
								description = t.clickDescription,
								trackable = nil,
								saved = nil,
							});
						else
							return app.CreateRawText(t.scanningText, {
								description = t.scanningDescription,
								trackable = true,
								saved = false,
							});
						end
					end
					return t.info[key];
				end}),
				app.CreateRawText(L.AUCTIONS_CLEAR_DATA, {
					description = L.AUCTIONS_CLEAR_CACHE_DESC,
					SortPriority = 1.1,
					icon = 132089,
					OnClick = function(row, button)
						wipe(self.data.g);
						wipe(auctionData);
						wipe(auctionVariants);
						self:Update(true);
						return true;
					end,
					OnUpdate = function(data)
						-- Determine if anything is cached in the Auction Data.
						data.visible = next(auctionData) ~= nil
						return true;
					end,
				}),
				app.CreateRawText(L.TOGGLE_DEBUG_MODE, {
					icon = 134932,
					description = L.AUCTIONS_DEBUG_MODE_DESC,
					SortPriority = 1.2,
					OnClick = function()
						app.Settings:ToggleDebugMode();
					end,
					OnUpdate = function(data)
						data.visible = true;
						if app.MODE_DEBUG then
							-- Novaplane made me do it
							data.trackable = true;
							data.saved = true;
						else
							data.trackable = nil;
							data.saved = nil;
						end
						return true;
					end,
				}),
				app.CreateRawText(L.TOGGLE_ACCOUNT_MODE, {
					icon = 133733,
					description = L.ACCOUNT_MODE_TOOLTIP,
					SortPriority = 1.3,
					OnClick = function()
						app.Settings:ToggleAccountMode();
					end,
					OnUpdate = function(data)
						if app.MODE_DEBUG then
							data.visible = false;
						else
							data.visible = true;
							if app.MODE_ACCOUNT then
								data.trackable = true;
								data.saved = true;
							else
								data.trackable = nil;
								data.saved = nil;
							end
						end
						return true;
					end,
				}),
				app.CreateRawText(L.TOGGLE_FACTION_MODE, {
					icon = 134932,
					description = L.AUCTIONS_FACTION_MODE_DESC,
					SortPriority = 1.4,
					OnClick = function()
						app.Settings:ToggleFactionMode();
					end,
					OnUpdate = function(data)
						if app.MODE_DEBUG or not app.MODE_ACCOUNT then
							data.visible = false;
						else
							data.visible = true;
							if app.Settings:Get("FactionMode") then
								data.trackable = true;
								data.saved = true;
							else
								data.trackable = nil;
								data.saved = nil;
							end
						end
						return true;
					end,
				}),
				app.CreateRawText(L.AUCTIONS_MAXIMUM_PRICE, {
					icon = 133784,
					description = L.AUCTIONS_MAX_PRICE_DESC,
					visible = true,
					SortPriority = 1.5,
					OnClick = function(row, button)
						app:ShowPopupDialogWithEditBox(L.AUCTIONS_MAX_PRICE_POPUP, MaximumPrice == GoldCap and "cap" or FormatMoney(MaximumPrice), function(cmd)
							ParseCommand(self, cmd);
						end);
						return true;
					end,
					OnUpdate = function(data)
						data.summaryText = MaximumPrice == GoldCap and L.AUCTIONS_NO_LIMIT or GetCoinTextureString(MaximumPrice);
						return app.AlwaysShowUpdate(data);
					end,
				}),
				app.CreateRawText(L.AUCTIONS_MAXIMUM_ABOVE_VENDOR, {
					icon = 133785,
					description = L.AUCTIONS_MAX_ABOVE_VENDOR_DESC,
					visible = true,
					SortPriority = 1.6,
					OnClick = function(row, button)
						local current = MaximumAboveVendor == GoldCap and "cap" or FormatMoney(MaximumAboveVendor);
						app:ShowPopupDialogWithEditBox(L.AUCTIONS_MAX_ABOVE_VENDOR_POPUP, current, function(cmd)
							ParseAboveVendorCommand(self, cmd);
						end);
						return true;
					end,
					OnUpdate = function(data)
						data.summaryText = MaximumAboveVendor == GoldCap and L.AUCTIONS_NO_LIMIT or GetCoinTextureString(MaximumAboveVendor);
						return app.AlwaysShowUpdate(data);
					end,
				}),
				app.CreateRawText(rawget(L, "AUCTIONS_HIDE_OVERPRICED_VENDOR_ITEMS") or "Hide Overpriced Vendor Items", {
					icon = 133784,
					description = rawget(L, "AUCTIONS_HIDE_OVERPRICED_VENDOR_ITEMS_DESC")
						or "Hide auctions of items a vendor sells for gold when they cost more than at the vendor. Buy All skips them too.\n\nThe vendor's price is estimated from the item's sell price. Items with limited stock or other requirements, such as reputation, stay listed.",
					SortPriority = 1.7,
					OnClick = function(row, button)
						HideOverpricedVendorItems = not HideOverpricedVendorItems or nil;
						wipe(SoldByVendor);
						self:Update(true);
						return true;
					end,
					OnUpdate = function(data)
						data.trackable = HideOverpricedVendorItems;
						data.saved = HideOverpricedVendorItems;
						return app.AlwaysShowUpdate(data);
					end,
				}),
				app.CreateRawText(L.ACHIEVEMENT, {	-- Achievements
					Metas = { "Achievement", "AchievementCriteria" },
					icon = app.asset("Category_Achievements"),
					description = L.AUCTIONS_ITEMS_FOR_ACHIEVEMENTS_DESC,
					SortPriority = 2,
				}),
				app.CreateRawText(L.APPEARANCES, {	-- Appearances
					Metas = { "ItemWithAppearance", "ItemAsTransmog", "SimpleItemAsTransmog" },
					icon = 135349,
					description = L.AUCTIONS_APPEARANCES_DESC,
					SortPriority = 2,
					BuyAll = true,
				}),
				app.CreateFilter(101, {	-- Battle Pets
					Metas = { "BattlePetWithItem", "Species" },
					description = L.AUCTIONS_BATTLE_PETS_DESC,
					SortPriority = 2,
				}),
				app.CreateRawText(CHARACTER, {	-- Character
					icon = app.asset("Category_ItemSets"),
					Metas = { "CharacterUnlockQuestItem", "CharacterUnlockSpellItem" },
					description = L.AUCTIONS_SPELLS_DESC,
					SortPriority = 2,
				}),
				app.CreateRawText(L.FACTIONS, {	-- Factions
					Metas = { "ItemWithFaction" },
					icon = app.asset("Category_Factions"),
					description = L.AUCTIONS_REPUTATION_DESC,
					SortPriority = 2,
				}),
				app.CreateFilter(100, {	-- Mounts
					Metas = { "MountWithItem" },
					description = L.ALL_THE_MOUNTS_DESC,
					SortPriority = 2,
				}),
				app.CreateRawText(L.AUCTIONS_MATERIALS, {	-- Materials
					Metas = { "Material" },
					icon = 132856,
					description = L.ALL_THE_REAGENTS_DESC,
					SortPriority = 2,
				}),
				app.CreateRawText(L.AUCTIONS_MISCELLANEOUS, {	-- Miscellaneous
					Metas = { "Item", "SimpleItem" },
					icon = 132595,
					description = L.AUCTIONS_OTHER_ITEMS_DESC,
					SortPriority = 2,
				}),
				app.CreateRawText(INVTYPE_PROFESSION_GEAR, {
					Metas = { "ProfessionGear" },
					icon = app.IsRetail and 7427775 or 136241,	-- the retail icon is missing from older clients
					SortPriority = 2,
				}),
				app.CreateCustomHeader(app.HeaderConstants.QUESTS, {	-- Quest
					Metas = { "ItemAsHQT" },
					description = L.AUCTIONS_QUEST_ITEMS_DESC,
					SortPriority = 2,
				}),
				app.CreateFilter(200, {	-- Recipes
					Metas = { "RecipeWithItem" },
					description = L.ALL_THE_RECIPES_DESC,
					SortPriority = 2,
				}),
				app.CreateRawText(rawget(L, "AUCTIONS_UNSOURCED") or "Unsourced", {	-- Unsourced
					Metas = { "Unsourced" },
					icon = app.asset("WindowIcon_Unsorted"),
					Export = true,
					description = rawget(L, "AUCTIONS_UNSOURCED_DESC") or "Items on the Auction House that have no source in the ATT database yet. If one of them is collectible, please report it to the ATT Discord so it can be sourced.",
					SortPriority = 3,
				}),
				app.CreateRawText(L.TOYS, {	-- Toys
					Metas = { "Toy", "ToyEventually" },
					icon = 133015,
					description = L.AUCTIONS_TOYS_DESC,
					SortPriority = 2,
				}),
				app.CreateRawText(L.AUCTIONS_LEGACY, {	-- Legacy
					Metas = { "legacyID" },
					icon = 135331,
					description = L.AUCTIONS_REMOVED_ITEMS_DESC,
					SortPriority = 100000,
					OnUpdate = function(data)
						local rawSettings = app.Settings:GetRawSettings("Unobtainable");
						oldLegacyFilter = rawSettings[2];
						rawSettings[2] = true;
					end,
				}),
				app.CreateRawText(L.AUCTIONS_LEGACY_CLEANER, {	-- Legacy Cleaner
					icon = 135331,
					SortPriority = 100001,
					OnUpdate = function(data)
						app.Settings:GetRawSettings("Unobtainable")[2] = oldLegacyFilter;
					end,
				})
			},
			OnUpdate = function(data)
				local g = data.g;
				if #g < 1 then
					for i,option in ipairs(data.options) do
						option.g = {};
						g[#g+1] = option
						if option.Metas then
							for j,meta in ipairs(option.Metas) do
								data.metas[meta] = option;
							end
						end
					end

					-- Determine if anything is cached in the Auction Data.
					if next(auctionData) then
						-- Search the ATT Database for information related to the auction links (items, species, etc)
						local searchResultsByKey = {}
						local key, keys, value
						-- Adds what ATT knows about an auctioned item (searchResult, or nil) to the category of its type
						local function AddResult(itemID, price, searchResult)
							-- items the DB doesn't know at all get their own category: items used by quests (objective providers,
							-- quest starters, provided quest items, costs) are known even without a source of their own,
							-- and known reagents stay under Materials
							local unsourced
							if not searchResult then
								local used = app.SearchForField("itemIDAsCost", itemID)
								if not (used and #used > 0) then used = app.SearchForField("qItemID", itemID) end
								unsourced = not (used and #used > 0) and not (AllTheThingsAD.Reagents and AllTheThingsAD.Reagents[itemID])
							end
							if not searchResult then
								searchResult = app.CreateItem(itemID)
							end
							key = searchResult.key;
							local __type = unsourced and "Unsourced" or searchResult.__type or key;
							if key == "npcID" and searchResult.itemID then
								key = "itemID";
							end
							if key == "itemID" and searchResult.sourceID then
								key = "sourceID";
							end
							if key == "sourceID" and searchResult.requireSkill then
								__type = "ProfessionGear"
							end
							value = searchResult[key];

							if searchResult.u and (searchResult.u == 1 or searchResult.u == 2) then
								value = value .. "_" .. searchResult.u;
								__type = "legacyID";
							end

							-- Make sure that the key type is represented.
							keys = searchResultsByKey[__type];
							if not keys then
								keys = {};
								searchResultsByKey[__type] = keys;
							end

							-- First time this key value was used.
							if not keys[value] then
								local auctionItem = app.CreateAuctionItem(searchResult, tonumber(price))
								keys[value] = auctionItem
								local option = data.metas[__type]
								if option and option.BuyAll then
									auctionItem.isAppearance = true
									-- used as a cost: also list it under Miscellaneous, where it only shows once its appearance is learned
									local usedAsCost = app.SearchForField("itemIDAsCost", itemID)
									if usedAsCost and #usedAsCost > 0 then
										local costItem = app.CreateAuctionItem(searchResult, tonumber(price))
										costItem.learnedCost = true
										costItem.skipParentTotal = true
										local costItems = searchResultsByKey.Item
										if not costItems then
											costItems = {}
											searchResultsByKey.Item = costItems
										end
										costItems["cost" .. value] = costItem
									end
								end
							end
						end
						local variants
						for itemID,price in pairs(auctionData) do
							variants = auctionVariants[itemID]
							if variants then
								-- several appearances share the itemID: one row for each one that is for sale
								for sourceID,variantPrice in pairs(variants) do
									AddResult(itemID, variantPrice, app.SearchForObject("sourceID", sourceID, "field"))
								end
							else
								AddResult(itemID, price, app.SearchForObject("itemID", itemID, "field"))
							end
						end

						-- Process the Non-Collectible Items for Materials (Reagents)
						local reagentCache = AllTheThingsAD.Reagents;
						if not reagentCache then
							reagentCache = {};
							AllTheThingsAD.Reagents = reagentCache;
						end
						if reagentCache and searchResultsByKey.SimpleItem then
							local cachedItems = searchResultsByKey.SimpleItem;
							searchResultsByKey.SimpleItem = {};
							searchResultsByKey.Material = {};
							for itemID,entry in pairs(cachedItems) do
								if reagentCache[itemID] then
									searchResultsByKey.Material[itemID] = entry;
									if not entry.g then entry.g = {}; end
									for itemID2,count in pairs(reagentCache[itemID][2]) do
										local searchResults = app.SearchForField("itemID", itemID2);
										if searchResults and #searchResults > 0 then
											local craftedItem = app.CloneClassInstance(searchResults[1]);
											craftedItem.OnClick = OnClickForAuctionItem;
											entry.g[#entry.g+1] = craftedItem
										end
									end
								else
									-- Push it back into the itemID table
									searchResultsByKey.SimpleItem[itemID] = entry;
								end
							end
						end

						-- Display Test for Raw Data + Filtering
						-- (several keys can share one option, e.g. Appearances, so only wipe each option once)
						local wiped = {}
						for key, searchResults in pairs(searchResultsByKey) do
							local subdata = self.data.metas[key];
							if subdata then
								if not wiped[subdata] then
									wipe(subdata.g)
									wiped[subdata] = true
								end
							else
								subdata = app.CreateRawText(key, {
									text = key,
									Metas = { key },
									description = L.AUCTIONS_CONTAINER_DESC:format(key),
									SortPriority = 2,
									g = {},
								});
								self.data.metas[key] = subdata;
								g[#g + 1] = subdata
							end
							local subdatag = subdata.g
							for _,j in pairs(searchResults) do
								subdatag[#subdatag + 1] = j
							end
							app.Sort(subdatag, SortByPrice)
						end

						-- Export row at the top of Unsourced: copyable i(itemID) lines to check and source them
						for _,option in ipairs(data.options) do
							if option.Export and #option.g > 0 then
								tinsert(option.g, 1, app.CreateRawText(L.AUCTIONS_EXPORT or "Export", {
									icon = 133734,
									description = L.AUCTIONS_EXPORT_DESC or "Opens a copyable list of the item IDs and names in this category.",
									OnClick = function(row, button)
										local items, lines = {}, {}
										for _,entry in ipairs(option.g) do
											local itemID = entry.itemID
											if itemID and not items[itemID] then
												items[itemID] = entry.name or GetItemInfo(itemID) or ("Item #" .. itemID)
												lines[#lines + 1] = itemID
											end
										end
										table.sort(lines)
										for i,itemID in ipairs(lines) do
											lines[i] = "i(" .. itemID .. "),\t-- " .. items[itemID]
										end
										app:ShowPopupDialogWithMultiLineEditBox(table.concat(lines, "\n"), nil, (rawget(L, "AUCTIONS_UNSOURCED") or "Unsourced") .. " (" .. #lines .. ")")
										return true
									end,
									OnUpdate = app.AlwaysShowUpdate,
								}));
							end
						end

						-- Buy All row at the top of Appearances (Classic Auction House only)
						if StartBuyAll then
							for _,option in ipairs(data.options) do
								if option.BuyAll and #option.g > 0 then
									tinsert(option.g, 1, app.CreateRawText(L.AUCTIONS_BUY_ALL or "Buy All", {
										icon = 133785,
										description = L.AUCTIONS_BUY_ALL_DESC or "Searches the Auction House for each uncollected appearance listed below (up to your Maximum Price) and offers the cheapest buyout for each one. Every purchase asks for confirmation first. Bid-only auctions and your own auctions are skipped.",
										OnClick = function(row, button)
											StartBuyAll(option);
											return true;
										end,
										OnUpdate = app.AlwaysShowUpdate,
									}));
								end
							end
						end
					else
						tinsert(g, app.CreateRawText(L.AUCTIONS_NO_DATA, {
							SortPriority = 99999,
						}));
					end
					app.AssignChildren(self.data)
				end
			end,
		}));
		self.VisibilityFilter = function(t)
			local price = t.price
			if not price or price <= GetMaximumPriceForItem(t.itemID) then return app.VisibilityFilter(t) end
		end
		if rawget(app.HeaderConstants, "MOUNT_MODS") then
			tinsert(self.data.options, app.CreateCustomHeader(app.HeaderConstants.MOUNT_MODS, {	-- Mount Mods
				Metas = { "MountMod" },
				description = L.AUCTIONS_MOUNT_MODS_DESC,
				SortPriority = 2,
			}));
		end
		if app.GameBuildVersion >= 70000 then
			tinsert(self.data.options, app.CreateFilter(103, {	-- Illusions
				Metas = { "IllusionWithItem" },
				description = L.AUCTIONS_ILLUSIONS_DESC,
				SortPriority = 2,
			}));
		end
		if app.GameBuildVersion > 110000 then
			tinsert(self.data.options, app.CreateRawText(L.DECOR, {	-- Decor
				Metas = { "Decor" },
				icon = app.asset("Category_Housing"),
				description = L.AUCTIONS_DECOR_DESC,
				SortPriority = 2,
			}));
		end
		-- If we have left over auction data from previous, then use it.
		if AllTheThingsAuctionData then
			auctionData = AllTheThingsAuctionData;
		end
		auctionVariants = AllTheThingsAD and AllTheThingsAD.AuctionVariants or auctionVariants;
		self:UpdatePosition();
	end,
	OnLoad = function(self, settings)
		-- If we have left over auction data from previous, then use it.
		if AllTheThingsAuctionData then
			auctionData = AllTheThingsAuctionData;
		end
		auctionVariants = AllTheThingsAD and AllTheThingsAD.AuctionVariants or auctionVariants;
		if settings.LastCmd then
			ParseCommand(self, settings.LastCmd, true);
		end
		MaximumAboveVendor = settings.MaximumAboveVendor or GoldCap;
		HideOverpricedVendorItems = settings.HideOverpricedVendorItems or nil;
	end,
	OnSave = function(self, settings)
		settings.LastCmd = LastCmd;
		-- Saved in copper, 0 included; no limit is saved as nothing
		settings.MaximumAboveVendor = MaximumAboveVendor < GoldCap and MaximumAboveVendor or nil;
		settings.HideOverpricedVendorItems = HideOverpricedVendorItems;
	end,
	OnRebuild = function(self)
		self:UpdatePosition();
	end,
	OnShow = function(self)
		ParseCommand(self, LastCmd);
	end,
});
