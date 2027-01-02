# 切換提交時同步 DB

[English](db-checkout-sync.md) · 繁體中文

一般的 clone 已包含 Git 追蹤的 `db/`。下載對應目前 `HEAD` 的建置版本或啟用自動下載都不需要安裝 Python。請切換到含有同步工具的提交，在儲存庫根目錄執行下列指令。

**目前僅進行第一階段的初始遷移準備。** 請持續更新 Git 追蹤的 `db/`。第二階段才會暫停更新並保留檔案。第三階段才可能考慮移除。詳見[發佈流程更新與回復指南](db-sync-updates.zh-TW.md)。

## 各平台所需工具

**Windows 和 macOS 為 Beta，Linux 尚未驗證。** 這些狀態只適用於 DB 同步工具。使用已打包插件的玩家可以跳過這些步驟。

先執行 `git --version`。若要切回 Git 追蹤的 DB，請使用 Git 2.36 以上版本。兩種用戶端都會用到 [`git checkout-index --ignore-skip-worktree-bits`](https://git-scm.com/docs/git-checkout-index/2.36.0)。只需補裝系統缺少的工具。

| 平台 | 系統內建工具 | 缺少時才需要安裝 |
| --- | --- | --- |
| Windows 10（1803 以上）／11 · Beta | Windows PowerShell 5.1 處理 JSON，.NET 處理 ZIP 與 SHA-256，Windows 內建 [`curl.exe`](https://learn.microsoft.com/en-us/windows/curl/)。 | [Git for Windows](https://gitforwindows.org/) 附帶安裝 hook 所需的 Bash。無須另裝 `jq`、WSL 或 PowerShell 7。 |
| macOS 15 以上 · Beta | zsh、Bash 3.2、`curl`、`unzip`、`shasum` 和 [`jq`](https://education.apple.com/story/250015353)。 | 若無法執行 Git，請用 `xcode-select --install` 安裝 [Apple 命令列工具](https://developer.apple.com/documentation/xcode/installing-the-command-line-tools/)。無須安裝完整 Xcode 或 Homebrew。 |
| macOS 14 及以前 · Beta | zsh、Bash、`curl`、`unzip` 和 `shasum`。 | 先檢查 Git 和 Bash 3.2 以上版本。若缺少 [`jq`](https://jqlang.org/download/)，請另行安裝。 |
| Linux · 尚未驗證 | 各發行版不同，通常已提供 Bash、`awk`、`find`、`xargs`、`cmp` 和 `sha256sum`。 | 請檢查 Git、Bash 3.2 以上版本、`curl`、`jq`、`unzip`（須支援 `-Z`），以及 `sha256sum` 或 `shasum` 其中之一。用發行版的套件管理器補裝缺少的工具。 |

**Windows PowerShell** — 請執行下列指令檢查環境。`.cmd` 啟動程式使用 `powershell.exe`，下載時會執行 `curl.exe`。在 Windows PowerShell 5.1 直接輸入 `curl` 可能會呼叫 `Invoke-WebRequest`。

```powershell
git --version
Get-Command git, powershell.exe, curl.exe
$PSVersionTable.PSVersion
```

**macOS 和 Linux** — 在 Bash 或 zsh 執行下列檢查。各工具應顯示路徑，最後一行應顯示 ZipInfo。即使使用 zsh，也請直接執行 `sync-db.sh`，讓 Bash 執行腳本。請勿使用 `source`。

```sh
for tool in git bash curl jq unzip awk find xargs cmp; do
  command -v "$tool" || echo "Missing $tool"
done
command -v sha256sum || command -v shasum || echo "Missing SHA-256 tool"
git --version
unzip -Z -h | head -n 1
```

下載公開 Release 不需要登入 GitHub，也不需要 Python。只有 Actions 來源需要安裝 [GitHub CLI](https://cli.github.com/) 並執行 `gh auth login`。貢獻者要跑自動化測試時才需要 Python。下方的 SSH 淺層 clone 範例需要先設定 [GitHub SSH 金鑰](https://docs.github.com/en/authentication/connecting-to-github-with-ssh)。

## 安裝 hook 與選擇來源

| 操作 | macOS / Linux | Windows PowerShell 或命令提示字元 |
| --- | --- | --- |
| 安裝或更新 hook | `.contrib/db-sync/sync-db.sh --install-hook` | `.\.contrib\db-sync\sync-db.cmd --install-hook` |
| 比對已安裝的用戶端 | `.contrib/db-sync/sync-db.sh --check-hook` | `.\.contrib\db-sync\sync-db.cmd --check-hook` |
| 從這份工具更新 | `.contrib/db-sync/sync-db.sh --update-hook` | `.\.contrib\db-sync\sync-db.cmd --update-hook` |
| 回復上一版用戶端 | `.contrib/db-sync/sync-db.sh --rollback-hook` | `.\.contrib\db-sync\sync-db.cmd --rollback-hook` |
| 立即同步（Release → Actions → 快取 → Git） | `.contrib/db-sync/sync-db.sh` | `.\.contrib\db-sync\sync-db.cmd` |
| 下載公開 Release | `.contrib/db-sync/sync-db.sh --source release` | `.\.contrib\db-sync\sync-db.cmd --source release` |
| 從 GitHub Actions 下載 | `.contrib/db-sync/sync-db.sh --source actions` | `.\.contrib\db-sync\sync-db.cmd --source actions` |
| 還原 `HEAD` 追蹤的檔案 | `.contrib/db-sync/sync-db.sh --source repo` | `.\.contrib\db-sync\sync-db.cmd --source repo` |

每個 clone 執行一次 `--install-hook` 即可。若沿用舊的 `.githooks` 設定，也用這個指令遷移。安裝程式會沿用既有同步紀錄，只安裝 `post-checkout`。下次執行 `git switch` 或 `git checkout <commit>` 時會自動同步。單獨還原檔案時會保留 Git 還原的版本。若要立即同步，請執行不帶參數的同步指令。

只有 DB 更新時無須重新安裝。拉取檔案或切換提交不會自動換掉已安裝的用戶端。請在目標 clone 執行[可信任版本的工具](db-sync-updates.zh-TW.md#更新已安裝的用戶端)，每次只用一個 hook 選項。`--check-hook` 只在本機比對，`0` 表示相符，`2` 表示不同或未安裝，`1` 表示錯誤。若已安裝舊版，請執行 `--update-hook` 再檢查一次。`--rollback-hook` 會離線驗證並啟用上一個原生版本。備份缺失或損壞時保留目前版本。這些操作不會更動任何 worktree 的 DB、同步紀錄或快取。

hook 和用戶端安裝在共用的 Git 目錄，因此切換到同步工具推出前的提交也能使用。每個 worktree 各自記錄已安裝的 DB。若已有自訂 hook，請從現有的 `post-checkout` 呼叫安裝程式列出的處理程式，並用 `"$@"` 傳入原始參數。

**執行 rebase 前**，請先用 `--update-hook` 更新既有安裝。若已安裝的 DB 與 Git 不同，請先保存修改，再執行 `--source repo`。執行 `git rebase --merge` 或 `git rebase --apply` 時，自動同步會略過暫時的 checkout，不會下載 DB、還原快取或改寫同步紀錄。部分複製的儲存庫仍可能需要由 Git 取得缺少的物件。rebase 結束後，請等新建置可用再執行用戶端。

沒有 HEAD reflog 時，若 `ORIG_HEAD` 仍有紀錄，切換到乾淨的 detached HEAD 可能和 `git rebase --apply target topic` 的起始動作相同。待重播的來源可以是本機分支、遠端分支、標籤或提交 ID。無法判別時，hook 會顯示 `No HEAD reflog`，並保留 DB、快取和同步紀錄。rebase 結束後，或是 `git pull --ff-only` 顯示已是最新版且上一份 Release 只留下未追蹤檔案時，也可能遇到這個提示。切換到分支、新建 worktree 或切換時帶入已追蹤的 DB 變更，仍會照常同步並保護本機修改。

如果稀疏 worktree 的索引排除了整個 `db/`，自動同步也會略過。手動刪除的檔案仍視為本機修改。要納入 DB，請執行 `git sparse-checkout add db`，再執行用戶端。

### Rebase 後手動同步

若收到 hook 提示，請等 Git 完成。執行 `git rebase --quit` 後，請先處理剩餘的衝突，再從 worktree 根目錄不帶參數執行已安裝的用戶端。即使切到還沒有這套工具的舊提交，也能使用以下指令。用戶端會略過進行中的 rebase，退出後則會忽略先前的 reflog 訊息。

| Shell | 執行已安裝的用戶端 |
| --- | --- |
| Bash 或 zsh | `"$(git rev-parse --git-common-dir)/att-db-sync/sync-db.sh"` |
| Windows PowerShell | `& (Join-Path (git rev-parse --git-common-dir) 'att-db-sync\sync-db.cmd')` |

### 切換 DB 來源

公開 Release 可免登入下載。從 Actions 下載時，需先登入 GitHub CLI（`gh`）。要切換來源，直接執行對應的指令即可。用戶端會在替換前檢查已安裝的檔案。若工具提示有本機修改，請先保存。工具不會安裝 `post-merge` 或 `post-rewrite`。在本機執行 `git commit` 會保留目前的 DB。切回尚未推送的提交時，可能會沿用上次的下載。若要使用該提交追蹤的檔案，請指定 `--source repo`。執行 push、pull、merge、rebase 或 amend 後，請等對應提交的建置版本可用時再手動同步。[更多同步選項](../.contrib/db-sync/README.md)

Actions 同步使用 **Parser Distribution** 的套件。舊版建置必須有此提交在 `Parser.yml` 或 `Release.yml` 同一次成功的 push 執行中產生的 DB 和校驗清單。`Release.yml` 的通用附件 `db` 和 `db-output` 缺少校驗清單，因此會略過。

要查看 PR 預覽，請先切到該 PR 的最新提交。在用戶端指令後加上 `--source actions --repo ATTWoWAddon/AllTheThings --run-id RUN_ID`，將 `RUN_ID` 換成 Actions 網址裡的數字 ID。用戶端只會查詢指定的儲存庫和執行紀錄。`att-db-sync.json` 的 `run_access` 欄位會記錄套件能否沿用。

- `automatic` 適用於此提交推送至 `master` 或 `CI-test` 後成功完成的建置，以及從 `master` 手動啟動且成功的回補建置。
- `explicit` 適用於符合提交的預覽與尚未完成的建置。用戶端會保留檔案雜湊以保護本機修改，這些建置不會取代 `last-good`。移除 `--run-id` 即可重新查找符合條件的建置，或用 `--source repo` 還原 Git 版本。

舊版 Actions 套件紀錄沒有 `run_access`。用戶端須重新下載符合條件的套件，才能自動沿用。既有的 Release 快取與舊版 Actions 雙附件快取仍可使用。

## 無法下載時如何處理

自動同步會先找目前提交的 Release，再嘗試 Actions。如果 fork 列出了建置但傳輸失敗，用戶端會用全新的暫存目錄嘗試下一個儲存庫。如果都無法下載，用戶端會發出警告，並完整還原這個 worktree 上次通過驗證且可供自動沿用的 DB。如果快取不存在、已損毀或來自無法辨識的儲存庫，用戶端會發出警告，並還原 `HEAD` 追蹤的檔案。離線還原 Git 版本的前提是本機已有所需的 Git 物件。兩種情況都會保護本機修改。

每次成功安裝可自動沿用的下載後，用戶端只保留最新一份快取。執行 `git rev-parse --git-path att-db-sync/last-good` 可查到 `record.json` 和 `db.zip` 所在的目錄。舊版 Actions 的分開下載項目會以解壓後的 `db/` 目錄保存。升級後，請在已發佈的提交上依序執行 `--source repo` 和 `--source release` 建立快取。還原 Git 版本會保留快取。

快取的 DB 可能與目前提交不相容。在 `att-db-sync.json` 中，`channel` 會是 `cache`，`commit` 代表目前 checkout 的提交，`artifact_commit` 則代表實際建置 DB 的提交。恢復連線後，再執行自動同步即可重試目前提交。如果 Git 在 hook 啟動前就阻止切換，請先保存本機修改，執行 `--source repo`，再重試切換。

明確指定 `--source release` 或 `--source actions` 時，用戶端不會改用其他來源。若新下載的檔案未通過驗證，即使是自動同步也會停止，保留原本的 DB、同步紀錄和快取。Git 本身仍可能完成 checkout。

## 在本機確認安裝結果

離線測試會用兩種 rebase 後端重播修改 DB 的提交、檢查退出後的手動同步、在停用 reflog 且 pull 沒有更新後切換提交，並確認明確指定的預覽不會取代快取中的建置。

在獨立的測試用 clone 中先執行 `--source repo`，確認 `git status --short -- db` 沒有輸出。接著在已有公開建置的提交執行 `--source release`，再重複一次這兩個步驟。`channel` 欄位位於 `att-db-sync.json`，應在 `repo` 和 `release` 之間交替。`commit` 欄位應始終與 `git rev-parse HEAD` 一致。[本機測試案例](../.contrib/db-sync/README.md#local-test-cases)提供 PowerShell 和 Bash 範例、本機修改保護檢查與選用的離線測試。

若要測試離線還原，成功下載後請先執行 `--source repo`。將測試用 clone 斷網後，執行不帶參數的同步指令。此時應看到警告，且 `channel` 應為 `cache`。恢復連線後再試一次，已發佈的提交應顯示 `release`。

## 用戶端如何尋找建置版本

[DB 儲存庫](https://github.com/ATTWoWAddon/AllTheThings-DB/releases)將來源提交的 committer 時間換算成 UTC，再按 ISO 週分組。同一個 ISO 週的建置版本共用一個 `db-YYYY-Www` Release。每個提交各有一份 ZIP 和一份 `.sha256` 清單，檔名包含 Git 物件格式和完整的提交 ID。安裝前，用戶端會核對檔案清單與每個檔案的 SHA-256 雜湊值。

用戶端會依序在每週 Release、舊版每個提交各自發佈的 `db-<commit-ID>` Release，以及來源儲存庫的 `db-artifacts` Release 尋找目前的提交。若找不到可用的 Release，自動模式還會嘗試從 Actions 下載。要使用 Git 追蹤的版本，請指定 `--source repo`。

SHA-1 ID 有 40 位十六進位數字，SHA-256 ID 有 64 位。用戶端會先查詢原生 ID。若 Git 能在同一提交的兩種 ID 之間雙向轉換，使用 SHA-256 的儲存庫也能沿用舊的 SHA-1 建置版本。若重寫歷史後缺少這項對照，就需要為新 ID 建立通過驗證的版本。

每次安裝 DB 時，用戶端都會將 `file_hash_algorithm` 設為 `sha256`，寫入該 worktree 的 `att-db-sync.json`。若欄位值不受支援，即使加上 `--force`，用戶端也會停止並保留原本的 DB 和紀錄。

## 用淺層 clone 重現

請在 macOS 或 Linux 的新目錄中，使用同一個 Bash 或 zsh 工作階段依序執行以下指令。請先設定 GitHub SSH 金鑰並確認能存取公開 Release。驗證指令需要 `jq`。請等 `CI-test` 最新提交的 DB 已發佈至每週 Release 後再操作。範例會取得這個提交和兩個已在主庫 `db-artifacts` Release 發佈 DB 的歷史提交，並依每週建置所對應提交的 UTC committer 時間計算標籤。

```sh
historical=d2e28c57fbd06cfab422cf0e535f30c814a3be29
modern=9409e49e2ccc574420d0df5c50c3bf208fa909a0

git clone --depth=1 --filter=blob:none --no-checkout --no-tags \
  git@github.com:ATTWoWAddon/AllTheThings.git att-db-lab
cd att-db-lab
git fetch --depth=1 --filter=blob:none --no-tags origin refs/heads/CI-test "$historical" "$modern"
weekly=$(git rev-parse FETCH_HEAD)
weekly_tag=$(TZ=UTC0 git show -s --no-show-signature --no-notes --date=format-local:db-%G-W%V --format=%cd "$weekly")
git sparse-checkout set --no-cone '/db/' '/.githooks/' '/.contrib/db-sync/' '/.gitattributes'
git rev-parse --is-shallow-repository
```

最後一個指令應輸出 `true`。接著定義 `check_db`，用來比對 worktree 的同步紀錄與 `HEAD`，並依公開清單逐一檢查 `db/` 的檔案。它會依照指定的提交 ID 選擇預期的 Release，並列出相符和額外的檔案數量。

```sh
check_db() (
  set -e
  export LC_ALL=C
  head_sha=$(git rev-parse HEAD)
  object_format=$(git rev-parse --show-object-format)
  base="https://github.com/ATTWoWAddon/AllTheThings/releases/download/db-artifacts"
  if [ "$head_sha" = "$weekly" ]; then
    base="https://github.com/ATTWoWAddon/AllTheThings-DB/releases/download/$weekly_tag"
  fi
  work=$(mktemp -d)
  trap 'rm -rf "$work"' EXIT
  curl -fsSL "$base/db-$object_format-$head_sha.sha256" -o "$work/manifest"
  jq -r --arg head "$head_sha" \
    '"HEAD \($head[:12]) | installed \(.commit[:12]) | \(.repository)"' \
    "$(git rev-parse --git-path att-db-sync.json)"
  if command -v sha256sum >/dev/null; then set -- sha256sum; else set -- shasum -a 256; fi
  (cd db && find . -type f -exec "$@" {} +) > "$work/actual"
  awk '
    NR==FNR {
      sub(/^\357\273\277/, ""); sub(/\r$/, ""); gsub(/\\/, "/")
      expected[substr($0,67)]=substr($0,1,64); total++; next
    }
    {
      name=substr($0,69)
      if (!(name in expected)) extra++
      else if (expected[name]==substr($0,1,64)) matched++
    }
    END {
      if (!total) exit 1
      printf "%d/%d file hashes match | %d extra files\n", matched, total, extra
    }
  ' "$work/manifest" "$work/actual"
)
```

### 重現 DB 停留在舊版本的問題

原本的設定會使用目標提交裡的 hook。這個歷史提交已有公開的 DB，當時的程式碼還沒有 hook 和下載工具。

```sh
git config --local core.hooksPath .githooks
git switch --detach "$weekly"
check_db
git switch --detach "$historical"
check_db
```

Git 已切換到 `d2e28c5`，但同步紀錄中的 DB 仍對應 `$weekly`。比對歷史清單的結果只有 `62/214` 個檔案相符。

### 安裝 hook 後重試

```sh
git switch --detach "$weekly"
.contrib/db-sync/sync-db.sh --install-hook
git checkout --detach "$historical"
check_db
```

兩個提交 ID 現在都顯示 `d2e28c5`，214 個檔案全部相符。這次由 checkout hook 自動觸發下載。

### 從歷史 DB 切回較新的提交

在這個歷史提交上，已安裝的 Release 與 Git 追蹤的檔案內容不同。切回較新的提交會覆蓋部分檔案，因此 Git 會在執行 hook 前停止切換。請先用已安裝的用戶端還原目前提交所追蹤的 DB，再重試切換。若工具提示有本機修改，請先保存再繼續。

```sh
"$(git rev-parse --git-common-dir)/att-db-sync/sync-db.sh" --source repo
git switch --detach "$weekly"
check_db
git checkout --detach "$modern"
check_db
git switch --detach "$weekly"
check_db
git status --porcelain
```

三次切換應依序選到每週 Release、歷史 Release，再回到每週 Release。每次都應符合該提交的完整清單，額外檔案為零，最後 Git 狀態輸出為空。檔案數可能隨提交而不同。上游也在 Windows、macOS 和 Linux 測試了 hook 安裝，以及各個連結的 worktree 是否獨立記錄同步狀態。[上游 CI](https://github.com/ATTWoWAddon/AllTheThings/actions/workflows/ParserDistribution.yml)

## 驗證每週 Release 的下載結果

DB 裡的行事曆日期可能早於 Release。建置時，工具會以各遊戲版本在 Git 中最後一次更新 `NameDB.lua` 的時間，重建會隨日期更新的遊戲活動時程。Release 所屬的週次則依來源提交的 committer 時間（UTC）決定。

上一步最後切到的是每週建置對應的提交。請停留在該提交，執行下列指令來回切換兩種來源。

```sh
.contrib/db-sync/sync-db.sh --source repo
.contrib/db-sync/sync-db.sh --source release
check_db
```

清單內的檔案應全部相符，額外檔案為零。接著將同步紀錄的檔案數與這個提交在 Git 追蹤的檔案數比對。即使兩份建置的檔案內容完全相同，仍可透過儲存庫、標籤與附件對應的提交，確認用戶端下載的是哪一組檔案。

```sh
tracked_count=$(git ls-tree -r --name-only HEAD -- db | awk 'END {print NR}')
jq -e --arg head "$(git rev-parse HEAD)" --arg tag "$weekly_tag" --argjson tracked "$tracked_count" '
  select(.commit == $head and .artifact_commit == $head and
         .channel == "release" and .repository == "ATTWoWAddon/AllTheThings-DB" and
         .release_tag == $tag and (.files | length) == $tracked and $tracked > 0)
  | select(.file_hash_algorithm == "sha256")
  | {commit, git_object_format, file_hash_algorithm, repository, release_tag}
' "$(git rev-parse --git-path att-db-sync.json)"
```

紀錄應顯示 `ATTWoWAddon/AllTheThings-DB`、`$weekly_tag` 的標籤與 `$weekly` 的完整 ID。[每週 Release](https://github.com/ATTWoWAddon/AllTheThings-DB/releases)
