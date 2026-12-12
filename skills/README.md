# Shared Roblox skills

Six skills for making Roblox games with Studio MCP, Blender MCP and Figma MCP. Each folder holds a `SKILL.md`
(the method, step by step) plus the scripts, references and examples it uses. They work together with the
knowledge base in `../vault`: the skills are the route, the vault holds the rules, style notes and builder code.

They were written as Claude Code skills. Other AI tools can use them too: see `../SETUP.md`, step 4 and
"Parts written for Claude Code".

## Install

1. Choose the skills folder and set the environment variable `ROBLOX_SKILLS` to it:
   - A tool with a skills feature that loads `SKILL.md` folders (Claude Code: `~/.claude/skills/`, on Windows
     `%USERPROFILE%\.claude\skills\`): copy each skill folder there, whole, so you get for example
     `~/.claude/skills/roblox-ui/SKILL.md`. Do not copy this `README.md`.
   - Any other tool: leave the folders here and set `ROBLOX_SKILLS` to this `skills` folder; the AI reads the
     matching `SKILL.md` before each kind of work (the instruction file lists when).
   Where a skill's text says `~/.claude/skills/...`, it means this folder. Scripts look in `ROBLOX_SKILLS` first
   and fall back to `~/.claude/skills`.
2. Set the environment variable `ROBLOX_VAULT` to the vault's root folder (the folder that holds `AI Guide.md`):
   - Windows (PowerShell, once): `[Environment]::SetEnvironmentVariable("ROBLOX_VAULT", "X:\path\to\vault", "User")`,
     then restart your AI tool and Blender.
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
