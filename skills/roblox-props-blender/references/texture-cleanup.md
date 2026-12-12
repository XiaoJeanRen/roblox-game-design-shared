# Fallback: keeping the generated texture and cleaning it

Use this only when the user wants the generated texture's realism (wear, rust,
painted detail) rather than flat palette colours. It is the slower, less
predictable route. Say that up front.

## What actually causes "blurry / dirty / lumpy"

Diagnose in this order and tell the user which layer each problem lives in:

1. **Normals (geometry).** Fully smooth shading on hard-surface low poly looks
   like lumpy clay. Fix it first (clear custom normals, sharp by angle 30°).
2. **Texel density (platform).** One texture covers the whole prop. Compute
   pixels per metre at 1024. Roblox caps at 1024, so detail has a hard ceiling.
3. **Baked lighting and grime (texture).** Shading, AO and dirt are painted into
   the colour, so surfaces look uneven and materials are hard to tell apart.
4. **Colour borders that ignore the mesh, plus fragmented UVs.** Mixed colours
   bleed across thousands of tiny, unpadded UV islands. This is the root of
   whack-a-mole fixing.

## If you do clean the texture

- Work at 2× the target (downscale 4096 → 2048), process, then average-downscale
  to 1024. Never blur at the final resolution.
- Use edge-preserving smoothing (a self-guided filter) for speckle, not box blur.
- Classify pixels into a few material classes (paint, bare steel, dark metal,
  rust, hole) and give each class fixed colour, roughness and metalness. All maps
  then come from the same classification and stay consistent, and restyling
  means editing the class table.
- Fill the UV gutters with the nearest class (hard, not blended) so seams don't
  pick up foreign colours.
- Generate roughness and metalness from the same classes. Rust: rough,
  non-metal. Bare steel: smooth, metallic. Paint: mid.

## Rust and wear as a separate layer

Better than de-rusting a dirty texture: start from a clean model, then add wear
procedurally in Blender (edge mask from Pointiness or bevel, cavity grime from
AO, noise rust patches, a Wear slider) and bake to Color, Roughness and
Metalness at 1024. This needs a proper unwrap with padding (one island per
part), not the palette UVs. Bake each wear level as its own texture set on the
same mesh.
