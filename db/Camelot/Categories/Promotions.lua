---@diagnostic disable: deprecated
local appName, _ = ...
_.AddEventHandler("OnBuildDataCache", function(categories)
local en,h,i,mnt,p,s,toy,x=_.CreateEnsemble,_.CreateCustomHeader,_.CreateItem,_.CreateMount,_.CreateSpecies,_.CreateItemSource,_.CreateToy,_.CreateExpansion;
categories.Promotions=
h(-736,{SortPriority=90,g={
h(-521,{u=3,g={
h(-797,{description="These rewards are available to anyone who purchased a World of Warcraft: Forever Skyborne Heroic Pack, Skyborne Epic Pack or Warcraft Forever Collection.",u=3,g={
h(-522,{u=3,g={
mnt(1309208,{b=1,itemID=280544,lvl=60,u=3}),
en(271755,{b=1,questID=95979,spellID=1289417,tmogSetID=5702,u=3,g={
s(307675,271746,{b=1,f=2,loc=45}),
s(307676,271747,{b=1,f=2,loc=47}),
s(307677,271748,{b=1,f=3}),
s(307679,271750,{b=1,f=2,loc=44}),
s(307680,271751,{b=1,f=2,loc=40}),
s(307681,271752,{b=1,f=2,loc=46}),
s(307683,271754,{b=1,f=2,loc=41}),
s(307678,271749,{b=1,f=2,loc=42}),
s(307682,271753,{b=1,f=2,loc=42})}}),
toy(280740,{b=1,u=3}),
s(311559,280623,{b=1,f=3,u=3})}}),
h(-523,{u=3,g={
p(5161,{b=1,itemID=281168,npcID=272328,spellID=1310329,u=3}),
en(279182,{b=1,questID=97984,spellID=1306128,tmogSetID=5914,u=3,g={
s(310898,279174,{b=1,f=2,loc=45}),
s(310900,279176,{b=1,f=2,loc=47}),
s(310901,279177,{b=1,f=2,loc=43}),
s(310897,279173,{b=1,f=2,loc=42}),
s(310903,279179,{b=1,f=3}),
s(310902,279178,{b=1,f=2,loc=44}),
s(310904,279180,{b=1,f=2,loc=40}),
s(310899,279175,{b=1,f=2,loc=46}),
s(310905,279181,{b=1,f=2,loc=41})}}),
s(311495,280404,{b=1,f=9,u=3}),
p(5138,{b=1,itemID=280614,npcID=271867,spellID=1309420,u=3}),
p(5159,{b=1,itemID=281166,npcID=272330,spellID=1310331,u=3}),
s(311584,280729,{b=1,f=9,u=3}),
mnt(1309405,{b=1,itemID=280611,lvl=40,u=3}),
p(5160,{b=1,itemID=281167,npcID=272329,spellID=1310330,u=3})}})}}),
x(1,{awp=16000,u=3,g={
h(-47,{description="These rewards were made available to anyone who purchased an original Collector's Edition of World of Warcraft.\n\nThere may still be copies online, but expect to lose a sizable chunk of real world currency for it.",rwp=16001,u=2,g={
p(93,{b=1,itemID=13584,npcID=11326,spellID=17708,u=3}),
p(92,{b=1,itemID=13583,npcID=11325,spellID=17707,u=3}),
p(94,{b=1,itemID=13582,npcID=11327,spellID=17709,u=3})}})}})}}),
h(-818,{
toy(289439,{awp=16001,b=1,collectible=false,description="Obtained through watching any eligible World of Warcraft stream on Twitch with Drops enabled for at least 4 hours between November 4th, 4:30 p.m. & November 12th, 4:29 a.m. PST. It first appeared as a surprise drop at the end of the launch-day Legendary crafting stream.\n\nYour Twitch account has to be connected with your Battle.net Account & you have to redeem the drop on Twitch before receiving it in your in-game collection as gift.\n\nThis toy was ephemeral: it only worked during the WoW: Forever Launch Celebration, and it was removed from the game when that event ended in early December. A week-long, Twitch-only window for an item that was taken away a month later is exactly the kind of FOMO that disheartens collectors: it couldn't be earned by playing the game at all, and even those who got it didn't get to keep it.",rwp=16001,u=2}),(_.OnInitDB.RegionExclusiveCN)(
i(287960,{awp=16001,description="Reward from the WoW: Forever launch event on the Chinese World of Warcraft site (wow.blizzard.cn/h5/20261103/foreverup).",spellID=1324635})),(_.OnInitDB.RegionExclusiveCN)(
i(287961,{awp=16001,description="Reward from the WoW: Forever launch event on the Chinese World of Warcraft site (wow.blizzard.cn/h5/20261103/foreverup).",spellID=1324661})),
p(5179,{awp=16001,b=1,description="Obtained if you set up a 12-Month WoW Subscription.",itemID=285354,npcID=275487,spellID=1318286,u=3})})}})
end)
