---
type: workflow
status: used once end to end (one project: 5 archetypes, 41 published animations, owner-approved 2026-12-03)
updated: 2026-12-03
---

# Creature Action Animations

How to give rigged creatures (models from the skills `roblox-classic-rig` and `roblox-plate-creatures`) motion
beyond Walk / Idle: **attack, summoned, downed, calm idle and fidgets**, shared per archetype, and how a game
plays them. Read this before authoring or wiring any creature animation. The first project's own per-species table and
history stay in that project's design doc (not part of this vault).

## What exists (2026-12-03)
Keyframe tables live in `Style/ClassicRigs/<Archetype>Anims.luau`; published ids are in each file's `assets`
and in `ClassicRigAnimator.Sets`.

| Archetype | Attacks (hit time) | Calm idle | Fidgets | Tuned on |
|---|---|---|---|---|
| Quadruped | AttackBite (0.25), AttackRam (0.25), AttackSlam (0.4, big bodies) | IdleCalm | Look, Shake, Sniff | a small dog-like body, a large bull-like body |
| Hopper | AttackButt (0.25) | IdleCalm | Look, Ears, Shake | a rabbit-like body |
| Biped | AttackPeck (0.2, birds), AttackSwing (0.3, bipeds with arms: sword, fist, claws) | IdleCalm | Look, Shake, Stretch | a small bird; the swing on a sword skeleton, a werewolf, a treant and a golem |
| Flyer | AttackSwoop (0.25) | none (the hover Idle has no head turn) | Look, Dip, Shake | a bat |
| Insect | AttackStab (0.25) | IdleCalm | Look, Legs, Shake | a spider |
| Serpent (published 2026-12-06) | AttackStrike (0.25) | none (Idle only breathes) | Look, Hiss | a reared cobra |
| Floater (published 2026-12-06) | AttackCast (0.35) | none (the Idle is a slow bob with no head turn) | Look | a floating robed figure |
| Swimmer (published 2026-12-06) | AttackBite (0.25) | none (no head turn in the Idle: a fish's head is its body) | Look | a shark |

Every one of the five also has `Summoned` (2.0 s) and `Downed` (0.8 s, holds its last frame).
**Missing:** a breath attack
(dragon: wings + jaw + a longer lead); any action set for QuadrupedS, BipedH, Swimmer, Crawler; a Jaw bone on
creatures built before jaws were required (in one project a wolf and a dragon: one model re-upload each, else the bite
plays with a shut mouth).

## Before authoring: agree on the plan with the owner (one round)
A table per species: archetype, attack style, effect on the hit, what the rig needs. Aim for **as few attack
animations per archetype as possible** (several species share one), and let low tiers simply ram with no effect.

## Authoring rules
- One archetype first (attack + summoned + downed), shown to the owner as a video, before the others.
- Add a table `actions = { <Name> = { hit = seconds }, Summoned = {}, Downed = { hold = true } }` next to `sets`:
  it is the contract game code reads. `hit` is the time of the hit frame.
- All actions: `loop = false, priority = "Action"`. The first and last key hold the rest pose (zeros) for every
  bone the action moves, except Downed (ends lying) and Summoned (starts crouched).
- **Feet stay planted**: when the body moves forward by d, the legs lean back by about asin(d / leg length).
- An attack is about 0.5-0.8 s: wind-up, a 2-3 frame strike into the hit time, a short recoil, recover. The hit
  sits early (0.2-0.4 s) so the damage does not feel late.
- **Summoned is 2 s or a little more** (owner: 1.2 s was "too short": the creature was back in its idle almost at
  once). Shape that worked: crouched 0.6 s, rise 0.35 s, display (howl, wings, threat) 0.75 s, settle 0.3 s.
- **Downed**: recoil, buckle, end lying; the drop (`Body` py) depends on how high the Body pivot sits above the
  belly, so tune it on a real model per archetype and look at the lying pose against the floor (a hopper needed
  +0.3, a quadruped -1.5, a flyer -1.6). Mirrored bones (wings, insect legs) flip sign per side.
- **The looping idle only breathes** (owner: a head that turns left-right all the time is annoying on a group).
  `IdleCalm`: 4 s, two breaths, small nod, tail / ears drifting, no head turn. Looking around and other gestures
  are **fidgets**: 1-2.2 s one-shots, priority Action, keying only the bones they move (a Flyer fidget leaves the
  wings alone, so they keep beating). Three per archetype was enough. A fidget for a set shared by very
  different bodies (chick and golem) must not need the ground.
- **One attack shared by a held weapon and a bare hand** (the Biped swing): only the arm bone carries the strike,
  and it follows through past the hit. A blade held upright in the rest pose lags the hand, so its edge lands
  just after the hit frame while a fist lands on it: put the hit between the two rather than tuning for one.
- New bones are optional leaves (`Jaw = "Head"`, `WingR = "Body"`): a model without them just skips them.
- Animation translations scale with `Model:ScaleTo` (measured), so one action fits every size of an archetype;
  write positions for the model the comment at the top of the block names.

## Preview and self-check (Studio, nothing published)
1. Serve the vault: `node <skill roblox-classic-rig>/scripts/rig_serve.mjs <projectModelDir> 34911` (background;
   stop it when done).
2. Build the sequences into `ReplicatedStorage.ClassicRigAnims` as `<Archetype><Name>` (robloxstudio
   `execute_luau`): `R.keyframeSequence(A.anims[name], full, A.hierarchy)` for every name. Rebuild after every key
   change, and again right before exporting.
3. `R.strip(model, sequence, { times }, spacing)` + one side capture to judge poses; a throwaway stage far from
   the map with the models looping for a `capture_video`. Delete the stage before the place is published.
4. Show the owner the video; iterate on their notes; other archetypes only after the first is approved.

## Publish (only on the owner's yes; uploads cannot be deleted)
1. `export_rbxm` one sequence per file, then
   `rat --json asset upload --path <file> --type Animation --name "<Archetype><Name>" --description "..." --creator group:<owner of the game>`.
   All 41 came back `Approved` at once. Never read Rat's credentials.
2. Write each id into the vault file's `assets` and into `ClassicRigAnimator.Sets.<Archetype>` (`Actions`, `Calm`).
3. Confirm in a playtest that the **published** ids play: a client loop over `Animator:GetPlayingAnimationTracks()`
   that records `Animation.AnimationId`, `TimePosition`, `Length` (a screenshot cannot tell a preview from a
   published track).
4. A changed animation is a new upload and a new id; whatever mirrors its length or hit time in game config
   must follow.

## Game side (`Style/ClassicRigAnimator.luau`, client-drawn creatures)
- `handle.action(name, hold?, from?)`: one-shot at priority Action over Idle / Walk; one action at a time; tracks
  load on first use. `hold` freezes on the last frame until `handle.stopAction(name)`. `from` joins an action
  another model of the same creature already started. An action whose id is `""` plays in Studio from the
  sequence in the place (temporary id) and is skipped in a live game: unpublished work never breaks a live game.
- `AnimSet.Calm` replaces Idle; `AnimSet.Fidgets` + `Options.fidgets = { min, max }` plays a random fidget on each
  model's own timer while it stands with nothing else playing; walking or any action cuts it short. Each idle
  runs at 0.9-1.1x so a group drifts out of step. 5-14 s between fidgets read well on an army.
- `Rig.preload(model, name)` fetches a published action ahead; a first play otherwise starts about 0.4 s late.
- **Attack timing: the server announces the attack at the wind-up and applies the damage `hit` seconds later.**
  The client plays the animation on the announcement and fires its hit effect at `hit`; damage numbers, flashes
  and sounds stay tied to the HP update and need no retiming. Game config keeps a copy of each `hit`: it must
  equal the animation's.
- **Whoever moves a creature must hold it still for a rooted one-shot.** Seen twice: a new minion slid away while
  playing Summoned, and a downed minion was walked back to formation and stood up at once. The server keeps it
  in place (for the animation's length; a downed one until its owner walks away).
- A hit effect is placed on the target's side facing the attacker and scaled by the attacker's size.
- **A summon cinematic plays Summoned on its own stand-in model** at the moment the creature turns solid (owner:
  it belongs at the end of the reveal, not after it). The real creature that takes over joins the animation at
  the same time position (`from`), or skips it when the stand-in already finished: the cinematic's timing is
  not changed for it.
- Enemies that vanish on defeat (collapse into an orb, dissolve) need no Downed; it is for creatures that stay.
- **Draw travel at a steady speed between position updates** (2026-12-06). A client that chases the newest
  position of a 10 Hz stream (`pos:Lerp(target, k)`) surges with every update (measured 0.3x-2x the real speed),
  and the stride-matched walk rate swings with it. Cross from the drawn position to the newest one linearly in
  a little more than one update interval instead; on the server, do not let a follower sprint to its spot and
  wait for the next step.
- **Give the animator the creature's own travel speed** (`Options.speed`), not the drawn RootPart: hit pushes,
  nudges and shakes added to the drawn model otherwise start the walk on a standing creature.
- **Publish the smooth copy, never the sparse sequence.** `R.keyframeSequence` eases Cubic InOut between every
  two keys, so each bone stops at every key and an action with 5-8 keys reads as segmented ("not smooth").
  `R.smoothSequence(ks)` (`ClassicRig.luau`) runs one monotone cubic through the same keys, baked at 30 keys a
  second with Linear easing: motion stops only at turning points and holds, every key is still hit exactly, so
  lengths and hit times do not change. Keep the sparse keys in `<Archetype>Anims.luau` for editing. A sequence
  that differs from its smooth copy by under 2 degrees (a calm idle) needs no re-publish.
- **Curve rotation as a rotation vector** (`ToAxisAngle`, axis * angle), not Euler angles: Euler channels wrap on
  big swings and the curve passes far from the key.

## Overlays: extra bones on top of an archetype (2026-12-05)
A creature with parts its archetype does not have (a hydra's two side necks) keeps the archetype's animations and
gets an **overlay**: a set in `Style/ClassicRigs/<Overlay>Anims.luau` that keys only the extra bones.
- `Loop` always plays (priority Idle; a length different from the calm idle so they drift apart). One overlay
  animation per shared action that should involve the extra bones, named like the action, with the **same
  length and hit time**; the game plays both together (`ClassicRigAnimator.Overlays`, model attribute `Overlay`;
  `handle.action` / `stopAction` need no change, hold and `from` apply to both).
- Never key an archetype bone in an overlay. Sequences in the place: `Overlay<Overlay><Name>`.
- Preview without a playtest: load the archetype's sequence and the overlay's on one Animator and step both.
- First one: `SideNecks` (Loop, AttackBite, Summoned, Downed), published 2026-12-05.

## Changelog
- 2026-12-06: game side: steady travel between position updates, `Options.speed` on `ClassicRigAnimator` (vault
  copy updated), the stop-at-every-key limit of `R.keyframeSequence` (measured). Owner approved the smooth bake: 42 of the 47
  live animations re-published with `R.smoothSequence` (new ids in each `<Archetype>Anims.luau` `assets`).
- 2026-12-05: overlays (`SideNecks` for a hydra); `ClassicRigAnimator` vault copy updated.
- 2026-12-03: note created after one project's first creature set (actions, calm idle, fidgets; Summoned 1.2 s -> 2.0 s
  on owner feedback; `ClassicRigAnimator` vault copy updated with actions, fidgets, preload).

- 2026-12-05: Biped `AttackSwing` (0.7 s, hit 0.3) for bipeds with arms, tuned on four bodies at once; an
  edit-mode loop (`Animator:StepAnimations` each frame) + `capture_video` gave the owner's video without a playtest.

## Related
- [[Visual Style]]
- [[Classic Rigged Models]]: the rigs, archetypes and Walk / Idle these build on
- [[Classic Stud Style]]
