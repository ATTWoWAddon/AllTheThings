"""Preserve private achievement criterion IDs when both exports prove the same identities."""

import re


# These are the five Wago types for which Parser.ImportCriteriaData assigns a
# negative, process-local ID. Other record keys (including negatives) are unrelated.
PRIVATE_TYPES = {5, 40, 47, 75, 113}
RECORD = re.compile(rb"^\t\[(-?\d+)\]( = \{\r?\n.*?^\t\},\r?\n)", re.M | re.S)
LOCALE_ROW = re.compile(rb"^\t\[(-?\d+)\]( = [^\r\n]*,\r?\n)", re.M)
REFERENCES = re.compile(rb"^\t\tcriteria = ([^\r\n]*)", re.M)
LOCALE_END = b"do achievementCriterias[key].name = value; end"
LOCALE = re.compile(rb"^for key,value in pairs\(\{\r?\n((?:\t\[-?\d+\] = [^\r\n]*,\r?\n)*)"
                    rb"\}\)\r?\n" + re.escape(LOCALE_END), re.M)


def table(data, name, field):
    start = b"local " + name + b" = {"
    end = b"} L." + field + b" = " + name
    match = re.search(b"^" + re.escape(start) + rb"\r?\n(.*?)^" + re.escape(end) + rb"\r?$",
                        data, re.M | re.S)
    if not match or data.count(start) != 1 or data.count(end) != 1:
        raise ValueError(f"Unrecognized {name.decode()} table")
    return match


def rows(content, pattern):
    result = {}
    offset = 0
    for match in pattern.finditer(content):
        key = int(match[1])
        if match.start() != offset or key in result:
            raise ValueError("Unexpected or duplicate table row")
        result[key] = match[2]
        offset = match.end()
    if offset != len(content):
        raise ValueError("Unrecognized table row")
    return result


def criteria_refs(row):
    fields = REFERENCES.findall(row)
    if not fields:
        return ()
    if len(fields) != 1 or not re.fullmatch(rb"\{(?:-?\d+(?:,-?\d+)*)?\},", fields[0]):
        raise ValueError("Unrecognized criteria reference list")
    return tuple(int(n) for n in re.findall(rb"-?\d+", fields[0]))


def private_keys(achievements, criteria):
    by_identity = {}
    negative = {key for key in criteria if key < 0}
    seen = set()
    for ach_id, row in achievements.items():
        for key in criteria_refs(row):
            if key >= 0:
                continue
            if key not in negative or key in seen:
                raise ValueError(f"Missing or multiply owned private criterion {key} for achievement {ach_id}")
            fields = criteria[key]
            types = re.findall(rb"^\t\ttype = (\d+),\r?$", fields, re.M)
            assets = re.findall(rb"^\t\tasset = (\d+),\r?$", fields, re.M)
            if len(types) != 1 or int(types[0]) not in PRIVATE_TYPES or len(assets) > 1:
                raise ValueError(f"Unknown type or asset for private criterion {key}")
            identity = (ach_id, int(types[0]), int(assets[0]) if assets else 0)
            if identity in by_identity:
                raise ValueError(f"Ambiguous private criteria for achievement/type/asset {identity}")
            seen.add(key)
            by_identity[identity] = key
    if seen != negative or any(n < 0 for row in criteria.values() for n in criteria_refs(row)):
        raise ValueError("Unsupported nested or unowned private criterion")
    return by_identity


def rename_rows(values, mapping):
    # The exporter emits these keys in numeric order. Keep each generated
    # value with its own key, including its original formatting and text.
    if list(values) != sorted(values):
        raise ValueError("Unexpected criterion table order")
    renamed = {}
    for key, value in values.items():
        if key < 0:
            if key not in mapping:
                raise ValueError(f"Unknown private criterion {key}")
            key = mapping[key]
        renamed[key] = value
    return b"".join(b"\t[" + str(key).encode() + b"]" + value for key, value in sorted(renamed.items()))


def substitute(data, edits):
    for match, replacement in sorted(edits, key=lambda edit: edit[0].start(), reverse=True):
        data = data[:match.start(1)] + replacement + data[match.end(1):]
    return data


def checked(generated, tracked):
    if generated.replace(b"\r\n", b"\n") != tracked.replace(b"\r\n", b"\n"):
        raise ValueError("The corresponding tracked data differs after renumbering")
    return generated


def normalize(generated, tracked):
    files = [folder / "NameDB.lua" for folder in (generated, tracked)]
    if not files[0].is_file():
        return {}
    source = files[0].read_bytes()
    if b"local achievementCriterias = {" not in source:
        return {}
    original = files[1].read_bytes() if files[1].is_file() else b""
    achievements, definitions, identities = [], [], []
    for data in (source, original):
        ach = table(data, b"achievements", b"ACHIEVEMENT_DATA")
        defs = table(data, b"achievementCriterias", b"ACHIEVEMENT_CRITERIA_DATA")
        identities.append(private_keys(rows(ach[1], RECORD), rows(defs[1], RECORD)))
        achievements.append(ach)
        definitions.append(defs)
    current, previous = identities
    if current.keys() != previous.keys():
        raise ValueError("The set of achievement/type/asset identities changed")
    mapping = {key: previous[identity] for identity, key in current.items()}
    if all(old == new for old, new in mapping.items()):
        return {}

    def rename_ref(field):
        return re.sub(rb"-\d+", lambda n: str(mapping[int(n[0])]).encode(), field[0])

    ach = checked(REFERENCES.sub(rename_ref, achievements[0][1]), achievements[1][1])
    defs = checked(rename_rows(rows(definitions[0][1], RECORD), mapping), definitions[1][1])
    changes = {files[0]: substitute(source, [(achievements[0], ach), (definitions[0], defs)])}

    languages = {p.name for p in (generated / "Locales").glob("*.lua")}
    if languages != {p.name for p in (tracked / "Locales").glob("*.lua")}:
        raise ValueError("The locale file set changed")
    for language in languages:
        path = generated / "Locales" / language
        content = path.read_bytes()
        baseline = (tracked / "Locales" / language).read_bytes()
        found = LOCALE.search(content)
        old = LOCALE.search(baseline)
        if not found and not old and LOCALE_END not in content and LOCALE_END not in baseline:
            continue
        if not found or not old or content.count(LOCALE_END) != 1 or baseline.count(LOCALE_END) != 1:
            raise ValueError(f"Unrecognized criterion translations in {language}")
        translated = checked(rename_rows(rows(found[1], LOCALE_ROW), mapping), old[1])
        changes[path] = substitute(content, [(found, translated)])
    return changes


def stabilize_criteria(generated, tracked):
    """Normalize one flavor, leaving its native output intact on substantive drift."""
    try:
        changes = normalize(generated, tracked)
    except ValueError as error:
        print(f"{generated.name}: keeping native achievement criterion IDs. {error}", flush=True)
        return
    for path, data in changes.items():
        path.write_bytes(data)
