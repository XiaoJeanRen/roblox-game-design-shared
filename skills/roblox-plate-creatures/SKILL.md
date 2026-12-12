---
name: roblox-plate-creatures
description: Build detailed, rigged creatures in the Roblox classic stud look as Blender meshes made of hundreds of small plates (shingled scales, stepped necks and tails, bone, stone slabs, flesh, fur, feathers, chitin, wings, horns, claws, glow), then upload, assemble with a Motor6D skeleton in Roblox Studio and play the shared Idle / Walk animations on them. Works from 6-stud commons to 30-stud bosses, on four legs, two legs, hoppers, flyers and insects. Use this whenever the owner wants a creature, minion, monster, pet, boss or animal that should look as good as the detailed stud animals of popular collect / army games, wants an existing blocky model redesigned because it looks simple, samey, small or "childish", asks for "更有細節 / 更帥 / 更大的生物 / 小兵重新設計 / 照參考圖做一隻 / 用 Blender 做生物 / 骨龍那種品質", or asks to change, recolour, resize or fix a creature made this way - even if they never say "skill". For small simple template animals built from Parts in Studio use roblox-classic-rig; for props and scenery use roblox-props-blender.
---

# Roblox plate creatures (Blender route)

## Requirements

- **Blender MCP** (`execute_blender_code`, `look`), or Blender run headless (`scripts/headless.py`): all modelling.
  Without Blender nothing is built.
- **rat** (the original author's own Open Cloud CLI, not public): the model upload as written (section 5). Without
  it, upload the FBX another way (for example Studio MCP `open_cloud_invoke`, see the vault's
  `Tools/Open Cloud Tools.md`).
- **robloxstudio MCP** (`execute_luau`, playtest tools): assembling the rig in Studio from files served on 127.0.0.1.
- **Roblox_Studio MCP** (`screen_capture`): the Studio checks.
- **The Roblox-Game-Design vault** (`<vault>` = the folder in `ROBLOX_VAULT`) and skill `roblox-classic-rig`: the
  shared animations and the findings notes. The published animation ids in the vault are the original author's
  assets and may not play in a game owned by another creator.
- **node**: `scripts/serve.mjs`.

Settings: `<creature .blend>` = your game's one Blender file for all its creatures (section 3); exports go in
`<creature .blend folder>`, the folder that holds it. Set the environment variable `PLATE_CREATURES_BLEND` to its
file name or path so `scripts/headless.py` refuses any other file. `<project>` = your game's project folder.
`<blender.exe>` = your Blender executable.

"The owner" below means the person you are working for. This shared copy keeps the general method; a team
supplies its own roster, palettes and size bands. Three worked examples are included (`ExampleQuadruped`,
`ExampleBiped`, `ExampleInsect`); creatures named only by their body type below are cases from the original
author's game whose scripts are not included.

**Status (2026-12-11):** the rules here come from more than sixty creatures built with this route, from 6-stud
commons to 40-stud bosses, on every archetype in `references/archetypes.md`, by single sessions and by a director
+ builder pair (section 10). Some were first rejected and then redone from scratch (a wool-and-bandage quadruped
rejected five times for its bandage, a boss that was a thin placeholder); what fixed them is in
`references/surfaces.md` and section 4. **To build one more creature alone, start at `references/playbook.md`**;
the sections below are the general method it points into. The rules in section 2 are the owner's corrections, in
the owner's words where quoted. When a rule fails on your creature, fix the creature, then fix the rule here
(section 9).

Why this route exists: Part / union rigs written at template size cannot carry detail, because one box is a
quarter of the body. The reference creatures the owner likes are covered in many small plates. Here a Python
script builds those plates in Blender; one mesh per bone goes to Studio and gets the place's `Studs` material.
The owner's own words on what they see in the references: lots of detail, a subject that stands out at any
size, a slightly voxel feel, creatures that get bigger as the game goes on.

| What | Where |
|---|---|
| **Playbook: one session designs, builds, uploads, assembles and registers a creature alone** (roster row -> design, conventions with numbers, the usual faults and their fixes, the route after Blender, when to stop) | `references/playbook.md` |
| **Brief for starting such a session with a small context** | `references/brief-template.md` |
| A real spec sheet, with what was changed after its first build | `examples/sheets/ExampleBiped.md`; playbook section 3 |
| Builder, exporter, checks, surface helpers (`start`, `box`, `stick`, `lbox`, `rig.bone`, `rig.piece`, `shell`, `ring`, `tuft`, `ribbon`, `wrap`, `grid_shell`, `top_of` / `side_of` / `front_of` / `back_of`, `report`, `walk_clearance`, `arm_swing`, `ground_check`, `show_only`, `render_sheet`, `export_fbx`) | `scripts/plates.py` (documented in the file) |
| **How each surface was built and what failed** (bone, stone, membrane, fur, wool, flesh, feathers, chitin, bands, horn curls, cloth) | `references/surfaces.md` |
| **A body with more than its archetype has** (extra heads, arms: extra bone chains + an overlay animation) | `references/archetypes.md`, last section |
| **Bones, rest pose and walk of each archetype** | `references/archetypes.md` |
| Studio rig assembly | `scripts/assemble.luau`, served by `scripts/serve.mjs` |
| Studio snippets: assemble, compare scene, walking show, cost measurement | `references/studio.md` |
| Worked examples: read the closest one before writing your own | `examples/`: `ExampleQuadruped` (8-stud bone wolf, merged: connected ribs, spine, shoulder blades, crest, paws), `ExampleBiped` (11-stud skeleton biped holding a sword and a round shield: two different arm functions; built from `examples/sheets/ExampleBiped.md`), `ExampleInsect` (spider, separate pieces: one rigid bone per leg, segment knobs, underside, a skull face on the abdomen's back), `ExampleClothTest` (three test pieces of one surface in one upload), `ExampleStudFrames` (how turned plate groups keep square studs) |
| What approved looks like | `references/img/` (the quadruped and insect examples beside their old Part versions, and a stud test) |
| **What makes a creature look rare, row by row** (size, silhouette parts, glow, materials, merge mode) | `references/rarity.md`: decide the row before the brief |
| **Review checklist for renders** (15 pass / fail checks, how to write fixes) | `references/review-checklist.md` |
| **Spec sheet: one session designs, another builds** | `references/spec-sheet.md`, section 10 |
| Animation sources | skill `roblox-classic-rig` and the vault's `Style/ClassicRigs/<Archetype>Anims.luau` |
| **Attack / summoned / downed / idle fidget animations** (authoring rules, publish, game-side playback, what each archetype already has) | vault `Style/Creature Action Animations.md`: read it before animating a creature |
| An item the player holds (staff, weapon) and player animations | skill `roblox-held-gear` (it builds on this one) |
| Findings and history | vault `<vault>\Style\Classic Rigged Models.md`, "Plate meshes from Blender" |

Read first, once per session: the vault's `AI Guide.md`, `Tools/Studio MCP Know-how.md`, `Tools/Open Cloud Tools.md`,
and the project's own hand-over / design note.

## 1. Agree on the creature before modelling

One question at a time, in the owner's language:

1. **Which creature**, and its reference images if the owner has any. Look at every reference image yourself.
   They are style references for principles: never copy a specific creature from another game.
2. **A design brief**, shown to the owner for a yes before any modelling:
   - **size**: length, **height and width** in studs, next to the player (5 studs tall) and next to the current
     model's three numbers. What "length" means depends on the archetype (`references/archetypes.md`). The old
     Part models are chunky and a plate creature is partly see-through, so one built to the same length reads
     smaller in Studio: this happened three times. Aim a little above the old model's height and width;
   - the one **signature feature** that makes the silhouette (wings, a horn crown, a crest, huge fists, a collar);
   - palette: a dark-to-light ramp within one hue for each material, plus **one** accent colour;
   - each surface and how it will be built (`references/surfaces.md`). A soft surface the file has no approved
     recipe for (a cloak, rope, a banner) gets small test pieces first: section 4;
   - what glows, and what structure it sits in (section 2);
   - the archetype, and the extra bones (jaw, wings, ears).
   If the project's notes disagree about the creature's place in the roster or its size, put both in and let the owner pick.

## 2. Design rules

Each rule is an owner correction or something the owner approved; the examples show each one built.

- **One signature feature, sized to own the silhouette.** First guesses come out timid: a winged boss's wings were
  enlarged 1.45x, the wolf's crest to the height of its head, a small dog's collar and the spider's abdomen were
  all enlarged before they read as the feature. Check the silhouette from 3/4 front, side and 3/4 back; a
  feature that is thin sideways (a comb, a fin) vanishes from the front, so give it width.
- **Everything connects.** The most repeated correction. Ribs run in one piece from a continuous spine to a
  continuous sternum; membrane plates touch their neighbours and hang from the bones; ear rims and other
  stepped stacks overlap step to step; a detail that runs along a stepped stack is one continuous piece, not
  one square per step; anything hanging from a surface starts on that surface. The owner's words for the
  failures: "parts of the wing are separated", "the chest bones are not connected", "the ears are separated",
  "square by square". These show from **below and close up**, which is where the owner looks.
- **The back gets the same detail as the front**, and the underside is not empty. A minion follows the player,
  so the back is what the player sees most; the owner rejected a stone biped with a "big empty back".
- **Limbs need the anatomy of that animal.** Straight stacked boxes are "childish"; a two-stick leg is "lazy".
  Every limb, however small, gets bent segments, a joint knob at each joint, and toes with claws; a big
  creature also gets paired lower bones with a gap and a long foot bone. Use the real animal: a bird has a
  feathered drumstick down to the hock just under the body, then a straight upright scaly shank and long thin
  toes spread wide (three forward, one back); a spider leg is segments with knobs; a dog's hind leg is bent
  back at the hock. The shared walk only needs the hip and knee pivots, so the rest pose may be bent.
- **A front leg hangs from a shoulder, not from the ribs.** Put the shoulder joint in front of and below the
  rib cage, with a stepped shoulder blade on the outside of the front ribs leading down to it; hind legs come
  out of a hip block beside the pelvis.
- **Glow lives inside a structure, in stepped values.** Bare neon lines on a flat face were rejected as "too
  simple", and thin sticks crossing a glowing hole as "random straight lines". Put the glow behind or inside
  something built: a core between ribs, a furnace behind bars in a frame, a gem in a setting with prongs, light
  behind stitch bars in a wound, embers in gaps between slabs, slices between vertebrae. Step it dark accent ->
  light accent -> near-white centre. One accent colour per creature.
- **Eyes are big, and where that animal has them.** A skull-faced creature: about 30 % of the skull's width
  each, in a darker socket, on the skull's front corner so they show from the front and the side. A bird or
  other side-eyed animal: a round stepped eye on the side of the head inside a dark ring that wraps the front
  corner (the front-corner rule on a small bird read as "square glasses").
- **Colours are written darker, warmer and greyer than you want**, for every material: studs plus daylight
  lighten and clean them (a rotten grey-pink became a clean pink pig; a grey fur became dirt). The exception is
  a material meant to be dark: its lightest step must still be a mid value, or the whole surface goes black and
  no plate shows (a near-black fur mantle did). Light tones on top faces and upper plates, dark underneath, a
  little random tone per plate (`ramp(cols, t)`) on hard surfaces; cloth is the opposite, one tone per band.
- **Plate size follows the surface, not a target count** (`references/surfaces.md`). Thin repeated things want
  many small plates placed by loops; mass wants fewer, bigger slabs with studs showing; round soft bodies are
  voxel shells. Approved: a winged boss 891 boxes at 33 studs, a horned boss 840 at 30, a stone biped boss 474 at 26, wolf 318 at 8.6, a hopper
  566 at 7.3. A boss built like a scaled-up common (367 boxes of 1.45-stud cubes at 28 studs) read thin and
  only half passed: a boss gets a boss's plate count.
- **Plates are for hard things.** Anything continuous and soft (cloth, bandage, rope) cannot be built from
  rows of plates. Bandage has a recipe that passed (`wrap()`, the cloth entry in `references/surfaces.md`):
  follow it exactly. Any other soft surface starts with test pieces.
- **Contrast between materials makes the focus.** A horned boss's pale skull and horns read because the front half
  behind them is dark shag and the rear half bare bone; a creature that is one material all over has no focus.
- **Stepped, upright stacks give the voxel look** (neck, tail, snout: each block shifted and a little smaller
  than the last). They need no turning, so they cost no extra meshes.
- **No studs where the real thing is smooth and sharp**: horns, teeth, claws, spikes, eye sockets, beaks.
- Head bigger than anatomy says (1.12-1.3x was added on five creatures).

**Small creatures (under about 12 studs).** The stud texture is fixed at 1 stud, so plates smaller than a stud
show noise: the stud look then comes from the stepped silhouette, and detail from density. Write the creature
**at true size** (`final_scale = 1.0`, every number a real stud), keep a few surfaces 0.5 studs or wider (skull,
snout, rib tops, shoulder blades) where studs still read, and leave out what cannot read (two-joint toes,
knuckle cubes, half the ribs). Exaggerate the signature feature more, not less. If the first Studio capture
reads smaller than the old model, a `final_scale` of 1.08-1.1 is fine.

## 3. Write the creature script

Copy the structure of the closest example. The script lives in the project (for example
`tools/plate-creatures/<Name>.py`); exports and the .blend go in a folder outside git.

**One .blend per game, for all its creatures (owner rule, 2026-12-06).** Every creature of a game
lives in its `<creature .blend>` (a documented setting, see Requirements), exports beside it. Open that
file before building (check `bpy.data.filepath`; if Blender holds unsaved work that is not yours, do not open
or save: ask). Never start a new .blend for a batch: one batch was built in its own file and
had to be merged back. Layout of the file: one collection `<Name>_Parts` per creature directly under the Scene
Collection, in build order, no batch collections; every creature at the origin, told apart by visibility
(`show_only`); shared preview materials `Plate_studs` / `Plate_smooth` / `Plate_neon`; saved with
`bpy.ops.wm.save_mainfile()` when exporting, never "Save As". A creature's script rebuilds only its own
collection, so running it in this file leaves the others alone. Details: `references/playbook.md` section 5.
A new game gets its own single file with the same layout.

```python
exec(open(__import__("os").path.join(__import__("os").environ.get("ROBLOX_SKILLS") or __import__("os").path.expanduser("~/.claude/skills"), "roblox-plate-creatures", "scripts", "plates.py")).read())
start("ExampleQuadruped", final_scale=1.0, merge=True)   # merge: section "Commons" below

BONE = ["241A14", "45352A", "6B573D", "97815A", "C9B88E"]   # dark -> light
def bone(t): return ramp(BONE, t)

rig.bone("Body", V(0, 0, 3))                   # V(x sideways, f forward, z up); the pivot of the bone
box("Body", 0, 0, 3, 1.2, 3.4, 1.2, bone(0.4)) # centre x, f, z, then width, length, height
box("Body", 0.7, 1, 3.2, 0.3, 0.5, 1, bone(0.7), mirror=True)   # both sides of a middle bone
stick("Body", V(0, 0, 3.7), V(0, -0.3, 4.6), 0.15, 0.4, bone(0.8), taper=(0.6, 0.2))   # a dorsal plate
...
objs = rig.build()
report(objs)
```

- **Blender MCP calls do not share Python state.** Each `execute_blender_code` call starts empty. Every call
  is `exec(open(<creature script>).read())` followed, in the same call, by whatever needs the result (`look`
  is a separate tool and sees the scene).
- **A .blend that already holds creatures**: everything is built at the origin, so call
  `show_only("<Name>_Parts")` after building and restore the previous state when you finish. Never delete
  another creature's collection.
- **Bones**: `references/archetypes.md` has the names, parents, rest pose and walk of each archetype; use them
  exactly. Choose a bone by how the part should move in the shared walk (wings on arm bones swing like arms).
  Jaws, wings, tails and big ears are real bones (owner decision: later attack and summon animations key them).
- **Sides**: the creature's left is Blender +x. Build a side bone once inside a function and set `MIR = True`
  for the right side (`leg()`, `wing()`, `arm()` in the examples); bone pivots are given explicitly per side.
- **Three surface kinds**, the `kind` argument: `"studs"` (default), `"smooth"`, `"neon"`. Each kind of each
  bone or piece becomes one mesh, so MeshPart count comes from bones x kinds, not from plates: do not add a
  piece or a kind that only holds one or two boxes if a neighbour can carry them.
- **Commons: `start(name, merge=True)`** (owner decision). A creature that appears in numbers is built with one
  studs mesh per bone; write pieces and smooth kinds as usual, the builder folds them in (11-19 MeshParts on
  the first batch of commons). Frames do not matter on a merged creature. `merge="keep_smooth"` keeps one smooth mesh
  per bone that needs it. Bosses and rares keep `merge=False`. Why, with numbers: section 7.
- **Turned plates need their own piece** (creatures built without `merge`). Studio projects the stud material
  along each MeshPart's own axes, so a plate turned inside a mesh gets cut or skewed studs (clearly at 25-45
  degrees). Give a turned group a frame: `rig.bone(name, pivot, parent, frame=F)` or `rig.piece(name, bone, F)`,
  with `F = frame_of(p0, p1)` for a limb segment (any direction) or a rotation matrix for a wing plane. Inside
  the group, plates are upright in that frame (`lbox`, or `stick(..., base=B)`). Thin sticks and `"smooth"`
  pieces may be turned freely.
- `SC = (origin, k)` enlarges what `box` and `stick` build while it is set (draw a head, then make it 1.2x).
  It does not reach `lbox` or bone pivots: pass those points through `_sc()` yourself (jaw and ear pivots).
- Place anything that sits on a round body from the body's own shape (a function returning the surface point
  for a position), never from guessed coordinates: guessed ones float or sink.
- There is no useful stud preview in Blender: judge shapes and colours in Blender, studs in the Studio capture.

## 4. Check your own work before the owner sees it

1. Run the script, then `look` with `mode="angles"`, `shading="material"`: 3/4 front, side, 3/4 back, straight
   back, **from below**, and close-ups of the face from the front, of each kind of limb, and of every place two
   things join.
2. Compare with the references and with section 2, critically, in this order: silhouette and signature
   feature; mass (as wide and tall as the old model?); connections (does every chain touch end to end, seen
   from below?); where each leg meets the body; limbs (that animal's anatomy?); the back and the underside;
   glow (inside a structure?); eyes; value range. Most first builds are too thin, too uniform in colour, too
   small in the signature feature, and unconnected or empty where a beauty shot does not look.
3. `report(objs)`: length, **height and width** against the brief and the old model, `ground` within 0.05 of 0
   (a flyer hovers), triangles and mesh count.
4. Walk checks, with the archetype's swing angles (`references/archetypes.md`):
   - four legs: `walk_clearance(objs, [front leg pieces], [hind leg pieces])` for **both** sides. A hind foot
     reaches the front leg (the owner saw it clip on a winged boss): put the hind legs on a wider track, or narrow
     the paws, until both sides print `clear`.
   - any foot: `ground_check(objs, [leg pieces], angles)`; positive angles swing the foot back (Biped:
     `(-30, 30)`, Quadruped: `(-28, 28)`). A long foot swung back dips its toe; shorten it. Dips up to about
     2 % of the creature's size were accepted.
   Both checks swing only the hip, so they do not replace watching the walk.
5. Fix, rebuild, look again. Show the owner only what you would defend against the references.
6. **Show the owner the Blender renders with the brief's numbers and get a yes before the first upload**
   (`render_sheet(objs, path)` saves the four standard views as one PNG on disk; a session working from
   `references/playbook.md` uploads when its brief authorises it instead). Both
   redone creatures were approved with one or two uploads this way, and the one correction ("the horns feel
   stuck into the body") cost none; the creature built upload-first took five.

**An unsolved surface gets test pieces before the creature.** When a surface has no approved recipe, or its
recipe just failed, build two or three small pieces of one body section (about 3 studs) that differ in
approach, in one rig with one bone each (`examples/ExampleClothTest.py`), upload once, put them in Studio beside an
approved creature, and let the owner pick. To `look` at one piece or one part at a time, hide the others'
objects for that call; `build()` recreates them visible on the next run.

## 5. Export, upload, assemble

Uploads publish to Roblox and cannot be deleted, and every upload is a new asset id. So finish section 4 first,
upload only the creature the owner asked for, and keep the ids in the project note. Approved creatures took one
to three uploads each; the rejected one took five.

1. Blender, **one call**: `exec(open(r"<creature script>").read()); export_fbx(objs, r"<exports>\<Name>_v1.fbx");
   bpy.ops.wm.save_mainfile()`. It writes the FBX and a `.json` manifest beside it. **One creature per call**:
   the export only sees the visible collection, so a second creature exported in the same call gives a 4 KB
   FBX with no mesh. Check the file size before uploading.
2. Upload (about 10 s): `rat --json asset upload --path <fbx> --type Model --name "<Name> v1" --description
   "<...>" --creator group:<group that owns the game>`. Never read or print Rat's credentials.
3. Serve the manifest: `node <skill>/scripts/serve.mjs <exports folder>` in the background (port 34912).
4. Studio, with the **robloxstudio** MCP `execute_luau` (it can reach 127.0.0.1): the assemble snippet in
   `references/studio.md`. It returns MeshPart count, triangles and warnings; a size warning means the import
   turned a mesh, so stop and look. Build into the folder the owner named for this work, not over existing
   models, and only in the place the owner already has open.

The result is a Model with `RootPart`, one MeshPart per bone named after it (extra pieces welded under it),
Motor6Ds named after the bones, an `AnimationController`, the black `Outline` Highlight and the `Archetype`
attribute: the same contract as a `roblox-classic-rig` model, so game code that handles those handles this.

## 6. Check in Studio, then the owner judges

- See what Studio is doing (`get_connected_instances`) at the start **and again right before the first
  capture** (the owner or another session can start a playtest in between): if a playtest is running that you did not start,
  edit-mode captures show its client instead of the edit scene. Build the scene in edit mode anyway and capture
  once the playtest has stopped; do not stop someone else's playtest without asking.
- Captures: Roblox_Studio `screen_capture` with a camera position and look-at, **one call at a time** (two in
  one message hang for minutes). A capture taken right after assembly can miss whole meshes that are still
  loading: wait a few seconds or take it again before judging. Put the creature beside the current version and
  a player-sized dummy, spaced by the creature's own length (`references/studio.md`). The edit-mode sun comes
  from the front, so a back view is backlit: judge the back's shapes there and its colours from the side.
- Motion: a walking show in a playtest (`references/studio.md`): a few of the new creature moving in a circle
  next to the old one. A contact sheet (`capture_screenshot` with `frames`, `grid`) samples about 0.9 s apart,
  so it shows poses, not motion: use it to confirm the limbs move and nothing is detached, then ask the owner
  to look in Studio. Say plainly what you did not check (foot sliding, phones).
- The owner's corrections were all things a beauty shot hides: limbs, joins, clipping in the walk, the back,
  the underside, eyes from the front. Show those views yourself before asking.
- **Clean up** when the owner has judged: stop the playtest you started, stop `serve.mjs`, restore the .blend's
  collections, and write down what you left in the place (show scenes in Workspace must go before publishing).

## 7. Engine facts behind this route (tested 2026-12-02)

- Vertex colours work on a MeshPart together with a MaterialVariant. The mesh carries the whole palette,
  `MeshPart.Color` stays white and multiplies on top: a single-colour variant (gold) is one `Color` per
  MeshPart and keeps the value range of the plates.
- A SurfaceAppearance ignored the vertex colours, so the stud-texture-by-UV route would need one MeshPart per
  colour. Not used.
- Roblox bakes object rotation into the mesh: MeshParts arrive at orientation 0. That is why `export_fbx`
  writes each piece in its own frame and `assemble.luau` turns it back from the manifest.
- Import mapping: Roblox x = -Blender x, y = Blender z, z = Blender y, 1 unit = 1 stud; each MeshPart is centred
  on its own bounding box.
- `Model:ScaleTo` keeps studs 1 stud wide: a bigger copy shows more, finer studs.
- **Draw calls follow MeshPart count, and clones do not batch.** Measured in a playtest on the owner's PC, 54
  walking wolves (six players x nine minions), increases over the empty view: old Part wolf (13 parts) +470
  draw calls / CPU +2.6 ms; plate wolf with separate pieces (29 MeshParts) +1,670 / +7.2 ms; the same wolf
  merged (16 MeshParts) +950 / +2.9 ms. All 60 fps on that PC, the unmerged one with almost no frame budget
  left. Nine of any kind make no visible difference. Triangles are the same merged or not (about 2.5x the old
  wolf's). That is why commons are merged and only bosses and rares keep separate pieces (27-44 MeshParts).
  **Phones were not measured** (Studio cannot emulate a phone's GPU; it needs a real device).

## 8. What a new creature touches in a game

Building the model changes nothing in the game. Before a plate creature replaces an old one, list for the
owner (do not fix unasked) everything sized for the old creatures: formation spacing, pads or seats, reach and
spacing derived from the model's footprint, boss or size multipliers (a 28-stud boss model times a boss scale
of 2.5 is 70 studs), leash distances, arenas, camera shots, name / health bar heights, and any tint code that
only handles UnionOperations (mesh creatures need the same tint on MeshParts). Other sessions may own those
files.

Learned putting eleven of them into a game (2026-12-03):
- A boss is modelled at boss size, but the same species may also be a small minion. Store the template at the
  small size with `Model:ScaleTo` and let the game's boss multiplier bring the enemy back to the model's size:
  no extra code path, as long as the game measures the template as it stands and scales clones relative to it.
- A tint on a MeshPart multiplies over the vertex colours, so it always darkens: a dark tint needs lifting, and
  the owner should see each variant colour on a mesh creature.
- Space a formation by the creatures' longest ground side, not by a constant; `GetBoundingBox` gives it.
- Keep the old models in a backup folder under the same names until the owner has played with the new ones.

## 9. Log back

- A rule that will hold for the next creature: edit this skill (replace or merge, do not stack exceptions) and
  add a dated line to the vault note's changelog. A new surface, or a new way a surface failed: its entry in
  `references/surfaces.md`, with the owner's words.
- A helper you wrote that the next creature would write again: move it into `scripts/plates.py`.
- One project's sizes, ids, decisions and captures: that project's own note.
- A finished creature the owner approved and that shows something new: add its script to `examples/` and its
  line to the table at the top.
- If you are testing this skill rather than only using it, keep a list of every place it was wrong, unclear
  or made you guess, with what you did instead: that list is how the rules above were written.

## 10. Director and builder (one session designs, another builds)

Since 2026-12-06 there is a third way for slots 1-5 on known body types and surfaces: **one cheaper session does
all of it alone** from `references/playbook.md`, started with `references/brief-template.md`, and the careful
model only looks at the result at the end. Why: a directing session carried about 218K tokens of context
through 135 calls for one row of four, more than the four builders together; the cost was the context, not the
building. The split below stays the route for whatever the playbook's section 9 stops on.

For when the model that designs best is too costly to build every creature. The director writes a spec sheet,
a builder session builds it in Blender from the sheet and this skill only, the director reviews the renders.

1. **Director**: pick the rarity row (`references/rarity.md`), agree the brief with the owner (section 1), then
   write the sheet (`references/spec-sheet.md`). The sheet carries every taste decision as a number.
2. **Builder**: reads SKILL.md, `references/surfaces.md`, `references/archetypes.md`, the example the sheet
   names, then the sheet. Writes the creature script, runs section 4's checks, looks at its own renders with
   `references/review-checklist.md`, fixes what fails, and reports numbers plus every deviation and every guess.
   It does not upload, export, save over other creatures or touch Studio.
3. **Director**: takes its own views (never trusts the description), runs the checklist, sends numbered fixes
   with numbers. At most two rounds; then the director finishes the creature itself and writes the cause here.
4. One Blender is shared, but **only running the script and looking need it; writing the script does not**.
   Measured on one batch (2026-12-06): a builder spent 5-9 minutes on a common and 16-22 on a boss or one of the two rarest
   creature, of which Blender calls were 1-4 minutes; the rest was the model writing a 30K-120K-token script.
   So for a batch, start the builders **at the same time**: each reads and writes its whole script first, with
   its own collection name (`<Creature>_Parts`) and its own script file, and touches no other object. Blender
   use is taken in turns: a builder runs its script and takes its looks in as few calls as it can, then lets
   the next one in; a builder that finds Blender busy (another collection being built, or the director's
   word) goes on editing and tries again. The director writes all the sheets before starting the builders,
   does not use Blender while any builder is in its run-and-look turn, and reviews each creature as its
   builder reports rather than waiting for the batch. If two builders ever change the same scene data, go back
   to one at a time and write the cause here. **Tried 2026-12-06 (a row of four, four Opus
   builders): keep it, and drop the turn-taking by building headless.** Each builder ran its script in its own
   background Blender process (`scripts/headless.py`, playbook section 5, save 0): zero collisions, no waiting.
   Only the director's save-and-export runs are one at a time. A builder's brief must give: the exact command
   line, "never use the Blender MCP", "save 0, export -", tile 512, one PNG per build read once. Each builder
   needed 4 to 7 builds including one fix round; every fix was a sheet or design fault (playbook rows 32-40),
   none a builder error. The director reviews each as it reports.
   **What kept the director's context small on the next row of four (2026-12-06), and what did not:** the
   director read the skill files, one earlier sheet and the animation set's header, wrote four sheets, and
   after that looked at one 1024-pixel render sheet per creature per round (10 images in all) and one Studio
   line-up; builders' reports were capped at 35 to 40 lines; Studio assembly, the animation set and the
   playtest filming each went to one subagent that reported lines and file paths. That playtest subagent cost
   about 150 calls for four creatures, one small step per call; since 2026-12-07 the check is a script in the original project (not included; what it checks is in
   playbook section 7 step 9): about ten calls for a row, small enough to run in
   the director's own context. Costs: (a) the four sheets
   are the director's output and cannot be delegated; (b) at tile 512 the default views frame a 40-stud boss
   at a third of the tile, too small to judge its ground parts: ask big creatures for a second sheet of
   close views; (c) four builders started together ran into the account's usage limit together and all four
   stopped mid-build: their work was kept and a `SendMessage` resumed each, but start a batch only with
   usage to spare. Every fix in the fix rounds was again the sheet's (playbook rows 41 to 50).
5. The owner sees the renders before the first upload, as always (section 4, step 6).

What the first test showed (2026-12-04: a 11-stud flesh common and a 13-stud bone rare through the pipeline,
a flyer built by the director as the control; the owner passed all three from unlabelled renders):
- **The builder does not fail on taste when the sheet leaves none.** Both builds passed after one fix round, and
  every fix was a fault of the sheet or a design change by the director (a timid signature feature, a plain
  head), none a builder error. The builder also caught the sheet's own mistakes (buried or floating parts, a
  wrong rotation sign, a pose not in the numbers) and fixed them correctly from the stated intent: so **state
  the intent beside every number that could be wrong** ("outer end higher", "touches the joint ball").
- **A sheet that exact is most of the work.** Writing it cost the director about as much as writing the script;
  what the builder takes over is the build-look-fix loop (3-6 builds, 20-45 tool calls, each with images).
  The saving is real on creatures that need many loops and small on ones that come out right the first time.
- **The director's "timid first guess" survives the sheet.** The signature feature still had to grow by 1.4 x
  and the head by 1.18 x after the first render: write the signature feature 1.3-1.4 x bigger than feels right
  in the sheet, and the head at 1.15-1.2 x, before the builder starts.
- **Use it for** creatures whose every surface has an approved recipe and whose archetype has an example
  (commons and the "rarer" row). **Keep on the director**: any unsolved surface (test pieces need taste), new
  body plans, bosses, and the rarest row, where the design changes while it is being built.
- **Second run (2026-12-04, a weapon-and-shield skeleton biped):** four builds, fourteen reported guesses, no
  builder error; the review's five fixes were again all faults of the sheet (eyes, a ramp, limb and blade
  thickness), small enough that the director made them directly instead of a fix round. Held items were the
  gap: the sheet rules for them are in `references/spec-sheet.md`.
- Sheet-writing faults found so far: `references/spec-sheet.md`, last section.
