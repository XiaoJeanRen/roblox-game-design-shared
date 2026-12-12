---
type: style
status: rules from the first test scene, owner-reviewed 2026-11-24
updated: 2026-11-24
---

# Classic Stud Style

How to build scenes, buildings and props in the "Roblox classic" stud look (bright, blocky, stud-textured), so an AI
can build them fast and correctly. Lighting for this look: [[Classic Stud Daylight]]. References:
`Attachments/style-ref/classic-ref-01..11.webp` (other games' screenshots: hubs, stalls, crates, cliffs, temples, a giant tree).

![[classic-test-2026-11-24.jpg]]

## Materials
- Four MaterialVariants, all on base **Plastic**, grey colour maps made to be tinted with `Part.Color`:
  | Variant | Look | StudsPerTile | Used for |
  |---|---|---|---|
  | **Studs** | raised studs | 1 | grass, floors, plateau tops, leaves, roofs, signs, big monsters / animals |
  | **Inlet** | square holes | 1 | dirt cliffs, rock, stone, tree bark, big walls |
  | **Universal** | holes + studs mixed | 2 | wood: fences, posts, counters, frames, small props |
  | **Weld** | X-brace panel | 2 | crates, doors, machines |
- Source in the owner's sandbox place **UI and Classic Design** `MaterialService`, samples in `Workspace.Studs`.
  Copy the four (plus any `Weld<N>`) into a new game's MaterialService.
- **StudsPerTile is per variant, not per part.** When a pattern must fit an object once (one X per crate face), add a
  copy of the variant with StudsPerTile = that size: `Weld4` for 4-stud crates, `Weld8` for 8-stud crates.
- Studs do **not** have to line up: sizes need not be whole studs, and studs cut at an edge are normal in the
  reference games. Don't snap everything to integers.

## Build method (hybrid, owner choice 2026-11-24)
- **Parts** for terrain, cliffs, floors, buildings, stalls, fences, crates, trees, rocks, scatter: built by script with
  [[#ClassicKit]]. Fast, editable, native.
- **CSG built by script in Studio** for curved / cut architecture (arches, round walls and towers, curved paths,
  window and door openings): [[#ClassicCSG (curved pieces built in Studio)]]. Every size comes from parameters, so a
  layout change is a re-run, never a re-upload.
- **MeshParts** only for fixed-shape, reusable pieces (animals / monsters, statues, decorations) (tested
  2026-11-25, see below; giant faceted rocks looked worse than Part piles): one mesh per material
  (Blender, [[3D Model Workflow]] in the 3D topic), then the same variants + `Color` in Studio.
- **Upload pieces, never layouts** (owner rule 2026-11-25): a mesh that bakes in a layout (a whole path, a whole
  tower, a set of coloured bricks) must be rebuilt and re-uploaded whenever the map changes. Uploaded meshes are
  single reusable pieces; placement, size and per-brick colour live in Studio code.
- On a MeshPart, a MaterialVariant ignores the mesh UVs: studs stay 1 stud at any mesh size and follow the part's
  rotation, exactly like a Part, so meshes need no UV work. Verified 2026-11-25 on EditableMesh parts and on an
  uploaded Blender FBX (a 4×4×4 mesh cube matched a 4×4×4 Part stud for stud; a box with scrambled, rotated UVs still
  showed straight 1-stud studs). The texture is projected along the part's axes, so studs on slopes and faceted
  faces get skewed / stretched, like on a WedgePart; keep big readable faces axis-aligned.

### Blender meshes in this style
- Model in Blender from chamfered boxes (`axis_box` in the props skill's helpers), **one object per colour**, all with
  the same stud variant. Coloured details (stripes, patches, hooves) are separate, slightly larger shells around the
  body (+0.04 to +0.08 per side), never painted.
- Name each object `<Coll>_<Name>__<Variant>__<RRGGBB>` (e.g. `BlockZebra_Body__Studs__EBEBEB`). After
  `insert_asset`, `K.prepMesh(model, bottomCentre)` removes PackageLinks, anchors, unwelds, removes the import yaw
  (front -Z), puts the bottom centre at the given point, renames parts to `<Name>` and sets MaterialVariant + Color
  from the name. No manual material work.
- Export as in [[3D Model Workflow]] (`global_scale=0.01, axis_forward="-Z", axis_up="Y"`): 1 Blender unit = 1 stud.
- Pilot findings 2026-12-02 (one creature, see [[Classic Rigged Models]] "Plate meshes from Blender"): vertex
  colours work together with a MaterialVariant, so one mesh can hold every colour instead of one object per
  colour; a SurfaceAppearance ignored them. Object rotation is baked on import, so a turned group of plates is
  exported in its own frame and turned back in Studio to keep its studs straight.
- Animal test (2026-11-25, `Workspace.BlockZebraMesh / BlockZebraParts / BlockZebraAuto`): the same blocky zebra as
  2 MeshParts (~1,100 tris) and as 229 Parts looked the same in Studio. **Animals and other rotated, many-piece
  organic shapes: use Blender meshes** (2 instances instead of 229, no Z-fight bookkeeping on rotated rings, edit
  in one script). Keep Parts for terrain and architecture.
- Scene test (2026-11-25, `Workspace.SceneMesaV1 / SceneMesa / SceneCurves`, near z -870):
  - **Curves: use meshes.** A semicircle arch, a dome on a drum, a barrel roof and an S-curved path all read as
    classic with Studs / Inlet; Parts can't make these shapes. Studs stay in an axis-aligned grid (they don't follow
    a path's curve) and show seams where curved faces change direction; both look acceptable.
  - **Big organic rocks: keep Parts.** A faceted low-poly rock mesa (one mesh, 26 studs wide) read as a smooth blob
    covered in a dense, even stud grid; splitting its facets into two tones only showed triangles. The Part rock
    pile reads as separate chunky stones with their own edges and shades, which is the classic look. A mesh rock
    only makes sense small (boulder scatter) or where the shape must be smooth.

### ClassicCSG (curved pieces built in Studio)
File: `Style/ClassicCSG.luau` (this vault), Studio copy `ServerStorage.ClassicCSG`. Use from MCP execute_luau:
`local M = require(game.ServerStorage.ClassicCSG:Clone())`, then call builders with `(parent, cf, options)`.
- Builders: `M.arch` (semicircle of voussoirs + Part legs), `M.roundWall` (curved wall or full tower, brick bond,
  optional `merlons`), `M.path` (turtle steps `{"S", length}`, `{"L"/"R", radius, degrees}`, alternating slabs,
  optional kerbs), `M.barrelRoof` (a round wall on its side, tiles bonded; `span`, `length`, `tile`, `row`;
  `gable = true` closes both ends with semicircular brick walls set 0.5 in from the roof ends: inner bricks are
  Parts, edge bricks are `GeometryService:IntersectAsync(box, {cylinder})` with radius span / 2 + 0.05 so they bite
  into the roof instead of sharing its inner surface),
  `M.dome` (`cf` = sphere centre; latitude bands, blocks per band shrink toward the top, odd bands shifted half a
  block, one cap piece; `checker`), `M.sector` (one ring-sector brick, the base of the ring pieces). Straight
  pieces are Parts.
- Default tones per piece: stone C4BEAE / 99937F, roof D4503F / 8F3226, dome 5A8CE6 / 2E55A8. Pairs closer in
  value than these (e.g. 4073D9 / 3360BF) disappear in daylight.
- How it works: each brick shape is one CSG subtract (cylinder minus inner cylinder minus two half-plane boxes),
  cached as a template; every other brick of the same shape is a clone, placed and coloured on its own. A gate scene
  (2 towers, arch, 2 wall arcs, kerbed S path) = 158 parts from only 9 CSG ops, built in ~0.2 s. Rebuilding a piece
  with new numbers takes ~0.03 s.
- Verified 2026-11-25 (`Workspace.ClassicCSGTest`, near (20, 0, -1016)):
  - MaterialVariant (Inlet / Studs) works on UnionOperations: studs project like on a Part, follow each brick's
    rotation, and curved faces read smooth (better than faceted meshes).
  - A union of a red Inlet part and a blue Studs part with `UsePartColor = false` keeps both colours and both
    variants.
  - Each brick is its own instance, so tones alternate per brick in code (no proud / overlap trick needed; bricks
    only touch edge to edge, no overlapping coplanar faces).
- Keep sector spans under 180° (the two half-plane cuts assume it). Dome on a tower (r 4.8, 4 bands) + barrel roof
  over a Part hut: 7 CSG ops, 97 clones, 0.12 s.

![[classic-csg-2026-11-25.jpg]]
![[classic-csg-gable-2026-11-25.jpg]]

### ClassicCurves (Blender generator, superseded for layouts)
Superseded 2026-11-25 by ClassicCSG for anything that is part of a map layout (it bakes the layout into an
uploaded mesh). Keep only for one-off fixed pieces; its shape maths was ported to ClassicCSG.
File: `Style/ClassicCurves.py` (this vault). Run in Blender through Blender MCP:
`exec(open(r"<vault>\Style\ClassicCurves.py").read())`, then
`k = CurveKit("Gate")` (collection name without `_`), call builders, `k.done()`, `export_fbx("Gate", path)`.
- Builders: `arch` (semicircle + legs, optional `split` along the depth), `barrel_roof`, `dome` (bands × lon blocks,
  checker), `round_wall` (curved wall or full tower, brick bond, optional `merlons`), `path` (Catmull-Rom smoothed
  control points, alternating slabs, optional kerbs). All take `at=(x, y, z)`, `rot` (degrees about Z) and
  `tones=[(variant, "RRGGBB"), ...]`.
- Same lesson as the rocks: **everything is built from separate blocks in alternating tones** (later tones stand
  0.06 proud and overlap their neighbours by 0.04), so pieces read as stones / tiles / slabs, never one smooth
  shell, and no seam is edge to edge (no cracks, no coplanar faces).
- Keep the two tones clearly apart in value: the first stone pair (C8C2B2 / B2AC9C) washed out under daylight;
  C4BEAE / 99937F reads.
- Output objects follow the naming rule above, so `K.prepMesh` sets materials in Studio. Straight parts next to the
  curves (huts, walls, floors) stay Parts from ClassicKit.
- Demo: `<tests>\Claude\build_curve_demo.py` → asset ClassicCurvesDemo (group upload),
  `Workspace.ClassicCurvesDemo` (+ a ClassicKit Part hut under the roof).

![[classic-curves-2026-11-25.jpg]]

## Composition
- **Bowl layout**: flat, walkable floor; high cliffs or walls around it; a landmark at the far end (giant tree, temple,
  cave mouth, portal). The open side faces the spawn / camera.
- **Two-tone checker everywhere**: floors and cliff faces in two close shades of one colour, 8-16 stud squares.
- **Cliffs**: dirt (Inlet) body with a grass (Studs) cap that drips down 0.5-1.5 blocks per column in half-block steps;
  the grass sticks out 1 stud. Taller back tier behind the first. Recipe and colours: [[Classic Stud Daylight]].
- **Paths** in a contrasting checker (sand on grass), lined with fences.
- **Scatter** on open floor: rock clusters at cliff bases, flowers in patches of ~5, grass tufts spread thinly; keep
  them off paths, out from under trees and away from buildings.

## Detail (simple shapes, never plain)
Detail comes from layering, not from fine geometry:
- **Frames and trims**: crate = inset X-body + 12 darker edge beams; walls and counters get planks, top overhangs, trims.
- **Edges that hang**: awning valance with scallops under a striped roof; grass drips over dirt.
- **2-3 shades per material**: dark low / mid / light high on canopies; darker frames than bodies; random small colour
  variation between copies (crates, rocks).
- **Break symmetry**: slight random yaw on crates and stacked blocks; canopy blocks of different sizes, offsets and yaws;
  pine layers alternate 0° / 45°.
- **Small accents**: fruit on a counter, a sign board, lanterns, crystals, flowers. Neon only for magic / glow accents.
- Trees: 3 root blocks, a 3-segment tapering trunk, 2 branches, a canopy of a main block + ~7 smaller blocks.
- Rock cluster: 1 big + 1-3 medium sunk into it + 3-6 small pebbles around, 4 close shades, sunk 25-40% into the
  ground, tilts within ±8°.

## Buildings
![[classic-buildings-2026-11-24.jpg]]
Art direction first (owner feedback 2026-11-24: a bright yellow / white box "didn't belong" next to the palace and
"didn't read as a shop"):
- **One palette per zone, shared by every building in it** (`K.Themes.<zone>`): body ~60% (light), accent ~30%
  (one strong hue: roofs, awnings, shutters, signs), trim ~10% (gold / white: bands, frames, finials). High-chroma
  colours only in small doses (goods, flowers). A building that brings its own palette looks pasted in.
- **Function must read at a glance** through signifiers, not labels alone. Shop: open storefront with a dark
  interior, shelves of goods, a counter, a striped awning, a framed sign with text and an icon, goods outside (crates,
  barrels). Portal: raised dais with a carpet leading in, a glowing field with a nested neon vortex, a light and
  sparkles, a destination plate with text, a gem crown, braziers with neon flames, floating crystals. Each building
  type gets its own set.
- **Themed and magic at once**: a portal or other special piece keeps the zone frame (marble, gold, royal blue) and
  adds ONE magic colour (glow) used on every glowing bit: field, vortex, gem, flames, crystals.
- **Silhouette**: pitched roof (WedgeParts) with ridge / eave trims, plus one vertical feature (tower, chimney, dome,
  finial). Flat stacked slabs read as boxes.
- **Focal point at the entrance**: most detail and the brightest accents around the door / storefront; sides quieter.
- Windows get a stepped top, mullions, sill, and on homes / shops shutters and a flower box.

![[classic-shop-2026-11-24.jpg]]
![[classic-portal-2026-11-24.jpg]]

- **Stack every wall in layers**: plinth (wider, darker) → body → thin trim band partway up → cornice (wider) →
  top band, merlons on top. Each layer differs in width so its faces never line up with the next.
- **Pillars** in front of long walls at a fixed rhythm (~15 studs): base, step, shaft, capital, cap; taller than the wall.
  Fill bays alternately with banners and windows so the wall never reads as a flat sheet.
- **Openings are faked in layers**, never cut: windows = dark panel + four frame bars standing proud + top step + sill
  (+ mullions on houses); doors = dark recess + inset door or a warm Neon glow inset, with jambs and a lintel.
- **Trim colour** (white / gold) on corners, bands, frames and sills; body colour on the wall.
- **Value contrast**: a white building needs a darker ground (stone grey), not a white floor.
- **Enclose plazas** the same way as outdoor bowls: cliffs on the sides, a taller tier behind the main wall.
- Magic accents: Glass fields (Transparency ~0.25) and Neon gems on portals; lanterns with a Neon core + PointLight.

## Zones
![[classic-storm-2026-11-24.jpg]]
A zone = theme palette + signature props + one landmark. First non-grass zone: **storm** (ref 7), *not yet reviewed
by the owner*.
- **Palette**: a cool, darker base (stone 70-140 grey-blue) in two-tone checker; **one glow colour** for every
  magic element (cracks, crystals, flames, bolt); **one warm counter-accent** in small doses (orange floating rocks).
  Pale, low-contrast stone looked washed out under the daylight preset; keep the base clearly darker than the caps.
- **Signature props** repeat across the zone so it reads at once: glowing floor cracks spreading from the landmark,
  crystal clusters (glass shafts + neon cores + pointed tips), bare dead trees, floating rocks, torches along the path.
- **Landmark** (cave mouth, temple, giant tree) at the back centre, wide enough to own the view (about 1/3 of the back
  wall). A small landmark read as just another prop.
- **Path** of a different material (wood planks) from the front to the landmark, lined with lights.
- **Tree landmarks spread wide**: long, flat branches (~65° from vertical, two segments) visible under a canopy of
  several leaf clusters plus a crown; steep short branches hid inside the leaves and the tree read tall and thin.
  Give it a front door with a stone arch, a neon rune, glowing vines hanging from every cluster, hanging lanterns
  and firefly particles (second zone, **forest**, ref 10, *not yet reviewed*).

![[classic-forest-2026-11-25.jpg]]
- Third zone, **scifi** (ref 11, v2 after owner feedback, *not yet re-reviewed*). v1 (purple blocks, stacked
  cylinders, wide neon bars, saturated colours) was rejected as "simple part stacking with no tech feel". What makes
  a theme read is its **genre language**, not its colours. Hard-surface sci-fi language:
  - **Chamfered silhouettes** (`K.chamferBox`: 45° vertical edges from WedgeParts), stacked in set-back layers
    (base → hull → upper hull → tower), plus fins and pods.
  - **Armour panels** proud of the hull with gaps, a **thin neon seam** recessed in each gap; neon only as thin lines
    and small emitters, never as big areas.
  - **Palette**: dark gunmetal / slate base, light grey armour panels, near-black trim; saturation only in the glow
    (one colour) and tiny indicators (red beacon, button lights). Purple stays in the natural rock only.
  - **Greebles** that explain function: vents with slats, pipes, antenna mast + red beacon, dish, control panel with
    screen and buttons, sliding door with a hex frame, **hazard stripes** at thresholds, a glass visor.
  - Round machines (saucers) are built the same way: segmented rim plates with running lights, stepped decks,
    a ring of window ports, glass cockpit with a seat inside, engine nozzles + glowing core underneath, landing legs.
  - **Never borrow props from another theme**: medieval lanterns in the sci-fi zone broke it; it uses
    `K.techLight` (chamfered post, neon strip, glowing head).
  - Round shapes use `Shape = Cylinder / Ball` parts with the same materials.
  - Daylight washes dark sci-fi colours out; a game would switch to a dusk / night Lighting preset in this zone
    (*idea, not tested*).

![[classic-scifi-2026-11-25.jpg]]
![[classic-saucer-2026-11-25.jpg]]
- Water (waterfall): vertical stripes of two light blues on the wall, a white spill lip, a stone-rimmed glass pool
  with foam blocks and mist particles.
- **Rock landmarks are piles, not boxes**: a hidden core block plus rotated blocks in two tones (shoulders, crown,
  peaks) with lighter cap slabs on top. A single box behind an opening read as a building, not a cave.
- **Glowing floor cracks**: the owner prefers a flat image (white crack on transparent, tinted with `ImageColor3`,
  `LightInfluence 0`, `Brightness` > 1 so it glows) over Parts. No such image exists yet (Creator Store had none in
  white; Codex is unavailable), so `K.crack` still builds them from Neon parts until an image is made or provided.

## Construction rules (checked by script)
- **Every attached piece overlaps what it hangs on by at least 0.1 stud**, never just touching and never edge-on-edge.
  Trunks run up into canopies, branches start inside the trunk and end inside the canopy, leaf blocks overlap the main
  canopy by ≥ 35% of their size, posts reach into the roof. Pieces meant to lie loose (pebbles) get attribute `Loose`.
- **No Z-fighting**: two overlapping parts never share a face plane facing the same way. Offset ≥ 0.1 stud, make one
  part thinner, or rotate it. Grass bumps at wall corners collide: drop the bump on corner columns.
- **Front of every model is -Z** (the part's LookVector). Signs, text and counters face the front; supports go behind.
- **Mount on the real surface**: a door, window, sign, waterfall or anything else fixed to a host is placed from
  that host face's actual position and rotation, and sinks into it by 0.1. Hosts that carry mounted pieces are
  never randomly rotated (a 7° trunk twist made a door half sink, half float), and nothing is placed at a guessed
  offset from a wall (a 1-stud "clearance" left a waterfall and its pool standing off the cliff). The scans can't see
  gaps between separate models, so check mounted pieces in a close-up screenshot.
- **Covered structures**: each post is measured to the roof underside at its own position (a sloped roof needs
  different post heights).
- **Rows of identical small pieces** (arch tokens, chevrons): neighbours alternate their depth by ≥ 0.05 on both
  front and back, or their faces line up exactly.
- **Randomly generated repeats** (crack segments, scatter) must vary their own sizes and offsets a little (thickness,
  width, height, a forced minimum bend) or two of them will sooner or later share a plane.
- After every build run both checks (`K.zfightScan(model)`, `K.attachScan(model.Props)`) and fix until both are 0.

## ClassicKit
Script library of the builders above. Master copy: `ServerStorage.ClassicKit` (ModuleScript) in **UI and Classic
Design**; file copy: `Style/ClassicKit.luau`. Test scene builder: `ServerStorage.ClassicTestScene` /
`Style/ClassicTestScene.luau` (builds `Workspace.ClassicTest`, ~1,470 parts).
- Load in Studio (MCP execute_luau): `local K = loadstring(game.ServerStorage.ClassicKit.Source)()`. Edit-mode
  `require` caches old copies; `loadstring` always gets the current source.
- Functions: `part`, `group`, `checkerFloor`, `cliffWall`, `blockTree` (round / `"pine"`), `crate`, `fence`, `stall`,
  `rock`, `flower`, `grassTuft`, `pillar`, `banner`, `palaceWall`, `building` (plain house, superseded by `shop`),
  `shop`, `awning`, `archWindow`, `wallLamp`, `barrel`, `rod`, `portal`, `lantern`, `crack`, `crystalCluster`,
  `deadTree`, `floatRock`, `torch`, `caveMouth`, `leafCluster`, `vine`, `hangingLantern`, `giantTree`, `mushroom`,
  `mushroomPatch`, `waterfall`, `chamferBox`, `hazard`, `greebles`, `techLight`, `scifiGate`, `saucer`,
  `crystalTree`, `neonLine`, `zfightScan`, `attachScan`, `prepMesh` (inserted Blender model → ready, see
  [[#Blender meshes in this style]])
  (`lantern` takes an optional colour). Palettes in `K.Palette`, zone themes in `K.Themes` (`palace`, `storm`,
  `forest`, `scifi`). Zone scenes: `ClassicForestScene`, `ClassicScifiScene` (build `Workspace.ClassicForest`,
  `Workspace.ClassicScifi`).
- Second test scene: `ServerStorage.ClassicBuildingsScene` / `Style/ClassicBuildingsScene.luau` (builds
  `Workspace.ClassicBuildings`, ~800 parts). Third: `ClassicStormScene` (builds `Workspace.ClassicStorm`).
- `attachScan` flags overlaps under 0.05 stud (half the 0.1 rule), so exact 0.1 overlaps pass.
- Still a test version (not in `ReusableRobloxSystems`). Extend it rather than hand-placing parts, so new pieces
  follow the rules automatically.

## Not done yet
- Curved pieces: more `ClassicCSG` shapes when needed (pointed arch, window /
  door openings, spiral stair, curved bridge); then merge ClassicCSG into ClassicKit. Play-mode performance with
  many unions is not measured yet.
- Glowing crack image. Owner approved the palace shop and portal (2026-11-24) and the forest after the door /
  waterfall fixes (2026-11-25); storm and scifi await review.

## Changelog
- 2026-11-24: first rules from 11 reference screenshots and the `ClassicTest` scene (owner feedback over three rounds:
  stall posts, crate detail, tree detail, Z-fighting, connections, rocks and scatter).
- 2026-11-24: buildings section and builders (palace wall, pillars, banners, house, portal, lanterns) from refs 5, 9, 10.
- 2026-11-24: art-direction rules (zone palette, function signifiers, silhouette, focal point) after the owner found the
  first house off-theme; `shop` replaces it.
- 2026-11-24: themed portal v2 (approved); Zones section and storm zone builders (ref 7).
- 2026-11-25: cave rebuilt as a rock pile; cracks as images paused (no image source); forest zone with giant tree,
  vines, mushrooms, waterfall (ref 10); mounting rule after the door / waterfall gaps; scifi zone (ref 11).
- 2026-11-25: scifi v1 rejected; v2 rebuilt with a hard-surface language (chamfers, panels + neon seams, greebles,
  hazard stripes, gunmetal palette); "genre language" rule added.
- 2026-11-25: Blender tests: mesh stud finding verified on an uploaded FBX; blocky zebra mesh vs Parts (meshes for
  animals); naming convention + `K.prepMesh`. Files: `<tests>\Claude\StudMeshTest.blend`,
  `build_blockzebra.py`; assets StudMeshTest, BlockZebra (group uploads).
- 2026-11-25: scene tests: curved meshes good, big faceted rock mesh worse than Part piles (`build_scene_tests.py`;
  assets SceneMesa, SceneCurves).
- 2026-11-25: `ClassicCurves.py` generator (arch, barrel roof, dome, round wall / tower, path) with block tones.
- 2026-11-25: owner rule "upload pieces, never layouts"; `ClassicCSG.luau` (Studio CSG arch / round wall / path,
  cached brick templates + clones) replaces ClassicCurves for map layouts. Same day: `M.barrelRoof` (+ `gable`), `M.dome`.

## Related
- [[Visual Style]]
- [[Classic Stud Daylight]]
- [[Classic Rigged Models]]
- [[Material Library]]
- [[3D Model Workflow]] (3D topic)
