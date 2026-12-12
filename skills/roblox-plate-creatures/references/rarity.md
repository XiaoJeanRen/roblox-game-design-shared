# What makes a creature look rare

A player must see which row a creature belongs to before reading its name tag: in the world at 60 studs and in
an Index cell. Rarity is shown by **adding kinds of cue row by row**, never by more small detail (detail density
is the same for every row: a common is as finely built as a rare one).

These rows are for a collect game whose areas (sets) have common creatures, a rarer one, very rare ones and a
boss; map the project's own slots onto them. Sizes are relative to the set's common size band (your team sets
the bands), so the rule holds in every set. Each row keeps the cues of the rows above it in the table.

| Row | Size | Silhouette | Glow | Materials and colour | Build |
|---|---|---|---|---|---|
| **Common** (always spawning) | inside the set's common band | the animal itself plus **one** signature feature made of its own anatomy (tusks, ears, a crest, shoulder blades); nothing wider than the body | eyes, plus at most one small spot (a mouth, a wound) | 2 materials, 1 accent | `merge=True` |
| **Rarer** (spawns less) | top of the band or up to 1.2 x it | **one added silhouette part that is wider or taller than the body** (antlers, horn curls, a sail, a banner) | eyes + one built structure (a core, a lantern) | 3 materials: one that no common of the set has (cloth, moss, metal, wool) | merged; `"keep_smooth"` if it has cloth or big horns |
| **Very rare** (small chance) | 1.2-1.4 x the band | a **body plan no other creature of the set has** (the only flyer, the only upright beast, eight legs, a weapon) | glow that reads from far: eyes and a body part (claws, a mane, a chest) | 3 materials, 1 accent used on a bigger area | separate pieces (`merge=False`) |
| **Rarest** (smallest chance) | the biggest non-boss of the set, 1.5-1.7 x the band | **two** added parts (a crown and something carried or grown: a building on the back, three heads, a hollow) | a body-scale light: the glow is part of the silhouette (a glowing abdomen, a hollow full of fire, a shrine) | 3-4 materials; from the tiers that have gradient name tags upward the accent may be a pair (two hues side by side: aurora, stained glass) | separate pieces |
| **Boss** | 2.5-3 x the band | reads as a landmark: one huge feature (horn span, wings, fists) and a second material mass | glow inside structures, never the whole body | strong contrast between two masses (pale skull against dark shag) | separate pieces, a boss's plate count |

Rules that hold across rows:
- **One step per row.** A common with wings and a glowing chest leaves nothing for the rows below it; when a
  common looks too plain, enlarge its one feature instead of adding a second.
- **Size is the first cue and the cheapest.** A model already built can move down a row by being shown bigger
  (`Model:ScaleTo`); studs stay 1 stud, so it also looks finer.
- **The added part must change the outline**, seen at Index-cell size. A second colour, a pattern or small
  spikes do not count.
- **Glow area grows, glow colours do not multiply**: one accent hue per creature up to the tiers with gradient
  name tags. Night moods make any glow read stronger: a common with a big glow reads rare there.
- Later sets repeat the ladder at a bigger size: set N's common may be as big as set N-2's rarest, so judge
  a creature against its own set's band, and put the set side by side before approving the last one.
- The same species at a rarer **variant** (shiny, ghost) is a tint or an effect over the model, not a rebuild:
  keep value contrast in the vertex colours so a tint still shows plates.
