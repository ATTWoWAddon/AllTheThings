"""Resolve MissingQuests IDs from shared per-expansion caches for every flavor."""
# mypy: ignore-errors
import requests
from bs4 import BeautifulSoup
from pathlib import Path
from packaging import version
from TextOutput import read_records, text_output, write_report, write_text_if_changed
from ThingTypes import (
    STANDARD_FOLDER,
    FOREVER_FOLDER,
    DELIMITER,
    FLAVOR_FOLDERS,
    read_raw_column,
)


def create_dict_from_raw(file_name: str) -> dict[str, list[str]]:
    """Keep ID order and empty or repeated labels from the expansion cache."""
    return read_raw_column(Path("Raw", "QuestNames", file_name), 1)


def get_name(expansion: str, quest_id: str) -> str:
    """Keep the existing empty-name marker while the Wowhead lookup is disabled."""
    name: str = ""
    """url = f"https://www.wowhead.com/{expansion}/quest={quest_id}"
    headers = {
        "User-Agent": "Mozilla/5.0 (Windows NT 6.1; WOW64) AppleWebKit/537.36 (KHTML, like Gecko) Maxthon/4.4.4.600 Chrome/30.0.1599.101 Safari/537.36"
    }
    html = requests.get(url, headers=headers).text
    soup = BeautifulSoup(html, "lxml")
    res1 = soup.findAll("h1", {"class": "heading-size-1"})
    res2 = soup.findAll("div", {"class": "database-detail-page-not-found-message"})
    if not res2:
        for r in res1:
            name = f"{r.text}"
    else:
        name = "--"""
    return name

def get_available_expansions(patch: str) -> dict[str, str]:
    """This Function returns proper expansion data for the patch"""
    expansion_dict: dict[str, str] = {}
    if version.parse("1.15.0.0") < version.parse(patch) < version.parse("1.15.9.9"):
        expansion_dict = {
            "Retail": "",
            "CLASSIC" : "classic",
        }
    elif version.parse(patch) < version.parse("2.0.0.0"):
        expansion_dict = {
            "Retail": "",
            "CLASSIC": "classic",
            "TBC": "tbc",
            "WOTLK": "wotlk",
            "CATA": "cata",
            "MOP": "mop-classic",
        }
        print("Classic :", patch)
    elif version.parse(patch) < version.parse("3.0.0.0"):
        expansion_dict = {
            "Retail": "",
            "TBC": "tbc",
            "WOTLK": "wotlk",
            "CATA": "cata",
            "MOP": "mop-classic",
        }
        print("TBC :", patch)
    elif version.parse(patch) < version.parse("4.0.0.0"):
        expansion_dict = {
            "Retail": "",
            "WOTLK": "wotlk",
            "CATA": "cata",
            "MOP": "mop-classic",
        }
        print("Wotlk :", patch)
    elif version.parse(patch) < version.parse("5.0.0.0"):
        expansion_dict = {
            "Retail": "",
            "CATA": "cata",
            "MOP": "mop-classic",
        }
        print("Cata :", patch)
    elif version.parse(patch) < version.parse("6.0.0.0"):
        expansion_dict = {
            "Retail": "",
            "MOP": "mop-classic",
        }
        print("MoP :", patch)
    elif version.parse(patch) < version.parse("12.0.0.0"):
        expansion_dict = {
            "Retail": "",
        }
        print("WoD-TWW :", patch)
    elif version.parse(patch) < version.parse("12.0.1.99999"):
        expansion_dict = {
            "Retail": "",
            "PTR": "ptr",
            "PTR2": "ptr-2",
            "BETA": "beta",
        }
        print("12.0.0-12.0.1 :", patch)
    elif version.parse(patch) < version.parse("12.0.5.99999"):
        expansion_dict = {
            "PTR": "ptr",
            #"PTR2": "ptr-2",
        }
        print("12.0.5 :", patch)
    return expansion_dict


def _update_cache(expansion: str, additions: dict[str, str]) -> None:
    """Normalize a used cache without reconstructing its old rows from a lookup map."""
    path = Path("Raw", "QuestNames", f"{expansion}.txt")
    # Lookups may take time. Include any records appended since we read the
    # first name and avoid adding a second entry for an ID filled in meanwhile.
    rows = read_records(path)
    write_text_if_changed(path, "".join(rows))
    if additions:
        known = {row.partition(DELIMITER)[0].strip() for row in rows if DELIMITER in row}
        # The prefix now ends at a complete LF record. Append new names
        # without replacing a canonical file with a stale copy of its contents.
        with text_output(path, "a", preserve_existing_format=True) as cache:
            for identifier, name in additions.items():
                if identifier not in known:
                    cache.write(f"{identifier}{DELIMITER}{name}\n")


def _format_quest(identifier: str, names: dict[str, str]) -> str:
    """Render the original expansion order and tab separators for the review list."""
    line = f"q({identifier}),\t--"
    # The existing preview rule suppresses all three labels when PTR matches Retail.
    same_preview = "Retail" in names and names["Retail"] == names.get("PTR")
    for expansion, name in names.items():
        if name.strip() == "--" or (same_preview and expansion in ("PTR", "PTR2", "BETA")):
            continue
        prefix = "" if expansion == "Retail" else f"{expansion}:"
        line += f" {prefix}{name}\t"
    return line


def get_quest_names(flavor: str, missing_lines: list[str] | None = None) -> None:
    """Annotate a new ID list or an existing MissingQuests file using only active caches."""
    if flavor == "Forever":
        missing_path = Path(FOREVER_FOLDER, "00 - Missing DB", "MissingQuests.txt")
    else:
        missing_path = Path(STANDARD_FOLDER, "00 - Missing DB", FLAVOR_FOLDERS[flavor], "MissingQuests.txt")
    if missing_lines is None:
        missing_lines = read_records(missing_path)

    # A build header normally selects the expansions. Keep the historical
    # fallback for lists that start directly with a quest ID.
    expansions = {
        "Retail": "", "CLASSIC": "classic", "TBC": "tbc", "WOTLK": "wotlk",
        "CATA": "cata", "MOP": "mop-classic", "PTR": "ptr", "PTR2": "ptr-2", "BETA": "beta",
    }
    caches: dict[str, dict[str, list[str]]] = {}
    additions: dict[str, dict[str, str]] = {}
    for index, line in enumerate(missing_lines):
        token = line.strip()
        if not token or token.startswith("q("):
            # Separators and previously annotated rows are not build numbers.
            continue
        if not token.isdigit():
            expansions = get_available_expansions(token)
            continue
        names = {}
        for expansion, slug in expansions.items():
            if expansion not in caches:
                caches[expansion] = create_dict_from_raw(f"{expansion}.txt")
                additions[expansion] = {}
            cache = caches[expansion]
            if token not in cache:
                name = get_name(slug, token)
                if "\n" in name or "\r" in name:
                    raise ValueError(f"Multiline quest name for {expansion} ID {token}")
                # Empty results count as cached too, even for a repeated ID in this run.
                cache[token] = [name]
                additions[expansion][token] = name
            names[expansion] = cache[token][0]
        missing_lines[index] = _format_quest(token, names)

    for expansion, entries in additions.items():
        _update_cache(expansion, entries)
    write_report(missing_path, missing_lines)
