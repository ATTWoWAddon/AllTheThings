# Registering pets and mounts

Record the link between a collectible and its item or creature in the shared
module. Then place the collectible under the vendor, encounter, event or other
source where a player obtains it. Search for the IDs in both places before
adding a row. The local `i` and `n` helpers in these modules take different
arguments from the shortcuts used in acquisition data.
[Pet registrations](../.contrib/.db/shared/modules/PetDB.lua) · [Mount registrations](../.contrib/.db/shared/modules/MountDB.lua) · [Acquisition shortcuts](../.contrib/.db/shared/functions/Shortcuts.lua)

## Choose the registration

Add the row to the relevant patch or flavour section. End it with a comment
naming the pet or mount, even when the item that teaches it has a different
name. The following rows already exist.

| Acquisition | Shared module entry | Example in acquisition data |
| --- | --- | --- |
| Pet taught by an item | `PetDB.lua` takes `i(itemID, speciesID)`. Mechanical Squirrel uses `i(4401, 39);`. | The crafted item appears as `i(4401)`. [Classic crafted items](../.contrib/.db/standard/09%20-%20Crafted%20Items/01%20-%20Classic.lua) |
| Pet caught in battle | `PetDB.lua` takes `n(creatureID, speciesID)`. Squirrel uses `n(61081, 379);`. | The zone lists `pet(379)`. [Elwynn Forest](../.contrib/.db/standard/02%20-%20Outdoor%20Zones/02%20Eastern%20Kingdoms/Elwynn%20Forest.lua) |
| Pet awarded directly | `PetDB.lua` lists Pinchy the Plunderer as `i(0, 4532);`. The harvester reads the species from this line. The Lua helper returns immediately for item ID zero. | Register `pet(speciesID, fields)` at the source. The Wrath Classic entry for Pinchy the Plunderer uses `pet(4532, ...)` and provides its summoning spell. [Plunderstorm rewards](../.contrib/.db/standard/07%20-%20Events/Plunderstorm/Plunderstorm.lua) |
| Mount taught by an item | `MountDB.lua` takes `i(itemID, spellID)`. Brown Horse uses `i(5656, 458);`. | The vendor sells `i(5656)`. [Wetlands](../.contrib/.db/standard/02%20-%20Outdoor%20Zones/02%20Eastern%20Kingdoms/Wetlands.lua) |
| Mount learned without an item | `MountDB.lua` takes `i(0, spellID)` and registers that spell in `MountDB`. Felsteed uses `i(0, 5784);`. | The warlock entry uses `mount(5784, ...)`. [Character mounts](../.contrib/.db/standard/11%20-%20Character/New%20Character.lua) |

## Find the IDs for the target build

Pet records use the numeric **species ID**. Catchable pets also need their
creature ID. On a client with the Pet Journal lookup, try
`/dump C_PetJournal.FindPetIDByName("Cypress")` with the pet's localized
name. Cross-check the number against its journal entry or the harvester row.
In Rematch, enable the species ID display on pet cards and hover over the pet.
On Wowhead, follow the pet's **Summoned by** relationship where available.
[Rematch pet cards](https://www.wowinterface.com/downloads/info22190-Rematch.html)

ATT stores the mount's **summoning spell ID** in its `mountID` field. For a
mount learned from an item, open the item's **Teaches** tab on Wowhead and
read the linked spell ID. The in-game Mount Journal has its own ID, which ATT
looks up from the spell when it queries the journal.
[Mount class](../src/Classes/Mount.lua)

The harvester groups rows by build. A pet row contains
`speciesID@@@creatureID`. A mount row contains `spellID@@@name`.
The generated `MissingPets.txt` and `MissingMounts.txt` reports identify
entries to investigate. Use the folder for the target flavour.
[Harvester field definitions](../.contrib/Harvesters/Database%20Harvester/ThingTypes.py) · [Report generation](../.contrib/Harvesters/Database%20Harvester/Harvester.py)

| Flavour | Pet rows | Mount rows | Missing reports |
| --- | --- | --- | --- |
| Standard datasets | [Raw/Pets.txt](../.contrib/Harvesters/Database%20Harvester/Raw/Pets.txt) | [Raw/Mounts.txt](../.contrib/Harvesters/Database%20Harvester/Raw/Mounts.txt) | [Choose the flavour folder](../.contrib/.db/standard/00%20-%20Missing%20DB) |
| Forever | [Raw - Forever/Pets.txt](../.contrib/Harvesters/Database%20Harvester/Raw%20-%20Forever/Pets.txt) | [Raw - Forever/Mounts.txt](../.contrib/Harvesters/Database%20Harvester/Raw%20-%20Forever/Mounts.txt) | [Forever reports](../.contrib/.db/forever/00%20-%20Missing%20DB) |

Check nearby parser conditions before sharing an ID across clients. For
example, item `11110` teaches Westfall Chicken (species `84`) outside Forever
and Prairie Chicken (species `5004`) on Forever. Clients without a Pet Journal
can also need the summoning spell. For item-backed pets, the helper looks it
up by species in `CompanionPetSpeciesIDToSpellID`. Mechanical Squirrel maps
species `39` to spell `4055`. When submitting a data change, include evidence
for the IDs and acquisition source observed on the target flavour and build.
[Pet mappings and flavour guards](../.contrib/.db/shared/modules/PetDB.lua) · [Data source requirements](../AGENTS.md#sources-for-data-changes)
