# Review checklist for Blender renders

For whoever judges a build before the owner sees it: the builder on its own work (SKILL.md section 4) and the
director on a builder's work (section 10). Take the views yourself (`look`, `mode="angles"`,
`shading="material"`); do not judge from the builder's description.

Views: (a) 3/4 front, (b) side, (c) 3/4 back, (d) straight back, (e) from below, (f) face close-up from the
front, (g) one front and one hind limb close-up, (h) each join named in the sheet, (i) **the 3/4 front again at
`max_size` 160**: the Index cell and a far minion are that small.

Each check is pass / fail; a fail gets one numbered fix.

| # | Check | Pass when |
|---|---|---|
| 1 | Silhouette at small size | In view (i) the animal and its signature feature can be named without knowing the brief; the signature feature is not hidden by the body from the front or the side |
| 2 | Proportions | `report()` within 5 % of the sheet; head 1.1-1.3 x anatomy; the body is not a box from the side (back line and belly line both curve or step); legs are not longer than the body is tall unless the sheet says so |
| 3 | Mass | Seen from the front it is at least as wide as the sheet says; a skeleton creature has enough bars that the far side does not show as empty sky through more than about a third of the rib cage |
| 4 | Detail density | Against the approved creature of the same recipe at the same zoom (`references/img/`): similar plate sizes, no face of the body larger than about 1/4 of the body left plain; box count inside the sheet's range; skull sides and back under a helmet or hood still carry steps or cracks |
| 5 | Palette | Only the sheet's colours; each material shows at least three tones; light on top, dark underneath; one accent; nothing reads black, nothing reads clean / pastel (write darker, greyer) |
| 6 | Stud look | Stepped, upright stacks; studs surfaces 0.5 wide or more exist on the skull, back and limbs; horns, teeth, claws, sockets are `smooth`; no turned plates in a non-merged studs mesh without a frame |
| 7 | Connections | From below and in each join close-up: every chain touches end to end; no plate floats; nothing hangs in the air; a part meant to be attached overlaps its base by 0.05 or more |
| 8 | No poke-through or z-fighting | No dark core or inner part breaks the surface; no two faces flicker in the same plane (turn the view a little: a flicker changes); mirrored parts do not interpenetrate on the middle line |
| 9 | Limbs | Bent segments, a knob at each joint, feet with toes / hooves / claws; front legs hang from a shoulder with a blade, hind legs from a hip block |
| 10 | Back and underside | The back view carries as many parts per area as the front; the underside is not one flat plate |
| 11 | Glow | Inside a built structure, stepped dark -> light -> near-white; area as the rarity row allows; **every glow can be seen in view (i)** (behind bars only with gaps of 0.35 or more; otherwise it sits on the front surface in a setting) |
| 12 | Eyes | Big (about 30 % of the skull's width each on a skull face), in a dark socket, visible from the front and the side (front-facing skull eyes: the dark socket wrapping the corner is enough from the side); two sockets do not read as glasses |
| 13 | Rig-ready split | Bone names, parents and pivots are the archetype's; each moving part (jaw, tail, wing, big ear) is its own bone; no box of one bone reaches so far into a neighbour that the walk's swing will tear it out; `walk_clearance` clear on both sides, `ground_check` dips under 2 % of the size; `ground` within 0.05; a held item clears the body and the opposite leg at both ends of the arm swing (22 deg) |
| 15 | Held weapon | The blade's flat lies in the forward-up plane (thickness sideways) and its cutting edge faces forward in the rest pose; with the right arm turned to 150 and to 50 degrees about the sideways axis (the `AttackSwing`), seen from the side, the edge leads and nothing touches the head or the other arm; the grip passes through the fist with the pommel below it; the rest pose reads ready (blade up, tip above the head, clear of ears and horns by 0.3). A flat part drawn with `stick` in one plane shows its outline square to that plane (`roll=90`), not a line |
| 16 | Boss, very rare, rarest | Against the set’s "rarer" creature and the previous boss in numbers (playbook section 8b): a boss is longer and taller than the last boss and has thicker limbs than its animal scaled up; a very rare one has a body plan and a covering no neighbour has and glow on three parts; the rarest carries a body-scale light whose back face is built. A skull face does not read as a robot (brow wedges, sockets not square, lights off-centre) |
| 14 | Rarity row | The row's cues from `references/rarity.md` are all present and no cue of a rarer row was added |

## Writing the fixes
- Numbered, most visible first. Each fix: where (bone, part, view), what is wrong in one clause, the change **in
  numbers** ("antler main beam: 0.22 -> 0.34 thick, tip z 9.4 -> 10.6").
- "Make it better / more detailed / less boxy" is not a fix: the builder has no taste to spend. If you cannot
  give the number, look again until you can, or build that part yourself.
- Do not send more than about eight fixes in a round; a build that needs more failed on the sheet, not on the
  builder: rewrite the sheet section instead.
- At most two fix rounds. After that the director finishes the creature and writes the cause into the skill as
  a general rule (what kind of instruction was not followed or could not be followed, not this creature's
  details).
