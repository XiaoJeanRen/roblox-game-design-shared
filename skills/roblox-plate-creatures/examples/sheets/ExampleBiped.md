# Spec: ExampleBiped v1 (an upright skeleton with sword and shield)

| Field | Value |
|---|---|
| Game slot | the "common" row of `references/rarity.md` (its gear is the signature, so it carries a third material) |
| Archetype | Biped: `Body`, `Neck`, `Head`, `Jaw` (parent Head), `ArmL`, `ArmR`, `LegL`, `LegR`, `ShinL` (LegL), `ShinR` (LegR). No tail. Feet, forearms, hands, the sword and the shield are pieces / plain boxes on those bones |
| Build mode | `start("ExampleBiped", final_scale=1.0, seed=14, merge=True)`. Kinds "studs" and "neon" only matter (smooth folds in); neon only on `Head` and `Body` |
| Closest example | a biped script with `arm()` / `leg()` written with `frame_of`, `lbox`, `MIR` (the original sheet named a stone-golem biped, not included), `examples/ExampleQuadruped.py` for how connected ribs and a spine are written. This sheet replaces every number |
| Script path | `<project>\tools\plate-creatures\ExampleBiped.py` |

All numbers are studs at final size, `(x sideways, f forward, z up)`, ground z = 0, creature's left = +x.
Limb parts are written for the **left** side; the right side is the same numbers under `MIR = True`.
The **sword is in the right hand, the shield on the left arm**: the two arms are different functions.

## 1. Silhouette
An upright human skeleton in a fighting stance: big skull under a rusty open-faced skullcap, a rib cage with a
dark inside, thin bent limbs, **a round wooden shield 4.2 studs across held in front of its left side** and a
notched rusty sword held upright in the right hand, tip at head height.
- Side outline: skull top 11.0 at f 0.2; face at f 1.45; rib cage front f 0.95, back f -1.0; pelvis z 4.4-5.6;
  knees slightly forward (f 0.35), feet from f -0.55 to 1.45; the shield stands in front of the body from
  f 1.3 to 3.6; the sword rises from the right hand (z 5.15) to its tip at (f 3.4, z 10.0).
- Front outline: rib cage 2.9 wide, shoulders at x = +-1.95; the shield reaches from x 0.2 to x 3.9 (left); the
  sword stands at x = -2.1 to -2.8 (right). The shield is the widest thing.
- Signature: the shield (diameter 4.2 = 1.45 x the rib cage's width). Must read from the front, 3/4 front and
  the side (it is turned 30 degrees outward so the side view shows its face, not only its edge).
- Attitude: guard up, head level, jaw hanging a little open.

## 2. Size (`report()` within 5 %)
| | studs | Compared with |
|---|---|---|
| Height | 11.1 | the player is 5 tall; the neighbours in its row were 7.2 and 13.6 tall |
| Width | 6.8 (shield edge to sword / pauldron) | rib cage 2.9 |
| Length | 5.2 (shoulder blades to the shield's front edge) | |
Meshes: 10 studs (one per bone) + neon on Head and Body = 12. Boxes: count what the tables give, do not chase a number.

## 3. Palette (no other colour)
| Name | Hex, dark -> light | Used on | Rule |
|---|---|---|---|
| BONE | `241A14 45352A 6B573D 97815A C9B88E` | every bone | `bone(t)` = `ramp(BONE, t, 0.07)`; t in the tables (light on top / front, dark under) |
| DARK | `0B0E16 121826 1C2638` | the core inside the rib cage | `dark(t)` |
| WOOD | `1E130C 38241A 553826 6E4A30 8A6340` | shield planks, battens, arrow shafts, sword grip | `wood(t)` = `ramp(WOOD, t, 0.03)`: **one tone per plank** (small jitter) |
| RUST | `2A1A12 4A2C1A 6E4426 7A6A5C 9A948C` (rust -> worn steel) | sword, shield rim / boss / band, skullcap, pauldron, greave, belt buckle | `rust(t)` = `ramp(RUST, t, 0.08)` |
| glow | GL0 `1668B0`, GL1 `4FB4FF`, GL2 `D8F0FF` | eyes; one small soul ember in the chest | kind "neon", stepped |
| fixed | SOCKET `090B10`, TOOTH `E9E1C8`, CLAW `1A1612` | eye sockets, nose hole; teeth; toe claws | studs (merged anyway) |

## 4. Bones
| Bone | Parent | Pivot (x, f, z) |
|---|---|---|
| Body | - | (0, 0, 5.0) |
| Neck | Body | (0, -0.3, 8.6) |
| Head | Neck | (0, 0.05, 9.2) |
| Jaw | Head | (0, 0.3, 9.3) |
| ArmL / ArmR | Body | (+-1.95, 0, 8.45) |
| LegL / LegR | Body | (+-0.75, 0, 4.7) |
| ShinL / ShinR | its Leg | (+-0.85, 0.35, 2.6) |

## 5. Parts

### Body
**Pelvis** (upright boxes):
| Part | Centre | Size | Colour |
|---|---|---|---|
| Sacrum | (0, -0.25, 4.95) | (0.9, 0.7, 0.9) | bone(0.5) |
| Iliac wing, mirror | (0.78, -0.05, 5.15) | (0.7, 0.95, 0.7) | bone(0.72) |
| Wing crest, mirror | (0.95, -0.1, 5.5) | (0.5, 0.8, 0.22) | bone(0.9) |
| Hip socket block, mirror | (0.75, 0, 4.72) | (0.6, 0.6, 0.5) | bone(0.42); the leg's hip ball sits in it |
| Pubic bar | (0, 0.32, 4.55) | (1.0, 0.3, 0.3) | bone(0.6) |
| Tail bone | (0, -0.6, 4.5) | (0.36, 0.3, 0.5) | bone(0.35) |

**Belt** (leather = WOOD dark, iron buckle), resting on the wing crests, z 5.72:
front (0, 0.5, 5.72) size (2.2, 0.2, 0.34) wood(0.3); back (0, -0.62, 5.72) size (2.2, 0.2, 0.34) wood(0.25);
sides, mirror (1.12, -0.06, 5.72) size (0.2, 1.3, 0.34) wood(0.2); buckle (0, 0.64, 5.72) size (0.5, 0.14, 0.5)
rust(0.8) with a centre (0, 0.72, 5.72) size (0.2, 0.1, 0.2) rust(0.3). The four belt boxes meet at the corners.

**Lumbar spine**: 3 vertebrae at z = 5.75, 6.15, 6.55, f = -0.5: block (0, f, z) size (0.5, 0.5, 0.34) bone(0.6);
side processes, mirror (0.4, f, z) size (0.34, 0.26, 0.18) bone(0.75); a spine stub
`stick("Body", V(0, f - 0.22, z), V(0, f - 0.6, z - 0.15), 0.2, 0.2, bone(0.85), taper=(0.4, 0.4))`.
The lowest block must reach the sacrum (overlap in z).

**Thoracic column**: box (0, -0.78, 7.6) size (0.5, 0.44, 2.3) bone(0.5) (z 6.45-8.75), touching the top lumbar
block and the first neck vertebra.

**Ribs**: 5 ribs, `RIBS = [(8.35, 0.90), (7.95, 1.0), (7.55, 1.0), (7.15, 0.90), (6.75, 0.76)]` as (z, k);
`tone = 0.08` on odd ribs. Each rib is five overlapping boxes, `mirror=True`: one connected horizontal arc
from the column round the side to the sternum.
| Piece | Centre | Size | Colour |
|---|---|---|---|
| back | (0.55k, -0.74, z) | (0.9k, 0.3, 0.3) | bone(0.7 - tone) |
| back corner | (1.15k, -0.52, z) | (0.42, 0.52, 0.3) | bone(0.62 - tone) |
| side | (1.38k, 0.05, z - 0.05) | (0.3, 1.0, 0.3) | bone(0.8 - tone) |
| front corner | (1.15k, 0.62, z - 0.12) | (0.42, 0.5, 0.3) | bone(0.86 - tone) |
| front | (0.6k, 0.82, z - 0.18) | (0.9k, 0.3, 0.3) | bone(0.95 - tone) |
Per rib, on the column: a plate (0, -0.95, z) size (0.62, 0.3, 0.3) bone(0.9) and a dorsal stub
`stick("Body", V(0, -1.0, z), V(0, -1.4, z - 0.2), 0.22, 0.22, bone(0.9), taper=(0.35, 0.35))`.
**Sternum**: (0, 0.9, 7.5) size (0.5, 0.28, 2.0) bone(0.85); a wider top plate (0, 0.92, 8.3) size (0.8, 0.3, 0.4)
bone(0.97). Every rib's front box must reach the sternum (check the k = 0.76 rib; lengthen it if it does not).

**Core** (so the far side is not empty sky): (0, -0.05, 7.5) size (1.7, 0.9, 1.9) dark(0.4). It must not break
the rib surface (ribs are at |x| 1.2-1.5, f -0.9..0.95).

**Soul ember** (the one small glow spot; behind the ribs, in front of the core): (0, 0.45, 7.6) size
(0.9, 0.12, 0.9) GL0 neon; (0, 0.5, 7.6) size (0.56, 0.12, 0.56) GL1 neon; (0, 0.55, 7.6) size (0.24, 0.12, 0.24)
GL2 neon. Seen through the gaps between ribs 2-4 beside the sternum; nothing else in the body glows.

**Collar bones**, mirror: (1.0, 0.55, 8.62) size (1.6, 0.28, 0.26) bone(0.92); inner end touches the sternum's
top plate, outer end reaches the shoulder (x 1.8).

**Shoulder blades** (back), mirror: `for r in range(3): for c in range(2):`
`box("Body", 0.75 + 0.5*c, -1.08 - 0.05*(2 - r), 8.5 - 0.42*r, 0.5, 0.22, 0.46, bone(0.9 - 0.14*r - 0.05*c), mirror=True)`;
the top outer plate touches the shoulder ball.

**Broken arrow in the back** (hero 3; left shoulder blade only): shaft
`stick("Body", V(0.95, -1.1, 8.1), V(1.35, -2.3, 8.75), 0.1, 0.1, wood(0.75))`; fletching at its far end: two
crossing plates, each a stick from 0.55 along the shaft to its end, 0.34 x 0.04, bone(0.9), the second with
`roll=90`.

### Neck
2 vertebrae: (0, -0.45, 8.85) size (0.55, 0.5, 0.34) bone(0.6); (0, -0.2, 9.15) size (0.5, 0.5, 0.34) bone(0.7).
The lower one overlaps the column's top, the upper one goes into the skull's underside.

### Head (numbers are final: no SC)
| Part | Centre | Size | Colour | Kind |
|---|---|---|---|---|
| Cranium | (0, 0.2, 9.95) | (2.1, 2.3, 1.6) | bone(0.8) | |
| Back of the skull | (0, -1.05, 9.85) | (1.5, 0.3, 1.0) | bone(0.6) | |
| Temples, mirror | (1.08, 0.1, 9.8) | (0.14, 1.3, 0.8) | bone(0.66) | |
| Brow ridge | (0, 1.38, 10.32) | (2.14, 0.26, 0.3) | bone(0.97) | |
| Cheekbones, mirror | (0.82, 1.25, 9.52) | (0.5, 0.4, 0.34) | bone(0.7) | |
| Upper jaw | (0, 1.18, 9.3) | (1.3, 0.56, 0.44) | bone(0.86) | bottom at z 9.08 |
| Eye sockets, mirror | (0.54, 1.38, 9.96) | (0.72, 0.16, 0.6) | SOCKET | on the front face |
| Socket side wrap, mirror | (0.98, 1.2, 9.96) | (0.16, 0.44, 0.5) | SOCKET | wraps the front corner so the eye shows from the side |
| Eyes, mirror | (0.54, 1.45, 9.96) | (0.44, 0.1, 0.36) | GL1 | neon |
| Eye centres, mirror | (0.54, 1.5, 9.98) | (0.22, 0.08, 0.18) | GL2 | neon |
| Nose hole | (0, 1.46, 9.5) | (0.3, 0.08, 0.36) | SOCKET | upper part is hidden by the nasal bar |
| Upper teeth, x = -0.5, -0.25, 0, 0.25, 0.5 | (x, 1.36, 9.02) | (0.2, 0.16, 0.22) | TOOTH | |
**Skullcap** (rusty, open face):
| Part | Centre | Size | Colour |
|---|---|---|---|
| Cap | (0, 0.15, 10.72) | (2.3, 2.5, 0.5) | rust(0.55) |
| Rim band | (0, 0.15, 10.44) | (2.44, 2.64, 0.22) | rust(0.35) |
| Top plate | (0, 0.15, 11.02) | (1.5, 1.7, 0.16) | rust(0.75) |
| Ridge, front to back | (0, 0.15, 11.1) | (0.26, 2.3, 0.14) | rust(0.9) |
| Nasal bar | (0, 1.5, 10.05) | (0.26, 0.16, 0.8) | rust(0.5); its top touches the rim band |
| Rivets on the rim, x = +-0.8 front and back | (x, 1.5 / -1.2, 10.44) | (0.18, 0.1, 0.18) | rust(0.9) |
| Dent (left, rear) | leave the cap as is; one darker plate (0.95, -0.7, 10.75) size (0.5, 0.7, 0.46) | | rust(0.15), flush (0.02 proud) |

### Jaw (hangs 0.2 open: these coordinates already are the open pose)
| Part | Centre | Size | Colour |
|---|---|---|---|
| Slab | (0, 0.8, 8.62) | (1.2, 1.3, 0.28) | bone(0.5) |
| Chin | (0, 1.38, 8.72) | (0.9, 0.3, 0.44) | bone(0.66) |
| Hinge plates, mirror | (0.68, 0.3, 8.95) | (0.2, 0.5, 0.8) | bone(0.45); top reaches the cheekbone's rear |
| Lower teeth, x = -0.38, -0.13, 0.13, 0.38 | (x, 1.36, 8.84) | (0.18, 0.14, 0.2) | TOOTH; tops at 8.94, a 0.08-0.15 gap under the upper teeth |

### Legs (both sides alike; `leg(tag, s)` as in the closest biped script)
Left points: `HP = (0.75, 0, 4.7)`, `KN = (0.85, 0.35, 2.6)`, `AN = (0.85, -0.05, 0.55)`. `Lt`, `Ls` = segment
lengths. In each segment's frame (`lbox`; local +y points to the creature's front, +x to its outside):
| Bone | Piece | (x, y, z) | Size (w, d, h) | Colour |
|---|---|---|---|---|
| Leg | hip ball | (0, 0, 0.05) | (0.62, 0.62, 0.6) | bone(0.8) |
| Leg | femur | (0, 0, Lt/2) | (0.36, 0.4, Lt), taper (0.8, 0.8) | bone(0.5) |
| Leg | front ridge | (0, 0.2, Lt x 0.5) | (0.2, 0.12, Lt x 0.7) | bone(0.85) |
| Leg | knee knuckles, sx = +-0.15 | (sx, 0, Lt - 0.05) | (0.3, 0.5, 0.4) | bone(0.82) |
| Leg | kneecap | (0, 0.3, Lt - 0.1) | (0.36, 0.2, 0.4) | bone(0.97) |
| Shin | tibia (inner) | (-0.1, 0.06, Ls/2) | (0.24, 0.3, Ls) | bone(0.55) |
| Shin | fibula (outer; a visible gap between the two) | (0.17, -0.08, Ls/2) | (0.14, 0.16, Ls x 0.92) | bone(0.4) |
| Shin | collar | (0, 0, 0.18) | (0.5, 0.5, 0.24) | bone(0.7) |
| Shin | ankle block | (0, 0, Ls - 0.05) | (0.5, 0.5, 0.34) | bone(0.8) |
| ShinL only | rusty greave on the front | (0, 0.26, Ls x 0.5) | (0.5, 0.12, 1.1) | rust(0.5) |
| ShinL only | greave rivets, z = Ls x 0.5 +- 0.4 | (0, 0.34, z) | (0.16, 0.08, 0.16) | rust(0.9) |
Foot (upright boxes on the Shin bone; `x = 0.85`, `af = -0.05`):
| Piece | Centre | Size | Colour |
|---|---|---|---|
| Heel | (x, af - 0.25, 0.25) | (0.46, 0.5, 0.5) | bone(0.5) |
| Ankle top | (x, af, 0.52) | (0.42, 0.44, 0.3) | bone(0.7) |
| Metatarsal slab | (x, af + 0.45, 0.22) | (0.62, 0.8, 0.3) | bone(0.65) |
| Toes, dx = -0.22, 0, 0.22 | (x + dx, af + 1.0, 0.15) | (0.17, 0.5, 0.26) | bone(0.85) |
| Claws, dx as above | stick (x + dx, af + 1.2, 0.18) -> (x + dx, af + 1.5, 0.06) | 0.12 x 0.12, taper (0.3, 0.3) | CLAW |

### Arms: shared parts (both sides; left numbers)
`SH = (1.95, 0, 8.45)`. Upper arm frame `Bu` (SH -> EL), length `Lu`; forearm frame `Bf` (EL -> WR), length `Lf`.
| Piece | Frame | (x, y, z) | Size | Colour |
|---|---|---|---|---|
| Shoulder ball | Bu | (0, 0, 0) | (0.66, 0.66, 0.62) | bone(0.85) |
| Humerus | Bu | (0, 0, Lu/2) | (0.3, 0.34, Lu), taper (0.85, 0.85) | bone(0.5) |
| Elbow knob | Bu | (0, 0, Lu - 0.02) | (0.46, 0.5, 0.4) | bone(0.8) |
| Radius | Bf | (-0.1, 0, Lf/2) | (0.18, 0.22, Lf) | bone(0.6) |
| Ulna (a visible gap beside the radius) | Bf | (0.12, 0, Lf/2) | (0.14, 0.18, Lf) | bone(0.42) |
| Wrist block | Bf | (0, 0, Lf - 0.05) | (0.42, 0.4, 0.26) | bone(0.75) |
Hand, upright boxes at the hand point `H`: palm (H) size (0.42, 0.46, 0.5) bone(0.6); three fingers, boxes
(0.46, 0.16, 0.13) at f = H.f + 0.3, z = H.z - 0.15, 0, +0.15, bone(0.9); thumb (H.x - 0.26, H.f + 0.1, H.z + 0.1)
size (0.14, 0.4, 0.16) bone(0.8). The palm overlaps the wrist block.

### ArmR: the sword arm (write with left numbers under `MIR = True`)
`EL = (2.3, 0.2, 6.5)`, `WR = (2.1, 1.3, 5.35)`, `H = (2.1, 1.5, 5.15)`, `TIP = (2.75, 3.42, 10.05)`.
**Pauldron** (upright boxes, over the shoulder ball): (2.05, 0, 8.86) size (0.95, 1.0, 0.2) rust(0.65);
(2.42, 0, 8.62) size (0.5, 0.9, 0.26) rust(0.4); a strap rivet (2.05, 0.52, 8.7) size (0.16, 0.08, 0.16) rust(0.9).
**Sword** (hero 2): frame `Bs = Matrix.Translation(H) @ frame_of(H, TIP) @ R("Z", 35)`: local z runs from the
hand to the tip, blade width along local x, thickness along local y. The 35-degree roll makes the flat of the
blade show from the front **and** from the side. `d` = |TIP - H| (about 5.3). All `lbox(armR, Bs, ...)`:
| Piece | (x, y, z) | Size (w, d, h) | Colour |
|---|---|---|---|
| Pommel | (0, 0, -0.5) | (0.32, 0.32, 0.26) | rust(0.7) |
| Grip (through the hand) | (0, 0, 0) | (0.18, 0.18, 0.9) | wood(0.3) |
| Guard | (0, 0, 0.56) | (1.5, 0.3, 0.24) | rust(0.5) |
| Guard ends, sx = +-0.75 | (sx, 0, 0.56) | (0.26, 0.38, 0.34) | rust(0.75) |
| Blade 1 | (0, 0, 1.6) | (0.62, 0.16, 1.9) | rust(0.72) |
| Blade 2 | (0, 0, 3.25) | (0.54, 0.15, 1.5) | rust(0.5) |
| Blade 3 | (0, 0, 4.4) | (0.46, 0.14, 0.9) | rust(0.78) |
| Tip | (0, 0, d - 0.25) | (0.46, 0.13, 0.6), taper (0.15, 0.6) | rust(0.9) |
| Fuller (one continuous strip) | (0, 0, 2.6) | (0.16, 0.22, 3.9) | rust(0.2) |
| Rust patches (colour, flush: 0.02 proud of the blade on both faces) | (0.1, 0, 2.2) and (-0.12, 0, 3.8) | (0.36, 0.2, 0.5) | rust(0.1) |
| Notches: the blade edge is bitten in two places | at (0.3, 0, 2.9) and (-0.26, 0, 4.0) a dark box (0.14, 0.2, 0.26) | | SOCKET |
Blade segments overlap end to end (1 ends at 2.55, 2 runs 2.5-4.0, 3 runs 3.95-4.85, the tip from d - 0.55).
If d differs from 5.3 by more than 0.1, move the tip so it still overlaps blade 3.

### ArmL: the shield arm
`EL = (2.5, 0.6, 6.6)`, `WR = (1.95, 1.85, 6.4)`, `H = (1.9, 2.05, 6.4)`.
**Shield** (hero 1; signature): base `B = Matrix.Translation(V(2.0, 2.4, 6.4)) @ R("Z", 30)`. In `B`: local x
runs across the shield, local z is up, local y is the thickness with the **front face at -y**. Visible result:
the face looks forward and 30 degrees to the creature's **left**; its left (outer) edge is further back
(f about 1.35) than its inner edge (f about 3.45); the hand `H` touches the middle of its back face. If the
render shows the face turned toward the creature's right, use `R("Z", -30)`. Radius `RS = 2.1`. All
`lbox("ArmL", B, ...)` unless said:
- **Planks**: 12 columns, centres `c = -1.925 + 0.35*i` (i = 0..11); height
  `h = 0.35 * round(2 * sqrt(RS^2 - c^2) / 0.35)` (gives 1.75, 2.8, 3.5, 3.85, 4.2, 4.2 and back): a stepped
  circle. Columns 2i and 2i+1 are one plank: `tone = (0.55, 0.32, 0.68, 0.42, 0.6, 0.3)[i // 2]`, colour
  `wood(tone)`; odd planks sit 0.04 proud (y = -0.02). Box: `(c, y, 0)` size `(0.35, 0.3, h)`.
- **Sword cut** (top, creature's-left half): columns i = 8 and 9 lose 0.7 and 0.35 from their **top** only
  (centre moves down by half of that). A splinter: stick in `B` from (1.05, 0, h8_top) to (1.2, -0.1, h8_top + 0.4),
  0.12 x 0.1, wood(0.8), taper (0.3, 0.3).
- **Rim** (iron): 20 plates, `a = 18*k` degrees: `_put("ArmL", (0.3, 0.46, 0.72), B @ R("Y", a) @ T(2.06, 0, 0), rust(0.3 + 0.3 * (sin(a) > 0)))`
  (0.3 radial, 0.46 through the shield, 0.72 along the edge; lighter on the upper half). Skip the two plates
  whose centre lies above the sword cut (local x 0.7-1.4, z > 0): the rim is broken there.
- **Iron band** across the front: (0, -0.2, 0) size (4.0, 0.1, 0.34) rust(0.45); rivets at x = +-0.95, +-1.65:
  (x, -0.27, 0) size (0.18, 0.1, 0.18) rust(0.9).
- **Boss**: (0, -0.3, 0) size (1.1, 0.3, 1.1) rust(0.5); (0, -0.5, 0) size (0.76, 0.2, 0.76) rust(0.7);
  (0, -0.63, 0) size (0.4, 0.14, 0.4) rust(0.92).
- **Arrow stuck in the front**: stick in `B` from (-0.9, -0.1, 0.95) to (-1.25, -1.5, 1.4), 0.1 x 0.1, wood(0.75);
  fletching as on the back arrow (last 0.5 of the shaft, two crossing plates 0.34 x 0.04, bone(0.9)).
- **Back** (the player sees it): two battens (0, 0.2, 1.05) and (0, 0.2, -1.05) size (3.3, 0.14, 0.36) wood(0.22);
  an iron grip bar (0, 0.24, 0) size (1.1, 0.14, 0.3) rust(0.4) that the hand holds; a forearm strap
  (0.75, 0.24, 0) size (0.2, 0.14, 0.7) wood(0.15).

## 6. Hero details
1. **Shield**: 3/4 front view: stepped round shield of six planks, iron rim broken at a sword cut, boss, arrow.
2. **Sword**: side view and front: notched, rust-patched blade with a dark fuller, upright beside the head.
3. **Skull under a skullcap**: face close-up (big blue eyes either side of a nasal bar, hanging jaw);
   3/4 back: spine stubs, shoulder blades with a broken arrow, the shield's battens.

## 7. Must NOT happen
- A timid shield: smaller than 4.2 across, or flat-on to the front so the side view shows only its edge.
- The shield or sword floating: the hand boxes overlap the grip bar / the sword grip; the forearm ends in the hand.
- Shield planks with random tone per box or visible joints inside a plank (one tone per plank).
- Ribs as separate stacked boxes; ribs that do not reach the column or the sternum; an empty see-through chest
  (the dark core must be there) or a core that pokes out between ribs.
- Straight post limbs: keep the bend in the numbers, the joint balls, knuckles, kneecaps, paired lower bones.
- Glow anywhere but the eyes and the chest ember. No glow on the sword.
- Anything of cloth (no cape, no loincloth): this creature has none.
- The skullcap covering the eyes: its rim's bottom is z 10.33, the sockets' top is 10.26.
- Mirrored arm functions: the sword must end up on the creature's right (-x), the shield on its left (+x).

## 8. Checks and what to send back
- `report(objs)`; `ground_check(objs, ["LegL", "ShinL"], (-26, 10))` and the same for R (on a merged creature
  the foot is inside the Shin mesh). No `walk_clearance` (two legs, side by side).
- Arm swing: the walk swings each arm about 20 degrees each way about its shoulder (x axis). Check by numbers
  that the shield's nearest point stays in front of the ribs (f > 1.0) when ArmL swings back 20 degrees, and
  say what you found.
- Look (`mode="angles"`, `shading="material"`) at: 3/4 front, front, left side, right side, 3/4 back, straight
  back, from below, face close-up, shield close-up (front and back), sword close-up, one leg, and a small 3/4
  front (`max_size=160`). Run `references/review-checklist.md` and fix fails before reporting.
- Leave only `ExampleBiped_Parts` visible. Do not export, upload, save the .blend or touch Studio.
- Report: the `report()` line, check results, every deviation with its reason, every guess (quote the line).

## 9. Builder's freedom
- May move a part up to 0.15 studs so it touches or stops poking through; list each.
- May not change the palette, section 2's sizes, the shield's radius and angle, the sword's length, counts,
  bone names, pivots.
- If this sheet contradicts SKILL.md section 2, follow the skill and report it.
