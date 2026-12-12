---
type: sop
area: 3d
updated: 2026-11-24
---

# Wearable Gear Workflow

> How a gear model becomes something a Roblox character wears. Model side: [[3D Model Workflow]] (Claude + Blender,
> split per material). Rules only; the tests they came from (sandbox, 2026-11-16/17) are in [[Gear Fitting Log]].

## Rules
1. **Body choice is a per-game decision.** One standard R15 body (StarterCharacter / forced R15): fit each piece once
   on the exact body ([[R15 Test Body]]). Players' own avatars: every piece needs per-body scaling and odd heads
   (animal / UGC) still look off. Fit on the standard R15 body first either way.
2. **Fit by script against exact geometry, not by eye.** In Blender, build each piece around the exact R15 body and
   the inner gear it stacks on (nearest-distance / inside checks with BVH trees). Clear the body by a fixed clearance
   (~0.05–0.15 studs). Uniform scale plus a radial warp for rings (belts, scarves, straps); never non-uniform scaling
   of detailed parts. FBX part positions come into Studio exactly head- / body-local, so the attachment follows directly.
3. **Accessory template** in `ReplicatedStorage.Gear`: `Accessory` (AccessoryType set) → MeshPart `Handle` (the main,
   watertight part; Anchored false, CanCollide / CanQuery / CanTouch false, Massless true) with an Attachment named
   like the body attachment. Every other part is welded to the Handle with a **classic `Weld` named `GearWeld`**
   (`C0 = Handle.CFrame:ToObjectSpace(part.CFrame)`); never a WeldConstraint (it records the offset before
   AddAccessory moves the Handle). **No part may be Anchored**; clone templates only after unanchoring. Attribute `GearSlot`.
4. **Attachment names.** Standard ones for head / torso / waist: `HatAttachment` (helmets), `FaceFrontAttachment`
   (eyes, face), `HairAttachment` (ears; R15 has no ear attachment), `NeckAttachment`, `BodyFront/BackAttachment`,
   `WaistCenterAttachment`. **Limbs (thighs, knees...): never a rig attachment name**: `*HipRigAttachment` /
   `*KneeRigAttachment` exist on two parts and AddAccessory may pick the wrong one. Use a gear-only name
   (e.g. `RightThighGearAttachment`) that the equip code creates on the intended limb first (template attributes
   `BodyAttachment` / `BodyAttachmentFrom`).
5. **Equip** on the server: remove clashing accessories of the same type, then `Humanoid:AddAccessory(clone)`
   (joins with an `AccessoryRigidConstraint`). Roblox rescales the Handle per axis by body part `Size / OriginalSize`
   even on the standard dummy, and welded parts don't follow; nothing turns it off. Standard body: reset it:
   ```lua
   hum:AddAccessory(acc)
   local h, att = acc.Handle, acc.Handle:FindFirstChildWhichIsA("Attachment")
   h.Size = template.Handle.Size
   att.CFrame = template.Handle[att.Name].CFrame
   ```
   Own avatars: keep Roblox's scaling and scale the welded parts and their `C0` by the same per-axis ratio.
   In edit mode AddAccessory joins nothing; preview with `handle.CFrame = bodyAtt.WorldCFrame * handleAtt.CFrame:Inverse()`.
6. **Verify** in a Run-mode playtest (bound part, attach error, welded-part follow error = 0); check motion with
   posed copies (build from keyframes: compute every part's target from the joint tree, strip joints, then place) or
   Play-mode screenshots ([[Studio MCP Know-how]]). Judge clipping visually: `GetPartsInPart` uses the convex hull,
   so ring gear always "overlaps". Rigid gear clipping at the top of a stride is acceptable.
7. **Layering.** Fit outer gear (backpack) on a dummy already wearing the inner piece (vest), a few hundredths of a
   stud outside it. Check facing before export: the strap side faces the wearer (-Y in Blender = Roblox front).
   When stacked gear clashes (side-mounted face parts vs a visored helmet), make a variant and let the equip code swap it.
8. First person: head accessories are hidden automatically (`LocalTransparencyModifier` = 1); a mask overlay would be
   a separate UI / camera effect.

## R15 body facts (standard R15, head centre = origin, 1 BU = 1 stud)
- Torso is wide and shallow (UpperTorso 1.94 × 1.70 × 1.00).
- Face eyes sit 0.17–0.33 above the head centre: brims stay above ~0.36, lenses cover that band.
- The head is boxy: shells, liners, straps and lenses need near-square plans at the corners; a liner that hugs the
  head leaves no room for anything worn under the helmet.
- No neck: the torso top is ~0.58 below head centre, so chin straps run in front of the torso. With vest + backpack
  worn, only ~0.41 below head centre is free behind the neck.
- Side of the head, inside out: head → eyewear arms / goggle and respirator straps → helmet straps / suspension →
  ear cups → helmet shell. Under a high-cut helmet use a rear neckband.
- Knee pads ride on the shin and clear up to ~30° knee bend (deeper bends make the bare shin overlap the thigh anyway).
- Lenses and visors: transparent SmoothPlastic, not Glass (Glass refracts the face behind it). Dark visor:
  Transparency ~0.1, Reflectance ~0.3.
- Head accessories don't follow odd head sizes; body accessories follow body scale better.

## Changelog
- 2026-11-16: Draft from the gas-mask test; tiers, layering, head-gear rules.
- 2026-11-17: Multi-part playtest (classic Weld, size reset), batch-2 playtest (limb attachment names, unanchored templates, motion check).
- 2026-11-24: rewritten as rules only; findings, tier table and test lineups moved to [[Gear Fitting Log]]; knee pads
  now follow the gear-only limb attachment rule; "one standard body" made a per-game decision.

## Related
- [[3D & Gear]]
- [[3D Model Workflow]]
- [[Gear Fitting Log]]
- [[R15 Test Body]]
