# 更新 DB 發佈流程

[English](db-sync-updates.md) · 繁體中文

**目前僅進行第一階段的初始遷移準備。** 主儲存庫的 `db/` 仍持續更新，同時測試 Windows 建置、每週 Release 和 checkout hook。測試成功或更新發佈流程都不會自動進入下一階段。未來規劃的暫停更新與可能移除僅限產生的 `db/` 檔案。可編輯的來源資料 `.contrib/.db/` 仍保留在 Git 中。

[更新用戶端](#更新已安裝的用戶端) · [部署流程變更](#部署發佈流程的變更) · [回復](#更新失敗時如何回復) · [遷移階段](#另行決定何時轉換階段)

## 哪些變更需要更新？

| 變更 | 貢獻者要做的事 |
| --- | --- |
| 某個提交有新的 DB | 再執行一次同步指令即可，沿用已安裝的 hook。 |
| CI 或發佈端修正，檔名、校驗方式與查找規則不變 | 本機無須更新，由維護者驗證新的一次執行。 |
| 下載位置、驗證、回退或 hook 行為改變 | 每個 clone 更新一次已安裝的用戶端。手動同步者可直接執行新版用戶端。 |
| 舊版用戶端無法讀取的變更 | 查看遷移公告，確認支援的用戶端版本、過渡期和回復步驟。 |

在本機執行 `git commit` 會保留目前的 DB。切回尚未推送的提交時，自動同步可能沿用上次的下載。要使用該提交內的 DB，請指定 `--source repo`。若只改了 Parser 的輸入資料，仍需重新建置。對應的建置版本可用後再同步一次。推送不會觸發 `post-checkout`。

## 更新已安裝的用戶端

安裝程式會將用戶端複製至共用 Git 目錄。拉取新檔案或切換提交不會更新這份副本。連結的 worktree 共用執行檔，各自保留 `att-db-sync.json` 和 `att-db-sync/last-good`。同步紀錄會標示已安裝的 DB，沒有用戶端版本欄位。

### 1. 選擇可信任的用戶端版本

請在要更新的 clone 根目錄操作。先保存本機修改，等所有連結的 worktree 完成同步，並記下上一次可用的用戶端版本。執行安裝程式前，先確認提交和本機變更。

```sh
git rev-parse HEAD
git status --short -- .contrib/db-sync db
git config --show-origin --get core.hooksPath
```

若未設定 `core.hooksPath`，最後一個指令不會輸出內容，並會回傳非零狀態碼。請保留自訂 hook 設定。如果目前 checkout 已包含審查過的用戶端，請直接前往步驟 2。

**舊提交可選用此步驟。** 用另一個淺層 clone 只取得工具。範例使用目前的 `CI-test` 試驗分支。請比對輸出的提交與審查過的版本。留在原 clone，將步驟 2 的 `src` 改為 `../att-db-tools/.contrib/db-sync`。

```sh
git clone --depth=1 --filter=blob:none --no-tags --sparse --branch CI-test git@github.com:ATTWoWAddon/AllTheThings.git ../att-db-tools
git -C ../att-db-tools sparse-checkout set --cone .contrib/db-sync
git -C ../att-db-tools rev-parse HEAD
```

### 2. 比對並更新用戶端

請在目標 clone 的根目錄執行可信任的工具。每次只用一個 hook 選項。管理指令皆在本機執行，不會下載程式、切換提交或更動任何 worktree 的 DB、同步紀錄與快取。

**Bash 或 zsh**

```sh
src=.contrib/db-sync
client="$src/sync-db.sh"
"$client" --check-hook
```

**Windows PowerShell**

```powershell
$src = './.contrib/db-sync'
$client = Join-Path $src 'sync-db.cmd'
& $client --check-hook
```

請查看 `$?`（Bash 或 zsh）或 `$LASTEXITCODE`（PowerShell）。`--check-hook` 只比對已安裝的用戶端與執行指令的這份工具。它無法判斷遠端是否有更新版本。

| 結果 | 下一步 | Bash 或 zsh | Windows PowerShell |
| --- | --- | --- | --- |
| `0`，內容相符 | 直接前往步驟 3 | | |
| `2`，尚未安裝原生用戶端 | 安裝並設定 hook | `"$client" --install-hook` | `& $client --install-hook` |
| `2`，版本不同或使用舊版目錄配置 | 確認要採用此版本後更新，保留 Git 設定 | `"$client" --update-hook` | `& $client --update-hook` |
| `1`，檢查失敗 | 停下來查看錯誤，保留自訂檔案 | | |

安裝或更新成功後，再執行一次 `--check-hook`，預期回傳 `0`。`--install-hook` 仍可更新已安裝的用戶端。只有這個選項會設定 `core.hooksPath`。舊的 `.githooks` 設定請用這個選項遷移。

[管理程式](../.contrib/db-sync/install-hook.sh)會比對六個原生檔案的 SHA-256 指紋，將完整版本存放在共用 Git 目錄的 `att-db-sync/clients/`。`att-db-sync/active-client` 的兩行分別記錄目前版本與上一版。指紋取決於工具檔案內容，和 DB 提交 ID 無關。明確指定二進位模式後，Windows 與 Unix 上內容相同的工具檔案會有相同的 ID。回復時仍能驗證早期 Unix 版本的指紋。一次只允許一個更新程序。驗證成功後以一次重新命名切換兩個版本，正在執行的同步仍能讀取原本的目錄。重複安裝相同版本會保留回復目標。

只有 `post-checkout` 會根據最後一筆 HEAD reflog 判斷是否為 rebase 初期的暫時 checkout。沒有這份日誌時，即使沒有本機分支指向 `ORIG_HEAD`，也可能無法判斷切換到乾淨的 detached HEAD 是否屬於 rebase。若 hook 顯示 `No HEAD reflog`，請等 Git 完成後[手動同步](db-checkout-sync.zh-TW.md#rebase-後手動同步)。管理程式只會替換已知的原廠處理程式，回復版本時會一併還原相符的處理程式，並保留自訂 hook。升級和回復都請使用步驟 1 確認過的工具。

### 3. 分別檢查 hook 與 DB

應看到 `Installed client matches the source.`。請檢查 `git config --get core.hooksPath`。若由安裝程式管理，路徑會指向共用 Git 目錄下的 `att-db-sync/hooks`。若安裝程式保留自訂設定，請讓既有 `post-checkout` 以 `"$@"` 傳入原始參數，呼叫安裝程式列出的處理程式一次。請保留其他 hook。

請在已有公開建置的提交使用共用 Git 目錄下**已安裝**的 `att-db-sync/sync-db.sh` 或 `att-db-sync/sync-db.cmd`。依序加上 `--source repo` 和 `--source release` 執行，即使先前已安裝相同 Release，也會實際下載。請在[同步紀錄](db-checkout-sync.zh-TW.md)確認 `channel` 是 `release`，`commit` 與 `git rev-parse HEAD` 相符，並將 `artifact_commit` 與實際發佈的建置比對。請在測試用 clone 實際切換提交。checkout 成功無法單獨證明 hook 已同步 DB。

執行 `--update-hook` 後，既有安裝才會套用 rebase 與稀疏 checkout 的保護。在測試用 clone 分別以 `git rebase --merge` 和 `git rebase --apply` 重播修改 DB 的提交。兩種操作都不應下載 DB、還原快取或變更同步紀錄。完全排除 `db/` 的 worktree 也應略過自動同步。下一次一般 checkout 若包含 DB，應恢復正常同步。

更新用戶端後，請在測試用 clone 中檢查以下情境。

- 停用 reflog，分別從目標分支和第三個分支執行 `git rebase --apply target topic`。再改用沒有本機分支指向的遠端分支、標籤或提交 ID 重測。每次重播都應保持 DB 快取和同步紀錄不變。
- 啟用 reflog，在第一次衝突或互動模式的第一個中斷點停下。rebase 進行中，用戶端應略過自動同步。執行 `git rebase --quit`、處理剩餘衝突後，不帶參數執行已安裝的用戶端。即使最後一筆日誌仍顯示 rebase 開始，也應能同步。
- 安裝一份會改變已追蹤檔案的 Release，執行 `git pull --ff-only` 確認已是最新版，再切換到另一個已有發佈版本的提交。確認檔案與紀錄中的 `commit` 都符合目標提交。若上一份 Release 只增加未追蹤檔案，且 hook 顯示提示，請先手動同步再檢查。

升級後，請在已有成功 push 建置或 master 回補建置的提交執行 `--source actions`，重新取得舊版 Actions 套件。舊版套件紀錄缺少 `run_access`，可能來自 PR 預覽。用 `--run-id` 安裝的預覽應標記為 `explicit`，並保留原本的 `last-good`。移除執行 ID 後再選擇 Actions，若有符合條件的建置，應切回標記為 `automatic` 的版本。

## 部署發佈流程的變更

資料格式維持相容時，維護者可單獨更新工作流程，無須變更已安裝的用戶端。現有 Parser 和玩家版打包流程維持獨立。

### 1. 確認受影響的元件

| 元件 | 變更前要核對的項目 |
| --- | --- |
| 主儲存庫的 [Parser Distribution](../.github/workflows/ParserDistribution.yml) | 工作流程路徑與識別碼、在 `windows-latest` 執行的 Windows `build` 工作、可信任的事件、建置產物名稱、建置憑證與七天保留期。 |
| `AllTheThings-DB/main` 的 [Publish DB](https://github.com/ATTWoWAddon/AllTheThings-DB/blob/main/.github/workflows/publish.yml) | [執行來源驗證](https://github.com/ATTWoWAddon/AllTheThings-DB/blob/main/scripts/publish.py)、[唯讀準備與寫入 Release 的工作](https://github.com/ATTWoWAddon/AllTheThings-DB/blob/main/.github/workflows/publish-one.yml)、每週標籤、附件名稱與兩份摘要。 |
| [同步用戶端](../.contrib/db-sync/README.md)與已安裝的 hook | Release 和 Actions 查找規則、壓縮檔與檔案驗證、worktree 紀錄、快取及舊提交。 |

在 PR 或版本說明中記下兩個儲存庫先前可用的版本、DB 來源提交、上游執行 ID 及已發佈的兩份附件。註明使用者是否需要執行 `--update-hook`，並附上已測試的用戶端版本連結。建置工具可以來自比 DB 輸入資料更新的提交。`db-YYYY-Www` 由來源提交的 UTC committer 日期決定。Git 物件格式與檔案校驗使用的 `sha256` 演算法分開處理。

### 2. 先更新讀取端，再變更輸出

相容的變更可聚焦測試受影響的元件與介面。若變更會破壞相容性，請先公告受影響版本、升級指令、新舊格式並行期與回復版本。不相容的輸出應使用不同名稱，保留已發佈的原始附件。

格式變更時，先讓發佈端能接受新舊建置格式，並讓用戶端能讀取兩種 Release 配置。測試新舊輸入並部署讀取端後，再啟用新版輸出。公告的並行期內保留舊路徑。若發佈端無法區分兩種格式，請先暫緩啟用新版輸出。目前發佈端會拒絕同一建置中無法唯一辨識的憑證。

例如，用戶端從 `db-<commit-ID>` 標籤改用 `db-YYYY-Www` 時，須能找到新的每週附件，也能安裝歷史附件。若只改變標籤查找規則，ZIP 內容與清單可維持原樣。

### 3. 在發佈前後驗證

1. 執行[同步測試](../.contrib/db-sync/README.md#local-test-cases)，並在 DB 儲存庫執行 `python3 -B -m unittest discover -s tests`。用 PR 預覽檢查差異。預覽無法授權公開發佈。只有 `pull_request` 預覽可以在列出差異後通過。推送或手動啟動建置時，即使還沒有公開 Release，各平台仍須確認 Actions 套件與 Git 相符。
2. 若要測試新版工作流程，請推送新提交至上游 `CI-test`。**這條路徑會實際公開發佈。** Windows 建置通過後，即使各平台仍在驗證，排程也可能取得可信任的建置憑證。請確認與 Git 追蹤的 `db/` 零差異，並且只有一份相符的建置產物與一份憑證。
3. 檢查[每週 Release](https://github.com/ATTWoWAddon/AllTheThings-DB/releases)。排程每小時檢查一次。若要立即發佈，請在 `main` 執行 **Publish DB**，將 `source_sha` 設為 DB 來源提交的完整 ID，將 `run_id` 設為對應的可信任上游執行 ID。請依憑證核對公開 ZIP 和清單。若只發佈了其中一個檔案，須先確認現有檔案相符才能重試。
4. 查看各平台驗證紀錄中實際切換的來源。若可信任的上游執行當時還沒有 Release，請在發佈後重新執行驗證工作。不加 `--force` 測試 Git → Actions → Release → Actions → Git。並行期間測試舊版用戶端，也測試歷史提交、離線重試、損毀快取與本機修改。在將變更帶入 `master` 前記錄結果並同步更新兩種語言的指南。

[重新執行工作](https://docs.github.com/en/actions/how-tos/manage-workflow-runs/re-run-workflows-and-jobs)會沿用原事件的提交與 Git 參照。若要用新版工具重建舊資料，請等工作流程進入 `master` 後，[手動啟動新的執行](https://docs.github.com/en/actions/how-tos/manage-workflow-runs/manually-run-a-workflow)。在 `master` 執行 **Parser Distribution**，將 `target_sha` 設為該分支歷史中仍受支援的提交。發佈時請使用這個目標提交。

## 更新失敗時如何回復

- **DB 異常。** 第一階段請先保存本機修改，再用 `--source repo` 還原 Git 追蹤的檔案。上次通過驗證的下載仍會保留。若驗證失敗，請停止同步。`--force` 無法略過完整性檢查。
- **用戶端異常。** 在原 clone 使用下方的離線回復指令。所有連結的 worktree 都會改用這個版本。如果舊版無法讀取新版紀錄，請保留紀錄和快取，改用相容的用戶端。
- **工作流程異常。** 暫停受影響的發佈路徑，在對應儲存庫撤回造成問題的變更，並以新的一次執行驗證。保留舊版讀取能力和已發佈的附件。若摘要衝突，查明原因後再恢復發佈。

### 離線回復用戶端

需要回復時才執行。沿用步驟 2 設定的 `client`，即使目標 checkout 很舊，也可以從另一份可信任的新版工具執行。

| 操作 | Bash 或 zsh | Windows PowerShell |
| --- | --- | --- |
| 回復上一版 | `"$client" --rollback-hook` | `& $client --rollback-hook` |

回復前會重新驗證上一版。若備份不存在或損壞，指令會失敗並保留目前版本。首次安裝或從 Python 用戶端遷移時，沒有可回復的原生版本。從較舊的 Bash／PowerShell 版本升級則會保存舊版，包含尚未支援快取的版本。

只有啟動程式不依賴 `cache-db.sh` 時，五個檔案的安裝才算完整。若缺少必要的輔助檔案，管理程式會拒絕這份安裝。請從同一個可信任的版本補回缺檔後再試。回復後，請在乾淨的測試用 worktree 執行 `--source repo`。單靠 `--help` 成功無法確認 DB 能正常還原。

回復成功後，請依步驟 3 測試**已安裝**的啟動程式。若仍使用新版工具比對，`--check-hook` 預期回傳 `2`。兩版都完整時，再執行一次 `--rollback-hook` 可以切回新版。若原本的啟用版本已損壞，就不會再把它設成回復目標。可回復的目標只有一版。較早的程式目錄可能仍會保留，讓執行中的同步完成。

若需要其他版本，請在步驟 1 的工具 clone 執行 `git -C ../att-db-tools fetch --depth=1 --no-tags origin REV`，將 `REV` 換成可信任的完整提交 ID。取得成功後，執行 `git -C ../att-db-tools switch --detach FETCH_HEAD`。確認版本支援 `--update-hook` 後，回到目標 clone 重複步驟 2。直接執行舊版安裝程式可能覆寫版本切換用的啟動程式。

## 另行決定何時轉換階段

| 階段 | 主儲存庫的 `db/` | 發佈與回復 |
| --- | --- | --- |
| 第一階段準備，目前的工作 | 繼續追蹤並更新檔案。 | 比對 Windows 建置與 Git。測試 Release、Actions 與 checkout 同步。Git 仍提供目前版本的備援。 |
| 第二階段，規劃中 | 暫停更新檔案，保留最後一份 Git 快照。 | 以通過驗證的外部建置提供最新資料。清楚標示凍結的 Git 副本是歷史版本。 |
| 第三階段，可選 | 另行評估後才可能移除檔案。 | 對沒有追蹤 DB 的提交提供外部回復方式和明確的離線行為。保留歷史提交的使用能力。 |

**第二階段前。** 原提案建議第一階段正式運作至少三個月。請檢視下載失敗情況、檔案一致性、平台覆蓋範圍和回復演練。從上游正式採用時開始計算，本次準備用 PR 不設定轉換日期。暫停更新前須先處理下列相依項目。

- 為 Windows 新產物建立獨立驗證，取代[建置工具](../.contrib/db-sync/build_bundle.py)與 Git 逐檔比對的條件。檢查各遊戲版本的必要檔案，並比對相同輸入重複建置的結果。定義 `.beta`、`.ptr` 的來源、成就條件 ID 的穩定方式，以及 Git 內的 `NameDB.lua` 停止更新後如何決定活動日期。
- 確保發佈端能取得或重現完全相同且通過驗證的建置，不依賴複製凍結的目錄。測試產物遺失和摘要不符的情況。
- 更新用戶端和測試，讓 `--source repo` 明確標示凍結快照，避免將它當成後續提交的對應建置。演練新管道失效時如何恢復更新 Git 內的檔案。

**第三階段若考慮移除檔案。** 請先測試沒有 `db/` 的全新 clone、有快取與無快取時的離線 checkout、從外部回復，以及切回舊提交。若 `--source repo` 沒有可還原的檔案，必須明確提示並保留現有 DB。確認未追蹤 DB 時仍可打包和在本機建置。決定前先公告遷移與回復計畫。是否改寫 Git 歷史須另行決定。
