# 切換提交時同步 DB

[English](db-checkout-sync.md) · 繁體中文

一般的 clone 已包含 Git 追蹤的 `db/`。下載對應目前 `HEAD` 的建置版本或啟用自動下載都不需要安裝 Python。請切換到含有同步工具的提交，在儲存庫根目錄執行下列指令。

- macOS 和 Linux 需要 Git、Bash 3.2 以上版本、`jq`、`curl`、`unzip`，以及 `sha256sum` 或 `shasum`。在 zsh 中，請依照下方範例直接執行腳本，讓第一行指定的 Bash 執行同步。請勿使用 `source`。
- Windows 需要 Git for Windows、Windows PowerShell 5.1 和 `curl.exe`。`.cmd` 會啟動 `sync-db.ps1`。在 PowerShell 中，請執行 `.\.contrib\db-sync\sync-db.cmd --install-hook` 安裝 hook。

## 安裝 hook 與選擇來源

| 操作 | macOS / Linux | Windows 命令提示字元 |
| --- | --- | --- |
| 安裝或更新 hook | `.contrib/db-sync/sync-db.sh --install-hook` | `.contrib\db-sync\sync-db.cmd --install-hook` |
| 立即同步（先找 Release，再找 Actions） | `.contrib/db-sync/sync-db.sh` | `.contrib\db-sync\sync-db.cmd` |
| 下載公開 Release | `.contrib/db-sync/sync-db.sh --source release` | `.contrib\db-sync\sync-db.cmd --source release` |
| 從 GitHub Actions 下載 | `.contrib/db-sync/sync-db.sh --source actions` | `.contrib\db-sync\sync-db.cmd --source actions` |
| 還原 `HEAD` 追蹤的檔案 | `.contrib/db-sync/sync-db.sh --source repo` | `.contrib\db-sync\sync-db.cmd --source repo` |

每個 clone 執行一次 `--install-hook` 即可。若已安裝舊版 Python hook，請在新版提交上再執行一次。安裝程式會沿用既有同步紀錄，只安裝 `post-checkout`。下次執行 `git switch` 或 `git checkout <commit>` 時會自動同步。單獨還原檔案時會保留 Git 還原的版本。若要立即同步，請執行不帶參數的同步指令。

hook 和用戶端安裝在共用的 Git 目錄，因此切換到同步工具推出前的提交也能使用。每個 worktree 各自記錄已安裝的 DB。若已有自訂 hook，請從現有的 `post-checkout` 呼叫安裝程式列出的處理程式，並用 `"$@"` 傳入原始參數。

公開 Release 可免登入下載。從 Actions 下載時，需先登入 GitHub CLI（`gh`）。要切換來源，直接執行對應的指令即可。用戶端會在替換前檢查已安裝的檔案。若工具提示有本機修改，請先保存。工具不會安裝 `post-merge` 或 `post-rewrite`。只存在本機的提交沒有已發佈的 DB。執行 pull、merge、rebase 或 amend 後，請等對應提交的建置版本可用時再手動同步。[更多同步選項](../.contrib/db-sync/README.md)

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

三次切換應依序選到每週 Release、歷史 Release，再回到每週 Release。預期每次都有 323 個檔案相符，額外檔案為零，最後 Git 狀態輸出為空。上游也在 Windows、macOS 和 Linux 測試了 hook 安裝，以及各個連結的 worktree 是否獨立記錄同步狀態。[上游 CI](https://github.com/ATTWoWAddon/AllTheThings/actions/workflows/ParserDistribution.yml)

## 驗證每週 Release 的下載結果

DB 裡的行事曆日期可能早於 Release。建置時，工具會以各遊戲版本在 Git 中最後一次更新 `NameDB.lua` 的時間，重建會隨日期更新的遊戲活動時程。Release 所屬的週次則依來源提交的 committer 時間（UTC）決定。

上一步最後切到的是每週建置對應的提交。請停留在該提交，執行下列指令來回切換兩種來源。

```sh
.contrib/db-sync/sync-db.sh --source repo
.contrib/db-sync/sync-db.sh --source release
check_db
```

預期有 `323/323` 個檔案相符，額外檔案為零。接著檢查同步紀錄。即使兩份建置的檔案內容完全相同，仍可透過儲存庫、標籤與附件對應的提交，確認用戶端下載的是哪一組檔案。

```sh
jq -e --arg head "$(git rev-parse HEAD)" --arg tag "$weekly_tag" '
  select(.commit == $head and .artifact_commit == $head and
         .channel == "release" and .repository == "ATTWoWAddon/AllTheThings-DB" and
         .release_tag == $tag and (.files | length) == 323)
  | select(.file_hash_algorithm == "sha256")
  | {commit, git_object_format, file_hash_algorithm, repository, release_tag}
' "$(git rev-parse --git-path att-db-sync.json)"
```

紀錄應顯示 `ATTWoWAddon/AllTheThings-DB`、`$weekly_tag` 的標籤與 `$weekly` 的完整 ID。[每週 Release](https://github.com/ATTWoWAddon/AllTheThings-DB/releases)
