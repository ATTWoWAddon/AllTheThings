-- Optional parts this database is built with, exported for the addon as app.DBFeatures (see src/DB Features.lua).
-- A feature is listed only when its Parser tag is set, so the table doesn't exist in a build without any of them.

-- #if OBJECTIVES
-- Quest Objectives: objective() groups under Quests
ExportDB.DBFeatures.Objectives = true;
-- #endif
