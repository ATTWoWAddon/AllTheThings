"""Builds the ReagentsDB of WoW Forever and the Classic flavours from the clients' data tables.

Usage: python ReagentsDB.py [flavour ...]    (e.g. "python ReagentsDB.py Forever TBC", every flavour by default)

Reads SpellReagents and SpellEffect from wago.tools, for the build of the SpellEffect file in the flavour's .wago folder.
Only the recipes which are sourced in the compiled DB (db/<flavour>) are written, so parse the flavour first, and run
this (and parse) again whenever recipes were sourced or a new build is out.

ReagentsDB[reagentItemID][recipeID] = { craftedItemID, reagentCount }
Recipes which don't craft an item (enchants) aren't written: nothing in the addon uses them.

Season of Discovery is played on the Classic Era client, which loads the ReferenceDB of Era. The recipes which are only
sourced in Season of Discovery are in the file of Era as SeasonOfDiscoveryReagentsDB, see src/base.lua.
Retail has its own file, which is harvested in game (ReagentsDB.Retail.lua).
"""
import csv
import glob
import io
import os
import re
import sys
import urllib.request

ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", ".."))
FOREVER = ".contrib/.db/forever/.config/"
WAGO = ".contrib/.db/standard/.config/.wago/"
ITEMS = ".contrib/.db/standard/00 - Item DB/.dynamic/"
OUTPUT = ".contrib/.db/standard/00 - DB/ReagentsDB."
# flavour: compiled DB, .wago folder, file with the names of the items, output, preprocessor
FLAVOURS = {
    "Forever": ("Camelot", FOREVER + ".wago", FOREVER + "exports/ItemDB.lua", FOREVER + "exports/ReagentsDB.lua", None),
    "Era": ("Vanilla", WAGO + "01 - Classic", ITEMS + "01 - Classic Era.lua", OUTPUT + "Classic Era.lua", "CLASSICERA"),
    "TBC": ("TBC", WAGO + "02 - The Burning Crusade", ITEMS + "02 - TBC.lua", OUTPUT + "TBC.lua", "TBC"),
    "Wrath": ("Wrath", WAGO + "03 - Wrath of the Lich King", ITEMS + "03 - Wrath.lua", OUTPUT + "Wrath.lua", "WRATH"),
    "Cata": ("Cata", WAGO + "04 - Cataclysm", ITEMS + "04 - Cataclysm.lua", OUTPUT + "Cataclysm.lua", "CATA"),
    "Mists": ("Mists", WAGO + "05 - Mists of Pandaria", ITEMS + "05 - Mists of Pandaria.lua", OUTPUT + "Mists of Pandaria.lua", "MOP"),
}
# Create Item, Create Loot
CRAFT_EFFECTS = {24, 157}


def read(path):
    with open(os.path.join(ROOT, path), encoding="utf-8-sig") as file:
        return file.read()


def current_build(folder):
    builds = [
        match.group(1)
        for match in (re.search(r"SpellEffect\.(\d+\.\d+\.\d+\.\d+)\.csv$", name) for name in os.listdir(os.path.join(ROOT, folder)))
        if match
    ]
    if len(builds) != 1:
        raise SystemExit(f"Can't tell which build to use for {folder}: {builds}")
    return builds[0]


def table(name, build):
    url = f"https://wago.tools/db2/{name}/csv?build={build}"
    request = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})
    with urllib.request.urlopen(request, timeout=120) as response:
        return list(csv.DictReader(io.StringIO(response.read().decode("utf-8"))))


def sourced_recipes(compiled):
    files = glob.glob(os.path.join(ROOT, "db", compiled, "Categories", "*.lua"))
    if not files:
        raise SystemExit(f"db/{compiled} is not compiled, parse it first")
    skipped = {"NeverImplemented.lua", "Unsorted.lua", "HiddenQuestTriggers.lua"}
    recipes = set()
    for path in files:
        if os.path.basename(path) not in skipped:
            recipes.update(int(match) for match in re.findall(r"(?<![A-Za-z_])r\((\d+)", read(path)))
    return recipes


def item_names(path):
    pattern = r'^\[(\d+)\]=\{.*?(?:\["name"\]|\bname)="((?:[^"\\]|\\.)*)"'
    return {int(item): name.replace('\\"', '"') for item, name in re.findall(pattern, read(path), re.M)}


def build_reagents(sourced, spell_reagents, crafted):
    reagents = {}
    for row in spell_reagents:
        recipe = int(row["SpellID"])
        if recipe not in sourced or recipe not in crafted:
            continue
        for index in range(8):
            item, count = int(row[f"Reagent_{index}"]), int(row[f"ReagentCount_{index}"])
            if item > 0 and count > 0:
                entry = reagents.setdefault(item, {})
                entry[recipe] = (crafted[recipe], count + entry.get(recipe, (0, 0))[1])
    return reagents


def write_db(lines, name, reagents, names):
    lines += [f"ExportDB._Compressed.{name} = true", f"ExportDB.{name} = {{"]
    for item in sorted(reagents):
        lines.append(f"\t[{item}] = {{\t-- {names.get(item, '?')}")
        for recipe, (output, count) in sorted(reagents[item].items()):
            lines.append(f"\t\t[{recipe}] = {{ {output}, {count} }},\t-- {names.get(output, '?')}")
        lines.append("\t},")
    lines.append("}")


def summary(reagents):
    return f"{len({recipe for entry in reagents.values() for recipe in entry})} recipes, {len(reagents)} reagents"


def build_flavour(flavour):
    compiled, wago, items, output, preprocessor = FLAVOURS[flavour]
    build = current_build(wago)
    names = item_names(items)
    crafted = {}
    for row in table("SpellEffect", build):
        if int(row["Effect"]) in CRAFT_EFFECTS and int(row["EffectItemType"]):
            crafted.setdefault(int(row["SpellID"]), int(row["EffectItemType"]))
    spell_reagents = table("SpellReagents", build)

    sourced = sourced_recipes(compiled)
    reagents = build_reagents(sourced, spell_reagents, crafted)
    lines = [f"-- #if {preprocessor}"] if preprocessor else []
    lines += [
        "-- WARNING: THIS DOCUMENT IS DYNAMICALLY GENERATED. DO NOT MANUALLY UPDATE!",
        "-- (see .contrib/Harvesters/Database Harvester/ReagentsDB.py)",
        "-- [reagentItemID] = { [recipeID] = { craftedItemID, reagentCount } }",
    ]
    write_db(lines, "ReagentsDB", reagents, names)
    print(f"{flavour} {build}: {summary(reagents)}")
    if flavour == "Era":
        season = build_reagents(sourced_recipes("VanillaSOD") - sourced, spell_reagents, crafted)
        lines.append("-- The recipes which are only sourced in Season of Discovery")
        write_db(lines, "SeasonOfDiscoveryReagentsDB", season, names)
        print(f"Season of Discovery {build}: {summary(season)} more")
    if preprocessor:
        lines.append("-- #endif")
    with open(os.path.join(ROOT, output), "w", encoding="utf-8", newline="\n") as file:
        file.write("\n".join(lines) + "\n")


def main():
    flavours = sys.argv[1:] or list(FLAVOURS)
    for flavour in flavours:
        if flavour not in FLAVOURS:
            raise SystemExit(f"Unknown flavour {flavour}, use one of: {', '.join(FLAVOURS)}")
    for flavour in flavours:
        build_flavour(flavour)


if __name__ == "__main__":
    main()
