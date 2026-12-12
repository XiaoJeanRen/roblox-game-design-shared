---
type: plan
area: 3d
status: archive (decision record; current steps in 3D Model Workflow)
updated: 2026-12-12
---

# 3D Method Evaluation

> **Archive note (2026-12-12): read only for why the method was chosen.**
> **Concluded 2026-11-17 → see "Conclusion" at the bottom: Claude + Blender MCP, one mesh per material, Studio materials. Tripo is no longer used.** Everything between here and the conclusion is the historical test log (Tripo settings, credits, results); keep it for reference, don't follow it as current practice. Current steps: [[3D Model Workflow]].

Goal: after real test builds, decide the main way to make 3D models and when to use the others. Write the conclusion back into [[3D Model Workflow]].

## Candidates
| method | What | Cost | Status (2026-11-16, see Conclusion) |
|--------|------|------|--------|
| `blender-mcp` | Claude models via Blender MCP code (simple to complex) | none | untested |
| `blender-generate` | Blender MCP `generate_3d` (text / image to 3D) | may use credits | untested |
| `studio-generate` | Roblox Studio built-in AI generation | unknown | untested |
| `ai-site` | External sites: Tripo (subscription ending soon), Meshy, ... | subscription / credits | untested |
| `library` | Creator Store, Poly Haven, Sketchfab, Poly Pizza | mostly free; check licenses | untested |

## Criteria
- Quality and fit with the target style
- Triangle count and textures within Roblox limits
- Total time from start to in Studio (including cleanup)
- Cost; repeatability (same approach, stable result?)
- How much owner involvement it needs

## Test plan
Target style is [[Semi-Realistic Atmosphere Style]]: real-world proportions, smooth surfaces, PBR textures, not low-poly. Make the same objects with different methods, easy to hard:
1. Easy: wooden crate, key, book
2. Medium: wooden chair, candelabra, desk lamp
3. Hard: chandelier, luggage cart, potted plant

Compare every result in the same test room under the same lighting, so lighting differences don't skew the judgement.

| # | Object | Difficulty | method / tool | Cost | Total time | Rating 1–5 | Asset note |
|---|--------|------------|---------------|------|------------|------------|------------|
| 1 |        |            |               |      |            |            |            |

## Scope split (owner, 2026-11-16)
- **Environment / scene props** (rooms, furniture, crates, fixtures): Claude + Blender MCP, split by material, surfaces from the [[Material Library]]. Owner considers this good enough unless a prop is very complex.
- **Weapons, equipment and NPCs** (FPS weapons, gear, zombie-type enemies, complex models): the real open question → AI generators, mainly **Tripo with Smart Topology**. Owner's past experience with other generators was poor; still allowed to try them.

## Deadlines
- **Tripo subscription ends 2026-11-19; 3,200 credits left (as of 2026-11-16).** Spend them on the Tripo test below before then. Tripo is not a long-term source.

## Tripo test plan (2026-11-16 → 11-19)
Goal: find out whether Tripo Smart Topology output is usable for Roblox weapons, gear and NPCs, and what the pipeline after generation costs.

Per item: owner generates on the Tripo website (image-to-3D, Smart Topology) and downloads to `<tests>\Tripo\<Item>\` (GLB or FBX with textures). Claude then:
1. Imports into Blender: triangle count, topology quality, UVs, texture maps (colour / normal / roughness / metal), scale, separate parts or one mesh.
2. Fixes scale/orientation (1 BU = 1 stud), decides texture approach (keep Tripo PBR vs split by material + library), exports FBX.
3. Uploads with Rat (owner approval per upload) and places it in the Game-Design test room under [[Warm Interior Test]] lighting, plus a neutral daylight check.
4. NPCs only: rig in Studio with the Avatar auto-setup (Roblox_Studio MCP `auto_setup_avatar`) vs Tripo's own auto-rig, and test a walk/idle animation.
5. Logs an Asset note (`Templates/Asset Record`) with credits spent, tris, time, rating.

Checks that matter for these categories:
- Weapons: seen close-up in first person → silhouette, crisp details, texture sharpness at 1024², ≤ 20k tris per MeshPart; can moving parts (magazine, slide, pump) be separated for animation?
- Gear: wearable items must fit an R15 body (accessory / attachment points).
- NPCs: clean deformation at joints after rigging, face readability, texture seams, tris budget for many enemies at once.

Items (owner, 2026-11-16): a weapon (pistol or rifle), a gear item (gas mask), a zombie NPC. Each tested two ways in Tripo: **single image** and **multi-view (front/left/right/back)**.

### Tripo settings decided (owner, 2026-11-16)
- Smart Topology, **Quad**, **max polycount (25,000 faces ≈ 50k tris)**; Claude reduces to the Roblox limit in Blender.
- **Triangle budget (owner, 2026-11-16):** Roblox's hard limit is **20,000 tris per mesh (MeshPart)**, not per model. Models split into parts may total well above 20k. This project is **not low-poly**: don't impose low totals (an 8k total for the Claude pistol was a mistake carried over from the old low-poly prop skill). Reduce only where it buys real performance (many copies on screen, mobile); Roblox's automatic LOD (RenderFidelity Automatic) already lightens distant meshes.
- **Multi-view (front/left/right/back) whenever possible**; it beat single image clearly on the gas mask ([[Tier Gear Set]], gas mask).
- Smart Topology gives 4 variants per generation at no extra cost; owner picks the best one.
- Polycount in Tripo counts faces, not triangles: 25,000 Quad → ~49–53k tris.
- **Costs:** Smart Topology generation 100 credits (gives 4 variants), texturing 30, rigging (characters) 20. Credits left: 2,830 (2026-11-16, after the two gas masks).
- Tripo output always needs: decimation to the Roblox budget, texture downscale to 1024². It ships only a base-colour map (no normal/roughness/metal), so it imports as `MeshPart.TextureID`, not SurfaceAppearance.
- **Zombie / NPCs postponed** (owner): decide when working on NPC animation, because Roblox's R15 rig needs its own handling.

### Pistol (text-to-3D) result (2026-11-16)
- 4 Smart Topology variants (Quad, 25k): 50–56k tris each, single mesh (slide/magazine/trigger not separated), 145–394 open boundary loops; T2/T4 came out tilted. Best: T3 (fewest holes), then T1. Blender: collection `Pistol_Text` in the gas-mask test .blend.
- **Owner verdict: not satisfied; details too messy.** Not textured, not uploaded.
- Follow-up (2026-11-16): Claude + Blender MCP from a text brief → [[Pistol Claude Text]]: 7 separate parts, 5,030 tris, watertight, ~9 min to Studio. Owner verdict: not satisfied either (kept uploaded for testing). The 8k-tri total in that brief was too tight; limit is 20k per MeshPart.
- Conclusion: Tripo is weak at crisp hard-surface objects with moving parts. Try weapons later with Claude + Blender MCP modelling (clean hard-surface, slide/magazine/trigger as separate parts from the start).

### New Tripo direction (owner agreed, 2026-11-16)
Use Tripo for **wearable gear** (soft / organic shapes where it did well), as rigid Roblox Accessories:
1. Make the gas mask a proper Face Accessory and test it worn in a playtest (no credits).
2. Body armour vest from Codex 4-view references → Tripo → rigid accessory on the upper torso (not Layered Clothing for now).
3. Helmet or backpack if credits remain.

Progress: 1 done (gas mask accessory, playtested); 2 done ([[Tier Gear Set]], vest T3, best Tripo result so far, worn in playtest). Credits after the vest: ~2,700. 3: [[Tier Gear Set|Backpack Tripo Multi]] done (cleanest Tripo mesh so far) and [[Tier Gear Set|Helmet Tripo Multi]] done; full gear set (mask, helmet, vest, backpack) worn together in a playtest. Credits left after helmet + backpack: ~2,440.

- Claude + Blender MCP from the same 4-view refs (2026-11-16) → [[Helmet Claude Ref]]: parametric shell + rails, pads, straps, buckles as 5 parts (34k tris, max 18.4k per part), ~9 min in Blender, accessory `ReplicatedStorage.Gear.HelmetClaude`. Matches shape and parts; lacks Tripo's baked wear detail, but clean, fully editable and takes per-part Roblox materials. **Owner verdict: satisfied** (first accepted Claude + Blender model; the text-only pistol was not). So Claude + Blender MCP from 4-view references is a viable gear method once Tripo ends (2026-11-19).

**Gear conclusion (provisional):** Tripo multi-view + Smart Topology works well for wearable gear (soft or rounded shapes, straps, fabric): ~10 min each from Tripo file to a worn accessory. Always needed: decimation, 1024² texture, facing check, measured fit. Weak for crisp mechanical objects (pistol).

### Reference images (Codex CLI, 2026-11-16)
Folder `<tests>\Tripo\RefGen\` (prompts `prompt-*.txt`, results `out\`, side-by-side sheets `sheet-*.png`).
- Command: `codex exec -m gpt-5.6-sol --ephemeral --disable memories --skip-git-repo-check -s workspace-write -C <folder> [-i <ref.png>] - < prompt.txt`. `gpt-6.1-sol` is rejected on the owner's ChatGPT account. Running 3 at once hit 429 rate limits; run 1–2 at a time.
- Rules that worked for Tripo inputs: one object, plain #D9D9D9 background, soft even light, no cast shadow, no text; characters in A-pose (arms ~35°, limbs not touching the body), orthographic-like front view.
- Multi-view: one Codex call with the chosen single image attached (`-i`) producing four files `<name>-front/left/right/back.png`; consistency was good (checked: sides not mirrored, filter on the correct side).
- **Zombie style (owner):** must be Roblox character style, not a realistic human. A realistic version (`zombie-single.png`) was rejected; of a blocky R15 version and a stylised one, the owner picked **`zombie-roblox-stylized.png`** (stylised Roblox horror look: big head, hair, glowing hollow eyes, mitten hands, hotel porter uniform, light textures).
- Gas mask: `gasmask-single.png` + 4 views.
- **Pistol: blocked.** OpenAI image generation refuses firearms (moderation "violence") twice. Don't try to word around it. Options: Tripo text-to-3D, or owner-provided reference images.

### NPCs with remaining Tripo credits (owner, 2026-11-16)
Spend the last credits (expire 2026-11-19) on NPCs, which Claude + Blender can't easily make. Generate and keep the files now; rigging and animation details can come later.
- **Humanoid zombie:** stays on Roblox's **R15 skeleton**. Plan: Tripo mesh (`zombie-roblox-stylized` 4 views, already made) → Roblox Avatar auto-setup (Roblox_Studio MCP `auto_setup_avatar`) turns a humanoid mesh into an R15 skinned character, so Roblox animations, Humanoid movement and pathfinding still work. A custom look does not need a custom skeleton.
- **Zombie dog (quadruped):** can't use R15. It needs its own bone rig (Tripo auto-rig, or Blender), imported as a skinned MeshPart with Bones in Roblox, driven by an `AnimationController` (or a Humanoid on a custom rig), with its own animations. Test whether Tripo's rig survives the import.
- References: `RefGen/out/zombiedog-single.png` and `zombiedog-front/left/right/back.png` (sheet `RefGen/sheet-zombiedog.png`), in the same art style as the stylised zombie. The back view shows the tail hanging lower than in the side views (minor).
- **Zombie dog result (2026-11-16):** the mesh is excellent: 52.7k tris, 4096² texture, matches all 4 views, front -Y, few holes. File `3D-Tests/Tripo/ZombieDog-Multi/ZombieDog Test.blend`.
- **Tripo auto-rig, "Other" type (20 credits): unusable.** 34 bones, no animation, and the structure is broken:
  - The left hind leg is missing (its 2 bones sit at the tail root).
  - The right hind leg runs diagonally into the ground.
  - There is no tail chain.
  - The front legs differ (4 vs 5 bones, different parents).
  - Two head bones are duplicates.

  Don't spend credits on Tripo rigs for quadrupeds. Claude built a 27-bone rig in Blender instead; it works in Roblox ("NPC findings kept from the Tripo tests" below). The rig is kept in collection `ZombieDog_TripoRig` for reference. For a humanoid, skip the Tripo rig too and use the Roblox Avatar auto-setup (R15).

- **Humanoid zombie result (2026-11-16):** Tripo mesh (130 credits) → 19.5k tris, 5.5 studs → `auto_setup_avatar` (Development) → full R15 NPC with face controls; Roblox walk animation plays in a playtest. Details: "NPC findings kept from the Tripo tests" below.

## Conclusion (owner, 2026-11-17)
- **Main method for almost every model: Claude + Blender MCP, split into one mesh per material, coloured and given materials in Roblox Studio** (Roblox materials / MaterialVariants from the [[Material Library]]). The target atmosphere is a **Doors-like** game: mood comes from lighting and materials, not from detailed baked textures, so clean modelled parts with Studio materials are enough.
- **Tripo testing is finished.** Don't spend the remaining credits (~260, expiring 2026-11-19). Verdict: unstable. Some results were very good (wearable gear, the zombie dog mesh, the humanoid zombie), but others were unusable: the pistol, and the duffel, sleeping bag and crate of batch 2. Every result needed decimation, a material split and cleanup. Tripo is no longer a source.
- Kept from the tests: the Tripo assets already uploaded ([[Tier Gear Set]], NPC meshes), the R15 fitting scripts ([[Wearable Gear Workflow]]), the Codex four-view reference images (also useful as modelling references for Claude), and the docs research ([[Roblox Docs Research]]).
- Claude + Blender MCP references so far: [[Helmet Claude Ref]] (accepted), the tiered Claude gear in [[3D & Gear]], and the batch-2 crate, duffel and sleeping bag (`3D-Tests/Tripo/Batch2/props/`, built from the four views in minutes).
- NPCs (resolved later): rigged creatures and minions in the classic stud look are built with the skills `roblox-classic-rig` (Parts + Motor6D) and `roblox-plate-creatures` (Blender plate meshes + Motor6D); see [[Classic Rigged Models]] (Style topic). The Tripo zombie and zombie dog remain the only skinned-mesh NPC tests.

## NPC findings kept from the Tripo tests (2026-11-16)
Copied from the deleted asset notes ZombieDog Tripo Multi and Zombie Tripo Multi (2026-12-12). Method-independent facts:
- **Humanoid NPC from a mesh:** Roblox_Studio MCP `auto_setup_avatar` with `setup_type=Development` (NPC, not marketplace), `align_front_angle=true`, mesh classified as Body: about 3 minutes, no manual fixes. Output: a standard R15 character (15 MeshParts with SurfaceAppearance, `AnimationConstraint` + `BallSocketConstraint` joints, Humanoid R15, HumanoidRootPart, `FaceControls`, WrapTargets, an `AnimateScript` with the 27 default animations). The standard walk played correctly in a playtest (`Humanoid:MoveTo`). Humanoid NPCs need no custom skeleton. The mesh had to be decimated under 20k triangles first (a 25k pass was over the limit).
- **Quadruped skinned rig built in Blender** (27 bones: Root, Hips → Spine → Chest → Neck → Head with Jaw and ears, Tail1-4, front legs UpperLeg → LowerLeg → Paw, hind legs UpperLeg → LowerLeg → Foot → Paw, `_L` / `_R` names): automatic weights missed some vertices (filled from the nearest weighted vertex); loose islands (collar, tag) are bound rigidly to one bone, or they stretch; limit to 4 influences per vertex and normalise. FBX with `add_leaf_bones=False, object_types={ARMATURE, MESH}`, uploaded with Rat as a Model.
- In Roblox it imports as a MeshPart with Bones, an `AnimationController` and an `InitialPoses` folder. It came in rotated -90° on X (standing on its tail): fixed by rotating +90° on X about the Root bone; next time fix the axis at export. Bone `Transform` posing works in edit mode and the skin deforms cleanly.

## Related
- [[3D & Gear]]
- [[3D Model Workflow]]
- [[3D Generation Prompts]]
- [[Wearable Gear Workflow]]
- [[Tier Gear Set]]
- [[Helmet Claude Ref]]
