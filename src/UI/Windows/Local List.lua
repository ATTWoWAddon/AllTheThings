-- App locals
local _, app = ...;
local L = app.L;
local contains = app.contains;

-- Global locals
local ipairs, setmetatable
	= ipairs, setmetatable;
local C_Map_GetMapInfo = C_Map.GetMapInfo;
local HasCoordOnMap = app.HasCoordOnMap;

-- Local variables
local __currentMapID;
function LocalMapFilter(group)
	if group.UiMapID then
		if group.UiMapID == __currentMapID then
			return true;
		end
	elseif group.coords and HasCoordOnMap(group.coords, __currentMapID) then
		return true;
	end
	if group.maps and contains(group.maps, __currentMapID) then
		return true;
	end
end
local CachedLocalMapData = setmetatable({}, {
	__index = function(cachedLocalMapData, mapID)
		if mapID then
			__currentMapID = mapID;
			local results = app:BuildSearchFilteredResponse(app:GetDatabaseRoot().g, LocalMapFilter);
			if results and #results > 0 then
				cachedLocalMapData[mapID] = results;
				return results;
			else
				-- If we don't have any map data on this area, report it to the chat window.
				print("No map found for this location ", app.GetMapName(mapID), " [", mapID, "]");

				local mapInfo = C_Map_GetMapInfo(mapID);
				if mapInfo then
					local mapPath = mapInfo.name or ("Map ID #" .. mapID);
					mapID = mapInfo.parentMapID;
					while mapID do
						mapInfo = C_Map_GetMapInfo(mapID);
						if mapInfo then
							mapPath = (mapInfo.name or ("Map ID #" .. mapID)) .. " > " .. mapPath;
							mapID = mapInfo.parentMapID;
						else
							break;
						end
					end
					print("Path: ", mapPath);
				end
				print("Please report this to the ATT Discord! Thanks! ", app.Version);
				cachedLocalMapData[mapID] = false;
				return false;
			end
		end
	end
});

-- Implementation
app:CreateWindow("Local List", {
	SettingsGroup = "Main",
	SettingsOrder = 3,
	AllowCompleteSound = true,
	Defaults = {
		["y"] = 0,
		["x"] = 0,
		["scale"] = 0.7,
		["width"] = 360,
		["height"] = 176,
		["point"] = "BOTTOMRIGHT",
		["relativePoint"] = "BOTTOMRIGHT",
	},
	Commands = {
		"attlocal",
	},
	OnInit = function(self, handlers)
		self:SetData(app.CreateRawText(L.LOCAL_LIST, {
			icon = app.asset("Category_Zones"),
			description = L.LOCAL_LIST_TOOLTIP,
			visible = true,
			expanded = true,
			back = 1,
			indent = 0,
			OnUpdate = function(t)
				local data = CachedLocalMapData[self.UiMapID];
				if data and data ~= t.g then
					t.g = data;
					self:AssignChildren();
					self:ExpandData(true);
				end
			end,
		}));
		self.SetMapID = function(self, mapID, show)
			if mapID and mapID ~= self.UiMapID then
				self.UiMapID = mapID;
				self:Rebuild();
			end
			if show then
				self:Show();
			end
		end
	end,
	OnLoad = function(self, settings)
		-- Older window settings stored the same UI view under mapID.
		self:SetMapID(app.CurrentMapID or settings.UiMapID or settings.mapID);
		app.AddEventHandler("OnCurrentMapIDChanged", function()
			self:SetMapID(app.CurrentMapID);
		end);
	end,
	OnSave = function(self, settings)
		settings.UiMapID, settings.mapID = self.UiMapID, nil;
	end,
});
