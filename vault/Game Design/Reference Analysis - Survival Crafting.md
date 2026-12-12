---
type: reference-analysis
date: 2026-11-18
---

# Reference Analysis - Survival Crafting

Prepared 2026-11-18 for the owner to go through with the AI **before** designing. This file only analyzes references.

Evidence labels: **[API]** = Roblox public API read today; **[page]** = public web page read today (source named);
**[3rd-party]** = fan / guide / hosting sites of uneven quality, worth checking in-game; **[unverified]** = from memory, not checked today.

Gameplay video transcripts could not be extracted this session (the browser pane ran hidden, so YouTube never rendered
the transcript panel; the caption endpoint returned empty). Loops below are checked against store descriptions,
wikis, guides and review aggregates instead.

---

## 1. Abiotic Factor (PC / consoles, Deep Field Games, publisher Playstack)

**Facts** [page: Steam store, Wikipedia, steamcharts]
- Early Access 2 May 2024; 1.0 on 22 Jul 2025 (PC, PS5, Xbox Series). Post-launch update "Cosmic Companions" 4 May 2026.
- Steam reviews: 96% positive of 29,532 English reviews (Overwhelmingly Positive); last 30 days 94% of 561.
- Metacritic PC 88 (4 critics); OpenCritic 83% recommend; PC Gamer 92.
- Sales: 250K in 8 days, 600K in 3 months of EA, 1.5M by Aug 2025 (includes PS Plus / Game Pass launch deals).
- Co-op 1-6 players, online + LAN + cross-platform.

**Player counts** [page: steamcharts, read 2026-11-18]
| Period | Avg players | Peak |
|---|---|---|
| EA launch, May 2024 | 7,166 | 21,636 |
| 1.0, Jul 2025 | 6,592 | **29,195 (all-time)** |
| Aug 2025 | 11,459 | 24,059 |
| May 2026 (Cosmic Companions update) | 5,110 | 10,602 |
| Oct 2026 | 2,502 | 4,247 |
| Now (2026-11-18) | 2,645 current | 24h peak 2,728 |

Pattern: a steady 2-4K daily base, with spikes of 2-5x at every big content update (Aug 2024, Feb 2025, Jul 2025, May 2026).
Players come back for new content in an existing world rather than staying continuously.

**Core loop**
- Minute to minute: explore a facility sector, scavenge containers, fight or avoid creatures, manage hunger / thirst /
  fatigue / hazards, carry loot home. Lights and power sockets go out at night (21:00), so power must be stored in batteries.
- Session: pick a goal (a recipe you need, a keycard, the next door), go out, come back, craft at benches, upgrade the base.
- Long term: a linear story spine. New sectors open through crafting (gear that lets you pass a hazard or lock), plus
  "portal worlds" (Anteverses). Main game about 50-70 h; full completion about 100 h [page: Wikipedia; vaporlens aggregate].

**Progression structure** [page: wiki Locations, Wikipedia]
- Facility sectors (wiki list): Office, Manufacturing West, Cascade Labs, Security, Hydroplant, Reactors, Residence.
- 13 required portal worlds plus 4 optional major and 3 minor ones. Optional ones gated by a specific item or a higher
  tier of the Keypad Hacker.
- Anteverse portal worlds reset twice a week, so they are revisitable resource farms; the facility itself persists.
- Character: choose a PhD class, traits, level up skills by using them (RPG-style XP + perks).
- Tech: a long recipe tree fed by new materials from each new area. PC Gamer's reviewer said the tech tree kept
  "constantly feeding us weird things to build" [page: search snippet].

**Base and outpost rules** [page: TechRaptor guides via search; 3rd-party]
- Placing a Crafting Bench marks an area as a base; from then raids can happen there.
- Raid types include portal storms (enemies head for the nearest bench); one bench upgrade cancels portal storms;
  other raid types still happen. Some players report enemies spawning inside bases [3rd-party].
- Bases are built inside existing office/lab rooms: you "move into" a furnished space rather than building from zero.
  Reviewers liked this. Multiple bases are possible; players move loot with carts, forklifts, vehicles and teleporters [page: Steam store].
- Criticism: no snap grid / weak placement precision; raids called repetitive; some players never worried about defense [page: search summary].

**Co-op and save model** [3rd-party: hosting guides]
- One world save per group. Characters are stored **inside the world** (no separate character slot); job and level are per save.
- Listen-server co-op ends when the host quits; an official (Windows) dedicated server keeps the world up without the host.
- Death penalty is a world (sandbox) setting: from keep everything to drop all in a recoverable death bag;
  default keeps equipped + hotbar. Many other sandbox sliders (reviews list "customizable sandbox settings" as a plus).

**Story delivery** [page: Wikipedia, Steam]
- Environmental: audio logs, emails / computer terminals, voiced NPC scientists and traders, with a 1990s
  research-facility comedy tone. Story is linear but players set their own pace; it unlocks areas rather than cutscenes driving play.

**Who plays it** [page: vaporlens review aggregate]
- Most praised way to play is co-op with friends; solo is called well-paced early but harsh late.
- Player types the aggregate finds: co-op groups dividing roles; methodical solo base builders; Half-Life / SCP lore fans; grind-focused veterans who drop off late.

**Why players find it fun (recurring in reviews)** [page: vaporlens aggregate weights, PC Gamer, others]
- Survival-crafting itself (top theme) and "huge amount of content".
- Works solo and in co-op; co-op called near perfect, groups split roles.
- Level design and atmosphere ("immaculate level design", Half-Life / SCP feel, humor, charm).
- Rewarding progression: each new area gives new materials which give new strange things to build.
- Building and enjoying a home base; one reviewer said at least half their time went into it.

**Recurring complaints**
- Disappointing ending / weak final boss; tedious late game; bullet-sponge enemies; ammo grind; game feels too long.
- No minimap / compass, unclear guidance (slow, confusing start until the facility layout clicks).
- Performance: stutter between areas, crashes (Unreal).

Owner's impressions (2026-11-18):
- Loves the **early game** most: different tools at different places to gather materials; wiring and placing machines
  (benches, sockets, lights, teleporters) to run the base; upgrading gear; trying different weapons and equipment;
  exploring areas for new materials; pushing carts; beating new enemies; playing different builds with friends.
- Never finished it. Kept playing for the loop of **gathering materials and managing the base**, not for the story or the ending.

---

## 2. 30 Floors Up (Roblox, universeId 10772879271)

**Facts** [API, 2026-11-18]
- Created 2026-10-25; updated 2026-11-18; 15.1M visits; about 7.0K CCU at read time (8.1K earlier the same day per the brief);
  80.0% likes; max 30 players per server, gameplay parties of 1-4.
- Description: stranded 30 floors above a zombie apocalypse, survive 100 days; scavenge food, store water,
  barricade the apartment, stay quiet; build rooftop shelters, help neighbors, choose an escape.
- Game passes [API]: Save Slot 2 (R$999), Save Slot 3 (R$999), Locksmith class (R$1,299), Survivor Bundle (R$1,999),
  weapons (Spoon, Lucille, Deadweight, Fists, Shove), Infinite Stamina, Custom Music Radio, VHS Camcorder, Supporter.

**Core loop** [3rd-party: game.guide, roonby; details not verified in-game]
- Minute to minute: search apartments / cupboards / storage on your floor and nearby floors, avoid zombies in the
  halls; noise matters (sprinting, hammering, dropping metal, radio and generator attract them); lockpicking.
- Daily cycle (reported 10 min per day, short night): ration food and water, collect rain, keep doors braced.
  Scripted pressure days (water and power cut early on, door attacks, a migration, bandits demanding supplies every 10 days).
- Run: survive to day 100 **or** escape. Escapes need tools, keys, NPC quests and opening new floors (Floor 29, 32, Floor One ending added by updates).
- Neighbors knock on your door; helping can pay off or be dangerous (peephole and door chain to check first).

**Base / barricade mechanics** [3rd-party]
- The base is your fixed apartment, not a free-build plot. Doors have integrity values; boards add integrity;
  heavy furniture (chairs, tables, couches, bookshelves) braced against a door holds it; a Caretaker class repairs doors.
- Small builds: rooftop lean-to shelter, pigeon traps, cooking station, seedlings that need watering.

**Persistent vs per-run**
- Per run: day count, inventory, apartment state, NPC quest state, food and water.
- Persistent: cash and gems (codes and play), classes bought in the lobby (13 classes, 250-900 cash; e.g. Scavenger,
  Plumber, Electrician, Cook, Night Watch, Medic), Robux passes (weapons placed in your bag each match).
- Save model: Update 2 added saved campaigns (a free slot plus two paid slots). Before that, a full 100 days was about
  16-17 h in one sitting with no save [3rd-party]. Lobby with elevators, solo or party up to 4.

**Why fun (inferred from design and update notes, no review aggregate available)**
- Tension from a small, fully known space you defend; noise rules make every action a choice.
- Daily rationing and scripted crisis days give clear short goals.
- Neighbors and floors to unlock give a light story and new places as the run goes on.

Owner's impressions (2026-11-18):
- Boring at first, but it has a pull that made them reopen it again and again to explore different floors and rooms.
- Liked: filling different containers with water, finding food, building pigeon traps from wood / screws / hammer /
  screwdriver, unlocking vents to reach places that were closed, using different tools at different spots to trigger events.
- Disliked: once you know what every location does, each save plays smoothly and you know the most efficient route,
  so it **ends up boring**. Not much base management.
- AI note: the late-game boredom is the known weakness of fixed hand-made content (solved knowledge). The pull came
  from discovery (what does this tool do here?), which runs out.

---

## 3. Roblox persistent survival-crafting / base-building / exploration family

All numbers [API] read 2026-11-18 (CCU is a single snapshot; time of day changes it by 2x or more).
"Persistent" here means progress or base survives leaving the game. Private-server flags could not be read from
public APIs without login; noted only where the description says so.

| Game (universeId) | CCU now | Visits | Created | Updated | Likes | Persistence / base | Core loop (short) |
|---|---|---|---|---|---|---|---|
| Build and Survive (7434179990) | 3,542 | 275.6M | 2025-03-25 | 2026-11-14 | 96.7% | "Everything autosaves"; free build base; friends can co-build | Build a base anywhere on your plot, monster waves each round test it, earn and expand [description] |
| Fust Survival (10769082317) | 1,629 | 6.6M | 2026-10-03 | 2026-11-18 | 80.0% | Saves on your server until a weekly Friday wipe; base building, raiding | Rust-like: wash up with a rock, gather wood/stone/ore, smelt, craft tools, build and raid bases (PvP) [description] |
| Lumber Tycoon 2 (2471084) | 1,385 | 1.34B | 2009-07-30 | 2026-11-14 | 87.7% | Saved land plots; max 6 per server | Explore biomes for wood types, haul logs by truck, process, sell, build a house on your plot [description; loop from memory, unverified] |
| Project Delta (2862098693) | 1,146 | 166.7M | 2021-08-26 | 2026-10-09 | 77.6% | Persistent stash; inventories reset with big updates | Extraction shooter: scavenge a post-nuclear map, PvP, extract with loot [description] |
| Apocalypse Rising 2 (358276974) | 1,086 | 203.1M | 2017-06-11 | 2026-11-13 | 85.8% | Persistent character inventory; no base | Open-world zombie survival shooter: loot towns, repair vehicles, 1,000+ cosmetics from exploration [description] |
| Fallen Survival (3747388906) | 816 | 51.0M | 2022-07-15 | 2026-11-16 | 84.9% | Base + items saved on your last server; weekly Friday wipe; private servers exist ("private = force wipe") | Rust-like PvPvE: harvest, craft, build, raid, fight NPCs and bosses, vehicles, monuments [description] |
| Booga Booga [Combat] (4154513353) | 729 | 271.4M | 2022-12-03 | 2026-11-17 | 81.4% | Tribe bases per server [unverified] | Gather, explore caves, build bases, attack other tribes [description] |
| Islands (1659645941) | 431 | 2.36B | 2020-04-08 | 2026-01-19 | 89.8% | Your own persistent island | Build an island, farm, raise animals, sell, fight mobs and bosses, cook [description] |
| The Survival Game (3989768869) | 226 | 336.0M | 2022-10-03 | 2026-10-22 | 82.3% | Shelters, kingdoms [save details unverified] | Medieval survival: food, shelter, form kingdoms with other players [description] |
| Oaklands (3666294218) | 221 | 61.9M | 2022-06-17 | 2026-11-17 | 88.6% | Persistent sandbox plot | Chop, mine, process, automate, build [description] |
| (borderline) Build a Haven (7661385356) | 1,375 | 58.3M | 2025-05-08 | 2026-11-04 | 86.1% | Persistent base, offline earnings | Cozy survival-themed tycoon: build beds, fires, food for travelers [description] |

Top 3 loop check: Build and Survive and Fust Survival loops come from their own descriptions plus a third-party page;
Lumber Tycoon 2 loop is from memory [unverified]. No transcripts (see top note).

Observations
- The current persistent family is small: no persistent game in the list is above 3.6K CCU; the biggest
  (Build and Survive) is a wave-defense builder, not an exploration game.
- Rust-likes (Fust, Fallen) use **server-scoped** saves with weekly wipes, i.e. persistence that still resets.
- Several mega-visit persistent games are old (Lumber Tycoon 2 2009, Islands 2020, Booga 2018-2022 lineage):
  the young audience clearly played persistent crafting at scale before (1.3B and 2.4B visits), but those games now sit at a few hundred to 1.4K CCU.
- No Roblox game found that is close to Abiotic Factor (persistent co-op world + area-gated story + exploration).
  Searches for "abiotic", "outpost", "ship", "cruise ship" found nothing in this space.

**Run-based family for comparison** [API, same snapshot]
| Game | CCU now | Created | Likes |
|---|---|---|---|
| 99 Nights in the Forest | 79,315 | 2025-03-04 | 90.5% |
| 13 Days to Escape | 15,515 | 2026-10-09 | 81.6% |
| 100 Days at Sea (raft base, "open-world survival", runs) | 12,733 | 2025-11-14 | 97.0% |
| Dead Rails | 12,655 | 2025-01-01 | 92.5% |
| Lethal Ape | 8,367 | 2023-11-10 | 88.1% |
| 30 Floors Up | 6,995 | 2026-10-25 | 80.0% |
| a dusty trip | 6,986 | 2024-02-16 | 90.0% |
| Survive the Apocalypse (loot city, build defenses, waves, 100 days / escape) | 5,044 | 2025-11-04 | 94.1% |
| Survive Overnight in a Mega Store | 3,130 | 2025-01-09 | 94.9% |
| Survive Deep in the Woods | 1,322 | 2026-08-13 | 90.5% |
| Raft 101 Survival | 1,273 | 2025-09-07 | 89.0% |

Owner's impressions:

---

## 3b. Loot-storage family (added 2026-11-18 after the owner named The Storage)

[API, 2026-11-18]
| Game (universeId) | CCU now | Visits | Created | Updated | Favorites | Loop (from description) |
|---|---|---|---|---|---|---|
| The Storage (4756005135) | 30 | 55.2M | 2023-06-10 | 2026-11-16 | 743K | Explore storages, collect loot, get gear, find strange things; claim a storage as your base and build; a basement for a harder mode. Genre Survival/Horror, 40 players per server |
| Storage Hunters: Open World (10261267004) | 8,705 | 152.0M | 2026-06-02 | 2026-11-17 | 425K | Bid on lockers at auctions, load loot into your vehicle, drive back to your shop, sell, upgrade the shop, unlock areas; rare mutations (gold, diamond, rainbow). Simulation/Tycoon, 8 per server |
| Storage Jackpot (10765943642) | 75 | 0.35M | 2026-09-10 | 2026-11-17 | 23K | Break open storage units and containers, sell, upgrade warehouse / equipment / staff |

Observations
- The Storage proved demand once (55M visits, 743K favorites) but now holds about 30 CCU. Not checked: why it fell
  (PvP, exploiters, content drought?). Worth a look at its reviews / update history before borrowing from it.
- **Storage Hunters shows the "loot, bring it home, upgrade your base" loop is working right now at scale**
  (152M visits in 5.5 months, 8.7K CCU). It is a tycoon, not survival: no monsters, no PvP, random loot plus
  mutation rarity as the hook.
- Random containers fix the owner's 30 Floors Up complaint: when what's inside is random, knowing the map doesn't
  "solve" the game.

Owner's impressions (2026-11-19): The Storage is very old and its play is repetitive.

---

## 3c. Added references (owner, 2026-11-19), analysis pending
- **I Am Future: Cozy Apocalypse Survival** (PC): survival on a high-rise rooftop in a flooded future city. Owner likes the
  high-rise + flood setting (also linked to 30 Floors Up's top-floor escape). Loop, players and why-fun: to research.
  - Owner's impressions (2026-11-19): same reason as Hobo. Start from a small base area, gather, build the base, get
    better tools, gather more, and loop endlessly.

- **Hobo: Tough Life** (PC): the owner gets a strong feeling of gathering materials, upgrading gear and exploring. To research.
  - Owner's impressions (2026-11-19): the best part is gathering more materials, training skills so gathering goes
    smoother, crafting better gear, earning more money. No single peak moment: the game **always makes you want to open
    the next bin or find the next item**.
  - AI note: two blocks behind that pull. (1) **Cheap, frequent containers with random contents**: each bin is
    seconds of effort and a small surprise, so "just one more" never stops. (2) **Progression that improves the loop
    itself**: skills and gear make gathering faster or better, so getting stronger feels like gathering more.

---

## 4. "Why fun" synthesis

**Moments players repeatedly love** (across Abiotic Factor reviews, Roblox descriptions and update notes)
1. **Finding the thing that opens the next area**: a new keycard, tool or recipe that turns a locked door into new loot (AF progression praise; 30 Floors Up's tools/keys/floors; Islands/LT2 new biomes).
2. **The home base becoming "ours"**: groups spend half their time building and decorating; AF players liked moving into an existing room more than building from scratch.
3. **Co-op role split and chaos**: AF's most praised mode; Roblox games advertise "with friends" and parties of 4.
4. **A long tech tree that keeps giving weird new items**: the steady feed of new things to craft.
5. **Tension against a known threat**: night power cuts / raids in AF, noise and door integrity in 30 Floors Up, waves in Build and Survive.
6. **Found story**: logs, emails, NPC neighbors and traders as reasons to explore, not cutscenes.

**Design blocks that bring players back** (no retention data is public for these games; this is inferred from the evidence)
- D2-7: an unfinished goal saved in place (saved campaign / persistent base); daily-cycle pressure; a short list of next unlocks; friends waiting in the same world.
- D8-28: new areas and tiers still ahead; base expansion and decoration; Anteverse-style resetting zones to farm;
  big content updates (AF player count jumps 2-5x on every update; Roblox Rust-likes use weekly wipes to restart competition).
- What drives people away (AF complaints): unclear guidance / no map, grindy late game, sponge enemies, weak ending.

**Young Roblox audience and persistent crafting**
- Roblox audience 2025: under 13 = 35%, 13-17 = 38%, 18+ = 27% (18+ growing fastest) [page: Naavik, State of UGC Games 2026].
- Persistent crafting games have huge lifetime visits (Islands 2.36B, Lumber Tycoon 2 1.34B, The Survival Game 336M,
  Booga Booga 271M) so the audience has played them, but current CCU in the family is low.
- Size today (snapshot sums): persistent survival-crafting / sandbox listed above about **11-12.6K CCU combined**;
  run-based survival listed above about **153K CCU combined** (99 Nights alone 79-91K). Roughly 13:1 in favor of run-based.
  The largest persistent game (3.5K) is about half of 30 Floors Up alone.
- 99 Nights reportedly peaked at 14.2M concurrent [page: PC Gamer headline via search].

Owner's impressions:

---

## 5. Scope warning

**What Abiotic Factor needed** [page: Wikipedia]
- About 10 people at Deep Field Games, working remotely, plus a publisher (Playstack), a venture fund and a NZ$150K government grant.
- Development from early 2022: public demo Oct 2022, playtest Dec 2023, Early Access May 2024 (~2.3 years), 1.0 July 2025 (~3.5 years), then continued major updates.
- Content at 1.0: 7 facility sectors, 13 required + 7 optional portal worlds, classes and skill tree, hundreds of recipes,
  voiced NPCs, audio logs, raids, power system, vehicles and teleporters, 50-70 h story; Unreal Engine with its own optimization problems.
- Even with that team, players still criticize navigation, the late game and the ending.

**Solo + AI Roblox developer**
- Roughly one person versus ten, and about 30+ person-years of AF work (10 people x ~3.5 years, estimate) before 1.0.
- Hand-built, story-gated areas are the most expensive part of AF (each area = layout, enemies, loot tables, recipes, logs).
- Roblox survival hits in this snapshot are mostly run-based (replayable content, short sessions); the persistent
  ones that last are either systemic sandboxes (LT2, Islands, Oaklands) or Rust-likes with wipes, which reuse one map
  rather than adding hand-made story areas.
- 30 Floors Up shows a smaller-scale data point: one building, a few floors, 13 classes, added floor by floor through updates.

Owner's impressions:

---

## Sources
- Steam store: https://store.steampowered.com/app/427410/Abiotic_Factor/
- steamcharts: https://steamcharts.com/app/427410
- Wikipedia: https://en.wikipedia.org/wiki/Abiotic_Factor
- Review aggregate: https://vaporlens.app/app/427410/abiotic_factor
- Abiotic Factor wiki Locations: https://abioticfactor.wiki.gg/wiki/Locations
- TechRaptor raid / power guides; GameServerKings and Supercraft hosting guides (save model, sandbox) [3rd-party]
- PC Gamer review https://www.pcgamer.com/games/survival-crafting/abiotic-factor-review (quotes via search snippet)
- 30 Floors Up: https://www.game.guide/30-floors-up/survival-guide , /shop , /updates ; roonby guide; Pocket Tactics codes [3rd-party]
- Roblox APIs: omni-search, games.roblox.com/v1/games, /v1/games/votes, apis.roblox.com game-passes (2026-11-18)
- Naavik: https://naavik.co/deep-dives/the-state-of-ugc-games-2026/

## Related
- [[Game Design]]
- [[Game Design Process]]
