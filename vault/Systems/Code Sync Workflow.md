---
type: workflow
status: in use on new projects (piloted on two projects, 2026-11-20 and 2026-11-21)
---

# Code Sync Workflow

How code gets from files into Studio. Owner's rule (all projects): **only code lives on disk**; every non-code asset
(models, parts, UI, lighting, settings, sounds) lives in the place itself and is versioned by Roblox's place version history.

## New projects: Roblox Script Sync
Docs: https://create.roblox.com/docs/scripting/sync
- Built into Studio. Two-way live sync between synced Folders/scripts in the DataModel and a directory on disk.
  File edits appear in Studio within ~2 s; Studio edits are written back to disk. No Rojo, no push server, no push step.
- The synced directory is a normal folder, so Git still versions the code.
- Setup (owner, once per place, in Studio): Explorer → right-click the code folders → Script Sync → Sync with directory.
  Studio remembers it and resumes on reopen; on a mismatch it shows a conflict dialog (Keep Studio / Keep disk).
- Naming (Rojo-compatible): `x.luau` ModuleScript, `x.server.luau` / `x.client.luau` Script with RunContext,
  `x.local.luau` LocalScript, `x.legacy.luau` Script with RunContext Legacy, `folder/` Folder,
  `folder/init.*.luau` script with children.
- Editor: VS Code + Luau LSP extension + its **Luau Language Server Companion** Studio plugin (replaces `rojo sourcemap`),
  selene, StyLua.
- Works with Team Create (an icon shows who is syncing).

## Rules
### Setting up
- "Sync with directory" on Studio folder `X` with directory `d` syncs into `d/X` (a subfolder named after the
  Studio folder). Pick the parent directory (e.g. `src`), not `src/X`.
- Moving existing Studio-only scripts to disk: put them in the code Folders, then sync with directory; Studio's
  content wins on the first sync.
- Synced folders hold only Script / LocalScript / ModuleScript / Folder. Nothing else inside them.
- **Never put Attributes or Tags on synced scripts**: Script Sync ignores them and can lose data.
- Names must be filesystem-safe and unique among siblings.
- **Create code folders on disk only.** A folder created in Studio inside a synced folder and also on disk ends up
  as two Folders of that name.
- To stop syncing a top-level folder: Studio → Script Sync → Stop syncing first; don't just delete it on disk.
- Limits: 10,000 scripts per synced root, 128 synced roots.

### Packages and tools
- **Wally packages don't sync usefully**: Script Sync ignores the nested `default.project.json` files Wally packages
  rely on (Promise became a Folder of test modules plus a live test Script). Wally only downloads (`/Packages`
  gitignored); a vendor script copies plain files flat into `Shared/Packages` and `Server/Packages`. Copy
  `tools/vendor-packages.sh` from an earlier Script Sync project and edit its package list.
- Replica hardcodes `game.ReplicatedStorage.ReplicaShared`: the vendor script patches that line.
- Generated server-only code (e.g. Blink's `ServerOutput`) goes in the Server folder, never in ReplicatedStorage.
  Schemas live outside `src`.
- Git: ignore `/Packages/` root-only (a plain `Packages/` also hides `src/**/Packages`), and add `.gitattributes`
  `* text=auto eol=lf`.
- Tool versions: [[Code Stack]] install notes.

### Editing and testing
- Don't have two editors (owner + AI, or two people) edit the same synced script at the same time.
- After an AI file edit, confirm it reached Studio: read the script's `Source` with Studio MCP `execute_luau`.
  **Write synced files only with the normal file-edit tools (Edit / Write), never from a Python / sed / shell
  script**: seen twice (2026-12-03: six files written by a Python script during a playtest never reached Studio
  and were then overwritten on disk with Studio's old copies; the same files rewritten with Edit synced at once).
  Exact cause unknown. If an edit doesn't show up in Studio, check the file on disk before anything else.
- **Files written while a playtest runs don't reach that playtest**: stop, wait ~3 s for sync, start again.
- Client bootstrap is a LocalScript (`x.local.luau`) in StarterPlayerScripts: a RunContext=Client Script there also
  runs from its replicated copy.
- MCP `execute_luau` has **its own require cache**: requiring a game module there gives a fresh copy, not the running
  one. To run checks inside the game's VM, the bootstrap listens (Studio only) for an attribute
  (`workspace.RunChecks` server / `LocalPlayer.RunChecks` client) naming a module in `Tests`, and writes the report
  to `ChecksResult`.
- Studio playtest without "Studio Access to API Services": ProfileStore falls back to mock (warns, doesn't save). Fine
  for skeleton tests.

### Still unverified
- Seen once (2026-11-30): right after `git checkout -b` Studio logged "can't sync <folder> to disk: can't read file" for every synced root and later file edits did not arrive; saving one synced file again resumed the sync. Check Studio's Output when an edit does not arrive.
- Two places synced to the same directory (multi-place projects): any interference?
- Type checking in VS Code with the Companion plugin instead of a Rojo sourcemap.

## Existing Rojo projects
Keep Rojo + push server (see the global CLAUDE.md and `<projects>\Template\README.md`). Not migrating.

## Changelog
- 2026-11-17: decided to pilot Script Sync on the next new project instead of Rojo + push server.
- 2026-11-20: first pilot: Wally doesn't sync, vendor packages instead.
- 2026-11-21: second pilot: Studio→disk first sync, duplicate-folder trap, playtest restart, MCP require cache.
- 2026-11-24: pilot logs rewritten as general rules; project paths and one-off findings moved to each project's note.

## Related
- [[Systems]]
- [[Code Stack]]
