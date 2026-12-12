# Global instructions for your AI (template)

Copy the block below into the file your AI tool reads for every session (see `SETUP.md`, step 5, for which file
that is), replace every `<...>`, and delete the parts that do not apply to you. It is the set of standing rules
this knowledge base was built around. Keep it short: details live in the vault, not here.

```markdown
# Global notes (every project)

## Language
- Chat with me in <my language>. Notes in the knowledge base, file names and code comments are in English
  (they are written for AI sessions to read).

## Roblox knowledge base: the source of truth for details
- `<repo>/vault`: read and write its .md files directly. Read `AI Guide.md` first; index `Home.md`
  (one map note per topic).
- Read the matching notes before the work, and log results and new decisions back:
  - Code, framework, packages, networking, reusable modules, teleports: `Systems/Systems.md`
    (new projects follow `Systems/Code Stack.md` and `Systems/Code Sync Workflow.md`).
  - Any UI work: `UI/UI Rules.md` (every project).
  - Open Cloud and Studio MCP: `Tools/Tools.md`.
  - 3D models, atmosphere / lighting, style: `3D & Gear.md`, `Visual Style.md`.
  - Designing a game or judging an idea: `Game Design/Game Design.md`.
- Log general rules only: workflow / knowledge notes get rules that hold across projects. One project's details
  and one-off failures stay in that project's own note under `Game Design/Games/`, or are left out. A rule is
  added only when we are very sure (seen more than once, or the cause is understood and not project-specific).
- This file keeps only rules for every session; details live in the vault (do not copy them back here).

## Skills (step-by-step methods that go with the vault)
- Folder: `<skills folder>`. Before the kinds of work below, read that skill's `SKILL.md` in full and follow it:
  - `roblox-ui`: any Roblox UI (HUD, shop, menu, buttons, icons in a UI style).
  - `roblox-classic-rig`: rigged blocky "classic stud" animals / creatures built from Parts in Studio.
  - `roblox-plate-creatures`: detailed rigged creatures built as plate meshes in Blender.
  - `roblox-props-blender`: props and scenery meshes made in Blender.
  - `roblox-held-gear`: an item the player holds, and custom player animations made in Blender.
  - `roblox-thumbnails`: game thumbnails and icons.

## Roblox Studio workflow
- One place per project: I create it in Studio from a current template (e.g. Baseplate), publish it and turn on
  Team Create (it autosaves). The AI never makes the place itself (no `rojo build` place files: they carry
  outdated defaults and do not autosave). Opened once, in one Studio window.
- Only code lives on disk; every non-code asset lives in the place. Place settings (Lighting, Workspace, etc.)
  are set in Studio. New places use Lighting.LightingStyle + PrioritizeLightingQuality; the old
  Lighting.Technology is hidden and locked, do not use it.
- Getting code into Studio: see the vault's `Systems/Code Sync Workflow.md`. Edit code only in files, never in
  Studio's script editor (a sync overwrites it). Sync after every code change, before any playtest.
- World edits go through the Studio MCP into the same place.
- Never create or open another .rbxl / .rbxlx (no "-v2" copies). If one is truly needed, ask first.
- Work in the Studio window I already have open. Ask before anything that opens another one
  (for example a multi-client playtest).

## Uploads and Open Cloud
- Uploading publishes to Roblox. Upload or change only what I asked for.
- Never ask for or handle API keys, passwords or tokens, and never read files that hold them.
- Asset ids are per creator: the vault writes `<your asset id>` where my own upload is needed.

## How to work with me
- Commit only when I ask. Never push unless I ask.
- Say plainly what was checked and what was not. A report from another session is a report, not proof.
- <my own preferences: reply length, style, how often to ask>
```

## Notes on this template

- `<repo>` is the folder this repository was cloned into; `<skills folder>` is `<repo>/skills`, or the place
  your tool installs skills (for Claude Code: `~/.claude/skills`).
- A project can add its own instruction file in the project folder (same file name, project root) with the
  rules for that game only: where its design doc is, how its code is laid out, its hand-over file.
- When a new shared version changes this template, `CHANGELOG.md` says so; compare and carry the change into
  your own file by hand. Your own file is yours: an update never overwrites it.
