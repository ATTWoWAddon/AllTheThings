# ATT WoW API wrapper audit and design

Refreshed on 2026-12-12 at [ATT master `98d0e53425`][master].
This proposal covers all **55 exports** of [`app.WOWAPI`][wrapper]. The table
below records the effective contracts at that revision. The [lifecycle audit](deprecated-wow-api-audit.md#lifecycle-by-client)
carries per-flavour deprecation and removal dates. The [12.2.0 PTR changes](deprecated-wow-api-audit.md#retail-1220-ptr-changes)
compare the selected test export with the 12.1.7 Live baseline. [Draft PR #2733][pr] tracks the separate migration of direct calls.

## Client coverage

| Client | Gethe version / build | ATT interface | Spellbook skill-line and slot backend in Gethe |
| --- | --- | --- | --- |
| Retail | [12.1.7 / 71423][v-retail] | `120107` | [Modern][book-retail] |
| Classic Era family | [1.15.9 / 71313][v-era] | `11509` | [Blizzard UI uses legacy tabs][book-era] |
| TBC Anniversary | [2.5.6 / 71321][v-tbc] | `20506` | [Blizzard UI uses legacy tabs][book-tbc] |
| Mists Classic | [5.5.4 / 71317][v-mists] | `50504` | [Blizzard UI uses legacy tabs][book-mists] |
| Titan Reforged | [3.80.2 / 71312][v-titan] | `38002` | [Blizzard UI uses legacy tabs][book-titan] |
| Forever | [1.60.1 / 71346][v-forever] | `16001` | [Modern][book-forever] |
| Retail PTR | [12.2.0 / 71371][v-ptr2] | `120200` | [Modern][book-ptr2] |

**Retail PTR rotates between test channels as the release cycle advances.** At each refresh, check Retail Live and all active Retail test channels (including `ptr` and `ptr2`). List at most one Retail PTR row: select the highest `major.minor.patch` version strictly above Retail Live, using the highest build only to break ties between qualifying channels. Omit the row when no test channel qualifies.

The seven pinned exports include 12.2.0 from `ptr2`. Retail Live moved to
build 71423 with the same audited API declarations and deprecation payloads.
The ATT TOC lists interface `120200`. [Retail Live comparison][dec12-live]
[ATT TOC][dec10-att-toc]

ATT now treats Forever separately from Retail. `IsForever` covers interface
16001 through values below 20000, `IsRetail` requires interface 110000 or newer,
and `IsClassic` excludes both. Forever still uses many modern native APIs;
select the actual API capability rather than treating `IsRetail == false` as
proof that a modern API is unavailable. [Client flags][client-flags]

Gethe's pinned Blizzard declarations, executable UI calls and selected
deprecation loaders provide the dated evidence. A D date needs an explicit
deprecation or executable compatibility definition. An R date needs the
matching definition, loader selection or native export to disappear in the same lineage.
The [audit's source comparisons](deprecated-wow-api-audit.md#historical-version-checks)
record the two events independently. Login
state, feature availability, and restricted results still require client checks. In particular, all seven declare the modern **knowledge and
membership predicates**. Retail Live, Forever and the selected Retail PTR declare the modern
**skill-line count, skill-line record and slot record**. The linked declarations distinguish these two contracts. [Era predicates][known-era]
[Forever predicates][known-forever] [Retail predicates][known-retail]

## Findings and proposed changes

### 1. Secret strings and GUID fields

**Master now guards the optional tooltip prototype.** Retail 12.1.7
tightened `C_Intl.CompareStrings` and `C_Intl.IsNormalized` to
`AllowedWhenUntainted` for secret inputs. Retail PTR retains that restriction.
The current Forever export still declares `AllowedWhenTainted`. ATT blocks
the entire optional selection on interface 120107 or newer before building
candidates. The guard covers potentially secret hovered names and candidate
names. If comparison is refused on an eligible route, ATT skips that hover
and stops retrying after repeated refusals. The ordinary tooltip path remains
available. [Live comparison][intl-compare] [Live normalization][intl-normalize]
[Retail PTR comparison][dec10-ptr2-intl] [Forever comparison][intl-forever-compare]
[ATT guard][dec10-secret-guard] [Refusal handling][dec10-secret-abort]

`app.SpawnGUIDsObfuscated` is a client flag outside the 55-member wrapper
inventory. It suppresses Alive, Spawned and Layer in tooltips and Information
settings on Forever and Retail interfaces 120107 or newer. It does not
imply a change to entity ID extraction or the availability of `UnitGUID`.
The Retail PTR `UnitFullName` name-specific secrecy predicate is a separate
client check for the realm-reading path. [ATT flag][dec10-guid-flag]
[Tooltip][dec10-guid-tooltip] [Information settings][dec10-guid-setting]
[Retail PTR declaration][dec10-ptr2-fullname] [ATT identity reader][dec10-name-call]

The 12.2.0 `GameTooltip:SetText` declaration adds `IsProtectedFunction`.
It retains the Live `AllowedWhenTainted` secret-argument policy. The PTR's
widget permission query evaluates the object and calling context. Check
the shared ATT tooltip helper and Windows Dynamic Style hover in the client.
[PTR declaration][ptr-tooltip-text] [Live declaration][live-tooltip-text]
[Widget permissions][ptr-protected-widget-check] [Shared helper][att-tooltip-text]
[Windows hover][att-style-tooltip-text]

### 2. Spell knowledge and book membership

**Reproduced in Lua 5.1.** The helper chooses its branch by interface `110200`.
A simulated Forever client with the declared namespaces but without the global
`IsPlayerSpell` errors before consulting them. A legacy-only fixture loses a
player override because the caller passes `0` where the legacy API interprets
any truthy value as pet. Blizzard's shim maps old `IsPlayerSpell` to active
player knowledge, old `IsSpellKnown` to book membership without overrides, and
old `IsSpellKnownOrOverridesKnown` to membership with overrides. Temporary
knowledge and override-only membership can differ. [ATT helper][spell-helper]
[Blizzard compatibility shim][spell-shim]

Select the backend by capability. Use an explicit player or pet bank at the ATT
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

Treat `GetSpellInfo` as a separate proposal. Master has no wrapper for it.
ATT needs ordinary spell ID/name lookup, slot plus player/pet book, and localized
name plus rank. The last form needs a dedicated resolver for both **class
spells and professions**. Reuse candidate indexes by spell name and database
rank, then confirm the localized subtext and refuse ambiguous resolutions.
Verify legacy second-string behavior in game and preserve the existing Classic
craft aliases and correction path. Modern `C_Spell.GetSpellInfo` returns a
record; the compatibility path needs at least the legacy name and spell ID
positions where callers destructure them. The historical namespaced
`C_SpellBook.GetSpellInfo(spellID)` was also a record API. [Rank history and
current callers](deprecated-wow-api-audit.md#getspellinfo-and-rank-era-compatibility)

**Async gap reproduced in Lua 5.1.** Gethe's Forever contract allows empty subtext before
spell data has loaded. ATT's header only retries nil and can cache a bare name.
Use cache/completion state when rank text is required. A cached unranked spell
may use the bare name; unknown spell and unsupported API must settle without a
permanent retry. `C_Spell.GetSpellSkillLineAbilityRank` is a candidate for the
numeric rank of a recipe or other ranked skill-line ability. Verify its scope
before adopting it for `GetSpellRank` and retain database/class spell ranks
and localized subtext for their separate callers. [ATT header][rank-header]
[Forever subtext][rank-subtext] [Ranked skill-line API][rank-skill]

**Retail PTR 12.2.0 declares a different loading contract.** All spell data is
available immediately. `IsSpellDataCached` tests whether a spell exists,
and `RequestLoadSpellData` delivers `SPELL_DATA_LOAD_RESULT` before
returning. `SPELL_TEXT_UPDATE` is registered for compatibility and no
longer fires. For this backend an empty subtext means no subtext. Keep the
delayed-result handling on older routes such as Forever. Test an unknown
spell separately from a known spell without a rank, and cover synchronous
notification ordering if a consumer requests loading. [Subtext][dec10-ptr2-subtext]
[Cache][dec10-ptr2-cache] [Request][dec10-ptr2-request]
[Load event][dec10-ptr2-spell-event] [Text event][dec10-ptr2-text-event]
[Selected SpellMixin][dec10-ptr2-mixin]

### 4. Cooldown status and duration

**Return mismatch reproduced.** The modern branch returns only `startTime`
(or 0 when no record exists); the legacy branch forwards its tuple. Existing
status callbacks compare the first value with zero. A separate shared tooltip
uses start and duration and bypasses the wrapper. Forever and PTR explicitly
mark the modern result as restricted in some contexts. [ATT templates][cooldown-use]
[Forever declaration][cooldown-forever] [PTR declaration][cooldown-ptr]

Keep the existing first-result contract while migrating the status and
remaining-time consumers to a shared read of usable cooldown data. Forward
legacy values that consumers actually use and derive duration from the modern
record. Represent missing or restricted data separately from a valid zero
cooldown. Check secret fields before arithmetic or comparison. Let each
tooltip decide how to display a known or unavailable cooldown. Validate the canonical
tooltip callbacks and regenerate their applicable outputs when implementation
changes source templates.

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
  sender disabled. All seven declare the sender, so this is a conditional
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
  global tuple is structurally incompatible if selected. All seven declare the
  namespace, so this is a fallback risk. Preserved legacy code shows tuple
  handling, while a historical shim aliases the modern table; commented code
  is not evidence that the global is still callable. Preserve an existing table
  and confirm which fields have tuple equivalents before adapting or retiring
  that fallback. Faction lore already
  selects the description in position 2. Keep zero reputation and false bonus
  flags, and preserve the ceiling as the threshold span. [Currency readers][currency-use]
  [Preserved tuple handling][currency-tuple] [Historical alias][currency-alias]
  [Reputation wrappers][faction-wrap]
- **Specialization and artifacts.** Active talent-group index is not evidence of
  active specialization. Preserve the specialization tuple, and let Raid
  Assistant check for both getters and a valid selected spec before using a
  nullable name. Keep the Legion feature gate at 7.0 with its `C_ArtifactUI`
  requirement. Forever advertises the relic predicate but its interface 16001
  keeps the ATT module disabled. Keep API compatibility gates separate from
  expansion feature gates. [Raid Assistant][spec-use] [Artifact module][artifact-use]
  [Forever relic declaration][artifact-forever]
- **Automatic profiles.** Runtime selection calls the deprecated global
  `GetSpecialization` and the Profiles page calls `GetNumSpecializationsForClassID`
  behind a legacy availability guard. Use a specialization-aware source for the
  active spec and the namespaced count where the feature is available. Keep
  the current public `GetSpecializationInfoForClassID` lookup and its second
  return for the display label. Preserve instance-rule precedence and verify
  the page and runtime selection with Retail deprecation fallbacks disabled.
  [Automatic selection][profile-spec-select] [Profile choices][profile-spec-list]
  [Retail shims][live-spec-count] [Global declaration][live-spec-info-for-class]
- **Opening chat from command help.** The Commands page selects
  `ChatFrameUtil.OpenChat` before the deprecated `ChatFrame_OpenChat` global.
  Preserve the input text and the guarded button action if this binding moves
  into the wrapper. [Command button][att-open-chat-callback]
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

Rows marked **Keep** can retain their present ATT-facing contract. **Adapt**
has a specific compatibility change above or a contract cleanup in the table.
**Check** calls out an unverified fallback, capability or data path. The
[master wrapper][wrapper] and [lifecycle catalogue](deprecated-wow-api-audit.md#master-wrappers-and-pending-adapters)
list the underlying candidates in priority order.

| ATT export | Current ATT-facing result or effect | Disposition |
| --- | --- | --- |
| `issecretvalue` | Native predicate or false when the client lacks secret values | Keep |
| `SendGameData` | Battle.net send or false member without transport | Adapt the incoming responder guard; keep numeric recipient IDs |
| `SendChatMessage` | Chat send; forwards arguments and native result | Keep |
| `SendAddonMessage` | Addon send; forwards arguments and native result | Keep explicit channel strings; Retail PTR declares `ChatType` and PARTY default |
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
| `GetSpecialization` | Spec index or active talent-group index | Adapt capability and fallback semantics with callers |
| `GetSpecializationInfo` | Native spec tuple or false member | Keep tuple; guard the index and nullable name |
| `GetSpellLink` | Link first; legacy may also return spell ID | Keep ATT's ID and first-result usage |
| `GetSpellIcon` | Icon first; native branches differ on trailing data | Keep ATT's ID and first-result usage |
| `GetSpellCooldown` | Modern start time only; legacy tuple | Adapt together with status and duration consumers |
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

On Retail PTR both `C_ChatInfo.SendAddonMessage` and `C_ChatInfo.SendChatMessage`
declare `ChatType`. Addon messages declare a `PARTY` default, and chat
retains a `SAY` default. Existing ATT addon-message callers pass a channel
string. Preserve the result code and explicit routing in any later wrapper
migration. [Addon-message declaration][dec10-ptr2-addon] [Chat declaration][dec10-ptr2-chat]
[ATT callers][dec10-social-call]

## Legacy fallback removal criterion

Whether any legacy fallback can be removed across all seven pinned tracks is
still unverified. Use a removed shim as evidence of what the addon loader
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

1. **Restricted tooltip helpers.** Verify the shipped guard on Live 120107,
   Retail PTR 120200 and Forever 16001 with both sources of secret names and
   ordinary public tooltips. Exercise the normal fallback, refusal handling
   and hidden GUID-derived settings. On Retail PTR also verify the identity
   path's handling of the `UnitFullName` realm component.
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
   or PTR test for secret-value behavior.
5. **Spellbook and ranked lookup.** Test each backend as a complete set,
   player/pet slots, localized class and profession ranks, duplicate spell
   names, invalid slots, and pending-to-loaded header updates. Validate
   Forever and a rank-era Classic client. On Retail PTR verify immediate data, empty
   subtext and synchronous notification without waiting for `SPELL_TEXT_UPDATE`.
   Keep the richer lookup
   independently reviewable.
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
done at load time; every candidate that depends on Blizzard load order needs
evidence for that order. Keep fixes independently reviewable, one API per commit
where possible, with corresponding callers and regression checks together.

## Verification

- Recounted all 55 exports at ATT `98d0e53425`. Rechecked the current tooltip
  guards, wrapper signature metadata, spell load semantics and the latest
  client pins. The older isolated probes in the unchanged contract sections
  retain their original evidence.
- All 23 repository Lua 5.1 suites passed at the pinned baseline.
  Client API permissions, asset loading and packaging were not tested in game.

[master]: https://github.com/ATTWoWAddon/AllTheThings/commit/98d0e534258f490be74dad4b98612ed612aee5c3
[pr]: https://github.com/ATTWoWAddon/AllTheThings/pull/2733
[wrapper]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/src/WoW%20API%20Wrappers.lua#L43
[spell-helper]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/src/Classes/Spell.lua#L49
[spell-state]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/src/Classes/Spell.lua#L220-L226
[spell-tabs]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/src/Classes/Spell.lua#L243
[rank-header]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/src/Classes/Header.lua#L65
[cooldown-use]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/.contrib/.db/shared/lib/Functions/Function%20Templates.lua#L75
[loot-contributor]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/src/Modules/Contributor.lua#L4223
[loot-debugger]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/src/UI/Windows/Debugger.lua#L1020
[merchant-use]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/src/UI/Windows/Debugger.lua#L825-L831
[trade-use]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/src/Classes/Profession.lua#L19
[recipe-use]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/src/Settings/Pages/Interface%20-%20Information.lua#L655
[currency-use]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/src/Classes/Currency.lua#L77
[faction-wrap]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/src/WoW%20API%20Wrappers.lua#L85
[spec-use]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/src/UI/Windows/Raid%20Assistant.lua#L639-L652
[artifact-use]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/src/Expansions/Legion.lua#L4
[party-use]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/src/UI/Windows/Raid%20Assistant.lua#L74
[item-find]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/src/UI/Windows/Find.lua#L214
[bnet-ack]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/src/UI/Windows/Account%20Management.lua#L559
[known-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L65-L116
[known-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L720-L769
[known-forever]: https://github.com/Gethe/wow-ui-source/blob/733304ddcbc8d5253be566457fd2e95f59985d76/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L720-L769
[known-combined]: https://github.com/Gethe/wow-ui-source/blob/733304ddcbc8d5253be566457fd2e95f59985d76/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L755
[book-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L486
[book-forever]: https://github.com/Gethe/wow-ui-source/blob/733304ddcbc8d5253be566457fd2e95f59985d76/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L486
[book-record]: https://github.com/Gethe/wow-ui-source/blob/733304ddcbc8d5253be566457fd2e95f59985d76/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L1028
[spell-shim]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L4-L23
[rank-subtext]: https://github.com/Gethe/wow-ui-source/blob/733304ddcbc8d5253be566457fd2e95f59985d76/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L578-L594
[cooldown-forever]: https://github.com/Gethe/wow-ui-source/blob/733304ddcbc8d5253be566457fd2e95f59985d76/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L309-L324
[cooldown-ptr]: https://github.com/Gethe/wow-ui-source/blob/d5933a2b90802685e49fa74054132dffa60c145b/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L326-L341
[guid-forever]: https://github.com/Gethe/wow-ui-source/blob/733304ddcbc8d5253be566457fd2e95f59985d76/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L771
[merchant-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/MerchantFrameDocumentation.lua#L27
[trade-old]: https://github.com/Gethe/wow-ui-source/blob/8cab5e2d17f139d5b9ef0d48a2811bc1c1de1ee4/AddOns/Blizzard_TradeSkillUI/Blizzard_TradeSkillUI.lua#L68
[trade-forever]: https://github.com/Gethe/wow-ui-source/blob/733304ddcbc8d5253be566457fd2e95f59985d76/Interface/AddOns/Blizzard_FrameXML/Mainline/AlertFrameSystems.lua#L997
[artifact-forever]: https://github.com/Gethe/wow-ui-source/blob/733304ddcbc8d5253be566457fd2e95f59985d76/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemSocketInfoDocumentation.lua#L168
[party-get]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L105
[party-set]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L253
[bnet-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/BattleNetDocumentation.lua#L153
[currency-tuple]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_UIPanels_Game/Vanilla/MerchantFrame.lua#L803
[currency-alias]: https://github.com/Gethe/wow-ui-source/blob/a433729bcb12b683d7853c7a7bd3eaff3d23d642/Interface/AddOns/Blizzard_Deprecated/Deprecated_4_4_1.lua#L11
[item-exists]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_ObjectAPI/Mainline/Item.lua#L138
[v-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/version.txt#L1
[v-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/version.txt#L1
[v-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/version.txt#L1
[v-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/version.txt#L1
[v-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/version.txt#L1
[v-forever]: https://github.com/Gethe/wow-ui-source/blob/733304ddcbc8d5253be566457fd2e95f59985d76/version.txt#L1
[book-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_FrameXMLBase/Classic/IconDataProviderOverrides.lua#L6
[book-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_FrameXMLBase/Classic/IconDataProviderOverrides.lua#L6
[book-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_FrameXMLBase/Classic/IconDataProviderOverrides.lua#L5
[book-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_FrameXMLBase/Classic/IconDataProviderOverrides.lua#L6
[rank-skill]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L325-L337

[client-flags]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/src/WoW%20API%20Wrappers.lua#L2-L5
[secret-tooltip]: https://github.com/ATTWoWAddon/AllTheThings/blob/d5d40e880cf5b47130c329f75ec0267205ea81b2/src/Modules/Tooltip.lua#L881-L908
[secret-candidates]: https://github.com/ATTWoWAddon/AllTheThings/blob/d5d40e880cf5b47130c329f75ec0267205ea81b2/src/Modules/Tooltip.lua#L1003-L1080
[intl-old-compare]: https://github.com/Gethe/wow-ui-source/blob/ab5cb850a3f65e742959e379c4689353a2f4549f/Interface/AddOns/Blizzard_APIDocumentationGenerated/IntlDocumentation.lua#L11-L14
[intl-compare]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/IntlDocumentation.lua#L11-L14
[intl-normalize]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/IntlDocumentation.lua#L291-L293
[intl-forever-compare]: https://github.com/Gethe/wow-ui-source/blob/733304ddcbc8d5253be566457fd2e95f59985d76/Interface/AddOns/Blizzard_APIDocumentationGenerated/IntlDocumentation.lua#L11-L14
[intl-forever-normalize]: https://github.com/Gethe/wow-ui-source/blob/733304ddcbc8d5253be566457fd2e95f59985d76/Interface/AddOns/Blizzard_APIDocumentationGenerated/IntlDocumentation.lua#L291-L293
[secret-string]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/StringUtilDocumentation.lua#L188-L206
[secret-curve]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/CurveUtilDocumentation.lua#L49-L51
[unit-guid]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitDocumentation.lua#L1241-L1253
[unit-creature-id]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitDocumentation.lua#L1013-L1025
[creature-guid-id]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/CreatureInfoDocumentation.lua#L50-L61
[currency-tbc-comment]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_UIPanels_Game/TBC/MerchantFrame.lua#L832-L892
[recipe-era-comment]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_FrameXML/Classic/AlertFrameSystems.lua#L911-L935
[dec10-ptr2-addon]: https://github.com/Gethe/wow-ui-source/blob/d5933a2b90802685e49fa74054132dffa60c145b/Interface/AddOns/Blizzard_APIDocumentationGenerated/ChatInfoDocumentation.lua#L532-L548
[dec10-ptr2-chat]: https://github.com/Gethe/wow-ui-source/blob/d5933a2b90802685e49fa74054132dffa60c145b/Interface/AddOns/Blizzard_APIDocumentationGenerated/ChatInfoDocumentation.lua#L579-L591
[dec10-ptr2-subtext]: https://github.com/Gethe/wow-ui-source/blob/d5933a2b90802685e49fa74054132dffa60c145b/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L661-L674
[dec10-ptr2-cache]: https://github.com/Gethe/wow-ui-source/blob/d5933a2b90802685e49fa74054132dffa60c145b/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L952-L963
[dec10-ptr2-request]: https://github.com/Gethe/wow-ui-source/blob/d5933a2b90802685e49fa74054132dffa60c145b/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L1095-L1105
[dec10-ptr2-spell-event]: https://github.com/Gethe/wow-ui-source/blob/d5933a2b90802685e49fa74054132dffa60c145b/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L1201-L1212
[dec10-ptr2-text-event]: https://github.com/Gethe/wow-ui-source/blob/d5933a2b90802685e49fa74054132dffa60c145b/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L1226-L1233
[dec10-ptr2-fullname]: https://github.com/Gethe/wow-ui-source/blob/d5933a2b90802685e49fa74054132dffa60c145b/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitDocumentation.lua#L1234-L1248
[dec10-name-call]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/src/Classes/CharacterClass.lua#L257-L264
[dec10-social-call]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/src/Modules/Social.lua#L17-L40
[dec10-secret-guard]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/src/Modules/Tooltip.lua#L932-L942
[dec10-secret-abort]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/src/Modules/Tooltip.lua#L1193-L1227
[dec10-guid-flag]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/src/WoW%20API%20Wrappers.lua#L2-L8
[dec10-guid-tooltip]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/src/Modules/Tooltip.lua#L1284-L1302
[dec10-guid-setting]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/src/Settings/Pages/Interface%20-%20Information.lua#L1787-L1797
[dec10-att-toc]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/AllTheThings.toc#L6
[dec10-ptr2-intl]: https://github.com/Gethe/wow-ui-source/blob/d5933a2b90802685e49fa74054132dffa60c145b/Interface/AddOns/Blizzard_APIDocumentationGenerated/IntlDocumentation.lua#L11-L14
[v-ptr2]: https://github.com/Gethe/wow-ui-source/blob/d5933a2b90802685e49fa74054132dffa60c145b/version.txt#L1
[book-ptr2]: https://github.com/Gethe/wow-ui-source/blob/d5933a2b90802685e49fa74054132dffa60c145b/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L486
[dec10-ptr2-mixin]: https://github.com/Gethe/wow-ui-source/blob/d5933a2b90802685e49fa74054132dffa60c145b/Interface/AddOns/Blizzard_ObjectAPI/Mainline/Spell.lua#L62-L85
[profile-spec-select]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/src/Settings/Settings.lua#L801-L809
[profile-spec-list]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/src/Settings/Pages/Profiles.lua#L246-L257
[live-spec-count]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_DeprecatedSpecialization/Deprecated_Specialization_Standard.lua#L4-L16
[live-spec-info-for-class]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpecializationSharedDocumentation.lua#L1-L24
[ptr-tooltip-text]: https://github.com/Gethe/wow-ui-source/blob/d5933a2b90802685e49fa74054132dffa60c145b/Interface/AddOns/Blizzard_APIDocumentationGenerated/FrameAPITooltipDocumentation.lua#L120-L138
[live-tooltip-text]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/FrameAPITooltipDocumentation.lua#L120-L133
[att-tooltip-text]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/src/base.lua#L611-L619
[att-style-tooltip-text]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/src/Settings/Pages/Features%20-%20Windows.lua#L203-L211
[dec12-live]: https://github.com/Gethe/wow-ui-source/compare/80b603e11a77e36327fa890584004bc3eb3a6f6c...ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32
[auction-vendor-price]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/src/UI/Windows/Auctions.lua#L313-L319
[att-open-chat-callback]: https://github.com/ATTWoWAddon/AllTheThings/blob/98d0e534258f490be74dad4b98612ed612aee5c3/src/Settings/Pages/Features%20-%20Commands.lua#L118-L127
[ptr-protected-widget-check]: https://github.com/Gethe/wow-ui-source/blob/d5933a2b90802685e49fa74054132dffa60c145b/Interface/AddOns/Blizzard_APIDocumentationGenerated/RestrictedActionsDocumentation.lua#L11-L26
[legacy-spell-d]: https://github.com/Gethe/wow-ui-source/blob/a2be406dbd035af8d82716449610aba97090ffe3/Interface/AddOns/Blizzard_Deprecated/Deprecated_11_0_0.lua#L1-L55
[legacy-spell-r]: https://github.com/Gethe/wow-ui-source/commit/afa2ff42802ff4cdb2fe8e4f9c533930c6061d4c
[legacy-link-retail]: https://github.com/Gethe/wow-ui-source/blob/057e2e1429765a2b9e9eb100889f2b7e50317307/Interface/AddOns/Blizzard_UIPanelTemplates/Shared/UIPanelTemplatesShared.lua#L190-L196
[legacy-link-forever]: https://github.com/Gethe/wow-ui-source/blob/bebcb6bf309cf41b41bd74f8ca651e6a105b2676/Interface/AddOns/Blizzard_UIPanelTemplates/Shared/UIPanelTemplatesShared.lua#L190-L196
