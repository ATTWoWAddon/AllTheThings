---@diagnostic disable: deprecated
local appName, _ = ...
_.AddEventHandler("OnBuildDataCache", function(categories)
local h,i,n,r,s=_.CreateCustomHeader,_.CreateItem,_.CreateNPC,_.CreateRecipe,_.CreateItemSource;
categories.WorldEvents=
h(-734,{SortPriority=75,g={
h(-723,{lvl=60,g={
h(-19,{crs={14454,14457,14461,14464},g={
i(19268,{spellID=23679})}}),
n(14464,{coords={14470726002000,14470770002420,14470772001660,14470800002420,14470826002100},description="This is only available during an Elemental Invasion.",g={
s(163624,18673,{f=8}),
i(18674,{f=52,lvl=54})}}),
n(14461,{coords={14490446004600,14490454005480,14490482004120,14490516005760,14490532004180,14490556005740,14490566004280,14490566004820},description="This is only available during an Elemental Invasion.",g={
s(163622,18671,{f=23}),
s(163623,18672,{f=1})}}),
n(14457,{coords=14520546004260,description="This is only available during an Elemental Invasion.",g={
r(26279,{itemID=21548,learnedAt=290,requireSkill=10658,skillID=2945}),
r(8782,{itemID=7091,learnedAt=125,requireSkill=197,skillID=2948}),
i(18678,{f=51,lvl=56}),
i(18679,{f=52,lvl=56})}}),
n(14454,{coords={14510176002700,14510266002960,14510310002360,14510322001720},description="This is only available during an Elemental Invasion.",g={
r(26279,{itemID=21548,learnedAt=290,requireSkill=10658,skillID=2945}),
s(163625,18676,{f=6,loc=45}),
s(163626,18677,{f=3})}})}})}})
end)
