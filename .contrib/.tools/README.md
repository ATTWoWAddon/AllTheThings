# Contributor Tools

## Normalize Lua localization tables

[`Lua/normalize.js`](Lua/normalize.js) normalizes localization tables in a Lua data file. It is intended for contributors who edit `text`, `description`, or `lore` tables in the parser data.

The tool orders contiguous locale fields as `en`, `de`, `es`, `mx`, `fr`, `it`, `ko`, `pt`, `ru`, `cn`, `tw`. It follows nested and consecutive ATT `-- #if` blocks, including `#elseif`, `#elif`, and `#else`. A condition that selects the value of a single field moves with that field.

For each branch with translations, missing locales receive commented TODOs. Existing commented entries count as slots. English-only branches stay compact. Fields shared by several branches stay in their original scope.

### Requirements

- [Node.js](https://nodejs.org/) must be installed and available as `node`.
- To use the included task, open the repository in Visual Studio Code.

### Run from Visual Studio Code

1. Open the Lua file that you want to normalize and make sure it is the active editor.
2. Open the Command Palette.
3. Select **Tasks: Run Task**.
4. Select **Normalize Lua Table**.
5. Wait for the terminal to report that the operation is complete.
6. Review the file's Git diff before keeping the result.

The task uses the active editor's file. Save or switch to the intended file before running it.

### Run from a terminal

From the repository root, run:

```sh
node .contrib/.tools/Lua/normalize.js "path/to/data-file.lua"
```

For example:

```sh
node .contrib/.tools/Lua/normalize.js ".contrib/.db/shared/objects/ObjectDB/ObjectDB_181000_181999.lua"
```

### Example

Input:

<!-- editorconfig-checker-disable -->
```lua
text = {
	en = "Example",
	fr = "Exemple",
}
```
<!-- editorconfig-checker-enable -->

Output:

<!-- editorconfig-checker-disable -->
```lua
text = {
	en = "Example",
	-- TODO: de = "",
	-- TODO: es = "",
	-- TODO: mx = "",
	fr = "Exemple",
	-- TODO: it = "",
	-- TODO: ko = "",
	-- TODO: pt = "",
	-- TODO: ru = "",
	-- TODO: cn = "",
	-- TODO: tw = "",
}
```
<!-- editorconfig-checker-enable -->

An English-only table remains compact:

<!-- editorconfig-checker-disable -->
```lua
text = {
	en = "English only",
}
```
<!-- editorconfig-checker-enable -->

### Safety and limitations

The tool edits the selected file in place and does not create a backup. Commit or stash unrelated work first, then review the complete diff after it runs.

The tool preserves comments and blank lines. It skips tables containing Lua long-bracket locale values (such as `[[...]]`) and reports unsupported table shapes. When two entries for a locale could appear together, the tool reports both line numbers, identifies active and commented entries, and leaves the table intact. It recognizes repeated tests, `NOT`, and complementary `BEFORE`/`AFTER` tests at the same threshold. It treats other conditions, including different thresholds, as potentially overlapping.

If a missing TODO would require a new conditional branch, the tool reports the locale for manual review. Check these messages alongside the diff.

Run the synthetic cases and the Dragonriding Cup and Blackrock Spire regressions from the repository root:

```sh
node --test .contrib/.tools/Lua/tests/normalize.test.cjs
```

To inspect the result:

```sh
git diff -- "path/to/data-file.lua"
git diff --check
```

If the result is not expected, restore it with your normal Git workflow before making additional edits.

## Maintain the canonical ObjectDB

Find the Lua file for an object ID, edit a record, or add a range using the [ObjectDB maintenance guide](../../docs/objectdb.md).
