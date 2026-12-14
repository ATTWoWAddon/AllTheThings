---@diagnostic disable: deprecated
local appName, _ = ...
_.AddEventHandler("OnBuildDataCache", function(categories)
local h,i,n,r,s=_.CreateCustomHeader,_.CreateItem,_.CreateNPC,_.CreateRecipe,_.CreateItemSource;
categories.WorldEvents=
h(-734,{SortPriority=75,g={
h(-723,{lvl=60,g={
h(-19,{crs={14454,14457},g={
i(19268,{spellID=23679})}}),
n(14457,{coords={
[1452]={{54.6,42.6}}},description="This is only available during an Elemental Invasion.",g={
r(26279,{itemID=21548,learnedAt=290,requireSkill=10658,skillID=2945}),
r(8782,{itemID=7091,learnedAt=125,requireSkill=197,skillID=2948}),
i(18678,{f=51,lvl=56}),
i(18679,{f=52,lvl=56})}}),
n(14454,{coords={
[1451]={{17.6,27},{26.6,29.6},{31,23.6},{32.2,17.2}}},description="This is only available during an Elemental Invasion.",g={
r(26279,{itemID=21548,learnedAt=290,requireSkill=10658,skillID=2945}),
s(163625,18676,{f=6,loc=45}),
s(163626,18677,{f=3})}})}})}})
end)
