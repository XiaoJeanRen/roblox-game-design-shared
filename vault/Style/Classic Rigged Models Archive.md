---
type: archive
status: history of Classic Rigged Models (moved out 2026-12-12)
updated: 2026-12-12
---

# Classic Rigged Models Archive

History behind [[Classic Rigged Models]]: the spikes and tests that produced its rules, logs, outside research,
the changelog up to 2026-12-06, and project details. The rules in force are in the current note; read a section
here only when a link sends you to it.

## Spike 1 (2026-11-26): spec table → script-built rig in Studio
Files: `Style/ClassicRig.luau` (compiler), `Style/ClassicRigs/Frog.luau` (spec). Result in place **UI and Classic
Design**, `Workspace.RigLab` near (300, 0, -840): `FrogUnion`, `FrogParts`, `FrogRobloxProcedural`.

![[classic-rig-frog-2026-11-26.jpg]]

- **Spec**: one Luau table per model. Model space in studs, ground y = 0, front -Z, +X = right. A list of bones
  (`name`, `parent`, `pivot`, `mirror`), each with a list of primitives (`shape, size, at, colour`, optional `rot`,
  `mat`, `rel` = placed relative to a named part, `mirror`). A mirrored bone is written once for +X and builds
  `<Name>R` / `<Name>L`. The frog spec is 43 primitives in ~45 lines.
- **Compiler** `R.build(spec, originCFrame, {mode, parent, name})`: creates the primitives, then per bone either
  unions them into one `UnionOperation` (`mode = "union"`, `UsePartColor = false`, `RenderFidelity = Precise`) or
  welds them under the first part (`mode = "parts"`); joins bones with `Motor6D` at the pivots under an invisible
  anchored `RootPart`; adds a black-outline `Highlight` and an `AnimationController`.
- **Numbers** (frog, 43 primitives): union mode 7 BaseParts / 16 instances, 6 CSG ops, 0.10 s; parts mode
  44 BaseParts / 90 instances, 0.015 s. Largest union 336 triangles (head with two cylinders).
- **Checks that passed**: Studs variant shows on the unions; colours of every source part survive (the material
  does not: see spike 7); `R.pose(model, {Head = {18, 25, 0}})`
  rotates bones about their pivots in edit mode (Motor6D.C0 edit), so pivots can be checked without a playtest;
  `R.turnaround(model, {90, 180, 215}, 9)` puts rotated copies in a row so one screenshot shows several views.
- **Loop cost**: edit the spec file → one `execute_luau` (loads both files over localhost) → one `screen_capture`.
  The first frog matched the reference well enough on the first build.
- Not tested yet: many animals at once (union + Highlight cost), chamfered edges (the cow reference has small
  bevels), a harder shape (horse neck and mane, curved horns).

## Spike 2 (2026-11-26): one animation shared by several animals
Files: `Style/ClassicRigs/QuadrupedAnims.luau` (bone hierarchy + `Walk`, `Idle` as key tables), `Cow.luau`,
`Giraffe.luau`; `R.keyframeSequence`, `R.preview`, `R.rest` in `ClassicRig.luau`. In the place:
`Workspace.RigLab.AnimRow` (Frog, Cow, Giraffe, CowBig) near (340, 0, -847), sequences in
`ReplicatedStorage.ClassicRigAnims`.

![[classic-rig-shared-walk-2026-11-26.jpg]]

- **Result: it works.** One `QuadrupedWalk` KeyframeSequence (5 keyframes, written as a ~10-line table) plays on the
  cow (41 primitives, 9 BaseParts) and the giraffe (34 primitives, 9 BaseParts) at once, both through
  `Animator:StepAnimations` in edit mode and through a real `AnimationTrack` on the client in a Play-mode playtest
  (contact sheet above). The outline Highlight renders in Play mode too.
- **Why it ports**: the compiler puts every joint frame at the bone pivot with the model's axes (no rotation), so
  a pose means the same thing on every animal: +X rotation = swing forward / look up. Mirrored legs need no sign
  flip. Animations should be mostly rotations; the same 28° swing gives a long stride on long legs and a short
  one on short legs.
- **Bone names and parent → child pairs must match the animation.** The frog has `Body → Head`; the animation
  authors Head under `Neck`, and the frog's head got no pose at all. Bones the animal lacks (frog: no Tail, no
  Neck) are skipped without error. So an archetype fixes the full hierarchy, and an animal with no visible neck
  still needs a `Neck` bone (a small block hidden inside; unverified).
- **An archetype is also a rest pose.** Poses are offsets from each animal's own rest pose. Cow and giraffe (legs
  straight down) walk correctly; the sitting frog swings its angled thighs and looks broken. The frog belongs to
  a different archetype (hopper) with its own animations.
- **Scaled copies keep working**: `Model:ScaleTo(2.5)` on the cow → the walk still fits, position keys scale with
  the model (body bob 0.12 → 0.30 studs), and the stud texture stays world-size, so the big cow shows more studs,
  exactly like the "big" variants in the references.
- **Preview without a playtest**: `R.preview(model, ks, t)` registers the sequence
  (`KeyframeSequenceProvider:RegisterKeyframeSequence`, Studio-only temporary id), plays it and advances time with
  `Animator:StepAnimations(t)`; then one screenshot. `R.rest(model)` clears it. Time does not advance by itself in
  edit mode. A newly registered sequence loads a moment later: wait until `track.Length > 0` before stepping, or
  every pose stays at rest with no error (this cost two silent failures).
- Not tested here: matching walk speed to stride length (foot sliding), a hopper / biped / bird archetype.
  Publishing and the Idle fallback: see spike 5.

## Spike 3 (2026-11-26): a harder shape (horse) + knees + gold variant
Files: `Style/ClassicRigs/Horse.luau` (v2), knee bones and bent-knee Walk in `QuadrupedAnims.luau`, `scale` in
`ClassicRig.luau`. In the place: `Workspace.RigLab.HorseLab` (Horse, HorseFront, HorseGold) near (400, 0, -820).
Reference: `classic-animal-ref-03 / 04` (gold horse).

![[classic-rig-horse-2026-11-26.jpg]]
![[classic-rig-horse-walk-gold-2026-11-26.jpg]]

- **Result**: a horse with a slanted neck and head, mane spikes, forelock, ears, two-segment legs and a tail from
  33 primitives → 13 BaseParts (12 unions), 462 triangles, 0.14 s. Two builds: v1 read as a horse but was far too
  slender; v2 matches the reference's build.
- **Proportions are the main risk, not shapes.** This style is stocky: upper legs about half the body width
  thick, a big head, a thick neck, leg length about 1.2-1.3 × body height, body length under 2 × its height. The
  first guess from "a horse" came out thin and toy-like. Check proportions against the reference before details.
- **A proportion change rewrites most coordinates**, because the spec uses absolute positions. That is the real
  cost of an iteration (one full spec rewrite, ~40 lines), not the build or the screenshot.
- **Slanted pieces are tilted boxes**, and details sit on them with `rel` (eyes, forehead mark, muzzle on the
  tilted skull; mane on the tilted neck). **Triangle spikes** (mane, forelock) are thin boxes turned 45° and sunk
  halfway into the host: no wedge needed. Wedges are used only for the ears.
- **`scale`** (spec or build option): write the spec at a comfortable size, then `Model:ScaleTo`. Scale decides
  how many studs show; the references show only about 3-4 studs across a body, so the horse is built at 0.7
  (6.7 studs tall).
- **Knees are optional leaf bones**: `ShinFR...` under `LegFR...`. The same Walk now folds the horse's knees
  mid-swing, and still plays unchanged on the cow, which has no shins (those poses are skipped). Rule: an
  archetype can grow by adding leaf bones; inserting a bone in the middle of a chain breaks older models.
- **Gold variant**: `UsePartColor = true` + one `Color` on every union recolours the whole animal (picture, left).
  Setting it back to false should restore the original colours (not checked on screen).
- Still open from this spike: bevelled edges; curved pieces (horns); eyes on the tilted forehead look odd from
  the front.

## Spike 4 (2026-11-26): quadruped parameter template + face-anchored features
Files: `Style/ClassicRigs/Quadruped.luau` (`T.make(def)` → full spec), `R.resolve` and the `on / face / uv / sink /
spin` part fields in `ClassicRig.luau`; `Horse.luau` (v3), `Cow.luau` (v2), new `Zebra.luau`, `Pig.luau`. In the
place: `Workspace.RigLab.TemplateRow` near (420, 0, -790).

![[classic-rig-template-row-2026-11-26.jpg]]
![[classic-rig-template-walk-2026-11-26.jpg]]

- **Template**: about 25 numbers (body length / width / height, leg length / thickness, knee, hind-leg lean, neck
  length / angle, head size / pitch, muzzle, tail) produce every bone, pivot and base box of the quadruped
  skeleton. The horse file went from ~40 lines of absolute coordinates to 6 lines of proportions + 9 feature lines.
- **Face anchoring** (`on = "skull", face = "top", uv = {0.62, 0.15}`): a feature names the host box, the face and
  a -1..1 position on it; size is {width, height, thickness}. No coordinates, so features follow the host when
  proportions change. Chains work (pupil on eye on skull; horn tip on horn).
- **Result**: Horse, Zebra (68 primitives, stripes by loops), Cow and Pig all built on the first run with no
  errors or warnings, 9-13 BaseParts each, 0.10-0.20 s each, and all play the shared Walk (cow and pig without
  knees, horse and zebra with).
- **Proportion change = numbers only**: a tall horse (6 numbers changed) and a pony (6 numbers changed) were built
  from the same `Horse.luau` with no feature edits; mane, eyes, ears and forehead mark stayed in place (second
  picture, left two). This removes the full-rewrite cost found in spike 3.
- Not done: Z-fight and attachment scans on these models (only looked at in screenshots); pig eyes and ears need
  a second pass; the template has no option yet for a body that is not a box (belly taper, hump); other
  archetypes have no template.

## Spike 5 (2026-11-26): publishing the animations
![[classic-rig-published-walk-2026-11-26.jpg]]

- **Result: the generated animations work as real assets.** Path: `R.keyframeSequence(...)` → KeyframeSequence
  instance in the place → robloxstudio `export_rbxm` (one sequence per `.rbxm`, ~2 KB) → upload as asset type
  **Animation** → `rbxassetid://` id. Both passed moderation at once.
  - QuadrupedWalk `<your asset id>`, QuadrupedIdle `<your asset id>`, owned by the group that owns the place
    (ids are per creator: publish your own). Ids go in `QuadrupedAnims.luau` (`assets`).
- **Playtest with the published ids** (Play mode, loaded on the **server** Animator of each model's
  AnimationController): correct length, loop and priority (Walk = Movement, Idle = Idle) came through from the
  KeyframeSequence; all six template animals walked; the motion replicated to the client; stopping Walk fell back
  to Idle (head sway on, legs at rest) with both tracks loaded.
- **Upload tool**: Studio MCP `open_cloud_invoke` refused the file because its folder is not an approved upload
  directory (owner setting), so the upload went through Rat (`rat asset upload --type Animation --creator
  group:<id>`), which is also the scripted route for batches.
- Upload under the creator that owns the game: Roblox only plays animations owned by the experience's owner
  (known platform rule; the opposite case was not tested here).
- Not tested: updating an existing animation asset in place (a changed animation was assumed to need a new
  upload and id); a live published game outside Studio.

## Spike 6 (2026-11-26): a second archetype (Biped)
Files: `Style/ClassicRigs/Biped.luau`, `BipedAnims.luau`, `Chicken.luau`, `Penguin.luau`, `TRex.luau`,
`Robot.luau`. In the place: `Workspace.RigLab.BipedRow` near (415, 0, -760); sequences `BipedWalk`, `BipedIdle`
in `ReplicatedStorage.ClassicRigAnims` (not published).

![[classic-rig-biped-walk-2026-11-26.jpg]]
![[classic-rig-biped-front-2026-11-26.jpg]]

- **Result: the method carries over.** A new template (about 120 lines) + one animation file gave four very
  different models, all built on the first run with no errors or warnings, 9-13 BaseParts, 0.07-0.13 s each:
  chicken (19 primitives), penguin (17), T-rex (39), robot (26, a non-animal theme with Neon details).
  One `BipedWalk` drives all four (first picture, t = 0).
- **One number covers upright and level bodies**: `body.lean` (0 = penguin / robot, 68 = T-rex, 78 = chicken),
  with `hipAt` for where the legs meet the spine. Face names turn with the body: on a leaning body "back" is the
  animal's back and "front" its belly.
- **Optional leaf bones again**: arms (wings, flippers, tiny T-rex arms are the same `arm` with different numbers),
  knees, jaw, two tail segments. Models without them skip those poses (chicken and penguin have no knees; only
  the T-rex has a jaw and a second tail segment).
- Cost of adding an archetype: one template + one animation file, written in one pass from the quadruped ones.
- Not done: biped animations are not published; no close inspection or Z-fight scan; arm swing on wings and the
  T-rex's upright posture were not tuned; hopper (frog) still has no template.

## Spike 7 (2026-11-26): quality pass on one model (cow vs reference)
Files: `Cow.luau` (v3); `bevel`, per-material unions, `R.zscan`, `Weld`, fixed `R.rest` in `ClassicRig.luau`;
plane-sharing guards in both templates. In the place: `Workspace.RigLab.CowLab` near (405, 0, -730). Reference:
`classic-animal-ref-05 / 06`.

![[classic-rig-cow-refined-2026-11-26.jpg]]
![[classic-rig-cow-closeup-2026-11-26.jpg]]

- **Result**: four builds (one spec rewrite + three rounds of number tweaks) took the cow from "a cow" to a close
  match: light snout with a pink nose block as wide as the head, black eyes with a glint, horns out then up, pink
  ear triangles, collar and bell, stepped patches, navy socks, cloven hooves. Each round = edit a few numbers,
  0.4 s build, one screenshot. What still differs: horns and bell are box / cylinder stand-ins for the
  reference's curved shapes, and the head is a little smaller.
- **Order that worked**: silhouette first (round 1 had a llama neck: the reference head sits right on the front
  of the body), then face layout (eyes must clear the snout and nose), then materials.
- **A union takes ONE material.** Smooth parts unioned into a Studs bone came out with studs (the pink nose showed
  it; the small eye plates in spikes 1-6 had hidden it). The compiler now unions each material of a bone
  separately and welds the extra unions to the bone part: the cow went from 9 to 15 BaseParts (2 smooth unions +
  4 single hoof marks). Corrects the spike 1 claim.
- **Smooth where the reference is smooth**: nose, eyes, horns, bell have no studs; studs belong on body masses.
  This one change did more for the likeness than the bevels.
- **Bevels** (`bevel = 0.12` on the template, per part elsewhere): one `IntersectAsync` of the box with three
  45° prisms chamfers all 12 edges. Cost on the cow: +13 CSG ops, build 0.13 → 0.38 s, 1,388 → 2,028 triangles.
  The effect is visible in close-ups only (second picture); at pen distance it barely reads. Optional.
- **`R.zscan(stats.boxes)`** (coplanar faces, any rotation): cow 0 hits, but it found real Z-fighting in models
  that had looked fine in screenshots: horse and zebra (neck and head the same width → shared side planes across
  two bones), robot (legs flush with the body sides). Both templates now avoid those two cases themselves. A hit
  can be a false alarm when both faces are buried inside a third box. Run it after every build.
- **Studio details**: `WeldConstraint`s are drawn as green lines over the model in edit mode, so extras use
  `Weld`. After an edit-mode preview, parts stay where the last pose put them even with every `Transform` reset:
  only a non-zero `Animator:StepAnimations` with no track playing puts them back (`R.rest` does this now).
- All eight template models were rebuilt with the new compiler (`TemplateRow`, `BipedRow`): 10-15 BaseParts each,
  no warnings.

## Skill test (2026-11-26): a fresh session builds an elephant
![[classic-rig-skilltest-elephant-2026-11-26.jpg]]

- A fresh agent, given only the `roblox-classic-rig` skill and the request "a classic-style elephant that can be
  animated" (no image), produced `Elephant.luau` and a clean build (14 BaseParts, no warnings, scan empty, Walk
  checked at t = 0) in 4 build rounds, about 5 minutes and 150k tokens. `Workspace.RigLab.SkillTest.Elephant`.
- Its list of unclear points drove these changes:
  - Compiler: `on` and `rel` can name a box of an earlier, unmirrored bone; a bone pivot can be
    `{ on = host, face, uv }`. With these, **extra moving parts** (trunk, ears) are `extraBones` written like
    features. The elephant's trunk and ears were moved to such bones afterwards (17 BaseParts; picture: trunk
    posed 35°, ears 30°). They have no keys in the shared animations yet.
  - Compiler: an unknown colour key stops the build with its name; `R.nextSpot(folder)` finds a free place.
    Template: the hoof colour falls back to the leg colour.
  - Skill text: camera distance and angle, `R.turnaround` for side and back, size when there is no reference,
    part-level `mirror` ignored in mirrored bones, how `rot` behaves with `on`.
- Look findings from the test: a mid grey (`7A8290`) renders pale blue under the stud texture and daylight;
  from the 3/4 front a big ear hides the body; a description-only model came out twice the size of the reference
  pets. All three are now warnings in the skill.
- The older full specs had never been scanned: frog (feet overlapping on the ground plane) and giraffe (legs flush
  with the body) had `ZFIGHT` hits; fixed.

## Skill test 2 (2026-11-26): a fresh session rebuilds a creature from a reference image
![[classic-rig-skilltest-purplecat-2026-11-26.jpg]]

- After the fixes from test 1, another fresh agent got the skill and "make the purple cat on the right of this
  picture" (`classic-animal-ref-08`, front view only, partly cropped). Result: `PurpleCat.luau`, 93 primitives,
  22 BaseParts, no warnings, scan empty, 3 builds and 6 captures, about 13 minutes and 200k tokens.
  `Workspace.RigLab.SkillTest.PurpleCat` (a giant: 42 studs tall at scale 4.4, from the stud count on the head).
- Matches the reference: hipped head top, tall ears with pink inners and dark tips, slanted brows, two-pane neon
  eyes, white muzzle with a pink triangle nose, saw-tooth cheek fur, gold bands with gems, clawed paws. Differs:
  eyes smaller, cheek fur a slab with spikes instead of layered tufts, ears upright instead of leaning out. Body,
  hind legs, tail and back were assumed (hidden in the picture).
- What it taught: wedges on top faces work as roof pieces (hipped head, ears, nose) and are now documented in the
  skill; corner wedges do not mirror; the scan covers boxes only; a face check needs a closer camera than a
  silhouette check; "smooth details" must follow the reference (this one has studs on the nose). Template: the
  sock is now a named host. `R.nextSpot(folder, room)` takes the expected size so a giant lands clear.
- Method limits seen here: no curved or layered fur, leaning ears need hand-worked rotations.

## Third archetype (2026-11-27): Hopper
Files: `Style/ClassicRigs/Hopper.luau`, `HopperAnims.luau`, `Frog.luau` (v2, now on the template), `Rabbit.luau`,
`Squirrel.luau`. In the place: `Workspace.RigLab.HopperRow` near (529, 0, -610); sequences `HopperWalk`,
`HopperIdle` in `ReplicatedStorage.ClassicRigAnims` (not published).

![[classic-rig-hopper-front-2026-11-27.jpg]]
![[classic-rig-hopper-hop-2026-11-27.jpg]]

- **Rest pose is the archetype**: body tilted nose-up and resting on its rear edge, front legs straight to the
  ground, hind legs folded in three bones a side (thigh forward and up → shin back down → long flat foot).
  Optional ears (own bones) and tail.
- **Result**: frog (43 primitives, 13 BaseParts), rabbit (26, 16) and squirrel (27, 16) built without errors; the
  scan was empty after one round of template fixes (shin and foot sharing a side plane, toes flush with the foot
  edge, head as wide as the body). The frog matches `classic-animal-ref-01` from the front (first picture).
- **One hop loop for all three** (`Walk`, 0.7 s: squat → push off with the hind legs opening and the body rising
  nose-up → front legs reach → land → settle; ears and tail lag). Checked as frozen poses through `R.preview`
  (second picture: squirrel reaching, rabbit and frog at push-off).
- A lying cylinder on a face (`axis = "z"` with `on`) makes the frog's eye bumps; a part can hang off a cylinder
  with `rel`.
- **Hop v2 (same day, after looking at the motion)**: v1 never left the ground (it read as standing up and
  sitting down). v2 has a flight phase and plants the feet:

  ![[classic-rig-hop-strip-2026-11-27.jpg]]

  - Read right to left: rest, squat, push-off, flight (feet off the ground, hind legs trailing, ears back),
    coming down nose first, landing. Made with the new `R.strip(model, ks, times, spacing)`: copies of the model
    in a line, each frozen at one time, so a whole motion is judged in one side-view screenshot.
  - `Walk.stride = 4.0` (spec units per loop). The Body z keys slide the animal back against a root moving at
    stride / length, so the feet stay put while they are down and the distance is covered in the air.
  - Play-mode measurement with the models moving at stride × scale / 0.7 (frog 5.7, rabbit 4.0, squirrel 3.4
    studs/s): hind feet lift 0.9-1.8 studs; worst slide of a planted foot 0.00 (squirrel), 0.25 (rabbit),
    0.63 studs (frog, 16% of its 4-stud hop).
  - `ClassicRigAnimator` accepts a set with `stride` instead of `swing` / `legBone`, so a hopper set can be
    added once the animations are published.
- Not done: the squat and landing dip the body slightly into the ground; the frog was not re-compared from the
  side and back. (Published and captured while moving later the same day: see the publishing section.)

## Biped and Hopper animations published (2026-11-27)
![[classic-rig-published-biped-hopper-2026-11-27.jpg]]

- Uploaded with Rat as in spike 5 (owner asked for it), same group, all approved at once:
  | Animation | Asset id |
  |---|---|
  | BipedWalk | `<your asset id>` |
  | BipedIdle | `<your asset id>` |
  | HopperWalk | `<your asset id>` |
  | HopperIdle | `<your asset id>` |
  The ids are in each `...Anims.luau` (`assets`) and in `ClassicRigAnimator.Sets` (Biped: swing 30, cycle 0.7,
  leg bone `LegR`; Hopper: stride 4.0, cycle 0.7). Files: `<tests>\Exports\ClassicRigAnims`.
- Playtest with the published ids through `ClassicRigAnimator` on the server (`Workspace.RigLab.PublishTest`:
  chicken, T-rex, rabbit, frog): idle shows only the 2.4 s Idle track; moving at natural speed (chicken 3.9,
  T-rex 10.3, rabbit 4.0, frog 5.7 studs/s) adds the 0.7 s Walk at rate 1.00; stopping drops back to Idle; the
  client saw both tracks on every model. Picture: four frames about 0.75 s apart while moving.
- All three archetypes now have published Walk and Idle and work with the game-side module. A changed animation
  needs a new upload and new ids in both places.

## Roblox `generate_procedural_model` (Studio MCP), tested 2026-11-26
![[classic-rig-frog-vs-procedural-2026-11-26.jpg]]
- Text prompt + 6 explicit part names → a `ProceduralModel` in ~1.5 min: 29 Parts in 7 Models (one per named part),
  plain Plastic, colour attributes, about 10 studs big. Left in the picture; the spec-built frog is on the right.
- Readable blocky frog, but: no rig (no Motor6D), no stud material, proportions and size not controllable from the
  prompt, max 8 named parts, inserted at an arbitrary place in Workspace. It also takes a reference image
  (`store_image`), not tested yet.
- Use: a possible **first draft** to convert into a spec, not a finished model.

## Outside research (2026-11-26, web)
- **StudForge** (studforge.org, launched March 2026, solo developer): image → stud-style part build, output as a
  command-bar Lua script or .glb, browser part editor, 30 free credits then paid. No rigging. Probably the tool the
  owner remembered. Not tested.
- **Roblox CubePart** (announced May 2026): text + part list → separate labelled rigid meshes; no Studio date.
- **Blockbench**: boxes + bone groups + pivots + keyframes, the same model type as ours. Two MCP servers exist
  (sosadly/blockbench-mcp; jasonjgardner/blockbench-mcp-plugin, which can edit `.bbmodel` files headless). There is
  no Blockbench → Roblox Parts / Motor6D converter, and Blockbench animations do not import; `.bbmodel` has no stable
  specification.
- **Image-first pipeline** (one public write-up, "gemini-to-roblox-pipeline"): an image model draws a 3×3 sheet
  (front / side / back / 3/4 / top / part breakdown, size in studs written on it, "rectangular boxes only"), then
  the LLM writes Part-building Lua. No automatic image-vs-build check. Matches the owner's idea; waits for an image
  tool (Codex subscription expired).
- **Engine facts**: Highlight limit is 255 per DataModel since 2025-11, one draw call per highlighted object, no
  thickness setting, does not render in ViewportFrames (shop icons would need an inverted-hull outline or none).
  CSG results over 20,000 triangles are simplified. `AssetService:CreateAssetAsync` can publish an EditableMesh as
  a Mesh from Studio (beta flag status unverified), which could replace Blender for chamfered boxes.
- Nothing found on how the hit games build their animals or which outline method they use.

## Shaping pass history (2026-11-27 / 28)
Moved out of the current note's "Shaping pass" on 2026-12-12.

Test builds, old and shaped side by side (`Workspace.RigLab.ShapeLab` near (635, 0, -500); specs in
`Style/ClassicRigs/ShapeTests/`; the shaped one is on the left in each picture):

![[classic-rig-shape-dog-2026-11-27.jpg]]
![[classic-rig-shape-tiger-2026-11-27.jpg]]
![[classic-rig-shape-ostrich-2026-11-27.jpg]]

| Model | BaseParts old → shaped | CSG ops | Build time |
|---|---|---|---|
| Dog | 11 → 15 | 9 → 27 | 0.15 → 0.45 s |
| Tiger | 10 → 14 | 9 → 32 | 0.15 → 0.53 s |
| Ostrich | 14 → 14 | 8 → 17 | 0.13 → 0.28 s |
All three: no warnings, scan empty. Not checked: the Walk on the shaped legs (rest angles changed), the owner's
opinion of the look, any roll-out to the library.

Shaped pilot batches (2026-11-27):
- Batch 1 (2026-11-27, one agent): Horse, Lion, Turtle (splay), Chicken, Penguin, Gorilla in `Shaped/`, each beside
  `<Name>_Old` (quadrupeds new z = -540 / old -526, bipeds -508 / -494; x = 380, 416, 560 / 380, 416, 524). All
  bevelled, no warnings, scan empty. Not yet judged by the owner.
- Batch 2 (same day, one agent, on the re-keyed Biped walk): Cow 398, Elephant 470, Lizard 578 (splay); Duck 398,
  Owl 452, TRex 488. No warnings, scan empty, walk drop 0.00-0.29 for all. Not yet judged by the owner. Gaps found: a feature placed with `on` on a tapered face needs its `sink` tuned by hand; the
  Quadruped tail chain does not expose each piece's size (markings on tail pieces are computed by hand); the Biped
  hand has no claw option. Camera for a big animal: about 1.0-1.4 × its length away, not 0.75.
- Batches 3-4 (same day, one agent each, one after the other): Wolf 434, Bear 452, Deer 488, Pig 506, Fox 524,
  Rhino 542; Flamingo 434, Eagle 470, Raptor 506, Monkey 542, Emu 560, Parrot 578. All 24 pilot animals are now
  built; no warnings, scan empty, walk drop under 0.3 for all. Owner review (2026-11-27): all fine except the
  eagle beak, whose hook was a block turned 55° on the beak front and read as a loose piece. Redone as a
  flat-bottomed upper beak sloping down to the tip, the hook hanging straight down from its front edge (tapered,
  no `rot`), a thin lower jaw set back. A bent tip built from an unrotated tapered piece on the host's edge stays
  attached; a turned block on a tapered host floats (seen here and in the `rot` / `sink` notes above).

Studio set-up given to each rollout agent (state of the place on 2026-11-28):
- One Studio: place "UI and Classic Design". Roblox_Studio MCP studio_id `c0f20136-b83d-4773-a8a2-298b97f6f4b0`
  (for `screen_capture`). Builds and checks go through the **robloxstudio** MCP `execute_luau` (load tool schemas
  with ToolSearch first: `select:mcp__robloxstudio__execute_luau,mcp__Roblox_Studio__screen_capture`).
- The file server already runs on 127.0.0.1:34911 (serves the vault's `Style/` folder). Do not start or stop it.
- Never touch UI, never start Play, never save or publish, never upload anything, never touch other folders.
- Build only inside `Workspace.RigLab.Rollout.<BatchId>` (create the `Rollout` folder if missing; another agent
  may create it at the same moment, so use `FindFirstChild` and handle a duplicate).
- Your row: animal i (1-8) at `x = 885 + (i - 1) * 18`, `z = <your row z>`, yaw 0 (front faces -Z). Rebuilding an
  animal: destroy the old copy first, same spot.
- Build snippet (adapt):
  ```lua
  local H = game:GetService("HttpService")
  local function load(f) return loadstring(H:GetAsync("http://127.0.0.1:34911/" .. f .. "?t=" .. os.clock(), true))() end
  local R = load("ClassicRig.luau")
  local spec = R.resolve(load("ClassicRigs/Shaped/<Name>.luau"), load)
  local model, stats = R.build(spec, CFrame.new(x, 0, z), { parent = folder })
  local hits = R.zscan(stats.boxes)
  -- report stats.baseParts, stats.csg, stats.warnings, hits, model:GetBoundingBox() size
  ```
- Walk check (required for every animal, after its look is final):
  ```lua
  local W = load("ClassicRigs/Shaped/_walkcheck.luau")
  local r = W(R, spec, x, z, folder)   -- r.drop, r.depth, r.seq, r.worst
  ```
  Both `drop` and `depth` must be at most 0.3. It builds and destroys its own temp copy.
- Screenshots: `mcp__Roblox_Studio__screen_capture` with camera_position / look_at_position. ONE viewport is shared
  by all agents, so take the capture lock first and release it right after, each with one `execute_luau`:
  ```lua
  -- take: returns "ok" or "busy"
  local rl = workspace.RigLab
  local v = rl:GetAttribute("CaptureLock")
  local t = rl:GetAttribute("CaptureLockAt") or 0
  if v == nil or v == "" or os.clock() - t > 90 then
    rl:SetAttribute("CaptureLock", "<BatchId>"); rl:SetAttribute("CaptureLockAt", os.clock()); return "ok"
  end
  return "busy:" .. v
  -- release (only if you hold it):
  if workspace.RigLab:GetAttribute("CaptureLock") == "<BatchId>" then workspace.RigLab:SetAttribute("CaptureLock", "") end
  ```
  If busy, do other work (write the next spec, run a walk check) and try again. Never hold the lock across more
  than one capture. A black frame = Studio minimized: report it, keep going with numbers.
- Camera: 1.0-1.4 x model length away, 3/4 view from the front-left (-x, -z side) a little above the head;
  side view (from -x) when legs or tail matter. Save tokens: capture 2-4 animals in one frame where they are small
  enough, then close-ups only where something looks off. Budget about 2 captures per animal, at most 3 rounds.

## One-time runs (notes deleted 2026-12-12)
- Classic animal batch, 2026-11-27 (overnight, unattended): set-up by one session, production by Opus worker
  subagents in the place "UI and Classic Design"; 346 animals at the 09:40 closing check (index = models). The
  per-animal run log and the worker brief were deleted; the animal list is `Style/ClassicRigs/Animals/_index.luau`,
  the working steps and lessons are in [[Classic Rigged Models]] "Animal library".
- Shaping rollout, 2026-11-28: 198 library animals shaped by 25 parallel agent batches (summary in the current
  note, "Rollout to the remaining 198 library animals"). Its hand-over, agent brief and owner report were deleted;
  their rules are in the current note, the per-batch log stays in `Style/ClassicRigs/Shaped/_rollout-progress.md`.

## Changelog to 2026-12-06
- 2026-11-26: note created; reference breakdown; spike 1 (frog from spec, union and parts modes, pose check);
  Roblox procedural model test; web research.
- 2026-11-26: spike 2: shared quadruped Walk / Idle on cow and giraffe (edit-mode step and Play-mode playback),
  hierarchy-match and rest-pose findings from the frog, scaled copy check. Frog limb bones renamed to LegF / LegB.
- 2026-11-26: spike 3: horse (v1 too slender, v2 stocky), knee bones as optional leaves, `scale`, gold variant;
  preview load-wait fix.
- 2026-11-26: spike 4: `Quadruped.luau` template, face-anchored features (`on`), `R.resolve`; horse and cow moved
  to the template, zebra and pig added, tall horse / pony by numbers only; draft workflow section.
- 2026-11-26: spike 5: Walk and Idle published as Animation assets (Rat), verified on the server Animator in a
  playtest with replication and Idle fallback.
- 2026-11-26: spike 6: Biped template and animations; chicken, penguin, T-rex, robot; workflow table by archetype.
- 2026-11-26: spike 7: cow refined against the reference; bevels, per-material unions (a union keeps one
  material), coplanar scan, `Weld` instead of `WeldConstraint`, `R.rest` fix; all template models rebuilt.
- 2026-11-26: skill `roblox-classic-rig` written (workflow, file server script); compiler warns when the place
  lacks the stud MaterialVariant.
- 2026-11-26: skill tested by a fresh agent (elephant); cross-bone `on`, face pivots, `extraBones` for trunk and
  ears, `R.nextSpot`, colour-key error; frog and giraffe scan fixes.
- 2026-11-26: skill test 2 (purple cat from `classic-animal-ref-08`); wedge and camera guidance in the skill,
  `sock` host, `R.nextSpot(folder, room)`.
- 2026-11-27: `ClassicRigAnimator.luau` (Idle / Walk switching with stride matching), `Archetype` attribute on
  built models, playtest.
- 2026-11-27: Hopper archetype (template, animations, frog v2, rabbit, squirrel); `axis` kept on face-anchored
  cylinders.
- 2026-11-27: hop v2 (flight phase, planted feet via `stride`), `R.strip`, stride-based sets in
  `ClassicRigAnimator`.
- 2026-11-27: Biped and Hopper Walk / Idle published (4 assets), sets added to `ClassicRigAnimator`, playtest.
- 2026-11-27 (overnight batch): archetypes Swimmer, Crawler, Insect, Flyer (templates, animation files, two
  animals each); animal library with grid layout, index and rebuild script; worker brief.
- 2026-11-27: shaping pass after owner feedback: `taper` primitive, shaped legs / neck / tail / belly options in
  the Quadruped and Biped templates, dog, tiger and ostrich test builds.
- 2026-11-27: shaping round 2: slimmer necks on the dog and tiger tests; shaped Quadruped shins now start at the
  size of the thigh's lower end. Ostrich accepted by the owner.
- 2026-11-27: shaping round 3: `neck.inset` in the Quadruped template; heads pulled back over the chest and
  hind thighs slimmed on the dog and tiger tests.
- 2026-11-27: detail pass: references 12-17; Biped template gets body / muzzle / arm / tail tapers and
  `arm.elbow`; kangaroo test built against reference 12; foot wedge, fitted shin, pointed claws; `bevel` now
  works on tapered boxes (compiler) and in the Biped template. Bevel made the standard for shaped models
  (owner). Crocodile test against reference 14; `leg.shape.splay` in the Quadruped template;
  sprawl walk `WalkS` / Archetype `QuadrupedS` (not published).
- 2026-11-27: shaped pilot batch 1 (6 animals); walk check by parts-mode drop measurement; shared Biped `Walk`
  re-keyed against foot dip (uneven stride 26 / 10, thigh forward before the knee folds); not re-published.
  Pilot batch 2 (6 more animals) and the template gaps it found. Pilot batches 3-4: all 24 built; walk check
  also counts any part under the ground.
- 2026-11-28: shaping rollout to the remaining 198 Quadruped / Biped library animals (25 parallel agent batches,
  `Shaped/` specs, `RigLab.Rollout` rows, walk check module); rollout rules and template gaps added. Library swap
  still waits for the owner.
- 2026-12-02: "Plate meshes from Blender" section (pilot findings from one creature: vertex colours + `Studs`
  variant on MeshParts, per-piece frames, limb anatomy rule, measured cost). Same day: skill `roblox-plate-creatures`
  drafted from it; tested the same day by a fresh session (a small quadruped and a large biped, both approved) and revised
  from its feedback: shoulder attachment, glow in structures, detailed backs, eye size, true size for small
  creatures, biped notes, `ground_check` / `show_only` helpers. Army cost measured: draw calls follow MeshPart
  count and clones do not batch (54 plate wolves: +1,670 draw calls against +470 for Part wolves), so commons are
  built with `merge=True` (one studs mesh per bone: +950, CPU cost back to the Part wolf's). Phones not measured.
- 2026-12-02 (later): a first batch of creatures built from the skill by one session (most approved; one
  creature rejected five times: cloth / bandage cannot be built from rows of plates and a smooth ribbon was
  rejected too, so cloth is recorded as unsolved). Skill revised from its 33 feedback items: "everything
  connects" rule and from-below checks, animal-specific anatomy and eyes, height / width in the brief, helpers
  `shell` / `ring` / `tuft` / `ribbon`, `merge="keep_smooth"`, `references/surfaces.md` and `archetypes.md`.
  Insect and Flyer walks are published (2026-12-01); the `roblox-classic-rig` skill's table said otherwise and
  was corrected.
- 2026-12-03: the two open creatures of that batch redone from scratch by a fresh session and approved.
  Cloth solved once: whole tilted turns as faceted mitred ribbons, one tone per turn, two diagonal turns
  crossing in an X, smooth, over chunky wool; picked by the owner from three small test pieces. Skill updated:
  `wrap()` helper, cloth and horn-curl recipes, a floor for dark materials (near-black fur went to a blob),
  "show Blender renders before the first upload", test pieces for an unsolved surface.
- 2026-12-03: action animations (attack, summoned, downed) added to Quadruped, Hopper, Biped, Flyer, Insect
  (`actions` table in each `...Anims.luau`: `hit` = time of the hit frame, `hold` = stays on the last frame;
  one-shots at priority Action; published the same day, ids in `assets`). Findings that hold for the next archetype:
  - Animation translations scale with `Model:ScaleTo` (measured: scale 2 = twice the offset), so one action
    fits every size of an archetype.
  - A Downed drop (Body py) depends on where the Body pivot sits above the belly: tune it per archetype on a
    real model and check the lying pose against the floor (a hopper needed +0.3, a quadruped -1.5).
  - In a game, the server announces the attack at the wind-up and applies the damage `hit` seconds later;
    the client then needs no timing of its own and existing hit feedback is not retimed.
  - A creature that plays a rooted one-shot (summoned) must be held still by whoever moves it, or it slides.
  - `ClassicRigAnimator` gained `handle.action(name, hold)` / `stopAction` and plays unpublished actions in
    Studio from `ReplicatedStorage.ClassicRigAnims`. Workflow and rules: [[Creature Action Animations]] (the vault
    copy `Style/ClassicRigAnimator.luau` was updated the same day).
- 2026-12-03: calm idle (`IdleCalm`) and fidgets (`Fidget*`) added to the five game archetypes and published
  (ids in each file's `assets`). Why: an Idle that turns the head left-right all the time is
  annoying on a group (owner). Rule for a new archetype: the looping idle only breathes; looking around and
  other gestures are short one-shots the game plays on a random timer per model (`ClassicRigAnimator`
  `Options.fidgets`, `AnimSet.Calm` / `.Fidgets`), and each idle runs at a slightly different speed. A fidget
  for a set shared by very different bodies (chick and golem) must not need the ground. Owner also wants
  Summoned-type one-shots at about 2 s or more: 1.2 s reads as too short.
- 2026-12-04: skill `roblox-plate-creatures` gained a spec sheet template, a 14-point render review checklist,
  rarity-by-row rules (`references/spec-sheet.md`, `review-checklist.md`, `rarity.md`) and section 10,
  "Director and builder": one session writes an exact sheet, a cheaper model builds it in Blender, the first
  reviews. Tested on two creatures (both passed after one fix round; every fix was a fault of the sheet or a
  design change, none a builder error). Rules kept: state the intent beside every number that could be wrong;
  parts on a voxel shell are placed from the built cells; a sheet that exact costs the director about as much
  as the script, so the saving is the build-look-fix loop only; use it where every surface has an approved
  recipe, keep unsolved surfaces, new body plans, bosses and the rarest row on the designing model.
- 2026-12-06: skill `roblox-plate-creatures` gained `references/playbook.md` (one cheaper session designs,
  builds, uploads, assembles and registers a common-row or "rarer" creature alone; the careful model looks only
  at the end; not yet tested on a creature), `references/brief-template.md` (how to start that session with a
  small context), three worked spec sheets in `examples/sheets/`, and `render_sheet()` in `scripts/plates.py`
  (four views as one PNG on disk). Rules kept: a directing session's cost is the context it carries on every
  call, not the building, so one creature per fresh session with a fixed short reading list; the signature
  feature is written as a ratio of the body and then enlarged 1.3-1.4 x before the first build; where a zone
  has a palette, every creature of it carries the zone's marker material and glow hue; **one .blend per game
  for all its creatures** (flat `<Name>_Parts` collections, all at the origin, told apart by visibility), never
  a new file per zone.

## Related
- [[Visual Style]]
- [[Classic Rigged Models]]: the rules in force
- [[Creature Action Animations]]
