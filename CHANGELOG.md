# Changelog

Read by each member's AI when updating (see `UPDATE.md`). Newest version on top. Line format:
`path | KIND | what changed | why`. KIND is one of NEW, REPLACE, ADD, REMOVE, REWORD, FIX:

- `NEW`: a new note or file. Take it.
- `REPLACE`: a rule or section was replaced by a better one; the old text is withdrawn.
- `ADD`: rules or sections were added; nothing was withdrawn.
- `REMOVE`: a note or section was withdrawn (the line says whether it was wrong or only moved).
- `REWORD`: wording, structure or links only; the meaning is the same.
- `FIX`: a factual correction, or a bug fix in a script.

## v2 (2026-12-12)

Summary: setup can now be done by any AI tool from the repository address alone, for members who are new to
AI. No rule in the vault changed.

### Repository
- `README.md` | REPLACE | a short part for people (what to say to your AI) and a part for the AI (where to go
  for setup, update and use) | the old README assumed the reader would follow git steps by hand
- `SETUP.md` | NEW | first-time setup for the member's AI: clone, working branch, environment variables,
  skills, instruction file per AI tool, and how to adapt the parts written for Claude Code | setup was only a
  list in the README and assumed Claude Code
- `templates/agent-instructions.md` | NEW | the standing rules to put into the member's own instruction file
  (`CLAUDE.md`, `AGENTS.md`, `GEMINI.md`, ...) | without them a session does not know to read the vault first
- `UPDATE.md` | ADD | step 9 now covers tools without a skills feature and the instruction file | follows from
  the two lines above

### Skills
- `skills/README.md` | REPLACE | install section is no longer Claude Code only; new variable `ROBLOX_SKILLS` |
  members may use other AI tools
- `skills/roblox-plate-creatures/**` (SKILL.md, playbook, `scripts/plates.py`, 5 examples),
  `skills/roblox-held-gear/examples/ExampleStaff.py`, `skills/roblox-props-blender/scripts/finalize.py` | FIX |
  the scripts find the skills folder through `ROBLOX_SKILLS` and fall back to `~/.claude/skills` | the path
  was fixed to Claude Code's folder

### Action for members
- Set the environment variable `ROBLOX_SKILLS` to your skills folder (see `skills/README.md`). Without it the
  scripts still look in `~/.claude/skills`.
- If you have no instruction file for your AI yet, make one from `templates/agent-instructions.md`
  (`SETUP.md`, step 5).

## v1 (2026-12-12)

Summary: first shared version. Everything is new. A new member copies the whole repository and follows the
setup in `README.md`; there is nothing to merge.

### Vault
- `vault/**` | NEW | the whole knowledge base: AI Guide, Home, and the topic folders 3D Pipeline, Assets,
  Atmosphere, Audio, Game Design, Materials, Prompts, Roblox Updates, Style, Systems, Templates, Tools, UI |
  first release

### Skills
- `skills/roblox-ui`, `skills/roblox-classic-rig`, `skills/roblox-plate-creatures`, `skills/roblox-props-blender`,
  `skills/roblox-held-gear`, `skills/roblox-thumbnails` | NEW | first release

### Action for members
- Follow "New member: first setup" in `README.md`.
- Publish the shared creature animations under your own account or group before using the classic rigs in a
  live game: the animation ids in `vault/Style/ClassicRigs/` are empty on purpose.
- Recreate the stud MaterialVariants described in `vault/Style/Classic Stud Style.md` in your own place.
- Replace every `<your asset id>` you need with an id of your own upload.
