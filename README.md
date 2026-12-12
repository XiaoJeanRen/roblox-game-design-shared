# Roblox Game Design 知識庫(團隊共用版)

這是一套做 Roblox 遊戲用的知識庫和工作方法。主要是寫給 AI 讀的:你的 AI 在動手之前先讀這裡的規則,
團隊裡每個人做的遊戲就會有同樣的做法和品質標準。

## 我要怎麼開始?(給人看)

你不需要自己讀懂裡面的內容,也不用自己安裝。把下面這段話和這個倉庫的網址一起貼給你的 AI 就可以:

> 幫我根據這個網址,在我的電腦上建立我們團隊的 Roblox 遊戲設計知識庫:
> `<這個倉庫的網址>`
> 請照裡面的 SETUP.md 一步一步做,用中文跟我說明。

開始之前你只需要兩樣東西:

1. 已接受這個私人倉庫的 GitHub 邀請,並且在電腦上登入了 GitHub(登入由你自己操作,不要把密碼給 AI)。
2. 一個能在你電腦上讀寫檔案的 AI 工具(Claude Code、Codex、Cursor、Gemini CLI 等都可以)。

之後會用到的三句話:

| 你想做的事 | 對 AI 說 |
|---|---|
| 第一次建立 | 「照 SETUP.md 建立知識庫」 |
| 有新版本時更新 | 「照 UPDATE.md 更新知識庫」 |
| 保存你自己改過的規則 | 「把我對知識庫的修改存起來」 |

你自己遊戲的文件放在 `vault/Game Design/Games/`。規則可以依你的團隊修改,更新時 AI 會保留你的修改,
遇到和新版互相矛盾的地方會問你。

這份知識庫是從一位開發者的私人筆記整理出來的,裡面沒有任何他自己遊戲的資料。因此有些東西刻意沒有附上
(他上傳的素材編號、私人工具),說明在 `vault/Tools/Tools.md`。

---

# For the AI reading this

You were given this repository and asked to set up, update or use the team's Roblox game design knowledge
base. Reply to the member in their own language.

- **First-time setup**: follow `SETUP.md` step by step.
- **Updating a copy that is already in use**: follow `UPDATE.md`.
- **Using it for work**: read `vault/AI Guide.md` first (rules for AI sessions and which note to read before
  each kind of work), then `vault/Home.md` (one map note per topic).

## What is here

| Path | What it is |
|---|---|
| `vault/` | The knowledge base: an Obsidian vault of Markdown notes (3D, style, UI, audio, systems, tools, game design, Roblox updates). `ROBLOX_VAULT` points here. |
| `skills/` | Step-by-step methods the notes refer to, one folder per skill with a `SKILL.md` (UI, classic stud rigs, plate creatures, props, held gear, thumbnails). See `skills/README.md`. |
| `templates/agent-instructions.md` | The standing rules to put into the member's AI instruction file (`CLAUDE.md`, `AGENTS.md`, `GEMINI.md`, ...). |
| `SETUP.md` | First-time setup, including which instruction file each AI tool reads and which parts were written for Claude Code and need adapting. |
| `UPDATE.md` | How to merge a new shared version into a copy the member has changed. |
| `CHANGELOG.md` | What changed in each version, line by line, with a KIND that says how to treat it. |
| `VERSION` | The version of this copy. |

## Ground rules

- Never push to this repository from a member's copy: it is changed only by its owner.
- The member's own game documents live in `vault/Game Design/Games/` and are never overwritten by an update.
- Asset ids are per creator: `<your asset id>` marks where the member's own upload is needed. Shared
  animations must be published under the member's own account or group before they play in a live game.
- Never ask for or handle passwords, API keys or tokens.
