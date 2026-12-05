# Collecting Lorewalking wrapper quests on the PTR

A wrapper quest starts a Lorewalking tale or moves the player to the next part
of the story. A tale can reuse quests from an existing chain in a different
order. The original sourcing notes describe Lorewalking quests as open to both
factions and all classes at levels 10–90, even when their usual quest records
show different restrictions. These differences can trigger misleading
Contributor Reports for familiar quests. [Lorewalking quest data](../.contrib/.db/standard/06%20-%20Expansion%20Features/11%20-%20The%20War%20Within/07%20-%20Lorewalking/Lorewalking.lua)

## Capture a new wrapper quest

1.  Before starting the tale, open the PTR addon's copy of
    [Contributor.lua](../src/Modules/Contributor.lua). In `DoReport`, add
    `--` at the start of the guard line so it reads as follows.

    ```lua
    -- if LorewalkingIgnoredReportTypes[reporttype] and GetPlayerAura(463943) then return end
    ```

2.  Start the PTR client or use `/reload` if already in game. If ATT
    contribution reporting is off, use `/att contribute` once to turn it on.
3.  Play through the tale and copy any Contributor Report for a new wrapper
    quest. Check the quest ID and where it occurs in the tale. Familiar quests
    may also produce reports while the guard is disabled.
4.  After collecting the reports, remove the `--` you added and reload the UI.
    Keep this temporary edit out of the contribution.

## Why ATT filters these reports

When the player has Lorewalking aura `463943`, ATT skips the `Quest` and
`Inaccurate Unflagged Quests` report types. The first change suppressed quest
reports during Lorewalking. A follow-up added unflagged quest reports to the
same check. [Original change](https://github.com/ATTWoWAddon/AllTheThings/commit/5c4a754fb418c49d4a0eae26641bafe0fdcc8f17) · [Follow-up](https://github.com/ATTWoWAddon/AllTheThings/commit/4413dd9a6d09ac7695e650061cdf7bde826b9abf)
