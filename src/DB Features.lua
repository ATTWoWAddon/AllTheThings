-- Flags for the optional parts the loaded database was built with.
-- Loaded right after ReferenceDB.lua, which holds app.DBFeatures (exported by .contrib/.db/shared/constants/DBFeatures.lua).
local app = select(2, ...);
local features = app.DBFeatures;

-- Quest Objectives (objective() groups under Quests) exist in databases built with the Parser's OBJECTIVES tag.
-- A database compiled before DBFeatures existed doesn't say, and then every flavour except Retail has them.
if features then
	app.SupportsObjectives = features.Objectives and true or false;
else
	app.SupportsObjectives = not app.IsRetail;
end
