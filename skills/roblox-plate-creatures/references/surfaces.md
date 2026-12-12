# Surfaces: how each kind was built, and what failed

Read the entry for every surface your creature has before writing its script. "Approved" means the owner passed
a creature built this way. "Example" names the creature it was approved on (by body type); only the scripts
marked "included" are in `examples/`, the others are described in the entry. Helpers are in `scripts/plates.py`.

| Surface | Status | Example |
|---|---|---|
| Bone (ribs, vertebrae, skulls, limbs) | approved, 6 creatures | `ExampleQuadruped` (included), `ExampleBiped` (included), a winged boss, a bat |
| Stone / armour slabs | approved | a stone biped boss |
| Membrane (wings) | approved after one fix | a winged boss, a bat |
| Fur clumps and a fur mass | approved | a bone rabbit, a horned bison-like boss (big shaggy mantle) |
| Wool | approved | a wrapped sheep |
| Rotten flesh (round body) | approved | a small bird, a pig |
| Feathers (folded wing, hackles) | approved after one fix | a small bird |
| Chitin (carapace, segmented legs) | approved first time | `ExampleInsect` (included) |
| Hard bands (collar, bracelet) | approved | a small dog |
| Horn curls / spirals | approved once | a wrapped sheep |
| **Cloth, bandage, wraps** | **approved once, after five rejections: follow the recipe exactly** | a wrapped sheep, `ExampleClothTest` (included) |

## Bone
- Ribs: each rib is **one connected arc** from a continuous spinal column to a continuous sternum bar
  (overlapping sticks or boxes that touch). Ribs built as separate stacked boxes passed on the wolf and the
  dragon from the side, and were rejected on the bat as "not connected" once seen from below.
- Vertebrae: a block, a top plate, side processes, a dorsal spike each, with a thin neon slice between two.
- Bone ramp that works: `241A14 45352A 6B573D 97815A C9B88E` (dark umber to ivory). It looks too dark in Blender.
- On a big creature, ribs as arcs of overlapping **upright** blocks (each block the step plus about 0.26 in x and
  z) stay connected from below and keep their studs readable; no turned sticks needed (a 30-stud boss).

## Stone / armour
- Fewer, bigger slabs of uneven size; studs show and carry the surface. Stepped rings for limbs that grow or
  shrink along their length. Bone guards and plates laid on top give the second material.

## Membrane
- A grid of small plates inside an outline (`inside`, `edge_dist`), alternately a little proud, lighter toward
  the trailing edge.
- Tear **only at the edge**. Random holes inside the membrane, and edge tears that leave a plate with fewer
  than two kept neighbours, read as "parts of the wing are separated" (owner, on the bat). After choosing which
  cells to keep, drop every plate with fewer than two kept 4-neighbours, and run a line of webbing plates along
  each finger so the membrane visibly hangs from the bones. The dragon's random 1.5 % holes passed only because
  its plates are big.

## Fur
- Clumps: `tuft()` (hanging plates of uneven length with darker tips) along the belly, cheeks, a neck ruff.
- A round furry mass (a haunch): a dome of shingled plates on a grid inside an ellipse, each pushed out by
  sqrt(1 - u^2 - v^2), upper rows lighter.
- Keep the fur ramp close to the bone or skin hue. A neutral grey fur read as dirt in Studio.
- **Dark fur has a floor.** A near-black hide ramp (`0C0A0B`..`463D38`) turned a whole mantle into one black blob
  in Studio with no plates visible; Blender showed the range
  fine. A dark warm brown (`17120F`..`78614D`) with a wide tone spread per slab reads. "Write colours darker"
  is for light and mid materials: a material meant to be dark still needs its lightest step at a mid value.
- A big shaggy mass (a bison's mantle; its `drape()` code is not included): upright slabs placed by angle on a rounded
  mass (flat on top, blocks on the shoulder of the curve, tall hanging slabs on the sides overlapping the row
  below), a second looser layer 0.22 proud with about 40 % of its slabs missing, `tuft()` along the lower
  edge. The mass must not be an ellipsoid from the side (it read as a disc): steep toward the neck, a long
  slope to the rear, the lower edge climbing toward the rear.

## Wool
- Upright cubes 0.44-0.62 on the body's surface with random proud (chunky), in a ramp that is **greyer and
  lighter than the cloth beside it**: wool and linen in the same cream cannot be told apart.

## Rotten flesh
- A round body is a voxel shell: `shell()` with an implicit shape (a tilted, tapered egg read as a body; an
  untilted ellipsoid at G 0.36 read as a box), holes for wounds and gaps (`skip_fn`), a dark core.
- The core must be smaller than the shell everywhere, or it pokes through as a dark slab (happened twice;
  `shell(core=...)` sizes it for you).
- Rot is colour, not geometry: darker, greyer cells chosen in `colour_fn`. Thin patch plates stuck on a surface
  read as stickers.
- Write skin darker and greyer than looks right: a grey-pink that looked rotten in Blender was a clean pink pig
  in Studio.
- Things seen through the gaps: ribs over the dark inside, a spine, glow behind stitch bars.

## Feathers
- A folded wing is rows of hanging feathers that follow the body's slope (rows rising toward the tail, shorter
  at the back). Level rows make the side view a rectangle.
- A comb or crest that is anatomically thin disappears from the front: give it 0.5 studs of width and a thick
  root on both sides.

## Chitin
- A shingled carapace, a big abdomen from `shell()`, ribbed belly plates and spinnerets underneath (added after
  looking at the creature from below; it passed first time).
- Legs: one rigid bone per leg (Insect archetype); the segments are pieces on that bone, each in its own frame
  (`frame_of` handles sideways segments), with a joint knob between and the neon joint slices kept in the leg's
  own neon mesh.

## Hard bands
- `ring()`: plates turned round the body's long axis. Fine merged; on a creature with separate pieces every
  turned plate would need its own frame, so keep rings for merged creatures or make them `"smooth"`.
- A band becomes a signature only when oversized (a small dog's collar: radius 0.6 -> 0.78, spikes 0.62 -> 0.95).

## Horn curls / spirals
Approved once (a sheep's horn; its `horn()` code is not included): one curl lying in the head's side plane, 18 boxes turned along the
tangent; the tube thins from 0.5 to 0.16 while the curl radius shrinks from 0.9 to 0.52 (tube at most about
half the radius); the curl moves outward (0.7 across the turn) so the turns do not stack; a dark horn ramp with
a **pale growth-ridge plate every second box** (1.28 x the tube, 0.09 thick) and a pale tip. The ridges are
what make the curl read; without them and with a thicker tube it was a brown blob. Keep the curl clear of the
body: where it sweeps back it must flare outward, or it "feels stuck into the body" (owner).

## Cloth, bandage, wraps
Rejected five times on one creature, then approved once (the sixth version) from a test piece the owner picked out
of three. The recipe below is that piece; everything in it was needed, so do not simplify it.

**What works** (`wrap()` in `scripts/plates.py`; `examples/ExampleClothTest.py` piece B):
- A band is one **whole turn**: a tilted plane cut with the body's surface, built as a faceted ribbon with one
  point per corner of the cross-section (12 round a round body). Long flat facets that share their end faces:
  still blocky, nothing poking out at the joints.
- **Continuity along the band**: one tone for the whole turn, no random tone or random proud per piece, no
  visible joint. This is the opposite of the "random tone per plate" rule for hard surfaces.
- **All contrast goes across bands**: a different tone per turn, a small step in height per turn, a dark gap.
- **Tilt and crossing**: base turns tilted a few degrees each way, then two diagonal turns (about +27 and -25
  degrees) layered over them so they cross in an X on both flanks. Parallel rings read as hoops or planks; the
  X is what reads as wrapping.
- **Cloth is smooth** (no studs), in its own mesh: `merge="keep_smooth"` on a merged creature.
- A torn band keeps a narrow darker stub at each cut (fraying); a clean cut reads as a missing part.
- What escapes the wrap makes the wrapped look: chunky wool between and around the turns, glow in a tear of the base
  turns with a band crossing in front of it.
- Wrap the **whole creature**, not only the middle: with cloth on the body's middle alone it was "a sheep
  wearing a belt". Add a loose turn over the chest, turns over the rump, a headband and turns round the muzzle
  (the eyes between two bandages), a turn on each shank, a wrapped tail end with a loose stepped end.
- A turn lying in the plane you look along shows only its thin edge: a headband meant to be seen from the front
  uses `flat=True`.
- Linen darker and yellower than the wool.

**What failed, with the owner's words:**
1. Rings of square plates, alternately prouder, random stain plates, crossed strips over glow holes: "no bandage
   feel, it all looks square by square"; "the random straight-line details are very odd".
2. One strip spiralling round the body from overlapping turned plates, with studs, then smooth: "the bandage has
   no connection, square by square, very ugly".
3. A smooth many-point `ribbon()` spiralling round a smooth barrel: rejected outright; it also left the stud style.
4. Stepped rings of short upright bricks "like brickwork with staggered joints" (an idea this file used to
   suggest): a brick wall. Every brick's visible face was near square and caught its own light. Staggered joints
   are exactly what the eye must not see on cloth.

Also: a hanging end placed by guessed coordinates floated off the body (place it from a point on a band); thin
sticks across an opening read as wires.

**For a new soft surface** (a cloak, a banner, rope, a different wrap): do what solved this one. Build two or
three small test pieces of one body section, differing in approach, put them side by side in Studio next to an
approved creature, and let the owner pick before modelling the creature. One upload for all the pieces.
