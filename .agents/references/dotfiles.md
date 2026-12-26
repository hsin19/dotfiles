# 改 dotfiles

`$HOME` 是 bare repo `~/.dotfiles` 的 work tree。不要直接改 `$HOME` 底下被追蹤的檔案（包括 `~/.agents/` 裡的這些文件）：

1. 改 `~/repos/github/hsin19/dotfiles`（hsin19/dotfiles 的一般 clone），跑 `.github/repolint check --fix`（CI 跑同一版），開 PR，等 merge 進 `main`。
2. 確認本機乾淨：`git --git-dir=$HOME/.dotfiles --work-tree=$HOME -C $HOME status --short`，有改動 pull 會衝突。
3. 拉回本機：`git --git-dir=$HOME/.dotfiles --work-tree=$HOME -C $HOME pull --ff-only origin main`。不要用 `dotfilesup`：它是 `~/script/bootstrap -y`，會連 brew 等整套 setup 一起跑。
4. 讓設定生效（例：`exec zsh`、重載 app 設定）。

## repo 的限制

repo 裡的路徑會原樣 checkout 到 `$HOME`：

- 根目錄不能放 `CLAUDE.md`、`AGENTS.md`：會變成 `~/CLAUDE.md`，被 `$HOME` 底下所有專案讀到。這個 repo 自己的說明寫在這份、`.github/README.md` 或 `script/README.md`。
- 根目錄也不能放 `Taskfile.yml`：`task` 會往上層找，`$HOME` 底下沒有自己 Taskfile 的地方都會用到它。所以檢查只有 `.github/repolint check`，沒有 `check:slim` 那三個指令。
- `.agents/AGENTS.md` 是全域規則正本，`.claude/CLAUDE.md`、`.codex/AGENTS.md`、`.gemini/AGENTS.md` 是指向它的 symlink。
