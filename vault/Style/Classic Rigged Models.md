---
type: research
status: rules in use (spec-built rigs for template animals; plate meshes for detailed creatures). History in Classic Rigged Models Archive
updated: 2026-12-12
---

# Classic Rigged Models

Research note: how to produce **rigged** models (animals first, other themes later) in the Roblox classic stud look,
fast and by AI. Scenes and buildings in this look: [[Classic Stud Style]]. It holds the rules
in use and the findings behind them; the test history is in the archive (below).

Skill: `roblox-classic-rig` (`%USERPROFILE%\.claude\skills\roblox-classic-rig`) is the step-by-step route for
making a model with these files; this note keeps the findings, the rules and the history behind it.

Reference screenshots from other games (owner, 2026-11-26): `Attachments/style-ref/classic-animal-ref-01..08`
(frog front / back, gold horse front / side, cow front / side, zebra, giant monsters).

History (spikes 1-7, skill tests, Hopper, publishing logs, outside research, the full changelog to 2026-12-06):
[[Classic Rigged Models Archive]]. Read it only when a link sends you there.

## How to make a new model today (draft workflow, from spikes 1-6)
| Archetype | Template | Animations | Stands on | Examples in `Style/ClassicRigs/` |
|---|---|---|---|---|
| Quadruped | `Quadruped.luau` | `QuadrupedAnims.luau` (Walk, Idle; published. WalkS = sprawl walk for `leg.shape.splay`, Archetype `QuadrupedS`; not published) | four straight legs, or four splayed legs | Horse, Zebra, Cow, Pig, Elephant, PurpleCat |
| Biped | `Biped.luau` | `BipedAnims.luau` (Walk, Idle; published. WalkH = hop for `gait = "hop"`, Archetype `BipedH`; not published) | two straight legs; body upright or leaning | Chicken, Penguin, TRex, Robot |
| Hopper | `Hopper.luau` | `HopperAnims.luau` (Walk = one hop, Idle; published) | sitting on folded hind legs | Frog, Rabbit, Squirrel |
| Swimmer | `Swimmer.luau` | `SwimmerAnims.luau` (Walk = tail left-right, WalkV = tail up-down for `swim = "updown"`, Idle; not published) | floats level, no legs | `Animals/` Fish, Shark, Whale, Dolphin |
| Crawler | `Crawler.luau` | `CrawlerAnims.luau` (Walk = slither, WalkV = inching for `crawl = "inch"`, Idle = S-curve, IdleV; not published) | a chain of segments on the ground | `Animals/` Snake, Caterpillar |
| Insect | `Insect.luau` | `InsectAnims.luau` (Walk = alternating gait, Idle; not published) | low body on 3 or 4 pairs of angled legs | `Animals/` Ant, Spider |
| Flyer | `Flyer.luau` | `FlyerAnims.luau` (Walk = flying beat, Idle = hover; not published) | level body in the air, wings spread | `Animals/` Bat, Butterfly |

A template may hand out two Archetype attributes when one body type needs two motions (`Swimmer` / `SwimmerV`,
`Crawler` / `CrawlerV`): the animation file's `sets` table maps each to its animations, and the sequences in
`ReplicatedStorage.ClassicRigAnims` are named `<Archetype>Walk` / `<Archetype>Idle`. `ClassicRigAnimator.Sets` has
no entry for the four new archetypes until their animations are published.

1. Read the reference: count studs across the body (sets `scale`), note build (leg length vs body height, neck
   angle, head size) and the 2-4 colours. Pick the archetype by how it stands.
2. Copy the closest example file and change the proportion numbers (`body`, `leg`, `neck`, `head`, `arm`, `tail`).
   Parameters are documented at the top of each template.
3. Add features under `add.<Bone>` with `on = "<host>", face, uv` (eyes, muzzle details, mane, horns, ears,
   stripes, patches). Hosts are listed at the top of each template. The file is Luau, so repeated features
   (stripes, spikes, teeth) are a loop.
4. Serve `Style/` on localhost (Node one-liner as in [[Studio MCP Know-how]], Tools topic), then in robloxstudio
   `execute_luau`: `R = load("ClassicRig.luau")`, `R.build(R.resolve(load("ClassicRigs/<Name>.luau"), load), originCFrame, {parent = ...})`.
5. One `screen_capture` at a 3/4 angle (build the model with a ~55° yaw toward the camera). Fix proportions first,
   then features.
6. `R.zscan(stats.boxes)` (second return value of `R.build`) must report no `ZFIGHT` line.
7. `R.preview(model, ReplicatedStorage.ClassicRigAnims.<Archetype>Walk, 0)` + one capture to check the stride;
   `R.rest(model)` afterwards.
Style rules that came out of the tests: stocky proportions; eyes, noses, horns and other face details in
`mat = "smooth"`; markings as thin boxes standing proud; shaped models get `bevel` (see "Shaping pass").
Models that fit no archetype are written as a full spec (example: `Giraffe.luau`).

## Animal library (2026-11-27 overnight batch)
- `Workspace.ClassicAnimals` in **UI and Classic Design**: one model per animal on a 16-stud grid from (700, 0, -300),
  10 per row, facing +Z. Spec files `Style/ClassicRigs/Animals/<Name>.luau`, list `_index.luau`, layout and
  capture helper `_lib.luau` (`buildAt`, `cam`, `walk`), full rebuild from files `_rebuild.luau`.
- The per-animal run log and the worker brief of the 2026-11-27 batch were deleted on 2026-12-12 (the list of
  animals is `Animals/_index.luau`); their working steps, recovery steps and lessons are the subsections below.
- What the batch showed about the method:
  - A worker (Opus subagent) given the skill, the template and two finished examples makes an animal from a
    name and a one-line trait list in 2-3 look rounds, about 35k tokens and 1-2 minutes each, with a clean scan.
  - Workers sharing one Studio also share its camera: captures from several workers at once time out or return
    another worker's view. Three workers at a time is the practical limit.
  - A new archetype (template + generated or hand-written keys + two animals) took about 10 minutes each;
    wave-type motions (slither, inching) are generated by a loop in the animation file instead of typed keys.
  - No reference images were used: likeness comes from exaggerating two or three known traits. Fine for common
    animals; not checked against the owner's taste yet.

### How one animal is made (library workflow, from the 2026-11-27 batch)
1. The director gives the animal a **slot** (next free one: `L.nextSlot(index)`; slots handed out but not yet in
   the index are listed in the newest "director" log line). Giants: `span = 2` (2 x 2 cells), only if needed.
   A normal animal must fit a 16-stud cell with room to spare: longest side under 13 studs.
2. Write `Style/ClassicRigs/Animals/<Name>.luau` (copy the closest example in `Style/ClassicRigs/`).
3. Build (robloxstudio `execute_luau`; file server on 34911, see Recovery):
   ```lua
   local H = game:GetService("HttpService")
   local function load(f) return assert(loadstring(H:GetAsync("http://127.0.0.1:34911/" .. f .. "?t=" .. os.clock(), true), f))() end
   local R, L = load("ClassicRig.luau"), load("ClassicRigs/Animals/_lib.luau")
   local model, report = L.buildAt(R, load, "Dog", 1)   -- name, slot [, span]; replaces the old Dog
   return report .. "\n" .. L.cam(model, "front")        -- views: front | face | side | back | top
   ```
   The report holds warnings, the scan (`zscan=[]` must be empty of `ZFIGHT`) and `TOO BIG` if it overflows.
   Models face +Z in the library, so do not work out camera numbers by hand: `L.cam` prints them for
   Roblox_Studio `screen_capture`.
4. At most 3 look rounds (one capture each; a capture that times out or is black: run
   `powershell -File %USERPROFILE%\.claude\skills\roblox-classic-rig\scripts\studio_front.ps1`, then retry).
5. Walk check: `L.walk(R, model, 0)` + one capture from `L.cam(model, "side")`, then `L.rest(R, model)`.
6. Add `{ name = "Dog", slot = 1 },` to `Style/ClassicRigs/Animals/_index.luau` above its marker line, and one
   line to the Log below above its marker. Only then is the animal done.
- Rebuild everything from files: `return load("ClassicRigs/Animals/_rebuild.luau")(load)` (options at its top).

Per animal (from the batch's worker brief):
1. No reference image: design from knowledge of this look (stocky, big head, thick limbs, 2-4 flat colours,
   smooth-material eyes / nose / beak / horns / claws, markings as thin proud boxes). Pick the two or three traits
   that make the animal instantly readable and exaggerate them. Vary the sizes inside your set; the longest side
   stays under 13 studs (typical body 3-6 studs long after `scale`).
2. Write `Style/ClassicRigs/Animals/<Name>.luau` (file name = `name` field = the name the director gave, no spaces).
3. Build with `L.buildAt(R, load, "<Name>", <slot>)`, capture with the numbers `L.cam` prints, compare, fix. At
   most 3 look rounds (silhouette, then face, then materials / colours), plus one "face" / "back" / "top" capture
   if needed. Swimmers and crawlers are judged from the side or the top first.
4. The report line must show `warnings=[]`, no `ZFIGHT` in `zscan`, no `TOO BIG`.
5. Motion check, one capture, then `L.rest(R, model)`:
   - Quadruped / Biped: `L.walk(R, model, 0)`, view "side": legs swing at the hip and stay on the body.
   - Hopper: `L.walk(R, model, 0.3)`, view "side": in flight, limbs attached.
   - Swimmer: `L.walk(R, model, 0.2)` view "top" (side swim) or `0.25` view "side" (`swim = "updown"`).
   - Crawler: `L.walk(R, model, 0.25)`, view "top" (slither) or "side" (`crawl = "inch"`).
   - Insect: `L.walk(R, model, 0)`, view "top". Flyer: `L.walk(R, model, 0.15)`, view "front".
   Taking it as the last look round saves a capture.
6. Record (Edit tool, replacing the marker line with "new line + marker line"; on failure re-read and retry):
   - `Style/ClassicRigs/Animals/_index.luau`: `	{ name = "<Name>", slot = <n> },` above `	-- NEXT ENTRY ABOVE THIS LINE`.

### Recovery
- File server down (HTTP load fails): `node %USERPROFILE%\.claude\skills\roblox-classic-rig\scripts\rig_serve.mjs`
  in the background (port 34911; "address in use" means it is already running).
- Black screenshots: Studio is minimised, bring it to the front ([[Studio MCP Know-how]], Tools topic).
- Studio MCP not answering: list studios again and retry after a minute; if `Get-Process RobloxStudioBeta` shows
  no process, reopen the same place (never a copy):
  `Start-Process "roblox-studio:1+launchmode:edit+task:EditPlace+placeId:<placeId>+universeId:<universeId>"`,
  wait two minutes, then reconnect. The place is Team Create (autosaved); the `_rebuild.luau` script restores
  anything missing.
- A stuck playtest: stop it (robloxstudio `solo_playtest` stop) before building.
- Usage limit: stop cleanly; the hourly resume task picks the work up from the log.

### Lessons for spec writers (library workers, 2026-11-27)
- **Feature sizes**: `size = {width, height along v, thickness out of the face}`. On a `top` face the third number
  is how tall it stands and `v` positive is forward; on a `bottom` face it hangs down; on side faces `u` is forward.
- **Flush features** give a `union-colour` hit: a feature must be thicker than its `sink` by 0.04 or more (a glint
  on a pupil: about 0.09 thick). Two features with the same `sink` on one face share a hidden back plane: give one
  a different sink.
- **Same width = ZFIGHT across bones**: a head as wide as the body, a marking as wide as the head or neck, a head
  as wide as the arms' outer edge, mirrored ears that meet in the middle. Change one size by 0.1.
- A head low on a short neck can share the body's top plane: a slightly longer neck plus `head.up` about 0.2.
- Quadruped `tail.at` is measured from the body centre: keep it 0.25-0.35.
- The Biped `muzzle` always has studs: for a smooth beak leave it out and add a named smooth box on the skull front.
- Legs hidden under a wide body make the walk invisible: let them show.
- Pointed ears: a square plate on the skull top (`{0.8, 0.22, 0.8}`, `rot = {0, 0, 45}`, `sink` = half its size).
- Colours: two close tones of one colour look the same in daylight, so use a clear step. Greys render pale and
  bluish: pick them darker and warmer.
- Markings on a body side must stay clear of a belly panel's edge.
- Spike triangles packed closer than about 1.3 times their own size merge into a slab: leave gaps and stagger rows.
- A shell, armour or wool colour must be clearly darker or lighter than the skin under it. Greens render brighter
  than their hex: pick olive tones darker.
- On a level (turned) Quadruped neck or tail, face "back" points up and face "bottom" is the far end.
- A feature on a leg's top face with the same depth as the leg shares its front and back planes: make it 0.2 deeper.
- Wrap the build in `pcall(L.buildAt, R, load, name, slot)` and return the error text: a spec error (unknown
  palette key, a part with no `color`) otherwise comes back as a blank "Code execution failed".
- Wrap-around markings (bands, saddles, rings, coloured wing ends): a box about 0.08 bigger than its host with
  `rel = "<host>"`. A marking must end about 0.1 inside its host's face edge, or clearly past it.
- Quadruped: `leg.out = 0` puts the legs flush with the body side (ZFIGHT). A hump on the body top needs about
  1 stud of height to show from the side. A belly panel must be 0.1 shorter than the gap between the legs.
- Dark eyes on a dark face disappear: put a pale eye patch first, then the pupil on it. Dark claws need a
  lighter foot.
- Captures that keep timing out after `studio_front.ps1`: the display may be asleep (the script now nudges the
  mouse). Do not switch the camera to Scriptable; if you ever do, set `CameraType` back to Fixed at once.

#### Lessons from the 08:50-09:45 run (each reported by two or more workers)
- **Warm colours render a clear step brighter**: sandy, tan, amber, golden, rust, orange-brown and reddish-brown come
  out lighter and more saturated than their hex (not only greys and greens). Start 15-25% darker.
- **Template limits to plan around** (not bugs to fight): Quadruped has one leg length and a level body (sloping
  back or raised rump = stacked blocks on the body top, about 1 stud high); Hopper arms always reach the ground;
  Swimmer and Flyer have no neck (the head box doubles as a neck, the real head is a box on its front), one moving
  fin / wing pair, and a tail fin that is one plate or a two-lobe fork; Insect leg pairs share one length and
  thickness and `claw` is always mirrored.
- **Special limbs that must still animate**: lower `leg.pairs` (down to 0) and add mirrored `extraBones` named
  LegA..LegD, or unmirrored ClawR / ClawL (examples: WaterStrider.luau, Harvestman.luau, KingCrab.luau).
- **Insect feelers**: the template's `splay` has no effect; write feelers as raw boxes in `add.Head`.
- **Mirrored tilted pairs** (feelers, prongs, plumes) often cross or lean the same way: check the first capture and,
  if wrong, write left and right separately with opposite `rot` y.
- **Same thickness or width in one plane** gives hits even on one bone: a row of blades, spikes or fins of equal
  thickness (alternate 0.12 / 0.22), or a feature whose outer edge lines up with its host's side (keep it 0.05-0.1
  inside, or clearly past).
- **Crawler markings**: neighbouring segments differ by 0.1 in width and 0.06 in height, so a side stripe 0.05 proud
  or a top marking on a lifted segment can land on the neighbour's plane; check the tail end of every marking loop.
- **Size order on top faces** (third number = how tall it stands) still catches workers: after the first build of
  anything on a top face, check the model height in the report.

## What the reference look is made of
- **Shapes**: boxes, a few wedges and cylinders. No smooth organic surfaces. A whole animal is ~30-60 primitives.
- **Material**: the square-stud texture at world scale: the same stud size on a small frog and on a giant monster,
  so a bigger model simply shows more studs. This is our `Studs` MaterialVariant (1 stud per tile) as is.
- **Colour**: 2-4 flat colours per animal (base, darker spots, pale belly / muzzle, white toes). Markings (zebra
  stripes, cow patches, frog spots) are thin separate boxes standing 0.05-0.15 proud of the body, never painted.
- **Eyes**: flat smooth plates (white square, black pupil, small white glint), no studs on them.
- **Outline**: a black silhouette outline around each animal (a `Highlight` with no fill reproduces it).
- **Variants**: "gold" = every part recoloured yellow + sparkles; "big" = the same model scaled up.
- **Rig**: a few rigid pieces (body, head, legs, tail, ears) that rotate at joints. No skinning, no bending mesh.

## Game-side module (2026-11-27): `ClassicRigAnimator`
File: `Style/ClassicRigAnimator.luau` (prototype, `--!strict`, framework-neutral, no remotes or packages). Studio
copy for tests: `ReplicatedStorage.ClassicRigAnimator`; test group `Workspace.RigLab.GameTest`.

![[classic-rig-animator-playtest-2026-11-27.jpg]]

- `Rig.attach(model)` loads the archetype's published Idle and Walk on the model's Animator, plays Idle, and
  watches the RootPart: above 0.4 studs/s it fades Walk in, below 60% of that it fades it out. The archetype comes
  from the model's `Archetype` attribute, which `R.build` now sets on template models. `Rig.detach(model)` or the
  returned `handle.destroy()` stops it; a destroyed model detaches itself. One Heartbeat serves every model.
- **Stride matching**: one Walk loop moves the body about 4 × leg length × sin(swing), so the module measures the
  hip height and plays Walk at `speed / naturalSpeed` (clamped 0.35-3). `Rig.naturalSpeed(model)` gives the speed
  at which Walk plays at 1× (pig 2.4, horse 5.3, cow 7.3, elephant 7.6 studs/s at their built sizes): a good
  default wander speed per animal.
- **Playtest** (Play mode, module on the server, models moved by setting the anchored RootPart's CFrame each
  frame): idle → walking at natural speed (rate 1.00) → stopped (back to Idle) → 1.8 × natural (rate 1.80), on
  pig, cow, horse and elephant at once; the client saw both tracks on each model. Destroying a handle left no
  playing track; destroying a model raised no error; attaching to a biped (no published set) fails with a clear
  message.
- Not checked: whether feet visibly slide (only the rate numbers were verified, no close-up of feet on the
  ground); many models at once (server cost of replicated tracks); running it on clients for nearby models
  only; turning, slopes, physics-driven movement; a live published game.
- It stays in the vault, not in `ReusableRobloxSystems` (owner decision, 2026-11-27). Raise the move again only
  after it has run in a real project and the unchecked points above are settled.

## Shaping pass (2026-11-27): why the batch animals look stiff, and tapered pieces
Owner feedback after looking at the 429 library animals: necks, limbs and tails are "too plain", with something
visibly odd about them (examples: Ostrich, Dog, Tiger). New side-view references from the reference game:
`Attachments/style-ref/classic-animal-ref-09` (zebra), `-10` (cow), `-11` (horse).

What the references do that plain boxes do not:
- **Limbs are trapezoids, not sticks**: an upper leg is wide at the top and narrow at the knee; socks and hooves
  taper too, and a hoof has a sloped front.
- **The top of a leg is a big plate lying on the body side** (shoulder, haunch), so the leg grows out of the body
  instead of hanging under it.
- **Legs are not vertical**: front legs brace slightly, hind legs have the bent Z shape (thigh one way, shin the
  other).
- **Tails and necks are chains**: two to four pieces, each turned a little more and thinner than the last; necks
  are wider at the base.
- **Bodies are not one level box**: the belly rises toward the rear; chest and rump are separate turned blocks.
- Heads taper toward the nose.
All of it is still flat-faced boxes and prisms: nothing in the references needs a smooth mesh.

What was added (all inside Studio, no upload):
- Compiler: part field **`taper = { a, b, axis = "-y" }`**: one end of a box is scaled, by one `SubtractAsync`
  with slanted cutters (`taperBox` in `ClassicRig.luau`; a factor may be a pair for a one-sided taper, e.g. a
  sloped hoof front or a belly tuck). Tapered boxes are left out of `R.zscan`.
- Quadruped template, all optional: `body.tuck`, `neck.taper`, `head.muzzle.taper`, `leg.shape = { taper, flare,
  shoulder, lean, shinLean, shinTaper, hoofSlope }`, `leg.hind.hock`, `tail.segments / curve / taper`.
- Biped template, all optional: `neck.taper`, `neck.angles = { ... }` (a chain, one angle per piece), `leg.shape =
  { lean, shinLean, taper, flare, shinTaper }`.
- Without these options a model builds exactly as before, so the 429 library files are untouched.

Round 2 (owner feedback the same day: dog and tiger necks "thick and odd", thigh-to-shin joint odd; the rest and
the ostrich accepted). Rules that came out of it:
- **Neck of a short-necked animal (dog, cat, most pets): about 0.55-0.6 × body width, depth about 0.65 × body
  height, clearly narrower than the head.** A neck near body width reads as a ramp with the head stuck on its end.
- **A shin starts at the size of the thigh's lower end.** A thinner shin under a cut-off tapered thigh reads as a
  trouser leg. The Quadruped template now does this whenever `leg.shape` is set (`leg.shin` is then unused); the
  shin thins toward the hoof with `shinTaper`.
![[classic-rig-shape-dog-r2-2026-11-27.jpg]]
![[classic-rig-shape-tiger-r2-2026-11-27.jpg]]

Round 3 (owner: thigh-to-shin joint accepted; necks still "stick out, look stretched on purpose"; hind thighs of
small animals too thick). Rules:
- **A short-necked animal carries its head over the front of the body, not out ahead of it.** Seen from the side
  the back of the head should be at or behind the chest face, with little or no neck showing between them: neck
  angle 20-30, short `len`, and for an upright head `neck.inset` (new, × body length) to move the neck base back.
  A long forward-sloping neck is only for animals that have one (horse, giraffe, ostrich).
- **Hind thigh on small animals: `hind.depth` about 1.0-1.1 and `shape.flare` about 1.35-1.5.** 1.2 × 1.6-1.7
  makes a haunch as deep as half the body, which is too heavy below about 4 studs of body length.
![[classic-rig-shape-dog-r3-2026-11-27.jpg]]
![[classic-rig-shape-tiger-r3-2026-11-27.jpg]]

Walk check on the shaped legs (owner accepted round 3): the shared `QuadrupedWalk` works unchanged on leaned,
bent, tapered legs (dog frozen at 0 = widest stride, tiger at 0.2 = knee bend). Legs swing about the hip, the
shoulder / haunch plates stay on the body side, knees fold backward. Checked by still frames in edit mode only;
not checked in Play mode or for foot sliding. The shaped Biped (ostrich) walk is still unchecked.
![[classic-rig-shape-dog-walk-2026-11-27.jpg]]
![[classic-rig-shape-tiger-walk-2026-11-27.jpg]]

### Detail pass: every joint drawn for that species (owner feedback, same day)
Owner, after the dog and tiger were accepted: "our animals lack detail, or the details are handled carelessly, or
all with one set of rules". New references: `Attachments/style-ref/classic-animal-ref-12` (kangaroo), `-13`
(cobra), `-14` (crocodile), `-15` (jellyfish), `-16` (shark), `-17` (seahorse).

What these references do that a template default does not:
- **Each joint is shaped for that animal**, not by one rule: the kangaroo's thigh is a huge tapered plate with
  the knee forward and the ankle back; its arm is two pieces with a bend; the crocodile's legs stick out sideways
  with an elbow and spread claws; the cobra and seahorse are chains of many short pieces, each turned a little.
- **Ends are finished**: claws on feet and hands, a dark tail tip, ears and snouts that taper to a point, teeth.
- **Masses change section along their length**: torso narrower at the shoulders, snout sloping down to the nose,
  tail thinning piece by piece, a cobra hood wider than the neck.
- **Surface rows**: back spikes, scutes, belly plates, bands, in a second colour or standing proud.
- Still flat faces only. Many of the reference shapes are faceted hulls (several angled faces on one mass), which
  boxes + `taper` + wedges approximate but do not match exactly.

Rule for writing a spec: **start from the species' own silhouette and list its joints and ends before any
numbers** (where does each limb bend, which way, what finishes each end). Template defaults give a generic
animal; the likeness comes from the per-species bends, tapers and end pieces.

Added to the Biped template (all optional): `body.taper`, `head.muzzle.taper`, `arm.taper`, `arm.elbow` (a
forearm piece at its own angle), `tail.taper`, `tail.seg2.taper`; negative `leg.shape.lean` / `shinLean` give the
kangaroo leg. Test: `ShapeTests/KangarooShaped.luau` beside the library kangaroo (`ShapeLab`, x = 678 and 688),
15 BaseParts, 25 CSG ops, no warnings, scan empty; one round, not yet judged by the owner, Walk not checked.
![[classic-rig-shape-kangaroo-2026-11-27.jpg]]

Round 2 (owner: direction right, but "the sole and shin still look square and careless"). Rules:
- **No piece of a limb keeps one section from end to end.** A foot is a wedge: tall at the heel, low and narrower
  at the toes, flat sole (`leg.shape.footTaper = { 0.75, { 1, 0.4 } }`, `footH` about 0.6 instead of a 0.35 slab).
  A shin starts at the size of the thigh's lower end and thins to the ankle (`shinFit = true`, `shinTaper` 0.6).
- **Claws are points, not cubes**: a box tapered at the tip with a flat underside (`taper = { 0.4, { 1, 0.3 },
  axis = "-z" }`), sunk into the toe end, different sizes per toe.
![[classic-rig-shape-kangaroo-r2-2026-11-27.jpg]]

Round 3: chamfered edges on tapered pieces. The references chamfer every edge, which is a large part of why
their boxes do not read as plain boxes. `bevel` used to be skipped on a tapered box; now `taperBox` adds one
cutter per edge (12) to the taper's own subtract, so the chamfer follows the slanted edges at no extra CSG op.
The Biped template takes `bevel` (applied to its main masses; parts from `add` set their own). Kangaroo with
`bevel = 0.14`: 15 BaseParts, 32 CSG ops, 0.75 s build (0.3 s without), no warnings, scan empty. At a body 3-4
studs long the chamfer reads from a normal viewing distance, so the earlier "only for close-ups" advice does not
hold for shaped models. Not measured: triangle count of the bevelled unions against the plain ones.
![[classic-rig-shape-kangaroo-r3-bevel-2026-11-27.jpg]]

Second reference animal: crocodile against reference 14 (`ShapeTests/CrocodileShaped.luau`, in `ShapeLab` at
(640, 0, -520), library version at x = 660). New in the Quadruped template: `leg.shape.splay` (degrees): the
thigh tilts outward so the knee stands beside the body, for crocodiles, lizards, turtles. Per-species details
written in the spec: pale lower jaw, a row of pointed teeth (tapered boxes on the snout side), eye and nostril
bumps, three rows of scutes, two rows of tail spikes (tapered boxes on each tail piece's "back" face, which is
its upper side), three pointed claws per foot. 18 BaseParts, 72 CSG ops (most are the tapered teeth, spikes and
claws), no warnings, scan empty. One round; Walk on splayed legs not checked.
![[classic-rig-shape-crocodile-2026-11-27.jpg]]
- **The shared `QuadrupedWalk` does not fit splayed legs.** It swings each leg forward and back about the hip's
  side-to-side axis, which is right for a leg hanging under the body. On a short thigh tilted 42° outward the
  same swing throws the foot up and forward off the ground (frozen at 0, below). A sprawling animal needs its
  own walk (thigh turning about the vertical axis, small lift), handed out by a second Archetype attribute the
  way `Swimmer` / `SwimmerV` do it.
![[classic-rig-shape-crocodile-walk-2026-11-27.jpg]]
- **Sprawl walk made (same day): `QuadrupedAnims.anims.WalkS`.** A Quadruped spec with `leg.shape.splay > 0`
  gets the Archetype attribute `QuadrupedS`; `QuadrupedAnims.sets` maps it to `WalkS` + the shared `Idle`; the
  sequence in the place is `ReplicatedStorage.ClassicRigAnims.QuadrupedSWalk`. Thighs turn about the vertical
  axis (front ±30°, hind ±38°), the swinging diagonal pair lifts by 16° of roll, body ±4° and tail ±14° of yaw.
  Sign convention found by measuring the shins: leg yaw + = right leg forward / left leg back; roll + lifts a
  right leg, − lifts a left leg. Frozen at 0: feet stay on the ground (below). Not published, so
  `ClassicRigAnimator.Sets` has no `QuadrupedS` entry and a running game cannot play it yet. The owner watched
  the moving loop in edit mode and accepted it (2026-11-27).
- Watching a loop without Play mode: `R.preview(model, ks, 0)`, then in a `task.spawn` call
  `animator:StepAnimations(task.wait())` for as long as needed and `R.rest(model)` at the end. The robloxstudio
  `capture_video` could not find the Studio window in this session (seen once, cause unknown).
![[classic-rig-shape-crocodile-sprawl-walk-2026-11-27.jpg]]
- When a test needs a new spot, query the area first: the library grid starts at x = 700 with rows 16 studs
  apart, so a z between two rows is not free space.

Walk checks on the two shaped bipeds (2026-11-27):
- Ostrich (bent bird legs): the shared `BipedWalk` works; at the widest stride the feet leave the ground by
  0.25-0.7 studs because long legs swing through a big arc. Same as the library version, not caused by shaping.
- Kangaroo: `BipedWalk` alternates the legs, which tips the 2.7-stud feet up and into the ground, and a kangaroo
  does not walk that way. **A gait is part of the species**: `gait = "hop"` in a Biped spec gives Archetype
  `BipedH` and the hop `BipedAnims.anims.WalkH` (sequence `BipedHWalk`; shares the Idle; not published): both
  legs trail at push-off, tuck at the top, reach forward to land, the body rises 0.9 studs. Frozen at 0.3 below.
  The owner watched the moving loop in edit mode and accepted it (2026-11-27).
![[classic-rig-shape-kangaroo-hop-2026-11-27.jpg]]
- General rule from the crocodile and the kangaroo: **check the Walk as soon as a leg's rest pose or foot length
  leaves the template default**; a shared walk only fits legs that hang and swing the way it was written for.

Next step (owner decision 2026-11-27): a pilot of 24 library animals (12 Quadruped, 12 Biped) before any wider
roll-out; new specs in `Style/ClassicRigs/Shaped/`, built beside copies of the old ones in
`Workspace.RigLab.ShapedPilot`, library untouched until the owner approves.
- **Pilot accepted (owner, 2026-11-27). Next: roll out to the remaining 198 Quadruped / Biped library animals,
  batches of 8, agents in parallel.** Agent corrections and the library swap: "Rollout corrections and library swap" below.
  - **Walk check also measures how deep any part goes under the ground**, not only parts touching it at rest:
    claws or nails low on a hoof / toe front sit just above the ground at rest and dip under it mid-stride (bear,
    rhino). Fix: place them higher on the toe face, or shorter; `shinTaper` about 0.8 on thick legs.
  - With knees on, the foot belongs to the Shin bone: old `add.Leg` toe features move to `add.Shin`.
  - `rot` on a front-face feature: negative x tips its tip down; on a top-face part negative x tilts it forward.
    Check a new `rot` with one test build.
![[classic-rig-pilot3-quadrupeds-2026-11-27.jpg]]
![[classic-rig-pilot4-bipeds-2026-11-27.jpg]]
- **Walk check by numbers**: build a temporary `mode = "parts"` copy, record the lowest corner of every part that
  touches the ground at rest, step the sequence through the loop (`StepAnimations`) and report the largest drop
  below rest. Union bounding boxes overstate the drop on leaning shins. Limit: 0.3 studs.
- **Shared Biped walk fixed for long feet and knees** (same day). Two causes: a long flat foot under a low hip
  swung 30° back pushes its toe down (drop ≈ toe reach × sin θ − hip height × (1 − cos θ)), and the −45° knee fold
  at mid-swing tipped the toe down once shaped bipeds got knees. New `Walk`: uneven stride (26° forward, 10° back),
  swinging thigh already at 26° when the knee folds to −30°. Worst drop over 13 bipeds (library + shaped)
  0.56 → 0.25 studs; equal ±swing angles barely helped (0.45 → 0.41). Not re-published: the published Walk id is
  the old walk (see the note at the top of `BipedAnims.luau`).
![[classic-rig-biped-walk-dipfix-gorilla-2026-11-27.jpg]]

**Owner decision (2026-11-27): bevel stays, as the standard for shaped models** (`bevel = 0.12`, 0.14 on a
bigger model). The dog and tiger tests were rebuilt with it: 0.66 s and 0.75 s, no warnings, scan empty.

- Finding: the place holds 466 Highlights, over Roblox's limit of 255 per DataModel, so some models show no
  outline (the shaped dog had none). A game must not give every animal its own Highlight when there are hundreds.
- Limits: a feature placed with `on` sits on the box's bounding face, so on a tapered face it floats or sinks
  (keep such features on the untapered sides); a left / right one-sided taper does not mirror.

### Rollout to the remaining 198 library animals (2026-11-28, owner away)
25 batches (16 Quadruped, 9 Biped, 7-8 animals each), one Opus agent per batch, 4-6 agents at once in the one
Studio, about 6-16 minutes and 160-230k tokens per batch (about 4.8M in total), all 198 done in about an hour. The agents' brief (deleted 2026-12-12) is in "Rules for shaped specs" below; per-batch log and open doubts:
`Shaped/_rollout-progress.md`; walk check as a module: `Shaped/_walkcheck.luau` (`W(R, spec, x, z, parent)` →
drop / depth). Specs in `Style/ClassicRigs/Shaped/` (198 new + 24 pilot); models in `Workspace.RigLab.Rollout.<Batch>`
(x 885-1011, z -990 to -526, yaw 0). Library files and models untouched: the swap waits for the owner.
- Parallel agents worked with the capture lock (an attribute on `RigLab`, check-and-set in one Luau call). With 5-6
  agents it is busy most of the time: poll inside one call for at most ~15 s (longer calls time out on the MCP
  side but keep running in Studio). A human session's StarterGui can cover the viewport in a capture; retry.
- After the last batch the orchestrator rebuilt all 198 once more: no warnings, zscan empty, walk drop and depth
  at most 0.29 for every animal. Sprawl walk
  (`QuadrupedS`) went to all crocodilians, lizards, amphibians, Platypus, Lystrosaurus and, semi-sprawled
  (splay 14-22), Scutosaurus, Tortoise; hop gait (`BipedH`) to Sifaka only.
- Build cost: animals covered in tapered spines or scales (Porcupine 138 CSG ops, Echidna 114, Pangolin 104,
  Hedgehog 101) take about 2-2.4 s to build against 0.7 s for a horse.

Owner review of the rollout (2026-11-28), rules:
- **Leg build follows the weight class, not one rule for every animal** (owner: heavy animals all looked alike;
  before the fix, leg thickness was 0.26-0.46 × body width across the board). Graviportal (elephant, mammoth,
  sauropods, stegosaurs, ankylosaurs, ceratopsians, hippo, giant rhinos, giant sloth, glyptodont, giant tortoise,
  pareiasaurs): thick about 0.45-0.5 × body width, thigh taper >= 0.88, `shinTaper` 0.95-1.0, a broad round foot
  with nails, vertical legs. Mediportal (cattle, bison, yak, musk ox, bears, tapir, pigs): about 0.4-0.45, taper
  0.7-0.8. Cursorial (horses, deer, antelope, cats, dogs): about 0.28-0.38, taper 0.5-0.65.
- **Every bone must touch its parent**: a limb pushed out with a negative `sink`, or a thin splayed leg, floats
  beside the body and none of the other checks see it. `Shaped/_attachcheck.luau` (`A(model)` → loose bones,
  GetPartsInPart per joint) found Mandrill arms and Axolotl legs across 198 models.
- **zscan skips tapered boxes**, so a marking on a tapered body face can z-fight unseen (Wildebeest belly band):
  give it its own clear offset or leave it out.
- **Fleece and fur animals are covered everywhere except the face** (body, neck, head, ears, legs to near the
  feet); a fleece cap on a bare body reads as a hat.
- **Claws must show** from the front 3/4 and the side: folding them inside the foot silhouette hides them; raise
  them (bottom about 0.3+) to clear the walk instead.
- A top-face part's size is {width, forward depth, thickness}: the Hyena "chimney" hump was a height put in the
  depth slot.
- Result: 18 heavy animals re-legged (graviportal 0.44-0.53 × body width, mediportal 0.42); all pass the walk
  check (max 0.29), zscan, attachment. Scutosaurus lost its splay (pareiasaurs stand upright); Tortoise kept
  splay 14.
- **Template gap (Quadruped knees)**: with knees on, the foot length comes from the shin's widest side, so a wide
  pillar leg gets a 2+ stud foot that dips 0.5+ in the walk on short legs. Hippo and Glyptodon use one-piece legs
  (no knee) as the workaround; a fix would size the foot from `depth`, not width.
- **Biped arms on a tapered torso**: the default arm `sink` 0.1 leaves a gap whenever the body's x-taper is below
  1, because the chest is narrower than `w` at the shoulder (half-width ≈ w/2·(1 − (1 − f)·at)). Use
  sink ≈ 0.1 + (w/2)(1 − f)·at, and check the gap from the front / back silhouette, not just box contact (a
  shoulder can touch at the front while the arm hangs clear behind; Therizinosaurus). 14 bipeds fixed this way
  (theropods, ornithopods, primates). Compiler unions use CollisionFidelity Box, so raycasts and GetPartsInPart
  on built unions only see bounding boxes: measure from the spec / `stats.boxes` instead.
- Ground checks: union `Position` / `ExtentsSize` are not the geometry; test "nothing but feet below 0.05" with a
  thin slab and `GetPartsInPart`, or a raycast.

Rules from the rollout (each seen on several animals or with a clear cause):
- **Nothing but feet may touch the ground at rest.** The walk check counts every part within 0.1 of the ground at
  rest as a foot, so a tail, belly or trunk resting on the ground passes silently. Check rest clearance (> 0.05)
  with downward raycasts or a `mode = "parts"` build: a union's bounding box overstates how low a tilted part
  reaches.
- **Claws, nails, webs and palms**: keep them inside the foot's length and high on its front (`uv v` about 0.3-0.4,
  bottom above 0.1). A claw reaching past the foot dips about reach × sin(back swing) under the ground (0.4-0.5 on
  big animals). Very large feet (about 2 studs) also need little hind lean / hock (about 2 / -2). Heavy wide feet
  near the limit: `shinTaper` about 0.82-0.88, `hoofSlope` about 0.85.
- **Face and axis facts**: on both `right` and `left` faces `u` runs forward; inside `add.ShinF` / `ShinB` (built
  once per side) `face = "right"` is the outer side on both legs; on `top` / `bottom` faces size is {width, forward
  depth, thickness}. Taper axes on an `on` part follow the host's axes, not the face: a factor of 1 on the axis
  facing out keeps that face flat, so markings on it need no `sink` tuning. A muzzle that carries side markings
  tapers its height only (`taper = { 1, { 1, k } }`).
- **Coplanar marks**: a chin mark under a tapered muzzle shares the skull's bottom plane (make it 0.2 thick); a side
  mark whose front edge reaches the skull front plane, and two overlapping marks with the same thickness and sink,
  give `union-colour` hits (keep u + half width under about 0.9, offset one sink by 0.01). Caps and slabs on a
  bevelled skull top read as a lid above about 0.16 thick.
- **Curved pieces are `rel` chains**: bills, horns, tusks, curls, crests and spines are tapered boxes placed with
  `rel` and `rot = { a, 0, 0 }` along an arc, each tapered to the size of the next, the last to a point (0.35-0.5).
  Their taper axes are predictable, unlike `on` parts. A ram's curl must sit beside the head at eye height, not on
  top of it. Spines aimed by a direction vector d: `rot = { atan2(d.z, d.y), 0, -asin(d.x) }`, mirrorable.
- **Fan tails** (peacock, turkey) are separate `rel = "tail"` blades turned about z and tapered at the base; the
  Biped `tail.taper` cannot make a fan because it thickens the tip as well.
- **Hair over the upper leg** (wool, shaggy coats): `leg.color = <hair>` with `shinColor = <leg>`, not a sleeve box.
- **A round body (w ≈ h ≈ d) reads as a die even bevelled**: taper the chest to about 0.8-0.88 or make the body
  longer with more lean.
- **A back that rises over the hips or shoulders** (humps, withers, arched backs): stacked tapered boxes on the
  body top (`taper = { 0.85, 0.5, axis = "y" }`); a top-face wedge did not show.
- Eyes on a side eye-ring take the ring's face (`right`), or they jut forward; several old library files had this.
- Edit spec files only with an editor tool: PowerShell 5.1 `Set-Content -Encoding utf8` writes a BOM and the file
  then fails in `loadstring`. Turn a model about its own pivot (`m:GetPivot() * CFrame.Angles(...)`);
  `PivotTo(CFrame.new(x, 0, z))` sinks it, because the pivot is not at ground level.

Template gaps found (worked around in the specs, templates not edited):
- Quadruped: one leg length for front and hind (hyena, wildebeest, hartebeest, musk deer, Chalicotherium,
  Stegosaurus, elephant shrew: the slope comes only from humps and hind lean); no neck chain (camel,
  Paraceratherium, Brontosaurus have one straight neck box); no separate hind-leg colour; tail-piece and shin sizes
  not exposed (rings and wrap bands computed by hand); no foot roll (giant sloth).
- Biped: arms cannot angle outward (gibbon, orangutan); `tail.taper` thickens a fan's tip; no hand claw option.


### Rollout corrections and library swap (from the rollout hand-over, 2026-11-28)
#### Corrections to the pilot brief (learned in batches 1-4)
1. **Walk check** replaces brief step 6: temporary `R.build(spec, CFrame.new(x, 300, z), { parent = <temp folder>,
   mode = "parts", outline = false })`, load the walk on its Animator, Play, `StepAnimations(0.001)`, then the whole
   loop in 0.02 s steps. Report (a) the largest drop below rest of parts that touch the ground at rest (within
   0.1) and (b) how deep any part goes under the ground. Limit 0.3 for both. Destroy the temp copies.
   Sequences: `QuadrupedWalk`, `QuadrupedSWalk` (splay), `BipedWalk`, `BipedHWalk` (hop).
2. Claws / nails low on a toe or hoof front dip under the ground mid-stride: place them higher or shorter;
   `shinTaper` about 0.8 on thick legs.
3. The shared walks are fixed: shape knees and feet for the species, not for the walk. Never edit the anim files.
4. With knees on, toe features go in `add.Shin`, not `add.Leg`.
5. `rot` on a front-face feature: negative x tips it down; on a top face, negative x tilts it forward. Prefer an
   unrotated tapered piece hanging from the host's edge for hooks and bent tips (eagle beak lesson).
6. Features with `on` on a tapered face need `sink` tuned by hand; tail-chain pieces do not expose their sizes;
   the Biped hand has no claw option (use tapered boxes in `add.Arm`). Work around, do not edit templates.
7. Camera: 1.0-1.4 × model length away for a 3/4 view; a side view when legs or tail matter.
8. Make each species read as itself (wolf vs fox, not one dog at two sizes): name the 3-4 features that matter
   in the agent's task list.

#### Running agents in parallel (not tested yet: the pilot ran one agent at a time)
- **One Studio, one viewport**: two `screen_capture` calls at once hang the first. Give the agents a capture lock
  in the place: before a capture, `execute_luau` a check-and-set on `workspace.RigLab:GetAttribute("CaptureLock")`
  (take it when empty or older than 90 s, value = agent name .. os.clock()), release it right after. One Luau call
  runs atomically, so the check-and-set cannot race.
- Builds and `execute_luau` calls can overlap; each agent builds only inside its own area.
- **Space**: pick a free patch first (query it; the library grid and the pilot rows are taken). One row per agent,
  16-18 studs apart, x step 18, 8 animals per row; for the rollout an old copy is not needed (the library model
  shows the old version).
- Suggested scale: 3-4 agents at once, 1-2 screenshot rounds per animal. Batch of 6 in the pilot: about 180k tokens,
  8-10 minutes per agent; 198 animals ≈ 25 batches of 8, roughly 4-6M tokens in total.
- Another human session edits UI in this place: agents never touch UI, never start Play, never save or publish.

#### After all batches: swap into the library (needs the owner's go-ahead on the result)
1. Owner spot-checks the new rows in Studio.
2. Move each old `Animals/<Name>.luau` to `Animals/_plain/<Name>.luau` (keeps the plain version), copy
   `Shaped/<Name>.luau` (and the ShapeTests five, renamed) into `Animals/`.
3. `_rebuild.luau` with `{ only = { ...names } }` to rebuild those library models in their slots.
4. Delete the rollout rows and `RigLab.ShapedPilot` only after the owner agrees.
#### Still open after the rollout
- Publish the new `BipedWalk`, `QuadrupedSWalk`, `BipedHWalk`; then set `ClassicRigAnimator` `Sets.Biped.swing`
  to 18 and add `QuadrupedS` / `BipedH` sets. Publishing uploads to Roblox: only on request.
- The place has about 466 Highlights, over Roblox's 255 limit: some models show no outline.
- Shaping options for the other five templates.
- Template gaps listed in correction 6.

### Rules for shaped specs (from the rollout brief, 2026-11-28)
The brief given to each rollout agent. Its Studio part is the state of the place on 2026-11-28 (ids, rows,
file server); the rules after it hold for any shaped spec.

#### Owner review rules (2026-11-28, override anything below)
- **Captures: one call at a time, at most one retry.** If it fails or frames badly, stop capturing and rely on the
  numbers; say in the report what was not seen. Never get stuck re-framing.
- **Attachment check is required** after the last change:
  `local A = load("ClassicRigs/Shaped/_attachcheck.luau"); A(model)` must return an empty list (every bone touches
  its parent). A negative `sink` on a limb makes it float beside the body (seen on Mandrill arms).
- **zscan does not scan tapered boxes**: a marking lying on a tapered body face can z-fight unseen (Wildebeest
  belly band). Give such markings their own clear offset (sink at least 0.02 different from any neighbour, or 0.2
  thick), or leave them out.
- **Leg build follows the animal's weight class**, not one rule for all (owner: heavy animals all looked the same):
  - Graviportal pillar legs (elephant, mammoth, sauropods, stegosaurs, ankylosaurs, ceratopsians, hippo, giant
    rhinos, giant sloth, glyptodont, giant tortoise, pareiasaurs): `leg.thick` about 0.45-0.5 × body width,
    thigh taper 0.88 or more (a near-straight column), `shinTaper` 0.95-1.0, a broad round foot at least as wide
    as the shin with nails on its front, legs vertical (lean / shinLean / hock 0-3).
  - Mediportal heavy (cattle, bison, yak, musk ox, bears, tapir, pigs): thick about 0.4-0.45 × body width, taper
    0.7-0.8.
  - Cursorial (horses, deer, antelope, cats, dogs): thick about 0.28-0.38 × body width, taper 0.5-0.65.
- **Fleece / fur animals are covered everywhere except the face** (alpaca, sheep...): body, neck, head back and
  top, cheeks, ears' outside and legs down near the feet; never a fleece "cap" on a bare body.
- **Visible claws**: a claw must show from the front 3/4 and the side. Folding claws fully inside the foot
  silhouette hides them; raise them instead (bottom above about 0.3) so they clear the walk.

#### End pieces and hair (owner: "paws, feet, claws and hair decorations feel careless and stuck on"; pilot 2026-11-28)
Compared with the references (`Attachments/style-ref/classic-animal-ref-11` horse, `-12` kangaroo, `-14`
crocodile):
1. **Claws and nails are small, dark and grow out of a toe.** Near-black (the `black` / a dark key) or a clearly
   darker shade of the foot colour, never white or pale (exception: a species whose claws really are pale AND large,
   e.g. sloth: then a warm bone colour, not pure white). Each claw continues a shaped toe: first the foot splits
   into 3-4 short tapered toes (the crocodile foot), then a small pointed claw (about 1/3 of the toe width, tapered
   to a point, slight downward hook) sits on each toe tip, sunk into it. No row of claws glued on a flat box face.
2. **Feet continue the leg.** The leg tapers into the foot; a hoof / paw is a darker block of about the leg's end
   size with a sloped front (horse ref), not a wider slab or an offset box. Paws: a slightly flattened, rounded
   block with toe splits (dark groove lines) instead of separate nail sticks.
3. **Hair, manes, beards, ruffs and tail tufts are 1-3 big masses** in the secondary colour that follow the body
   line (horse mane = one chunky slab along the neck crest, tail = one tapered mass), not rows of small locks,
   tiles or spikes. Spike rows only where the animal really has spines or a bristle crest, and then few and
   bigger.
4. **Fewer, bigger details.** Remove or merge any add-on smaller than about one stud (0.25) except eyes,
   pupils, nostrils and mouth lines. Do not decorate every surface; the stud texture carries the surface.
5. Everything still: walk check, zscan, attachment check, nothing but feet below 0.05 at rest.
Corrections from the pilot (6 animals):
- Claws about HALF the toe width (1/3 is invisible at scale 0.9); fingers, toes and claws are exempt from rule 4.
- Foot claws resting on the ground cannot be rotated down (they dip under the ground): flat bottom, top tapered
  to the point (`taper = {0.35, {1, 0.25}, axis = "-z"}`). Only raised claws and hand claws get a real hook.
- Groove lines only read on a lighter foot (at least 2 shades darker than the foot). On near-black hooves make a
  real split (two toes with a gap).
- Splayed toes: `rel = "hoof"`, `rot = {0, a, 0}`, centre = base + (-sin a, 0, -cos a) × len / 2 (mirrors fine).
- Features on a sloped hoof front: `rel = "hoof"` with setback = (1 - hoofSlope) × depth / 2 (`on` sits on the
  bounding plane, not the slope).
- A mane crossing Neck and Body is two pieces that must overlap at the shoulder and stand about 0.2 above the
  highest hump layer, or it hides behind the head.
- Tail tuft: replace the template's straight tuft with one hand-placed mass that starts stalk-thin and flares.
- Biped hands: leave `hand` out and add a palm box with `rel = "forearm"` when the cube hand looks stuck on.

#### Patterns v2 (owner after pilot 1: "now too messy and disorderly, not pretty") — OVERRIDES the v1 rules below
The reference zebra is ORDERLY: bold, clean, nearly parallel stripes with a steady rhythm. Variation is gentle.
- **Rhythm first**: within one body region, stripes are parallel (angle varies at most ±8° from region to
  region, changing gradually), evenly spaced (gaps within ±15%), similar width (±20%). 5-7 stripes per body side,
  4-5 on the neck, 3-4 rings per leg. Direction changes only between regions (barrel vertical → rump angled →
  legs horizontal), and each change is smooth.
- **Clean shapes**: every stripe is one clean bar that runs fully across its face (or to the dorsal line); no
  forks, branches, scraps, offset segments or stickers. A stripe may taper at its lower end (narrower toward the
  belly) instead of stopping short.
- **Bold, not busy**: stripes are bold (black about 40-50%), fewer and wider rather than many thin ones. Count
  the pieces: Zebra about 35-45 pattern pieces in total, not 65.
- **Spots**: 2 sizes (not 3), evenly distributed (like a loose grid that has been nudged ±25%, rows following
  the body length), consistent density over a region, fading in size toward legs / face; Cheetah 10-14 per flank.
  Rosettes: the same even layout, each rosette the same construction (4 short bars around a centre), 2 sizes.
- Both sides mirrored is fine (symmetry is part of the clean look).
- **Flat, not raised** (owner: the raised / thick stripes hurt the look): pattern pieces stand only about 0.03
  proud of the surface (for example 0.08 thick with sink 0.05; never the old 0.14 / 0.07 = 0.07 proud), and are
  not bevelled. On tapered faces compute the sink per piece so it neither floats nor sinks under the surface;
  keep at least 0.02 between neighbouring planes so it does not z-fight.
- **Continuous, not broken** (owner: "some stripes end abruptly, they don't connect"): a stripe is one band
  through the animal, not separate bars per face. Define each stripe once as a plane in MODEL space (a point, a
  normal, a width); then every host it crosses (body, neck, thigh, mane, tail) gets a wrap band computed from that
  same plane, so at every seam (side → back → other side, body → thigh, neck → body, neck → mane) the stripe meets
  its continuation at the same position, angle and width. Wrap bands go round the whole section of a part (a box
  slightly larger than the part's section along the band, tilted to the plane), so stripes turn corners instead of
  stopping at a face edge. A stripe may only end where it naturally fades (narrowing toward the belly or the
  inner leg), never at a part's edge.
  Reference implementation: the stripe-plane engine in `Shaped/Zebra.luau` / `Okapi.luau` (one plane per stripe,
  a box wrapping the whole section when the plane is within 13° of square to the part, otherwise one flat bar per
  face cut from the same plane, bars running 0.03 past the edge to close corners). Copy it for other striped
  animals. Angled stripes cost one bar per face (Zebra 99 pieces, 47 CSG).
- The same "about 0.03 proud, no bevel" applies to plain colour patches (pale bellies, chests, face masks,
  forehead patches, saddles): every flat marking, not only patterns. A mark on top of another mark stands 0.02
  above it.
- v2 reference values (Zebra / Okapi / Cheetah / Jaguar in `Shaped/`): zebra bars 0.28 wide at pitch 0.6 (~47%
  black), barrel tilts -6 → 10°, rump 22°, shin rings 0.18 → 0.15 at pitch 0.42; okapi white bars 0.13 at pitch
  0.36; cheetah spots L 0.30 / S 0.20 on a hex grid, step 0.74, nudge ≤ 0.1; jaguar rosettes L 0.56 / S 0.40,
  step 0.8. A bar on a leaning thigh looks steeper by the thigh's lean: subtract it.

#### Patterns v1: stripes, spots, rosettes (pilot 1, partly superseded by v2)
Reference: `Attachments/style-ref/classic-animal-ref-09.webp` (zebra). What it does that our "barcode" does not:
1. **Direction follows the body part**: torso stripes vertical, rump / haunch stripes turn diagonal toward the
   tail, leg stripes are horizontal rings that get thinner and closer toward the hoof, neck stripes continue the
   body stripes and bend toward the mane, face stripes angle across the face and converge toward the nose.
2. **Irregular, not evenly spaced**: 2-3 stripe widths, uneven gaps, different lengths; many stripes stop short
   (do not all wrap round), some are short offset segments or split into two. Never a row of identical bars at a
   fixed step.
3. **Dark is thinner than light** on a zebra (about 35-45% dark), and the stripes on the back meet the dorsal line.
4. **Spots and rosettes**: 3 sizes, scattered without a grid (use a fixed jitter table, not a loop with a constant
   step), denser on the back and flanks, smaller and sparser toward belly, legs and face; rosettes are 3-4 small
   dark pieces around a slightly darker centre, not a single square. Cheetah: solid round-ish spots; leopard /
   jaguar: rosettes (jaguar bigger with a centre dot).
5. **Pattern must sit flush**: on tapered faces compute sink per piece, or use flat (untapered) faces; never
   floating plates. Keep total add-ons reasonable (merge where a pattern can be one bigger piece).
Pilot notes (Zebra, Okapi, Cheetah, Jaguar):
- Round spots: a "cross" of two boxes (d × 0.62d and 0.62d × d), each turned by its own angle; bevelling every
  spot costs one CSG op per spot (+100 per animal). Spot positions from a hand-written table.
- Stripes: a small spec helper that turns a stripe given as two points on a flat face into one bar (size, `uv`,
  `spin`) makes irregular, angled stripes easy (`sideBar` in `Shaped/Zebra.luau`; copy it).
- On flat side faces a short stripe reads as a sticker unless it touches a neighbour: use forks and branches.
- Body-to-leg continuity: convert stripe angles into each leaning thigh's own frame.

#### Lessons from earlier batches (read these)
- Camera: models face -Z. A camera on the -Z side looking toward +Z sees larger x on the LEFT of the frame.
- Quadruped tail-chain piece i middle thickness = thick × r^(i-1) × (1 + r) / 2 with r = taper^(1/segments).
- A strong `tail.curve` (50-60 on 5 pieces) makes a curled tail without hand-placed boxes; keep it off the ground.
- Markings on tapered wings / necks: sink = 0.07 + thick × (1 - taper) / 2 × (1 - v) / 2 worked for birds.
- Biped `tail.taper` scales width and thickness together (a fan tail gets thicker at the tip).
- `on = <tapered host>, face = "top" / "bottom"` placed parts in the wrong spot once (crow bristles): if a
  feature lands far from where you meant, use `rel` coordinates instead and check it in a capture.
- Skull caps / slab markings 0.3 thick read as a lid once bevelled: keep markings about 0.14-0.16.
- On a tucked (tapered) body, side markings low at the rear hang below the rising belly: keep the lowest row
  forward, or at v >= -0.35 with tuck 0.75.
- Leg spots 0.12 thick (not 0.1) avoid a ZFIGHT with 0.24-thick body markings when `leg.out` is about 0.1.
- Taper axes on `on` parts follow the host's axes, not the face. A factor of 1 on the axis facing out keeps that
  face flat, so markings on it need no `sink` tuning (ears, ruffs).
- Old library tail fans may be built wrong: a blade at `z = +sin(a)` with `rot = {a,0,0}` points the opposite way
  from its offset; the offset must be `-sin(a)`. Check fans copied from the old files.
- Spikes, plates, bumps: a tapered box on the face (`taper = {x, y, axis = "z"}`) stays attached better than a
  45°-turned box. Outward-leaning horn: one-sided taper `{ {-0.2, 0.75}, 0.35, axis = "y" }`, left and right
  written separately.
- Sink on a tapered body with taper `{x, {1, k}}`: feature on the back face at v needs
  sink = base + (1-k)·d/2·(v+1)/2.
- Capture framing is wide-angle: judge faces with one animal per frame at about 10-14 studs; group frames only for
  silhouettes. Re-capture after the last look change of an animal.
- Crest blades / plumes on a crown: `rel = "skull"`, centre = (0, y0 + cos(a)·h/2, z0 + sin(a)·h/2),
  `rot = { a, 0, 0 }` (positive a leans back), `taper = { 0.6, 0.2, axis = "y" }`. Taper axes on `rel` parts are
  predictable; on `on` parts they follow the host's axes.
- A chin marking under a tapered muzzle (bottom factor 1) shares the skull's bottom plane: make it 0.2+ thick.
- Tail rings on chain pieces: `rel = "tailN"`, local +y is the base end; ring width = thickness at that y + 0.06.
- Side views: turn your own model 90° for the capture and turn it back (yaw 0) afterwards; a row seen from -x
  hides its animals behind each other.
- Mirrored features on a mirrored host: keep them centred in `u` (a `u` offset put a tuft on one ear only), or
  check both sides in a capture.
- Leg patches on shaped thighs: put them on the thigh's side face (flat when the x taper factor is 1), not on the
  old wrap-box `rel = "leg"` patches.
- Eyes on a side eye-ring use `face = "right"` like the ring (`face = "front"` makes them jut forward; several old
  library files have this).
- Two overlapping side markings with the same thickness and sink give a union-colour zscan hit: sink one 0.01
  deeper.
- Band round a tapered neck at height y: section factor s = 1 - (1 - taper) * (y / len + 0.5).
- Hair or wool covering the upper leg: `leg.color = <wool>` + `shinColor = <leg colour>`, not a sleeve box.
- Camelid pads: `hoofSlope` about 0.9 plus a split-toe line.
- Horn chains (`rel`): taper each piece to the next piece's size (r = t_next / t), last piece 0.35-0.5.
- Curved bill as a `rel` chain: link at `{0, sin(a)·(L/2 - 0.04), -Lprev/2 - cos(a)·(L/2 - 0.04)}`,
  `rot = {a, 0, 0}` (positive a curves up).
- On a `top` / `bottom` face, size is {width, forward depth, thickness}: swapping them makes a piece stick out.
- Side markings about half the head length wide: keep u <= 0.35 or the front edge lands on the skull front plane.
- Toes on a tapered foot (`footTaper = { 1.35-1.4, { 1, 0.4 } }`): place them at `uv v` about -0.45 on the foot
  front (the front face is only about 0.4 × footH tall).
- A model turned -90° for a side view faces +x: put the camera on the +x side.
- Side-face ears with `mirror`: `rot = { 0, 0, -55 }` droops them down and out, +55 points them up. When unsure,
  read the part's RightVector on a `mode = "parts"` temp build instead of guessing from a capture.
- Hanging lock / fringe on a side face narrowing to its tip: taper `{ 1, k, axis = "-y" }`; on a front / back
  face `{ k, 1 }`. Put the slope on the feature, not on its host, when a feature sits on that face.
- Curved tusks / horns: `rel = "skull"` pieces centred on the arc's segment midpoints, `rot = { a, 0, 0 }` (+y
  points along (0, cos a, sin a); a = -90 is straight forward).
- Heavy wide feet near the walk limit: shinTaper about 0.88, hoofSlope about 0.85.
- A taper only narrows: a piece wider at its far end is sized to the wide end and tapered at the base.
- Turning a model for a side view: rotate about its current pivot (`m:PivotTo(m:GetPivot() * CFrame.Angles(...))`)
  or rebuild with the angle; `PivotTo(CFrame.new(x, 0, z))` sinks it 0.35-0.5 (pivot is not at ground level).
- A hanging trunk / drooping snout tip goes on the muzzle FRONT face (negative v, tapered on -y); on the bottom
  face it hides under a small head.
- The walk check counts anything touching the ground at rest as a "foot": a tail, belly or trunk resting on the
  ground passes it silently. After a build, check that no non-foot part (tail, body, head, trunk) gets below
  y = 0.05 at rest.
- Group side views: turn the whole row -90° about each model's pivot, capture from the -Z side, then turn back.
- On both `right` and `left` faces `u` runs forward: a left-side feature written separately keeps the same `u`.
- A round body (w ≈ h ≈ d) reads as a die even bevelled: give it a chest taper of 0.8-0.88 or a longer body
  with more lean.
- Fan tails: separate `rel = "tail"` blades, `rot = {0, 0, a}`, centre = P0 + (sin a, -cos a)·L/2,
  `taper = {k, 1, axis = "y"}` for a narrow base.
- Inside `add.ShinF` / `ShinB` (mirrored legs) `face = "right"` is the outer side on both legs.
- Long claws reaching past the foot front dip ≈ reach × sin(back swing) under the ground: keep them inside the
  foot length or fold them along a side face. Very large feet (~2 studs): hind lean ~2, hock ~-2.
- Amphibians get blunt, lightly tapered toes (taper about 0.75), not pointed claws.
- A tan full-screen UI (or dice / Shop / Backpack screens) in a capture is the human UI session's StarterGui sample: ignore it, never touch UI.
- To wait for the capture lock, poll inside one execute_luau (loop up to 15 s with task.wait(0.25); longer calls
  time out on the MCP side but keep running in Studio, so after a timeout check whether you hold the lock).
- Edit spec files only with Edit / Write. PowerShell `Set-Content -Encoding utf8` adds a BOM and the spec then
  fails in `loadstring` ("attempt to call a nil value").
- A back that falls toward the rump (withers, hump): stacked tapered boxes on the body top; a top-face wedge did
  not show. Wrap marking on a knee shin: `rel = "shin"`, sw = thick·taperX − 0.06,
  sd = depth·hindDepth·flare·taper − 0.06.

## Plate meshes from Blender (pilot findings, 2026-12-02)
**Status: rules from the first plate creatures** (one pilot creature, then a fresh-session test on two more, all
owner-approved).
What the fresh-session test added to the rules (now in the skill `roblox-plate-creatures`):
- a front leg hangs from a shoulder joint in front of / below the rib cage, with a shoulder blade leading to it
  (owner: "the legs grew out of the ribs");
- glow sits inside a built structure (core behind ribs, furnace behind bars, gem in a setting) in stepped
  values; bare neon lines on flat faces were rejected as too simple;
- the back gets the same detail as the front (a follower is seen from behind);
- eyes about 30 % of the skull width each, on the skull's front corner;
- under ~12 studs write the creature at true size: the stud is fixed at 1 stud, so plates smaller than a stud
  show noise and the look comes from the stepped silhouette and density;
- plate count follows the surface type, not a target (891 / 474 / 318 boxes approved);
- Biped: an arm is one animated bone with welded pieces, Jaw is its own bone, and a long foot needs a ground
  check at the walk's angles;
- MeshPart count comes from bones x surface kinds, not size (wolf 29, golem 33, dragon 44).

Why it exists: Part / union rigs written at 3-6 studs cannot carry detail (a plate is a quarter of the body).
Reference-quality creatures are 10-40 studs long and covered in many 1-2 stud plates. A script in Blender builds
those plates as boxes; one mesh per bone goes to Studio.

Engine facts (tested in Studio, each with a side-by-side capture):
- **Vertex colours work on a MeshPart with a MaterialVariant** (`Studs`): the mesh carries the whole palette,
  `MeshPart.Color` stays white and multiplies on top. So one MeshPart per bone holds every colour, and a
  single-colour variant (gold) is `Color = tint` on each MeshPart: the value range of the plates survives.
- **A SurfaceAppearance ignored the vertex colours** (stud texture by UV, 1 UV unit = 1 stud): studs line up per
  plate, but every colour then needs its own MeshPart (and its studs would scale with the mesh: not tested). Not used.
- **The stud material is projected along the MeshPart's own axes** (already known): a plate turned inside the
  mesh gets cut or skewed studs (clear at 25-45° yaw; a 20° pitch only stretches ~6 %).
- **Roblox bakes object rotation into the mesh**: MeshParts arrive at orientation 0 whatever the Blender object's
  rotation was. To get turned studs, export each turned group **in its own frame** (object matrix = identity)
  and turn the MeshPart back in Studio from a manifest. Studs then match a Part plate for plate.
- `Model:ScaleTo` keeps studs at 1 stud (a Giant shows more, smaller-looking studs), same as Part rigs.
- A multi-object FBX uploaded with Rat arrives with Roblox x = -Blender x, y = Blender z, z = Blender y, 1 unit =
  1 stud (`global_scale = 0.01, axis_forward = "-Z", axis_up = "Y"`), each MeshPart centred on its own bounding box.

Build rules (seen on one creature):
- Write the creature as a Python script of boxes (`plates.py`: `Rig.bone`, `Rig.piece`, `box`, `stick`), not by
  hand: 900 plates rebuild in under a second, and a proportion change is one number.
- Three surface kinds per bone, each its own mesh: `studs` (variant), `smooth` (horns, teeth, claws: no studs, so
  they may be turned freely), `neon` (glow). A straight run of plates that is turned (a wing plane, an open jaw,
  each bent limb segment) is a `piece` with its own frame, welded to its bone.
- Detail = plate count at size: about 30 studs long, ~900 boxes, ~10,600 triangles. Surfaces repeat by loop
  (ribs, vertebrae, membrane grid with a torn edge, shingled scales stepping outward row by row).
- Stepped, axis-aligned stacks (neck, tail, snout) give the voxel look for free and need no extra pieces.
- **Limbs need anatomy, not stacked boxes** (owner: straight box legs looked "childish" on an otherwise good
  model): bent segments, a joint knob at each end, paired lower bones with a gap, a long foot bone, splayed
  two-joint toes with claws. The shared Walk only needs the hip and knee pivots, so the rest pose may be bent.
- A shared Walk swings every leg the same angle, so on a long-legged creature the hind foot reaches the front
  leg (owner saw it clip). Put the hind legs on a wider track than the front legs and check in Blender, before
  uploading, that the leg chains' bounding boxes do not overlap at the walk's extreme angles.
- Value range: write the ramp darker and warmer than wanted (studs + daylight lighten it), light on top faces
  and upper plates, dark underneath; a tiny random oversize per box (0-0.05) keeps plates from sharing a plane.
- One signature feature sized to own the silhouette (here wings 1.45x the first guess) and one accent colour.
- Keep the archetype's bone names and parent chain; extra moving parts (wings) are leaf bones without keys yet.

Cost measured on the pilot: 44 MeshParts and ~10,600 triangles per creature (current Part rig: 31 parts). Nine
walking (measured on the 32-MeshPart version, before the limb rework added 12): +288 draw calls / +175k rendered
triangles against +99 / +37k for nine current rigs; both held 60 fps on the owner's PC (GPU frame ~2 ms either
way). **Phones not measured.** One change = run script, export, `rat asset upload` (~10 s), run the assemble
script: about 15 s, a new asset id each time (old ids pile up).

**Skill: `roblox-plate-creatures`** (`%USERPROFILE%\.claude\skills\roblox-plate-creatures`) is the working copy of
these rules and of the tools (`scripts/plates.py` builder + checks + exporter, `scripts/assemble.luau`). Change
rules there; this section keeps the findings. Studio's `GetBoundingBox` over-reports creatures with turned
pieces; measure size in Blender (`report`).

## Candidate methods
| | Method | Good | Weak |
|---|---|---|---|
| A | Spec → Parts / unions built in Studio (spike 1) | no upload, 2-call loop, native studs, editable forever, rig comes for free | bevels and curved pieces cost CSG work; many unique unions untested for performance |
| B | Same spec → Blender script → one MeshPart per bone and colour → upload | bevels and any shape, fewest draw calls, instancing | upload round trip per change, one part per colour per bone |
| C | Own light modelling tool (web viewer on the same spec) | owner can look and nudge without Studio; multi-view sheet in one image | only worth it if the Studio loop proves too slow; spike 1 says it is not, so far |
| D | Roblox procedural model / StudForge as first draft → convert to spec | cheap first shape from text or image | no rig, no style control, extra conversion step |
| E | Image sheet first → spec | best likeness to a concept | needs an image tool; blocked until the owner decides on Codex |

All of them can share **one spec format and one skeleton naming**, so the choice is about how primitives become
geometry, not about how models are described. Current lean (AI's, not yet the owner's): A as the default, B as an
export of the same spec only for models that need bevels or ship in large numbers.

Since 2026-12-02 big, detailed creatures use the plate-mesh route ("Plate meshes from Blender", skill
`roblox-plate-creatures`); method A (this note's spec-built rigs) remains the route for small template animals.

## Open questions
- The library swap (shaped specs in `Shaped/` replacing `Animals/`) waits for the owner since 2026-11-28; steps in
  "Rollout corrections and library swap". Per-animal doubts for that review: [[_rollout-progress]] (`Style/ClassicRigs/Shaped/`).
- Game-side code exists as a prototype (`ClassicRigAnimator`, see its section); open: foot sliding by eye, cost
  with many models, client-side playback. (Not going into the reusable library for now: owner, 2026-11-27.)
- The six Part animals in `Workspace.Animals` (Hyena, Giraffe, Deer, Sheep, Turtle, Basilisk: plain Plastic blocks,
  one Motor6D per Part, 22-86 Parts each) are an earlier session's attempt during the scene tests (owner,
  2026-11-26); they are not a reference for this method.

## Changelog
- 2026-12-04: skill `roblox-plate-creatures`: rules for held items (flat face per view, clearance at both ends
  of the 22 deg arm swing, size with and without the item), ramps of two materials told apart in hue, sockets
  that read as glasses, thicker skeleton limbs and blades, export one creature per Blender call; three new
  examples (weapon-and-shield biped, fur biped, bark biped).
- 2026-12-11: plate creatures, second-pass review of a batch built by sessions working alone (one game's zone):
  eight repeated "liveliness" faults (one value, table stance, mirror symmetry, no story detail, glow = eyes,
  neon-only colour, comb-like markers, blanket-like coverings) written as rules in the skill's playbook, section 6b;
  Biped walk swing corrected to +-30; one test of a generated reference picture (useful as direction, not as a blueprint).
- 2026-12-12: split: history moved to [[Classic Rigged Models Archive]] (spikes, tests, Hopper and publishing logs,
  procedural-model test, outside research, changelog to 2026-12-06). Added from deleted one-time notes: the library workflow, recovery and worker lessons (batch run log and
  worker brief), the rollout corrections and swap steps (hand-over), the shaped-spec rules (rollout brief).
  Status and open questions brought up to date. Pilot test tables and batch lists of the shaping pass and the
  rollout agents' Studio set-up moved to the archive too.

## Related
- [[Visual Style]]
- [[Classic Stud Style]]
- [[Classic Stud Daylight]]
- [[Classic Rigged Models Archive]]: history (spikes, tests, logs, changelog to 2026-12-06)
- [[Creature Action Animations]]
- [[3D Model Workflow]] (3D topic)
