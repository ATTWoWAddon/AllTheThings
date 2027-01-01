"""Harvest versioned Raw records, split recipes and generate missing-data reports."""
# mypy: ignore-errors
import csv
import requests
import json
from bisect import bisect_right
from io import StringIO
from pathlib import Path
from packaging import version
from packaging.version import Version
from typing import Optional
from collections.abc import Iterable
from QuestNames import get_quest_names
from TextOutput import read_records, text_output, write_report, write_text_if_changed
from ThingTypes import (
    DATAS_FOLDER,
    FOREVER_FOLDER,
    STANDARD_FOLDER,
    SHARED_FOLDER,
    DEBUGGING_FOLDER,
    DELIMITER,
    FLAVOR_RANGES,
    FLAVOR_FOLDERS,
    Achievements,
    Campsites,
    Currencies,
    Decors,
    Explorations,
    Factions,
    FlightPaths,
    Followers,
    Illusions,
    Items,
    Mounts,
    Pets,
    Quests,
    Recipes,
    Thing,
    Titles,
    Toys,
    Transmog,
    # SpellItems,
    SpellNames,
    # SkillLines,
    # Creatures,
    read_raw_column,
    remove_non_digits,
)

# Legacy raw TXT caches may start with a BOM. Write updated caches as UTF-8 without one.
RAW_CACHE_READ_ENCODING = "utf-8-sig"


"""Helper Functions"""
def things_version(build: str) -> list[type[Thing]]:
    thing_list: list[type[Thing]] = Thing.__subclasses__()
    if version.parse(build) < version.parse("1.14.0.39802"):
        thing_list.remove(Achievements)
    if version.parse(build) < version.parse("2.5.1.38043"):
        thing_list.remove(Currencies)
    if version.parse(build) < version.parse("6.0.1.18179"):
        thing_list.remove(Followers)
    if version.parse(build) < version.parse("9.0.1.34365"):
        thing_list.remove(Illusions)
    if (
        version.parse("2.5.1.38043") < version.parse(build) < version.parse("5.0.3.15882")
        or version.parse(build) < version.parse("1.15.9.69722")
        ):
            thing_list.remove(Pets)
    if (
        version.parse("5.0.0.0") < version.parse(build) < version.parse("8.0.1.26367")
        or version.parse(build) == version.parse("4.0.1.12911")
        or version.parse(build) == version.parse("4.3.4.15595")
        ):
            thing_list.remove(SpellNames)
    if version.parse(build) < version.parse("11.1.0.58221"):
        thing_list.remove(Campsites)
    if version.parse(build) < version.parse("11.2.7.63642"):
        thing_list.remove(Decors)
    return thing_list


def create_dict_from_raw_retail(file_name: str, n: int) -> dict[str, list[str]]:
    """Look up a column in the Raw cache shared by non-Forever flavors."""
    return read_raw_column(Path("Raw", file_name), n)


def create_dict_from_raw_forever(file_name: str, n: int) -> dict[str, list[str]]:
    """Look up a column in the separate Forever cache."""
    return read_raw_column(Path("Raw - Forever", file_name), n)


def _read_patches(path: Path, thing: type[Thing], flavor: str) -> dict[str, list[dict[str, Optional[str]]]]:
    """Read build sections in physical order, keeping bare IDs distinct from empty names."""
    patch_data: dict[str, list[dict[str, Optional[str]]]] = {}
    keys = thing.id_schema()
    current_patch = "1.0.0.00000"
    with path.open(encoding=RAW_CACHE_READ_ENCODING) as source:
        for line in source:
            fields = line.removesuffix("\n").split(DELIMITER)
            identifier = fields[0].strip()
            if len(fields) == 1 and not identifier.isdigit():
                # Empty separators do not start a patch or reset the previous one.
                if identifier:
                    current_patch = identifier
                    patch_data.setdefault(current_patch, [])
                continue
            if pre_process(thing, current_patch, identifier, flavor):
                fields[0] = identifier
                entry = {key: fields[i] if i < len(fields) else None for i, key in enumerate(keys)}
                patch_data.setdefault(current_patch, []).append(entry)
    return patch_data


def create_patch_dict_from_raw(thing: type[Thing], flavor: str) -> dict[str, list[dict[str, Optional[str]]]]:
    """Read the collectible's build history for Missing reports."""
    folder = "Raw - Forever" if flavor == "Forever" else "Raw"
    return _read_patches(Path(folder, f"{thing.__name__}.txt"), thing, flavor)


def create_patch_dict_from_raw_recipes(profession: str, flavor: str) -> dict[str, list[dict[str, Optional[str]]]]:
    """Read the profession's spell IDs after the recipe split."""
    folder = "Raw - Forever" if flavor == "Forever" else "Raw"
    return _read_patches(Path(folder, "Professions", f"{profession}.txt"), Recipes, flavor)


def pre_process(thing: type[Thing], current_patch: str, id: str, flavor: str) -> bool:
    patch: Version = version.parse(current_patch)
    id_int = int(id)

    # Check if current patch falls within the flavor's range
    min_ver, max_ver = FLAVOR_RANGES.get(flavor, (None, None))
    if min_ver and (patch > min_ver) and (max_ver is None or patch < max_ver):
        return True

    # Fallback: handle old IDs that still belong to Retail
    if flavor == "Retail" and (
        (thing == Achievements and id_int < 15000) or
        (thing == Currencies and id_int < 1900) or
        (thing == Explorations and id_int < 13649) or
        (thing == Factions and id_int < 2400) or
        (thing == FlightPaths and id_int < 2900) or
        (thing == Items and id_int < 172000) or
        (thing == Mounts and id_int < 348000) or
        (thing == Pets and id_int < 4100) or
        (thing == Quests and id_int < 60000) or
        (thing == Titles and id_int not in [210, 213, 217]) or
        (thing == Toys and id_int < 183000 and id_int not in [38233, 38506]) or
        (thing == Transmog and id_int < 146735) or
        (thing == Recipes and id_int < 350000)
    ):
        return True

    return False


def get_raw_ids(patch_data: dict[str, list[dict[str, Optional[str]]]]) -> set[str]:
    ids: set[str] = set()
    for entries in patch_data.values():
        for entry in entries:
            id_val = entry.get('id')
            if id_val:
                ids.add(id_val)
    return ids


def get_difference(patch_data: dict[str, list[dict[str, Optional[str]]]], raw_ids: set[str], existing_ids: Iterable[str], excluded_ids: Iterable[str]) -> dict[str, list[dict[str, Optional[str]]]]:
    filtered_patch_data: dict[str, list[dict[str, Optional[str]]]] = {}
    existing_ids = {s.strip() for s in existing_ids}
    excluded_ids = {s.strip() for s in excluded_ids}
    difference_set = set(raw_ids) - set(existing_ids) - set(excluded_ids)

    seen_ids: set[str] = set()
    for patch, entries in patch_data.items():
        filtered_entries: list[dict[str, Optional[str]]] = []
        for entry in entries:
            identifier = entry.get("id")
            if identifier in difference_set and identifier not in seen_ids:
                seen_ids.add(identifier)
                filtered_entries.append(entry)

        if filtered_entries:
            filtered_patch_data[patch] = filtered_entries

    return filtered_patch_data


def extract_nth_column(path: Path, n: int) -> list[str]:
    """Read IDs or labels, keeping empty columns distinct from absent ones."""
    values: list[str] = []
    for line in read_records(path):
        fields = line.removesuffix("\n").split(DELIMITER)
        if n >= len(fields):
            values.append("")
        else:
            value = fields[n].strip() if n == 0 else fields[n]
            values.append(value + "\n")
    return values


def remove_empty_builds(lines: list[str]) -> list[str]:
    """Remove headers without IDs, including when there are no recipes at all."""
    if not lines:
        return []
    clean_lines = [lines[0]]
    for line in lines[1:]:
        if not line.rstrip().isnumeric() and not clean_lines[-1].rstrip().isnumeric():
            clean_lines.pop()
        clean_lines.append(line)
    if not clean_lines[-1].rstrip().isnumeric():
        clean_lines.pop()
    return clean_lines


def get_other_skilllines(flavor: str) -> list[str]:
    """Get other interesting skilllines ."""
    other_skilllines = list[str]()
    if flavor == "Forever":
        exclusion_path = Path("Exclusion - Forever", "SkillLineOther.txt")
    else:
        exclusion_path = Path("Exclusion", "SkillLineOther.txt")
    with open(exclusion_path, encoding=RAW_CACHE_READ_ENCODING) as skilllineother_file:
        for line in skilllineother_file:
            skillline_id = remove_non_digits(line.split(DELIMITER)[0])
            other_skilllines.append(skillline_id)
    return other_skilllines


def build_profession_dict(flavor: str) -> dict[str, list[str]]:
    profession_dict: dict[str, list[str]] = {}
    if flavor == "Forever":
        create_dict_from_raw = create_dict_from_raw_forever
        exclusion_list = extract_nth_column(Path("Exclusion - Forever", "SkillLines.txt"), 0)
    else:
        create_dict_from_raw = create_dict_from_raw_retail
        exclusion_list = extract_nth_column(Path("Exclusion", "SkillLines.txt"), 0)
    raw_profession_dict: dict[str, list[str]] = create_dict_from_raw("SkillLines.txt", 1)
    for exclusion in exclusion_list:
        raw_profession_dict.pop(exclusion.strip(), "")
    for key, value in raw_profession_dict.items():
        profession_dict[value[0]] = [key]

    if flavor != "Forever":
        profession_dict["Runeforging"] = ["776", "960"]
    profession_dict["Other"] = get_other_skilllines(flavor)
    return profession_dict


def read_file_in_order(file_path: str) -> list[str]:
    """Compare build tokens in their original order, ignoring empty separators."""
    return [line.strip() for line in read_records(Path(file_path)) if line.strip()]


"""Programme"""
def check_build_difference() -> None:
    """Check difference between two text files (dropdown options from wago and what's currently in Builds.txt)"""
    # Paths to your dropdown-options.txt and Builds.txt files
    dropdown_file_path = 'dropdown-options.txt'  # Adjust this path if needed
    builds_file_path = 'Builds.txt'              # Adjust this path if needed
    output_file_path = 'comparison_result.txt'   # The file where the results will be written

    # Read the contents of both files in their original order
    dropdown_options = read_file_in_order(dropdown_file_path)
    builds_options = read_file_in_order(builds_file_path)

    # Find items that are in dropdown-options.txt but not in Builds.txt
    in_dropdown_not_in_builds = [item for item in dropdown_options if item not in builds_options]

    # Find items that are in Builds.txt but not in dropdown-options.txt
    in_builds_not_in_dropdown = [item for item in builds_options if item not in dropdown_options]

    # Write the results to a new file
    with text_output(output_file_path) as output_file:
        output_file.write("Items in dropdown-options.txt but not in Builds.txt:\n")
        for item in in_dropdown_not_in_builds:
            output_file.write(f"{item}\n")

        output_file.write("\nItems in Builds.txt but not in dropdown-options.txt:\n")
        for item in in_builds_not_in_dropdown:
            output_file.write(f"{item}\n")


def get_thing_table(thing: type[Thing], build: str) -> Iterable[str]:
    """Let the CSV reader handle CRLF and quoted fields after decoding the header BOM."""
    url = f"https://wago.tools/db2/{thing.table()}/csv?build={build}"
    headers = {
        "User-Agent": "Mozilla/5.0 (Linux; Android 9; G3) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/87.0.4280.101 Mobile Safari/537.36"
    }
    data = requests.get(url, headers=headers).content
    return StringIO(data.decode("utf-8-sig"), newline="")


def add_latest_build(build: str) -> list[str]:
    """Register a build once, normalize Builds.txt and return strictly later headers."""
    registry = Path("Builds.txt")
    build_lines = read_records(registry)

    # Builds.txt is version-sorted and may contain legacy duplicate entries.
    # Skip every equal header without removing historical duplicates.
    target = Version(build)
    position = bisect_right(build_lines, target, key=Version)
    later_builds = build_lines[position:]
    if position == 0 or Version(build_lines[position - 1]) != target:
        build_lines.insert(position, build + "\n")

    # A retry can still repair the registry's line endings without adding a build.
    write_text_if_changed(registry, "".join(build_lines))
    return later_builds


def get_thing_data(thing: type[Thing], build: str) -> list[str]:
    """Get the IDs (and some thing specific data) of a thing from a build."""
    thing_list: list[str] = list[str]()
    reader = csv.DictReader(get_thing_table(thing, build))
    for row in reader:
        try:
            record = thing.extract_table_info(row, build)
            # Raw has no quoting convention. Splitting a name into extra rows
            # could make the next line look like a build header or another ID.
            if "\r" in record or "\n" in record:
                raise ValueError(f"Multiline Raw record in {thing.table()} for {build}")
            thing_list.append(record + "\n")
        except KeyError as error:
            print(f"{build} is CURSED! Check the Table for {thing} with KeyError as {error}\n\n")
            break
    try:
        print(thing_list[-1])
    except IndexError:
        print(f"Empty Table {build}, {thing}\n\n")
    return thing_list


def sort_raw_file_recipes(flavor: str) -> None:
    """Split recipes by skill line, keeping the source order and nonempty sections."""
    folder = Path("Raw - Forever" if flavor == "Forever" else "Raw")
    raw_lines = read_records(folder / "Recipes.txt")
    for profession, skills in build_profession_dict(flavor).items():
        print(profession)
        recipe_list: list[str] = []
        for line in raw_lines:
            if DELIMITER not in line:
                recipe_list.append(line)
                continue
            spell, skill_line = line.split(DELIMITER)
            if skill_line.strip() in skills:
                recipe_list.append(spell + "\n")
        path = folder / "Professions" / f"{profession}.txt"
        write_text_if_changed(path, "".join(remove_empty_builds(recipe_list)))


def get_itemdb_difference(profession: str, flavor: str) -> list[str]:
    """Get itemDB difference for recipes"""
    itemdb_list = list[str]()
    if flavor == "Forever":
        # Use the tracked directory's casing on case-sensitive file systems.
        itemdb_path = Path(
            FOREVER_FOLDER,
            "profession db",
            f"{profession.lower()}.lua",
        )
    else:
        itemdb_path = Path(
            STANDARD_FOLDER,
            "00 - Profession DB",
            f"{profession}.lua",
        )
    try:
        with open(itemdb_path, encoding="utf-8-sig") as itemdb_file:
            for line in itemdb_file:
                try:
                    line = line.split(";")[0].split(",")[1]
                except IndexError:
                    line = ""
                line = remove_non_digits(line)
                itemdb_list.append(line + "\n")
            return itemdb_list
    except FileNotFoundError:
        print(f"This {profession} has no ItemDB")
        return []


def get_existing_ids(thing: type[Thing]) -> list[str]:
    """Read the Parser's debug IDs, including the paired Horde ID for quests."""
    debug_path = Path(DEBUGGING_FOLDER, f"{thing.debugDB_prefix()}ID_DebugDB.json")
    with debug_path.open(encoding="utf-8-sig") as source:
        # Parser JSON may include a BOM and span more than one physical line.
        database = json.load(source)
    existing_ids: list[str] = []
    for key, entry in database.items():
        existing_ids.append(f"{key}\n")
        if thing == Quests and isinstance(entry, dict) and "questIDH" in entry:
            existing_ids.append(f"{entry['questIDH']}\n")
    return existing_ids


# Batch generation keeps the ID lists in memory until their names are ready.
# Standalone calls can still write or post-process an intermediate report on disk.
PendingReports = dict[Path, list[str]]


def _missing_folder(flavor: str) -> Path:
    """Resolve the current report destination, including Forever's separate DB."""
    if flavor == "Forever":
        return FOREVER_FOLDER / "00 - Missing DB"
    return STANDARD_FOLDER / "00 - Missing DB" / FLAVOR_FOLDERS[flavor]


def write_missing_file(
    name: str,
    patch_data: dict[str, list[dict[str, Optional[str]]]],
    thing: type[Thing],
    raw_ids: set[str],
    existing_ids: list[str],
    excluded_ids: list[str],
    db_ids: list[str] | None,
    output_path: Path,
    db_label: str,
    *,
    pending: PendingReports | None = None,
) -> None:
    """Prepare one ordered ID list or write its standalone delimited report."""
    missing = get_difference(patch_data, raw_ids, existing_ids, excluded_ids)
    missing_db = get_difference(patch_data, raw_ids, db_ids, excluded_ids) if db_ids else {}
    if not missing and not missing_db:
        # A resolved list has no report. Avoid creating and then deleting an empty file.
        output_path.unlink(missing_ok=True)
        return

    # The batch reads every name variant from Raw during post-processing.
    # Only a standalone intermediate file needs the other delimited fields.
    fields = thing.id_schema() if pending is None else ["id"]

    def section(groups):
        """Keep patch order and preserve the field separators for empty labels."""
        for patch, entries in groups.items():
            yield patch
            for entry in entries:
                yield DELIMITER.join(entry.get(field) or "" for field in fields)

    lines = list(section(missing))
    if db_ids is not None:
        # The second comparison is separated from the DebugDB result by blank lines.
        if missing_db:
            lines.extend(["", "", "", "", f"Missing in {db_label}", ""])
            lines.extend(section(missing_db))
        else:
            lines.extend(["", "", f"Nothing is Missing in {db_label}! Good Work!"])

    # Git may not have checked out a Professions folder if all lists were empty.
    output_path.parent.mkdir(parents=True, exist_ok=True)
    if pending is None:
        write_report(output_path, lines)
    else:
        pending[output_path] = lines


def create_missing_file_recipes(flavor: str, *, pending: PendingReports | None = None) -> None:
    """Compare each profession against the same debug IDs and its own exclusion list."""
    exclusions = Path("Exclusion - Forever" if flavor == "Forever" else "Exclusion")
    reports = _missing_folder(flavor) / "Professions"
    existing_ids = get_existing_ids(Recipes)
    for profession in build_profession_dict(flavor):
        patch_data = create_patch_dict_from_raw_recipes(profession, flavor)
        filename = f"{profession}.txt"
        excluded_ids = extract_nth_column(exclusions / "Professions" / filename, 0)
        db_ids = get_itemdb_difference(profession, flavor)
        write_missing_file(
            profession, patch_data, Recipes, get_raw_ids(patch_data), existing_ids,
            excluded_ids, db_ids, reports / filename, profession, pending=pending,
        )


def create_missing_file(
    thing: type[Thing], flavor: str, *, pending: PendingReports | None = None
) -> None:
    """Compare a collectible with DebugDB, manual exclusions and applicable Lua tables."""
    if not thing.real_collectible:
        raise NotImplementedError("This is not a real collectible.")
    if thing == Recipes:
        create_missing_file_recipes(flavor, pending=pending)
        return

    patch_data = create_patch_dict_from_raw(thing, flavor)
    raw_ids = get_raw_ids(patch_data)
    existing_ids = get_existing_ids(thing)
    exclusions = Path("Exclusion - Forever" if flavor == "Forever" else "Exclusion")
    excluded_ids = extract_nth_column(exclusions / f"{thing.__name__}.txt", 0)
    missing_path = _missing_folder(flavor) / f"Missing{thing.__name__}.txt"
    db_ids: list[str] | None = None

    if thing.db_path:
        db_ids = []
        with open(thing.db_path, "r", encoding="utf-8-sig") as db_file:
            for line in db_file:
                info = thing.extract_existing_info(line)
                if info:
                    db_ids.append(info.strip())

    write_missing_file(
        thing.__name__, patch_data, thing, raw_ids, existing_ids, excluded_ids,
        db_ids, missing_path, thing.db_path.name if thing.db_path else "Database",
        pending=pending,
    )


def write_processed_missing_file(path: Path, lines: list[str]) -> None:
    """Save the final checklist using the same comment rules as Named and FastItem."""
    write_report(path, lines)


def _annotate_ids(lines: list[str], prefix: str, labels: dict[str, list[str]]) -> None:
    """Replace bare IDs in place and retain the existing newest-first label convention."""
    for index, line in enumerate(lines):
        identifier = line.strip()
        if identifier.isdigit():
            names = " \\\\ ".join(reversed(labels.get(identifier, [])))
            lines[index] = f"{prefix}{identifier}),\t-- {names}"


def post_process_recipes(flavor: str, *, pending: PendingReports | None = None) -> None:
    """Use one spell-name index for all nonempty profession reports."""
    if pending is None:
        folder = _missing_folder(flavor) / "Professions"
        pending = {}
        for profession in build_profession_dict(flavor):
            path = folder / f"{profession}.txt"
            if path.exists():
                pending[path] = extract_nth_column(path, 0)

    create_dict_from_raw = create_dict_from_raw_forever if flavor == "Forever" else create_dict_from_raw_retail
    spell_dict = create_dict_from_raw("SpellNames.txt", 1)
    for path, missing_lines in pending.items():
        _annotate_ids(missing_lines, Recipes.new_prefix(), spell_dict)
        write_processed_missing_file(path, missing_lines)


def post_process(
    thing: type[Thing], flavor: str, *, pending: PendingReports | None = None
) -> None:
    """Annotate bare IDs only. Leave headers, separators and existing comments intact."""
    if not thing.real_collectible:
        raise NotImplementedError("This is not a real collectible.")
    if thing == Recipes:
        post_process_recipes(flavor, pending=pending)
        return
    create_dict_from_raw = create_dict_from_raw_forever if flavor == "Forever" else create_dict_from_raw_retail
    missing_path = _missing_folder(flavor) / f"Missing{thing.__name__}.txt"
    if pending is None:
        if not missing_path.exists():
            return
        missing_lines = extract_nth_column(missing_path, 0)
    else:
        missing_lines = pending[missing_path]
    if thing == Quests:
        get_quest_names(flavor, missing_lines)
        return
    if thing == Followers:
        follower_horde_dict: dict[str, list[str]] = create_dict_from_raw("Followers.txt", 1)
        follower_alliance_dict: dict[str, list[str]] = create_dict_from_raw("Followers.txt", 2)
        creature_dict: dict[str, list[str]] = create_dict_from_raw("Creatures.txt", 1)
        for index, follower_id in enumerate(missing_lines):
            follower_id = follower_id.strip()
            if follower_id.isdigit():
                missing_lines[index] = f"{thing.new_prefix()}{follower_id}),\t--"
                name_horde_id = follower_alliance_dict[follower_id][0]
                name_alliance_id = follower_horde_dict[follower_id][0]
                if name_alliance_id == name_horde_id:
                    name_id = name_alliance_id
                    if name_id in creature_dict.keys():
                        name_list = creature_dict[name_id].copy()
                        name_list.reverse()
                        missing_lines[index] += " " + " \\\\ ".join(name_list) + "\n"
                    else:
                        missing_lines[index] += "\n"
                else:
                    if name_alliance_id in creature_dict.keys():
                        name_list = creature_dict[name_alliance_id].copy()
                        name_list.reverse()
                        missing_lines[index] += "Alliance:"
                        missing_lines[index] += " " + " \\\\ ".join(name_list) + "\t"
                    else:
                        missing_lines[index] += "\n"
                    if name_horde_id in creature_dict.keys():
                        name_list = creature_dict[name_horde_id].copy()
                        name_list.reverse()
                        missing_lines[index] += "Horde:"
                        missing_lines[index] += " " + " \\\\ ".join(name_list) + "\n"
                    else:
                        missing_lines[index] += "\n"
    elif thing == Pets:
        pet_dict: dict[str, list[str]] = create_dict_from_raw("Pets.txt", 1)
        creature_dict = create_dict_from_raw("Creatures.txt", 1)
        for index, pet_id in enumerate(missing_lines):
            pet_id = pet_id.strip()
            if pet_id.isdigit():
                missing_lines[index] = f"{thing.new_prefix()}{pet_id}),\t--"
                name_id = pet_dict[pet_id][0]
                if name_id in creature_dict.keys():
                    name_list = creature_dict[name_id].copy()
                    name_list.reverse()
                    missing_lines[index] += " " + " \\\\ ".join(name_list) + "\n"
                else:
                    missing_lines[index] += "\n"
    elif thing == Transmog:
        item_dict = create_dict_from_raw("Items.txt", 1)
        transmog_dict: dict[str, list[str]] = create_dict_from_raw("Transmog.txt", 1)
        for index, transmog_id in enumerate(missing_lines):
            transmog_id = transmog_id.strip()
            if transmog_id.isdigit():
                name_id = transmog_dict[transmog_id][0]
                missing_lines[index] = f"{thing.existing_prefixes()[0]}{transmog_id})/{thing.new_prefix()}{name_id}),\t--"
                if name_id in item_dict.keys():
                    name_list = item_dict[name_id].copy()
                    name_list.reverse()
                    missing_lines[index] += " " + " \\\\ ".join(name_list) + "\n"
                else:
                    missing_lines[index] += "\n"
    else:
        # Most IDs label themselves. Toys and illusions use a separate lookup
        # table keyed by the same ID, unlike the indirect lookups above.
        table = {Toys: "Items", Illusions: "SpellItems"}.get(thing, thing.__name__)
        labels = create_dict_from_raw(f"{table}.txt", 1)
        _annotate_ids(missing_lines, thing.new_prefix(), labels)
    write_processed_missing_file(missing_path, missing_lines)


def _merge_raw_build(
    lines: list[str], build: str, rows: list[str]
) -> tuple[list[str], list[str]]:
    """Return the updated Raw file and the rows newly attributed to this build."""
    # Currencies mixes flavors out of version order. Use the same distinction
    # between headers and rows (including bare IDs) as create_patch_dict_from_raw.
    headers = [
        (index, Version(line))
        for index, line in enumerate(lines)
        if DELIMITER not in line and line.strip() and not line.strip().isdigit()
    ]
    target = Version(build)
    new_rows = set(rows)
    target_end = None
    for index, (start, section) in enumerate(headers):
        if section > target:
            continue
        end = headers[index + 1][0] if index + 1 < len(headers) else len(lines)
        new_rows.difference_update(lines[start + 1:end])
        if section == target:
            target_end = end

    if not new_rows:
        return lines, []

    # Append to the actual section. Only a missing build needs a new header
    # before the first newer section, or at EOF when no later build is present.
    insert_at = target_end
    if insert_at is None:
        insert_at = next(
            (start for start, section in headers if section > target), len(lines)
        )
    # Keep the existing numeric order for new IDs. For multiple labels of
    # the same ID, preserve CSV order instead of relying on set iteration.
    additions = dict.fromkeys(row for row in rows if row in new_rows)
    difference = sorted(additions, key=lambda row: float(row.partition(DELIMITER)[0]))

    # Only newer sections can still contain these exact rows, on either side
    # of the insertion point. Keep unrelated rows and the original section order.
    updated = [line for line in lines[:insert_at] if line not in new_rows]
    if target_end is None:
        updated.append(build + "\n")
    updated.extend(difference)
    updated.extend(line for line in lines[insert_at:] if line not in new_rows)
    return updated, difference


def add_latest_data(build: str) -> None:
    """Harvest missing rows even when a previous run registered only part of a build."""
    build = build.strip()
    things: list[type[Thing]] = things_version(build)
    add_latest_build(build)
    for thing in things:
        print(thing)
        if (
            version.parse("1.60.0.00000") < version.parse(build) < version.parse("1.61.0.00000")
        ):
            raw_path = Path("Raw - Forever", f"{thing.__name__}.txt")
        else:
            raw_path = Path("Raw", f"{thing.__name__}.txt")
        thing_list = get_thing_data(thing, build)
        updated, difference = _merge_raw_build(read_records(raw_path), build, thing_list)
        if not difference:
            print("Nothing New")
        write_text_if_changed(raw_path, "".join(updated))
        if difference and thing == Items:
            # FastItem is a contributor checklist. A retry with no new items
            # leaves the previous checklist in place.
            items = []
            for row in difference:
                identifier, _, name = row.removesuffix("\n").partition(DELIMITER)
                items.append(f"i({identifier}),\t-- {name}" if identifier.isdigit() else row)
            write_report(Path("FastItem.txt"), items)


def create_missing_files(flavor: str) -> None:
    """Write only final reports, skipping lookup tables that supply labels to other types."""
    for thing in Thing.__subclasses__():
        if not thing.real_collectible:
            continue
        print("Missing File: ", thing)
        pending: PendingReports = {}
        create_missing_file(thing, flavor, pending=pending)
        if pending:
            print("Post Process: ", thing)
            post_process(thing, flavor, pending=pending)


"""How to add latest data from a new Build"""
"""Step 1: Run add_latest_data(build: str) (You have to uncomment) with the build as a string ex. add_latest_data("10.2.5.53441"). """
# add_latest_data("")
"""Step 2a: If new SkillLines have been added they need to be sorted manually. Ex. Language:Furbolg is not a real profession so it has to be added into Exclusion/SkillLines.txt. If its an interesting SkillLine it can be added to Exclusion/SkillLineOther.txt. If its a new profession just let it be"""
"""Step 3a: Run sort_raw_file_recipes(flavor: str) Choose between Retail or Forever (you have to uncomment it) this will sort raw recipes into respective profession."""
# sort_raw_file_recipes("")
"""Step 2b: If new items have been detected. They will be in FastItem.txt please add them to unsorted."""

"""How to generate Missing Files"""
"""Step 1: Delete questDB.json in DATAS/00 - Item DB folder"""
"""Step 2: Parse Retail with Debug Mode. Change parser config to a PTR patch if you want to account for PTR things."""
"""Step 3: Run create_missing_files(flavor) and (you have to uncomment it) Choose between Classic, SoM, SoD, Forever, TBC, WotLK, Cata, MoP, Retail"""
# create_missing_files("Classic")
