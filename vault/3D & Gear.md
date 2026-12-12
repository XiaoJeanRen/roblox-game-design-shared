---
type: moc
topic: 3d-gear
---

# 3D & Gear

Topic map: making 3D models (props, gear, weapons, NPCs) and getting them into Roblox. Creatures and minions in the classic stud look: skills `roblox-classic-rig` / `roblox-plate-creatures` and the Visual Style topic. Back to [[Home]].

## Workflows
- [[3D Model Workflow]]: brief → make model → Blender → upload → Studio (split-by-material is the default for props)
- [[Wearable Gear Workflow]]: gear models → Accessories characters wear
- [[Blender R15 Animation Workflow]]: player animations posed in Blender → Roblox, and items held in the hand (skill `roblox-held-gear`)
- [[3D Method Evaluation]]: archive: why Claude + Blender was chosen over Tripo (2026-11-17), Tripo-era NPC findings
- [[3D Generation Prompts]]: prompts and settings that worked or failed
- [[R15 Test Body]]: exact R15 body and an animated R15 rig in Blender for gear fitting
- [[Roblox Docs Research]]: what the Creator Docs say about meshes, accessories, characters; rules for the next generations

## Tests and assets
- [[Gear Fitting Log]]: sandbox gear fitting and equip playtests (2026-11-16/17), gear tier table, test lineups
- [[Tier Gear Set]]: every tiered gear piece (helmets, eyes, ears, face, knees by Claude + Blender; vests, backpacks, belts by Tripo): one row each with asset id, accessory and verdict, plus the Tripo half's fit steps
- [[Helmet Claude Ref]]: the T3 helmet by Claude + Blender MCP from 4 views; 5 parts with per-part materials, compared with the first Tripo helmet
- [[Pistol Claude Text]]: Claude + Blender MCP pistol from a text brief; 7 parts, 5k tris (vs Tripo's messy 50k single mesh)
- [[PalletStack Material Test]]: palette vs one material vs split vs baked PBR
- NPCs: the Tripo-era zombie and zombie dog findings (Avatar auto-setup, a Blender-built skinned quadruped rig) are in [[3D Method Evaluation]] "NPC findings"; rigged creatures today: Visual Style topic, [[Classic Rigged Models]]
- Table of all asset notes: [[Asset Table.base|Asset Table]]

## Scene props
- [[Industrial Props Claude]]: supply case, steel drum, caged wall lamp (Claude + Blender, split per material) for the warehouse test

## Archive
- Sandbox assets archived 2026-11-17 to the group's asset-library place (see [[Material Library]]) under `ServerStorage.Game-Design`: accessory templates (fixed versions: no anchored parts, `GearWeld`s, thigh rig on `RightThighGearAttachment`), `TierGearSource`, `ZombieStatic`, Claude model tests, prop row, `SceneProps`. File copies: `3D-Tests/Archive/GameDesign_Assets_2026-11-17*.rbxm`. Scene tests are not archived (rebuildable from `3D-Tests/Scenes/*.luau`). Method: [[Studio MCP Know-how]] (Tools topic).

## Linked topics
- [[Visual Style]]: the look these models are made for (materials, lighting)

## Related
- [[Home]]
