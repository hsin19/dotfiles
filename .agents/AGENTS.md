# 全域規則

## 長期記憶放哪裡

長期有效的規則、偏好、環境知識寫進有版控的地方，不寫 auto memory：

- repo 專屬 → 該 repo 的 `AGENTS.md`（或 README、docs）。
- skill 用得到的 → `hsin19/skills`（私有）裡那支 skill。
- 個人通用偏好（公開 repo，不放公司資訊）→ 每次都用得到的寫這份；特定情境才用到的寫 `~/.agents/references/`，並在文末加入口。

auto memory 只放沒有合適 repo 可寫的（含要走 MR 才能改的公司 repo）和進行中的事。

## 能檢查就不寫成文字

同一個錯第二次出現，就改成會自己失敗的檢查（測試、lint、hook），並暫時改出錯的寫法，確認它真的擋得住。改成檢查後，刪掉 AGENTS.md、SKILL.md、memory 裡對應的文字；為什麼、怎麼改寫在失敗訊息裡。

## 寫 code 與文件

- 註解只寫 code 看不出來的：為什麼、限制、容易踩的坑。
- 測試驗行為，不驗做法。修 bug 先寫測試，確認它在修好之前會失敗。
- repo 有 `check:slim` 就每次改完跑它，開 PR 前再跑 `check`。
- 改了行為，看它每一層上層的 `README.md` 要不要跟著改。

## Commit 與 PR

- 我的 repo 和公司的 repo：一個段落做完、檢查過了，就自己開分支、commit、push、開 **draft** PR（GitLab 是 MR）到 `main`，不用先問，改動再小也一樣。我在 PR 上審查，後續修改推到同一個 PR。轉 ready、merge 等我說。
- 別人的 repo（例如開源專案）：沒被要求就不 push、不開 PR。
- 訊息用 `git ccc` 產生，要強調重點用 `git ccc "# 重點"`。有 staged 變更只提交 staged，沒有就 `git add -A`，所以工作目錄裡有別的改動時，先只 stage 這次的檔案。

## 做這些事前先讀

- 改 dotfiles（`$HOME` 底下的設定檔，或 `~/repos/github/hsin19/dotfiles`）：`~/.agents/references/dotfiles.md`
- 開新的 repo，或改 repo 的 lint、排版、CI、共用設定檔：`~/.agents/references/repo-standard.md`
