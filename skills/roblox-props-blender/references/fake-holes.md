# Turning painted holes into geometry

Generated textures paint vents, grilles, sockets and slots as dark shapes. With a
palette texture those shapes vanish, and even with a normal texture they blur at
Roblox's 1024 cap. Make them geometry instead.

## 0. Check whether the geometry already exists

Look at the part in edit mode or list its front-facing faces by depth. If there
are faces a few millimetres *behind* the main surface inside the hole outline,
the recess is already modelled and was only painted the same colour as the face.
Then:

- select faces whose centre lies behind the surface plane, inside the outline,
  with normals that are either sideways (walls) or facing outwards (bottoms);
- give them `Pal_Hole`;
- make the surrounding plate visibly lighter than the hole (charcoal or
  mid-grey). Black on black reads as nothing.

Do not cut new holes on top of existing recesses. You get slivers and doubled
walls.

## 1. Find hole positions from the old texture

1. Classify hole pixels on the old texture at working resolution (2048 is
   enough). A hole is clearly darker than its neighbourhood: `lum / box_mean(lum,
   r=16) < ~0.7`, plus an absolute darkness limit, plus an opening (erode, then
   dilate) to drop thin streaks.
2. Rasterise every face into UV space once (`fid[y, x] = face index`) so each
   texel knows its face.
3. Keep only hole texels on the target part's faces, then label connected
   components in UV space.
4. For each component, map a sample of its texels to 3D with the barycentric
   coordinates of the UV triangle that contains them. Fit the centre, the
   average normal and the in-plane principal axes (eigenvectors of the
   covariance), giving length and width.
5. Drop junk: tiny components, and anything much smaller or thinner than the
   typical hole.

Grime blobs and real holes cannot be separated reliably by darkness alone.
Restrict detection to the parts that really have holes, and accept a component
only if it fits the expected pattern.

## 2. Regularise patterns

Generated detail is uneven. If the holes form a ring (a fan grille):

- fit a circle to the centres (least squares in the plane spanned by two
  in-plane axes);
- count the slots, and check that the angular gaps are about 360/N;
- recover the phase as `angle(mean(exp(i*N*theta))) / N`;
- place N slots evenly, with the mean length and width, the long axis radial,
  and the centres projected onto the mean surface plane.

Rows of vents get the same treatment along a line. Sockets are better built from
proportions of the socket face (two vertical slots plus a ground hole) than
copied from noisy blobs.

## 3. Cut

- Each cutter is a box (or prism) from about 1 cm outside the surface to about
  1.2 cm inside, built in the part's local space; set the cutter's
  `matrix_world` to the part's. Put all cutters for a part in one object with
  one `Pal_Hole` material.
- Add `Pal_Hole` to the part's material slots. Add a Boolean modifier with
  DIFFERENCE, solver EXACT and `material_mode = "TRANSFER"`, then apply it.
- The target must be closed. Check `e.is_boundary` and `e.is_manifold`; if there
  are open edges, run `bmesh.ops.holes_fill` first. On an open mesh the boolean
  quietly produces paper-thin outlines instead of holes.
- Back up each part (`<Part>_orig` in a hidden backup collection) before
  applying, so a bad cut can be undone by swapping the mesh data back.

## 4. Check the result, and do not over-fix

- `look` straight on and at 30–45° to the part.
- Count the faces that ended up with `Pal_Hole`. Boolean TRANSFER is usually
  right. If you post-process "faces inside the cutter" with a nearest-surface
  test, large triangles on the outer surface get caught too: their centres can
  sit close to a cutter wall. If you must post-process, filter by area (a slot
  bottom is a few cm²; anything much larger is the outer surface) and by normal.
- Delete the cutter objects when you are done, so they never reach the export.
