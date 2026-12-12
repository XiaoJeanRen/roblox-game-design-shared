# Build patterns and review checklist

Shapes that came up repeatedly, with the helper that builds them.

## Bodies

| Look | How |
|---|---|
| Gem-cut box (every edge one chamfer) | `box(bm, c, s, bev=0.08–0.17)` |
| Octagon seen from the front (microwave, fridge door) | `axis_box(..., axis="y", big=0.15, small=0.02)` |
| Slight taper (toaster, top narrower) | `axis_box(..., axis="z", taper=0.94)` |
| Vertical-edge-only chamfer (jewellery box, base plinth) | `axis_box(..., axis="z", big=...)` |
| Bins, crucibles, tanks, bottles, cans | `revolve(bm, [(r,z),...], n=14–16, mats=[...])`; inner wall a darker colour; open tops need an inner profile down to a floor |
| Raised panel or rib on a face | thin `box` with bevel, sunk 3–6 mm into the face |
| Recess (drawer, compressor bay, side inset) | `cut()` a box, or `bmesh.ops.inset_individual` with negative depth on the face |

## Details

| Detail | How |
|---|---|
| Knob, bolt head, cap | `prism(bm, 6–8, r, a0, a1, c, axis=..., bev=...)` |
| Hand wheel | thin prism + small boxes around the rim |
| Gauge | bezel prism, face prism, tick boxes, needle `box` |
| Hose, pipe, cable, coil | `sweep(bm, chamfer(points, r*3))` or `sweep(bm, catmull(ctrl))`; nozzle = prism frustum at the end |
| Coiled cable | parametric superellipse oval per turn, advancing along the axis; leads leave from the first and last turn |
| Serpentine condenser | zig-zag points → `chamfer` → one `sweep`; brackets under it, clamps over it, bolts on clamps |
| Fan grille | outer + inner ring tubes (`prism` with `r_in`) + spokes (`box` along radius) |
| Slots, vents, sockets, U openings | `cut(obj, lambda cb: ..., "Hole")`. Cut only an object that is ONE solid: the exact boolean on an object holding several overlapping shapes silently deleted some (a torch neck vanished and the head floated). Put the part to cut in its own object |
| Feet | `foot(bm, x, y, w, d, h)` (tapered) |
| Wire basket / grid walls | bars per wall plane, but **frames and corner posts as seamless sweeps**: closed loops start mid-edge (`[mid, c1, c2, c3, c0, mid]`, `caps=False`), corner posts along the true corner edge with the square section turned to the diagonal. Per-wall frame bars leave gaps at corners. Give the floor a real grid, not a few bars |
| Round shroud / collar with windows | top and bottom rings + curved posts (arc segments at the rings' radii, a hair inside, overlapping both rings). Flat boxes on a round ring stick out at their corners |
| Square-tube rack / frame | axis boxes, not sweeps: posts slightly thicker than rails and running past every rail end; rails end at the post centre line. Every bar ends in a post (a bar between two cylinders that touches nothing floats). Check with `floating_islands(obj)` and `coplanar_report()` (now also inside one object) |
| Caster wheel | kingpin → fork top plate (5 cm above the tyre) → two fork arms with a visible gap to the hub → axle through arms and hub → nuts outside the arms. A wheel touching the frame looks glued on |
| Pull-pin ring | `torus` |
| Wear, dents (cans) | build the clean mesh, then move vertices with a gaussian dent function; shade smooth with sharp angle ~35° |

Colour-by-face inside one object: `revolve(..., mats=[...])`, or append a second
material and set `material_index` on selected faces. `cut()` transfers the cutter
material onto the new hole faces.

## Owner's review checklist (check before showing)

- [ ] Every view compared with its reference image (front, back, both sides, top).
- [ ] No part pokes out of another at joints (pipes are single sweeps).
- [ ] Nothing floats: every part touches its support.
- [ ] `coplanar_report()` is empty.
- [ ] Frames, doors and panels stay inside the body outline.
- [ ] No structural part without a purpose; fixings sit where they would in reality.
- [ ] Holes and vents are geometry, and darker than the surface around them.
- [ ] Repeated details reduced to what reads at game distance.
- [ ] Triangles reasonable (props so far: 270–1,800).
- [ ] Front faces −Y and you said so.
