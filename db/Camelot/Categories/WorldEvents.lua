---@diagnostic disable: deprecated
local appName, _ = ...
_.AddEventHandler("OnBuildDataCache", function(categories)
local h,i,n,r,s=_.CreateCustomHeader,_.CreateItem,_.CreateNPC,_.CreateRecipe,_.CreateItemSource;
categories.WorldEvents=
h(-734,{SortPriority=75,g={
h(-723,{lvl=60,g={
h(-19,{crs={14454,14457,14461,14464},g={
i(19268,{spellID=23679})}}),
n(14464,{coords={
[1447]={{72.6,20},{77,24.2},{77.2,16.6},{80,24.2},{82.6,21}}},description="This is only available during an Elemental Invasion.",g={
s(163624,18673,{f=8}),
i(18674,{f=52,lvl=54})}}),
n(14461,{coords={
[1449]={{44.6,46},{45.4,54.8},{48.2,41.2},{51.6,57.6},{53.2,41.8},{55.6,57.4},{56.6,42.8},{56.6,48.2}}},description="This is only available during an Elemental Invasion.",g={
s(163622,18671,{f=23}),
s(163623,18672,{f=1})}}),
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
