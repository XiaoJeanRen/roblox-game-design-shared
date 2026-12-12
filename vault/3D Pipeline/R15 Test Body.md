---
type: reference
area: 3d
updated: 2026-11-16
---

# R15 Test Body

R15 bodies in Blender for fitting and testing gear before it goes to Studio. Part of [[3D & Gear]]; the game uses one standard R15 body (see [[Wearable Gear Workflow]]).

## 1. Exact static body: `<tests>\R15Base\R15_Base.blend`
- Roblox's own blocky R15 meshes, downloaded with `rat asset download` (mesh ids from Game-Design `Workspace.VestTest.VestDummy`). Each mesh is scaled to its MeshPart Size and placed relative to HumanoidRootPart.
- **Same sizes as the Studio dummy** (UpperTorso 1.943 × 1.698 × 1.004, Head 1.159 × 1.182 × 1.161). Use it for precise fitting and clearance checks.
- The Head mesh is a newer compressed format (v7), so the head is a rounded box at the exact size.
- Convention: 1 BU = 1 stud, front -Y, Z up, **HumanoidRootPart at the origin**. Empties `HeadCenter` (0, 0, 1.674), `TorsoCenter`, `HRP`. Parts are `hide_select` (reference only).
- Rebuild script: `R15Base/build_r15_base.py` (also parses `.mesh` v2/v3; Roblox (x, y, z) → Blender (-x, z, y)).

## 2. Animated rig: `<tests>\R15Base\MrXen0\MrXen0_R15RIG_v1.2.blend`
- Community R15 animation rig (MrXen0 R15 Rig v1.2, from the owner): armature `Roblox_R15` with 141 bones (IK/FK controls), the 15 body parts bone-parented, feet on the ground (head bone at z = 4).
- 14 sample actions (Pickaxe_Hold/SwingL/SwingR, Fly_*, Geppo_*, Cashier_Checkout, Polisher_Polish, SwordRide_Idle). Use them, or pose the IK controls, to check gear clipping in motion (arms up, crouch, swing).
- Body parts are the **older R15 sizes** (UpperTorso 2 × 1.6 × 1, Head 1.2), about 3% off the current dummy: fine for motion checks; fit precisely on body 1.
- Contains a UI script (`MrXen0_R15RIGUI_v1.0.py`) plus `auto_action_range.py`. Opened headless with `--disable-autoexec`; the scripts only matter for its control panel in the GUI.

## Related
- [[3D & Gear]]
- [[Wearable Gear Workflow]]
- [[3D Model Workflow]]
