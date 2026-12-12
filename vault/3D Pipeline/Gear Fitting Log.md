---
type: test-log
area: 3d
recorded: 2026-11-16/17
---

# Gear Fitting Log

> Record of the gear fitting and equip tests in the Game-Design sandbox (gas mask 2026-11-16 → tier gear and playtests 2026-11-17), in the order they were made. Moved out of [[Wearable Gear Workflow]] on 2026-11-24; the rules drawn from it live there. Some early lines were later corrected (by-eye fitting, non-uniform scaling, GetPartsInPart overlap check): the workflow wins.

## 1. Make it a rigid Accessory
- `Accessory` (set `AccessoryType`, e.g. Face for a mask) → one MeshPart named **`Handle`** (Anchored false, CanCollide/CanQuery/CanTouch false, Massless true).
- Inside the Handle, an `Attachment` with the **same name as the body attachment** it should snap to: `FaceFrontAttachment` (masks), `HatAttachment` (helmets), `BodyFrontAttachment` / `BodyBackAttachment` (vests, backpacks), `WaistCenterAttachment` (belts).
- Easiest way to get the attachment right: fit the mesh by hand on an R15 dummy in edit mode, then set `handleAttachment.CFrame = handle.CFrame:ToObjectSpace(bodyAttachment.WorldCFrame)`.
- Store templates in `ReplicatedStorage.Gear` (test copy: Game-Design `ReplicatedStorage.Gear.GasMask`).

## 2. Equip at runtime
- `Humanoid:AddAccessory(clone)` on the server. In current Roblox it joins with an **`AccessoryRigidConstraint`** (not an `AccessoryWeld`) and adds an `OriginalSize` value.
- In edit mode `AddAccessory` doesn't join anything; to preview on dummies, place the Handle by hand: `handle.CFrame = bodyAtt.WorldCFrame * handleAtt.CFrame:Inverse()`.
- Remove clashing accessories of the same type first (e.g. other Face accessories).

## 3. Scaling (main finding)
- The Humanoid **rescales accessories automatically** depending on the avatar's body proportions / scale type. On the owner's avatar (a hamster with a 2.6-stud-wide head) the mask was shrunk to 0.625× by Roblox.
- Attachments keep it centred on any head size, but the size does not follow head size. Measured on dummies: default head 1.16 wide → mask ratio 1.04 (good); HeadScale 1.3 → 0.80 (too small); Rthro / small → 1.12–1.15 (a bit big).
- Fix used in the test: after `AddAccessory`, set `Handle.Size = templateSize * k` and scale the Handle attachment position by the same `k`, with `k` from the head size. Very unusual heads (animal/UGC heads) still don't fit perfectly.
- **Design decision to make per game:** if the game uses one standard character (StarterCharacter / forced R15 body), gear is fitted once and always looks right. With players' own avatars, every gear piece needs per-head scaling and some avatars will still look off.

## 3b. Multi-part accessories and auto-scaling: playtest findings (2026-11-17)
Tested in a Game-Design playtest with `Humanoid:AddAccessory` on a clean R15 NPC and on the owner's avatar (VestT2, BackpackT2/T4, BeltT1/T2, VestT4 from [[Tier Gear Set|Tier Gear Tripo]]):
- The Handle joins with an `AccessoryRigidConstraint`, and the attachment matches exactly.
- **WeldConstraint is wrong for extra parts.** It records the offset when it becomes active, and AddAccessory moves the Handle first, so the other parts stayed where the template was (3.9 studs away; 85 on the player). **Use a classic `Weld`** (`C0 = Handle.CFrame:ToObjectSpace(part.CFrame)`). All templates in `ReplicatedStorage.Gear` and the preview dummies now use a `GearWeld`. That includes the earlier Claude multi-part gear, which had the same hidden bug.
- **Roblox rescales the Handle per axis by `bodyPart.Size / bodyPart.OriginalSize`, even on the standard dummy.** UpperTorso 1.943 × 1.698 × 1.004 vs OriginalSize 2 × 1.6 × 1 makes a vest 0.97 wide and **1.06 tall**, and welded extra parts don't follow. Neither an `AvatarPartScaleType = Classic` tag nor `Humanoid.AutomaticScalingEnabled = false` stopped it. The preview dummies are rescaled the same way once a playtest starts (edit mode is unaffected).
- **Fix in the equip code (verified, error 0):** right after `AddAccessory`, reset the Handle to the template's size and the Handle attachment to the template's CFrame:
  ```lua
  hum:AddAccessory(acc)
  local h, att = acc.Handle, acc.Handle:FindFirstChildWhichIsA("Attachment")
  h.Size = template.Handle.Size
  att.CFrame = template.Handle[att.Name].CFrame
  ```
  This is valid because every player uses the same standard R15 body that the gear was fitted on. With players' own bodies, keep Roblox's scaling and scale the welded parts and their `C0` by the same per-axis ratio instead.
- `CollisionFidelity` can't be set from a script (the assignment is silently ignored). Set Box in the Properties panel, or before upload, if collision memory matters.

### Batch-2 playtest (2026-11-17): FaceT1, NeckT2, LegT3, BeltT4
- Run-mode playtest, clean standard R15 dummy, `AddAccessory` + the size reset above. Mask, scarf and belt bind to the right part with attach error 0.
- **Rig attachment names exist on two parts.** `RightHipRigAttachment` is on both the LowerTorso and the RightUpperLeg, and `AddAccessory` bound the thigh rig to the **LowerTorso**. In the standing pose the error is 0, but the rig wouldn't follow the swinging leg. Same trap as the knee pads, which went to the lower leg. **Fix:** a gear-only attachment name. `LegT3`'s Handle now uses `RightThighGearAttachment`, and the equip code must first create that attachment on `RightUpperLeg` with the CFrame of `RightUpperLeg.RightHipRigAttachment`; the template carries it as attributes `BodyAttachment` / `BodyAttachmentFrom`. Verified: bound to RightUpperLeg, error 0. Use this for any gear on a limb.
- **Templates must not contain Anchored parts.** The batch-2 templates were cloned while their parts were still anchored from building, so the welded extras (mask patches, thigh straps, belt buckle) stayed 33 studs away at the template's spot. All templates in `ReplicatedStorage.Gear` are now unanchored; only those four were affected. Build scripts: clone the template only after unanchoring.
- **Motion:** default R15 walk (507777826), run (507767714) and wave (507770239), applied as keyframe poses to anchored display copies in `Workspace.GearMotionTest`: rest, walk, run, wave. The mask and scarf stay on the head and neck in every pose. The thigh rig keeps a constant offset to the thigh (0.805 in every pose). Raised thighs pass in front of or through the belt's front pouches at walk and run, which is normal for rigid gear and only shows at the top of a stride.
- `GetPartsInPart` is useless for ring gear: it uses the MeshPart's collision shape (convex hull by default), so a belt or strap loop counts as a solid block that "overlaps" hands and legs even at rest. Judge clipping visually (posed copies) instead.
- ~~Studio screenshots don't work during a playtest~~ **Wrong (corrected 2026-11-17):** they failed only because the test ran in **Run** mode (no player client to render) and the window wasn't guaranteed to be in front. In **Play** mode with the Game-Design window in the foreground, robloxstudio `capture_screenshot` works; set the view with `eval_client_runtime` (Camera `Scriptable` + CFrame) and move the character with `eval_server_runtime`. Posed copies remain useful for side-by-side comparisons of several poses. To see poses as static copies, build anchored copies posed from the keyframes (`KeyframeSequenceProvider`), compute every part's target from the joint tree first, strip the copy's joints, then place everything; moving parts one by one while joints exist drags the linked parts.

## 4. Checks in a playtest
- Third person: position, size, follows the head while walking/jumping (verified: offset stays constant).
- **First person:** head accessories are hidden automatically (`LocalTransparencyModifier` = 1), so a mask doesn't block the view. A first-person mask overlay (glass edge, breathing) would be a separate UI/camera effect.

## Fitting body gear (from the vest, [[Tier Gear Set|Vest Tripo Multi]])
- R15 torsos are wide and shallow (default UpperTorso 1.94 × 1.70 × 1.00); real-proportion gear needs non-uniform scaling.
- Fit by measurement, not by eye: raycast (Include filter = the gear part only) from the torso centre outward in ±X, front, back at several heights; scale/move until every inner wall is ~0.05–0.15 studs outside the torso surface.
- Roblox's automatic accessory scaling handled the round hamster body well for the vest (body accessories follow body scale better than head accessories follow odd heads).

## Layering gear (from [[Tier Gear Set|Backpack Tripo Multi]])
- Check the gear's facing before export: a backpack's strap side must face the wearer (-Y in Blender = Roblox front). Tripo may deliver it the other way round.
- To stack gear (backpack over vest), fit on a dummy already wearing the inner piece: raycast from outside onto body + inner gear for the outer surface, then place the outer gear a few hundredths of a stud behind it.
- Checked with `GetPartsInPart` (OverlapParams Include = the other gear): no overlap between vest and backpack in the playtest.

## Gear tiers (owner, 2026-11-16)
Progression in the spirit of extraction shooters: each slot has tiers and every tier must read as higher at a glance. Rules:
- **Material:** cloth/canvas → nylon → heavy nylon + hard plates → metal/composite.
- **Colour:** mixed civilian colours → khaki/olive → uniform tactical black/dark green.
- **Bulk:** higher tiers are bigger, with more pouches and straps.

| Slot | T1 scavenged | T2 civilian | T3 tactical | T4 elite | Made with |
|---|---|---|---|---|---|
| Backpack | canvas sling bag ([[Tier Gear Set]]) | 25 L hiking daypack ([[Tier Gear Set]]) | 30 L survival pack ([[Tier Gear Set]]) | 60 L framed rucksack ([[Tier Gear Set]]) | Tripo |
| Vest | improvised plates on a work vest ([[Tier Gear Set]]) | soft police-style vest ([[Tier Gear Set]]) | plate carrier ([[Tier Gear Set]]) | heavy assault armour (collar, pauldrons, groin flap) ([[Tier Gear Set]]) | Tripo |
| Belt | fanny pack ([[Tier Gear Set]]) | utility belt + 2 pouches ([[Tier Gear Set]]) | padded battle belt ([[Tier Gear Set]]) | — | Tripo |
| Helmet | hard hat ([[Tier Gear Set]]) | riot helmet ([[Tier Gear Set]]) | high-cut ([[Helmet Claude Ref]]) | full helmet + visor ([[Tier Gear Set]]) | Claude + Blender |
| Eyes | safety glasses ([[Tier Gear Set]]) | tactical goggles ([[Tier Gear Set]]) | NVG ([[Tier Gear Set]]) | — | Claude + Blender |
| Ears | earmuffs ([[Tier Gear Set]]) | electronic headset ([[Tier Gear Set]]) | — | — | Claude + Blender |
| Face | cloth mask | half respirator ([[Tier Gear Set]]) | gas mask ([[Tier Gear Set]]; side canister, chin-canister variant under T2/T4 visors; replaces [[Tier Gear Set]]) | — | Claude + Blender |
| Knees | soft pads ([[Tier Gear Set]]) | hard-shell pads ([[Tier Gear Set]]) | — | — | Claude + Blender |

- Tripo tier batch (2026-11-17): generate gear with **triangle topology** (more stable than Smart Topology Quad), then decimate, split, fit by script; details and fitting rules for body gear in [[Tier Gear Set|Tier Gear Tripo]].
- Split of work: Tripo for soft, strap-heavy gear (packs, vests, belts); Claude + Blender for hard-shell, simple-shape gear.
- References: `3D-Tests/Tripo/RefGen/tiers/` (prompts, `out/`). No weapon-like pouches in the prompts (the image filter blocks them): call them utility pouches.
- Helmet, eyes, ears and face gear must stack without clipping. Knee pads need a test on the R15 knee attachments.
- Face gear under visored helmets (T2 riot, T4 full): side-mounted parts (gas mask canister) collide with the visor and jaw plates. Use a variant (chin canister, [[Tier Gear Set|GasMask Claude Gear]]) and let the equip code swap it when such a helmet is worn. Fit stacks in Blender with exact geometry (`FaceT3/check.py`): build the face piece around the exact R15 head and keep its top and lens rims under the lowest helmet brim (z 0.27 above the head centre for the T3 high-cut).

### Head stacks and fitting rules (Claude + Blender set, 2026-11-16)
Tested lineups in Game-Design `Workspace.VestTest` (all with vest + backpack): `TierDummyT1` hard hat + safety glasses + earmuffs + soft knee pads; `TierDummyT2` riot helmet + goggles + half respirator + hard-shell knee pads; `TierDummyT3` high-cut helmet + gas mask + helmet-mounted NVG + headset; `TierDummyT4` full helmet + gas mask; `TierDummyNVG` gas mask + NVG on its head harness. Every helmet also clears the gas mask.
![[GearTiers Claude - lineup.jpg]]
- **Fit in Blender against exact geometry, not by eye:** `3D-Tests/Claude/GearTiers/_FitBase.blend` holds the R15 head and body ([[R15 Test Body]]), gas mask, vest, backpack and the T3 helmet at their Studio positions (head centre = origin, 1 BU = 1 stud). Each item file starts from it; `gear_lib.py` measures nearest distance / inside counts with BVH trees. FBX part positions come into Studio exactly head-local, so the accessory attachment follows directly (helper `studio_gear_setup.luau`).
- **R15 face eyes sit 0.17–0.33 above the head centre**, not at the centre. Brims must stay above ~0.36 (the hard hat had to go up 0.15) and eyewear lenses must cover that band.
- **The R15 head is boxy**: helmet shells, liners, straps and lenses need near-square plans at the corners or they cut in; a liner that hugs the head leaves no room for anything worn under the helmet (the riot liner was thinned for goggles).
- **Behind the neck only ~0.41 below head centre is free** when vest + backpack are worn (neck flaps, neckbands, low straps). **R15 has no neck**: the torso top is ~0.58 below head centre, so chin straps run in front of the torso and above the vest shoulders.
- Order of things on the side of the head, inside out: head → eyewear arms / goggle and respirator straps → helmet straps / hard-hat suspension → ear cups → helmet shell. Ear cups go over helmet straps; an earmuff band under a hard hat has to route under the brim and behind the crown; under a high-cut helmet use a rear neckband.
- **Lenses and visors: transparent SmoothPlastic, not Glass** (Glass refracts what is behind it, so the face looked shifted). Dark visor = SmoothPlastic, Transparency ~0.1, Reflectance ~0.3.
- Attachments: helmets `HatAttachment` (Hat), eyes and face `FaceFrontAttachment` (Face), ears `HairAttachment` (Hair, R15 has no ear attachment), knees `Right/LeftKneeRigAttachment` (two accessories per pad tier; this rig name only works because AddAccessory happened to pick the lower leg, which is where pads belong. New limb gear uses gear-only names, rule 3 above). Each template carries a `GearSlot` attribute (Helmet / Eyes / Ears / Face / Knees). NVG has two templates: `EyesT3` (head harness) and `EyesT3Helmet` (no harness, on the helmet mount).
- **Knee pads:** R15 legs have only rig attachments, and the knee one exists on both the upper and lower leg; `AddAccessory` bound it to the lower leg in a playtest, and a code-created lower-leg attachment also works. Pads ride on the shin; straps only around the shin; clear up to ~30° knee bend (deeper bends make the bare R15 shin overlap the thigh anyway). See [[Tier Gear Set|KneesT1 Claude]].

## Open
- [x] Backpack: rigid accessory on `BodyBackAttachment`, worn over the vest, done 2026-11-16
- [x] Helmet: `HatAttachment`, worn with the mask, done 2026-11-16 ([[Tier Gear Set|Helmet Tripo Multi]]). Head scale fix also needed for helmets on odd heads (k factor ~0.8 for the hamster vs ~0.62 for the mask)
- [x] Vest: rigid accessory on `BodyFrontAttachment` (Tripo, 4-view refs), done 2026-11-16
- [x] Standard character vs player avatars (owner, 2026-11-16): **one standard R15 body for everyone** (blocky R15 look), so body gear (vest, pack, belt, knees) is fitted once. **Under consideration only:** keeping the player's own head. If heads are kept, every head piece (helmet, eyes, ears, face) needs the per-head scaling from section 3, and odd heads (animal or UGC) will still look off. Fit all gear on the standard R15 head first.
- [ ] Gear equip code goes in the project via the push flow, not edited in Studio

## Related
- [[3D & Gear]]
- [[Wearable Gear Workflow]]
- [[Tier Gear Set]]
- [[R15 Test Body]]
