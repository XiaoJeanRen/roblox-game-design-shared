---
type: workflow
---

# Sound Rules

Read before adding, choosing or replacing any sound effect in any project.

## The problem these rules fix
AI picks sounds that are "rich and effective" for every event. In the owner's earlier projects this made almost every feedback sound long and busy: attention gets pulled away and the game is noisy.
The owner prefers **simple, short** sounds.

## Rules
1. **AI does not choose the final sound.** AI cannot hear and judges "feel" badly. AI loads the
   [[Sound Library]] into Studio; the owner listens and picks. AI then wires the picked id, or the owner swaps the
   `SoundId` on the existing Sound object.
2. **Size the sound to the event: importance x how often it fires.** Decide the tier *before* looking for a
   sound. When unsure, pick the smaller tier.

   | Tier | Fires | Examples | Max length |
   |---|---|---|---|
   | 1 Constant | many times a second / every click | number count-up ticks, button click, hover | 0.3 s |
   | 2 Frequent | every round or every few seconds | confirm, purchase, upgrade, landing | 0.6 s |
   | 3 Occasional | a few times per session | rare drop, new area | 1.2 s |
   | 4 Milestone | rarely, a real peak | top rarity, rebirth | 2.5 s |

   Length caps were proposed by AI on 2026-11-28; the owner approved a first batch of sounds sorted by these caps
   and did not object.
3. **Fanfares, jingles and multi-layer "magic" sounds are tier 4 only.** An upgrade or a common reveal is not a
   milestone.
4. **A sound that repeats must end before it fires again.** A 1.5 s sound used as a count-up tick stacks on
   itself; this is the main cause of "noisy".
5. **Vary pitch, not assets.** For streaks and count-ups, reuse one short sound with rising `PlaybackSpeed`
   instead of adding more sounds.
6. **Not every event needs a sound.** If a tier 1 sound already covers the moment, don't add a second one on top.
7. **Skip sounds ripped from other games or operating systems** (names like "Minecraft ...", "Windows XP ...").
   Copyright risk, and they can be taken down.
8. **Sounds live in the place, code only plays them by name** (a folder under `SoundService`), so the owner can
   swap a `SoundId` in Studio without a code change.

## Workflow: a project needs sounds
1. List the events that need a sound and give each a tier (rule 2).
2. Run the installer script from [[Sound Library]] in Studio (Edit). It creates `SoundService.SoundLibrary`.
3. Tell the owner which tier folder to listen to for which event. The owner picks.
4. Wire the picked ids into the project's own sound folder. Delete `SoundService.SoundLibrary` when done.
5. If nothing in the library fits, find new candidates ([[Sound Tools]]), put them in a temporary
   `SoundService.Audition` folder sorted by measured length, and let the owner keep / reject. Add the kept ones
   to [[Sound Library]].

## Changelog
- 2026-11-28: created from one project's sound audit and the first audition round.

## Related
- [[Audio]]
- [[Sound Library]]
- [[Sound Tools]]
