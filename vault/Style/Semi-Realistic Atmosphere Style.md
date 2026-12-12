---
type: research
area: style
status: in-progress (used by one project, paused 2026-11-24)
updated: 2026-12-12
---

# Semi-Realistic Atmosphere Style

> One of the owner's looks, not the default: the owner's current games use the classic
> stud look ([[Classic Stud Style]]). Use this note only for a project in the semi-realistic look.

## Goal
Written 2026-11-16, when the next game was planned in this look: it moves away from the owner's past style (very low-poly, saturated, aimed at young players) to "Roblox semi-realistic": still a bit plastic and simple in form, but with materials, lighting and colour that create atmosphere, to appeal to older players and all ages. The owner can't name the style precisely; the reference images define it.

One-line definition (working): **simple forms + textured materials + dark base with local light sources + restrained palette.**

## References
| Warm interior (hotel lobby) | |
|---|---|
| ![[ref-01.webp]] | ![[ref-02.webp]] |
| ![[ref-03.webp]] | ![[ref-04.webp]] |

| Cold industrial facility | |
|---|---|
| ![[ref-05.webp]] | ![[ref-06.webp]] |
| ![[ref-07.webp]] | |

| Cartoon but atmospheric (night, moon base) | |
|---|---|
| ![[ref-08.webp]] | ![[ref-09.webp]] |
| ![[ref-10.webp]] | |

### Target for the next game (owner, 2026-11-17): The Storage's forms, Pressure's light
| The Storage (warehouse): take the **forms and materials**, NOT its flat lighting | |
|---|---|
| ![[ref-storage-01.webp]] | ![[ref-storage-02.webp]] |

| Pressure (Roblox): take the **lighting** (Doors is the same family) | |
|---|---|
| ![[ref-pressure-01.webp]] | ![[ref-pressure-02.webp]] |
| ![[ref-pressure-03.webp]] | ![[ref-pressure-04.webp]] |
| ![[ref-pressure-05.webp]] | ![[ref-pressure-06.webp]] |
| ![[ref-pressure-07.webp]] | |

**The Storage (forms):** clean, smooth, slightly reflective surfaces (concrete floor with darker bands, steel columns and beams, ribbed roll-up doors in desaturated dark red), simple geometry with crisp bevels, an exposed ceiling structure (beams, trusses, strip lights). It reads "real" from proportions, material roughness and clean edges, not from texture detail. Its lighting is flat grey with high ambient and everything evenly lit, and that's what the owner doesn't want.

**Owner verdict (2026-11-17):** the scene tests [[Warehouse Pressure Test]] (enclosed) and [[Night Deck Test]] (open, pass 2 brighter) hit the wanted feeling. They're the reference presets until the game direction is chosen.

**Pressure (light):**
- **Near-black ambient.** Ceilings, far walls and corners fall into black; the player sees maybe 30–50 studs. Darkness frames every shot.
- **Every light has a visible source.** Caged bulkhead lamps, square ceiling panels, desk lamps and tripod floodlights. The fixture itself glows (Neon + Bloom) and lights only a pool around it with a fast falloff.
- **Cold key, warm/red accents.** Blue-white main light (≈ 200,225,255), against orange-red neon strips on crates, a red alarm lamp and amber bulkhead lamps in one corridor. The complementary contrast gives depth.
- **Volumetric beams** from floodlights (faked: Roblox has no volumetric lights) plus drifting particles (steam, dust) caught in the beam.
- **Light, slightly glossy blue-grey concrete floor** that catches pools and glints, so the floor reads even when the room is dark; diamond-plate strips along the walls.
- **Grading:** blue tint, slightly desaturated, more contrast, strong bloom only on the fixtures.
- Props are dark navy/grey metal (lockers, shelving, cases), so they read as silhouettes with rim highlights.

## Breakdown: why it reads as "more real"
> Unverified: inferred from screenshots. Verify in Studio and log results under "Verification log".

### 1. Lighting (biggest factor)
- **Dark base**: Ambient / OutdoorAmbient near black; most of the frame is dark, and every bright area has a visible light source.
- **Light comes from objects**: chandeliers, wall sconces, fireplace, floodlights. Each has a visible fixture (Neon / bright bulb) plus a PointLight / SpotLight with shadows.
- **Light pools and falloff**: bright circles on the floor, dark corners and ceilings → depth and layering.
- **Enclosed rooms with ceilings** (ref-01 to ref-07): no sky light, so lighting is fully controlled.
- **Post**: Bloom gives bulbs a glow; ColorCorrection unifies the tint (warm orange or cool blue); maybe light Atmosphere haze.
- Likely `LightingStyle = Realistic` (formerly Future): real-time shadows from local lights.

### 2. Materials (what turns "plastic" into "textured")
- Nearly every surface has texture: wood grain (walls, floor, furniture), carpet, brick, concrete, metal panels.
- Consistent texture scale across surfaces.
- Varied roughness: the floor in ref-05 reflects the floodlight while wood and carpet don't, so light reveals the material.
- Likely MaterialVariant (custom materials) or SurfaceAppearance (PBR maps).

### 3. Models ("detailed mid-poly", not high-poly)
- Architecture is mostly boxes, with detail from layering: wainscoting, door frames, ceiling beams, skirting — not from triangle count.
- Props have real-world proportions: chairs, candelabras, chandeliers, keys, desk lamps.
- Curved surfaces are smooth (no faceted low-poly look); edges are bevelled and catch highlights.
- High set-dressing density: bookshelves, picture frames, luggage carts, cobwebs, plants; rooms never feel empty.

### 4. Colour (restrained, desaturated)
- One dominant hue per area: hotel = brown/orange, facility = blue/grey/black.
- Low saturation, strong value contrast; saturated colour only for focal points (purple portal, red warning light, cyan screen digits, interaction prompts).
- No large blocks of Roblox-default bright red/green/blue.

### 5. Cartoon can still be atmospheric (ref-08 to ref-10)
- Cartoon shapes and UI, but still night, dark base, visible light sources, textures (woven basket, wooden crates, plank floor).
- So these principles are separate from "realistic shapes or not": **atmosphere comes mainly from lighting and materials; shape style is a separate choice.**

## Likely gaps in the owner's past games (unverified)
- Daylight, bright ambient → no contrast
- SmoothPlastic / flat colours, no texture
- Faceted low-poly shapes, saturated palette
- Open spaces, few light sources, shadows off

→ When the owner opens a past game's place, read Lighting settings, material usage and light source count via Studio MCP and compare point by point.

## Implications for 3D production
- **Architecture / large structures**: mostly Studio Parts / simple meshes + good materials (MaterialVariant); detail via layering.
- **Props**: need real proportions, smooth surfaces, PBR textures (SurfaceAppearance). Decided 2026-11-17: Claude + Blender MCP, one mesh per material, Studio materials; the reference mood is Doors ([[3D Method Evaluation]]).
- **Material library**: a consistent set (wood, carpet, brick, concrete, metal, wallpaper). Candidate sources: Roblox built-in materials + MaterialVariant; Poly Haven (CC0 textures, reachable via Blender MCP).
- **Light fixtures** are core props: chandelier, sconce, desk lamp, floodlight, built as "model + light source" units.

## Research steps
- [x] 1. Diagnose a past game: read Lighting, materials, light sources; find the main gaps (2026-11-16, see log)
- [x] 2. Test place: build a small room (walls, floor, ceiling, door); change lighting only; compare default vs dark base + local lights (2026-11-16)
- [x] 3. Add materials: same room with built-in materials + trim (2026-11-16); MaterialVariants still to try
- [ ] 4. Add props: make 3–5 realistic props with different methods (chair, candelabra, desk lamp, key); log in [[3D Method Evaluation]]
- [ ] 5. Save working lighting as presets in `Atmosphere/`; write conclusions into [[Atmosphere Workflow]] and [[3D Model Workflow]]

## Verification log
(Per step: what changed, screenshots, effect.)

### 2026-11-16: Diagnosis of an earlier low-poly game + test room (steps 1–3)
Setup: the owner's Game-Design place (Team Create), `Workspace.TestRoom` (enclosed 64×44×16 room, plain Plastic) with props copied from an earlier low-poly game of the owner's into a samples folder (Forge1, Shed, YardBench, PalletStack, DrumPlanter, SpoolTable, Bin, StreetLight; scripts/prompts/GUIs stripped). Game-Design's original Lighting is backed up in `ServerStorage.LightingBackup_Original`. Screenshots were only viewed in chat (not saved).

**That game's lighting (read from the live place):** LightingStyle Realistic + PrioritizeLightingQuality (already good), ClockTime 12, Brightness 2, **Ambient 213,254,255 (near-white cyan)**, OutdoorAmbient 128 grey, Atmosphere Color bright green, Bloom 1/24/2, SunRays weak, no ColorCorrection. Scene: 2,418 parts, 1,351 MeshParts, 1,185 SurfaceAppearances (palette textures), 0 MaterialVariants, mostly Plastic (1,374) + SmoothPlastic; 85% of parts low saturation but the saturated ones are the large/focal ones; 62 lights total, only 4 with shadows, in a 1000-stud outdoor daylight map.

| Step | Change | Result |
|------|--------|--------|
| A | That game's lighting applied to the test room | Enclosed room is lit evenly bright cyan-white everywhere; no shadows matter, walls/ceiling glow. The near-white **Ambient** cancels the room entirely. |
| B1 | Only Ambient → 0,0,0, OutdoorAmbient → 35,35,40 | Instantly moody: dark room, only the doorway sunlight and forge flames light it. Biggest single change. |
| B2 | + 6 pendant lamps (Range 24, Brightness 1.6, shadows), warm ColorCorrection, Bloom | Too bright and flat: light grey walls bounce everything; no light pools. |
| B3 | Lamps Range 16, Brightness 0.9; Exposure -0.5 | Light pools on the floor appear; starts to look like the references. |
| C1 | Built-in materials (WoodPlanks floor/ceiling, Plaster walls) in dark warm colours + layered trim (wainscot, chair rail, skirting, crown, ceiling beams, door frame) | Far too dark: dark surfaces absorb the light. |
| C2 | Lamps back to Range 20 / Brightness 1.6, + 8 wall sconces (Range 12, 1.2, shadows), Exposure +0.3 | Close to ref-01: warm wood room, sconces light the walls, beams and trim give depth. Saved as [[Warm Interior Test]]. |

**Conclusions (provisional, owner not yet reviewed):**
1. The #1 reason that game looks "kid / flat" is lighting, not models: a near-white Ambient plus noon daylight. For the new game, Ambient ≈ black and light comes from fixtures.
2. Surface colour must be planned *with* lighting: light walls + dark base = washed out; dark walls need more fixtures, including ones that light the walls (sconces).
3. Simple Part geometry + built-in materials + layered trim already gets most of the look; no special models were needed for the room itself.
4. That game's props sit fine under this lighting, but their saturated pure colours (blue gas bottle, red crate) now stand out as the most "toy-like" element → props need desaturated colours and textures, which is the remaining 3D question for [[3D Method Evaluation]].
5. Watch performance: the room uses 14 shadow-casting lights.

### 2026-11-16: Prop colour / material test
Setup: same room and Warm Interior lighting. `Workspace.PropTest` holds three copies of 5 of those props (SpoolTable, PalletStack, YardBench, Bin, DrumPlanter) side by side; PackageLinks removed from the copies. The Forge and original samples were moved 200 studs down (not deleted).

How those props are built: each prop is **one MeshPart** with Material Plastic and a **SurfaceAppearance palette texture** (ColorMap + RoughnessMap, no NormalMap). Box, pallet, crates and table are all baked into one mesh and one palette.

| Group | Change | Result |
|-------|--------|--------|
| A_Original | none | Flat bright orange wood, saturated blue/red crates, black stripes; clearly "toy" even under good lighting. |
| B_Tint | `SurfaceAppearance.Color` = 200,185,165 (multiply tint) | Barely different: slightly darker, saturation stays. Tint can't desaturate a palette. Not useful. |
| C_Material | SurfaceAppearance removed; built-in Material + desaturated colour (Wood 125,92,62; WoodPlanks; Metal 72,78,74; CorrodedMetal) | Big improvement for wood props: visible grain, muted colour, reads like ref-04's drawers. But the whole prop becomes one material/colour: the cardboard box on the pallet turns into wood, the crates lose their colour. |

**Conclusions (provisional, owner not yet reviewed):**
1. The palette-texture workflow (one mesh + one flat palette) is the prop-side cause of the toy look. Lighting can't fix it, and tinting doesn't help.
2. Built-in Roblox materials on a MeshPart already work well for single-material props, even with chunky low-poly shapes (shape style matters less than surface).
3. For the new style, props should be split **one MeshPart per material** (wood, metal, cardboard, fabric...) so each part gets its own Material / MaterialVariant and a desaturated colour, or get a real PBR SurfaceAppearance (ColorMap with texture detail + NormalMap + RoughnessMap). This changes the Blender step: the `roblox-props-blender` palette approach is for low-poly games only.
4. Next test: take one prop from that game's Blender files (e.g. PalletStack) in Blender and make both variants: (a) split by material, (b) PBR textures (e.g. Poly Haven); compare in this room. Also try MaterialVariants for a custom wood.

### 2026-11-16: Split vs PBR (PalletStack)
Done; details and asset ids in [[PalletStack Material Test]]. Both variants beat the palette version clearly. Split-by-material (Roblox Wood + Cardboard) is crisper and cheaper; baked PBR (procedural wood/cardboard + AO, 1024²) looks more grounded but softer. **Owner decision: split-by-material is the default** (liked `3_SplitMaterials` best); next is a reusable [[Material Library]]. Poly Haven was not used: the Blender MCP asset libraries are switched off, so textures were procedural.

## Related
- [[Visual Style]]
- [[Atmosphere Workflow]]
- [[Warm Interior Test]]
- [[Material Library]]
- [[3D & Gear]]: models made for this style
