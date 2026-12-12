---
type: reference
area: materials
status: built 2026-11-16 (621 variants in the original owner's group asset-library place)
updated: 2026-11-24
---

# Material Library

One reusable set of surfaces (MaterialVariants + built-in materials) for every project, used by both the environment
and split-by-material props ([[3D Model Workflow]]). Lives in the group's asset-library place, copied per game.

## Rules
- **Where:** the original owner's group asset-library place (not shared; rebuild the library in your own place from the sources below), `MaterialService.MaterialLibrary/<Category>/<Variant>`,
  each variant with attributes `Source` (pack + asset id) and `Category`. Display: `Workspace.MaterialLibrary_Display`.
- **Using it in a game:** copy only the needed variants (or one category folder) into the game's MaterialService; a part
  uses `Material = <BaseMaterial>` + `MaterialVariant = <Name>`; tint with `Color`. Never copy all of it.
- **Source priority:** Roblox-made packs → good community packs with a clear source → Studio Material Generator only
  as a last resort (owner, 2026-11-16: below good Toolbox materials). No procedurally code-made textures (owner).
- **Licence:** community packs often re-upload textures from elsewhere; skip anything that looks lifted from a
  commercial game (e.g. `HLA_*` = Half-Life: Alyx). Record the source pack for every entry.
- **Adding more:** Roblox_Studio MCP `insert_asset` into a ServerStorage quarantine folder → scan for scripts → filter
  → clone into `MaterialLibrary/<Category>` with `Source` / `Category` → delete the import folder → add display tiles.
  Never put whole packs into a game's MaterialService (hundreds of variants, name clashes, memory).
- Packs often attach variants to unrelated base materials (Wallpaper on Wood): a part must use that exact base +
  variant name. Their colour maps are light and neutral, made to be tinted; untinted they look washed out.
- Generator: `StudsPerTile` defaults to 10 (too big for props / interiors): set it per material; fix colour with
  `Color`, not by re-prompting ("subtle / muted" prompts are unreliable). Good for large patterned surfaces.

## Background
- **PBR** (Physically Based Rendering) is not a material; it is the method of describing a surface with several maps so light reacts realistically: Color (albedo), Normal (small bumps), Roughness (shiny vs matte), Metalness. Roblox's built-in materials are already PBR; MaterialVariant and SurfaceAppearance use the same four maps.
- **MaterialVariant** (in `MaterialService`): a custom version of a base material (e.g. a custom "Wood"), tiled by `StudsPerTile`, applied by setting a part's `Material` + `MaterialVariant`. Can also override a base material for the whole place.
- **SurfaceAppearance**: a texture set mapped by the mesh UVs, unique to one mesh (what the PBR pallet used). Not the library's job.

## Evaluation criteria
- Tiles without visible seams/repeats at 4–8 studs per tile
- Neutral or low-saturation base colour so `Color` can tint it
- Reads well under [[Warm Interior Test]] lighting and in daylight
- Consistent texel density / grain size across the set
- Licence / terms allow use in a commercial game

## History: tests that built the library (2026-11-16)
Records only; the rules above are drawn from them. Test boards (`Workspace.MaterialPicker`) were in the Game-Design sandbox.

### Material Generator test (2026-11-16)
How it works (via Roblox Studio MCP `generate_material`, args: `materialId` = name, `baseMaterial`, `materialPattern` Regular/Organic, `materialDescription`; run with `async: true` and `wait_job_finished`): each call takes well under a minute and creates **4 alternative MaterialVariants** (`Name`, `Name1`, `Name2`, `Name3`) in `MaterialService.AssistantMaterials.Material: <Name>`, each with its own texture assets. Default StudsPerTile is 10, which is too big for props and interiors; set it per material. `Part.Color` multiplies the texture, so tint with it rather than regenerating.

Applied in Game-Design: room floor and upper walls, plus pallet `5_Generated` in `Workspace.PropTest.PalletRow` (same split mesh as `3_SplitMaterials`).

| Name | Base / pattern | Prompt (short) | StudsPerTile | Tint used | Result |
|------|----------------|----------------|--------------|-----------|--------|
| `Wood_PalletPine` | Wood / Organic | rough sawn pale pine pallet board, knots, matte | 4 | decks 200,175,145; stringers 140,115,90 | Fine; very close to built-in Wood at prop scale. |
| `Cardboard_Kraft` | Cardboard / Regular | brown kraft corrugated cardboard, fibres, creases | 3 | 240,235,230 | Good, reads as cardboard. |
| `WoodPlanks_OakFloorDark` | WoodPlanks / Regular | narrow dark varnished oak hotel floor planks, scuffs | 6 | 230,225,220 | Excellent: rich grain and plank joints, biggest single visual gain in the room. |
| `Plaster_WallpaperDamask` | Plaster / Regular | aged Victorian damask wallpaper, muted red-brown | 3.5 | 130,95,85 | At default (spt 10, white tint) it was huge, cream + red, high contrast. After spt 3.5 and a dark tint it reads as hotel wallpaper (ref-01 feel). |

Findings:
- The generator is good at **large surfaces with a recognisable pattern** (floors, wallpaper); for small props it adds less over built-in materials.
- Prompts asking for "subtle / muted" are not reliable; plan to fix contrast/colour with `Color` tint and scale with StudsPerTile.
- Only variant 0 of each was tried; variants 1–3 are unreviewed. Prune unused ones before saving the library.
- Variants 1–3 were shown side by side (`Workspace.MaterialPicker` in Game-Design).
- **Owner verdict (2026-11-16): still below good Toolbox materials. Use the generator only as a last resort**, when no better material can be found elsewhere. Next: Toolbox.

### Toolbox test (2026-11-16)
Search (robloxstudio MCP `search_assets`, type Model): useful queries are "material variant" (sort Top) and "material variant pack PBR". Specific queries ("wallpaper material variant") return mostly junk. Community packs found: "Realistic Material Variants" 13862397137, "All Material Variants Pack" 11149229102, "Dillon's Material Variants Pack" 14478044866, "Realistic Materials Pack" 123159368741340, "Wood material variant" 12685863128, plus many single-material "<X> Material Variant ... PBR" uploads (concrete, paint, tiles, rock, mud, snow, glass...).

**Blocker:** community (third-party) assets can't be previewed or inserted by AI in Game-Design: "Allow Loading Third Party Assets" (Game Settings → Security) is off. It's a security setting, so the owner decides: either turn it on in the test place, or insert packs from the Toolbox by hand into `MaterialService`.

Tested the two **Roblox-made** packs (allowed), inserted into `MaterialService` (no scripts):
- "Realistic Material Variants - Duvall Drive" 10841357434 → folder `Material Variants Pack` (17 variants: Wood Floor, Wood Floor Rough, Wood Floor Herringbone, Wallpaper, Fabric, Brushed Stainless, Countertops Granite, Flagstone(+Puddle), Gravel(+Puddle, Small), Mud(+Puddle), Mulch, Pebbles, Concrete Wet).
- "Modern City Materials Pack" 13168345645 → folder `Modern City Materials Pack` (CarPaint_A, Concrete_Board_Formed_A, Concrete_Ribbed_A, Concrete_Tie_Holes_A, Concrete_Tiles_A, PaintedBrick, Plaster_A, Sidewalk_A).
- Note: these packs attach variants to unrelated base materials (e.g. Wallpaper MV on Wood, Plaster_A on Concrete, Concrete_Tiles_A on CorrodedMetal) so they don't override the base look; a part must use that exact base Material + variant name.
- Their colour maps are light and neutral: made to be tinted with `Part.Color`. Untinted under warm light they look washed out.

Comparison in `Workspace.MaterialPicker` (Game-Design), 4 boards per group, numbered 1–4 (top-left, top-right, bottom-left, bottom-right from the viewer):
- Floors: 1 Gen OakFloorDark · 2 Duvall Wood Floor · 3 Duvall Wood Floor Rough · 4 Duvall Herringbone (Duvall tinted 150,100,70)
- Walls: 1 Gen Damask · 2 Duvall Wallpaper (trellis pattern, tint 150,105,90) · 3 ModernCity Plaster_A · 4 ModernCity PaintedBrick
- Soft+Stone: Duvall Fabric · Duvall Granite · Duvall Flagstone · ModernCity Concrete Tiles
- Metal+Concrete: Duvall Brushed Stainless · ModernCity CarPaint · ModernCity Board Formed · ModernCity Tie Holes

#### Community packs (2026-11-16, after owner enabled third-party loading)
- The robloxstudio MCP (`preview_asset` / `insert_asset`) still failed ("Failed to construct AssetDelivery v3 batch request entry"). The **Roblox_Studio MCP `insert_asset`** worked. Use that one for Toolbox inserts.
- Workflow used: insert into `ServerStorage.ToolboxQuarantine` (inactive there), scan for scripts, then clone only the chosen variants into `MaterialService.Toolbox_Candidates`. Don't put whole packs into MaterialService (hundreds of variants, name clashes, memory).
- Packs inserted (all: **no scripts**):
  - "Realistic Material Variants" 13862397137: 49 variants (floors, plaster, brick, concrete, rusty metal, leather, worn wood...).
  - "All Material Variants Pack" 11149229102: 58 (contains the Duvall pack + `22_*` copies of the 2022 materials + misc).
  - "Dillons Material Variants Pack" 14478044866: **755** variants (carpets, wallpapers, wood floors, brass, stucco, tiles, metals, rock...). Huge, mixed quality.
  - "Realistic Materials Pack" 123159368741340: parts with Texture/Decal objects, **not** MaterialVariants → not usable for the library.
  - "Wood material variant" 12685863128: one variant, oddly on Slate.
- **Licence caution:** community packs often re-upload textures from elsewhere. Dillon's pack has ~150 `HLA_*` variants that look taken from Half-Life: Alyx; never use those in a commercial game. Prefer variants whose source is clear (Roblox-made packs, CC0 sets). Record the source pack for every library entry.

Comparison boards (`Workspace.MaterialPicker`, untinted, groups left→right from the viewer; boards 1 TL, 2 TR, 3 BL, 4 BR):
- Floors: Mahogany Floor · Oak Floor · Old Plank Flooring (Dillon's) · Laminate Floor (Realistic MV)
- Walls: Floral Embossed Wallpaper · Round Pattern Wallpaper · Smooth Stucco · Chipping Painted Wall (Dillon's)
- Carpet+Leather: Old Motel Carpet · Tight Weave Carpet · Brown Suede · Black Leather (Dillon's)
- Prop Wood: Mature Oak · Cherry Wood · Antique Veneer (Dillon's) · Wood Table Worn (Realistic MV)
- Metal: Dull Brass · Ornate Brass 2 · Worn Painted Metal · Brushed Metal (Dillon's)

Claude's first read: Duvall/ModernCity look more realistic and subtler than the generator (finer grain, believable scale, tintable); the generator is more contrasty and illustrated. Owner verdict pending.

### The library (built 2026-11-16)
**Owner decision:** everything usable goes into the library now; picking per game happens later.

**Where:** the original owner's group asset-library place (not shared).
- Variants: `MaterialService.MaterialLibrary/<Category>/<Variant>`. Each variant has attributes `Source` (pack + asset id) and `Category`.
- Viewing: `Workspace.MaterialLibrary_Display`: every variant as a flat 8×8 tile on the baseplate (untinted, white), with a label in front (name, base material, StudsPerTile). Rows by category from z = -250 toward +Z, 20 tiles per row, alphabetical left→right when standing at the low-Z end looking +Z. Each tile part is named after its variant and carries the `Source` attribute.

**Counts (621 variants):** Wood & Wood Floors 44 · Walls & Plaster 18 · Fabric & Leather 42 · Tiles & Polished Stone 40 · Brick & Stone 145 · Concrete & Asphalt 35 · Metal 120 · Ground & Nature 74 · Plastic & Misc 32 · Legacy & Stylized 67 · Generated (last resort) 4.

**Sources (priority order for duplicates):** Roblox Duvall Drive 10841357434 → Roblox Modern City 13168345645 → Studio Material Generator (Game-Design) → Realistic Material Variants 13862397137 → All Material Variants Pack 11149229102 → Dillons Material Variants Pack 14478044866.

**Excluded (222) and deduped (68):**
- `HLA_*` (licence risk, see above); `22_*` (copies of built-in 2022 materials); joke/test variants (`Good1`–`Good42`, Amogus, Error, Best Material, Rlogo, UntitledMaterialVariant, Meat, Human Skin*); the stray pack-root variant; generator alternates 1–3.
- Duplicates = same name + same base material; the higher-priority source was kept.
- "Legacy & Stylized" = pre-2022 looks (`(old)`, `Old <Material>`), 2022 stud variants, pattern/stylized ones. Not for the semi-realistic game but kept for other projects.

**Using it in a game place:** copy only the needed variants (or one category folder) from the library's MaterialService into the game's MaterialService; a part uses `Material = <BaseMaterial>` + `MaterialVariant = <Name>`; tint with `Color`. Don't copy all 621 into a game.

**Import method (for adding more later):** Roblox_Studio MCP `insert_asset` into a ServerStorage folder → scan for scripts (none so far) → filter → clone into `MaterialLibrary/<Category>` with `Source`/`Category` attributes → delete the import folder → add tiles to the display.

## Related
- [[Visual Style]]
- [[Warm Interior Test]]
- [[Semi-Realistic Atmosphere Style]]
- [[3D Model Workflow]]: props use these materials (3D & Gear)
