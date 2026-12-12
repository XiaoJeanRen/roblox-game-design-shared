---
type: map
---

# Tools

Map of the owner's own tools and the external services AI drives (Open Cloud, Studio MCP).

## Not included in this shared vault
These belong to the original vault owner and are not shared. The notes still describe them; what depends on them
does not work until you have your own.
- **Rat** (Open Cloud CLI, private repo): the `rat` commands in [[Open Cloud Tools]] and elsewhere do not run, and
  Food cannot upload through it. The Studio MCP route in [[Open Cloud Tools]] does not need Rat.
- **Food** (icon renderer, private repo): the `food` commands in [[Food]] do not run.
- **Push flow** (`<projects>\Template\tools`: `push-server.mjs`, `check.mjs`): the push step and the
  banned-pattern check in Code Quality Rules and Code Sync Workflow (Systems topic) are not available.
- **ReusableRobloxSystems** (module library repo): Reusable Modules (Systems topic) points to a repo you do not have.
- **DevForum digest task** (script and scheduled task): Roblox Updates stops updating.
- **Sandbox places** ("Game-Design" and "UI and Classic Design"): the scenes, test boards, samples and models the
  notes name in them are not available. For example, the stud MaterialVariants in Classic Stud Style come from
  "UI and Classic Design" and must be recreated; the classic animal models in Classic Rigged Models live there too.
- **Group asset-library place**: the 621 MaterialVariants of Material Library and the archived sandbox assets are
  not available; the library must be rebuilt from the sources that note lists.
- **3D test folder** (`<tests>`, `3D-Tests/...`): the Blender files, build scripts and scene scripts the 3D,
  Assets and Atmosphere notes name are not included.
- **The owner's uploaded assets**: asset ids are per creator, so their ids were replaced with `<your asset id>`
  or removed; upload your own copies.
- **Claude skills** (`roblox-ui`, `roblox-plate-creatures`, `roblox-classic-rig`, `roblox-props-blender`,
  `roblox-held-gear`, `roblox-thumbnails`): installed separately, not part of the vault.

## Notes
- [[Open Cloud Tools]]: Rat CLI vs Studio MCP `open_cloud_invoke`, and which to use
- [[Food]]: model → icon PNG renderer (Blender), plugin + `food` CLI
- [[Studio MCP Know-how]]: driving Studio from AI: screenshots, playtests, inserts, scene scripts, moving assets between places
- [[Thumbnail Pipeline - Blender and Figma]]: thumbnails and icons without image generation: pose and render the
  game's models in Blender, composite and letter in Figma (used once, 2026-12-10)
- [[ArtCraft Evaluation]]: desk research on the ArtCraft suite (FigCraft, VectorCraft, Studio) for UI / icon work;
  free, has its own MCP per app, early alpha; **not installed or tested** (2026-11-26)

## Related
- [[Home]]
