Database Harvester
==================
Made by Braghe and Molkree

Run the manual functions at the end of Harvester.py from this directory.
The VS Code Database Harvester configuration uses the same working directory.
The calls are commented out by default. ReagentsDB.py has a separate main().

Text format
-----------
Harvester TXT files use UTF-8 without a BOM and LF, as specified by
.editorconfig and .gitattributes. End the last record with one LF. Keep empty
files at zero bytes. Readers accept a leading UTF-8 BOM, LF, CRLF, CR and a
missing final newline. A retry leaves an identical output untouched.

In both Raw and Exclusion trees, spaces and tabs can be part of a label. Keep
them, the @@@ separators and the order of the records. A bare ID and ID@@@
are different records. After the last structural separator, any further @@@
in a name belongs to that name. Display reports trim line-end padding and
retain their internal blank lines, tabs and alternate-name separators.

Inputs and outputs
------------------
* add_latest_data(build) reads Wago DB2 CSV using the fields in ThingTypes.py.
  CSV is an external input. Let the CSV reader handle quoted fields and CRLF.
  Raw has one record per physical line, so an embedded line break in a selected
  field stops the import for that table. Check the source before retrying.

* Builds.txt is the shared version registry. Register each new build in version
  order and preserve historical duplicate entries. check_build_difference()
  compares the registry with a manually supplied Wago dropdown-options.txt.
  It writes comparison_result.txt in input order and edits neither source.

* Raw/*.txt and Raw - Forever/*.txt cache build headers followed by IDs and
  any extra fields. Only 1.60 builds use the Forever tree. A retry can fill
  a gap even if the registry already contains the build. A backfill can move
  an exact row to its earlier build. Keep other sections in place, including
  mixed-flavor Currencies sections that are out of version order.

* Exclusion and Exclusion - Forever are maintained by hand. Report generation
  reads the first column to skip IDs. SkillLines.txt excludes non-professions.
  SkillLineOther.txt selects skill lines for Other. sort_raw_file_recipes()
  reads these lists, Raw SkillLines.txt and Recipes.txt, then writes per-skill
  spell IDs under the matching Raw tree's Professions directory. A split
  with no matching recipes leaves an empty file.

* A harvest with newly attributed items writes FastItem.txt for contributors
  to review for Unsorted. A retry with no new items leaves the last list alone.

* create_missing_files(flavor) compares Raw records with exclusions, Parser
  debug exports in ../../Debugging/*ID_DebugDB.json and applicable Lua tables
  under ../../.db. Run the Parser in debug mode first. The batch annotates the
  IDs in memory. The individual create_missing_file() and post_process()
  steps can also exchange an intermediate delimited file. For a quest coverage
  check, use a scratch Parser input tree without 00 - Item DB/questDB.json.
  The Retail configuration loads JSON recursively under .db/standard.

* QuestNames.py reads and updates Raw/QuestNames/<expansion>.txt for both
  trees when annotating MissingQuests.txt. These caches have ID@@@name rows
  without build headers. The Wowhead lookup is disabled. An empty result is
  cached as ID@@@. Untouched expansions need no conversion.

* The final Missing*.txt and Professions/*.txt checklists are for contributors.
  They go under ../../.db/standard/00 - Missing DB/<flavor folder> or directly
  under ../../.db/forever/00 - Missing DB. The old 00 - Forever snapshot in
  the standard tree is outside the current writer. A resolved checklist
  is removed. These TXT reports are never compiled as Lua.

* Only create_named_file() in Deprecated Functions.py produces Named/*.txt
  from Raw. The current driver does not consume Named. The legacy helpers use
  Builds/<type>.txt and explicitly preserve existing formats on updates.
  Appending a Raw section keeps the original bytes, including any BOM or mixed
  line endings, and adds a separator if the previous record was unfinished.

* ReagentsDB.py reads compiled db/<flavor> Lua, Wago CSV and item names.
  It writes Parser inputs under ../../.db as UTF-8 Lua with LF. Local CSV
  retains its CRLF record boundaries and field whitespace under the CSV -text
  rule. Direct WoW exports such as ../../.raw/ItemDB/*.lua keep CRLF to match
  SavedVariables. These generators do not rewrite either source format.

Offline verification
--------------------
Use Python 3.11 or newer from the repository root. Install the dependencies
once, then run the suite without downloading game data.

    python -m pip install -r .contrib/generator-tests/requirements.txt
    python -m unittest discover -s .contrib/generator-tests -p test_python_generators.py -v

The tests use fixed inputs, temporary directories and independent expected
bytes in the test source. Tracked caches and Missing checklists are working
data and do not serve as test expectations.
