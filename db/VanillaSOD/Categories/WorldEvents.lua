if not (C_Seasons and C_Seasons.GetActiveSeason() == 2) then return end
---@diagnostic disable: deprecated
local appName, _ = ...
_.AddEventHandler("OnBuildDataCache", function(categories)
local ach,h,i,mnt,n,q,qo,r,s=_.CreateAchievement,_.CreateCustomHeader,_.CreateItem,_.CreateMount,_.CreateNPC,_.CreateQuest,_.CreateQuestObjective,_.CreateRecipe,_.CreateItemSource;
categories.WorldEvents=
h(-734,{SortPriority=75,g={
h(-723,{awp=10400,lvl=60,phase=1608,g={
h(-19,{awp=10600,crs={14454,14457,14461,14464},phase=1609,g={
i(19268,{q=3})}}),
n(14464,{coords={14470726002000,14470770002420,14470772001660,14470800002420,14470826002100},description="This is only available during an Elemental Invasion.",g={
s(163624,18673,{f=8,lvl=54,q=3}),
i(18674,{f=52,lvl=54,q=2})}}),
n(14461,{coords={14490446004600,14490454005480,14490482004120,14490516005760,14490532004180,14490556005740,14490566004280,14490566004820},description="This is only available during an Elemental Invasion.",g={
s(163622,18671,{f=23,lvl=54,q=3}),
s(163623,18672,{f=1,lvl=54,q=2})}}),
n(14457,{coords=14520546004260,description="This is only available during an Elemental Invasion.",g={
r(26279,{itemID=21548,learnedAt=300,q=3,requireSkill=10658}),
r(8782,{itemID=7091,learnedAt=150,q=2,requireSkill=197}),
i(18678,{f=51,lvl=56,q=3}),
i(18679,{f=52,lvl=56,q=2})}}),
n(14454,{coords={14510176002700,14510266002960,14510310002360,14510322001720},description="This is only available during an Elemental Invasion.",g={
r(26279,{itemID=21548,learnedAt=300,q=3,requireSkill=10658}),
s(163625,18676,{f=6,loc=45,lvl=56,q=3}),
s(163626,18677,{f=3,lvl=56,q=2})}})}}),
h(-481,{maps={1454,1455},phase=1610,g={
h(-210,{r=2,g={
q(8811,{coords={14530552006470,14550593006410},description="Grants 5 reputation with Stormwind",qgs={15735,15766},r=2,repeatable=1,g={
qo(1,{cost={{"i",21436,1}}})}}),
q(8830,{coords={14530552006470,14550593006410},description="Grants 5 reputation with Stormwind",qgs={15735,15766},r=2,repeatable=1,sourceQuest=8811,g={
qo(1,{cost={{"i",21436,1}}})}}),
q(8812,{coords={14550432004650,14550610007710},description="Grants 5 reputation with Ironforge",qgs={15734,15764},r=2,repeatable=1,g={
qo(1,{cost={{"i",21436,1}}})}}),
q(8834,{coords={14550432004650,14550610007710},description="Grants 5 reputation with Ironforge",qgs={15734,15764},r=2,repeatable=1,sourceQuest=8812,g={
qo(1,{cost={{"i",21436,1}}})}}),
q(8813,{coords={14550591006550,14570382003870},description="Grants 5 reputation with Darnassus",qgs={15731,15762},r=2,repeatable=1,g={
qo(1,{cost={{"i",21436,1}}})}}),
q(8836,{coords={14550591006550,14570382003870},description="Grants 5 reputation with Darnassus",qgs={15731,15762},r=2,repeatable=1,sourceQuest=8813,g={
qo(1,{cost={{"i",21436,1}}})}}),
q(8814,{coords={14550633007370,14550697004600},description="Grants 5 reputation with Gnomeregan",qgs={15733,15763},r=2,repeatable=1,g={
qo(1,{cost={{"i",21436,1}}})}}),
q(8838,{coords={14550633007370,14550697004600},description="Grants 5 reputation with Gnomeregan",qgs={15733,15763},r=2,repeatable=1,sourceQuest=8814,g={
qo(1,{cost={{"i",21436,1}}})}}),
q(8819,{coords={14530552006470,14550593006410},description="Grants 150 reputation with Stormwind",qgs={15735,15766},r=2,repeatable=1,g={
qo(1,{cost={{"i",21436,10}}})}}),
q(8831,{coords={14530552006470,14550593006410},description="Grants 150 reputation with Stormwind",qgs={15735,15766},r=2,repeatable=1,sourceQuest=8819,g={
qo(1,{cost={{"i",21436,10}}})}}),
q(8820,{coords={14550432004650,14550610007710},description="Grants 150 reputation with Ironforge",qgs={15734,15764},r=2,repeatable=1,g={
qo(1,{cost={{"i",21436,10}}})}}),
q(8835,{coords={14550432004650,14550610007710},description="Grants 150 reputation with Ironforge",qgs={15734,15764},r=2,repeatable=1,sourceQuest=8820,g={
qo(1,{cost={{"i",21436,10}}})}}),
q(8821,{coords={14550591006550,14570382003870},description="Grants 150 reputation with Darnassus",qgs={15731,15762},r=2,repeatable=1,g={
qo(1,{cost={{"i",21436,10}}})}}),
q(8837,{coords={14550591006550,14570382003870},description="Grants 150 reputation with Darnassus",qgs={15731,15762},r=2,repeatable=1,sourceQuest=8821,g={
qo(1,{cost={{"i",21436,10}}})}}),
q(8822,{coords={14550633007370,14550697004600},description="Grants 150 reputation with Gnomeregan",qgs={15733,15763},r=2,repeatable=1,g={
qo(1,{cost={{"i",21436,10}}})}}),
q(8839,{coords={14550633007370,14550697004600},description="Grants 150 reputation with Gnomeregan",qgs={15733,15763},r=2,repeatable=1,sourceQuest=8822,g={
qo(1,{cost={{"i",21436,10}}})}}),
q(8846,{coords=14550613007420,lvl=10,qg=15701,r=2,repeatable=1,g={
qo(1,{cost={{"i",21436,5}}}),
i(21509,{b=1,q=1})}}),
q(8847,{coords=14550613007420,lvl=20,qg=15701,r=2,repeatable=1,g={
qo(1,{cost={{"i",21436,10}}}),
i(21510,{b=1,q=1})}}),
q(8848,{coords=14550613007420,lvl=30,qg=15701,r=2,repeatable=1,g={
qo(1,{cost={{"i",21436,15}}}),
i(21511,{b=1,q=1})}}),
q(8849,{coords=14550613007420,lvl=40,qg=15701,r=2,repeatable=1,g={
qo(1,{cost={{"i",21436,20}}}),
i(21512,{b=1,q=1})}}),
q(8850,{coords=14550613007420,lvl=50,qg=15701,r=2,repeatable=1,g={
qo(1,{cost={{"i",21436,30}}}),
i(21513,{b=1,q=1})}}),
q(8509,{coords=14550713007140,qg=15445,r=2,g={
qo(1,{cost={{"i",8836,20}}}),
i(21436,{b=1,q=1}),
i(21513,{b=1,q=1})}}),
q(8510,{coords=14550713007140,qg=15445,r=2,repeatable=1,sourceQuest=8509,g={
qo(1,{cost={{"i",8836,20}}}),
i(21436,{b=1,q=1}),
i(21513,{b=1,q=1})}}),
q(8492,{coords=14550641006550,qg=15383,r=2,g={
qo(1,{cost={{"i",2840,20}}}),
i(21436,{b=1,q=1}),
i(21509,{b=1,q=1})}}),
q(8493,{coords=14550641006550,qg=15383,r=2,repeatable=1,sourceQuest=8492,g={
qo(1,{cost={{"i",2840,20}}}),
i(21436,{b=1,q=1}),
i(21509,{b=1,q=1})}}),
q(8494,{coords=14550655006390,qg=15431,r=2,g={
qo(1,{cost={{"i",3575,20}}}),
i(21436,{b=1,q=1}),
i(21511,{b=1,q=1})}}),
q(8495,{coords=14550655006390,qg=15431,r=2,repeatable=1,sourceQuest=8494,g={
qo(1,{cost={{"i",3575,20}}}),
i(21436,{b=1,q=1}),
i(21511,{b=1,q=1})}}),
q(8511,{coords=14550580007590,qg=15446,r=2,g={
qo(1,{cost={{"i",2318,10}}}),
i(21436,{b=1,q=1}),
i(21509,{b=1,q=1})}}),
q(8512,{coords=14550580007590,qg=15446,r=2,repeatable=1,sourceQuest=8511,g={
qo(1,{cost={{"i",2318,10}}}),
i(21436,{b=1,q=1}),
i(21509,{b=1,q=1})}}),
q(8517,{coords=14550554007620,qg=15451,r=2,g={
qo(1,{cost={{"i",1251,20}}}),
i(21436,{b=1,q=1}),
i(21509,{b=1,q=1})}}),
q(8518,{coords=14550554007620,qg=15451,r=2,repeatable=1,sourceQuest=8517,g={
qo(1,{cost={{"i",1251,20}}}),
i(21436,{b=1,q=1}),
i(21509,{b=1,q=1})}}),
q(8513,{coords=14550587007500,qg=15448,r=2,g={
qo(1,{cost={{"i",2319,10}}}),
i(21436,{b=1,q=1}),
i(21510,{b=1,q=1})}}),
q(8514,{coords=14550587007500,qg=15448,r=2,repeatable=1,sourceQuest=8513,g={
qo(1,{cost={{"i",2319,10}}}),
i(21436,{b=1,q=1}),
i(21510,{b=1,q=1})}}),
q(8505,{coords=14550719007040,qg=15437,r=2,g={
qo(1,{cost={{"i",8831,20}}}),
i(21436,{b=1,q=1}),
i(21512,{b=1,q=1})}}),
q(8506,{coords=14550719007040,qg=15437,r=2,repeatable=1,sourceQuest=8505,g={
qo(1,{cost={{"i",8831,20}}}),
i(21436,{b=1,q=1}),
i(21512,{b=1,q=1})}}),
q(8524,{coords=14550716006920,qg=15455,r=2,g={
qo(1,{cost={{"i",5095,20}}}),
i(21436,{b=1,q=1}),
i(21509,{b=1,q=1})}}),
q(8525,{coords=14550716006920,qg=15455,r=2,repeatable=1,sourceQuest=8524,g={
qo(1,{cost={{"i",5095,20}}}),
i(21436,{b=1,q=1}),
i(21509,{b=1,q=1})}}),
q(8526,{coords=14550721006960,qg=15456,r=2,g={
qo(1,{cost={{"i",12210,20}}}),
i(21436,{b=1,q=1}),
i(21511,{b=1,q=1})}}),
q(8527,{coords=14550721006960,qg=15456,r=2,repeatable=1,sourceQuest=8526,g={
qo(1,{cost={{"i",12210,20}}}),
i(21436,{b=1,q=1}),
i(21511,{b=1,q=1})}}),
q(8522,{coords=14550557007590,qg=15453,r=2,g={
qo(1,{cost={{"i",14529,20}}}),
i(21436,{b=1,q=1}),
i(21513,{b=1,q=1})}}),
q(8523,{coords=14550557007590,qg=15453,r=2,repeatable=1,sourceQuest=8522,g={
qo(1,{cost={{"i",14529,20}}}),
i(21436,{b=1,q=1}),
i(21513,{b=1,q=1})}}),
q(8520,{coords=14550576007580,qg=15452,r=2,g={
qo(1,{cost={{"i",6450,20}}}),
i(21436,{b=1,q=1}),
i(21511,{b=1,q=1})}}),
q(8521,{coords=14550576007580,qg=15452,r=2,repeatable=1,sourceQuest=8520,g={
qo(1,{cost={{"i",6450,20}}}),
i(21436,{b=1,q=1}),
i(21511,{b=1,q=1})}}),
q(8528,{coords=14550730006850,qg=15457,r=2,g={
qo(1,{cost={{"i",6887,20}}}),
i(21436,{b=1,q=1}),
i(21512,{b=1,q=1})}}),
q(8529,{coords=14550730006850,qg=15457,r=2,repeatable=1,sourceQuest=8528,g={
qo(1,{cost={{"i",6887,20}}}),
i(21436,{b=1,q=1}),
i(21512,{b=1,q=1})}}),
q(8503,{coords=14550703007430,qg=15434,r=2,g={
qo(1,{cost={{"i",3820,20}}}),
i(21436,{b=1,q=1}),
i(21510,{b=1,q=1})}}),
q(8504,{coords=14550703007430,qg=15434,r=2,repeatable=1,sourceQuest=8503,g={
qo(1,{cost={{"i",3820,20}}}),
i(21436,{b=1,q=1}),
i(21510,{b=1,q=1})}}),
q(8515,{coords=14550571007500,qg=15450,r=2,g={
qo(1,{cost={{"i",4304,10}}}),
i(21436,{b=1,q=1}),
i(21512,{b=1,q=1})}}),
q(8516,{coords=14550571007500,qg=15450,r=2,repeatable=1,sourceQuest=8515,g={
qo(1,{cost={{"i",4304,10}}}),
i(21436,{b=1,q=1}),
i(21512,{b=1,q=1})}}),
q(8499,{coords=14550639006820,qg=15432,r=2,g={
qo(1,{cost={{"i",12359,20}}}),
i(21436,{b=1,q=1}),
i(21513,{b=1,q=1})}}),
q(8500,{coords=14550639006820,qg=15432,r=2,repeatable=1,sourceQuest=8499,g={
qo(1,{cost={{"i",12359,20}}}),
i(21436,{b=1,q=1}),
i(21513,{b=1,q=1})}}),
q(8797,{coords=14570391003830,lvl=10,qg=15709,r=2}),
q(8795,{coords=14550275007330,lvl=10,qg=15707,r=2}),
q(8796,{coords=14530541005960,lvl=10,qg=15708,r=2})}}),
h(-211,{r=1,g={
q(8815,{coords={14540300007220,14540425003870},description="Grants 5 reputation with Orgrimmar",qgs={15736,15765},r=1,repeatable=1,g={
qo(1,{cost={{"i",21438,1}}})}}),
q(8840,{coords={14540300007220,14540425003870},description="Grants 5 reputation with Orgrimmar",qgs={15736,15765},r=1,repeatable=1,sourceQuest=8815,g={
qo(1,{cost={{"i",21438,1}}})}}),
q(8816,{coords={14540288006570,14580619004530},description="Grants 5 reputation with Undercity",qgs={15734,15764},r=1,repeatable=1,g={
qo(1,{cost={{"i",21438,1}}})}}),
q(8832,{coords={14540288006570,14580619004530},description="Grants 5 reputation with Undercity",qgs={15734,15764},r=1,repeatable=1,sourceQuest=8816,g={
qo(1,{cost={{"i",21438,1}}})}}),
q(8817,{coords={14540331007150,14560424005700},description="Grants 5 reputation with Thunder Bluff",qgs={15739,15767},r=1,repeatable=1,g={
qo(1,{cost={{"i",21438,1}}})}}),
q(8842,{coords={14540331007150,14560424005700},description="Grants 5 reputation with Thunder Bluff",qgs={15739,15767},r=1,repeatable=1,sourceQuest=8817,g={
qo(1,{cost={{"i",21438,1}}})}}),
q(8818,{coords={14540334007540,14540463003510},description="Grants 5 reputation with Darkspear",qgs={15733,15761},r=1,repeatable=1,g={
qo(1,{cost={{"i",21438,1}}})}}),
q(8844,{coords={14540334007540,14540463003510},description="Grants 5 reputation with Darkspear",qgs={15733,15761},r=1,repeatable=1,sourceQuest=8818,g={
qo(1,{cost={{"i",21438,1}}})}}),
q(8823,{coords={14540300007220,14540425003870},description="Grants 150 reputation with Orgrimmar",qgs={15736,15765},r=1,repeatable=1,g={
qo(1,{cost={{"i",21438,10}}})}}),
q(8841,{coords={14540300007220,14540425003870},description="Grants 150 reputation with Orgrimmar",qgs={15736,15765},r=1,repeatable=1,sourceQuest=8823,g={
qo(1,{cost={{"i",21438,10}}})}}),
q(8824,{coords={14540288006570,14580619004530},description="Grants 150 reputation with Undercity",qgs={15734,15764},r=1,repeatable=1,g={
qo(1,{cost={{"i",21438,10}}})}}),
q(8833,{coords={14540288006570,14580619004530},description="Grants 150 reputation with Undercity",qgs={15734,15764},r=1,repeatable=1,sourceQuest=8824,g={
qo(1,{cost={{"i",21438,10}}})}}),
q(8825,{coords={14540331007150,14560424005700},description="Grants 150 reputation with Thunder Bluff",qgs={15739,15767},r=1,repeatable=1,g={
qo(1,{cost={{"i",21438,10}}})}}),
q(8843,{coords={14540331007150,14560424005700},description="Grants 150 reputation with Thunder Bluff",qgs={15739,15767},r=1,repeatable=1,sourceQuest=8825,g={
qo(1,{cost={{"i",21438,10}}})}}),
q(8826,{coords={14540334007540,14540463003510},description="Grants 150 reputation with Darkspear",qgs={15733,15761},r=1,repeatable=1,g={
qo(1,{cost={{"i",21438,10}}})}}),
q(8845,{coords={14540334007540,14540463003510},description="Grants 150 reputation with Darkspear",qgs={15733,15761},r=1,repeatable=1,sourceQuest=8826,g={
qo(1,{cost={{"i",21438,10}}})}}),
q(8851,{coords=14540303006760,lvl=10,qg=15700,r=1,repeatable=1,g={
qo(1,{cost={{"i",21438,5}}}),
i(21509,{b=1,q=1})}}),
q(8852,{coords=14540303006760,lvl=20,qg=15700,r=1,repeatable=1,g={
qo(1,{cost={{"i",21438,10}}}),
i(21510,{b=1,q=1})}}),
q(8853,{coords=14540303006760,lvl=30,qg=15700,r=1,repeatable=1,g={
qo(1,{cost={{"i",21438,15}}}),
i(21511,{b=1,q=1})}}),
q(8854,{coords=14540303006760,lvl=40,qg=15700,r=1,repeatable=1,g={
qo(1,{cost={{"i",21438,20}}}),
i(21512,{b=1,q=1})}}),
q(8855,{coords=14540303006760,lvl=50,qg=15700,r=1,repeatable=1,g={
qo(1,{cost={{"i",21438,30}}}),
i(21513,{b=1,q=1})}}),
q(8615,{coords=14540288006780,qg=15535,r=1,g={
qo(1,{cost={{"i",13935,20}}}),
i(21438,{b=1,q=1}),
i(21513,{b=1,q=1})}}),
q(8616,{coords=14540288006780,qg=15535,r=1,repeatable=1,sourceQuest=8615,g={
qo(1,{cost={{"i",13935,20}}}),
i(21438,{b=1,q=1}),
i(21513,{b=1,q=1})}}),
q(8532,{coords=14540311006610,qg=15459,r=1,g={
qo(1,{cost={{"i",2840,20}}}),
i(21438,{b=1,q=1}),
i(21509,{b=1,q=1})}}),
q(8533,{coords=14540311006610,qg=15459,r=1,repeatable=1,sourceQuest=8532,g={
qo(1,{cost={{"i",2840,20}}}),
i(21438,{b=1,q=1}),
i(21509,{b=1,q=1})}}),
q(8580,{coords=14540328007040,qg=15508,r=1,g={
qo(1,{cost={{"i",4625,20}}}),
i(21438,{b=1,q=1}),
i(21511,{b=1,q=1})}}),
q(8581,{coords=14540328007040,qg=15508,r=1,repeatable=1,sourceQuest=8580,g={
qo(1,{cost={{"i",4625,20}}}),
i(21438,{b=1,q=1}),
i(21511,{b=1,q=1})}}),
q(8588,{coords=14540360007340,qg=15515,r=1,g={
qo(1,{cost={{"i",4234,10}}}),
i(21438,{b=1,q=1}),
i(21511,{b=1,q=1})}}),
q(8589,{coords=14540360007340,qg=15515,r=1,repeatable=1,sourceQuest=8588,g={
qo(1,{cost={{"i",4234,10}}}),
i(21438,{b=1,q=1}),
i(21511,{b=1,q=1})}}),
q(8611,{coords=14540295006880,qg=15533,r=1,g={
qo(1,{cost={{"i",12209,20}}}),
i(21438,{b=1,q=1}),
i(21510,{b=1,q=1})}}),
q(8612,{coords=14540295006880,qg=15533,r=1,repeatable=1,sourceQuest=8611,g={
qo(1,{cost={{"i",12209,20}}}),
i(21438,{b=1,q=1}),
i(21510,{b=1,q=1})}}),
q(8607,{coords=14540313007510,qg=15529,r=1,g={
qo(1,{cost={{"i",8544,20}}}),
i(21438,{b=1,q=1}),
i(21512,{b=1,q=1})}}),
q(8608,{coords=14540313007510,qg=15529,r=1,repeatable=1,sourceQuest=8607,g={
qo(1,{cost={{"i",8544,20}}}),
i(21438,{b=1,q=1}),
i(21512,{b=1,q=1})}}),
q(8545,{coords=14540315006680,qg=15469,r=1,g={
qo(1,{cost={{"i",3860,20}}}),
i(21438,{b=1,q=1}),
i(21512,{b=1,q=1})}}),
q(8546,{coords=14540315006680,qg=15469,r=1,repeatable=1,sourceQuest=8545,g={
qo(1,{cost={{"i",3860,20}}}),
i(21438,{b=1,q=1}),
i(21512,{b=1,q=1})}}),
q(8549,{coords=14540333006960,qg=15477,r=1,g={
qo(1,{cost={{"i",2447,20}}}),
i(21438,{b=1,q=1}),
i(21509,{b=1,q=1})}}),
q(8550,{coords=14540333006960,qg=15477,r=1,repeatable=1,sourceQuest=8549,g={
qo(1,{cost={{"i",2447,20}}}),
i(21438,{b=1,q=1}),
i(21509,{b=1,q=1})}}),
q(8582,{coords=14540328006870,qg=15512,r=1,g={
qo(1,{cost={{"i",8831,20}}}),
i(21438,{b=1,q=1}),
i(21512,{b=1,q=1})}}),
q(8583,{coords=14540328006870,qg=15512,r=1,repeatable=1,sourceQuest=8582,g={
qo(1,{cost={{"i",8831,20}}}),
i(21438,{b=1,q=1}),
i(21512,{b=1,q=1})}}),
q(8600,{coords=14540351007260,qg=15525,r=1,g={
qo(1,{cost={{"i",8170,10}}}),
i(21438,{b=1,q=1}),
i(21513,{b=1,q=1})}}),
q(8601,{coords=14540351007260,qg=15525,r=1,repeatable=1,sourceQuest=8600,g={
qo(1,{cost={{"i",8170,10}}}),
i(21438,{b=1,q=1}),
i(21513,{b=1,q=1})}}),
q(8609,{coords=14540322007530,qg=15532,r=1,g={
qo(1,{cost={{"i",14529,20}}}),
i(21438,{b=1,q=1}),
i(21513,{b=1,q=1})}}),
q(8610,{coords=14540322007530,qg=15532,r=1,repeatable=1,sourceQuest=8609,g={
qo(1,{cost={{"i",14529,20}}}),
i(21438,{b=1,q=1}),
i(21513,{b=1,q=1})}}),
q(8613,{coords=14540290006850,qg=15534,r=1,g={
qo(1,{cost={{"i",6887,20}}}),
i(21438,{b=1,q=1}),
i(21512,{b=1,q=1})}}),
q(8614,{coords=14540290006850,qg=15534,r=1,repeatable=1,sourceQuest=8613,g={
qo(1,{cost={{"i",6887,20}}}),
i(21438,{b=1,q=1}),
i(21512,{b=1,q=1})}}),
q(8590,{coords=14540340007270,qg=15522,r=1,g={
qo(1,{cost={{"i",4304,10}}}),
i(21438,{b=1,q=1}),
i(21512,{b=1,q=1})}}),
q(8591,{coords=14540340007270,qg=15522,r=1,repeatable=1,sourceQuest=8590,g={
qo(1,{cost={{"i",4304,10}}}),
i(21438,{b=1,q=1}),
i(21512,{b=1,q=1})}}),
q(8542,{coords=14540309006540,qg=15460,r=1,g={
qo(1,{cost={{"i",3576,20}}}),
i(21438,{b=1,q=1}),
i(21510,{b=1,q=1})}}),
q(8543,{coords=14540309006540,qg=15460,r=1,repeatable=1,sourceQuest=8542,g={
qo(1,{cost={{"i",3576,20}}}),
i(21438,{b=1,q=1}),
i(21510,{b=1,q=1})}}),
q(8604,{coords=14540312007410,qg=15528,r=1,g={
qo(1,{cost={{"i",3530,20}}}),
i(21438,{b=1,q=1}),
i(21510,{b=1,q=1})}}),
q(8605,{coords=14540312007410,qg=15528,r=1,repeatable=1,sourceQuest=8604,g={
qo(1,{cost={{"i",3530,20}}}),
i(21438,{b=1,q=1}),
i(21510,{b=1,q=1})}}),
q(8792,{coords=14560388005290,lvl=10,qg=15702,r=1}),
q(8793,{coords=14580628004920,lvl=10,qg=15703,r=1}),
q(8794,{coords=14540303006760,lvl=10,qg=15704,r=1})}}),
h(-45,{
q(8857,{cr=15742,lvl=51,qs=21534,g={
i(21528,{b=1,q=2})}}),
q(8858,{cr=15741,lvl=51,qs=21535,g={
i(21528,{b=1,q=2})}}),
q(8859,{cr=15740,lvl=51,qs=21533,g={
i(21528,{b=1,q=2})}})}),
h(-47,{
i(21436,{b=1,q=1,r=2}),
i(21438,{b=1,q=1,r=1}),
i(21509,{b=1,description="Contains a random assortment of common and uncommon quality items between levels 10-12.",q=1}),
i(21510,{b=1,description="Contains a random assortment of common, uncommon, and rare quality items between levels 20-22.",q=1}),
i(21511,{b=1,description="Contains a random assortment of common, uncommon, and rare quality items between levels 30-32.",q=1}),
i(21512,{b=1,description="Contains a random assortment of common, uncommon, and rare quality items between levels 40-42.",q=1}),
i(21513,{b=1,description="Contains a random assortment of common, uncommon, and rare quality items between levels 50-52.",q=1})})}}),
h(-483,{awp=10900,lvl=60,maps={75,1446},phase=1610,g={
h(-45,{
q(8519,{coords=14510287008910,lvl=60,minReputation={910,0},providers={{"o",180633}},sourceQuest=8305}),
q(8303,{coords=14510495003640,lvl=60,minReputation={910,0},qg=15180,qi=20415,sourceQuest=8301}),
q(8575,{coords=14470570008560,lvl=60,providers={{"i",20949}},qg=15481,sourceQuest=8555}),
q(8743,{coords=14510257009090,lvl=60,phase=1610,providers={{"o",180717}},qi=21175,sourceQuest=8742,g={
ach(416,{sourceQuest=8743}),
mnt(26656,{b=1,itemID=21176,lvl=60,q=5})}}),
q(8606,{coords=14460652001860,lvl=60,maps={1452},qg=11811,sourceQuest=8598,g={
qo(1,{coords=14520650007200,providers={{"i",21039},{"i",21040},{"i",21041},{"n",15554}}}),
i(21042,{b=1,q=1,g={
i(21037,{b=1,q=1}),
i(21041,{b=1,q=1}),
i(21039,{b=1,q=1}),
s(164454,21040,{b=1,f=2,loc=42,q=1})}})}}),
q(8597,{coords=14460652001860,lvl=60,qg=11811,sourceQuest=8576}),
q(8586,{coords=14460526002810,lvl=60,qg=8125,sourceQuest=8585,g={
qo(1,{cost={{"i",9061,20}}}),
qo(2,{cost={{"i",8150,20}}}),
r(25659,{itemID=21025,learnedAt=300,q=4,requireSkill=185})}}),
q(8733,{lvl=60,maps={220},qg=15362,sourceQuest=8555}),
q(8305,{coords=14460650005000,lvl=60,minReputation={910,0},qg=15192,sourceQuest=8303}),
q(8599,{coords=14460594009600,description="You must be on the quest 'Draconic for Dummies' for this quest to be available.",lvl=60,qg=15526,qi=21032,sourceQuest=8576}),
q(8730,{lvl=60,maps={287},qg=13020,sourceQuest=8555,g={
qo(1,{cr=11583,providers={{"i",21138}}}),
i(21142,{cr=11583,description="You get this if you don't manage to kill Nefarian in time after starting the quest from Vaelastrasz.",q=1}),
i(21529,{b=1,f=51,lvl=60,q=4}),
s(164650,21530,{b=1,f=6,loc=46,lvl=60,q=4})}}),
q(8584,{coords=14460652001860,lvl=60,qg=11811,sourceQuest=8576}),
q(8288,{coords=14510495003640,lvl=60,maps={287},qg=15180,sourceQuest=8286,g={
qo(1,{cr=12017,providers={{"i",20383}}})}}),
q(8598,{coords=14460594009600,description="The dirt is on an island waaaaaay south of Tanaris. You'll need to speak to Meridith to get a buff to swim fast enough to reach the island without dying to Fatigue.",lvl=60,providers={{"o",180652}},qi=21029,sourceQuest=8599}),
q(8587,{coords=14460526002810,lvl=60,qg=8125,qi=21028,sourceQuest=8586}),
q(8578,{coords=14210462008670,lvl=60,maps={232},minReputation={910,0},providers={{"o",180642}},sourceQuest=8577,g={
qo(1,{providers={{"i",20951}}})}}),
q(8577,{coords=14460652001860,lvl=60,maps={1421},qg=11811,sourceQuest=8576}),
q(8741,{coords=14500361804179,lvl=60,minReputation={910,0},qg=11832,qi=21139,sourceQuest=8736}),
q(8555,{coords=14460650005000,lvl=60,minReputation={910,0},qg=15192,sourceQuest=8519}),
q(8728,{coords=14460652001860,lvl=60,qg=11811,sourceQuests={8578,8587,8620},g={
qo(1,{cost={{"i",12360,20}}}),
qo(2,{cost={{"i",18562,10}}}),
qo(3,{cost={{"i",12800,10}}}),
qo(4,{cost={{"i",12361,10}}})}}),
q(8302,{coords=14510495003640,lvl=60,maxReputation={910,0},qg=15180,repeatable=1,sourceQuest=8301,g={
qo(1,{cost={{"i",20384,200}}}),
i(20403,{b=1,q=2})}}),
q(8585,{coords=14460526002810,lvl=60,maps={1444},qg=8125,sourceQuest=8584,g={
qo(1,{coords=14440298007260,cr=12803,providers={{"i",21027}}}),
qo(2,{cost={{"i",21024,20}}})}}),
q(8742,{coords=14460650005000,lvl=60,qg=15192,sourceQuests={8729,8730,8741},g={
i(21175,{b=1,q=1})}}),
q(8736,{coords=14500361804179,description="You do NOT want to kill Eranikus or allow Remulos to die.",lvl=60,minReputation={910,0},qg=11832,sourceQuest=8735,g={
i(21531,{b=1,f=51,lvl=60,q=4}),
s(164651,21532,{b=1,f=5,loc=47,lvl=60,q=4})}}),
q(8735,{coords=14500361804179,lvl=60,maps={1425,1431,1440,1444},minReputation={910,0},qg=11832,sourceQuest=8734,g={
qo(1,{coords=14400916003900,crs={12474,12475,12476},providers={{"i",21147}}}),
qo(2,{coords=14310480003300,cr=15625,description="It is recommended that you bring at least 30 players and they should be experienced raiders.",providers={{"i",21149}}}),
qo(3,{coords=14440504001590,crs={5317,5319,5320},providers={{"i",21148}}}),
qo(4,{coords=14250616002770,crs={12477,12478,12479},providers={{"i",21146}}})}}),
q(8620,{coords=14460652001860,lvl=60,maps={232,248,287,1419,1445,1452,1453,1458},qg=11811,sourceQuest=8606,g={
qo(1,{providers={{"i",21111}}}),
i(21112,{b=1,cost={{"i",21110,1},{"i",21109,1},{"i",21108,1},{"i",21107,1},{"i",21106,1},{"i",21105,1},{"i",21104,1},{"i",21103,1}},q=1,g={
i(21111,{b=1,q=1})}}),
s(164642,21517,{b=1,f=4,loc=40,lvl=60,q=4})}}),
q(8301,{coords=14510495003640,lvl=60,qg=15180,sourceQuest=8288,g={
qo(1,{cost={{"i",20384,200}}}),
i(20402,{b=1,q=2}),
i(20403,{b=1,q=2})}}),
q(8729,{coords=14460652001860,lvl=60,maps={1447},qg=11811,sourceQuest=8728,g={
qo(1,{coords=14470650005500,cr=15571,description="This summons a 40 man raid boss.",providers={{"i",21136},{"i",21137},{"o",180669}}}),
i(21526,{b=1,f=52,lvl=60,q=4}),
s(164649,21527,{b=1,f=4,loc=42,lvl=60,q=4})}}),
q(8576,{coords=14460652001860,lvl=60,qg=11811,sourceQuest=8575}),
q(8745,{coords=14510259009100,lvl=60,qg=15693,qi=21175,sourceQuest=8742,g={
s(164646,21523,{b=1,f=20,lvl=60,q=4}),
s(164645,21522,{b=1,f=20,lvl=60,q=4}),
s(164644,21521,{b=1,f=25,lvl=60,q=4}),
s(164643,21520,{b=1,f=25,lvl=60,q=4})}}),
q(8734,{coords=14380375004790,lvl=60,minReputation={910,0},qg=15624,sourceQuest=8733}),
q(8286,{coords=14510495003640,description="This quest line is a prerequisite for the Ahn'Qiraj scepter line used to open the doors to Ahn'Qiraj.",lvl=60,qg=15180})}),
h(-47,{
i(20402,{b=1,cost={{"i",20403,1}},description="A friendly player can use their Proxy of Nozdormu to grant an undeputized player Agency to collect fragments. Oh joy. Enjoy the suffering.",q=2})})}}),
h(-484,{maps={1419,1423,1428,1446,1447,1452},phase=1611,g={
h(-12,{
ach(2116,{providers={{"i",22999}}})}),
h(-45,{
q(9094,{coords={14230810005980,14530547006220,14550340006640,14570643004450},lvl=50,qg=16786,r=2,repeatable=1,sourceQuest=88744,g={
qo(1,{cost={{"i",22484,30}}}),
s(284822,236713,{b=1,f=5,loc=44,q=4}),
s(284823,236714,{b=1,f=7,loc=44,q=4}),
s(284824,236715,{b=1,f=6,loc=44,q=4}),
s(284826,236717,{b=1,f=4,loc=44,q=4}),
s(284835,236726,{b=1,f=5,loc=44,q=4}),
s(284844,236735,{b=1,f=6,loc=44,q=4}),
s(284829,236720,{b=1,f=4,loc=44,q=4}),
s(284838,236729,{b=1,f=5,loc=44,q=4}),
s(284850,236741,{b=1,f=6,loc=44,q=4}),
s(284853,236744,{b=1,f=7,loc=44,q=4}),
s(284832,236723,{b=1,f=4,loc=44,q=4}),
s(284841,236732,{b=1,f=5,loc=44,q=4}),
s(284847,236738,{b=1,f=6,loc=44,q=4}),
s(284856,236747,{b=1,f=7,loc=44,q=4})}}),
q(9333,{coords={14230808005960,14540525007370,14560437005260,14580499002940},lvl=50,qg=16787,r=1,repeatable=1,sourceQuest=88744,g={
qo(1,{cost={{"i",22484,30}}}),
s(284822,236713,{b=1,f=5,loc=44,q=4}),
s(284823,236714,{b=1,f=7,loc=44,q=4}),
s(284824,236715,{b=1,f=6,loc=44,q=4}),
s(284826,236717,{b=1,f=4,loc=44,q=4}),
s(284835,236726,{b=1,f=5,loc=44,q=4}),
s(284844,236735,{b=1,f=6,loc=44,q=4}),
s(284829,236720,{b=1,f=4,loc=44,q=4}),
s(284838,236729,{b=1,f=5,loc=44,q=4}),
s(284850,236741,{b=1,f=6,loc=44,q=4}),
s(284853,236744,{b=1,f=7,loc=44,q=4}),
s(284832,236723,{b=1,f=4,loc=44,q=4}),
s(284841,236732,{b=1,f=5,loc=44,q=4}),
s(284847,236738,{b=1,f=6,loc=44,q=4}),
s(284856,236747,{b=1,f=7,loc=44,q=4})}}),
q(9318,{coords={14230810005980,14530547006220,14550340006640,14570643004450},lvl=50,qg=16786,r=2,repeatable=1,sourceQuest=88744,g={
qo(1,{cost={{"i",22484,8}}}),
i(23123,{b=1,lvl=50,q=2})}}),
q(9334,{coords={14230808005960,14540525007370,14560437005260,14580499002940},lvl=50,qg=16787,r=1,repeatable=1,sourceQuest=88744,g={
qo(1,{cost={{"i",22484,8}}}),
i(23123,{b=1,lvl=50,q=2})}}),
q(88746,{coords={14230810005980,14530547006220,14550340006640,14570643004450},lvl=50,qg=16786,r=2,repeatable=1,sourceQuest=88744,g={
qo(1,{cost={{"i",22484,8}}}),
i(238241,{b=1,lvl=50,q=2}),
i(237810,{b=1,lvl=50,q=2})}}),
q(88747,{coords={14230808005960,14540525007370,14560437005260,14580499002940},lvl=50,qg=16787,r=1,repeatable=1,sourceQuest=88744,g={
qo(1,{cost={{"i",22484,8}}}),
i(238241,{b=1,lvl=50,q=2}),
i(237810,{b=1,lvl=50,q=2})}}),
q(88748,{description="If you hear the yell across the city that they've invaded the Park, head for the canals between the Keep and the Park, that is where the elite abomination will be (heading from the Park to the Keep on the north side of the canal).\n\nWhen he dies, the crystal appears above his corpse and everyone (of the appropriate level) can click on it and get the quest regardless of who tagged him first.",isYearly=1,maps={1453},qg=16431,qi=22949,r=2,g={
i(238234,{b=1,lvl=50,q=2}),
i(238241,{b=1,lvl=50,q=2}),
i(237810,{b=1,lvl=50,q=2})}}),
q(9304,{lvl=45,qi=22948,qs=22975}),
q(9301,{lvl=45,qi=22930,qs=22970}),
q(88749,{description="If you hear the yell across the city that they've invaded the Sewers, head for the canals between the Sewers and the Royal Quarter, that is where the elite abomination will be.\n\nWhen he dies, the crystal appears above his corpse and everyone (of the appropriate level) can click on it and get the quest regardless of who tagged him first.",isYearly=1,maps={1420,1458},qg=16531,qi=22950,r=1,g={
i(238234,{b=1,lvl=50,q=2}),
i(238241,{b=1,lvl=50,q=2}),
i(237810,{b=1,lvl=50,q=2})}}),
q(9262,{coords=14570777004270,isYearly=1,maps={1438},qg=16495,r=2,g={
qo(1,{crs={16422,16423,16437,16438},providers={{"i",22892}}})}}),
q(9261,{coords=14260532003500,isYearly=1,maps={1455},qg=16484,r=2,g={
qo(1,{crs={16422,16423,16437,16438},providers={{"i",22892}}})}}),
q(9263,{coords=14540517008330,isYearly=1,maps={1411},qg=16493,r=1,g={
qo(1,{crs={16422,16423,16437,16438},providers={{"i",22892}}})}}),
q(9260,{coords=14530638007550,isYearly=1,maps={1429},qg=16478,r=2,g={
qo(1,{crs={16422,16423,16437,16438},providers={{"i",22892}}})}}),
q(9265,{coords=14580662002140,isYearly=1,maps={1420},qg=16494,r=1,g={
qo(1,{crs={16422,16423,16437,16438},providers={{"i",22892}}})}}),
q(9264,{coords=14560331005990,isYearly=1,maps={1412},qg=16490,r=1,g={
qo(1,{crs={16422,16423,16437,16438},providers={{"i",22892}}})}}),
q(9295,{lvl=45,qi=22932,qs=22977}),
q(9154,{coords={14260531003500,14530550006200,14530641007500,14540517008360,14540531007360,14550353006870,14560329006010,14560435005320,14570645004420,14570773004280,14580495003210,14580659002140},isYearly=1,lvl=50,qgs={16241,16255},qi=22595}),
q(9321,{coords={14230810005980,14530547006220,14550340006640,14570643004450},lvl=50,qg=16786,r=2,repeatable=1,sourceQuest=88744,sym={{"select","itemID",13446}},g={
qo(1,{cost={{"i",22484,15}}})}}),
q(9336,{coords={14230808005960,14540525007370,14560437005260,14580499002940},lvl=50,qg=16787,r=1,repeatable=1,sourceQuest=88744,sym={{"select","itemID",13446}},g={
qo(1,{cost={{"i",22484,15}}})}}),
q(9337,{coords={14230810005980,14530547006220,14550340006640,14570643004450},lvl=50,qg=16786,r=2,repeatable=1,sourceQuest=88744,sym={{"select","itemID",13444}},g={
qo(1,{cost={{"i",22484,15}}})}}),
q(9320,{coords={14230808005960,14540525007370,14560437005260,14580499002940},lvl=50,qg=16787,r=1,repeatable=1,sourceQuest=88744,sym={{"select","itemID",13444}},g={
qo(1,{cost={{"i",22484,15}}})}}),
q(9302,{lvl=45,qi=22944,qs=22973}),
q(9299,{lvl=45,qi=22945,qs=22972}),
q(9300,{lvl=45,qi=22946,qs=22974}),
q(9085,{coords=14230811006060,isYearly=1,lvl=50,qg=16361,g={
qo(1,{providers={{"n",16143}}}),
i(23123,{b=1,lvl=50,q=2}),
i(23122,{b=1,lvl=50,q=2})}}),
q(9341,{coords={14230810005980,14530547006220,14550340006640,14570643004450},lvl=50,qg=16786,r=2,repeatable=1,sourceQuest=88744,g={
qo(1,{cost={{"i",22484,10}}}),
s(165148,22999,{b=1,f=9,q=1})}}),
q(9343,{coords={14230808005960,14540525007370,14560437005260,14580499002940},lvl=50,qg=16787,r=1,repeatable=1,sourceQuest=88744,g={
qo(1,{cost={{"i",22484,10}}}),
s(165148,22999,{b=1,f=9,q=1})}}),
q(9247,{coords=14230811006050,cr=16281,description="You should receive this in the mail at level 60.",isYearly=1,lvl=60,qs=22723,g={
i(23123,{b=1,lvl=50,q=2}),
i(23122,{b=1,lvl=50,q=2})}}),
q(88744,{coords=14230811006060,isYearly=1,lvl=50,qg=16361,g={
qo(1,{cost={{"i",22484,10}}}),
i(238234,{b=1,lvl=50,q=2}),
i(238241,{b=1,lvl=50,q=2}),
i(237810,{b=1,lvl=50,q=2})}})}),
n(14684,{description="Located in Stratholme.\n\nCan be found wandering in a circle around the fountain in the courtyard.",maps={317},g={
i(238355,{b=1,f=51,lvl=55,q=4}),
s(287430,238356,{b=1,f=4,loc=45,lvl=55,q=4}),
s(287431,238357,{b=1,f=28,lvl=55,q=4})}}),
n(14686,{description="Located in Razorfen Downs.\n\nCan be found inside one of the prison cells, before the skeleton pile. Looks like a human female until you talk to her upon she transforms into a Banshee.",maps={300},g={
s(287428,238353,{b=1,f=3,lvl=36,q=4}),
s(287429,238354,{b=1,f=27,lvl=36,q=4})}}),
n(14695,{description="Located in Scholomance.\n\nCan be found in the room just before the plagued hatchlings.",maps={476},g={
s(287432,238358,{b=1,f=1,lvl=57,q=4}),
s(287433,238360,{b=1,f=8,lvl=57,q=4}),
s(287434,238361,{b=1,f=25,lvl=57,q=4})}}),
n(14690,{description="Located in Dire Maul West.\n\nCan be found in the corridor above and behind Tendris Warpwood, the same one Magister Kalendris is in.",maps={234},g={
s(287435,238362,{b=1,f=4,loc=43,lvl=57,q=4}),
s(287436,238363,{b=1,f=4,loc=44,lvl=57,q=4}),
s(287437,238364,{b=1,f=3,lvl=58,q=4})}}),
n(14693,{description="Located in Scarlet Monastery Graveyard.\n\nHe patrols the graveyard after killing the last boss.",maps={435},g={
s(287426,238350,{b=1,f=20,lvl=30,q=4}),
s(287427,238351,{b=1,f=6,loc=44,lvl=30,q=4}),
i(238352,{b=1,f=51,lvl=30,q=4})}}),
n(14682,{description="Located in Shadowfang Keep.\n\nCan be found in the room up the ramp to the right of the entrance to the Butcher's room in the courtyard.",maps={310},g={
s(287424,238348,{b=1,f=22,lvl=20,q=4}),
s(287425,238349,{b=1,f=4,loc=46,lvl=20,q=4})}}),
n(16143,{cost={{"i",22484,8}},description="To summon this mob, speak to the cultist and give them 8 runes. This will automatically tag that mob for your group.",g={
i(22484,{b=1,q=2}),
i(236750,{b=1,lvl=60,q=1}),
s(284817,236708,{b=1,f=7,loc=42,lvl=58,q=4}),
s(284818,236709,{b=1,f=6,loc=42,lvl=58,q=4}),
s(284827,236718,{b=1,f=4,loc=42,lvl=58,q=4}),
s(284845,236736,{b=1,f=6,loc=42,lvl=58,q=4}),
s(284816,236707,{b=1,f=5,loc=42,lvl=58,q=4}),
s(284836,236727,{b=1,f=5,loc=42,lvl=58,q=4}),
s(284830,236721,{b=1,f=4,loc=42,lvl=58,q=4}),
s(284839,236730,{b=1,f=5,loc=42,lvl=58,q=4}),
s(284851,236742,{b=1,f=6,loc=42,lvl=58,q=4}),
s(284854,236745,{b=1,f=7,loc=42,lvl=58,q=4}),
s(284833,236724,{b=1,f=4,loc=42,lvl=58,q=4}),
s(284842,236733,{b=1,f=5,loc=42,lvl=58,q=4}),
s(284848,236739,{b=1,f=6,loc=42,lvl=58,q=4}),
s(284857,236748,{b=1,f=7,loc=42,lvl=58,q=4})}}),
h(-63,{crs={16141,16298,16299,16383},g={
i(22484,{b=1,q=2}),
i(22970,{b=1,lvl=45,q=1}),
i(22972,{b=1,lvl=45,q=1}),
i(22973,{b=1,lvl=45,q=1}),
i(22974,{b=1,lvl=45,q=1}),
i(22975,{b=1,lvl=45,q=1}),
i(22977,{b=1,lvl=45,q=1})}}),
h(-46,{crs={14697,16379,16380},g={
s(284825,236716,{f=4,loc=43,lvl=58,q=4}),
s(284834,236725,{f=5,loc=43,lvl=58,q=4}),
s(284819,236710,{f=6,loc=43,lvl=58,q=4}),
s(284821,236712,{f=7,loc=43,lvl=58,q=4}),
s(284849,236740,{f=6,loc=43,lvl=58,q=4}),
s(284846,236737,{f=6,loc=43,lvl=58,q=4}),
s(284852,236743,{f=7,loc=43,lvl=58,q=4}),
s(284855,236746,{f=7,loc=43,lvl=58,q=4}),
s(284843,236734,{f=6,loc=43,lvl=58,q=4}),
s(284840,236731,{f=5,loc=43,lvl=58,q=4}),
s(284837,236728,{f=5,loc=43,lvl=58,q=4}),
s(284831,236722,{f=4,loc=43,lvl=58,q=4}),
s(284820,236711,{f=5,loc=43,lvl=58,q=4}),
s(284828,236719,{f=4,loc=43,lvl=58,q=4})}}),
h(-47,{description="The reports are mailed to you about 48 hours after you turn in the random drop letter quests and there is one unique flavor message per letter. I'm not sure if speaking to the npcs mentioned in the responses leads to more flavor text, but someone should probably look into that.",g={
i(23196,{b=1,crs={16434,16436},description="1 Stamina for every 2 levels for 1 Hour.\n\nAvailable after 150 Battles won.",f=55,q=1}),
i(23194,{b=1,crs={16384,16395},description="1 Stamina for every 6 levels for 1 Hour.\n\nAvailable after 50 Battles won.",f=55,q=1}),
i(23195,{b=1,crs={16433,16435},description="1 Stamina for every 3 levels for 1 Hour.\n\nAvailable after 100 Battles won.",f=55,q=1}),
i(23008,{b=1,q=1}),
i(23010,{b=1,q=1}),
i(23011,{b=1,q=1}),
i(23012,{b=1,q=1}),
i(23013,{b=1,q=1}),
i(23016,{b=1,q=1})}})}})}})
end)
