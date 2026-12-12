---
type: asset
status: uploaded
project: Game-Design (test)
method: blender-mcp
tool: Blender 5.2 + MCP (Claude), Rat upload
difficulty: easy
input: existing model from an earlier low-poly game
input-image-source:
settings: two variants, see below
cost: 0
faces: 254
cleanup-minutes:
rating: 4 (split), 3 (PBR)
asset-id: "<your asset id> (Split), <your asset id> (PBR)"
date: 2026-11-16
tags:
  - asset
  - test
---

# PalletStack Material Test

Semi-realistic surface test on an earlier low-poly game's PalletStack (pallets + cardboard box + straps + stencil arrows). See [[Semi-Realistic Atmosphere Style]] for context.

## Source
- `<earlier game>\3D\<plot>.blend`: parts `Pallets_Decks`, `Pallets_Stringers`, `Pallets_Crate`, `Pallets_Straps`, `Pallets_Stencil` (already split by material) and the palette-baked export `PalletStack`.
- Working file (copy, original untouched): `<tests>\PalletStack Material Test.blend`, scene `PalletTest`.
- Exports: `<tests>\Exports\PalletSplit.fbx`, `PalletPBR.fbx`; textures in `<tests>\textures\`.

## Variant 1: split by material (asset <your asset id>)
- 5 MeshParts, one per material; box-projected world-scale UVs (1 UV = 4 studs).
- Materials set in Studio: Decks Wood `135,105,75`; Stringers Wood `95,70,48`; Crate **Cardboard** `150,115,80`; Straps Plastic `40,40,42`; Stencil SmoothPlastic `30,30,32`.

## Variant 2: baked PBR (asset <your asset id>)
- Parts copied, procedural materials (noise grain stretched along the boards, colour ramp, AO multiply 0.6, bump), joined to 1 mesh, Smart UV Project, Cycles bake at 1024²: Color (diffuse colour pass incl. AO), Roughness, Normal (tangent).
- FBX with embedded textures → Roblox created a SurfaceAppearance with ColorMap, NormalMap and RoughnessMap automatically.

## In Studio
- Game-Design `Workspace.PropTest.PalletRow`: `1_Original` (palette), `2_OneMaterial` (palette removed, one Wood material), `3_SplitMaterials`, `4_PBR`, under [[Warm Interior Test]] lighting.

## Owner verdict (2026-11-16)
- Owner liked **`3_SplitMaterials`** best → split-by-material becomes the default surface approach. Owner does not trust procedurally generated textures; build a reusable [[Material Library]] instead.

## Claude's comparison notes
- Both new variants are far more convincing than 1 and 2; the box finally reads as cardboard and the pallet as wood.
- **Split**: crisper (Roblox materials are high-res and tile), cardboard material looks right, easy to recolour/re-material in Studio, no texture uploads, shares materials with the environment. Downsides: 5 parts instead of 1; no baked AO/wear, so contacts look a bit clean.
- **PBR**: grounded look from baked AO and colour variation, unique details possible (stencils, dirt, wear), one part. Downsides: texture is softer (1024 over the whole prop), per-prop bake work, more texture memory, recolour needs a re-bake.
- Proposed default: split-by-material with Roblox materials / MaterialVariants for most props; baked PBR for hero props that need unique detail. To be confirmed by the owner.

## Related
- [[3D & Gear]]
- [[3D Model Workflow]]
- [[Material Library]]: materials used (Visual Style)
