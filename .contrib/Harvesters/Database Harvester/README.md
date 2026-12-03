# Database Harvester

Made by Braghe and Molkree

The harvester records which IDs appear in each WoW build and compares them with
ATT's parser output to find missing entries. Run the Python examples from this
directory. Use Python 3.10 or later with `requests`, `packaging`, and
`beautifulsoup4` installed. Start an interactive session with
`python -i Harvester.py` to make the functions below available.

## Import a new build

1.  Choose a build available from Wago's DB2 tables that is **absent from
    `Builds.txt`**. Enter its full four-part version when prompted. The function
    updates `Builds.txt` and the corresponding files in `Raw` or `Raw - Forever`.

    ```python
    add_latest_data(input("New WoW build: ").strip())
    ```

2.  Review new entries in `SkillLines.txt` under the raw directory. Use the
    matching `Exclusion` or `Exclusion - Forever` directory to classify them.
    Add non-profession lines such as Language: Furbolg to `SkillLines.txt` in
    that exclusion directory. For a line that belongs only under **Other**,
    add its ID to both `SkillLines.txt` (skip its named profession) and
    `SkillLineOther.txt` (include it under Other).
3.  Sort recipes by profession. Use `"Forever"` for Forever builds and
    `"Retail"` for the shared `Raw` directory. For a new profession, leave its
    ID out of the exclusion lists and create `Professions/<name>.txt` in both
    the raw and exclusion directories. The sorter writes to the raw file and
    the missing-data report reads the exclusion file, which can start empty.

    ```python
    sort_raw_file_recipes("Retail")
    ```

4.  When this import finds new items, it writes `FastItem.txt`. Review those
    entries and add them to the appropriate patch in the unsorted item data.
    [Standard unsorted items](../../.db/standard/17%20-%20NYI/Unsorted.lua) · [Forever unsorted items](../../.db/forever/.nyi/unsorted.lua)

## Generate missing-data reports

1.  Temporarily rename the tracked `questDB.json` to `questDB.json.bak` in the
    same directory. The Retail parser recursively imports `*.json` there.
    This excludes the supplemental quest list while collecting IDs from ATT.
    [Quest list](../../.db/standard/00%20-%20Item%20DB/questDB.json) · [Retail parser configuration](../../.db/standard/.config/retail/retail.config)
2.  From `.contrib/.db`, run the Retail debug batch file, or its PTR variant to
    include PTR data. Restore the original `questDB.json` filename as soon as the
    parser finishes, including if it exits with an error. A successful debug
    run writes files such as `questID_DebugDB.json` to `.contrib/Debugging`.
    [Retail debug](../../.db/debug%20-%20retail.bat) · [PTR debug](../../.db/debug%20-%20retail%20-%20ptr.bat)
3.  Back in the harvester's Python session, choose `Classic`, `SoM`, `SoD`,
    `Forever`, `TBC`, `WotLK`, `Cata`, `MoP`, or `Retail`. Generate and format
    the report for each collectible type. Filtering on `real_collectible`
    skips helper tables such as `Creatures`, which cause the unfiltered
    `create_missing_files()` loop to raise `NotImplementedError`.

    ```python
    flavor = "Retail"
    for thing in Thing.__subclasses__():
        if thing.real_collectible:
            create_missing_file(thing, flavor)
            post_process(thing, flavor)
    ```

4.  Review the reports under the appropriate flavor directory in
    `standard/00 - Missing DB`, or directly in `forever/00 - Missing DB`
    for Forever. Recipe reports are grouped under `Professions`.
    [Standard reports](../../.db/standard/00%20-%20Missing%20DB) · [Forever reports](../../.db/forever/00%20-%20Missing%20DB)
