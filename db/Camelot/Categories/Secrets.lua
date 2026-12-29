---@diagnostic disable: deprecated
local appName, _ = ...
_.AddEventHandler("OnBuildDataCache", function(categories)
local h,i,n,o,p,s=_.CreateCustomHeader,_.CreateItem,_.CreateNPC,_.CreateObject,_.CreateSpecies,_.CreateItemSource;
categories.Secrets=
h(-50,{SortPriority=65,g={
h(-820,{
o(676051,{coords=25210417002340,description="Step 1: Skyborne get the Ancient Heirloom from Coming of Age (92460). Everyone else can loot it here, on the top floor of the building.",g={
i(264908,{b=1,f=52})}}),
o(676059,{coords=25210581002410,cost={{"i",280612,1}},description="Step 2: Use a Night Watchman's Torch in the Ruins of Ban'aethal to uncover the Ancient Hilt, which starts The Ancient Hilt (93161).",g={
i(272313)}}),
n(259012,{coords=25210658007440,description="Step 3: Bring the Ancient Hilt to Ealaane, then find the Ancient Skyborne Blade (it moves between several spots on the island) and bring it back for Eluvi'ana.",g={
s(303379,264501,{b=1,f=25,lvl=8,spellID=1315226}),
s(309603,276188,{b=1,f=25})}}),
i(279275,{b=1,coords=14390590002290,cr=270294,description="Step 4 (Alliance): Combine 20 Mathystral Amulet Fragments from the naga in the Ruins of Mathystra, use the amulet to summon Baron Marinous, and loot the globe. Hand it to Onu in the Grove of the Ancients.",lvl=17}),
i(16782,{b=1,cr=12876,description="Step 4 (Horde): Loot the globe from Baron Aquanis in Blackfathom Deeps. Hand it to Je'neu at Zoram'gar Outpost.",lvl=21}),
n(3616,{coords=14390436007640,description="Step 4 (Alliance): Once you've handed in the Clouded Water Globe, talk to Onu again to get the globe back.",r=2,sourceQuest=98028,g={
i(282337,{b=1,spellID=1314297})}}),
n(12736,{coords=14400116003420,description="Step 4 (Horde): Once you've handed in the Strange Water Globe, talk to Je'neu again to get the globe back.",r=1,sourceQuest=6922,g={
i(282337,{b=1,spellID=1314297})}}),
n(273642,{coords=14400156001920,description="Step 5: Wear the Ancient Heirloom and carry your water globe to Zoram Strand, where the Highborne Spirit appears. It sends you to the Tower of Althalaxx."}),
n(3660,{coords=14390564002650,description="Step 6: Kill Narassin at the top of the Tower of Althalaxx for the Azsharan Key, then open the strongbox behind him for Narassin's Tome. Return to the Highborne Spirit afterwards.",g={
i(282406,{b=1,spellID=3366})}}),
o(676349,{coords=14390562002640,cost={{"i",282406,1}},g={
i(282404,{b=1})}}),
n(253471,{coords=26520350004650,description="Step 7: Bring the Ancient Hilt, Eluvi'ana and Narassin's Tome to Mordent Evenshade. He names three items that can cleanse the globe: the Star of Elune, an Abyssal Mote and the Tears of Anguish."}),
i(282548,{b=1,coords=14440585007160,description="Step 8: The Shen'dralar Vault on the ground floor of the ogre temple in southern Feralas, and the four Ancient Switches around it, only appear while you wear the Ancient Heirloom. Four players must throw the switches at the same time so a fifth can open the vault."}),
i(282547,{b=1,coords=14470660005410,description="Step 8: Loot it from the underwater Abyssal Chest in Azshara. You must have finished the chain that starts with Kirith and ends with Azsharite first.",sourceQuest=3602}),
i(282431,{b=1,coords=14520536004320,crs={7523,7524},description="Step 8: Drops from the Highborne ghosts at Lake Kel'theril after you've spoken with Mordent Evenshade. The drop isn't guaranteed."}),
o(677445,{coords=24820727003720,description="Step 9: Bring the three items and your water globe to the shrine, then use the globe from your bags to cleanse it. Show the Cleansed Water Globe to Mordent Evenshade, who sends you to Prince Tortheldrin in Dire Maul.",g={
i(282699,{b=1})}}),
n(11486,{description="Step 10: Finish Libram of Binding (98685) with Lorekeeper Lydros in the Dire Maul library for the Arcanum of Binding, then use it on the Ancient Hilt. Prince Tortheldrin, who speaks of the blades Eluvi'ana and Eluvi'tor, then gives you the Scrawled Note.",maps={237},g={
i(282315,{b=1,spellID=1314774}),
i(283387,{b=1})}}),
n(251461,{coords=25210581002410,description="Step 11: A raid places the bound Ancient Hilt in front of Altairus. While his breath hits it, one player channels Eluvi'ana and another Quel'Serrar on the hilt. Eluvi'tor then appears for everyone with the bound hilt, and the Shen'dorei Wisp follows.",g={
s(317500,284042,{f=25,spellID=1321504}),
p(5163,{itemID=282291,npcID=273554,spellID=1313392})}})})}})
end)
