# ATT 關聯圖驗證與遊戲內循環防護

[English](graph-validation-and-runtime-safety.md) · **繁體中文**

**目前有兩個唯讀檢查工具。** Parser 檢查任務前置條件，離線 Fill 工具驗證人工停止位置並重播循環候選。遊戲內追蹤仍是提案。各版本的調查與重播結果收錄在 [PR #2846][pr]。

任務可能誤把自己列為前置。玩家也可能用物品換到任務道具，完成任務後又獲得原本的物品。兩條路徑都有循環。維護者需要分別判斷前置條件能否滿足，以及 UI 能否安全顯示這條路徑。

## 目錄

1. [Parser 檢查](#1-parser-檢查) · 首階段範圍、麵包屑任務與 `sqreq`
2. [前置條件能否滿足](#2-前置條件能否滿足) · 判定規則與驗收測試
3. [Parser 診斷報告](#3-parser-診斷報告) · 人工審核、可重現的快照與局部圖
4. [Fill 與分支安全](#4-fill-與分支安全) · 現有防護與 `skipFull` 離線驗證
5. [未來的遊戲內追蹤](#5-未來的遊戲內追蹤) · 何時需要 `/att graph`，以及如何比對紀錄

## 1. Parser 檢查

### 只檢查，不匯出

在有來源資料的工作目錄中，切換到 `.contrib/.tools`，用 PowerShell 執行下列任一指令。預設檢查 Retail。

```powershell
.\Parser.exe check-quests
.\Parser.exe check-quests debug-nolog
.\Parser.exe check-quests debug-nolog 'baseconfig=../.db/standard/.config/retail/retail.config' 'config=../.db/season of discovery/.config/season of discovery.config'
```

`check-quests` 會載入指定的遊戲版本與開放階段，在 [`DataIntegrityAnalysis`][integrity] 結束後執行完整檢查，接著直接退出。過程中不會在 `db/` 建立目錄，也不會呼叫匯出器。檢查成功回傳零。Parser 失敗、門檻不合法或證實無法滿足的循環都會回傳非零值。自我參照若有可行的替代選項，只會警告。缺漏或衝突的資料留給維護者確認。

共用根設定、指定的 `baseconfig`（若有）、選用的 `config` 和 `json-directories` 下的每個 JSON 來源檔都必須各包含一個完整的 JSON 物件。三種 JSON 後端在獨立檢查時使用同一個讀取器。允許尾逗號。若有註解、用單引號包住字串、缺少分隔符號，或物件後還有其他內容，檢查就會失敗。

同一個 JSON 物件內，解碼後的鍵名必須唯一。例如 `"sqreq"` 和 `"s\u0071req"` 即使值相同也算重複，錯誤訊息會指出檔案與鍵名。不同物件或不同設定層仍可使用相同鍵名。

每層設定都會先檢查再套用。`root-addon`、`root-data`、`shared-data` 和 `db-relative` 必須是非空白字串。`json-directories`、`wago-directories` 和 `PreProcessorTags` 必須是由非空白字串組成的陣列。省略欄位會繼承先前設定，指定 `[]` 可清空目錄或標記清單。覆寫值不合法時，檢查器會指出檔案和欄位並停止，避免選錯 Lua 分支。

`DataPhase` 必須是 Parser 可辨識的資料片名稱，且不能是 `UNKNOWN`。`DataPatch` 接受兩種格式，主版本都必須大於零。各欄位須在 32 位元有號整數範圍內，編碼結果須在 64 位元有號整數範圍內。

- 單一數字的編碼為 `主版本 × 10000 + 次版本 × 100 + 修訂版`。例如 `[11509]` 代表 1.15.9，採用 Parser 預設的 build 100000。
- 二至四個數字依序為主版本、次版本、修訂版和 build。省略的修訂版或 build 補零。次版本和修訂版各限 0–99，build 限 0–999999。七位數的 build 會使 `BEFORE` 判斷用的版本欄位錯位。

設定參數值空白、缺少必要檔案或載入及處理資料時發生錯誤，獨立檢查會在分析關聯圖前停止。即使有 `IGNORE_ERRORS`，仍會回傳非零值，也不會建立新快照。可從 `Quest prerequisites` 摘要確認實際檢查的版本與階段。

Parser 先檢查前置任務有沒有來源，建圖時才查任務定義。假設任務 31 以前置任務 99 為條件。若其他資料完全沒有 99，Parser 會回報 `Referenced Source Quest 99 has not been Sourced` 並停止，不會產生圖摘要。若有 `{npcID=98,questID=99}`，就能通過來源檢查，但仍缺任務 99 的定義。這時圖上會為每個受影響的陣營列出一筆 `missing`，單憑這項待確認結果仍會回傳零。

加上 `debug-nolog` 時，會在 `.contrib/Debugging/Graph/<dbRootFolder>/` 寫出 `prerequisites.json` 和 `prerequisites.md`。Retail 的子目錄是 `Standard`。未啟用除錯時，檢查器只在主控台顯示結果，不寫出圖檔或報告。

**檢查器禁止改寫資料庫。** 來源檔、交給匯出器的解析結果與 `db/` 下的生成檔都要保持原狀。只有正常匯出流程可以寫入資料庫。即使驗證錯誤讓建置中止，也要保留所有關係。

| 首階段檢查 | 回報內容 |
| --- | --- |
| 直接自我參照 | 任務把自己的 ID 列為前置。即使有其他選項能滿足條件，仍要指出這個欄位。 |
| 門檻不合法 | 要求數量超出可用範圍。列出要求數量與原始清單。 |
| 結構上的循環 | 顯示一條能回到同一任務的路徑，包含可選的前置關係。 |
| 無法滿足的前置條件 | 說明哪些任務即使有所有可能的外部入口，仍然達不到門檻。 |

一般互動式建置在[既有的引用檢查][references]之外，會執行前兩項檢查。自動建置（`auto`）和除錯建置會跑完四項。這些檢查結果不改變一般建置原有的匯出與回傳規則。要唯讀檢查並在發現錯誤時回傳失敗，請使用 `check-quests`。

### 建立任務前置關聯圖

- 沿著「任務 → 前置任務」的方向，依[單一 ID 與清單的讀取規則][ids]讀取 `sourceQuest` 或 `sourceQuests`，只算一次。Parser 會反向產生 [`nextQuests`][reverse]，若一起走，普通的任務鏈也會看似有循環。
- 依匯出器選定的主要物件類型，讀取解析後的任務和對應到 `questID` 的建構類型。NPC 或物品附帶的追蹤 ID 不會額外定義一個任務。每條邊都保留來源容器與欄位，可選的前置關係也會留下，方便人工檢查與 UI 測試。
- 聯盟和部落分開計算。各陣營的 `aqd` 或 `hqd` 欄位優先於共用欄位。即使父列已被排除，任務本身的陣營或種族限制仍可證明前置只屬於另一陣營，因而獲得豁免。僅憑父列限制無法判斷。忽略隱藏路徑下的任務規則，優先採用可見路徑的定義。找不到定義或資料互相衝突時，標記為尚未解析。
- 用 [Tarjan 演算法][tarjan]找出強連通分量（SCC），時間複雜度為 `O(V + E)`。同一個分量內的任務可以互相抵達。分量包含多個任務，或單一任務指向自己，就有循環。每個有循環的分量列出一條標明關係的路徑，圖中仍保留所有邊與共用前置。

### 麵包屑任務（Breadcrumbs）與 `sqreq` 如何互動

**麵包屑任務**會引導玩家前往另一個任務。當某個任務把麵包屑列為前置時，[`missingReqs`][missing] 不會把這個前置算入缺少數量。要看的是**被引用的前置任務**有沒有 `isBreadcrumb`。麵包屑任務本身仍可有自己的前置條件。

Parser 會把 [`sourceQuestNumRequired` 轉成 `sqreq`][threshold]。令 `N` 為原始清單長度。整數門檻 `k` 採用 `sqreq`，未設定時採用 `N`。明確設定為零是合法的。求解循環前先檢查 `0 ≤ k ≤ N`。清單非空時，ATT 用 `N - missing < k` 判斷前置是否不足。即使同一個前置符合多項條件，清單中的這一項也只能算一次。

同一筆資料若同時使用兩種門檻欄位，兩者必須表示同一個非負整數。例如 `sqreq=1` 和 `sourceQuestNumRequired=1.0` 只計一次。若值衝突，無論欄位順序如何都會在圖分析前匯入失敗。每個 JSON 物件都在合併前獨立檢查，包括 `g` 的子列和 `aqd`、`hqd` 的陣營覆寫。父列與覆寫列可以使用不同門檻。若門檻是大於 `N` 的整數，則會進入圖分析並回報 `invalid-threshold`。

讀取 Lua 時，Parser 會先比對同一列中指向同一欄位的不同鍵名。例如 `sourceQuestID=30` 與 `sourceQuests={30}` 只算一項。比對清單時保留順序。若別名衝突或 ID 不合法，無論 Lua 以何種順序列舉，都會停止匯入並指出檔案及欄名。陣營 ID 和 `aqd`、`allianceQuestData` 等陣營資料也適用。單數 `sourceQuest` 會另行併入清單。若在 Lua 表內重複使用**完全相同的鍵名**，建表時就已失去先前的值，檢查器無法還原。

`check-quests` 在捨入和去重前檢查門檻，並確認任務 ID 和前置任務 ID 都是正整數。非整數、布林值和數字字串都會導致匯入失敗。例如 JSON 的 `3.1e1` 正好等於 31，會正常匯入。`31.0000000000000001` 則會被拒絕，以免捨入後產生假的自我參照。設定中對應到 `questID` 的建構欄位也適用，包括 `hqt`、`hqtbr`、`characterUnlockQuestID` 和 `vignetteID`。

[任務 92106][mixed] 列出 92435 與 92635，`sqreq = 1`。假設兩個任務都尚未完成、都查得到，且 92435 會被算入缺少數量。92635 是麵包屑任務。

| 處理方式 | 計入門檻的數量 | 結果 |
| --- | --- | --- |
| 保留兩項，豁免 92635 | `2 - 1 = 1` | 達到門檻 1 |
| 刪除 92635，維持相同門檻 | `1 - 1 = 0` | 誤判 92106 被卡住 |

豁免只代表引用它的任務有一項條件已滿足。麵包屑任務本身仍未完成。

### Parser 能推論到哪裡

`missingReqs` 用於 [ATT 的任務資訊檢查][diagnostic]。它也會考慮完成狀態、目前角色的篩選條件、是否已接取、`locked` 與 [`altcollected`][alternate]。看到 `altQuests` 清單時，還需要替代任務已完成的證據。Lua 查不到任務時不會增加 `missing`，Parser 仍須回報這筆未解析的引用。

檢查器會記錄 `altQuests`、`lockCriteria`、`c` 與 `races` 等可能導致豁免的條件。Parser 將合併後的鎖定條件存到 `lc`。檢查器優先讀取該陣營覆寫的條件，未覆寫時讀取共用條件。空的鎖定條件會略過，其餘以扁平清單呈現，例如 `lockCriteria=[1,questID,1121]`。

除非已有確定的陣營篩選或麵包屑豁免，否則只在寬鬆的一遍才計入。檢查器不預設玩家已完成或已接取任務。另一個判斷 [`missingSourceQuests`][tracking] 會依追蹤設定決定是否計入麵包屑。[巢狀任務鏈][chain]還可能加入起始物品的前置條件。首階段的檢查範圍不包含這兩套規則。

## 2. 前置條件能否滿足

前置條件可滿足性（Prerequisite Satisfiability）關心的是能否找到符合條件的完成順序。假設 A 要求 B 或 C 擇一，B 又要求 A。若 C 沒有前置，就能按 `C → A → B` 的順序完成。若 A 改成要求兩者，完成 C 後，A 和 B 仍互相等待。這兩種情況的 SCC 完全相同。

### 找出進入循環的途徑

針對每種已解析的情境，在整個建置範圍內求**最小不動點**（Least Fixed Point）。這裡的「可達」只代表依照模型中的前置條件可以推導出來。遊戲可能還有其他限制。

1. 每個任務從門檻 `k` 扣掉豁免項目，算出尚缺數量。把結果小於或等於零的任務放進佇列，包含沒有前置的任務。只有情境明確提供已完成紀錄時，才把那些任務也加入。
2. 每個任務第一次可達時，透過反向索引找出引用它的任務。每一項**尚未豁免**的前置只扣一次。尚缺數量降到零，就把該任務放進佇列。不能為了啟動循環，就先假設其中一個任務可達。
3. 佇列清空時停止。保留原始關係與每項前置計入的原因，讓維護者能重現推導順序。

遇到未知條件時跑兩遍。保守的一遍不計入未知項目，寬鬆的一遍全數計入。寬鬆的一遍也允許缺漏或不合法的上游資料提供入口，避免把上游錯誤誤判為循環。上游本身的診斷仍要保留。

| 結果 | 證據與處理 |
| --- | --- |
| 可滿足 | 保守的一遍就能到達。列出入口或替代選項，保留循環作為 UI 測例。 |
| 模型中無法避開的循環 | 寬鬆的一遍仍留下一組互相等待的任務。即使把組外來源和所有可豁免的項目都算進去，組內每個任務仍不足 `k` 項。回報錯誤，列出路徑及各自尚缺的數量。 |
| 待確認 | 結果取決於特定條件、互相衝突的版本、缺漏資料或尚未完成的分析。指出還缺什麼證據。 |

在剩餘未滿足的依賴關係上重新計算 SCC，找出真正卡住的那一組。受牽連的下游任務要另外列出。即使圖中沒有循環，也可能有無法滿足的門檻。

### 回歸測試

在 Windows 上從專案根目錄執行[這組 Parser 測試](../.contrib/src/Parser/tests/QuestPrerequisites.Tests.ps1)。測試使用合成資料，涵蓋三個任務之間所有連線、合法門檻與麵包屑設定共 64,000 種組合，並逐一嘗試完成順序來驗算結果。
[命令列測試](../.contrib/src/Parser/tests/QuestPrerequisites.Cli.Tests.ps1)則以獨立程序確認結束碼、實際選用的版本與除錯輸出。

```powershell
.\.contrib\src\Parser\tests\QuestPrerequisites.Tests.ps1 -ParserPath .\.contrib\.tools\Parser.exe
.\.contrib\src\Parser\tests\QuestPrerequisites.Cli.Tests.ps1 -ParserPath .\.contrib\.tools\Parser.exe
```

| 測例 | 預期結果 |
| --- | --- |
| [#2844][quests-pr] 的 `3522 → 3522` 與 `4112 → 4112` | 回報兩筆自我參照。分別改用經確認的前置 3521 與 5891 後，兩筆警示都消失。 |
| 正常任務鏈及衍生的反向連結 | 不產生循環。兩條路徑都看得到共用前置。 |
| A 要求 B 或 C，B 要求 A，C 沒有前置 | 列出經由 C 的入口。改為兩者都要時，找出互相等待的兩個任務。自我參照即使有其他可行選項，也要回報結構問題。 |
| 高嶺 [39386、39417][high]、斯陀頌恩谷地 [52068][storm1]、[52069][storm2]、昇靈堡 [58184、58185][bastion]、蒼藍高地 [66141、66557、70627][azure] | 保留四組循環。麵包屑讓任務鏈能繼續，不應回報為無法避開的循環。 |
| [92106][mixed]、[72656][zero] 與 [90735][five] | 麵包屑即使已完成也只計一次。門檻零仍然有效。90735 需要七選五，四項不足，五項就夠。 |
| [SoD 79536][library] 列出 16 項卻要求 20 項 | 即使 16 項都完成也要回報門檻錯誤。[來源註記][books]指出還缺書籍任務，正確門檻留給維護者確認。 |
| 用陣列覆寫單一路徑、用字串覆寫目錄清單，或在 JSON 物件後加上註解 | 開關除錯輸出都會拒絕輸入，不會退回其他資料集。 |
| `DataPatch` 從 `[1,15,9,999999]` 變成 `[1,15,9,1000000]` | 前者選到 2.0.0 之前的分支，後者在執行 Lua 前就被拒絕。 |
| `g`、`aqd` 或 `hqd` 內的兩種門檻欄位互相衝突 | 兩種順序都會指出檔案與兩個欄名，不寫入新圖。兩欄相等時只計一次。 |
| 任務 31 的 Lua 同時有 `sourceQuests={31}` 和 `sourceQuestIDs={30}` | 交換順序或改用非整數 ID 一律拒絕。改為 `sourceQuest=31` 和 `sourceQuests={30}` 時保留兩項，兩項都必須完成。 |
| 同一個 JSON 子列重複宣告 `sqreq`，或同一設定層重複宣告 `DataPatch` | 在分析前拒絕該物件。兩值相同或鍵名使用跳脫字元也適用。 |
| JSON 建構欄位對應到 `questID` | 拒絕 `32.0000000000000001`，接受 `3.2e1` 為 32。自訂別名也適用。 |
| Lua 的 `sqreq=1.1`、`sourceQuestNumRequired=-0.1`、`sqreq=true` 或 `sourceQuest=31.2` | 建圖前停止。`sqreq=0` 仍然合法。 |
| 任務 31 需要 99，分別測試 99 完全沒有來源及只有 NPC 追蹤 | 前者無法通過來源檢查。後者兩個陣營各有一筆 `missing`。 |
| 陣營資料互斥或未確認替代任務已完成 | 結果受影響時標為待確認。不同情境的選項不可混用。 |

## 3. Parser 診斷報告

報告應列出建置版本、開放階段、檢視方式、來源欄位、路徑、門檻、已計入的項目與尚缺數量。每項豁免都要註明依據。在 [#2844][quests-pr] 中，自我參照指出問題所在，維護者還要靠來源證據才能知道 3522 的前置應為 3521。

由維護者確認關係是否正確。確認有誤時，另開變更修正來源，再重跑同一組檢查。合法循環保留下來測試 UI。證據不足時，記錄待確認事項並保持資料原狀。

### Parser 關聯圖快照（Parser Graph Dump）

即使沒有問題，JSON 快照也會包含**所有前置關係**。檢查器會在[判斷能否匯出][export]之前，將快照寫在[既有診斷輸出][debug]旁。若分析因例外中斷，部分結果會標記為 `complete: false`。分析完整仍可能發現錯誤。Parser 未提供版本識別碼時，`dataRevision` 為 null。

節點鍵包含陣營。`requirements` 記錄門檻 `k`、原始項目數與邊索引。`exempt` 中的 `filtered` 子集代表陣營豁免，其餘為麵包屑。`conditional` 標記可能依角色狀態豁免的項目。可滿足的循環用 `entry` 和 `counted` 說明入口與已計入的項目。阻塞循環的 `deficits` 按 `members` 的順序列出各自尚缺的數量，受牽連的其他任務另列於 `downstream`。

等價規則共用一組求解用的邊。每條規則的 `origins` 保留各個容器、來源欄位 `field`、門檻欄位 `thresholdField`，以及依照從 Parser 收到的順序排列的 `sources`。欄位為 null 表示未設定。共用的 `sourceQuests` 可以搭配部落專屬的 `hqd.sqreq`。若清單是 `[5, 0, 2]`，報告仍保留三個值，只有 2 和 5 會成為邊的終點。

用扁平的節點與邊清單保留共用目標及自我參照。未解析的輸入另外存放。節點、邊、分量成員、分量與檢查結果都採固定排序，遇到相同鍵再依條件和來源位置排序。按此順序選出代表路徑。排序後才編排檔案內從零開始的邊索引。排除時間戳記與本機路徑。

### 報告範例

**任務 42 要求先完成自己** · 範例建置 · `prerequisites`

任務 42 需要一項前置，循環外沒有可用來源。任務 43 也需要 42，屬於受影響的下游。修改資料前，先查證 42 的來源欄位。

```mermaid
flowchart LR
    q42["任務 42"] -->|Prerequisite| q42
```

<details>
<summary>供工具讀取的完整範例快照（JSON）</summary>

```json
{
  "schemaVersion": 1,
  "kind": "parserGraph",
  "dbRootFolder": "Example",
  "phase": "test",
  "dataRevision": null,
  "view": "prerequisites",
  "mode": "Full",
  "complete": true,
  "nodes": ["questID:42:faction:Alliance","questID:43:faction:Alliance"],
  "edges": [
    {"from":"questID:42:faction:Alliance","type":"Prerequisite","to":"questID:42:faction:Alliance","origin":"ParserDB","field":"sourceQuests","container":"Zones"},
    {"from":"questID:43:faction:Alliance","type":"Prerequisite","to":"questID:42:faction:Alliance","origin":"ParserDB","field":"sourceQuests","container":"Zones"}
  ],
  "requirements": [
    {"quest":"questID:42:faction:Alliance","k":1,"container":"Zones","breadcrumb":false,"slots":1,"conditions":"","origins":[{"container":"Zones","field":"sourceQuests","thresholdField":null,"sources":[42]}],"inputs":[0],"exempt":[],"filtered":[],"conditional":[]},
    {"quest":"questID:43:faction:Alliance","k":1,"container":"Zones","breadcrumb":false,"slots":1,"conditions":"","origins":[{"container":"Zones","field":"sourceQuests","thresholdField":null,"sources":[42]}],"inputs":[1],"exempt":[],"filtered":[],"conditional":[]}
  ],
  "unresolved": [],
  "downstream": ["questID:43:faction:Alliance"],
  "components": [["questID:42:faction:Alliance"],["questID:43:faction:Alliance"]],
  "findings": [
    {"code":"blocked-cycle","quest":"questID:42:faction:Alliance","severity":"error","message":"blocked-cycle questID:42:faction:Alliance 42 -> 42 via sourceQuests (1 quest). Even with all outside sources, 42 needs 1 of 1.","cycleEdges":[0],"members":["questID:42:faction:Alliance"],"deficits":[1]},
    {"code":"self-reference","quest":"questID:42:faction:Alliance","severity":"warning","message":"self-reference questID:42:faction:Alliance Zones.sourceQuests lists quest 42 itself."}
  ]
}
```

</details>

**驗收。** Markdown 報告用文字列出已確認的路徑。Mermaid 只畫出有問題的局部關係。任務 43 留在快照中。路徑過長或中斷時標明缺口，不自行補上一條閉合的邊。沒有發現問題時不畫圖。

分別在開啟與關閉除錯的情況下執行獨立檢查。比對執行前後的來源資料與既有資料庫檔案，兩種模式都不應建立資料庫。再對同一份輸入執行兩次除錯檢查，逐位元組比對兩份 JSON 與 Markdown 報告。測試時也要包含驗證失敗的案例。

[回到目錄](#目錄)

## 4. Fill 與分支安全

保留遊戲內既有的防護。若能重現問題，先找出第一個不安全的操作，再決定遊戲內要加什麼檢查。開啟視窗時不應掃描整個資料庫。

每個檢視方式只追蹤它實際會展開的關係，例如花費、獎勵、提供者、來源引用與符號查詢。在 [#2808][artifact-issue] 中，從 Restored Artifact 經過箱子、碎片、完好的文物與任務，可能再回到 Restored Artifact。回頭的獎勵應顯示為葉節點。最初的物品仍須顯示能買到什麼。

### 執行離線 Fill 檢查

在可信任的工作目錄根目錄，使用 Python 3.11 以上版本，並確認能從 PATH 執行 `lua5.1`。[檢查工具](../.contrib/src/FillGraph/check.py) 獨立於 Parser 執行，不會匯出、修正或寫入資料庫。

```sh
python3 .contrib/src/FillGraph/check.py --guards-only
python3 .contrib/src/FillGraph/check.py --cost-only
python3 .contrib/src/FillGraph/check.py --database Standard --faction Alliance
python3 .contrib/src/FillGraph/check.py --all
python3 .contrib/src/FillGraph/check.py --retail-items ".contrib/.db/standard/.config/.wago/12 - Midnight/Item.12.1.7.71586.csv"
python3 -m unittest discover -s .contrib/src/FillGraph/tests
```

- `--guards-only` 不載入 DB，直接檢查建構後的標題、從標題下方另開的 Fill、彈出視窗副本及獎勵回呼。測試在暫存副本移除必要旗標時，即使其他防護能擋住循環，也必須抓到遺漏。[已知位置](../.contrib/src/FillGraph/reviewed.txt) 變動時，先確認模型與測試，再更新清單。
- `--cost-only` 讀取生成 DB 的可見分類。每筆出現位置都是獨立入口。坐騎、寵物、玩具、配方或角色解鎖即使有 `itemID` 也保留原類型。只有模型涵蓋 `costCollectibles` 的類別能提供購買清單。沿用 ATT 的花費索引和物品變體規則，追蹤子列、獎勵、購買、提供者及任務起始物品（`qs`、`qss`）。遇到未知建構函式就中止該次建圖。
- Retail 的遭遇使用 `encounterID`。目前支援的 Classic 版本採用 ATT 的[遭遇建構函式](../src/Classes/Encounter.lua)，依第一個提供者建立 NPC 或物件。若沒有提供者，就依序查找 NPC、生物和任務給予者的 ID。節點識別與雜湊採用實際主鍵，仍可用 `encounterID` 搜尋。
- 只要該列有 `objectID`，[OBJECT](../src/Modules/Symlink.lua) 就會獨立於 COST 執行查詢。例如 Retail 遭遇 1626 保留遭遇身分，聯盟查詢物件 201873，部落查詢 202180。展開狀態會另外記錄次要 `objectID`，供重播與基準比對使用。無法判讀時，該查詢列為未解析。
- OBJECT 會排除 `objectID` 相同的候選列。若候選列與直接子項有相同 ATT 雜湊，則略過這次掛接，保留原本的 `g` 邊。不同位置的列也可能相符，孫節點不參與比對。`sym` 改變子項或 COST 從任務副本移除無關目標後，都要重新檢查。重播前分別比對原列及 ATT 新建副本的直接子項。若無法判讀雜湊，或兩者結果不同（例如 `nomerge` 子項只在原列匹配自己），該查詢列為未解析。物件 188367 下的任務目標可用 `ob:1:0` 排除重複掛接，但仍無法據此識別循環檢測所需的任務。
- OBJECT 也會檢查物件和候選列各自的有效 `difficultyID`，包括從父列繼承的值。兩端都指定難度時必須相同。無法判讀限制時，該查詢列為未解析。重播從兩端的 `objectDifficulty` 還原難度，JSON 的 `null` 表示沒有限制。
- 購買入口命中任務目標時，[COST](../src/Modules/Costs.lua) 只保留命中的目標與一般子列。副本以 `matchedObjectives` 記錄篩選結果，任務本身的識別維持不變。例如從物品 4239 進入任務 1582，只看到目標 1 和配方 8322。直接開啟任務仍能看到三個目標。重播時會將命中的目標交給 COST，並用任務 ID 與目標索引計算[目標雜湊](../src/Classes/Quests.lua)。無法確認所屬任務時，只保留該目標的出現位置。經過它的路徑無法證明循環已停止。
- [成就條件](../src/Classes/Achievement.lua)從 `achID` 或父列取得所屬成就。投影和重播都會保留條件與成就兩個 ID，脫離父列的副本也一樣。例如 `criteriaID:1:achievementID:21` 與 `criteriaID:1:achievementID:22` 的[雜湊](../src/Classes/base.lua)不同。無法確認所屬成就時，只保留出現位置，依賴這個識別的循環維持 `UNKNOWN`。
- 預設會在出現位置索引上執行 [Symlink.lua](../src/Modules/Symlink.lua)，每筆查詢都從空快取開始。採用 `pop`、`where`、`sub`、`prune`、`groupfill` 等指令執行後的最終結果。新建的標題或修改過的副本只屬於該筆查詢。反向引用由獨立的彈出視窗入口建立，副本會移除子列。預設使用 Standard 聯盟，`--all` 會跑所有版本的兩個陣營。
- 若副本脫離父層後只有雜湊輸入或 OBJECT 難度改變，檢查器會以副本的狀態重新解析一次 `sym`。再遇到需要額外解析的變形查詢就標為未解析。即使原件也缺同一目標，副本的實際查詢次數仍會分開計算。
- 可選用 `--retail-items` 指定對應版本的 Wago Item CSV。只有 Retail 會用 `InventoryType` 欄位處理 `invtype`。獨立的 `direct-cost-sym-items` 報告記錄檔名、筆數與 SHA-256。缺少資料列、無法呼叫 API、查無目標、解析超限都會列為未解析。正常篩選後結果為空則算已解析。

### 如何判讀 Fill 結果

分開看整份報告與個別已知循環分量的結果。

| 結果 | 判讀方式 |
| --- | --- |
| 圖的完整性（Graph Completeness） | `INCOMPLETE` 表示模型缺少證據。若套用人工停止位置後，從某個分量仍能走到未解析查詢，就列出路徑。無關的缺口不影響該分量的局部判斷。 |
| 循環安全性（Cycle Safety） | 立即執行和 FIFO 排程都走過每條已知內部邊，且停止結果一致，才列為 `STOPPED`。重複掛接是 `VIOLATION`。有邊沒走到（包括 COST 因 hash 相同而提早排除）或兩種模式結果不同，列為 `UNKNOWN`。未找到循環候選則為 `NO_KNOWN_CYCLES`。 |
| 人工停止位置（Manual Cut） | `GAP` 表示單靠 `skipFull` 仍有循環。即使重播能停止，或圖仍不完整，也能指出這類缺口。修改旗標前需人工審查該路徑。 |

重播使用精簡類別，每次只測一條路徑。複合查詢會把建圖時取得的結果交給 ATT 處理已解析結果的程式碼。隱藏分類、未建模的 Filler、即時角色篩選、跨查詢快取、分支互動與遊戲 API 時序都在範圍外。結束碼採保守判定，即使已知循環全部停止，圖不完整仍不能通過或作為基準。

讀取 DB 時，報告寫到 `.contrib/Debugging/Graph/<database>/` 下的 `fill-<view>-<faction>.json` 與 `.md`。可先看 Markdown 的局部 Mermaid 圖。第 1 版 `fillGraph` JSON 保留建構函式統計、查詢、未解析目標及每條關係兩端的展開狀態。

`--model FILE` 只驗證提供的有限模型，不執行 Lua，循環安全性標為 `NOT_REPLAYED`。請另外執行 [#2808 範例](../.contrib/src/FillGraph/tests/artifact.json)，`--guards-only` 不會讀取它。

```sh
python3 .contrib/src/FillGraph/check.py --model .contrib/src/FillGraph/tests/artifact.json
```

預期結果為 `GAP`（結束碼 1）。在範例副本將 `reward.skipFull` 設為 true 可切斷循環，擋住 `root` 則違反 `requiredOpen`。

將人工審核過的完整報告另存，再以相同範圍及選用的 Item 快照加上 `--baseline FILE` 比對每條分量內部邊，包括兩端的 `hashContext`、次要 `objectID` 和 OBJECT 難度。即使兩次重播都停止，資料位置、查詢或輸入改變仍可能需要重新審核。

早於 `fill.hashContextVersion = 2` 的基準可能漏記次要物件查詢，或將零階與缺值混為一談，須重新產生並經人工審核。每條 OBJECT 邊的兩端都要有 `objectDifficulty`。若來源也有 `g` 邊，基準還必須有 `fill.objectChildrenChecked = true`，避免把原本被排除的路徑誤認為已審核。舊模型仍可用於靜態檢查。

| 結束碼 | 意義 |
| --- | --- |
| 0 | `COVERED` 表示模型內的停止位置足夠。`NO_NEW_GAP` 允許已審核過的舊分量。 |
| 1 | `GAP` 或 `NEW_GAP` 表示需要審查。`VIOLATION` 表示必要行為失效或確實發生重複掛接。 |
| 2 | `UNKNOWN` 或輸入有誤。需檢查未解析指令、未走到的邊和變動的位置。已找到的循環仍會列出。 |

### 現有三種防護的範圍

| 防護 | 作用位置 | 限制 |
| --- | --- | --- |
| `skipFull` | [進入 Fill][entry] 時檢查該列與[上層路徑][parents]。[走訪時][guards]檢查目前這一列。 | 維護者必須在正確階段設定並保留旗標。脫離原路徑的副本可能失去保護。 |
| `FillData.Included` | 每次 Fill 建立新表，避免重複處理[部分已取得內容的列][included]。 | 部分列不會登記。新的 Fill 從空表開始。 |
| 祖先雜湊 | [`SkipFillingGroup`][guards] 沿原始 `parent` 連結比對雜湊。 | 上層路徑必須完整。兩種雜湊防護都依賴識別鍵正確匹配。 |

[`CreateHash`][hash] 用於合併資料。`nomerge` 會在重算時加入計數器，[複製物件][clone]卻可能沿用快取值。繼承的難度也可能改變。同一場首領戰的生物清單 `{12, 345}` 與 `{123, 45}` 都會附加 `12345`。顯示名稱可能重複或不存在。合併規則與下方的節點識別規則應分開處理。

明確設定 `rank=0` 代表一種變體。Lua 將零視為真值，因此配方 99 的雜湊為 `recipeID99.0`，省略 `rank` 時則為 `recipeID99`。只有明確指定零時，投影才會保留 `:rank:0`。

離線檢查器將下列欄位存入各展開狀態的 `hashContext`。重播時會把欄位還原到 Lua 物件，交由 ATT 計算雜湊。判斷是否回到同一節點時，節點識別保持不變。

| 資料列 | 重播保留的輸入 |
| --- | --- |
| NPC 或生物 | 實際生效的 `difficultyID`，包含繼承值。 |
| 首領戰 | `npcID`、實際生效的 `difficultyID`，以及依原順序取出的前三個生物 ID。`crs` 優先於 `cr`。 |
| 難度 | 依序採用實際生效的 `instanceID`、`headerID`、`symParent.instanceID`。 |
| 標題 | 依原順序保留職業清單 `c`，並使用陣營 `r`。若沒有 `r`，則依原順序保留 `races`。 |

空物件代表確認沒有額外欄位。`null` 代表無法可靠還原雜湊輸入。受影響的路徑不計入重播覆蓋率，無法據此證明循環會停止。

### 離線驗證 `skipFull`

針對每個檢視方式與階段建立有限模型。`V` 是展開狀態，`E` 是允許的步驟，`R` 是入口，`S` 是旗標實際阻止 Fill 的狀態。從已建立的列觀察旗標，涵蓋副本與回呼。另行定義哪些狀態必須停止（`requiredStop`）、哪些必須保持開放（`requiredOpen`）。單靠 Parser 快照無法得知這些規則。

```text
E_open = { (u, v) ∈ E | u ∉ S }
H      = reachable(R, V, E_open)
```

只在模型中移除停止狀態的向外步驟，再對 H 計算 SCC。H 無環，就是人工停止位置能擋住所有可達循環的充要條件。每個 `requiredStop` 都必須在 S 中，每個 `requiredOpen` 都必須在 H 中可達且不屬於 S。通過檢查的有限模型中，每走一步，最長剩餘路徑都會縮短。只要每一步會結束且只排入有限工作，展開就會終止。

```mermaid
flowchart LR
    R["入口"] --> B["B 必須保持開放"]
    B --> A["A 有 skipFull"]
    A -.->|blocked| B
    B --> C["C"]
    C --> B
```

擋住 A 之後仍有 `R → B → C → B`。在模型中試著擋住 C，讓 B 保持開放，重新檢查所有入口。逐一比對分量內所有邊與審核過的基準，因為單一路徑可能看不出新增的走法。

- **人工防護有缺口**。只靠人工設定的停止位置仍有循環。列出從入口到循環的路徑與循環本身，再開啟兩種雜湊防護重播。
- **失敗**。漏掉必要的停止位置、擋住必要路徑，或重播時在重複的實體上再次掛接子節點。
- **未知**。缺少步驟、旗標未知或檢查中斷。

### 修正展開行為時的規則

| 概念 | 用途 |
| --- | --- |
| 節點識別（Node Identity） | 在目前分支比對「類型、ID、必要的變體」。任務目標要包含所屬任務，成就條件要包含所屬成就，個別追蹤的 NPC 地點用 NPC 與任務區分。 |
| 邊的類型（Edge Type） | 說明這一列從哪裡來。經過 `Cost`、`Reward` 回到同一物品時，物品的識別不變。 |
| 展開狀態（Expansion State） | 結合識別、操作及相關條件來共用工作。每個等待結果的列仍須檢查各自的祖先。 |

複製、掛接或排程子節點前，先檢查包含根節點的當前路徑。略過不合法的連結，或把合法的重複項目顯示為獨立的葉節點，不複製子樹。遞迴複製與 [`AssignChildren`][assign] 都要防止同一個 Lua table 在 `g` 的當前路徑重複出現，沒有識別鍵的標題也一樣。[巢狀任務鏈][nested]可能在 Fill 之外建立連結。另一條分支仍可顯示相同子節點。

脫離原位置的副本與佇列中的工作都要保留顯示路徑。繼承的 [`sourceParent`][parent] 可能指向別處。每個請求都有自己的世代編號、深度上限與工作總額。跨幀累計嘗試、複製與重試。當幀時間用完就交還 Runner。總額耗盡時標明結果不完整，捨棄過期回呼。請求結束或取消時釋放引用。

### Fill 驗收測試

「已驗證」指離線 Lua 5.1 測例的結果。[雜湊對照組](../.contrib/src/FillGraph/tests/test_att.py) 在立即執行和 FIFO 兩種模式都能重現一次額外掛接。單憑這個結果無法推論遊戲內會無限循環。決定執行期上限前，先量測建立的列數、排隊工作量、記憶體峰值及最長單幀時間。

| 狀態 | 測例 | 結果 |
| --- | --- | --- |
| 已驗證 | 在測試副本移除必要的標題旗標 | 即使雜湊防護生效也能抓到遺漏。分別測試從上層走入及從標題下方另開 Fill。 |
| 已驗證 | [世界任務載入獎勵][reward] | 等待時停止，允許一次立即 Fill，加入獎勵前再次停止。各獎勵另行檢查。 |
| 已驗證 | 兩個任務的目標 1 各自連向另一個任務 | 兩個目標都能走到。第四步回到原始目標時停止。 |
| 已驗證 | 兩個成就的條件 1 各自透過 `nomerge` 物品連向另一個成就 | 兩個條件都能走到。兩種重播模式都在第六步偵測到重複掛接，回報 `VIOLATION`。 |
| 已驗證 | 兩個成就各有 NPC 99，並透過 `nomerge` 物品互相連結 | 難度相同時，第五步停止。只改其中一個難度，兩種模式都在第六步重複掛接。基準不能略過這筆 `VIOLATION`。 |
| 已驗證 | 兩個 NPC 同時換難度，或其中一個難度無法還原 | 換成相同的新難度後，與舊基準比對會得到 `NEW_GAP`。難度無法還原時回報 `UNKNOWN`。 |
| 已驗證 | 兩個 Classic 遭遇共用同一個遭遇 ID，經由 `nomerge` 物品互相連結 | 物件提供者相同時在第 5 步停止。只改其中一個提供者，兩種模式都在第 6 步偵測到重複掛接。 |
| 已驗證 | 物件提供物品，物品的 `sym` 又選回物件 | 難度相異時沒有這條提供關係。改為相同難度後，與原基準比對會得到 `NEW_GAP`。兩端都設 `nomerge` 時得到 `VIOLATION`。 |
| 已驗證 | 合成物品以 `sym` 選回任務 31 或 Retail 遭遇 1626 | 提供者改為符合次要 `objectID` 時得到 `NEW_GAP`。兩端都使用新雜湊時得到 `VIOLATION`。遭遇測試涵蓋兩陣營。 |
| 已驗證 | 目標 2 符合任務的 OBJECT 查詢 | 只有移除目標 2 的 COST 副本能再次掛接它。直接開啟任務時保留兩個目標。 |
| 已驗證 | 循環中的兩份配方 99 原先都沒有設定 `rank` | 只在一端加上 `rank=0`，兩種重播都得到 `VIOLATION`。兩端都加時能停止，但與原基準比對會得到 `NEW_GAP`。 |
| 已驗證 | 物件 9 已含物品 5，另一列物品 5 選回物件 9 | 只保留 `g`，結果為 `COVERED`。將子項換成物品 6 後得到 `NEW_GAP`。若物件 9 設有 `nomerge`，則得到 `VIOLATION`。 |
| 已驗證 | 無關目標包含支付用的物品 | 從購買入口排除該分支。直接開啟任務時保留。 |
| 已驗證 | #2808 花費與獎勵對照組 | 一般副本回到原點時停止。全新 `nomerge` 雜湊會出現 `reexpanded`。 |
| 已驗證 | 尚未建模的入口 | 回報覆蓋範圍不完整。 |
| 未來目標 | 以全新 `nomerge` 雜湊走過 `A → B → A` | 第一次回到 A 就停止。保留購買項目和回頭的獎勵葉節點。 |
| 未來目標 | 兩條路徑共用子節點或 API 查詢 | 保留兩條合法路徑，只停下形成循環的分支。重建後忽略舊結果。 |
| 未來目標 | 不同變體、重複標題或標題包含自己 | 保留相異的子節點。即使關閉 Parser 檢查，複製與設定上層連結都能終止。 |
| 未來目標 | 很深的鏈或很寬的無環圖 | 額度用完就停止工作並清空佇列。 |

[回到目錄](#目錄)

## 5. 未來的遊戲內追蹤

**暫緩實作 `/att graph`。** 等到有實際事件無法用相符版本的資料與離線重播解釋，再評估錄製工具。以下指令與格式都是提案。Parser 檢查可以獨立運作。

**執行期建立的循環**仍可能從 Parser 輸入與檢視規則預測。要確認**只有執行期才可能出現的循環**（Runtime-only Cycle），必須有一條必要的邊只能由遊戲現場的資料提供。要在遊戲內記錄同一條分支回到祖先的過程、客戶端版本、ATT 修訂版、設定，以及提供該邊的確切輸入，再核對同版的來源與衍生查詢。只有 API 呼叫、延遲回呼或不完整的快照，都不足以證實。

查詢任務標題只會更新文字。[世界任務][world]可以在工作副本中加入或補充獎勵。若建置資料已有相同獎勵，只畫一條邊，並列兩份證據。

### 建議的錄製與匯出方式

- 即使沒有詳細錄製，也保留第一次停止的路徑並累計重複次數。只存放有大小限制的純量值。排除仍在使用的物件、玩家識別資訊、聊天、機密值與原始 API 回傳內容。
- 開啟詳細錄製時才配置環形緩衝區。初期可測試 2,048 筆事件、10 份異常快照，每條儲存路徑最多 64 個節點。字串與總位元組數也要設限。記錄溢出數量，事件被覆寫時保留快照。錄製不改變顯示篩選。
- 在 Fill 之外處理格式。獨立的 `AllTheThingsGraphDebug` SavedVariables 項目只暫存玩家主動儲存的最新一份 UTF-8 JSON 字串。離線讀取時只解析資料，不執行檔案。

| 提議中的指令 | 效果 |
| --- | --- |
| `/att graph start` | 開始新的事件紀錄，保留異常快照。 |
| `/att graph stop` | 凍結事件紀錄並維持防護。 |
| `/att graph report` | 顯示可複製的摘要。 |
| `/att graph export` | 顯示詳細純文字。 |
| `/att graph export saved` | 暫存 JSON，重載介面或登出時寫入。 |
| `/att graph clear` | 釋放紀錄與暫存匯出，保留 Session History。 |

### 共用格式與模擬範例

Parser 關聯圖快照與遊戲內追蹤（Runtime Graph Trace）共用格式版本、帶類型的節點識別鍵與有方向的邊。只有 `dbRootFolder`、`phase`、`dataRevision` 與 `view` 相符時，才用 `(from, type, to)` 比對。拒絕不支援的格式版本。建置版本未知或不相容時標為未確認。保留來源、條件和所有可能的匹配作為證據。檢查端點與索引是否有效。索引僅在各自的檔案內有意義。

以下是 MiniList 的**模擬測例**。請求 5 在第 20 幀等待，第 22 幀由回呼 8 補上尚未解析的獎勵。

```text
ATT MiniList | 1 次循環 | 請求 5
物品 7
  Cost [ParserDB] -> 任務 42
  Reward [GameAPI] -> 物品 7（已在這條路徑上）
保留獎勵顯示。停止展開物品 7。
```

```mermaid
flowchart LR
    item["物品 7"] -->|Cost - ParserDB| quest["任務 42"]
    quest -.->|Reward - GameAPI| item
```

<details>
<summary>MiniList 檢視方式的快照提案（JSON）</summary>

```json
{
  "schemaVersion": 1, "kind": "parserGraph",
  "dbRootFolder": "Example", "phase": "test", "dataRevision": "example-1",
  "view": "minilist", "mode": "Full", "complete": true,
  "nodes": ["itemID:7", "questID:42"],
  "edges": [
    {"from": "itemID:7", "type": "Cost", "to": "questID:42", "origin": "ParserDB", "field": "cost"}
  ],
  "unresolved": [{"from": "questID:42", "type": "Reward"}],
  "components": [["itemID:7"], ["questID:42"]],
  "findings": []
}
```

</details>

<details>
<summary>對應的遊戲內追蹤，包含模擬回呼（JSON）</summary>

```json
{
  "schemaVersion": 1, "kind": "runtimeTrace",
  "dbRootFolder": "Example", "phase": "test", "dataRevision": "example-1",
  "view": "minilist", "complete": true, "droppedEvents": 0,
  "attVersion": "example", "clientBuild": "test",
  "nodes": ["itemID:7", "questID:42"],
  "edges": [
    {"from": "itemID:7", "type": "Cost", "to": "questID:42", "origin": "ParserDB"},
    {"from": "questID:42", "type": "Reward", "to": "itemID:7", "origin": "GameAPI"}
  ],
  "requests": [
    {"id": 5, "generation": 2, "root": "itemID:7", "window": "MiniList"}
  ],
  "events": [
    {"seq": 1, "frame": 20, "request": 5, "node": "itemID:7",
     "operation": "ExpandCosts", "decision": "expand"},
    {"seq": 2, "frame": 20, "request": 5, "node": "questID:42",
     "parentSeq": 1, "edge": 0, "operation": "LoadRewards", "decision": "wait", "callback": 8},
    {"seq": 3, "frame": 22, "request": 5, "node": "itemID:7",
     "parentSeq": 2, "edge": 1, "operation": "ExpandCosts", "decision": "leaf",
     "callback": 8, "reason": "cycle", "ancestorSeq": 1}
  ],
  "incidents": [
    {"request": 5, "reason": "cycle", "decision": "leaf", "count": 1,
     "pathEdges": [0, 1], "ancestorDepth": 0, "truncated": false}
  ]
}
```

</details>

**驗收。** 在同一個請求內沿著 `parentSeq` 回溯。根事件被覆寫時，異常快照的 `pathEdges` 仍保留路徑。以 `droppedEvents` 記錄遺失數量，縮短路徑時標示 `truncated`，有任何遺失就把 `complete` 設為 false。明確標出缺口。即使追蹤完整，也只涵蓋錄到的請求。未開啟詳細錄製時省略 `events`。

確認純文字與 JSON 一致，重新排序邊並更新索引後仍能比對，修訂版不符時則不自動匹配。只查詢標題不會新增邊。清除追蹤後必須釋放儲存空間。

[回到目錄](#目錄)

[pr]: https://github.com/ATTWoWAddon/AllTheThings/pull/2846
[integrity]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/.contrib/src/Parser/Framework/Framework.Processing.cs#L490-L508
[references]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/.contrib/src/Parser/Framework/Framework.Processing.cs#L4610-L4630
[ids]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/lib/Table.lua#L20-L45
[reverse]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/.contrib/src/Parser/Framework/Framework.Processing.cs#L2529-L2536
[tarjan]: https://epubs.siam.org/doi/abs/10.1137/0201010
[missing]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/src/Classes/Quests.lua#L2087-L2122
[threshold]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/.contrib/src/Parser/Framework/Framework.cs#L1526-L1528
[mixed]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/db/Standard/Categories/Holidays.lua#L8385-L8400
[diagnostic]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/src/Classes/Quests.lua#L1028-L1046
[alternate]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/src/Classes/Quests.lua#L2048-L2058
[tracking]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/src/Classes/Quests.lua#L2066-L2086
[chain]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/src/Classes/Quests.lua#L3143-L3177
[quests-pr]: https://github.com/ATTWoWAddon/AllTheThings/pull/2844
[high]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/db/Standard/Categories/Zones.lua#L79203-L79204
[storm1]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/db/Standard/Categories/Zones.lua#L91823
[storm2]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/db/Standard/Categories/Zones.lua#L91867
[bastion]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/db/Standard/Categories/Zones.lua#L106061-L106079
[azure]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/db/Standard/Categories/Zones.lua#L120946-L120966
[zero]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/db/Standard/Categories/Zones.lua#L121181
[five]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/db/Standard/Categories/Zones.lua#L142590
[library]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/db/VanillaSOD/Categories/SeasonOfDiscovery.lua#L120
[books]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/.contrib/.db/season%20of%20discovery/Season%20of%20Discovery.lua#L837-L862
[debug]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/.contrib/src/Parser/Framework/Framework.cs#L3828-L3839
[export]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/.contrib/src/Parser/Program.cs#L805-L822
[artifact-issue]: https://github.com/ATTWoWAddon/AllTheThings/issues/2808
[entry]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/src/Modules/Fill.lua#L705-L725
[parents]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/src/base.lua#L280-L286
[guards]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/src/Modules/Fill.lua#L555-L577
[included]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/src/Modules/Fill.lua#L511-L524
[hash]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/src/Classes/base.lua#L69-L123
[clone]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/src/Classes/base.lua#L588-L614
[assign]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/src/base.lua#L154-L167
[nested]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/src/Classes/Quests.lua#L3452-L3505
[parent]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/src/Classes/base.lua#L135-L138
[reward]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/src/Classes/Quests.lua#L3767-L3791
[world]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/src/UI/Windows/World%20Quests.lua#L34-L50
