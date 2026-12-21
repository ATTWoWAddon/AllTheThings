"""Builds the ReagentsDB of WoW Forever from the client's data tables.

Usage: python ForeverReagents.py [build]

Reads SpellReagents and SpellEffect from wago.tools (by default for the build of the files in
.contrib/.db/forever/.config/.wago) and writes .contrib/.db/forever/.config/exports/ReagentsDB.lua.
Only the recipes which are sourced in the compiled Forever DB (db/Camelot) are written, so parse Forever first,
and run this again whenever recipes were sourced or a new build is out.

ReagentsDB[reagentItemID][recipeID] = { craftedItemID, reagentCount }
Recipes which don't craft an item (enchants) aren't written: nothing in the addon uses them.
"""
import csv
import glob
import io
import os
import re
import sys
import urllib.request

ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", ".."))
FOREVER = os.path.join(ROOT, ".contrib", ".db", "forever", ".config")
OUTPUT = os.path.join(FOREVER, "exports", "ReagentsDB.lua")
# Create Item, Create Loot
CRAFT_EFFECTS = {24, 157}


def read(path):
    with open(path, encoding="utf-8-sig") as file:
        return file.read()


def current_build():
    names = glob.glob(os.path.join(FOREVER, ".wago", "SpellEffect.*.csv"))
    if len(names) != 1:
        raise SystemExit("Can't tell which build to use, give it as an argument")
    return re.search(r"SpellEffect\.(.+)\.csv$", names[0]).group(1)


def table(name, build):
    url = f"https://wago.tools/db2/{name}/csv?build={build}"
    request = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})
    with urllib.request.urlopen(request, timeout=120) as response:
        return list(csv.DictReader(io.StringIO(response.read().decode("utf-8"))))


def sourced_recipes():
    files = glob.glob(os.path.join(ROOT, "db", "Camelot", "Categories", "*.lua"))
    if not files:
        raise SystemExit("db/Camelot is not compiled, parse Forever first")
    skipped = {"NeverImplemented.lua", "Unsorted.lua", "HiddenQuestTriggers.lua"}
    recipes = set()
    for path in files:
        if os.path.basename(path) not in skipped:
            recipes.update(int(match) for match in re.findall(r"(?<![A-Za-z_])r\((\d+)", read(path)))
    return recipes


def main():
    build = sys.argv[1] if len(sys.argv) > 1 else current_build()
    names = {
        int(item): name.replace('\\"', '"')
        for item, name in re.findall(r'^\[(\d+)\]=\{.*?name="((?:[^"\\]|\\.)*)"', read(os.path.join(FOREVER, "exports", "ItemDB.lua")), re.M)
    }
    crafted = {}
    for row in table("SpellEffect", build):
        if int(row["Effect"]) in CRAFT_EFFECTS and int(row["EffectItemType"]):
            crafted.setdefault(int(row["SpellID"]), int(row["EffectItemType"]))

    sourced = sourced_recipes()
    reagents, recipes, no_item = {}, set(), 0
    for row in table("SpellReagents", build):
        recipe = int(row["SpellID"])
        if recipe not in sourced:
            continue
        if recipe not in crafted:
            no_item += 1
            continue
        for index in range(8):
            item, count = int(row[f"Reagent_{index}"]), int(row[f"ReagentCount_{index}"])
            if item > 0 and count > 0:
                entry = reagents.setdefault(item, {})
                entry[recipe] = (crafted[recipe], count + entry.get(recipe, (0, 0))[1])
                recipes.add(recipe)

    lines = [
        "-- WARNING: THIS DOCUMENT IS DYNAMICALLY GENERATED. DO NOT MANUALLY UPDATE!",
        "-- (see .contrib/Harvesters/Database Harvester/ForeverReagents.py)",
        "-- [reagentItemID] = { [recipeID] = { craftedItemID, reagentCount } }",
        "ExportDB._Compressed.ReagentsDB = true",
        "ExportDB.ReagentsDB = {",
    ]
    for item in sorted(reagents):
        lines.append(f"\t[{item}] = {{\t-- {names.get(item, '?')}")
        for recipe, (output, count) in sorted(reagents[item].items()):
            lines.append(f"\t\t[{recipe}] = {{ {output}, {count} }},\t-- {names.get(output, '?')}")
        lines.append("\t},")
    lines.append("}")
    with open(OUTPUT, "w", encoding="utf-8", newline="\r\n") as file:
        file.write("\n".join(lines) + "\n")
    print(f"{build}: {len(recipes)} recipes, {len(reagents)} reagents ({no_item} recipes craft no item)")


if __name__ == "__main__":
    main()
