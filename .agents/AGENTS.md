# 全域規則

## 長期記憶放哪裡

長期有效的規則、偏好、環境知識寫進有版控的地方，不寫 auto memory：

- repo 專屬 → 該 repo 的 `AGENTS.md`（或 README、docs）。
- skill 用得到的 → `hsin19/skills`（私有）裡那支 skill。
- 個人通用偏好（公開 repo，不放公司資訊）→ 每次都用得到的寫這份；特定情境才用到的寫 `~/.agents/references/`，並在文末加入口。

auto memory 只放沒有合適 repo 可寫的（含要走 MR 才能改的公司 repo）和進行中的事。

## 能檢查就不寫成文字

同一個錯第二次出現，就改成會自己失敗的檢查（測試、lint、hook），並暫時改出錯的寫法，確認它真的擋得住。改成檢查後，刪掉 AGENTS.md、SKILL.md、memory 裡對應的文字；為什麼、怎麼改寫在失敗訊息裡。

## Commit

沒有另外規範的 repo 用 `git ccc`，訊息交給它產生，要強調重點用 `git ccc "# 重點"`。有 staged 變更只提交 staged，沒有就 `git add -A`。

## 做這些事前先讀

- 改 dotfiles（`$HOME` 底下的設定檔，或 `~/repos/github/hsin19/dotfiles`）：`~/.agents/references/dotfiles.md`
