# Roblox Game Design: shared knowledge base

A knowledge base and a set of Claude Code skills for making Roblox games. It is written mainly for AI sessions
to read and follow, so every game a team member makes starts from the same rules and working methods.

- `vault/`: an Obsidian vault. Open this folder in Obsidian. Start at `Home.md`; the rules for AI sessions are
  in `AI Guide.md`.
- `skills/`: Claude Code skills that carry the step-by-step methods the vault refers to (UI, classic stud rigs,
  plate creatures, props, held gear, thumbnails). See `skills/README.md`.
- `CHANGELOG.md`: what changed in each version, written so an AI can decide what to take.
- `UPDATE.md`: how to update a copy that is already in use.
- `VERSION`: the version of this copy.

This is a cleaned copy of one developer's private vault. It holds no game of theirs: no design docs, no asset
ids they uploaded, no private tools. Things that are deliberately missing are listed in `vault/Tools/Tools.md`
("Not included in this shared vault") and in each skill's "Requirements".

## New member: first setup

Ask your AI to do this, or do it yourself:

1. Clone this repository to a folder of your choice (below: `<repo>`).
2. Make your own working branch, so your changes and later updates never mix up:
   `git switch -c local`
3. Stop accidental uploads of your own notes to the shared repository:
   `git remote set-url --push origin DISABLED`
4. Install the skills: copy every folder in `<repo>/skills/` (not the README) into `~/.claude/skills/`.
5. Set the environment variable `ROBLOX_VAULT` to `<repo>/vault` (the skills' scripts read it).
6. Tell your AI where the vault is, for example in your global `CLAUDE.md`:
   "Roblox knowledge base: `<repo>/vault`. Read `AI Guide.md` first and the matching notes before any work."
7. Open `<repo>/vault` in Obsidian (optional; it is for you to browse, the AI reads the files directly).

## Working with it

- Your own game's documents go in `vault/Game Design/Games/` (start from `vault/Templates/Game Design Doc.md`).
- You may change any rule or note to fit your team. Commit your changes on your `local` branch now and then
  (`git add -A && git commit -m "..."`): that record is what lets a later update keep your changes.
- Asset ids are per creator. Wherever a note says `<your asset id>`, upload your own copy and write your id
  there. Shared animations must be published under your own account or group before they play in a live game.

## Updating

When a new version is announced, tell your AI: **"Update the vault by following UPDATE.md."**
