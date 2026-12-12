# Playbook: one session builds a creature alone

Your team supplies its own roster (name, tier, look, body type and size per creature), palettes and size bands;
every number below that stands for one of those is an example from the original game, marked as such.

Written 2026-12-06 from the first 28 built creatures and from what the directing session changed after every
builder's first result; revised with what the first solo build (an upright jackal-headed biped with a curved
blade, 7 builds) had to guess, and on 2026-12-11 with the liveliness rules (section 6b). It is for a session that
has seen none of that history: follow it top to bottom and you design, build, upload, assemble and register one
creature without a second model reviewing in between.

**Scope.** The common rows and the "rarer" row of your roster (section 2.1), on a body type that already has
bones and animations, with surfaces that already have an approved recipe. Everything else stops at section 9.

**What to read, in this order, and nothing more** (context is the cost: a session that carries 200K tokens pays
for them on every call):
1. This file.
2. `SKILL.md` sections 2 to 5 and 7 (design rules, script, checks, export; skip 1, 6, 8, 10: this file replaces them).
3. `references/archetypes.md`: only your body type's row and notes.
4. `references/surfaces.md`: only the entries of the surfaces your creature has.
5. `references/review-checklist.md` (short; you run it on yourself).
6. The one closest script **for the body** (table in section 4), plus at most two named blocks from other
   scripts for parts that body script does not have (section 4, "Borrowed parts"), and the one closest worked
   sheet (section 3).
7. Your creature's roster row and its set's palette (section 2.4).

**Keep the context small while you work** (the first solo test made 82 calls carrying about 239K tokens each;
most of that was images and re-read files):
- One image per build: `render_sheet` at `size=384` (four views in one picture), read once. Use `look` only for
  a close-up that the sheet cannot show (a face, a join, the underside), at `max_size` 384, one view per call.
- Never look again at an image you have already seen, and never re-open an old capture "to compare": write down
  what you saw in one line when you see it.
- Read each file once. Read a borrowed block by its line range, not the whole script.
- Batch the faults: after a build, run the whole of section 6 and collect **every** fail, then fix them all in
  one edit and build once. One build per fault is the commonest way a creature takes seven builds.
- Run the number checks (`report`, `walk_clearance`, `ground_check`, `arm_swing`) at the end of the script so
  every build prints them: no separate calls.

Do not read: the project's design doc, the whole hand-over file, other creatures' scripts "for ideas", the vault's
history notes. If something is missing from this playbook, that is a finding for your report, not a reason to
go reading.

Project facts to fill in for your game (the rest of this file refers to them):
- Repo `<project>`. Creature scripts (for example `tools/plate-creatures/<Name>.py`), sheets and renders (for
  example `docs/<batch>/specs/`, `docs/<batch>/renders/`).
- Roster: your game's roster note.
- **One Blender file for every creature of the game**: `<creature .blend>` (section 5). Exports
  (`<Name>_v<n>.fbx` + `.json`) go in the same folder.
- Roblox group that owns the game: `<your group id>`. The game's place, already open in the owner's Studio. Never
  open another place or another Studio window.
- One Blender and one Studio may be shared with other sessions. Studio captures one at a time.
- No time estimates in anything you write. No chores for the owner (nothing to paste, run or pick from):
  decide the obvious yourself and say what you decided.

---

## 1. The family in numbers

Keep a table of every built creature, as it stands in the file (width / length / height in studs, from
`report()`), so the next creature is sized against its neighbours. Columns and **example rows** (values from the
original game, names replaced by row and body type):

| Row | Body type | W / L / H | Boxes | Tris | Meshes | Build mode |
|---|---|---|---|---|---|---|
| common | Hopper | 3.5 / 7.3 / 8.3 | 566 | 6,792 | 19 | merge |
| common | Quadruped (bone wolf, `ExampleQuadruped`) | 2.5 / 8.6 / 5.7 | 318 | 3,816 | 16 | merge |
| common | Biped (skeleton with sword and shield, `ExampleBiped`) | 7.4 / 6.6 / 11.2 | 290 | 3,480 | 12 | merge |
| common | Insect | 10.7 / 14.7 / 8.0 | 832 | 9,984 | 11 | merge |
| rarer | Quadruped (antlered) | 9.3 / 13.7 / 13.6 | | 6,252 | 16 | keep_smooth |
| rare | Insect (spider, `ExampleInsect`) | 8.6 / 8.6 / 4.3 | | 4,764 | 41 | separate |
| boss | Quadruped + wings | 33.6 / 33.3 / 24.2 | 891 | 10,692 | 44 | separate |

What such a table says, as rules (they held over more than sixty creatures):
- **Common and "rarer" rows are merged builds with 8 to 17 MeshParts**: one studs mesh per bone, plus neon on one
  or two bones, plus at most one or two smooth meshes (`keep_smooth`). If your `report()` prints more than 17
  meshes on such a creature, a bone or a kind is carrying one or two boxes that a neighbour could hold. Why:
  draw calls follow MeshPart count and a player may own many of them (SKILL.md section 7).
- **Triangles: 3,500 to 14,000 for those rows** (12 per box). There is no target count; the count follows the
  surface. Skeletons of thin bars come out low (290 to 500 boxes), voxel-shell bodies high (800 to 1,150).
  Outside 250 to 1,200 boxes, look for the reason before going on: under it, the creature is probably thin or
  plain; over it, a shell's grid is finer than it needs to be.
- **Height and width matter as much as length.** A creature built to the roster's length but low and narrow
  reads a tier smaller. Compare all three numbers with its neighbours in the table before building.

---

## 2. From a roster row to a design

The roster row gives: name, tier, look (a few words), body, size, and for the rarer rows a rare cue. Make the
decisions below in this order and write each into the sheet (section 3) as numbers. Do not start the script
before all eight are written: decisions made while looking at a half-built model come out timid.

### 2.1 Row: which rung of its set the creature stands on
The original game grouped creatures in sets of eight (one per area of the world), from commons to a boss and two
rarest; your roster may differ. Map each of your slots to a row of `references/rarity.md`:

| Slots (example: a set of eight) | Row in `references/rarity.md` | Who builds it |
|---|---|---|
| 1-4 | Common row (whatever the tier word says: a set can call them "Uncommon" and "Rare" and they are still its common row) | this playbook |
| 5 | Rarer | this playbook |
| 7 | Very rare | stop, section 9 |
| 8 | Rarest | stop, section 9 |
| 6 | Boss | stop, section 9 |

The row, not the tier word, decides the cues. Each row adds one **kind** of cue to the row above; detail density
is the same in every row (a common is built as finely as a rare).

| | Common row | Rarer |
|---|---|---|
| Size | inside the set's common size band (your roster's) | top of the band or up to 1.2 x it |
| Silhouette | the animal itself + **one** signature feature made of its own anatomy, nothing wider than the body unless the animal is wide by nature (wings, a hood, legs) | **one added part that is wider or taller than the body** and is not anatomy of the plain animal, or is anatomy enlarged past nature: antlers 3.4 x the body's width, horn curls + cloth, a skull mask bigger than the head + a glowing staff |
| Glow | eyes + at most one small spot (a gem, a wound, a mark) | eyes + one built structure (a lantern in the ribs, a staff head in a cage) |
| Materials | 2 (+ a little of the set's marker material, section 2.4) | 3: one that no common-row creature of the set has |
| Build | `merge=True` | `merge=True`, or `"keep_smooth"` when it has cloth, big horns or a big smooth blade |

How the built "rarer" creatures differed from their own common rows (the pattern to copy):
- Common row of small bone or flesh animals; the rarer one adds **cloth** (no common has it) and **horn curls**
  wider than the head.
- A bone quadruped like the set's wolf, but 13.6 tall against the wolf's 5.7, with antlers 9.3 wide on a body
  2.7 wide, hung with moss (third material), a lantern in the rib cage (built glow).
- The set's only weapon holder: mask, staff, reed skirt; taller than the set's other upright creature.
- The set's only weapon holder (a curved blade 8.6 long beside the head) with armour in the marker material over
  half the body and **steel** as the new material.
- **The new material is one that no common-row creature of the set has. The set's marker material never counts
  as new**, however much of it there is. When the roster's rare cue names the marker material ("gold armour"),
  keep the cue as an **amount** (armour over a third to a half of the body, where the common row has one collar
  or band) and bring the new material in on another part (the blade: steel `1C1C20 34343A 54545A 76767A 9A9894`).
- **The signature feature and the added part may be the same part** (antlers can be both). They may also differ
  (a jackal skull and ears as identity, a blade as the added part): then the added part is the signature, gets
  the size ratio and the x 1.3 to 1.4, and the other is written as "identity feature" with its own numbers.
- So a "rarer" creature that only is "a common with more spikes" is wrong. Name its added part and its new
  material in one line each; if you cannot, the design is not a "rarer" one yet.

A common that looks too plain gets its one feature enlarged, never a second feature: a second feature spends
the cue the rows below need.

### 2.2 Size
- Take the roster's size as the main dimension (length for four legs, serpents and insects; height for upright
  bodies; wingspan for flyers). Then fix the other two from the animal and from the neighbours in section 1's
  table so it does not read smaller than the creature one slot above it.
- Write at true size: `final_scale=1.0`, every number a real stud. (Only the rarest rows were written large
  and scaled.)
- The final `report()` may differ from the roster by about 5 %; a bigger difference is reported, with the reason.

### 2.3 Silhouette and signature feature: the decision that matters most
1. Write **one sentence a child could draw from** ("a tall lean skeleton jackal standing like a statue, two huge
   pointed ears straight up, a broad stepped collar").
2. Name the **signature feature**: one part. It must be readable from the front, the side and 3/4, also in a
   160-pixel picture (a collection-screen cell).
3. Give it a size **as a ratio of the body**, then multiply your first number by 1.3 to 1.4. This is not
   optional: in every batch the first number was too small and had to grow after the first render.

   | Creature (body type) | Feature as built (after the fix) | First number was |
   |---|---|---|
   | antlered bone quadruped | antlers 9.3 wide = 3.4 x the body's width | 1.4 x smaller |
   | reared serpent | hood 10 wide = 4.5 x the column's width on each side | 7 wide: vanished at 3/4 |
   | horned beetle | horn 40 % of the body's length, 0.9 wide everywhere, root 2.0 long | a thin stalk from the side |
   | long-eared bone quadruped | ears 3.2 tall = a third of the head-to-ground height, 1.05 wide facing forward | (written with the factor, passed) |
   | biped with outstretched arms | arms 44 % of the height, 1.0 thick | (passed) |
   | big-eyed hopper | eyes | 1.2 x smaller |
   | low sprawled quadruped | back keels | 1.5 x smaller, jaw too closed |
   | flesh biped with a shoulder growth | the growth | 1.3 x smaller and too near the head: it must stand out of the outline |
   | small dog | collar radius 0.78, spikes 0.95 | 0.6 and 0.62 |

4. A feature that is thin in one direction (a comb, a fin, an ear, a blade, a hood) disappears from the view
   along it. Give it real width (0.4 studs or more on a 12-stud creature), turn its flat face toward the view
   that matters, and say in the sheet which views carry it and what carries the read in the other views (a
   serpent's hood is thin from the side: there the column and the skull carry it).
5. Head: 1.15 to 1.2 x what anatomy says. "Anatomy" for an animal's head on its own body is the real animal.
   For **an animal head on an upright human body** there is no anatomy to start from; use these floors, taken
   from such a creature after its head had to grow (measured to the skull top, without ears or horns):
   cranium width at least 0.17 x the standing height and at least 0.6 x the rib cage's width; snout tip to the
   back of the skull at least 0.38 x the standing height. (Example: 15.7 to the skull top, cranium 2.65 wide on
   a 4.3 rib cage, skull 6.0 long.) Then check it beside the set's other upright creature in section 1's table:
   its head must not be smaller in studs.
6. Stance in a word (proud, hunched, low, reared) and put it into the numbers: a pose that is only in the words
   does not get built (section 6b, L2).

### 2.4 Palette: the set's, then the creature's
A set of creatures that belongs together has a palette, so that they read as one set and differ from the set
before. It has four parts: the **bone ramp** (stained by the place), a **marker material** (the thing that says
where they come from), the **glow hue**, and the ramps of the creature's own materials. Your team writes one row
per set:

| Set | Bone ramp, dark -> light | Marker material | Glow (dark, light, near-white) | Notes |
|---|---|---|---|---|
| example: the family ramp | `241A14 45352A 6B573D 97815A C9B88E` (umber to ivory) | none | one hue per creature | cores `0B0E16 121826 1C2638` (blue-black) |
| example: a set with a marker | the family ramp shifted toward the place's stain, same five values | e.g. tarnished gold `2E2208 5C4712 8F6F1E BF9730 E0BF55` with an inlay colour | **one for the whole set** | fixed `SOCKET 070A10`, `TOOTH E6DDC0`, `CLAW 1A1612` |

Rules:
- **Once a set has a marker material, every creature of it carries some**, even a little, and uses the set's
  glow hue. A serpent built without the marker did not look like it belonged: the fix was a stepped collar of the
  marker with an inlay stone under the hood. A common gets a small amount (a collar, a band, a gem setting); the
  rarer row may be half covered in it.
- No colour outside the sheet's palette table. One accent (glow) hue per creature.
- Each material is a ramp of 3 to 5 steps within one hue. Two materials side by side need different hue or
  value bands, or they read as one (rust written as brown beside wood read as wood: rusty iron is brown only in
  its two dark steps and grey steel above).
- Write every colour **darker, warmer and greyer than looks right in Blender**: studs and daylight clean and
  lighten them (a grey-pink became a clean pink pig; a pink snout disc had to go from `8A6668` to `6E5456` at
  its lightest). Under a bright daylight sky this applies in full. The exception is a material meant to be dark
  (dark fur, dark feathers, bark): its lightest step must still be a mid value (about `78614D`), or the whole
  surface goes black (a dark-feathered flyer had to be lifted one step).
- Big flat faces get the middle of a ramp, never its top.
- Light steps on top faces and upper parts, dark underneath; `ramp(cols, t)` adds a little tone per plate on
  hard surfaces. Cloth is the opposite: one tone per whole turn.
- **First creature of a set with no palette row**: take the family bone ramp and shift it toward the place's
  stain by changing hue only a little and keeping the five values (a desert set moved it toward sand: more
  yellow, slightly lighter top). Pick the marker material from the roster's theme words and one glow hue that no
  neighbouring set uses. Write the four parts at the top of the script, add the row to your table, and mark it
  in your report as "palette chosen by rule, not yet seen by the owner". This is the one taste decision this
  playbook lets you make; it is cheap to change before the set's second creature.

### 2.5 Materials and surfaces
- List every surface and name its recipe in `references/surfaces.md`. A surface without an approved recipe
  (a cape, a sail, rope, tentacle skin, flame, anything soft that is not a bandage wrap) is a stop (section 9).
- Contrast between two materials makes the focus: the part that should be looked at is the lightest or the
  brightest, with a darker material behind it.
- Plate size follows the surface: thin repeated things (ribs, vertebrae, feathers, bars) are many small plates
  placed by loops; mass (armour, stone, a shield) is fewer, bigger slabs 0.8 to 2 studs with studs showing;
  round soft bodies are voxel shells on a grid of 0.4 to 0.5 studs. Keep some studs surfaces 0.5 studs or wider
  on the skull, the back and the limbs: under that width the stud texture is noise.
- Smooth kind (no studs): horns, teeth, claws, eye sockets, beaks, blades' edges, cloth turns.

### 2.6 Body type, bones, attack
- Body type from the roster's "body" word: quadruped, biped, hopper, flyer, insect, serpent. Bones, parents and
  rest pose exactly as `references/archetypes.md`. Anything that bites gets a `Jaw` bone; wings, big ears, tails
  and hoods are their own leaf bones.
- Choose the attack now, because it decides which part must be able to move. The attack animations per body
  type are listed in the vault note `Style/Creature Action Animations.md` (in the original game: Quadruped
  bite / ram / slam, Biped an overhead swing of the **right** arm, so a weapon goes in the right hand, and a peck
  for birds; Hopper a head-butt; Flyer a swoop; Insect a stab; Serpent a strike).
  A creature that needs an animation your game does not have is a stop (new animations are uploads the owner
  approves).
- A body the roster calls "floating", "many legs" beyond the Insect's eight, "mounted", or "+ wings" on a
  walker is not in the table: stop.

### 2.7 Three hero details
Three places where the creature rewards a close look, each with its construction and the view that shows it
(a bone quadruped's: the ears; a collar of three stepped rings with inlay, drops and a gem; the rib cage with nine
connected arcs and paired shin bones). One of them is the signature feature. One of them is on the back or is
visible from behind: a creature that follows the player is seen from behind most.

### 2.8 "Must not happen" list
Write five to eight lines from: what this animal is easily mistaken for ("a jackal: not a wolf; no hackle crest,
no low head"), the faults in section 6 that fit this creature, and the failures in its surfaces' entries. This
list is what you check your own render against first.

---

## 3. The sheet

Write the sheet even though you build it yourself (for example to `docs/<batch>/specs/<Name>.md`). Reasons: (1)
it forces every decision of section 2 into numbers before the build loop, which is where designs go timid; (2)
the model that looks at your result at the end reads the sheet, not your transcript; (3) parts that touch in the
numbers touch in the build.

Format: `references/spec-sheet.md` (template, the writer's rules, and "what sheets got wrong": read that list,
each line was a real fault). You are both writer and builder, so sections 8 and 9 of the template shrink to the
list of checks you will run.

The worked sheet: `examples/sheets/ExampleBiped.md` (its script: `examples/ExampleBiped.py`), **the model for any
weapon holder**: two different arm functions, a held item's facing, its clearance in the arm swing. What changed
after its first build: five fixes, all the sheet's: eyes read as goggles (smaller, in darker sockets), a nasal bar
between two square sockets read as spectacles (replaced by a brow wedge), the rust ramp read as wood (grey steel
above two brown steps), limbs and sword too thin (x 1.3), blade rolled so it showed as a line (flat face to the
front). Two other sheets from the original game are not included; what they taught:
- a bone quadruped's sheet (the cleanest): the side outline in numbers, a set palette, a ring structure written
  as a rule, parts "on the face of X". One fix: the chest front under the collar was one plain dark slab, so a
  ladder of breastbone plates was added; the lower fangs were shortened to clear the upper jaw.
- a "rarer" row's sheet: an added part wider than the body, a third material, a built glow structure, exactly one
  smooth mesh. Five design changes after seeing it: antlers x 1.4, head x 1.18, ribs added over the empty lumbar
  gap, chest deepened, belly line raised to the rear.

How long a sheet is: 12,000 to 20,000 characters. Shorter than that and positions are being left to the build.

Rules that the sheets show and the template does not say loudly enough:
- Start with the **side outline as 5 to 8 points** (f, z) and the front outline as widths. Check in the numbers
  that the head, neck, body and legs touch before writing any part.
- A repeated thing is a rule with a count and a formula, never a list of boxes ("9 ribs at f = 3.0 - 0.58 i,
  scale K[i]").
- A part that sits on another part is written "on the top face of X at (x, f)", and on a voxel shell it is
  placed from the **built cells** (`grid_shell` with `top_of`, `side_of`, `front_of`, `back_of` in
  `scripts/plates.py`), never from the shell's formula: a shell's real faces are up to one cell off its formula.
- Beside every number that could have the wrong sign or direction, write the visible result ("outer end
  higher", "flat face forward", "touches the joint ball").
- Limbs of a skeleton are written 1.3 to 1.5 x thicker than anatomy: at 11 studs tall anything under 0.4 wide
  reads as a wire. Example (a 17-stud bone quadruped): leg shaft 0.62 x 0.72, joint ball a cube of 1.0, knee
  knob 0.9, paired shin bones 0.26 wide and 0.3 apart.

---

## 4. Conventions, with numbers

**Files and names**
- Script: `<Name>.py` in your creature-script folder; `<Name>` is PascalCase without spaces (`ExampleBiped`) and
  is also the collection (`ExampleBiped_Parts`), the export (`ExampleBiped_v1.fbx`) and the model name in the
  game's model folder.
- The script's first lines: a comment with row, tier, body type, signature feature and the sheet's path;
  then `exec(open(__import__("os").path.join(__import__("os").environ.get("ROBLOX_SKILLS") or __import__("os").path.expanduser("~/.claude/skills"), "roblox-plate-creatures", "scripts", "plates.py")).read())`; then
  `start("<Name>", final_scale=1.0, seed=<a number no other script uses>, merge=...)`; then the palette.
- The script ends with `objs = rig.build()`, `show_only("<Name>_Parts")`, `RES = report(objs)`, the walk checks,
  and a `DEV` list printing every place it departs from the sheet.
- Objects are named `<Name>_<Bone>__<kind>` by the builder; do not rename them (the manifest and the assembler
  use the names).

**Closest script by body type** (read one). Included: `examples/ExampleQuadruped.py` (bone quadruped: connected
rib arcs, spine loop, shoulder blades, `leg()` in `frame_of` frames, paws), `examples/ExampleBiped.py` (skeleton
biped with weapon and shield: `arm()` per side, held items), `examples/ExampleInsect.py` (insect: one rigid bone per
leg, underside plates). For a body type with no included script, write the first one from `archetypes.md` and the
closest of these three, and add it to your own examples once the owner approves it. What the original game's
scripts for the other body types showed is kept as rules in `surfaces.md` and section 6.

**Coordinates**: `(x sideways, f forward, z up)`, ground z = 0, creature's left = +x = Blender +x; Blender y = -f.
Boxes are centre `(x, f, z)` then size `(w, l, h)`.

**Kinds and meshes**: `"studs"` (default), `"smooth"`, `"neon"`. Mesh count = bones x kinds. Neon on at most two
bones for the common and rarer rows (usually `Head` for the eyes and one body bone for the glow structure). With
`merge=True` smooth boxes fold into the studs mesh; with `"keep_smooth"` each bone that has smooth keeps one smooth
mesh, so put all smooth of a creature on one or two bones (an antlered quadruped: the Head only).

**Borrowed parts.** One script gives the body's structure. A part it does not have comes from one named block
of another of your scripts, read by line range (find it with a search for the heading, do not read the file):
a skull with ears and jaw, a held blade or shield (`arm()` and the item in `ExampleBiped.py`), a ring collar,
bandage turns (`wrap()` in `plates.py`). At most two borrowed blocks. Do not write from scratch a part that one of
your blocks already builds: a skull written new came out too small.

**Flat things made with `stick` (blades, ears, fins, feathers).** `stick(p0, p1, w, d)` runs its length from p0
to p1; of the cross-section, `d` lies in the vertical plane through the two points and **`w` lies across that
plane**. So a blade whose outline is drawn as points in one plane (a crescent, a leaf shape) comes out
**edge-on** to that plane with the default roll: pass `roll=90` on every stick of it, so `w` (the blade's
breadth) lies in the drawing plane and `d` is its thickness. Check in the first render that the view square to
the drawing plane shows the full outline and the view along it shows a thin line, not the other way round.

**Glow**: stepped dark -> light -> near-white (`GL0`, `GL1`, `GL2`), each step smaller and 0.05 proud of the
last, inside a built structure (a socket, a setting with a rim, bars, a cage). **A glow must show in the small
3/4 front view.** Behind bars it shows only when the gaps between the bars are 0.35 studs or more and the glow
fills the space behind them (a lantern in a quadruped's rib cage, seen from the side). A biped's rib gaps are
about 0.15: there a chest glow goes **on the front surface** (on the breastbone, in a setting with a rim 1.3 x
the glow's width), not inside the cage. Eyes: about 30 % of the skull's width each, inside a darker socket, on the
skull's front corner so they show from front and side.

**Outline**: the black outline is a `Highlight` named `Outline` (fill transparent, outline black) that
`assemble.luau` adds; nothing to model. It thickens thin parts a little on screen and does not rescue a part
that is too thin.

**Joints per body type** (all need a knob at each joint, feet with toes / hooves / claws):
- Quadruped: `LegXX` at the shoulder / hip, `ShinXX` at the elbow / knee; the long foot bone of a hind leg
  (`Meta`) is a piece on the shin. Walk swings the hips 28 degrees each way. Front legs hang from a shoulder
  with a stepped blade outside the front ribs; hind legs from a hip block beside the pelvis. Hind feet on a
  wider track than front feet (example: 1.9 against 1.35) so they pass in the walk.
- Biped: `LegR/L` + `ShinR/L`; `ArmR/L` is **one** bone holding upper arm, forearm, hand and anything held. Walk:
  legs 30 each way (`ground_check` with `(-30, 30)`), arms 22 each way.
- Hopper: sitting pose; `LegB` -> `ShinB` -> `FootB`.
- Flyer: `WingR/L` (+ `WingTipR/L`); no ground checks.
- Insect: one rigid bone per leg, its segments are pieces; six or eight legs.
- Serpent: `references/archetypes.md`, Serpent section.

**Held weapons** (rule added 2026-12-06 after the owner looked at a biped with a curved blade: "the sharp side
does not look like it swings at the enemy")
- The weapon is on `ArmR`. An overhead swing attack raises that arm (150 degrees about the sideways axis) and
  chops it down to -10 at the hit: the hand moves in the **forward-up plane** (f-z). So:
  1. **The blade's flat lies in the f-z plane**: its thickness is sideways (x). A blade whose flat faces
     forward hits with its flat.
  2. **The cutting edge is the side toward +f (forward) in the rest pose** when the blade points up; the back
     of the blade, a hook's inner side or a sickle's spine is toward -f. On a curved blade the convex cutting
     edge bulges forward.
  3. Because of 1, the weapon is thin from straight in front. Let the front view have it anyway: thickness 0.26
     or more, a guard 0.75 wide, and a yaw of at most 25 degrees toward the outside (at 25 degrees the front
     view shows 42 % of the breadth); the side and 3/4 views carry the weapon's read.
- **Grip in the fist**: the grip passes through the middle of the hand's block, 0.24 thick in a fist 0.6 or
  wider, with the pommel 0.3 below the fist and the guard directly above it. A grip that starts on top of the
  hand, or beside it, reads as glued on.
- **Rest pose reads ready**: forearm forward and up, blade upright or leaning up to 30 degrees forward, the tip
  above the head, the whole blade outside the shoulder line and clear of the ears / horns by 0.3. Not hanging
  down, not resting on the ground, not crossing the face.
- **Check it in the swing, not only at rest**: `arm_swing(objs, "R", 150)` and `arm_swing(objs, "R", 50)` (in
  `plates.py`) and look from the side once: the edge leads, the blade passes the head and the opposite arm
  without touching. Then `arm_swing(objs, side)` at -22 / +22 for the walk.
- A shield or an off-hand item is on `ArmL`; the two arms are separate functions, not mirrors
  (`examples/ExampleBiped.py`).

**Sizes of small things that passed** (at 11 to 17 studs): teeth 0.14-0.26 wide; claws 0.18-0.2 wide, 0.4
long; toes 0.26 x 0.26, 0.75 long; rib bars 0.34-0.36; spine plates 0.7 x 0.44 x 0.34; eye 0.5-0.6 wide; overlap
between neighbours in a chain at least 0.05, vertebra steps 0.1.

---

## 5. Blender: one file, then the build loop

**One file (owner rule, 2026-12-06).** Every creature of a game lives in its `<creature .blend>`. Never start a
new .blend for a batch (one batch was built in a separate file; it had to be merged back).

**When the GUI Blender holds another project's file** (it may be shared with other sessions), or for a batch of
builders: build headless, one process per build, no MCP. `scripts/headless.py` opens nothing itself and, with
`PLATE_CREATURES_BLEND` set to your `<creature .blend>`, refuses any other file:
```
"<blender.exe>" --background "<creature .blend>" --python "<skill>/scripts/headless.py" -- <creature script> <sheet png or -> <fbx or -> <save 0/1> [tile size] ["az,el;az,el" views]
```
Builders always pass save 0 and fbx `-` (nothing is written but the PNG, so any number can run at once); the
director alone runs save 1 with the FBX path, one creature at a time, after the review. Use tile 512 (384 hid
faults); pass explicit views for a close-up, the default sheet frames the creature small. A start-up line
"Port ... in use" from the MCP add-on is noise. A whole row of four was built this way.

Before building, in one Blender call (the MCP route):
```python
import bpy
print(bpy.data.filepath, bpy.data.is_dirty, [c.name for c in bpy.context.scene.collection.children][-5:])
```
- It prints your `<creature .blend>`: go on.
- Another file, not dirty: `bpy.ops.wm.open_mainfile(filepath=r"<creature .blend>")`.
- Another file or the creature .blend itself, **dirty**: another session may be building. Do not open, save or
  build; ask the session that started you (one line) and wait.

**When the shared Blender is on someone else's file** (it happened twice in one batch: a session of another
project switched the GUI Blender to its own .blend while a builder was working, and one build landed in the
wrong file): do not switch it back and forth. Build headless instead, in a second process that never touches
the GUI (above). `render_sheet` (Workbench) and `export_fbx` both work without a window; the script's printed
checks come back on stdout. Only `look` needs the GUI: use the render sheet. Every MCP call a builder makes
starts with an assert that `bpy.data.filepath` is the creature .blend, so a switched file stops the build instead
of receiving it.

Layout of the file (keep it):
- One collection per creature, named `<Name>_Parts`, **directly under the Scene Collection**, in the order they
  were built. No batch collections, no nesting.
- Every creature is built **at the origin**; they overlap in space and are told apart by visibility:
  `show_only("<Name>_Parts")` hides the others with the eye icon. Never move a creature to make a line-up
  permanent and never delete or rebuild another creature's collection.
- The three preview materials `Plate_studs`, `Plate_smooth`, `Plate_neon` are shared.
- Leave non-creature collections someone else put in the file alone.
- Running a creature's script rebuilds only its own collection (it creates the collection on the first run).
  Every script should rebuild its creature in this file; that is the test that a script is still good.
- Save with `bpy.ops.wm.save_mainfile()` when you export (section 7), not after every build. Never "Save As".
  The `.blend1` beside it is Blender's own backup of the save before.
- When you finish: `show_only("<Name>_Parts")` may stay on your creature; remove any temporary object you added.

**Build loop.** Blender MCP calls do not share Python state, so every call is
`exec(open(r"<script>").read())` followed in the same call by what needs the result.
1. Build the body's masses first (no detail) **with the head and the signature / held part as plain blocks at
   their final size**, run, and read one `render_sheet` at `size=384`. Compare the outline with the sheet's
   section 1 and the head with section 2.3 point 5. Fix proportions now; they are cheap now and expensive later
   (the first solo build's head, limbs and blade breadth were all found after the detail was on: three of its
   seven builds).
2. Write **all** remaining bones before the next run. Run once; fix script errors without looking at images.
3. When everything is in: one `render_sheet` (it holds 3/4 front, front, 3/4 back and side), then single `look`
   calls only for what it cannot show: from below, the face, one limb, each join the sheet names, at `max_size`
   384. The "small 3/4 front" check is the sheet's first tile judged at that size: no extra image.
4. Run **all** of section 6 on those views and write every fail down as a numbered fix with numbers. Make all
   the fixes in one edit, rebuild once, and look again only at the views that failed.
5. `report(objs)`, `walk_clearance` on both sides and `ground_check` with the body type's angles (SKILL.md
   section 4). A held item: check it against the body and the opposite leg at both ends of the 22-degree arm
   swing with `arm_swing(objs, side)` (in `plates.py`: it prints overlapping triangles and the smallest gap at
   -22 and +22 degrees).
6. Aim for 3 or 4 full builds (masses, everything, fixes, last check); 5 or 6 happens. If the eighth build still
   fails the same check, stop (section 9).

---

## 6. Reviewing your own result: the checklist, the usual faults, the fixes

Run `references/review-checklist.md` (15 pass / fail checks) on views you take yourself. Then go through this
list. These are the faults that were actually found on first results, most frequent first, each with the fix
that passed. A fix is always a number; "more detail" is not a fix. (Hex values are examples from the original
palettes: keep the step, use your own colours.)

| # | Fault, as it looks in the render | Fix that passed |
|---|---|---|
| 1 | **The signature feature does not own the outline**: in the 160-pixel 3/4 view you would not name it first | x 1.3 to 1.5 in its visible dimensions; start it lower / further out so more of it clears the body (a serpent's hood 7 -> 10 wide and starting lower; a beetle's horn thicker, longer root, more sweep; antlers x 1.4) |
| 2 | **A plain face**: any face of the body bigger than about a quarter of the body with nothing on it. It hides where a beauty shot does not look: the chest under a collar, the rear end, the back of a skull, the belly | cover it with that surface's own parts at the same plate size as the rest: a quadruped's chest: a ladder of breastbone plates; a beetle's rear: three bone bars wrapped round it; an antlered quadruped: ribs over the lumbar gap |
| 3 | **Eyes read as glasses or goggles**: two glowing squares side by side, joined by a dark band, a slit or a bar | smaller stepped glow (GL0 0.6 wide, GL1 0.42, GL2 0.2) inside a dark socket ring; a bridge of the skull's own material between the sockets, 0.9 wide; never a dark or metal bar between them; break the symmetry a little (one eye half under a slipped band) |
| 4 | **The set is missing**: no marker material, or a glow hue of its own | add a small built piece of the marker material where the neck or a limb gives a ring (a stepped collar with an inlay stone) |
| 5 | **A colour reads clean, pastel or pink** | take the ramp's light end down and greyer by one step (a snout `8A6668` -> `6E5456`); big flat faces get the ramp's middle |
| 6 | **A dark material reads as one black shape** | lift the whole ramp one step so its lightest step is a mid value (dark feathers to `2A2420 .. 887A66`) |
| 7 | **Two materials read as one** | move one of them to another hue or value band (rust: brown only in the two dark steps, grey above) |
| 8 | **Limbs, a blade or a horn read as wires or lines** | x 1.3 in thickness; a flat item gets no roll about its own axis so a flat face is toward the front |
| 9 | **A part hides the part behind it** from the front (a ruff over the body, a growth against the head) | shrink or thin it (a ruff: in front of f 2.0 only 15 % of its cells kept) or move it out to the outline (the growth forward and outward of the head) |
| 10 | **A wide part is a line from the front** (a level wing) | tilt it so it has a face toward the front (flight feathers sloping 0.9 down to their tips) |
| 11 | **Something small on top is lost** (a gem on a back, seen from above) | x 1.35 |
| 12 | **Mouth closed where the animal should threaten** | open the jaw in the numbers (0.5 at the tip on a 17-stud quadruped; a crocodile wider than first written); no tooth through the opposite jaw (stop 0.05 short) |
| 13 | **Parts float or are buried**: seen from below and in join close-ups | place from the built faces / cells, overlap 0.05 or more; the lowest row of a shoulder blade touches the joint ball; a collar rests on the withers |
| 14 | **A chain has gaps**: ribs, vertebrae, tail steps not touching (from below) | each step overlaps the next by 0.1; a rib is one arc of five overlapping boxes from the spine to the sternum |
| 15 | **A big plain box beside a finely built part** (a head of three boxes on a voxel body) | build it as a shell on the same grid, or cover it with plates of the cell's size |
| 16 | **The body is a box from the side** | back line and belly line both step or curve; tuck the waist; deepen the chest |
| 17 | **The back or the underside is empty** | the back view carries as many parts per area as the front; underside: sternum, belly plates, pelvis |
| 18 | **It reads as a different animal** (a jackal as a wolf) | go back to the "must not happen" list; it is always proportion: ear height, neck angle, head carriage, leg length |
| 19 | **A flat blade, ear or fin shows edge-on** where its outline should show | `roll=90` on its sticks (section 4, "Flat things made with `stick`") |
| 20 | **A weapon is held flat-face to the swing, or sits on the hand instead of in it** | section 4, "Held weapons": flat in the forward-up plane, cutting edge forward, grip through the fist; look at the 150 and 50 degree swing poses from the side |
| 21 | **A glow cannot be seen in the small 3/4 view** (it is behind bars with gaps under 0.35) | move it onto the front surface in a setting with a rim (a chest stone from behind the ribs to the breastbone, rim 1.3 x) |
| 22 | **An animal head on an upright body reads small** | section 2.3 point 5's floors; enlarge head, jaw and ears together about the Head pivot with `SC` (x 1.15 was needed) |
| 23 | **Limbs read spindly under armour or a collar** | x 1.2 on the bare limb sections (at 18 tall: femur 0.85 x 0.9, tibia 0.55 x 0.6, humerus 0.75 x 0.8) |
| 24 | **Small plates in a row read as ladder rungs** (inner ear plates 0.48 high with gaps between) | make each the full step height so they join into one strip |
| 25 | **A skull face reads as a robot or a mask**: two square sockets with a square light in the middle of each, on a flat box | a brow wedge over each socket whose inner end is 0.45 lower than its outer end (2.4 wide, 0.6 high, 0.45 proud on a 6.6-wide skull); a cheekbone block cutting off each socket's lower outer corner; the light 60 % of the socket's width and in its lower inner quarter, not its middle; cheek hollows and temple recesses one ramp step darker |
| 26 | **A boss reads as a lean animal under a big head** | limbs x 1.25 (upper leg 2.3 to 2.7 thick at 37 long, paired lower bones 1.0 each, paws 4.0 wide), rib bars 0.95 x 0.8 with 0.5 gaps, shoulder blades and hip plates x 1.3, a row of dorsal blades 2.0 to 1.0 tall raising the back line |
| 27 | **Pincers, hands or a head read as boxes at body height** (a scorpion's hand 5.1 long of a 22 body, level with the back) | the part that threatens is raised above the body's top and lengthened: hand + fingers 6.2 = 25 % of the length, tips at 1.5 x the body's height, fingers in the ramp's lightest step with no jitter against a hand at t 0.45 |
| 28 | **The inside of a raised tail or neck shows as a black striped column from the front** | the inner face gets the outer material two steps darker (t 0.3) with only a 0.6 groove of the dark material |
| 29 | **A glow slice between two segments is buried** | the segments stop 0.15 short of the joint; the joint cube carries the overlap (0.65) and the slice is wider than the segments by 0.1 each side |
| 30 | **A face inside a headdress of the same material merges** | face at t 0.92 with no jitter, the headdress at t 0.5, a dark outline strip 0.14 wide between them |
| 31 | **An emblem in the marker material lies on a glow of a near hue** | emblem body in the dark inlay with a 0.15 rim of the marker material |
| 32 | **A crab reads as a spider** (shell 8.6 wide of 16, thin long legs) | the shell is at least 65 % of the total width (10.4 of 16) and wider than long; legs 1.4 x thicker and shorter so they end inside 1.25 x the shell's width; one claw is 1.5 to 2 x the other |
| 33 | **A big claw, shield or blade shows only its edge from the front** | its flat face is turned to the viewer: the claw's long axis nearly upright (direction about (0.12, 0.30, 0.95)), and moved outward until it hides neither eye |
| 34 | **A shark or fish head reads as a square helmet** | the snout is a wedge of four steps, each shorter in height from both sides (tops fall, undersides rise) and narrower; the eye is 12 % of the head's length, in a dark socket; no lower teeth that cross the upper row |
| 35 | **Fins or tail lobes read as spikes or sticks** | a fin is a plate with chord: a tail lobe's chord is 1.7 on a 23-long body, a side fin 2.0 at the root; a stick under 0.6 wide is never a fin |
| 36 | **A whole creature is one value** (bone body on a bone-coloured hide) | the two materials get different value bands: bone at t 0.6 and up, the hide a dark blue-grey ramp `12161E 1E2630 2C3644 3E4A5A` |
| 37 | **A dark hat or hood loses its shape in a dark mass** (tricorn) | a pale trim (`6E6858 8E8872`, 0.25 wide) along the top of every brim wall; the crown 1.5 x taller than looks right; leather lifted to a mid ramp (`241E26 3C343E 584E5A 786C78`) |
| 38 | **Something on the back reads as a backpack** (a collar flap, a cloth square) | remove it or make it thinner than 0.3 and no wider than the neck; a back gets blades, ribs or growths, never one flat panel |
| 39 | **Hanging parts sit in the path of a swinging arm** | nothing hangs within the arm's swing wedge (17 degrees each way at the shoulder, the arm's full length): shorten or move those blades; check with `arm_swing()` |
| 40 | **Stripes do not read** (striped shirt on grey flesh) | the two stripe ramps are three values apart and neither sits in the flesh's band: white `7A766A 9A9684 B4AE9A C8C2AE`, navy `10131A 1A1E2A 262C3C 343C50`; each stripe at least 0.5 high |
| 41 | **A chain of vertebrae reads as rubble or as a square girder** (tentacles: "one vertebra every 0.78 s" gave 2 or 3 per bone) | block s wide x 0.42 s long x 0.85 s tall, one every 0.36 s along the path; a chain lying on the ground also needs height: humps 0.6 to 0.9 s high where it lifts off the ground and a tip that curls up about 1 s; a raised chain gets a bow of 1.4 to 1.6 studs per 10-stud bone, never a straight line between joints |
| 42 | **A raised limb crosses the face** (its root in front of the cheeks) | root beside or behind the cheeks, first segment going outward, checked from straight in front: nothing between the camera and either eye |
| 43 | **A held iron tool reads as a thin brown stick** (rust tones, 0.85 thick, edge-on from the front) | steel tones t 0.6 to 0.9 with rust on one box in five; thickness x 1.5 (shank 1.3 at 20 tall, flukes 2.6 wide); the fist far enough forward that the whole tool is in front of the chest; the tool (not the fist) turned 20 degrees about its own upright axis so its flat shows a third of itself from the front |
| 44 | **Limbs of stacked box rings beside a voxel-shell torso read as a robot** | limbs are shells on the torso's grid (elliptical sections along the bone line, forearm and calf 12 % fuller at the middle); no bone plates on knees |
| 45 | **A round bone head reads as a dark visor** (plate seams + socket rims join into one band across the face) | no seam and no dark cell between the two sockets for 40 % of the head's width; socket rim t 0.45; eye light x 1.5 and on the socket's front edge so both show from straight ahead |
| 46 | **Dark skin between fin rays vanishes: fins read as bare sticks** | lift the hide ramp one step (`1E2630 2C3644 3E4A5A 56647A`), cells 0.4 thick |
| 47 | **Flippers and flukes read as sticks** (chord 2.6 on a 30-long body) | flipper chord 4.4 at the root falling to 2.2; fluke chord 3.6 at the middle of each lobe on a 13-wide span |
| 48 | **An open mouth is one dark hole from the front** | light it: a stepped glow on the palate as wide as 70 % of the mouth, floor ridges at t 0.5 to 0.75, and whatever hangs in the mouth (baleen, teeth) hanging below the upper jaw's edge so it shows from the front |
| 49 | **Something hanging in a mouth passes through the jaw when the bite shuts it** (the jaw is built open; the attack turns it shut) | run the closed-jaw check on every part of the head, not only the teeth; shorten what overlaps until it clears by 0.1 |
| 50 | **Sails or cloth in the wood's value merge with the masts** | sail ramp `5A5446 7C7462 9C947E B4AC94 C8C2AE`, rows t 0.8 falling to 0.5; one tone per row |

Judgements this playbook cannot turn into a rule: put your render beside an approved image of the same body type
and match what you see. Keep your own table of approved renders per body type (plate density of a bone
quadruped, a flesh body, a weapon-holding biped, a flyer, an insect, a serpent; a set's line-up; a "rarer" row
against its common row). Included: `references/img/example-quadruped-v2-vs-current.jpg` (bone quadruped),
`references/img/example-insect-v1-vs-current.jpg` (insect); the weapon-holding biped's numbers are in its sheet.

Read at most three such images, the ones for your creature. If after two looks you see that yours is worse
and cannot say where in numbers, that is the stop in section 9, not a reason to keep changing things.

---

## 6b. Liveliness: what a session building alone gets wrong, and the rule for each (2026-12-11)

26 creatures were built from this playbook by sessions working alone. Every one passed sections 2 to 6 and the
owner still said: usable, but most lack the liveliness and detail a late part of the game needs. A second pass
found the same eight faults on nearly every creature. None is in the fault table above because each creature,
taken alone, "passes"; they show when the creature stands beside the best of an earlier set. Check these eight
**before the first upload**, in the 3/4 tile and beside one finished creature of the set before.

| # | What the alone-built creature looks like | Rule |
|---|---|---|
| L1 | **One value.** Bone, hide and armour all sit in the top third of their ramps: the creature is one pale (or one dark) mass with small accents. The palette rule "big faces get the middle of a ramp" was read as "t 0.6 to 0.95" | Three masses you can name: a dark one (hide, fur, shadowed core, old ice: at least 30 % of the 3/4 view), a mid one (big bone / armour faces at t 0.30 to 0.55) and a light or glowing focus. The ramp's top step (t >= 0.8) only on top-facing edges and small raised parts, at most about 15 % of that material. Squint at the 3/4 tile in greyscale: if you cannot point at three areas, it fails |
| L2 | **Stands like a table.** Level spine, level head, shut jaw, hanging tail, arms at the sides, weapon held like a walking stick. The sheet said "proud" or "prowling" and no number changed | The stance is written as at least four numbers before the build: head pitch (deg), jaw gape (studs at the tip), the spine's high point and low point, tail angle; for bipeds also torso lean, foot spacing and each arm's two angles. Feet stay flat and in their tracks (the shared animations add to the rest pose); everything above the feet is posed. Poses that passed: a wolf's head -14 deg, 0.9 lower, jaw 1.1, shoulders +0.5, tail +35; a walrus's chest +1.6, head +18, jaw 1.2; an armoured biped's lean 8, feet x 1.5 apart, shield forward, axe top 1.5 above the helm |
| L3 | **Mirror-perfect.** Left = right everywhere | One named left / right difference per creature, written in the sheet: a snapped horn or tusk (flat or jagged break at 50-60 %), a chipped fang, a torn ear, a window in one flank and none in the other, more ice on one hip, one foot 0.8 ahead on a flyer. Cheap, and it is what makes a model read as an individual |
| L4 | **Nothing happened to it.** Clean anatomy plus the set's marker | One story detail made of built parts: broken spears / harpoons stuck in (shafts 0.4-0.55 thick at 15-25 studs; thinner reads as a twig), frayed rope, a trophy on a belt, a hacked notch in a shield rim, a body half grown over with ice. It goes on the back or flank, where a player whose creature follows them looks |
| L5 | **Glow = two eyes.** Or a glow on one flank that the standard 3/4 view never shows | Beyond the eyes, one built glow that shows in the small 3/4 view **from both sides** (a core behind ribs on each flank, the bigger one on one side; a rune ring on a shield face; seams between crystals; a slit in a fang's collar). Behind bars only with gaps >= 0.4 and a dark core behind the glow. Studio's Neon brightens one step: no near-white step, and a neon area's lightest step is at most 30 % of it |
| L6 | **A coloured feature built in neon only** (glowing antlers, glowing tail ribbons) blows out to white-blue lines in Studio; the hues written in the sheet are not seen | Colour is carried by solid (smooth / studs) plates in the saturated hue; neon is the core, an inset strip 0.25 wide and the tips: at most 25 % of the part's area. One hue per ribbon / blade reads better than a gradient along it |
| L7 | **The marker is a comb.** Icicles (or drops, tassels, teeth) as a row of equal spikes at equal spacing; crystals as three separate spikes with no base | Clusters of 3-5 with mixed lengths (longest 10-12 % of the creature's height, 0.35-0.5 thick at the root), at a few named places, different left and right. Crystals grow as one cluster out of a base (a cracked slab, a collar), dark root to light tip, in two staggered rows when they form a ridge, so the ridge has width from the front |
| L8 | **A covering reads as a blanket or a curtain**: a fur mantle or coat with a straight hem hiding the body's shape, one tone, one tier | Coverings are tiers (each 0.25-0.3 proud of the next, tops two ramp steps lighter than the strip under the hem above), with a ragged hem that follows the body (long over the shoulder, rising behind it), and they are **torn open** where the structure under them is worth seeing (ribs over a dark core). A covering never hides more than half of the rib cage on both sides |

Further rules from the same pass:
- **Later sets are darker and more saturated than they look right in Blender's flat render, not paler.** A first
  frost-bone ramp (lightest `A2ACB2`) read lilac-white under the edit sky; the pass moved it to
  `14181F 283340 43525F 62727E 8A98A2` and the ice to a saturated `0E2A4A 1A4A7A 2E74B0 62A8DC B8E0F4`, and put the
  light steps on snow piles (`7E8C9A 9AA8B4 B8C4CC`, top faces only, 10-20 % of the top view) instead of on the bone.
- **The standard 3/4 view shows the creature's RIGHT side.** A one-sided feature (a wound, a window, a weapon) is
  either on both sides in different sizes or its view is named in the sheet and rendered.
- **"More detail" is layering and secondary shapes, not more of the same plates**: knobs at joints, tufts behind
  elbows and hocks, collars at the roots of horns / fangs / tusks, growth rings on tusks, rivets on bands, brow
  wedges and cheekbones on skulls. Ask of each big part: what sits on it, what hangs from it, what is it broken by.
- **A fist or a hand is never a cube.** Fingers as separate blocks with knuckle knobs and dark gaps, the row curved.
- **Held things are held ready and big**: weapon x 1.4 of the first guess, top above the head, shield face toward
  the viewer with its own glow or emblem; nothing held hides the head in the 3/4 view.
- **A wide flat part that faces up or down is a plank from the front** (a flyer's wing built as a level plane): tilt
  the feather rows so a face is toward the front, and build that face as tiers of separate feathers, never a slab.
- **A darker ramp can go black**: after darkening for L1, check the hide in the first render; a dark mass still
  needs its own three steps (a walrus hide went from `16161A..716C72` back up to `24242A..8A848A`).
- **A fix list from a reviewing session works when every item is a number or a named part** ("tusks x 1.7, root at
  least 1.5 x 1.5, left one broken at 55 %"): eight builders made such lists in 3 to 5 builds each, and the second
  round was again the list's own faults (a ramp too dark, a hem not specified), not the builders'.
- **A generated reference picture** (one image-model call with two Studio captures of the game's look attached)
  was tried once, on the weakest creature (a flyer). It helped where words are weak: the overall gesture, the
  colour distribution (which parts are dark, which carry the hue), layering of feather rows. It misled on
  everything 3D: parts drawn facing the camera are edge-on in other views, soft gradients cannot be built, and
  hanging parts ignore the floor. Use it for the rarer rows, as direction beside a numbered list, never as the list.

---

## 7. After Blender: export, upload, assemble, register

Do these in order. Each step names the existing script or snippet; do not write new tooling.

1. **Render sheet for the record and for the owner** (a file on disk; `look` images are not files). One Blender call:
   `exec(open(r"<script>").read()); render_sheet(objs, r"<project>\docs\<batch>\renders\<Name>.png")`
   (`scripts/plates.py`: 3/4 front, front, 3/4 back, side in one PNG; flat colours, no studs, no glow).
2. **Export**, one creature per call:
   `exec(open(r"<script>").read()); export_fbx(objs, r"<creature .blend folder>\<Name>_v1.fbx"); bpy.ops.wm.save_mainfile()`.
   Check that the FBX is over 50 KB (a 4 KB file has no mesh: the collection was hidden or two creatures were
   exported in one call) and that `<Name>_v1.json` is beside it.
3. **Upload** (publishes to Roblox, cannot be deleted, every upload is a new asset id): only when your brief
   says uploading this creature is authorised, and only after section 6 passes.
   `rat --json asset upload --path "<fbx>" --type Model --name "<Display Name> v1" --description "Plate creature, <game>" --creator group:<your group id>`
   (or another upload route, see SKILL.md Requirements). Keep the returned asset id. Never read, print or copy an
   upload tool's credentials. One upload is the norm; a second needs a reason in your report; a third is a stop.
4. **Serve the manifest**: `node ~/.claude/skills/roblox-plate-creatures/scripts/serve.mjs "<creature .blend folder>"` in the background (port 34912). Stop it when you finish.
5. **Assemble in Studio** (robloxstudio MCP `execute_luau`, edit mode; `get_connected_instances` first: if a
   playtest is running that you did not start, wait, do not stop it): the "Assemble an uploaded creature"
   snippet in `references/studio.md`, with
   `{ parent = <show folder>, name = "<Name>", archetype = "<Body type>" }`, where the show folder is one folder
   per batch in Workspace (create it if missing). **Where it stands:** a batch's show models stand on one line
   along X at one Z, in roster order with X growing; each next one stands at the previous one's X plus half of
   both creatures' widths plus 4 studs. A later row of the same set continues that line. A new set takes its own
   line at another Z. Before placing, check that the spot is empty (a part query on the box the creature will
   fill). It returns MeshPart count, triangles and warnings. A size warning means the import turned a mesh: stop
   and look. MeshPart count must equal `report()`'s `meshes`.
6. **Look at it in Studio** before registering: Roblox_Studio `screen_capture`, one call per message, 3/4 front
   and 3/4 back, with a neighbour from the same set in frame. A capture taken right after assembly can miss
   meshes that are still loading: wait a few seconds and take it again before deciding a part is missing.
   Studs, outline and real colours are judged here, not in Blender. If a colour reads clean or black here
   (section 6, faults 5 and 6), fix the ramp in the script; that costs a second upload, so decide whether it is
   bad enough.
7. **Template**: `model:Clone()` into the game's model folder, named `<Name>`. If a model of that name is already
   there (a stand-in), move the old one to a backup folder first, do not delete it. Templates stand at scale 1
   (only bosses are stored smaller, SKILL.md section 8). Leave the show copy in the show folder for the owner.
8. **Register** the creature in your game's config, in the places your project names (the brief lists them), and
   nowhere else: stats are **placeholders** that continue the pattern of the neighbouring rows, marked
   "placeholder" (balance belongs to another task); its attack animation from section 2.6, an existing attack
   effect and sound family copied from the most similar creature. Write with the Edit tool only when the place
   syncs from disk; check in Studio that the script shows your lines and wait a few seconds before a playtest (a
   playtest started at once ran the old code). Do not touch the set's areas, spawns, enemy stats or rewards: those
   are other tasks.
9. **Playtest check** (in the original project a repo script did this in about ten calls for a whole row; it is
   not included). What it checked, per creature, as PASS / WARN / FAIL / NOT CHECKED with numbers: the reveal
   (name, tier word, odds), the model (MeshParts, box, body type), idle (track, lowest mesh point against the
   floor), the name tag, the walk (track, deepest point and its part), the attack (track, hit time against the
   config's hit time, lowest point at the hit), downed (which parts lie how deep in the floor), as an enemy, and
   the log; filmed from a fixed camera with a caption naming the creature and the moment.
   - Before it: `get_connected_instances`; if a playtest someone else started is running, wait, never stop it.
   - **Ground rule (2026-12-07, after all 40 creatures of the first launch floated or sank): a new creature is
     not done until its ground offsets are measured, in a playtest, never guessed.** Pass at normal size:
     standing (idle and as an enemy) within +-0.15 of the floor (hover types at their hover, nothing below);
     the walk's deepest frame >= -0.45; at the attack's hit >= -0.5; the settled downed pose within +-0.25.
     The fix order: standing gap `g` -> foot offset `+= g` (this moves every pose by `-g`, so re-derive the
     downed lift); then downed lowest `d` -> downed lift `-= d`. A stand that floats while the walk dips (idle and
     walk legs disagree) or one limb through the floor is the animation's fault: split it at most within the
     tolerance and list the rest; never hide one limb through the floor with a lift. Read a downed pose after it
     settles (after 2 s for a long fall). Re-run the check on the changed creature; it must pass before the
     hand-over.
   - Then look once at the recording over the creature's span when a row needs eyes. A script cannot judge the
     looks (whether the reveal, the walk, the swing and the fallen pose read well): report them as seen or not.
   - Not covered: colours under the set's own sky (judge them under its daytime mood; if the place is under
     another sky, say so under not checked instead of changing ramps), phones, two players.
   - **A new animation set before publishing** is checked the same way: its KeyframeSequences previewed in Studio
     with empty ids, then the check on one creature of that body type; the rows say "Studio preview, not
     published".
   Stop the playtest you started.
10. **Clean up**: stop `serve.mjs`; `show_only` left on your creature; note the show folder in the hand-over
    ("remove before publishing").

**What is not committed or pushed**: nothing, unless the brief says the owner asked. Stage by file name only (the
script, the batch's docs, the config file, the hand-over file); other sessions may edit the same tree.

---

## 8. Showing the work, and the notes

**To the owner** (in the owner's language, a few lines, the next thing to look at first): the render sheet from
step 1 and the Studio capture from step 6 sent as files, the three numbers against the roster, the signature
feature in one clause, and what you did not check. No list of options, nothing for the owner to run.
A batch (a row of four) is shown as a line-up: all its creatures in the show folder in roster order, one capture
from 3/4 front, plus one video of them idle and walking.

**Report to the session that started you** (first 400 characters carry: what was built, the asset id, where it
is registered, what is not checked). Then: `report()` numbers; builds and uploads used; every place this
playbook made you guess or was wrong (quote the line): that list is how it gets better.

**Notes to update** (re-read the lines right before editing each):
- Roster note: the creature's row gets "**Built <date>** (L long, W wide, H tall)".
- The project's hand-over file: a new entry at the top: names, script paths, asset ids, what the config got, the
  show folder, checked / not checked.
- The project design doc: only the one item your brief names.
- This skill: a fault of yours that the next creature would repeat goes into section 6's table as a row with its
  fix in numbers; a new set palette into your palette table; the creature into your section 1 table. Do not add
  history.

---

## 8b. The boss and the two rarest rows (2026-12-06; directed, not built alone)

Section 9 still stops a solo session on these rows. This is what the directing sessions decided, so that the next
set starts from numbers instead of from taste. **Example values from two sets** of the original game (commons
14 to 23 studs, the "rarer" row 17 to 19 tall):

| | Boss | Very rare | Rarest |
|---|---|---|---|
| Size against the set's "rarer" creature | length 2.0 x, height 1.45 x; or 41 wide, 34 tall | 1.3 x in the main dimension, 1.7 x in width; or a body 3 x taller at the same length | height 1.2 x, the tallest non-boss; or 31 long, 26 tall: the biggest non-boss |
| Against the boss before it | longer and taller than the previous set's boss, and far heavier (more rib depth, about 1.3 x the boxes); narrower is fine | - | - |
| The one huge feature | the head: a headdress 1.45 x the rib cage's width with the palest material inside the darkest stripes; or a ship's bow worn as a hood 1.25 x the skull's width | a raised tail whose top is 3.2 x the body's height; or an underbite as wide as the head + a caged light on a long stalk | a light 2.4 x the head's width behind the head; or a ship through the back, masts 2 x the body's height |
| Second cue | a second material mass (collar + pectoral in the marker material), small wings for the side view; or a ring of eight tentacles | a body plan nobody else in the set has, and **no bone at all**: the marker material over the whole body; or a row of lights down each flank | it floats; two added parts; a second glow hue on one part |
| Glow | eyes, fire filling the rib cage behind 0.5 gaps, one stone on the chest | three body parts: a caged bulb + stepped neon spike, a seam of light at each tail joint, teeth | the added part, both faces, stepped dark-to-white in the second hue; or lanterns and windows in a second hue over a rib cage full of the set's hue |
| Meshes / boxes | 37-39 / 1,180-1,400 | 13-45 / 666-1,306 | 14-16 / 723-1,771 |

Rules that came out of it:
- **The marker material as the whole body is the very-rare cue of a set whose common row only wears a little of
  it.** It needs its own contrast or it is a yellow blob: a dark under-material in every gap, the big faces at
  t 0.45 to 0.55, inlay stones, and the lightest step kept for the one part that should be looked at.
- **A boss's presence is mass before span.** A boss 9 studs narrower than the previous boss read bigger because
  of leg thickness, rib depth and a head that is one block of contrast. Write boss limbs 1.25 x thicker than the
  same animal at 17 studs scaled up would give.
- **A thing that floats behind or above a creature is its own leaf bone**, 1.2 studs clear of the head (0.4 let
  the head turn only 10 degrees), and its **back face is a hero detail**: a player whose creature follows them sees
  it from behind.
- **A second glow hue only on the rarest row, and only on one part.** Everything else stays in the set's hue.
- **Checks for a pose are run in the pose the animation really makes.** A scorpion's first leg failed a static
  check against the pincer arm that the attack animation also moves; test with every bone the key moves, or leave
  the verdict to the Studio capture.
- **A limb that leaves the body near another limb's hip leaves forward, not sideways across it** (pincer
  shoulders on the head shield's front corners, 2 studs ahead of the first leg's hip).
- A new body type costs one keys file and five uploads (Idle, Walk, one attack, Summoned, Downed); decide it when
  the nearest set would move a part wrongly in the **walk** (a floating figure whose arms pump), not for the attack
  alone. Give it the nearest set's bone names so that set still plays as a fallback.
- **A new many-limbed body takes the nearest set's bone names for the first bone of each limb** (`LegAL`, `ClawL`,
  `Head`, `Abdomen`: the Insect's) and numbers the rest (`LegAL2`, `LegAL3`): it stands, walks and attacks with
  the old set the hour it is assembled, before its own set exists.
- **Tentacle bones carry studs only.** Every extra kind on a chain of 24 bones is 24 more MeshParts; hooks and
  glow go on the two club bones and on the body.
- **Build a leaning mass in one frame on its own bone** (a hull hood: a frame leaning 27 degrees, everything
  inside it upright `lbox`es): square studs, and the sheet is written in the mass's own axes. But **give every
  direction that leaves the frame in world axes** ("back and up, (0, -0.8, 0.6)"): "along -v" pointed a mast at
  the ground.
- **A ship's planking is one tone per strake over its whole length**, slabs overlapping along the strake, the
  stem and frames two steps darker, breaks where the thing underneath should show. Sails are the fin-skin recipe
  in cloth: cells on a grid under the yard, one tone per row, a per-column length table for the tears, a dark
  half-width stub at each cut. Square sails are turned 30 to 35 degrees so the side view sees them; one
  fore-and-aft sail lies in the side view's plane.
- **A lantern is a built thing**: cap, four posts, base, stepped light, 1.9 wide on a 30-long body; ten of them
  read as "many lights" from the game camera where ten bare neon cubes would read as dots.
- **A sheet may not ask for an overlap and for a clearance at the same joint** (head against the first rib): a
  joint that turns is written as an overlap, and the check is "no gap opens", not "no overlap".
- **State a held tool's size in section 2 with the tool's real boxes added up**: arm boxes written by centre
  reached 0.5 past the stated span, and the fix round's bigger tool put width and length 10 and 25 % over.
- **Things that hang below a hovering body** (beards of weed) go under the hover height: say in the sheet that
  `ground` is read without them and give their lowest allowed z.
- `frame_of(p0, p1)`: local **z** runs along the segment (the sheets said y).
- Builders (Opus subagents) took 4 to 5 builds per creature and one fix round each; every fault in the fix rounds
  was the sheet's or a design change, as before. The directing session never opened Blender's viewport: one render
  sheet per round was enough.

---

## 9. When to stop and hand over

Stop **before building** and send one line to the session that started you when the creature needs any of:
- a body type with no row in `references/archetypes.md` (floating bodies, tentacles, mounted, more than eight
  legs, wings on a walker), or extra bone chains with an overlay animation (several heads, extra arms);
- an animation your game does not have for its body type (section 2.6);
- a surface with no approved recipe (cloth that is not a bandage wrap, capes, sails, rope, flame, tentacle skin);
- the boss row or the two rarest rows;
- a change to any game file other than the config places your brief names.

Stop **during the work** when:
- the same checklist item still fails on the eighth build, or after two fixes of the same fault;
- your render looks worse than its comparison image and after two looks you cannot say where in numbers;
- the Studio capture shows a fault that needs a third upload;
- Blender holds unsaved work that is not yours, or Studio is in a playtest you did not start and it does not end;
- assembly reports a size warning or a MeshPart count that differs from `report()`.

How to hand over: leave the script and the sheet saved, the file showing only your creature, one render sheet
on disk (step 1 of section 7) beside the comparison image's path, and say in three lines what fails, what you
tried in numbers, and what you would try next. Do not upload a creature you are handing over.

What stays with the careful model or the owner, always: whether a look is approved; a new set palette's final
word; new body types and their animations; bosses and the two rarest rows; any soft surface's first test pieces;
publishing anything other than the one model upload the brief authorises.
