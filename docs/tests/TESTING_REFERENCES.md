# Testing tools and addon examples

The [ATT Lua suites](README.md) run with plain Lua 5.1. Use this guide when a
specific test needs more than the existing fixtures provide. The
[strategy draft](TESTING_STRATEGY_DRAFT.md) shows how to try a different
way of loading ATT code without changing the test runner.

The addon links point to specific revisions reviewed on 2026-12-22.
This was a source review only. The examples show how those projects set up
tests. Compatibility with ATT would need a separate trial.

## How much of the addon should a test load?

### One module at a time

**DisenchantBuddy** creates an addon table with client flavor flags before
each case. Its [rare item tests][rare] pass that table to production files
with `loadfile` and check the returned materials. Compare the small fixture
with the [addon tests][disenchant] that also supply tooltip and event APIs.
The [workflow][disenchant-ci] runs Busted under Lua 5.1.

**Questie** shares a [bootstrap][questie-setup] with substitutes for game
APIs, frames, and events. The [player tests][questie-player] load
`QuestiePlayer.lua` before each case and obtain the module from
`QuestieLoader`. The [workflow][questie-ci] runs Busted under Lua 5.1.
This is useful when several suites need the same startup services.

### Several modules in order

**RCLootCouncil** uses the same [loader][rc-loader] for two different jobs.
The [table utility tests][rc-table] supply a short file list. The
[integration test][rc-integration] loads the TOC and simulates login before
asking the addon for an item-level difference. Its [Busted workflow][rc-ci]
uses Lua 5.1. Compare the setup costs before adding TOC and XML loading
to a suite that only calls one function.

**AddonProfiles** loads WoW stubs, LuaUnit, and Ace3 libraries before
requiring the production Core, AddonManager, and ProfileManager modules.
The [entry point][profiles-entry] loads the suites and returns the runner's
exit code. Its [Core cases][profiles-core] reset state around initialization
and migration. The [workflow][profiles-ci] calls [`make ci`][profiles-make],
which builds a [test image][profiles-image] using a `latest` tag. Check
the Lua version separately before relying on that setup for Lua 5.1.

## What would a Lua framework add?

Start with one existing case. Keep its production code, input, and expected
result fixed. Compare the setup, the message for a deliberate failure, and
the steps needed to run it on a fresh checkout.

| Need | Option to try | What to check in ATT |
| --- | --- | --- |
| A single regression with a clear expected value | Plain Lua 5.1 and `assert`, as in [sort-secret-values.lua](../../tests/sort-secret-values.lua) | Can the message identify the input and wrong value without a custom reporter? |
| Comparisons of nested saved records | [LuaUnit](https://github.com/bluebird75/luaunit) | Does a table comparison explain which field changed? Can fixtures reset state between cases? |
| Named scenarios, hooks, and call checks | [Busted](https://github.com/lunarmodules/busted) | Do the reporting and spies justify the runner and dependencies? Can each file still run independently? |
| Randomized inputs | [Lunatest](https://github.com/silentbicycle/lunatest) | Can a failing input be recorded and replayed as a small deterministic case? |
| Selecting individual xUnit-style cases | [lunitx](https://github.com/dcurrie/lunit/blob/master/README.lunitx) | How does its module environment interact with addon globals and `setfenv`? |
| Nested contexts and custom reports | [Telescope](https://github.com/norman/telescope) | Do its per-context hooks simplify setup enough to justify a different runner? |

The [Lunatest][lunatest-rock], [lunitx][lunitx-rock], and
[Telescope][telescope-rock] package specifications allow Lua 5.1. Pin and
test the chosen package and its dependencies before proposing a switch.
The [Lua workflow](../../.github/workflows/LuaRegressionTests.yml), introduced
in [#2673](https://github.com/ATTWoWAddon/AllTheThings/pull/2673), treats
every `.lua` file under `tests/` as a standalone suite. If a framework
requires a different discovery command, try that command locally and in CI.

For a narrower need, [luassert](https://github.com/lunarmodules/luassert)
offers assertions, spies, and stubs. [LuaCov](https://github.com/lunarmodules/luacov)
reports which code ran. [Luacheck](https://github.com/lunarmodules/luacheck)
can flag suspicious code without executing it. A behavior check still needs
an expected result.

## When does the game environment matter?

[WoWUnit](https://github.com/Jaliborc/WoWUnit) runs inside WoW at startup
or on selected events. It can replace a value for the duration of a test.

- **Scrap** declares WoWUnit as an [optional dependency][scrap-toc] and
  [loads its tests][scrap-xml] after the main code. The [item cases][scrap-tests]
  replace settings and a junk list before calling `Scrap:IsJunk`.
- **PetTracker** includes [test XML][pet-tests] from its [main XML][pet-xml].
  Its [search cases][pet-search] use species and rival objects. The quality
  case replaces the query for the best owned pet.

[Wowless](https://github.com/wowless/wowless) runs Lua and FrameXML in a
headless environment. The project describes it as pre-alpha. Reproduce an
unexpected result in the client before attributing it to the addon.

- **ArcUI** in `Jinxit/arcui-fork` uses a [workflow][arc-ci] that mounts the
  addon in a Wowless container. A separate matcher compares captured errors
  with a baseline. That catches changes to the set of load errors. An
  assertion about a particular frame or saved value needs a separate case.

## Would a C# framework help the Parser?

Start with the [existing x64 test hosts](TESTING_STRATEGY_DRAFT.md#parser-checks).
They already run against a fresh [Parser build](../../.github/workflows/BuildTools.yml).
To compare runners, port one cost-merge or locale case to a small test project
targeting the [Parser's `net481` framework](../../.contrib/src/Parser/Parser.csproj).

| Candidate | Specific trial | Runner considerations |
| --- | --- | --- |
| [NUnit](https://www.nuget.org/packages/NUnit/) | Use [`TestCase`](https://docs.nunit.org/articles/nunit/writing-tests/attributes/testcase.html) to check both cost orders. | Verify discovery with the selected framework and [test adapter](https://docs.nunit.org/articles/vs-test-adapter/Index.html) versions. |
| [xUnit.net v3](https://xunit.net/docs/getting-started/v3/getting-started) | Compare a new test-class instance per case with a [shared fixture](https://xunit.net/docs/shared-context) for expensive setup. | The [test project builds an executable](https://xunit.net/docs/getting-started/v3/migration). Verify the chosen runner and process architecture. |
| [MSTest](https://learn.microsoft.com/en-us/dotnet/core/testing/unit-testing-mstest-intro) | Express locale combinations with `DataRow` or `DynamicData`. | [MSTest.Sdk](https://learn.microsoft.com/en-us/dotnet/core/testing/unit-testing-mstest-sdk) defaults to Microsoft.Testing.Platform. Check how CI invokes it and collects failures. |

For each trial, use the same Windows x64 build and managed and native
dependencies. Check that the runner finds the intended cases, reports a
failed assertion, and leaves the next run with clean state. Compare the
result with the current PowerShell launcher before adding packages.

[arc-ci]: https://github.com/Jinxit/arcui-fork/blob/88afb1dc4cf23f49ad80fb35db3c69d5bfa5dc66/.github/workflows/wowless.yml
[disenchant]: https://github.com/BreakBB/DisenchantBuddy/blob/95dd2a1723c18359130513610512027376723e48/DisenchantBuddy.test.lua
[disenchant-ci]: https://github.com/BreakBB/DisenchantBuddy/blob/95dd2a1723c18359130513610512027376723e48/.github/workflows/ci.yml
[lunatest-rock]: https://github.com/silentbicycle/lunatest/blob/master/rockspecs/lunatest-0.9.5-0.rockspec
[lunitx-rock]: https://github.com/dcurrie/lunit/blob/master/rockspecs/lunitx-0.8-2.rockspec
[pet-search]: https://github.com/Jaliborc/PetTracker/blob/9a4cfef00c6a6275ff114c09d384e53e34cbe1e8/addons/main/tests/search.lua
[pet-tests]: https://github.com/Jaliborc/PetTracker/blob/9a4cfef00c6a6275ff114c09d384e53e34cbe1e8/addons/main/tests/tests.xml
[pet-xml]: https://github.com/Jaliborc/PetTracker/blob/9a4cfef00c6a6275ff114c09d384e53e34cbe1e8/addons/main/main.xml
[profiles-ci]: https://github.com/jmervine/AddonProfiles/blob/fc3ac5829243e84a815098a0aaf70b1f998dcfb7/.github/workflows/main.yml
[profiles-core]: https://github.com/jmervine/AddonProfiles/blob/fc3ac5829243e84a815098a0aaf70b1f998dcfb7/test/core_test.lua
[profiles-entry]: https://github.com/jmervine/AddonProfiles/blob/fc3ac5829243e84a815098a0aaf70b1f998dcfb7/test/test.lua
[profiles-image]: https://github.com/jmervine/AddonProfiles/blob/fc3ac5829243e84a815098a0aaf70b1f998dcfb7/Dockerfile.test
[profiles-make]: https://github.com/jmervine/AddonProfiles/blob/fc3ac5829243e84a815098a0aaf70b1f998dcfb7/Makefile
[questie-ci]: https://github.com/Questie/Questie/blob/ef1241ccf348fcab3e98fb41ccb91143b6edd141/.github/workflows/ci.yml
[questie-player]: https://github.com/Questie/Questie/blob/ef1241ccf348fcab3e98fb41ccb91143b6edd141/Modules/QuestiePlayer.test.lua
[questie-setup]: https://github.com/Questie/Questie/blob/ef1241ccf348fcab3e98fb41ccb91143b6edd141/setupTests.lua
[rare]: https://github.com/BreakBB/DisenchantBuddy/blob/95dd2a1723c18359130513610512027376723e48/DisenchantResults/Rare.test.lua
[rc-ci]: https://github.com/evil-morfar/RCLootCouncil2/blob/ba8a53ae96903cc5fda083f5d3f497cde3e8f55c/.github/workflows/busted.yml
[rc-integration]: https://github.com/evil-morfar/RCLootCouncil2/blob/ba8a53ae96903cc5fda083f5d3f497cde3e8f55c/.specs/Integration/Core/GetIlvlDifference.spec.lua
[rc-loader]: https://github.com/evil-morfar/RCLootCouncil2/blob/ba8a53ae96903cc5fda083f5d3f497cde3e8f55c/.specs/AddonLoader.lua
[rc-table]: https://github.com/evil-morfar/RCLootCouncil2/blob/ba8a53ae96903cc5fda083f5d3f497cde3e8f55c/.specs/Classes/Utils/TempTable.spec.lua
[scrap-tests]: https://github.com/Jaliborc/Scrap/blob/c768db5539b2cd52c01c89af46b4562bbd169a31/addons/main/tests.lua
[scrap-toc]: https://github.com/Jaliborc/Scrap/blob/c768db5539b2cd52c01c89af46b4562bbd169a31/Scrap.toc
[scrap-xml]: https://github.com/Jaliborc/Scrap/blob/c768db5539b2cd52c01c89af46b4562bbd169a31/addons/main/main.xml
[telescope-rock]: https://github.com/norman/telescope/blob/master/rockspecs/telescope-0.6.0-1.rockspec
