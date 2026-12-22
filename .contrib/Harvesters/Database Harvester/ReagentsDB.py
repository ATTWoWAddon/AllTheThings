"""Builds the ReagentsDB of WoW Forever, the Classic flavours and Retail from the clients' data tables.

Usage: python ReagentsDB.py [flavour ...]    (e.g. "python ReagentsDB.py Forever Retail", every flavour by default)

Reads SpellReagents and SpellEffect from wago.tools, for the build of the SpellEffect file in the flavour's .wago folder.
Only the recipes which are sourced in the compiled DB (db/<flavour>) are written, so parse the flavour first, and run
this (and parse) again whenever recipes were sourced or a new build is out.

ReagentsDB[reagentItemID][recipeID] = { craftedItemID, reagentCount }
Recipes which don't craft an item (enchants) aren't written: nothing in the addon uses them.

Some recipes are cast by using one of their reagents ("Combine 10 fragments"). Such an item can lose a charge for it, on top
of the reagents of the recipe: the data tables (and the in-game recipe) then say 9 where 10 are needed. ItemEffect tells
which items do, and they are counted, so the file has the amount which players need.

Season of Discovery is played on the Classic Era client, which loads the ReferenceDB of Era. The recipes which are only
sourced in Season of Discovery are in the file of Era as SeasonOfDiscoveryReagentsDB, see src/base.lua.

Retail needs more tables, because its newer recipes (Dragonflight and later) don't name their item and reagents directly:
- CraftingData has the item, or one item per quality in CraftingDataItemQuality: the lowest quality is written.
- ModifiedCraftingSpellSlot has the reagent slots. Every item which fits a required slot (any quality) is a reagent of the
  recipe. Optional slots (finishing reagents, embellishments, missives...) aren't written.
Opening a profession while debugging collects the same data in game, which is a way to check this file (see
Retail/Tradeskills.lua).

Every recipe of a profession which has an item and reagents, but no source in ATT, is listed as a warning: it isn't in the
file until it's sourced. Recipes in Never Implemented aren't listed, those in Unsorted are.
"""
import collections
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
    # Without a file for the names of the items: they come from ItemSparse
    "Retail": ("Standard", WAGO + "12 - Midnight", None, OUTPUT + "Retail.lua", "NOT ANYCLASSIC"),
}
# Create Item, Create Loot
CRAFT_EFFECTS = {24, 157}
# Retail also: Create Random Item, Craft Loot (their EffectItemType is the item which the recipe shows)
RETAIL_CRAFT_EFFECTS = CRAFT_EFFECTS | {59, 294}
# Retail: Craft Item, Craft Enchant (their EffectMiscValue_0 is a CraftingData ID)
CRAFTING_DATA_EFFECTS = {288, 301}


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
        # One row at a time: the tables of Retail are too big to keep whole
        yield from csv.DictReader(io.TextIOWrapper(response, encoding="utf-8", newline=""))


def compiled_recipes(path):
    # Retail also has recipes which are only the spellID of the item which teaches them
    return {int(match) for match in re.findall(r"(?:(?<![A-Za-z_])r\(|\bspellID=)(\d+)", read(path))}


def sourced_recipes(compiled):
    files = glob.glob(os.path.join(ROOT, "db", compiled, "Categories", "*.lua"))
    if not files:
        raise SystemExit(f"db/{compiled} is not compiled, parse it first")
    skipped = {"NeverImplemented.lua", "Unsorted.lua", "HiddenQuestTriggers.lua"}
    recipes = set()
    for path in files:
        if os.path.basename(path) not in skipped:
            recipes |= compiled_recipes(path)
    return recipes


def warn_unsourced(flavour, compiled, build, sourced, crafted, with_reagents, names):
    """Prints the profession recipes which can't be written because ATT has no source for them."""
    # Category 11: professions, 9: secondary professions
    professions = {int(row["ID"]): row["DisplayName_lang"] for row in table("SkillLine", build) if row["CategoryID"] in ("9", "11")}
    skills = {
        int(row["Spell"]): professions[int(row["SkillLine"])]
        for row in table("SkillLineAbility", build)
        if int(row["SkillLine"]) in professions
    }
    unimplemented = os.path.join("db", compiled, "Categories", "NeverImplemented.lua")
    known = sourced | (compiled_recipes(unimplemented) if os.path.exists(os.path.join(ROOT, unimplemented)) else set())
    missing = sorted((skills[recipe], recipe) for recipe in with_reagents if recipe in skills and recipe in crafted and recipe not in known)
    if missing:
        print(f"WARNING: {len(missing)} {flavour} recipes have no source in ATT and aren't written:")
    for skill, recipe in missing:
        print(f"  {skill}: recipe {recipe} -> item {crafted[recipe]} {names.get(crafted[recipe], '?')}")


def consumed_by_use(folder, build):
    """The (itemID, spellID) of every item which uses itself up by casting the spell: it's used (TriggerType 0) and has
    one charge, after which it's gone (Charges -1)."""
    def rows(name):
        path = os.path.join(ROOT, folder, f"{name}.{build}.csv")
        if os.path.exists(path):
            with open(path, encoding="utf-8-sig", newline="") as file:
                yield from csv.DictReader(file)

    effects, consumed = {}, set()
    for row in rows("ItemEffect"):
        if row["TriggerType"] == "0" and row["Charges"] == "-1":
            effects[row["ID"]] = int(row["SpellID"])
            # The clients up to Mists have the item in the same table, the others in ItemXItemEffect
            if "ParentItemID" in row:
                consumed.add((int(row["ParentItemID"]), int(row["SpellID"])))
    for row in rows("ItemXItemEffect"):
        if row["ItemEffectID"] in effects:
            consumed.add((int(row["ItemID"]), effects[row["ItemEffectID"]]))
    if not consumed:
        raise SystemExit(f"No ItemEffect data for {build} in {folder}")
    return consumed


def item_names(path):
    pattern = r'^\[(\d+)\]=\{.*?(?:\["name"\]|\bname)="((?:[^"\\]|\\.)*)"'
    return {int(item): name.replace('\\"', '"') for item, name in re.findall(pattern, read(path), re.M)}


def build_reagents(sourced, spell_reagents, crafted, consumed):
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
    for item, recipe in consumed:
        if recipe in reagents.get(item, {}):
            output, count = reagents[item][recipe]
            reagents[item][recipe] = (output, count + 1)
    return reagents


def retail_crafted(build, qualities):
    """The item of every recipe: { [recipeID] = itemID }. qualities: { [itemID] = CraftingQualityID }"""
    data_items = {int(row["ID"]): int(row["CraftedItemID"]) for row in table("CraftingData", build)}
    quality_items = collections.defaultdict(list)
    for row in table("CraftingDataItemQuality", build):
        quality_items[int(row["CraftingDataID"])].append(int(row["ItemID"]))
    for data, items in quality_items.items():
        data_items[data] = min(items, key=lambda item: (qualities.get(item, 0), item))
    simple, modern = {}, {}
    for row in table("SpellEffect", build):
        effect, recipe = int(row["Effect"]), int(row["SpellID"])
        if effect in CRAFTING_DATA_EFFECTS:
            item = data_items.get(int(row["EffectMiscValue_0"]))
            if item:
                modern.setdefault(recipe, item)
        elif effect in RETAIL_CRAFT_EFFECTS and int(row["EffectItemType"]):
            simple.setdefault(recipe, int(row["EffectItemType"]))
    return {**simple, **modern}


def add_slot_reagents(reagents, sourced, crafted, build, slot_items):
    """Adds the items which fit the required reagent slots. slot_items: { [ModifiedCraftingReagentItemID] = itemIDs }"""
    category_items = collections.defaultdict(list)
    for row in table("ModifiedCraftingReagentItem", build):
        category_items[int(row["ModifiedCraftingCategoryID"])] += slot_items.get(int(row["ID"]), [])
    slot_categories = collections.defaultdict(list)
    for row in table("MCRSlotXMCRCategory", build):
        slot_categories[int(row["ModifiedCraftingReagentSlotID"])].append(int(row["ModifiedCraftingCategoryID"]))
    # ReagentType 1: basic reagent. Flag 4: any other slot which has to be filled (sparks, heraldry)
    required = {
        int(row["ID"])
        for row in table("ModifiedCraftingReagentSlot", build)
        if int(row["ReagentType"]) == 1 or int(row["Flags"]) & 4
    }
    for row in table("ModifiedCraftingSpellSlot", build):
        recipe, slot, count = int(row["SpellID"]), int(row["ModifiedCraftingReagentSlotID"]), int(row["ReagentCount"])
        if recipe in sourced and recipe in crafted and slot in required and count > 0:
            for category in slot_categories[slot]:
                for item in category_items[category]:
                    reagents.setdefault(item, {})[recipe] = (crafted[recipe], count)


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
    sourced = sourced_recipes(compiled)
    if flavour == "Retail":
        names = {int(row["ID"]): row["Display_lang"].replace("\n", " ") for row in table("ItemSparse", build)}
        qualities, slot_items = {}, collections.defaultdict(list)
        for row in table("Item", build):
            item = int(row["ID"])
            qualities[item] = int(row["CraftingQualityID"])
            # Item also has items which aren't in the game (anymore)
            if int(row["ModifiedCraftingReagentItemID"]) and item in names:
                slot_items[int(row["ModifiedCraftingReagentItemID"])].append(item)
        crafted = retail_crafted(build, qualities)
    else:
        names = item_names(items)
        crafted = {}
        for row in table("SpellEffect", build):
            if int(row["Effect"]) in CRAFT_EFFECTS and int(row["EffectItemType"]):
                crafted.setdefault(int(row["SpellID"]), int(row["EffectItemType"]))
    spell_reagents = list(table("SpellReagents", build))
    consumed = consumed_by_use(wago, build)
    reagents = build_reagents(sourced, spell_reagents, crafted, consumed)
    with_reagents = {int(row["SpellID"]) for row in spell_reagents if any(int(row[f"ReagentCount_{index}"]) > 0 for index in range(8))}
    if flavour == "Retail":
        add_slot_reagents(reagents, sourced, crafted, build, slot_items)
        with_reagents |= {int(row["SpellID"]) for row in table("ModifiedCraftingSpellSlot", build)}
    lines = [f"-- #if {preprocessor}"] if preprocessor else []
    lines += [
        "-- WARNING: THIS DOCUMENT IS DYNAMICALLY GENERATED. DO NOT MANUALLY UPDATE!",
        "-- (see .contrib/Harvesters/Database Harvester/ReagentsDB.py)",
        "-- [reagentItemID] = { [recipeID] = { craftedItemID, reagentCount } }",
    ]
    write_db(lines, "ReagentsDB", reagents, names)
    print(f"{flavour} {build}: {summary(reagents)}")
    if flavour == "Era":
        season = build_reagents(sourced_recipes("VanillaSOD") - sourced, spell_reagents, crafted, consumed)
        lines.append("-- The recipes which are only sourced in Season of Discovery")
        write_db(lines, "SeasonOfDiscoveryReagentsDB", season, names)
        print(f"Season of Discovery {build}: {summary(season)} more")
        # What only Season of Discovery has isn't missing in Era
        sourced |= sourced_recipes("VanillaSOD")
    warn_unsourced(flavour, compiled, build, sourced, crafted, with_reagents, names)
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
