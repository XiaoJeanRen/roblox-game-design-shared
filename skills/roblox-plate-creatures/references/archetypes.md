# Archetypes: bones, rest pose, what the shared walk moves

The source of truth is the vault's `Style/ClassicRigs/<Archetype>Anims.luau` (`hierarchy`, the keys, and
`assets`): read it for your archetype before writing bones. A bone with a name the hierarchy does not have gets
no animation; a parent chain that differs breaks the pose. As of 2026-12-01 Walk and Idle are **published for
Quadruped, Biped, Hopper, Flyer and Insect** (each file's `assets`), and the project's `ClassicRigAnimator` has
all five sets, so each can be shown walking in a playtest. (Older notes that say Flyer and Insect are not
published are out of date.)

| Archetype | Bones (parent) | Rest pose | Walk | Example (original game) |
|---|---|---|---|---|
| Quadruped | `Body`, `Neck` (Body), `Head` (Neck), `Tail` (Body), `LegFR/FL/BR/BL` (Body), optional `ShinFR/...` (its Leg) | standing, legs under the body (may be bent) | legs swing 28 deg each way at the hip, shins fold | `ExampleQuadruped` (included); a winged boss, a small dog, a flesh pig |
| Biped | `Body`, `Neck`, `Head`, `Jaw` (Head), `ArmR/L` (Body), `LegR/L` (Body), optional `ShinR/L`, `Tail` | upright | legs +26 forward / -10 back, shins fold 30; **arms swing 22 deg each way** (a held item swings with its arm: check it against the body and the opposite leg) | `ExampleBiped` (included); a stone biped, a small bird |
| Hopper | `Body`, `Neck`, `Head`, `LegFR/FL`, `LegBR/BL` -> `ShinBR/BL` -> `FootBR/BL`, leaves `EarR/EarL`, `Tail` | **sitting**: thigh forward-up, shin back-down, long foot flat | a hop: the Body bone is moved up (to about 2 units) | a bone rabbit |
| Flyer | `Body`, `WingR/WingL` (Body), optional leaves `Head`, `WingTipR/L` (its Wing), `Tail` | level in the air, wings straight out | wings beat, body bobs | a bat |
| Insect | `Body`, `LegAR/AL`, `LegBR/BL`, `LegCR/CL` (Body), optional leaves `Head`, `Abdomen`, `LegDR/DL`, `ClawR/L`, `Tail` | standing on angled legs | each leg is **one rigid bone**: swing and lift at the hip | `ExampleInsect` (included) |
| Serpent (published 2026-12-06) | `Body`, `Neck` (Body) -> `Neck2` -> `Head` -> `Jaw`, leaves `HoodL/HoodR` (Neck2), `Tail` (Body) -> `Tail2` -> ... (up to `Tail8`) | **reared**: the rear two thirds on the ground in an S built into the mesh, the front third upright as a column, head level, hood spread | a wave runs down the tail joints (yaw only); the column leans forward and stays steady | a reared cobra |
| Floater (published 2026-12-06) | `Body` -> `Neck` -> `Head`, leaves `ArmR/ArmL` (Body), `Legs` (Body: everything below the hips as one hanging column or robe), `Tail` (Legs: loose cloth ends), `Disc` (Body: a halo or orb behind the head), optional `Jaw` | upright, arms held forward, nothing touching the ground | no walk: a glide (the body leans 10 degrees into the travel, the column and cloth trail, head, arms and disc stay level) | a robed figure with a halo |
| Swimmer (published 2026-12-06) | `Body`, `Head` (Body) -> `Jaw`, `Tail` (Body) -> `Tail2` -> optional `Tail3`, leaves `FinR/FinL`, `Dorsal` (Body) | level, hovering: the mesh is built at its hover height (lowest point 2.3 above z 0 on a 23-long body) | a yaw wave runs Body -> Tail -> Tail2 -> Tail3 with growing angle, the head counter-turns a little, fins trail; the body bobs 0.25 | a shark |

Notes that cost a correction or a rebuild:
- **Choose a bone by how the part should move in the shared walk, not by what it is attached to.** A small bird's
  wings on `ArmL/ArmR` swung like arms when it walked (owner: "wings shouldn't move like that"). On `WingL/WingR`
  leaf bones (parent `Body`), which the Biped walk does not key, they stay folded and a later attack animation
  can still move them.
- Biped: an arm is one animated bone. Upper arm, forearm and fist are pieces welded to it, each straight run in
  its own frame (`arm()` in `examples/ExampleBiped.py`).
- Insect: the Leg + Shin limb rules do not apply. Build each leg's segments as pieces on its one bone.
- Flyer: no legs touch the ground, so there are no walk checks; small hind legs still get joints and toes.
- Hopper walking show: the model's speed must match the hop (stride 4 x `Model:GetScale()` per loop), or the
  feet slide.
- Size by archetype, for the brief: nose to tail for four legs; height for upright; for a sitting hopper give
  nose to tail **and** height to the ear tips; for a flyer give the wingspan and the body length.
- Bones for later attack and summon animations (owner decision 2026-12-02): `Jaw` (parent `Head`, pivot at the
  hinge) on anything that bites, `WingL` / `WingR` on anything winged, tails and big ears as leaf bones. A leaf
  bone without keys stays still and costs one MeshPart, also on a merged creature.

## Serpent: a body with no legs (2026-12-06, a reared cobra)

- **`Body` is the part that stays on the ground under the column**; everything behind it is the tail chain,
  everything above it the column (`Neck`, `Neck2`). The game moves and turns the model by its root, so the
  column stands over the root, not at the front end of a long body.
- Tail bones are about 2 studs long on a 16-stud snake (five of them). The walk bends each joint up to about 30
  degrees about the vertical axis: let the cord of each segment overlap into the next and put a knob at each
  pivot, or gaps open on the outside of the bend. Build the tail from upright boxes stepped along an S path
  (`X(f)`): no turned plates, and the S is there in a still picture.
- The walk is a wave of one wavelength per loop, so the animation set's `stride` is the S's wavelength: at that
  speed the wave stands still on the ground (no sliding). Write the rest S with the same wavelength.
- A hood, frill or fins that open and close are two leaf bones (`HoodL` / `HoodR`) hinged at the column; the
  strip between them belongs to the column bone. They fold back in the walk and when it is downed, so a toppled
  column does not push a hood half through the floor.
- The hood is the signature and a snake's column is thin, so the first sheet's hood (2 x the column's width on each
  side) vanished at 3/4: it needed about 4.5 x the column's width per side, ribs that fan (low ones droop, high
  ones climb) and a cupped rim, before it owned the outline.
- No leg checks. Check instead the lowest point of every tail bone (ground) and the joint gaps at a 30 degree bend.
- Actions (vault `Style/ClassicRigs/SerpentAnims.luau`): `AttackStrike` (hit 0.25: the column whips forward and
  down, reach about 0.7 x its height), `Summoned`, `Downed` (topples sideways), fidgets `Look` and `Hiss`; no
  separate calm idle (Idle only breathes).

## Floater: an upright body that never touches the ground (2026-12-06, a robed figure with a halo)

- A Biped without `LegR` / `LegL`. Everything below the hips is one bone, `Legs`, with the loose ends on `Tail`
  below it, so the lower body lags behind the torso in every move: that lag is what makes it read as floating.
- **The hover is not in the mesh or the animation.** Build the creature with its lowest point at the origin's
  floor; the game lifts it with a negative foot offset in its per-creature ground settings (offset = the gap the box
  has under the real lowest point - the hover wanted; example: 0.24 - 1.5 = -1.26, on a 22.8-stud body). Its
  downed lift is then the measured drop of the Downed pose minus the hover (4.39 - 1.5 = 2.89), so it lies on
  the floor, not in it.
- A halo, disc or orb behind the head is its own bone on `Body`, not on `Head`: it stays level when the head
  turns, bobs a beat late in the idle and can climb over the head in the cast. It limits the head: with the
  disc 1.2 studs behind the headcloth the head may turn about 12 degrees in all (`Neck` + `Head`), so the fidget
  is a small slow look. Check head-turn and arm-raise clearance in Blender before the sheet is final (the first
  sheet's head touched the disc at 10 degrees and its arms touched the headcloth at 40).
- Actions (vault `Style/ClassicRigs/FloaterAnims.luau`): `AttackCast` (hit 0.35: rises and leans back with the
  right arm lifted, then lashes it down while the disc tips at the target), `Summoned` (bowed low, rises, lifts
  both arms, the disc climbs), `Downed` (pitches forward and sinks face down, the disc flat over its back),
  fidget `Look`. No arm goes back past the shoulder. No leg checks.

## Swimmer: a fish that swims in the air (2026-12-06, a shark)
- Chosen over Flyer (its wing beat would flap the side fins) and Serpent (its upright column and ground S).
- The hover is in the mesh, like a Flyer: no ground offset was needed (measured in a playtest: lowest part 2.37
  above the floor). The downed action drops the body by its hover height plus a roll.
- Actions (vault `Style/ClassicRigs/SwimmerAnims.luau`): `AttackBite` (0.7 s, hit 0.25: jaw opens while the
  body pulls back, lunge and snap), `Summoned`, `Downed` (hold), `FidgetLook`. Idle has no head turn (a shark's
  head is its body; turning it broke the line).
- Tail joints sit at the narrow points between segments; each segment overlaps the next by 0.3 so the yaw
  wave opens no gap.

## Kraken: a body on a ring of tentacles (2026-12-06, a kraken boss; Studio preview, not published yet)
- Bones: `Body` (the crown the tentacles grow from), `Head` -> `Jaw` (skull and beak), `Abdomen` (the mantle /
  hull, its own leaning frame), six ground tentacles `LegA/B/C` + `L/R` and two raised ones `ClawL/R`, **each a
  chain of three** (`LegAL` -> `LegAL2` -> `LegAL3`). The first bones carry the Insect's names, so the Insect
  set plays on it until the Kraken set exists.
- Tentacles are the Serpent's tail recipe: vertebrae along a path (block 0.42 s long, one every 0.36 s), a knob
  at every joint overlapping both sides, joints closed up to 30 degrees of yaw and 20 of pitch. Ground ones lie
  in an S with a hump off the ground and a curled tip; raised ones bow outward and end in a club.
- Keys: vault `Style/ClassicRigs/KrakenAnims.luau` (helper code there keeps the ground tentacles on the floor
  whatever the Body does). Idle 3.2 s (a wave down every tentacle, neighbours a third of a period apart), Walk
  1.2 s (two groups of three reach and pull; stride 9.2), `AttackSlam` 0.8 s, hit 0.4 (both clubs onto the floor
  25 studs ahead: root -50 degrees; -52 was already 0.7 under the floor, so **measure the strike angle on the
  assembled model**), `Summoned` 2.0 s, `Downed`, `FidgetLook`.
- Known limit: with joints held to 30 degrees the front and back pairs' tips still slide 0.6 to 1 stud per step.
- Root boxes of a raised limb that reach below the floor lift the whole model: it needed a foot offset in the ground settings.
  Keep every root box's underside at z >= 0 in the sheet.
- A whale (level flukes) is a Swimmer with Archetype `SwimmerV`: same bones and actions, the `WalkV` loop
  (tail beats up-down, stride 11.25).

## A body with more than its archetype has: extra chains + an overlay (2026-12-05, a three-headed hydra)

A creature that is one archetype plus extra moving parts (two more heads, extra arms, a second tail) keeps the
archetype's skeleton and bone names exactly, so every shared animation still plays on it, and adds the extra
parts as new bone chains under an existing bone (`NeckL -> Neck2L -> HeadL -> JawL` under `Body`).

- One of the repeated parts uses the archetype's own bones (the hydra's middle head is `Neck -> Head -> Jaw`), so
  it gets the shared attack, look and howl for free.
- The extra chains are moved by an **overlay**: a small animation set that keys only those bones (a loop that
  always plays, plus one animation per shared action that should involve them, with the same length and hit
  time as that action). It never touches a bone the archetype keys, so the two never fight. Game side:
  `ClassicRigAnimator.Overlays`, chosen by the model attribute `Overlay`; keys in the vault's
  `Style/ClassicRigs/<Overlay>Anims.luau`; authoring and publishing as in `Style/Creature Action Animations.md`.
- Without an overlay the extra chains are rigid: fine for a first Studio check, not for the owner.
- Decide this before modelling and tell the owner in one line (what is reused, what is new), and show the
  overlay as a video before publishing it.
- Pose axes of every bone are the model's axes, also for a head built in a turned frame: a side head's nod is
  about the model's sideways axis. Up to about 26 degrees of yaw this read fine.
- Each chain bone adds meshes (bones x kinds): the hydra came to 49 MeshParts. Accept that only for a top-rarity
  creature that appears alone.
