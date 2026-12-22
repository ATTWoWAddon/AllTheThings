# Testing strategy for All The Things (draft)

Use the [suite index and commands](README.md) for day-to-day work. This draft
explains where to put a regression and proposes one change to how a suite
loads ATT code. The examples run with the existing tools.

## Choose what to test

| Question | Where to start | What a pass tells you |
| --- | --- | --- |
| Does ATT handle a particular API response or saved record? | [Standalone Lua 5.1 suites](README.md#find-a-suite) | The code in the checkout produces the expected result for the supplied inputs. |
| Can the addon load the files we ship? | [TOC checks](../../tests/toc-files.lua) and [locale loading](../../tests/localization-files.lua) | Referenced files exist and the locale files run with the simulated clients. Verify actual load conditions in WoW. |
| Does the Parser transform a record correctly? | [Parser checks](#parser-checks) | A focused fixture exercises the compiled C# code. A full parse also checks the database for the selected flavors. |
| Does the live client deliver an event, display a frame, or allow a protected action? | [In-game verification](#in-game-verification) | The behavior was observed for the recorded client and scenario. |

## Follow a login regression

In a Forever login test, the saved record for `Milo River` lists `Milo` as
the name and `River` as the realm. The second value returned by `UnitName`
is the surname in this case. Using it as the realm would repeat the mistake
on every login.

[player-names.lua](../../tests/player-names.lua) gives the two name APIs and the realm
API deliberately different answers. This set of inputs and the initial
saved record form the **fixture**.

| Input | Value in this case |
| --- | --- |
| Saved `name` and `realm` | `Milo` and `River` |
| `GetUnitName("player")` | `Milo River` |
| `UnitName("player")` | `Milo` and `River` |
| `GetRealmName()` | `Winter And Rivers` |

Run this example from the repository root in a POSIX shell. Loading the suite
in `"fixtures"` mode returns its initializer and skips the suite's case list.

```sh
lua5.1 - <<'LUA'
-- Reproduce a login with a stale record using the suite's Forever defaults.
local initialize = assert(loadfile("tests/player-names.lua"))("fixtures", ".")
local app = initialize({
    savedName = "Milo", savedRealm = "River",
    full = "Milo River", first = "Milo", second = "River",
    raw = "Winter And Rivers",
})

local saved = app.CurrentCharacter
assert(saved.name == "Milo River", "Login lost the surname")
assert(saved.realm == "Winter And Rivers", "Login used the surname as the realm")
-- The initializer seeds these spell and profession entries before login.
assert(saved.Spells[10] and saved.ActiveSkills[2259][1] == 50, "Lost progress")
print(saved.name .. " / " .. saved.realm)
LUA
```

The expected output is `Milo River / Winter And Rivers`. The initializer
also checks that ATT updated the original character table and retained the
profession table. Replacing the record and writing back only the name and
realm would fail the test.

### How the fixture reaches the addon

1. The initializer creates an `app` table and **stubs** for the client APIs.
   Each stub supplies a controlled response. The fixture counts calls so it
   can detect use of the wrong name API even if the text happens to match.
2. It runs the full [API wrappers](../../src/WoW%20API%20Wrappers.lua) and
   selected [character code](../../src/Classes/CharacterClass.lua), capturing
   the saved-variables handler as the code registers it.
3. The name and class block in [base.lua](../../src/base.lua) builds `app.Me`.
   The character storage block in [AllTheThings.lua](../../AllTheThings.lua)
   updates the record for the player's GUID and assigns `app.CurrentCharacter`.
4. The fixture calls the captured `OnSavedVariablesAvailable` handler directly.
   On Forever it can refresh the character's region and ruleset. The assertions
   then examine the saved record and API calls.

This case covers login. [character-names.lua](../../tests/character-names.lua) reuses the
initializer to check tooltip text.
[linked-character-identifiers.lua](../../tests/linked-character-identifiers.lua)
checks when [Account Management](../../src/UI/Windows/Account%20Management.lua)
rebuilds a stale `Identifier` before AutoSync. A correct display name alone
cannot establish that the next sync will address the right character.

## Decide how much code to load

- **Load a whole file** when its dependencies are small. For example,
  [callback-throttled.lua](../../tests/callback-throttled.lua) loads [Callback.lua](../../lib/Callback.lua)
  with a clock and a timer queue. Advancing the clock exercises real scheduling
  logic without making the test wait.
- **Extract a section** when startup would require unrelated game services.
  The login fixture selects text between comments in `base.lua`, compiles it
  with `loadstring`, and supplies the fixture environment with `setfenv`.
  A moved comment can break setup. Check which code was selected before
  changing any expected values.
- **Inspect a file as data** when its contents are the contract.
  [single-ids.lua](../../tests/single-ids.lua) compares the addon's field names with
  [the C# export mapping](../../.contrib/src/Parser/Export/Export%20%28Compressed%20Lua%29.cs).
  Running the Parser is a separate check of what it emits.

## Proposed change to the cache test

[database-root-check.lua](../../tests/database-root-check.lua) extracts `IsInDatabase`
from [Cache.lua](../../src/Cache.lua). The test relies on the declaration of
the next function to mark the end of the section. A formatting change there
can prevent every membership check from running.

This example loads the complete file in a separate environment and checks
what happens when the database root changes. Run it from the repository
root to see `Database membership reset`.

```sh
lua5.1 - <<'LUA'
-- A child of the old main list must stop counting after a database reload.
local main = { g = {} }
local app = {
    GetDatabaseRoot = function() return main end,
    -- Cache.lua registers memory roots and an OnInit handler as it loads.
    -- This case needs neither a memory report nor an OnInit dispatch.
    Memory = { AddRoot = function() end },
    AddEventHandler = function() end,
    -- Map setup reads MetaTable and C_Map at load time. Membership uses neither.
    MetaTable = {},
}
local env = setmetatable({ C_Map = {} }, { __index = _G })
local cache = assert(loadfile("src/Cache.lua"))
setfenv(cache, env)("AllTheThings", app)

local IsInDatabase = assert(app.IsInDatabase, "Missing database membership check")
local child = { parent = main }
assert(IsInDatabase(child) == true, "Missing child of the main list")
main = { g = {} }
assert(IsInDatabase(child) == false, "Stale membership after root change")
print("Database membership reset")
LUA
```

A local Lua 5.1 comparison kept all nine assertions in the existing suite,
including the cases for hidden lists, window copies, and parent cycles.
Only the setup changed. To repeat it from the repository root, replace the
extraction in a temporary copy of the suite with the Lua lines from
`local main` through `local IsInDatabase` above. Run each variant against a
fresh copy of `Cache.lua`.

| Change to the copy | Existing extraction | Whole file |
| --- | --- | --- |
| None | All nine checks pass | All nine checks pass |
| Skip clearing `InDatabase` when the root changes | Fails on stale membership | Fails on stale membership |
| Add a space before `=` in `app.SearchForField = function` | Fails to find the end of the helper | All nine checks pass |

The proposal is to change the setup of this one suite. It would catch the
same stale-cache bug while tolerating an unrelated formatting edit. The cost
is maintaining the memory, map, and event stubs as the module evolves.
The checked-in suite still uses extraction.

Consider a shared loader or a framework when several suites need the same
setup, cleanup, or failure reporting. The [reference guide](TESTING_REFERENCES.md)
compares those options.

## Parser checks

The [Parser project](../../.contrib/src/Parser/Parser.csproj) targets
`net481` (.NET Framework 4.8.1) on Windows x64. Its NLua and KeraLua
dependencies belong to the Parser. Run the addon's standalone suites with
Lua 5.1.

[Build Tools](../../.github/workflows/BuildTools.yml) builds the Parser from
source for the `SystemTextJson`, `MiniJson`, and `NewtonsoftJson` backends.
For each build it runs the `*.Tests.ps1` scripts directly under
[Parser/tests](../../.contrib/src/Parser/tests/) with `-ParserPath` pointing to
that build's `Parser.exe`. Each script copies the executable and dependencies
to a temporary directory, compiles a separate x64 test host, and checks its
exit status.

| Existing fixture | What to extend |
| --- | --- |
| [CostMerge](../../.contrib/src/Parser/tests/CostMerge.Tests.cs) · [launcher](../../.contrib/src/Parser/tests/CostMerge.Tests.ps1) | Add a merge case for an item or currency. Check the resulting costs and that the source objects keep their original values. |
| [LocalizationFallback](../../.contrib/src/Parser/tests/LocalizationFallback.Tests.cs) · [launcher](../../.contrib/src/Parser/tests/LocalizationFallback.Tests.ps1) | Check which translated values survive fallback, or exercise JSON and Lua output on a small input. |

When testing a C# change locally, pass the newly built executable to the
launcher and keep its dependencies alongside it. A previously built binary
can pass while the edited source is broken.

For database changes, [Release](../../.github/workflows/Release.yml) runs the
checked-in Parser. On branch pushes and pull requests it always checks
Forever when triggered. It also checks the other seven flavors if the path
filter finds changes under `.contrib/.db/` outside `forever/` or to the
workflow itself. A manual run checks all eight flavors and leaves publishing
off by default.

## In-game verification

For [quest items](../../tests/quest-items.lua), frame stubs can record which item the
button selects and whether the addon tries to change the button in combat.
Only a client check can show that clicking the rendered row actually uses
the item. Similarly, [message tests](../../tests/character-whispers.lua) record outgoing
calls, while live delivery requires a sender and receiver.

Record the client flavor, build, locale, ATT version, steps, and observed
result. When turning an observation into a fixture, keep the API responses
or event order that distinguish the failing case. Include the evidence
required by the [contribution guidelines](../../AGENTS.md) for ATT data changes.
