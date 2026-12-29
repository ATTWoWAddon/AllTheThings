-- Tooltip Module
local _, app = ...;
local L = app.L;

-- WoW API Cache
local GetItemInfo = app.WOWAPI.GetItemInfo;
local GetItemID = app.WOWAPI.GetItemID;
local issecretvalue = app.WOWAPI.issecretvalue;

-- Concepts:
-- Encapsulates the functionality for interacting with and hooking into game Tooltips

-- Global locals
local ipairs, pairs, InCombatLockdown, pcall, tostring, tonumber, math_sqrt, GameTooltip, table_concat
	= ipairs, pairs, InCombatLockdown, pcall, tostring, tonumber, math.sqrt, GameTooltip, table.concat

local timeFormatter = CreateFromMixins(SecondsFormatterMixin);
timeFormatter:Init(1, SecondsFormatter.Abbreviation.Truncate);

-- App locals
local GetRelativeValue, SearchForField, SearchForObject = app.GetRelativeValue, app.SearchForField, app.SearchForObject
local distance = app.distance
local EachCoord = app.EachCoord
local Callback = app.CallbackHandlers.Callback
local function CleanColor(text)
	return text:gsub("|c%x%x%x%x%x%x%x%x",""):gsub("|r","")
end

-- Module locals (can be set via OnLoad if they do not change during Session but are not yet defined)
local SearchForLink, GetPlayerPosition

-- Object Name Lookups
local objectNamesToIDs = {};
local function OnLoad_CacheObjectNames()
	local o
	for objectID,name in pairs(app.ObjectNames) do
		name = name:lower()
		o = objectNamesToIDs[name];
		if not o then
			o = { objectID };
			objectNamesToIDs[name] = o;
		else
			o[#o + 1] = objectID;
		end
	end
end
local GetBestObjectIDForName;
if app.IsRetail then
	local InGame = app.Modules.Filter.Filters.InGame
	GetBestObjectIDForName = function(name)
		-- Account for Blizzard Shenanigans
		if issecretvalue(name) then return; end

		-- Uses a provided 'name' and scans the ObjectDB to find potentially matching ObjectID's,
		-- then correlate those search results by closest distance to the player's current position
		name = name and name:trim():lower()
		if not name or name == "" then return end

		local o = objectNamesToIDs[name] or objectNamesToIDs[CleanColor(name)]
		if not o or #o == 0 then return end

		local mapID, px, py = GetPlayerPosition();
		-- if we don't know where the player is, we have literally no way to reduce the set of matching objects by name
		if not mapID then
			return o[1]
		end
		local closestDistance = 99999
		local closestObjectID, mappedObjectID, unmappedObjectID, dist
		-- app.PrintDebug("Checking objects",#o,mapID,px,py)
		for i,objectID in ipairs(o) do
			-- SFO includes baked-in accessibility filtering/prioritization of the results
			local searchResults = SearchForObject("objectID", objectID, "any", true);
			if searchResults and #searchResults > 0 then
				-- app.PrintDebug("Checking results",#searchResults,objectID)
				for j,searchResult in ipairs(searchResults) do
					if InGame(searchResult) then
						if searchResult.coords then
							for _,x,y,coordMapID in EachCoord(searchResult.coords) do
								dist = coordMapID == mapID and distance(px, py, x, y);
								if dist and dist < closestDistance then
									closestDistance = dist;
									closestObjectID = objectID;
								end
							end
						end
						-- if we haven't found any object by coord-distance, we can check the hierarchy for matching Location-based mapID
						if not closestObjectID and not mappedObjectID then
							-- check the parent hierarchy for a map or maps
							local hierarchyMaps
							local hierarchyMapID = app.GetRelativeValue(searchResult, "mapID")
							-- app.PrintDebug("Check hierarchy map",app:SearchLink(searchResult),hierarchyMapID)
							if hierarchyMapID == mapID then
								-- app.PrintDebug("Object by hierarchy map",app:SearchLink(searchResult),hierarchyMapID)
								mappedObjectID = objectID
							else
								hierarchyMaps = app.GetRelativeValue(searchResult, "maps")
								-- app.PrintDebug("Check hierarchy maps",app:SearchLink(searchResult),hierarchyMaps and #hierarchyMaps)
								if hierarchyMaps and app.contains(hierarchyMaps, mapID) then
									-- app.PrintDebug("Object by hierarchy maps",app:SearchLink(searchResult),hierarchyMapID)
									mappedObjectID = objectID
								end
							end
							-- if we also haven't found any map-based object, then this object is unmapped
							-- but only save as unmapped if the checked object also has no known map relationship
							if not hierarchyMaps and not hierarchyMapID then
								unmappedObjectID = objectID
							end
						end
					end
				end
			end
		end
		-- When player has a valid position, only return valid objects or if there's an unmapped object which matches
		-- app.PrintDebug(closestObjectID, mappedObjectID, unmappedObjectID)
		return closestObjectID or mappedObjectID or unmappedObjectID;
	end
else
	GetBestObjectIDForName = function(name)
		-- Account for Blizzard Shenanigans
		if issecretvalue(name) then return; end

		-- Uses a provided 'name' and scans the ObjectDB to find potentially matching ObjectID's,
		-- then correlate those search results by closest distance to the player's current position
		--print("GetBestObjectIDForName:", "'" .. (name or RETRIEVING_DATA) .. "'");
		if not name or name == "" then return end

		local o = objectNamesToIDs[name and name:trim():lower()]
		if o and #o > 0 then
			local objects = {};
			local mapID, px, py = GetPlayerPosition();
			if not mapID then mapID = app.CurrentMapID; end
			local closestDistance, closestInstance, dist, searchResults;
			for i,objectID in ipairs(o) do
				closestInstance = nil;
				closestDistance = 999999;
				searchResults = SearchForField("objectID", objectID);
				if searchResults and #searchResults > 0 then
					for j,searchResult in ipairs(searchResults) do
						if searchResult.coords then
							for _,x,y,coordMapID in EachCoord(searchResult.coords) do
								dist = coordMapID == mapID and distance(px, py, x, y);
								if dist and dist < closestDistance then
									closestDistance = dist;
									closestInstance = searchResult;
								end
							end
						end

						if searchResult.maps then
							for k,m in ipairs(searchResult.maps) do
								if m == mapID then
									dist = distance(px, py, 0.5, 0.5);
									if dist and dist < closestDistance then
										closestDistance = dist;
										closestInstance = searchResult;
									end
								end
							end
						end
						if GetRelativeValue(searchResult, "mapID") == mapID then
							dist = distance(px, py, 0.5, 0.5);
							if dist and dist < closestDistance then
								closestDistance = dist;
								closestInstance = searchResult;
							end
						end
						if closestInstance then
							objects[#objects+1] = {
								objectID = objectID,
								distance = closestDistance,
								AccessibilityScore = closestInstance.AccessibilityScore + closestDistance
							}
							closestInstance = nil;
							closestDistance = 999999;
						end
					end
				end
			end
			if #objects > 0 then
				app.Sort(objects, app.SortDefaults.Accessibility);
				--[[
				for i,o in ipairs(objects) do
					print(i, o.objectID, o.AccessibilityScore, o.distance);
				end
				]]--
				return objects[1].objectID;
			elseif #o == 1 then
				-- The only object with this name is a match unless ATT places it somewhere else:
				-- a same-named object on another map is a different object (e.g. Torn Scroll in BRD vs. Eastern Plaguelands)
				local objectID = o[1];
				searchResults = SearchForField("objectID", objectID);
				if searchResults and #searchResults > 0 then
					local located;
					for _,searchResult in ipairs(searchResults) do
						-- An objective's object is placed by its quest's coords (the Parser drops maps those coords cover)
						local relativeCoords = GetRelativeValue(searchResult, "coords");
						if relativeCoords then
							if app.HasCoordOnMap(relativeCoords, mapID) then return objectID; end
							located = true;
						end
						local relativeMapID = GetRelativeValue(searchResult, "mapID");
						if relativeMapID then
							if relativeMapID == mapID then return objectID; end
							located = true;
						end
						local relativeMaps = GetRelativeValue(searchResult, "maps");
						if relativeMaps then
							if app.contains(relativeMaps, mapID) then return objectID; end
							located = true;
						end
					end
					if located then return; end
				end
				return objectID;
			end
		end
	end
end

-- For some reason, Blizzard puts some secure access functionality within the GetOwner() call on certain
-- tooltips, which means when ATT checks the Owner via this function, a secure code taint error is thrown
local function SafeGetOwner(tooltip)
	local ok, owner = pcall(tooltip.GetOwner,tooltip)
	if ok then return owner end
end
local function SafeGetName(tooltip)
	local ok, name = pcall(tooltip.GetName,tooltip)
	if ok then return name end
	-- prevent potential nil concat errors
	return ""
end

-- Forever hides player realms. Keep the debug layer without inferring a realm from the player GUID.
local ServerUID = not app.IsForever and select(2, ("-"):split(app.GUID));

-- Player Tooltip Functions
local PLAYER_TOOLTIPS = {
	["Player-4647-031D0890"] = function(self, locClass, engClass, locRace, engRace, gender, name, server)
		local leftSide = _G[SafeGetName(self) .. "TextLeft1"];
		if leftSide then leftSide:SetText("|cff665a2c" .. name .. " the Time-Loser|r"); end
		local rightSide = _G[SafeGetName(self) .. "TextRight2"];
		if rightSide then rightSide:SetText(app.GetCollectionIcon(0)); end
		self:AddLine("This scumbag abused an auto-invite addon to steal the Time-Lost Proto Drake from a person that had them on their friends list. ATT has deemed this unacceptable behaviour and will forever stain this player's reputation so long as they remain on the server.", 0.4, 0.8, 1, true);
	end,
};

-- AUTHOR GUIDs
local tooltipFunction = function(self, locClass, engClass, locRace, engRace, gender, name, server)
	local leftSide = _G[SafeGetName(self) .. "TextLeft1"];
	if leftSide then
		leftSide:SetText(L.PLAYER_TITLE_THE_COMPLETIONIST:format(name));
	end
	local rightSide = _G[SafeGetName(self) .. "TextRight2"];
	leftSide = _G[SafeGetName(self) .. "TextLeft2"];
	if leftSide and rightSide and not ElvUI then
		leftSide:SetText(L.TITLE);
		leftSide:Show();
		rightSide:SetText(L.PLAYER_RANK_AUTHOR);
		rightSide:Show();
	else
		self:AddDoubleLine(L.TITLE, L.PLAYER_RANK_AUTHOR);
	end
end
for i,guid in ipairs({
	"Player-76-0895E23B",	-- Crieve-Sargeras
	"Player-4372-0000390A",	-- Crieve-Atiesh
	"Player-5117-014EE29A",	-- Crieve-Atiesh (Era)
	"Player-5813-01CEF978",	-- Crieve-Wild Growth (SOD)
	"Player-6929-00142E16",	-- Grieve Hoardkeeper
}) do
	PLAYER_TOOLTIPS[guid] = tooltipFunction;
end

-- CONTRIBUTOR GUIDS
tooltipFunction = function(self, locClass, engClass, locRace, engRace, gender, name, server)
	local leftSide = _G[SafeGetName(self) .. "TextLeft1"];
	if leftSide then
		leftSide:SetText(L.PLAYER_TITLE_THE_CONTRIBUTOR:format(leftSide:GetText() or name));
	end
	local rightSide = _G[SafeGetName(self) .. "TextRight2"];
	leftSide = _G[SafeGetName(self) .. "TextLeft2"];
	if leftSide and rightSide and not ElvUI then
		leftSide:SetText(L.TITLE);
		leftSide:Show();
		rightSide:SetText(L.PLAYER_RANK_CONTRIBUTOR);
		rightSide:Show();
	else
		self:AddDoubleLine(L.TITLE, L.PLAYER_RANK_CONTRIBUTOR);
	end
end
for i,guid in ipairs({
	-- Want to add your character too? 	Type '/dump UnitGUID("player")' ingame and add the number you receive here.
	-- Crieve
	"Player-3683-0A7D919A",	-- Retrieve (Crieve's Alt for Testing) US
	-- Myrhial
	"Player-3702-0A145B62",	-- Xynara-ArgentDawn EU (Retail)
	"Player-4454-039A32B4",	-- Myrhial-Mirage Raceway (Classic)
	"Player-5825-01FD365B",	-- Anysil-Wild Growth (SoD)
	"Player-6944-0004F0D2",	-- Elleynna Whispergale (Forever)
	-- Tag
	"Player-1091-04F6F553",	-- Tag-Bloodscalp EU
	"Player-1091-0A44C31D",	-- Potentag-Bloodscalp EU
	"Player-1091-04FEE79B",	-- Tagalong-Bloodscalp EU
	"Player-1091-08D91860",	-- Twilightag-Bloodscalp EU
	"Player-1091-0772987D",	-- Afflictag-Bloodscalp EU
	"Player-1091-0B36F363",	-- Tagoat-Bloodscalp EU
	"Player-1091-079A210A",	-- Tageras-Bloodscalp EU
	"Player-1091-0A464A3E",	-- Frightag-Bloodscalp EU
	"Player-1091-091A259B",	-- Ptag-Bloodscalp EU
	"Player-1091-06DA8328",	-- Taggles-Bloodscalp EU
	"Player-1091-06D4E2FB",	-- Tagsenpai-Bloodscalp EU
	"Player-1091-0A352BA7",	-- Aratag-Bloodscalp EU
	"Player-1091-04F9E1C9",	-- Tagu-Bloodscalp EU
	"Player-1091-0A69D4B1",	-- Abductag-Bloodscalp EU
	"Player-1091-0A81CBF8",	-- Taguise-Bloodscalp EU
	"Player-1091-0ADC8628",	-- Adamantag-Bloodscalp EU
	"Player-1091-04FEE745",	-- Tagarang-Bloodscalp EU
	"Player-1091-09912A29",	-- Huntag-Bloodscalp EU
	"Player-1091-04FC9C87",	-- Tagelicious-Bloodscalp EU
	"Player-1091-0A30D372",	-- Goatag-Bloodscalp EU
	"Player-1091-06D4E4E5",	-- Tagov-Bloodscalp EU
	"Player-1091-099137B0",	-- Frostag-Bloodscalp EU
	"Player-1091-04F9A20C",	-- Taggie-Bloodscalp EU
	"Player-1091-08D77F91",	-- Lightag-Bloodscalp EU
	"Player-1091-04FEE76F",	-- Tagrond-Bloodscalp EU
	"Player-1091-0ADDA19E",	-- Gutentag-Bloodscalp EU
	"Player-6949-000B9A0B", -- Fizzi SteamWrench EU (Forever)
	-- Darkal
	"Player-3391-0A512DEB",	-- Claella-Silvermoon EU
	"Player-3391-07DAA0FA",	-- Cresaida-Silvermoon EU
	"Player-3391-0CF60215",	-- Darkaldh-Silvermoon EU
	"Player-3391-07B0B708",	-- Darkas-Silvermoon EU
	"Player-3391-07DB0DD7",	-- Darkgrip-Silvermoon EU
	"Player-3391-08E7E3F5",	-- Delonna-Silvermoon EU
	"Player-3391-09E34204",	-- Kinquin-Silvermoon EU
	"Player-3391-0C5619B9",	-- Sarkoth-Silvermoon EU
	"Player-3391-07568D56",	-- Maylesa-Silvermoon EU
	"Player-3391-082E58AE",	-- Eliclia-Silvermoon EU
	"Player-3391-0CF60219",	-- Palach-Silvermoon EU
	"Player-3391-0757575C",	-- Sianor-Silvermoon EU
	"Player-3391-08D25BFA",	-- Smesue-Silvermoon EU
	-- Danny Donkey
	"Player-1402-0715EEC6",	-- Skadefryden-Turalyon EU
	"Player-1402-098AE1CC",	-- Pessitank-Turalyon EU
	"Player-1402-07F49282",	-- Lommetjuven-Turalyon EU
	"Player-1402-0A173E4E",	-- Vådeskyttarn-Turalyon EU
	"Player-1402-0A6F6AEF",	-- Allianceelf-Turalyon EU
	"Player-1402-0A716C0D",	-- Allianceorc-Turalyon EU
	"Player-1402-09D26257",	-- Alliancetaur-Turalyon EU
	"Player-1402-0A72B31C",	-- Alliancetusk-Turalyon EU
	"Player-1402-0A73A911",	-- Alliancemate-Turalyon EU
	-- Dead Serious
	"Player-1305-08781C8A",	-- Vultheus-Kazzak EU
	"Player-1305-07A1A502",	-- Krulgore-Kazzak EU
	-- Molkree
	"Player-1396-08C42356",	-- Molkree-AzjolNerub EU
	-- AlexSoft
	"Player-3391-0C397003",	-- Solitudo-Silvermoon EU
	"Player-1614-09A3116A",	-- Бонпаль-Galakrond EU
	"Player-1602-0A45D435",	-- Энисофт-Gordunni EU
	-- Gold
	"Player-3679-0B1F96DB",	-- Gold-Aegwynn EU
	"Player-1099-060EE8FF",	-- Saremy-Alleria EU
	"Player-1099-060ECE9F",	-- Kuscheln-Alleria EU
	"Player-1099-07F114C1",	-- Seramy-Alleria EU
	"Player-1099-0609FC3A",	-- Ymeras-Alleria EU
	"Player-1099-085BA2C7",	-- Auu-Alleria EU
	"Player-3679-0C2DEF7A",	-- Goldqt-Aegwynn EU
	"Player-1099-079DE2A4",	-- Au-Rexxar EU
	-- Jen
	"Player-71-08BBE4FE",	-- Jenstonedart-AlteracMountains US
	-- ShadowBrooks
	"Player-125-0456132C",	-- Shadowhunts-ShadowCouncil US
	"Player-125-0A2697D6",	-- ShadowBrooks-ShadowCouncil US
	-- Aldori
	"Player-3676-0E1027D9",	-- Àldori-Area52 US
	"Player-3676-0DC9ECFD",	-- Húlkstab-Area52 US
	-- Sanctuari
	"Player-63-08E17A71",	-- Sanctuari-Ysera US
	-- Jez
	"Player-3676-0A6CC504",	-- Jezartroz-Area52 US
	-- rootkit1337
	"Player-3674-0B3F8DA8",	-- Cerealm-TwistingNether EU
	-- Exodius
	"Player-1096-076FE799",	-- Felhaim-DefiasBrotherhood EU
	"Player-1096-076FE593",	-- Exodiüs-DefiasBrotherhood EU
	"Player-1096-0A7FACBF",	-- Thrëx-DefiasBrotherhood EU
	"Player-1096-0A57D3A7",	-- Kaala-DefiasBrotherhood EU
	"Player-1096-0A7FDD25",	-- Atröpos-DefiasBrotherhood EU
	-- Eremeir
	"Player-3675-06DC8D18",	-- Eremeir-MoonGuard US
	"Player-7055-003DCFBF", -- Eremeir Graywood RP-US (Forever)
	-- Wouter
	"Player-4454-06092222",	-- Wouter-Shek'zeer EU (Classic)
}) do
	PLAYER_TOOLTIPS[guid] = tooltipFunction;
end

-- EXTERMINATOR GUIDs
tooltipFunction = function(self, locClass, engClass, locRace, engRace, gender, name, server)
	local leftSide = _G[SafeGetName(self) .. "TextLeft1"];
	if leftSide then leftSide:SetText(L.PLAYER_TITLE_THE_EXTERMINATOR:format(name)); end
end
for i,guid in ipairs({
	"Player-4372-00B131BB",	-- Aivet
	"Player-4372-004A0418",	-- Jubilee
	"Player-4372-00273DCA",	-- Havadin
	"Player-4372-00DED426",	-- Krieve
	"Player-4372-00862D32",	-- Aethbric
	"Player-4372-0128B376",	-- Alizewsaur
	"Player-4372-012A730E",	-- Allysandra
	"Player-4372-00FE5CE7",	-- Amiera
	"Player-4372-0073B95B",	-- Amyralynn
	"Player-4372-0087049A",	-- Asandra
	"Player-4372-003159A9",	-- Astromarus
	"Player-4372-006A97BA",	-- Azwel
	"Player-4372-0014521D",	-- Bombeon
	"Player-4372-00E86132",	-- Borlemont
	"Player-4372-010B9178",	-- Braven
	"Player-4372-0063664F",	-- Brittbrat
	"Player-4372-001BA8B1",	-- Darkirontank
	"Player-4372-0100DF23",	-- Dizplaced
	"Player-4372-01230376",	-- Drixxtwo
	"Player-4372-002719C4",	-- Drunkninja
	"Player-4372-0124174F",	-- Dubsteve
	"Player-4372-00BD6CC7",	-- Enthira
	"Player-4372-00A3A0FD",	-- Fairplay
	"Player-4372-0046DDA0",	-- Firasia
	"Player-4372-004A7A3F",	-- Fortress
	"Player-4372-00CF7821",	-- Glas
	"Player-4372-00E7DEC4",	-- Gnubs
	"Player-4372-0108DCC1",	-- Grotesque
	"Player-4372-00E8CC3C",	-- Hairyplodder
	"Player-4372-00D38E94",	-- Havachant
	"Player-4372-00312AD9",	-- Hewn
	"Player-4372-0046F7E8",	-- Holochops
	"Player-4372-007AF4B7",	-- Intothefray
	"Player-4372-01125B10",	-- Jonaya
	"Player-4372-011C1FE9",	-- Katalysm
	"Player-4372-00EBCC07",	-- Lilithann
	"Player-4372-0075A187",	-- Loknido
	"Player-4372-01390D2A",	-- Manamontanna
	"Player-4372-00FE5DA2",	-- Mimico
	"Player-4372-00D7B345",	-- Narom
	"Player-4372-01353958",	-- Naromot
	"Player-4372-01294037",	-- Necrid
	"Player-4372-00793732",	-- Nirv
	"Player-4372-01250D6D",	-- Pewpeu
	"Player-4372-0008B144",	-- Pixl
	"Player-4372-00C2F945",	-- Rooni
	"Player-4372-0058A418",	-- Saitosan Druid]
	"Player-4372-0123A5BE",	-- Sheisskopf
	"Player-4372-00F82168",	-- Semiha
	"Player-4372-001F92DA",	-- Shadrac
	"Player-4372-00732218",	-- Solow
	"Player-4372-01091DE4",	-- Tacolock
	"Player-4372-00451B8E",	-- Tinybit
	"Player-4372-00E5AE25",	-- Villeinia
	"Player-4372-0066A25C",	-- Viran
	"Player-4372-00D96703",	-- Worfin
}) do
	PLAYER_TOOLTIPS[guid] = tooltipFunction;
end

-- GOLD_TYCOON GUIDs
tooltipFunction = function(self, locClass, engClass, locRace, engRace, gender, name, server)
	local leftSide = _G[SafeGetName(self) .. "TextLeft1"];
	if leftSide then leftSide:SetText(L.PLAYER_TITLE_GOLD_TYCOON:format(name)); end
end
for i,guid in ipairs({
	"Player-4372-014E6539",	-- Complaindept-Atiesh
	"Player-4372-004A0418",	-- Jubilee
	"Player-4372-00273DCA",	-- Havadin
	"Player-4372-0068D548",	-- Headphones
	"Player-4372-00F2D620",	-- Notloknido
	"Player-4372-00FF84F0",	-- Saitosan Priest
}) do
	PLAYER_TOOLTIPS[guid] = tooltipFunction;
end

-- LORD_KING GUIDs
tooltipFunction = function(self, locClass, engClass, locRace, engRace, gender, name, server)
	local leftSide = _G[SafeGetName(self) .. "TextLeft1"];
	if leftSide then leftSide:SetText(L.PLAYER_TITLE_LORD_KING:format(name)); end
end
for i,guid in ipairs({
	-- Boomps characters
	"Player-4385-05EEB94D",	-- boomps
	"Player-4372-03A8F6D5",	-- boompsies
	"Player-4372-01101CF9",	-- clothboy
	"Player-4372-0101476E",	-- handydandy
	"Player-4372-01557AA9",	-- boompsy
	"Player-4372-007C1AA0",	-- toxotes
	"Player-4372-007C1DC4",	-- kaeos
	"Player-4372-015264D5",	-- lockerboy
	"Player-4372-03265218",	-- genkidama
	"Player-4372-01DEB35A",	-- purelights
	"Player-4372-02E4EC05",	-- pharika
	"Player-4372-02FD0FF7",	-- siguiente
	"Player-4372-0378220F",	-- boompsie
	"Player-4385-05EEB984",	-- kuchiki
	"Player-4372-03BD6D65",	-- notebooks
	"Player-4372-03C31D09",	-- boompie
	"Player-4385-05ED7D13",	-- Sidetable
}) do
	PLAYER_TOOLTIPS[guid] = tooltipFunction;
end

-- LORD_QUEEN GUIDs
tooltipFunction = function(self, locClass, engClass, locRace, engRace, gender, name, server)
	local leftSide = _G[SafeGetName(self) .. "TextLeft1"];
	if leftSide then leftSide:SetText(L.PLAYER_TITLE_LORD_QUEEN:format(name)); end
end
for i,guid in ipairs({
	-- Frax Characters
	"Player-4385-05EB74A3",	-- Arvensus
	"Player-4372-02039686",	-- Branchmanagr
	"Player-4385-05EB7458",	-- Fraxinus
	"Player-4385-05E6308A",	-- Fraxitaxi
	"Player-4372-012CFF90",	-- Karagos
	"Player-4372-013FC6C0",	-- Ränger
}) do
	PLAYER_TOOLTIPS[guid] = tooltipFunction;
end

-- BRINGER_OF_FLAMES GUID
tooltipFunction = function(self, locClass, engClass, locRace, engRace, gender, name, server)
	local leftSide = _G[SafeGetName(self) .. "TextLeft1"];
	if leftSide then leftSide:SetText(L.PLAYER_TITLE_BRINGER_OF_FLAMES:format(name)); end
end
for i,guid in ipairs({
	"Player-4385-05E58854",	-- Sarkan-LeiShen
	"Player-4385-05E93D50",	-- Vapid-LeiShen
	"Player-4385-05F0D432",	-- Puckfagle-LeiShen (Psark)
	"Player-4385-05EFBDAE",	-- Faletupe-LeiShen
	"Player-4385-05E504CE",	-- Toiletcat-LeiShen
	"Player-4385-05EB9627",	-- Muttstuff-LeiShen
	"Player-4385-05EBB76F",	-- Grandmasark-LeiShen
	"Player-4372-03E59A2D",	-- Trite-Atiesh
	"Player-4372-03F6AF1A",	-- Hoofsies-Atiesh
	"Player-4372-03E59A78",	-- Xisis-Atiesh
	"Player-4372-03E6CD1C",	-- Quickibanki-Atiesh
}) do
	PLAYER_TOOLTIPS[guid] = tooltipFunction;
end

-- KING_OF_THE_ASYLUM GUIDs
tooltipFunction = function(self, locClass, engClass, locRace, engRace, gender, name, server)
	local leftSide = _G[SafeGetName(self) .. "TextLeft1"];
	if leftSide then leftSide:SetText(L.PLAYER_TITLE_KING_OF_THE_ASYLUM:format(name)); end
end
for i,guid in ipairs({
	"Player-4385-05E95D3F",	-- Slorche-LeiShen
	"Player-4385-05EE08FF",	-- Bankmänfried-LeiShen
	"Player-4385-05E843C6",	-- Slorchey-LeiShen
	"Player-4372-03E57EE6",	-- Slorchejr-Atiesh
	"Player-4372-03E57EFD",	-- Slorpp-Atiesh
	"Player-4372-03E57EE4",	-- Slorloko-Atiesh
}) do
	PLAYER_TOOLTIPS[guid] = tooltipFunction;
end

-- Pinkey GUID
tooltipFunction = function(self, locClass, engClass, locRace, engRace, gender, name, server)
	local leftSide = _G[SafeGetName(self) .. "TextLeft1"];
	if leftSide then leftSide:SetText(L.PLAYER_TITLE_PINKEY:format(leftSide:GetText() or name)); end
end
for i,guid in ipairs({
	"Player-4372-01D307D4",	-- Pinkey-Atiesh
	"Player-4372-00EE32DA",	-- Missdreamie-Atiesh
}) do
	PLAYER_TOOLTIPS[guid] = tooltipFunction;
end

-- SCARAB_LORD GUIDs
tooltipFunction = function(self, locClass, engClass, locRace, engRace, gender, name, server)
	local leftSide = _G[SafeGetName(self) .. "TextLeft1"];
	if leftSide then leftSide:SetText(L.PLAYER_TITLE_SCARAB_LORD:format(name)); end
end
for i,guid in ipairs({
	"Player-4372-000B3C4D",	-- Congelatore
	"Player-4372-00A64EA0",	-- Macpayn
}) do
	PLAYER_TOOLTIPS[guid] = tooltipFunction;
end

-- THE_HUGGLER GUIDs
tooltipFunction = function(self, locClass, engClass, locRace, engRace, gender, name, server)
	local leftSide = _G[SafeGetName(self) .. "TextLeft1"];
	if leftSide then leftSide:SetText(L.PLAYER_TITLE_THE_HUGGLER:format(name)); end
end
for i,guid in ipairs({
	"Player-4372-00006B41",	-- Tahiti-Atiesh
}) do
	PLAYER_TOOLTIPS[guid] = tooltipFunction;
end

-- Brazier of Invocation AskMe GUIDs
tooltipFunction = function(self, locClass, engClass, locRace, engRace, gender, name, server)
	local leftSide = _G[SafeGetName(self) .. "TextLeft1"];
	local rightSide = _G[SafeGetName(self) .. "TextRight2"];
	leftSide = _G[SafeGetName(self) .. "TextLeft2"];
	if leftSide and rightSide and not ElvUI then
		leftSide:SetText(L.TITLE);
		leftSide:Show();
		rightSide:SetText(L.PLAYER_TOOLTIP_INVOCATOR);
		rightSide:Show();
	else
		self:AddDoubleLine(L.TITLE, L.PLAYER_TOOLTIP_INVOCATOR);
	end
end
for i,guid in ipairs({
	"Player-3675-0801D13E",	-- Sagarol-MoonGuard
}) do
	PLAYER_TOOLTIPS[guid] = tooltipFunction;
end

-- We need to whitelist the actual in-game tooltips that ATT is allowed to hook
-- because all kinds of addons create their own tooltips and use them to do weird stuff behind the scenes
-- and there's no reason for ATT to care when it's not even visible to a player
local HookableTooltips = {
	GameTooltip=1,
	GameTooltipTooltip=1,
	EmbeddedItemTooltipTooltip=1,
	EmbeddedItemTooltip=1,	-- did blizz fix the name of this finally?
	ItemRefTooltip=1,
	ShoppingTooltip1=1,
	ShoppingTooltip2=1,
	PerksProgramTooltip=1,	-- tooltip used for items within the Trading Post UI
	EncounterJournalTooltipItem1Tooltip=1,	-- various tooltips in Adventure Guide, some are actually useful to attach ATT data
	GarrisonShipyardMapMissionTooltipTooltip=1,	-- tooltips of Navel missions from WoD Garrison
	-- other addons which create user-visible tooltips that ATT should attach into
	-- UIWidgetBaseItemEmbeddedTooltip1 = 1,
	-- SilverDragon
	SilverDragonLootTooltip=1,
	-- RareScanner
	LootBarToolTip=1,
	RSMapItemToolTip=1,
	-- Townlong Yak addons seem to use alternate, automatically appended tooltips now...
	NotGameTooltip=1,
	NotGameTooltip1=1,
	NotGameTooltip2=1,
	NotGameTooltip3=1,
	NotGameTooltip4=1,
	NotGameTooltip0=1,
	NotGameTooltip01=1,
	NotGameTooltip012=1,
	NotGameTooltip0123=1,
	-- WorldQuestList
	WQLTooltip = 1,
	WQLAreaPOITooltipTooltip = 1,
	-- Titan Panel
	TitanPanelTooltip = 1,
	-- World Quest Tracker
	WorldQuestTrackerGameTooltipItemTooltipTooltip = 1,
	-- EQ Objective Tracker
	EQOTTooltip = 1,

};

-- Shared Tooltip Functions
local left, right;
local function FindCommandEnd(txt, i, l)
	-- Make sure string is in bounds.
	local j = i + 1;
	if j > l then return false; end

	-- Check for a command character.
	local c = txt:sub(j,j);
	if not (c == "C" or c == "c" or c == "T") then
		return false;
	end
	for j=j+1,l,1 do
		c = txt:sub(j,j);
		if c == "|" then
			local k = j + 1;
			c = txt:sub(k,k);
			if c == "r" or c == "t" then
				return true, k;
			end
		end
	end
	return true, j;
end
local function StripColorAndTextureData(txt)
	local parts, n, l = {}, 0, txt:len()
	local i, c = 1;
	while i < l do
		c = txt:sub(i,i);
		if c == "|" then
			local foundCommand, j = FindCommandEnd(txt, i, l)
			if foundCommand and j then
				i = j;
			else
				n = n + 1;
				parts[n] = "\\" .. c;
			end
		else
			n = n + 1;
			parts[n] = c;
		end
		i = i + 1;
	end;
	return table_concat(parts, "");
end
--[[
app.StripColorAndTextureData = function()
	return StripColorAndTextureData("|T237618:0|t2 |cffff0000GOLD|r Coins")
end;
]]--
local HexToARGB = app.Modules.Color.HexToARGB;
local function AttachTooltipInformationEntry(tooltip, entry)
	if entry.color then
		entry.a, entry.r, entry.g, entry.b = HexToARGB(entry.color);
		entry.color = nil;
	end

	left, right = entry.left, entry.right;
	if right then
		if entry.r2 then
			tooltip:AddDoubleLine(left or " ", right, entry.r, entry.g, entry.b, entry.r2, entry.g2, entry.b2);
		elseif entry.r then
			tooltip:AddDoubleLine(left or " ", right, entry.r, entry.g, entry.b, entry.r, entry.g, entry.b);
		else
			tooltip:AddDoubleLine(left or " ", right);
		end
	elseif left then
		if entry.r then
			if entry.wrap then
				tooltip:AddLine(left, entry.r, entry.g, entry.b, 1);
			else
				tooltip:AddLine(left, entry.r, entry.g, entry.b);
			end
		else
			if entry.wrap then
				tooltip:AddLine(left, nil, nil, nil, 1);
			else
				tooltip:AddLine(left);
			end
		end
	else
		local summaryText = entry.summaryText;
		if summaryText and summaryText ~= "" and summaryText ~= "---" then
			local prefix = SafeGetName(tooltip) .. "Text";
			local leftText = _G[prefix .. "Left1"];
			if leftText then
				local rightText = _G[prefix .. "Right1"];
				if rightText then
					-- tooltip text became secret in 12.0.1.66562 because Blizzard
					local strippedText = leftText:GetText() or "  "
					if not issecretvalue(strippedText) then
						strippedText = StripColorAndTextureData(strippedText .. summaryText);
						if strippedText:len() < app.Settings:GetTooltipSetting("MaxTooltipTopLineLength") then
							if tooltip.CloseButton then
								-- dont think the region for the rightText can be modified within the tooltip, so pad instead
								summaryText = summaryText .. "     ";
							end
							rightText:SetText(summaryText);
							rightText:Show();
						else
							tooltip:AddDoubleLine(L.PROGRESS, summaryText);
						end
					else
						rightText:SetText(summaryText);
						rightText:Show();
					end
				end
			end
		end
	end
end
local function AttachTooltipInformation(tooltip, tooltipInfo)
	if tooltipInfo and #tooltipInfo > 0 then
		-- app.PrintDebug("ATI",#tooltipInfo)
		-- app.PrintTable(tooltipInfo)
		for _,entry in ipairs(tooltipInfo) do
			AttachTooltipInformationEntry(tooltip, entry);
		end
	end
end
local CanAttachTooltips = app.EmptyFunction
app.AddEventHandler("OnReady", function()
	CanAttachTooltips = function()
		local settings = app.Settings
		-- Consolidated logic for whether a tooltip should include ATT information based on combat & user settings
		return (not InCombatLockdown() or settings:GetTooltipSetting("DisplayInCombat")) and settings:GetTooltipSettingWithMod("Enabled")
	end
end)
local function ClearTooltip(tooltip)
	-- app.PrintDebug("Clear Tooltip",SafeGetName(tooltip));
	tooltip.AllTheThingsProcessing = nil;
	tooltip.ATT_AttachComplete = nil;
	-- (what it showed before: a Currency still being put together is redrawn only while the tooltip shows it,
	-- see RerenderCurrency, and a tooltip for an Item link doesn't set these)
	tooltip.ATT_SearchField = nil;
	tooltip.ATT_SearchID = nil;
end
local function ReshowGametooltip(tt)
	tt = tt or GameTooltip
	-- app.PrintDebug("Auto-refresh tooltip",SafeGetName(tt),tt.AllTheThingsProcessing,tt:IsVisible())
	if tt and tt.AllTheThingsProcessing and tt:IsVisible() then
		-- Make sure the tooltip will try to re-attach the data if it's from an ATT row
		---@diagnostic disable-next-line: inject-field
		tt.ATT_AttachComplete = nil
		tt:Show()
	end
end
app.ReshowGametooltip = function(tt)
	Callback(ReshowGametooltip, tt)
end
app.AddEventHandler("OnRefreshComplete", function()
	Callback(ReshowGametooltip)
end);

-- Stores a cache of the 'tooltipInfo' for a given group
-- Some tooltip information types rely on the 'Update' outcome of a group. Quest log changes now only re-update
-- cached search results (app.MarkSearchResultsForUpdate) and clear this cache, instead of wiping the search cache.
-- TODO: other Update-only state changes could do the same; the Search cache only needs a wipe when something changes
-- which groups a search result contains, and this cache when Tooltip-related settings change
local TooltipInfoCache = setmetatable({}, { __mode = "k", __index = function(t,group)
	-- Blizzard tries accessing ToDebugString on every table randomly because no one knows why
	if group == "ToDebugString" then return end

	-- We need to generate tooltip-only content for this group since it hasn't been cached
	-- Classic still has some tooltipInfo generated into the group directly
	local tooltipInfo = group.tooltipInfo
	if tooltipInfo then
		t[group] = tooltipInfo
		return tooltipInfo
	end
	tooltipInfo = {}
	group.working = nil
	-- app.PrintDebug("TIC.__index",app:SearchLink(group))
	local Timing = app.Timing
	local started = Timing and Timing.Enabled and Timing.Begin()
	app.ProcessInformationTypesForExternalTooltips(tooltipInfo, group)
	if started then Timing.End("tooltip: build text", started) end
	-- only save the cached tooltip info for this group if it is not working, and never info built in the context of
	-- an ATT window row: some Information Types read the row instead of the group, so that info belongs to the row
	if not group.working and not app.ActiveRowReference then
		-- app.PrintDebug("TIC.__index.cached")
		t[group] = tooltipInfo
	end
	return tooltipInfo
end})
local function WipeTooltipInfoCache()
	wipe(TooltipInfoCache)
	-- app.PrintDebug("WipeTooltipInfoCache")
end
app.WipeTooltipInfoCache = WipeTooltipInfoCache
-- (for '/att memory': the lines made for the tooltip of each group, which only this file holds)
app.Memory.AddRoot("tooltip lines", TooltipInfoCache)
-- app.AddEventHandler("OnCurrentDifficultiesChanged", WipeTooltipInfoCache);
-- app.AddEventHandler("OnRefreshComplete", WipeTooltipInfoCache);
-- app.AddEventHandler("OnThingCollected", WipeTooltipInfoCache);
-- app.AddEventHandler("OnThingRemoved", WipeTooltipInfoCache);
-- app.AddEventHandler("OnSettingsRefreshed", WipeTooltipInfoCache);
-- The tooltips which show a search result whose contents are still being put together (see the Background Search Results)
-- Not every tooltip asks again by itself (e.g. one for a link, or one shown by a script), so they are told once it is done
local TooltipsLoadingContents = setmetatable({}, { __mode = "k" })
-- Whether the game can't put a tooltip together again from addon code: any unit (its unit, GUID and name can be
-- secret, in instances and outdoors alike, and Blizzard's unit line handlers then error), or anything whose data is secret.
local function CannotRefreshTooltip(tooltip)
	local data = tooltip.GetPrimaryTooltipData and tooltip:GetPrimaryTooltipData()
	if not data then return end
	local ttType = data.type
	if issecretvalue(ttType) or issecretvalue(data.guid) then return true end
	local types = Enum.TooltipDataType
	return types and ttType == types.Unit
end
app.RefreshTooltipsLoadingContents = function()
	-- (refreshing one can put it back into the table)
	local tooltips = {}
	for tooltip in pairs(TooltipsLoadingContents) do
		tooltips[#tooltips + 1] = tooltip
	end
	wipe(TooltipsLoadingContents)
	for _,tooltip in ipairs(tooltips) do
		if tooltip:IsVisible() then
			tooltip.ATT_AttachComplete = nil
			if CannotRefreshTooltip(tooltip) then
				-- leave it be: the next time it is shown, the finished result is attached
			elseif tooltip.RefreshData then
				-- has the game put together what the tooltip shows again, which attaches the result anew
				tooltip:RefreshData()
			else
				app.ReshowGametooltip(tooltip)
			end
		end
	end
end
local function AttachTooltipSearchResults(tooltip, method, ...)
	-- app.PrintDebug("AttachTooltipSearchResults",SafeGetName(tooltip),...)
	-- The ATT window row being hovered only applies to its own tooltip. Other tooltips shown at the same time (e.g. the
	-- comparison tooltips of the equipped item) would otherwise read the row's Item ID, description and PvP note.
	local row = app.ActiveRowReference
	---@type ATTQuestRow?
	local questRow
	if row then
		local owner = tooltip.GetOwner and tooltip:GetOwner()
		if not (owner and owner.ref == row) then
			app.ActiveRowReference = nil
		elseif row.isOneTimeQuestUnavailable or app.IsQuestChainRow(row) then
			questRow = row
		end
	end
	app.SetSkipLevel(1);
	local status, group, working = pcall(app.GetCachedSearchResultsForTooltip, method, ...)
	app.SetSkipLevel(0);
	if status then
		if questRow then
			-- An ID-only placeholder lacks the prerequisites. Let RowOnEnter
			-- supply the details if the search did not find the quest.
			if not group or group.missing then return end
			-- Keep the link's rewards for Contains. The chain rearranges
			-- them for display, and the cached link belongs to all windows.
			group = app.CloneObject(group, true)
			-- An explicit false also overrides the search class's status getter.
			group.isOneTimeQuestUnavailable = questRow.isOneTimeQuestUnavailable or false
			if group.isOneTimeQuestUnavailable and app.IsQuestChainRow(questRow) then
				-- Only the chain calculated its totals with account tracking off.
				group.progress, group.total = questRow.progress, questRow.total
			end
		end
		if group then
			-- If nothing was put into the tooltip initially, mark the text of the source.
			if tooltip:NumLines() == 0 then
				tooltip:AddDoubleLine(group.text, " ", 1, 1, 1, 1);
			end

			local tooltipInfo = TooltipInfoCache[group]

			-- If there was info text generated for this search result, then display that first.
			AttachTooltipInformation(tooltip, tooltipInfo);
			-- what it contains is still being put together (see the Background Search Results)
			if group.isLoadingContents then
				tooltip:AddLine(SEARCH_LOADING_TEXT or RETRIEVING_DATA, 0.6, 0.6, 0.6);
				TooltipsLoadingContents[tooltip] = true
			end
		end
	else
		app.print(status, group);
		app.PrintDebug("pcall tooltip failed",group)
	end
	tooltip.ATT_AttachComplete = not (working or (group and group.working));
	-- app.PrintDebug("AttachTooltipSearchResults.Complete",app:SearchLink(group),tooltip.ATT_AttachComplete,working,group.working)
	app.ActiveRowReference = row
end

local AttachTypicalSearchResults
do
	local DefaultSearchOptions = { AppendSearchParams = { "field", true }}
	local NPCSearchOptions = { AppendSearchParams = { "none", true }, ForceDifficulty = true }
	local SearchOptionByField = setmetatable({
		-- TODO: still need this for provider-types which don't translate into Cost...
		-- will have to adjust how NPC-linked data is Filled so we can consistently
		-- perform our logic in the future
		npcID = NPCSearchOptions,
		objectID = NPCSearchOptions,
	}, { __index = function() return DefaultSearchOptions end})

	-- In Retail, we want to put the Thing being searched into the tooltip. Whether other content should be included
	-- is based on Fillers and other logic based on that Thing and is not always included based on caching
	AttachTypicalSearchResults = function(self, field, id)
		self.ATT_SearchField = field
		self.ATT_SearchID = id
		AttachTooltipSearchResults(self, SearchForObject, field, tonumber(id), SearchOptionByField[field])
	end
end

-- Secret Unit Tooltips (prototype)
-- Inside instances, a unit's GUID and name can be secret: addon code may pass them to the client but may not read,
-- compare or branch on them, so ATT cannot look up which NPC is under the cursor.
-- Workaround (same technique as Questie's Forever tooltips): prebuild ATT's tooltip text for every NPC in the
-- current map, then let secret-safe client APIs compare the secret unit name against each candidate's name and
-- produce display text in which only the matching candidate's block is visible. Lua never learns which NPC matched.
local SecretUnitTooltip = {}
do
	local Enum, C_Intl, C_StringUtil, C_CurveUtil = Enum, C_Intl, C_StringUtil, C_CurveUtil
	local MAX_CANDIDATES = 120	-- Upper bound on NPCs per map, so a huge zone can't stall the tooltip

	-- The selection only works if every secret-safe helper exists on this client.
	-- 12.1.7 only takes secret values in C_Intl.CompareStrings/IsNormalized during untainted execution, which addon code
	-- never is, so the selection can't work there anymore.
	local SECRET_COMPARE_ALLOWED = app.GameBuildVersion < 120107
	local function CanSelect()
		return SECRET_COMPARE_ALLOWED and Enum and Enum.CollationStrength and Enum.CollationStrength.Identical
			and Enum.NormalizationForm and Enum.NormalizationForm.Nfc
			and C_Intl and type(C_Intl.CompareStrings) == "function" and type(C_Intl.IsNormalized) == "function"
			and C_StringUtil and type(C_StringUtil.TruncateWhenZero) == "function" and type(C_StringUtil.WrapString) == "function"
			and C_CurveUtil and type(C_CurveUtil.EvaluateColorValueFromBoolean) == "function"
	end

	-- Equal strings compare as 0, which truncates to empty text. Any difference keeps a decomposed e + combining acute
	-- accent, which is not NFC-normalized. So the marker is normalized only when the strings matched.
	-- The result may be secret and must only be passed on to other client APIs, never branched on.
	local function Matches(text, publicText)
		local comparison = C_Intl.CompareStrings(text, publicText, Enum.CollationStrength.Identical)
		local marker = C_StringUtil.WrapString(C_StringUtil.TruncateWhenZero(comparison), "e\204\129", "")
		return C_Intl.IsNormalized(marker, Enum.NormalizationForm.Nfc)
	end
	-- A gate of 1 completes a glyph-free color code in front of the presentation; 0 truncates to empty text,
	-- and WrapString then drops the whole fragment.
	local function DisplayFragment(gate, presentation)
		local token = C_StringUtil.TruncateWhenZero(gate)
		return C_StringUtil.WrapString(token, "|c0000000", "|r" .. presentation)
	end
	-- 1 if the unit name matches any of the names, else 0 (possibly secret; only ever passed on to client APIs).
	local function AnyNameMatches(unitName, names)
		local gate = 0
		for _,name in ipairs(names) do
			gate = C_CurveUtil.EvaluateColorValueFromBoolean(Matches(unitName, name), 1, gate)
		end
		return gate
	end

	local function ColorCode(r, g, b)
		return ("|cff%02x%02x%02x"):format((r or 1) * 255, (g or 1) * 255, (b or 1) * 255)
	end
	-- Turns one of ATT's tooltipInfo entries into the left and right text of a row, with its colors inlined.
	local function EntryToRow(entry)
		-- Wrapped paragraphs (lore, descriptions, quest notes) can't wrap inside the single double line, where they
		-- would stretch the tooltip and push the right column out of line, so leave them out.
		if entry.wrap then return end
		if entry.color then
			entry.a, entry.r, entry.g, entry.b = HexToARGB(entry.color)
			entry.color = nil
		end
		local left, right = entry.left, entry.right
		-- Rows built from secret text (e.g. a name the client keeps secret in instances) can't be compared, used as
		-- keys or searched, so leave them out.
		if issecretvalue(left) or issecretvalue(right) then return end
		if not left and not right then return end
		local leftText = left and (entry.r and (ColorCode(entry.r, entry.g, entry.b) .. left .. "|r") or left) or " "
		local rightText = right and (entry.r2 and (ColorCode(entry.r2, entry.g2, entry.b2) .. right .. "|r")
			or (entry.r and (ColorCode(entry.r, entry.g, entry.b) .. right .. "|r")) or right) or " "
		return leftText, rightText
	end
	-- The progress summary goes on the tooltip's first row, next to the unit name, like a normal ATT tooltip.
	local function EntryToSummary(entry)
		local summaryText = entry.summaryText
		if issecretvalue(entry.left) or issecretvalue(entry.right) or issecretvalue(summaryText) then return end
		if entry.left or entry.right then return end
		if summaryText and summaryText ~= "" and summaryText ~= "---" then return summaryText end
	end

	-- Collects the NPC IDs referenced anywhere under the current map's groups.
	local function CollectNPCIDs(group, ids, count)
		if count[1] >= MAX_CANDIDATES then return end
		local function Add(id)
			if type(id) == "number" and id > 0 and not ids[id] then ids[id] = true; count[1] = count[1] + 1 end
		end
		Add(group.npcID)
		Add(group.creatureID)
		Add(group.cr)
		Add(group.qg)
		for _,field in ipairs({ "crs", "qgs" }) do
			local list = group[field]
			if list then
				for _,id in ipairs(list) do Add(id) end
			end
		end
		-- Quest objectives point at their kill targets through { "n", id } providers.
		local providers = group.providers
		if providers then
			for _,provider in ipairs(providers) do
				if provider[1] == "n" then Add(provider[2]) end
			end
		end
		local g = group.g
		if g then
			for _,child in ipairs(g) do CollectNPCIDs(child, ids, count) end
		end
	end

	-- Collects the Object IDs referenced anywhere under the current map's groups.
	local function CollectObjectIDs(group, ids, count)
		if count[1] >= MAX_CANDIDATES then return end
		local function Add(id)
			if type(id) == "number" and id > 0 and not ids[id] then ids[id] = true; count[1] = count[1] + 1 end
		end
		Add(group.objectID)
		-- Quests and objectives point at their objects through { "o", id } providers.
		local providers = group.providers
		if providers then
			for _,provider in ipairs(providers) do
				if provider[1] == "o" then Add(provider[2]) end
			end
		end
		local g = group.g
		if g then
			for _,child in ipairs(g) do CollectObjectIDs(child, ids, count) end
		end
	end

	local NPCSearchOptions = { AppendSearchParams = { "none", true }, ForceDifficulty = true }
	-- NPCs whose text still showed "Retrieving data" are searched again without the search cache, which would
	-- otherwise hand back the same unfinished text
	local FreshNPCSearchOptions = { AppendSearchParams = { "none", true }, ForceDifficulty = true, IgnoreCache = true }
	local IsRetrieving = app.Modules.RetrievingData.IsRetrieving
	-- What can be matched by a secret name: NPCs (unit tooltips inside instances) and Objects (their tooltip name is
	-- secret in combat on Forever). Each kind keeps its own candidates, builds and retries.
	-- 'idLabel' is a locale key, read when used: those keys aren't loaded yet when this file runs.
	local Kinds = {
		npc = {
			field = "npcID", idLabel = "CREATURE_ID", Collect = CollectNPCIDs,
			GetName = function(id) return app.NPCNameFromID[id] end,
			Candidates = {}, Builds = {}, Retry = {},
		},
		object = {
			field = "objectID", idLabel = "OBJECT_ID", Collect = CollectObjectIDs,
			GetName = function(id)
				local name = app.ObjectNames[id]
				-- "Object #123" is the placeholder for an Object without a known name
				if name and not name:find("^Object #") then return name end
			end,
			-- Objects often share a name on one map (e.g. the four Stones of Binding in Blasted Lands). Out of combat only
			-- the one nearest to the player is shown, so do the same here; ATT's own names aren't secret.
			GetBestID = GetBestObjectIDForName,
			Candidates = {}, Builds = {}, Retry = {},
		},
	}
	-- The text to show for a candidate. When several IDs share its name, that's the block of the best of them right now
	-- (the player moves between hovers, so it can't be decided when the candidates are built), or every ID's rows if the
	-- kind can't tell which one is best.
	local function GetBlock(kind, candidate)
		local blocks = candidate.blocks
		if blocks and kind.GetBestID then
			return blocks[kind.GetBestID(candidate.names[1])] or candidate
		end
		return candidate
	end
	-- Builds still in progress, per map. Each hover only searches NPCs for BUILD_BUDGET_MS and continues on the next
	-- hover: the tooltip runs inside Blizzard's tooltip handler, where a full build of a large instance (e.g. right after
	-- a boss kill refreshed the collection data) runs into the "script ran too long" limit.
	local BUILD_BUDGET_MS = 10
	local function BuildCandidates(mapID, kind)
		local build = kind.Builds[mapID]
		if not build then
			local ids, count = {}, { 0 }
			for _,group in ipairs(SearchForField("mapID", mapID) or app.EmptyTable) do
				kind.Collect(group, ids, count)
			end
			local npcIDs = {}
			for npcID in pairs(ids) do npcIDs[#npcIDs + 1] = npcID end
			-- NPCs whose text is identical apart from their Creature ID (e.g. several "Mining Monkey" IDs) share one
			-- candidate, so a shared name shows one block instead of one per ID.
			build = { npcIDs = npcIDs, index = 1, candidates = {}, byContent = {}, byName = {}, working = false }
			kind.Builds[mapID] = build
		end
		local npcIDs, index = build.npcIDs, build.index
		local candidates, byContent, byName, working = build.candidates, build.byContent, build.byName, build.working
		local deadline = debugprofilestop() + BUILD_BUDGET_MS
		while index <= #npcIDs and debugprofilestop() < deadline do
			local npcID = npcIDs[index]
			index = index + 1
			local name = kind.GetName(npcID)
			-- Inside instances the client hands out NPC names as secrets too; CompareStrings accepts those, so keep them.
			if issecretvalue(name) or (name and name ~= "") then
				app.SetSkipLevel(1)
				local options = kind.Retry[npcID] and FreshNPCSearchOptions or NPCSearchOptions
				local ok, group, groupWorking = pcall(app.GetCachedSearchResults, SearchForObject, kind.field, npcID, options)
				app.SetSkipLevel(0)
				-- Item names/links still loading ("Retrieving data"): build what we can, but don't keep this result
				if ok and (groupWorking or (group and group.working)) then working = true end
				local tooltipInfo = ok and group and TooltipInfoCache[group]
				if tooltipInfo and #tooltipInfo > 0 then
					-- Left and right columns keep the same number of lines, so each right value stays beside its left value.
					-- The 'shared' columns leave out the Creature ID row, which is the only row that differs per ID.
					local lefts, rights, sharedLefts, sharedRights, summary = {}, {}, {}, {}, nil
					for _,entry in ipairs(tooltipInfo) do
						local leftText, rightText = EntryToRow(entry)
						if leftText then
							lefts[#lefts + 1] = leftText
							rights[#rights + 1] = rightText
							if entry.left ~= L[kind.idLabel] then
								sharedLefts[#sharedLefts + 1] = leftText
								sharedRights[#sharedRights + 1] = rightText
							end
						end
						summary = summary or EntryToSummary(entry)
					end
					-- Item names that hadn't loaded yet: keep what we have for now and retry this NPC fresh
					local retrieving = false
					for _,leftText in ipairs(lefts) do
						if IsRetrieving(leftText) then retrieving = true break end
					end
					kind.Retry[npcID] = retrieving or nil
					if retrieving then working = true end
					if #lefts > 0 or summary then
						local sharedLeft = #sharedLefts > 0 and table_concat(sharedLefts, "\n") or nil
						local sharedRight = #sharedRights > 0 and table_concat(sharedRights, "\n") or nil
						local key = (sharedLeft or "") .. "\0" .. (sharedRight or "") .. "\0" .. (summary or "")
						local candidate = byContent[key]
						local left = #lefts > 0 and table_concat(lefts, "\n") or nil
						local right = #rights > 0 and table_concat(rights, "\n") or nil
						local secretName = issecretvalue(name)
						local named = not secretName and byName[name]
						-- This ID's own text, for names that end up shared by IDs with different text (see GetBlock)
						if named then named.ownBlocks[npcID] = { left = left, right = right, summary = summary } end
						if candidate then
							-- A second ID with the same text: show the shared text without any one Creature ID
							-- (a block merged by name already holds this text, so it stays as it is)
							if not candidate.merged then
								candidate.names[#candidate.names + 1] = name
								candidate.left, candidate.right = sharedLeft, sharedRight
							end
						elseif named then
							-- Another ID with the same name but different text (e.g. one NPC per flight point):
							-- one block for the name, holding every ID's rows, with their progress added up
							named.left = named.left and left and (named.left .. "\n" .. left) or named.left or left
							named.right = named.right and right and (named.right .. "\n" .. right) or named.right or right
							named.merged = true
							named.blocks = named.ownBlocks
							named.progress = named.progress + (group.progress or 0)
							named.total = named.total + (group.total or 0)
							if named.total > 0 then
								named.summary = app.Modules.Color.GetProgressColorText(named.progress, named.total)
							else
								named.summary = named.summary or summary
							end
							byContent[key] = named
						else
							candidate = {
								names = { name },
								left = left,
								right = right,
								summary = summary,
								progress = group.progress or 0,
								total = group.total or 0,
								ownBlocks = { [npcID] = { left = left, right = right, summary = summary } },
								-- A secret name can't be merged with others of the same name, so several blocks may show
								-- for one unit; start each on its own line so they don't run together
								separator = secretName and "\n" or "",
							}
							byContent[key] = candidate
							if not secretName then byName[name] = candidate end
							candidates[#candidates + 1] = candidate
						end
					end
				end
			end
		end
		build.index, build.working = index, working
		-- Out of time: show the candidates built so far and continue on the next hover
		if index <= #npcIDs then return candidates, true end
		kind.Builds[mapID] = nil
		-- Only keep a finished build; one with text still loading is rebuilt on the next hover
		if not working then kind.Candidates[mapID] = candidates end
		return candidates, working
	end
	-- Rebuild lazily after the map changes or ATT refreshes collection data.
	local function WipeCandidates()
		for _,kind in pairs(Kinds) do wipe(kind.Candidates) wipe(kind.Builds) end
	end
	app.AddEventHandler("OnCurrentMapIDChanged", WipeCandidates)
	app.AddEventHandler("OnRefreshComplete", WipeCandidates)
	-- The candidates hold finished tooltip text, so quest log and bag changes (objective progress like "4/8") must
	-- rebuild them too, or a hover in combat keeps showing the counts from when they were built
	app.WipeSecretTooltipCandidates = WipeCandidates

	-- A single refused comparison can come from a tainted tooltip path, but a client which refuses every time (as retail
	-- does since 12.1.7) would make each hover build candidates for nothing. After this many refusals in a row, with
	-- no accepted comparison in between, the matching stays off until the next reload.
	local MAX_COMPARE_REFUSALS = 5
	local CompareRefusals = 0

	-- Adds the block of whichever candidate's name matches the secret unit name. Returns true if anything was added.
	-- 'kindName' is "npc" (default) or "object".
	SecretUnitTooltip.TryAttach = function(tooltip, unitName, kindName)
		if CompareRefusals >= MAX_COMPARE_REFUSALS then return end
		local kind = Kinds[kindName or "npc"]
		-- Test for nil only after ruling out a secret: a secret name is never nil.
		if not issecretvalue(unitName) and not unitName then return end
		if not CanSelect() then return end
		-- Skip Mythic+ keys: tooltips there should stay light, and every hover would compare against the whole map
		if (C_ChallengeMode and C_ChallengeMode.IsChallengeModeActive and C_ChallengeMode.IsChallengeModeActive())
			or select(3, GetInstanceInfo()) == 8 then
			return
		end
		local mapID = app.CurrentMapID
		if not mapID then return end
		local candidates, working = kind.Candidates[mapID], false
		if not candidates then candidates, working = BuildCandidates(mapID, kind) end
		-- No delayed redraw while the text is still loading: redrawing a tooltip of secret data from addon code
		-- taints it and Blizzard's line handlers then fail on secret values. The next hover shows the finished text.
		if #candidates == 0 then return end
		local leftOutput, rightOutput, summaryOutput, anyText, anySummary = "", "", "", false, false
		for _,candidate in ipairs(candidates) do
			-- The client only compares secret values in untainted execution; when this tooltip is drawn from a tainted
			-- path the comparison errors, so skip the block for this hover (nothing has been added to the tooltip yet).
			local ok, gate = pcall(AnyNameMatches, unitName, candidate.names)
			if not ok then
				CompareRefusals = CompareRefusals + 1
				return
			end
			CompareRefusals = 0
			local block = GetBlock(kind, candidate)
			if block.left then
				anyText = true
				leftOutput = leftOutput .. DisplayFragment(gate, candidate.separator .. block.left)
				rightOutput = rightOutput .. DisplayFragment(gate, candidate.separator .. (block.right or " "))
			end
			if block.summary then
				anySummary = true
				summaryOutput = summaryOutput .. DisplayFragment(gate, (candidate.separator ~= "" and " " or "") .. block.summary)
			end
		end
		-- Progress on the first row, next to the unit name (the name row's own text is secret, so it isn't measured).
		if anySummary then
			local rightText = _G[SafeGetName(tooltip) .. "TextRight1"]
			if rightText then
				if tooltip.CloseButton then
					-- The close button covers the right edge, so pad like a normal ATT tooltip does
					summaryOutput = summaryOutput .. "     "
				end
				rightText:SetText(summaryOutput)
				rightText:Show()
			end
		end
		-- The line count can't depend on a secret, so this is always exactly one (possibly empty) double line,
		-- holding the matching candidate's rows as multi-line left and right text.
		-- No colors passed: uncolored rows use the tooltip's default text color, like ATT's normal AddDoubleLine rows.
		if anyText then tooltip:AddDoubleLine(leftOutput, rightOutput) end
		return true
	end
end
app.SecretUnitTooltip = SecretUnitTooltip

local function TryShowUnitTooltipInfo(self, guid, unitName)
	if app.Settings:GetTooltipSetting("guid") then self:AddDoubleLine(L.GUID, guid) end

	-- Account for Blizzard Shenanigans
	if issecretvalue(guid) then
		-- In combat, NPC info only shows when combat tooltips are on and NPCs aren't excluded
		if InCombatLockdown() and (not app.Settings:GetTooltipSetting("DisplayInCombat") or app.Settings:GetTooltipSetting("DisplayInCombatExceptNPCs")) then return true end
		if SecretUnitTooltip.TryAttach(self, unitName) then return true end
		if app.Settings:GetTooltipSetting("creatureID") then
			if InCombatLockdown() and app.Settings:GetTooltipSetting("DisplayInCombatExceptNPCs") then return end
			self:AddDoubleLine(L.CREATURE_ID, "<secret value???>");
			-- self:AddLine("Blizzard says you aren't allowed to know what CreatureID this unit has. If you want ATT tooltips to ever appear on hostile npcs ever again, please yell at your local Blizzard Developer and tell them to allow UnitGUID and UnitCreatureID to be less secret while not in combat.\n \n -Crieve", 0.8, 0.4, 0.4, 1);
		end
		return true;
	end

	local t, zero, server_id, instance_id, zone_uid, npc_id, spawn_uid = ("-"):split(guid);
	-- print(target, t, npc_id);
	if t == "Player" then
		local method = PLAYER_TOOLTIPS[guid];
		if method then method(self, GetPlayerInfoByGUID(guid)); end
		local version = app.PlayerProgressCacheByGUID[guid];
		if version and app.Settings:GetTooltipSetting("SocialProgress") then
			self:AddDoubleLine(version[3], app.Modules.Color.GetProgressColorText(version[1],version[2]));
		end
	elseif t == "Creature" or t == "Vehicle" then
		if InCombatLockdown() and app.Settings:GetTooltipSetting("DisplayInCombatExceptNPCs") then return end
		-- Forever and retail 12.1.7+ obfuscate the spawn timestamp and the layer in NPC GUIDs, so Alive/Spawned/Layer give nonsense there
		-- (still shown while debugging, to check whether Blizzard ever reverts it)
		if not app.SpawnGUIDsObfuscated or app.Debugging then
			-- the Debug-only versions use their own setting keys (see Interface - Information.lua)
			local spawnKeyPrefix = app.SpawnGUIDsObfuscated and "Debug" or "";
			local spawnBits = spawn_uid and tonumber(spawn_uid:sub(5), 16);
			if spawnBits then
				local showAliveTime = app.Settings:GetTooltipSetting(spawnKeyPrefix .. "Alive");
				local showSpawnTime = app.Settings:GetTooltipSetting(spawnKeyPrefix .. "Spawned");
				if showAliveTime or showSpawnTime then
					local serverTime = GetServerTime();
					local spawnTime = (serverTime - (serverTime % 2^23)) + bit.band(spawnBits, 0x7fffff);
					if spawnTime > serverTime then spawnTime = spawnTime - ((2^23) - 1); end
					if showAliveTime then self:AddDoubleLine(L.ALIVE, app.Modules.Color.Colorize(timeFormatter:Format(serverTime - spawnTime), app.Colors.White)); end
					if showSpawnTime then self:AddDoubleLine(L.SPAWNED, app.Modules.Color.Colorize(date(app.Settings:GetTooltipSetting("DateFormat"), spawnTime), app.Colors.White)); end
				end
			end
			if server_id and zone_uid and app.Settings:GetTooltipSetting(spawnKeyPrefix .. "Layer") then
				self:AddDoubleLine(L.LAYER, app.Modules.Color.Colorize((ServerUID and ServerUID ~= server_id and (server_id .. "-") or "") .. zone_uid, app.Colors.White));
			end
		end
		AttachTypicalSearchResults(self, "npcID", npc_id)
		app.AddTargetQuestItemToTooltip(self, guid)
	end
	return true;
end

-- Tooltip API Differences between Modern and Legacy APIs.
if TooltipDataProcessor and (app.GameBuildVersion > 60000 or app.IsForever) then
	-- 10.0.2
	-- https://wowpedia.fandom.com/wiki/Patch_10.0.2/API_changes#Tooltip_Changes
	-- many of these don't include an ID in-game so they don't attach results. maybe someday they will...
	---@diagnostic disable-next-line: deprecated
	local Enum_TooltipDataType, TooltipUtil = Enum.TooltipDataType, TooltipUtil;

	local function SafelyCheckTooltipForUnitInfo(tooltip)
		local ok, target, _, id = pcall(TooltipUtil.GetDisplayedUnit, tooltip)
		if ok then
			return target, _, id
		-- else app.PrintDebug("Failed GetDisplayedUnit",SafeGetName(tooltip))
		end
	end
	-- In Classic or where Blizzard hasn't ruined the game with secrets, we don't need the safety function
	if not C_Secrets or not C_Secrets.HasSecretRestrictions() then
		SafelyCheckTooltipForUnitInfo = TooltipUtil.GetDisplayedUnit
	end
	local TooltipTypes = {
		[Enum_TooltipDataType.Toy] = "itemID",
		[Enum_TooltipDataType.Item] = "itemID",
		-- [Enum_TooltipDataType.Spell] = "spellID",
		--[Enum_TooltipDataType.UnitAura] = "spellID",
		-- [Enum_TooltipDataType.Mount] = "spellID",	-- need special conversion
		--[Enum_TooltipDataType.Macro] = "spellID",	-- Possibly?
		[Enum_TooltipDataType.Achievement] = "achievementID",
		[Enum_TooltipDataType.Quest] = "questID",
		[Enum_TooltipDataType.QuestPartyProgress] = "questID",
		[Enum_TooltipDataType.BattlePet] = "speciesID",
		[Enum_TooltipDataType.CompanionPet] = "speciesID",
		[Enum_TooltipDataType.Currency] = "currencyID",
		[Enum_TooltipDataType.InstanceLock] = "instanceID",
		-- temp?
		decor = "decorID",
	};
	-- Currently, ATT has no desired handling for these types, and most instances of them are already
	-- ignored via GetOwner() check. But we can avoid that sooner since the tooltip type is provided
	local IgnoredTypes = {
		-- Excluding spells also ignores chat-linked Recipe tooltips
		-- [Enum_TooltipDataType.Spell] = true,
		[Enum_TooltipDataType.UnitAura] = true,
	}
	--[[
	for key,id in pairs(Enum_TooltipDataType) do
		if not TooltipTypes[id] then
			print("Not handling Tooltip Type", key, id);
		end
	end
	]]--

	local function RerenderCurrency(self, currencyID)
		-- only redraw the currency if that's what the tooltip still is
		if self:IsVisible() and self.ATT_SearchField == "currencyID" and self.ATT_SearchID == currencyID then
			---@diagnostic disable-next-line: redundant-parameter
			GameTooltip.SetCurrencyByID(self, currencyID, 1);
		end
	end
	local function AttachTooltip(self, ttdata)
		if self.AllTheThingsIgnored or not CanAttachTooltips() then return; end

		local ttType, ttId = ttdata and ttdata.type, nil;
		if ttType then
			-- Account for Blizzard Shenanigans
			-- This seems to be only Auras in combat right now anyway, maybe it's fine to ignore it
			if issecretvalue(ttType) then
				-- self:AddLine("This tooltip is a <secret> type and Blizzard won't let any addon know what it is because that will make the game less fun and enjoyable!", 0.8, 0.4, 0.4, 1);
				return true
			end
			ttId = ttdata.id;
			-- Debugging without ATT exclusions
			-- app.PrintDebug("TT",SafeGetName(self),ttType,ttId)
			-- app.PrintTable(ttdata)
			if IgnoredTypes[ttType] then
				return true
			end
		end

		-- Debug all of the available fields on the self.
		-- self:AddDoubleLine("Self", tostring(SafeGetName(self)));
		-- for i,j in pairs(self) do
		-- 	self:AddDoubleLine(tostring(i), tostring(j));
		-- end
		-- self:Show();

		-- Does this tooltip have an OnClear attached for ATT?
		if not self.AllTheThingsOnTooltipClearedHook then
			local tooltipName = SafeGetName(self);
			if tooltipName and HookableTooltips[tooltipName] then
				-- app.PrintDebug("Hooking ClearTooltip",tooltipName)
				pcall(self.HookScript, self, "OnTooltipCleared", ClearTooltip)
				-- if pcall(self.HookScript, self, "OnTooltipCleared", ClearTooltip) then
				-- 	app.PrintDebug("Hooked")
				-- end
				self.AllTheThingsOnTooltipClearedHook = true;
			else
				app.PrintDebug("Ignoring Tooltip",tooltipName)
				-- otherwise mark them as ignored so ATT doesn't process them
				self.AllTheThingsIgnored = true;
				return
			end
		end

		-- Does the tooltip have an owner?
		local owner = SafeGetOwner(self)
		-- app.PrintDebug("TT Owner",owner,SafeGetName(owner))
		if owner then
			if owner.SpellHighlightTexture	-- Action bars
			or owner.TrainBook		-- Spellbook spell tooltips
			or owner.Caster			-- Retail Death recap spell tooltips
			or owner.numericValue	-- character 'Mastery' tooltip
			or owner.spendTextShadows	-- Retail Talents UI tooltips
			or owner.IsEditing	-- Retail Cooldown Manager tooltips (maybe anything else in EditMode UI as well)
			then
				return true;
			end
			-- this is already covered by a default in-game tooltip line:
			-- AUCTION_HOUSE_BUCKET_VARIATION_EQUIPMENT_TOOLTIP = "Items in this group may vary in stats and appearance. Check the auction's tooltip before buying.";
			-- if owner.useCircularIconBorder and not self.AllTheThingsProcessing then
			--	-- print("AH General Item Tooltip")
			--	-- Generalized tooltip hover of a selected Auction Item -- not always accurate to the actual Items for sale
			-- 	self:AddLine(L.AUCTION_GENERALIZED_ITEM_WARNING);
			-- end
			-- print("AttachTooltip-HasOwner");

			--[[--]
			-- Debug all of the available fields on the owner.
			self:AddDoubleLine("GetOwner", tostring(SafeGetName(owner)));
			for i,j in pairs(owner) do
				self:AddDoubleLine(tostring(i), tostring(j));
			end
			self:Show();
			--]]--

			-- Adventure Guide map pins call their journal entry encounterID.
			-- Loot buttons also carry it, but need the item tooltip below.
			local journalEncounterID = owner.encounterID;
			if journalEncounterID and not owner.itemID then
				AttachTypicalSearchResults(self, "journalEncounterID", journalEncounterID)
				return true;
			end
		end

		local link, target, spellID, id, _;
		-- check what this tooltip is currently displaying, and keep that reference
		-- name, link, id
		_, link, id = TooltipUtil.GetDisplayedItem(self);
		if link and not link:find("%[]") then
			if self.AllTheThingsProcessing and self.AllTheThingsProcessing == link then
				return true;
			else
				self.AllTheThingsProcessing = link;
			end
		else
			-- 12.0.5: TooltipUtil.GetDisplayedUnit now errors inside certain instances when used by any addon
			local instance = IsInInstance()
			-- this was hotfixed at some point during 12.0.5 to not error anymore, still returns useless secret values
			if not instance then
				-- name, type, UID
				target, _, id = TooltipUtil.GetDisplayedUnit(self)
			else
				target, _, id = SafelyCheckTooltipForUnitInfo(self)
			end
			if target then
				-- Inside instances the unit can be secret. A secret can't be compared, so one kept from the previous call
				-- errored here on the next call; track those tooltips by their data instance instead.
				local processing = target
				if issecretvalue(target) then
					local dataInstanceID = ttdata and ttdata.dataInstanceID
					processing = "secret:" .. ((dataInstanceID and not issecretvalue(dataInstanceID)) and dataInstanceID or "")
				end
				if self.AllTheThingsProcessing and self.AllTheThingsProcessing == processing then
					return true;
				else
					self.AllTheThingsProcessing = processing;
				end
			elseif SafeGetName(self) == "ItemRefTooltip" then
				-- only allow spell info to attach to chat-link standalone ItemRefTooltip
				-- name, spellID
				_, spellID = TooltipUtil.GetDisplayedSpell(self);
				if spellID then
					if self.AllTheThingsProcessing and self.AllTheThingsProcessing == spellID then
						return true;
					else
						self.AllTheThingsProcessing = spellID;
					end
				end
			end
		end

		-- app.PrintDebug(SafeGetName(self),link,target,spellID,id,ttType,ttId)
		-- app.PrintTable(ttdata)

		--[[--]
		-- Debug all of the available fields on the tooltip.
		app.PrintDebug("Tooltip Data")
		for i,j in pairs(self) do
			app.PrintDebug(i,type(j),j);
		end
		-- self:Show();
		--]]--

		-- Does the tooltip have a target?
		if self.AllTheThingsProcessing and target and id then
			if TryShowUnitTooltipInfo(self, id, target) then
				return true;
			end
		end

		-- Does the tooltip have a spell? [Mount Journal, Action Bars, etc]
		if self.AllTheThingsProcessing and spellID then
			AttachTypicalSearchResults(self, "spellID", spellID)
			return true;
		end

		-- Does the tooltip have an itemlink?
		if self.AllTheThingsProcessing and link then
			-- app.PrintDebug("Search Item",link,id,ttId);
			local itemID = GetItemID(link);
			-- TODO: review if Blizzard ever fixes their tooltips returning the wrong Item link when using TooltipUtil.GetDisplayedItem
			-- on Auction House tooltips (i.e. Recipes) where one Item is nested inside another Item
			if itemID ~= ttId then
				-- app.PrintDebug("Mismatch TT data!",link,itemID,ttId)
				-- fallout to the generalized Item search below
			else
				AttachTooltipSearchResults(self, SearchForLink, link);
				return true;
			end
		end

		-- Check the extra data to see if there's an alternate search for the data
		if ttType then
			local knownSearchField = TooltipTypes[ttType];
			if not knownSearchField then
				-- other ways to search
				if ttId and app.ActiveRowReference and ttType == Enum_TooltipDataType.Spell then
					-- allow spell tooltip information when it's an ATT row
					knownSearchField = "spellID";
				end
				if ttType == Enum_TooltipDataType.Mount then
					knownSearchField = "spellID";
					ttId = select(2, C_MountJournal.GetMountInfoByID(ttId));
				end
				if ttType == Enum_TooltipDataType.Object then
					local objName = ttdata and ttdata.lines[1];
					objName = objName and objName.leftText;
					-- Forever hands out the Object's name as a secret in combat: match it against the map's Objects instead
					if issecretvalue(objName) then
						SecretUnitTooltip.TryAttach(self, objName, "object")
						return true
					end
					local objectID = GetBestObjectIDForName(objName);
					if objectID then
						knownSearchField = "objectID";
						ttId = objectID;
					end
				end
				if ttType == Enum_TooltipDataType.MinimapMouseover then
					local content = ttdata.lines;
					if content and #content > 0 then
						local text = content[1].leftText;
						-- minimap mouseover text can be secret (12.0+), and splitting it errors
						if not text or issecretvalue(text) then return true; end
						local arr = { ("|"):split(text) };
						if #arr == 3 then text = arr[3]:sub(2); end
						local objectID = GetBestObjectIDForName(text);
						if objectID then
							knownSearchField = "objectID";
							ttId = objectID;
						end
					end
				end
			end
			if knownSearchField and ttId then
				-- app.PrintDebug("TT Search",knownSearchField,ttId)
				AttachTypicalSearchResults(self, knownSearchField, ttId)
				if self.ATT_AttachComplete == false then
					if knownSearchField == "currencyID" then
						app.CallbackHandlers.DelayedCallback(RerenderCurrency, 0.05, self, ttId)
					else
						app.ReshowGametooltip(self)
					end
				end
				return true;
			end
			-- app.PrintDebug("AttachTooltip-No Search",ttType,ttId)
		end
		-- app.PrintDebug("AttachTooltip-Return");
	end

	app.AddEventRegistration("TOOLTIP_DATA_UPDATE", function(...)
		app.ReshowGametooltip()
	end);
	app.AddEventHandler("OnReady", function()
		-- The registered function also feeds app.Timing while a recording runs
		TooltipDataProcessor.AddTooltipPostCall(TooltipDataProcessor.AllTypes, function(self, ttdata)
			local Timing = app.Timing
			if not (Timing and Timing.Enabled) then return AttachTooltip(self, ttdata) end
			local started = Timing.Begin()
			local result = AttachTooltip(self, ttdata)
			Timing.End("tooltip: attach (all)", started)
			return result
		end)
		-- TooltipDataProcessor.AddTooltipPostCall(Enum_TooltipDataType.Item, OnTooltipSetItem)
	end);
	app.ForceAttachTooltip = AttachTooltip
else
	-- Pre-10.0.2 (Legacy)
	local function AttachTooltip(self)
		if self.AllTheThingsIgnored or not CanAttachTooltips() then return; end
		if not self.AllTheThingsProcessing then
			self.AllTheThingsProcessing = true;

			-- Does this tooltip have an OnClear attached for ATT since it can handle content which ATT will attach to?
			if not self.AllTheThingsOnTooltipClearedHook then
				local tooltipName = SafeGetName(self);
				if tooltipName and HookableTooltips[tooltipName] then
					-- app.PrintDebug("Hooking ClearTooltip",tooltipName)
					pcall(self.HookScript, self, "OnTooltipCleared", ClearTooltip)
					self.AllTheThingsOnTooltipClearedHook = true;
				else
					--app.PrintDebug("Ignoring Tooltip",tooltipName)
					-- otherwise mark them as ignored so ATT doesn't process them
					self.AllTheThingsIgnored = true;
					return;
				end
			end

			local numLines = self:NumLines();
			if numLines > 0 then
				--[[--
				-- Debug all of the available fields on the tooltip.
				for i,j in pairs(self) do
					self:AddDoubleLine(tostring(i), tostring(j));
				end
				self:Show();
				self:AddDoubleLine("GetItem", tostring(select(2, self:GetItem()) or "nil"));
				self:AddDoubleLine("GetSpell", tostring(select(2, self:GetSpell()) or "nil"));
				self:AddDoubleLine("GetUnit", tostring(select(2, self:GetUnit()) or "nil"));
				--]]--

				-- Does the tooltip have a target?
				local target = select(2, self:GetUnit());
				if target then
					-- Yes.
					local guid = UnitGUID(target);
					if guid and TryShowUnitTooltipInfo(self, guid) then
						return true;
					end
				end

				-- Does the tooltip have an owner?
				local owner = SafeGetOwner(self)

				-- Does the tooltip have a spell? [Mount Journal, Action Bars, etc]
				local spellID = select(2, self:GetSpell());
				if spellID then
					if owner and owner.SpellHighlightTexture then
						-- Actionbars, don't want that.
						return true;
					end
					AttachTooltipSearchResults(self, SearchForField, "spellID", spellID);
					self:Show();
					return true;
				end

				-- Does the tooltip have an itemlink?
				local itemName, link = self:GetItem();
				if link then
					if owner and owner.cooldownWrapper then
						local parent = owner:GetParent();
						if parent then
							parent = parent:GetParent();
							if parent and parent.fanfareToys then
								-- Toy Box, it needs a Show call.
								-- Also the ToyBox UI is broken and returns the wrong item information when you look at any other item's tooltip before looking at the toybox.
								local leftSide = _G[SafeGetName(self) .. "TextLeft1"]:GetText();
								if itemName ~= leftSide then link = select(2, GetItemInfo(leftSide)); end
								AttachTooltipSearchResults(self, SearchForLink, link);
								self:Show();
								return true;
							end
						end
					end

					-- Normal item tooltip, not on the Toy Box.
					AttachTooltipSearchResults(self, SearchForLink, link);
					if app.GameBuildVersion > 40000 then self:Show(); end
					return true;
				end

				-- If the owner has a ref, it's an ATT row. Ignore it.
				if owner and owner.ref then return true; end

				local objectID = GetBestObjectIDForName(_G[SafeGetName(self) .. "TextLeft1"]:GetText());
				if objectID then
					AttachTooltipSearchResults(self, SearchForField, "objectID", objectID);
					self:Show();
					return true;
				end
			end
		end
	end

	GameTooltip:HookScript("OnTooltipSetQuest", AttachTooltip);
	GameTooltip:HookScript("OnTooltipSetItem", AttachTooltip);
	GameTooltip:HookScript("OnTooltipSetUnit", AttachTooltip);
	GameTooltip:HookScript("OnUpdate", AttachTooltip);	-- This was necessary for object tooltips in classic!
	ItemRefTooltip:HookScript("OnTooltipSetQuest", AttachTooltip);
	ItemRefTooltip:HookScript("OnTooltipSetItem", AttachTooltip);
	ItemRefShoppingTooltip1:HookScript("OnTooltipSetQuest", AttachTooltip);
	ItemRefShoppingTooltip1:HookScript("OnTooltipSetItem", AttachTooltip);
	ItemRefShoppingTooltip2:HookScript("OnTooltipSetQuest", AttachTooltip);
	ItemRefShoppingTooltip2:HookScript("OnTooltipSetItem", AttachTooltip);

	GameTooltip:HookScript("OnShow", AttachTooltip);
	ItemRefTooltip:HookScript("OnShow", AttachTooltip);
	ItemRefShoppingTooltip1:HookScript("OnShow", AttachTooltip);
	ItemRefShoppingTooltip2:HookScript("OnShow", AttachTooltip);

	local WorldMapTooltip = WorldMapTooltip;
	if WorldMapTooltip then
		WorldMapTooltip.ItemTooltip.Tooltip:HookScript("OnTooltipSetQuest", AttachTooltip);
		WorldMapTooltip.ItemTooltip.Tooltip:HookScript("OnTooltipSetItem", AttachTooltip);
		WorldMapTooltip.ItemTooltip.Tooltip:HookScript("OnTooltipSetUnit", AttachTooltip);
		WorldMapTooltip:HookScript("OnTooltipSetItem", AttachTooltip);
		WorldMapTooltip:HookScript("OnTooltipSetQuest", AttachTooltip);
		WorldMapTooltip:HookScript("OnShow", AttachTooltip);
	end

	local GameTooltip_SetLFGDungeonReward = GameTooltip.SetLFGDungeonReward;
	if GameTooltip_SetLFGDungeonReward then
		---@diagnostic disable-next-line: duplicate-set-field
		GameTooltip.SetLFGDungeonReward = function(self, dungeonID, rewardIndex)
			GameTooltip_SetLFGDungeonReward(self, dungeonID, rewardIndex);
			if CanAttachTooltips() then
				local name, texturePath, quantity, isBonusReward, spec, itemID = GetLFGDungeonRewardInfo(dungeonID, rewardIndex);
				if itemID then
					if spec == "item" then
						AttachTooltipSearchResults(self, SearchForField, "itemID", itemID);
						self:Show();
					elseif spec == "currency" then
						AttachTooltipSearchResults(self, SearchForField, "currencyID", itemID);
						self:Show();
					end
				end
			end
		end
	end

	local GameTooltip_SetLFGDungeonShortageReward = GameTooltip.SetLFGDungeonShortageReward;
	if GameTooltip_SetLFGDungeonShortageReward then
		---@diagnostic disable-next-line: duplicate-set-field
		GameTooltip.SetLFGDungeonShortageReward = function(self, dungeonID, shortageSeverity, lootIndex)
			--app.PrintDebug("GameTooltip.SetLFGDungeonShortageReward",dungeonID, shortageSeverity, lootIndex );
			GameTooltip_SetLFGDungeonShortageReward(self, dungeonID, shortageSeverity, lootIndex);
			if CanAttachTooltips() then
				local name, texturePath, quantity, isBonusReward, spec, itemID = GetLFGDungeonShortageRewardInfo(dungeonID, shortageSeverity, lootIndex);
				if itemID then
					if spec == "item" then
						AttachTooltipSearchResults(self, SearchForField, "itemID", itemID);
						self:Show();
					elseif spec == "currency" then
						AttachTooltipSearchResults(self, SearchForField, "currencyID", itemID);
						self:Show();
					end
				end
			end
		end
	end

	local GameTooltip_SetCurrencyByID = GameTooltip.SetCurrencyByID;
	---@diagnostic disable-next-line: duplicate-set-field
	GameTooltip.SetCurrencyByID = function(self, currencyID, count)
		if GameTooltip_SetCurrencyByID then
			---@diagnostic disable-next-line: redundant-parameter
			GameTooltip_SetCurrencyByID(self, currencyID, count);
		end
		if CanAttachTooltips() then
			AttachTooltipSearchResults(self, SearchForField, "currencyID", currencyID);
			self:Show();
		end
	end

	local GameTooltip_SetCurrencyToken = GameTooltip.SetCurrencyToken;
	if GameTooltip_SetCurrencyToken then
		---@diagnostic disable-next-line: undefined-global
		local GetCurrencyListInfo = GetCurrencyListInfo;
		---@diagnostic disable-next-line: duplicate-set-field
		GameTooltip.SetCurrencyToken = function(self, tokenID)
			GameTooltip_SetCurrencyToken(self, tokenID);
			if CanAttachTooltips() then
				-- Determine what kind of list data this is. (Blizzard is whack and using this API call for headers too...)
				local currencyID = select(12, GetCurrencyListInfo(tokenID));
				if currencyID then
					AttachTooltipSearchResults(self, SearchForField, "currencyID", currencyID);
					self:Show();
				end
			end
		end
	end

	-- Wrath has a really dumb thing that pulses tooltip updates.
	if app.IsClassic and app.GameBuildVersion > 11403 then
		-- The tooltip for whatever changed the cursor shows within a frame or two. If it hasn't after this many seconds,
		-- stop waiting rather than checking every frame until some later tooltip shows.
		local MaxWaitSeconds = 1
		app:RegisterEvent("CURSOR_CHANGED");
		app.events.CURSOR_CHANGED = function()
			app:StartATTCoroutine("UpdateTooltip", function()
				local giveUpAt = GetTime() + MaxWaitSeconds
				while not GameTooltip:IsShown() do
					if GetTime() > giveUpAt then return false end
					coroutine.yield();
				end
				AttachTooltip(GameTooltip);
			end);
		end
	end
end

-- Tooltip API Implementation
-- Access via AllTheThings.Modules.Tooltip
local api = {};
app.Modules.Tooltip = api;
api.AttachTooltipInformation = AttachTooltipInformation;
api.AttachTooltipInformationEntry = AttachTooltipInformationEntry;
api.AttachTooltipSearchResults = AttachTooltipSearchResults;
api.GetBestObjectIDForName = GetBestObjectIDForName;
app.AddEventHandler("OnLoad", function()
	SearchForLink = app.SearchForLink;
	GetPlayerPosition = app.GetPlayerPosition
	OnLoad_CacheObjectNames();
end);


-- TODO: This is referenced in addon database code in classic, refactor this.
-- Don't worry about optimizing it for now.
local function PrepareShoppingTooltips(owner, count)
	if not owner then owner = GameTooltip; end

	-- Quick maths
	-- Taken from https://github.com/Ennie/wow-ui-source/blob/master/FrameXML/GameTooltip.lua
	---@diagnostic disable-next-line: undefined-field
	local shoppingTooltip1, shoppingTooltip2, shoppingTooltip3 = unpack(GameTooltip.shoppingTooltips);
	local leftPos, rightPos = (owner:GetLeft() or 0), (owner:GetRight() or 0);
	if GetScreenWidth() - rightPos < leftPos then
		side = "left";
	else
		side = "right";
	end

	if owner == GameTooltip then
		-- see if we should slide the tooltip
		local anchorType = owner:GetAnchorType();
		if anchorType and anchorType ~= "ANCHOR_PRESERVE" then
			local totalWidth = shoppingTooltip1:GetWidth();
			if count > 1 then totalWidth = totalWidth + shoppingTooltip2:GetWidth(); end
			if count > 2 then totalWidth = totalWidth + shoppingTooltip3:GetWidth(); end
			if ( (side == "left") and (totalWidth > leftPos) ) then
				owner:SetAnchorType(anchorType, (totalWidth - leftPos), 0);
			elseif ( (side == "right") and (rightPos + totalWidth) > GetScreenWidth() ) then
				owner:SetAnchorType(anchorType, -((rightPos + totalWidth) - GetScreenWidth()), 0);
			end
		end
	end

	-- anchor the compare tooltips
	if count > 2 then
		shoppingTooltip3:SetOwner(owner, "ANCHOR_NONE");
		shoppingTooltip3:ClearAllPoints();
		if side == "left" then
			shoppingTooltip3:SetPoint("TOPRIGHT", owner, "TOPLEFT", 0, -10);
		else
			shoppingTooltip3:SetPoint("TOPLEFT", owner, "TOPRIGHT", 0, -10);
		end
		if shoppingTooltip3.attHelper then shoppingTooltip3:attHelper(); end
		shoppingTooltip1:SetOwner(shoppingTooltip3, "ANCHOR_NONE");
	else
		shoppingTooltip1:SetOwner(owner, "ANCHOR_NONE");
	end
	shoppingTooltip1:ClearAllPoints();
	if side == "left" then
		if count > 2 then
			shoppingTooltip1:SetPoint("TOPRIGHT", shoppingTooltip3, "TOPLEFT", 0, 0);
		else
			shoppingTooltip1:SetPoint("TOPRIGHT", owner, "TOPLEFT", 0, -10);
		end
	else
		if count > 2 then
			shoppingTooltip1:SetPoint("TOPLEFT", shoppingTooltip3, "TOPRIGHT", 0, 0);
		else
			shoppingTooltip1:SetPoint("TOPLEFT", owner, "TOPRIGHT", 0, -10);
		end
	end
	if shoppingTooltip1.attHelper then shoppingTooltip1:attHelper(); end

	if count > 1 then
		shoppingTooltip2:SetOwner(shoppingTooltip1, "ANCHOR_NONE");
		shoppingTooltip2:ClearAllPoints();
		if side == "left" then
			shoppingTooltip2:SetPoint("TOPRIGHT", shoppingTooltip1, "TOPLEFT", 0, 0);
		else
			shoppingTooltip2:SetPoint("TOPLEFT", shoppingTooltip1, "TOPRIGHT", 0, 0);
		end
		if shoppingTooltip2.attHelper then shoppingTooltip2:attHelper(); end
	end

	return shoppingTooltip1, shoppingTooltip2, shoppingTooltip3;
end
local function ShowItemCompareTooltips(...)
	local items = { ... };
	local count = #items;
	if count > 0 then
		for i,item in ipairs(items) do
			---@diagnostic disable-next-line: undefined-field
			local shoppingTooltip = GameTooltip.shoppingTooltips[i];
			if shoppingTooltip then
				shoppingTooltip.attItemData = type(item) == "number" and select(2, GetItemInfo(item)) or item;
				shoppingTooltip.attHelper = function(tooltip)
					pcall(tooltip.SetHyperlink, tooltip, tooltip.attItemData);
					tooltip.attItemData = nil;
					tooltip.attHelper = nil;
					tooltip:Show();
				end
			else
				break;
			end
		end
		return PrepareShoppingTooltips(GameTooltip, count);
	end
end
app.ShowItemCompareTooltips = ShowItemCompareTooltips;

-- Battle Pet Tooltip Integration with TSM (if available)
if BattlePetTooltip then
	function UpdateBattlePetTooltip(tooltip)
		if not tooltip.attBattlePetOnUpdateHooked then
			tooltip.attBattlePetOnUpdateHooked = 1;
			tooltip:HookScript("OnUpdate", UpdateBattlePetTooltip)
		end
		if tooltip:IsShown() and app.Settings:GetTooltipSetting("EnablePetCageTooltips") then
			if CanAttachTooltips() then
				local shoppingTooltip = TSMExtraTooltip3;
				if shoppingTooltip then
					if not shoppingTooltip.attBattlePetAttached then
						shoppingTooltip.attBattlePetAttached = 1;
						shoppingTooltip:AddLine(" ");
						AttachTooltipSearchResults(shoppingTooltip, SearchForField, "speciesID", tooltip.attSpeciesID);
						shoppingTooltip:Show();
						if not tooltip.attBattlePetOnHideForTSMHooked then
							tooltip.attBattlePetOnHideForTSMHooked = 1;
							tooltip:HookScript("OnHide", function()
								shoppingTooltip.attBattlePetAttached = nil;
							end)
						end
					end
					return;
				end

				---@diagnostic disable-next-line: undefined-field
				shoppingTooltip = GameTooltip.shoppingTooltips[1];
				if shoppingTooltip then
					shoppingTooltip.attHelper = function(t)
						t:ClearLines();
						AttachTooltipSearchResults(t, SearchForField, "speciesID", tooltip.attSpeciesID);
						t.attHelper = nil;
						t:Show();
					end
					if not tooltip.attBattlePetOnHideHooked then
						tooltip.attBattlePetOnHideHooked = 1;
						tooltip:HookScript("OnHide", function()
							shoppingTooltip:Hide();
						end)
					end
					PrepareShoppingTooltips(tooltip, 1);
				end
			else
				---@diagnostic disable-next-line: undefined-field
				local shoppingTooltip = GameTooltip.shoppingTooltips[1];
				if shoppingTooltip and shoppingTooltip:IsShown() then
					shoppingTooltip:Hide();
				end
			end
		end
	end
	function BattlePetTooltipTemplate_SetBattlePetHook(tooltip, data)
		if data and data.speciesID then
			tooltip.attSpeciesID = data.speciesID;
			C_Timer.After(0.01, function()
				UpdateBattlePetTooltip(tooltip);
			end);
		end
	end
	hooksecurefunc("BattlePetTooltipTemplate_SetBattlePet", BattlePetTooltipTemplate_SetBattlePetHook);
end
