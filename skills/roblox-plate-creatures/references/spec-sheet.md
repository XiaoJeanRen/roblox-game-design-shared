# Spec sheet: one creature, written by the director, built by another session

Use this when one session designs a creature and another builds it (SKILL.md section 10). The sheet is the
whole hand-over: the builder gets the sheet and this skill, nothing else. A sheet is good when the builder has
**no taste decision left**: every size, position, colour and count is a number, every surface names its recipe.
Where the sheet is silent the builder will pick the simplest thing, and the simplest thing is what the owner
rejects.

Rules for the writer:
- Every number is a real stud at final size, in creature coordinates `(x sideways, f forward, z up)`, ground at
  z = 0, creature's left = +x. Boxes are `centre (x, f, z)` and `size (w, l, h)`: the argument order of `box()`.
- Design in numbers first: write the side outline (the height of the back, belly, head, feet at 5-8 forward
  positions) and check that parts touch **in the numbers** (a leg's top is inside the body, a neck step overlaps
  the next one by at least 0.1). The builder cannot fix a gap it was told to build.
- A surface placed on a round body is given as a formula of that body (`top_z(x, f)`, "on the shell surface at
  angle a"), never as loose coordinates.
- Repeated things are given as a rule with a count ("6 spikes, f from 1.35 back in steps of 0.62, height
  0.7 + 1.15 sin(...)"), not as "some spikes".
- Name the closest example and the functions to copy from it (`leg()` of `ExampleQuadruped`, `grid_shell` in
  `plates.py`). Say what differs from the example in numbers.
- Decide the rarity row first (`references/rarity.md`): it sets size, silhouette parts, glow area and merge mode.
- Write the "must not happen" list from this creature's likely failures (section 2 of SKILL.md, the failures in
  `references/surfaces.md`) and from what the last builder got wrong.
- If you cannot fill a field without seeing a render, build that part yourself first; do not pass the guess on.

## Template

```markdown
# Spec: <Name> v1
| Field | Value |
|---|---|
| Game slot | set, slot, tier, row (common / rarer / very rare / rarest / boss) |
| Archetype | Quadruped / Biped / Hopper / Flyer / Insect; extra bones |
| Build mode | `start("<Name>", final_scale=1.0, seed=<n>, merge=<True / "keep_smooth" / False>)` |
| Closest example | `examples/<X>.py`: copy its structure; functions to reuse: ... |
| Script path | `<project>/tools/plate-creatures/<Name>.py` |

## 1. Silhouette
One sentence a child could draw from. Then:
- Side outline: back line, belly line, head, at which f.
- Front outline: widest point and where.
- Signature feature: what, its size against the body (for example "antlers 1.4 x the body's width"), from
  which views it must read.
- Stance / attitude (head low, hunched, rearing).

## 2. Size (report() must print these, +-5 %)
| | studs | Compared with |
|---|---|---|
| Length | | the player is 5 tall; the nearest approved creature is ... |
| Height | | |
| Width | | |
Box count: expected range. Meshes: expected count.

## 3. Palette (no colour outside this table)
| Name | Hex, dark -> light | Used on | t rule |
|---|---|---|---|
| BONE | `241A14 45352A 6B573D 97815A C9B88E` | ... | light on top faces (t 0.8), dark under (t 0.3) |
| accent | GL0 / GL1 / GL2 (dark, light, near-white) | where the glow sits | stepped |
| fixed | SOCKET, CLAW, ... | | |

## 4. Bones
| Bone | Parent | Pivot (x, f, z) | Holds |
|---|---|---|---|

## 5. Parts, bone by bone
For each bone, a table; one row per box or per rule:
| Part | Recipe | Centre (x, f, z) | Size (w, l, h) | Colour | Kind | Notes (mirror, taper, count rule) |
|---|---|---|---|---|---|---|
Shapes that are functions (a shell's `inside`, a rib arc, a curl) are written as the formula or as pseudo-code.

## 6. Hero details (three; each must be visible in a named view)
1. What, where, exact construction, the view that shows it.
2. ...
3. ...

## 7. Must NOT happen
- ...

## 8. Checks and what to send back
- `report(objs)` numbers; `walk_clearance` for both sides; `ground_check` with the archetype's angles.
- Views to look at before reporting: 3/4 front, side, 3/4 back, back, from below, face close-up, one leg close-up.
- Report: the numbers, every place the sheet could not be followed and what was built instead, every place
  the sheet or the skill made you guess.

## 9. Builder's freedom
- May move a part up to 0.15 studs so that it touches or stops poking through; say where.
- May not change: palette, sizes in section 2, the signature feature's size, part counts, bone names and pivots.
- When the sheet contradicts a rule in SKILL.md section 2, follow the rule and report it.
```

## What sheets got wrong (each cost the builder a guess or a fix round)
- **Loose coordinates on a built surface.** A part "at (x, f, z)" that should lie on a block or a shell came out
  buried or floating, because a voxel shell's real faces are up to one cell off its formula and a block's face
  is where its size puts it, not where the writer remembered it. Write such parts as "on the top face of X, at
  x, f" / "flush on the left face of X", and say that parts on a shell are placed from the **built cells**.
- **Big plain boxes next to a voxel shell.** A head or neck given as two or three large boxes beside a body of
  small cells read as an unfinished block. A part that continues a shell's surface (head, neck, snout root,
  thighs) is a shell on the same grid, or is covered with plates of the cell's size.
- **Counts a part cannot reach.** "12 barnacles on the shell top" where 9 fit, "190 kelp segments" where 110
  fit: give a count as a range and say what limits it (the face's size, the spacing), or the builder spends a
  build finding out.
- **Sizes named by letter on another sheet.** "Growth M / S" was defined only on the first sheet of the
  batch: every sheet carries its own size table for a shared part.
- **A part on a face the shape does not have there.** A plate "on the front face at z 6" of a shell that has
  no cells at that height: say "the highest built cell at f = ..." instead.
- **Line numbers of a sheet quoted in the brief.** They drift when the sheet is edited: refer to section
  names.
- **Signs in a segment's frame.** In `frame_of` frames local +y points to the creature's front on every leg;
  write "on the rear side (local y = -0.38)", not a sign rule by leg.
- **Counts and ranges that the sheet's own parts cannot reach** (a box-count range, the mesh count): work them
  out from the tables or leave them out; a wrong range makes the builder report a false fail.
- **A pose stated in words but not in the numbers** ("hangs 0.15 open" with closed-mouth coordinates): the
  builder follows the numbers. Put the pose into the coordinates.
- **Colours judged only in the table.** A light end of a ramp on a large flat face (a nose disc) reads far
  cleaner than on small plates: give big flat faces the ramp's middle, not its top.
- **Rotation directions**: say the visible result ("outer end higher") beside any `rot=`; the builder can then
  check it in a render.
- **Two materials on ramps of the same hue.** Rust written as dark brown beside a wooden shield read as wood;
  a ramp says what the material is only by how it differs from its neighbour. Give each material its own hue
  or value band (rusty iron: brown only in the two dark steps, grey steel above) and check them side by side.
- **Square sockets either side of a bar read as spectacles** (also on a skull with a nasal bar). Keep the
  sockets apart with a brow or cheek step of the skull's own material, not with a dark or metal bar.
- **Bone limbs at anatomical thickness vanish.** A skeleton biped's limbs under about 0.4 studs wide at 11
  studs tall read as wires next to a shield or a weapon: write them 1.3-1.5 x thicker than looks right alone.
- **A held item (sword, shield, staff) needs four things the template has no slot for**; write them in
  section 5 under the arm bone:
  1. which way its flat face points in each view ("the shield's face points forward-left; from the front it
     shows as a full disc"), since under `MIR` a turned item's face flips;
  2. its place against the walk: the arm swings 22 deg each way, so say how far it clears the body and the
     opposite leg at both ends of the swing;
  3. whether it counts in section 2's width / length (state the size with and without it);
  4. each arm's pivot and sign by hand when the two arms are different functions (a sword arm and a shield
     arm are not mirrors).
- **Rings and discs built with `R("Y", a)`**: local z = -r sin a. Write which end of the ring is "top" in
  the table, or the colour steps come out upside down.
- **A blade one box thick is a line.** Give a sword or other flat weapon 1.3 x the breadth that looks right and
  0.26 or more of thickness. **Which way its flat faces is decided by the swing, not by the front view**
  (owner, 2026-12-06, on a blade held flat-face forward: "the sharp side does not look like it swings at the
  enemy"): the flat lies in the plane the arm swings in, the cutting edge leads. Numbers and the swing-pose
  check: `references/playbook.md` section 4, "Held weapons"; this replaces the earlier advice to turn the flat
  face to the front.
- **A flat part drawn with `stick` in one plane comes out edge-on to that plane**: `w` lies across the vertical
  plane through the stick's two points. Pass `roll=90` (a crescent blade was first built as a thin bar).
- **End points and lengths that cannot both hold** (a hand given as wrist and tip 4.2 apart, and as a palm
  3.3 plus fingers 3.6). Give the end points, derive every length from them in the sheet, and add them up
  before sending. The same for "N steps of h from z0 down to z1": work the sum out.
- **A part "clear of X by 0.25" written at coordinates that lie inside X** (a queue hanging through the neck
  vertebrae, lappets inside the torso, a beard inside the collar). For everything that hangs from a head, list
  the body parts under it and compare the f and z ranges in the numbers.
- **"Recessed" things**: a box cannot be cut. Write a socket or a line as flush inside a raised rim.
- **An open jaw written as closed-mouth coordinates plus "0.7 open"**: write it as the Jaw turned about its hinge
  by an angle (21 degrees gave 0.7 at the front of a 4-long jaw).
- **Armour hung in front of a skeleton with no bone under it** (a collar front 3.3 ahead of the ribs): write the
  bone that carries it (a breastbone ladder, a socket block under a wing root).
- **A slice of light between two parts that overlap** is buried: say which part stops short.
- **A halo or disc sized without the headdress in front of it**: its radius must exceed the headdress’s
  half-width at the same height by the ring you want to see (0.8), or raise its centre.
