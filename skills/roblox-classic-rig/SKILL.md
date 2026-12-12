---
name: roblox-classic-rig
description: Build rigged, animation-ready models in the Roblox "classic stud" look (blocky animals, creatures, monsters, robots, characters made of boxes with the square stud texture, flat colours and a black outline, like the pets in collect / tycoon games) straight in Roblox Studio through Studio MCP, from a reference image or a description. The model is written as a short parameter file, a script turns it into Parts / unions with a Motor6D skeleton, and animals of the same body type share one set of animations. Use whenever the owner wants a blocky / stud / classic style animal, pet, creature, NPC or other model that must move or be animated ("做一隻牛 / 動物 / 寵物 / 怪物 / 機器人", "Classic 風格的模型", "積木風格的動物", "要可以 Rigging / 動畫", "照這張圖做一隻", a batch of pets for a game), wants to change or fix such a model, add a new body type, or make or publish its walk / idle animations - even if they never say "skill". Not for scenery and buildings in this look (see the vault's Classic Stud Style note) and not for smooth Blender meshes (roblox-props-blender).
---

# Roblox Classic Rig

## Requirements

- **The Roblox-Game-Design vault** (`<vault>` below = the folder in the environment variable `ROBLOX_VAULT`): the
  compiler, templates, animations and example models are read from its `Style/` folder. Without it nothing builds.
- **robloxstudio MCP** (`execute_luau`, `export_rbxm`): builds the model in Studio from files served on 127.0.0.1.
- **Roblox_Studio MCP** (`screen_capture`): the checks by screenshot.
- **node**: `scripts/rig_serve.mjs` (needs `ROBLOX_VAULT`, or `CLASSIC_RIG_STYLE_DIR` pointing at the vault's
  `Style` folder).
- **rat** (the original author's own Open Cloud CLI, not public) or Studio MCP `open_cloud_invoke`: only for
  publishing animations (section 5). The published animation ids in the vault are the original author's assets
  (see each `...Anims.luau` file's `assets`): they may not play in a game owned by another creator, so
  re-publish the animations under your own creator.

"The owner" below means the person you are working for.

A blocky stud-style model is described by a short Luau file, not placed by hand. A compiler script builds it in
Studio in well under a second (boxes → one union per bone and material → Motor6D skeleton → outline), so the loop
is: edit numbers, build, look at one screenshot. Models of one body type (archetype) share bone names, so they
share animations.

Everything lives in the owner's vault, `<vault>` (the folder in `ROBLOX_VAULT`; notes in English; read
`AI Guide.md` first if you have not this session):

| What | Where |
|---|---|
| Findings, test history, style rules, open questions | `Style/Classic Rigged Models.md` |
| Compiler (`R.build`, `R.resolve`, `R.zscan`, `R.preview`, `R.rest`, `R.keyframeSequence`) | `Style/ClassicRig.luau` (part fields documented at the top) |
| Archetype templates (parameters documented at the top of each) | `Style/ClassicRigs/Quadruped.luau`, `Biped.luau`, `Hopper.luau`, `Swimmer.luau`, `Crawler.luau`, `Insect.luau`, `Flyer.luau` |
| Shared animations + published asset ids | `Style/ClassicRigs/QuadrupedAnims.luau`, `BipedAnims.luau`, `HopperAnims.luau`, `InsectAnims.luau`, `FlyerAnims.luau` (published; Insect and Flyer since 2026-12-01, see each file's `assets`); `SwimmerAnims.luau`, `CrawlerAnims.luau` (not published) |
| Animal library (many finished animals, grid layout, rebuild) | `Style/ClassicRigs/Animals/` (`_lib.luau`, `_index.luau`, `_rebuild.luau`); steps in `Style/Classic Rigged Models.md`, "How one animal is made (library workflow, from the 2026-11-27 batch)" |
| Game-side module (Idle / Walk switching in a running game) | `Style/ClassicRigAnimator.luau` |
| Example models to copy from | `Style/ClassicRigs/` Horse, Zebra, Cow, Pig, Elephant (extra bones), PurpleCat (giant, wedges, paws, neon eyes) (quadruped); Chicken, Penguin, TRex, Robot (biped); Frog, Rabbit, Squirrel (hopper); Giraffe (full spec, no template) |
| Reference screenshots of the look | `Attachments/style-ref/classic-animal-ref-01..08` |

The vault is the single copy of the code and the rules. This skill is the route through it plus one script. Read
`Style/Classic Rigged Models.md` "How to make a new model today" before the first build of a session, and
`Tools/Studio MCP Know-how.md` before taking screenshots.

## 1. Read the reference before writing numbers

Look at the reference (image or description) and write down, in this order. When the model is small or crowded
in the picture, crop and enlarge that area first (any image tool) and read the crop.

1. **Archetype**: how does it stand? Four straight legs → Quadruped. Two legs (upright or leaning body, with or
   without arms / wings / tail) → Biped. Sitting on folded hind legs and moving by hops (frog, rabbit, squirrel)
   → Hopper. Floating level with fins and no legs (fish, shark, whale) → Swimmer. A chain of segments on the
   ground (snake, caterpillar, worm) → Crawler. A low body on six or eight angled legs (ant, beetle, spider,
   crab, scorpion) → Insect. In the air with spread wings (bat, butterfly, bird in flight) → Flyer. Anything else
   has no template: write a full spec like `Giraffe.luau`, or add an archetype (section 6). Say which one you
   picked. Finished animals of every archetype to copy from are in `Style/ClassicRigs/Animals/`.
2. **Build**: leg length against body height, body length against height, how the head is carried (high on a long
   neck, or sitting right on the front of the body), head size. This look is stocky: thick legs, big heads, short
   bodies. A first guess from the animal's name comes out too thin, so take the proportions from the picture.
3. **Size**: count the studs across the body in the reference (or across any part you can see whole, such as the
   head, when the body is hidden; giants of 30-40 studs are normal in these games). One stud = one Roblox stud, so that count is the
   real size; `scale` sets it. Most reference animals are only 3-6 studs long. With no image, aim for a body
   3-6 studs long (up to about 8 for something meant to be big) unless the owner gives a size: models written at
   template numbers and left at `scale = 1` or more come out twice the size of the pets in the references.
4. **Colours**: usually 2-4 flat colours. Sample them from the image. The stud texture and daylight render a
   colour lighter and cooler than its hex (a mid grey comes out pale blue), so pick greys and dark colours a
   clear step darker and warmer than the target and check them in the first capture.
5. **Features**: eyes, nose, ears, horns, mane, markings, accessories, and which surfaces have no studs.

## 2. Write the model file

Copy the closest example and change it. A template model has three parts:

```lua
return {
	archetype = "Quadruped", name = "Cow", scale = 1.2,
	palette = { base = "DCEAFA", black = "141B2B", pink = "F2C4E0" },
	-- proportions: the template turns these into every bone, pivot and main box
	body = { len = 4.2, w = 2.5, h = 2.6 },
	leg = { len = 2.4, thick = 1.0, hoofH = 0.5, sock = { h = 0.9, color = "black" } },
	neck = { len = 1.4, w = 1.9, d = 1.9, angle = 60, at = 0.2 },
	head = { w = 2.3, h = 2.1, len = 1.8, muzzle = { w = 2.0, h = 1.2, len = 0.9, v = -0.25 } },
	tail = { len = 2.2, thick = 0.3, angle = 12 },
	-- features: placed on a face of a named box, so they follow when proportions change
	add = {
		Head = {
			{ "box", { 0.55, 0.7, 0.1 }, on = "skull", face = "front", uv = { 0.5, 0.6 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.18, 0.18, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
		},
	},
}
```

- **Proportions** go in the template parameters. Each template lists its parameters and the host names (`body`,
  `neck`, `skull`, `muzzle`, `leg`, ...) in the comment at its top; read that comment instead of guessing.
- **Features** go in `add.<Bone>` with `on = "<host>", face = "front|back|top|bottom|right|left", uv = {u, v}`
  (-1..1 across the face) and `size = {width, height, thickness}`. `sink` is how deep it sits in the host (0.05
  default; half the thickness for a spike that should poke out as a triangle; negative to float off the face).
  `mirror = true` makes the other side; inside `add.Leg*`, `add.Shin*`, `add.Arm` it is ignored, because
  those bones are already built once per side. Width runs along u and height along v (on side faces u is
  forward; on top and bottom faces v is forward). `rot = {x, y, z}` turns the part about its own centre in the
  host's axes and replaces `spin`; a part turned that way usually needs more `sink` to stay attached. Prefer
  `on` over raw coordinates: a feature with coordinates has to be rewritten every time a proportion changes.
- **The palette** needs every colour key the file uses; an unknown key stops the build with its name.
- **Extra moving parts** (trunk, big ears, wings on a quadruped, antennae): give them their own bone in
  `extraBones`, attached to a host of an unmirrored bone with the same `on` syntax, pivot included:

  ```lua
  extraBones = {
  	{ name = "Trunk", parent = "Head", pivot = { on = "skull", face = "front", uv = { 0, -0.3 } }, parts = {
  		{ "box", { 1.2, 1.5, 1.0 }, on = "skull", face = "front", uv = { 0, -0.3 }, sink = 0.1, color = "base", name = "trunk1" },
  		{ "box", { 1.0, 0.85, 1.3 }, on = "trunk1", face = "bottom", uv = { 0, 0.15 }, color = "base" },
  	} },
  	{ name = "Ear", parent = "Head", mirror = true, pivot = { on = "skull", face = "right", uv = { 0, 0 } }, parts = { ... } },
  },
  ```

  They are real joints (`R.pose(model, { Trunk = { 35, 0, 0 } })` checks one in edit mode; `R.pose(model, nil)`
  resets), but the shared animations only move them once the archetype's animation file has keys for those bone
  names. Parts that never need to move on their own (tusks, horns) stay in `add.Head`. Example: `Elephant.luau`.
- The file is Luau, so repeated features (stripes, spikes, teeth) are a loop that fills `add`.
- **Materials**: body masses use the default stud material. Look at where the reference has no studs (usually
  eyes, mouths, horns, claws, bells, often noses) and give those `mat = "smooth"`: it does more for the likeness
  than any other single choice. Where the reference shows studs on a detail, keep them. `mat = "neon"` for
  glowing bits.
- **Markings** (patches, stripes, belly panels) are thin boxes (0.14 thick, `sink = 0.07`) on the body faces.
- **Shape the limbs, neck and tail** (owner feedback 2026-11-27: plain box limbs look stiff and odd). The
  templates have optional shaping: tapered legs whose wide top lies on the body side, tilted and bent legs, a
  belly that rises toward the rear, a tapered neck or a neck chain, a tail in several curling pieces, a tapered
  muzzle (`leg.shape`, `leg.hind.hock`, `body.tuck`, `neck.taper`, `neck.angles`, `tail.segments`,
  `head.muzzle.taper`: see the "Shaping" block at the top of `Quadruped.luau` and `Biped.luau`). Any box can also
  take `taper = { a, b, axis = "-y" }`. Old and shaped versions to compare: `Style/ClassicRigs/ShapeTests/`. The
  look is still being tuned with the owner (vault note, "Shaping pass"): use it for new models, do not rebuild
  library animals with it unless asked.
- **Triangles** (mane spikes, fur, back spikes): a thin box turned 45° and sunk by half its thickness, so half
  of it pokes out. Turn it about the axis you will look along: `rot = {45, 0, 0}` reads as a triangle from the
  side, `rot = {0, 0, 45}` from the front.
- **Slopes and tall triangles** (sloped head top, pointed ears, snout ramps) use `"wedge"`. On a top face a wedge
  is a roof piece: size `{width, depth, height}`, low edge toward the front, and `spin` turns it (`-90` puts
  the low edge on the +X side, `180` at the back). Two wedges back to back make an upright triangle. A
  `"corner"` wedge is not mirror-symmetric, so `mirror` gives the wrong corner: write left and right separately.
  A new wedge orientation is worth one throwaway test build. Example: `PurpleCat.luau` (hipped head, ears, nose).
- `bevel = 0.12` (0.14 on a bigger model) chamfers the main boxes, tapered ones included. Owner decision
  2026-11-27: it is the standard for shaped models, because the references chamfer every edge and it shows at
  normal viewing distance. It costs about 2.5× the build time (still under a second). Plain-box library animals
  stay without it until the owner asks.
- Where the file lives: a model for a game goes in that project (an unsynced folder such as `tools/classic-rigs/`);
  a new example or a test goes in the vault's `Style/ClassicRigs/`.

## 3. Build in Studio

Build in the Studio window the owner already has open. In a sandbox place (a test place of your own), test builds
go under `Workspace.RigLab` in a folder of their own. In a game place, ask where the models should go before the
first build (usually a folder in ReplicatedStorage or ServerStorage).

1. Start the file server in the background (stop it when done). The script path is relative to this skill:

   ```
   node scripts/rig_serve.mjs [projectModelDir] [port]
   ```

   It serves the vault's `Style/` folder, with `ClassicRigs/<Name>.luau` looked up in `projectModelDir` first.
2. Run the build with the **robloxstudio** MCP `execute_luau` (the Roblox_Studio MCP blocks HTTP to 127.0.0.1 on
   published places):

   ```lua
   local H = game:GetService("HttpService")
   local function load(f) return loadstring(H:GetAsync("http://127.0.0.1:34911/" .. f .. "?t=" .. os.clock(), true))() end
   local R = load("ClassicRig.luau")
   local folder = workspace.RigLab:FindFirstChild("MyTest") or Instance.new("Folder")
   folder.Name, folder.Parent = "MyTest", workspace.RigLab
   local old = folder:FindFirstChild("Cow")
   local pos = old and (old:GetPivot().Position * Vector3.new(1, 0, 1)) or R.nextSpot(folder, 12) or Vector3.new(X, 0, Z) -- 12 = expected longest side; X, Z: a clear patch you checked
   if old then old:Destroy() end
   local spec = R.resolve(load("ClassicRigs/Cow.luau"), load)
   local model, stats = R.build(spec, CFrame.new(pos) * CFrame.Angles(0, math.rad(55), 0), { parent = folder })
   local hits = R.zscan(stats.boxes)
   local _, size = model:GetBoundingBox()
   return ("parts=%d csg=%d size=%s at=%s warnings=[%s] zscan=[%s]"):format(stats.baseParts, stats.csg, tostring(size), tostring(pos), table.concat(stats.warnings, "; "), table.concat(hits, "; "))
   ```

   The origin is the point on the ground under the model. `R.nextSpot(folder, room)` gives a free place beside what the
   folder already holds (`room` = the longest side you expect, so a giant does not land inside its neighbour); for a brand-new folder pick a clear patch of baseplate yourself (check that nothing in
   Workspace is within ~15 studs). A rebuild reuses the old position. Do not JSON-encode `stats` (it holds
   CFrames).
3. Fix every warning. A warning that the `Studs` MaterialVariant is missing means this place's MaterialService does
   not have it yet: copy it from the sandbox place (ask before adding it to a game place).

## 4. Check, in this order

One screenshot per round (Roblox_Studio `screen_capture` with a camera position and look-at; a black frame means
the Studio window is minimized: restore it and bring it to the front). Camera: 0.9-1.3 × the model's longest
side away (closer when judging the face), 30-45° off the model's front, a little above its head, looking at its middle. With the 55° yaw of
the build snippet that is roughly (x - 0.25 d, 1.2 × height, z - d) for a distance d. A single 3/4 view hides the
back and the far side: once the front is right, `R.turnaround(model, { 90, 180 }, spacing)` puts turned copies
in a row for one capture of side and back (destroy the copies afterwards). Fix one layer before looking at the next, because each layer
moves the ones after it:

1. **Silhouette and proportions** against the reference. Most first builds fail here (neck too long, legs too
   thin, head too small).
2. **Face layout**: eyes clear of the snout, features not hidden behind each other, readable from the front.
3. **Materials and colours**: smooth where the reference is smooth, colours apart enough to read in daylight.
4. **`R.zscan`** (boxes only: wedges and round parts are not scanned, check those by eye) must report no `ZFIGHT` line (two bones sharing a face plane: it flickers in game and does not
   show in a still). Change one of the two sizes by 0.06-0.1. A `union-colour` line means two colours of one bone
   share a plane: make one stand 0.04 prouder. A hit between faces buried inside another box is a false alarm.
5. **Motion**: `R.preview(model, game.ReplicatedStorage.ClassicRigAnims.QuadrupedWalk, 0)` freezes the walk at its
   widest stride for a screenshot (try 0.2 for the knee bend); `R.rest(model)` puts it back. If the sequences are
   not in the place yet, build them: `R.keyframeSequence(A.anims.Walk, "QuadrupedWalk", A.hierarchy)` for each
   animation of `A = load("ClassicRigs/QuadrupedAnims.luau")`, parented to a `ClassicRigAnims` folder in
   ReplicatedStorage. Legs must swing about the hip without leaving the body; knees fold backward.
   To judge a whole motion (a new or changed animation), `R.strip(model, sequence, { 0.1, 0.2, 0.33, 0.46, 0.58 }, spacing)`
   lines up copies frozen at those times along the model's forward axis: one capture from the side shows the
   sequence (destroy the copies afterwards). A moving loop must show the feet leaving and meeting the ground.

Show the owner the capture next to the reference, say which round it is and what still differs. They judge the
look; the scan and the build log are yours to keep clean.

## 5. Animations in a game

**Anything beyond Walk / Idle (attack, summoned, downed, a calmer idle, fidgets, playing them from game code):
read the vault note `Style/Creature Action Animations.md` first.** It has the authoring rules, the preview and
publish steps, the `ClassicRigAnimator` action API and what is already published per archetype.

- Animations are keyframe tables in the archetype's `...Anims.luau`. Bone names and the parent → child chain must
  match the model exactly, or that bone silently gets no pose. Optional leaf bones (knees, arms, jaw, tail) are
  skipped when a model lacks them, so add new bones as leaves, never in the middle of a chain.
- A Quadruped with splayed legs (`leg.shape.splay`: crocodile, lizard, turtle) gets Archetype `QuadrupedS` and
  the sprawl walk `WalkS` (sequence `QuadrupedSWalk`; not published yet), because the normal walk throws
  sideways legs off the ground. A Biped with `gait = "hop"` (kangaroo) gets Archetype `BipedH` and the hop
  `WalkH` (sequence `BipedHWalk`; not published yet). Check the Walk whenever a leg's rest pose or foot length
  leaves the template default.
- A model plays an archetype's animations only if its rest pose is that archetype's (standing, legs straight
  down, or sitting for a hopper). That is why the sitting frog is not a quadruped.
- In Studio, `R.preview` plays a sequence through a temporary id that does not work in a published game. A game
  needs published assets: the ids are in the `assets` table of each `...Anims.luau` (Walk and Idle of all three
  archetypes are published). Play them from the server Animator of the model's `AnimationController`.
- Game code: copy `Style/ClassicRigAnimator.luau` into the project as a ModuleScript (it has no dependencies).
  `Rig.attach(model)` plays Idle, switches to Walk when the model's RootPart moves and matches the walk speed to
  the stride; `Rig.naturalSpeed(model)` is a good wander speed for that animal. It picks the animation set from
  the model's `Archetype` attribute, which `R.build` sets on template models. Its `Sets` table holds the
  published ids of all three archetypes: update it when an animation is re-published or an archetype is added. It is a prototype: the vault
  note "Game-side module" lists what has not been checked (many models, client-side playback, foot sliding).
- Publishing uploads to Roblox and cannot be undone, so do it only when the owner asks: export one
  KeyframeSequence per `.rbxm` (robloxstudio `export_rbxm`), upload as asset type Animation under the creator that
  owns the game, write the new id into `assets`. Tool choice and the Rat command: vault `Tools/Open Cloud Tools.md`.
- Variants cost nothing: `Model:ScaleTo` for big versions (animations still fit, more studs show), and
  `UsePartColor = true` + one `Color` on every union for a gold / single-colour version.

## 6. A model that fits no template, or a new archetype

- One-off shape: write a full spec (bones with pivots and parts in model coordinates: ground y = 0, front -Z,
  +X = right), as in `Giraffe.luau`. The part fields are documented at the top of `ClassicRig.luau`. It builds and
  rigs the same way but has no shared animations.
- A body type that will be reused (flyer, fish, snake...): copy `Biped.luau` and `BipedAnims.luau`, keep the same
  structure (fixed bone names, a rest pose, optional leaf bones, named hosts, a `bevel`-free default), build two
  or three different models with it to prove the parameters, then register it in the vault note's archetype table.

## 7. Log back to the vault

- A rule that will hold for the next model (a proportion rule, an engine fact, a check) → `Style/Classic Rigged
  Models.md`, replacing or merging an old line rather than stacking exceptions, plus a dated changelog line.
- A compiler or template change → edit the file in `Style/` (it is the master copy) and note it in the changelog.
- One game's models, positions and decisions → that project's own note, not the style note.
- A single odd failure → leave it out or mark it "seen once".

## Talking to the owner

Chat in the owner's language, and follow their global output rules. Show a capture rather
than describing the result. One question at a time when a decision is theirs (which reference, where models go in
a game place, whether to publish an animation).
