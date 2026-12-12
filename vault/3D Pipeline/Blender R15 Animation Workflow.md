---
type: sop
area: 3d
updated: 2026-12-03
---

# Blender R15 Animation Workflow

> How a player-character animation posed in Blender becomes a Roblox animation, and how a held item (staff,
> weapon, tool) gets into the hand. Rules only. **Status: used once** (one project,
> 2026-12-03: a staff with a hold and a cast animation, owner-approved; details in that game's design doc).
> Rules marked *seen once* come from that single run. Step-by-step route, scripts and the example: skill
> `roblox-held-gear`.

## Route
1. Pose on an R15 rig in Blender, as a script (key poses in a table), in the owner's animation file.
2. Bake every sampled frame to one Motor6D Transform per R15 part (JSON).
3. In Studio, build a `KeyframeSequence` from the JSON by Luau.
4. Preview it in a playtest (`KeyframeSequenceProvider:RegisterKeyframeSequence`, Studio only), then export one
   `.rbxm` per sequence and upload as `Animation` with Rat ([[Open Cloud Tools]], Tools topic).

No FBX animation import and no plugin: the bake is plain matrix maths, so the same route works for any rig
that meets the rules below.

## Rules: the bake
1. **Bake the bones that follow the R15 parts, not the controls.** A control rig has one bone per part, named
   like the part; read those after `frame_set`. IK, constraints and drivers are then already resolved.
2. **The rig's rest pose must equal the R15 rest pose** (arms hanging, nothing turned). Then a joint's Transform
   is how the child turned relative to its parent since rest: `inverse(parent move) x child move`, where a
   bone's move is `pose matrix x inverse(rest matrix)`. No C0 / C1 is needed, because R15 joints have no
   rotation in them.
3. **Axes**: a Blender character facing +Y with Z up maps to Roblox as (x, y, z) = (x, z, -y); rotations are
   converted with the same matrix on both sides (`A R A^T`). Check the rig's facing before trusting it.
4. **Only the root joint (LowerTorso) carries a position**; every other joint only turns. Position values on
   other joints are rounding noise: drop them.
5. **Sample every frame of a fast action** (24 per second) with linear easing between keys; a slow loop can be
   sampled every second frame. Baked keys make the Blender curve shape survive.

## Rules: the KeyframeSequence
6. A `Pose` sits inside the Pose of its parent part, all the way up to `HumanoidRootPart`. A part the animation
   does not move still needs its Pose in the chain, with `Weight = 0`.
7. **Choose which parts an animation owns.** A hold animation moves the holding arm only, so the avatar's own
   idle and walk keep the rest of the body. A whole-body action (a lunge) gets a second version without the
   root and the legs for use while walking; played over a walk, the whole-body one slides the feet.
8. An Animation upload is an `.rbxm` with exactly one KeyframeSequence, and the asset's creator must be the
   game's owner (a group game only plays the group's animations).
9. **Set the priority in code, above the avatar's animations**: hold = `Action`, actions = `Action2`. Avatar
   animation packs play at up to `Idle` / `Movement`, so a hold at `Idle` can lose (*seen once*: the owner's
   avatar ran an `Idle`-priority idle).

## Rules: the motion (owner's corrections)
10. **Move the whole body, further than feels right.** Arms alone read as nothing at game camera distance: add
    a wind-up the other way, a waist and chest turn, the head following, the weight shifting, the free hand.
11. Legs on IK while the body shifts, so the feet stay planted.
12. Fast into the hit, slow out of it; never evenly spaced keys.
13. **Make an action as long as the game's interval, and let the game set the speed** (`length / interval`).
    Tuning the interval later needs no new animation. Record the frame where the hit lands: the game shows the
    hit then, not when the action starts.
14. Review order: the model first, then the animation, each shown as stills and approved before any upload
    (uploads cannot be deleted).

## Rules: a held item
15. The item is one mesh group with **one bone whose pivot is the grip**; the game template carries an
    Attachment `Grip` there.
16. **Join it with a Motor6D from the hand's `RightGripAttachment` to the item's `Grip`** (the standard tool
    grip: arm hanging = item points forward, face down). Preview it in Blender in the same orientation. Never a
    hand-measured offset: avatars differ, the attachment does not.
17. Each client puts the item in every character's hand and plays animations only on its own character: Roblox
    replicates a character's animations by itself. The server stays out of it.
18. Next to a blocky character an item is modelled thicker than the real thing, with a clear grip section.

## Checking
- Check a pose **in numbers** in the playtest (the item's head, the hand and the torso in the root's space;
  forward is -Z): the owner's avatar may be an odd shape that no screenshot explains.
- A contact sheet samples about 0.9 s apart, so on a 1-second loop every tile shows the same phase. It cannot
  show motion; the owner judges motion in Studio.

## R6 rigs (used once, 2026-12-06: one project, a ready loop and two throws)
The route is the same (pose as a script, bake, build a KeyframeSequence by Luau, upload); these differ:
- **An R6 joint carries a rotation, the same one in C0 and C1**, so rule 2's shortcut fails. Bake the part's move
  about its joint as seen from the parent part (`move`), then `Transform = RJ:Inverse() * move * RJ`, with RJ the
  joint's rotation: RootJoint and Neck `(-1,0,0, 0,0,1, 0,1,0)`, right shoulder and hip `(0,0,1, 0,1,0, -1,0,0)`,
  left shoulder and hip `(0,0,-1, 0,1,0, 1,0,0)`. Verified in numbers on a Motor6D rig in Studio.
- **No armature is needed**: six boxes, each an object whose origin is its joint (Torso centre; Neck (0,1,0);
  shoulders (±1,0.5,0); hips (±1,-1,0), in Torso space), parented to the Torso. An object's rotation is then
  exactly the `move` the bake needs, and the rest pose is the R6 rest pose by construction.
- Pose chain: `HumanoidRootPart` (weight 0) → `Torso` → `Head`, `Left Arm`, `Right Arm`, `Left Leg`, `Right Leg`
  (names with spaces). Only the Torso carries a position.
- **No knees, so no IK**: after each key, set the Torso's height so the lowest leg corner is on the floor. Spreading
  the legs then lowers the hips by itself and no foot sinks; feet still slide a little (*seen once*).
- **A track can be checked in Edit mode without a playtest**: `Animator:LoadAnimation`, wait until `Length > 0`,
  `Play(0, 1, 0)`, set `TimePosition`, `Animator:StepAnimations(dt)`, then read part CFrames. Works with a
  `KeyframeSequenceProvider:RegisterKeyframeSequence` id before the upload and with the asset id after it. A track
  left playing from an earlier call blends in: use a fresh Animator per check (*seen once*).

## Not known yet
- Rigs that face -Y, or whose rest pose is a T-pose (rule 2 fails there: the rest difference would have to be
  baked in).
- Phones, how the animations look to a second player; an R6 animation on a real avatar turned into an R6 rig.
- Animating the item itself (a spinning blade, a flapping book): it would need its own joint and Pose.

## Changelog
- 2026-12-03: first version, from a staff made for one project.
- 2026-12-06: R6 section (joint rotation in the bake, object rig, Edit-mode track check), from one project's throw animations.

## Related
- [[3D & Gear]] (topic map)
- [[R15 Test Body]]: the exact R15 body and an animated R15 rig in Blender
- [[Wearable Gear Workflow]]: worn gear (Accessories); held items follow this note instead
- [[3D Model Workflow]]: modelling and upload
- Style topic: [[Classic Rigged Models]] ("Plate meshes from Blender": the look and builder the item uses)
