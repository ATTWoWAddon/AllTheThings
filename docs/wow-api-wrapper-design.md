# ATT WoW API wrapper audit and design

Audited on 2026-11-29 at [upstream master `837840e589`][master].
This proposal covers all **55 exports** of [`app.WOWAPI`][wrapper]. The table
below records the effective contracts at that revision. [The lifecycle
audit](deprecated-wow-api-audit.md#lifecycle-by-client) carries the per-flavour
deprecation and removal dates, including the 12.1.7 PTR work. [Draft PR #2733][pr]
is a reference for the separate migration of remaining direct callers.

## Client coverage

| Client | Gethe version / build | ATT interface | Spellbook skill-line and slot backend in Gethe |
| --- | --- | --- | --- |
| Retail | [12.1.5 / 70961][v-retail] | `120105` | [Modern][book-retail] |
| Classic Era family | [1.15.9 / 70576][v-era] | `11509` | [Blizzard UI uses legacy tabs][book-era] |
| TBC Anniversary | [2.5.6 / 70577][v-tbc] | `20506` | [Blizzard UI uses legacy tabs][book-tbc] |
| Mists Classic | [5.5.4 / 71089][v-mists] | `50504` | [Blizzard UI uses legacy tabs][book-mists] |
| Titan Reforged | [3.80.2 / 70522][v-titan] | `38002` | [Blizzard UI uses legacy tabs][book-titan] |
| Forever | [1.60.1 / 71139][v-forever] | `16001` | [Modern][book-forever] |
| Retail PTR | [12.1.7 / 71087][v-ptr] | `120107` | [Modern][book-ptr] |

Gethe's pinned Blizzard declarations, UI calls and deprecation loaders are the
primary evidence. Warcraft Wiki supplies dated history where Gethe lacks a
record, as marked in the lifecycle audit. Declarations establish the exported
contract; login state, feature availability and restricted results still require
client checks. In particular, all seven declare the modern **knowledge and
membership predicates**. Only Retail, Forever and Retail PTR declare the modern
**skill-line count, skill-line record and slot record**. The lifecycle audit's
native spellbook matrix cross-links some enumeration rows to predicates and
vice versa. Use the declarations linked here for this distinction. [Era predicates][known-era]
[Forever predicates][known-forever] [Retail predicates][known-retail]

## Findings and proposed changes

### 1. Spell knowledge and book membership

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

### 2. Spellbook slots, rank lookup and pending rank text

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

### 3. Cooldown status and duration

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

### 4. Loot-source GUID resolution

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

### 5. Merchant, transport and other follow-ups

- **Merchant.** When native `GetItemInfo` returns nothing, Debugger dereferences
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
  namespace, so this is a fallback risk. Historical sources show both a
  tuple and a direct alias to the modern table. Preserve an existing table
  and confirm which fields have tuple equivalents before adapting or retiring
  that fallback. Faction lore already
  selects the description in position 2. Keep zero reputation and false bonus
  flags, and preserve the ceiling as the threshold span. [Currency readers][currency-use]
  [Classic tuple use][currency-tuple] [Historical alias][currency-alias]
  [Reputation wrappers][faction-wrap]
- **Specialization and artifacts.** Active talent-group index is not evidence of
  active specialization. Preserve the specialization tuple, and let Raid
  Assistant check for both getters and a valid selected spec before using a
  nullable name. Keep the Legion feature gate at 7.0 with its `C_ArtifactUI`
  requirement. Forever advertises the relic predicate but its interface 16001
  keeps the ATT module disabled. Keep API compatibility gates separate from
  expansion feature gates. [Raid Assistant][spec-use] [Artifact module][artifact-use]
  [Forever relic declaration][artifact-forever]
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
| `SendAddonMessage` | Addon send; forwards arguments and native result | Keep |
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
| `GetItemInfo` | Native item metadata tuple; may be uncached | Keep |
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

## Implementation order and acceptance checks

1. **Spell predicates.** Use `AssignAPIWrapper` for candidate selection and
   small local adapters where contracts differ. Test modern-only Forever,
   Classic namespace predicates, legacy-only Boolean translation, override-only
   spells, temporary knowledge, pet spells, linked quests and false/nil
   collection state.
2. **Loot source and merchant.** Test nil item links, original item GUID
   casing, creature/object sources, item sources, unresolved loot, unloaded
   merchant rows, genuine zero price and extended costs. Verify Contributor and
   Debugger entry points on live clients.
3. **Cooldowns.** Test missing, zero, active and restricted results across
   maintained tooltip templates and generated output. Use an in-client Retail
   or PTR test for secret-value behavior.
4. **Spellbook and ranked lookup.** Test each backend as a complete set,
   player/pet slots, localized class and profession ranks, duplicate spell
   names, invalid slots, and pending-to-loaded header updates. Validate
   Forever as well as a rank-era Classic client. Keep the richer lookup
   independently reviewable.
5. **Targeted follow-ups.** Prove the candidate order, setup and missing-data
   contract for transport, profession, party, specialization and currency cases before
   changing their fallback choices. Retire a legacy path once supported
   clients have an evidenced replacement for the required operation.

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

- Rescanned the wrapper and its consumers at the pinned ATT commit. Checked
  Gethe branch heads and re-read the seven spellbook declarations. The
  lifecycle audit retains dates and historical sources for individual APIs.
- All **14** existing Lua 5.1 suites passed, including the **21 assertions** in
  `tests/wow-api-wrappers.lua`. Isolated Lua 5.1 probes exercised the actual
  wrapper and selected consumers with controlled native return values.
- Results are source and fixture evidence. Live WoW and Parser regeneration
  remain acceptance checks for the implementation.

[master]: https://github.com/ATTWoWAddon/AllTheThings/commit/837840e589bceff888a18f2974ab6bf1587f942f
[pr]: https://github.com/ATTWoWAddon/AllTheThings/pull/2733
[wrapper]: https://github.com/ATTWoWAddon/AllTheThings/blob/837840e589bceff888a18f2974ab6bf1587f942f/src/WoW%20API%20Wrappers.lua#L40
[spell-helper]: https://github.com/ATTWoWAddon/AllTheThings/blob/837840e589bceff888a18f2974ab6bf1587f942f/src/Classes/Spell.lua#L49
[spell-state]: https://github.com/ATTWoWAddon/AllTheThings/blob/837840e589bceff888a18f2974ab6bf1587f942f/src/Classes/Spell.lua#L220
[spell-tabs]: https://github.com/ATTWoWAddon/AllTheThings/blob/837840e589bceff888a18f2974ab6bf1587f942f/src/Classes/Spell.lua#L241
[rank-header]: https://github.com/ATTWoWAddon/AllTheThings/blob/837840e589bceff888a18f2974ab6bf1587f942f/src/Classes/Header.lua#L65
[cooldown-use]: https://github.com/ATTWoWAddon/AllTheThings/blob/837840e589bceff888a18f2974ab6bf1587f942f/.contrib/.db/shared/lib/Functions/Function%20Templates.lua#L75
[loot-contributor]: https://github.com/ATTWoWAddon/AllTheThings/blob/837840e589bceff888a18f2974ab6bf1587f942f/src/Modules/Contributor.lua#L4195
[loot-debugger]: https://github.com/ATTWoWAddon/AllTheThings/blob/837840e589bceff888a18f2974ab6bf1587f942f/src/UI/Windows/Debugger.lua#L1020
[merchant-use]: https://github.com/ATTWoWAddon/AllTheThings/blob/837840e589bceff888a18f2974ab6bf1587f942f/src/UI/Windows/Debugger.lua#L825
[trade-use]: https://github.com/ATTWoWAddon/AllTheThings/blob/837840e589bceff888a18f2974ab6bf1587f942f/src/Classes/Profession.lua#L19
[recipe-use]: https://github.com/ATTWoWAddon/AllTheThings/blob/837840e589bceff888a18f2974ab6bf1587f942f/src/Settings/Pages/Interface%20-%20Information.lua#L655
[currency-use]: https://github.com/ATTWoWAddon/AllTheThings/blob/837840e589bceff888a18f2974ab6bf1587f942f/src/Classes/Currency.lua#L77
[faction-wrap]: https://github.com/ATTWoWAddon/AllTheThings/blob/837840e589bceff888a18f2974ab6bf1587f942f/src/WoW%20API%20Wrappers.lua#L82
[spec-use]: https://github.com/ATTWoWAddon/AllTheThings/blob/837840e589bceff888a18f2974ab6bf1587f942f/src/UI/Windows/Raid%20Assistant.lua#L639
[artifact-use]: https://github.com/ATTWoWAddon/AllTheThings/blob/837840e589bceff888a18f2974ab6bf1587f942f/src/Expansions/Legion.lua#L4
[party-use]: https://github.com/ATTWoWAddon/AllTheThings/blob/837840e589bceff888a18f2974ab6bf1587f942f/src/UI/Windows/Raid%20Assistant.lua#L74
[item-find]: https://github.com/ATTWoWAddon/AllTheThings/blob/837840e589bceff888a18f2974ab6bf1587f942f/src/UI/Windows/Find.lua#L214
[bnet-ack]: https://github.com/ATTWoWAddon/AllTheThings/blob/837840e589bceff888a18f2974ab6bf1587f942f/src/UI/Windows/Account%20Management.lua#L548
[known-era]: https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L65-L116
[known-retail]: https://github.com/Gethe/wow-ui-source/blob/ab5cb850a3f65e742959e379c4689353a2f4549f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L666-L715
[known-forever]: https://github.com/Gethe/wow-ui-source/blob/d9c22e32cb240afb82bb2ecefbb78ef935333f59/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L720-L769
[known-combined]: https://github.com/Gethe/wow-ui-source/blob/d9c22e32cb240afb82bb2ecefbb78ef935333f59/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L755
[book-retail]: https://github.com/Gethe/wow-ui-source/blob/ab5cb850a3f65e742959e379c4689353a2f4549f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L466
[book-forever]: https://github.com/Gethe/wow-ui-source/blob/d9c22e32cb240afb82bb2ecefbb78ef935333f59/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L486
[book-ptr]: https://github.com/Gethe/wow-ui-source/blob/fbb18ce126862cedee284308dec404ff93fa27b1/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L486
[book-record]: https://github.com/Gethe/wow-ui-source/blob/d9c22e32cb240afb82bb2ecefbb78ef935333f59/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L1028
[spell-shim]: https://github.com/Gethe/wow-ui-source/blob/ab5cb850a3f65e742959e379c4689353a2f4549f/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L4-L23
[rank-subtext]: https://github.com/Gethe/wow-ui-source/blob/d9c22e32cb240afb82bb2ecefbb78ef935333f59/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L578-L594
[cooldown-forever]: https://github.com/Gethe/wow-ui-source/blob/d9c22e32cb240afb82bb2ecefbb78ef935333f59/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L309-L324
[cooldown-ptr]: https://github.com/Gethe/wow-ui-source/blob/fbb18ce126862cedee284308dec404ff93fa27b1/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L326-L341
[guid-forever]: https://github.com/Gethe/wow-ui-source/blob/d9c22e32cb240afb82bb2ecefbb78ef935333f59/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L771
[merchant-retail]: https://github.com/Gethe/wow-ui-source/blob/ab5cb850a3f65e742959e379c4689353a2f4549f/Interface/AddOns/Blizzard_APIDocumentationGenerated/MerchantFrameDocumentation.lua#L27
[trade-old]: https://github.com/Gethe/wow-ui-source/blob/8cab5e2d17f139d5b9ef0d48a2811bc1c1de1ee4/AddOns/Blizzard_TradeSkillUI/Blizzard_TradeSkillUI.lua#L68
[trade-forever]: https://github.com/Gethe/wow-ui-source/blob/d9c22e32cb240afb82bb2ecefbb78ef935333f59/Interface/AddOns/Blizzard_FrameXML/Mainline/AlertFrameSystems.lua#L997
[artifact-forever]: https://github.com/Gethe/wow-ui-source/blob/d9c22e32cb240afb82bb2ecefbb78ef935333f59/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemSocketInfoDocumentation.lua#L168
[party-get]: https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L105
[party-set]: https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L253
[bnet-era]: https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_APIDocumentationGenerated/BattleNetDocumentation.lua#L153
[currency-tuple]: https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_UIPanels_Game/Vanilla/MerchantFrame.lua#L803
[currency-alias]: https://github.com/Gethe/wow-ui-source/blob/a433729bcb12b683d7853c7a7bd3eaff3d23d642/Interface/AddOns/Blizzard_Deprecated/Deprecated_4_4_1.lua#L11
[item-exists]: https://github.com/Gethe/wow-ui-source/blob/ab5cb850a3f65e742959e379c4689353a2f4549f/Interface/AddOns/Blizzard_ObjectAPI/Mainline/Item.lua#L138
[v-retail]: https://github.com/Gethe/wow-ui-source/blob/ab5cb850a3f65e742959e379c4689353a2f4549f/version.txt#L1
[v-era]: https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/version.txt#L1
[v-tbc]: https://github.com/Gethe/wow-ui-source/blob/68e0a2ec559d9761dfc4e7f864c3944f9d758a49/version.txt#L1
[v-mists]: https://github.com/Gethe/wow-ui-source/blob/b440d809126599ab29ce7a85cb4be18266d48883/version.txt#L1
[v-titan]: https://github.com/Gethe/wow-ui-source/blob/7014c309a25338905c41dc3799a93f9719ebb533/version.txt#L1
[v-forever]: https://github.com/Gethe/wow-ui-source/blob/d9c22e32cb240afb82bb2ecefbb78ef935333f59/version.txt#L1
[v-ptr]: https://github.com/Gethe/wow-ui-source/blob/fbb18ce126862cedee284308dec404ff93fa27b1/version.txt#L1
[book-era]: https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_FrameXMLBase/Classic/IconDataProviderOverrides.lua#L6
[book-tbc]: https://github.com/Gethe/wow-ui-source/blob/68e0a2ec559d9761dfc4e7f864c3944f9d758a49/Interface/AddOns/Blizzard_FrameXMLBase/Classic/IconDataProviderOverrides.lua#L6
[book-mists]: https://github.com/Gethe/wow-ui-source/blob/b440d809126599ab29ce7a85cb4be18266d48883/Interface/AddOns/Blizzard_FrameXMLBase/Classic/IconDataProviderOverrides.lua#L5
[book-titan]: https://github.com/Gethe/wow-ui-source/blob/7014c309a25338905c41dc3799a93f9719ebb533/Interface/AddOns/Blizzard_FrameXMLBase/Classic/IconDataProviderOverrides.lua#L6
[rank-skill]: https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L325-L337
