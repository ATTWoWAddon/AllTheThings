# Edit the shared ObjectDB

The base object records live in [ObjectDB](../.contrib/.db/shared/objects/ObjectDB/). Each Lua filename gives the first and last object IDs it can hold, inclusive. For example, Magister Duskwither's Journal has ID `181011`. Open [ObjectDB_181000_181999.lua](../.contrib/.db/shared/objects/ObjectDB/ObjectDB_181000_181999.lua) and search for `[181011]`.

## Change, add, or remove an object

- **Change a field.** Find the ID and edit the field in its existing entry. For a translation, edit the matching locale under `text`.
- **Add an object.** Open the file whose range contains the ID. Check that the ID is unused, then insert its `[ID] = { ... },` entry in ascending numeric order. Keep the surrounding Lua wrapper.
- **Remove an object.** Delete its complete entry, including the trailing comma. If the file becomes empty, keep its wrapper and manifest entry. To correct an ID, remove the old entry and insert the corrected one in the range that owns it.

Ordinary edits within an existing range only change its Lua file. Data additions, corrections, and removals follow the [project's evidence requirements](../AGENTS.md#sources-for-data-changes).

## When a range changes

The [manifest](../.contrib/.db/shared/objects/ObjectDB/manifest.json) lists partitions in ascending order of their numeric start. An entry such as `{ "start": "181000", "width": 1000 }` covers 181000 through 181999. Write `start` as an unpadded decimal string. For the filename, pad both bounds to at least five digits, as in `ObjectDB_00000_09999.lua`.

- **ID outside every listed range.** Round the ID down to a multiple of 10,000. Add that start with width 10,000 in manifest order, then create its Lua file using an existing shard's wrapper.
- **Adding a 701st object.** Replace the parent file and its manifest entry with all ten equal child ranges. Split a 10,000-ID range into ten 1,000-ID ranges, or a 1,000-ID range into ten 100-ID ranges. Move each complete entry to the child that contains its ID. Include all ten files and manifest entries, even for empty ranges.
- **After a deletion.** Keep existing subdivisions. Each listed 10,000-ID block must stay fully covered, with each ID belonging to exactly one range.

Review the manifest and affected files together when the layout changes.

## Parser and GameObjectCache

The Parser loads the listed shards where it previously loaded the single base file. Dynamic records and `ObjectDBConditionals.lua` keep their existing load order. Keep flavor-specific overrides in those layers. The GameObjectCache contributor script reads the same shards when it checks for existing objects and models, and writes its results to its usual Dynamic file by default.

Run the GameObjectCache script in PowerShell Core (`pwsh`) or x64 Windows PowerShell 5.1. Windows PowerShell loads the x64 reader from the bundled `Parser.exe`.

If a Retail configuration enables `DoConsolidateObjectDB`, the Parser reports that consolidation is disabled. Any fields collected by the harvester go to a `Dynamic/DynamicObjectDB_*.lua` file. Review those fields before applying them to the appropriate base shard.

## Try the optional Wowhead names

The Parser skips [ObjectDB TSV exports](../.contrib/.raw/ObjectDB/README.md) by default. To try them, copy the target's main config outside the repository, add `"UseObjectDBTsv": true` to that copy and pass its path as `config=`. Keep the build script's usual `baseconfig=` if present. Run from `.contrib/.tools` so the Parser can find `../.raw/ObjectDB`. For example, with a copy of `retail.config` in your temporary directory, run the following in Command Prompt.

```bat
Parser.exe auto config="%TEMP%\retail-tsv.config"
```

The final build settings select exactly one export. Classic Era and Season of Discovery share `Classic`. Live Retail, Burning Crusade, Wrath, Cataclysm, Mists and Forever each use their own file. PTR, PTR2, Beta, Talebound and ambiguous or unsupported targets stop an opted-in build before output. A missing or malformed file also stops the build. Set `UseObjectDBTsv` to `false` to override an inherited opt-in.

Keep the target's `db-relative`, `DataPhase`, `DataPatch` and `PreProcessorTags` together. An overlay that omits `DataPatch` inherits the base version. The Parser accepts both `[12,1,7,71319]` and `[120107]` for Midnight and checks the parsed major version for every target. Classic Era, Season of Discovery and Forever all use major version 1, with different phases and tags.

When TSV is enabled, include `ANYCLASSIC` alongside the primary tag for all seven Classic targets, including Forever. Omit it for Retail. This tag controls the phase limit and which Lua conditions run. Keep edition flags such as `CLASSICERA`, `CLASSIC_ANNIVERSARY`, `CAMELOT` and `MOP_BEFORE_SOO` on their own targets. Conflicting settings stop selection before the file opens, even with `IGNORE_ERRORS`.

Each nonempty TSV field supplies a literal name. The final Lua record overrides the locales it supplies, including explicit empty strings. A single Lua `text` string sets English. An empty `text = {}` supplies no names. A Lua API expression for English still handles all client languages. Identically spelled TSV names stay literal even when the parent locale uses a Lua expression, an escape such as `\t` or a quoted name with outer brackets.

Use the [short locale keys](../.contrib/.db/shared/constants/Parser%20Setup%20Data/SUPPORTED_LOCALES.lua) in Lua. For example, use `tw` for Traditional Chinese. If a referenced name would export an unsupported key, the Parser identifies the field, such as `ObjectDB[201].text.zhTW`. The `color` and `readable` fields inside `text` are metadata.

Use integer keys for ObjectDB, even for a single record. Use `ObjectDB[31]` for both reads and writes. A string key such as `["31"]` or `["031"]` and a fractional key such as `[33.5]` stop the build and identify the original key.

An empty batch is valid. Each assignment to `ObjectDB[id]` needs at least one named field, even when updating an existing record. Numeric metadata can accompany a named field. An empty record or an array alone stops the build. Looking up a new ID creates a record, so give it a named field before Lua finishes.

The TSV reader accepts positive 64-bit IDs. Lua 5.1 represents all integers through 2^53 exactly, including IDs above the signed 32-bit range. Beyond that point some IDs round to the same key. For example, `9007199254740993` rounds to `9007199254740992`. The Parser stops before export if a referenced ID would round. Unreferenced TSV rows can still be indexed.

Each locale needs a string. Call a helper such as `tw = WOWAPI_GetSpellName(123)` to produce an API expression. Writing `tw = WOWAPI_GetSpellName` passes the function itself and fails validation even when it is the only entry in `text`.

With a fixed color such as `color = "ff112233"` or a runtime color such as `color = "~_.DefaultColors.ATT"`, the addon evaluates Lua name expressions before applying the color. For example, `tw = WOWAPI_GetSpellName(123)` colors the spell name. The same API text in a TSV stays literal. A Lua translation such as `tw = '鐵砧 "A"'` can contain quotes and even the delimiters `[[` or `]]`.

Reading a missing `text` field returns `nil`. A guard such as `if not record.text then` can supply a fallback. An explicit `text = {}` skips that guard. When a record has no `text`, the first locale table assigned to it stays shared. A post-processing callback can still add a name through the original table.

Assigning a table to `ObjectDB[id]` fills missing fields and keeps existing values. If one write uses an English string and another uses a locale table, the proxy treats the string as `en` and keeps the first value for each locale, including an explicit blank. The proxy checks every incoming name first, including replacements it would otherwise ignore. If one name is invalid, none of the assignment is applied.

To intentionally override a locale, first make sure `text` is a table. For example, `ObjectDB[31] = { text = {} }` creates a missing map or moves an English string into `en` while keeping any existing translations. Then assign `ObjectDB[31].text.tw = "新名稱"`.

With TSV on or off, an invalid ID or malformed name stops the build before export. This applies to the usual `ObjectDB[id]` assignments and to `AllTheThings.ObjectDB` submitted directly by a Lua file or a post-processing callback. An interrupted ObjectDB merge or a failed export returns a nonzero exit code even with `IGNORE_ERRORS`.

The Parser processes ObjectDB before the other sections in the same batch. For `AllTheThings` submitted by a file or a post-processing callback, `IGNORE_ERRORS` allows the build to continue after a recoverable error in a section such as `Exports`. Valid ObjectDB overrides still apply. An exception during the final `GlobalDBs` merge always stops the build.

An object can rely on inherited labels to distinguish steps, numbered objects or colored names. Set `ignoretsv = true` on the Lua object, alongside `text`, to keep its Lua names and the usual client inheritance. For example, a missing `tw` can then inherit `cn`, and a missing `mx` can inherit `es`. This setting only controls the local TSV source. The separate `ignorewowhead` flag controls network retrieval.

The Parser also preserves existing labels when Lua adds a color code, a step such as `Step 3:` or a number such as `#2` to the complete TSV English name. It recognizes both `|c` and `|C` followed by eight hexadecimal digits, and both `|r` and `|R` to reset the color. Only the comparison skips these codes. The name remains case-sensitive and the output keeps the original markup.

The marker can touch the name, as in `Step 3:Gate` or `Seal#2`. Punctuation can separate the name from the label, as in `[Gate] #2` or `Step 3:Gate.`. A partial match such as `Gate` in `Gateway` still allows TSV translations. With `ignorewowhead = true`, added qualifiers such as `Firefin Snapper School: Sparse` also count. An unchanged English name still allows TSV translations.

If a file, a post-processing callback and `GlobalDBs` supply different fields for the same ID, the Parser uses the final English name and flags together. A later `ignoretsv = false` or removal of a label can restore TSV translations for locales that Lua left unset. Explicit Lua values, including empty strings, still win. For consolidated objects the Parser shares a name only when every member has the same assignment in that locale.

TSV names are invisible to Lua while it runs. They add no icons, models or `readable` fields. The addon still receives only referenced objects, and locale inheritance still happens at export. The Parser omits TSV-sourced names from both ObjectDB debug files and never marks them as harvested changes.

The two ObjectDB files in `.contrib/Debugging/` are for manual review. They keep active `ignoretsv` and `ignorewowhead` flags and store name, color and asset expressions as strings for the Parser. If filtering leaves no fields to write, the Parser skips the record. These files still omit redundant translations, so review individual changes before copying them back to Lua.
