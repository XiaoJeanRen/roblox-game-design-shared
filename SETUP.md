# First-time setup (instructions for the member's AI)

A team member gave you this repository's address and asked you to set up the team's Roblox game design
knowledge base for them. Follow the steps in order. The member may be new to AI tools: do the work yourself,
explain each step in one or two plain sentences in their language, and ask only what you cannot find out.
Never ask for passwords, API keys or tokens.

You may be any AI coding tool (Claude Code, Codex, Cursor, Gemini CLI, Copilot, ...). This knowledge base was
built with Claude Code, so some parts need adapting: section "Parts written for Claude Code" at the end.

## What you are setting up

- `vault/`: the knowledge base (an Obsidian vault of Markdown notes, written for AI sessions to read).
- `skills/`: step-by-step methods the notes refer to (one folder per skill, entry file `SKILL.md`).
- An instruction file for the member's AI tool, so every future session reads the vault before working.

## Steps

1. **Ask two things, then check the machine.**
   - Which AI tool do they use (that is you: say what you are, and which instruction file you read).
   - Where the knowledge base should live (suggest a short path such as `Documents/Roblox-Game-Design`).
   - Check `git --version`. If Git is missing, help install it. The repository is private: the member must have
     accepted the GitHub invitation and be signed in (GitHub Desktop, `gh auth login`, or Git Credential
     Manager). They sign in themself; you never type or see their password.
2. **Clone** the repository into the chosen folder (below: `<repo>`). If the member already has an Obsidian
   vault of their own, keep this one as a separate vault: do not copy these notes into their personal vault.
3. **Protect their future changes.** In `<repo>`:
   - `git switch -c local` (their working branch; `main` stays a clean copy of the shared version)
   - `git remote set-url --push origin DISABLED` (their own notes can never be uploaded to the shared repository
     by accident)
4. **Skills and paths.**
   - Set the user environment variables `ROBLOX_VAULT` = `<repo>/vault` and `ROBLOX_SKILLS` = the skills folder
     (next line). Scripts in the skills read them. A new terminal / app restart is needed before they apply.
   - Skills folder: if your tool has a skills feature that loads folders with a `SKILL.md` (Claude Code:
     `~/.claude/skills/`), copy each folder from `<repo>/skills/` there and set `ROBLOX_SKILLS` to that folder.
     If your tool has no such feature, leave them where they are, set `ROBLOX_SKILLS` = `<repo>/skills`, and
     rely on the skill list in the instruction file (step 5).
5. **Write the instruction file.** Read `templates/agent-instructions.md`. Put its block into the file your
   tool reads for every session, filled in for this member. If such a file already exists, add to it: never
   overwrite the member's own rules; show what you add.
   Common file names (they change; check your tool's own documentation before writing):

   | Tool | Every session (global) | One project |
   |---|---|---|
   | Claude Code | `~/.claude/CLAUDE.md` | `CLAUDE.md` in the project root |
   | OpenAI Codex | `~/.codex/AGENTS.md` | `AGENTS.md` in the project root |
   | Gemini CLI | `~/.gemini/GEMINI.md` | `GEMINI.md` in the project root |
   | Cursor | user rules in settings | `.cursor/rules/` or `AGENTS.md` |
   | GitHub Copilot | personal instructions in settings | `.github/copilot-instructions.md` or `AGENTS.md` |
   | Other | check its documentation | `AGENTS.md` is the most widely read name |

   If the tool has no global file, write a project-level file in each Roblox project the member has, and tell
   them a new project needs the same file.
6. **Obsidian (optional, for the member to browse).** If they use Obsidian: "Open folder as vault" on
   `<repo>/vault`. Obsidian creates a `.obsidian` folder there; it is ignored by git. The AI reads the files
   directly and does not need Obsidian.
7. **Tools for hands-on work (only what they need now).** The notes and skills assume MCP servers for Roblox
   Studio, Blender and Figma. Ask what the member wants to do first (code, UI, 3D models, thumbnails) and set
   up only the matching ones; each skill's `SKILL.md` starts with a "Requirements" list. Things that are not
   included in this shared copy are listed in `vault/Tools/Tools.md`.
8. **Check.** `VERSION` exists and you can read `vault/AI Guide.md`; the instruction file names the right
   folders; `git status` in `<repo>` is clean on branch `local`; the environment variables are set.
9. **Report** to the member, short and in their language: where things are, which file holds their AI's
   instructions, what is ready and what still needs a tool installed, and these three habits:
   - their own game's documents go in `vault/Game Design/Games/` (start from `vault/Templates/Game Design Doc.md`);
   - they may change any rule to fit their team; ask the AI to "save my changes to the knowledge base" now and
     then (a commit on `local`), so a later update can keep them;
   - when a new version is announced, say: "Update the knowledge base by following UPDATE.md".

## Parts written for Claude Code, and how to adapt them

Tell the member in one line which of these apply to their tool.

1. **Skills** are Claude Code skill folders. Without a skills feature, treat each `SKILL.md` as a document to
   read in full before that kind of work (the instruction file lists when).
2. **Subagents.** Some methods split work between a directing session and "builder" or "reviewer" subagents.
   Without subagents, do the same steps yourself in the order given; keep the review step, done as a fresh
   look at the result.
3. **Model names.** Where notes name a Claude model for a kind of work, read it as: the strongest model for
   work that needs taste and review, a cheaper one for mechanical work.
4. **Tool names.** Notes name MCP tools as Claude Code sees them ("Roblox_Studio MCP" is Roblox's official
   Studio MCP, "robloxstudio MCP" a community one, plus Blender and Figma MCP servers). In another tool the
   same servers work if it supports MCP; the call names may differ.
5. **Paths.** `~/.claude/skills/...` or `%USERPROFILE%\.claude\skills\...` in a note means the skills folder
   (`ROBLOX_SKILLS`). `<vault>`, `<projects>`, `<tests>` and `<user home>` are placeholders for the member's
   own folders.
6. **Windows.** Commands and helper scripts were written on Windows (PowerShell, `.ps1`). On macOS or Linux,
   translate the command and say so; do not skip the step.
7. **"The owner"** in the notes means the person whose games these are: now the member.
8. **Not included**: the original author's private tools, places and uploads (`vault/Tools/Tools.md`, "Not
   included in this shared vault"). Where a note depends on one, say what is missing and offer the closest
   way that works for the member.
