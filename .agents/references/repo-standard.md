# 我的 repo 的共用標準

每個 repo 的排版、lint 和指令都一樣。工具版本、排版規則、共用的設定檔在 [hsin19/actions](https://github.com/hsin19/actions) 的 `lint-repo` 決定一次，跟它不合的 repo，`check` 會失敗。這份只寫它檢查不到的。

## 每個 repo

- **`check`** 不改檔案，跑的就是 CI 跑的全部；**`fix`** 修得了的都修。TypeScript 專案寫在 `package.json`，其他寫在 `Taskfile.yml`。新的檢查加進 `check`，不要只寫在 workflow 裡。
- `check` 裡有 `lint-repo`，`fix` 裡有 `lint-repo --fix`。要裝 uv 和 Node.js。
- CI 的檢查都在 `.github/workflows/check.yml`。
- Dependabot 每週一次，新版出來滿 7 天才升，同一類合成一個 PR。PR 的檢查驗不到的，放進名字以 `-manual` 結尾的群組，不會自動 merge。

## 各語言

- **TypeScript**：排版、lint、型別、測試都用 Vite+。`vite.shared.ts` 每個 repo 一模一樣，只有這個專案要的寫在 `vite.config.ts`。pre-commit 跑 `vp staged`。測試叫 `*.test.ts`；開瀏覽器的放 `e2e/`，叫 `*.spec.ts`。
- **Svelte**：一樣用 Vite+，但 lint 全部交給 ESLint（`eslint.shared.js`），型別交給 svelte-check，因為 Oxlint 讀不到元件的 template。不要跑 `vp migrate`：它會刪掉 ESLint 的設定。
- **Python**：uv、ruff、mypy strict。單支腳本在開頭寫 PEP 723 的相依套件，不另外開專案。
- **shell、workflow、Markdown、YAML、JSON、TOML**：只靠 `lint-repo`。

`lint-repo` 只比對已經有的設定。新專案要自己先放 `vite.shared.ts`、`[tool.ruff]`、`[tool.mypy]`，它才會開始檢查。

## 改標準

1. 在 hsin19/actions 改，merge 之後把 `v1` 移過去。
2. 每個 repo 跑一次 `fix`、開 PR。還沒跑的 repo，`check` 會失敗。
