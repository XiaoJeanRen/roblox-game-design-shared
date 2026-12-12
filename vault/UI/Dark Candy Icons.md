---
type: workflow
status: icon look approved by the owner 2026-11-27; sets v5 and v6 (37 icons) approved and uploaded; fresh-session tests: sword (two faults, note fixed), key (after the fixes, same session)
updated: 2026-12-12
---

# Dark Candy Icons

How to draw a game icon in the Dark Candy look ([[Dark Candy UI Style]], in use in one game, not formally registered): chunky low-poly
objects with a thick black outline, soft per-face gradients and a glossy light side. Icons are drawn as vectors in
Figma through the `figma-console` MCP, with the helper code in this note. This note is the whole method: rules,
steps, code, worked examples, checks. The rules came from five rounds of owner review; what those rounds
taught is in "Mistakes that were made on the way". Uploaded ids are not included: upload your own copy; ids are per creator.

![[Dark Candy UI Style - icon set v5.png]]
The approved set (Figma file "Roblox Game Design", page `Dark Candy Icons`, section `Icon set v5`). Row 1: Coin,
Dice, Clover, Backpack, Potion, Crown. Row 2: Arrow up, Book, Cash, Cursor, Tap, Magnet. Row 3: Muscle, Rebirth,
Gift, Star, Gem, Heart. Row 4: Lightning, Lock, Gear, Trophy, Chest, Clock. A fifth row holds variants added
later (not in the image): `Clover (no stem)`. **Look at this image before drawing
anything**: a new icon has to sit in this grid without standing out.

![[Dark Candy Icons - set v6.png]]
Second batch, section `Icon set v6` (2026-11-27, approved by the owner as drawn): Check, Cross, Plus, Shield, Bomb,
Fire, Egg, Pin, Chat, Music, Trash, Search. Subjects were picked from a third-party icon pack the owner showed
(a different, rounder style): **such a pack is a list of subjects only**, the drawing follows this note. Brand
logos in a pack (social networks and the like) are not redrawn.

![[Dark Candy Icons - set v7.png]]
Third batch, section `Icon set v7` (2026-11-27, approved by the owner and uploaded): Home, Bell, Flag,
Paw, Friends, Sound, Hammer, Calendar, Target, Medal, Warning, Info.

![[Dark Candy Icons - set v8.png]]
Fourth batch, section `Icon set v8` (2026-11-27, approved by the owner and uploaded): Sound Off,
Rocket, Question, Minus, Cloud, Broken Heart, Key, Sword, Pickaxe, Fish, Skull, Hourglass.

![[Dark Candy Icons - set v9.png]]
Fifth batch, section `Icon set v9` (2026-11-28, approved by the owner after review and uploaded): Map, Ticket,
Coin Bag, Cart, Cracked Egg, Bone, Axe, Shovel, Wand, Podium, Eye, Refresh.

## The look in eight rules
1. **A solid object, not a flat symbol.** Every icon is a thing with thickness, seen from slightly above: a coin
   shows its side, a bag is a box with a front, a side and a flap, a book lies down showing its cover and its
   page block. Even a symbol (arrow, star, heart, lightning) is a thick slab.
2. **Straight edges only.** A circle is an octagon, a curve is three or four straight segments. The only rounding
   is the outline's round join. Circles, rounded rectangles and bezier curves make it look like an emoji set.
3. **Few, large faces.** Three to six main faces per icon. A bag is a front, a side and a flap; a coin is two
   octagons and one symbol.
4. **One soft gradient per face**, top lighter, bottom darker (two stops). Never a gradient that runs across
   several faces, never a flat fill on a main face.
5. **One hue per object, strong light / shade contrast.** The lit face runs near-white → base, the shaded face
   base → dark, the thick side dark → darkest. The hue does not shift between tones. A second hue is allowed for
   one small accent (a buckle, a gem, a ribbon). White things are shaded lavender on one side and pale blue on the
   other, never grey.
6. **A thick side straight down**: 24-30 px on the 256 grid (about 11 % of the icon), in the two darkest tones.
7. **Gloss on the main lit face**: a light rim (inside stroke, 6-9 px, the near-white tone) and one or two pale
   diagonal bands (white at 0.3-0.5) clipped to that face.
8. **A uniform black outline, heavier at the bottom**: 15 px outside the shape, plus a black copy of the
   silhouette 12 px lower.

Three more that reviewers notice at once:
- **No thin lines for detail.** Fingers, page stacks, folds and seams are separate faces with their own tone, or a
  tapered side plane, never a 4 px bar. The owner calls drawn lines "careless".
- **Four-point white glints are for shop / product art only** (an item shown for sale, a reward), not for a plain
  function icon.
- **Parts of one object are joined, not stacked.** Neighbouring parts **reuse the same corner points** (the
  grip's lower corners are the pommel's upper corners). Each part is split along the object's axis into a lit
  half and a shaded half, with the same light direction on every part. **A rim belongs to one separate slab**
  (a coin, a flap, a leaf cluster); a sub-part with its own rim and its own top face reads as a second object
  sitting in front. **Nothing runs along the seam** between two joined parts: no tone step, no shade strip, no
  side face. The lit / shaded split goes along the axis, across the seam.
- **A detail belongs to one face and may not leave it.** A highlight or facet is built from that face's own
  corners (`fan`) and is clipped to it (`in: 'Face name'`). A highlight drawn as a free shape that is a little
  too wide spills onto the neighbouring faces.
- **Every part has to be seen.** A thin part (a stem, a handle, a strap) leaves the body through a gap or over an
  edge, sticks out far enough to read (at least its own width beyond the body), and has its own lit face. Tucked
  under a larger part of the same hue, in the same dark tone as the side, it reads as a smudge.
- Every part is at least about 40 px wide on the 256 grid (2.5 x the outline), and the icon fills 85-90 % of its
  frame; a hole smaller than about 48 px is drawn as a dark face, not as a real hole.

## Which view to use
| The object is | View | Examples in the set |
|---|---|---|
| Flat and round / a symbol | Front, tilted 0-8°, thick side below | Coin, Star, Heart, Arrow up, Lightning, Clock, Gear |
| A box or container | Almost front: a front face, a narrow side face, a light top or flap; when it has more than one box (rim, lid, handle), model the parts in 3D and project them | Backpack, Chest, Lock, Trophy |
| A slab that lies down | 3/4 from above: a parallelogram top and two side faces | Book, Cash |
| A cube | From a corner: three faces | Dice, Gift |
| Organic (hand, arm, plant) | Front; **one hand-placed outline** of the whole thing, then inner faces | Muscle, Tap, Clover |
| A faceted thing (gem, glass) | Front; an inset inner polygon with a bevel ring of facets | Gem, Potion, Clock rim |
| A long thing on a diagonal (sword, wand, key, pickaxe) | **Draw it upright**, axis vertical, then tilt the whole icon with `rot` (30-45°); sides come from the `side` option | Sword (example 6) |

## Steps
1. Look at the set image above and at two or three reference crops in
   `Attachments/style-ref/dark-candy-ui/` (refs 17-36 show the icons large). Do not trace a reference: the set is
   the owner's own designs in that manner.
2. Pick the view from the table. Decide the three to six faces and which one is the lit main face.
3. Place the points on the 256 grid. Keep the shape inside x 20-236, and leave room under the lowest face for the
   side (24-30 px) and the shadow (12 px): the front face should end at about y 200. **Design in the object's own
   frame**: upright and symmetric about x = 128, every part placed on that axis. Never work out rotated
   coordinates by hand and never add a part in screen space after tilting: `rot` tilts everything together.
   With `rot` other than 0, give each face a `side` option instead of an `extrude()` face (the helper pushes the
   side straight down on screen after the tilt; an `extrude()` face is tilted with the icon).
4. Pick one hue family from the palette (`C.yl…`, `C.sk…`); lit face `[W or L, base or M]`, shaded face
   `[base, D]`, side `[D, DD]`.
5. Write the icon with the helper (below) and run it with `figma_execute`. Draw on a new board
   (`board(name, cols, rows, x, y)`) in clear space: list the page's sections first and place it below the
   lowest one (on 2026-11-27 the page is used down to about y 5500). Never draw into `Icon set v5`. **The helper has to be pasted at the
   top of every call**: nothing survives between calls, and the plugin sandbox cannot fetch files. The Figma
   Desktop Bridge plugin must be open in the file, or the `figma-console` calls fail.
6. Screenshot the board (`figma_capture_screenshot`, the board's node id) and go through the checklist. Also look
   at it small (scale 0.25): it must still read.
7. Show the owner next to the set image. Export a 512 px PNG as described under "Uploaded icons" (a 320 px
   export frame, not the 256 px drawing frame). **Upload only when the owner says so** ([[Open Cloud Tools]]; the vault's
   `Attachments` folder is approved for Studio uploads).

## Checklist before showing
- [ ] It is a solid with a visible thick side, not a front-view symbol.
- [ ] No circle, rounded rectangle or curve anywhere.
- [ ] Main faces carry a top-to-bottom gradient; one hue; the lit and the shaded face clearly differ.
- [ ] The main lit face has a rim and a gloss band; no four-point glint (unless it is shop art).
- [ ] No thin lines: every detail is a face.
- [ ] Marks on a tilted face (pips, a seal, a strap) were placed with `fm` / `quad` / `disc`, so they shear with
      the face and stay inside it.
- [ ] Nothing in `top` pokes outside the silhouette (details there get no outline).
- [ ] Every highlight / facet / mark has `in:` naming its face, or is built with `fan` from that face's corners.
      Zoom in on each small part (gem, buckle, pin) at scale 3: the light must stay inside it.
- [ ] Joined parts share corner points; no black gap, no dark side face showing between two parts that should
      touch; no rim on a sub-part of a joined object; no tone step or strip along a seam.
- [ ] A tilted icon was drawn upright and tilted with `rot`; its sides go straight down, not sideways.
- [ ] The thick side is not black. (Black sides = polygons of one face with mixed winding; the helper's `pathOf`
      fixes the winding, so this only happens with paths built by hand.)
- [ ] Every part can be pointed at: nothing hidden under a part of the same tone, nothing only a sliver.
- [ ] Reads at 64 px; sits in the set without standing out.

## Mistakes that were made on the way (each cost a review round)
- Front-view rounded shapes with flat fills: rejected outright ("did not catch the style").
- Faceted but flat-coloured, thin diagonal side, hue jumping between faces (orange front, red side): "still odd".
- Close tones on every face: "flat". The light side must be much lighter than the shaded side.
- A hand or an arm assembled from boxes: unreadable. Draw one outline of the whole limb, with a clear notch where
  parts meet (the crook of the elbow, between fingers).
- A rim stroked on each of several overlapping shapes: rims appear inside the face. Unite them first
  (`union: true`).
- First test by a fresh session (a sword, 2026-11-27), both traced to gaps in this note:
  - *The gem's light spilled outside the gem.* The gem was a diamond and its light a triangle with a flat top
    edge wider than the diamond at that height; details in `top` were not clipped, and the checklist only asked
    for "inside the silhouette". Now: `fan` + `in:`.
  - *The pommel looked detached from the grip.* The session worked out 45° coordinates by hand (because
    `extrude()` would have been tilted too), gave every part its own 26 px side, and drew the pommel as a separate
    front-facing octagon with its own rim. The grip's dark side showed between the two, and the rim made the
    pommel a second object. Now: draw upright, `rot`, `side`, shared corners, no rim on sub-parts.

  ![[Dark Candy Icons - sword test.png]]
  Left: the test session's sword with the two faults marked by the owner. Right: example 6 after the fixes.
- The cursor of set v5 (found by the owner after the sword test): its tail was a separate face in a darker tone,
  and a shade strip ran along the lower edge of the head, straight across the place where the tail joins. The
  tail read as a block lying on the arrow. Redrawn as one arrow split along its axis into a lit and a shaded
  half.
- The clover's stem (owner, after the cursor): it ran under the lower-right leaf, showed only 20 px, and was the
  same dark green as the side. The leaves were turned 45° so the stem leaves through the gap between two leaves,
  and the stem got a lit and a shaded half and its own side.
- The basket (owner, 2026-11-27, three rounds). Round 1: the rim, its side and the handle were each drawn on
  their own and nothing joined. Round 2: everything was built from one set of eight corners, which joined the
  box but made the rim a flat band on the body (the owner: the rim must be the thick part that sticks out) and
  left the handle a guess. Round 3 worked: **an object made of several boxes is modelled in 3D and projected**.
  Give every part real x / y / z sizes (a body, a collar wider than the body on all sides, a handle slab with
  its own depth standing on the collar's top face) and send every corner through one projection
  `P(x, y, z) = [ox + x + z * 0.5, oy - y - z * 0.32]`. Faces then agree by construction: draw them back to
  front, each with its gradient. A part that sticks out also gets a dark strip on the surface right under it.

  ![[Dark Candy Icons - basket.png]]
  Rounds 1, 2 and 3.
- Set v7 review (owner, 2026-11-27): a **front-view house** (flat wall, triangle roof, a side band under it) was
  "too ordinary, no thickness". Then four more tries: an oblique model with the gable to the front was lopsided and
  its eave came apart from the wall; a symmetric front view made chunky looked fine but the owner **did not want
  a front view**; a true isometric view (vertical factor 0.5) showed mostly roof. What worked: **a building is
  modelled in 3D and seen from a low three-quarter view that shows TWO walls**, projected with
  `[ox + s * (x - z) * 0.866, oy - s * y + s * (x + z) * 0.3]`: tall walls, a steep narrow roof slab that
  overhangs and has thickness (fascia bands on the gable, an eave edge), the gable wall's top following the roof
  so nothing separates, a shade strip on the walls under the roof, door on one wall and a window on the other.
  A **hammer** drawn as flat bars with dark end caps
  had an odd handle: head and handle are boxes on one axis, the handle enters the middle of the head and shows a
  front and a side face like the head. A **second figure behind the first** in another hue competed with it:
  keep it in the same hue, two tones darker, without rim or gloss.
- Set v8 review (2026-11-27): an **hourglass** drawn front-on with flat bars for caps "needs more thickness":
  caps are boxes with a front, a top and a side, the bulbs have a front and a side face (3D model). A **pickaxe**
  head is a slim bent bar that tapers to a point at both ends, symmetric about the handle; a 40 px deep head read
  as a folded plate, 20 px works. A **cloud** from one polygon looked like a rock: unite three bumps and a base
  (`union: true`). **Teeth**: light tooth faces on a separate dark jaw block looked odd too (the owner). What worked: the jaw is part
  of the skull, same white, and the teeth are separated by black wedges cut up from the bottom edge that run
  through the side band into the outline. A gap that should read as empty must reach the outline.
- A game's theme set, later rounds (owner, 2026-12-03). Each is the existing rules again, on a new kind of part:
  - **A plinth under a building** took three rounds. Flush with the wall: "no clear step between the base and the
    wall". A wide slab in a much lighter tone with its own rim, and a rim round the wall: "the base and the top
    are completely separate now" (a rim makes a second object, as on the sword's pommel). What worked: a
    **foundation step in the wall's own stone**: only about 8 px wider than the building, a lit top ledge about
    10 px deep, a short front, **no rim on the step or on the wall**, and a dark **contact strip** on the ledge
    right under the wall. The wall's light edge is one lit corner strip, not a rim all round.
  - **"The walls look flat, and it is not about detail."** Adding detail was the wrong answer; the fix was tone:
    front wall near-white → mid, side wall mid → dark, a shade strip under the eave on both walls, one gloss band.
  - **Small goods inside an opening** (a shop stall), three rounds. The goods were hidden behind the awning, then
    too small. A **pale neutral part beside a small coloured item** (a grey post next to the potion) read as "a
    strange grey thing": parts behind goods take the dark tones of the object's own hue. A **cap wider than what
    it closes** (the cork) looked wrong: a bottle is one outline (flask + neck) and its cork is no wider than the
    neck. **Two copies of an item offset from each other** (two coins) "look separated": draw one thick item with
    a `side`, or a real stack sharing corner points.
  - **A lid drawn as separate hand-placed faces** looked "broken" at the top, and **a side face without the
    front's decoration** looked odd. A box with a lid gets every face from the same corner set and depth vector;
    bands and seams that reach an edge **turn the corner** and continue on the next face in a darker tone.
  - **A domed (barrel) lid**, approved at once: one function gives the arch,
    `arch(t, x) = [x + dx * (0.5 - 0.5 cos t), y0 + dy * (0.5 - 0.5 cos t) - H sin t]` with `(dx, dy)` the depth
    vector. The end face is the arch for t = 0..180°. The curved surface seen from the front is the strip between
    the arch at the left and at the right end for t = 0° up to the silhouette (about 100°), cut into three tone
    bands from shaded (low) to near-white (top). Bands across the lid use the same function at their own x, so
    they follow the curve. A gold rim on the end face is the arch against a copy scaled to 0.76.
- **When the subject is open** (which coin, which slot, which "home"), draw two or three different readings on one
  board and let the owner pick; a single guess was redrawn each time, a choice of three was settled in one round.
- A clock hand rotated about the centre with a tail on the other side; a lying book with a coloured side where
  the page edges should be; a banknote stack only 40 px tall.

## Helper
Paste the whole file at the top of each `figma_execute` call, then your icons. The first version was run as
written on 2026-11-27 with examples 1-5; after the sword test it gained `side` / `depth`, `in:`, `fan` and a
gloss band that no longer tilts with the icon, and example 6 was run with the changed `icon()`.

File: `dark_candy_icon_helper.js`
```js
// Dark Candy icon helper. Runs in the Figma plugin context (figma-console MCP, figma_execute).
// Paste this whole file at the top of EVERY figma_execute call that draws icons: nothing survives between calls.
// Grid: one icon = one 256 x 256 frame. Coordinates are px in that frame, y down. Light comes from the top-left.
await figma.loadAllPagesAsync();
const PAGE = figma.root.children.find(p => p.name === 'Dark Candy Icons') || figma.currentPage;
await figma.setCurrentPageAsync(PAGE);

// ---------- geometry ----------
const rgb = (r, g, b) => ({ r: r / 255, g: g / 255, b: b / 255 });
const f1 = n => (+n).toFixed(2);
const isPoly = p => typeof p[0][0] === 'number';
const polys = p => (isPoly(p) ? [p] : p);                       // a face is one polygon or a list of polygons
const area = q => q.reduce((s, a, i) => { const b = q[(i + 1) % q.length]; return s + a[0] * b[1] - b[0] * a[1]; }, 0);
const orient = q => (area(q) < 0 ? [...q].reverse() : q);       // same winding everywhere, or NONZERO unions punch holes
const pathOf = p => polys(p).map(q => 'M ' + orient(q).map(v => f1(v[0]) + ' ' + f1(v[1])).join(' L ') + ' Z').join(' ');
const rotP = (p, deg, cx = 128, cy = 128) => { const a = deg * Math.PI / 180, c = Math.cos(a), s = Math.sin(a); return p.map(([x, y]) => [cx + (x - cx) * c - (y - cy) * s, cy + (x - cx) * s + (y - cy) * c]); };
const mv = (p, dx, dy) => p.map(([x, y]) => [x + dx, y + dy]);
const mirror = p => p.map(([x, y]) => [256 - x, y]);
// regular polygon; ngon(cx, cy, r, 8, 22.5) is the flat-topped octagon that replaces a circle
const ngon = (cx, cy, rx, n, rot, ry) => { const p = []; for (let i = 0; i < n; i++) { const a = (rot + i * 360 / n) * Math.PI / 180; p.push([cx + rx * Math.cos(a), cy + (ry ?? rx) * Math.sin(a)]); } return p; };
const pol = (cx, cy, r, deg) => [cx + r * Math.cos(deg * Math.PI / 180), cy + r * Math.sin(deg * Math.PI / 180)];
// the thick side: a polygon pushed straight down by d px (the shifted copy plus one quad per edge)
const extrude = (p, d) => [mv(p, 0, d), ...p.map((a, i) => { const b = p[(i + 1) % p.length]; return [a, b, [b[0], b[1] + d], [a[0], a[1] + d]]; })];
// face coordinates for a parallelogram face: A = origin corner, B = end of the u edge, D = end of the v edge
const fm = (A, B, D) => (u, v) => [A[0] + u * (B[0] - A[0]) + v * (D[0] - A[0]), A[1] + u * (B[1] - A[1]) + v * (D[1] - A[1])];
const quad = (m, u0, v0, u1, v1) => [m(u0, v0), m(u1, v0), m(u1, v1), m(u0, v1)];   // a band or patch lying on that face
const disc = (m, u, v, r) => ngon(0, 0, r, 24, 0).map(([a, b]) => m(u + a, v + b)); // a round mark lying on that face
// a facet of a polygon built from its OWN corners: fan(p, [0, 3]) = corners 0 and 3 plus the centre. It cannot leave p.
const centre = p => [p.reduce((s, q) => s + q[0], 0) / p.length, p.reduce((s, q) => s + q[1], 0) / p.length];
const fan = (p, idx) => [...idx.map(i => p[i]), centre(p)];
// bevel ring between an outer and an inner polygon: one facet per edge, toned by where the edge faces
const bevel = (o, inn, tones, cy = 128) => o.map((_, i) => { const j = (i + 1) % o.length; const mx = (o[i][0] + o[j][0]) / 2 - 128, my = (o[i][1] + o[j][1]) / 2 - cy; const l = Math.hypot(mx, my) || 1; const d = (-0.55 * mx - 0.83 * my) / l; const t = d > 0.5 ? tones[0] : d > -0.2 ? tones[1] : d > -0.7 ? tones[2] : tones[3]; return ['Bevel ' + i, [o[i], o[j], inn[j], inn[i]], t]; });
const glossBand = (x0, w, slant = 70) => [[x0, -20], [x0 + w, -20], [x0 + w - slant, 276], [x0 - slant, 276]];
// four-point glint: ONLY for shop / product art, never on a plain function icon
const star4 = (x, y, s) => [[x, y - s], [x + s * .2, y - s * .2], [x + s, y], [x + s * .2, y + s * .2], [x, y + s], [x - s * .2, y + s * .2], [x - s, y], [x - s * .2, y - s * .2]];

// ---------- palette: six tones per hue, W (near white) L (light) base M (mid) D (dark) DD (side / under) ----------
// The hue does not move between tones. A new colour: keep these steps (value ~100 for W..M, then darker), change the hue.
const C = {
  ylW: rgb(255, 250, 200), ylL: rgb(255, 242, 130), yl: rgb(255, 214, 48), ylM: rgb(255, 184, 20), ylD: rgb(240, 138, 4), ylDD: rgb(198, 96, 0),
  orW: rgb(255, 214, 150), orL: rgb(255, 180, 92), or: rgb(255, 136, 46), orM: rgb(238, 104, 24), orD: rgb(200, 76, 14), orDD: rgb(150, 50, 8),
  rdW: rgb(255, 196, 196), rdL: rgb(255, 140, 140), rd: rgb(255, 62, 62), rdM: rgb(236, 36, 52), rdD: rgb(200, 20, 48), rdDD: rgb(148, 10, 40),
  pkW: rgb(255, 200, 228), pkL: rgb(255, 140, 200), pk: rgb(255, 70, 156), pkM: rgb(236, 44, 136), pkD: rgb(214, 26, 120), pkDD: rgb(160, 12, 90),
  viW: rgb(236, 214, 255), viL: rgb(214, 170, 255), vi: rgb(156, 84, 255), viM: rgb(128, 58, 240), viD: rgb(100, 36, 220), viDD: rgb(70, 20, 170),
  skW: rgb(214, 238, 255), skL: rgb(150, 214, 255), sk: rgb(72, 172, 255), skM: rgb(44, 132, 255), skD: rgb(30, 90, 232), skDD: rgb(22, 58, 184),
  gnW: rgb(214, 255, 176), gnL: rgb(158, 255, 104), gn: rgb(58, 234, 56), gnM: rgb(28, 208, 56), gnD: rgb(10, 164, 56), gnDD: rgb(6, 116, 46),
  brW: rgb(255, 224, 160), brL: rgb(246, 196, 120), br: rgb(214, 150, 80), brM: rgb(190, 124, 60), brD: rgb(160, 96, 44), brDD: rgb(118, 66, 30),
  // white things are shaded with lavender on one side and pale blue on the other, never with grey
  wh: rgb(255, 255, 255), lavL: rgb(236, 230, 255), lav: rgb(212, 202, 246), lavD: rgb(172, 158, 224), lavDD: rgb(134, 120, 194),
  bluL: rgb(222, 240, 255), blu: rgb(190, 224, 252), bluD: rgb(146, 196, 244),
  ink: rgb(20, 20, 30), ink2: rgb(60, 60, 84), k: rgb(0, 0, 0),
};

// ---------- drawing ----------
// fill = one colour, or [top, bottom] = a soft top-to-bottom gradient (the normal case for a face)
function paint(fill) {
  if (Array.isArray(fill)) return [{ type: 'GRADIENT_LINEAR', gradientTransform: [[0, 1, 0], [-1, 0, 1]], gradientStops: [{ position: 0, color: { ...fill[0], a: 1 } }, { position: 1, color: { ...fill[1], a: 1 } }] }];
  return [{ type: 'SOLID', color: fill }];
}
function vec(name, d, fill, stroke, strokeColor, align) {
  const v = figma.createVector(); v.name = name; v.vectorPaths = [{ windingRule: 'NONZERO', data: d }];
  v.fills = fill ? paint(fill) : [];
  if (stroke) { v.strokes = [{ type: 'SOLID', color: strokeColor || C.k }]; v.strokeWeight = stroke; v.strokeAlign = align || 'CENTER'; v.strokeJoin = 'ROUND'; v.strokeCap = 'ROUND'; } else v.strokes = [];
  return v;
}
// A dark board to draw on: a Section holding one frame. Returns the frame's id (pass it to icon()).
function board(name, cols, rows, x, y) {
  const old = PAGE.findOne(n => n.type === 'SECTION' && n.name === name); if (old) old.remove();
  const sec = figma.createSection(); sec.name = name; sec.x = x; sec.y = y; sec.resizeWithoutConstraints(cols * 296 + 120, rows * 306 + 120);
  const bg = figma.createFrame(); bg.name = name + ' board'; bg.resize(cols * 296 + 40, rows * 306 + 40); bg.x = 40; bg.y = 40;
  bg.fills = [{ type: 'SOLID', color: rgb(25, 27, 40) }]; sec.appendChild(bg); bg.setPluginData('cols', String(cols));
  return bg.id;
}
// icon(boardId, name, index, faces, rot, top)
//   faces = [[name, polygon(s), fill, options?]] bottom to top. Their union is the silhouette (outline + shadow).
//           Every face must be a closed polygon inside the 256 frame.
//           options: side: [top, bottom] (fill of this face's thick side) and depth (px, default 26): the helper
//                    pushes the face straight DOWN ON SCREEN after the tilt and draws all sides under all faces.
//                    Use this whenever rot is not 0: extrude() is rotated with the icon and would go sideways.
//                    rim (colour of a light inside edge), rw (its width, default 7),
//                    union: true (the face is several overlapping polygons: unite them before the rim),
//                    gloss: [[x0, width, opacity]] diagonal pale bands, clipped to this face.
//           A face with fill null draws only its rim / gloss (use it over faces that are split into planes).
//   top   = [[name, polygon, fill, options?]] details drawn last and NOT added to the silhouette.
//           options: in: 'Face name' clips the detail to that face (use it for every highlight, facet or mark that
//                    belongs to one face: an unclipped detail that is a little too big spills onto the neighbours).
//   rot   = tilt of the whole icon in degrees (10 to 30 for objects that should not stand straight).
async function icon(boardId, name, idx, faces, rot, top) {
  const bgN = await figma.getNodeByIdAsync(boardId); const cols = +(bgN.getPluginData('cols') || 6);
  const old = bgN.findOne(x => x.name === name && x.parent === bgN); if (old) old.remove();
  const R = p => polys(p).map(q => (rot ? rotP(q, rot) : q));
  const F = faces.map(([n, p, c, o]) => [n, pathOf(R(p)), c, o || {}, R(p)]);
  const f = figma.createFrame(); f.name = name; f.resize(256, 256); f.fills = []; f.clipsContent = false;
  const sides = F.filter(x => x[3].side).map(x => [x[0] + ' side', pathOf(x[4].flatMap(q => extrude(q, x[3].depth || 26))), x[3].side]);
  const s = [...sides.map(x => x[1]), ...F.map(x => x[1])].join(' ');
  const sh = vec('Shadow', s, C.k, 30); f.appendChild(sh); sh.y += 12;   // heavier bottom edge
  f.appendChild(vec('Outline', s, C.k, 30));                             // 15 px shows outside the shape
  const c0 = F.find(x => x[2])[2]; f.appendChild(vec('Base', s, Array.isArray(c0) ? c0[1] : c0));
  for (const [n, d, c] of sides) f.appendChild(vec(n, d, c));
  for (const [n, d, c, o, P] of F) {
    if (o.rim && o.union) {
      if (c) f.appendChild(vec(n, d, c));
      const parts = P.map(q => { const v = vec('p', pathOf(q), C.wh); f.appendChild(v); return v; });
      const fl = figma.flatten([figma.union(parts, f)], f); fl.name = n + ' rim'; fl.fills = [];
      fl.strokes = [{ type: 'SOLID', color: o.rim }]; fl.strokeWeight = o.rw || 7; fl.strokeAlign = 'INSIDE'; fl.strokeJoin = 'ROUND';
    } else if (c || o.rim) f.appendChild(o.rim ? vec(n, d, c, o.rw || 7, o.rim, 'INSIDE') : vec(n, d, c));
    if (o.gloss) {
      const m = vec(n + ' mask', d, C.wh); f.appendChild(m); const kids = [m];
      for (const [x0, w, op] of o.gloss) { const b = vec(n + ' gloss', pathOf(glossBand(x0, w)), C.wh); b.opacity = op; f.appendChild(b); kids.push(b); } // bands stay in screen space: the light does not tilt with the icon
      const g = figma.group(kids, f); g.name = n + ' gloss'; m.isMask = true;
    }
  }
  for (const [n, p, c, o] of (top || [])) {
    const v = o && o.rim ? vec(n, pathOf(R(p)), c, o.rw || 6, o.rim, 'INSIDE') : vec(n, pathOf(R(p)), c); f.appendChild(v);
    if (o && o.in) {
      const host = F.find(x => x[0] === o.in); if (!host) throw new Error('icon ' + name + ': top detail "' + n + '" names a face that does not exist: ' + o.in);
      const m = vec(n + ' clip', host[1], C.wh); f.insertChild(f.children.indexOf(v), m);
      const g = figma.group([m, v], f); g.name = n; m.isMask = true;
    }
  }
  f.x = 40 + (idx % cols) * 296; f.y = 40 + Math.floor(idx / cols) * 306; bgN.appendChild(f);
  return f;
}
// ---------- your icons go below this line ----------
```

## Worked examples
Six icons that cover the cases: a flat round thing, a cube with marks on its faces, a box, overlapping shapes
with one rim, an organic outline with stepped faces, and a long tilted object made of joined parts. The other 19 are in the Figma section `Icon set v5`
(each frame's layers are named after the faces).

![[Dark Candy Icons - examples.png]]

File: `dark_candy_icon_examples.js`
```js
// Worked examples for dark_candy_icon_helper.js (paste the helper first, then this).
const B = board('Icon examples', 6, 1, 0, 4500);

// 1. Coin: a flat round thing. Circle -> octagon; thick side; light rim; an inset inner face; one symbol.
{
  const o = ngon(128, 110, 98, 8, 22.5), inn = ngon(128, 110, 62, 8, 22.5), em = ngon(128, 110, 30, 4, -90);
  await icon(B, 'Coin', 0, [
    ['Side', extrude(o, 30), [C.ylD, C.ylDD]],
    ['Face', o, [C.ylL, C.ylM], { rim: C.ylW, rw: 9, gloss: [[150, 34, 0.45], [196, 14, 0.35]] }],
    ['Inner', inn, [C.yl, C.ylD]],
    ['Emblem', em, [C.ylW, C.ylL]],
  ], -6);
}

// 2. Dice: a cube seen from a corner. Three faces, three tones; the pips are placed in each face's own coordinates.
{
  const top = [[128, 22], [224, 70], [128, 118], [32, 70]], left = [[32, 70], [128, 118], [128, 236], [32, 184]], right = [[224, 70], [224, 184], [128, 236], [128, 118]];
  const T = fm([128, 22], [224, 70], [32, 70]), Lf = fm([32, 70], [128, 118], [32, 184]), Rt = fm([128, 118], [224, 70], [128, 236]);
  await icon(B, 'Dice', 1, [
    ['Left', left, [C.lavL, C.lavD]], ['Right', right, [C.bluL, C.bluD]], ['Top', top, [C.wh, C.bluL]],
    ['Pip t', disc(T, 0.5, 0.5, 0.19), C.ink],
    ['Pip l1', disc(Lf, 0.28, 0.26, 0.145), C.ink], ['Pip l2', disc(Lf, 0.72, 0.74, 0.145), C.ink],
    ['Pip r1', disc(Rt, 0.24, 0.22, 0.135), C.ink], ['Pip r2', disc(Rt, 0.5, 0.5, 0.135), C.ink], ['Pip r3', disc(Rt, 0.76, 0.78, 0.135), C.ink],
  ]);
}

// 3. Backpack: a box seen almost from the front. Front, side and a big light flap; parts are faces, not lines.
{
  const front = [[40, 96], [196, 96], [208, 196], [28, 196]], side = [[196, 96], [224, 84], [234, 180], [208, 196]];
  const flap = [[40, 96], [66, 52], [190, 46], [224, 84], [196, 96], [196, 128], [118, 150], [40, 128]];
  const pocket = [[64, 158], [172, 158], [176, 196], [60, 196]];
  const handle = [[92, 52], [104, 18], [160, 14], [174, 46], [156, 48], [148, 32], [116, 35], [110, 52]];
  await icon(B, 'Backpack', 2, [
    ['Handle', handle, [C.orM, C.orDD]],
    ['Depth', extrude([[28, 196], [208, 196], [234, 180]], 26), [C.orD, C.orDD]],
    ['Side', side, [C.orM, C.orD]], ['Front', front, [C.or, C.orM]],
    ['Pocket', pocket, [C.orM, C.orD], { rim: C.orD, rw: 5 }],
    ['Flap', flap, [C.orW, C.or], { rim: C.orW, rw: 6, gloss: [[150, 30, 0.4], [192, 12, 0.3]] }],
    ['Flap shade', [[40, 128], [118, 150], [196, 128], [196, 138], [118, 160], [40, 138]], C.orD],
    ['Buckle', [[104, 132], [132, 132], [132, 162], [104, 162]], [C.ylW, C.ylM]],
  ]);
}

// 4. Clover: several overlapping shapes that must read as one, plus a thin part that must stay visible.
//    The leaves point up / right / down / left, so the stem leaves through the GAP between the right and the bottom
//    leaf (a stem under a leaf of the same green disappears). The stem is a real part: a lit and a shaded half
//    along its axis and its own side. Each leaf is folded into a light and a dark half; the rim is drawn once
//    around the union of the four leaves (a face with fill null and union: true).
{
  const k = 0.92, cx = 116, cy = 110;
  const lh = [[0, 10], [-30, -14], [-60, -44], [-58, -82], [-32, -100], [0, -84]], rh = [[0, 10], [0, -84], [32, -100], [58, -82], [60, -44], [30, -14]];
  const leaf = [...lh, ...rh.slice(2)];
  const at = (pts, deg) => rotP(pts.map(([x, y]) => [cx + x * k, cy + y * k]), deg, cx, cy);
  const D = [0, 90, 180, 270], L = D.map(d => at(leaf, d));
  const tone = { 0: [[C.gnW, C.gnL], [C.gnL, C.gn]], 270: [[C.gnW, C.gnL], [C.gnL, C.gn]], 90: [[C.gnL, C.gn], [C.gn, C.gnM]], 180: [[C.gn, C.gnM], [C.gnM, C.gnD]] };
  const S = { side: [C.gnD, C.gnDD], depth: 26 }, SS = { side: [C.gnD, C.gnDD], depth: 22 };
  const A = [cx, cy], E = [212, 206], n = [9.2, -9.2];                       // stem axis and half-width
  const faces = [
    ['Stem lit', [A, [A[0] + n[0], A[1] + n[1]], [E[0] + n[0], E[1] + n[1]], E], [C.gnL, C.gn], SS],
    ['Stem shade', [A, E, [E[0] - n[0], E[1] - n[1]], [A[0] - n[0], A[1] - n[1]]], [C.gnM, C.gnD], SS],
  ];
  for (const d of D) { faces.push(['Leaf ' + d + ' a', at(lh, d), tone[d][0], S]); faces.push(['Leaf ' + d + ' b', at(rh, d), tone[d][1], S]); }
  faces.push(['Leaves', L, null, { rim: C.gnW, rw: 8, union: true, gloss: [[140, 30, 0.3]] }]);
  await icon(B, 'Clover', 3, faces, -4, [['Heart', ngon(cx, cy, 11, 4, -90), [C.gnM, C.gnD]]]);
}

// 5. Muscle: an organic thing. ONE hand-placed outline for the whole limb (fist, forearm, elbow, a clear notch at
//    the crook, bicep peak, shoulder), then fingers and thumb as stepped faces. No drawn lines.
{
  const arm = [[58, 34], [74, 18], [128, 18], [146, 34], [148, 70], [134, 88], [118, 96], [116, 128], [120, 140], [140, 112], [170, 96], [204, 100], [228, 124], [238, 160], [236, 200], [214, 220], [120, 222], [76, 214], [52, 190], [44, 140], [46, 90], [50, 60]];
  const fg1 = [[104, 22], [128, 18], [146, 34], [147, 46], [104, 44]], fg2 = [[104, 44], [147, 46], [148, 62], [104, 64]], fg3 = [[104, 64], [148, 62], [148, 70], [134, 88], [112, 92], [104, 84]];
  const thumb = [[66, 50], [100, 42], [112, 58], [108, 78], [76, 84], [64, 70]];
  await icon(B, 'Muscle', 4, [
    ['Depth', extrude(arm, 24), [C.ylD, C.ylDD]],
    ['Arm', arm, [C.ylL, C.ylM], { rim: C.ylW, rw: 7, gloss: [[104, 18, 0.3]] }],
    ['Under', [[56, 194], [236, 184], [236, 200], [214, 220], [120, 222], [76, 214]], [C.ylM, C.ylD]],
    ['Crook', [[118, 100], [116, 128], [120, 140], [140, 112]], [C.ylM, C.ylD]],
    ['Bicep light', [[168, 108], [200, 110], [214, 128], [182, 124]], C.ylW],
  ], 0, [
    ['Finger 1', fg1, [C.ylW, C.yl]], ['Finger 2', fg2, [C.ylL, C.ylM]], ['Finger 3', fg3, [C.yl, C.ylD]],
    ['Thumb', thumb, [C.ylW, C.ylL], { rim: C.ylW, rw: 4 }],
    ['Thumb shade', [[76, 84], [108, 78], [104, 88], [80, 92]], C.ylD],
  ]);
}
// 6. Sword: a long object on a diagonal, made of joined parts in two hues.
//    Draw it UPRIGHT (axis vertical), then tilt the whole icon with rot. Joined parts reuse the same corner points
//    (the grip's lower corners are the pommel's upper corners), each part is split along the axis into a lit and
//    a shaded half, and no part of the hilt gets its own rim. Sides come from the `side` option, so they go
//    straight down after the 45 degree tilt. The gem's light is a facet of the gem's own corners, clipped to it.
{
  const bladeL = [[128, 6], [104, 34], [104, 150], [128, 150]], bladeR = [[128, 6], [152, 34], [152, 150], [128, 150]];
  const guardL = [[70, 150], [128, 150], [128, 176], [70, 176]], guardR = [[128, 150], [186, 150], [186, 176], [128, 176]];
  const gripL = [[114, 176], [128, 176], [128, 214], [114, 214]], gripR = [[128, 176], [142, 176], [142, 214], [128, 214]];
  const pomL = [[114, 214], [128, 214], [128, 248], [114, 248], [102, 232]], pomR = [[128, 214], [142, 214], [154, 232], [142, 248], [128, 248]];
  const gem = ngon(128, 163, 12, 4, -90);
  const SB = { side: [C.skD, C.skDD], depth: 22 }, SG = { side: [C.ylD, C.ylDD], depth: 22 };
  await icon(B, 'Sword', 5, [
    ['Pommel L', pomL, [C.ylL, C.ylM], SG], ['Pommel R', pomR, [C.ylM, C.ylD], SG],
    ['Grip L', gripL, [C.orL, C.or], { side: [C.orD, C.orDD], depth: 22 }], ['Grip R', gripR, [C.or, C.orD], { side: [C.orD, C.orDD], depth: 22 }],
    ['Blade L', bladeL, [C.skW, C.skL], { ...SB, gloss: [[150, 22, 0.45]] }], ['Blade R', bladeR, [C.sk, C.skM], SB],
    ['Guard L', guardL, [C.ylW, C.yl], SG], ['Guard R', guardR, [C.yl, C.ylD], SG],
    ['Gem', gem, [C.rd, C.rdD]],
  ], 45, [
    ['Gem light', fan(gem, [3, 0]), C.rdL, { in: 'Gem' }],
    ['Blade edge', [[104, 34], [128, 6], [128, 20], [112, 38]], C.wh, { in: 'Blade L' }],
  ]);
}
return B;
```

## Variants of one icon
The owner may want a second form of the same object (the clover with and without its stem: with the stem it is a
plant, without it it is the "luck" symbol, larger and centred). A variant is a frame of its own on the board, named
`<Icon> (<what differs>)`; it keeps the faces, tones and side depth of the original so the two can be swapped.

![[Dark Candy Icons - clover no stem.png]]

![[Dark Candy Icons - basket variants.png]]
`Basket` (handle side to side) and `Basket (front handle)` (owner request 2026-11-27: the handle runs front to
back, so it is seen from its end as a narrow grey slab in the middle). Same body and collar; only the handle's 3D
placement differs, which is what modelling in 3D and projecting makes cheap. Both are uploaded; the Shop sample uses the front-handle one.

## Uploaded icons
Approved icons are uploaded as Decals under your own account or group, named
`Dark Candy Icon - <Name>` (upload your own copy; ids are per creator). **An ImageLabel takes the image id**, not the decal id. Source PNGs (512 px,
transparent): `Attachments/dark-candy-icons/<Name>.png`. Keep the image / decal ids of your uploads in your own notes.

How they were exported and uploaded (repeat this for new icons):
- In Figma, clone each icon into a 320 px frame and centre its drawn content there (Shadow / Outline bounds plus
  15 px of stroke): the 256 px drawing frame clips nothing, but the outline and shadow of large icons reach
  beyond it (the magnet is 267 x 294), so capturing the drawing frame cuts them off. Capture each 320 px frame at
  scale 1.6 = 512 px.
- Centre by the union of the clone's `Outline` and `Shadow` children: the clone's own render bounds are the
  256 px frame, so centring by them leaves a lopsided icon (a crescent) off-centre. The plugin cannot `fetch` a
  local server, so each frame is captured with the screenshot tool and the saved file is copied.
- A batch goes through Rat (`rat --json asset upload --path <file> --type Decal --name "Dark Candy Icon - <Name>" --creator group:<groupId>`), one file per
  call; resolve decal → image id in Edit with `game:GetObjects("rbxassetid://" .. decalId)[1].Texture`.
- **Check that each uploaded image really loads** (`ImageLabel.IsLoaded` after a few seconds, then a capture).
  It has happened three times in 77 uploads: the front-handle basket, the paw and the cloud came back "Approved" and never loaded; uploading the same file again gave a working image
  each time. A quick check: put all new images on one temporary ScreenGui, wait, read `IsLoaded`, capture. `PreloadAsync` reported Success for the dead one,
  so it is not a sufficient check.
- An icon exported this way fills about 70-90 % of its image; give the ImageLabel little or no padding.
- **One export per icon; size it in the UI.** The 512 px image is never re-exported larger to make an icon look
  bigger (the owner asked why that was done once). The ImageLabel sits in an "IconArea" frame and takes a scale
  above 1 (`Size = UDim2.fromScale(1.3, 1.3)`, centred); a small subject whose drawn bounds are only about 200 px
  of the 256 grid needs about 1.5.
- **A variant of an approved icon** (the same tile without its badge): clone the icon, delete the parts, then
  **rebuild `Shadow`, `Outline` and `Base`** from the faces that are left (union + flatten of clones of those
  faces, copying fills / strokes / stroke weight from the old three, the Shadow 12 px lower). Those three vectors
  hold the old silhouette, so deleting only the visible parts leaves a bump in the outline where the part was.

## Shop art (an item for sale, a reward)
The same icon, plus what the references add on shop cards: two or three white four-point glints (`star4`)
overlapping the top-left edges, the object drawn larger than its card's top edge, sometimes two or three copies at
different sizes.

Worked method (2026-12-09, 16 pictures): shop art is a **composition of approved
icons**, not a new drawing.
- Clone the approved icon frames into one new frame and place each clone with `rescale` + `relativeTransform`
  (position and a small tilt). Copies of one icon at two or three sizes make a pile; a container icon (bag, chest)
  behind them makes a bigger pile.
- A row of packs is one subject drawn three times with more of it each time (one, a pile, a pile with a chest), so
  the pictures alone rank the packs. A pass that multiplies or adds to something shows that thing plus one small
  approved mark (arrow up, plus badge); the number itself stays a UI text, never drawn into the image.
- Add two or three white `star4` glints at the top-left edges. They are invisible on a white preview background:
  check them on a dark or coloured card.
- A composition is larger than the 320 px export frame: resize the frame to a square fitted to its render bounds
  before exporting at 512 px.
- Show the whole set on one board on card-coloured tiles and get the owner's yes before uploading.
- **A picture beside a small amount shows exactly that many** (owner, 2026-12-11): a reward card reading "x2" over a pile of five tokens was confusing. Draw one picture per small amount (1, 2, 3); a pile or a chest stands for an amount only when its visible items match it or the amount is too large to count.

Second round of shop art (2026-12-09, same project). What the owner's review added to the method above:
- **A container pack shows its container.** Items piled in front of a chest hid it and the pack stopped reading
  as "the big one": items go behind the top edge, at most two small ones at the bottom corners.
- **A pack row of a stat uses the game's own icon for that stat** and adds to it (a banner, two banners and a
  star), not a different object per tier.
- **A crown, hat or halo is drawn as one silhouette with the head** (same face list, same material). A crown
  drawn as its own object in another colour read as detached.
- **Export frame = a square fitted to the clone's render bounds** (set `clipsContent` after placing: a clone
  outside a clipping frame has no render bounds), exported with `figma_export_assets` at width 512.

## A game logo in this look (2026-12-10)
The icon rules applied to letters (used once).
- **Letters are hand-placed polygons**, not a font: 100 units tall, stems about 30 wide, corners cut (an O is an
  octagon), each letter one lit face with a rim, a thick side straight down in a darker hue and the black outline;
  gaps between letters are narrower than two outlines, so a word is one black mass. A counter (the hole of A, D,
  R, O) is a dark face with a black copy 16 px lower clipped into it, which reads as the hole's inner wall.
- **The word's edge is bent after the letters are laid out** (every corner's y scaled by its distance from the
  middle): the top word's top edge bulges up, the bottom word's bottom edge bulges down. Edges stay straight.
- One or two gloss bands cross the **whole word**, not each letter (a band pair per letter looked striped).
- The emblem is a clone of an approved icon (the Skull), so the logo and the HUD share one skull.
- Exported from a frame fitted to the render bounds at 1024 px on the long side (one upload).
- **Ask what the game's signature colours are before colouring** (in the one project that used this, the first
  version used the wrong signature colour and the owner corrected it).

## Not done / open
- One fresh-session test so far (the sword). Its result is in the Figma section `Sword icon v1` and still has
  the two faults; the corrected sword is example 6 (section `Icon example sword`). A second test after these
  fixes has not been run.
- Key drawn 2026-11-27 after the fixes, by the session that made the faulty sword (so not a fresh test): section
  `Key icon v1`, all gold, upright with `rot: 135` so the heavy bow sits top-left and the bit bottom-right (with 45
  the bow fell to the bottom and pushed the side off the frame). To fill the frame it rotated the upright points,
  measured the box, and mapped the fitted points back to the upright frame before `icon()` (tried once). Not yet
  reviewed by the owner.
- The examples 1-5 use `extrude()` faces with small tilts (0-10°), where the sideways drift is not visible. New
  icons should use the `side` option.
- Icons still missing that games often need: bow, share, arrows left / right / down.
- Whether the reference game's author works this way is unknown; the references look partly like 3D renders with
  an outline added (the clover), which vectors only approximate.

## Changelog
- 2026-12-12: id tables taken out of this note; the upload method stays here under "Uploaded icons";
  the logo's project details moved out of the rules; Figma Desktop Bridge line added
  to "Steps" (from the deleted Dark Candy Handoff); the review log note was deleted (history only).
- 2026-12-09: shop art has a worked method (compositions of approved icons + glints) and 16 uploaded pictures;
  all 16 loaded at first upload.
- 2026-12-07: bone hand tap pair (Up / Press) approved and uploaded; id table added. A pair of frames for one
  animation is exported with one shared offset, not each centred on its own bounds, so the parts line up.
- 2026-12-07: five zone icons approved and uploaded; id table added. A gap between parts narrower than the two
  outlines (the anchor's arms and shank) stays a see-through hole in the export: a black face was put under it.
- 2026-12-05: More Souls (three souls) picked by the owner from three readings and uploaded; loaded first time.
- 2026-12-05: event and variant set (8 icons: moons, rain, fog, snowflake, drops, plague skull) approved as drawn
  and uploaded; id table added. A round thing that must read as a ball (a moon) used a 12-gon: as an octagon
  with a tilt and a shade facet it read as a rock.
- 2026-12-03 (later): a game's theme set grew to 25 icons (Army Swords, Home (crypt), Slot Empty, Shop, Portal,
  Quest Scroll, Chest), all approved, uploaded and loaded first time. Added from the owner's reviews: the plinth,
  flat walls, goods in an opening, lids and corners, the domed lid, "offer variants", and two export notes (one
  export scaled in the UI, rebuilding the outline of a variant).
- 2026-12-03: a game's theme set (17 icons) approved and uploaded, all loaded on the first upload; id table
  and two export notes (centre by Outline / Shadow, the plugin cannot fetch localhost) added.
- 2026-11-28: set v9 approved and uploaded (12 icons, all loaded on the first upload). The cart, podium, cracked
  egg, wand and shovel changes below are confirmed by the owner.
- 2026-11-28: set v9, cart rounds 3-5 (owner, each time: the wheels "do not belong"; round 5 not yet confirmed).
  Round 3: near-black front-view wheels hanging under a hand-placed chassis. Round 4: large wheels drawn over the
  chassis (owner: a wheel cannot cover the frame that much). All of these were placed by hand in 2D, which the
  "several boxes → model in 3D and project" rule already forbids. Round 5 follows it: basket, a thin frame, four
  small wheels under the frame (the far pair darker), each held by a fork, all through one projection
  Tyres are a mid purple-grey with a light rim, not black. The owner liked the direction; round 6 only changed
  proportions (the frame was too large for the basket): the frame is now 4 px outside the basket's bottom and
  the basket is taller (`Attachments/Dark Candy Icons - cart round 6.png`).
- 2026-11-28: set v9, owner's second review (result not yet confirmed):
  - Wand: the white end cap's side was purple. Sides are drawn in face order, so the stick's side covered the
    cap's: **the part at the lower end of a tilted object is listed after the part above it**.
  - Shovel: a flat band wider than the shaft, lying across the blade, read as a loose plate. Now a socket barely
    wider than the shaft that tapers to a point on the blade, split along the axis into a lit and a shaded half.
- 2026-11-28: set v9, owner's first review: cart, podium, cracked egg and wand redrawn (result not yet confirmed
  by the owner). What was wrong and what was changed:
  - Cart: front-view wheels hung under a three-quarter basket with only black between. Now a chassis slab carries
    the wheels, and each wheel has thickness in the basket's depth direction.
  - Podium: the orange third block merged with the gold block's orange side face (a yellow's shade is orange).
    Now brown with a pale top face and a contact strip; all three boxes come from one projection.
  - Cracked egg: a yellow glow in the gap read as a yolk. Now two shell pieces that fit like a puzzle, pulled
    apart, with a black gap that reaches the outline on both sides.
  - Wand: the stick ended short of the star, so the star's side showed between them. Now the stick's top corners
    lie on the star's two lower inner edges (shared edge).
- 2026-11-28: set v9 (12 more icons) drawn; the cart redrawn once (front-view box without a side → front + side
  face, a collar that sticks out, a one-piece handle). Not reviewed, not uploaded.
- 2026-11-27: set v8 approved and uploaded (12 icons; the cloud needed a second upload).
- 2026-11-27: skull teeth redrawn (jaw part of the skull, wedges joined to the outline).
- 2026-11-27: set v8: pickaxe, rocket, cloud, skull and hourglass redrawn.
- 2026-11-27: set v8 (12 more icons) drawn; not reviewed, not uploaded.
- 2026-11-27: set v7 approved and uploaded (12 icons; the paw needed a second upload).
- 2026-11-27: home, fifth version: low three-quarter view with two walls (owner did not want a front view).
- 2026-11-27: home redrawn a third time (symmetric front view, thick overhanging roof).
- 2026-11-27: set v7: home, hammer and friends redrawn after the owner's review.
- 2026-11-27: set v7 (12 more icons) drawn; not reviewed, not uploaded.
- 2026-11-27: round-3 Basket and Basket Front Handle uploaded.
- 2026-11-27: `Basket (front handle)` variant drawn.
- 2026-11-27: basket round 3; rule changed to "model multi-box objects in 3D and project". Not uploaded yet.
- 2026-11-27: basket redrawn after the owner's review; "a box from eight corner points" rule added. The uploaded
  basket image is still the first version until the owner approves the new one.
- 2026-11-27: Basket drawn, approved and uploaded.
- 2026-11-27: all 37 icons exported and uploaded (owner go-ahead); id table and the export method added.
- 2026-11-27: set v6 approved by the owner without changes.
- 2026-11-27: set v6 (12 more icons) drawn with the `side` / `in:` helper; subjects taken from a reference pack.
- 2026-11-27: `Clover (no stem)` added as a variant (owner request); "Variants of one icon" section.
- 2026-11-27: "every part has to be seen" rule; the clover's stem redrawn through a gap; example 4 updated.
- 2026-11-27: "nothing runs along the seam" added to the joined-parts rule; the set's cursor redrawn that way.
- 2026-11-27: after the first fresh-session test (sword): joined-parts rule, details clipped to their face,
  "draw upright, tilt with rot"; helper gained `side`, `in:`, `fan`; sword added as example 6.
- 2026-11-27: created from the five review rounds of the same day; helper and examples run in Figma as written.
- 2026-12-09: second round of shop art: 12 more images in the shop table and four review lessons (container
  visible, the stat's own icon, headwear in one silhouette, export frame fitted to render bounds).

## Related
- [[UI]]
- [[Dark Candy UI Style]]: the UI look these icons belong to (surfaces, colours, text)
- [[Dark Candy UI Kit]]: where an uploaded icon is used (`Kit.ICON`)
- [[Open Cloud Tools]] (Tools topic): uploading an approved icon
