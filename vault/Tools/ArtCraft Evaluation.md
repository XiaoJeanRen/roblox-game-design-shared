---
type: research
status: web research only, 2026-11-26. Nothing installed, nothing tested hands-on; every feature below is the vendor's own claim
updated: 2026-11-26
---

# ArtCraft Evaluation

The owner asked whether ArtCraft (getartcraft.com) could be used for UI and icon work beside or instead of Figma
(installed, with the `figma-console` MCP). This note is the desk research. **Verdict so far: worth a free trial
beside Figma, not a replacement.** Update it after a real trial.

## What it is
Two separate things from one team (GitHub org `storytold`):
- **Crafting Apps**: 17 native desktop apps that copy Adobe / Figma / Office tools, installed through the ArtCraft
  Launcher. Free, open source (MIT or Apache-2.0); the FigCraft page says no account and no telemetry.
- **ArtCraft Studio**: an AI image / video generator (desktop and web). Free to install, generation costs credits
  (from $8 a month) or your own third-party accounts. No local models.

## Apps that matter for game UI
| App | What it is | Stage (their label) | Use for us |
|---|---|---|---|
| FigCraft | Figma-like interface design: frames, auto layout, components, variables, vector networks, booleans, gradients | early alpha | UI panels, icon sheets; opens `.fig` (best effort), exports PNG / SVG |
| VectorCraft | Illustrator-like vector drawing: pen, pathfinder booleans, outline stroke, offset path, image trace | in development | flat outlined icons (offset path = thick outline) |
| PhotoCraft | Photoshop-like raster editor, layers, masks, PSD | early alpha | touch-ups; no generative fill or upscaling mentioned |
| TextureCraft / MaterialCraft | PBR texture painting on meshes / node materials | in development | not for UI; possible later for 3D |
| ArtCraft Studio | cloud image / video / image-to-3D generation | released, paid credits | overlaps with tools the owner already has (Codex image generation, Blender MCP generation) |

Nothing in the suite is labelled stable.

## Can an AI agent drive it
- Each Craft app is documented as shipping a `<app>-cli` with a stdio MCP server. Documented setup for Claude Code:
  `claude mcp add figcraft -- figcraft-cli mcp` (same pattern: `vectorcraft-cli mcp`).
- Live control of the open window: start the app with `figcraft --control 7979`, attach with
  `figcraft-cli mcp --attach 7979` (loopback only).
- File access is limited by `--automation-read-root <dir>` / `--automation-write-root <dir>`; without a write root
  the agent cannot save.
- On Windows the CLI is said to sit beside the app under `AppData\Local\Programs\ArtCraft\<App>\`.
- ArtCraft Studio has **no** documented MCP server.

## Risks found
- Very young: the FigCraft repo is weeks old with releases every few days; its own README says it is not yet
  checked against real design documents.
- Reported Windows problems: FigCraft start failure 0x80070057 (workaround `WGPU_BACKEND=gl`), blurry text when not
  maximized, canvas blanking on tab switch. An open issue reports MCP initialization failing on Windows 11 for
  several apps (seen under another agent's sandbox; Claude Code untested).
- FigCraft "live sessions" upload files unencrypted to a public server by default: do not use that feature.
- No terms of service or privacy policy were found, so output and commercial-use terms for Studio are unknown.
- **Name clash**: `DivikWu/figcraft` is an unrelated Figma plugin + MCP bridge. Do not install it by mistake.

## Not verified
- Whether PNG export keeps transparency; whether the CLI really ships in the Windows installer; `.fig` import
  quality; whether its MCP works with Claude Code on Windows.

## How to trial it (when the owner decides to)
1. The owner installs the launcher and one app themselves (AI does not download or run installers).
2. Add the MCP with the documented command, with a write root limited to one scratch folder.
3. Same test in both tools: draw the same three icons from [[Dark Candy UI Style]] "Icon rules" in Figma (through
   `figma-console`) and in VectorCraft or FigCraft; compare time, result, and transparent PNG export.

## Sources
- https://getartcraft.com/apps , https://getartcraft.com/apps/figcraft , https://getartcraft.com/pricing
- https://craft.wiki/apps/figcraft/ai-agents/ , https://craft.wiki/apps/vectorcraft/overview/
- https://github.com/storytold/figcraft , https://github.com/storytold/artcraft/issues/2580

## Related
- [[Tools]]
- [[Dark Candy UI Style]] (UI topic): the style whose icons this tool would draw
