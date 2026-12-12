---
type: research
area: 3d
updated: 2026-11-17
---

# Roblox Docs Research: modeling, accessories, characters

What the Roblox Creator Docs (create.roblox.com/docs, read 2026-11-17, ~40 pages) say about meshes, gear and characters, checked against our pipeline ([[3D Model Workflow]], [[Wearable Gear Workflow]], [[Tier Gear Set]]). "Not stated" = the docs are silent; test it. Many limits below are **Marketplace** rules; in-experience use is looser and mostly not stated.

## 1. Meshes and textures
| Topic | Docs | Our pipeline |
|---|---|---|
| Triangles | **20,000 per mesh** (`/art/modeling/specifications`) | 19.4k per MeshPart: OK ([[3D Method Evaluation]]) |
| Geometry | watertight, no exposed back faces, no zero-thickness sheets, quads preferred | AI-generated shells can be single-sided (see-through from behind; needs a flipped inside copy). Fringes, tape, thin straps are zero-thickness risks |
| Materials per mesh | **one material per mesh**; splitting into several MeshParts is the only route (not discussed) | our split-by-material is the right approach |
| Texture size | conflicting: "up to 4096" vs "1024 pixel spaces" for maps; ~256 for a 5-stud object, 1024 for ~20 studs | 1024: OK, could be lower for small gear |
| Blender FBX export | Path Mode Copy, Embed Textures, Forward Z / Up Y, **either** Apply Scalings = FBX Unit Scale **or** scale 0.01 (never both), Add Leaf Bones off, Bake Animation off | matches (`global_scale=0.01`, default apply-scale) |
| Importer defaults | one-sided, Set Pivot to Scene Origin, no merge, no de-duplication | we upload with Rat (Open Cloud), not the Importer |
| SurfaceAppearance | Color/Normal (OpenGL)/Roughness/Metalness/Emissive maps; replaces TextureID; overrides a MaterialVariant's maps; AlphaMode Overlay (default)/Transparency/TintMask | baked Tripo textures come in as SurfaceAppearance; we delete them for split parts |
| MaterialVariant | tileable (StudsPerTile), must live in MaterialService, **renaming it breaks parts using it** | `Fabric MV`: don't rename |
| Draw calls | same MeshId + same SurfaceAppearance/texture batch together; plain materials batch only without SA/TextureID | split parts with Roblox materials and no SA batch across players wearing the same gear |
| LOD / collision | RenderFidelity Automatic = full detail < 250 studs; CollisionFidelity Box is cheapest | set gear parts to **CollisionFidelity Box** (CanCollide is off anyway) |
| Vertex quantisation | not stated | our seam-crack finding stays a local rule |

## 2. Accessories
- **Rigid spec (Marketplace):** a single mesh, no extra Parts or Scripts, attachment overlapping the body. Our multi-part accessories (Handle + welded parts) are outside that spec. That's fine in-experience, but **not yet verified with `Humanoid:AddAccessory` in a playtest for the multi-part tier gear**. Do that before writing equip code.
- `Humanoid:AddAccessory`: the docs don't state the weld type, the attachment matching or how multiple parts are handled (our test: AccessoryRigidConstraint).
- **Scaling:** body parts and accessories carry an `AvatarPartScaleType` StringValue (Classic / ProportionsNormal / ProportionsSlender). Accessories are rescaled when it differs from the body part's. `Humanoid.AutomaticScalingEnabled` exists but is undocumented. Idea: tag our gear `Classic` to match the blocky R15 body and test whether the odd-head shrink ([[Wearable Gear Workflow]] §3) changes.
- Attachments: body side in Blender uses `_Att` names (Hat_Att, FaceFront_Att, BodyFront_Att, BodyBack_Att, WaistCenter_Att…), which become `…Attachment` in Studio. **Shoulder attachments move with the arm, Collar attachments don't.** Use Collar for pauldrons or shoulder pads.
- Accessory Fitting Tool: previews a MeshPart or Model on several bodies and animations, then generates the Accessory (attachments, AccessoryType, AvatarPartScaleType). The result can be used in-game. Useful for motion previews; our scripted fit stays the source of truth.
- **Layered accessories:** single mesh, ≤ 4k tris (Marketplace), `<Name>_InnerCage` / `_OuterCage` (don't touch cage verts or UVs), skinned to R15 bones (≤ 4 influences, never the Root). Equipped through `HumanoidDescription:SetAccessories` + `ApplyDescription`. Stacking comes from `WrapLayer.Order` (range not stated). Auto skinning transfer needs `StarterPlayer.LoadCharacterLayeredClothing`. Keep it Disabled for hats, glasses and hair. **Verdict:** not for our rigid multi-material gear. It only makes sense for real clothing (jackets, trousers) on the standard body.
- **Classic 2D clothing** (Shirt/Pants templates: 128×128 front/back, 64×128 sides, 128×64 top/bottom, 64×64 ends) works on blocky bodies. It's a cheap way to give the standard R15 body and NPC zombies different outfits without meshes.

## 3. Characters and NPCs
- **One standard body:** `Players.CharacterAutoLoads = false`, then `player:LoadCharacterWithHumanoidDescription(desc)`. Copy Head (and Face) from the player's own description to keep their head, and set Torso, arms and legs to the standard parts ([[R15 Test Body]]). Alternative: File → Avatar Settings ("Custom Parts", "Consistent Gameplay"). It changes hidden defaults, so playtest. Don't change assets and the HumanoidDescription at the same time (undefined behaviour).
- R15 body budget (Marketplace): 10,742 tris in total (head 4k, torso 1,750, each limb 1,248). Front faces **-Z** (Avatar Setup) vs **+Z** (body specs): the docs contradict each other, so check per tool.
- **Avatar Setup (auto setup) for NPC meshes:** wants one contiguous watertight mesh with a distinct neck, an **A or T pose** (I-pose gives worse results), front -Z, texture included, no hair or accessory pieces fused on, and ~10.7k tris. It generates the R15 rig, skinning, cages, attachments and FACS. Reference rules for an NPC mesh: A-pose, visible neck, normal limb proportions, no loose hair or straps, decimate to ~10k before setup. Our zombie at 19.5k worked anyway ([[3D Method Evaluation]] "NPC findings").
- Non-humanoids ([[3D Method Evaluation]] "NPC findings"): AnimationController + Animator, ≤ 4 influences per vertex, no Root weights, Add Leaf Bones off. Static NPCs shouldn't carry a Humanoid (cost). SLIM + instance streaming for crowds.
- Animation: priorities Core 1000 < Idle 0 < Movement 1 < Action 2–5 (Action highest). Publish animations to the **group** (Creator field) for a group-owned game. Loops need the first keyframe duplicated at the end.

## 4. What changes for the next generations
1. **Gear references in R15 proportions:** the R15 torso and hips are ~2× as wide as deep, while generated and real-world gear has real (oval) proportions. Ask for boxy, wide-and-shallow vests and rectangular belt loops in the four-view images. This avoids non-uniform stretching and strap rebuilds ([[Tier Gear Set]]).
2. **No zero-thickness bits:** avoid frayed fringes, loose tape and dangling straps in prompts. They become single-sided slivers and noise in the split.
3. **Flat, distinct colours per material** in references, so a model splits by material, not by baked shading.
4. **NPC bodies:** A-pose, neck, ~10k tris; consider classic Shirt/Pants textures for variety instead of extra meshes.
5. **Batch 2 result (2026-11-17, [[Tier Gear Set]]):** the wearables came out clean with these rules. Simple boxy or rolled props are better built from primitives in Blender. Flat painted stripes (medkit band, scarf border) don't survive decimation plus a colour split; rebuild them from geometry or keep the texture.
6. **Before equip code:** done 2026-11-17, see [[Gear Fitting Log]] §3b. Use classic Welds, not WeldConstraints. Roblox rescales the Handle by body part Size / OriginalSize, and neither the `AvatarPartScaleType` tag nor `AutomaticScalingEnabled = false` stops it, so reset the size after equip. CollisionFidelity can't be scripted.

## Sources (create.roblox.com/docs/…)
`art/modeling/specifications`, `art/modeling/surface-appearance`, `art/modeling/texture-specifications`, `art/modeling/export-requirements`, `art/blender`, `parts/meshes`, `parts/materials`, `studio/importer`, `performance-optimization/improve`, `avatar/accessory-fitting-tool`, `avatar/rigid-accessories(/specifications)`, `avatar/layered-accessories(/specifications)`, `avatar/automatic-skinning-transfer`, `avatar/classic-clothing`, `avatar/character-bodies/specifications`, `avatar/character-bodies/export`, `avatar-setup/auto-setup-requirements`, `studio/avatar-settings`, `characters`, `characters/appearance`, `art/modeling/rigging`, `animation/using`, `animation/editor`, reference pages for MeshPart, SurfaceAppearance, MaterialVariant, WrapLayer, WrapTarget, HumanoidDescription, Humanoid, Accessory, Bone, enums RenderFidelity, AccessoryType, AnimationPriority. Not yet read: caging best practices, the validation tool, StarterCharacter, AnimationConstraint.

## Changelog
- 2026-12-12: Tripo-specific wording trimmed (Tripo is no longer used); the docs facts are unchanged.

## Related
- [[3D & Gear]]
- [[3D Model Workflow]]
- [[Wearable Gear Workflow]]
- [[Tier Gear Set]]
- [[R15 Test Body]]
