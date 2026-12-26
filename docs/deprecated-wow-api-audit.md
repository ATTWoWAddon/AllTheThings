# Deprecated WoW APIs and client support

Audit date December 27, 2026 (Asia/Taipei).

This scan follows the TOC, runtime sources, callback templates and generated data on [ATT master `e270543744`](https://github.com/ATTWoWAddon/AllTheThings/commit/e2705437443345b5c7d9c8a69adbb7bc4c3607ba). All references to [PR #2733](https://github.com/ATTWoWAddon/AllTheThings/pull/2733) describe the earlier review of [`a95fa46557`][att-pr-head]. Its changes are excluded from the master counts.

## Results

- **Forever PTR changes secret-name matching.** Master still tries to compare restricted names on interface `16002`. A refused comparison can suppress the optional NPC or object tooltip details. [Forever PTR findings](#forever-1602-ptr)
- **Master has 41 invocation paths across 19 legacy names.** A new [Diplomacy check][player-diplomacy] uses `IsPlayerSpell`. The [wrapper][fresh-master-wrapper] now has 57 members, including two Forever character helpers. [Maintained callers](#maintained-callers)
- **The preset menu still inherits a deprecated dropdown template.** Catalyst still calls the tooltip method Blizzard plans to deprecate. The item harvester still reads three retired shim constants, and the Titansteel cooldown tooltip still compares a potentially secret value. See the [template exposure](#settings-ui-and-template-exposure) and [related contracts](#related-contracts-and-exclusions).
- **Generated outputs retain 80 legacy calls on current routes and 25 in historical Cata.** Rebuilding all eight datasets reproduced the stored counts. [Stored generated calls](#stored-generated-calls)
- **Retail Live now supplies a conditional [`BNIsSelf` alias][bn-self-live].** Master uses neither this name nor the 14 declarations missing from Retail PTR. Retail PTR also changed the metadata for spell icons and texture arguments. [Retail PTR changes](#retail-1220-ptr-changes)
- **No universal legacy fallback removal was verified.** The historical checks date each observed Lua shim removal in its own lineage. [Historical version checks](#historical-version-checks)

## Client versions scanned

All eight snapshots use Gethe exports, including [Forever PTR](#forever-1602-ptr). Interfaces come from [ATT master][forever-1602-att-toc]. The last column counts each stored call once across shared outputs.

| Client track | Status | Pinned version / build | ATT interface | Generated outputs checked | Stored legacy calls |
| --- | --- | --- | --- | --- | --- |
| Retail | Live | [12.1.7 / 71586](https://github.com/Gethe/wow-ui-source/blob/1b7e7107d1f403ecbffa334516e711861f8eb15e/version.txt#L1) | `120107` | `Standard` | 0 |
| Classic Era family | Live | [1.15.9 / 71313](https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/version.txt#L1) | `11509` | `Vanilla / VanillaSOD` | 10 stored (5 per active dataset) |
| TBC Anniversary | Live | [2.5.6 / 71321](https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/version.txt#L1) | `20506` | `TBC` | 1 |
| Mists Classic | Live | [5.5.4 / 71317](https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/version.txt#L1) | `50504` | `Mists` | 42 |
| Titan Reforged | Live | [3.80.2 / 71312](https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/version.txt#L1) | `38002` | `Wrath` | 24 |
| Forever | Live | [1.60.1 / 71619](https://github.com/Gethe/wow-ui-source/blob/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac/version.txt#L1) | `16001` | `Camelot` | 3 |
| Forever PTR | Test | [1.60.2 / 71567](https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/version.txt#L1) | `16002` | Shared `Camelot` | Same 3 as Forever Live |
| Retail PTR | Test | [12.2.0 / 71601](https://github.com/Gethe/wow-ui-source/blob/a8c7d2407d7189ef471eba5a8b6057f14c15d174/version.txt#L1) | `120200` | `Standard / .ptr` | 0 |

**Retail PTR rotates between test channels as the release cycle advances.** At each refresh, check Retail Live and all active Retail test channels (including `ptr` and `ptr2`). List at most one Retail PTR row: select the highest `major.minor.patch` version strictly above Retail Live, using the highest build only to break ties between qualifying channels. Omit the row when no test channel qualifies.

The December 27 scan selected 12.2.0 from `ptr2`. The `ptr` channel is at 12.1.7 and the separate `beta` branch reports 12.0.1. [`ptr` version](https://github.com/Gethe/wow-ui-source/blob/81c2cff54a92038df52e6fa5b5ddb3e3857dc4a8/version.txt#L1) [`beta` version](https://github.com/Gethe/wow-ui-source/blob/078d0cf7512bfc9c83c576ae83d14ef6a173ea3b/version.txt#L1)

Forever is a live track following its November 4 launch at 23:00 UTC (November 5 at 07:00 in Taiwan). [Blizzard launch schedule](https://worldofwarcraft.blizzard.com/en-us/news/24315820/world-of-warcraft-forever-goes-live-globally-4-november).

Both the Standard and .ptr files stored at the ATT baseline have zero matches in the five legacy families counted here. The count measures stored expressions. The Era datasets are mutually exclusive at runtime. Titan uses the Wrath output route, and historical Cata is counted separately.

Since the previous scan, [Retail Live][retail-refresh] added `C_BattleNet.IsSelf` and its conditional global alias. [Forever Live][forever-refresh] retained the same generated functions and compatibility definitions.

## Evidence and table notation

[Gethe/wow-ui-source](https://github.com/Gethe/wow-ui-source) provides the evidence for the dates in the lifecycle tables. Use historical Blizzard definitions, adjacent exports, and the TOC selected by each client to date a deprecation or shim removal. An API declaration or an executable UI call can date a namespace transition. Record that transition separately and leave unsupported native dates open.

- **D** records the first source-confirmed deprecation in the named lineage. `Era D` and `Retail D` identify the predecessor that supplied the matching implementation. A later inherited export is recorded as an observation.
- **R shim** records when an executable compatibility definition was deleted or its client stopped loading it. **R native** requires direct evidence that the client stopped exporting the original native name. A change to permissions or returned data describes the API contract separately.
- **O**: earliest local source observation checked here, with its version/build and observation date where available. It records the state already present in that export, not the date Blizzard created it. `PTR` and `Live` distinguish channels.
- **H**: predecessor history only. Its D/R dates belong to the named upstream implementation. A local first export without that shim establishes an absence bound; it does not establish a local deletion event or native-global removal. `local R —` means that transition was not observed.
- **retained**: the compatibility definition is still present and applicable to the pinned client, subject to its CVar/load conditions. No removal version has been reached in those sources.
- **UI caller**: a selected Blizzard route still refers to the name. This is source evidence only; a stale caller cannot prove a native export survives.
- **D —** and **R —** mean the source did not establish that event. **?** means native availability is unknown. A retained shim has no observed removal in that track through the pinned version.
- **ATT**: an ATT-owned helper/fallback, with no Blizzard deprecation/removal version.

The lifecycle tables use six live flavours and Retail PTR. Their Forever column describes Live. The [native API matrix](#current-native-api-declarations) also covers Forever PTR. The [source comparison](#forever-1602-ptr) records the test build's compatibility files separately. Historical PTR events retain their original version and source. Historical Wrath/Cata patch numbers name earlier stages of the current Mists progression lineage. The earliest verified Forever observation here is beta 1.60.1 / 69876 on September 16, 2026. The preceding unversioned branch bootstrap and Retail PTR 12.1.5 / 69848 share Interface tree `a22f79691d05c4443fbe7345da7f1ad886eb978b`; it does not independently establish a Forever-local state. [Retail source][lineage-retail-bootstrap], [First versioned Forever][lineage-forever-first]. Example: `Era D 1.15.2; O 3.80.0; retained` means Titan already carried the Era-deprecated shim at its first checked export; `H Retail D 11.0.0 / R shim 11.0.2; O beta 1.60.1: shim absent` carries Retail history without claiming a Forever removal version.

### Lineage applied to the API tables

The tree of product development and later integrations determines which history to investigate; matching API bodies and applicable loaders determine which events can be carried into a cell. Shared source is evidence about that implementation, not proof of the complete engine fork or an automatic transfer of every Retail API change. Later integrations are checked independently.

| Current track | Historical implementation used here | Effect on the lifecycle tables |
| --- | --- | --- |
| Retail | Retail's own Live/PTR history | Early PTR observations are kept separate from the corresponding Live release. |
| Classic Era family | Named Era patches: 1.14.4, 1.15.2, 1.15.3, 1.15.4, 1.15.8 and 1.15.9 | Events retain their exact Era patch; shared Vanilla/SoD outputs do not create separate client API events. |
| TBC Anniversary | First public PTR 2.5.5 already matches Era 1.15.8 for the selected chat, spell-book, item, coin, timer, menu-guide and Classic specialization definitions [source comparison][lineage-tbc-compare] | Carry those Era D origins and mark the PTR as O. Chat-frame aliases instead match an earlier Retail 11.2.7 PTR implementation; UnitBuff is also present by this PTR but absent from Era 1.15.8. |
| Mists Classic | Progression history through Wrath 3.4.x and Cata 4.4.x | Name the earlier product epoch in each inherited D/R cell. Returning CN Wrath players joining Mists does not create a second API deprecation event. |
| Titan Reforged | First 3.80.0 has the matching Era 1.15.8 payloads, including selected Vanilla/Wrath specialization bridges [source comparison][lineage-titan-compare] | Carry the matching Era D origins; preserve Titan's later 3.80.1 shim deletions and 3.80.1/3.80.2 integrations as local events. |
| Forever | Retail PTR 12.1.5 UI followed by Camelot changes in beta 1.60.1; matching retained payloads and generic loader [source comparison][lineage-forever-compare] | Carry Retail D history only for matched applicable definitions. Already-absent shims carry H plus the versioned beta O bound. The specialization loader excludes Camelot and has no Camelot payload. |
| Retail PTR | Rotating test channel of the Retail product | Retain Retail history and distinguish an early PTR event from its later Live release; no separate engine ancestor is inferred. |

The TBC and Titan comparisons establish shared payloads, not an exact whole-client fork date. Retail 11.2.7 PTR build 63642 already has all three audited chat-frame aliases on October 10, 2025, before TBC's November 19 PTR. Era receives those aliases and UnitBuff later in 1.15.9; assigning them to an inherited Era 1.15.8 event would reverse that chronology. [Earlier Retail aliases][lineage-chat-ptr], [TBC PTR version][lineage-tbc-first], [TBC aura loader][lineage-tbc-generic].

## Master wrappers and pending adapters

The [master wrapper][fresh-master-wrapper] declares **57 public members**, including the two [Forever character helpers][region-ruleset]. The 20 rows marked `PR only` describe the [earlier design][fresh-pr-wrapper] and do not count toward 57. Registration depends on the flavour and available API.

| ATT member | Branch availability | Preferred API or implementation | Fallback or alternative | Lifecycle group |
| --- | --- | --- | --- | --- |
| `issecretvalue` | Present | issecretvalue | ATT function returning false | [Communication / UI](#communication-merchant-party-and-ui-functions) |
| `GetPlayerRegion` | Present on Forever | `C_BattleNet.GetGameAccountInfoByGUID` | `GetCurrentRegionName` and `GetCurrentRegion` | [Character identity][region-ruleset] |
| `GetPlayerRuleset` | Present on Forever | `C_GameRules.IsGameRuleActive` | `C_GameRules.IsHardcoreActive` for an unknown Hardcore flag | [Character identity][region-ruleset] |
| `SendGameData` | Present | `C_BattleNet.SendGameData` | BNSendGameData | [Communication / UI](#communication-merchant-party-and-ui-functions) |
| `SendChatMessage` | Present | `C_ChatInfo.SendChatMessage` | SendChatMessage | [Communication / UI](#communication-merchant-party-and-ui-functions) |
| `SendAddonMessage` | Present | `C_ChatInfo.SendAddonMessage` | SendAddonMessage | [Communication / UI](#communication-merchant-party-and-ui-functions) |
| `GetCoinTextureString` | Present | `C_CurrencyInfo.GetCoinTextureString` | GetCoinTextureString | [Currency / reputation / items](#currency-reputation-and-items) |
| `GetCurrencyInfo` | Present | `C_CurrencyInfo.GetCurrencyInfo` | GetCurrencyInfo | [Currency / reputation / items](#currency-reputation-and-items) |
| `GetCurrencyLink` | Present | `C_CurrencyInfo.GetCurrencyLink` | GetCurrencyLink | [Currency / reputation / items](#currency-reputation-and-items) |
| `GetFactionName` | Present | `C_Reputation.GetFactionDataByID`.name | `GetFactionInfoByID` | [Currency / reputation / items](#currency-reputation-and-items) |
| `GetFactionLore` | Present | `C_Reputation.GetFactionDataByID`.description | `GetFactionInfoByID` | [Currency / reputation / items](#currency-reputation-and-items) |
| `GetFactionBonusReputation` | Present | `C_Reputation.GetFactionDataByID`.hasBonusRepGain | `GetFactionInfoByID` | [Currency / reputation / items](#currency-reputation-and-items) |
| `GetFactionCurrentReputation` | Present | `C_Reputation.GetFactionDataByID`.currentStanding | `GetFactionInfoByID` | [Currency / reputation / items](#currency-reputation-and-items) |
| `GetFactionReputationCeiling` | Present | `C_Reputation.GetFactionDataByID` threshold fields | `GetFactionInfoByID` | [Currency / reputation / items](#currency-reputation-and-items) |
| `GetFactionReaction` | Present | `C_Reputation.GetFactionDataByID`.reaction | `GetFactionInfoByID` | [Currency / reputation / items](#currency-reputation-and-items) |
| `GetFriendshipReputation` | Present | `C_GossipInfo.GetFriendshipReputation` | ATT empty function | [Currency / reputation / items](#currency-reputation-and-items) |
| `GetItemCount` | Present | `C_Item.GetItemCount` | GetItemCount | [Currency / reputation / items](#currency-reputation-and-items) |
| `GetItemClassInfo` | Present | `C_Item.GetItemClassInfo` | GetItemClassInfo | [Currency / reputation / items](#currency-reputation-and-items) |
| `GetItemSubClassInfo` | Present | `C_Item.GetItemSubClassInfo` | GetItemSubClassInfo | [Currency / reputation / items](#currency-reputation-and-items) |
| `GetItemIcon` | Present | `C_Item.GetItemIconByID` | GetItemIcon | [Currency / reputation / items](#currency-reputation-and-items) |
| `GetItemInfoInstant` | Present | `C_Item.GetItemInfoInstant` | `GetItemInfoInstant` | [Currency / reputation / items](#currency-reputation-and-items) |
| `GetItemID` | Present | `C_Item.GetItemIDForItemInfo` | `GetItemInfoInstant` | [Currency / reputation / items](#currency-reputation-and-items) |
| `GetItemInfo` | Present | `C_Item.GetItemInfo` | GetItemInfo | [Currency / reputation / items](#currency-reputation-and-items) |
| `GetItemSpell` | Present | `C_Item.GetItemSpell` | GetItemSpell | [Currency / reputation / items](#currency-reputation-and-items) |
| `GetDetailedItemLevelInfo` | Present | `C_Item.GetDetailedItemLevelInfo` | GetDetailedItemLevelInfo | [Currency / reputation / items](#currency-reputation-and-items) |
| `GetItemSpecInfo` | Present | `C_Item.GetItemSpecInfo` | GetItemSpecInfo | [Currency / reputation / items](#currency-reputation-and-items) |
| `IsArtifactRelicItem` | Present | `C_ItemSocketInfo.IsArtifactRelicItem` | IsArtifactRelicItem | [Currency / reputation / items](#currency-reputation-and-items) |
| `GetItemLinkByGUID` | Present | `C_Item.GetItemLinkByGUID` | ATT identity function | [Currency / reputation / items](#currency-reputation-and-items) |
| `GetMerchantNumItems` | Present | `C_MerchantFrame.GetNumItems` | GetMerchantNumItems | [Communication / UI](#communication-merchant-party-and-ui-functions) |
| `GetMerchantItemLink` | Present | `C_MerchantFrame.GetItemLink` | GetMerchantItemLink | [Communication / UI](#communication-merchant-party-and-ui-functions) |
| `GetLootMethod` | Present | `C_PartyInfo.GetLootMethod` | GetLootMethod | [Communication / UI](#communication-merchant-party-and-ui-functions) |
| `SetLootMethod` | Present | `C_PartyInfo.SetLootMethod` | SetLootMethod | [Communication / UI](#communication-merchant-party-and-ui-functions) |
| `ConvertToRaid` | Present | `C_PartyInfo.ConvertToRaid` | ConvertToRaid | [Communication / UI](#communication-merchant-party-and-ui-functions) |
| `InviteUnit` | Present | `C_PartyInfo.InviteUnit` | InviteUnit | [Communication / UI](#communication-merchant-party-and-ui-functions) |
| `LeaveParty` | Present | `C_PartyInfo.LeaveParty` | LeaveParty | [Communication / UI](#communication-merchant-party-and-ui-functions) |
| `IsQuestFlaggedCompletedOnAccount` | Present | `C_QuestLog.IsQuestFlaggedCompletedOnAccount` | ATT account quest cache | [Quest / profession / spell](#quests-professions-specialization-spells-and-auras) |
| `GetQuestRewardCurrencies` | Present | `C_QuestLog.GetQuestRewardCurrencies` | ATT empty function | [Quest / profession / spell](#quests-professions-specialization-spells-and-auras) |
| `GetTradeSkillTexture` | Present | `C_TradeSkillUI.GetTradeSkillTexture` | GetTradeSkillTexture | [Quest / profession / spell](#quests-professions-specialization-spells-and-auras) |
| `GetTradeSkillDisplayName` | Present | `C_TradeSkillUI.GetTradeSkillDisplayName` | ATT empty function | [Quest / profession / spell](#quests-professions-specialization-spells-and-auras) |
| `GetProfessionInfoByRecipeID` | Present | `C_TradeSkillUI.GetProfessionInfoByRecipeID` | `C_TradeSkillUI.GetTradeSkillLineForRecipe` with ATT result adaptation | [Quest / profession / spell](#quests-professions-specialization-spells-and-auras) |
| `IsTradeSkillLinked` | Present | `C_TradeSkillUI.IsTradeSkillLinked` | IsTradeSkillLinked | [Quest / profession / spell](#quests-professions-specialization-spells-and-auras) |
| `GetSpecialization` | Present | `C_SpecializationInfo.GetSpecialization` | GetSpecialization or GetActiveTalentGroup | [Quest / profession / spell](#quests-professions-specialization-spells-and-auras) |
| `GetSpecializationInfo` | Present | `C_SpecializationInfo.GetSpecializationInfo` | GetSpecializationInfo | [Quest / profession / spell](#quests-professions-specialization-spells-and-auras) |
| `GetSpellLink` | Present | `C_Spell.GetSpellLink` | GetSpellLink | [Quest / profession / spell](#quests-professions-specialization-spells-and-auras) |
| `GetSpellIcon` | Present | `C_Spell.GetSpellTexture` | GetSpellTexture | [Quest / profession / spell](#quests-professions-specialization-spells-and-auras) |
| `GetSpellCooldown` | Present | `C_Spell.GetSpellCooldown` with ATT start-time adaptation | GetSpellCooldown | [Quest / profession / spell](#quests-professions-specialization-spells-and-auras) |
| `GetSpellName` | Present | `C_Spell.GetSpellName` | GetSpellInfo | [Quest / profession / spell](#quests-professions-specialization-spells-and-auras) |
| `GetSpellSubtext` | Present | `C_Spell.GetSpellSubtext` | `GetSpellSubtext` or ATT empty function | [Quest / profession / spell](#quests-professions-specialization-spells-and-auras) |
| `GetSpellRank` | Present | GetSpellRank | ATT empty function | [Quest / profession / spell](#quests-professions-specialization-spells-and-auras) |
| `IsSpellKnown` | Present | `C_SpellBook.IsSpellKnown` | IsSpellKnown | [Quest / profession / spell](#quests-professions-specialization-spells-and-auras) |
| `IsSpellKnownOrOverridesKnown` | Present | `C_SpellBook.IsSpellInSpellBook` | IsSpellKnownOrOverridesKnown | [Quest / profession / spell](#quests-professions-specialization-spells-and-auras) |
| `GetNumSpellTabs` | Present | `C_SpellBook.GetNumSpellBookSkillLines` | GetNumSpellTabs | [Quest / profession / spell](#quests-professions-specialization-spells-and-auras) |
| `GetSpellTabInfo` | Present | `C_SpellBook.GetSpellBookSkillLineInfo` | GetSpellTabInfo | [Quest / profession / spell](#quests-professions-specialization-spells-and-auras) |
| `GetPlayerAuraBySpellID` | Present | `C_UnitAuras.GetPlayerAuraBySpellID` | GetPlayerAuraBySpellID | [Quest / profession / spell](#quests-professions-specialization-spells-and-auras) |
| `GetAddOnMetadata` | Present | `C_AddOns.GetAddOnMetadata` | GetAddOnMetadata | [Communication / UI](#communication-merchant-party-and-ui-functions) |
| `InsertChatLink` | Present | ChatFrameUtil.InsertLink | ChatEdit_InsertLink | [Communication / UI](#communication-merchant-party-and-ui-functions) |
| `WrapDisplayTimePlayed` | PR only | ATT installer around ChatFrameUtil.DisplayTimePlayed | ATT installer around ChatFrame_DisplayTimePlayed | [Communication / UI](#communication-merchant-party-and-ui-functions) |
| `GetMerchantItemInfo` | Present | `C_MerchantFrame.GetItemInfo` | GetMerchantItemInfo with ATT tuple adaptation | [Communication / UI](#communication-merchant-party-and-ui-functions) |
| `SecondsToTime` | PR only | SecondsFormatterMixin | SecondsToTime | [Communication / UI](#communication-merchant-party-and-ui-functions) |
| `NormalizeHousingCatalogEntryInfo` | PR only | ATT normalization of housing result fields | ATT helper | [Communication / UI](#communication-merchant-party-and-ui-functions) |
| `GetHousingCatalogEntryInfo` | PR only | `C_HousingCatalog.GetCatalogEntryInfo` with ATT normalization | No older API selected | [Communication / UI](#communication-merchant-party-and-ui-functions) |
| `CreateHousingCatalogSearcher` | PR only | `C_HousingCatalog.CreateCatalogSearcher` | No older API selected | [Communication / UI](#communication-merchant-party-and-ui-functions) |
| `GetSpellInfo` | PR only | `C_Spell.GetSpellInfo` plus `C_Spell.GetSpellSubtext` and `C_SpellBook.GetSpellBookItemInfo` | Native GetSpellInfo for legacy input forms | [Quest / profession / spell](#quests-professions-specialization-spells-and-auras) |
| `IsPlayerSpell` | PR only | `C_SpellBook.IsSpellKnown` with Player bank | IsPlayerSpell | [Quest / profession / spell](#quests-professions-specialization-spells-and-auras) |
| `GetBuffDataByIndex` | PR only | `C_UnitAuras.GetBuffDataByIndex` | UnitBuff with ATT tuple adaptation | [Quest / profession / spell](#quests-professions-specialization-spells-and-auras) |
| `CombatLogGetCurrentEventInfo` | PR only | `C_CombatLog.GetCurrentEventInfo` on Classic | CombatLogGetCurrentEventInfo on Classic | [Combat log](#combat-log-payload-access) |
| `RegisterOptionsCategory` | PR only | `Settings.RegisterCanvasLayoutCategory` and `Settings.RegisterAddOnCategory` | `InterfaceOptions_AddCategory` | [Communication / UI](#communication-merchant-party-and-ui-functions) |
| `CreateDropdown` | PR only | ATT adapter around DropdownButton and WowStyle1DropdownTemplate | UIDropDownMenu_SetWidth and UIDropDownMenuTemplate | [Communication / UI](#communication-merchant-party-and-ui-functions) |
| `SetDropdownText` | PR only | DropdownSelectionTextMixin.OverrideText and DropdownButton methods | UIDropDownMenu_SetText | [Communication / UI](#communication-merchant-party-and-ui-functions) |
| `SetupDropdownMenu` | PR only | DropdownButtonMixin.SetupMenu and menu description methods | UIDropDownMenu_Initialize, UIDropDownMenu_CreateInfo and UIDropDownMenu_AddButton | [Communication / UI](#communication-merchant-party-and-ui-functions) |
| `CloseDropdownMenus` | PR only | `CloseDropDownMenus` | No older API selected | [Communication / UI](#communication-merchant-party-and-ui-functions) |
| `EnableDropdown` | PR only | `UIDropDownMenu_EnableDropDown` | No older API selected | [Communication / UI](#communication-merchant-party-and-ui-functions) |
| `DisableDropdown` | PR only | `UIDropDownMenu_DisableDropDown` | No older API selected | [Communication / UI](#communication-merchant-party-and-ui-functions) |
| `CreateDropdownInfo` | PR only | `UIDropDownMenu_CreateInfo` | No older API selected | [Communication / UI](#communication-merchant-party-and-ui-functions) |
| `AddDropdownButton` | PR only | `UIDropDownMenu_AddButton` | No older API selected | [Communication / UI](#communication-merchant-party-and-ui-functions) |
| `OpenChat` | PR only | `ChatFrameUtil.OpenChat` | `ChatFrame_OpenChat` | [Communication / UI](#communication-merchant-party-and-ui-functions) |
| `GetNumSpecializationsForClassID` | PR only | `C_SpecializationInfo.GetNumSpecializationsForClassID` | `GetNumSpecializationsForClassID` | [Quest / profession / spell](#quests-professions-specialization-spells-and-auras) |

The inventory records candidate selection. On master, `IsArtifactRelicItem` is registered starting at interface `70000`. `SendGameData` and `GetSpecializationInfo` can retain `false`. The earlier PR gates the housing adapters at `110207` and enables public combat-log access only on Classic. It also removes the talent-group fallback from `WOWAPI.GetSpecialization` so the profile rule can require an actual specialization index. [Master wrapper][fresh-master-wrapper] [PR wrapper][fresh-pr-wrapper]

## Lifecycle by client

Tables below retain the lifecycle evidence for APIs selected by master, names still used directly, and PR adapter candidates. The [historical build appendix](#historical-build-appendix) records the build numbers behind the evidence. Blizzard version numbers belong to the underlying API, not ATT helper names. The separate native matrix records current declarations and does not imply that every listed adapter is merged.

### Communication, merchant, party and UI functions

| API or ATT-only selection | Retail | Era | TBC Anniversary | Mists | Titan Reforged | Forever | Retail PTR |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `BNSendGameData` | D 12.0.0; retained [1][e1] [2][e2] | D 1.15.9; retained [1][e3] [2][e4] | D 2.5.6; retained [1][e5] [2][e6] | D 5.5.4; retained [1][e7] [2][e8] | D 3.80.2; retained [1][e9] [2][e10] | Retail D 12.0.0; O beta 1.60.1; retained [first beta][lineage-forever-e11] [2][e12] [origin][e1] | D 12.0.0; retained [1][e1] [2][e13] |
| `SendChatMessage` | D 11.2.0; retained [1][e14] [2][e15] | D 1.15.8; retained [1][e16] [2][e17] | Era D 1.15.8; O PTR 2.5.5; retained [1][e18] [2][e19] [origin][e16] [first PTR][lineage-tbc-first] | D 5.5.1; retained [1][e20] [2][e21] | Era D 1.15.8; O 3.80.0; retained [1][e22] [2][e23] [origin][e16] | Retail D 11.2.0; O beta 1.60.1; retained [first beta][lineage-forever-e24] [2][e25] [origin][e14] | D 11.2.0; retained [1][e14] [2][e26] |
| `SendAddonMessage` | C_ChatInfo declaration by 8.0.1; global D — / R — [first declaration][send-addon-declaration-first] [Live declaration][send-addon-live] | ?; D — / R — | ?; D — / R — | ?; D — / R — | ?; D — / R — | ?; D — / R — | C_ChatInfo declaration by 8.0.1; global D — / R — [first declaration][send-addon-declaration-first] [Live declaration][send-addon-live] |
| `GetMerchantNumItems` | ?; D — / R — [1][e30] [2][e31] | ?; D — / R — [1][e32] [2][e33] | ?; D — / R — [1][e34] [2][e35] | ?; D — / R — [1][e36] [2][e37] | ?; D — / R — [1][e38] [2][e39] | ?; D — / R — [1][e40] [2][e41] | ?; D — / R — [1][e42] [2][e43] |
| `GetMerchantItemLink` | ?; D — / R — [1][e44] [2][e45] | ?; D — / R — [1][e46] [2][e47] | ?; D — / R — [1][e48] [2][e49] | ?; D — / R — [1][e50] [2][e51] | ?; D — / R — [1][e52] [2][e53] | ?; D — / R — [1][e54] [2][e55] | ?; D — / R — [1][e56] [2][e57] |
| `GetMerchantItemInfo` | D 11.0.5; R shim 12.0.0 [D][dr-merchant-d] [R shim][e58] | ?; D — / R — [1][e60] [2][e61] | ?; D — / R — [1][e62] [2][e63] | ?; D — / R — [1][e64] [2][e65] | ?; D — / R — [1][e66] [2][e67] | H Retail D 11.0.5 / R shim 12.0.0; O beta 1.60.1: shim absent; native ? [D][dr-merchant-d] [R shim][e58] [first beta loader][lineage-forever-generic] | D 11.0.5; R shim 12.0.0 [D][dr-merchant-d] [R shim][e58] |
| `GetLootMethod` | Former UI caller; C_PartyInfo declaration by 11.2.0 (PTR and Live); global D — / R — [old UI][loot-get-global] [PTR declaration][loot-get-ptr] [Live declaration][e68] | UI switch in 1.15.8; global D — / R — [old UI][era-loot-old] [new UI][era-loot-new] | O PTR 2.5.5: namespaced UI caller; local D — / R — [first caller][tbc-loot-first] | UI switch in 5.5.1; global D — / R — [old UI][mists-loot-old] [new UI][mists-loot-new] | O 3.80.0: namespaced UI caller; local D — / R — [first caller][titan-loot-first] | ?; D — / R — | Former UI caller; C_PartyInfo declaration by 11.2.0 (PTR and Live); global D — / R — [old UI][loot-get-global] [PTR declaration][loot-get-ptr] [Live declaration][e68] |
| `SetLootMethod` | Former UI caller; C_PartyInfo declaration by 11.2.0 (PTR and Live); global D — / R — [old UI][loot-set-global] [PTR declaration][loot-set-ptr] [Live declaration][e70] | UI switch in 1.15.8; global D — / R — [old UI][era-loot-old] [new UI][era-loot-new] | O PTR 2.5.5: namespaced UI caller; local D — / R — [first caller][tbc-loot-first] | UI switch in 5.5.1; global D — / R — [old UI][mists-loot-old] [new UI][mists-loot-new] | O 3.80.0: namespaced UI caller; local D — / R — [first caller][titan-loot-first] | ?; D — / R — | Former UI caller; C_PartyInfo declaration by 11.2.0 (PTR and Live); global D — / R — [old UI][loot-set-global] [PTR declaration][loot-set-ptr] [Live declaration][e70] |
| `ConvertToRaid` | D 8.2.5; R shim 9.0.1 [Live D][dr-party-d] [R shim][e72] | UI caller; D — / R — [1][e73] | UI caller; D — / R — [1][e74] | UI caller; D — / R — [1][e75] | UI caller; D — / R — [1][e76] | H Retail D 8.2.5 / R shim 9.0.1; O beta 1.60.1: shim absent; native ? [Live D][dr-party-d] [R shim][e72] [first beta loader][lineage-forever-generic] | D 8.2.5; R shim 9.0.1 [Live D][dr-party-d] [R shim][e72] |
| `InviteUnit` | D 8.2.5; R shim 9.0.1 [Live D][dr-party-d] [R shim][e72] | D 1.15.3; R shim 1.15.9 [1][e78] [2][e79] | H Era D 1.15.3; O PTR 2.5.5: shim absent; local R —; native ? [1][e78] [loader][lineage-tbc-generic] | Cata D 4.4.0; R shim 5.5.4 [1][e80] [2][e81] | Era D 1.15.3; O 3.80.0; R shim 3.80.1 [1][e82] [2][e83] [origin][e78] | H Retail D 8.2.5 / R shim 9.0.1; O beta 1.60.1: shim absent; native ? [Live D][dr-party-d] [R shim][e72] [first beta loader][lineage-forever-generic] | D 8.2.5; R shim 9.0.1 [Live D][dr-party-d] [R shim][e72] |
| `LeaveParty` | D 8.2.5; R shim 9.0.1 [Live D][dr-party-d] [R shim][e72] | UI caller; D — / R — [1][e85] | UI caller; D — / R — [1][e86] | UI caller; D — / R — [1][e87] | UI caller; D — / R — [1][e88] | H Retail D 8.2.5 / R shim 9.0.1; O beta 1.60.1: shim absent; native ? [Live D][dr-party-d] [R shim][e72] [first beta loader][lineage-forever-generic] | D 8.2.5; R shim 9.0.1 [Live D][dr-party-d] [R shim][e72] [3][e90] |
| `GetAddOnMetadata` | D 10.1.0; R shim 11.0.2 [D][dr-metadata-d] [R shim][e91] | D 1.14.4; R shim 1.15.9 [1][e93] [2][e79] | H Era D 1.14.4; O PTR 2.5.5: shim absent; local R —; native ? [1][e93] [loader][lineage-tbc-generic] | Wrath D 3.4.2; R shim 5.5.4 [1][e94] [2][e81] | Era D 1.14.4; O 3.80.0; R shim 3.80.1 [1][e95] [2][e83] [origin][e93] | H Retail D 10.1.0 / R shim 11.0.2; O beta 1.60.1: shim absent; native ? [D][dr-metadata-d] [R shim][e91] [first beta loader][lineage-forever-generic] | D 10.1.0; R shim 11.0.2 [D][dr-metadata-d] [R shim][e91] |
| `ChatEdit_InsertLink` | D 11.2.7 (PTR and Live); retained [1][e96] [2][e97] [3][e98] [early PTR][lineage-chat-ptr] | D 1.15.9; retained [1][e99] [2][e100] | Retail D PTR 11.2.7; O PTR 2.5.5; retained [1][e101] [2][e102] [origin][lineage-chat-ptr] [first PTR][lineage-tbc-first] | D 5.5.4; retained [1][e103] [2][e104] | D 3.80.1; retained [1][e105] [2][e106] | Retail D PTR 11.2.7; O beta 1.60.1; retained [first beta][lineage-forever-e107] [2][e108] [origin][lineage-chat-ptr] | D 11.2.7 (PTR and Live); retained [1][e96] [2][e97] [3][e109] [early PTR][lineage-chat-ptr] |
| `ChatFrame_DisplayTimePlayed` | D 11.2.7 (PTR and Live); retained [1][e96] [2][e97] [3][e110] [early PTR][lineage-chat-ptr] | D 1.15.9; retained [1][e99] [2][e111] | Retail D PTR 11.2.7; O PTR 2.5.5; retained [1][e101] [2][e112] [origin][lineage-chat-ptr] [first PTR][lineage-tbc-first] | D 5.5.4; retained [1][e103] [2][e113] | D 3.80.1; retained [1][e105] [2][e114] | Retail D PTR 11.2.7; O beta 1.60.1; retained [first beta][lineage-forever-e107] [2][e115] [origin][lineage-chat-ptr] | D 11.2.7 (PTR and Live); retained [1][e96] [2][e97] [3][e116] [early PTR][lineage-chat-ptr] |
| `ChatFrame_OpenChat` | D 11.2.7 (PTR and Live); retained [first PTR][open-chat-retail-first-ptr] [first Live][open-chat-retail-first-live] [current][open-chat-retail] | D 1.15.9; retained [first][open-chat-era-first] [current][open-chat-era] | Retail D 11.2.7 (PTR); O PTR 2.5.5; retained [first PTR][open-chat-tbc-first] [current][open-chat-tbc] | D 5.5.4; retained [first][open-chat-mists-first] [current][open-chat-mists] | D 3.80.1; retained [first][open-chat-titan-first] [current][open-chat-titan] | Retail D 11.2.7 (PTR); O beta 1.60.1; retained [first beta][open-chat-forever-beta] [current][open-chat-forever] | D 11.2.7 (PTR and Live); retained [first PTR][open-chat-retail-first-ptr] [current][open-chat-ptr] |
| `SecondsToTime` | D 10.0.0; retained [1][e117] [2][e118] | D 1.14.4; retained [1][e119] [2][e120] | Era D 1.14.4; O PTR 2.5.5; retained [1][e121] [2][e122] [origin][e119] [first PTR][lineage-tbc-first] | Wrath D 3.4.1; retained [1][e123] [2][e124] | Era D 1.14.4; O 3.80.0; retained [1][e125] [2][e126] [origin][e119] | Retail D 10.0.0; O beta 1.60.1; retained [first beta][lineage-forever-e127] [2][e128] [origin][e117] | D 10.0.0; retained [1][e117] [2][e129] |
| `UIDropDownMenu_SetWidth` | D 11.0.0 framework; retained [1][e130] [2][e131] [3][e132] | D 1.15.4; retained [1][e133] [2][e134] | Era D 1.15.4; O PTR 2.5.5; retained [1][e135] [2][e136] [origin][e133] [first PTR][lineage-tbc-first] | Cata D 4.4.1; retained [1][e137] [2][e138] | Era D 1.15.4; O 3.80.0; retained [1][e139] [2][e140] [origin][e133] | Retail D 11.0.0 framework; O beta 1.60.1; retained [first beta][lineage-forever-e141] [2][e142] [origin][e130] | D 11.0.0 framework; retained [1][e130] [2][e131] [3][e143] |
| `UIDropDownMenu_SetText` | D 11.0.0 framework; retained [1][e130] [2][e131] [3][e144] | D 1.15.4; retained [1][e133] [2][e145] | Era D 1.15.4; O PTR 2.5.5; retained [1][e135] [2][e146] [origin][e133] [first PTR][lineage-tbc-first] | Cata D 4.4.1; retained [1][e137] [2][e147] | Era D 1.15.4; O 3.80.0; retained [1][e139] [2][e148] [origin][e133] | Retail D 11.0.0 framework; O beta 1.60.1; retained [first beta][lineage-forever-e141] [2][e149] [origin][e130] | D 11.0.0 framework; retained [1][e130] [2][e131] [3][e150] |
| `UIDropDownMenu_CreateInfo` | D 11.0.0 framework; retained [1][e130] [2][e131] [3][e151] | D 1.15.4; retained [1][e133] [2][e152] | Era D 1.15.4; O PTR 2.5.5; retained [1][e135] [2][e153] [origin][e133] [first PTR][lineage-tbc-first] | Cata D 4.4.1; retained [1][e137] [2][e154] | Era D 1.15.4; O 3.80.0; retained [1][e139] [2][e155] [origin][e133] | Retail D 11.0.0 framework; O beta 1.60.1; retained [first beta][lineage-forever-e141] [2][e156] [origin][e130] | D 11.0.0 framework; retained [1][e130] [2][e131] [3][e157] |
| `UIDropDownMenu_AddButton` | D 11.0.0 framework; retained [1][e130] [2][e131] [3][e158] | D 1.15.4; retained [1][e133] [2][e159] | Era D 1.15.4; O PTR 2.5.5; retained [1][e135] [2][e160] [origin][e133] [first PTR][lineage-tbc-first] | Cata D 4.4.1; retained [1][e137] [2][e161] | Era D 1.15.4; O 3.80.0; retained [1][e139] [2][e162] [origin][e133] | Retail D 11.0.0 framework; O beta 1.60.1; retained [first beta][lineage-forever-e141] [2][e163] [origin][e130] | D 11.0.0 framework; retained [1][e130] [2][e131] [3][e164] |
| `UIDropDownMenu_Initialize` | D 11.0.0 framework; retained [1][e130] [2][e131] [3][e165] | D 1.15.4; retained [1][e133] [2][e166] | Era D 1.15.4; O PTR 2.5.5; retained [1][e135] [2][e167] [origin][e133] [first PTR][lineage-tbc-first] | Cata D 4.4.1; retained [1][e137] [2][e168] | Era D 1.15.4; O 3.80.0; retained [1][e139] [2][e169] [origin][e133] | Retail D 11.0.0 framework; O beta 1.60.1; retained [first beta][lineage-forever-e141] [2][e170] [origin][e130] | D 11.0.0 framework; retained [1][e130] [2][e131] [3][e171] |
| `InterfaceOptions_AddCategory` (pending migration) | D 10.0.0; R shim 11.0.0 [1][e172] [2][e173] | D 1.14.4; R shim 1.15.4 [1][e174] [2][e175] [3][e176] | H Era D 1.14.4 / R shim 1.15.4; O PTR 2.5.5: empty stub; local R — [1][e174] [2][e175] [3][e176] [stub][lineage-tbc-settings] | Wrath D 3.4.2; Cata R shim 4.4.1 [1][e178] [2][e179] [3][e180] | H Era D 1.14.4 / R shim 1.15.4; O 3.80.0: empty stub; local R — [1][e174] [2][e175] [3][e176] [stub][e181] | H Retail D 10.0.0 / R shim 11.0.0; O beta 1.60.1: empty stub; local R — [1][e172] [2][e173] [first beta][lineage-forever-e182] | D 10.0.0; R shim 11.0.0 [1][e172] [2][e173] |
| `InterfaceOptionsFrame_OpenToCategory` (historical master path) | D 10.0.0; R shim 11.0.0 [1][e183] [2][e173] | D 1.14.4; R shim 1.15.4 [1][e174] [2][e184] [3][e176] | H Era D 1.14.4 / R shim 1.15.4; O PTR 2.5.5: empty stub; local R — [1][e174] [2][e184] [3][e176] [stub][lineage-tbc-settings] | Wrath D 3.4.2; Cata R shim 4.4.1 [1][e178] [2][e185] [3][e180] | H Era D 1.14.4 / R shim 1.15.4; O 3.80.0: empty stub; local R — [1][e174] [2][e184] [3][e176] [stub][e181] | H Retail D 10.0.0 / R shim 11.0.0; O beta 1.60.1: empty stub; local R — [1][e183] [2][e173] [first beta][lineage-forever-e182] | D 10.0.0; R shim 11.0.0 [1][e183] [2][e173] |

The `UIDropDownMenu` framework deprecation covers the eight functions currently called by ATT settings. Blizzard supplies a transition guide and still defines the framework in the pinned sources. TBC and Titan carry the matching Era 1.15.4 history. Forever carries Retail 11.0.0 history. `CloseDropDownMenus`, `UIDropDownMenu_EnableDropDown` and `UIDropDownMenu_DisableDropDown` share this framework history. [Retail definitions][dec2-close-menu] [Enable and disable definitions][dec2-enable-menu]. Master also retains the two `SecondsToTime` paths until the draft migration lands.

`C_MerchantFrame.GetNumItems` and `C_MerchantFrame.GetItemLink` are unconfirmed candidate identifiers on every pinned track. Their corresponding globals still have Blizzard UI callers, and no deprecation was established. They must not be marked deprecated merely because ATT lists a namespaced candidate first.

The 7.3.5 Retail UI called both loot globals. The following 8.0.1 Live export drops those UI calls. The namespaced declarations first appear in the checked 11.2.0 PTR and Live exports. The checked Retail 12.0.5 popup calls the namespace. Classic popup callers switch in Era 1.15.8 and Mists 5.5.1. TBC Anniversary and Titan already carry the changed callers in their first checked exports. Native deprecation and removal dates remain open. [Modern Retail popup][retail-loot-modern-ui] [Old getter][loot-get-global] [Old setter][loot-set-global] [UI comparison][loot-ui-bfa] [PTR declaration comparison][loot-ptr-declaration-diff]

Gethe first exports a `C_ChatInfo.SendAddonMessage` declaration in the checked 8.0.1 prerelease history, and the Live export declares it too. The later Lua bridge adapts return values for the same namespaced function. The legacy global's D/R dates remain open. [Declaration comparison][send-addon-declaration-diff] [Live declaration][send-addon-live] [Return-value bridge][e29]

The game settings entry guards registration with `Settings.RegisterCanvasLayoutCategory` and falls back to `InterfaceOptions_AddCategory`. The current ATT settings window no longer calls `InterfaceOptionsFrame_OpenToCategory`. Both rows retain the historical Era transition (D 1.14.4, R shim 1.15.4) and progression transition (D Wrath 3.4.2, R shim Cata 4.4.1). [Current registration][dec2-options-entry].

### Current global and UI implementations

These selected implementations have no deprecation/removal event identified in the audited sources. `P` is a generated global declaration; `L` is a Blizzard Lua definition, and `U` is a selected Blizzard UI caller. A `?` means no generated declaration was found. Ordinary methods used by ATT helpers are included so their status is not confused with the legacy framework.

| Current global or UI function | Retail | Era | TBC Anniversary | Mists | Titan Reforged | Forever | Retail PTR |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `ChatFrameUtil.DisplayTimePlayed` | [L][e186] | [L][e187] | [L][e188] | [L][e189] | [L][e190] | [L][e191] | [L][e192] |
| `ChatFrameUtil.InsertLink` | [L][e193] | [L][e194] | [L][e195] | [L][e196] | [L][e197] | [L][e198] | [L][e199] |
| `CreateFrame` | [U][e200] | [U][e201] | [U][e202] | [U][e203] | [U][e204] | [U][e205] | [U][e206] |
| `CreateFromMixins` | [P][e207] | [P][e208] | [P][e209] | [P][e210] | [P][e211] | [P][e212] | [P][e213] |
| `DropdownButtonMixin.GenerateMenu` | [L][e214] | [L][e215] | [L][e216] | [L][e217] | [L][e218] | [L][e219] | [L][e220] |
| `DropdownButtonMixin.IsMenuOpen` | [L][e221] | [L][e222] | [L][e223] | [L][e224] | [L][e225] | [L][e226] | [L][e227] |
| `DropdownButtonMixin.SetupMenu` | [L][e228] | [L][e229] | [L][e230] | [L][e231] | [L][e232] | [L][e233] | [L][e234] |
| `DropdownSelectionTextMixin.OverrideText` | [L][e235] | [L][e236] | [L][e237] | [L][e238] | [L][e239] | [L][e240] | [L][e241] |
| `GetCurrentRegion` | [P][current-region-retail] | [P][current-region-era] | [P][current-region-tbc] | [P][current-region-mists] | [P][current-region-titan] | [P][current-region-forever] | [P][current-region-rptr] |
| `GetCurrentRegionName` | [P][region-name-retail] | ? | ? | ? | ? | [P][region-name-forever] | [P][region-name-rptr] |
| `MenuUtil.CreateRadio` | [L][e242] | [L][e243] | [L][e244] | [L][e245] | [L][e246] | [L][e247] | [L][e248] |
| `RegionalUniqueNamesEnabled` | [P][regional-names-retail] | ? | ? | ? | ? | [P][regional-names-forever] | [P][regional-names-rptr] |
| `ReloadUI` | [L][ui-reload-retail] | [L][ui-reload-era] | [L][ui-reload-tbc] | [L][ui-reload-mists] | [L][ui-reload-titan] | [L][ui-reload-forever] | [L][dec10-ptr2-reload] |
| `SecondsFormatterMixin.Format` | [L][e249] | [L][e250] | [L][e251] | [L][e252] | [L][e253] | [L][e254] | [L][e255] |
| `SecondsFormatterMixin.Init` | [L][e256] | [L][e257] | [L][e258] | [L][e259] | [L][e260] | [L][e261] | [L][e262] |
| `Settings.OpenToCategory` | [L][e263] | [L][e264] | [L][e265] | [L][e266] | [L][e267] | [L][e268] | [L][e269] |
| `Settings.RegisterAddOnCategory` | [L][e270] | [L][e271] | [L][e272] | [L][e273] | [L][e274] | [L][e275] | [L][e276] |
| `Settings.RegisterCanvasLayoutCategory` | [L][e277] | [L][e278] | [L][e279] | [L][e280] | [L][e281] | [L][e282] | [L][e283] |
| `Settings.RegisterCanvasLayoutSubcategory` | [L][e284] | [L][e285] | [L][e286] | [L][e287] | [L][e288] | [L][e289] | [L][e290] |
| `issecretvalue` | [P][e291] | [P][e292] | [P][e293] | [P][e294] | [P][e295] | [P][e296] | [P][e297] |

[Forever's character helpers][region-ruleset] use the two region globals above. Forever PTR also declares [`GetCurrentRegion`][current-region-fptr], [`GetCurrentRegionName`][region-name-fptr] and [`RegionalUniqueNamesEnabled`][regional-names-fptr]. The last one selects the [name reader][att-name-selection] through `app.HasRegionalUniqueNames` and is outside the wrapper count.

`NormalizeHousingCatalogEntryInfo` is entirely ATT-owned. Housing constructor/getter names remain current; their 12.0.5 bridge changed result fields and searcher methods. Their numeric ATT guards and data normalization are distinct from native API deprecation.


### Currency, reputation and items

| API or ATT-only selection | Retail | Era | TBC Anniversary | Mists | Titan Reforged | Forever | Retail PTR |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `GetCoinTextureString` | D 10.2.6; R shim 12.1.5 (PTR and Live) [1][e298] [2][e299] [early PTR removal][lineage-item-ptr-removal] | D 1.15.2; retained [1][e300] [2][e301] | Era D 1.15.2; O PTR 2.5.5; retained [1][e302] [2][e303] [origin][e300] [first PTR][lineage-tbc-first] | Cata D 4.4.0; retained [1][e304] [2][e305] | Era D 1.15.2; O 3.80.0; retained [1][e306] [2][e307] [origin][e300] | H Retail D 10.2.6 / R shim PTR 12.1.5; O beta 1.60.1: shim absent; native ? [1][e298] [2][e299] [early PTR removal][lineage-item-ptr-removal] [first beta loader][lineage-forever-generic] | D 10.2.6; R shim 12.1.5 (PTR and Live) [1][e298] [2][e299] [3][e308] [early PTR removal][lineage-item-ptr-removal] |
| `GetCurrencyInfo` | UI switch to C_CurrencyInfo in 9.0.1; global D — / R — [old UI][currency-ui-old] [new UI][currency-ui-new] [declaration][e309] | D 1.15.4 (PTR and Live); R shim 1.15.9 [alias][e312] [removal][e79] [UI switch][currency-classic-era-new] | H Era D 1.15.4; O PTR 2.5.5: shim absent; local R —; native ? [origin][e312] [loader][currency-tbc-first-loader] | Cata D 4.4.1 (PTR and Live); R shim 5.5.4 (PTR and Live) [alias][e315] [removal][e81] [UI switch][currency-classic-cata-new] | Era D 1.15.4; O 3.80.0; R shim 3.80.1 [first alias][e317] [removal][e83] [origin][e312] | Legacy ?; D — / R — | UI switch to C_CurrencyInfo in 9.0.1; global D — / R — [old UI][currency-ui-old] [new UI][currency-ui-new] [declaration][e309] |
| `GetCurrencyLink` | Template UI switch in 9.0.1; TokenUI switch in 9.1.0; global D — / R — [template][currency-link-ui-new] [TokenUI][dr-currency-token-new] [later fallback][dr-currency-retail-fallback] | UI caller; D — / R — [1][e320] | UI caller; D — / R — [1][e321] | UI caller; D — / R — [1][e322] | UI caller; D — / R — [1][e323] | Conditional UI fallback; native ?; D — / R — [fallback][forever-currency-link-fallback] [loader][forever-currency-link-loader] | Template UI switch in 9.0.1; TokenUI switch in 9.1.0; global D — / R — [template][currency-link-ui-new] [TokenUI][dr-currency-token-new] [later fallback][dr-currency-retail-fallback] |
| `GetFactionInfoByID` | UI switch to C_Reputation in 11.0.0; global D — / R — [old UI][faction-ui-old] [new UI][faction-ui-new] [declaration][e324] | Legacy ?; D — / R — [loader][faction-questchoice-loader-era] | Legacy ?; D — / R — [loader][faction-questchoice-loader-tbc] | UI caller; D — / R — [caller][e327] [loader][faction-questchoice-loader-mists] | Legacy ?; D — / R — [loader][faction-questchoice-loader-titan] | Legacy ?; D — / R — | UI switch to C_Reputation in 11.0.0; global D — / R — [old UI][faction-ui-old] [new UI][faction-ui-new] [declaration][e324] |
| `C_GossipInfo.GetFriendshipReputation` | No legacy API selected; ATT fallback | No legacy API selected; ATT fallback | No legacy API selected; ATT fallback | No legacy API selected; ATT fallback | No legacy API selected; ATT fallback | No legacy API selected; ATT fallback | No legacy API selected; ATT fallback |
| `GetItemCount` | D 10.2.6; R shim 12.1.5 (PTR and Live) [1][e328] [2][e299] [early PTR removal][lineage-item-ptr-removal] | D 1.15.2; retained [1][e329] [2][e330] | Era D 1.15.2; O PTR 2.5.5; retained [1][e331] [2][e332] [origin][e329] [first PTR][lineage-tbc-first] | Cata D 4.4.0; retained [1][e333] [2][e334] | Era D 1.15.2; O 3.80.0; retained [1][e335] [2][e336] [origin][e329] | H Retail D 10.2.6 / R shim PTR 12.1.5; O beta 1.60.1: shim absent; native ? [1][e328] [2][e299] [early PTR removal][lineage-item-ptr-removal] [first beta loader][lineage-forever-generic] | D 10.2.6; R shim 12.1.5 (PTR and Live) [1][e328] [2][e299] [3][e308] [early PTR removal][lineage-item-ptr-removal] |
| `GetItemClassInfo` | D 10.2.6; R shim 12.1.5 (PTR and Live) [1][e337] [2][e299] [early PTR removal][lineage-item-ptr-removal] | D 1.15.2; retained [1][e338] [2][e339] | Era D 1.15.2; O PTR 2.5.5; retained [1][e340] [2][e341] [origin][e338] [first PTR][lineage-tbc-first] | Cata D 4.4.0; retained [1][e342] [2][e343] | Era D 1.15.2; O 3.80.0; retained [1][e344] [2][e345] [origin][e338] | H Retail D 10.2.6 / R shim PTR 12.1.5; O beta 1.60.1: shim absent; native ? [1][e337] [2][e299] [early PTR removal][lineage-item-ptr-removal] [first beta loader][lineage-forever-generic] | D 10.2.6; R shim 12.1.5 (PTR and Live) [1][e337] [2][e299] [3][e308] [early PTR removal][lineage-item-ptr-removal] |
| `GetItemSubClassInfo` | D 10.2.6; R shim 12.1.5 (PTR and Live) [1][e346] [2][e299] [early PTR removal][lineage-item-ptr-removal] | D 1.15.2; retained [1][e347] [2][e348] | Era D 1.15.2; O PTR 2.5.5; retained [1][e349] [2][e350] [origin][e347] [first PTR][lineage-tbc-first] | Cata D 4.4.0; retained [1][e351] [2][e352] | Era D 1.15.2; O 3.80.0; retained [1][e353] [2][e354] [origin][e347] | H Retail D 10.2.6 / R shim PTR 12.1.5; O beta 1.60.1: shim absent; native ? [1][e346] [2][e299] [early PTR removal][lineage-item-ptr-removal] [first beta loader][lineage-forever-generic] | D 10.2.6; R shim 12.1.5 (PTR and Live) [1][e346] [2][e299] [3][e308] [early PTR removal][lineage-item-ptr-removal] |
| `GetItemIcon` | D 10.2.6; R shim 12.1.5 (PTR and Live) [1][e355] [2][e299] [early PTR removal][lineage-item-ptr-removal] | D 1.15.2; retained [1][e356] [2][e357] | Era D 1.15.2; O PTR 2.5.5; retained [1][e358] [2][e359] [origin][e356] [first PTR][lineage-tbc-first] | Cata D 4.4.0; retained [1][e360] [2][e361] | Era D 1.15.2; O 3.80.0; retained [1][e362] [2][e363] [origin][e356] | H Retail D 10.2.6 / R shim PTR 12.1.5; O beta 1.60.1: shim absent; native ? [1][e355] [2][e299] [early PTR removal][lineage-item-ptr-removal] [first beta loader][lineage-forever-generic] | D 10.2.6; R shim 12.1.5 (PTR and Live) [1][e355] [2][e299] [3][e308] [early PTR removal][lineage-item-ptr-removal] |
| `GetItemInfoInstant` | D 10.2.6; R shim 12.1.5 (PTR and Live) [1][e364] [2][e299] [early PTR removal][lineage-item-ptr-removal] | D 1.15.2; retained [1][e365] [2][e366] | Era D 1.15.2; O PTR 2.5.5; retained [1][e367] [2][e368] [origin][e365] [first PTR][lineage-tbc-first] | Cata D 4.4.0; retained [1][e369] [2][e370] | Era D 1.15.2; O 3.80.0; retained [1][e371] [2][e372] [origin][e365] | H Retail D 10.2.6 / R shim PTR 12.1.5; O beta 1.60.1: shim absent; native ? [1][e364] [2][e299] [early PTR removal][lineage-item-ptr-removal] [first beta loader][lineage-forever-generic] | D 10.2.6; R shim 12.1.5 (PTR and Live) [1][e364] [2][e299] [3][e308] [early PTR removal][lineage-item-ptr-removal] |
| `GetItemInfo` | D 10.2.6; R shim 12.1.5 (PTR and Live) [1][e373] [2][e299] [early PTR removal][lineage-item-ptr-removal] | D 1.15.2; retained [1][e374] [2][e375] | Era D 1.15.2; O PTR 2.5.5; retained [1][e376] [2][e377] [origin][e374] [first PTR][lineage-tbc-first] | Cata D 4.4.0; retained [1][e378] [2][e379] | Era D 1.15.2; O 3.80.0; retained [1][e380] [2][e381] [origin][e374] | H Retail D 10.2.6 / R shim PTR 12.1.5; O beta 1.60.1: shim absent; native ? [1][e373] [2][e299] [early PTR removal][lineage-item-ptr-removal] [first beta loader][lineage-forever-generic] | D 10.2.6; R shim 12.1.5 (PTR and Live) [1][e373] [2][e299] [3][e308] [early PTR removal][lineage-item-ptr-removal] |
| `GetItemSpell` | D 10.2.6; R shim 12.1.5 (PTR and Live) [1][e382] [2][e299] [early PTR removal][lineage-item-ptr-removal] | D 1.15.2; retained [1][e383] [2][e384] | Era D 1.15.2; O PTR 2.5.5; retained [1][e385] [2][e386] [origin][e383] [first PTR][lineage-tbc-first] | Cata D 4.4.0; retained [1][e387] [2][e388] | Era D 1.15.2; O 3.80.0; retained [1][e389] [2][e390] [origin][e383] | H Retail D 10.2.6 / R shim PTR 12.1.5; O beta 1.60.1: shim absent; native ? [1][e382] [2][e299] [early PTR removal][lineage-item-ptr-removal] [first beta loader][lineage-forever-generic] | D 10.2.6; R shim 12.1.5 (PTR and Live) [1][e382] [2][e299] [3][e308] [early PTR removal][lineage-item-ptr-removal] |
| `GetDetailedItemLevelInfo` | D 10.2.6; R shim 12.1.5 (PTR and Live) [1][e391] [2][e299] [early PTR removal][lineage-item-ptr-removal] | D 1.15.2; retained [1][e392] [2][e393] | Era D 1.15.2; O PTR 2.5.5; retained [1][e394] [2][e395] [origin][e392] [first PTR][lineage-tbc-first] | Cata D 4.4.0; retained [1][e396] [2][e397] | Era D 1.15.2; O 3.80.0; retained [1][e398] [2][e399] [origin][e392] | H Retail D 10.2.6 / R shim PTR 12.1.5; O beta 1.60.1: shim absent; native ? [1][e391] [2][e299] [early PTR removal][lineage-item-ptr-removal] [first beta loader][lineage-forever-generic] | D 10.2.6; R shim 12.1.5 (PTR and Live) [1][e391] [2][e299] [3][e308] [early PTR removal][lineage-item-ptr-removal] |
| `GetItemSpecInfo` | D 10.2.6; R shim 12.1.5 (PTR and Live) [1][e400] [2][e299] [early PTR removal][lineage-item-ptr-removal] | D 1.15.2; retained [1][e401] [2][e402] | Era D 1.15.2; O PTR 2.5.5; retained [1][e403] [2][e404] [origin][e401] [first PTR][lineage-tbc-first] | Cata D 4.4.0; retained [1][e405] [2][e406] | Era D 1.15.2; O 3.80.0; retained [1][e407] [2][e408] [origin][e401] | H Retail D 10.2.6 / R shim PTR 12.1.5; O beta 1.60.1: shim absent; native ? [1][e400] [2][e299] [early PTR removal][lineage-item-ptr-removal] [first beta loader][lineage-forever-generic] | D 10.2.6; R shim 12.1.5 (PTR and Live) [1][e400] [2][e299] [3][e308] [early PTR removal][lineage-item-ptr-removal] |
| `IsArtifactRelicItem` | D 11.2.5; R shim 12.0.0 [1][e409] [2][e58] | ATT gated; D — / R — | ATT gated; D — / R — | ATT gated; D — / R — | ATT gated; D — / R — | ATT gated; H Retail D 11.2.5 / R shim 12.0.0; O beta 1.60.1: shim absent; native ? [1][e409] [2][e58] [first beta loader][lineage-forever-generic] | D 11.2.5; R shim 12.0.0 [1][e409] [2][e58] |
| `C_Item.GetItemLinkByGUID` | No legacy API selected; ATT fallback | No legacy API selected; ATT fallback | No legacy API selected; ATT fallback | No legacy API selected; ATT fallback | No legacy API selected; ATT fallback | No legacy API selected; ATT fallback | No legacy API selected; ATT fallback |
| `GetItemInfoInstant` (ATT `GetItemID`) | D 10.2.6; R shim 12.1.5 (PTR and Live) [1][e364] [2][e299] [early PTR removal][lineage-item-ptr-removal] | D 1.15.2; retained [1][e365] | Era D 1.15.2; O PTR 2.5.5; retained [1][e367] [origin][e365] [first PTR][lineage-tbc-first] | Cata D 4.4.0; retained [1][e369] | Era D 1.15.2; O 3.80.0; retained [1][e371] [origin][e365] | H Retail D 10.2.6 / R shim PTR 12.1.5; O beta 1.60.1: shim absent; native ? [1][e364] [2][e299] [early PTR removal][lineage-item-ptr-removal] [first beta loader][lineage-forever-generic] | D 10.2.6; R shim 12.1.5 (PTR and Live) [1][e364] [2][e299] [3][e308] [early PTR removal][lineage-item-ptr-removal] |

The nine distinct item globals cover ten ATT members: `GetItemID` uses `GetItemInfoInstant` as its fallback. Their coin/item shims originate in Retail 10.2.6, Era 1.15.2 and the Mists progression lineage at Cata 4.4.0. The matching Era implementations are already present by the first TBC Anniversary PTR and Titan exports; those builds are observations, not new deprecations. The current Classic shims require `loadDeprecationFallbacks`. Cata remains historical lineage evidence, not an additional current track.

Retail deletes both dedicated item/coin packages, including their TOCs, in 12.1.5 PTR build 69594 on September 3, 2026, before Forever's first versioned beta export. The later 12.1.5 Live build 70340 confirms the same removal. Forever carries that upstream shim history and a September 16 absence bound, not a proven local deletion date or native-global removal. [Earlier PTR deletion][lineage-item-ptr-removal], [Live deletion][e299], [First Forever loader][lineage-forever-generic].

Retail 9.0.1 switches the mission tooltip and inline hyperlink template to `C_CurrencyInfo`. The loaded TokenUI XML still calls `GetCurrencyLink` in 9.0.5 and switches in 9.1.0. Retail 12.1.0 adds a conditional legacy call in the shared hyperlink helper selected by the Mainline TOC. Forever selects the same helper. The conditional call identifies the code path that could reach the legacy global. [Tooltip before][currency-ui-old] [Tooltip after][currency-ui-new] [TokenUI before][dr-currency-token-old] [TokenUI after][dr-currency-token-new] [Retail fallback][dr-currency-retail-fallback] [Mainline loader][dr-currency-retail-fallback-toc] [Forever fallback][forever-currency-link-fallback]

Gethe dates `GetCurrencyInfo` shim removal independently in Era 1.15.9, Mists 5.5.4, and Titan 3.80.1. The first TBC Anniversary PTR already omits the Era shim from its selected loader. The old tuple calls in the inspected Classic MerchantFrame files are comments. The executable calls use `C_CurrencyInfo.GetCurrencyInfo`. The Era 1.15.4 and Cata 4.4.1 hyperlink UI changes show the source adoption independently of the aliases. [Old Era caller][currency-classic-era-old] [New Era caller][currency-classic-era-new] [Old Cata caller][currency-classic-cata-old] [New Cata caller][currency-classic-cata-new] [Era removal][e79] [Mists removal][e81] [Titan removal][e83] [First TBC loader][currency-tbc-first-loader] [Vanilla merchant caller][currency-classic-vanilla] [TBC merchant caller][currency-classic-tbc]

The six faction members share `GetFactionInfoByID`. Between the 10.2.7 and 11.0.0 Retail exports, PlayerChoice replaces that call with `C_Reputation.GetFactionDataByID` and reads its `name` field. The Classic QuestChoice caller is selected on Mists by its TOC. Era, TBC and Titan native availability stays open. [Old PlayerChoice][faction-ui-old] [New PlayerChoice][faction-ui-new] [Mists caller][e327] [Game-type selector][faction-questchoice-loader-mists]

`GetFriendshipReputation` selects only `C_GossipInfo.GetFriendshipReputation` and an ATT empty function. `GetItemLinkByGUID` uses an ATT identity fallback on clients without its preferred API; neither fallback has a Blizzard lifecycle. `IsArtifactRelicItem` is separately guarded at interface 70000 despite a current Forever namespace declaration.


### Quests, professions, specialization, spells and auras

| API or ATT-only selection | Retail | Era | TBC Anniversary | Mists | Titan Reforged | Forever | Retail PTR |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `GetTradeSkillTexture` | UI namespace switch 7.0.3; native D/R unconfirmed [history][trade-texture-new] | Native status ?; no local D/R established | Native status ?; no local D/R established | Native status ?; no local D/R established | Native status ?; no local D/R established | Native status ?; no local D/R established | Retail-lineage UI switch 7.0.3; native D/R unconfirmed [history][trade-texture-new] |
| `IsTradeSkillLinked` | UI switch 7.0.3 (PTR and Live); global D — / R — [old UI][trade-linked-old] [PTR][trade-linked-ptr] [Live][trade-linked-new] | ?; D — / R — | ?; D — / R — | UI caller; D — / R — [1][e411] | UI caller; D — / R — [1][e412] | ?; D — / R — | UI switch 7.0.3 (PTR and Live); global D — / R — [old UI][trade-linked-old] [PTR][trade-linked-ptr] [Live][trade-linked-new] |
| `GetSpecialization` | D 11.2.0 (PTR and Live); retained [first PTR][first-retail-spec-ptr] [Live][e413] [2][e414] | ?; D — / R — | ?; D — / R — | ?; D — / R — | ?; D — / R — | Shim loader excludes Camelot; no Camelot payload; native ?; local D — / R — [loader][lineage-forever-spec] | D 11.2.0 (PTR and Live); retained [first PTR][first-retail-spec-ptr] [Live][e413] [2][e415] |
| `GetNumSpecializationsForClassID` | D 11.0.5 (PTR and Live); retained [first PTR][first-retail-spec-count-ptr] [first Live][first-retail-spec-count-live] [current][live-spec-count] | D 1.15.5 (PTR and Live); R shim 1.15.8; native ? [PTR D][first-era-spec-count-ptr] [Live D][first-era-spec-count] [PTR R][era-ptr-spec-count-shim-removal] [Live loader][era-spec-count-shim-removal] [payload][era-spec-count-selected-payload] | H Era D 1.15.5 / R shim 1.15.8; O PTR 2.5.5: shim absent; native ? [first PTR][lineage-tbc-first] [loader][tbc-spec-count-loader] [payload][tbc-spec-count-first] | Cata D 4.4.1 (PTR and Live); R shim 5.5.0 (PTR and Live); native ? [PTR D][first-cata-spec-count-ptr] [Live D][first-cata-spec-count] [PTR R][mists-ptr-spec-count-shim-removal] [Live loader][mists-spec-count-shim-removal] [payload][mists-spec-count-selected-payload] | H Era D 1.15.5 / R shim 1.15.8; O 3.80.0: shim absent; native ? [first release][lineage-titan-first] [loader][titan-spec-count-loader] [payload][titan-spec-count-first] | H Retail D 11.0.5; Camelot shim inactive from checked beta; native ?; local R — [first beta][lineage-forever-spec] [current loader][dec12-forever-spec-loader] | D 11.0.5 (PTR and Live); retained [first PTR][first-retail-spec-count-ptr] [current][ptr-spec-count] |
| `GetActiveTalentGroup` | UI switch to GetActiveSpecGroup by 5.0.4; global D — / R — [old UI][talent-group-old] [new UI][talent-group-new] | D 1.15.8; retained [1][e417] [2][e418] | Era D 1.15.8; O PTR 2.5.5; retained [1][e419] [2][e420] [origin][e417] [first PTR][lineage-tbc-first] | D 5.5.0; retained [1][e421] [2][e422] | Era D 1.15.8; O 3.80.0; retained [1][e423] [2][e424] [origin][e417] | Shim loader excludes Camelot; no Camelot payload; native ?; local D — / R — [loader][lineage-forever-spec] | UI switch to GetActiveSpecGroup by 5.0.4; global D — / R — [old UI][talent-group-old] [new UI][talent-group-new] |
| `GetSpecializationInfo` | D 11.2.0 (PTR and Live); retained [first PTR][first-retail-spec-ptr] [Live][e413] [2][e425] | ?; D — / R — | ?; D — / R — | ?; D — / R — | ?; D — / R — | Shim loader excludes Camelot; no Camelot payload; native ?; local D — / R — [loader][lineage-forever-spec] | D 11.2.0 (PTR and Live); retained [first PTR][first-retail-spec-ptr] [Live][e413] [2][e426] |
| `GetSpellLink` | UI switch in 11.0.0; global D — / R — [old UI][spell-link-ui-old] [new UI][spell-link-ui-new] [guide][spell-guide-link-first] | UI caller; D — / R — [1][e429] | UI caller; D — / R — [1][e430] | UI caller; D — / R — [1][e431] | UI caller; D — / R — [1][e432] | ?; D — / R — | UI switch in 11.0.0; global D — / R — [old UI][spell-link-ui-old] [new UI][spell-link-ui-new] [guide][spell-guide-link-first] |
| `GetSpellTexture` | D 11.0.0; R shim 11.0.2 [D][dr-spell-d-live] [Last shim][e434] [R shim][e91] | UI caller; D — / R — [1][e435] | UI caller; D — / R — [1][e436] | ?; D — / R — | UI caller; D — / R — [1][e437] | H Retail D 11.0.0 / R shim 11.0.2; O beta 1.60.1: shim absent; native ? [D][dr-spell-d-live] [Last shim][e434] [R shim][e91] [first beta loader][lineage-forever-generic] | D 11.0.0; R shim 11.0.2 [D][dr-spell-d-live] [Last shim][e434] [R shim][e91] |
| `GetSpellCooldown` | D 11.0.0; R shim 11.0.2 [D][dr-spell-d-live] [Last shim][e438] [R shim][e91] | ?; D — / R — | ?; D — / R — | UI caller; D — / R — [1][e439] | ?; D — / R — | H Retail D 11.0.0 / R shim 11.0.2; O beta 1.60.1: shim absent; native ? [D][dr-spell-d-live] [Last shim][e438] [R shim][e91] [first beta loader][lineage-forever-generic] | D 11.0.0; R shim 11.0.2 [D][dr-spell-d-live] [Last shim][e438] [R shim][e91] |
| `GetSpellInfo` | D 11.0.0; R shim 11.0.2 [D][dr-spell-d-live] [Last shim][e440] [R shim][e91] | UI caller; D — / R — [1][e441] | UI caller; D — / R — [1][e442] | UI caller; D — / R — [1][e443] | UI caller; D — / R — [1][e444] | H Retail D 11.0.0 / R shim 11.0.2; O beta 1.60.1: shim absent; native ? [D][dr-spell-d-live] [Last shim][e440] [R shim][e91] [first beta loader][lineage-forever-generic] | D 11.0.0; R shim 11.0.2 [D][dr-spell-d-live] [Last shim][e440] [R shim][e91] |
| `GetSpellSubtext` | UI switch in 11.0.0; global D — / R — [old UI][spell-subtext-old] [new UI][spell-subtext-new] [guide][spell-subtext-guide] | UI switch in 1.15.4; global D — / R — [old UI][spell-subtext-era-old] [new UI][spell-subtext-era-new] | O PTR 2.5.5: namespaced UI caller; local D — / R — [caller][spell-subtext-tbc-first] | Cata UI switch in 4.4.1; global D — / R — [old UI][spell-subtext-cata-old] [new UI][spell-subtext-cata-new] | O 3.80.0: namespaced UI caller; local D — / R — [caller][spell-subtext-titan-first] | H Retail UI switch in 11.0.0; namespaced UI caller; local D — / R — [caller][spell-subtext-forever] | UI switch in 11.0.0; global D — / R — [old UI][spell-subtext-old] [new UI][spell-subtext-new] [guide][spell-subtext-guide] |
| `GetSpellRank` | Recipe UI switch in 11.0.0; global D — / R — [old UI][spell-rank-ui-old] [new UI][spell-rank-ui-new] [guide][spell-guide-rank-first] | UI caller; D — / R — [1][e447] | UI caller; D — / R — [1][e448] | UI caller; D — / R — [1][e449] | UI caller; D — / R — [1][e450] | ?; D — / R — | Recipe UI switch in 11.0.0; global D — / R — [old UI][spell-rank-ui-old] [new UI][spell-rank-ui-new] [guide][spell-guide-rank-first] |
| `IsSpellKnown` | D 11.2.0; retained [1][e413] [2][e452] [3][e453] | D 1.15.8; retained [1][e417] [2][e454] [3][e455] | Era D 1.15.8; O PTR 2.5.5; retained [1][e419] [2][e456] [3][e457] [origin][e417] [first PTR][lineage-tbc-first] | D 5.5.1; retained [1][e458] [2][e459] [3][e460] | Era D 1.15.8; O 3.80.0; retained [1][e423] [2][e461] [3][e462] [origin][e417] | Retail D 11.2.0; O beta 1.60.1; retained [first beta][lineage-forever-e463] [2][e464] [3][e465] [origin][e413] | D 11.2.0; retained [1][e413] [2][e466] [3][e467] |
| `IsSpellKnownOrOverridesKnown` | D 11.2.0; retained [1][e413] [2][e468] [3][e453] | D 1.15.8; retained [1][e417] [2][e469] [3][e455] | Era D 1.15.8; O PTR 2.5.5; retained [1][e419] [2][e470] [3][e457] [origin][e417] [first PTR][lineage-tbc-first] | D 5.5.1; retained [1][e458] [2][e471] [3][e460] | Era D 1.15.8; O 3.80.0; retained [1][e423] [2][e472] [3][e462] [origin][e417] | Retail D 11.2.0; O beta 1.60.1; retained [first beta][lineage-forever-e463] [2][e473] [3][e465] [origin][e413] | D 11.2.0; retained [1][e413] [2][e474] [3][e467] |
| `GetNumSpellTabs` | D 11.0.0; R shim 11.0.2 [D][dr-spell-d-live] [Last shim][e475] [R shim][e91] | UI caller; D — / R — [1][e476] | UI caller; D — / R — [1][e477] | UI caller; D — / R — [1][e478] | UI caller; D — / R — [1][e479] | H Retail D 11.0.0 / R shim 11.0.2; O beta 1.60.1: shim absent; native ? [D][dr-spell-d-live] [Last shim][e475] [R shim][e91] [first beta loader][lineage-forever-generic] | D 11.0.0; R shim 11.0.2 [D][dr-spell-d-live] [Last shim][e475] [R shim][e91] |
| `GetSpellTabInfo` | D 11.0.0; R shim 11.0.2 [D][dr-spell-d-live] [Last shim][e480] [R shim][e91] | UI caller; D — / R — [1][e481] | UI caller; D — / R — [1][e482] | UI caller; D — / R — [1][e483] | UI caller; D — / R — [1][e484] | H Retail D 11.0.0 / R shim 11.0.2; O beta 1.60.1: shim absent; native ? [D][dr-spell-d-live] [Last shim][e480] [R shim][e91] [first beta loader][lineage-forever-generic] | D 11.0.0; R shim 11.0.2 [D][dr-spell-d-live] [Last shim][e480] [R shim][e91] |
| `GetPlayerAuraBySpellID` | 9.2.5 hidden-aura behaviour change; C_UnitAuras declaration by 10.0.0; global D — / R — [9.2.5 note][aura-hidden-change] [declaration][aura-namespace-first-live] | ?; D — / R — | ?; D — / R — | ?; D — / R — | ?; D — / R — | ?; D — / R — | 9.2.5 hidden-aura behaviour change; C_UnitAuras declaration by 10.0.0; global D — / R — [9.2.5 note][aura-hidden-change] [declaration][aura-namespace-first-live] |
| `IsPlayerSpell` | D 11.2.0; retained [1][e413] [2][e486] [3][e453] | D 1.15.8; retained [1][e417] [2][e487] [3][e455] | Era D 1.15.8; O PTR 2.5.5; retained [1][e419] [2][e488] [3][e457] [origin][e417] [first PTR][lineage-tbc-first] | D 5.5.1; retained [1][e458] [2][e489] [3][e460] | Era D 1.15.8; O 3.80.0; retained [1][e423] [2][e490] [3][e462] [origin][e417] | Retail D 11.2.0; O beta 1.60.1; retained [first beta][lineage-forever-e463] [2][e491] [3][e465] [origin][e413] | D 11.2.0; retained [1][e413] [2][e492] [3][e467] |
| `UnitBuff` | D 10.2.5; R shim 11.0.2 [D][e493] [Last shim][e494] [R shim][e91] | D 1.15.9; retained [1][e79] [2][e495] [3][e496] | O PTR 2.5.5: deprecated shim; retained; D origin ? [1][e419] [2][e497] [3][e498] [first PTR][lineage-tbc-aura] | D 5.5.4; retained [1][e81] [2][e499] [3][e500] | D 3.80.1; retained [1][e83] [2][e501] [3][e502] | H Retail D 10.2.5 / R shim 11.0.2; O beta 1.60.1: shim files gated classic; native ? [D][e493] [Last shim][e494] [R shim][e91] [loader][lineage-forever-generic] | D 10.2.5; R shim 11.0.2 [D][e493] [Last shim][e494] [R shim][e91] |

In Retail 11.0.0, `GetSpellInfo`, `GetSpellTexture`, `GetSpellCooldown`, `GetNumSpellTabs`, and `GetSpellTabInfo` have executable Lua shims that are removed in 11.0.2. The spellbook transition guide lists the conversions for `GetSpellLink`, `GetSpellSubtext`, and `GetSpellRank` in a block comment. Adjacent 10.2.7 and 11.0.0 exports date the caller changes, and the old global D/R dates remain open. Spell links use `C_Spell.GetSpellLink` for a spell identifier and `C_SpellBook.GetSpellBookItemLink` for a spellbook slot. The recipe toast uses `C_Spell.GetSpellSkillLineAbilityRank`. [Link guide][spell-guide-link-first] [Old spellbook UI][spell-link-book-ui-old] [New spellbook UI][spell-link-book-ui-new] [Rank and subtext guide][spell-guide-rank-first]

Classic selects `Classic/Spell.lua` through its ObjectAPI TOC. The checked Era and Cata exports switch its subtext caller to `C_Spell.GetSpellSubtext` in 1.15.4 and 4.4.1. The first TBC Anniversary PTR and Titan exports already use the same caller. [Classic loader][spell-subtext-classic-loader] [Era switch][spell-subtext-era-new] [Cata switch][spell-subtext-cata-new] [First TBC caller][spell-subtext-tbc-first] [First Titan caller][spell-subtext-titan-first]

The 9.2.5 note for `GetPlayerAuraBySpellID` describes a change in which auras are returned. The 10.0.0 Lua code calls the namespaced function as early as the checked beta, and the Live export declares it. The native global D/R dates remain open. [Hidden aura change][aura-hidden-change] [Beta caller][aura-ui-beta] [Live caller][aura-ui-first-live] [Live declaration][aura-namespace-first-live]

Retail's glyph dialog switches from `GetActiveTalentGroup` to `GetActiveSpecGroup` by the 5.0.4 release tag. The prerelease source already makes that switch. Classic game-specific shims also point to `GetActiveSpecGroup`. [Previous Retail caller][talent-group-old] [Updated Retail caller][talent-group-new] [Prerelease caller][talent-group-prerelease]

Classic specialization bridges select `GetActiveTalentGroup` via the game-specific payload. Retail's Standard payload includes both profile-related aliases and checks `loadDeprecationFallbacks`. The addon allows the Classic and Standard game types and excludes Forever's Camelot game type even though its export bundles the file. `C_SpecializationInfo.GetNumSpecializationsForClassID` is declared across all eight snapshots. Profile adoption still requires checking whether the class has usable specializations on each client. [Retail shim][live-spec-count] [Retail declaration][live-spec-count-api] [Classic declaration][era-spec-count-api] [First-beta loader][lineage-forever-spec] [Current Forever loader][dec12-forever-spec-loader].

Forever's matching Retail generic loader and selected payloads lack the five retired spell shims, merchant/item-socket shims, metadata shim and InviteUnit shim. Their cells preserve Retail D and R shim under H. The first beta bounds shim absence, and native-global availability remains unknown. A comment-only spell transition guide does not provide executable aliases. [First-beta loader][lineage-forever-generic].

Both Forever UnitBuff shim definitions are in files gated `AllowLoadGameType classic`; the Mainline and Shared payloads define none. This records the source loading condition, not a native-global removal.

The Classic aura shim is game-type gated. Its rollover filename mentions 1.15.8, but blame and predecessor files date its first confirmed Era export to 1.15.9; the other track dates are separately recorded above. Files excluded by the client loader do not prove a usable fallback.

`GetTradeSkillTexture()` is a real historical global: Gethe shows it in [4.0.1][trade-texture-old] and the [last 6.2.4 UI][trade-texture-last]. The immediate [7.0.3 (22267) successor][trade-texture-new] instead calls `C_TradeSkillUI.GetTradeSkillTexture(tradeSkillID)`. This dates the UI transition, not a proven native-name removal or deprecation grace period. The comment in ATT's wrapper attributing the namespaced API to 4.0.1 conflates these two interfaces. Current Classic/Forever native-global availability and local D/R remain unconfirmed. The preferred namespaced API has Classic declarations and modern Blizzard UI callers. `C_TradeSkillUI.GetTradeSkillLineForRecipe` is still referenced by Blizzard UI despite lacking a generated declaration; it must not be classified as removed merely because the wrapper prefers `GetProfessionInfoByRecipeID`.

The quest-cache fallback, the empty profession/currency-reward fallbacks, and spell/aura empty-return functions are ATT code, with no Blizzard deprecation/removal version. Preferred API availability is listed in the native declaration matrix. The rank-era compatibility requirement remains separately documented below.

| Undocumented namespaced candidate | Tracks with selected Blizzard UI callers |
| --- | --- |
| `C_TradeSkillUI.GetTradeSkillTexture` | Retail [1][e503]; Forever [1][e504]; PTR [1][e505] |
| `C_TradeSkillUI.GetTradeSkillLineForRecipe` | Retail [1][e506]; Era [1][e507]; TBC [1][e508]; Mists [1][e509]; Titan [1][e510]; Forever [1][e511]; PTR [1][e512] |
| `C_TradeSkillUI.IsTradeSkillLinked` | Retail [1][e513]; Forever [1][e514]; PTR [1][e515] |


### Combat-log payload access

| API or ATT-only selection | Retail | Era | TBC Anniversary | Mists | Titan Reforged | Forever | Retail PTR |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `CombatLogGetCurrentEventInfo` | D 12.0.0; alias assignment present; global R — [alias][e516] [target declaration deletion][dr-combatlog-beta-declaration-r] | D 1.15.9; conditional fallback retained [1][e517] | D 2.5.6; conditional fallback retained [1][e518] | D 5.5.4; conditional fallback retained [1][e519] | D 3.80.2; conditional fallback retained [1][e520] | Retail D 12.0.0; O beta 1.60.1; alias assignment present; local R — [first beta][lineage-forever-e521] [origin][e516] | D 12.0.0; alias assignment present; global R — [alias][e516] [target declaration deletion][dr-combatlog-beta-declaration-r] |

Classic declares `C_CombatLog.GetCurrentEventInfo` with `HasRestrictions`. The adjacent 12.0.0 Retail beta exports remove the generated declaration for that target while the compatibility file continues to assign the legacy name. The Retail event declaration carries restrictions and the secure accessor is in the `SecureOnly` environment. The available evidence dates the declaration change. The legacy global's runtime result remains unverified in Retail, PTR and Forever. PR #2733 gates the adapter to Classic. Master and the current generated data still contain direct combat-log callback calls. [Classic declaration][e522] [Beta target before][dr-combatlog-beta-target] [Beta declaration deletion][dr-combatlog-beta-declaration-r] [Beta alias after][dr-combatlog-beta-alias] [Event restrictions][dr-combatlog-retail-restrictions] [Secure interface][e523]

## Current native API declarations

The [master wrapper][fresh-master-wrapper] uses **51 distinct namespaced candidates**. The matrix retains seven more from the earlier PR for comparison. `P` means a public generated declaration at the pinned build. `P*` also carries `HasRestrictions`. `?` means no public generated declaration was found. It does not establish removal. A declaration alone does not establish gameplay support, ATT registration or deprecation.

Of the 51 master candidates, each Retail and Forever snapshot declares 46, including three with restrictions. Each Classic snapshot declares 35, including two with restrictions. Across all 58 rows the totals are 52 and 41 respectively, with three restricted declarations per column. All eight snapshots declare the three new region and ruleset dependencies. Links to unchanged declarations may point to an earlier export with the same definition.

| Namespaced API | Retail | Era | TBC Anniversary | Mists | Titan Reforged | Forever | Forever PTR | Retail PTR |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `C_AddOns.GetAddOnMetadata` | [P][n1-retail] | [P][n1-era] | [P][n1-tbc] | [P][n1-mists] | [P][n1-titan] | [P][n1-forever] | [P][casc-4637015] | [P][dec10-native-1] |
| `C_BattleNet.GetGameAccountInfoByGUID` | [P][account-guid-retail] | [P][account-guid-era] | [P][account-guid-tbc] | [P][account-guid-mists] | [P][account-guid-titan] | [P][account-guid-forever] | [P][account-guid-fptr] | [P][account-guid-rptr] |
| `C_BattleNet.SendGameData` | [P][n2-retail] | [P][n2-era] | [P][n2-tbc] | [P][n2-mists] | [P][n2-titan] | [P][n2-forever] | [P][casc-4637037] | [P][dec10-native-2] |
| `C_ChatInfo.SendAddonMessage` | [P][n3-retail] | [P][n3-era] | [P][n3-tbc] | [P][n3-mists] | [P][n3-titan] | [P][n3-forever] | [P][casc-4637043] | [P][dec10-native-3] |
| `C_ChatInfo.SendChatMessage` | [P*][n4-retail] | [P*][n4-era] | [P*][n4-tbc] | [P*][n4-mists] | [P*][n4-titan] | [P*][n4-forever] | [P*][casc-4637043] | [P*][dec10-native-4] |
| `C_CombatLog.GetCurrentEventInfo` | ? | [P*][n5-era] | [P*][n5-tbc] | [P*][n5-mists] | [P*][n5-titan] | ? | ? | ? |
| `C_CurrencyInfo.GetCoinTextureString` | [P][n6-retail] | [P][n6-era] | [P][n6-tbc] | [P][n6-mists] | [P][n6-titan] | [P][n6-forever] | [P][casc-4637087] | [P][dec10-native-6] |
| `C_CurrencyInfo.GetCurrencyInfo` | [P][n7-retail] | [P][n7-era] | [P][n7-tbc] | [P][n7-mists] | [P][n7-titan] | [P][n7-forever] | [P][casc-4637087] | [P][dec10-native-7] |
| `C_CurrencyInfo.GetCurrencyLink` | [P][n8-retail] | ? | ? | ? | ? | [P][n8-forever] | [P][casc-4637087] | [P][dec10-native-8] |
| `C_GameRules.IsGameRuleActive` | [P][rule-active-retail] | [P][rule-active-era] | [P][rule-active-tbc] | [P][rule-active-mists] | [P][rule-active-titan] | [P][rule-active-forever] | [P][rule-active-fptr] | [P][rule-active-rptr] |
| `C_GameRules.IsHardcoreActive` | [P][hardcore-active-retail] | [P][hardcore-active-era] | [P][hardcore-active-tbc] | [P][hardcore-active-mists] | [P][hardcore-active-titan] | [P][hardcore-active-forever] | [P][hardcore-active-fptr] | [P][hardcore-active-rptr] |
| `C_GossipInfo.GetFriendshipReputation` | [P][n9-retail] | [P][n9-era] | [P][n9-tbc] | [P][n9-mists] | [P][n9-titan] | [P][n9-forever] | [P][casc-4637095] | [P][dec10-native-9] |
| `C_HousingCatalog.CreateCatalogSearcher` | [P][n10-retail] | [P][n10-era] | [P][n10-tbc] | [P][n10-mists] | [P][n10-titan] | [P][n10-forever] | [P][casc-6225878] | [P][dec10-native-10] |
| `C_HousingCatalog.GetCatalogEntryInfo` | [P][n11-retail] | [P][n11-era] | [P][n11-tbc] | [P][n11-mists] | [P][n11-titan] | [P][n11-forever] | [P][casc-6225878] | [P][dec10-native-11] |
| `C_Item.GetDetailedItemLevelInfo` | [P][n12-retail] | [P][n12-era] | [P][n12-tbc] | [P][n12-mists] | [P][n12-titan] | [P][n12-forever] | [P][casc-4637136] | [P][dec10-native-12] |
| `C_Item.GetItemClassInfo` | [P][n13-retail] | [P][n13-era] | [P][n13-tbc] | [P][n13-mists] | [P][n13-titan] | [P][n13-forever] | [P][casc-4637136] | [P][dec10-native-13] |
| `C_Item.GetItemCount` | [P][n14-retail] | [P][n14-era] | [P][n14-tbc] | [P][n14-mists] | [P][n14-titan] | [P][n14-forever] | [P][casc-4637136] | [P][dec10-native-14] |
| `C_Item.GetItemIDForItemInfo` | [P][n15-retail] | [P][n15-era] | [P][n15-tbc] | [P][n15-mists] | [P][n15-titan] | [P][n15-forever] | [P][casc-4637136] | [P][dec10-native-15] |
| `C_Item.GetItemIconByID` | [P][n16-retail] | [P][n16-era] | [P][n16-tbc] | [P][n16-mists] | [P][n16-titan] | [P][n16-forever] | [P][casc-4637136] | [P][dec10-native-16] |
| `C_Item.GetItemInfo` | [P][n17-retail] | [P][n17-era] | [P][n17-tbc] | [P][n17-mists] | [P][n17-titan] | [P][n17-forever] | [P][casc-4637136] | [P][dec10-native-17] |
| `C_Item.GetItemInfoInstant` | [P][n18-retail] | [P][n18-era] | [P][n18-tbc] | [P][n18-mists] | [P][n18-titan] | [P][n18-forever] | [P][casc-4637136] | [P][dec10-native-18] |
| `C_Item.GetItemLinkByGUID` | [P][n19-retail] | ? | ? | ? | ? | [P][n19-forever] | [P][casc-4637136] | [P][dec10-native-19] |
| `C_Item.GetItemSpecInfo` | [P][n20-retail] | [P][n20-era] | [P][n20-tbc] | [P][n20-mists] | [P][n20-titan] | [P][n20-forever] | [P][casc-4637136] | [P][dec10-native-20] |
| `C_Item.GetItemSpell` | [P][n21-retail] | [P][n21-era] | [P][n21-tbc] | [P][n21-mists] | [P][n21-titan] | [P][n21-forever] | [P][casc-4637136] | [P][dec10-native-21] |
| `C_Item.GetItemSubClassInfo` | [P][n22-retail] | [P][n22-era] | [P][n22-tbc] | [P][n22-mists] | [P][n22-titan] | [P][n22-forever] | [P][casc-4637136] | [P][dec10-native-22] |
| `C_ItemSocketInfo.IsArtifactRelicItem` | [P][n23-retail] | ? | ? | ? | ? | [P][n23-forever] | [P][casc-4637124] | [P][dec10-native-23] |
| `C_MerchantFrame.GetItemInfo` | [P][n24-retail] | ? | ? | ? | ? | [P][n24-forever] | [P][casc-4637139] | [P][dec10-native-24] |
| `C_MerchantFrame.GetItemLink` | ? | ? | ? | ? | ? | ? | ? | ? |
| `C_MerchantFrame.GetNumItems` | ? | ? | ? | ? | ? | ? | ? | ? |
| `C_PartyInfo.ConvertToRaid` | [P*][n27-retail] | ? | ? | ? | ? | [P*][n27-forever] | [P*][casc-4637155] | [P*][dec10-native-27] |
| `C_PartyInfo.GetLootMethod` | [P][n28-retail] | [P][n28-era] | [P][n28-tbc] | [P][n28-mists] | [P][n28-titan] | [P][n28-forever] | [P][casc-4637155] | [P][dec10-native-28] |
| `C_PartyInfo.InviteUnit` | [P][n29-retail] | [P][n29-era] | [P][n29-tbc] | [P][n29-mists] | [P][n29-titan] | [P][n29-forever] | [P][casc-4637155] | [P][dec10-native-29] |
| `C_PartyInfo.LeaveParty` | [P][n30-retail] | ? | ? | ? | ? | [P][n30-forever] | [P][casc-4637155] | [P][dec10-native-30] |
| `C_PartyInfo.SetLootMethod` | [P*][n31-retail] | [P*][n31-era] | [P*][n31-tbc] | [P*][n31-mists] | [P*][n31-titan] | [P*][n31-forever] | [P*][casc-4637155] | [P*][dec10-native-31] |
| `C_QuestLog.GetQuestRewardCurrencies` | [P][n32-retail] | ? | ? | ? | ? | [P][n32-forever] | [P][casc-4637174] | [P][dec10-native-32] |
| `C_QuestLog.IsQuestFlaggedCompletedOnAccount` | [P][n33-retail] | ? | ? | ? | ? | [P][n33-forever] | [P][casc-4637174] | [P][dec10-native-33] |
| `C_Reputation.GetFactionDataByID` | [P][n34-retail] | ? | ? | ? | ? | [P][n34-forever] | [P][casc-4637187] | [P][dec10-native-34] |
| `C_SpecializationInfo.GetNumSpecializationsForClassID` | [P][fresh-spec-count-live] | [P][fresh-spec-count-era] | [P][fresh-spec-count-tbc] | [P][fresh-spec-count-mists] | [P][fresh-spec-count-titan] | [P][fresh-spec-count-forever] | [P][casc-4637253] | [P][fresh-spec-count-ptr] |
| `C_SpecializationInfo.GetSpecialization` | [P][n35-retail] | [P][n35-era] | [P][n35-tbc] | [P][n35-mists] | [P][n35-titan] | [P][n35-forever] | [P][casc-4637253] | [P][dec10-native-35] |
| `C_SpecializationInfo.GetSpecializationInfo` | [P][n36-retail] | [P][n36-era] | [P][n36-tbc] | [P][n36-mists] | [P][n36-titan] | [P][n36-forever] | [P][casc-4637253] | [P][dec10-native-36] |
| `C_Spell.GetSpellCooldown` | [P][n37-retail] | [P][n37-era] | [P][n37-tbc] | [P][n37-mists] | [P][n37-titan] | [P][n37-forever] | [P][casc-4637244] | [P][dec10-native-37] |
| `C_Spell.GetSpellInfo` | [P][n38-retail] | [P][n38-era] | [P][n38-tbc] | [P][n38-mists] | [P][n38-titan] | [P][n38-forever] | [P][casc-4637244] | [P][dec10-native-38] |
| `C_Spell.GetSpellLink` | [P][n39-retail] | [P][n39-era] | [P][n39-tbc] | [P][n39-mists] | [P][n39-titan] | [P][n39-forever] | [P][casc-4637244] | [P][dec10-native-39] |
| `C_Spell.GetSpellName` | [P][n40-retail] | [P][n40-era] | [P][n40-tbc] | [P][n40-mists] | [P][n40-titan] | [P][n40-forever] | [P][casc-4637244] | [P][dec10-native-40] |
| `C_Spell.GetSpellSubtext` | [P][n41-retail] | [P][n41-era] | [P][n41-tbc] | [P][n41-mists] | [P][n41-titan] | [P][n41-forever] | [P][casc-4637244] | [P][dec10-native-41] |
| `C_Spell.GetSpellTexture` | [P][n42-retail] | [P][n42-era] | [P][n42-tbc] | [P][n42-mists] | [P][n42-titan] | [P][n42-forever] | [P][casc-4637244] | [P][dec10-native-42] |
| `C_SpellBook.GetNumSpellBookSkillLines` | [P][n43-retail] | ? | ? | ? | ? | [P][n43-forever] | [P][casc-4637245] | [P][dec10-native-43] |
| `C_SpellBook.GetSpellBookItemInfo` | [P][n44-retail] | ? | ? | ? | ? | [P][n44-forever] | [P][casc-4637245] | [P][dec10-native-44] |
| `C_SpellBook.GetSpellBookSkillLineInfo` | [P][n45-retail] | ? | ? | ? | ? | [P][n45-forever] | [P][casc-4637245] | [P][dec10-native-45] |
| `C_SpellBook.IsSpellInSpellBook` | [P][n46-retail] | [P][n46-era] | [P][n46-tbc] | [P][n46-mists] | [P][n46-titan] | [P][n46-forever] | [P][casc-4637245] | [P][dec10-native-46] |
| `C_SpellBook.IsSpellKnown` | [P][n47-retail] | [P][n47-era] | [P][n47-tbc] | [P][n47-mists] | [P][n47-titan] | [P][n47-forever] | [P][casc-4637245] | [P][dec10-native-47] |
| `C_TradeSkillUI.GetProfessionInfoByRecipeID` | [P][n48-retail] | ? | ? | ? | ? | [P][n48-forever] | [P][casc-4637267] | [P][dec10-native-48] |
| `C_TradeSkillUI.GetTradeSkillDisplayName` | [P][n49-retail] | [P][n49-era] | [P][n49-tbc] | [P][n49-mists] | [P][n49-titan] | [P][n49-forever] | [P][casc-4637267] | [P][dec10-native-49] |
| `C_TradeSkillUI.GetTradeSkillLineForRecipe` | ? | ? | ? | ? | ? | ? | ? | ? |
| `C_TradeSkillUI.GetTradeSkillTexture` | ? | [P][n51-era] | [P][n51-tbc] | [P][n51-mists] | [P][n51-titan] | ? | ? | ? |
| `C_TradeSkillUI.IsTradeSkillLinked` | ? | ? | ? | ? | ? | ? | ? | ? |
| `C_UnitAuras.GetBuffDataByIndex` | [P][n53-retail] | [P][n53-era] | [P][n53-tbc] | [P][n53-mists] | [P][n53-titan] | [P][n53-forever] | [P][casc-4637290] | [P][dec10-native-53] |
| `C_UnitAuras.GetPlayerAuraBySpellID` | [P][n54-retail] | [P][n54-era] | [P][n54-tbc] | [P][n54-mists] | [P][n54-titan] | [P][n54-forever] | [P][casc-4637290] | [P][dec10-native-54] |

Blizzard calls `C_TradeSkillUI.GetTradeSkillLineForRecipe` in the Live 12.1.7 and Forever recipe toasts despite the generated declaration gap. The Classic toast excerpt sits inside a commented-out block, so it supplies no active caller evidence. [Live caller][dec2-recipe-live] [Forever caller][dec2-recipe-forever].

Non-namespaced UI methods (`ChatFrameUtil`, `Settings`, `SecondsFormatterMixin`, and the dropdown framework) are covered in the lifecycle notes above. Public `C_CombatLog.GetCurrentEventInfo` has a Classic-only declaration; the Retail/PTR/Forever secure counterpart is not an addon replacement.

## Historical version checks

The comparisons below link the deprecation and removal events used in the lifecycle tables. Versions without a channel label are Live. Exact builds are listed in the [historical build appendix](#historical-build-appendix). The 10.0.0 and 11.0.0 exports predate `version.txt`, so the version and build come from the Gethe commit subjects.

### D and R evidence for compatibility definitions

| API and lineage | D evidence | R evidence |
| --- | --- | --- |
| `ConvertToRaid`, `LeaveParty` and `InviteUnit`, Retail | 8.2.5 Live loads all three aliases after 8.2.0. The 8.2.5 PTR introduces the first two before `InviteUnit`. [Live change][dr-party-d-diff] [Live aliases][dr-party-d] [First PTR pair][dr-party-leave-ptr] [PTR invite][dr-party-invite-ptr] | `R shim 9.0.1`. The first 9.0.1 export deletes the payload still loaded in 8.3.7. [Previous aliases][dr-party-last] [Deletion][e72] |
| `InviteUnit` and `GetAddOnMetadata`, Classic | Era adds metadata in 1.14.4 and invite in 1.15.3. Progression adds metadata in Wrath 3.4.2 and invite in Cata 4.4.0. Titan already carries both in its first checked 3.80.0 export. [Era metadata][e93] [Era invite][e78] [Progression metadata][e94] [Progression invite][e80] [First Titan alias][e82] | `R shim` in Era 1.15.9, Mists 5.5.4 and Titan 3.80.1. The preceding 1.15.8, 5.5.3 and 3.80.0 loaders still include both files. TBC starts with the shims absent in its observed loader. [Era before][dr-era-old-loader] [Era deletion][e79] [Mists before][dr-mists-old-loader] [Mists deletion][e81] [Titan before][dr-titan-old-loader] [Titan deletion][e83] [First TBC loader][lineage-tbc-generic] |
| `GetAddOnMetadata`, Retail | 10.1.0 adds an explicitly deprecated alias after 10.0.7. [Introduced][dr-metadata-d-diff] [Definition][dr-metadata-d] | `R shim 11.0.2`. 11.0.0 still loads the alias. The 11.0.2 replacement payload keeps another helper and drops this alias. [Last alias][e92] [Previous loader][dr-1100-loader] [Deletion][e91] [New loader][dr-1102-loader] |
| `InterfaceOptions_AddCategory` and `InterfaceOptionsFrame_OpenToCategory` | The Settings compatibility file defines the pair as deprecated in Retail 10.0.0, Era 1.14.4 and Wrath 3.4.2. [Retail definition][e172] [Loader][dr-settings-d-retail-loader] [Era definition][e175] [Loader][dr-settings-d-era-loader] [Wrath definition][e179] [Loader][dr-settings-d-wrath-loader] | `R shim` in Retail 11.0.0, Era 1.15.4 and Cata 4.4.1, where the loaded compatibility file becomes a comment-only placeholder. The first TBC, Titan and Forever exports already contain that placeholder. [Retail before](https://github.com/Gethe/wow-ui-source/blob/6b65c2922baca3db5a28fb39b69c95cef1047bec/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Deprecated.lua#L4) [Retail change][e173] [Era before][e176] [Era stub][e174] [Cata before][e180] [Cata stub][e178] |
| `UnitBuff`, Retail | 10.2.5 adds the deprecated conditional aura payload after 10.2.0. [Definition and loader added][e493] | `R shim 11.0.2`. The 11.0.0 loader still selects the payload. The later shared loader at Retail 12.1.0 selects the copied definitions only on Classic clients. [Last Retail definition][e494] [Previous loader][dr-1100-loader] [Deletion][e91] [Game-type gate][dr-unitbuff-classic-gate] |
| `GetSpellInfo`, `GetSpellCooldown`, `GetSpellTexture`, `GetNumSpellTabs` and `GetSpellTabInfo`, Retail | 11.0.0 Live includes all five. The beta and second PTR first export four of these shims and add `GetSpellTexture` later in the same version. [Live definitions][dr-spell-d-live] [Beta four][dr-spell-d-beta] [Beta texture][dr-texture-d-beta] [Second PTR four][dr-spell-d-ptr2] [Second PTR texture][dr-texture-d-ptr2] | `R shim 11.0.2` on Live. All five are still in the preceding 11.0.0 payload. The beta deletes the file in 11.0.2 and fixes its TOC in a later build of that version. The second PTR jumps from 11.0.0 to 11.0.5, where the payload is gone. [Previous Live loader][dr-1100-loader] [Live deletion][e91] [New Live loader][dr-1102-loader] [Beta deletion][dr-spell-r-beta] [Beta TOC correction][dr-spell-r-beta-loader] [Second PTR deletion][dr-spell-r-ptr2] |
| `GetMerchantItemInfo` and `IsArtifactRelicItem`, Retail | 11.0.5 adds the merchant shim after 11.0.2. 11.2.5 adds the relic shim after 11.2.0. [Merchant change][dr-merchant-d-diff] [Merchant definition][dr-merchant-d] [Relic change][dr-relic-d-diff] [Relic definition][e409] [Merchant PTR][dr-merchant-d-ptr] [Relic PTR][dr-relic-d-ptr] | `R shim 12.0.0`. 11.2.7 still loads both files. The 12.0.0 Live and beta exports drop both definitions and their old TOC entries. [Previous Live loader][dr-merchant-relic-last-loader] [Live deletion][e58] [Beta deletion][dr-merchant-relic-r-beta] |
| Coin and nine item globals | 10.2.6 includes the two dedicated deprecation packages after 10.2.5. Era 1.15.2 and Cata 4.4.0 have their own source-confirmed D dates and retain the shims in the current Classic lineages. [Retail first change][dr-coin-d-retail] [Coin alias][e298] [Item alias example][e328] [Era alias][e329] [Cata alias][e333] | `R shim 12.1.5` in the second PTR and separately in Live. Both exports delete the item and coin payloads together with their TOCs. [Last PTR loader][dr-items-last-ptr2] [PTR deletion][lineage-item-ptr-removal] [Last Live item loader][dr-items-last-live] [Last Live coin loader][dr-coin-last-live] [Live deletion][e299] |
| `GetCurrencyInfo`, Classic | Era 1.15.4 and Cata 4.4.1 add the executable alias on PTR and Live. Titan already carries the Era alias in 3.80.0. [Era PTR][dr-currency-era-ptr-d] [Era Live][e312] [Cata PTR][dr-currency-cata-ptr-d] [Cata Live][e315] [First Titan alias][e317] | `R shim` in Era 1.15.9, Mists 5.5.4 and Titan 3.80.1. Mists also shows the deletion on PTR 5.5.4. The preceding Live loaders for these lineages still select `Deprecated_4_4_1.lua`. The first TBC PTR loader already omits it. [Era before][dr-era-old-loader] [Era deletion][e79] [Mists before][dr-mists-old-loader] [Mists PTR deletion][dr-currency-mists-ptr-r] [Mists Live deletion][e81] [Titan before][dr-titan-old-loader] [Titan deletion][e83] [First TBC loader][currency-tbc-first-loader] |

The first Retail 11.0.0 spell payload announced a planned removal before release. Its Live loader still selects the definitions, so the observed Live removal is 11.0.2. The old `GetSpellInfo` shim supplies `nil` for rank. The Classic spellbook and toast callers in the lifecycle table belong to separately loaded code. [Live definitions][dr-spell-d-live] [Last Live loader][dr-1100-loader] [Live removal][e91]

Other retained deprecations include `SecondsToTime`, explicitly marked in the 10.0.0 update after the last 9.2.7 implementation, and the `UIDropDownMenu` framework, explicitly marked in Retail 11.0.0. The early 11.2.7 PTR already exports the deprecated chat aliases that appear on Live. `BNSendGameData` and `CombatLogGetCurrentEventInfo` first appear as deprecated aliases in Retail Live 12.0.0 after 11.2.7. The 12.0.0 beta already has the combat-log alias. A later beta removes its target's generated declaration while retaining the assignment. The combat-log event acquires restrictions and the secure interface declares its accessor separately. [Previous timer](https://github.com/Gethe/wow-ui-source/blob/f43c2b83f700177e6a2a215f5d7d0c0825abd636/Interface/SharedXML/TimeUtil.lua#L227) [Timer deprecation][e117] [Menu deprecation][dr-spell-d-live] [Chat PTR][lineage-chat-ptr] [Chat Live][e96] [Previous combat-log caller][dr-combatlog-old-call] [Battle.net alias][e1] [Combat-log beta alias][dr-combatlog-beta-d] [Live alias][e516] [Beta declaration deletion][dr-combatlog-beta-declaration-r] [Event restrictions][dr-combatlog-retail-restrictions] [Secure accessor][dr-combatlog-retail-secure]

### Legacy globals with incomplete D or R evidence

The local Gethe history supplies the following bounds for legacy names. The scope of each row is the indicated lineage. The per-client tables above record Classic and Forever observations separately.

| Legacy global and scope | D check | R check |
| --- | --- | --- |
| `SendAddonMessage`, Retail | `D —`. First namespaced declaration in 8.0.1 prerelease and Live. 10.2.7 supplies a return-value adapter for the namespace. [Declaration comparison][send-addon-declaration-diff] [Live declaration][send-addon-live] [Return adapter][dr-addon-contract-d] | `R —`. 11.0.2 deletes the return adapter for `C_ChatInfo.SendAddonMessage`. The namespace declaration continues. The bare name has no positive removal record. [Previous loader][dr-1100-loader] [Deletion][e91] |
| `GetLootMethod` and `SetLootMethod`, Retail and Classic | `D —` for both bare names. The Retail `C_PartyInfo` declarations appear in 11.2.0 PTR and Live. [PTR declaration diff][loot-ptr-declaration-diff] [Live getter][e68] [Live setter][e70] | `R —` for both bare names. The 8.0.1 Retail popup drops the old calls. Era 1.15.8 and Mists 5.5.1 explicitly replace them, and TBC and Titan start with those replacement callers. [Retail UI change][loot-ui-bfa] [Era replacement][era-loot-new] [Mists replacement][mists-loot-new] [First TBC caller][tbc-loot-first] [First Titan caller][titan-loot-first] |
| `GetCurrencyInfo`, Retail and Forever | `D —`. The Retail mission tooltip adopts `C_CurrencyInfo` in 9.0.1. [Last legacy caller on this route][currency-ui-old] [New caller][currency-ui-new] | `R —`. The Retail and Forever exports supply no executable legacy alias deletion or explicit native-global removal for this name. The independently dated Classic alias events are listed above. |
| `GetCurrencyLink`, all tracks | `D —`. The 9.0.1 Retail template uses the namespace. Classic still has legacy UI calls. [Template before][currency-link-ui-old] [Template after][currency-link-ui-new] [Retail declaration][e318] [Era example][e320] | `R —`. Retail TokenUI still uses the global in 9.0.5 and switches in 9.1.0. Retail 12.1.0 and Forever have a conditional legacy call in the selected hyperlink helper. [TokenUI before][dr-currency-token-old] [TokenUI after][dr-currency-token-new] [Retail fallback][dr-currency-retail-fallback] [Forever fallback][forever-currency-link-fallback] |
| `GetFactionInfoByID`, all tracks | `D —`. The 11.0.0 Retail PlayerChoice switches to `C_Reputation.GetFactionDataByID`. The Mists TOC still selects the Classic global caller. [Old Retail caller][faction-ui-old] [New Retail caller][faction-ui-new] [Mists loader][faction-questchoice-loader-mists] | `R —`. The PlayerChoice diff changes the UI route. No selected Lua shim deletion or explicit native-export removal was found. |
| `GetActiveTalentGroup`, Retail and Classic | `D —` on Retail. Its 5.0.4 glyph dialog calls `GetActiveSpecGroup`. Era 1.15.8 and Mists 5.5.0 have explicit Classic aliases to `GetActiveSpecGroup`. TBC and Titan inherit the Era alias. [Retail UI before][talent-group-old] [Retail UI after][talent-group-new] [Era deprecation][e417] [Mists deprecation][e421] | `R —` on Retail. The Classic aliases remain applicable through the pinned Classic versions. Forever's selector excludes the specialization compatibility payload. [Era alias][e418] [Mists alias][e422] [Forever loader][lineage-forever-spec] |
| `IsTradeSkillLinked` and `GetTradeSkillTexture`, Retail | `D —`. The 7.0.1 prerelease and 7.0.3 Live tradeskill UI show the namespace transition. The texture getter also changes from an open-window query to a skill-ID query. [Linked prerelease][trade-linked-prerelease] [Linked Live][trade-linked-new] [Old texture caller][trade-texture-last] [New texture caller][trade-texture-new] | `R —`. The tradeskill Lua file changes calls and does not contain an executable compatibility definition or removal of either native name. |
| `GetSpellLink`, `GetSpellSubtext` and `GetSpellRank`, Retail | `D —`. The 11.0.0 transition guide maps all three in Lua comments. The actual spellbook, object and recipe UI routes switch to the replacement functions. [Link beta guide][dr-spell-guide-link-beta] [Subtext and rank beta guide][dr-spell-guide-rank-beta] [Spellbook UI][spell-link-book-ui-new] [Object UI][spell-subtext-new] [Rank toast][spell-rank-ui-new] | `R —`. The executable 11.0.0 payload defines other spell shims, while these names are only guide entries on that deprecation route. The 11.0.2 shim deletion above applies to the five names in that row. [Executable payload][dr-spell-d-live] [11.0.2 change][e91] |
| `GetPlayerAuraBySpellID`, Retail | `D —`. The 9.2.5 note describes losing hidden-aura results. The 10.0.0 beta uses the `C_UnitAuras` name and Live declares it. [Behaviour note][aura-hidden-change] [Beta caller][aura-ui-beta] [Live declaration][aura-namespace-first-live] | `R —`. The 10.0.2 deletion drops the 9.2.5 comment file. That file does not define the global. [Comment file deletion][dr-aura-note-diff] |

## Retail 12.1.7 deprecations

The first checked 12.1.7 Live export includes `BNSetBlocked` and both Transmog aliases, also present on Forever. Retail added `BNIsSelf` later in the same patch. All four are conditional on `loadDeprecationFallbacks`. [Build history](#retail-and-retail-ptr)

| Deprecated API | Replacement | First source-confirmed definition | Current state | Master references |
| --- | --- | --- | --- | --- |
| `BNSetBlocked` | `C_BattleNet.SetBlocked` | [Retail PTR 12.1.7][ptr-bn-first]; [Forever 1.60.1][forever-bn-first] | Conditional shim retained on [Live][dec2-bn], [Retail PTR][ptr-bn-current], [Forever Live][forever-bn-current] and [Forever PTR][forever-ptr-bnet] | 0 |
| `BNIsSelf` | [`C_BattleNet.IsSelf`][bn-self-declaration] | [Retail PTR 12.2.0][dec10-ptr2-bnis-first] and [Retail Live 12.1.7][bn-self-first-live] | Conditional alias retained on [Live][bn-self-live] and [Retail PTR][dec10-ptr2-bnis]. No matching shim on the other tracks. Native R unknown. | 0 |
| `C_TransmogOutfitInfo.GetWeaponOptionsForSlot` | `C_TransmogOutfitInfo.GetOptionsForSlot` | [Retail PTR 12.1.7][ptr-transmog-first]; present by [Forever beta 1.60.1][forever-transmog-first] | Conditional alias retained on [Live][dec2-transmog], [Retail PTR][ptr-transmog-current], [Forever Live][forever-transmog-current] and [Forever PTR][forever-ptr-transmog] | 0 |
| `C_TransmogOutfitInfo.SetViewedWeaponOptionForSlot` | `C_TransmogOutfitInfo.SetViewedOptionForSlot` | [Retail PTR 12.1.7][ptr-transmog-first]; present by [Forever beta 1.60.1][forever-transmog-first] | Conditional alias retained on [Live][dec2-transmog], [Retail PTR][ptr-transmog-current], [Forever Live][forever-transmog-current] and [Forever PTR][forever-ptr-transmog] | 0 |

The Live Friends UI switches from [`BNSetBlocked` on 12.1.5][retail-bn-caller] to [`C_BattleNet.SetBlocked` on 12.1.7][dec2-bn-caller]. Classic exports still declare the two old Transmog functions and have Blizzard callers of `BNSetBlocked`. Replacement declarations are unconfirmed there. The Transmog aliases forward the new records, whose option field is `type`. [Transmog option record][ptr-transmog-structure].

The 70961-to-71138 Live comparison loses five generated function declarations. Two are the Transmog aliases above, which survive as Lua definitions. The other three are `C_CatalogShop.ConfirmHousingPurchase`, `C_PaperDollInfo.CanCursorCanGoInSlot` and `C_SecureTransfer.GetMailInfo`. ATT has zero references to all five. Their removal from generated declarations alone does not establish native removal. [Live comparison][dec2-live-range].

## Retail 12.2.0 PTR changes

The selected `ptr2` snapshot adds **117** generated function declarations and drops **14** relative to Retail Live. Comparing by namespace or owning API table and function name gives 6,681 Live declarations and 6,784 PTR declarations. Six of the missing declarations have Housing aliases and one has a Battle.net stub. Master references none of the 14 names or the legacy pet command. [Live versus PTR][retail-ptr-current-diff]

| Evidence in Retail PTR | Names and state |
| --- | --- |
| New pet command alias | `PetDefensiveMode` now forwards to `PetDefensiveAssistMode` when `loadDeprecationFallbacks` is enabled. D 12.2.0 PTR. The shim remains in the current export. Native R is unknown. [Previous file][pet-ptr-before] [Alias and guard][pet-ptr-after] [Mainline loader][dec10-ptr2-toc] [Blizzard caller][pet-ptr-caller] |
| Six conditional forwarding aliases | `C_HousingBasicMode.IsGridSnapEnabled` and `SetGridSnapEnabled` forward to `C_HousingDecor` methods with the same operation names. `IsGridVisible` and `SetGridVisible` on each of `C_HousingBasicMode` and `C_HousingExpertMode` forward to `C_HousingDecor.IsGridEnabled` and `SetGridEnabled`. Present in the first checked 12.2.0 PTR export. [Definitions][dec10-ptr2-housing] |
| One conditional failure stub | The generated `C_BattleNet.SetCustomMessage` declaration drops out. Its Lua stub returns `false`, and the deprecated `BNSetCustomMessage` calls it without returning that result. Present in the first checked 12.2.0 PTR export. [Definitions][dec10-ptr2-bnet] |
| Seven other declaration deletions | `C_Bank.ShouldUsePlayerBagsInBank`, `C_BattleNet.BNCheckBattleTagInviteToRecentAlly`, `C_HousingCustomizeMode.IsHouseExteriorDoorHovered`, `C_HousingDecor.IsGridVisible`, `C_HousingDecor.IsHouseExteriorDoorHovered`, `C_HousingDecor.SetGridVisible`, and `C_PvP.GetPVPSeasonRewardAchievementID`. Native runtime removal is unconfirmed. |

The [latest PTR update][ptr-refresh] adds 12 declarations and drops three. `C_HousingShowcase.RequestShowcaseEntries` splits into initial and additional entry requests. The FrameScript names `hassecrettag` and `secretwrapwithtag` disappear as the export adds `hasallsecretcaps`, `hasanysecretcaps` and `secretwrapwithcaps`. Master references none of the three dropped names.

An earlier PTR update added eight declarations and dropped one. `C_HousingDecor.GetCopiedDecorDyeItems` reports dyes on copied decor where `GetCopyTargetDecorDyeItems` previously described the current target. The catalog now exposes `C_HousingCatalog.GetBuyFromUIInfoForDecor` separately from the entry record. ATT uses neither dye name nor the removed `buyFromUIInfo` field. These changes require no new ATT wrapper. [PTR update][retail-ptr-update] [Previous dye lookup][ptr-dye-old] [Current dye lookup][ptr-dye-new] [Previous entry][ptr-buy-old] [Current entry][ptr-buy-new] [Purchase lookup][ptr-buy-info]

The legacy dropdown implementation used by ATT remains on Retail PTR. The 11.0.0 dropdown and spellbook transition-guide files are absent from Retail PTR. The historical guide links are preserved. [Dropdown implementation][dec10-ptr2-legacy-menu]

The following six changes affect ATT callers or wrapper design.

- `C_ChatInfo.SendAddonMessage` declares `ChatType` and an explicit `PARTY` default. `C_ChatInfo.SendChatMessage` uses `ChatType` with a `SAY` default and still describes a string argument. ATT's existing addon-message callers pass explicit channel strings. [Addon-message declaration][dec10-ptr2-addon] [Chat declaration][dec10-ptr2-chat] [ATT callers][dec10-social-call]
- Spell data is already loaded. `C_Spell.IsSpellDataCached` reports whether the spell exists, `RequestLoadSpellData` signals `SPELL_DATA_LOAD_RESULT` synchronously, and `SPELL_TEXT_UPDATE` stays registered for compatibility but no longer fires. An empty `GetSpellSubtext` means no subtext on this export. ATT has no direct dependency on those events in the scanned caller paths. The difference matters to the proposed rank resolver. [Spell data cache][dec10-ptr2-cache] [Request][dec10-ptr2-request] [Load event][dec10-ptr2-spell-event] [Text event][dec10-ptr2-text-event] [Subtext][dec10-ptr2-subtext]
- `UnitFullName` uses the name-specific secrecy predicate. ATT reads the second return as the realm component in its character identity path. Test that path under identity restrictions in Retail PTR. Static inspection has not established a runtime failure. [Retail PTR declaration][dec10-ptr2-fullname] [ATT caller][dec10-name-call]
- [`C_Spell.GetSpellTexture`][ptr-spell-icons] now declares the `Asset` capability with `Unconditional` policy for `iconID`, `originalIconID` and `conditionalIconID`. [`WOWAPI.GetSpellIcon`][att-spell-icon] binds the function directly. ATT uses the first result. The metadata alone cannot tell whether a particular icon will be secret in game.
- For secret values in tainted code, `SetTexCoord` and `SetRotation` now require the `Scalar` capability. `SetDesaturated` still requires untainted execution for secret values. The cited ATT calls pass ordinary values. [Desaturation][dec10-texture-desaturate] [Coordinates][dec10-texture-coords] [Rotation][dec10-texture-rotate] [ATT texture calls][dec10-att-texture]
- The generated `GameTooltip:SetText` declaration adds `IsProtectedFunction = true` in the first checked 12.2.0 export. Its secret-argument policy remains `AllowedWhenTainted`. The PTR's widget permission query evaluates the calling context and the specific object. Runtime behavior of ATT's shared hover helper and Windows Dynamic Style hover still needs a client check. [First PTR declaration][first-ptr-tooltip-text] [Current PTR declaration][ptr-tooltip-text] [Live declaration][live-tooltip-text] [Widget permissions][ptr-protected-widget-check] [Shared helper][att-tooltip-text] [Windows hover][att-style-tooltip-text]

## Forever 1.60.2 PTR

**The highest-priority change is secret tooltip matching.** Forever Live permits secret inputs to `C_Intl.CompareStrings` and `C_Intl.IsNormalized` from tainted code. Forever PTR requires untainted execution for both. The change affects 18 `C_Intl` functions in the generated file. ATT uses these two. [Live comparison][forever-live-intl] [Live normalization][forever-live-normalize] [PTR declarations][forever-ptr-intl]

Master uses `app.GameBuildVersion < 120107`, which still allows matching on Forever `16002`. Either the hovered name or a candidate name can be secret. If comparison fails, ATT omits the optional block for that hover. Five consecutive failures disable matching until reload. A successful comparison resets the counter. This affects the optional NPC and object paths. In-game behavior remains unverified. [Master guard][att-tooltip-compare] [Candidate names][att-tooltip-names] [Object path][att-tooltip-object] [Failure handling][dec10-secret-abort]

### Forever PTR sources and routing

The [Gethe `forever_ptr` export][v-fptr] now covers 1.60.2. Comparing [its generated API files][forever-ptr-doc-toc] with [Forever Live][forever-compare] gives 6,641 versus 6,624 functions, with 19 additions and two missing declarations. The [earlier public test snapshot](#forever) supplies historical runtime evidence only.

Master lists both `16001` and `16002`. ATT's client flags route both interface numbers to Forever. The shared `Camelot` output still uses `DataPatch` 1.60.1, so it contributes three stored legacy calls once across the two rows. [Master TOC][forever-1602-att-toc] [Client flags][forever-1602-att-flags] [Database loader][forever-1602-att-db] [Parser configuration][forever-1602-camelot-config]

### Forever PTR API findings

| Area | Source comparison and ATT impact |
| --- | --- |
| Compatibility files | All 17 deprecation TOCs and 32 Lua files match Live byte for byte. The `IsPlayerSpell` alias still requires `loadDeprecationFallbacks`. The specialization loader still selects Classic and Standard, excluding Camelot. Both `UnitBuff` definitions remain Classic-only. The combat-log alias still has no public target declaration here. No new D or R date follows from these files. [Generic loader][forever-ptr-generic] [First aura file][forever-ptr-classic-a] [Second aura file][forever-ptr-classic-b] [Chat aliases][forever-ptr-chat-shim] [Spellbook loader][forever-ptr-spell-loader] [Spell aliases][forever-ptr-spell-shim] [Specialization][forever-ptr-spec-loader] [Combat log][forever-ptr-combat] [Battle.net][forever-ptr-bnet] [Transmog][forever-ptr-transmog] |
| Character identity | `UnitFullName` and `UnitNameUnmodified` switch from `SecretWhenUnitIdentityRestricted` to `SecretWhenUnitNameIdentityRestricted`, matching `UnitName`. The return signatures stay the same. ATT reads the second `UnitFullName` result only for non-player unit tokens when regional naming is disabled. Test that branch and the regional `GetUnitName` path separately. [Live full name][forever-live-unit] [Live unmodified name][forever-live-unmodified] [PTR][forever-ptr-unit] [Name selection][att-name-selection] [Region and ruleset][region-ruleset] [Character updates][region-storage] [Realm lookup][forever-1602-att-name] |
| Chat | The only two changed function declarations among the 58 candidates are `C_ChatInfo.SendAddonMessage` and `SendChatMessage`. Both now use `ChatType` with explicit defaults of `PARTY` and `SAY` respectively. `CHAT_MSG_ADDON` appends `senderGUID` after the fields ATT reads. All eight addon sends supply a channel string. Verify `YELL` for `/attyell` using the new `C_ChatInfo.IsSendableAddonMessageType`. [PTR chat][forever-ptr-chat] [Social sends][dec10-social-call] [Yell][att-yell] [Account sync][att-sync-send] [Social receiver][att-social-receive] [Sync receiver][att-sync-receive] |
| Spellbook and ranks | `SpellBookDocumentation.lua` and `SpellDocumentation.lua` match Forever Live. The skill-line and slot readers can return nothing. Keep delayed spell-data handling on this track. [PTR spellbook][forever-ptr-book] [PTR spells][forever-ptr-spell] [Live subtext][forever-live-subtext] |
| Tooltip method | The PTR declaration of `GameTooltip:SetText` matches Forever Live and lacks the `IsProtectedFunction` flag seen on Retail PTR. [Forever PTR][forever-ptr-tooltip] [Retail PTR][ptr-tooltip-text] |
| Bank and minimap | `C_Bank.ShouldUsePlayerBagsInBank` and `MinimapFrameAPI.UpdateMouseoverAtPoint` drop out of the generated declarations. Neither is referenced on master. Native removal dates remain open. [Live bank][forever-live-bank] [PTR bank][forever-ptr-bank] [Live minimap][forever-minimap] [PTR minimap][forever-ptr-minimap] |

Forever PTR declares 52 of the 58 functions in the [native matrix](#current-native-api-declarations). The [earlier Ketho snapshot][forever-1602-build] reported 52 of the 55 names checked at that time, including three without a generated declaration. Those three are `C_TradeSkillUI.GetTradeSkillLineForRecipe`, `GetTradeSkillTexture` and `IsTradeSkillLinked`. All three already have Blizzard Lua callers on Forever Live. [Recipe][e511] [Texture][e504] [Linked profession][e514] Neither the current Gethe declarations nor the earlier runtime list includes `C_CombatLog.GetCurrentEventInfo`, `C_MerchantFrame.GetItemLink` or `C_MerchantFrame.GetNumItems` as public functions. [Trade skill names][forever-1602-tradeskill] [Global names][forever-1602-symbols]

Ketho's earlier comparison covers [1.60.1 / 71139][forever-previous-export] through [1.60.2 / 71347][forever-1602-build]. It adds 18 global API names and drops one, adds 45 FrameXML names and drops ten, replaces one widget method and adds one event. The December 16 scan found no ATT use of these changes in a Lua or XML call or event registration. Existing names with changed contracts, including the tooltip helpers above, require a source comparison. [Ketho export changes][forever-1602-symbol-diff]

## Master callers and generated outputs

### Maintained callers

These **41 invocation paths across 19 names** have Gethe-confirmed deprecation or framework evidence on at least one track. They include **39 legacy-spelled calls** and **two differently named call paths**. The totals exclude wrapper internals, generated copies and template references. The table preserves the applicable guards and client routes.

| Legacy name or family | Invocation paths | Current master use | Master source |
| --- | --- | --- | --- |
| `GetSpellInfo` | 2 | Classic class spells and profession/rank lookup | [class spells](https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Classes/Spell.lua#L254-L261), [profession](https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/UI/Windows/Tradeskills.lua#L205) |
| `IsPlayerSpell` | 6 | Spell knowledge, the guarded Human Diplomacy check and four canonical callbacks | [Spell](https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Classes/Spell.lua#L64), [Diplomacy][player-diplomacy], [Vale](https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/.contrib/.db/standard/02%20-%20Outdoor%20Zones/06%20Pandaria/Vale%20of%20Eternal%20Blossoms.lua#L24) |
| `UnitBuff` | 5 | Canonical aura callbacks; native status differs by lineage | [shared template](https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/.contrib/.db/shared/lib/Functions/Function%20Templates.lua#L32), [Standard achievements](https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/.contrib/.db/standard/11%20-%20Character/Achievements.lua#L811), [SoD achievement][nov29-sod-aura-master] |
| `CombatLogGetCurrentEventInfo` | 3 | Canonical Bloodsail callbacks; no public payload replacement on Retail/PTR/Forever | [Forever](https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/.contrib/.db/forever/zones/eastern%20kingdoms/stranglethorn%20vale.lua#L47), [SoD Bloodsail][nov29-sod-combat-master] |
| `SecondsToTime` | 2 | Remaining-time label and newer shared spell tooltip | [label](https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Modules/Color.lua#L284), [shared tooltip](https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/.contrib/.db/shared/lib/Functions/Function%20Templates.lua#L109) |
| `GetSpellCooldown` | 1 | Shared tooltip calls the legacy function only when the namespace method is unavailable | [guarded fallback](https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/.contrib/.db/shared/lib/Functions/Function%20Templates.lua#L104) |
| Eight legacy dropdown functions | 17 | SetWidth (2), SetText (3), CreateInfo (3), AddButton (3), Initialize (2), CloseDropDownMenus (2), EnableDropDown (1), DisableDropDown (1) | [shared option renderer][dec2-options-dropdown] [Windows style][dec10-windows-dropdown] |
| `InterfaceOptions_AddCategory` | 1 | Legacy registration when modern Settings registration is unavailable | [settings entry][dec2-options-entry] |
| `ChatFrame_DisplayTimePlayed` | 1 | Global hook captures the old function and conditionally delegates through that alias | [binding/hook/delegation](https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/UI/Windows/Account%20Management.lua#L26-L32) |
| `GetSpecialization` | 1 | Automatic profile selection when no instance rule selects a profile | [profile selection][profile-spec-select] |
| `GetNumSpecializationsForClassID` | 1 | Populates automatic-profile choices for the player's class | [profile choices][profile-spec-list] |
| `ChatFrame_OpenChat` | 1 | The command instruction button uses `ChatFrameUtil.OpenChat` first and falls back to this global | [legacy binding][att-open-chat-binding] [button callback][att-open-chat-callback] |
| **Total** | **41** | **39 legacy-spelled calls + 2 calls through local aliases** | |

The `ChatFrame_DisplayTimePlayed` assignment and its captured binding are separate exposures from the delegated call. The shared dropdown renderer and Windows Dynamic Style selector each use `UIDropDownMenuTemplate`. Classic Tradeskills also has two `IsTradeSkillLinked()` calls. Retail's Trade Skill UI switches callers between [6.2.4][trade-linked-old] and [7.0.3][trade-linked-new], with the namespaced call already in the [7.0.1 prerelease][trade-linked-prerelease]. Local Classic D/R dates remain open, so the two ATT calls are outside the 41-path total. The source scan also found no `getglobal` or `setglobal` calls.

Profiles also checks the old `GetSpecialization` global before generating specialization options. That check adds no invocation. Its adjacent `GetSpecializationInfoForClassID` call uses the current public global declared on all eight snapshots. [Forever PTR declaration][forever-ptr-spec-shared] [Profile choices][profile-spec-list] [Global declaration][live-spec-info-for-class]

The fresh TOC scan found five legacy globals that master still uses outside the wrapper and Blizzard still supplies through applicable shims. They are `IsPlayerSpell`, `GetSpecialization`, `GetNumSpecializationsForClassID`, `ChatFrame_OpenChat` and `ChatFrame_DisplayTimePlayed`. Both chat uses are guarded fallback routes.

The [spell helper][fresh-master-player-spell] calls `IsPlayerSpell` without a guard below interface `110200`, including Forever, where the [alias][fresh-forever-player-shim] depends on `loadDeprecationFallbacks`. The new [Diplomacy check][player-diplomacy] guards the same global. When it is missing, the calculation skips the Human racial bonus even if the character knows spell `20599`.

### Settings UI and template exposure

The Windows and Information scrollers and the shared option-section scroller retain their client-specific template choices. The standalone settings window adds a search-results scroller with the same choice. Its game settings entry opens the ATT window. The shared option renderer builds choice lists using the legacy dropdown framework, including grouped ranges and multiple selections. The Quest Chains layout option uses this shared renderer. The Mini List expansion and merge controls are checkboxes. [Settings window][dec2-settings-results] [Game settings entry][dec2-options-entry] [Shared option renderer][dec2-options-dropdown] [Interface controls][dec12-interface-controls].

The Information page now uses a searchable list with collapsible groups. Its scroller uses the same client guard as the Windows page and settings search results. The search field uses `SearchBoxTemplate`, which is still defined in the shared XML on all eight Gethe snapshots. [Information redesign][att-information-redesign], [Information scroller][att-information-scroller], [Retail search template][nov29-search-retail], [Classic search template][nov29-search-classic].

| Master path | Era, TBC Anniversary, Mists and Titan | Retail and Forever, including both PTRs |
| --- | --- | --- |
| Windows page scroller [source][att-windows-scroller] | `UIPanelScrollFrameTemplate` | `ScrollFrameTemplate` |
| Shared option-section scroller [helper][att-settings-scroller] [caller][dec2-section-scroller] | `UIPanelScrollFrameTemplate` | `ScrollFrameTemplate` |
| Information page scroller [source][att-information-scroller] | `UIPanelScrollFrameTemplate` | `ScrollFrameTemplate` |
| Settings search results [source][dec2-settings-results] | `UIPanelScrollFrameTemplate` | `ScrollFrameTemplate` |
| Shared edit box [source][att-edit-scroll] | `UIPanelScrollFrameTemplate` | `UIPanelScrollFrameTemplate` |
| Window list scrollbar [source][att-window-scrollbar] | `UIPanelScrollBarTemplate` | `UIPanelScrollBarTemplate` |

Four scrollers select the deprecated frame template only on Classic. The edit box and window scrollbar use the old templates on all tracks. The six source sites are separate from the function totals. Forever selects the modern scroller because `app.IsClassic` excludes it. `app.IsRetail` also excludes Forever in the current build flags. [Build flags][att-build-flags].

Blizzard explicitly deprecates both panel templates in `SecureScrollTemplates.xml`. The exports for all eight Gethe snapshots retain the definitions. [Retail PTR XML][dec10-ptr2-scroll] Blizzard recommends `ScrollBox` for scrollable content and `ScrollFrameTemplate` where ScrollBox is unsuitable. The table dates the XML deprecation notice and records the first checked child exports carrying it.

| Client track | Panel scroll templates (`UIPanelScrollFrameTemplate` and `UIPanelScrollBarTemplate`) | Current source |
| --- | --- | --- |
| Retail | D 10.1.0 (PTR and Live) | Retained [XML][ui-panel-scroll-retail] |
| Classic Era family | D 1.14.4 (PTR and Live) | Retained [XML][ui-panel-scroll-era] |
| TBC Anniversary | Era D 1.14.4, O 2.5.5 PTR | Retained [XML][ui-panel-scroll-tbc] |
| Mists Classic | Wrath D 3.4.2 (PTR and Live) | Retained [XML][ui-panel-scroll-mists] |
| Titan Reforged | Era D 1.14.4, O 3.80.0 | Retained [XML][ui-panel-scroll-titan] |
| Forever Live and PTR | Retail D 10.1.0, O 1.60.1 beta | Retained [Live XML][ui-panel-scroll-forever] and [PTR XML][forever-ptr-scroll] |
| Retail PTR | Retail D 10.1.0 (PTR and Live) | Retained [XML][dec10-ptr2-scroll] |

The separate preset button on the General page uses `MenuUtil.CreateContextMenu` for its click callback on master. It is still created with `UIDropDownMenuButtonScriptTemplate`. The Blizzard template instantiates the deprecated `DropDownToggleButton` intrinsic. Its inherited `OnMouseDown` calls `ToggleDropDownMenu`, and the ATT callback overrides `OnClick` only. The template adds a distinct legacy UI dependency. The selected Retail PTR still defines it. [Master preset button][fresh-master-preset] [Blizzard template][fresh-blizzard-menu-template] [Deprecated intrinsic][fresh-dropdown-button-note] [Inherited handler][fresh-blizzard-mouse-handler]

The historical Gethe notices date the change on [Retail PTR][ui-scroll-d-retail-ptr] and [Live][ui-scroll-d-retail], [Era PTR][ui-scroll-d-era-ptr] and [Live][ui-scroll-d-era], and [Wrath PTR][ui-scroll-d-wrath-ptr] and [Live][ui-scroll-d-wrath]. The matching notices are present in the first checked [TBC PTR][ui-scroll-o-tbc], [Titan][ui-scroll-o-titan] and [Forever beta][ui-scroll-o-forever] exports.

The dynamic-category reload button calls `ReloadUI()`. Gethe exports it as a Lua helper calling `C_UI.Reload()` on all eight Gethe snapshots. [Retail PTR implementation][dec10-ptr2-reload] The game entry registers with the modern Settings API when present and has one legacy registration fallback. The old settings root still references `InterfaceOptionsFramePanelContainer`. [Reload button][att-reload-button] [Settings entry][dec2-options-entry] [Settings root][dec2-settings-root].

### Stored generated calls

The counts below match both the committed databases and a fresh master Parser run. Forever Live and PTR share the three Camelot calls.

| API | All stored calls | Current output routes | Earlier PR #2733 proposal |
| --- | --- | --- | --- |
| `UnitBuff` | 78 | 53 | The shared buff template and affected achievement sources use `WOWAPI.GetBuffDataByIndex`. [Shared template][fresh-pr-shared-aura] [SoD source][fresh-pr-sod-aura] |
| `IsPlayerSpell` | 16 | 16 | The four Vale callbacks use `WOWAPI.IsPlayerSpell`. [Vale source][fresh-pr-vale] |
| `CombatLogGetCurrentEventInfo` | 5 | 5 | Bloodsail sources gate registration on DBM and the wrapper. The PR exposes the public payload path only on Classic. [Forever source][fresh-pr-bloodsail] [PR wrapper][fresh-pr-combat-wrapper] |
| `SecondsToTime` | 3 | 3 | The remaining-time template formats through `WOWAPI.SecondsToTime`. [PR template][fresh-pr-cooldown-template] |
| `GetSpellCooldown` | 3 | 3 | The remaining-time template uses the wrapper's start time and duration. [PR template][fresh-pr-cooldown-template] |
| **Total** | **105** | **80** | |

The other 25 calls are `UnitBuff` in historical Cata output. The Era client activates one dataset at a time, and each stores five calls. The existing Forever output still contains the old Bloodsail callback and the old remaining-time tooltip. Master still generates these calls from the canonical templates. Namespaced aliases such as `C_QuestLog.IsQuestFlaggedCompleted` and quoted function names are excluded from these counts. [Forever Bloodsail output][fresh-forever-bloodsail-output] [Forever cooldown output][fresh-forever-cooldown-output] [SoD achievement output][nov29-sod-aura-output] [SoD Bloodsail output][nov29-sod-combat-output]

The Lua 5.1 replay found the same callback issues in both sets of files. They are separate from the legacy API counts.

- **Era with SoD active.** The [TOC][season-ref] selects Vanilla references while the [database XML][season-xml] includes SoD categories. Five `SOD_FOR_CRAFTER` lookups returned nil. Loading the [SoD references][season-data] in the control run resolved all five and restored both Ashenvale hints.
- **Retail and Wrath outputs.** [Sporeggar][sporeggar] omits the maximum reputation argument for the Underbog tooltip. The Bloodsail tooltip [reads a limit][bloodsail-hover] that [only pre-Wrath code sets][bloodsail-limit]. Both paths raised Lua errors with the simulated reputation values.
- **Mists.** The [Crimson Pandaren Phoenix check][crimson-check] queries `128552`. The [mount record][crimson-mount] maps item `89154` to spell `129552`. Knowing that spell left the other three choices collectible in the replay.

## GetSpellInfo and rank-era compatibility

The two maintained global calls on master are on Classic paths. The earlier PR routes them through `WOWAPI.GetSpellInfo`. Its adapter reconstructs the tuple from modern results, preserves native two-argument lookups where available, and uses the spellbook API for indexed lookup elsewhere. On the modern name/rank path it constructs `name(rank)` as a spell identifier. Localized class and profession rank resolution still needs a per-client check. [PR adapter][fresh-pr-rank-adapter]

| Input form | Required behaviour |
| --- | --- |
| `GetSpellInfo(spellIDOrName)` | Preserve the legacy multiple-return contract used by ATT |
| `GetSpellInfo(slot, bookType)` | Preserve player and pet spellbook indexing |
| `GetSpellInfo(name, rank)` | Resolve the requested localized rank rather than silently selecting another rank |

The name/rank call establishes a compatibility requirement. The legacy global's behavior with a second rank string remains unverified across client tracks. A future layer should reuse ATT's rank indexes and validate class spell and profession cases. The namespaced SpellInfo record has no rank or subtext member. Classic's object API retrieves subtext separately through `C_Spell.GetSpellSubtext`. [Classic object caller][spell-subtext-era-new] [Generated subtext contract][rank-classic-subtext] [Spellbook transition guide][spell-guide-rank-first]

Master now renders Forever profession tier and specialization headers with `WOWAPI.GetSpellName(spellID)` and `WOWAPI.GetSpellSubtext(spellID)`. The header leaves its name unset while subtext is `nil` and appends nonempty rank text after trimming whitespace. This covers rendering a known spell ID. The two Classic `GetSpellInfo` call sites still need the slot/book-type and name/rank lookup contracts above. [Header callback][att-rank-header], [Wrapper][att-spell-subtext].

Master indexes database spell ranks and marks lower ranks collected when a higher rank is known. Classic runs the legacy spellbook loop under `app.IsClassic`, using `WOWAPI.GetSpellRank`, the cached database rank or adjacent spell names. Forever uses its own `C_SpellBook` route and reads database rank or numeric subtext from the highest known entry. The Forever collection path is already in master. [Classic wrapper inputs][fresh-pr-spell-calls] [Forever scan][fresh-forever-rank-scan]

The historical namespaced `C_SpellBook.GetSpellInfo(spellID)` is a third distinct interface, not another spelling of the global multiple-return API. Gethe first declares its structured `SpellInfo` result in [9.1.0 (39229)][spellbook-info-first]; the first [11.0.0 (55793) transition guide][spellbook-info-move] records the move to `C_Spell.GetSpellInfo`.

## Related contracts and exclusions

- Quest link formatting now uses an ATT-built quest hyperlink on Forever. Other routes still call `GetQuestLink` and can fall back to plain text. The pinned Blizzard UI still calls `GetQuestLink` across the eight Gethe snapshots. The source audit found no deprecation notice for the name. [ATT quest link route][nov29-quest-link], [Blizzard UI caller][nov29-quest-link-gethe].
- Housing catalog functions retain their names. Their historical bridge adapted fields such as quantity, placement totals and entry identifiers. Master still consumes the legacy contract directly. PR #2733 normalizes legacy records and uses the flat current record fields in the catalog and tooltip callbacks. The historical field/search bridge is source-confirmed in [12.0.5 (67088)][housing-contract-first] and [its searcher adapter][housing-search-first]. Their public declarations do not prove the housing system exists on each client. [Current housing contract](https://github.com/Gethe/wow-ui-source/blob/fbb18ce126862cedee284308dec404ff93fa27b1/Interface/AddOns/Blizzard_APIDocumentationGenerated/HousingCatalogUIDocumentation.lua#L125).
- C_ChatInfo.RegisterAddonMessagePrefix and C_ChatInfo.SendAddonMessage retain their current names. Their historical bridges adapted return values. The matched ATT callers ignore those returns. C_AreaPoiInfo.GetAreaPOIInfo and C_VignetteInfo.GetVignetteInfo also retain their names. ATT does not read the obsolete widgetSetID/addPaddingAboveWidgets fields on the matched paths. These are excluded from deprecated-function totals.
- Retail 12.1.7 tightened secret arguments for `C_Intl.CompareStrings` and `C_Intl.IsNormalized`, first observed on PTR 70986. Retail PTR retains the restriction. Forever Live permits the inputs, and [Forever PTR](#forever-1602-ptr) introduces the same restriction on that track. [First Retail PTR change][dec2-intl-first] [Current Retail PTR][dec10-ptr2-intl] [ATT guard][dec10-secret-guard]

- Master marks spawn and layer GUID fields as obfuscated on Forever and Retail interfaces 120107 or newer. The tooltip and Information settings suppress Alive, Spawned and Layer on those routes. This is separate from public API availability. Blizzard TOC family selectors remain visible in the exported source. Actual ATT data loading requires a client check. [ATT flag][dec10-guid-flag] [Tooltip][dec10-guid-tooltip] [Information settings][dec10-guid-setting]

- Catalyst calls `GameTooltip:GetTooltipData()` twice. The method forwards to `GetPrimaryTooltipData()`. Blizzard's 10.1.0 source already says it is planned for deprecation, and the refreshed PTR still defines it with that notice. The checked history supplies no formal D or R date. [Catalyst bonding check][fresh-catalyst-boe] [Upgrade-level check][fresh-catalyst-upgrade] [10.1.0 notice][fresh-tooltip-warning-first] [Current method][fresh-tooltip-warning-current]
- The Retail debug item harvester reads `LE_ITEM_CLASS_RECIPE`, `LE_ITEM_CLASS_MISCELLANEOUS` and `LE_ITEM_MISCELLANEOUS_MOUNT` to decide when to extract a spell ID. Retail 9.1.0 defines the compatibility constants from `Enum.ItemClass` and `Enum.ItemMiscellaneousSubclass`. The 10.0.2 export deletes that payload. Without the old constants, debug extraction can skip recipes or mounts. The count of deprecated function paths excludes these constants. [ATT harvester][fresh-debug-harvester] [Class constants][fresh-item-constant-recipe] [Mount constant][fresh-item-constant-mount] [Removal][fresh-item-constant-removal]
- `C_Spell.GetSpellCooldown` can return secret values during cooldown restrictions. On master, the [remaining-time template][active-status] uses the returned times in arithmetic, and the Titansteel Bar tooltip compares the wrapper's `startTime` with zero. The [generic callback][att-generic-cooldown] also compares the first return with zero, but no data reference selects it. Check the active paths in a restricted client. [PTR declaration][fresh-cooldown-restriction] [Cooldown fields][fresh-cooldown-fields] [Stored Titansteel tooltip][fresh-titansteel-output]

- The PTR generated declaration of `MinimapFrameAPI.UpdateMouseoverAtPoint` disappears in [12.1.7 (70892)](https://github.com/Gethe/wow-ui-source/commit/a750208e2382f24eb3d3a83939082a182420c44b), after the [immediate-parent declaration](https://github.com/Gethe/wow-ui-source/blob/e927c305f67ed6b3b460bc00d0c39055747b9119/Interface/AddOns/Blizzard_APIDocumentationGenerated/MinimapFrameAPIDocumentation.lua#L318-L328). Master has no references to this method. It was already absent in the previous Live export. This PTR declaration change has no counted ATT caller.

## Method and validation

The Git trees below identify the master sources and outputs used for this scan.

| Source tree | Master `e270543744` |
| --- | --- |
| `src` | `8bb7ca8a45dbe0d79b4cc6adabd4704168f96c3a` |
| `lib` | `2e4050ce8d33d9714794bef83dd49e4d50b787b6` |
| `.contrib/.db` | `bd662bc2c6b6ff3df8269345530b2053155c69e0` |
| `db` | `41d7bac4cdc1a48b9c2a69640b8cf5252b1adb2c` |

- Followed the TOC and XML includes. The normal route loads 181 non-generated Lua files including the default locale and root file. The `wowhack` condition excludes `Decor.lua`, leaving 180. The scan covered 4,946 tracked Lua files across runtime code, contributor data and generated outputs.
- Checked global reads with Lua 5.1 bytecode listings and traced aliases and callbacks. Of the 41 maintained invocation paths, 27 are in runtime files and 14 are in canonical callbacks. The stored Camelot calls are the [Bloodsail combat-log call][fresh-forever-bloodsail-output] and [two Mooncloth tooltip calls][fresh-forever-cooldown-output].
- Compared the 51 master candidates and seven earlier proposals against eight Gethe snapshots. Rechecked deprecation definitions and applicable loaders separately. The dated history requires an executable definition or an explicit notice and source evidence for each removal.
- All 45 master Lua 5.1 suites passed. Fourteen additional NPC and object tooltip simulations covered permitted comparisons, refusals and recovery. On `16002`, six hovers with comparisons set to fail produced five comparison attempts and no attached rows. The Retail guard skipped candidate construction on `120107` and `120200`.
- Rebuilt the eight [Parser configurations][release-config] in a temporary macOS workspace targeting .NET 10 with MiniJson. Local build adjustments handled macOS paths, framework references and console support. The run skipped release simplification. All 240 generated Lua files compiled under Lua 5.1. Replaying the reference and category loaders for each faction with simulated game APIs counted 4,979 callback bindings per faction, including 186 helpers. Of 3,865 named lookups, 35 returned nil. Five were the SoD cases above and 30 were for [pre-Cata Runecloth turn-ins][pre-cata-runecloth] across Cata, Mists and Standard. These checks used simulated inputs outside the game client.

## AI Assistance

Codex rescanned master, compared the Gethe exports, ran Lua 5.1 checks and updated both documents. In the December 16 comparison, `gpt-6.3-astra` independently checked ATT callers and Forever contracts and exercised the tooltip guard. `gpt-6-luna` verified the Git references. Earlier audit work and PR fixtures included assistance from `gpt-6.2-sol`.

## Historical build appendix

These builds identify the client exports behind the lifecycle, lineage, and version checks. The [client overview](#client-versions-scanned) lists the current snapshot for each track.

### Retail and Retail PTR

- The talent-group caller changes between checked prerelease builds `15354` and `15464`. The release comparison is 4.3.4 build `15595` and 5.0.4 build `16016`. [Prerelease caller][talent-group-prerelease] [Previous release][talent-group-old] [Updated release][talent-group-new]
- `IsTradeSkillLinked` remains a global UI call in 6.2.4 Live build `21463`. The namespaced UI call appears in 7.0.1 prerelease build `20773`, 7.0.3 PTR build `21953`, and 7.0.3 Live build `22267`. [Previous UI][trade-linked-old] [Prerelease][trade-linked-prerelease] [PTR][trade-linked-ptr] [Live][trade-linked-new] [Trade Skill texture switch][trade-texture-new]
- The first checked `C_ChatInfo.SendAddonMessage` declaration is in 8.0.1 prerelease build `26032`, after build `25976`. The Live comparison for loot UI calls is 7.3.5 build `26124` to 8.0.1 build `27101`. [Chat declaration comparison][send-addon-declaration-diff] [Loot UI comparison][loot-ui-bfa]
- 8.2.5 PTR builds `31599` and `31812` add the party aliases in two steps. Live 8.2.0 build `31429` is followed by 8.2.5 build `31921` with all three aliases. 8.3.7 build `35284` is the last Live export before the 9.0.1 deletion at `36230`. [PTR pair][dr-party-leave-ptr] [PTR invite][dr-party-invite-ptr] [Live change][dr-party-d-diff] [Last Live aliases][dr-party-last] [Removal][e72]
- 8.3.7 build `35284` and 9.0.1 build `36230` bound the checked currency UI changes. [Previous currency UI][currency-ui-old] [Updated currency UI][currency-ui-new] [Party function shim removal][e72]
- 9.0.5 build `38134` and 9.1.0 build `39229` bracket the change in TokenUI. 12.1.0 build `69214` has the conditional fallback in the loaded shared hyperlink helper. [Old TokenUI][dr-currency-token-old] [New TokenUI][dr-currency-token-new] [Later fallback][dr-currency-retail-fallback]
- 9.2.5 Live build `43903` has the hidden-aura behavior note. 10.0.0 beta build `44649` uses the namespaced aura caller. [Behavior note][aura-hidden-change] [Beta caller][aura-ui-beta]
- 9.2.7 Live build `45161` and 10.0.0 Live build `46293`. [Previous timer implementation](https://github.com/Gethe/wow-ui-source/blob/f43c2b83f700177e6a2a215f5d7d0c0825abd636/Interface/SharedXML/TimeUtil.lua#L227) [Timer deprecation][e117]
- 10.0.2 Live build `46658` deletes the file containing the 9.2.5 hidden-aura note, after 10.0.0 build `46549`. [Deletion][dr-aura-note-diff]
- 10.0.7 Live build `48892` precedes the metadata alias in 10.1.0 build `49407`. [Alias change][dr-metadata-d-diff]
- 10.1.0 PTR build `48480` and Live build `49407`. [PTR scroll templates][ui-scroll-d-retail-ptr] [Live scroll templates][ui-scroll-d-retail]
- 10.2.5 build `52902`. [Aura deprecation][e493]
- 10.2.5 Live build `53441` precedes the two coin/item shim packages in 10.2.6 build `53840`. [Package addition][dr-coin-d-retail]
- 10.2.6 Live build `54205` precedes the namespaced chat return bridge in 10.2.7 build `54577`. [Return adapter][dr-addon-contract-d]
- 10.2.7 Live build `55461` and 11.0.0 Live build `55793`. [Previous interface options](https://github.com/Gethe/wow-ui-source/blob/6b65c2922baca3db5a28fb39b69c95cef1047bec/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Deprecated.lua#L4) [Interface options removal][e173]
- 11.0.0 beta builds `54311` and `55185` show the first four spell shims and the texture addition. On the second PTR the corresponding builds are `55120` and `55185`. [Beta four][dr-spell-d-beta] [Beta texture][dr-texture-d-beta] [PTR four][dr-spell-d-ptr2] [PTR texture][dr-texture-d-ptr2]
- 11.0.0 Live build `55960` still has the spell, aura and metadata shims. 11.0.2 Live build `56110` deletes them. 11.0.2 beta builds `55763` and `55789` show the spell payload deletion and subsequent TOC correction. The second PTR jumps from 11.0.0 build `55960` to the deletion at 11.0.5 build `56487`. [Previous Live loader][dr-1100-loader] [Live removal][e91] [Beta deletion][dr-spell-r-beta] [Beta TOC correction][dr-spell-r-beta-loader] [Second PTR removal][dr-spell-r-ptr2]
- 11.0.5 PTR build `56646` and Live build `57171`. [PTR specialization count][first-retail-spec-count-ptr] [Live specialization count][first-retail-spec-count-live]
- 11.2.0 PTR build `61476` and Live build `62417` contain the specialization aliases. The loot declarations appear between PTR builds `61871` and `61981` and are present in the same Live export. [PTR specialization aliases][first-retail-spec-ptr] [Live specialization aliases][e413] [Loot declaration comparison][loot-ptr-declaration-diff] [Live loot methods][e68]
- 11.2.5 Live build `64502`. [Ordinary chat frame functions](https://github.com/Gethe/wow-ui-source/blob/639a9bbc689c4cded69085bdcd66fa22a7db8335/Interface/AddOns/Blizzard_ChatFrameBase/Mainline/ChatFrame.lua#L2132)
- 11.2.7 PTR build `63642` and Live build `64632`. [PTR chat aliases][lineage-chat-ptr] [Live chat aliases][e96]
- 11.0.2 Live build `56819` precedes the merchant shim in 11.0.5 build `57171`. 11.2.0 Live build `63305` precedes the relic shim in 11.2.5 build `63660`. The last common loader is 11.2.7 build `65299`, before the 12.0.0 Live deletion at `65459`. The merchant and relic first appear on their PTR tracks at builds `56646` and `62554`. The 12.0.0 beta deletes both shims at `63854`. [Merchant change][dr-merchant-d-diff] [Relic change][dr-relic-d-diff] [Last common loader][dr-merchant-relic-last-loader] [Deletion][e58]
- 12.0.0 beta build `63534` already has the combat-log alias. The target is still declared at `63967` and disappears from the generated list at `64124`. Live build `65459` retains the alias assignment. [Beta alias][dr-combatlog-beta-d] [Previous declaration][dr-combatlog-beta-target] [Declaration deletion][dr-combatlog-beta-declaration-r] [Live alias][e516] [Live Battle.net alias][e1]
- 12.1.5 second PTR build `69594` and Live build `70340` date the item and coin shim removals. The preceding valid exports are 12.0.7 second PTR build `68887` and 12.1.0 Live build `69933`. The later PTR build `69848` matches the Forever bootstrap UI tree. [PTR removal][lineage-item-ptr-removal] [Live removal][e299] [Bootstrap comparison][lineage-retail-bootstrap]
- 12.1.7 PTR build `70424` contains the Battle.net and Transmog aliases. The 12.1.7 Live snapshot at build `71423` has no matching `BNIsSelf` shim. [Battle.net alias][ptr-bn-first] [Transmog aliases][ptr-transmog-first] [Previous Live export](https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/version.txt#L1)
- 12.1.7 Live build `71535` first adds the [conditional `BNIsSelf` definition][bn-self-first-live] after `71423`. Build `71586` retains the [definition][bn-self-live] and [loader entry][bn-self-loader].
- 12.2.0 PTR build `71269` is the first checked export with the Housing aliases and Battle.net stub. [Build `71330`][dec10-ptr2-71330] first shows the `BNIsSelf` alias. [First export][dec10-ptr2-first] [Housing aliases][dec10-ptr2-housing] [Battle.net stub][dec10-ptr2-bnet] [First BNIsSelf definition][dec10-ptr2-bnis-first]
- 12.2.0 PTR build `71371` predates the conditional `PetDefensiveMode` alias. Build `71509` adds it to the loaded Mainline file. The dye lookup also changes between these builds. [Previous definitions][pet-ptr-before] [Current definitions][pet-ptr-after] [Loader][dec10-ptr2-toc] [Comparison][retail-ptr-update]
- 12.2.0 PTR build `71601` adds the [spell icon capabilities][ptr-spell-icons] and changes secret input requirements for [texture coordinates][dec10-texture-coords] and [rotation][dec10-texture-rotate] since [build `71509`][ptr-refresh].

### Classic Era, TBC Anniversary, and Titan Reforged

- Classic Era 1.14.4 PTR build `50252` and Live build `51001`. [PTR scroll templates][ui-scroll-d-era-ptr] [Live scroll templates][ui-scroll-d-era]
- Classic Era 1.15.3 build `55515`. [Party alias][e78]
- Era spell subtext switches between 1.15.3 build `56488` and 1.15.4 build `56738`. [Previous UI][spell-subtext-era-old] [Updated UI][spell-subtext-era-new] [Menu transition guide][e133]
- Classic Era 1.15.5 PTR build `57537` and Live build `57638`. [PTR specialization count][first-era-spec-count-ptr] [Live specialization count][first-era-spec-count]
- Classic Era 1.15.8 build `63829` records the shim changes. Build `64344` is the Era export used for the lineage comparisons. [Specialization loader][era-spec-count-shim-removal] [Chat alias][e16] [Comparison][lineage-tbc-compare]
- Era PTR 1.15.3 build `55917` precedes the currency alias in 1.15.4 build `56400`. The last Era Live loader before the currency, party and metadata shim deletions is 1.15.8 build `67156`, followed by 1.15.9 build `68808`. [PTR alias][dr-currency-era-ptr-d] [Last Live loader][dr-era-old-loader] [Live deletions][e79]
- TBC Anniversary 2.5.5 PTR build `64508`. [First public PTR][lineage-tbc-first]
- TBC Anniversary 2.5.6 build `68502`. [Battle.net definition][e5]
- Titan Reforged 3.80.0 build `64393`. [First checked export][lineage-titan-first]
- Titan Reforged 3.80.0 build `66566` still loads the currency, party and metadata definitions. 3.80.1 build `66860` deletes them. [Previous loader][dr-titan-old-loader] [Shim removals][e83] [Chat alias][e105]
- Titan Reforged 3.80.2 build `68943`. [Battle.net definition][e9]

### Mists Classic and its predecessors

- Wrath 3.4.1 build `47612`. [Timer deprecation][e123]
- Wrath 3.4.2 PTR build `49311` and Live build `50063`. [PTR scroll templates][ui-scroll-d-wrath-ptr] [Live scroll templates][ui-scroll-d-wrath]
- Cataclysm 4.4.0 build `54737`. [Party alias][e80]
- Cataclysm 4.4.1 PTR build `56859` and Live build `57294` contain the class-count alias. Spell subtext switches between the checked 4.4.0 and 4.4.1 Live exports. [PTR specialization count][first-cata-spec-count-ptr] [Live specialization count][first-cata-spec-count] [Previous subtext caller][spell-subtext-cata-old] [Updated subtext caller][spell-subtext-cata-new]
- Mists 5.5.0 PTR build `61496` and Live build `61767`. [PTR specialization loader][mists-ptr-spec-count-shim-removal] [Live specialization loader][mists-spec-count-shim-removal]
- Mists 5.5.1 build `63311`. [Chat alias][e20]
- Cata PTR 4.4.0 build `56420` precedes the currency alias in 4.4.1 build `56464`. [PTR currency alias][dr-currency-cata-ptr-d]
- Mists 5.5.3 PTR build `66382` still carries the currency shim, then 5.5.4 PTR build `67090` deletes it. 5.5.3 Live build `67509` still carries the currency, party and metadata definitions, then 5.5.4 Live build `67849` deletes them. [PTR deletion][dr-currency-mists-ptr-r] [Previous Live loader][dr-mists-old-loader] [Live deletions][e81]

### Forever

- 1.60.1 Live build `71427` retains the same Interface tree as build `71346`. [Gethe comparison][forever-live-71427-diff]
- [1.60.1 Live build `71619`][forever-refresh] keeps the generated function set from `71427`.
- 1.60.2 PTR build `71347` on `wow_classic_beta`. [Test announcement][forever-1602-announcement] [Battle.net product manifest][forever-1602-manifest] [Ketho build metadata][forever-1602-build]
- [1.60.2 PTR build `71567`][v-fptr] supplies the Gethe [API files][forever-ptr-doc-toc] and [deprecation loader][forever-ptr-generic] for the current comparison.

- 1.60.1 build `70938` has the conditional currency-link fallback in its loaded shared UI. [Fallback][forever-currency-link-fallback] [Loader][forever-currency-link-loader]
- 1.60.1 beta build `69876`. [Earliest versioned export][lineage-forever-first]
- 1.60.1 pre-launch build `70009`. [BNSetBlocked definition][forever-bn-first]

[e1]: https://github.com/Gethe/wow-ui-source/blob/e97025bc56d48bac9341aae1cc5f4ec07d17ef6e/Interface/AddOns/Blizzard_DeprecatedBattleNet/Deprecated_BattleNet.lua#L8
[e2]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_DeprecatedBattleNet/Deprecated_BattleNet.lua#L8
[e3]: https://github.com/Gethe/wow-ui-source/blob/6edfb32fe366d0759aee9749e53e549cf98da9fc/Interface/AddOns/Blizzard_DeprecatedBattleNet/Deprecated_BattleNet.lua#L8
[e4]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_DeprecatedBattleNet/Deprecated_BattleNet.lua#L8
[e5]: https://github.com/Gethe/wow-ui-source/blob/fa643dda0b6266402dceea40e90a5f7c381ad26e/Interface/AddOns/Blizzard_DeprecatedBattleNet/Deprecated_BattleNet.lua#L8
[e6]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_DeprecatedBattleNet/Deprecated_BattleNet.lua#L8
[e7]: https://github.com/Gethe/wow-ui-source/blob/6d4fe9dc25ece7871f9bdd1a747e65933d7c9e2d/Interface/AddOns/Blizzard_DeprecatedBattleNet/Deprecated_BattleNet.lua#L8
[e8]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_DeprecatedBattleNet/Deprecated_BattleNet.lua#L8
[e9]: https://github.com/Gethe/wow-ui-source/blob/fc86c0e9dcdcf6be3938fb3e2547581f509572ea/Interface/AddOns/Blizzard_DeprecatedBattleNet/Deprecated_BattleNet.lua#L8
[e10]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_DeprecatedBattleNet/Deprecated_BattleNet.lua#L8
[e11]: https://github.com/Gethe/wow-ui-source/blob/cf7fa921a8d8e8256a987f0b6f8bc3a09bd2ef24/Interface/AddOns/Blizzard_DeprecatedBattleNet/Deprecated_BattleNet.lua#L8
[e12]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_DeprecatedBattleNet/Deprecated_BattleNet.lua#L8
[e13]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_DeprecatedBattleNet/Deprecated_BattleNet.lua#L8
[e14]: https://github.com/Gethe/wow-ui-source/blob/9ad649eb770673ad5a49367396e568f394480cf0/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatInfo.lua#L8
[e15]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatInfo.lua#L8
[e16]: https://github.com/Gethe/wow-ui-source/blob/5de3826697acde236ccda485bc7deccee5a2f8ab/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatInfo.lua#L8
[e17]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatInfo.lua#L8
[e18]: https://github.com/Gethe/wow-ui-source/blob/1d85c59fd23cd1543c03dd1a15631466f8ef071a/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatInfo.lua#L8
[e19]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatInfo.lua#L8
[e20]: https://github.com/Gethe/wow-ui-source/blob/44f8dfdaeb3d12a2c145d645055b8aac7e5fdea9/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatInfo.lua#L8
[e21]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatInfo.lua#L8
[e22]: https://github.com/Gethe/wow-ui-source/blob/ff85f79b0b41af33b07303506db95e354a065cdd/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatInfo.lua#L8
[e23]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatInfo.lua#L8
[e24]: https://github.com/Gethe/wow-ui-source/blob/cf7fa921a8d8e8256a987f0b6f8bc3a09bd2ef24/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatInfo.lua#L8
[e25]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatInfo.lua#L8
[e26]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatInfo.lua#L8
[e27]: https://github.com/Gethe/wow-ui-source/blob/aaaeb7f6ee6acd55932fe5d50fe86aba20697de0/AddOns/Blizzard_APIDocumentation/ChatInfoDocumentation.lua#L114
[e29]: https://github.com/Gethe/wow-ui-source/blob/742bf9604e0009bebb9a61a4f953d2661f8b387e/Interface/AddOns/Blizzard_Deprecated/Deprecated_10_2_7.lua#L95
[e30]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_UIPanels_Game/Mainline/MerchantFrame.lua#L253
[e31]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_UIPanels_Game/Mainline/MerchantFrame.lua#L278
[e32]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_UIPanels_Game/Vanilla/MerchantFrame.lua#L163
[e33]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_UIPanels_Game/Vanilla/MerchantFrame.lua#L188
[e34]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_UIPanels_Game/TBC/MerchantFrame.lua#L166
[e35]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_UIPanels_Game/TBC/MerchantFrame.lua#L191
[e36]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_UIPanels_Game/TBC/MerchantFrame.lua#L166
[e37]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_UIPanels_Game/TBC/MerchantFrame.lua#L191
[e38]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_UIPanels_Game/TBC/MerchantFrame.lua#L166
[e39]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_UIPanels_Game/TBC/MerchantFrame.lua#L191
[e40]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_UIPanels_Game/Mainline/MerchantFrame.lua#L253
[e41]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_UIPanels_Game/Mainline/MerchantFrame.lua#L278
[e42]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_UIPanels_Game/Mainline/MerchantFrame.lua#L253
[e43]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_UIPanels_Game/Mainline/MerchantFrame.lua#L278
[e44]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_UIPanels_Game/Mainline/MerchantFrame.lua#L258
[e45]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_UIPanels_Game/Mainline/MerchantFrame.lua#L307
[e46]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_UIPanels_Game/Vanilla/MerchantFrame.lua#L168
[e47]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_UIPanels_Game/Vanilla/MerchantFrame.lua#L216
[e48]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_UIPanels_Game/TBC/MerchantFrame.lua#L171
[e49]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_UIPanels_Game/TBC/MerchantFrame.lua#L219
[e50]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_UIPanels_Game/TBC/MerchantFrame.lua#L171
[e51]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_UIPanels_Game/TBC/MerchantFrame.lua#L219
[e52]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_UIPanels_Game/TBC/MerchantFrame.lua#L171
[e53]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_UIPanels_Game/TBC/MerchantFrame.lua#L219
[e54]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_UIPanels_Game/Mainline/MerchantFrame.lua#L258
[e55]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_UIPanels_Game/Mainline/MerchantFrame.lua#L307
[e56]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_UIPanels_Game/Mainline/MerchantFrame.lua#L258
[e57]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_UIPanels_Game/Mainline/MerchantFrame.lua#L307
[e58]: https://github.com/Gethe/wow-ui-source/commit/e97025bc56d48bac9341aae1cc5f4ec07d17ef6e
[e60]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_UIPanels_Game/Vanilla/MerchantFrame.lua#L200
[e61]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_UIPanels_Game/Vanilla/MerchantFrame.lua#L586
[e62]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_UIPanels_Game/TBC/MerchantFrame.lua#L203
[e63]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_UIPanels_Game/TBC/MerchantFrame.lua#L597
[e64]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_UIPanels_Game/TBC/MerchantFrame.lua#L203
[e65]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_UIPanels_Game/TBC/MerchantFrame.lua#L597
[e66]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_UIPanels_Game/TBC/MerchantFrame.lua#L203
[e67]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_UIPanels_Game/TBC/MerchantFrame.lua#L597
[e68]: https://github.com/Gethe/wow-ui-source/blob/9ad649eb770673ad5a49367396e568f394480cf0/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L234-L243
[e70]: https://github.com/Gethe/wow-ui-source/blob/9ad649eb770673ad5a49367396e568f394480cf0/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L421-L434
[e72]: https://github.com/Gethe/wow-ui-source/commit/1cf759abedf90eaf4adaa1be3629855626c2d998
[e73]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_UnitPopup/Classic/UnitPopupButtons_Shared.lua#L491
[e74]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_UnitPopup/Classic/UnitPopupButtons_Shared.lua#L491
[e75]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_UnitPopup/Classic/UnitPopupButtons_Shared.lua#L491
[e76]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_UnitPopup/Classic/UnitPopupButtons_Shared.lua#L491
[e78]: https://github.com/Gethe/wow-ui-source/blob/3cbcb5e9ee42e5f9bd8b63ce8d59b1ad54d3a20b/Interface/AddOns/Blizzard_Deprecated/Deprecated_4_4_0.lua#L31
[e79]: https://github.com/Gethe/wow-ui-source/commit/6edfb32fe366d0759aee9749e53e549cf98da9fc
[e80]: https://github.com/Gethe/wow-ui-source/blob/ada51ee22712792d13cff1362e542ca1f759edf1/Interface/AddOns/Blizzard_Deprecated/Deprecated_4_4_0.lua#L31
[e81]: https://github.com/Gethe/wow-ui-source/commit/6d4fe9dc25ece7871f9bdd1a747e65933d7c9e2d
[e82]: https://github.com/Gethe/wow-ui-source/blob/ff85f79b0b41af33b07303506db95e354a065cdd/Interface/AddOns/Blizzard_Deprecated/Deprecated_4_4_0.lua#L31
[e83]: https://github.com/Gethe/wow-ui-source/commit/afd96906dc4a82480117614afddf738f96957ace
[e85]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_UnitPopup/Classic/UnitPopupButtons_Shared.lua#L499
[e86]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_UnitPopup/Classic/UnitPopupButtons_Shared.lua#L499
[e87]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_UnitPopup/Classic/UnitPopupButtons_Shared.lua#L499
[e88]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_UnitPopup/Classic/UnitPopupButtons_Shared.lua#L499
[e89]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_CompactRaidFrames/Mainline/Blizzard_CompactRaidFrameManager.lua#L433
[e90]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_CompactRaidFrames/Mainline/Blizzard_CompactRaidFrameManager.lua#L433
[e91]: https://github.com/Gethe/wow-ui-source/commit/afa2ff42802ff4cdb2fe8e4f9c533930c6061d4c
[e92]: https://github.com/Gethe/wow-ui-source/blob/742bf9604e0009bebb9a61a4f953d2661f8b387e/Interface/AddOns/Blizzard_Deprecated/Deprecated_10_1_0.lua#L11
[e93]: https://github.com/Gethe/wow-ui-source/blob/8681bc05e92f528c52c6a0b4ad1556688154ce71/Interface/AddOns/Blizzard_Deprecated/Deprecated_3_4_2.lua#L10
[e94]: https://github.com/Gethe/wow-ui-source/blob/3006c90fedfc06ce3fbc0c246424202eda50bbb0/Interface/AddOns/Blizzard_Deprecated/Deprecated_3_4_2.lua#L10
[e95]: https://github.com/Gethe/wow-ui-source/blob/ff85f79b0b41af33b07303506db95e354a065cdd/Interface/AddOns/Blizzard_Deprecated/Deprecated_3_4_2.lua#L10
[e96]: https://github.com/Gethe/wow-ui-source/blob/74fbbd65a807931b7a28ab31e82e94c571368398/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L43
[e97]: https://github.com/Gethe/wow-ui-source/blob/74fbbd65a807931b7a28ab31e82e94c571368398/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L66
[e98]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L43
[e99]: https://github.com/Gethe/wow-ui-source/blob/6edfb32fe366d0759aee9749e53e549cf98da9fc/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L43
[e100]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L43
[e101]: https://github.com/Gethe/wow-ui-source/blob/1d85c59fd23cd1543c03dd1a15631466f8ef071a/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L43
[e102]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L43
[e103]: https://github.com/Gethe/wow-ui-source/blob/6d4fe9dc25ece7871f9bdd1a747e65933d7c9e2d/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L43
[e104]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L43
[e105]: https://github.com/Gethe/wow-ui-source/blob/afd96906dc4a82480117614afddf738f96957ace/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L43
[e106]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L43
[e107]: https://github.com/Gethe/wow-ui-source/blob/cf7fa921a8d8e8256a987f0b6f8bc3a09bd2ef24/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L43
[e108]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L43
[e109]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L43
[e110]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L66
[e111]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L66
[e112]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L66
[e113]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L66
[e114]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L66
[e115]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L66
[e116]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L66
[e117]: https://github.com/Gethe/wow-ui-source/blob/f0084386950fe3dc31a1d61de33b364e268cf66b/Interface/SharedXML/TimeUtil.lua#L265
[e118]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_SharedXML/TimeUtil.lua#L364
[e119]: https://github.com/Gethe/wow-ui-source/blob/8681bc05e92f528c52c6a0b4ad1556688154ce71/Interface/SharedXML/TimeUtil.lua#L265-L266
[e120]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_SharedXML/TimeUtil.lua#L309
[e121]: https://github.com/Gethe/wow-ui-source/blob/1d85c59fd23cd1543c03dd1a15631466f8ef071a/Interface/AddOns/Blizzard_SharedXML/TimeUtil.lua#L308
[e122]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_SharedXML/TimeUtil.lua#L309
[e123]: https://github.com/Gethe/wow-ui-source/blob/acf102a7d64ccdb97f13961b64aabefa29c69501/Interface/SharedXML/TimeUtil.lua#L265-L266
[e124]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_SharedXML/TimeUtil.lua#L309
[e125]: https://github.com/Gethe/wow-ui-source/blob/ff85f79b0b41af33b07303506db95e354a065cdd/Interface/AddOns/Blizzard_SharedXML/TimeUtil.lua#L308
[e126]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_SharedXML/TimeUtil.lua#L309
[e127]: https://github.com/Gethe/wow-ui-source/blob/cf7fa921a8d8e8256a987f0b6f8bc3a09bd2ef24/Interface/AddOns/Blizzard_SharedXML/TimeUtil.lua#L363
[e128]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_SharedXML/TimeUtil.lua#L364
[e129]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_SharedXML/TimeUtil.lua#L364
[e130]: https://github.com/Gethe/wow-ui-source/blob/742bf9604e0009bebb9a61a4f953d2661f8b387e/Interface/AddOns/Blizzard_Deprecated/Deprecated_11_0_0.lua#L5
[e131]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_Menu/11_0_0_MenuImplementationGuide.lua#L4
[e132]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_SharedXML/Mainline/UIDropDownMenu.lua#L1378
[e133]: https://github.com/Gethe/wow-ui-source/blob/a433729bcb12b683d7853c7a7bd3eaff3d23d642/Interface/AddOns/Blizzard_Menu/11_0_0_MenuImplementationGuide.lua#L4
[e134]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_SharedXML/Classic/UIDropDownMenu.lua#L1262
[e135]: https://github.com/Gethe/wow-ui-source/blob/1d85c59fd23cd1543c03dd1a15631466f8ef071a/Interface/AddOns/Blizzard_Menu/11_0_0_MenuImplementationGuide.lua#L4
[e136]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_SharedXML/Classic/UIDropDownMenu.lua#L1262
[e137]: https://github.com/Gethe/wow-ui-source/blob/8701c9bff1da9826e0d81f5aab7c9e37a96bf227/Interface/AddOns/Blizzard_Menu/11_0_0_MenuImplementationGuide.lua#L4
[e138]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_SharedXML/Classic/UIDropDownMenu.lua#L1262
[e139]: https://github.com/Gethe/wow-ui-source/blob/ff85f79b0b41af33b07303506db95e354a065cdd/Interface/AddOns/Blizzard_Menu/11_0_0_MenuImplementationGuide.lua#L4
[e140]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_SharedXML/Classic/UIDropDownMenu.lua#L1262
[e141]: https://github.com/Gethe/wow-ui-source/blob/cf7fa921a8d8e8256a987f0b6f8bc3a09bd2ef24/Interface/AddOns/Blizzard_Menu/11_0_0_MenuImplementationGuide.lua#L4
[e142]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_SharedXML/Mainline/UIDropDownMenu.lua#L1378
[e143]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_SharedXML/Mainline/UIDropDownMenu.lua#L1378
[e144]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_SharedXML/Mainline/UIDropDownMenu.lua#L1404
[e145]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_SharedXML/Classic/UIDropDownMenu.lua#L1289
[e146]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_SharedXML/Classic/UIDropDownMenu.lua#L1289
[e147]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_SharedXML/Classic/UIDropDownMenu.lua#L1289
[e148]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_SharedXML/Classic/UIDropDownMenu.lua#L1289
[e149]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_SharedXML/Mainline/UIDropDownMenu.lua#L1404
[e150]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_SharedXML/Mainline/UIDropDownMenu.lua#L1404
[e151]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_SharedXML/Mainline/UIDropDownMenu.lua#L338
[e152]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_SharedXML/Classic/UIDropDownMenu.lua#L297
[e153]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_SharedXML/Classic/UIDropDownMenu.lua#L297
[e154]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_SharedXML/Classic/UIDropDownMenu.lua#L297
[e155]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_SharedXML/Classic/UIDropDownMenu.lua#L297
[e156]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_SharedXML/Mainline/UIDropDownMenu.lua#L338
[e157]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_SharedXML/Mainline/UIDropDownMenu.lua#L338
[e158]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_SharedXML/Mainline/UIDropDownMenu.lua#L414
[e159]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_SharedXML/Classic/UIDropDownMenu.lua#L373
[e160]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_SharedXML/Classic/UIDropDownMenu.lua#L373
[e161]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_SharedXML/Classic/UIDropDownMenu.lua#L373
[e162]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_SharedXML/Classic/UIDropDownMenu.lua#L373
[e163]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_SharedXML/Mainline/UIDropDownMenu.lua#L414
[e164]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_SharedXML/Mainline/UIDropDownMenu.lua#L414
[e165]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_SharedXML/Mainline/UIDropDownMenu.lua#L77
[e166]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_SharedXML/Classic/UIDropDownMenu.lua#L76
[e167]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_SharedXML/Classic/UIDropDownMenu.lua#L76
[e168]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_SharedXML/Classic/UIDropDownMenu.lua#L76
[e169]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_SharedXML/Classic/UIDropDownMenu.lua#L76
[e170]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_SharedXML/Mainline/UIDropDownMenu.lua#L77
[e171]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_SharedXML/Mainline/UIDropDownMenu.lua#L77
[e172]: https://github.com/Gethe/wow-ui-source/blob/f0084386950fe3dc31a1d61de33b364e268cf66b/Interface/SharedXML/Settings/Blizzard_Deprecated.lua#L4
[e173]: https://github.com/Gethe/wow-ui-source/commit/a2be406dbd035af8d82716449610aba97090ffe3
[e174]: https://github.com/Gethe/wow-ui-source/blob/a433729bcb12b683d7853c7a7bd3eaff3d23d642/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Deprecated.lua#L1
[e175]: https://github.com/Gethe/wow-ui-source/blob/8681bc05e92f528c52c6a0b4ad1556688154ce71/Interface/SharedXML/Settings/Blizzard_Deprecated.lua#L4
[e176]: https://github.com/Gethe/wow-ui-source/blob/5967c0764949a1b8ff677a2d2bd9cfc839a9eede/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Deprecated.lua#L4
[e177]: https://github.com/Gethe/wow-ui-source/blob/1d85c59fd23cd1543c03dd1a15631466f8ef071a/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Deprecated.lua#L1
[e178]: https://github.com/Gethe/wow-ui-source/blob/8701c9bff1da9826e0d81f5aab7c9e37a96bf227/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Deprecated.lua#L1
[e179]: https://github.com/Gethe/wow-ui-source/blob/3006c90fedfc06ce3fbc0c246424202eda50bbb0/Interface/SharedXML/Settings/Blizzard_Deprecated.lua#L4
[e180]: https://github.com/Gethe/wow-ui-source/blob/f59d9967cbabe80af5b289b88b651c2182e9480c/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Deprecated.lua#L4
[e181]: https://github.com/Gethe/wow-ui-source/blob/ff85f79b0b41af33b07303506db95e354a065cdd/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Deprecated.lua#L1
[e182]: https://github.com/Gethe/wow-ui-source/blob/cf7fa921a8d8e8256a987f0b6f8bc3a09bd2ef24/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Deprecated.lua#L1
[e183]: https://github.com/Gethe/wow-ui-source/blob/f0084386950fe3dc31a1d61de33b364e268cf66b/Interface/SharedXML/Settings/Blizzard_Deprecated.lua#L24
[e184]: https://github.com/Gethe/wow-ui-source/blob/8681bc05e92f528c52c6a0b4ad1556688154ce71/Interface/SharedXML/Settings/Blizzard_Deprecated.lua#L24
[e185]: https://github.com/Gethe/wow-ui-source/blob/3006c90fedfc06ce3fbc0c246424202eda50bbb0/Interface/SharedXML/Settings/Blizzard_Deprecated.lua#L24
[e186]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_ChatFrameBase/Shared/ChatFrameUtil.lua#L251
[e187]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_ChatFrameBase/Shared/ChatFrameUtil.lua#L184
[e188]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_ChatFrameBase/Shared/ChatFrameUtil.lua#L184
[e189]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_ChatFrameBase/Shared/ChatFrameUtil.lua#L184
[e190]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_ChatFrameBase/Shared/ChatFrameUtil.lua#L184
[e191]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_ChatFrameBase/Shared/ChatFrameUtil.lua#L251
[e192]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_ChatFrameBase/Shared/ChatFrameUtil.lua#L251
[e193]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_ChatFrameBase/Mainline/ChatFrameUtilOverrides.lua#L14
[e194]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_ChatFrameBase/Classic/ChatFrameUtilOverrides.lua#L1
[e195]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_ChatFrameBase/Classic/ChatFrameUtilOverrides.lua#L1
[e196]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_ChatFrameBase/Classic/ChatFrameUtilOverrides.lua#L1
[e197]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_ChatFrameBase/Classic/ChatFrameUtilOverrides.lua#L1
[e198]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_ChatFrameBase/Mainline/ChatFrameUtilOverrides.lua#L14
[e199]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_ChatFrameBase/Mainline/ChatFrameUtilOverrides.lua#L14
[e200]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_UIPanels_Game/Mainline/MerchantFrame.lua#L1052
[e201]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_UIPanels_Game/Vanilla/MerchantFrame.lua#L791
[e202]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_UIPanels_Game/TBC/MerchantFrame.lua#L855
[e203]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_UIPanels_Game/TBC/MerchantFrame.lua#L855
[e204]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_UIPanels_Game/TBC/MerchantFrame.lua#L855
[e205]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_UIPanels_Game/Mainline/MerchantFrame.lua#L1052
[e206]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_UIPanels_Game/Mainline/MerchantFrame.lua#L1052
[e207]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/FrameScriptDocumentation.lua#L97
[e208]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/FrameScriptDocumentation.lua#L78
[e209]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/FrameScriptDocumentation.lua#L78
[e210]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/FrameScriptDocumentation.lua#L78
[e211]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/FrameScriptDocumentation.lua#L78
[e212]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/FrameScriptDocumentation.lua#L97
[e213]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/FrameScriptDocumentation.lua#L97
[e214]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_Menu/DropdownButton.lua#L255
[e215]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_Menu/DropdownButton.lua#L255
[e216]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_Menu/DropdownButton.lua#L255
[e217]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_Menu/DropdownButton.lua#L255
[e218]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_Menu/DropdownButton.lua#L255
[e219]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_Menu/DropdownButton.lua#L255
[e220]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_Menu/DropdownButton.lua#L255
[e221]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_Menu/DropdownButton.lua#L275
[e222]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_Menu/DropdownButton.lua#L275
[e223]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_Menu/DropdownButton.lua#L275
[e224]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_Menu/DropdownButton.lua#L275
[e225]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_Menu/DropdownButton.lua#L275
[e226]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_Menu/DropdownButton.lua#L275
[e227]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_Menu/DropdownButton.lua#L275
[e228]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_Menu/DropdownButton.lua#L237
[e229]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_Menu/DropdownButton.lua#L237
[e230]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_Menu/DropdownButton.lua#L237
[e231]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_Menu/DropdownButton.lua#L237
[e232]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_Menu/DropdownButton.lua#L237
[e233]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_Menu/DropdownButton.lua#L237
[e234]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_Menu/DropdownButton.lua#L237
[e235]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_Menu/MenuTemplates.lua#L804
[e236]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_Menu/MenuTemplates.lua#L603
[e237]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_Menu/MenuTemplates.lua#L603
[e238]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_Menu/MenuTemplates.lua#L603
[e239]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_Menu/MenuTemplates.lua#L603
[e240]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_Menu/MenuTemplates.lua#L804
[e241]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_Menu/MenuTemplates.lua#L845
[e242]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_Menu/MenuUtil.lua#L224
[e243]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_Menu/MenuUtil.lua#L224
[e244]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_Menu/MenuUtil.lua#L224
[e245]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_Menu/MenuUtil.lua#L224
[e246]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_Menu/MenuUtil.lua#L224
[e247]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_Menu/MenuUtil.lua#L224
[e248]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_Menu/MenuUtil.lua#L224
[e249]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_SharedXML/TimeUtil.lua#L212
[e250]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_SharedXML/TimeUtil.lua#L178
[e251]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_SharedXML/TimeUtil.lua#L178
[e252]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_SharedXML/TimeUtil.lua#L178
[e253]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_SharedXML/TimeUtil.lua#L178
[e254]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_SharedXML/TimeUtil.lua#L212
[e255]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_SharedXML/TimeUtil.lua#L212
[e256]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_SharedXML/TimeUtil.lua#L101
[e257]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_SharedXML/TimeUtil.lua#L67
[e258]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_SharedXML/TimeUtil.lua#L67
[e259]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_SharedXML/TimeUtil.lua#L67
[e260]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_SharedXML/TimeUtil.lua#L67
[e261]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_SharedXML/TimeUtil.lua#L101
[e262]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_SharedXML/TimeUtil.lua#L101
[e263]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Settings.lua#L144
[e264]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Settings.lua#L143
[e265]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Settings.lua#L143
[e266]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Settings.lua#L143
[e267]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Settings.lua#L143
[e268]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Settings.lua#L144
[e269]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Settings.lua#L144
[e270]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Settings.lua#L134
[e271]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Settings.lua#L133
[e272]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Settings.lua#L133
[e273]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Settings.lua#L133
[e274]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Settings.lua#L133
[e275]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Settings.lua#L134
[e276]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Settings.lua#L134
[e277]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Settings.lua#L162
[e278]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Settings.lua#L161
[e279]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Settings.lua#L161
[e280]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Settings.lua#L161
[e281]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Settings.lua#L161
[e282]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Settings.lua#L162
[e283]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Settings.lua#L162
[e284]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Settings.lua#L166
[e285]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Settings.lua#L165
[e286]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Settings.lua#L165
[e287]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Settings.lua#L165
[e288]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Settings.lua#L165
[e289]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Settings.lua#L166
[e290]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Settings.lua#L166
[e291]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/FrameScriptDocumentation.lua#L287
[e292]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/FrameScriptDocumentation.lua#L233
[e293]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/FrameScriptDocumentation.lua#L233
[e294]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/FrameScriptDocumentation.lua#L233
[e295]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/FrameScriptDocumentation.lua#L242
[e296]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/FrameScriptDocumentation.lua#L287
[e297]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/FrameScriptDocumentation.lua#L305
[e298]: https://github.com/Gethe/wow-ui-source/blob/2ab5d546be8afbb381671c99ce8147ddc9004780/Interface/AddOns/Blizzard_DeprecatedCurrencyScript/Deprecated_CurrencyScript.lua#L11
[e299]: https://github.com/Gethe/wow-ui-source/commit/7b27d6845ca49ecb713d49f49c22d9f0fb43f3e4
[e300]: https://github.com/Gethe/wow-ui-source/blob/fbee1ffe0d1d9523b2080a4ce3efa96623e47694/Interface/AddOns/Blizzard_DeprecatedCurrencyScript/Deprecated_CurrencyScript.lua#L11
[e301]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_DeprecatedCurrencyScript/Deprecated_CurrencyScript.lua#L11
[e302]: https://github.com/Gethe/wow-ui-source/blob/1d85c59fd23cd1543c03dd1a15631466f8ef071a/Interface/AddOns/Blizzard_DeprecatedCurrencyScript/Deprecated_CurrencyScript.lua#L11
[e303]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_DeprecatedCurrencyScript/Deprecated_CurrencyScript.lua#L11
[e304]: https://github.com/Gethe/wow-ui-source/blob/1dd6c2eabedc28f0aec08516b7816bb9e1010017/Interface/AddOns/Blizzard_DeprecatedCurrencyScript/Deprecated_CurrencyScript.lua#L11
[e305]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_DeprecatedCurrencyScript/Deprecated_CurrencyScript.lua#L11
[e306]: https://github.com/Gethe/wow-ui-source/blob/ff85f79b0b41af33b07303506db95e354a065cdd/Interface/AddOns/Blizzard_DeprecatedCurrencyScript/Deprecated_CurrencyScript.lua#L11
[e307]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_DeprecatedCurrencyScript/Deprecated_CurrencyScript.lua#L11
[e308]: https://github.com/Gethe/wow-ui-source/commit/b87363e0770c2f15b1e2f154de8ad3b0cf3ea90a
[e309]: https://github.com/Gethe/wow-ui-source/blob/1cf759abedf90eaf4adaa1be3629855626c2d998/AddOns/Blizzard_APIDocumentation/CurrencyInfoDocumentation.lua#L102
[e311]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_UIPanels_Game/Vanilla/MerchantFrame.lua#L803
[e312]: https://github.com/Gethe/wow-ui-source/blob/a433729bcb12b683d7853c7a7bd3eaff3d23d642/Interface/AddOns/Blizzard_Deprecated/Deprecated_4_4_1.lua#L11
[e313]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_UIPanels_Game/TBC/MerchantFrame.lua#L867
[e314]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_UIPanels_Game/TBC/MerchantFrame.lua#L867
[e315]: https://github.com/Gethe/wow-ui-source/blob/8701c9bff1da9826e0d81f5aab7c9e37a96bf227/Interface/AddOns/Blizzard_Deprecated/Deprecated_4_4_1.lua#L11
[e316]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_UIPanels_Game/TBC/MerchantFrame.lua#L867
[e317]: https://github.com/Gethe/wow-ui-source/blob/ff85f79b0b41af33b07303506db95e354a065cdd/Interface/AddOns/Blizzard_Deprecated/Deprecated_4_4_1.lua#L11
[e318]: https://github.com/Gethe/wow-ui-source/blob/1cf759abedf90eaf4adaa1be3629855626c2d998/AddOns/Blizzard_APIDocumentation/CurrencyInfoDocumentation.lua#L130
[e320]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_UIPanelTemplates/Classic/UIPanelTemplates.lua#L204
[e321]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_UIPanelTemplates/Classic/UIPanelTemplates.lua#L204
[e322]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_UIPanelTemplates/Classic/UIPanelTemplates.lua#L204
[e323]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_UIPanelTemplates/Classic/UIPanelTemplates.lua#L204
[e324]: https://github.com/Gethe/wow-ui-source/blob/a2be406dbd035af8d82716449610aba97090ffe3/Interface/AddOns/Blizzard_APIDocumentationGenerated/ReputationInfoDocumentation.lua#L45
[e327]: https://github.com/Gethe/wow-ui-source/blob/e5d9b3a22c3f0f6f41ebac0e454f4969594261cf/Interface/AddOns/Blizzard_QuestChoice/Blizzard_QuestChoice.lua#L141-L147
[e328]: https://github.com/Gethe/wow-ui-source/blob/2ab5d546be8afbb381671c99ce8147ddc9004780/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L46
[e329]: https://github.com/Gethe/wow-ui-source/blob/fbee1ffe0d1d9523b2080a4ce3efa96623e47694/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L46
[e330]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L46
[e331]: https://github.com/Gethe/wow-ui-source/blob/1d85c59fd23cd1543c03dd1a15631466f8ef071a/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L46
[e332]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L46
[e333]: https://github.com/Gethe/wow-ui-source/blob/1dd6c2eabedc28f0aec08516b7816bb9e1010017/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L46
[e334]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L46
[e335]: https://github.com/Gethe/wow-ui-source/blob/ff85f79b0b41af33b07303506db95e354a065cdd/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L46
[e336]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L46
[e337]: https://github.com/Gethe/wow-ui-source/blob/2ab5d546be8afbb381671c99ce8147ddc9004780/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L30
[e338]: https://github.com/Gethe/wow-ui-source/blob/fbee1ffe0d1d9523b2080a4ce3efa96623e47694/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L30
[e339]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L30
[e340]: https://github.com/Gethe/wow-ui-source/blob/1d85c59fd23cd1543c03dd1a15631466f8ef071a/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L30
[e341]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L30
[e342]: https://github.com/Gethe/wow-ui-source/blob/1dd6c2eabedc28f0aec08516b7816bb9e1010017/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L30
[e343]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L30
[e344]: https://github.com/Gethe/wow-ui-source/blob/ff85f79b0b41af33b07303506db95e354a065cdd/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L30
[e345]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L30
[e346]: https://github.com/Gethe/wow-ui-source/blob/2ab5d546be8afbb381671c99ce8147ddc9004780/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L48
[e347]: https://github.com/Gethe/wow-ui-source/blob/fbee1ffe0d1d9523b2080a4ce3efa96623e47694/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L48
[e348]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L48
[e349]: https://github.com/Gethe/wow-ui-source/blob/1d85c59fd23cd1543c03dd1a15631466f8ef071a/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L48
[e350]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L48
[e351]: https://github.com/Gethe/wow-ui-source/blob/1dd6c2eabedc28f0aec08516b7816bb9e1010017/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L48
[e352]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L48
[e353]: https://github.com/Gethe/wow-ui-source/blob/ff85f79b0b41af33b07303506db95e354a065cdd/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L48
[e354]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L48
[e355]: https://github.com/Gethe/wow-ui-source/blob/2ab5d546be8afbb381671c99ce8147ddc9004780/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L16
[e356]: https://github.com/Gethe/wow-ui-source/blob/fbee1ffe0d1d9523b2080a4ce3efa96623e47694/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L16
[e357]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L16
[e358]: https://github.com/Gethe/wow-ui-source/blob/1d85c59fd23cd1543c03dd1a15631466f8ef071a/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L16
[e359]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L16
[e360]: https://github.com/Gethe/wow-ui-source/blob/1dd6c2eabedc28f0aec08516b7816bb9e1010017/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L16
[e361]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L16
[e362]: https://github.com/Gethe/wow-ui-source/blob/ff85f79b0b41af33b07303506db95e354a065cdd/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L16
[e363]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L16
[e364]: https://github.com/Gethe/wow-ui-source/blob/2ab5d546be8afbb381671c99ce8147ddc9004780/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L10
[e365]: https://github.com/Gethe/wow-ui-source/blob/fbee1ffe0d1d9523b2080a4ce3efa96623e47694/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L10
[e366]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L10
[e367]: https://github.com/Gethe/wow-ui-source/blob/1d85c59fd23cd1543c03dd1a15631466f8ef071a/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L10
[e368]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L10
[e369]: https://github.com/Gethe/wow-ui-source/blob/1dd6c2eabedc28f0aec08516b7816bb9e1010017/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L10
[e370]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L10
[e371]: https://github.com/Gethe/wow-ui-source/blob/ff85f79b0b41af33b07303506db95e354a065cdd/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L10
[e372]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L10
[e373]: https://github.com/Gethe/wow-ui-source/blob/2ab5d546be8afbb381671c99ce8147ddc9004780/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L42
[e374]: https://github.com/Gethe/wow-ui-source/blob/fbee1ffe0d1d9523b2080a4ce3efa96623e47694/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L42
[e375]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L42
[e376]: https://github.com/Gethe/wow-ui-source/blob/1d85c59fd23cd1543c03dd1a15631466f8ef071a/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L42
[e377]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L42
[e378]: https://github.com/Gethe/wow-ui-source/blob/1dd6c2eabedc28f0aec08516b7816bb9e1010017/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L42
[e379]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L42
[e380]: https://github.com/Gethe/wow-ui-source/blob/ff85f79b0b41af33b07303506db95e354a065cdd/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L42
[e381]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L42
[e382]: https://github.com/Gethe/wow-ui-source/blob/2ab5d546be8afbb381671c99ce8147ddc9004780/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L18
[e383]: https://github.com/Gethe/wow-ui-source/blob/fbee1ffe0d1d9523b2080a4ce3efa96623e47694/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L18
[e384]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L18
[e385]: https://github.com/Gethe/wow-ui-source/blob/1d85c59fd23cd1543c03dd1a15631466f8ef071a/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L18
[e386]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L18
[e387]: https://github.com/Gethe/wow-ui-source/blob/1dd6c2eabedc28f0aec08516b7816bb9e1010017/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L18
[e388]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L18
[e389]: https://github.com/Gethe/wow-ui-source/blob/ff85f79b0b41af33b07303506db95e354a065cdd/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L18
[e390]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L18
[e391]: https://github.com/Gethe/wow-ui-source/blob/2ab5d546be8afbb381671c99ce8147ddc9004780/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L43
[e392]: https://github.com/Gethe/wow-ui-source/blob/fbee1ffe0d1d9523b2080a4ce3efa96623e47694/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L43
[e393]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L43
[e394]: https://github.com/Gethe/wow-ui-source/blob/1d85c59fd23cd1543c03dd1a15631466f8ef071a/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L43
[e395]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L43
[e396]: https://github.com/Gethe/wow-ui-source/blob/1dd6c2eabedc28f0aec08516b7816bb9e1010017/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L43
[e397]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L43
[e398]: https://github.com/Gethe/wow-ui-source/blob/ff85f79b0b41af33b07303506db95e354a065cdd/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L43
[e399]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L43
[e400]: https://github.com/Gethe/wow-ui-source/blob/2ab5d546be8afbb381671c99ce8147ddc9004780/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L44
[e401]: https://github.com/Gethe/wow-ui-source/blob/fbee1ffe0d1d9523b2080a4ce3efa96623e47694/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L44
[e402]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L44
[e403]: https://github.com/Gethe/wow-ui-source/blob/1d85c59fd23cd1543c03dd1a15631466f8ef071a/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L44
[e404]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L44
[e405]: https://github.com/Gethe/wow-ui-source/blob/1dd6c2eabedc28f0aec08516b7816bb9e1010017/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L44
[e406]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L44
[e407]: https://github.com/Gethe/wow-ui-source/blob/ff85f79b0b41af33b07303506db95e354a065cdd/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L44
[e408]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_DeprecatedItemScript/Deprecated_ItemScript.lua#L44
[e409]: https://github.com/Gethe/wow-ui-source/blob/2d236a6c436878b20405013cd6dfcfcca0dbec1c/Interface/AddOns/Blizzard_Deprecated/Deprecated_11_2_5.lua#L17
[e411]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_TradeSkillUI/Mists/Blizzard_TradeSkillUI.lua#L234
[e412]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_TradeSkillUI/Wrath/Blizzard_TradeSkillUI.lua#L189
[e413]: https://github.com/Gethe/wow-ui-source/commit/9ad649eb770673ad5a49367396e568f394480cf0
[e414]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_DeprecatedSpecialization/Deprecated_Specialization_Standard.lua#L16
[e415]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_DeprecatedSpecialization/Deprecated_Specialization_Standard.lua#L16
[e417]: https://github.com/Gethe/wow-ui-source/commit/5de3826697acde236ccda485bc7deccee5a2f8ab
[e418]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_DeprecatedSpecialization/Deprecated_Specialization_Vanilla.lua#L21
[e419]: https://github.com/Gethe/wow-ui-source/commit/1d85c59fd23cd1543c03dd1a15631466f8ef071a
[e420]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_DeprecatedSpecialization/Deprecated_Specialization_TBC.lua#L21
[e421]: https://github.com/Gethe/wow-ui-source/commit/f6321eafdaec9621fb6287ac7f016925fc83fdd7
[e422]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_DeprecatedSpecialization/Deprecated_Specialization_Mists.lua#L30
[e423]: https://github.com/Gethe/wow-ui-source/commit/ff85f79b0b41af33b07303506db95e354a065cdd
[e424]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_DeprecatedSpecialization/Deprecated_Specialization_Wrath.lua#L21
[e425]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_DeprecatedSpecialization/Deprecated_Specialization_Standard.lua#L13
[e426]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_DeprecatedSpecialization/Deprecated_Specialization_Standard.lua#L13
[e428]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_Deprecated/11_0_0_SpellBookAPITransitionGuide.lua#L27
[e429]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_UIPanels_Game/Vanilla/QuestInfo.lua#L1036
[e430]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_UIPanels_Game/TBC/QuestInfo.lua#L1034
[e431]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_UIPanels_Game/Cata/QuestLogFrame.lua#L555
[e432]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_UIPanels_Game/Wrath/QuestInfo.lua#L1066
[e433]: https://github.com/Gethe/wow-ui-source/blob/81c2cff54a92038df52e6fa5b5ddb3e3857dc4a8/Interface/AddOns/Blizzard_Deprecated/11_0_0_SpellBookAPITransitionGuide.lua#L27
[e434]: https://github.com/Gethe/wow-ui-source/blob/742bf9604e0009bebb9a61a4f953d2661f8b387e/Interface/AddOns/Blizzard_Deprecated/Deprecated_11_0_0.lua#L53
[e435]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_UIPanels_Game/Vanilla/SpellBookFrame.lua#L232
[e436]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_UIPanels_Game/Vanilla/SpellBookFrame.lua#L232
[e437]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_UIPanels_Game/Vanilla/SpellBookFrame.lua#L232
[e438]: https://github.com/Gethe/wow-ui-source/blob/742bf9604e0009bebb9a61a4f953d2661f8b387e/Interface/AddOns/Blizzard_Deprecated/Deprecated_11_0_0.lua#L39
[e439]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_UIPanels_Game/Cata/SpellBookProfessions.lua#L42
[e440]: https://github.com/Gethe/wow-ui-source/blob/742bf9604e0009bebb9a61a4f953d2661f8b387e/Interface/AddOns/Blizzard_Deprecated/Deprecated_11_0_0.lua#L12
[e441]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_ObjectAPI/Classic/Spell.lua#L39
[e442]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_ObjectAPI/Classic/Spell.lua#L39
[e443]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_ObjectAPI/Classic/Spell.lua#L39
[e444]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_ObjectAPI/Classic/Spell.lua#L39
[e446]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_Deprecated/11_0_0_SpellBookAPITransitionGuide.lua#L106
[e447]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_FrameXML/Classic/AlertFrameSystems.lua#L921
[e448]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_FrameXML/Classic/AlertFrameSystems.lua#L921
[e449]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_FrameXML/Classic/AlertFrameSystems.lua#L921
[e450]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_FrameXML/Classic/AlertFrameSystems.lua#L921
[e451]: https://github.com/Gethe/wow-ui-source/blob/81c2cff54a92038df52e6fa5b5ddb3e3857dc4a8/Interface/AddOns/Blizzard_Deprecated/11_0_0_SpellBookAPITransitionGuide.lua#L106
[e452]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L16
[e453]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L4
[e454]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L16
[e455]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L4
[e456]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L16
[e457]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L4
[e458]: https://github.com/Gethe/wow-ui-source/commit/44f8dfdaeb3d12a2c145d645055b8aac7e5fdea9
[e459]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L16
[e460]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L4
[e461]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L16
[e462]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L4
[e463]: https://github.com/Gethe/wow-ui-source/commit/cf7fa921a8d8e8256a987f0b6f8bc3a09bd2ef24
[e464]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L16
[e465]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L4
[e466]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L16
[e467]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L4
[e468]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L22
[e469]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L22
[e470]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L22
[e471]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L22
[e472]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L22
[e473]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L22
[e474]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L22
[e475]: https://github.com/Gethe/wow-ui-source/blob/742bf9604e0009bebb9a61a4f953d2661f8b387e/Interface/AddOns/Blizzard_Deprecated/Deprecated_11_0_0.lua#L23
[e476]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_FrameXMLBase/Classic/IconDataProviderOverrides.lua#L5
[e477]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_FrameXMLBase/Classic/IconDataProviderOverrides.lua#L5
[e478]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_FrameXMLBase/Classic/IconDataProviderOverrides.lua#L4
[e479]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_FrameXMLBase/Classic/IconDataProviderOverrides.lua#L5
[e480]: https://github.com/Gethe/wow-ui-source/blob/742bf9604e0009bebb9a61a4f953d2661f8b387e/Interface/AddOns/Blizzard_Deprecated/Deprecated_11_0_0.lua#L25
[e481]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_FrameXMLBase/Classic/IconDataProviderOverrides.lua#L6
[e482]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_FrameXMLBase/Classic/IconDataProviderOverrides.lua#L6
[e483]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_FrameXMLBase/Classic/IconDataProviderOverrides.lua#L5
[e484]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_FrameXMLBase/Classic/IconDataProviderOverrides.lua#L6
[e486]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L11
[e487]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L11
[e488]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L11
[e489]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L11
[e490]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L11
[e491]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L11
[e492]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L11
[e493]: https://github.com/Gethe/wow-ui-source/commit/45cb43fde1273ac34a6238cd5c1a377013067049
[e494]: https://github.com/Gethe/wow-ui-source/blob/742bf9604e0009bebb9a61a4f953d2661f8b387e/Interface/AddOns/Blizzard_Deprecated/Deprecated_10_2_5.lua#L42
[e495]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_Deprecated/Deprecated_1_15_8.lua#L18
[e496]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_Deprecated/Deprecated_1_15_8.lua#L5
[e497]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_Deprecated/Deprecated_1_15_8.lua#L18
[e498]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_Deprecated/Deprecated_1_15_8.lua#L5
[e499]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_Deprecated/Deprecated_1_15_8.lua#L18
[e500]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_Deprecated/Deprecated_1_15_8.lua#L5
[e501]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_Deprecated/Deprecated_1_15_8.lua#L18
[e502]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_Deprecated/Deprecated_1_15_8.lua#L5
[e503]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_FrameXML/Mainline/AlertFrameSystems.lua#L997
[e504]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_FrameXML/Mainline/AlertFrameSystems.lua#L997
[e505]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_FrameXML/Mainline/AlertFrameSystems.lua#L997
[e506]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_FrameXML/Mainline/AlertFrameSystems.lua#L986
[e507]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_FrameXML/Classic/AlertFrameSystems.lua#L912
[e508]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_FrameXML/Classic/AlertFrameSystems.lua#L912
[e509]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_FrameXML/Classic/AlertFrameSystems.lua#L912
[e510]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_FrameXML/Classic/AlertFrameSystems.lua#L912
[e511]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_FrameXML/Mainline/AlertFrameSystems.lua#L986
[e512]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_FrameXML/Mainline/AlertFrameSystems.lua#L986
[e513]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_ProfessionsTemplates/Blizzard_Professions.lua#L378
[e514]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_ProfessionsTemplates/Blizzard_Professions.lua#L378
[e515]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_ProfessionsTemplates/Blizzard_Professions.lua#L412
[e516]: https://github.com/Gethe/wow-ui-source/blob/e97025bc56d48bac9341aae1cc5f4ec07d17ef6e/Interface/AddOns/Blizzard_DeprecatedCombatLog/Deprecated_CombatLog.lua#L18
[e517]: https://github.com/Gethe/wow-ui-source/blob/6edfb32fe366d0759aee9749e53e549cf98da9fc/Interface/AddOns/Blizzard_DeprecatedCombatLog/Deprecated_CombatLog.lua#L18
[e518]: https://github.com/Gethe/wow-ui-source/blob/fa643dda0b6266402dceea40e90a5f7c381ad26e/Interface/AddOns/Blizzard_DeprecatedCombatLog/Deprecated_CombatLog.lua#L18
[e519]: https://github.com/Gethe/wow-ui-source/blob/6d4fe9dc25ece7871f9bdd1a747e65933d7c9e2d/Interface/AddOns/Blizzard_DeprecatedCombatLog/Deprecated_CombatLog.lua#L18
[e520]: https://github.com/Gethe/wow-ui-source/blob/fc86c0e9dcdcf6be3938fb3e2547581f509572ea/Interface/AddOns/Blizzard_DeprecatedCombatLog/Deprecated_CombatLog.lua#L18
[e521]: https://github.com/Gethe/wow-ui-source/blob/cf7fa921a8d8e8256a987f0b6f8bc3a09bd2ef24/Interface/AddOns/Blizzard_DeprecatedCombatLog/Deprecated_CombatLog.lua#L18
[e522]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/CombatLogDocumentation.lua#L60
[e523]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/CombatLogSecureDocumentation.lua#L6
[n1-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/AddOnsDocumentation.lua#L165
[n1-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/AddOnsDocumentation.lua#L154
[n1-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/AddOnsDocumentation.lua#L154
[n1-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/AddOnsDocumentation.lua#L154
[n1-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/AddOnsDocumentation.lua#L154
[n1-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/AddOnsDocumentation.lua#L165
[n2-retail]: https://github.com/Gethe/wow-ui-source/blob/1b7e7107d1f403ecbffa334516e711861f8eb15e/Interface/AddOns/Blizzard_APIDocumentationGenerated/BattleNetDocumentation.lua#L349-L363
[n2-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/BattleNetDocumentation.lua#L153
[n2-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/BattleNetDocumentation.lua#L153
[n2-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/BattleNetDocumentation.lua#L162
[n2-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/BattleNetDocumentation.lua#L162
[n2-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/BattleNetDocumentation.lua#L334
[n3-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/ChatInfoDocumentation.lua#L516
[n3-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/ChatInfoDocumentation.lua#L358
[n3-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/ChatInfoDocumentation.lua#L358
[n3-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/ChatInfoDocumentation.lua#L358
[n3-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/ChatInfoDocumentation.lua#L358
[n3-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/ChatInfoDocumentation.lua#L516
[n4-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/ChatInfoDocumentation.lua#L564
[n4-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/ChatInfoDocumentation.lua#L403
[n4-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/ChatInfoDocumentation.lua#L403
[n4-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/ChatInfoDocumentation.lua#L403
[n4-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/ChatInfoDocumentation.lua#L403
[n4-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/ChatInfoDocumentation.lua#L564
[n5-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/CombatLogDocumentation.lua#L58
[n5-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/CombatLogDocumentation.lua#L58
[n5-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/CombatLogDocumentation.lua#L58
[n5-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/CombatLogDocumentation.lua#L58
[n6-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/CurrencyInfoDocumentation.lua#L161
[n6-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/CurrencyInfoDocumentation.lua#L56
[n6-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/CurrencyInfoDocumentation.lua#L56
[n6-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/CurrencyInfoDocumentation.lua#L56
[n6-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/CurrencyInfoDocumentation.lua#L56
[n6-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/CurrencyInfoDocumentation.lua#L161
[n7-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/CurrencyInfoDocumentation.lua#L249
[n7-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/CurrencyInfoDocumentation.lua#L87
[n7-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/CurrencyInfoDocumentation.lua#L87
[n7-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/CurrencyInfoDocumentation.lua#L87
[n7-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/CurrencyInfoDocumentation.lua#L87
[n7-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/CurrencyInfoDocumentation.lua#L249
[n8-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/CurrencyInfoDocumentation.lua#L281
[n8-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/CurrencyInfoDocumentation.lua#L281
[n9-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/GossipInfoDocumentation.lua#L60
[n9-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/GossipInfoDocumentation.lua#L60
[n9-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/GossipInfoDocumentation.lua#L60
[n9-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/GossipInfoDocumentation.lua#L60
[n9-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/GossipInfoDocumentation.lua#L60
[n9-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/GossipInfoDocumentation.lua#L60
[n10-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/HousingCatalogUIDocumentation.lua#L11
[n10-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/HousingCatalogUIDocumentation.lua#L11
[n10-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/HousingCatalogUIDocumentation.lua#L11
[n10-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/HousingCatalogUIDocumentation.lua#L11
[n10-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/HousingCatalogUIDocumentation.lua#L11
[n10-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/HousingCatalogUIDocumentation.lua#L11
[n11-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/HousingCatalogUIDocumentation.lua#L125
[n11-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/HousingCatalogUIDocumentation.lua#L119
[n11-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/HousingCatalogUIDocumentation.lua#L119
[n11-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/HousingCatalogUIDocumentation.lua#L119
[n11-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/HousingCatalogUIDocumentation.lua#L119
[n11-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/HousingCatalogUIDocumentation.lua#L125
[n12-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L354
[n12-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L197
[n12-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L197
[n12-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L197
[n12-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L197
[n12-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L354
[n13-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L404
[n13-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L229
[n13-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L229
[n13-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L229
[n13-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L229
[n13-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L404
[n14-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L451
[n14-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L243
[n14-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L243
[n14-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L243
[n14-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L243
[n14-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L451
[n15-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L581
[n15-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L351
[n15-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L351
[n15-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L351
[n15-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L351
[n15-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L581
[n16-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L611
[n16-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L379
[n16-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L379
[n16-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L379
[n16-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L379
[n16-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L611
[n17-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L626
[n17-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L393
[n17-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L393
[n17-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L393
[n17-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L393
[n17-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L626
[n18-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L659
[n18-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L425
[n18-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L425
[n18-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L425
[n18-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L425
[n18-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L659
[n19-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L771
[n19-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L771
[n20-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L954
[n20-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L659
[n20-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L659
[n20-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L659
[n20-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L659
[n20-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L954
[n21-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L970
[n21-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L674
[n21-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L674
[n21-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L674
[n21-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L674
[n21-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L970
[n22-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L1020
[n22-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L690
[n22-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L690
[n22-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L690
[n22-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L690
[n22-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L1020
[n23-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemSocketInfoDocumentation.lua#L168
[n23-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemSocketInfoDocumentation.lua#L168
[n24-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/MerchantFrameDocumentation.lua#L27
[n24-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/MerchantFrameDocumentation.lua#L27
[n27-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L143
[n27-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L134
[n28-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L296
[n28-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L105
[n28-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L105
[n28-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L105
[n28-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L105
[n28-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L287
[n29-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L366
[n29-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L139
[n29-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L139
[n29-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L139
[n29-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L139
[n29-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L357
[n30-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L493
[n30-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L484
[n31-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L571
[n31-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L253
[n31-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L253
[n31-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L253
[n31-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L253
[n31-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L562
[n32-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/QuestLogDocumentation.lua#L493
[n32-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/QuestLogDocumentation.lua#L493
[n33-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/QuestLogDocumentation.lua#L931
[n33-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/QuestLogDocumentation.lua#L931
[n34-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/ReputationInfoDocumentation.lua#L48
[n34-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/ReputationInfoDocumentation.lua#L48
[n35-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpecializationInfoDocumentation.lua#L237
[n35-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpecializationInfoDocumentation.lua#L60
[n35-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpecializationInfoDocumentation.lua#L60
[n35-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpecializationInfoDocumentation.lua#L60
[n35-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpecializationInfoDocumentation.lua#L60
[n35-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpecializationInfoDocumentation.lua#L237
[n36-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpecializationInfoDocumentation.lua#L254
[n36-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpecializationInfoDocumentation.lua#L76
[n36-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpecializationInfoDocumentation.lua#L76
[n36-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpecializationInfoDocumentation.lua#L76
[n36-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpecializationInfoDocumentation.lua#L76
[n36-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpecializationInfoDocumentation.lua#L254
[n37-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L326
[n37-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L108
[n37-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L108
[n37-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L108
[n37-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L108
[n37-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L309
[n38-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L433
[n38-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L190
[n38-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L190
[n38-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L190
[n38-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L190
[n38-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L416
[n39-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L466
[n39-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L221
[n39-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L221
[n39-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L221
[n39-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L221
[n39-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L449
[n40-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L535
[n40-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L284
[n40-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L284
[n40-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L284
[n40-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L284
[n40-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L518
[n41-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L595
[n41-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L341
[n41-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L341
[n41-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L341
[n41-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L341
[n41-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L578
[n42-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L612
[n42-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L357
[n42-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L357
[n42-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L357
[n42-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L357
[n42-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L595
[n43-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L137
[n43-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L137
[n44-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L290
[n44-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L290
[n45-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L486
[n45-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L486
[n46-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L720
[n46-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L65
[n46-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L65
[n46-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L65
[n46-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L65
[n46-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L720
[n47-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L738
[n47-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L82
[n47-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L82
[n47-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L82
[n47-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L82
[n47-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L738
[n48-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/TradeSkillUIDocumentation.lua#L473
[n48-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/TradeSkillUIDocumentation.lua#L473
[n49-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/TradeSkillUIDocumentation.lua#L882
[n49-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/TradeSkillUIDocumentation.lua#L25
[n49-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/TradeSkillUIDocumentation.lua#L25
[n49-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/TradeSkillUIDocumentation.lua#L25
[n49-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/TradeSkillUIDocumentation.lua#L25
[n49-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/TradeSkillUIDocumentation.lua#L882
[n51-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/TradeSkillUIDocumentation.lua#L39
[n51-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/TradeSkillUIDocumentation.lua#L39
[n51-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/TradeSkillUIDocumentation.lua#L39
[n51-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/TradeSkillUIDocumentation.lua#L39
[n53-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitAuraDocumentation.lua#L324
[n53-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitAuraDocumentation.lua#L256
[n53-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitAuraDocumentation.lua#L256
[n53-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitAuraDocumentation.lua#L256
[n53-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitAuraDocumentation.lua#L256
[n53-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitAuraDocumentation.lua#L324
[n54-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitAuraDocumentation.lua#L397
[n54-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitAuraDocumentation.lua#L302
[n54-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitAuraDocumentation.lua#L302
[n54-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitAuraDocumentation.lua#L302
[n54-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitAuraDocumentation.lua#L302
[n54-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitAuraDocumentation.lua#L397

[trade-linked-old]: https://github.com/Gethe/wow-ui-source/blob/8cab5e2d17f139d5b9ef0d48a2811bc1c1de1ee4/AddOns/Blizzard_TradeSkillUI/Blizzard_TradeSkillUI.lua#L694
[trade-linked-new]: https://github.com/Gethe/wow-ui-source/blob/71fe1c05d301125ea99b3f74ed45f3baf52e9b4b/AddOns/Blizzard_TradeSkillUI/Blizzard_TradeSkillUI.lua#L125
[trade-texture-old]: https://github.com/Gethe/wow-ui-source/blob/fdd93e958514381434b386ce4e7ff14e25880b4a/AddOns/Blizzard_TradeSkillUI/Blizzard_TradeSkillUI.lua#L54
[trade-texture-last]: https://github.com/Gethe/wow-ui-source/blob/8cab5e2d17f139d5b9ef0d48a2811bc1c1de1ee4/AddOns/Blizzard_TradeSkillUI/Blizzard_TradeSkillUI.lua#L68
[trade-texture-new]: https://github.com/Gethe/wow-ui-source/blob/71fe1c05d301125ea99b3f74ed45f3baf52e9b4b/AddOns/Blizzard_TradeSkillUI/Blizzard_TradeSkillUI.lua#L140
[ptr-bn-first]: https://github.com/Gethe/wow-ui-source/blob/b87363e0770c2f15b1e2f154de8ad3b0cf3ea90a/Interface/AddOns/Blizzard_DeprecatedBattleNet/Deprecated_BattleNet.lua#L39
[ptr-transmog-first]: https://github.com/Gethe/wow-ui-source/blob/b87363e0770c2f15b1e2f154de8ad3b0cf3ea90a/Interface/AddOns/Blizzard_DeprecatedTransmog/Deprecated_Transmog.lua#L9-L10
[forever-bn-first]: https://github.com/Gethe/wow-ui-source/blob/bd2470aed543f72697a044e989285b6c83e63f73/Interface/AddOns/Blizzard_DeprecatedBattleNet/Deprecated_BattleNet.lua#L39
[forever-transmog-first]: https://github.com/Gethe/wow-ui-source/blob/f0da0a9171aa736c8a64d2b3a8ae70195f5d2afb/Interface/AddOns/Blizzard_DeprecatedTransmog/Deprecated_Transmog.lua#L9-L10
[ptr-bn-current]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_DeprecatedBattleNet/Deprecated_BattleNet.lua#L43
[forever-bn-current]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_DeprecatedBattleNet/Deprecated_BattleNet.lua#L39
[ptr-transmog-current]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_DeprecatedTransmog/Deprecated_Transmog.lua#L9-L10
[forever-transmog-current]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_DeprecatedTransmog/Deprecated_Transmog.lua#L9-L10
[retail-bn-caller]: https://github.com/Gethe/wow-ui-source/blob/ab5cb850a3f65e742959e379c4689353a2f4549f/Interface/AddOns/Blizzard_FriendsFrame/Mainline/FriendsFrame.lua#L1397
[ptr-transmog-structure]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/TransmogOutfitInfoDocumentation.lua#L921
[spellbook-info-first]: https://github.com/Gethe/wow-ui-source/blob/135bcb0078dfd6cf243398fdc6ced1fe5ffb07e4/AddOns/Blizzard_APIDocumentation/SpellBookDocumentation.lua#L47-L57
[spellbook-info-move]: https://github.com/Gethe/wow-ui-source/blob/a2be406dbd035af8d82716449610aba97090ffe3/Interface/AddOns/Blizzard_Deprecated/11_0_0_SpellBookAPITransitionGuide.lua#L126-L135
[housing-contract-first]: https://github.com/Gethe/wow-ui-source/blob/dc62c613606d0be2467791243eae5eea79201de0/Interface/AddOns/Blizzard_DeprecatedHousingCatalog/Deprecated_HousingCatalog.lua#L74-L86
[housing-search-first]: https://github.com/Gethe/wow-ui-source/blob/dc62c613606d0be2467791243eae5eea79201de0/Interface/AddOns/Blizzard_DeprecatedHousingCatalog/Deprecated_HousingCatalog.lua#L241-L252

[lineage-tbc-first]: https://github.com/Gethe/wow-ui-source/blob/28ab608edf2f127cca8235e95be0ad478587714b/version.txt#L1
[lineage-tbc-compare]: https://github.com/Gethe/wow-ui-source/compare/4bb3c96e55701dd86f560c69e1df6fb98e722213...28ab608edf2f127cca8235e95be0ad478587714b
[lineage-titan-compare]: https://github.com/Gethe/wow-ui-source/compare/4bb3c96e55701dd86f560c69e1df6fb98e722213...ff85f79b0b41af33b07303506db95e354a065cdd
[lineage-forever-compare]: https://github.com/Gethe/wow-ui-source/compare/f663342f08a6e06060b0d77628abf4e503907e67...f0da0a9171aa736c8a64d2b3a8ae70195f5d2afb
[lineage-chat-ptr]: https://github.com/Gethe/wow-ui-source/blob/33ada8178d78bf5075a19acb8a626c950788bff6/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L43-L74
[lineage-item-ptr-removal]: https://github.com/Gethe/wow-ui-source/commit/49b69918fcdc77e109813281e4f537d45ec7dcbf
[lineage-tbc-generic]: https://github.com/Gethe/wow-ui-source/blob/28ab608edf2f127cca8235e95be0ad478587714b/Interface/AddOns/Blizzard_Deprecated/Blizzard_Deprecated.toc#L7-L8
[lineage-tbc-aura]: https://github.com/Gethe/wow-ui-source/blob/28ab608edf2f127cca8235e95be0ad478587714b/Interface/AddOns/Blizzard_Deprecated/Deprecated_1_15_8.lua#L18
[lineage-tbc-settings]: https://github.com/Gethe/wow-ui-source/blob/28ab608edf2f127cca8235e95be0ad478587714b/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Deprecated.lua#L1
[lineage-forever-generic]: https://github.com/Gethe/wow-ui-source/blob/f0da0a9171aa736c8a64d2b3a8ae70195f5d2afb/Interface/AddOns/Blizzard_Deprecated/Blizzard_Deprecated.toc#L4-L10
[lineage-forever-spec]: https://github.com/Gethe/wow-ui-source/blob/f0da0a9171aa736c8a64d2b3a8ae70195f5d2afb/Interface/AddOns/Blizzard_DeprecatedSpecialization/Blizzard_DeprecatedSpecialization.toc#L3-L6
[lineage-forever-e11]: https://github.com/Gethe/wow-ui-source/blob/f0da0a9171aa736c8a64d2b3a8ae70195f5d2afb/Interface/AddOns/Blizzard_DeprecatedBattleNet/Deprecated_BattleNet.lua#L8
[lineage-forever-e24]: https://github.com/Gethe/wow-ui-source/blob/f0da0a9171aa736c8a64d2b3a8ae70195f5d2afb/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatInfo.lua#L8
[lineage-forever-e107]: https://github.com/Gethe/wow-ui-source/blob/f0da0a9171aa736c8a64d2b3a8ae70195f5d2afb/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L43
[lineage-forever-e127]: https://github.com/Gethe/wow-ui-source/blob/f0da0a9171aa736c8a64d2b3a8ae70195f5d2afb/Interface/AddOns/Blizzard_SharedXML/TimeUtil.lua#L363
[lineage-forever-e141]: https://github.com/Gethe/wow-ui-source/blob/f0da0a9171aa736c8a64d2b3a8ae70195f5d2afb/Interface/AddOns/Blizzard_Menu/11_0_0_MenuImplementationGuide.lua#L4
[lineage-forever-e182]: https://github.com/Gethe/wow-ui-source/blob/f0da0a9171aa736c8a64d2b3a8ae70195f5d2afb/Interface/AddOns/Blizzard_Settings_Shared/Blizzard_Deprecated.lua#L1
[lineage-forever-e463]: https://github.com/Gethe/wow-ui-source/blob/f0da0a9171aa736c8a64d2b3a8ae70195f5d2afb/version.txt#L1
[lineage-forever-e521]: https://github.com/Gethe/wow-ui-source/blob/f0da0a9171aa736c8a64d2b3a8ae70195f5d2afb/Interface/AddOns/Blizzard_DeprecatedCombatLog/Deprecated_CombatLog.lua#L18
[lineage-retail-bootstrap]: https://github.com/Gethe/wow-ui-source/blob/f663342f08a6e06060b0d77628abf4e503907e67/version.txt#L1
[lineage-forever-first]: https://github.com/Gethe/wow-ui-source/blob/f0da0a9171aa736c8a64d2b3a8ae70195f5d2afb/version.txt#L1

[att-windows-redesign]: https://github.com/ATTWoWAddon/AllTheThings/commit/78d6fc20f5048ac3931ea726572d3e9960d895c6
[att-windows-scroller]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Settings/Pages/Features%20-%20Windows.lua#L138
[att-settings-scroller]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Settings/Settings.lua#L1880-L1911
[att-reload-button]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Settings/Pages/Features%20-%20Windows.lua#L149-L160
[att-build-flags]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/WoW%20API%20Wrappers.lua#L2-L5
[att-rank-header]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Classes/Header.lua#L65-L75
[att-spell-subtext]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/WoW%20API%20Wrappers.lua#L278-L282
[spell-subtext-old]: https://github.com/Gethe/wow-ui-source/blob/6b65c2922baca3db5a28fb39b69c95cef1047bec/Interface/AddOns/Blizzard_ObjectAPI/Mainline/Spell.lua#L49-L51
[spell-subtext-new]: https://github.com/Gethe/wow-ui-source/blob/a2be406dbd035af8d82716449610aba97090ffe3/Interface/AddOns/Blizzard_ObjectAPI/Mainline/Spell.lua#L49-L51
[spell-subtext-guide]: https://github.com/Gethe/wow-ui-source/blob/a2be406dbd035af8d82716449610aba97090ffe3/Interface/AddOns/Blizzard_Deprecated/11_0_0_SpellBookAPITransitionGuide.lua#L104
[att-edit-scroll]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/base.lua#L841-L849
[att-window-scrollbar]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/UI/Window%20Definitions.lua#L3520
[ui-panel-scroll-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_SharedXML/SecureScrollTemplates.xml#L3-L53
[ui-reload-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_SharedXML/InterfaceUtil.lua#L1-L3
[ui-panel-scroll-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_SharedXML/SecureScrollTemplates.xml#L3-L53
[ui-reload-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_SharedXML/InterfaceUtil.lua#L1-L3
[ui-panel-scroll-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_SharedXML/SecureScrollTemplates.xml#L3-L53
[ui-reload-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_SharedXML/InterfaceUtil.lua#L1-L3
[ui-panel-scroll-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_SharedXML/SecureScrollTemplates.xml#L3-L53
[ui-reload-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_SharedXML/InterfaceUtil.lua#L1-L3
[ui-panel-scroll-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_SharedXML/SecureScrollTemplates.xml#L3-L53
[ui-reload-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_SharedXML/InterfaceUtil.lua#L1-L3
[ui-panel-scroll-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_SharedXML/SecureScrollTemplates.xml#L3-L53
[ui-reload-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_SharedXML/InterfaceUtil.lua#L1-L3
[ui-scroll-d-retail-ptr]: https://github.com/Gethe/wow-ui-source/blob/2e924f73114377163da31609e56822d74df0becc/Interface/SharedXML/SecureScrollTemplates.xml#L5-L7
[ui-scroll-d-retail]: https://github.com/Gethe/wow-ui-source/blob/6eca162dbca161e850b735bd5b08039f96caf2df/Interface/SharedXML/SecureScrollTemplates.xml#L5-L7
[ui-scroll-d-era-ptr]: https://github.com/Gethe/wow-ui-source/blob/ddfbf3288df2e897818d8a8cdf76f1309bb20481/Interface/SharedXML/SecureScrollTemplates.xml#L5-L7
[ui-scroll-d-era]: https://github.com/Gethe/wow-ui-source/blob/8681bc05e92f528c52c6a0b4ad1556688154ce71/Interface/SharedXML/SecureScrollTemplates.xml#L5-L7
[ui-scroll-d-wrath-ptr]: https://github.com/Gethe/wow-ui-source/blob/62ad44ef5ba5b0b5e02fd112d01fc23ee5674dee/Interface/SharedXML/SecureScrollTemplates.xml#L5-L7
[ui-scroll-d-wrath]: https://github.com/Gethe/wow-ui-source/blob/3006c90fedfc06ce3fbc0c246424202eda50bbb0/Interface/SharedXML/SecureScrollTemplates.xml#L5-L7
[ui-scroll-o-tbc]: https://github.com/Gethe/wow-ui-source/blob/28ab608edf2f127cca8235e95be0ad478587714b/Interface/AddOns/Blizzard_SharedXML/SecureScrollTemplates.xml#L3-L5
[ui-scroll-o-titan]: https://github.com/Gethe/wow-ui-source/blob/ff85f79b0b41af33b07303506db95e354a065cdd/Interface/AddOns/Blizzard_SharedXML/SecureScrollTemplates.xml#L3-L5
[ui-scroll-o-forever]: https://github.com/Gethe/wow-ui-source/blob/f0da0a9171aa736c8a64d2b3a8ae70195f5d2afb/Interface/AddOns/Blizzard_SharedXML/SecureScrollTemplates.xml#L3-L5
[att-window-button]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Settings/Pages/Features%20-%20Windows.lua#L65-L67

[att-information-redesign]: https://github.com/ATTWoWAddon/AllTheThings/commit/1ed188803ad97b83cddb4e323a2270b54aab8bf8
[att-information-scroller]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Settings/Pages/Interface%20-%20Information.lua#L1990
[att-rank-caching]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Classes/Spell.lua#L181-L231
[att-rank-spellbook]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Classes/Spell.lua#L254-L273
[att-rank-collection]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Classes/Spell.lua#L311-L324
[nov29-mists-range]: https://github.com/Gethe/wow-ui-source/compare/e171ae99b8e582ce9547bd8fc87054fe2e348f20...b440d809126599ab29ce7a85cb4be18266d48883
[nov29-forever-range]: https://github.com/Gethe/wow-ui-source/compare/734f065329cff4992835b01a84f210a297db91b6...d9c22e32cb240afb82bb2ecefbb78ef935333f59
[nov29-search-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_SharedXML/Shared/InputBox/InputBoxTemplates.xml#L209
[nov29-search-classic]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_SharedXML/Shared/InputBox/InputBoxTemplates.xml#L29
[nov29-quest-link]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Classes/Quests.lua#L452-L464
[nov29-quest-link-gethe]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_ChatFrameBase/Shared/ChatFrameUtil.lua#L632
[nov29-sod-aura-master]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/.contrib/.db/season%20of%20discovery/character/Achievements.lua#L65-L72
[nov29-sod-combat-master]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/.contrib/.db/season%20of%20discovery/zones/eastern%20kingdoms/Stranglethorn%20Vale.lua#L47
[nov29-sod-aura-output]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/db/VanillaSOD/Categories/Character.lua#L28
[nov29-sod-combat-output]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/db/VanillaSOD/Categories/Zones.lua#L12159

[dec2-live-range]: https://github.com/Gethe/wow-ui-source/compare/ab5cb850a3f65e742959e379c4689353a2f4549f...24eddc041c9e1a3786a55c0e7609965af6f71be8
[dec2-ptr-range]: https://github.com/Gethe/wow-ui-source/compare/fbb18ce126862cedee284308dec404ff93fa27b1...a312a7530d72400704ef1fbee4aeef5e320acd88
[dec2-release]: https://news.blizzard.com/en-us/article/24317679/midnight-echoes-of-the-worldcore-arrives-on-december-1
[dec2-bn]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_DeprecatedBattleNet/Deprecated_BattleNet.lua#L39-L41
[dec2-transmog]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_DeprecatedTransmog/Deprecated_Transmog.lua#L4-L10
[dec2-bn-caller]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_FriendsFrame/Mainline/FriendsFrame.lua#L1407
[dec2-intl-first]: https://github.com/Gethe/wow-ui-source/commit/ea64ca56ccee872795edd8c70ae0d96e364bf250
[dec2-intl-live]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/IntlDocumentation.lua#L11-L14
[dec2-unit-guid]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitDocumentation.lua#L1241
[dec2-tooltip-toc]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_GameTooltip/Blizzard_GameTooltip.toc#L7-L11
[dec2-close-menu]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_SharedXML/Mainline/UIDropDownMenu.lua#L1288
[dec2-enable-menu]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_SharedXML/Mainline/UIDropDownMenu.lua#L1523-L1527
[dec2-options-entry]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Settings/Settings%20Window.lua#L541-L560
[dec2-settings-root]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Settings/Settings.lua#L14
[dec2-options-dropdown]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Settings/Option%20Sections.lua#L334-L415
[dec2-settings-results]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Settings/Settings%20Window.lua#L254
[dec2-section-scroller]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Settings/Option%20Sections.lua#L555
[dec2-intl-normalize]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/IntlDocumentation.lua#L290-L298
[dec2-recipe-live]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_FrameXML/Mainline/AlertFrameSystems.lua#L986
[dec2-recipe-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_FrameXML/Mainline/AlertFrameSystems.lua#L986
[dec10-live]: https://github.com/Gethe/wow-ui-source/compare/24eddc041c9e1a3786a55c0e7609965af6f71be8...80b603e11a77e36327fa890584004bc3eb3a6f6c
[dec10-ptr]: https://github.com/Gethe/wow-ui-source/compare/a312a7530d72400704ef1fbee4aeef5e320acd88...81c2cff54a92038df52e6fa5b5ddb3e3857dc4a8
[dec10-forever]: https://github.com/Gethe/wow-ui-source/compare/d9c22e32cb240afb82bb2ecefbb78ef935333f59...733304ddcbc8d5253be566457fd2e95f59985d76
[dec10-era]: https://github.com/Gethe/wow-ui-source/compare/4192ac60067fc55566182291bc67c85dd9b6794d...7ad9be457306c17e91c6a4dac64a4c118342c41d
[dec10-tbc]: https://github.com/Gethe/wow-ui-source/compare/68e0a2ec559d9761dfc4e7f864c3944f9d758a49...2e34082919ba93651ecc0ff0e485c4b51b924307
[dec10-mists]: https://github.com/Gethe/wow-ui-source/compare/b440d809126599ab29ce7a85cb4be18266d48883...ed79d945e8ae1d939ff3823170436f665a317092
[dec10-titan]: https://github.com/Gethe/wow-ui-source/compare/7014c309a25338905c41dc3799a93f9719ebb533...921149ecd55f8bf93e090e93d548772b0ba1783f
[dec10-ptr2-first]: https://github.com/Gethe/wow-ui-source/blob/74ed16a8532cde358ea16129af4d0af5678182a6/version.txt#L1
[dec10-ptr2-71330]: https://github.com/Gethe/wow-ui-source/blob/ee7f030be55fae9222c4db04c6409e5f7935f86a/version.txt#L1
[dec10-ptr2-housing]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_Deprecated/Mainline/Deprecated_12_2_0.lua#L4-L15
[dec10-ptr2-bnet]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_DeprecatedBattleNet/Deprecated_BattleNet.lua#L13-L23
[dec10-ptr2-bnis]: https://github.com/Gethe/wow-ui-source/blob/a8c7d2407d7189ef471eba5a8b6057f14c15d174/Interface/AddOns/Blizzard_Deprecated/Shared/Deprecated_12_1_7.lua#L1-L8
[dec10-ptr2-bnis-first]: https://github.com/Gethe/wow-ui-source/blob/ee7f030be55fae9222c4db04c6409e5f7935f86a/Interface/AddOns/Blizzard_Deprecated/Shared/Deprecated_12_1_7.lua#L8
[dec10-ptr2-toc]: https://github.com/Gethe/wow-ui-source/blob/a8c7d2407d7189ef471eba5a8b6057f14c15d174/Interface/AddOns/Blizzard_Deprecated/Blizzard_Deprecated.toc
[dec10-ptr2-legacy-menu]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_SharedXML/Mainline/UIDropDownMenu.lua#L77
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
[dec10-secret-guard]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Modules/Tooltip.lua#L982-L992
[dec10-secret-abort]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Modules/Tooltip.lua#L1263-L1297
[dec10-guid-flag]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/WoW%20API%20Wrappers.lua#L2-L8
[dec10-guid-tooltip]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Modules/Tooltip.lua#L1355-L1377
[dec10-guid-setting]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Settings/Pages/Interface%20-%20Information.lua#L1740-L1764
[dec10-windows-dropdown]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Settings/Pages/Features%20-%20Windows.lua#L168-L202
[dec10-ptr2-intl]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/IntlDocumentation.lua#L11-L14
[dec10-native-1]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/AddOnsDocumentation.lua#L165
[dec10-native-2]: https://github.com/Gethe/wow-ui-source/blob/a8c7d2407d7189ef471eba5a8b6057f14c15d174/Interface/AddOns/Blizzard_APIDocumentationGenerated/BattleNetDocumentation.lua#L354-L368
[dec10-native-3]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/ChatInfoDocumentation.lua#L532
[dec10-native-4]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/ChatInfoDocumentation.lua#L580
[dec10-native-6]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/CurrencyInfoDocumentation.lua#L161
[dec10-native-7]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/CurrencyInfoDocumentation.lua#L249
[dec10-native-8]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/CurrencyInfoDocumentation.lua#L281
[dec10-native-9]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/GossipInfoDocumentation.lua#L60
[dec10-native-10]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/HousingCatalogUIDocumentation.lua#L11
[dec10-native-11]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/HousingCatalogUIDocumentation.lua#L141
[dec10-native-12]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L354
[dec10-native-13]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L404
[dec10-native-14]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L451
[dec10-native-15]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L581
[dec10-native-16]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L611
[dec10-native-17]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L626
[dec10-native-18]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L659
[dec10-native-19]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L771
[dec10-native-20]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L969
[dec10-native-21]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L985
[dec10-native-22]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua#L1035
[dec10-native-23]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemSocketInfoDocumentation.lua#L168
[dec10-native-24]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/MerchantFrameDocumentation.lua#L27
[dec10-native-27]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L143
[dec10-native-28]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L296
[dec10-native-29]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L366
[dec10-native-30]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L493
[dec10-native-31]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L571
[dec10-native-32]: https://github.com/Gethe/wow-ui-source/blob/a8c7d2407d7189ef471eba5a8b6057f14c15d174/Interface/AddOns/Blizzard_APIDocumentationGenerated/QuestLogDocumentation.lua#L494-L506
[dec10-native-33]: https://github.com/Gethe/wow-ui-source/blob/a8c7d2407d7189ef471eba5a8b6057f14c15d174/Interface/AddOns/Blizzard_APIDocumentationGenerated/QuestLogDocumentation.lua#L932-L944
[dec10-native-34]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/ReputationInfoDocumentation.lua#L48
[dec10-native-35]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpecializationInfoDocumentation.lua#L237
[dec10-native-36]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpecializationInfoDocumentation.lua#L254
[dec10-native-37]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L326
[dec10-native-38]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L466
[dec10-native-39]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L499
[dec10-native-40]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L601
[dec10-native-41]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L661
[dec10-native-42]: https://github.com/Gethe/wow-ui-source/blob/a8c7d2407d7189ef471eba5a8b6057f14c15d174/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L678-L694
[dec10-native-43]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L137
[dec10-native-44]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L290
[dec10-native-45]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L486
[dec10-native-46]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L720
[dec10-native-47]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua#L738
[dec10-native-48]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/TradeSkillUIDocumentation.lua#L473
[dec10-native-49]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/TradeSkillUIDocumentation.lua#L882
[dec10-native-53]: https://github.com/Gethe/wow-ui-source/blob/a8c7d2407d7189ef471eba5a8b6057f14c15d174/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitAuraDocumentation.lua#L323-L339
[dec10-native-54]: https://github.com/Gethe/wow-ui-source/blob/a8c7d2407d7189ef471eba5a8b6057f14c15d174/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitAuraDocumentation.lua#L396-L410
[dec10-texture-desaturate]: https://github.com/Gethe/wow-ui-source/blob/a8c7d2407d7189ef471eba5a8b6057f14c15d174/Interface/AddOns/Blizzard_APIDocumentationGenerated/SimpleTextureBaseAPIDocumentation.lua#L433-L437
[dec10-texture-coords]: https://github.com/Gethe/wow-ui-source/blob/a8c7d2407d7189ef471eba5a8b6057f14c15d174/Interface/AddOns/Blizzard_APIDocumentationGenerated/SimpleTextureBaseAPIDocumentation.lua#L599-L605
[dec10-texture-rotate]: https://github.com/Gethe/wow-ui-source/blob/a8c7d2407d7189ef471eba5a8b6057f14c15d174/Interface/AddOns/Blizzard_APIDocumentationGenerated/SimpleTextureBaseAPIDocumentation.lua#L545-L551
[dec10-att-texture]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/UI/Window%20Definitions.lua#L598-L607
[dec10-ptr2-scroll]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_SharedXML/SecureScrollTemplates.xml#L2-L53
[dec10-ptr2-reload]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_SharedXML/InterfaceUtil.lua#L1-L3
[profile-spec-select]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Settings/Settings.lua#L839-L847
[profile-spec-list]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Settings/Pages/Profiles.lua#L248-L259
[live-spec-count]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_DeprecatedSpecialization/Deprecated_Specialization_Standard.lua#L4-L16
[live-spec-info-for-class]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpecializationSharedDocumentation.lua#L1-L24
[ptr-tooltip-text]: https://github.com/Gethe/wow-ui-source/blob/a8c7d2407d7189ef471eba5a8b6057f14c15d174/Interface/AddOns/Blizzard_APIDocumentationGenerated/FrameAPITooltipDocumentation.lua#L124-L138
[live-tooltip-text]: https://github.com/Gethe/wow-ui-source/blob/1b7e7107d1f403ecbffa334516e711861f8eb15e/Interface/AddOns/Blizzard_APIDocumentationGenerated/FrameAPITooltipDocumentation.lua#L120-L133
[att-tooltip-text]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/base.lua#L654-L662
[att-style-tooltip-text]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Settings/Pages/Features%20-%20Windows.lua#L203-L211
[ptr-spec-count]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_DeprecatedSpecialization/Deprecated_Specialization_Standard.lua#L4-L16
[live-spec-count-api]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpecializationInfoDocumentation.lua#L135-L151
[era-spec-count-api]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpecializationInfoDocumentation.lua#L44-L57
[dec12-forever-spec-loader]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_DeprecatedSpecialization/Blizzard_DeprecatedSpecialization.toc#L3-L6
[first-ptr-tooltip-text]: https://github.com/Gethe/wow-ui-source/blob/74ed16a8532cde358ea16129af4d0af5678182a6/Interface/AddOns/Blizzard_APIDocumentationGenerated/FrameAPITooltipDocumentation.lua#L124-L138
[dec12-interface-controls]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Settings/Pages/Interface.lua#L32-L53
[first-retail-spec-count-ptr]: https://github.com/Gethe/wow-ui-source/blob/080976e9399794f5eecaa15a45b6afe82a741639/Interface/AddOns/Blizzard_DeprecatedSpecialization/Deprecated_Specialization.lua#L4-L11
[first-retail-spec-count-live]: https://github.com/Gethe/wow-ui-source/blob/098827707239a1711a637722c8b4fef9e7222140/Interface/AddOns/Blizzard_DeprecatedSpecialization/Deprecated_Specialization.lua#L4-L11
[first-era-spec-count]: https://github.com/Gethe/wow-ui-source/blob/d99f015f3edcf51a630cc67e7629739df57c2286/Interface/AddOns/Blizzard_DeprecatedSpecialization/Deprecated_Specialization.lua#L4-L11
[era-spec-count-shim-removal]: https://github.com/Gethe/wow-ui-source/blob/5de3826697acde236ccda485bc7deccee5a2f8ab/Interface/AddOns/Blizzard_DeprecatedSpecialization/Blizzard_DeprecatedSpecialization.toc#L6-L8
[era-spec-count-selected-payload]: https://github.com/Gethe/wow-ui-source/blob/5de3826697acde236ccda485bc7deccee5a2f8ab/Interface/AddOns/Blizzard_DeprecatedSpecialization/Deprecated_Specialization_Vanilla.lua#L1-L55
[first-cata-spec-count]: https://github.com/Gethe/wow-ui-source/blob/8701c9bff1da9826e0d81f5aab7c9e37a96bf227/Interface/AddOns/Blizzard_DeprecatedSpecialization/Deprecated_Specialization.lua#L4-L11
[mists-spec-count-shim-removal]: https://github.com/Gethe/wow-ui-source/blob/f6321eafdaec9621fb6287ac7f016925fc83fdd7/Interface/AddOns/Blizzard_DeprecatedSpecialization/Blizzard_DeprecatedSpecialization.toc#L6-L8
[mists-spec-count-selected-payload]: https://github.com/Gethe/wow-ui-source/blob/f6321eafdaec9621fb6287ac7f016925fc83fdd7/Interface/AddOns/Blizzard_DeprecatedSpecialization/Deprecated_Specialization_Mists.lua#L1-L69
[first-retail-spec-ptr]: https://github.com/Gethe/wow-ui-source/blob/33e48b391693faadd4444c98c6addeef49bb8a27/Interface/AddOns/Blizzard_DeprecatedSpecialization/Deprecated_Specialization_Standard.lua#L4-L16
[tbc-spec-count-loader]: https://github.com/Gethe/wow-ui-source/blob/28ab608edf2f127cca8235e95be0ad478587714b/Interface/AddOns/Blizzard_DeprecatedSpecialization/Blizzard_DeprecatedSpecialization.toc#L6-L8
[tbc-spec-count-first]: https://github.com/Gethe/wow-ui-source/blob/28ab608edf2f127cca8235e95be0ad478587714b/Interface/AddOns/Blizzard_DeprecatedSpecialization/Deprecated_Specialization_TBC.lua#L1-L55
[lineage-titan-first]: https://github.com/Gethe/wow-ui-source/blob/ff85f79b0b41af33b07303506db95e354a065cdd/version.txt#L1
[titan-spec-count-loader]: https://github.com/Gethe/wow-ui-source/blob/ff85f79b0b41af33b07303506db95e354a065cdd/Interface/AddOns/Blizzard_DeprecatedSpecialization/Blizzard_DeprecatedSpecialization.toc#L6-L8
[titan-spec-count-first]: https://github.com/Gethe/wow-ui-source/blob/ff85f79b0b41af33b07303506db95e354a065cdd/Interface/AddOns/Blizzard_DeprecatedSpecialization/Deprecated_Specialization_Wrath.lua#L1-L55
[att-open-chat-binding]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Settings/Pages/Features%20-%20Commands.lua#L89
[att-open-chat-callback]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Settings/Pages/Features%20-%20Commands.lua#L118-L127
[open-chat-retail-first-ptr]: https://github.com/Gethe/wow-ui-source/blob/33ada8178d78bf5075a19acb8a626c950788bff6/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L74
[open-chat-retail-first-live]: https://github.com/Gethe/wow-ui-source/blob/74fbbd65a807931b7a28ab31e82e94c571368398/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L74
[open-chat-retail]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L74
[open-chat-era-first]: https://github.com/Gethe/wow-ui-source/blob/6edfb32fe366d0759aee9749e53e549cf98da9fc/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L74
[open-chat-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L74
[open-chat-tbc-first]: https://github.com/Gethe/wow-ui-source/blob/28ab608edf2f127cca8235e95be0ad478587714b/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L74
[open-chat-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L74
[open-chat-mists-first]: https://github.com/Gethe/wow-ui-source/blob/6d4fe9dc25ece7871f9bdd1a747e65933d7c9e2d/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L74
[open-chat-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L74
[open-chat-titan-first]: https://github.com/Gethe/wow-ui-source/blob/afd96906dc4a82480117614afddf738f96957ace/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L74
[open-chat-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L74
[open-chat-forever-beta]: https://github.com/Gethe/wow-ui-source/blob/f0da0a9171aa736c8a64d2b3a8ae70195f5d2afb/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L74
[open-chat-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L74
[open-chat-ptr]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L74
[first-era-spec-count-ptr]: https://github.com/Gethe/wow-ui-source/blob/5f62a7e932f8e9f392fa185c1c828b8d086dff36/Interface/AddOns/Blizzard_DeprecatedSpecialization/Deprecated_Specialization.lua#L4-L11
[first-cata-spec-count-ptr]: https://github.com/Gethe/wow-ui-source/blob/b9c38efb4c54c79ac8defd63aa62f23bc4d3ac36/Interface/AddOns/Blizzard_DeprecatedSpecialization/Deprecated_Specialization.lua#L4-L11
[era-ptr-spec-count-shim-removal]: https://github.com/Gethe/wow-ui-source/blob/5699999bb11ba0cb7d64454275db170b5aa7b6eb/Interface/AddOns/Blizzard_DeprecatedSpecialization/Blizzard_DeprecatedSpecialization.toc#L6-L8
[mists-ptr-spec-count-shim-removal]: https://github.com/Gethe/wow-ui-source/blob/7ff10d05a03c87eaaa809bd81455bde59eb5a6e1/Interface/AddOns/Blizzard_DeprecatedSpecialization/Blizzard_DeprecatedSpecialization.toc#L6-L8
[ptr-protected-widget-check]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/RestrictedActionsDocumentation.lua#L11-L26
[send-addon-declaration-first]: https://github.com/Gethe/wow-ui-source/blob/3a4c9c15e6b04daa73b7f05eaa836949ae1751fb/AddOns/Blizzard_APIDocumentation/ChatInfoDocumentation.lua#L48-L64
[send-addon-live]: https://github.com/Gethe/wow-ui-source/blob/0179d7a4e5879d09001aa7118f410d8100fc9715/AddOns/Blizzard_APIDocumentation/ChatInfoDocumentation.lua#L114-L130
[send-addon-declaration-diff]: https://github.com/Gethe/wow-ui-source/compare/e06b5cf80da0d568b2c92578fd84eb9d270b07bf...3a4c9c15e6b04daa73b7f05eaa836949ae1751fb
[loot-get-global]: https://github.com/Gethe/wow-ui-source/blob/67ecbf5ce0e50cc7483c2295caecf410460f0994/FrameXML/UnitPopup.lua#L290-L292
[loot-set-global]: https://github.com/Gethe/wow-ui-source/blob/67ecbf5ce0e50cc7483c2295caecf410460f0994/FrameXML/UnitPopup.lua#L1588-L1600
[loot-ui-bfa]: https://github.com/Gethe/wow-ui-source/compare/67ecbf5ce0e50cc7483c2295caecf410460f0994...0179d7a4e5879d09001aa7118f410d8100fc9715
[loot-get-ptr]: https://github.com/Gethe/wow-ui-source/blob/2ccc3ce6a6b2df56ecdab5cf92759e3d41eeea79/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L234-L243
[loot-set-ptr]: https://github.com/Gethe/wow-ui-source/blob/2ccc3ce6a6b2df56ecdab5cf92759e3d41eeea79/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua#L421-L434
[loot-ptr-declaration-diff]: https://github.com/Gethe/wow-ui-source/compare/d7a818d15443cbb890803ef9fb1c9fe267ecd49b...2ccc3ce6a6b2df56ecdab5cf92759e3d41eeea79
[currency-ui-old]: https://github.com/Gethe/wow-ui-source/blob/2ed0e85b71df607f230fbfb33387f8faac4dd84e/AddOns/Blizzard_AdventureMap/AM_MissionTooltip.lua#L173-L176
[currency-ui-new]: https://github.com/Gethe/wow-ui-source/blob/1cf759abedf90eaf4adaa1be3629855626c2d998/AddOns/Blizzard_AdventureMap/AM_MissionTooltip.lua#L173-L176
[currency-link-ui-old]: https://github.com/Gethe/wow-ui-source/blob/2ed0e85b71df607f230fbfb33387f8faac4dd84e/FrameXML/UIPanelTemplates.lua#L286-L290
[currency-link-ui-new]: https://github.com/Gethe/wow-ui-source/blob/1cf759abedf90eaf4adaa1be3629855626c2d998/FrameXML/UIPanelTemplates.lua#L286-L290
[forever-currency-link-fallback]: https://github.com/Gethe/wow-ui-source/blob/bebcb6bf309cf41b41bd74f8ca651e6a105b2676/Interface/AddOns/Blizzard_UIPanelTemplates/Shared/UIPanelTemplatesShared.lua#L190-L196
[forever-currency-link-loader]: https://github.com/Gethe/wow-ui-source/blob/bebcb6bf309cf41b41bd74f8ca651e6a105b2676/Interface/AddOns/Blizzard_UIPanelTemplates/Blizzard_UIPanelTemplates.toc#L6-L9
[currency-classic-vanilla]: https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_UIPanels_Game/Vanilla/MerchantFrame.lua#L838-L845
[currency-classic-tbc]: https://github.com/Gethe/wow-ui-source/blob/68e0a2ec559d9761dfc4e7f864c3944f9d758a49/Interface/AddOns/Blizzard_UIPanels_Game/TBC/MerchantFrame.lua#L902-L909
[currency-tbc-first-loader]: https://github.com/Gethe/wow-ui-source/blob/28ab608edf2f127cca8235e95be0ad478587714b/Interface/AddOns/Blizzard_Deprecated/Blizzard_Deprecated.toc#L7-L8
[era-loot-old]: https://github.com/Gethe/wow-ui-source/blob/dd457ddbceed8c676fc651be09f1e8a04fe42ddb/Interface/AddOns/Blizzard_UnitPopup/Classic/UnitPopupButtons_Shared.lua#L77-L93
[era-loot-new]: https://github.com/Gethe/wow-ui-source/blob/5de3826697acde236ccda485bc7deccee5a2f8ab/Interface/AddOns/Blizzard_UnitPopup/Classic/UnitPopupButtons_Shared.lua#L77-L93
[mists-loot-old]: https://github.com/Gethe/wow-ui-source/blob/91908c5ccfcb0543b3ef60ca2bb19cef1dfd6386/Interface/AddOns/Blizzard_UnitPopup/Classic/UnitPopupButtons_Shared.lua#L77-L93
[mists-loot-new]: https://github.com/Gethe/wow-ui-source/blob/44f8dfdaeb3d12a2c145d645055b8aac7e5fdea9/Interface/AddOns/Blizzard_UnitPopup/Classic/UnitPopupButtons_Shared.lua#L77-L93
[tbc-loot-first]: https://github.com/Gethe/wow-ui-source/blob/28ab608edf2f127cca8235e95be0ad478587714b/Interface/AddOns/Blizzard_UnitPopup/Classic/UnitPopupButtons_Shared.lua#L77-L93
[titan-loot-first]: https://github.com/Gethe/wow-ui-source/blob/ff85f79b0b41af33b07303506db95e354a065cdd/Interface/AddOns/Blizzard_UnitPopup/Classic/UnitPopupButtons_Shared.lua#L77-L93
[retail-loot-modern-ui]: https://github.com/Gethe/wow-ui-source/blob/dc62c613606d0be2467791243eae5eea79201de0/Interface/AddOns/Blizzard_UnitPopup/Standard/UnitPopupButtons.lua#L525-L545
[currency-classic-era-old]: https://github.com/Gethe/wow-ui-source/blob/5967c0764949a1b8ff677a2d2bd9cfc839a9eede/Interface/AddOns/Blizzard_UIPanelTemplates/Classic/UIPanelTemplates.lua#L218-L220
[currency-classic-era-new]: https://github.com/Gethe/wow-ui-source/blob/a433729bcb12b683d7853c7a7bd3eaff3d23d642/Interface/AddOns/Blizzard_UIPanelTemplates/Classic/UIPanelTemplates.lua#L218-L220
[currency-classic-cata-old]: https://github.com/Gethe/wow-ui-source/blob/f59d9967cbabe80af5b289b88b651c2182e9480c/Interface/AddOns/Blizzard_UIPanelTemplates/Classic/UIPanelTemplates.lua#L218-L220
[currency-classic-cata-new]: https://github.com/Gethe/wow-ui-source/blob/8701c9bff1da9826e0d81f5aab7c9e37a96bf227/Interface/AddOns/Blizzard_UIPanelTemplates/Classic/UIPanelTemplates.lua#L218-L220
[faction-ui-old]: https://github.com/Gethe/wow-ui-source/blob/6b65c2922baca3db5a28fb39b69c95cef1047bec/Interface/AddOns/Blizzard_PlayerChoice/Blizzard_PlayerChoiceOptionBase.lua#L605-L610
[faction-ui-new]: https://github.com/Gethe/wow-ui-source/blob/a2be406dbd035af8d82716449610aba97090ffe3/Interface/AddOns/Blizzard_PlayerChoice/Blizzard_PlayerChoiceOptionBase.lua#L605-L610
[faction-questchoice-loader-era]: https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_QuestChoice/Blizzard_QuestChoice.toc#L5-L7
[faction-questchoice-loader-tbc]: https://github.com/Gethe/wow-ui-source/blob/68e0a2ec559d9761dfc4e7f864c3944f9d758a49/Interface/AddOns/Blizzard_QuestChoice/Blizzard_QuestChoice.toc#L5-L7
[faction-questchoice-loader-mists]: https://github.com/Gethe/wow-ui-source/blob/e5d9b3a22c3f0f6f41ebac0e454f4969594261cf/Interface/AddOns/Blizzard_QuestChoice/Blizzard_QuestChoice.toc#L5-L7
[faction-questchoice-loader-titan]: https://github.com/Gethe/wow-ui-source/blob/7014c309a25338905c41dc3799a93f9719ebb533/Interface/AddOns/Blizzard_QuestChoice/Blizzard_QuestChoice.toc#L5-L7
[talent-group-old]: https://github.com/Gethe/wow-ui-source/blob/ae663d36e29a5d7db9f9f0120b7a93a603d82ffc/FrameXML/StaticPopup.lua#L79-L83
[talent-group-new]: https://github.com/Gethe/wow-ui-source/blob/521d39cd7000df1c3b9c8e157e18f13dfa5a4573/FrameXML/StaticPopup.lua#L79-L83
[talent-group-prerelease]: https://github.com/Gethe/wow-ui-source/blob/67a2cc05651b201c445ca3bf89584b731805f416/FrameXML/StaticPopup.lua#L79-L83
[trade-linked-prerelease]: https://github.com/Gethe/wow-ui-source/blob/8a6706964b9f0de75bf1155d90a881a319da74d4/AddOns/Blizzard_TradeSkillUI/Blizzard_TradeSkillUI.lua#L120
[trade-linked-ptr]: https://github.com/Gethe/wow-ui-source/blob/ea7843c209c2363634aaf69b2fb0bd856768aa04/AddOns/Blizzard_TradeSkillUI/Blizzard_TradeSkillUI.lua#L125
[spell-link-ui-old]: https://github.com/Gethe/wow-ui-source/blob/6b65c2922baca3db5a28fb39b69c95cef1047bec/Interface/AddOns/Blizzard_Communities/GuildPerks.lua#L41-L45
[spell-link-ui-new]: https://github.com/Gethe/wow-ui-source/blob/a2be406dbd035af8d82716449610aba97090ffe3/Interface/AddOns/Blizzard_Communities/GuildPerks.lua#L41-L45
[spell-link-book-ui-old]: https://github.com/Gethe/wow-ui-source/blob/6b65c2922baca3db5a28fb39b69c95cef1047bec/Interface/AddOns/Blizzard_UIPanels_Game/Mainline/SpellBookFrame.lua#L754
[spell-link-book-ui-new]: https://github.com/Gethe/wow-ui-source/blob/a2be406dbd035af8d82716449610aba97090ffe3/Interface/AddOns/Blizzard_PlayerSpells/SpellBook/Blizzard_SpellBookItem.lua#L586
[spell-rank-ui-old]: https://github.com/Gethe/wow-ui-source/blob/6b65c2922baca3db5a28fb39b69c95cef1047bec/Interface/AddOns/Blizzard_FrameXML/Mainline/AlertFrameSystems.lua#L980-L981
[spell-rank-ui-new]: https://github.com/Gethe/wow-ui-source/blob/a2be406dbd035af8d82716449610aba97090ffe3/Interface/AddOns/Blizzard_FrameXML/Mainline/AlertFrameSystems.lua#L982-L983
[spell-guide-link-first]: https://github.com/Gethe/wow-ui-source/blob/a2be406dbd035af8d82716449610aba97090ffe3/Interface/AddOns/Blizzard_Deprecated/11_0_0_SpellBookAPITransitionGuide.lua#L24-L28
[spell-guide-rank-first]: https://github.com/Gethe/wow-ui-source/blob/a2be406dbd035af8d82716449610aba97090ffe3/Interface/AddOns/Blizzard_Deprecated/11_0_0_SpellBookAPITransitionGuide.lua#L103-L106
[spell-subtext-era-old]: https://github.com/Gethe/wow-ui-source/blob/5967c0764949a1b8ff677a2d2bd9cfc839a9eede/Interface/AddOns/Blizzard_ObjectAPI/Classic/Spell.lua#L42-L44
[spell-subtext-era-new]: https://github.com/Gethe/wow-ui-source/blob/a433729bcb12b683d7853c7a7bd3eaff3d23d642/Interface/AddOns/Blizzard_ObjectAPI/Classic/Spell.lua#L42-L44
[spell-subtext-cata-old]: https://github.com/Gethe/wow-ui-source/blob/f59d9967cbabe80af5b289b88b651c2182e9480c/Interface/AddOns/Blizzard_ObjectAPI/Classic/Spell.lua#L42-L44
[spell-subtext-cata-new]: https://github.com/Gethe/wow-ui-source/blob/8701c9bff1da9826e0d81f5aab7c9e37a96bf227/Interface/AddOns/Blizzard_ObjectAPI/Classic/Spell.lua#L42-L44
[spell-subtext-tbc-first]: https://github.com/Gethe/wow-ui-source/blob/28ab608edf2f127cca8235e95be0ad478587714b/Interface/AddOns/Blizzard_ObjectAPI/Classic/Spell.lua#L42-L44
[spell-subtext-titan-first]: https://github.com/Gethe/wow-ui-source/blob/ff85f79b0b41af33b07303506db95e354a065cdd/Interface/AddOns/Blizzard_ObjectAPI/Classic/Spell.lua#L42-L44
[spell-subtext-classic-loader]: https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_ObjectAPI/Blizzard_ObjectAPI_Classic.toc#L5-L9
[rank-classic-subtext]: https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L341-L348
[spell-subtext-forever]: https://github.com/Gethe/wow-ui-source/blob/bebcb6bf309cf41b41bd74f8ca651e6a105b2676/Interface/AddOns/Blizzard_ObjectAPI/Mainline/Spell.lua#L49-L52
[aura-hidden-change]: https://github.com/Gethe/wow-ui-source/blob/8ea3547783e4f01e47612d3673fd882132bdcad4/Interface/AddOns/Blizzard_Deprecated/Deprecated_9_2_5.lua#L27
[aura-namespace-first-live]: https://github.com/Gethe/wow-ui-source/blob/f0084386950fe3dc31a1d61de33b364e268cf66b/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitAuraDocumentation.lua#L54-L66
[aura-ui-first-live]: https://github.com/Gethe/wow-ui-source/blob/f0084386950fe3dc31a1d61de33b364e268cf66b/Interface/FrameXML/ActionButton.lua#L566
[aura-ui-beta]: https://github.com/Gethe/wow-ui-source/blob/6454953db99468d576438ddeb72c812268a0d145/Interface/FrameXML/ActionButton.lua#L558
[dr-party-d]: https://github.com/Gethe/wow-ui-source/blob/cf91ea29e5b84b9dd5b204de61d9349d578d73d8/AddOns/Blizzard_Deprecated/Deprecated_8_2_5.lua#L364-L369
[dr-party-d-diff]: https://github.com/Gethe/wow-ui-source/commit/cf91ea29e5b84b9dd5b204de61d9349d578d73d8
[dr-party-leave-ptr]: https://github.com/Gethe/wow-ui-source/blob/9f07493ce5b8debc020a05f6f7d334310f87f02c/AddOns/Blizzard_Deprecated/Deprecated_8_2_5.lua#L364-L365
[dr-party-invite-ptr]: https://github.com/Gethe/wow-ui-source/blob/83f50a4eaecef77c48900191fa5e2cac5da42564/AddOns/Blizzard_Deprecated/Deprecated_8_2_5.lua#L368-L369
[dr-party-last]: https://github.com/Gethe/wow-ui-source/blob/2ed0e85b71df607f230fbfb33387f8faac4dd84e/AddOns/Blizzard_Deprecated/Deprecated_8_2_5.lua#L364-L369
[dr-metadata-d]: https://github.com/Gethe/wow-ui-source/blob/6eca162dbca161e850b735bd5b08039f96caf2df/Interface/AddOns/Blizzard_Deprecated/Deprecated_10_1_0.lua#L1-L8
[dr-metadata-d-diff]: https://github.com/Gethe/wow-ui-source/commit/6eca162dbca161e850b735bd5b08039f96caf2df
[dr-merchant-d]: https://github.com/Gethe/wow-ui-source/blob/098827707239a1711a637722c8b4fef9e7222140/Interface/AddOns/Blizzard_Deprecated/Deprecated_11_0_5.lua#L1-L13
[dr-merchant-d-diff]: https://github.com/Gethe/wow-ui-source/commit/098827707239a1711a637722c8b4fef9e7222140
[dr-merchant-relic-last-loader]: https://github.com/Gethe/wow-ui-source/blob/368c551ebe17ff537b6df543a79bb9871016cd64/Interface/AddOns/Blizzard_Deprecated/Blizzard_Deprecated.toc#L4-L11
[dr-relic-d-diff]: https://github.com/Gethe/wow-ui-source/commit/2d236a6c436878b20405013cd6dfcfcca0dbec1c
[dr-1100-loader]: https://github.com/Gethe/wow-ui-source/blob/742bf9604e0009bebb9a61a4f953d2661f8b387e/Interface/AddOns/Blizzard_Deprecated/Blizzard_Deprecated.toc#L7-L16
[dr-1102-loader]: https://github.com/Gethe/wow-ui-source/blob/afa2ff42802ff4cdb2fe8e4f9c533930c6061d4c/Interface/AddOns/Blizzard_Deprecated/Blizzard_Deprecated.toc#L7-L8
[dr-spell-d-live]: https://github.com/Gethe/wow-ui-source/blob/a2be406dbd035af8d82716449610aba97090ffe3/Interface/AddOns/Blizzard_Deprecated/Deprecated_11_0_0.lua#L1-L55
[dr-spell-d-beta]: https://github.com/Gethe/wow-ui-source/blob/5d563fb0a19f912678a0ae69131ef16bdc4afd14/Interface/AddOns/Blizzard_Deprecated/Deprecated_11_0_0.lua#L1-L41
[dr-texture-d-beta]: https://github.com/Gethe/wow-ui-source/blob/b0ab768af353afe1ddcbef67785a18b551fc25e5/Interface/AddOns/Blizzard_Deprecated/Deprecated_11_0_0.lua#L53-L55
[dr-spell-d-ptr2]: https://github.com/Gethe/wow-ui-source/blob/a289aa6e5297e1457e1dc2bb58c0478d6e51cb55/Interface/AddOns/Blizzard_Deprecated/Deprecated_11_0_0.lua#L1-L44
[dr-texture-d-ptr2]: https://github.com/Gethe/wow-ui-source/blob/b4112301855e39c9f2cf4f4e22ee7fc1c7e2289a/Interface/AddOns/Blizzard_Deprecated/Deprecated_11_0_0.lua#L53-L55
[dr-spell-r-beta]: https://github.com/Gethe/wow-ui-source/commit/118ac2afd62800a601e7d1259cec33c4e94f4efd
[dr-spell-r-beta-loader]: https://github.com/Gethe/wow-ui-source/blob/199447e858685eebfd906b358db240a267037afa/Interface/AddOns/Blizzard_Deprecated/Blizzard_Deprecated.toc#L7
[dr-spell-r-ptr2]: https://github.com/Gethe/wow-ui-source/commit/02d0a16226d0b421e917923ed19a230c0c6225b0
[dr-spell-guide-link-beta]: https://github.com/Gethe/wow-ui-source/blob/86e8c229fac89a8d2cd506e8cbfd0c8fd40e2dc9/Interface/AddOns/Blizzard_Deprecated/11_0_0_SpellBookAPITransitionGuide.lua#L24-L28
[dr-spell-guide-rank-beta]: https://github.com/Gethe/wow-ui-source/blob/dd773e42bab86407037ddecf0866b194df078e91/Interface/AddOns/Blizzard_Deprecated/11_0_0_SpellBookAPITransitionGuide.lua#L103-L106
[dr-coin-d-retail]: https://github.com/Gethe/wow-ui-source/commit/2ab5d546be8afbb381671c99ce8147ddc9004780
[dr-coin-last-live]: https://github.com/Gethe/wow-ui-source/blob/09b9db7948abc9b9648dedaab51eb0cf3ee67b31/Interface/AddOns/Blizzard_DeprecatedCurrencyScript/Blizzard_DeprecatedCurrencyScript.toc#L7
[dr-items-last-live]: https://github.com/Gethe/wow-ui-source/blob/09b9db7948abc9b9648dedaab51eb0cf3ee67b31/Interface/AddOns/Blizzard_DeprecatedItemScript/Blizzard_DeprecatedItemScript.toc#L7
[dr-items-last-ptr2]: https://github.com/Gethe/wow-ui-source/blob/345da59286f56d2d7b8fe9faa2a8aa30ca0e639b/Interface/AddOns/Blizzard_DeprecatedItemScript/Blizzard_DeprecatedItemScript.toc#L7
[dr-currency-era-ptr-d]: https://github.com/Gethe/wow-ui-source/blob/1959db0ba84dca24f844537dd40fcb39a3d821ad/Interface/AddOns/Blizzard_Deprecated/Deprecated_4_4_1.lua#L5-L11
[dr-currency-cata-ptr-d]: https://github.com/Gethe/wow-ui-source/blob/2ab9fb1b4b61ec49d154b2f1966b275dc59297a8/Interface/AddOns/Blizzard_Deprecated/Deprecated_4_4_1.lua#L5-L11
[dr-currency-mists-ptr-r]: https://github.com/Gethe/wow-ui-source/commit/d4868cf1516ba022556fc055371a5e5cdfabf277
[dr-era-old-loader]: https://github.com/Gethe/wow-ui-source/blob/e0099491e5ce94ef87c791b053f1e1509b5fd7ac/Interface/AddOns/Blizzard_Deprecated/Blizzard_Deprecated.toc#L7-L15
[dr-mists-old-loader]: https://github.com/Gethe/wow-ui-source/blob/2f138271ed9992d442363c533382d61be4ea8711/Interface/AddOns/Blizzard_Deprecated/Blizzard_Deprecated.toc#L7-L15
[dr-titan-old-loader]: https://github.com/Gethe/wow-ui-source/blob/3114ee8c9babf2247ea68cb2bac54f70dcafe1c0/Interface/AddOns/Blizzard_Deprecated/Blizzard_Deprecated.toc#L7-L15
[dr-addon-contract-d]: https://github.com/Gethe/wow-ui-source/blob/f5ad9406b458a80af8091c045c01e28b8dfb2eb4/Interface/AddOns/Blizzard_Deprecated/Deprecated_10_2_7.lua#L93-L98
[dr-currency-token-old]: https://github.com/Gethe/wow-ui-source/blob/e337b8949ffad2876ea0489d8331db2414342d32/AddOns/Blizzard_TokenUI/Blizzard_TokenUI.xml#L227-L231
[dr-currency-token-new]: https://github.com/Gethe/wow-ui-source/blob/135bcb0078dfd6cf243398fdc6ced1fe5ffb07e4/AddOns/Blizzard_TokenUI/Blizzard_TokenUI.xml#L227-L231
[dr-currency-retail-fallback]: https://github.com/Gethe/wow-ui-source/blob/057e2e1429765a2b9e9eb100889f2b7e50317307/Interface/AddOns/Blizzard_UIPanelTemplates/Shared/UIPanelTemplatesShared.lua#L190-L196
[dr-currency-retail-fallback-toc]: https://github.com/Gethe/wow-ui-source/blob/057e2e1429765a2b9e9eb100889f2b7e50317307/Interface/AddOns/Blizzard_UIPanelTemplates/Blizzard_UIPanelTemplates_Mainline.toc#L11
[dr-aura-note-diff]: https://github.com/Gethe/wow-ui-source/commit/532edb9c5c2930dcc60a2f59c48f8fb414652be1
[dr-combatlog-beta-d]: https://github.com/Gethe/wow-ui-source/blob/f75aea7b28d5ec61de38784ffefa85c3c31d0cc2/Interface/AddOns/Blizzard_DeprecatedCombatLog/Deprecated_CombatLog.lua#L1-L18
[dr-combatlog-beta-target]: https://github.com/Gethe/wow-ui-source/blob/975a130d0fe9e7017a94deaf6502a526c46ff1ad/Interface/AddOns/Blizzard_APIDocumentationGenerated/CombatLogDocumentation.lua#L68-L76
[dr-combatlog-beta-declaration-r]: https://github.com/Gethe/wow-ui-source/commit/00802926c33de90029719a2e1329bb6d0e5f68b9
[dr-combatlog-beta-alias]: https://github.com/Gethe/wow-ui-source/blob/00802926c33de90029719a2e1329bb6d0e5f68b9/Interface/AddOns/Blizzard_DeprecatedCombatLog/Deprecated_CombatLog.lua#L18
[dr-merchant-d-ptr]: https://github.com/Gethe/wow-ui-source/blob/080976e9399794f5eecaa15a45b6afe82a741639/Interface/AddOns/Blizzard_Deprecated/Deprecated_11_0_5.lua#L11-L16
[dr-relic-d-ptr]: https://github.com/Gethe/wow-ui-source/commit/204e971c26a4eabb704f4fedef2e857403870846
[dr-merchant-relic-r-beta]: https://github.com/Gethe/wow-ui-source/commit/5b58f1ae94faabd5b6b145edd3d40a563eed5e42
[dr-settings-d-era-loader]: https://github.com/Gethe/wow-ui-source/blob/8681bc05e92f528c52c6a0b4ad1556688154ce71/Interface/SharedXML/Settings/Settings.xml#L19
[dr-settings-d-retail-loader]: https://github.com/Gethe/wow-ui-source/blob/f0084386950fe3dc31a1d61de33b364e268cf66b/Interface/SharedXML/Settings/Settings.xml#L18
[dr-settings-d-wrath-loader]: https://github.com/Gethe/wow-ui-source/blob/3006c90fedfc06ce3fbc0c246424202eda50bbb0/Interface/SharedXML/Settings/Settings.xml#L19
[dr-combatlog-retail-restrictions]: https://github.com/Gethe/wow-ui-source/blob/e97025bc56d48bac9341aae1cc5f4ec07d17ef6e/Interface/AddOns/Blizzard_APIDocumentationGenerated/CombatLogDocumentation.lua#L129-L136
[dr-combatlog-retail-secure]: https://github.com/Gethe/wow-ui-source/blob/e97025bc56d48bac9341aae1cc5f4ec07d17ef6e/Interface/AddOns/Blizzard_APIDocumentationGenerated/CombatLogSecureDocumentation.lua#L44-L48
[dr-combatlog-old-call]: https://github.com/Gethe/wow-ui-source/blob/368c551ebe17ff537b6df543a79bb9871016cd64/Interface/AddOns/Blizzard_CombatLog/Mainline/Blizzard_CombatLog.lua#L3245
[dr-unitbuff-classic-gate]: https://github.com/Gethe/wow-ui-source/blob/057e2e1429765a2b9e9eb100889f2b7e50317307/Interface/AddOns/Blizzard_Deprecated/Blizzard_Deprecated.toc#L4-L9
[fresh-master-wrapper]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/WoW%20API%20Wrappers.lua
[fresh-pr-wrapper]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/src/WoW%20API%20Wrappers.lua
[fresh-pr-spell-calls]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/src/Classes/Spell.lua#L13-L22
[fresh-master-player-spell]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Classes/Spell.lua#L61-L69
[fresh-forever-player-shim]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L4-L25
[fresh-pr-rank-adapter]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/src/WoW%20API%20Wrappers.lua#L353-L389
[fresh-forever-rank-scan]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Classes/Spell.lua#L283-L309
[fresh-master-preset]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Settings/Pages/General.lua#L243-L262
[fresh-blizzard-menu-template]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_SharedXML/Mainline/UIDropDownMenuTemplates.xml#L137-L143
[fresh-blizzard-mouse-handler]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_SharedXML/Mainline/UIDropDownMenuTemplates.lua#L19-L24
[fresh-dropdown-button-note]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_SharedXML/DropDownToggleButton.xml#L2
[fresh-catalyst-boe]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Modules/Catalyst.lua#L225-L230
[fresh-catalyst-upgrade]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Modules/Catalyst.lua#L246-L251
[fresh-tooltip-warning-first]: https://github.com/Gethe/wow-ui-source/blob/6eca162dbca161e850b735bd5b08039f96caf2df/Interface/SharedXML/Tooltip/TooltipDataHandler.lua#L499-L507
[fresh-tooltip-warning-current]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_SharedXMLGame/Tooltip/TooltipDataHandler.lua#L408-L416
[fresh-debug-harvester]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Classes/Item.lua#L605-L614
[fresh-item-constant-recipe]: https://github.com/Gethe/wow-ui-source/blob/135bcb0078dfd6cf243398fdc6ced1fe5ffb07e4/AddOns/Blizzard_Deprecated/Deprecated_9_1_0.lua#L122-L127
[fresh-item-constant-mount]: https://github.com/Gethe/wow-ui-source/blob/135bcb0078dfd6cf243398fdc6ced1fe5ffb07e4/AddOns/Blizzard_Deprecated/Deprecated_9_1_0.lua#L200
[fresh-item-constant-removal]: https://github.com/Gethe/wow-ui-source/commit/532edb9c5c2930dcc60a2f59c48f8fb414652be1
[fresh-pr-cooldown-template]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/.contrib/.db/shared/lib/Functions/Function%20Templates.lua#L75-L106
[fresh-titansteel-output]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/db/Standard/ReferenceDB.lua#L45
[fresh-cooldown-restriction]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L326-L340
[fresh-cooldown-fields]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellSharedDocumentation.lua#L19-L28
[fresh-pr-combat-wrapper]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/src/WoW%20API%20Wrappers.lua#L421-L427
[fresh-pr-bloodsail]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/.contrib/.db/forever/zones/eastern%20kingdoms/stranglethorn%20vale.lua#L42-L59
[fresh-forever-bloodsail-output]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/db/Camelot/Categories/Zones.lua#L13206
[fresh-forever-cooldown-output]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/db/Camelot/ReferenceDB.lua#L29
[fresh-pr-vale]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/.contrib/.db/standard/02%20-%20Outdoor%20Zones/06%20Pandaria/Vale%20of%20Eternal%20Blossoms.lua#L24-L27
[fresh-pr-sod-aura]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/.contrib/.db/season%20of%20discovery/character/Achievements.lua#L63-L72
[fresh-pr-shared-aura]: https://github.com/ATTWoWAddon/AllTheThings/blob/a95fa465579b4014d6591acacf58e73af75c8127/.contrib/.db/shared/lib/Functions/Function%20Templates.lua#L24-L40
[fresh-spec-count-live]: https://github.com/Gethe/wow-ui-source/blob/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpecializationInfoDocumentation.lua#L137
[fresh-spec-count-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpecializationInfoDocumentation.lua#L46
[fresh-spec-count-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpecializationInfoDocumentation.lua#L46
[fresh-spec-count-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpecializationInfoDocumentation.lua#L46
[fresh-spec-count-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpecializationInfoDocumentation.lua#L46
[fresh-spec-count-forever]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpecializationInfoDocumentation.lua#L137
[fresh-spec-count-ptr]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpecializationInfoDocumentation.lua#L137
[forever-1602-announcement]: https://us.forums.blizzard.com/en/wow/t/the-wow-forever-patch-1602-public-test-realm/2452142/1
[forever-1602-manifest]: https://us.version.battle.net/v2/products/wow_classic_beta/versions
[forever-1602-build]: https://github.com/Ketho/BlizzardInterfaceResources/blob/0b85b21c1902e529389e8c3a29832e638c9ad663/README.md#L7-L17
[forever-1602-symbol-diff]: https://github.com/Ketho/BlizzardInterfaceResources/commit/0b85b21c1902e529389e8c3a29832e638c9ad663
[forever-1602-att-toc]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/AllTheThings.toc#L6
[forever-1602-att-flags]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/WoW%20API%20Wrappers.lua#L2-L8
[forever-1602-att-db]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/AllTheThings.toc#L101-L103
[forever-1602-camelot-config]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/.contrib/.db/forever/.config/forever.config#L7-L13
[forever-1602-att-name]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Classes/CharacterClass.lua#L283-L310
[forever-live-71427-diff]: https://github.com/Gethe/wow-ui-source/compare/733304ddcbc8d5253be566457fd2e95f59985d76...28a0b3411eda620d36866662e04400b8d27cdd2f
[forever-1602-symbols]: https://github.com/Ketho/BlizzardInterfaceResources/blob/0b85b21c1902e529389e8c3a29832e638c9ad663/Resources/GlobalAPI.lua
[forever-1602-tradeskill]: https://github.com/Ketho/BlizzardInterfaceResources/blob/0b85b21c1902e529389e8c3a29832e638c9ad663/Resources/GlobalAPI.lua#L4415-L4443
[forever-ptr-intl]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/IntlDocumentation.lua#L11-L295
[forever-ptr-unit]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitDocumentation.lua
[forever-ptr-chat]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/ChatInfoDocumentation.lua
[forever-ptr-book]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua
[forever-ptr-spell]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua
[forever-ptr-tooltip]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/FrameAPITooltipDocumentation.lua#L120-L133
[forever-ptr-spell-shim]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_DeprecatedSpellBook/Deprecated_SpellBook.lua#L4-L17
[forever-ptr-spell-loader]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_DeprecatedSpellBook/Blizzard_DeprecatedSpellBook.toc
[forever-ptr-spec-loader]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_DeprecatedSpecialization/Blizzard_DeprecatedSpecialization.toc
[forever-ptr-generic]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_Deprecated/Blizzard_Deprecated.toc
[forever-ptr-bank]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/BankDocumentation.lua
[forever-ptr-combat]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_DeprecatedCombatLog/Deprecated_CombatLog.lua#L18
[forever-ptr-bnet]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_DeprecatedBattleNet/Deprecated_BattleNet.lua#L36-L41
[forever-ptr-transmog]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_DeprecatedTransmog/Deprecated_Transmog.lua#L1-L11
[forever-ptr-chat-shim]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_DeprecatedChatInfo/Deprecated_ChatFrame.lua#L74
[forever-ptr-spec-shared]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpecializationSharedDocumentation.lua
[forever-ptr-doc-toc]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/Blizzard_APIDocumentationGenerated.toc
[forever-live-bank]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/BankDocumentation.lua#L322-L331
[forever-live-unit]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitDocumentation.lua#L1224-L1239
[forever-live-unmodified]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitDocumentation.lua#L2523-L2537
[forever-live-intl]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/IntlDocumentation.lua#L11-L14
[forever-live-subtext]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L578-L594
[forever-live-normalize]: https://github.com/Gethe/wow-ui-source/blob/28a0b3411eda620d36866662e04400b8d27cdd2f/Interface/AddOns/Blizzard_APIDocumentationGenerated/IntlDocumentation.lua#L291-L293
[forever-previous-export]: https://github.com/Ketho/BlizzardInterfaceResources/blob/bac27281b3eefc8d1cce526c96ad63a2039d41ad/README.md#L7-L17
[pet-ptr-before]: https://github.com/Gethe/wow-ui-source/blob/d5933a2b90802685e49fa74054132dffa60c145b/Interface/AddOns/Blizzard_Deprecated/Mainline/Deprecated_12_2_0.lua#L1-L15
[pet-ptr-after]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_Deprecated/Mainline/Deprecated_12_2_0.lua#L1-L17
[pet-ptr-caller]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_ChatFrameBase/Mainline/SlashCommandsOverrides.lua#L1-L5
[retail-ptr-current-diff]: https://github.com/Gethe/wow-ui-source/compare/1b7e7107d1f403ecbffa334516e711861f8eb15e..a8c7d2407d7189ef471eba5a8b6057f14c15d174
[retail-ptr-update]: https://github.com/Gethe/wow-ui-source/compare/d5933a2b90802685e49fa74054132dffa60c145b...f12160a6075f3cb1620c0b7ec8fc22aa547398fa
[ptr-dye-old]: https://github.com/Gethe/wow-ui-source/blob/d5933a2b90802685e49fa74054132dffa60c145b/Interface/AddOns/Blizzard_APIDocumentationGenerated/HousingDecorModeSharedDocumentation.lua#L76-L85
[ptr-dye-new]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/HousingDecorModeSharedDocumentation.lua#L76-L85
[ptr-buy-info]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/HousingCatalogUIDocumentation.lua#L83-L98
[ptr-buy-old]: https://github.com/Gethe/wow-ui-source/blob/d5933a2b90802685e49fa74054132dffa60c145b/Interface/AddOns/Blizzard_APIDocumentationGenerated/HousingCatalogUIDocumentation.lua#L604-L614
[ptr-buy-new]: https://github.com/Gethe/wow-ui-source/blob/f12160a6075f3cb1620c0b7ec8fc22aa547398fa/Interface/AddOns/Blizzard_APIDocumentationGenerated/HousingCatalogUIDocumentation.lua#L630-L639
[att-yell]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Modules/Social.lua#L291-L294
[att-sync-send]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/UI/Windows/Account%20Management.lua#L279-L289
[att-sync-receive]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/UI/Windows/Account%20Management.lua#L2577-L2580
[att-social-receive]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Modules/Social.lua#L82-L87
[att-name-selection]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Classes/CharacterClass.lua#L10
[att-tooltip-names]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Modules/Tooltip.lua#L1157-L1160
[att-tooltip-compare]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Modules/Tooltip.lua#L983-L1001
[att-tooltip-object]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Modules/Tooltip.lua#L1628-L1633
[att-generic-cooldown]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/.contrib/.db/shared/lib/Functions/Function%20Templates.lua#L246-L256
[att-pr-head]: https://github.com/ATTWoWAddon/AllTheThings/commit/a95fa465579b4014d6591acacf58e73af75c8127
[casc-4637015]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/AddOnsDocumentation.lua
[casc-4637037]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/BattleNetDocumentation.lua
[casc-4637043]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/ChatInfoDocumentation.lua
[casc-4637087]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/CurrencyInfoDocumentation.lua
[casc-4637095]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/GossipInfoDocumentation.lua
[casc-6225878]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/HousingCatalogUIDocumentation.lua
[casc-4637136]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemDocumentation.lua
[casc-4637124]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/ItemSocketInfoDocumentation.lua
[casc-4637139]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/MerchantFrameDocumentation.lua
[casc-4637155]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/PartyInfoDocumentation.lua
[casc-4637174]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/QuestLogDocumentation.lua
[casc-4637187]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/ReputationInfoDocumentation.lua
[casc-4637253]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpecializationInfoDocumentation.lua
[casc-4637244]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua
[casc-4637245]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellBookDocumentation.lua
[casc-4637267]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/TradeSkillUIDocumentation.lua
[casc-4637290]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitAuraDocumentation.lua
[forever-ptr-classic-a]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_Deprecated/Classic/Deprecated_1_15_8.lua#L18
[forever-ptr-classic-b]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_Deprecated/Classic/Deprecated_2_5_5.lua#L18
[account-guid-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/BattleNetDocumentation.lua#L111-L122
[account-guid-forever]: https://github.com/Gethe/wow-ui-source/blob/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac/Interface/AddOns/Blizzard_APIDocumentationGenerated/BattleNetDocumentation.lua#L225-L237
[account-guid-fptr]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/BattleNetDocumentation.lua#L225-L237
[account-guid-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/BattleNetDocumentation.lua#L120-L131
[account-guid-retail]: https://github.com/Gethe/wow-ui-source/blob/1b7e7107d1f403ecbffa334516e711861f8eb15e/Interface/AddOns/Blizzard_APIDocumentationGenerated/BattleNetDocumentation.lua#L225-L237
[account-guid-rptr]: https://github.com/Gethe/wow-ui-source/blob/a8c7d2407d7189ef471eba5a8b6057f14c15d174/Interface/AddOns/Blizzard_APIDocumentationGenerated/BattleNetDocumentation.lua#L219-L231
[account-guid-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/BattleNetDocumentation.lua#L111-L122
[account-guid-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/BattleNetDocumentation.lua#L120-L131
[active-status]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/.contrib/.db/shared/lib/Functions/Function%20Templates.lua#L75-L110
[att-spell-icon]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/WoW%20API%20Wrappers.lua#L258-L266
[bloodsail-hover]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/.contrib/.db/standard/02%20-%20Outdoor%20Zones/02%20Eastern%20Kingdoms/Stranglethorn%20Vale.lua#L73-L83
[bloodsail-limit]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/.contrib/.db/standard/02%20-%20Outdoor%20Zones/02%20Eastern%20Kingdoms/Stranglethorn%20Vale.lua#L16-L30
[bn-self-declaration]: https://github.com/Gethe/wow-ui-source/blob/1b7e7107d1f403ecbffa334516e711861f8eb15e/Interface/AddOns/Blizzard_APIDocumentationGenerated/BattleNetDocumentation.lua#L318-L330
[bn-self-first-live]: https://github.com/Gethe/wow-ui-source/blob/f5e304d258bb6a007385cfef58bee922beb4cd3c/Interface/AddOns/Blizzard_Deprecated/Shared/Deprecated_12_1_7.lua#L1-L8
[bn-self-live]: https://github.com/Gethe/wow-ui-source/blob/1b7e7107d1f403ecbffa334516e711861f8eb15e/Interface/AddOns/Blizzard_Deprecated/Shared/Deprecated_12_1_7.lua#L1-L8
[bn-self-loader]: https://github.com/Gethe/wow-ui-source/blob/1b7e7107d1f403ecbffa334516e711861f8eb15e/Interface/AddOns/Blizzard_Deprecated/Blizzard_Deprecated.toc#L11
[crimson-check]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/.contrib/.db/standard/02%20-%20Outdoor%20Zones/06%20Pandaria/Vale%20of%20Eternal%20Blossoms.lua#L21-L32
[crimson-mount]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/.contrib/.db/shared/modules/MountDB.lua#L784
[current-region-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/LocaleDocumentation.lua#L38-L44
[current-region-forever]: https://github.com/Gethe/wow-ui-source/blob/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac/Interface/AddOns/Blizzard_APIDocumentationGenerated/LocaleDocumentation.lua#L40-L46
[current-region-fptr]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/LocaleDocumentation.lua#L40-L46
[current-region-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/LocaleDocumentation.lua#L38-L44
[current-region-retail]: https://github.com/Gethe/wow-ui-source/blob/1b7e7107d1f403ecbffa334516e711861f8eb15e/Interface/AddOns/Blizzard_APIDocumentationGenerated/LocaleDocumentation.lua#L40-L46
[current-region-rptr]: https://github.com/Gethe/wow-ui-source/blob/a8c7d2407d7189ef471eba5a8b6057f14c15d174/Interface/AddOns/Blizzard_APIDocumentationGenerated/LocaleDocumentation.lua#L40-L46
[current-region-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/LocaleDocumentation.lua#L38-L44
[current-region-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/LocaleDocumentation.lua#L38-L44
[forever-compare]: https://github.com/Gethe/wow-ui-source/compare/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac..3b81db7609867165b32032d9bc852a4ef6add27d
[forever-minimap]: https://github.com/Gethe/wow-ui-source/blob/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac/Interface/AddOns/Blizzard_APIDocumentationGenerated/MinimapFrameAPIDocumentation.lua#L319-L327
[forever-ptr-minimap]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/MinimapFrameAPIDocumentation.lua
[forever-ptr-scroll]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_SharedXML/SecureScrollTemplates.xml
[forever-refresh]: https://github.com/Gethe/wow-ui-source/compare/28a0b3411eda620d36866662e04400b8d27cdd2f..2b3f09328bec9bc7ccc08aa3a15090d0307d86ac
[hardcore-active-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/GameRulesDocumentation.lua#L212-L218
[hardcore-active-forever]: https://github.com/Gethe/wow-ui-source/blob/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac/Interface/AddOns/Blizzard_APIDocumentationGenerated/GameRulesDocumentation.lua#L240-L246
[hardcore-active-fptr]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/GameRulesDocumentation.lua#L240-L246
[hardcore-active-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/GameRulesDocumentation.lua#L212-L218
[hardcore-active-retail]: https://github.com/Gethe/wow-ui-source/blob/1b7e7107d1f403ecbffa334516e711861f8eb15e/Interface/AddOns/Blizzard_APIDocumentationGenerated/GameRulesDocumentation.lua#L276-L282
[hardcore-active-rptr]: https://github.com/Gethe/wow-ui-source/blob/a8c7d2407d7189ef471eba5a8b6057f14c15d174/Interface/AddOns/Blizzard_APIDocumentationGenerated/GameRulesDocumentation.lua#L276-L282
[hardcore-active-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/GameRulesDocumentation.lua#L212-L218
[hardcore-active-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/GameRulesDocumentation.lua#L212-L218
[player-diplomacy]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Modules/FactionData.lua#L33-L44
[pre-cata-runecloth]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/.contrib/.db/shared/lib/Functions/Function%20Templates.lua#L231-L235
[ptr-refresh]: https://github.com/Gethe/wow-ui-source/compare/f12160a6075f3cb1620c0b7ec8fc22aa547398fa..a8c7d2407d7189ef471eba5a8b6057f14c15d174
[ptr-spell-icons]: https://github.com/Gethe/wow-ui-source/blob/a8c7d2407d7189ef471eba5a8b6057f14c15d174/Interface/AddOns/Blizzard_APIDocumentationGenerated/SpellDocumentation.lua#L678-L694
[region-name-forever]: https://github.com/Gethe/wow-ui-source/blob/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac/Interface/AddOns/Blizzard_APIDocumentationGenerated/ExpansionDocumentation.lua#L55-L61
[region-name-fptr]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/ExpansionDocumentation.lua#L55-L61
[region-name-retail]: https://github.com/Gethe/wow-ui-source/blob/1b7e7107d1f403ecbffa334516e711861f8eb15e/Interface/AddOns/Blizzard_APIDocumentationGenerated/ExpansionDocumentation.lua#L55-L61
[region-name-rptr]: https://github.com/Gethe/wow-ui-source/blob/a8c7d2407d7189ef471eba5a8b6057f14c15d174/Interface/AddOns/Blizzard_APIDocumentationGenerated/ExpansionDocumentation.lua#L55-L61
[region-ruleset]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/WoW%20API%20Wrappers.lua#L58-L104
[region-storage]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/src/Classes/CharacterClass.lua#L10-L30
[regional-names-forever]: https://github.com/Gethe/wow-ui-source/blob/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitDocumentation.lua#L536-L542
[regional-names-fptr]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitDocumentation.lua#L536-L542
[regional-names-retail]: https://github.com/Gethe/wow-ui-source/blob/1b7e7107d1f403ecbffa334516e711861f8eb15e/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitDocumentation.lua#L536-L542
[regional-names-rptr]: https://github.com/Gethe/wow-ui-source/blob/a8c7d2407d7189ef471eba5a8b6057f14c15d174/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitDocumentation.lua#L546-L552
[release-config]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/.github/workflows/Release.yml
[retail-refresh]: https://github.com/Gethe/wow-ui-source/compare/ff5f9e75ada8a1114ee161bf83b6ae7dcf80dd32..1b7e7107d1f403ecbffa334516e711861f8eb15e
[rule-active-era]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/GameRulesDocumentation.lua#L198-L209
[rule-active-forever]: https://github.com/Gethe/wow-ui-source/blob/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac/Interface/AddOns/Blizzard_APIDocumentationGenerated/GameRulesDocumentation.lua#L225-L237
[rule-active-fptr]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/GameRulesDocumentation.lua#L225-L237
[rule-active-mists]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/GameRulesDocumentation.lua#L198-L209
[rule-active-retail]: https://github.com/Gethe/wow-ui-source/blob/1b7e7107d1f403ecbffa334516e711861f8eb15e/Interface/AddOns/Blizzard_APIDocumentationGenerated/GameRulesDocumentation.lua#L261-L273
[rule-active-rptr]: https://github.com/Gethe/wow-ui-source/blob/a8c7d2407d7189ef471eba5a8b6057f14c15d174/Interface/AddOns/Blizzard_APIDocumentationGenerated/GameRulesDocumentation.lua#L261-L273
[rule-active-tbc]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/GameRulesDocumentation.lua#L198-L209
[rule-active-titan]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/GameRulesDocumentation.lua#L198-L209
[season-data]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/db/VanillaSOD/ReferenceDB.lua#L34
[season-ref]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/AllTheThings.toc#L40-L41
[season-xml]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/db/Vanilla/Database.xml#L18
[sporeggar]: https://github.com/ATTWoWAddon/AllTheThings/blob/e2705437443345b5c7d9c8a69adbb7bc4c3607ba/.contrib/.db/standard/02%20-%20Outdoor%20Zones/03%20Outland/Zangarmarsh.lua#L34-L41
[v-fptr]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/version.txt#L1
