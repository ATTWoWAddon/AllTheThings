-- Some achievement criteria refer to a UI view that only appears in another
-- group's maps list. The Parser needs a source node for the merge. Redirect
-- the old UiMapID to the UI view that owns that content in this client.
-- Add a mapping only after checking the source when the Parser reports
-- "WARN: Failed to merge data which requires a Source: [UiMapID]:[###]".
-- The number in place of ### is the missing UI view.

for mapID,newMapID in pairs({
	-- #if AFTER CATA
	[224] = THE_CAPE_OF_STRANGLETHORN,
	-- #endif
	-- #if AFTER 8.1.5
	[1339] = WARSONG_GULCH,
	-- #endif
	-- #if AFTER DF
	[2199] = THALDRASZUS,
	-- #endif
	-- #if AFTER TWW
	[2270] = AZJ_KAHET,
	[2271] = ISLE_OF_DORN,
	[2272] = THE_RINGING_DEEPS,
	[2273] = HALLOWFALL,
	-- #endif
}) do
	MAPID_MERGE_REPLACEMENTS[mapID] = newMapID;
end
