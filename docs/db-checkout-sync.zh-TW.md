# 切換提交時同步 DB

[English](db-checkout-sync.md) · 繁體中文

一般的 clone 已包含 Git 追蹤的 `db/`。若要下載對應目前 `HEAD` 的建置版本或啟用自動下載，請先準備 Git 和 Python 3.8 以上版本。切換到含有同步工具的提交後，在儲存庫根目錄執行下列指令。

## 安裝 hook 與選擇來源

| 操作 | macOS / Linux | Windows 命令提示字元 |
| --- | --- | --- |
| 安裝或更新 hook | `.contrib/db-sync/sync-db.sh --install-hook` | `.contrib\db-sync\sync-db.cmd --install-hook` |
| 立即同步（先找 Release，再找 Actions） | `.contrib/db-sync/sync-db.sh` | `.contrib\db-sync\sync-db.cmd` |
| 下載公開 Release | `.contrib/db-sync/sync-db.sh --source release` | `.contrib\db-sync\sync-db.cmd --source release` |
| 從 GitHub Actions 下載 | `.contrib/db-sync/sync-db.sh --source actions` | `.contrib\db-sync\sync-db.cmd --source actions` |
| 還原 `HEAD` 追蹤的檔案 | `.contrib/db-sync/sync-db.sh --source repo` | `.contrib\db-sync\sync-db.cmd --source repo` |

每個 clone 執行一次 `--install-hook` 即可。若已安裝舊版用戶端，請在新版提交上再執行一次，就能使用每週 Release。安裝後，下次執行 `git switch` 或 `git checkout <commit>` 時就會自動同步。若要立即同步目前的提交，請執行不帶參數的同步指令。

hook 和用戶端安裝在共用的 Git 目錄，因此切換到同步工具推出前的提交也能使用。每個 worktree 各自記錄已安裝的 DB。若已有自訂 hook，請從現有的 `post-checkout` 呼叫安裝程式列出的處理程式，並用 `"$@"` 傳入原始參數。

公開 Release 可免登入下載。從 Actions 下載時，需先登入 GitHub CLI（`gh`）。要切換來源，直接執行對應的指令即可。用戶端會在替換前檢查已安裝的檔案。若工具提示有本機修改，請先保存。執行 pull、merge 或 rebase 後，請針對產生的提交再執行同步指令。[更多同步選項](../.contrib/db-sync/README.md)

## 用戶端如何尋找建置版本

[DB 儲存庫](https://github.com/ATTWoWAddon/AllTheThings-DB/releases)將來源提交的 committer 時間換算成 UTC，再按 ISO 週分組。同一個 ISO 週的建置版本共用一個 `db-YYYY-Www` Release。每個提交各有一份 ZIP 和一份 `.sha256` 清單，檔名包含 Git 物件格式和完整的提交 ID。安裝前，用戶端會核對檔案清單與每個檔案的 SHA-256 雜湊值。

用戶端會依序在每週 Release、舊版每個提交各自發佈的 `db-<commit-ID>` Release，以及來源儲存庫的 `db-artifacts` Release 尋找目前的提交。若找不到可用的 Release，自動模式還會嘗試從 Actions 下載。要使用 Git 追蹤的版本，請指定 `--source repo`。

SHA-1 ID 有 40 位十六進位數字，SHA-256 ID 有 64 位。用戶端會先查詢原生 ID。若 Git 能在同一提交的兩種 ID 之間雙向轉換，使用 SHA-256 的儲存庫也能沿用舊的 SHA-1 建置版本。若重寫歷史後缺少這項對照，就需要為新 ID 建立通過驗證的版本。

## 用淺層 clone 重現

在新的目錄中，用同一個 POSIX shell 依序執行以下各段指令。請先設定好 GitHub SSH 金鑰，並確認能存取公開 Release。前三個指定的提交會用到以往按提交發佈的 Release，以及早期的 `db-artifacts` Release。

```sh
historical=d2e28c57fbd06cfab422cf0e535f30c814a3be29
modern=63ec344005ec070207a93b8d0f14847479bfaa7b
fixed=918b13c3a8e9b3bb901f8cb43dbf84706dce79e1

git clone --depth=1 --filter=blob:none --no-checkout --no-tags \
  git@github.com:ATTWoWAddon/AllTheThings.git att-db-lab
cd att-db-lab
git fetch --depth=1 --filter=blob:none --no-tags origin "$historical" "$modern" "$fixed"
git sparse-checkout set --no-cone '/db/' '/.githooks/' '/.contrib/db-sync/' '/.gitattributes'
git rev-parse --is-shallow-repository
```

最後一個指令應輸出 `true`。接著定義 `check_db`，用來比對 worktree 的同步紀錄與 `HEAD`，並依公開清單逐一檢查 `db/` 的檔案。它會列出相符和額外的檔案數量。驗證每週建置時，請將預期的標籤作為第一個參數傳入。

```sh
check_db() {
  head_sha=$(git rev-parse HEAD)
  object_format=$(git rev-parse --show-object-format)
  tag=${1:-db-$head_sha}
  base="https://github.com/ATTWoWAddon/AllTheThings-DB/releases/download/$tag"
  if [ "$head_sha" = "$historical" ]; then
    base="https://github.com/ATTWoWAddon/AllTheThings/releases/download/db-artifacts"
  fi
  python3 - "$head_sha" "$(git rev-parse --git-path att-db-sync.json)" \
    "$base/db-$object_format-$head_sha.sha256" <<'PY'
import hashlib, json, sys
from pathlib import Path
from urllib.request import urlopen

head, stamp_path, url = sys.argv[1:]
stamp = json.loads(Path(stamp_path).read_text(encoding="utf-8"))
with urlopen(url, timeout=60) as response:
    lines = response.read().decode("utf-8-sig").splitlines()
expected = {}
for line in lines:
    digest, name = line.split("  ", 1)
    expected[name.replace("\\", "/")] = digest
db = Path("db")
actual = {p.relative_to(db).as_posix(): hashlib.sha256(p.read_bytes()).hexdigest()
          for p in db.rglob("*") if p.is_file()}
matched = sum(actual.get(name) == digest for name, digest in expected.items())
print(f"HEAD {head[:12]} | installed {stamp['commit'][:12]} | {stamp['repository']}")
print(f"{matched}/{len(expected)} file hashes match | {len(actual.keys() - expected.keys())} extra files")
PY
}
```

### 重現 DB 停留在舊版本的問題

原本的設定會使用目標提交裡的 hook。這個歷史提交已有公開的 DB，當時的程式碼還沒有 hook 和下載工具。

```sh
git config --local core.hooksPath .githooks
git switch --detach "$modern"
check_db
git switch --detach "$historical"
check_db
```

Git 已切換到 `d2e28c5`，但同步紀錄中的 DB 仍對應 `63ec344`。比對歷史清單的結果只有 `62/214` 個檔案相符。

### 安裝 hook 後重試

```sh
git switch --detach "$fixed"
.contrib/db-sync/sync-db.sh --install-hook
git checkout --detach "$historical"
check_db
```

兩個提交 ID 現在都顯示 `d2e28c5`，214 個檔案全部相符。這次由 checkout hook 自動觸發下載。

### 從歷史 DB 切回較新的提交

在這個歷史提交上，已安裝的 Release 與 Git 追蹤的檔案內容不同。切回較新的提交會覆蓋部分檔案，因此 Git 會在執行 hook 前停止切換。請先用已安裝的用戶端還原目前提交所追蹤的 DB，再重試切換。若工具提示有本機修改，請先保存再繼續。

```sh
python3 "$(git rev-parse --git-common-dir)/att-db-sync/sync_db.py" --source repo
git switch --detach "$fixed"
check_db
git checkout --detach "$modern"
check_db
git switch --detach "$fixed"
check_db
git status --porcelain
```

三次切換都選中了各自對應的 Release。每次 323 個檔案全部相符，額外檔案為零，最後 Git 狀態輸出為空。上游也在 Windows、macOS 和 Linux 測試了 hook 安裝，以及各個連結的 worktree 是否獨立記錄同步狀態。[上游 CI](https://github.com/ATTWoWAddon/AllTheThings/actions/runs/46736252376)

## 驗證每週 Release 的下載結果

DB 裡的行事曆日期可能早於 Release。建置時，工具會以各遊戲版本在 Git 中最後一次更新 `NameDB.lua` 的時間，重建會隨日期更新的遊戲活動時程。下方提交屬於 `db-2026-W50`，其中的漫遊者節（Wanderer’s Festival）則依 12 月 1 日的 DB 快照重現。

在上方實驗用的 clone 中，用完整 ID 取得每週建置對應的來源提交。第一次切到 `d880289` 時仍會使用舊版用戶端，可能會從 Actions 下載，或提示找不到建置版本。確認 Git 已切到該提交後，執行 `--install-hook`，再切到其他提交並切回來，以測試每週 Release。

```sh
weekly=d8802891fb541ee9568b3f6abcd43a41960a06f9
git fetch --depth=1 --filter=blob:none --no-tags origin "$weekly"
git switch --detach "$weekly"
.contrib/db-sync/sync-db.sh --install-hook
git switch --detach "$fixed"
git switch --detach "$weekly"
check_db db-2026-W50
```

預期有 `323/323` 個檔案相符，額外檔案為零。接著檢查同步紀錄。即使兩份建置的檔案內容完全相同，仍可透過儲存庫、標籤與附件對應的提交，確認 hook 下載的是哪一組檔案。

```sh
python3 - "$(git rev-parse --git-path att-db-sync.json)" <<'PYTHON'
import json, subprocess, sys
from pathlib import Path

record = json.loads(Path(sys.argv[1]).read_text(encoding="utf-8"))
head = subprocess.check_output(["git", "rev-parse", "HEAD"], text=True).strip()
assert record["commit"] == head and record["channel"] == "release"
assert record["repository"] == "ATTWoWAddon/AllTheThings-DB"
assert record["release_tag"] == "db-2026-W50"
assert record["artifact_commit"] == head
print("Source commit:", record["git_object_format"], head)
print("Downloaded from:", record["repository"], record["release_tag"])
PYTHON
```

紀錄應顯示 `ATTWoWAddon/AllTheThings-DB`、`db-2026-W50` 和 `d880289` 的完整 ID。在同一個 Release 中也能找到 `dc557ac` 專屬的 ZIP 和清單。[每週 Release](https://github.com/ATTWoWAddon/AllTheThings-DB/releases/tag/db-2026-W50)
