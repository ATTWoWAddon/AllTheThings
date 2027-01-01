"""Builds the ReagentsDB of WoW Forever, the Classic flavours and Retail from the clients' data tables.

Usage: python ReagentsDB.py [flavour ...]    (e.g. "python ReagentsDB.py Forever Retail", every flavour by default)

Reads SpellReagents and SpellEffect from wago.tools, for the build of the SpellEffect file in the flavour's .wago folder.
Only the recipes which are sourced in the compiled DB (db/<flavour>) are written, so parse the flavour first, and run
this (and parse) again whenever recipes were sourced or a new build is out.

ReagentsDB[reagentItemID][recipeID] = { craftedItemID, reagentCount }
Recipes which don't craft an item (enchants) aren't written: nothing in the addon uses them.

EXCLUDED_RECIPES lists the recipes which nobody can craft anymore: they are left out by hand.

Combinations ("Combine 10 fragments") aren't written: they belong to no profession, and an item casts them: one of
their reagents, or another item (see ItemEffect). In the DB, the combined item has its parts as "cost" instead. (The tables often say 9 where 10 are
needed, because the used item isn't counted.)

Season of Discovery is played on the Classic Era client, which loads the ReferenceDB of Era. The recipes which are only
sourced in Season of Discovery are in the file of Era as SeasonOfDiscoveryReagentsDB, see src/base.lua.

Retail needs more tables, because its newer recipes (Dragonflight and later) don't name their item and reagents directly:
- CraftingData has the item, or one item per quality in CraftingDataItemQuality: the lowest quality is written.
- ModifiedCraftingSpellSlot has the reagent slots. Every item which fits a required slot (any quality) is a reagent of the
    recipe. Optional slots (finishing reagents, embellishments, missives...) aren't written.
Opening a profession while debugging collects the same data in game, which is a way to check this file (see
Retail/Tradeskills.lua).

What ATT is missing is listed as a warning. Things in Never Implemented aren't listed, those in Unsorted are.
- Every recipe of a profession which has an item and reagents, but no source: it isn't in the file until it's sourced.
- Every combination of items which ATT has, when it doesn't have the combined item: source it, with its parts as "cost".
"""
import collections
import csv
import glob
import io
import os
import re
import sys
import urllib.request
from pathlib import Path

from TextOutput import normalize_newlines, write_text_if_changed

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
# Recipes which are never written: the client still has them, but nobody can craft them anymore. (Recipes which ATT marks as
# removed don't belong here: whoever learned them can still craft them.)
EXCLUDED_RECIPES = {
    207520,  # Obliterum, from Obliterum Ash
    300748,  # Nightshade, from Nightshade Petals
}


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
        # Stream large tables and keep quoted CRLF intact. As for local Wago
        # CSVs, an optional BOM must not become part of the first column name.
        yield from csv.DictReader(io.TextIOWrapper(response, encoding="utf-8-sig", newline=""))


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


def compiled_items(paths):
    items = set()
    for path in paths:
        text = read(path)
        # i(itemID, s(sourceID,itemID, the starter items of quests, and any other class with the itemID first
        items.update(int(match) for match in re.findall(r"(?<![A-Za-z_])(?!q\(|r\(|n\(|o\(|m\()[a-z]+\((\d+)", text))
        items.update(int(match) for match in re.findall(r"(?<![A-Za-z_])s\(\d+,(\d+)", text))
        items.update(int(match) for match in re.findall(r"\b(?:qs|qi|itemID)=(\d+)", text))
        # the items of objectives (an item with a count is a cost, which isn't a source)
        items.update(int(match) for match in re.findall(r'\{"i",(\d+)\}', text))
    return items


def warn_unsourced(flavour, compiled, sourced, crafted, recipe_reagents, skills, combinations, names):
    """Prints the profession recipes which can't be written because ATT has no source for them, and the combinations of
    sourced items into an item which ATT doesn't have."""
    folder = os.path.join("db", compiled, "Categories")
    files = {name: os.path.join(folder, name) for name in os.listdir(os.path.join(ROOT, folder)) if name.endswith(".lua")}
    ignored = [files[name] for name in ("NeverImplemented.lua",) if name in files]
    known = sourced.union(*(compiled_recipes(path) for path in ignored))
    missing = sorted((skills[recipe], recipe) for recipe in recipe_reagents if recipe in skills and recipe in crafted and recipe not in known)
    if missing:
        print(f"WARNING: {len(missing)} {flavour} recipes have no source in ATT and aren't written:")
    for skill, recipe in missing:
        print(f"  {skill}: recipe {recipe} -> item {crafted[recipe]} {names.get(crafted[recipe], '?')}")

    items = compiled_items(path for name, path in files.items() if name not in ("NeverImplemented.lua", "Unsorted.lua"))
    unimplemented = compiled_items(ignored)
    missing = sorted(
        (crafted[recipe], recipe)
        for recipe in combinations
        if crafted[recipe] not in items and crafted[recipe] not in unimplemented and all(item in items for item in recipe_reagents[recipe])
    )
    if missing:
        print(f"WARNING: {len(missing)} {flavour} combinations make an item which ATT doesn't have:")
    for output, recipe in missing:
        parts = " + ".join(f"{item} {names.get(item, '?')}" for item in sorted(recipe_reagents[recipe]))
        print(f"  item {output} {names.get(output, '?')} (spell {recipe}) from {parts}")


def item_spells(folder, build):
    """The spells which items cast: { [spellID] = set of trigger types }. 0: when used, 6 (learns the spell) isn't listed."""
    def rows(name):
        path = os.path.join(ROOT, folder, f"{name}.{build}.csv")
        if os.path.exists(path):
            with open(path, encoding="utf-8-sig", newline="") as file:
                yield from csv.DictReader(file)

    effects, used = {}, collections.defaultdict(set)
    for row in rows("ItemEffect"):
        if row["TriggerType"] != "6":
            effects[row["ID"]] = (int(row["SpellID"]), int(row["TriggerType"]))
            # The clients up to Mists have the item in the same table, the others in ItemXItemEffect
            if "ParentItemID" in row:
                used[int(row["SpellID"])].add(int(row["TriggerType"]))
    for row in rows("ItemXItemEffect"):
        if row["ItemEffectID"] in effects:
            spell, trigger = effects[row["ItemEffectID"]]
            used[spell].add(trigger)
    if not used:
        raise SystemExit(f"No ItemEffect data for {build} in {folder}")
    return used


def profession_skills(build):
    """The profession of every recipe: { [recipeID] = name }. Category 11: professions, 9: secondary professions"""
    professions = {int(row["ID"]): row["DisplayName_lang"] for row in table("SkillLine", build) if row["CategoryID"] in ("9", "11")}
    return {
        int(row["Spell"]): professions[int(row["SkillLine"])]
        for row in table("SkillLineAbility", build)
        if int(row["SkillLine"]) in professions
    }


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


def write_db(
    lines: list[str],
    name: str,
    reagents: dict[int, dict[int, tuple[int, int]]],
    names: dict[int, str],
) -> None:
    """Append the sorted Lua table without changing the item names used in reports."""

    def comment(item_id: int) -> str:
        # Some ItemSparse names end in spaces (e.g. 246604). Trim only the
        # rendered comment so a fresh export stays free of trailing whitespace.
        return f"-- {names.get(item_id, '?')}".rstrip(" \t")

    lines += [f"ExportDB._Compressed.{name} = true", f"ExportDB.{name} = {{"]
    for item in sorted(reagents):
        lines.append(f"\t[{item}] = {{\t{comment(item)}")
        for recipe, (output, count) in sorted(reagents[item].items()):
            lines.append(f"\t\t[{recipe}] = {{ {output}, {count} }},\t{comment(output)}")
        lines.append("\t},")
    lines.append("}")


def summary(reagents):
    return f"{len({recipe for entry in reagents.values() for recipe in entry})} recipes, {len(reagents)} reagents"


def build_flavour(flavour):
    compiled, wago, items, output, preprocessor = FLAVOURS[flavour]
    build = current_build(wago)
    sourced = sourced_recipes(compiled) - EXCLUDED_RECIPES
    if flavour == "Retail":
        # One Lua line comment cannot contain a literal CSV line break.
        names = {
            int(row["ID"]): normalize_newlines(row["Display_lang"]).replace("\n", " ")
            for row in table("ItemSparse", build)
        }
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
    recipe_reagents = {}
    for row in spell_reagents:
        items = {int(row[f"Reagent_{index}"]) for index in range(8) if int(row[f"ReagentCount_{index}"]) > 0}
        if items:
            recipe_reagents[int(row["SpellID"])] = items
    skills, used = profession_skills(build), item_spells(wago, build)
    for recipe in EXCLUDED_RECIPES:
        recipe_reagents.pop(recipe, None)
    combinations = {
        recipe
        for recipe in recipe_reagents
        if recipe in crafted and recipe not in skills and recipe in used
    }
    reagents = build_reagents(sourced - combinations, spell_reagents, crafted)
    if flavour == "Retail":
        add_slot_reagents(reagents, sourced - combinations, crafted, build, slot_items)
        for row in table("ModifiedCraftingSpellSlot", build):
            recipe_reagents.setdefault(int(row["SpellID"]), set())
    lines = [f"-- #if {preprocessor}"] if preprocessor else []
    lines += [
        "-- WARNING: THIS DOCUMENT IS DYNAMICALLY GENERATED. DO NOT MANUALLY UPDATE!",
        "-- (see .contrib/Harvesters/Database Harvester/ReagentsDB.py)",
        "-- [reagentItemID] = { [recipeID] = { craftedItemID, reagentCount } }",
    ]
    write_db(lines, "ReagentsDB", reagents, names)
    print(f"{flavour} {build}: {summary(reagents)}")
    if flavour == "Era":
        season = build_reagents(sourced_recipes("VanillaSOD") - EXCLUDED_RECIPES - sourced - combinations, spell_reagents, crafted)
        lines.append("-- The recipes which are only sourced in Season of Discovery")
        write_db(lines, "SeasonOfDiscoveryReagentsDB", season, names)
        print(f"Season of Discovery {build}: {summary(season)} more")
        # What only Season of Discovery has isn't missing in Era
        sourced |= sourced_recipes("VanillaSOD")
    # (not those which only turn an item into junk once it's used up, see the trigger types)
    warn_unsourced(flavour, compiled, sourced, crafted, recipe_reagents, skills, {recipe for recipe in combinations if 0 in used[recipe]}, names)
    if preprocessor:
        lines.append("-- #endif")
    # Leave the Lua input to the next Parser build untouched on an identical export.
    write_text_if_changed(Path(ROOT, output), "\n".join(lines))


def main():
    flavours = sys.argv[1:] or list(FLAVOURS)
    for flavour in flavours:
        if flavour not in FLAVOURS:
            raise SystemExit(f"Unknown flavour {flavour}, use one of: {', '.join(FLAVOURS)}")
    for flavour in flavours:
        build_flavour(flavour)


if __name__ == "__main__":
    main()
