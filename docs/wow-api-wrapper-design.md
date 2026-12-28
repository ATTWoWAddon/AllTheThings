# ATT WoW API wrapper audit and design

The December 27, 2026 scan covers [ATT master `e270543744`][master].
The [inventory](#export-inventory) lists **57 members on master**.
All references to [PR #2733][pr] describe the earlier review at
[`a95fa46557`][pr-head]. They are excluded from the current totals.
The counts include conditional bindings and optional members. The
[lifecycle audit](deprecated-wow-api-audit.md#lifecycle-by-client) dates
Blizzard deprecations and removals separately from ATT's migration. See the [12.2.0 PTR comparison](deprecated-wow-api-audit.md#retail-1220-ptr-changes)
for changes relative to Retail Live.

**The first follow-up is the [Forever PTR tooltip guard](#1-secret-strings-and-guid-fields).**
Master still tries to match secret names on interface `16002`.
The Titansteel Bar tooltip also compares a potentially secret cooldown
start time with zero. The proposed spell adapter needs in-game checks
for localized class and profession ranks.

## Earlier PR #2733 design

The [21 commits in that snapshot][pr-delta] added 20 members to the previous
inventory of 55 and changed `GetSpecialization` and `GetSpellCooldown`. The table preserves
those proposals for reference. The [current callers and stored outputs](deprecated-wow-api-audit.md#master-callers-and-generated-outputs)
are counted on master.

| Area | Proposed `app.WOWAPI` members | Behavior in the earlier snapshot |
| --- | --- | --- |
| Spells and time | `GetSpellInfo`, `IsPlayerSpell`, `SecondsToTime` | [Adapt spell records and player knowledge][pr-spell] and [format remaining time][pr-time]. |
| Housing | `GetHousingCatalogEntryInfo`, `CreateHousingCatalogSearcher`, `NormalizeHousingCatalogEntryInfo` | [Copy legacy entry fields into the modern shape][pr-housing] for [search results][pr-decor-search] and [catalog events][pr-decor-events]. |
| Buffs and combat log | `GetBuffDataByIndex`, `CombatLogGetCurrentEventInfo` | [Skip restricted buff IDs and limit combat-log access to Classic][pr-events]. |
| Profiles and options | `GetNumSpecializationsForClassID`, `RegisterOptionsCategory` | [Select an available class count][pr-spec] and [register the settings window][pr-category]. |
| Chat | `OpenChat`, `WrapDisplayTimePlayed` | [Prefer `ChatFrameUtil` and retain legacy entry points][pr-chat]. |
| Dropdowns | `CreateDropdown`, `SetDropdownText`, `SetupDropdownMenu`, `CreateDropdownInfo`, `AddDropdownButton`, `CloseDropdownMenus`, `EnableDropdown`, `DisableDropdown` | [Select the menu implementation at creation][pr-dropdown]. [Modern controls use `SetEnabled`][pr-menu-use]. |

On master, [Decor][master-decor] reads `entryID.entryType` from a housing
entry. Blizzard [conditionally restores][housing-gate] the [old fields][housing-compat].
Verify the PR with `loadDeprecationFallbacks` disabled and with older catalog
entries that lack the modern fields.

The [General page preset button][preset-button] still inherits
`UIDropDownMenuButtonScriptTemplate` on master. Its [deprecated base][preset-base]
and [template event binding][preset-template] can trigger [`ToggleDropDownMenu`][preset-handler]
before ATT opens a `MenuUtil` context menu on click. Use a plain button with
the existing textures and click handler. Check that a single click opens only
the preset menu. This is a template dependency outside the Lua wrapper inventory.

## Client coverage

| Client | Version / build | ATT interface | Spellbook skill-line and slot evidence |
| --- | --- | --- | --- |
| Retail | [12.1.7 / 71586][v-retail] | `120107` | [Modern][book-retail] |
| Classic Era family | [1.15.9 / 71313][v-era] | `11509` | [Blizzard UI uses legacy tabs][book-era] |
| TBC Anniversary | [2.5.6 / 71321][v-tbc] | `20506` | [Blizzard UI uses legacy tabs][book-tbc] |
| Mists Classic | [5.5.4 / 71317][v-mists] | `50504` | [Blizzard UI uses legacy tabs][book-mists] |
| Titan Reforged | [3.80.2 / 71312][v-titan] | `38002` | [Blizzard UI uses legacy tabs][book-titan] |
| Forever | [1.60.1 / 71619][v-forever] | `16001` | [Modern][book-forever] |
| Forever PTR | [1.60.2 / 71567][v-fptr] | `16002` | [Modern][forever-ptr-book] |
| Retail PTR | [12.2.0 / 71601][v-ptr2] | `120200` | [Modern][book-ptr2] |

**Retail PTR rotates between test channels as the release cycle advances.**
Check Retail Live and both test channels (`ptr` and `ptr2`). List only the
highest `major.minor.patch` strictly above Live. Use build numbers only to
break ties between qualifying channels. Omit the row when neither qualifies.

The [`ptr`][v-ptr] channel matches Retail Live's patch. [`ptr2`][v-ptr2]
supplies the single qualifying Retail PTR. Gethe now publishes the
[Forever PTR export][v-fptr] with its [generated API files][forever-ptr-doc-toc].
See the [Forever PTR comparison](deprecated-wow-api-audit.md#forever-1602-ptr)
for loader checks and the distinction between declared and observed names.

[ATT's client flags][client-flags] place Forever at interfaces `16001–19999`
and Retail at `110000` or later. `IsClassic` excludes both. [Master's TOC][dec10-att-toc]
lists `16001` and `16002`.
Both interface numbers use the same Forever flags and Camelot output.

All eight snapshots declare **knowledge and membership predicates**.
Retail and Forever, including both PTRs, declare the modern **skill-line
and slot** APIs. The four Classic tracks use legacy tabs in Blizzard's UI.
Choose the backend for each operation separately. [Era][known-era]
[Forever Live][known-forever] [Forever PTR][forever-ptr-book] [Retail][known-retail]

The [audit's source comparisons](deprecated-wow-api-audit.md#historical-version-checks)
date deprecation and removal independently within each lineage. **D** needs
an explicit deprecation or a compatibility definition. **R shim** needs a
deleted definition or a loader that stopped including it. **R native** needs
direct evidence that the client stopped exporting the name. Login state,
feature availability and restricted results still require client checks.

## Findings and proposed changes

### 1. Secret strings and GUID fields

**The optional tooltip guard misses Forever PTR.** The table shows whether
`C_Intl.CompareStrings` and `C_Intl.IsNormalized` accept secret arguments
from tainted code and whether ATT can attempt the comparison when the required helpers exist.

| Client | Secret arguments | Current ATT selection |
| --- | --- | --- |
| [Retail Live][intl-compare] and [Retail PTR][dec10-ptr2-intl] | `AllowedWhenUntainted` | Skips candidate construction from interface `120107` onward. |
| [Forever Live][intl-forever-compare] | `AllowedWhenTainted` | Allows matching on `16001` when the helpers exist. |
| [Forever PTR][forever-ptr-intl] | `AllowedWhenUntainted` | Still allows matching on `16002`. |

The [master guard][att-tooltip-compare] and [PR guard][pr-tooltip-compare]
check `app.GameBuildVersion < 120107`. The hovered name or a [candidate name][att-tooltip-names]
can be secret. If the comparison fails, the protected call skips the optional
block for that hover. A success resets the refusal counter. Five consecutive
failures disable matching until reload. [Master handling][dec10-secret-abort]
[PR handling][pr-tooltip-stop] [Object hover][att-tooltip-object]
[Retail normalization][intl-normalize] [Forever Live normalization][intl-forever-normalize]

**Proposed change.** Skip candidate construction on Forever starting at
`16002`. Scope the new condition to `app.IsForever` so that it preserves
the `16001` behavior, Classic clients and the existing Retail guard. Keep
ordinary public tooltips available. Test secret NPC names, secret object
names and a secret candidate paired with a public hover.

`app.SpawnGUIDsObfuscated` is a client flag outside the 57-member wrapper
inventory. It suppresses Alive, Spawned and Layer in tooltips and Information
settings on Forever and Retail interfaces 120107 or newer. It does not
imply a change to entity ID extraction or the availability of `UnitGUID`.

On both PTRs, `UnitFullName` uses the name-specific secrecy predicate.
On Forever PTR, `UnitNameUnmodified` makes the same change. Both functions
retain their return signatures. ATT reads the realm from `UnitFullName`
for non-player tokens only when regional names are disabled. Also exercise
the `GetUnitName` path with regional names enabled. [ATT flag][dec10-guid-flag]
[Tooltip][dec10-guid-tooltip] [Information settings][dec10-guid-setting]
[Retail PTR][dec10-ptr2-fullname] [Forever Live][forever-live-unit]
[Forever PTR][forever-ptr-unit] [Name selection][att-name-selection]
[ATT identity reader][dec10-name-call]

**Forever character identity.** [`GetPlayerRegion` and `GetPlayerRuleset`][region-ruleset]
are registered only on Forever. The first prefers the game account region
over the portal and preserves an unknown positive test region ID. The second
checks Hardcore first, then requires a Boolean PvP result before adding an
optional RP prefix. [Character updates][region-storage] keep saved values when
a lookup returns nil and retry the region on `BN_CONNECTED`. Keep
`app.HasRegionalUniqueNames` outside the wrapper count. This flag selects
the unit name reader. [Region and ruleset tests][region-tests]

The Retail 12.2.0 `GameTooltip:SetText` declaration adds `IsProtectedFunction`.
[Forever PTR][forever-ptr-tooltip] has no such flag on this method.
Both PTRs retain the `AllowedWhenTainted` secret-argument policy.
The Retail PTR widget permission query checks the object and calling context. Check
the shared ATT tooltip helper and Windows Dynamic Style hover in the client.
[PTR declaration][ptr-tooltip-text] [Live declaration][live-tooltip-text]
[Widget permissions][ptr-protected-widget-check] [Shared helper][att-tooltip-text]
[Windows hover][att-style-tooltip-text]

### 2. Spell knowledge and book membership

**Master.** The helper branches at interface `110200`.
Earlier Lua 5.1 probes reproduced two issues.
A simulated Forever client with the declared namespaces but without the global
`IsPlayerSpell` errors before consulting them. A legacy-only fixture loses a
player override because the caller passes `0` where the legacy API interprets
any truthy value as pet. Blizzard's shim maps old `IsPlayerSpell` to active
player knowledge, old `IsSpellKnown` to book membership without overrides, and
old `IsSpellKnownOrOverridesKnown` to membership with overrides. Temporary
knowledge and override-only membership can differ. [ATT helper][spell-helper]
[Blizzard compatibility shim][spell-shim] [Forever PTR loader][forever-ptr-spell-loader]
[Forever PTR shim][forever-ptr-spell-shim]

**Diplomacy.** The [faction module][player-diplomacy] also captures
`IsPlayerSpell` directly. Without it, Human turn-ins skip the 10% bonus.
Use the same active-knowledge check for spell `20599` when migrating this
caller. Preserve the race check and avoid granting a bonus on clients where
the character lacks the racial.

**PR #2733.** [`IsPlayerSpell`][pr-spell] selects active knowledge with the
player bank, then the legacy global, then a false result. The [helper][pr-helper]
uses the adapter below interface `110200`. It still passes numeric bank values
to the other two [aliases][pr-aliases], so a legacy-only backend can still
interpret player bank `0` as a truthy pet flag.

**Remaining work.** Use an explicit player or pet bank at the ATT
boundary and convert it to legacy `isPet` only in the legacy adapter. Keep active
knowledge and book membership as distinguishable operations, with override
inclusion explicit for membership. Audit the single-argument consumers in the
cache, Classic mounts and tradeskills before changing either public alias. Keep
the collection helper's union of player/pet knowledge, player/pet membership
including overrides and linked quest completion. Preserve its **true-or-nil**
result because the spell refresh treats every non-nil result as collected.
Evaluate `IsSpellKnownOrInSpellBook` against that union before relying on it.
[Collection consumer][spell-state] [Blizzard combined predicate][known-combined]

### 3. Spellbook slots, rank lookup and pending rank text

**Conditional mismatch reproduced.** `GetSpellTabInfo` forwards one modern
record, while ATT reads tuple positions 3–4 and adds them as offset and count.
The four Classic snapshots use legacy tabs in Blizzard UI, so the fixture does
not establish a current Classic crash. Keep the existing tuple positions usable
or migrate the spellbook consumer atomically to a small line/slot iterator.
Choose count, line, and slot methods as one backend. Adapt
`itemIndexOffset` and `numSpellBookItems`, respect the offset-plus-one
convention, and handle absent rows, flyouts and entries without a spell ID.
[ATT spellbook refresh][spell-tabs] [Blizzard skill-line record][book-record]

**Forever already has its own reader.** On master the
[Forever path][forever-reader] scans the player bank, skips off-spec entries,
and derives the highest known rank from `SpellRankByID` or digits in
`subName`. It bypasses the Classic tuple reader. Check the count method
alongside the other two methods before iterating.

**`GetSpellInfo` is new in the PR.** Master has no binding. The PR's
[adapter][pr-spell] supports three forms.

| Input | PR behavior | What still needs verification |
| --- | --- | --- |
| Spell ID or name | Convert the modern record to a tuple with name first and spell ID seventh. | A name can resolve to an override. Verify the ID when rank matters. |
| Slot and `"spell"` or `"pet"` | Prefer the native two-argument call. Otherwise read the selected bank and resolve the slot's spell ID. | Test [Classic spellbook slots][pr-slots], invalid slots and flyouts. |
| Localized name and rank | Pass both arguments to the native global when available. Otherwise form `name(subtext)` for a nonempty rank. | Test class spells and professions with duplicate names, localized subtext and an empty rank. |

Gethe [documents a single `SpellIdentifier`][spell-identifier] for the modern
API. Client tests still need to verify the PR's constructed `name(subtext)`
identifier and the legacy global's two-argument rank lookup. The [PR fixtures][pr-rank-tests]
cover IDs and spellbook slots. Add a localized name/rank fixture and check
the resolved ID against the database rank and subtext before accepting an
ambiguous match. Preserve the [craft aliases and corrections][pr-craft].
See the [rank history](deprecated-wow-api-audit.md#getspellinfo-and-rank-era-compatibility)
for the historical `C_SpellBook.GetSpellInfo` record API.

**Async gap reproduced in Lua 5.1.** Gethe's Forever contract allows empty subtext before
spell data has loaded. ATT's header only retries nil and can cache a bare name.
Use cache/completion state when rank text is required. A cached unranked spell
may use the bare name. Stop retrying for an unknown spell or an unsupported API. `C_Spell.GetSpellSkillLineAbilityRank` is a candidate for the
numeric rank of a recipe or other ranked skill-line ability. Verify its scope
before adopting it for `GetSpellRank` and retain database/class spell ranks
and localized subtext for their separate callers. [ATT header][rank-header]
[Forever subtext][rank-subtext] [Ranked skill-line API][rank-skill]

**Retail PTR 12.2.0 declares a different loading contract.** All spell data is
available immediately. `IsSpellDataCached` tests whether a spell exists,
and `RequestLoadSpellData` delivers `SPELL_DATA_LOAD_RESULT` before
returning. `SPELL_TEXT_UPDATE` is registered for compatibility and no
longer fires. For this backend an empty subtext means no subtext. Keep the
delayed-result handling on both Forever builds. Their generated spell and
spellbook files match, including the cache and load-request contracts.
[Forever PTR spells][forever-ptr-spell] [Forever PTR spellbook][forever-ptr-book]

On Retail PTR, test an unknown spell separately from a known spell without a rank, and cover synchronous
notification ordering if a consumer requests loading. [Subtext][dec10-ptr2-subtext]
[Cache][dec10-ptr2-cache] [Request][dec10-ptr2-request]
[Load event][dec10-ptr2-spell-event] [Text event][dec10-ptr2-text-event]
[Selected SpellMixin][dec10-ptr2-mixin]

**Spell icons.** On Retail PTR, [`C_Spell.GetSpellTexture`][ptr-spell-icons]
marks all three returned IDs with the `Asset` capability. [`GetSpellIcon`][att-spell-icon]
binds the function directly. Keep the first-result contract and test restricted
icons in the client before assuming a consumer can inspect the ID.

### 4. Cooldown status and duration

**Master.** The [modern wrapper][master-cooldown] returns only the start time
or zero. The legacy path forwards its tuple. Of the [two generators][cooldown-use],
only the status check uses the wrapper. The remaining-time callback reads
start and duration directly.

**PR #2733.** The [modern adapter][pr-cooldown] returns start and duration,
preserves restricted values and returns zero for a missing record. The
[remaining-time template][pr-remaining] checks both values before arithmetic.
Its [Mooncloth fixture][pr-time-tests] skips the line for a restricted field
and treats a missing record as ready.

**Open risk on master.** The [status template][active-status] compares
the first return with zero without checking secrecy. [Titansteel Bar][steel-source]
uses spell `55208` through the [Standard callback][steel-callback] and its
[generated item reference][steel-item]. This call already goes through `_.WOWAPI`, so the Standard legacy-global count excludes it.
The generic `IsSpellOnCooldown` callback also compares the first return
with zero on [master][att-generic-cooldown] and [the PR][pr-generic-cooldown].
No current data reference selects that generic callback. Cooldown results
can be secret on [Retail Live][cooldown-live], [Retail PTR][cooldown-ptr],
[Forever Live][cooldown-forever] and [Forever PTR][forever-ptr-spell]. Whether this recipe returns a secret start time
in game remains unverified.

Check the start value before comparison and skip the status line if it is
restricted. The [cooldown record][cooldown-fields] marks `isActive` and
`isEnabled` as `NeverSecret`. Test on-hold cooldowns before switching to
`isActive`, since a disabled cooldown can have a nonzero start time.
Exercise the status callback separately from the remaining-time callback.
Regenerate and inspect affected outputs after changing either template.

### 5. Loot-source GUID resolution

**Return misuse confirmed from source and exercised with fixtures.** The
wrapper returns a nullable item hyperlink or echoes the input GUID. Contributor
and Debugger lowercase the GUID first and then split the resulting item link
using a creature GUID delimiter. A hyperlink cannot supply the sixth GUID
segment, and a native no-return reaches the splitter. [Contributor][loot-contributor]
[Debugger][loot-debugger] [Forever item-link declaration][guid-forever]

Keep the original GUID for the API call. Return link-or-nil on all clients and
reuse ATT's item-link parser for resolved links. Keep creature/object GUID
parsing in the source resolver. Define the unresolved-source output so loot is
retained without inventing a creature, object or item ID. Exercise both existing
consumers with the same resolver.

### 6. Merchant, transport and other follow-ups

- **Merchant.** When `C_MerchantFrame.GetItemInfo` returns nothing, Debugger dereferences
  `.price`; the legacy no-result tuple currently becomes an empty table.
  Both shapes were exercised in Lua 5.1. Use a merchant record or nil, guard
  details independently of link availability, and keep a real zero price and
  extended costs distinguishable from absent data. `GetMerchantNumItems` and
  `GetMerchantItemLink` have working global UI call evidence. The preferred
  namespaced candidates are unverified in the pinned exports. [Debugger merchant
  scan][merchant-use] [Retail merchant contract][merchant-retail]
- **Battle.net transport.** A missing sender is deliberately stored as `false`.
  Outgoing sync can fall back, but the incoming acknowledgement handler still
  calls it. The production transport fixture reproduced that error with the
  sender disabled. All eight snapshots declare the sender, so this is a conditional
  responder defect. Guard the incoming response path and preserve addon
  whispers, queued chunks and numeric Battle.net targets. [ACK handler][bnet-ack]
  [Battle.net declaration][bnet-era]
- **Professions.** The current texture calls request an arbitrary skill ID.
  Historical global `GetTradeSkillTexture()` describes the open window, so
  it cannot stand in for that lookup. Retail/Forever/PTR UI references the
  namespace function despite its absence from generated declarations. Preserve
  that candidate and fall back to the mapped profession spell icon or nil when
  unavailable. A fixture without either texture candidate throws during member
  lookup, before the caller's spell-icon alternative. Test recipe fallback
  using the one field ATT reads
  (`professionID`); a different reporting path needs parent/name information.
  [Historical texture][trade-old] [Forever texture call][trade-forever]
  [ATT profession class][trade-use] [ATT recipe consumer][recipe-use]
- **Currency and faction.** Currency readers index a modern record; the old
  global tuple is structurally incompatible if selected. All eight snapshots declare the
  namespace, so this is a fallback risk. Preserved legacy code shows tuple
  handling, while a historical shim aliases the modern table; commented code
  is not evidence that the global is still callable. Preserve an existing table
  and confirm which fields have tuple equivalents before adapting or retiring
  that fallback. Faction lore already
  selects the description in position 2. Keep zero reputation and false bonus
  flags, and preserve the ceiling as the threshold span. [Currency readers][currency-use]
  [Preserved tuple handling][currency-tuple] [Historical alias][currency-alias]
  [Reputation wrappers][faction-wrap]
- **Specialization.** [Master's Raid Assistant][spec-use] assumes the selected
  spec and its name are available. The [PR binding][pr-spec] drops the
  talent-group fallback and uses `false` for unavailable getters.
  [Raid Assistant][pr-raid] checks the getters and a positive index, and
  handles a missing name. Verify the no-selection state on each client.
- **Artifacts.** Keep the Legion feature gate at 7.0 with its `C_ArtifactUI`
  requirement. Both Forever builds advertise the relic predicate. Interfaces
  `16001` and `16002` keep the ATT module disabled. [Artifact module][artifact-use]
  [Forever relic declaration][artifact-forever]
- **Automatic profiles.** Master uses the [global spec getter][profile-spec-select]
  and [class count][profile-spec-list]. The PR routes [selection][pr-profile]
  and [profile choices][pr-choices] through `app.WOWAPI`, keeping the public
  `GetSpecializationInfoForClassID` lookup for the display label. Verify
  instance-rule precedence and both paths with Retail deprecation fallbacks
  disabled. [Retail shims][live-spec-count] [Global declaration][live-spec-info-for-class]
- **Opening chat from command help.** The [master button][att-open-chat-callback]
  and [PR button][pr-command] both guard the action and append a space to
  the command. The PR moves candidate selection into [`OpenChat`][pr-chat].
- **Party loot method.** Raid Assistant currently infers the setter's argument
  type from the presence of the namespaced getter. Select a matching getter/setter
  pair or explicitly translate the two at registration. Normalize legacy method
  strings and modern enum values in one place, retain both nullable master-looter indexes and party index 0 for the
  player, and verify the legacy player-name parameter and modern setter independently.
  A missing pair should leave the loot-method controls unavailable.
  [Raid Assistant setup][party-use] [Party getter][party-get] [Party setter][party-set]
- **Item ID and existence.** `GetItemID` exposes additional tuple returns on
  its legacy path. Keep the item ID in the first position. Find also uses it
  as an existence predicate. Blizzard's item object has a separate existence
  check. Verify invalid and uncached IDs in game before attributing false
  positives to the current caller. [Find scan][item-find] [Item existence][item-exists]

## Export inventory

This table describes [master][wrapper]. **Keep** preserves the current
contract. **Adapt** identifies a compatibility change or a contract cleanup.
**Check** calls out an unverified fallback, capability or data path.
The [lifecycle catalogue](deprecated-wow-api-audit.md#master-wrappers-and-pending-adapters)
lists the underlying candidates in priority order.

| ATT export | Current ATT-facing result or effect | Disposition |
| --- | --- | --- |
| `issecretvalue` | Native predicate or false when the client lacks secret values | Keep |
| [`GetPlayerRegion`][region-ruleset] | Forever account region, client fallback or nil | Keep unknown test IDs distinct from the portal region |
| [`GetPlayerRuleset`][region-ruleset] | Forever Hardcore, a PvP or PvE mode with optional RP prefix, or nil | Keep unknown PvP state distinct from PvE |
| `SendGameData` | Battle.net send or false member without transport | Adapt the incoming responder guard; keep numeric recipient IDs |
| `SendChatMessage` | Chat send; forwards arguments and native result | Keep |
| `SendAddonMessage` | Addon send; forwards arguments and native result | Keep explicit channel strings. Both PTRs declare `ChatType` with a `PARTY` default. |
| `GetCoinTextureString` | Formatted money text | Keep |
| `GetCurrencyInfo` | Modern info record or legacy tuple | Check fallback and fields consumed |
| `GetCurrencyLink` | Currency hyperlink or nil | Check legacy path on tracks without the documented namespace |
| `GetFactionName` | Name first; legacy forwards the whole tuple | Keep first-value contract |
| `GetFactionLore` | Description first; legacy starts at tuple position 2 | Keep first-value contract |
| `GetFactionBonusReputation` | Bonus flag first; legacy starts at position 15 | Keep false distinct from unavailable |
| `GetFactionCurrentReputation` | Standing; defaults to zero | Keep |
| `GetFactionReputationCeiling` | Span between reaction thresholds or nil | Keep |
| `GetFactionReaction` | Reaction first; legacy starts at position 3 | Keep first-value contract |
| `GetFriendshipReputation` | Friendship record or nil from empty fallback | Keep; audit direct class calls before migration |
| `GetItemCount` | Item count; native argument handling | Keep |
| `GetItemClassInfo` | Item class name | Keep |
| `GetItemSubClassInfo` | Subclass name; native trailing flags where provided | Keep |
| `GetItemIcon` | Item icon file ID or nil | Keep |
| `GetItemInfoInstant` | Item identity tuple without asynchronous name | Keep |
| `GetItemID` | ID first; legacy forwards the instant-info tuple | Adapt to one ID only after checking multi-return call sites |
| `GetItemInfo` | Native item metadata tuple; may be uncached | Keep return 11 for the auction vendor-price refresh [caller][auction-vendor-price] |
| `GetItemSpell` | Associated spell name and ID when present | Keep |
| `GetDetailedItemLevelInfo` | Item-level tuple; may be uncached | Keep |
| `GetItemSpecInfo` | Spec ID list or nil | Keep the consumer feature gate |
| `IsArtifactRelicItem` | Relic predicate registered at interface 70000 or above | Keep Legion gate; check candidate before optional binding |
| `GetItemLinkByGUID` | Nullable item link or the original GUID | Adapt to nullable link and update both consumers |
| `GetMerchantNumItems` | Merchant slot count | Keep evidenced global; check namespace |
| `GetMerchantItemLink` | Merchant hyperlink or nil | Keep evidenced global; check namespace |
| `GetLootMethod` | Loot method string or enum plus native master-looter results | Adapt with the matching setter |
| `SetLootMethod` | Set loot method; argument contract varies by candidate | Adapt with the matching getter |
| `ConvertToRaid` | Convert group; native side effects | Keep |
| `InviteUnit` | Invite the named character; native side effects | Keep |
| `LeaveParty` | Leave group; native restrictions | Keep |
| `IsQuestFlaggedCompletedOnAccount` | Native completion or ATT cache result when API is absent | Keep installed false authoritative |
| `GetQuestRewardCurrencies` | Currency reward list or nil; Quests substitutes an empty list | Keep |
| `GetTradeSkillTexture` | Texture by skill ID on the namespace path | Adapt fallback; check absence and current UI loading |
| `GetTradeSkillDisplayName` | Display name or nil | Keep safe lookup; adopt in direct callers with nil guards |
| `GetProfessionInfoByRecipeID` | Native record or a one-field `professionID` record | Keep the existing caller contract |
| `IsTradeSkillLinked` | Whether a profession view is linked | Check missing API without treating an unknown view as personal |
| `GetSpecialization` | Spec index or active talent-group index | Adapt as in the PR, which drops the talent-group fallback and guards callers |
| `GetSpecializationInfo` | Native spec tuple or false member | Keep tuple; guard the index and nullable name |
| `GetSpellLink` | Link first; legacy may also return spell ID | Keep ATT's ID and first-result usage |
| `GetSpellIcon` | Icon first, native branches differ on trailing data | Keep first-result usage and check [Retail PTR icon restrictions][ptr-spell-icons] |
| `GetSpellCooldown` | Modern start time alone or legacy tuple | Adapt the status comparison. The PR adds duration |
| `GetSpellName` | Name first; legacy forwards the `GetSpellInfo` tuple | Keep first-value contract |
| `GetSpellSubtext` | Localized text, empty string or nil | Adapt the rank consumer's pending-data handling |
| `GetSpellRank` | Legacy numeric rank or nil | Check the skill-line rank candidate; retain the database rank used by Classic |
| `IsSpellKnown` | Modern active knowledge or legacy book membership | Adapt bank and semantics explicitly |
| `IsSpellKnownOrOverridesKnown` | Modern membership with caller-controlled/default overrides or legacy override-aware membership | Adapt bank and explicit override behavior |
| `GetNumSpellTabs` | Skill-line or legacy tab count | Keep scalar; select it with line/slot backend |
| `GetSpellTabInfo` | Modern record or legacy positional tuple | Adapt to a stable line/slot contract |
| `GetPlayerAuraBySpellID` | Aura record or nil on namespace path; empty fallback if unavailable | Keep presence contract for the Lorewalking check |
| `GetAddOnMetadata` | Addon metadata value or nil | Keep |
| `InsertChatLink` | Chat insert function or false member | Keep guarded insertion |
| `GetMerchantItemInfo` | Modern record or no result; legacy tuple wrapped as a table | Adapt record-or-nil and guard Debugger |

## Chat argument metadata

Both PTRs declare `ChatType` for `C_ChatInfo.SendAddonMessage` and
`C_ChatInfo.SendChatMessage`, with `PARTY` and `SAY` defaults respectively.
Master makes eight explicit addon sends. The callers pass channel
strings and ignore the result. Keep those strings and preserve the result code
in the wrapper. Verify channel eligibility with `C_ChatInfo.IsSendableAddonMessageType`,
especially `YELL` for `/attyell`. [Retail PTR][dec10-ptr2-addon]
[Chat declaration][dec10-ptr2-chat] [Forever PTR][forever-ptr-chat]
[Social][dec10-social-call] [Yell][att-yell] [Account sync][att-sync-send]

Forever PTR appends `senderGUID` to `CHAT_MSG_ADDON` and
`CHAT_MSG_ADDON_LOGGED`. The [Social][att-social-receive] and
[account sync][att-sync-receive] handlers read earlier arguments, whose
positions are unchanged. [Event definitions][forever-ptr-chat]

## Legacy fallback removal criterion

The eight snapshots provide no verified case for removing a legacy fallback
across all supported clients. Use a removed shim as evidence of what the addon loader
used to supply. Record native removal only with direct evidence about the
client's export. Runtime selection still depends on the function and return
contract available on each supported flavor.

- Retail 11.0.0 has dated D evidence for the five spellbook-related shims and
  Retail 11.0.2 has dated R shim evidence. The Classic spellbook and toast
  routes still contain legacy calls. The Retail guide entries for
  `GetSpellLink`, `GetSpellSubtext` and `GetSpellRank` establish conversions.
  [Retail spell definitions][legacy-spell-d] [Retail shim deletion][legacy-spell-r]
- `InviteUnit` and `GetAddOnMetadata` have dated shim deletions on Retail, Era,
  Mists and Titan. The first TBC Anniversary and Forever loaders already lack
  those definitions. The audit records native availability there as unknown.
  [Per-client lifecycle](deprecated-wow-api-audit.md#communication-merchant-party-and-ui-functions)
- Era, Mists and Titan also have dated `GetCurrencyInfo` shim deletions. The
  old tuple call in the pinned TBC merchant file is inside a Lua comment.
  `GetCurrencyLink` has a separate history. The loaded Retail and Forever
  hyperlink helpers still contain a conditional legacy call.
  [Currency lifecycle](deprecated-wow-api-audit.md#currency-reputation-and-items)
  [TBC merchant comment][currency-tbc-comment] [Retail fallback][legacy-link-retail]
  [Forever fallback][legacy-link-forever]

The Era profession-toast `GetTradeSkillLineForRecipe` call is commented out.
Check the selected Lua and XML callers and the generated declarations before
choosing that backend. [Era recipe comment][recipe-era-comment]

## Implementation order and acceptance checks

1. **Restricted tooltip helpers.** Test the proposed Forever `16002` guard
   with secret NPC and object names and ordinary public tooltips. Confirm that
   `16001` keeps its current behavior and that `120107` and `120200` skip
   candidate construction. Exercise refusal handling and hidden GUID-derived
   settings. Check the realm component of `UnitFullName` on both PTRs.
2. **Spell predicates.** Use `AssignAPIWrapper` for candidate selection and
   small local adapters where contracts differ. Test modern-only Forever,
   Classic namespace predicates, legacy-only Boolean translation, override-only
   spells, temporary knowledge, pet spells, linked quests and false/nil
   collection state.
3. **Loot source and merchant.** Test nil item links, original item GUID
   casing, creature/object sources, item sources, unresolved loot, unloaded
   merchant rows, genuine zero price and extended costs. Verify Contributor and
   Debugger entry points on live clients.
4. **Cooldowns.** Test missing, zero, active and restricted results across
   maintained tooltip templates and generated output. Use an in-client Retail
   or PTR test for secret-value behavior. Check Titansteel Bar in Standard
   and Mooncloth in the Era and Forever outputs.
5. **Spellbook and ranked lookup.** Test each backend as a complete set,
   player/pet slots, localized class and profession ranks, duplicate spell
   names, invalid slots, and pending-to-loaded header updates. Validate
   Forever and a rank-era Classic client. On Retail PTR verify immediate data, empty
   subtext and synchronous notification without waiting for `SPELL_TEXT_UPDATE`.
   Exercise both native two-argument lookup and the modern single identifier.
6. **Targeted follow-ups.** Prove the candidate order, setup and missing-data
   contract for transport, profession, party, specialization and currency cases before
   changing their fallback choices. Retire a legacy path only after its own availability is established for every
   supported track and the required operation has an evidenced replacement.
   For the strict all-client absence criterion above, a replacement alone is
   insufficient.

Keep caller access through `app.WOWAPI.Member`. The wrapper owns candidate
selection. Required members keep the existing fail-fast lookup for missing
keys. Optional members use a declared false sentinel where callers check for
a callable API, or a callable nil result where callers already accept missing
data. Choose per contract and cover the guarded caller. Binding can reject
non-function candidates once the existing candidates are verified. Binding is
done at load time. Every candidate that depends on Blizzard load order needs
evidence for that order. Keep fixes independently reviewable, one API per commit
where possible, with corresponding callers and regression checks together.

## Verification

- Counted 57 distinct names from `AssignAPIWrapper`, direct assignments and
  `function lib.Member` definitions. The two new character helpers are conditional.
- Checked 51 namespaced master candidates and seven earlier proposals on eight
  Gethe exports. The [native matrix](deprecated-wow-api-audit.md#current-native-api-declarations)
  separates both totals. All 49 Forever PTR deprecation files matched Live.
- All 45 master suites passed under Lua 5.1. Four Diplomacy simulations covered
  Humans with the spell, without it and without the API, plus a non-Human.
  Fourteen tooltip simulations covered NPCs and objects. Six refused hovers
  on `16002` produced five attempts and no rows. Permitted inputs added six rows.
- The [eight Parser outputs](deprecated-wow-api-audit.md#stored-generated-calls)
  reproduced the stored legacy counts and callback issues. Actual secret
  values, localized ranks and channel eligibility still need in-game checks.

[master]: https://github.com/ATTWoWAddon/AllTheThings/commit/e2705437443345b5c7d9c8a69adbb7bc4c3607ba
[pr]: https://github.com/ATTWoWAddon/AllTheThings/pull/2733
[wrapper]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/WoW%20API%20Wrappers.lua
[spell-helper]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Classes/Spell.lua#L49-L74
[spell-state]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Classes/Spell.lua#L231-L237
[spell-tabs]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Classes/Spell.lua#L254-L282
[rank-header]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Classes/Header.lua#L65
[cooldown-use]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/.contrib/.db/shared/lib/Functions/Function%20Templates.lua#L75-L113
[loot-contributor]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Modules/Contributor.lua#L4284
[loot-debugger]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/UI/Windows/Debugger.lua#L1015
[merchant-use]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/UI/Windows/Debugger.lua#L820-L826
[trade-use]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Classes/Profession.lua#L19
[recipe-use]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Settings/Pages/Interface%20-%20Information.lua#L623
[currency-use]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Classes/Currency.lua#L77
[faction-wrap]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/WoW%20API%20Wrappers.lua#L131
[spec-use]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/UI/Windows/Raid%20Assistant.lua#L639-L652
[artifact-use]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Expansions/Legion.lua#L4
[party-use]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/UI/Windows/Raid%20Assistant.lua#L74
[item-find]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/UI/Windows/Find.lua#L214
[bnet-ack]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/UI/Windows/Account%20Management.lua#L695
[known-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L65-L116
[known-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L720-L769
[known-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L720-L769
[known-combined]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L755
[book-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L486
[book-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L486
[book-record]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L1028
[spell-shim]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L4-L26
[rank-subtext]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L578-L594
[cooldown-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L309-L324
[cooldown-ptr]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L326-L341
[guid-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L771
[merchant-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/MerchantFrameDocumentation.lua#L27
[trade-old]: https://github.com/Gethe/wow-ui-source/blob/8cab5e2d17f139d5b9ef0d48a2811bc1c1de1ee4/AddOns/Blizzard_TradeSkillUI/Blizzard_TradeSkillUI.lua#L68
[trade-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_FrameXML/Mainline/AlertFrameSystems.lua#L997
[artifact-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemSocketInfoDocumentation.lua#L168
[party-get]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L105
[party-set]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L253
[bnet-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/BattleNetDocumentation.lua#L153
[currency-tuple]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_UIPanels_Game/Vanilla/MerchantFrame.lua#L803
[currency-alias]: https://github.com/Gethe/wow-ui-source/blob/a433729bcb12b683d7853c7a7bd3eaff3d23d642/Interface/AddOns/Blizzard_Deprecated/Deprecated_4_4_1.lua#L11
[item-exists]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_ObjectAPI/Mainline/Item.lua#L138
[v-retail]: https://github.com/Gethe/wow-ui-source/blob/1b7e7107d1f403ecbffa334516e711861f8eb15e/version.txt#L1
[v-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/version.txt#L1
[v-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/version.txt#L1
[v-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/version.txt#L1
[v-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/version.txt#L1
[v-forever]: https://github.com/Gethe/wow-ui-source/blob/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac/version.txt#L1
[book-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_FrameXMLBase/Classic/IconDataProviderOverrides.lua#L6
[book-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_FrameXMLBase/Classic/IconDataProviderOverrides.lua#L6
[book-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_FrameXMLBase/Classic/IconDataProviderOverrides.lua#L5
[book-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_FrameXMLBase/Classic/IconDataProviderOverrides.lua#L6
[rank-skill]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L325-L337

[client-flags]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/WoW%20API%20Wrappers.lua#L2-L5
[intl-old-compare]: https://github.com/Gethe/wow-ui-source/blob/ab5cb850a3f65e742959e379c4689353a2f4549f/Interface/AddOns/Blizzard_APIDocumentationGenerated/IntlDocumentation.lua#L11-L14
[intl-compare]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/IntlDocumentation.lua#L11-L14
[intl-normalize]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/IntlDocumentation.lua#L291-L293
[intl-forever-compare]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/IntlDocumentation.lua#L11-L14
[intl-forever-normalize]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/IntlDocumentation.lua#L291-L293
[secret-string]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/StringUtilDocumentation.lua#L188-L206
[secret-curve]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/CurveUtilDocumentation.lua#L49-L51
[unit-guid]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitDocumentation.lua#L1241-L1253
[unit-creature-id]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitDocumentation.lua#L1013-L1025
[creature-guid-id]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/CreatureInfoDocumentation.lua#L50-L61
[currency-tbc-comment]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_UIPanels_Game/TBC/MerchantFrame.lua#L832-L892
[recipe-era-comment]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_FrameXML/Classic/AlertFrameSystems.lua#L911-L935
[dec10-ptr2-addon]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/ChatInfoDocumentation.lua#L532-L548
[dec10-ptr2-chat]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/ChatInfoDocumentation.lua#L579-L591
[dec10-ptr2-subtext]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L661-L674
[dec10-ptr2-cache]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L952-L963
[dec10-ptr2-request]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L1095-L1105
[dec10-ptr2-spell-event]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L1201-L1212
[dec10-ptr2-text-event]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L1226-L1233
[dec10-ptr2-fullname]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitDocumentation.lua#L1234-L1248
[dec10-name-call]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Classes/CharacterClass.lua#L292-L300
[dec10-social-call]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Modules/Social.lua#L17-L50
[dec10-secret-abort]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Modules/Tooltip.lua#L1263-L1297
[dec10-guid-flag]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/WoW%20API%20Wrappers.lua#L2-L8
[dec10-guid-tooltip]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Modules/Tooltip.lua#L1355-L1377
[dec10-guid-setting]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Settings/Pages/Interface%20-%20Information.lua#L1740-L1764
[dec10-att-toc]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/AllTheThings.toc#L6
[dec10-ptr2-intl]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/IntlDocumentation.lua#L11-L14
[v-ptr2]: https://github.com/Gethe/wow-ui-source/blob/a8c7d2407d7189ef471eba5a8b6057f14c15d174/version.txt#L1
[book-ptr2]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L486
[dec10-ptr2-mixin]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_ObjectAPI/Mainline/Spell.lua#L62-L85
[profile-spec-select]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Settings/Settings.lua#L839-L847
[profile-spec-list]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Settings/Pages/Profiles.lua#L248-L259
[live-spec-count]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_DeprecatedSpecialization/Deprecated_Specialization_Standard.lua#L4-L16
[live-spec-info-for-class]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpecializationSharedDocumentation.lua#L1-L24
[ptr-tooltip-text]: https://github.com/Gethe/wow-ui-source/blob/a8c7d2407d7189ef471eba5a8b6057f14c15d174/Interface/AddOns/Blizzard_APIDocumentationGenerated/FrameAPITooltipDocumentation.lua#L124-L138
[live-tooltip-text]: https://github.com/Gethe/wow-ui-source/blob/1b7e7107d1f403ecbffa334516e711861f8eb15e/Interface/AddOns/Blizzard_APIDocumentationGenerated/FrameAPITooltipDocumentation.lua#L120-L133
[att-tooltip-text]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/base.lua#L654-L662
[att-style-tooltip-text]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Settings/Pages/Features%20-%20Windows.lua#L203-L211
[auction-vendor-price]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/UI/Windows/Auctions.lua#L324-L330
[att-open-chat-callback]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Settings/Pages/Features%20-%20Commands.lua#L118-L127
[ptr-protected-widget-check]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/RestrictedActionsDocumentation.lua#L11-L26
[legacy-spell-d]: https://github.com/Gethe/wow-ui-source/blob/a2be406dbd035af8d82716449610aba97090ffe3/Interface/AddOns/Blizzard_Deprecated/Deprecated_11_0_0.lua#L1-L55
[legacy-spell-r]: https://github.com/Gethe/wow-ui-source/commit/afa2ff42802ff4cdb2fe8e4f9c533930c6061d4c
[legacy-link-retail]: https://github.com/Gethe/wow-ui-source/blob/057e2e1429765a2b9e9eb100889f2b7e50317307/Interface/AddOns/Blizzard_UIPanelTemplates/Shared/UIPanelTemplatesShared.lua#L190-L196
[legacy-link-forever]: https://github.com/Gethe/wow-ui-source/blob/bebcb6bf309cf41b41bd74f8ca651e6a105b2676/Interface/AddOns/Blizzard_UIPanelTemplates/Shared/UIPanelTemplatesShared.lua#L190-L196
[pr-head]: https://github.com/ATTWoWAddon/AllTheThings/commit/a95fa465579b4014d6591acacf58e73af75c8127
[pr-delta]: https://github.com/ATTWoWAddon/AllTheThings/compare/095bc570d214830f513b41ebce622196331b6133...a95fa465579b4014d6591acacf58e73af75c8127
[pr-spec]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/src/WoW%20API%20Wrappers.lua#L194-L203
[pr-chat]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/src/WoW%20API%20Wrappers.lua#L273-L299
[pr-time]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/src/WoW%20API%20Wrappers.lua#L313-L326
[pr-housing]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/src/WoW%20API%20Wrappers.lua#L328-L351
[pr-spell]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/src/WoW%20API%20Wrappers.lua#L353-L399
[pr-aliases]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/src/WoW%20API%20Wrappers.lua#L252-L257
[pr-cooldown]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/src/WoW%20API%20Wrappers.lua#L227-L235
[pr-events]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/src/WoW%20API%20Wrappers.lua#L401-L427
[pr-category]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/src/WoW%20API%20Wrappers.lua#L432-L443
[pr-dropdown]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/src/WoW%20API%20Wrappers.lua#L447-L498
[pr-profile]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/src/Settings/Settings.lua#L801-L810
[pr-choices]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/src/Settings/Pages/Profiles.lua#L252-L262
[pr-command]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/src/Settings/Pages/Features%20-%20Commands.lua#L89-L125
[pr-menu-use]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/src/Settings/Option%20Sections.lua#L411-L432
[pr-raid]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/src/UI/Windows/Raid%20Assistant.lua#L622-L659
[pr-helper]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/src/Classes/Spell.lua#L49-L74
[pr-slots]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/src/Classes/Spell.lua#L243-L255
[pr-craft]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/src/UI/Windows/Tradeskills.lua#L201-L211
[pr-decor-search]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/src/Classes/Decor.lua#L93-L110
[pr-decor-events]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/src/Classes/Decor.lua#L140-L170
[pr-rank-tests]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/tests/wow-api-wrappers.lua#L160-L186
[pr-remaining]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/.contrib/.db/shared/lib/Functions/Function%20Templates.lua#L95-L110
[pr-time-tests]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/tests/wow-api-callbacks.lua#L52-L100
[preset-button]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Settings/Pages/General.lua#L243-L262
[forever-reader]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Classes/Spell.lua#L283-L313
[master-cooldown]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/WoW%20API%20Wrappers.lua#L268-L272
[steel-source]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/.contrib/.db/standard/09%20-%20Crafted%20Items/03%20-%20Wrath%20of%20the%20Lich%20King.lua#L2154-L2156
[steel-callback]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/db/Standard/ReferenceDB.lua#L45
[steel-item]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/db/Standard/Categories/Craftables.lua#L4488
[preset-base]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_SharedXML/DropDownToggleButton.xml#L3-L8
[preset-template]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_SharedXML/Mainline/UIDropDownMenuTemplates.xml#L138-L144
[preset-handler]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_SharedXML/Mainline/UIDropDownMenuTemplates.lua#L19-L24
[spell-identifier]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L433-L447
[cooldown-fields]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellSharedDocumentation.lua#L19-L27
[v-ptr]: https://github.com/Gethe/wow-ui-source/blob/81c2cff54a92038df52e6fa5b5ddb3e3857dc4a8/version.txt#L1
[master-decor]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Classes/Decor.lua#L95-L107
[housing-gate]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_Deprecated/Mainline/Deprecated_12_0_5.lua#L1-L6
[housing-compat]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_Deprecated/Mainline/Deprecated_12_0_5.lua#L73-L90
[cooldown-live]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L326-L341
[forever-ptr-intl]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/IntlDocumentation.lua#L11-L295
[forever-ptr-unit]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitDocumentation.lua
[forever-ptr-chat]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/ChatInfoDocumentation.lua
[forever-ptr-book]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua
[forever-ptr-spell]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua
[forever-ptr-tooltip]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/FrameAPITooltipDocumentation.lua#L120-L133
[forever-ptr-spell-shim]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L4-L17
[forever-ptr-spell-loader]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_DeprecatedSpellBook/Blizzard_DeprecatedSpellBook.toc
[forever-ptr-doc-toc]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/Blizzard_APIDocumentationGenerated.toc
[forever-live-unit]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitDocumentation.lua#L1224-L1239
[att-yell]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Modules/Social.lua#L291-L294
[att-sync-send]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/UI/Windows/Account%20Management.lua#L279-L289
[att-sync-receive]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/UI/Windows/Account%20Management.lua#L2577-L2580
[att-social-receive]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Modules/Social.lua#L82-L87
[att-name-selection]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Classes/CharacterClass.lua#L10
[att-tooltip-names]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Modules/Tooltip.lua#L1157-L1160
[att-tooltip-compare]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Modules/Tooltip.lua#L983-L1001
[att-tooltip-object]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Modules/Tooltip.lua#L1628-L1633
[pr-tooltip-compare]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/src/Modules/Tooltip.lua#L937-L955
[pr-tooltip-stop]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/src/Modules/Tooltip.lua#L1197-L1231
[att-generic-cooldown]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/.contrib/.db/shared/lib/Functions/Function%20Templates.lua#L246-L256
[pr-generic-cooldown]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/.contrib/.db/shared/lib/Functions/Function%20Templates.lua#L242-L252
[active-status]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/.contrib/.db/shared/lib/Functions/Function%20Templates.lua#L75-L110
[att-spell-icon]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/WoW%20API%20Wrappers.lua#L258-L266
[player-diplomacy]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Modules/FactionData.lua#L33-L44
[ptr-spell-icons]: https://github.com/Gethe/wow-ui-source/blob/a8c7d2407d7189ef471eba5a8b6057f14c15d174/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L678-L694
[region-ruleset]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/WoW%20API%20Wrappers.lua#L58-L104
[region-storage]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Classes/CharacterClass.lua#L10-L30
[region-tests]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/tests/player-names.lua#L442-L480
[v-fptr]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/version.txt#L1
