# Shared Roblox skills for Claude Code

Six Claude Code skills for making Roblox games with Studio MCP, Blender MCP and Figma MCP. They work together
with the Roblox-Game-Design Obsidian vault (shared separately): the skills are the route, the vault holds the
rules, style notes and builder code.

## Install

1. Copy each skill folder into your Claude Code skills folder, `~/.claude/skills/` (on Windows
   `%USERPROFILE%\.claude\skills\`), so you get for example `~/.claude/skills/roblox-ui/SKILL.md`. Copy the folders
   whole: scripts, references, examples and images are used by the skills. Do not copy `README.md` or
   `_SKILLS-REPORT.md`.
2. Put your copy of the vault anywhere you like and set the environment variable `ROBLOX_VAULT` to its root folder
   (the folder that holds `AI Guide.md`):
   - Windows (PowerShell, once): `[Environment]::SetEnvironmentVariable("ROBLOX_VAULT", "X:\path\to\vault", "User")`,
     then restart Claude Code.
   - macOS / Linux: `export ROBLOX_VAULT="$HOME/path/to/vault"` in your shell profile.
   In the skills, `<vault>` means that folder. `scripts/rig_serve.mjs` stops with an error if `ROBLOX_VAULT` is unset.
3. Optional settings, only for the skills that use them:
   - `PLATE_CREATURES_BLEND`: the file name or path of your game's one creature .blend (roblox-plate-creatures,
     `scripts/headless.py` refuses any other file when it is set).
   - `ROBLOX_PROPS_TEXTURE_DIR`: where roblox-props-blender writes baked palette PNGs (default: `Textures` next to
     the open .blend). Set it in the environment Blender is started from.
4. Each `SKILL.md` starts with a **Requirements** list: the MCP servers and tools it needs and what stops working
   without each. `rat` is the original author's own Open Cloud CLI and is not part of this share; the skills
   name another upload route where one exists.

Placeholders used in the skills: `<vault>`, `<project>` (your game's project folder), `<creature .blend>`,
`<blender.exe>`, `<thumbnails folder>`, `<your group id>`.

## The skills

| Skill | What it is for |
|---|---|
| `roblox-ui` | Build, restyle or convert Roblox UI as real StarterGui instances through Studio MCP, following the vault's UI rules and styles; also draws icons in a UI style in Figma. |
| `roblox-classic-rig` | Build blocky "classic stud" animals and characters in Studio from a short Luau parameter file, with a Motor6D skeleton and shared Idle / Walk animations per body type. |
| `roblox-plate-creatures` | Build detailed creatures as Blender meshes of many small plates, upload them, assemble them into a rig in Studio and play the shared animations. General rules plus three worked examples (`ExampleQuadruped`, `ExampleBiped`, `ExampleInsect`); your team supplies its own roster, palettes and size bands. |
| `roblox-held-gear` | Make an item a player holds (staff, sword, tool) in the plate look, plus its R15 animations posed in Blender, and play them from game code. |
| `roblox-props-blender` | Build props in Blender from reference images (semi-realistic or low-poly palette), review with you, upload and set them up in Studio. |
| `roblox-thumbnails` | Make game thumbnails and icons, either with Codex CLI image generation or by rendering the game's models in Blender and compositing in Figma. |
