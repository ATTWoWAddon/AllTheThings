# ATT 關聯圖驗證與遊戲內循環防護

[English](graph-validation-and-runtime-safety.md) · **繁體中文**

**設計提案**　本文提出檢查機制、除錯指令與驗收測試。多數原始碼連結指向 [`04c4527d33`][baseline]。第一章的套裝與世界任務重播使用 [`13ce77c928`][replay-revision]。[Fill 離線驗證](#離線驗證的調查結果)使用較新的版本。第五章重建 #2808 路徑時，使用玩家回報的版本 `ae961bd`。

## 導讀

想像你在小清單（minilist）裡點開一件物品，發現某個任務要收這件物品，完成後又會把它當作獎勵還給你。你當然想看到這份獎勵。但如果 ATT 接著又查「哪些任務會用到這件物品」，剛才的任務就會再出現一次，清單也會一直長下去。

**把獎勵顯示出來，這條分支展開到這裡就好。** 同一件物品仍然可以出現在其他任務底下。即使資料庫裡的每一筆關係都正確，介面也需要這層保護。

- **匯出前**，解析器（Parser）可以檢查這次建置的全部資料。關聯圖檢查器只能讀取資料。發現循環，還不能斷定資料有錯。資料是否符合遊戲實況，由維護者查證後判定。
- **遊戲內**，ATT 在建立介面時逐一檢查正在展開的分支。即使沒跑過離線檢查，或遊戲 API 稍後才補上一筆關係，防護仍要生效。

維護者還可以依照特定畫面的展開規則，[離線驗證手動設定的 Fill 停止位置](#如何形式化驗證-skipfull)。這些檢查都不需要在隨插件發布的資料庫（DB）裡增加欄位或檔案。

## 目錄

| 章節 | 快速跳轉 |
| --- | --- |
| [1. 從關聯圖到樹狀清單](#1-從關聯圖到樹狀清單) | [循環分類](#為什麼需要兩層檢查) · [任務資料來源](#遊戲-api-補了哪些資料) · [Lua 離線重播](#lua-離線重播結果) · [節點識別](#節點識別邊的類型與展開狀態) · [雜湊值的限制](#現有-hash-的限制) |
| [2. 匯出前如何檢查資料](#2-匯出前如何檢查資料) | [Parser 檢查](#parser-的離線驗證) · [驗證模式](#驗證模式) · [人工審核](#維護者如何審核檢查結果) |
| [3. 如何安全展開分支](#3-如何安全展開分支) | [三種防護](#現有三種-fill-防護的限制) · [驗證 `skipFull`](#如何形式化驗證-skipfull) · [調查結果](#離線驗證的調查結果) · [共用節點](#遊戲內如何展開清單) · [展開前的檢查](#遞迴之前就要檢查) · [跨幀處理](#跨幀時仍要沿用同一份額度) |
| [4. 如何收集除錯資料](#4-如何收集除錯資料) | [Parser 快照](#parser-的記憶體使用與除錯快照) · [遊戲內追蹤](#遊戲內的執行期追蹤) · [指令](#如何取得報告) · [純文字範例](#遊戲內的純文字報告) · [匯出](#複製與儲存追蹤紀錄) |
| [5. 如何追查循環](#5-如何追查循環) | [比對規則](#在遊戲外比對快照與追蹤紀錄) · [跨幀範例](#兩幀後才收到獎勵) · [Markdown 與 Mermaid](#用-markdown-與-mermaid-製作離線報告) · [驗收測試](#導入順序與驗收測試) |

## 1. 從關聯圖到樹狀清單

任務或物品可以看成一個**節點（Node）**。兩個節點之間的關係有方向，例如物品是某個任務的成本（Cost），或任務會給予某件獎勵（Reward）。這種有方向的關係叫作**有向邊（Directed Edge）**。

節點和邊合起來就是一張**關聯圖（Graph）**。ATT 會依照各種檢視（View）的規則，決定要沿著哪些邊走。例如，任務鏈會追溯前置任務，小清單則可能從物品查到任務獎勵。這些關係到了畫面上，就展開成一棵**樹（Tree）**，每個節點在清單中顯示為一列。

同一個節點可以出現在兩條不同的分支上。只有當我們沿著**同一條路徑走回先前經過的節點**時，才形成循環（Cycle）。

### 為什麼需要兩層檢查

**執行時建立的循環**描述的是介面如何組出這條路徑。Lua 逐列建立清單時，同一條分支可能回到先前出現過的實體。分類的關鍵在於 Parser 能否根據這次建置的輸入資料和這個檢視的展開規則，事先推導出整條路徑。

- **Parser 階段就能發現的循環**（Parser-detectable cycle）。每一條邊都能在建置輸入裡找到，或從這些資料推導出來。即使介面等到玩家開啟視窗才建立這些列，Parser 仍能預測這條路徑。下方[兩個實際案例](#att-的兩個實際案例)都屬於這一類。
- **只有在遊戲內才有足夠資訊辨識的循環**（Runtime-only cycle）。整條路徑中，至少有一條必要的邊必須靠遊戲內提供的資訊才能得知。Parser 應將這項輸入標記為未解析，ATT 則在取得這條邊時檢查目前的展開路徑。

兩類循環都可能出現在遊戲內的追蹤紀錄裡。單憑一次 API 呼叫、延遲回呼，或一份不完整的快照少了某條邊，都無法判定循環的類別。分類前要先[比對證據](#在遊戲外比對快照與追蹤紀錄)。

#### ATT 的兩個實際案例

**[#2844 的前置任務][quests-pr]**

任務 3522 和 4112 各自把自己列為前置任務。啟用巢狀任務鏈（Nested Quest Chains）後，任務鏈的標題列成了自己的子項目。這份 PR 在 Lua 5.1 下重現了 `AssignChildren` 的堆疊溢位。Parser 可以把這些自我參照列出來讓維護者審核。介面也必須阻止標題列掛到自己底下。

**[#2808 的 Restored Artifact][artifact-issue]**

玩家回報，開啟小清單後，記憶體用量從約 600 MB 增加到超過 6 GB。根據 [Fill 的修正說明][fill-fix]，從 Restored Artifact 出發，經過箱子、碎片、一件完好的考古文物和對應任務，最後又回到 Restored Artifact。

以玩家提到的 Pristine Branding Iron 為例，[這條路徑的五條邊](#生成資料庫裡的-restored-artifact)在當時的 DB 裡就找得到。Parser 可以在匯出前列出這條循環。遊戲端則應保留獎勵，只停止展開這一列。

#### 遊戲 API 補了哪些資料

[Retail 建置設定][retail-json]會載入任務 JSON。[離線擷取工具][harvest-rewards]會把固定和可選的物品獎勵寫入 `g`，[Parser 再依任務 ID 合併資料][quest-merge]。[`questDB.json` 的任務 31793][quest-json]已列出物品 87399，登入前的[生成資料][quest-2808]也有這份獎勵。

| 遊戲內查詢 | 對關聯圖的影響 |
| --- | --- |
| [任務名稱 `quest.name`][quest-fields] | [查詢名稱][quest-title]時，快取裡找不到就可能呼叫 `RequestLoadQuestByID(id)`。只傳 ID 會更新名稱，不會登記要補獎勵的任務物件。 |
| [目標文字][objective-text]、[進度][quest-progress]、[完成狀態][quest-state]、[剩餘時間][quest-timer] | 這些值會影響顯示、篩選，或決定既有的任務目標物品是否仍算成本。這些查詢不會提供獎勵。 |
| [任務追蹤視窗][tracker-log] | 遊戲提供任務 ID 和任務日誌的分組標題。視窗用 `sourceQuestID` 從 ATT 查出[後續任務][tracker-next]。 |
| [世界任務視窗的地圖查詢][world-map] | 遊戲提供目前可見的任務和座標，視窗可以把任務掛到地圖下。 |
| [世界任務視窗的獎勵查詢][world-rewards] | `TryPopulateQuestRewards` 讀取[物品連結][rewards]和[貨幣][currencies]，在任務物件的副本上[合併 ATT 資料][merge-rewards]。可能新增子節點，也可能只補充既有項目的資訊。 |
| [Debugger 的任務對話紀錄][debug-dialog] | 可以記錄固定與可選的物品獎勵、法術或配方、貨幣、目標和任務提供者。這些資料存入 [`AllTheThingsDebugData`][session-history]，供 Debugger 的 Session History 使用。 |

[任務資料回呼][callback]只會在 `QuestsToPopulate` 裡有待處理的任務物件時，才重試獎勵查詢。[一般清單][list-rewards]和[任務彈出視窗][popout-rewards]裡對應的呼叫都已註解。單憑收到回呼，還無法判斷這筆關係最早出現在哪個階段。

#### Lua 離線重播結果

**這次調查沒有證實任何 Runtime-only cycle。** 這些離線測試用 Lua 5.1 執行 ATT 程式碼，API 回覆由測試模擬，沒有擷取遊戲用戶端的實際回傳資料。

**套裝彈出視窗**　玩家[開啟彈出視窗][popout-event]時，[套裝處理函式][gear-sets]會呼叫 `C_TransmogSets.GetAllSets`、`GetVariantSets` 和 `GetAllSourceIDs`。同一筆成員關係會用到兩次。先從外觀來源查出所屬套裝，再列出每個套裝的成員，找到相符的紀錄時，也會把原本的外觀來源列進去。

以 [Arcanist Crown][crown-source]（物品 16795）為例，經過套裝 [Arcanist Regalia][regalia] 的路徑是 `sourceID:6880 → setID:910 → sourceID:6880`。[Retail 的套裝成員表][crown-membership]已經把 910 和 6880 列在同一筆紀錄裡。檢查器只要結合[這份 Parser 輸入][set-input]和彈出視窗的展開規則，就能推導出兩個方向。**這個循環由 Lua 在執行時建立，Parser 在匯出前就能預測。**

處理函式會[複製來源紀錄][gear-clone]。兩列 6880 代表同一個外觀來源，各自使用一張 Lua 資料表。沿著 `g` 往下走不會回到原本那張表。套裝列的 `skipFull = true` 讓 [Fill][replay-skip] 停在套裝這一層。只在測試副本上移除這個旗標後，Fill 會走到套裝成員，這時祖先雜湊值檢查仍會擋下重複的來源。兩次都沒有無限展開。

**比較兩份快照**　每次測試都只在快取放入一筆 Retail 生成的來源紀錄。測試分別用 [Retail][retail-sets] 和[公開測試服（PTR）][ptr-sets]的 CSV 模擬套裝與變體的 API 回覆，再觸發 `OnNewPopoutGroup`。下表列出各次重播中，哪些套裝 ID 會讓路徑回到原本的外觀來源。

| `sourceID` | Retail 12.1.7.71401 | PTR |
| --- | --- | --- |
| [6880][crown-source] | [910][crown-membership] | 910 |
| [64642][decapitator-source] | 無 | [6278][decapitator-ptr] |
| [169412][shawl-source] | [2465][shawl-cosmic]、[2578][shawl-eternal] | 2465、2578、[2407][shawl-ptr] |
| [180250][splitter-source] | 無 | [6284][splitter-ptr] |

這四個 ID 共對應七筆來源紀錄，搭配兩份快照和兩種 Fill 模式（立即執行與排程執行），共跑了 28 組測試。Fill 都沒有繼續展開重複出現的來源列。

以 Eternal Gladiator's Splitter（物品 192283）為例，只有換成 PTR 輸入後才出現 `sourceID:180250 → setID:6284 → sourceID:180250`。這說明版本差異可能改變路徑。單看 CSV 無法確認玩家的用戶端會回傳哪些套裝。例如，[套裝 6278][set-6278] 的旗標符合 [Parser][set-flags] 對 [`DoNotDisplay`][display-flag] 的判定條件。

**世界任務**　獎勵資料就緒後，[`TryPopulateQuestRewards`][reward-order] 先對任務執行 Fill，再恢復 `skipFull = true`，接著才加入 API 獎勵。[任務更新][reward-dgu]時會[再執行一次 Fill][reward-update]，這次會[停在任務這一層][fill-entry]。

測試把物品、貨幣兩種獎勵分別搭配立即回覆和延遲回覆。在快取裡找不到相符獎勵的條件下，四組模擬都掛上了獎勵，Fill 都沒有進入獎勵節點。這次未測試合併既有獎勵子樹的情況，也沒有重現 Cost → Reward 循環。

#### 當遊戲補上最後一條邊

另設計一個**模擬測試**，讓 Parser 只知道任務成本，將獎勵標為未解析，再透過延遲回呼補上獎勵。這個測試刻意讓建置資料缺少一條邊，用來驗證防護機制的決策，與 #2808 的回報和上面的世界任務重播分開看。

```text
ATT 資料    物品 A ── 作為成本 ──► 任務 B
遊戲 API    任務 B ── 給予獎勵 ──► 物品 A

介面        物品 A
            └── 任務 B
                └── 物品 A（顯示獎勵，在此停止展開）
```

第五章的[跨幀範例](#兩幀後才收到獎勵)會沿著同一條路徑，說明獎勵資料晚了兩幀（frame）才抵達時，ATT 要如何處理。

### 節點識別、邊的類型與展開狀態

Parser 和遊戲裡的 ATT 必須對「什麼算同一個節點」有一致的判斷。遊戲端可以從已載入的欄位算出識別鍵。C# 和 Lua 應使用同一組測試案例。

| 概念 | 要回答的問題 | 範例 |
| --- | --- | --- |
| **節點識別（Node Identity）** | 走到了哪個對象？ | 物品 A。依類型、ID 和必要的版本資訊來識別。 |
| **邊的類型（Edge Type）** | 是透過什麼關係走到這裡的？ | 任務 B 獎勵物品 A，所以通往 A 的這條邊是 `Reward`。 |
| **展開狀態（Expansion State）** | 接下來要做什麼？ | 在目前的檢視畫面查詢哪些東西可以用 A 購買。這個操作叫 `ExpandCosts`。 |

#### 分支要在哪裡停下來

在[物品和任務的例子](#當遊戲補上最後一條邊)裡，起點和最後的獎勵都是物品 A。如果把「怎麼走到這裡」也算進節點識別鍵，`(A, Root)` 和 `(A, Reward)` 就會被判為不同節點。等 ATT 發現重複時，可能已經又繞了一圈。

| 準備展開的項目 | 從哪條邊進來 | 處理方式 |
| --- | --- | --- |
| 物品 A | 無，這是根節點 | 查詢哪些項目會消耗 A。 |
| 任務 B | `Cost` | 查詢 B 的獎勵。 |
| 物品 A | `Reward` | 這條路徑上已經有 A。把獎勵顯示為沒有子項目的葉節點（leaf），不再執行 `ExpandCosts`。 |

檢查祖先節點時，只比較**節點識別鍵**。保留**邊的類型**，方便除錯，也方便判斷停止展開後要怎麼顯示這筆關係。

**展開狀態**用來判斷同一個請求裡有哪些工作可以共用。它包含節點識別鍵、操作，以及會影響結果的展開情境（Expansion Context），例如目前套用的篩選條件。

兩列可以共用一次查詢，但收到結果後，各自都得把子項目和自己路徑上的祖先比對。即使接下來要執行的操作不同，也不能因此再次展開同一個祖先。

#### 如何選擇穩定的識別鍵

同一次建置內，可以先從 `(type, ID)` 開始。任務 42 和物品 42 是不同的節點。遇到只靠類型和 ID 無法區分的情況，就要補上必要資訊。

- [任務目標][objective]要包含所屬任務和目標索引。
- 成就條件要包含所屬成就和條件 ID。
- 如果物品的不同版本會展開出不同內容，應保留能區分版本的修飾值（modifier）。

工作排入佇列前就要記下這些值。識別鍵不應包含進入節點的邊、操作、深度、請求 ID 或完整路徑。要是識別鍵隨著路徑愈走愈長，每次繞回原點，看起來都會像到了新節點。

[Mote of Nasz'uro 的資料][motes]說明了只看 NPC ID 可能會把不同紀錄合在一起。NPC 205876 出現在多個地點，其中兩處分別由任務 76182 和 76183 追蹤。要區分這兩處，應使用 `(npcID, questID)`。如果只是查 NPC 名稱，仍然只需要 NPC ID。

#### 現有 `hash` 的限制

ATT 用 [`CreateHash`][hash] 產生雜湊值（hash）來[合併清單項目][merge]，[`SkipFillingGroup`][skip] 也已經會比較雜湊值。現有的合併規則可以保留。若要把雜湊值用於祖先檢查，必須能保證同一節點的所有副本都相等，而且不同節點一定不相等。

| 情況 | 可能發生的問題 |
| --- | --- |
| `nomerge` 與複製物件 | 設有 `nomerge` 時，每次計算雜湊值都會加入計數器的值。[`CreateObject`][clone] 複製欄位時會略過[快取的雜湊值][skip-hash]，[`CloneClassInstance`][class-clone] 卻可能把快取值一起複製。能否偵測到重複，可能取決於複製方式和第一次讀取雜湊值的時機。 |
| 從上層繼承的難度 | NPC 和首領戰的雜湊值可能取決於[繼承的欄位值][relative]。更換父節點後，快取可能仍反映先前的難度，新副本卻算出另一個值。 |
| 編碼無法區分欄位邊界 | 以同一場首領戰為例，`crs = {12, 345}` 和 `crs = {123, 45}` 串接後都會得到 `12345`。這個假設的碰撞範例說明，組成識別鍵的各個值需要明確的分隔方式。 |
| 標題重複 | 兩個「獎勵」標題可能有相同的雜湊值，底下的內容卻毫無關聯。只負責分組的標題列可以沒有實體識別鍵。 |
| 缺少識別資訊 | `CreateHash` 可能改用顯示文字，也可能沒有回傳值。顯示文字既可能重複，也可能因語系而改變。 |

如果某一列沒有穩定的識別鍵，就略過這一列的實體比對。繼續往下走時，仍要把後代節點和這一列之前的祖先比對。

即使遇到沒有識別鍵的列，也要在目前沿著 `g` 往下走的路徑上，檢查是否再次碰到同一個 Lua 資料表（table），並套用深度與工作量上限。一個資料表可以包含自己，兩個不同的資料表也可以代表同一個實體。

[回到目錄](#目錄)

## 2. 匯出前如何檢查資料

假設兩個任務互相把對方列為前置。如果兩邊的前置條件都必須滿足，玩家就無從開始。只要其中一邊接受其他前置任務，玩家就可能還有路可走。Parser 要同時看路徑和任務規則，才能區分這兩種情況。

### Parser 的離線驗證

建議在處理完指定的遊戲版本（flavor）和開放階段（phase）後，於 [`DataIntegrityAnalysis`][integrity] 接近尾聲時檢查關聯圖。每條邊都要記下起點與終點的識別鍵、關係類型、適用條件和來源欄位。能追溯到來源檔案時，一併記錄。

**檢查器絕對不能改寫資料庫。** 它可以在記憶體中建立自己的關聯圖，也可以輸出診斷資料，但必須讓下列三者維持原樣。

- 原始資料檔案。
- Parser 解析完成、準備交給匯出器的紀錄。
- `db/` 內已產生的檔案。

即使某個任務直接指向自己，檢查器也不得為了讓驗證通過，就刪除這條邊、改指其他節點或隱藏這筆關係。只有正常的匯出程序能把建置結果寫進 `db/`。

#### 先決定要查什麼，再選要走哪些邊

**前置任務**　沿著 `sourceQuests`，從任務往前置任務走（`quest → prerequisite`）。Parser 也會從反方向[推導出 `nextQuests`][next-quests]。若兩個方向都納入檢查，普通的兩段任務鏈也會被判為循環。

任務把自己列為前置時，直接回報。若循環涉及多個任務，還要確認哪些條件必須同時滿足。假設任務 A 的 [`sqreq`][requirements] 為 1，完成 B 或 C 任一個就可以接 A。即使 B 要求先完成 A，玩家仍可能透過 C 接到 A。

**介面展開**　只沿著該檢視畫面實際會展開的關係走。例如，從物品查到需要付出該物品的交易，再從獎勵回到原物品。提供者（Provider）、來源參照（Source Reference）和符號參照（Symbolic Reference）也只有在該畫面會沿著它們展開時才納入。尚未從 API 取得的資料標為未知。

在這種檢視中發現循環，就有了一條值得放進遊戲內測試的路徑。不能單憑這個發現就刪掉關係。

#### 找出循環並說明原因

使用 [Tarjan 演算法][tarjan]，將能沿有向邊互相抵達的節點分成**強連通分量（Strongly Connected Components，SCC）**。若圖中有 V 個節點、E 條邊，這一步的時間複雜度是 `O(V + E)`。一個分量只要包含多個節點，或只有一個節點但有一條邊指回自己，就含有循環。

把每個分量縮成一個節點後，會得到有向無環圖（Directed Acyclic Graph，DAG）。圖中的節點仍可能有多個父節點。若再選出一棵生成樹（Spanning Tree），就會丟掉部分路徑。Parser 應保留原本的關係，讓介面依需求展開。

每個含有循環的分量都要列出一條具體的循環路徑，標明每條邊的類型和當時的建置條件。列舉所有可能的循環，成本可能遠高於找出這些分量。檢查結果分成三類。

- 能證明無法繞過的前置任務循環，列為錯誤。
- 是否成立取決於其他條件的循環，標記為待審核。
- 合法的兌換循環，保留為診斷資訊。

即使驗證規則使建置中止，檢查器也必須保留資料原貌。

#### 驗證模式

| 提議的模式 | 執行時機 | 檢查範圍 |
| --- | --- | --- |
| 快速（Fast） | 每次建置 | 在[現有參照檢查][reference-checks]的同時，檢查直接指向自己的關係。 |
| 完整（Full） | 持續整合（CI）或完整建置 | 針對每種檢視分析 SCC，再依相依關係的規則分類。 |
| 深入（Deep） | 手動啟動離線分析 | 限制總工作量，模擬指定根節點與設定下的展開。量測深度、每個節點展開的分支數和重複展開次數，連沒有循環的情況也要測。 |

離線模擬要另外設定時間和記憶體上限。模擬中途停止時，結果應標記為未完成。

### 維護者如何審核檢查結果

以 [#2844][quests-pr] 為例，檢查器可以指出任務 3522 把自己列為前置任務。直接刪掉這筆關係，就連真正的前置條件也一起丟了。PR 裡的證據顯示，`sourceQuest` 應該填 3521。光看循環本身，推不出這個 ID。

審核時，先沿著回報的路徑找到來源欄位。若問題發生在遊戲內，可以[比對追蹤紀錄和關聯圖快照](#在遊戲外比對快照與追蹤紀錄)，確認哪些邊在匯出前就能推導出來。維護者依據證據決定下一步。

- **已確認資料有誤**　由維護者另外提交原始資料的修正，再針對相同遊戲版本、開放階段和檢視畫面重跑檢查。確認關係已符合預期，其他路徑也仍然可用。
- **資料正確**　保留關係，把這條路徑加入遊戲內的測試案例。如果展開過程有問題，就修正插件的展開邏輯。
- **證據不足**　維持資料原樣，記下還需要查證哪些事。

[回到目錄](#目錄)

## 3. 如何安全展開分支

展開一列之前，先檢查這個節點是否已經出現在目前分支的祖先之中。兩類循環都適用這條規則。停止一條分支後，其他分支和後續請求仍然可以沿著相同的關係展開。

### 現有三種 Fill 防護的限制

即使維護者漏設 `skipFull`，清單也可能正常展開完畢，因為兩個雜湊值檢查都有機會攔下這條分支。離線驗證時，單獨檢查旗標能擋住哪些路徑。遊戲內仍保留三種防護。

| 防護機制 | 在哪裡停止展開 | 可能漏掉什麼 |
| --- | --- | --- |
| `skipFull` | [進入 `FillGroups` 時][audit-entry]，檢查起始列及其[沿著 `parent` 往上找到的祖先][audit-parents]。逐層展開時，[`SkipFillingGroup`][audit-guards] 會停在設有旗標的列。原有的子列仍可顯示。 | 程式必須在正確的時機，替正確的列設定或保留旗標。副本脫離原本的父鏈或換了入口，保護就可能失效。 |
| `FillData.Included` | [每次 Fill 各有一張表][audit-entry]，[部分列填入內容後會登記雜湊值][audit-guards]，其他分支遇到相同值時就略過。 | 新請求從空表開始。強制展開等情況會略過登記。雜湊值改變或缺失時，先前的紀錄就比對不到。 |
| 祖先雜湊值 | [`SkipFillingGroup`][audit-guards] 沿著原始的 `parent` 連結往上找，遇到相同雜湊值就停止這條分支。 | 需要完整的父鏈與穩定的雜湊值。兩個雜湊值檢查都有[相同的限制](#現有-hash-的限制)，碰撞時也可能擋掉合法的列。 |

例如，[`BuildCost`][audit-header] 把旗標設在彈出視窗的「成本」標題上。[`COST` Filler][audit-purchases] 查詢可購買的項目時，走的是另一條路。[世界任務][audit-quest]等候資料時會設上旗標，執行一次立即 Fill 前先清掉，再於加入 API 獎勵前恢復。只檢查最後的值，就看不出過程中有沒有設錯。

### 如何形式化驗證 `skipFull`

**只靠人手設定的停止位置，還有沒有任何合法入口能走到循環？** Parser 快照提供資料之間的關係。離線檢查器還需要知道這個畫面的展開規則、各個入口，以及每一步實際生效的旗標。這些資訊只供離線檢查使用，不寫入隨插件發布的 DB。

在有限模型中，用 `V` 表示展開狀態的集合，`E` 表示可能的下一步，`R` 表示所有入口，`S` 表示 `skipFull` 生效的狀態。根物品和回頭的獎勵可以有不同的展開規則，兩列仍然共用同一個[節點識別鍵](#節點識別邊的類型與展開狀態)。

```text
E_open = { (u, v) ∈ E | u ∉ S }
H      = 從 R 出發，在 (V, E_open) 中可到達的部分
```

保留停止列和指向它的邊，只在模型中移除從它出發的邊。**只要檢查 H 是否無環，就能判定旗標是否擋下了所有可達循環。** 若每個狀態都能當入口，這等同於驗證 S 是否為有向圖的回饋頂點集（Feedback Vertex Set）。若只有特定入口，擋住進入循環的唯一路徑也能讓該循環無法到達。

維護者依畫面和階段，分別指定哪些狀態必須停止（`requiredStop`），哪些必須能走到並繼續展開（`requiredOpen`）。實際的旗標從 ATT 建立的列讀取。如果直接拿這些旗標當規格，漏設的地方也會從規格中消失。模型完整時，必須同時滿足三項條件。

- H 無環。
- 所有 `requiredStop` 狀態都在 S 中。
- 所有 `requiredOpen` 狀態都能在 H 中走到，且不在 S 中。

```mermaid
flowchart LR
    R["入口"] --> B["B 必須保持開放"]
    B --> A["A 已設 skipFull"]
    A -.->|已阻擋| B
    B --> C["C"]
    C --> B
```

A、B、C 原本屬於同一個強連通分量（SCC）。在 A 停止展開後，仍然能走 `R → B → C → B`。因此要在**套用旗標之後**重算 SCC。對每個仍含循環的分量，列出通往它的路徑和一條具體的循環，包含自指的情況。若 B 必須保持開放，可以試著在 C 停止，再檢查所有入口。候選位置交由維護者審核，檢查器不得改寫 DB，也不能一律封鎖同一物品 ID 的所有出現位置。

檢查器應區分以下三種情況。

- **覆蓋缺口**　只靠 `skipFull` 仍能走到循環。保留其他防護，重播這條路徑。
- **違反規則**　漏設必要的停止位置、擋住必須開放的路徑，或重播時在重複的實體上再次掛接子列。即使其他防護會掩蓋漏設，也要單獨驗證必要的停止位置。
- **無法判定**　若有未解析的轉移、未知的旗標或中途停止的測試，就不能判定安全。新增入口也要有對應的測試。

對通過檢查的模型，記錄從每個可達狀態出發的最長剩餘路徑長度。每往下展開一步，這個非負整數就會嚴格遞減。只要每個動作都會結束，且只沿模型中的邊排入有限的工作，就能證明展開會結束。即使如此，某一列仍可能多展開一次。

### 離線驗證的調查結果

獨立的 Lua 5.1 與 Python 原型使用 [`e02283b042`][audit-revision] 進行測試。在 [`ae5b0e692d`][audit-repeat] 重跑，統計數字與判定相同。原型使用 Kosaraju 演算法檢查 SCC。這份提案尚未把檢查器加入 ATT 或 CI。

**手動設定的停止位置**　92 項檢查全數通過。23 種標題與視窗情境分別測試立即和排程模式，既從父列往下走，也從標題下方的測試子列重新啟動 Fill。清除測試標題上的旗標後，兩條路徑都能繼續展開。另有 46 項檢查涵蓋彈出視窗的副本、獎勵載入等狀態變化。

在臨時的原始碼副本中，每次只改動一處 `skipFull` 的用法。31 處改動都觸發了測試失敗，其中 24 處原本直接設為 `true`。原型也會把已知的 Fill 呼叫、Filler 註冊和視窗事件處理函式與入口清單比對。這種文字掃描可能漏掉別名、間接呼叫，以及既有函式中的新分支。

另外，三個狀態能組成的 512 張有向圖，搭配八種旗標組合和三個入口選擇，共 12,288 組案例。用傳遞閉包獨立核對，循環判定都與 SCC 分析一致。

**生成資料**　掃描 Standard 的 18 個分類檔，分別保留直接建立的物品、貨幣和任務每一次出現的紀錄。沿著 `g` 的直接子列，以及 [`cost`、`qss` 和 `providers` 的反向查詢][audit-index]展開。每一筆紀錄都視為可能的入口，這批紀錄本身都沒有直接設定 `skipFull`。介面建立的標題另行測試。

| 觀察項目 | 結果 |
| --- | --- |
| 納入模型的資料 | 93,972 筆資料列，80,567 條可能的轉移。 |
| 只靠 `skipFull` 仍然可達的循環 | 71 個含環的 SCC，共 512 筆資料列，都沒有設定 `nomerge`。 |
| 保留三種防護重播 | 1,244 條路徑各跑一次立即模式和先進先出（FIFO）排程。兩種模式都實際走到這些分量裡的全部 1,660 條內部邊。 |
| Fill 停在哪裡 | 每種模式各有 200 條路徑在回到起點時停止，1,044 條較早遇到重複的實體就停止。2,488 次執行都沒有再次掛接子列。 |

**這 71 個分量顯示手動旗標仍有覆蓋缺口。** 受測路徑中，沒有任何一條證實存在只能在遊戲內發現的循環。重播使用 ATT 的 `FillGroups` 與 `COST`，搭配簡化的類別及模擬的遊戲輸入，每次只保留選定的路徑。即使每條內部邊都走過，仍有其他路徑、篩選條件、物品變體和 Filler 的組合尚未測試。

#### 是哪個機制擋住了 Restored Artifact

原型用調查版本裡的[箱子][audit-crate]、[文物的製作成本][audit-iron]和[任務][audit-reward]，重建 [#2808 的五步路徑](#生成資料庫裡的-restored-artifact)。根物品與回頭的獎勵都代表物品 87399。這條路上的列都沒設 `skipFull`。測試觀察的是獎勵列底下會不會再次掛出箱子 117387。

| 啟用的雜湊值檢查 | 獎勵副本的改動 | 再次掛出箱子 |
| --- | --- | --- |
| 兩者都啟用 | 無 | 否 |
| 只有祖先檢查 | 無 | 否 |
| 只有 `Included` | 無 | 否 |
| 兩者都停用 | 無 | 是 |
| 兩者都停用 | 設定 `skipFull` | 否 |
| 兩者都啟用 | 設定 `nomerge` | 是 |

**雜湊值穩定時，任一個檢查都能擋住這條路徑。** 只有第一列沿用原始設定。最後一組在測試副本中加入 `nomerge`。立即模式下，根物品的雜湊值仍是 `itemID87399`，獎勵列卻因[計數器][audit-counter]而得到 `itemID87399__1`，兩個檢查都沒認出回頭的物品。測試只追蹤到第一次重複掛接。這個模擬反例無法證明展開會無限持續、存在只能在遊戲內發現的循環（Runtime-only Cycle），或玩家當時經歷了相同的事件順序。

如果這個畫面必須讓根物品展開，可以考慮只在回頭的獎勵副本上停止。若連根物品一起擋住，玩家就看不到原本想查的購買項目。

### 遊戲內如何展開清單

保留現有的 [Fill 分層廣度優先展開方式和視窗的 Runner 排程器][runner]。開啟視窗或顯示浮動提示（tooltip）時，絕不能觸發整個資料庫的關聯圖掃描。

保留現有防護，依照離線檢查結果，判斷哪些位置需要在展開前加強檢查。

以 `A → B → D` 和 `A → C → D` 兩條路徑為例，兩邊都應該看得到 D。如果 D 又連回 A，兩條路徑各自在 D 回到 A 的地方停下來。即使畫面選擇共用查詢結果或省略重複的細節，循環防護也不能把另一條分支一起擋掉。

### 遞迴之前就要檢查

這三種防護都在 Fill 裡執行。像 [#2844][quests-pr] 那樣，在建立任務鏈時就把標題掛到自己底下，這些防護都來不及阻止。有些遞迴操作也會早於下一次 Fill 檢查。

- [處理成本的程式][costs]可能會呼叫 [`CreateObject`][clone]，而它會遞迴複製子項目。
- 任務對應邏輯雖然有[回溯檢查][backtrace]，[建立巢狀任務鏈的程式][nest-quests]卻會在一般的 Fill 迴圈之外就掛上群組。這些關係一旦建立，[`AssignChildren`][assign] 就會沿著 `g` 遞迴往下走。

這份提案建議讓 Fill、任務鏈和 API 獎勵處理共用同一套防護機制（guard）。每個候選項目在**複製、掛到父節點或排入佇列之前**，都要先做以下檢查。

1. **檢查請求。** 略過已經失效的工作，檢查深度和總工作量上限。為新列配置記憶體前，先把這次嘗試算進工作量。處理大量項目的迴圈和遞迴複製過程也要持續檢查，避免單次排程就超出額度。
2. **檢查目前路徑。** 比對候選節點和這條分支上所有祖先的識別鍵，包含根節點。遇到重複時，無效的連結就不掛到畫面上。合法的獎勵則另外建立一個葉節點，不複製子樹，也不再排程展開。
3. **保護父子關係。** 絕不能把正在使用的祖先資料表直接掛成子項目。複製子樹或設定父節點時，要追蹤目前沿著 `g` 走過的 Lua 資料表。發現同一張表時，必須在往下遞迴或覆寫它的父節點之前停下來。畫面上的每個副本都要有自己的父節點連結。

當 `parent` 欄位本身就代表畫面上的路徑，可以沿著它逐層往上查，並限制最多回溯幾層。要注意，[`sourceParent` 可能從其他位置提供繼承資訊][parent]。

還沒掛到畫面上的候選項目，以及已排入佇列的工作，都要保留指向路徑中前一個節點的連結。同一個父節點底下的分支可以共用前半段路徑。這樣每個候選項目最多花 `O(depth)` 的時間回溯，不必為每一列複製一整份祖先集合。

### 跨幀時仍要沿用同一份額度

每次從根節點開始展開，都會建立一個請求。請求有自己的工作量計數器，也會記下視窗的世代識別碼（Generation ID），用來判斷視窗是否已經重建。排入佇列的每條分支都要帶著自己的路徑，並指向同一個根請求。API 延遲回覆時，應從原分支接著執行，沿用剩餘的工作額度。如果使用者已經關閉或重建畫面，就丟棄這次回覆。請求結束或取消後，要釋放還在等待的參照。

[任務載入器][loader]會按任務 ID 合併請求。即使好幾列共用一次 API 查詢，每一列仍要保留各自的路徑。假設某任務會獎勵 A，兩條路徑收到同一份結果時，處理方式就不同。

- `A → Quest` 再走到 A，會回到祖先，要停止展開。
- `B → Quest` 再走到 A，這條路徑還沒經過 A，可以繼續展開。

如果只按任務 ID 快取「有沒有循環」的判斷，其中一列就會得到錯誤的結果。

| 限制 | 達到上限時怎麼做 |
| --- | --- |
| 分支深度 | 標記這條分支只展開了一部分，停止往下走。即使經過沒有識別鍵的群組，也要計入深度。 |
| 每個請求的總工作量 | 停止建立新列，也不再安排後續工作。標記結果不完整。每一次嘗試、複製和重試都要跨幀累計。 |
| 每幀的執行時間 | 可以暫停的工作先把控制權交還 Runner。恢復執行時沿用原本的計數器。 |

如果只限制每幀的執行時間，ATT 可能每幀都做一點，卻永遠做不完。即使每一幀都沒有超時，整個請求仍然需要總工作量上限。

[回到目錄](#目錄)

## 4. 如何收集除錯資料

Parser 的關聯圖快照（Parser Graph Dump）記錄一個檢視畫面有哪些已知關係。遊戲內的執行期追蹤紀錄（Runtime Graph Trace）則記下某個視窗實際發生的事。兩者採用[相同的 JSON 格式](#在遊戲外比對快照與追蹤紀錄)，讓維護者能在遊戲外比對資料，遊戲端也不必載入整張圖。

| 比較項目 | Parser 關聯圖快照 | 遊戲內追蹤紀錄 |
| --- | --- | --- |
| 要回答的問題 | 這個版本有哪些關係可以展開？ | ATT 嘗試展開哪條路徑？為什麼停下來？ |
| 涵蓋範圍 | 指定檢視下所有已知的節點和邊 | 異常快照，以及開啟詳細追蹤後保留的近期事件 |
| 資料來源 | 建置時已解析的資料，另列尚未解析的輸入 | 實際走訪時從 ATT 和遊戲 API 取得的關係 |
| 如何取得 | 建置時開啟 Parser 除錯模式。 | 檢視已發生的異常，或開啟追蹤重現問題，再匯出紀錄。 |

**依閱讀對象選擇格式。** 工具讀取有版本編號的 JSON 快照或追蹤紀錄。玩家在遊戲裡複製[純文字](#遊戲內的純文字報告)。維護者用同一份 JSON 產生 [Markdown 報告和 Mermaid 局部圖](#用-markdown-與-mermaid-製作離線報告)。這樣只要記錄一次事件，也不必在隨插件發布的 DB 裡增加資料。

### Parser 的記憶體使用與除錯快照

Parser 應在自己的記憶體中另外建立關聯圖，和交給 Lua 匯出器的紀錄分開存放。完整分析時，每個節點和每條有向邊各存一次，空間複雜度為 `O(V + E)`。分析完成並寫出需要的快照後，就釋放這些資料。

額外的節點識別鍵、邊的索引和 SCC 歸屬資訊一律不寫進 `db/`。遊戲端只在需要時算出識別鍵，保留目前的路徑、請求狀態和有限的診斷紀錄，絕不載入離線分析用的整張圖。

#### 什麼時候寫出快照

開啟 [Parser 除錯模式][debug-mode]後，應把**關聯圖本身**寫入 `.contrib/Debugging/Graph/<dbRootFolder>/<view>.json`。這個檔案和其他 [Parser 診斷資料][debug-output]放在一起，不會包含在[打包的資料庫][packaging]裡。

即使沒有發現問題，快照也要包含指定檢視下的所有節點和邊。Fast 模式在沒有要求快照時，可以略過建圖。只有實際計算過強連通分量的模式，才需要把分量寫進快照。

分析結束就應該立刻寫出快照。Parser 可能在一般的除錯匯出流程之前，就[因處理錯誤而提前返回][export-order]。這往往正是開發者最需要看到問題路徑的時候。分析中斷時，把 `complete` 設為 `false`。分析完整跑完，仍然可能有驗證錯誤。

#### 如何從快照看出自我參照

節點和邊各用一份平坦的清單表示。[現有的 JSON 診斷輸出][masked-links]會遮蔽可能產生遞迴的 `g` 和 `__parent` 連結。改用穩定的識別鍵指向節點，就能保留回到祖先的邊、指向自己的邊，以及多條路徑共用的目標，無須遞迴序列化整棵物件樹。

能取得適用條件與來源資訊時就一併記錄。未解析的輸入要分開列出，避免把尚未取得的 API 獎勵誤記成已觀察到的關係。

以下是假設資料。任務 42 和 43 都要求先完成任務 42，只有第一條邊回到自己的起點。邊的索引從 0 開始，所以檢查結果用 `"cycleEdges": [0]` 指出第一條邊。

<details>
<summary>展開任務 42 和 43 的 Parser 關聯圖快照（JSON）</summary>

```json
{
  "schemaVersion": 1,
  "kind": "parserGraph",
  "dbRootFolder": "Example",
  "phase": "test",
  "dataRevision": "example-1",
  "view": "prerequisites",
  "mode": "Full",
  "complete": true,
  "nodes": ["questID:42", "questID:43"],
  "edges": [
    {"from": "questID:42", "type": "Prerequisite", "to": "questID:42", "origin": "ParserDB", "field": "sourceQuests"},
    {"from": "questID:43", "type": "Prerequisite", "to": "questID:42", "origin": "ParserDB", "field": "sourceQuests"}
  ],
  "unresolved": [],
  "components": [["questID:42"], ["questID:43"]],
  "findings": [{"severity": "error", "cycleEdges": [0]}]
}
```

</details>

#### 如何讓每次輸出都能重現

節點、邊、強連通分量、分量內的成員和檢查結果都要按穩定的識別鍵排序。排序鍵相同時，再按關係、條件和來源位置決定順序。依這個順序挑出範例路徑，排完序再指定邊的索引。不要寫入時間戳記、記憶體配置計數器或只適用於某台機器的路徑。

快照檔案可以隨著關聯圖變大。同樣的輸入成功建置時，無論是否輸出快照，`db/` 下產生的每個 Lua 檔案都必須逐位元組完全一致。

### 遊戲內的執行期追蹤

[現有的 Fill 檢查][skip]可能停下一條分支，卻沒有留下原因。應該在防護機制做出決定的當下、被擋下的連結消失之前，記錄這個決定。等畫面建好再回頭走訪整棵樹，既看不到被擋下的連結，也可能再次觸發原本的遞迴問題。

#### 如何取得報告

**平常只記錄異常。** 偵測到循環、父節點連結無效、深度或工作量達到上限，或收到已失效的回呼時，保留第一次觸發該異常的路徑。記錄視窗、根節點、邊的類型和來源、能辨認出的重複祖先、處理決定與發生次數。

依檢視畫面、根節點、停止原因和停下來的路徑合併重複的異常。這樣就算玩家事前沒開詳細追蹤，事後仍能取得線索。不要每發生一次就往聊天視窗發訊息或跳出對話框。

**如果能重現問題**，先開始記錄，開啟一次有問題的清單，停止記錄後再匯出。以下指令仍在提案階段，操作流程沿用 [`/att timing` 的方式][timing-commands]。追蹤功能要獨立於 [`DebugMode`][filters]，避免開始記錄後反而改變玩家看到的清單內容。

| 提議的指令 | 執行結果 |
| --- | --- |
| `/att graph start` | 開始一份新的事件紀錄，保留自動擷取的異常快照。 |
| `/att graph stop` | 停止寫入事件紀錄，供後續檢視。循環防護仍然生效。 |
| `/att graph report` | 在[可複製的純文字報告][report-dialog]中顯示停止次數與第一條受影響的路徑。 |
| `/att graph export` | 開啟選定紀錄的詳細純文字版，供玩家複製。沒開詳細追蹤時，只列出異常快照裡的證據。 |
| `/att graph export saved` | 把選定的紀錄轉成 UTF-8 JSON，等下一次寫入 SavedVariables 時存檔，供離線工具使用。 |
| `/att graph clear` | 停止記錄，清除追蹤事件、異常快照、計數器與已保存的匯出資料。 |

#### 遊戲內的純文字報告

以下是[模擬延遲回呼](#兩幀後才收到獎勵)的簡短報告。第一行讓玩家看到哪個視窗發生什麼問題，接著逐步列出關係和當下觀察到的來源。

```text
ATT MiniList | 循環 1 次 | 請求 5
物品 7
  Cost [ParserDB] -> 任務 42
  Reward [GameAPI] -> 物品 7（這條路徑已經走過）
保留獎勵，停止展開物品 7。
```

如果事件還在，詳細版可以加上「第 20 至 22 幀 | 回呼 8 | 遺失 0 筆事件」。沒開詳細追蹤就省略幀數和回呼資訊。路徑有截短或事件有遺失都要明確標示。查不到名稱時，直接顯示類型和 ID，避免為了產生報告又觸發查詢。

#### 環形緩衝區與異常快照

先用下列數值做效能測試。這些是除錯資料的容量，與介面的展開上限分開設定。

- **環形緩衝區**（Ring Buffer）保留最近 **2,048 筆事件**。
- 另外保留最多 **10 份不同的異常快照**。
- 每條保存的路徑最多記錄 **64 個節點**。

開始詳細記錄時才配置環形緩衝區。緩衝區滿了以後，每加入一筆事件，就用固定時間覆寫最舊的一筆。

某種異常第一次發生時，直接從防護機制正在處理的請求複製當下的路徑，另存成快照。即使等待回呼時，緩衝區已經覆寫了根節點的事件，快照仍能保留路徑。快照存滿後，再遇到無法歸入現有快照的異常，就只按原因累計次數，不再擴大資料表。

每個請求都有一個只在本次執行期間有效的 ID，並與當時的視窗世代綁定。追蹤時記錄事件序號、幀、請求 ID、父事件、節點識別鍵、進入節點的關係、資料來源、操作和處理決定。用回呼 ID 串起不同幀的等待與回覆。回覆失效時，在原請求上記錄「已丟棄」，不改動後來重建的畫面。

只在已有安全可用的雜湊快取時，才考慮把它當成輔助資訊。絕不要為了寫紀錄特地計算雜湊值。只複製大小受限的純量值。只要保留群組、父資料表、回呼函式或視窗的參照，就可能讓整棵樹都無法被回收。

匯出時還要處理下列限制。

- 除了事件筆數，也要限制字串長度和匯出檔案的總大小。
- 匯出時才根據保留下來的紀錄組成請求、節點和邊的清單。即使原始事件已被覆寫，也要納入異常快照裡保存的路徑。
- 空間不足時優先保留異常證據。被覆寫或省略的事件都計入 `droppedEvents`。捨棄事件要整筆捨棄，縮短的路徑以 `truncated` 標記。只要有資料遺失，就把 `complete` 設成 `false`。匯出的 JSON 仍須符合格式。
- 即使緩衝區繞回開頭，事件序號也要繼續遞增。若父事件已經遺失，追蹤紀錄就會留下缺口。

#### 複製與儲存追蹤紀錄

一次匯出一種檢視畫面。先固定這次選取的紀錄，玩家要求檢視或複製時才產生純文字，指定存檔時才轉成 JSON。兩種格式都在展開迴圈之外處理，資料量大時再分批進行。

只收集診斷需要的欄位。寫入緩衝區或快照**之前**，就要排除玩家名稱、GUID、聊天內容、遊戲標記為機密的值（secret values）和 API 原始回傳內容。

讓玩家檢視文字，自行決定要分享的內容。若要提供離線分析資料，建議使用專用的 [SavedVariables 欄位][saved-vars] `AllTheThingsGraphDebug`，只保存玩家最近一次指定要儲存的 JSON 字串。[`AllTheThingsDebugData` 和 Session History][session-history] 維持原樣。

正常登出或重新載入介面後，玩家可以在自己的電腦上取出該欄位，只分享 JSON。遊戲當機時，尚未寫入的資料可能會遺失。離線工具只能把存檔當成資料讀取，絕不能執行檔案內容。

[回到目錄](#目錄)

## 5. 如何追查循環

先看異常快照裡的路徑。若追蹤紀錄裡也有事件，就從停止展開的地方沿著父事件一路回溯到根節點。再拿同一次建置、同一種檢視的快照來比對，確認哪些關係在 Parser 階段就已經知道。

### 在遊戲外比對快照與追蹤紀錄

兩種輸出共用同一套有版本編號的 JSON 格式。Parser 描述指定檢視下可能存在的關係。追蹤紀錄則呈現這次實際觀察到的部分，包含防護機制決定不再往下展開的邊。

| 欄位 | 兩種輸出共用的規則 |
| --- | --- |
| `schemaVersion`、`kind` | 格式第 1 版支援 `parserGraph` 和 `runtimeTrace`。遇到不認識的選用欄位可以略過。遇到不支援的格式版本，應拒絕讀取。 |
| `dbRootFolder`、`phase`、`dataRevision`、`view` | 比對前要確認遊戲版本、開放階段、資料修訂版和展開規則相同。使用現有建置資訊或明確指定的離線對照表。未知的值填 `null`。 |
| `nodes` | 每個節點用包含類型的唯一識別鍵表示，例如 `itemID:7`。需要額外資訊時，依固定順序附加，例如 `objectiveID:1:questID:42`。兩端都遵守相同的節點識別規則。 |
| `edges` | 每條邊都有 `from`、`type`、`to` 和 `origin`。兩端都必須出現在 `nodes` 裡。方向依介面走訪的方向，類型名稱的大小寫必須一致。來源可為 `ParserDB`、`GameAPI`、`RuntimeDerived` 或 `Unknown`。 |
| `complete` | 對 Parser 快照而言，代表分析是否完成。對追蹤紀錄而言，代表選定的紀錄是否完整保留。即使為 `true`，追蹤範圍也僅限於這次記錄的請求。 |

確認檢視相容後，用 **`(from, type, to)`** 比對邊。以 `Cost` 為例，方向從支付的物品指向消耗它的項目。`Reward` 則從獎勵來源指向給予的物品。保留資料來源、條件和來源欄位作為證據。如果有多筆符合，現有證據不足以區分，就全部保留。

分清楚**第一次觀察到這條邊的時間**和**最早能確認它存在的時間**。若快照已有某個獎勵，遊戲 API 也回報同一份獎勵，圖上只畫一條箭頭，註明兩個來源。即使回呼很晚才到，這條邊仍然是建置時就能知道的。若快照把這次查詢列為未解析，就另記追蹤時觀察到的結果，保留原始快照。若快照不完整，不能因為裡面少了一條邊，就斷定那條邊只會在遊戲內出現。

**要證實 Runtime-only cycle**，必須有遊戲內紀錄顯示同一條分支回到祖先。記下 ATT 修訂版、遊戲用戶端組建編號和檢視設定，指出哪一筆遊戲輸入補上了缺少的關係。再核對同版建置的輸入資料，連同[套裝成員反向查詢](#lua-離線重播結果)這類可推導的關係一起檢查。若版本不一致，或無法說明為什麼這條邊必須靠遊戲內的資訊才能得知，就將分類保留為「尚未證實」。

每個檔案都從 0 開始為自己的邊編號。**不能靠邊的索引、雜湊值、事件序號或 Lua 資料表的記憶體位址來跨檔比對。** 沒有實體識別鍵的清單項目，只保留檔案內的事件和父事件序號，別為了比對而虛構識別鍵或關係。

Parser 快照還可以包含 `unresolved`、`components` 和 `findings`。追蹤紀錄則會加上 ATT 版本、遊戲用戶端組建編號（build）、`requests`、`events` 和 `incidents`。

保留事件的執行順序。在同一份追蹤紀錄內，先按請求 ID 分組，再沿著 `parentSeq` 還原每條分支。兩列即使共用同一個節點和回呼，也可能各自有不同的父節點。沿著連結回溯前，先檢查邊的兩端和索引是否有效。碰到缺口或無效參照就停下，標記受影響的路徑。

### 兩幀後才收到獎勵

回到第一章的[物品和任務範例](#當遊戲補上最後一條邊)。這個測試用物品 7 代表物品 A、任務 42 代表任務 B。Parser 知道成本，獎勵仍標記為未解析。以下事件由測試刻意安排，讓模擬的小清單（`MiniList`）收到延遲的獎勵資料，與 #2808 的實際回報無關。

| 第幾幀 | 事件序號 | ATT 的處理方式 |
| --- | --- | --- |
| 20 | 1 | 開啟物品 7，查詢哪些項目會消耗它。 |
| 20 | 2 | 沿著 `Cost` 走到任務 42，等待編號 8 的回呼。 |
| 22 | 3 | 遊戲 API 回報獎勵是物品 7。事件 1 已經在這條路徑上放入物品 7，因此只把獎勵顯示為葉節點。 |

<details>
<summary>展開小清單的 Parser 關聯圖快照（JSON）</summary>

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
<summary>展開對應的遊戲內追蹤紀錄（JSON）</summary>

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

#### 如何解讀這兩份紀錄

除了根節點，其他事件都用 `edge` 指向進入該節點的那條邊。編號 8 的回呼在第 22 幀接續原本的請求。事件 3 的 `ancestorSeq` 指向事件 1，表示這次又回到了物品 7。即使環形緩衝區已經覆寫事件 1，異常快照裡依序排列的 `pathEdges` 仍能還原這段路徑。深度 0 代表根節點。

只匯出異常快照時會省略 `events` 欄位。若有 `events` 欄位，內容卻是空陣列，則代表曾開啟追蹤，但沒有留下任何事件。

若建置資訊缺漏或不相容，將這次比對標為未驗證，跳過自動配對。若事件遺失或只有部分紀錄，就把缺口顯示出來。追蹤紀錄裡沒看到某條邊，不能據此斷定它不可能出現。

### 用 Markdown 與 Mermaid 製作離線報告

每筆檢查結果或異常各用一段 Markdown，列出檢視畫面、資料版本、證據、路徑，以及建議的處理方式或實際採取的動作。保留文字路徑，即使閱讀器不支援 Mermaid 也能看懂。

1. 處理 Parser 的檢查結果時，依序讀取 `cycleEdges`。處理遊戲內異常時，依 `pathEdges` 找出首次經過該祖先、到再次回到該祖先的這段路徑。必要時可沿著同一請求內完整的 `parentSeq` 還原路徑。
2. 只畫出這段路徑上的邊和兩端的節點。即使屬於同一個強連通分量，也省略其他分支。完整關聯圖留在 JSON 裡。例如[自我參照範例](#如何從快照看出自我參照)只畫任務 42 指向自己，任務 43 仍保留在快照裡。
3. 限制圖的大小。路徑中斷或過長時，標示缺口，用文字列出能確認的路段。不要自行補上回到起點的箭頭。沒有發現問題時，只輸出摘要，無須畫圖。

#### 生成資料庫裡的 Restored Artifact

**#2808 · Retail `ae961bd` · 小清單 · 匯出前就能發現**

從玩家回報版本的[箱子與內容物][crate-2808]、[製作文物需要的碎片][iron-2808]，以及[觸發任務的物品與任務獎勵][quest-2808]，可以還原以下路徑。ATT 會把任務的啟動物品（`qss`）[索引為物品成本][starter-2808]。這張圖顯示生成的 DB 裡已有的關係，無法據此推斷玩家當時的事件順序。

`itemID:87399 → itemID:117387 → currencyID:677 → itemID:89176 → questID:31793 → itemID:87399`

```mermaid
flowchart TD
    artifact["Restored Artifact（87399）"] -->|Cost| crate["魔古考古碎片箱（117387）"]
    crate -->|Contains| fragments["魔古碎片（貨幣 677）"]
    fragments -->|Cost| iron["Pristine Branding Iron（89176）"]
    iron -->|Cost - qss| quest["任務 31793"]
    quest -->|Reward| artifact
```

**建議處理方式**　保留回到原物品的獎勵，將它顯示為葉節點。資料維持原樣，交由維護者審核。任務 31793 也會給物品 79869，但這件物品沒有參與循環，因此省略。

#### 測試紀錄裡的延遲獎勵

**測試 `example-1` · MiniList · 請求 5 · 循環 1 次**

`itemID:7 → questID:42 → itemID:7`

```mermaid
flowchart LR
    item["物品 7"] -->|Cost - ParserDB| quest["任務 42"]
    quest -.->|Reward - GameAPI| item
```

**模擬結果**　實線的成本關係在兩份檔案裡都有。虛線的獎勵在快照中尚未解析，直到第 22 幀才由回呼 8 提供。防護機制讓物品 7 停在葉節點，與[遊戲內的純文字報告](#遊戲內的純文字報告)一致。

### 導入順序與驗收測試

保留現有的遊戲內防護。先把兩個實際案例做成可重現的離線測試，審查仍含循環的分量並建立基準。即使範例路徑沒變，也可能多了繞道，因此要比對每個分量內的所有邊。建議 CI 將新增或改變的缺口列為待審查，新入口還沒建模時則標為未知。與基準一致只代表**沒有新增缺口**，不能據此判定已涵蓋所有循環。

即使是已知循環，只要漏設必要的停止位置、擋掉必須開放的路徑，或實際觀察到重複掛接，就要另外判定為失敗。若能重現問題，再針對最早出現風險的操作補強遊戲內防護。

#### Parser 檢查結果與資料庫完整性

| 測試情境 | 預期結果 |
| --- | --- |
| 任務要求先完成自己，或兩個任務互為必要前置 | Parser 回報問題路徑。即使關閉驗證，巢狀模式也能正常結束展開。 |
| 正常任務鏈有推導出的反向連結，或循環中還有能滿足條件的替代路徑 | 兩種情況都不會誤報成無法繞過的前置任務循環。 |
| 除錯建置發現自我參照，在匯出插件資料前中止 | 原始檔案、解析後的紀錄與現有 `db/` 檔案都維持原樣。快照保留自我參照、共用的目標和無關節點。每條邊的兩端都能找到對應的節點。 |
| 已確認合法的兌換，成本和獎勵都在原始資料裡 | Parser 回報循環並保留兩條邊。介面把回到原物品的獎勵顯示為葉節點。 |
| 用相同輸入成功建置四次，分別關閉檢查、只開檢查，再開啟快照跑兩次 | 檢查期間原始檔案與解析後的紀錄不變。每次產生的 Lua 檔案清單和位元組內容都相同。只有除錯建置會寫出關聯圖檔案。即使沒有發現問題，兩份快照也完全相同。 |

#### 手動設定的 Fill 停止位置

| 測試情境 | 預期結果 |
| --- | --- |
| [雙循環範例](#如何形式化驗證-skipfull)已在 A 停止展開 | 回報 `R → B → C → B`。在 C 停止後，這條循環消失，B 仍可展開。重新檢查其他所有入口。 |
| 在測試副本移除套裝標題的旗標 | 即使祖先雜湊值擋住重複的成員，也要回報漏設旗標。分別測試從上層往下走，以及從標題下方重新啟動 Fill。 |
| 世界任務等待獎勵、立即執行 Fill，然後再更新 | 等待時禁止展開，允許執行一次立即 Fill，之後再次阻擋。另行檢查獎勵列本身的設定。 |
| 新畫面尚未建立展開模型，或可達狀態的旗標未知 | 回報驗證不完整。只靠 Parser 快照無法判定這個畫面是否安全。 |

#### 分支安全與跨幀工作

| 測試情境 | 預期結果 |
| --- | --- |
| `A ─Cost→ B ─Reward→ A`，每次都建立新的 `nomerge` 副本 | 第一次回到 A 就停在葉節點。邊的類型或下一個操作改變，都不會讓 A 再次展開。 |
| 兩個追蹤任務共用同一個 NPC，或兩個分組標題的雜湊值相同 | 兩筆紀錄都能到達，各自不同的子項目也都能看到。 |
| 兩條分支共用 D，或同一物品的兩種版本有不同的子項目 | 循環檢查保留兩條有效路徑，也能區分不同版本。 |
| 標題列的子項目包含自己的資料表 | 複製與指定父節點都能結束，不會發生堆疊溢位。 |
| API 立即回傳獎勵、交還控制權後才回傳，或畫面重建後才回傳 | 仍然有效的請求會得到相同的循環判斷。已失效的回呼無法改動重建後的樹。 |
| 兩條仍在處理的路徑共用一次任務查詢 | 兩條路徑各自將回傳的獎勵和自己的祖先比對，只有形成循環的那條會停下來。 |
| 很深的任務鏈或分支很多的有向無環圖超過工作額度 | 達到設定上限就停止工作，佇列最後會清空，畫面標明只取得部分結果。 |
| 測試刻意讓模擬的 API 回覆成為獎勵指回原物品的唯一依據 | 快照將獎勵列為未解析。追蹤紀錄顯示補上哪條邊後形成循環。防護機制停止展開那條分支，資料庫維持不變。 |

#### 收集與比對報告

| 測試情境 | 預期結果 |
| --- | --- |
| 還沒開始詳細記錄就遇到循環 | 仍能取得第一條路徑和停止原因。再次發生時只增加次數，不保留執行中的物件。 |
| 等待回呼時，事件數超過環形緩衝區容量 | 最舊的事件被覆寫。報告保留第一次的異常快照，統計遺失的事件數，並標示缺少的父事件。 |
| 將同一份紀錄分別複製和存檔，然後清除 | 純文字和存檔的 JSON 顯示相同的路徑、次數、處理決定和遺失情況。清除時釋放追蹤占用的空間，清掉待寫入的匯出資料。Session History 維持不變。 |
| 只查任務名稱，另一次查詢又收到快照裡已有的獎勵 | 查名稱不會新增關係。相同獎勵只畫一條箭頭，保留兩個來源，仍歸為匯出前就能知道的關係。 |
| 分別為 #2808 和自我參照範例產生報告 | 每張圖只包含自己的循環。物品 79869 和任務 43 都留在資料裡，不出現在圖上。 |
| 循環路徑缺了一段，又沒有完整快照可用，或檢查沒有發現問題 | 路徑不完整時，報告標出缺口，不自行補成循環。沒有問題時不畫圖。 |
| 重新排列範例檔的邊，更新各檔案內的索引再比對 | `Cost` 邊仍能配對，模擬 API 回傳的獎勵使測試路徑繞回原點。如果資料修訂版不同，就不自動配對。 |

執行遊戲端測試時使用 **Lua 5.1**，立即執行和排程執行兩種路徑都要測。決定預設值之前，先挑選有代表性的遊戲內清單，量測記憶體用量峰值、建立的列數、排入佇列的工作量，以及耗時最長的一幀。記錄量測結果時，一併附上遊戲用戶端組建編號、ATT 修訂版和檢視設定。

[回到目錄](#目錄)

[baseline]: https://github.com/ATTWoWAddon/AllTheThings/tree/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57
[quests-pr]: https://github.com/ATTWoWAddon/AllTheThings/pull/2844
[artifact-issue]: https://github.com/ATTWoWAddon/AllTheThings/issues/2808
[fill-fix]: https://github.com/ATTWoWAddon/AllTheThings/commit/965831b1313e7fdaebda3fb366a49d52176841f6
[audit-revision]: https://github.com/ATTWoWAddon/AllTheThings/tree/e02283b04200e4ee12a847668aa1625465364453
[audit-repeat]: https://github.com/ATTWoWAddon/AllTheThings/tree/ae5b0e692d04816d7be635cf0ec7bdc0f8b4785a
[audit-entry]: https://github.com/ATTWoWAddon/AllTheThings/blob/e02283b04200e4ee12a847668aa1625465364453/src/Modules/Fill.lua#L673-L690
[audit-parents]: https://github.com/ATTWoWAddon/AllTheThings/blob/e02283b04200e4ee12a847668aa1625465364453/src/base.lua#L246-L252
[audit-guards]: https://github.com/ATTWoWAddon/AllTheThings/blob/e02283b04200e4ee12a847668aa1625465364453/src/Modules/Fill.lua#L509-L545
[audit-header]: https://github.com/ATTWoWAddon/AllTheThings/blob/e02283b04200e4ee12a847668aa1625465364453/src/Modules/Costs.lua#L1086-L1104
[audit-purchases]: https://github.com/ATTWoWAddon/AllTheThings/blob/e02283b04200e4ee12a847668aa1625465364453/src/Modules/Costs.lua#L1257-L1306
[audit-quest]: https://github.com/ATTWoWAddon/AllTheThings/blob/e02283b04200e4ee12a847668aa1625465364453/src/Classes/Quests.lua#L3428-L3442
[audit-index]: https://github.com/ATTWoWAddon/AllTheThings/blob/e02283b04200e4ee12a847668aa1625465364453/src/Cache.lua#L809-L890
[audit-crate]: https://github.com/ATTWoWAddon/AllTheThings/blob/e02283b04200e4ee12a847668aa1625465364453/db/Standard/Categories/Professions.lua#L601-L602
[audit-iron]: https://github.com/ATTWoWAddon/AllTheThings/blob/e02283b04200e4ee12a847668aa1625465364453/db/Standard/Categories/Craftables.lua#L5995
[audit-reward]: https://github.com/ATTWoWAddon/AllTheThings/blob/e02283b04200e4ee12a847668aa1625465364453/db/Standard/Categories/Professions.lua#L512-L515
[audit-counter]: https://github.com/ATTWoWAddon/AllTheThings/blob/e02283b04200e4ee12a847668aa1625465364453/src/Classes/base.lua#L121-L125
[replay-revision]: https://github.com/ATTWoWAddon/AllTheThings/tree/13ce77c928fff2db0abffe2de117bd15bdab00af
[popout-event]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/src/UI/Window%20Definitions.lua#L3849-L3878
[gear-sets]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/src/Classes/Gear%20Sets.lua#L118-L179
[crown-source]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/db/Standard/Categories/Instances.lua#L632
[regalia]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/.contrib/.db/standard/.config/.wago/12%20-%20Midnight/TransmogSet.12.1.7.71401.csv#L851
[crown-membership]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/.contrib/.db/standard/.config/.wago/12%20-%20Midnight/TransmogSetItem.12.1.7.71401.csv#L15166
[set-input]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/.contrib/src/Parser/DB/Types/TransmogSetItem.cs#L8-L15
[gear-clone]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/src/Classes/base.lua#L632-L648
[replay-skip]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/src/Modules/Fill.lua#L526-L545
[retail-sets]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/.contrib/.db/standard/.config/retail/retail.config#L9-L11
[ptr-sets]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/.contrib/.db/standard/.config/retail/ptr.config#L3-L6
[decapitator-source]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/db/Standard/Categories/PVP.lua#L10721
[decapitator-ptr]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/.contrib/.db/standard/.config/.wago/PTR/TransmogSetItem.csv#L75503
[shawl-source]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/db/Standard/Categories/PVP.lua#L29511
[shawl-cosmic]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/.contrib/.db/standard/.config/.wago/12%20-%20Midnight/TransmogSetItem.12.1.7.71401.csv#L38197
[shawl-eternal]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/.contrib/.db/standard/.config/.wago/12%20-%20Midnight/TransmogSetItem.12.1.7.71401.csv#L38907
[shawl-ptr]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/.contrib/.db/standard/.config/.wago/PTR/TransmogSetItem.csv#L75810
[splitter-source]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/db/Standard/Categories/PVP.lua#L30222
[splitter-ptr]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/.contrib/.db/standard/.config/.wago/PTR/TransmogSetItem.csv#L75673
[set-6278]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/.contrib/.db/standard/.config/.wago/PTR/TransmogSet.csv#L5361
[set-flags]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/.contrib/src/Parser/DB/Types/TransmogSet.cs#L29-L32
[display-flag]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/.contrib/src/Parser/DB/Types/TypeFlags.cs#L6-L10
[reward-order]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/src/Classes/Quests.lua#L3418-L3462
[reward-update]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/src/DataHandling.lua#L592-L601
[fill-entry]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/src/Modules/Fill.lua#L673-L677
[reward-dgu]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/src/Classes/Quests.lua#L3646-L3649
[quest-fields]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/Quests.lua#L1893-L1900
[quest-progress]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/UI/Windows/Quests/Tracker.lua#L39-L62
[tracker-log]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/UI/Windows/Quests/Tracker.lua#L81-L108
[tracker-next]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/UI/Windows/Quests/Tracker.lua#L128-L177
[debug-dialog]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/UI/Windows/Debugger.lua#L1056-L1139
[retail-json]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/.contrib/.db/standard/.config/retail/retail.config#L6-L8
[harvest-rewards]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/.contrib/src/Blizzard%20API%20Harvester/Program.cs#L1220-L1277
[quest-merge]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/.contrib/src/Parser/Framework/Framework.Merge.cs#L751-L755
[quest-json]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/.contrib/.db/standard/00%20-%20Item%20DB/questDB.json#L11561
[quest-title]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/Quests.lua#L149-L174
[quest-state]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/Quests.lua#L2139-L2171
[objective-text]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/Quests.lua#L2087-L2099
[quest-timer]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/Quests.lua#L2041-L2052
[world-map]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/UI/Windows/World%20Quests.lua#L184-L214
[world-rewards]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/UI/Windows/World%20Quests.lua#L34-L49
[currencies]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/Quests.lua#L3524-L3543
[merge-rewards]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/Quests.lua#L3558-L3628
[list-rewards]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/UI/Windows/List.lua#L16-L29
[popout-rewards]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/UI/Window%20Definitions.lua#L3910-L3912
[crate-2808]: https://github.com/ATTWoWAddon/AllTheThings/blob/ae961bdc6baa23a7686ed1883475f001a18017ac/db/Standard/Categories/Professions.lua#L601-L602
[iron-2808]: https://github.com/ATTWoWAddon/AllTheThings/blob/ae961bdc6baa23a7686ed1883475f001a18017ac/db/Standard/Categories/Craftables.lua#L6228
[starter-2808]: https://github.com/ATTWoWAddon/AllTheThings/blob/ae961bdc6baa23a7686ed1883475f001a18017ac/src/Cache.lua#L756-L776
[quest-2808]: https://github.com/ATTWoWAddon/AllTheThings/blob/ae961bdc6baa23a7686ed1883475f001a18017ac/db/Standard/Categories/Professions.lua#L512-L515
[tarjan]: https://epubs.siam.org/doi/abs/10.1137/0201010
[rewards]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/Quests.lua#L3418-L3516
[loader]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/Quests.lua#L227-L251
[callback]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/Quests.lua#L256-L283
[hash]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/base.lua#L68-L127
[objective]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/Quests.lua#L2119-L2134
[motes]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/db/Standard/Categories/Secrets.lua#L387-L396
[merge]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/DataHandling.lua#L1287-L1307
[skip-hash]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/DataHandling.lua#L953-L971
[class-clone]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/base.lua#L591-L631
[relative]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/base.lua#L231-L237
[debug-mode]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/.contrib/src/Parser/Program.cs#L324-L351
[debug-output]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/.contrib/src/Parser/Framework/Framework.cs#L3800-L3824
[packaging]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/.pkgmeta#L6-L32
[export-order]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/.contrib/src/Parser/Program.cs#L806-L822
[masked-links]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/.contrib/src/Parser/tests/LocalizationFallback.Tests.cs#L117-L133
[integrity]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/.contrib/src/Parser/Framework/Framework.Processing.cs#L490-L575
[next-quests]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/.contrib/src/Parser/Framework/Framework.Processing.cs#L2529-L2536
[requirements]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/Quests.lua#L1972-L2006
[reference-checks]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/.contrib/src/Parser/Framework/Framework.Processing.cs#L4610-L4631
[runner]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Modules/Fill.lua#L673-L760
[skip]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Modules/Fill.lua#L526-L545
[costs]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Modules/Costs.lua#L1273-L1307
[clone]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/DataHandling.lua#L1204-L1253
[backtrace]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/Quests.lua#L2852-L2901
[nest-quests]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/Quests.lua#L3103-L3149
[assign]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/base.lua#L120-L133
[parent]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/base.lua#L139-L147
[timing-commands]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Commands.lua#L261-L299
[report-dialog]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/base.lua#L878-L880
[saved-vars]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/AllTheThings.toc#L31-L32
[session-history]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/UI/Windows/Debugger.lua#L655-L683
[filters]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Settings/Settings.lua#L2089-L2103
