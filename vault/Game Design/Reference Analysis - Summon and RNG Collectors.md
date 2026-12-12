---
type: reference-analysis
date: 2026-11-30
---

# Reference Analysis - Summon and RNG Collectors

Phase 2 step 0 style analysis, done with the owner on 2026-11-30 **before** any design. This file only analyzes references.

Evidence labels: **[owner]** = the owner's own play and screenshots (strongest here; the owner played both games);
**[creator]** = what the owner heard the game's creator say (creator's claim); **[3rd-party]** = guide sites;
**[unverified]** = AI inference or memory, not checked in game.

Status: Summon a Pet Army done; Slime RNG done (owner confirmed 2026-11-30); Pet Simulator X first pass only (kept as
comparison, discontinued); Pet Simulator 99 done (owner confirmed 2026-12-01); Steal an Egg done (owner confirmed 2026-12-01); Grow a Garden done (owner confirmed 2026-12-01).
No further references planned yet.
Extra label for these: **[wiki]** = Pet Simulator fandom wiki (community-edited); **[API]** = Roblox public API.

---

## 1. Summon a Pet Army (Roblox)

**Core loop** [owner]
- Out in zones (active, short): attack an animal (the player has a basic attack) → defeat it → press Summon right away →
  it joins the army and fights with you → take on stronger animals and the zone boss → boss defeated: you get the boss
  animal and the next zone opens ("Defeat it to open ZONE 8").
- At home (idle, long): equipped animals make passive money → buy training (a drum station that raises the **player's**
  power), more summon slots (exponential prices, e.g. 1.6B), banners (power multipliers, 850M → 20T).
- Rhythm: day/night is only a respawn timer. Day is long; night lasts about 10 s and doubles home income.
  Rare spawns in a zone are announced.

**Mechanics and design intent**
| Mechanic | Intent [unverified unless marked] |
|---|---|
| Defeat → summon | Core fantasy "what I beat becomes mine". The army is visible on screen: flex and clip-friendly. Snowball: each win makes the next easier. |
| One paw number per animal [owner: higher = stronger and richer] | One number to compare; no separate attack / speed / income stats for young players. Equip Best compares for you. |
| Training raises the player, not the animals [owner] | Animals are disposable and swapped often. Upgrades on the player persist across swaps, so swapping is always a pure gain. Banners follow the same rule. |
| Sizes Tiny-Huge + Fuse Altar (3 same → roll a size) [owner] | 8 species x 5 sizes = 40 targets per zone from one model scaled. Reason to farm low zones. Fusing turns duplicates into hope (a sink and a second RNG). |
| Day/night + rare spawn announcements [owner] | Appointment timer ("new wave in 0:47"); short 2x night pulls players home; announcements make the whole server move together. |
| Pet HP, enemies target pets first, player death = fight lost, everything resets on leaving combat [owner] | Light tension without real combat skill. Losing costs nothing and points the player back to the home upgrade loop. |
| Boss gate per zone [owner] | **Hard wall**: a clear goal, and a guaranteed signature collectible. |
| Index, 8 per zone, completion gives permanent buffs (+10% income, +1 Mystery Soul) [owner] | Collection becomes power; "???" silhouettes and Boss / Secret / Eternal slots are curiosity hooks. |
| K → M → B → T economy; "+" and "x4 power for 20 Robux" next to the stat [owner] | Big-number dopamine; exponential sinks; paid offers placed at the pain point. |

The only real decisions: which zone, when to upgrade, which pets (and Equip Best decides that). Near-zero cognitive load, by design.

**Same formula as Steal an Egg** [owner, 2026-12-01]: players race each other for scarce rare spawns. Summon a Pet
Army drops the speed gate (speed still matters a little: bigger map, random spawn spots, speed sold in the shop) and
claims the animal by fighting instead of carrying. [AI] In both, **one stat decides who wins the race** (speed there,
power here), and that stat is the dev-product ladder (x speed, x power). In a contested race a multiplier means
winning against people, not only saving time, which is why it sells.

**Who gets a shared kill** [owner's memory, unverified]: probably the top-damage player for normal rares. Bosses scale
HP with player count and reward everyone with at least 25% of the damage (a "need 25% damage" message shows otherwise).
**Shadow enemies** (a chance on each respawn, in some zone) drop an egg that hatches a rare of that zone; the owner
got the reward after joining a shadow enemy someone else had brought to half HP. Normal and shadow enemies do not scale HP.
So the reference mixes winner-take-all and shared rewards.

---

## 2. Slime RNG (Roblox)

**Core loop** [owner, matches 3rd-party guides]
1. Roll a slime (rarity x variant) with your luck.
2. Equipped slimes auto-fight endless enemy slimes in the current zone → money and goop.
3. Money buys upgrade-tree nodes (luck, slots, loot, money, roll speed, enemy count...) and unlocks zones.
   **Tree upgrades survive rebirth.**
4. Each zone unlocked gives permanent luck (once only; re-unlocking after rebirth gives none [3rd-party]).
   Higher zones: stronger enemies, more money and goop.
5. Income flattens when slimes are too weak for the zone → spend goop to **rebirth**: money and zones reset,
   slimes / items / upgrades kept, luck rises.
6. Highest unlocked zone = best AFK zone.

**Central finding: every system feeds the roll.** Money, goop, zones, index rewards and rebirth all end up raising the
quality of the next roll. The game has one peak moment and everything serves it.

**Failure model** [owner]: slimes never die for good (they cool down and return); the player has no HP. A weak team in a
high zone only earns slower. **Soft wall** (the player decides when to push or rebirth) vs Summon a Pet Army's hard boss wall.

**Two layers of progress**: temporary (money, zones) and permanent (tree, slimes, luck). Money resets, but money spent on
the tree stays, so players naturally "spend everything, then rebirth": rebirth feels like a payout, not a loss.

**Roll structure** [owner]
- A roll can give a slime, a **Bonus** (an extra copy of the same slime) or a **clover** (luck multiplier 2x → 4x → 8x,
  can chain). The owner remembers three Bonuses in a row opening a 1000x luck wheel [unverified trigger].
- A whole tree branch upgrades the roll itself: More Clovers I-IV, Bonus Chance / Chains / Frenzy, Extra Roll,
  Bonus Column, Column Surge, many roll-speed nodes.
- Intent: **the core action grows richer over the whole game instead of new verbs being added.** Late-game rolls are the
  same button with many more possible outcomes.
- Reveal [creator]: the RNG game's focus is the moment of getting something. High rarities fall as a meteor while the
  shown rarity climbs fast (slot-reel anticipation). Fruits reuse the same reveal.
- With the full animation hidden (after Auto Roll), a small reveal strip stays at the top [owner]: feedback is compressed, never removed.

**Tutorial** [owner; creator studied Pet Simulator X's tutorial]
1. Manual roll with the slot animation (the most fun action first).
2. The slime auto-attacks and earns money (no combat teaching needed).
3. Roll two more: repetition plus a visible benefit (faster kills).
4. The Upgrade button appears only when money is enough.
5. The first tree node unlocks the Backpack: **the tree is the tutorial order**; features are bought, not explained.
6. Hard-coded rolls: two weak slimes, the third strong, only two slots → the player must learn to swap, and learns that rarity matters.
7. Earn more → tree again.
8. Unlock Auto Roll: not explained; one roll shows what it does. A hidden toggle turns the big animation off (new players watch, experts skip). Auto Roll is free, not paid.
9-10. Unlock the next zone → tutorial ends. [creator: in zone-unlock games the last tutorial step should always be unlocking the next zone.]
- After the tutorial, scripted milestone moments (zone N, roll N) give a meteor reveal or a rare paid dice item: a free sample of a paid product.
- Equip Best appears only after the tutorial: the player swapped by hand first, so it needs no explanation.

**Other systems** [owner]
- **Index**: a page per slime and per variant (Basic, Big, Huge, Giant, Shiny, Inverted); each entry shows its odds
  (1/3 ... 1/7.77K, "???" silhouettes also show odds) and how many times it was rolled; book completion (10/15) gives
  potions, +5% luck, +5% money. Duplicates count, so they are never wasted. Rewards feed luck → the roll again.
- **Broadcast**: only very late rarities, cross-server. No trading (no scams / dupes, rarity stays personal, less social).
- **Upgrade tree**: hex nodes with "???" fog; feature nodes (Backpack, Loot, Player, Auto Roll) and stat nodes; early
  prices dense (1.5K, 3K, 5K, 50K) so a new node unlocks every few idle minutes. The owner felt this rhythm strongly.
- **Roll-count currency** (dice icon): counts rolls, only while online (offline earns only money). Spent on tree nodes
  such as roll speed → faster rolls → more dice. Rewards online time, makes the Fast Roll pass worth more, and turns an
  existing action into a resource with no new content.
- **Slime gun** (later update): the player can shoot to help, with a money-drop bonus. Makes active play earn more than
  AFK and fills the gaps between reveals [intent unverified].
- **Fruits**: random drops, online only, rolled per second (e.g. Lightning Fruit 1/1800 per second), same meteor reveal.
  Fed to one slime for a power (chain, extra damage, HP, speed); more of the same fruit upgrades it further.
- **Food → level → level points → fruit skill tree** (e.g. Sword Fruit → Sky Sword / Sword Slash / Sword Barrage).
  Two progress lines per slime: rarity (rolls) and level (investment). The fruit tree is the only build choice;
  young players can ignore it and Equip Best by damage.
- **Transfer machines**: XP transfer and fruit extraction from an old slime, with a loss. Solves the "can't let go of my
  invested slime" problem that levels create. Compare Summon a Pet Army, which avoids per-pet investment entirely.
- **Zones and enemies**: each zone has a theme; enemies are slimes too (one model pipeline for both sides); simple HP / attack exchange.
- **Crafting**: machines in some zones; recipes found as hidden notes in the world → a reason to explore an idle map,
  and secret recipes spread on YouTube / wikis. Crafted results are rarer than their inputs (a deterministic path to
  high rarity for unlucky players). [3rd-party: crafting only from the Heaven zone on.]
- **Layering**: roll → level → fruit powers → crafting → rebirth, unlocked over time. Young players can stay in the first
  two layers; older players dig into the rest.

**Monetization** [owner screenshots; creator: make as many products as possible]
- Passes: 2x Roll 599, Fast Roll 299, Lucky Roll (+1 permanent luck) 75, VIP 399, Auto Collect 199, +1 Equip 129, More Loot 249.
- Starter pack 9 Robux (shown as 499 crossed out): a 1/7.77K slime, 100K coins, potions, cheese.
- Server Luck x2 for 15 min for everyone, 99 Robux: one buyer helps the whole server (prosocial purchase in a game without trading).
- Jackpot rolls (1000x luck next roll) 375 / 1499 (4+1) / 2999 (8+4); Lucky Meteor (5x fruit luck) 200; fruit refund 50;
  food packs 199 / 299 / 399; luck potions 25 / 35; coins 39 / 399 / 799 (+50% / +100%).
- A gift button on every product; ODDS buttons on random products (Roblox's paid-random-item odds rule [unverified, check official docs]).
- Pattern: **every system gets its paid version when it is designed**; products multiply the loop rather than skip it
  (coin packs are the exception, softened because money resets on rebirth).

Pacing: first rebirth not earlier than about 30 min [owner, from memory].

---

## 3. Pet Simulator X (Roblox, BIG Games, 2021; discontinued) - first pass, comparison only

[wiki] unless marked. The owner moved the focus to Pet Simulator 99 because PSX now has the fewest players of the series.
- Loop: pets break breakables (coin / diamond piles, crates, presents, vaults, chests) → coins, diamonds, lootbags →
  coins hatch eggs and unlock biomes (Forest 10K, Beach 75K, Mine 400K ... Cave 250M) → next world.
- **Each world has its own coin** (Coins → Fantasy Coins → Tech Coins...); **diamonds are global** (upgrade machine,
  golden machine, teleports). A third way to handle number inflation, next to one exponential currency (Summon a Pet
  Army) and rebirth (Slime RNG): a new world feels like a fresh start without a reset.
- Duplicate ladder: Golden Machine takes 1-6 copies, success 13% → 100%, failed pets are lost; golden about 3x.
  Then Rainbow Machine (Mine), Dark Matter (Tech world, timed conversion). The player chooses the risk.
- Enchants: Best Friend / Companion / Titanic make a pet's power a % of the player's best 4 pets (150% / 50-75% / 500%),
  so Huge pets never become obsolete.
- Mastery per activity (lootbags, eggs, coin piles, fusing...) up to Lv 99 with permanent perks.
- Trading and limited Huge pets drive a social economy; the wiki flags several Huge pets as controversial (an NFT pet,
  overpriced or "scam" pets).
- Passes (prices dropped after PS99): 8 pets 260 → 15 pets 1,649 (requires 8); Triple Eggs 600 → Octuple 1,270;
  Auto Hatch 110, Egg Opening Skip 95 (Slime RNG gives both free); Lucky 300, Magic Eggs 979, Shiny / Mythical /
  Secret Hunter 979-1,879; Teleport 150, Hoverboard 190, Super Magnet 300 (a big map sells movement).

---

## 4. Pet Simulator 99 (Roblox, BIG Games)

**Facts** [API, 2026-12-01] about 109.7K CCU, 2.73B visits, 2.23M favorites, launched 2023-12-01 [wiki], updated
2026-11-28, **max 10 players per server**. Description promise: "equip 99 pets, open 99 eggs".

**Core loop** [wiki + owner]: tap / send pets to breakables → coins and diamonds → hatch eggs, unlock numbered areas
(270+) → stronger pets and more pets equipped / eggs per hatch → next areas and worlds.

**Mechanics and design intent**
- **The title states the end goal (99).** Every slot and egg upgrade moves toward it.
- **The map is the tutorial and reward schedule** [wiki]: diamond upgrades sit in specific areas (area 2 move speed,
  3 magnet, 8 tap damage, ... about every few areas), feature machines too (area 4 more pets equipped, area 8 more
  eggs, area 20 daycare). Same idea as Slime RNG's tree-as-tutorial, laid out in space.
- **No scripted tutorial; a goal tracker that never ends** [owner]: the top and right of the screen always say what to
  do next (break breakables, unlock / open an egg, buy a player upgrade, go to a minigame, claim rewards, unlock the
  next area). Opening some UI shows only a red highlight ring with very short text. No "tutorial over, now what?" gap.
- **Ranks + quests + stars** [wiki]: quests ("break 25 breakables", "hatch 15 eggs") give stars on a reward path;
  ranks unlock pet slots, egg slots and enchant slots; the same goal never repeats back to back.
- **Rebirth no longer resets** (since Update 79, max 9) [wiki]: each rebirth is a milestone that unlocks features
  (rebirth 1: portable teleport, **Auto Hatch**, +75% pet strength, castle key, 10K diamonds; mastery at rebirth 4).
  The opposite of Slime RNG, where the reset rebirth is the core loop. Reason for the change not stated [unverified guess: resets felt like loss].
- **Hatching** [owner]: the chosen number of eggs fills the screen; tap to crack each (the player takes part in the
  reveal); each pet shows name and rarity; duplicates play a merge animation and collapse into one icon with a count.
  Eggs per hatch is an upgrade, so the reveal grows over the game.
- **Tapping** [owner]: tap a breakable to send pets to it (a small constant choice), scale-bounce feedback, the
  player's tap also deals damage. "Ultimate" skills: unknown (the wiki says tapping charges them up to 3x faster).
- **Daycare** [wiki]: 10 pets for 6 h, **3x faster while online (2 h)**; rewards scale with pet power.
- **Minigames** [wiki]: obbies, fishing, digsite, sled race, chest rush, flower garden, lucky blocks...; many have
  1 h 15 min cooldowns; **3 random minigames are surged 3-10x each day**; hidden rebirth chests; rare Huge chances.
  [owner] minigames give lots of items, and low-tier items convert to high-tier at machines.
- **Enchants are items (books)** [wiki]: 6 free slots from ranks + 3 paid (400 / 800 / 1.2K Robux); duplicates of the
  same enchant have diminishing returns (100%, 60%, 38%...) so players mix.
- **Huge pets** [wiki]: power scales with the player's strongest pet (never obsolete); levels, enchants, golden /
  rainbow / shiny variants; tradable and partly limited.
- **Clans** [wiki]: diamond donations level the clan (level 8 costs 80.5B diamonds in total); members ranked by donation. A huge diamond sink plus social flex.
- **Mastery** [wiki]: 14 activity masteries to Lv 99, each with perks and a cosmetic cape.
- **Monetization** [wiki]: Lucky 275, Ultra Lucky 800, VIP 400, Magic Eggs 1,200, +15 Pets 375, Huge Hunter 3,250,
  Auto Farm 175, Auto Tap 350, Daycare Slots 625, +15 Eggs 625 → +40 Egg Hatch 1,499 (requires +15), Super Drops
  2,400, Double Stars 2,400, Super Shiny Hunter 1,600; all passes total 15,974. Whale-oriented, backed by brand and
  trading; Slime RNG's top pass is 599.

**Owner's impressions** (fresh account, 30 min, 2026-12-01): very clear goals, always something to do, always a
feeling of gaining something. Dislikes: very pay-heavy and grindy; clearly made for young players. The owner plays as
a designer, so their taste is not the target player's (AI: check with low-view YouTube videos of kids playing).

---

## 5. Steal an Egg (Roblox, group "and Collect Rare Pets")

**Facts** [API, 2026-12-01] about **682K CCU**, **12.29B visits**, 10.57M favorites, created **2026-07-25** (about
4 months old), updated 2026-11-30, **max 7 players per server**, genre Tycoon. Many template clones in search
("Steal an Entity Egg", "Steal An Anime Egg", "Push to Steal an Egg"...).

**Core loop** [3rd-party guides, confirmed by owner play]: train speed on a treadmill at the base (AFK-friendly) →
run into a biome (9 biomes with speed gates: Forest none, Lake 900 ... Cosmic 700M) → press E to grab an egg from a
guardian animal → carry it home past the guardian and rivals → place it in your pen → wait for it to hatch (rare eggs
take hours) → the pet earns money per second → money buys treadmill / pen / trail upgrades → faster → farther biomes.

**Mechanics and design intent**
- **The verb is "steal"**: mischief fantasy, a different audience pull than "raise" (see Lessons, fantasy picks the audience).
- **The carry home is the peak moment**: a short, visible window where you can fail; it only counts inside your
  base (clear finish line). The other references have almost no tension.
- **Speed is the one gate number**, shown on signs. Too slow: the guardian catches you, ragdolls you, the egg drops.
  The fail itself is funny and clip-friendly.
- **Treadmill trains the player's stat** (like Summon a Pet Army's drum). [3rd-party] the treadmill shows a short-video
  "Reels" feed while running [unverified].
- **Hatching takes time** (appointment); the X2 Growth pass sells not waiting.
- **Eggs reset every 5 min**, the map closes for 13 s, then everyone rushes; rare eggs can spawn in low biomes, so
  players race for the same egg. 7-player servers make rivals personal.
- **PvP only on carriers** [owner]: a bat flings a carrier, a bear trap holds them 5 s; both drop the egg. **Bases and
  pens can't be robbed**: the collection is always safe, so the base is a pure display case (best pets, income).
- **Collection layer is standard**: 78 pets, size + mutation multipliers, index first-find rewards, fuse 3 identical
  → higher rarity, Equip Best, sell, trade. [owner] mutation items can be applied to eggs before hatching (a little
  control inside the RNG). The innovation is concentrated in the steal-and-run moment.
- Day/night timer on the HUD [owner screenshot].

**Tutorial** [owner, fresh account]
1. One line "Steal an egg" + a beam arrow to the nearest egg.
2. On pickup: red vignette around the screen (like low HP) + "RUN!!"; the guardian chases. The first egg sits close to home.
3. "Go to your pet pen" + beam arrow home.
4. Near the pen, a pointer icon says tap the floor to place.
5. **The first egg hatches in 3 s** (rigged; normal eggs take far longer).
6. "Hatch the egg": proximity prompt, press E.
7. "Place your pet": pointer icon again.
8. Money numbers float up from the pet (cause → effect shown).
9. After 2-3 s of income, tap the pen-upgrade panel.
10. The upgrade auto-unlocks the treadmill outside the pen: "Train your speed on the treadmill" → tutorial ends on the next growth path.

**Hatch reveal** [owner]: the egg shakes, breaks, the pet floats and flies into the player; it is then placed or
equipped from the backpack. Simple on purpose: the peak moment is the run, not the reveal.

**Monetization** [owner screenshots; API]
- Only 2 game passes: X2 Money 299, X2 Growth 467. Everything else is **consumable dev products**.
- **x2 speed for 3 Robux**, with a permanent HUD button ("x2 speed, only 3"): the payer-conversion product at the top of the screen.
- **Every money upgrade has a Robux price beside it** (treadmill upgrade $15K or 15 Robux).
- **Speed sold directly**: +150K 79, +1M 249, +10M 699, +50M 1,499, +500M 1,999, +1B 2,999 (selling the gate itself).
- Money packs from 39 Robux ($24K) up to $8M packs.
- **Limited featured egg** (Royal Egg, 4d 23h countdown, odds shown down to 0.5% Divine): 1 / 3 / 10 / 50 eggs for
  99 / 249 / 799 / 3,499 (crossed out 5,959).
- **Weekly stock**: "mount stars" 5 per week (1 / 3 / 5 for 399 / 899 / 1,399, "best value"); use not checked.
- Shop restocks on a timer (4d 23h).
- HUD offer "2x egg growth +5 min, watch now!": looks like a **rewarded video ad** for non-payers [unverified feature].
- Gift buttons on every product.

**Why players stay** [owner watching younger kids]: late-game events; flexing size / weight, income, speed; applying
mutation items to eggs. The main reasons are **sunk investment and friends playing**. The owner finds it boring
(designer lens, not the target player).

---

## 5b. Grow a Garden (Roblox, group "The Garden Game")

**Facts** [API, 2026-12-01] about **15.9K CCU** now, **36.04B visits** (the most of all references), 11.49M
favorites, created 2025-03-25, updated 2026-11-29, **max 4 players per server**, genre Tycoon, **no game pass for
sale**. [news] peak about **21.3M concurrent on 2025-06-21** (an industry record), so today is about 0.07% of the
peak. Press reasons for the decline (not measured): novelty fading, crowded gardens, competition (Steal a Brainrot).
[news headline] reportedly built by a teenager in about three days. A sequel, Grow a Garden 2, sits around 700 CCU.

**Core loop** [3rd-party 2025 guide + owner play]: buy seeds at the seed stall (shared stock, timed restock) → plant
on your plot → wait (grows offline too) → harvest → sell at the sell stall. Value = crop type x weight x mutations
(weather, gear such as sprinklers, pets). Money → rarer seeds, gear, eggs (planted like crops) → pets with buffs.

**Mechanics and design intent**
- **Real-life, no-fail fantasy (gardening)**: nothing to explain; a "raise" style fantasy with a broad audience.
- **The world is the UI** [owner]: seed, garden and sell stalls with big signs; NPCs; selling through dialogue
  options ("I want to sell my inventory"). Kids learn by walking.
- **Weight shown from the first carrot** (0.24 kg) [owner]: value varies from minute one.
- **Shared seed stock + visible restock timer** [owner]: "X19 stock", "new seeds in 1m 27s", a paid RESTOCK
  button. Off-platform stock trackers and Discord pings exist [3rd-party].
- **Weather** [owner]: the scene changes and planted crops gain mutations, **only while online**. Growth continues
  offline. Offline gives base progress; the exciting RNG needs you online.
- **Eggs are planted like crops**: new content reuses the core verb.
- **No stealing now** [owner] (the owner recalls an early paid steal, unsure). Players' gardens sit side by side in a
  plaza and can be visited: the garden is a display case. 4-player servers keep it to you and friends.
- **Friend boost on the HUD** ("friend bonus +0% [+]") [owner screenshot]: invite friends for an income bonus.

**Tutorial** [owner, fresh account]: beam arrow to the seed stall (no text; "Talk to Sam" appears only near the NPC)
→ E opens the shop, a pointer asks you to pick the basic seed and buy, close → beam home → pointer: equip the seed,
then text + icon: tap the soil → "wait for it to grow" → "collect" (E) → beam to the sell stall → dialogue option to
sell → **tutorial ends after the first sale** (one full loop; it ends with money, not with a new growth path).

**Monetization** [owner screenshots; API]: no passes; all dev products, many limited-time.
- **Every seed has a coin price and a Robux price** (carrot 10¢ or 6 Robux), gift button; RESTOCK for Robux; Daily Deals; Odds button.
- **Limited themed event shop** (Anubis, 6 days left): Exotic Anubis Seed Pack with odds (41 / 31 / 19 / 7.5 / 0.5 / 1%)
  1 / 3 / 10 packs 159 / 460 / 1,359 (1,590 crossed out); Anubis Bundle 559 (900 crossed out: shovel, stall, 3 premium eggs).
- **Globally limited stock**: Rainbow Anubis Bramble Seed **95 / 1000 left**, 2,399.
- Golden shovel pack ("hit players anywhere!") and a jump / speed spring: slapstick player-vs-player tools.
- Player's Booth (trading stall) 200 Robux + 200 tokens.
- **Chain offer** "Eternal pack" (6h 44m): free → 39 Robux → free → ... → a fun crate.
- **Seed Rain** 159 / 559 / 1,039: seeds rain on the server (a purchase everyone benefits from).
- Super Seed packs 1 / 3 / 10: 159 / 460 / 1,359.
- Repeatable slot buys with milestone bonuses: +1 egg slot, +1 pet equip, +5 pet storage at 249 each ("0/5 bonus
  rewards"); placement and inventory slots 1B¢ or 399 Robux ("0/20", "0/40").

**Owner's impressions** (fresh account, 2026-12-01): boring; can't name a fun moment (designer lens, not the target player).

---

## 6. Side by side

| | Summon a Pet Army | Slime RNG | Pet Simulator 99 | Steal an Egg | Grow a Garden |
|---|---|---|---|---|---|
| Getting units | Defeat → summon (certain) | Roll (luck) | Hatch eggs (luck), tap to open | Steal an egg, carry home, hatch (wait) | Buy seeds, plant, wait, harvest |
| Peak moment | Win → army grows | Reveal (meteor, rarity climb) | Screen full of eggs to tap | The run home | Unclear to the owner (weather, big mutated harvest, rare restock?) |
| Main number | Player power (training) | Luck | Pets equipped, egg luck | Speed (treadmill) | Crop value (type x weight x mutations) |
| Long loop | Boss → next zone | Rebirth (reset) → replay zones | Numbered areas, worlds; rebirth = milestone | Faster → farther biomes | Rarer seeds, gear, pets |
| Number inflation | One exponential currency | Rebirth | Per-world coins + global diamonds | One currency, speed gates | One currency |
| Wall | Hard (boss) | Soft (slower income) | Soft (area prices) | Soft-hard (guardian catches you) | Soft (seed prices, stock) |
| Tension / PvP | Pet HP, boss, spawn race | None | None | Guardian chase; PvP only on carriers | Restock races; slapstick shovel |
| Guidance | - | Scripted tutorial, ends at zone unlock | Never-ending goal tracker + quests | 10-step tutorial, ends at treadmill unlock | Beam-guided tutorial, ends at the first sale |
| "Obsolete pet" fix | No per-pet investment | Transfer machines with loss | Huge pets scale with your best pet | (not checked) | (not checked) |
| Collection depth | Sizes, fuse, index | Rarity x variant, index, crafting | Golden / rainbow / shiny, Huge / Titanic, trading | Size + mutation, fuse, index, trading | Fruit mutations, pets, trading booth |
| Monetization | Near-free power multiplier ("x4, only 20") | Passes 75-599 + consumables | Passes 175-3,250 | 2 passes; consumables from 3 Robux; limited eggs | No passes; limited packs, seed rain, Robux price per seed |
| Server size | 7 | 10 | 10 | 7 | 4 |

---

## 7. Lessons
Promoted to [[Roblox Game Design Lessons]] on 2026-12-01 (each seen in 2+ of these games): leftovers never wasted;
online beats offline; the core action gains outcomes; manual first, then automate; always one next goal on screen;
turn what players already do into progress. Second batch after Steal an Egg: one polished peak moment per game;
rig the first experience; end the tutorial by opening the next growth path; an AFK training station for the player's stat.
Third batch after Grow a Garden: short visible restock timers for scarce things; the base as a display case;
limited odds-shown RNG packs with a 1 / 3 / 10 ladder; a Robux price beside money purchases; server-wide-benefit
purchases. "Online beats offline" rewritten: offline gives base progress, the exciting RNG needs you online.
Still candidates (one source): feedback is compressed for low attention, never removed (Slime RNG); rewarded video
offers (Steal an Egg); friend boost, chain offers, globally limited stock, repeatable buys with milestone bonuses (Grow a Garden).

---

## 7b. Market check (2026-12-01)

[API] Roblox omni-search (necromancer, skeleton / zombie army, undead, summon / pet / roll army, summon pets, slime
rng, rng pets, steal a, catch pets) + games API. One CCU snapshot (time of day changes it 2x or more); search order is
relevance, not a full census; Creator Exchange was not used.

| Family | Game (created) | CCU | Visits | Favorites |
|---|---|---|---|---|
| Steal / catch / summon, base income | Steal An Egg (2026-07-25) | 600.7K | 12.29B | 10.57M |
| | Steal a Brainrot (2025-05-16) | 51.0K | 74.6B | 29.8M |
| | Steal with Spider Arms (2026-11-13) | 13.5K | 6.8M | 19.8K |
| | Wake Up An Animal (2026-11-11) | 10.9K | 6.9M | 13.7K |
| | Summon a Pet Army (2026-10-20) | 6.5K | 8.1M | 41.3K |
| | Catch A Pet And Ride It (2026-10-28) | 3.8K | 4.3M | 24.0K |
| | Steal A Pet And Ride It (2026-10-04) | 3.7K | 51.6M | 346.9K |
| | Catch And Tame (2025-11-02) | 392 | 471.3M | 1.29M |
| Shadow / undead army | +1 Arise a Shadow (2026-10-27) | 3.7K | 2.4M | 125.5K |
| | +1 Shadow Army (2026-10-30) | 2.4K | 1.7M | 14.7K |
| | +1 DMG Per Revive (2026-05-15) | 947 | 27.7M | 935.2K |
| | +1 Zombie Army (2026-11-13) | 52 | 0.1M | 436 |
| | Raise an Undead Army (2026-06-23) | 17 | 0.15M | 1.4K |
| | Raise Your Shadow Army (2026-05-15, "W7 update") | 0 | 1.4M | 14.9K |
| | Zombie Army RNG (2026-04-20) | 1 | 3.0M | 9.7K |
| Roll / RNG collectors | Mini War (2026-03-05) | 9.0K | 378.4M | 1.31M |
| | Roll Army to Fight (2026-08-24; roll units, units earn cash offline, capture zones) | 8.9K | 3.7M | 10.1K |
| | Roll An Army (2026-07-15) | 66 | 16.2M | 789.5K |
| | Roll an ARMY (2026-07-09) | 4 | 3.3M | 78.5K |
| | Slime RNG (2026-02-25, last update 10-17) | 224 | 538.1M | 3.52M |
| | Pets RNG / PETS GO (2024-08-11) | 153 | 912.5M | 670K |

Reading [AI, for the owner to decide]
- **Steal / catch / summon with base income is the hot formula now**: many template clones created Oct-Nov 2026
  (same "How to play" emoji description, 5-7 player servers) still reach 4-14K CCU within weeks. Red, but active.
  Trend clones usually fade fast (see Lessons, section 1), so speed to market matters.
- **Pure RNG collectors had their wave**: big lifetime numbers (Slime RNG 538M, Roll An Army 16M, Pets RNG 912M)
  but most now sit under 300 CCU. "Roll Army to Fight" (8.9K) works by putting rolls inside a base-income, zone-capture loop.
- **Undead / necromancer theme is purple-ish**: interest exists (+1 Arise a Shadow 125K favorites in 5 weeks,
  +1 DMG Per Revive 935K favorites), but dedicated undead-army collectors are weak (17, 52, 0 CCU). The live ones
  are "+1" clicker / shadow-army games. "Arise" shadow games lean on an anime reference; avoid that.

---

## Sources
- Owner's play and screenshots (both games), 2026-11-30
- Beebom: https://beebom.com/slime-rng-rebirth-guide/ , https://beebom.com/how-to-get-goop-in-slime-rng/
- Techwiser: https://techwiser.com/slime-rng-beginners-guide/
- Gamezebo zones: https://www.gamezebo.com/walkthroughs/slime-rng-zones/
- Pet Simulator wiki (read 2026-11-30 / 12-01): https://pet-simulator.fandom.com/wiki/Pet_Simulator_X and
  /Pet_Simulator_99, plus the Gamepasses, Enchants, Mastery, Upgrades, Golden Machine, List of Biomes, Trading,
  Huge Pets, Rebirth, Ranks, Minigames, Clans and Daycare pages of each game
- Roblox Games API: https://games.roblox.com/v1/games?universeIds=3317771874 (PS99, 2026-12-01)
- RoWatcher, Inside BIG Games: https://rowatcher.com/news/inside-big-games-how-pet-simulator-became-a-100m-roblox-empire [3rd-party]
- Owner's 30-min fresh-account PS99 play, 2026-12-01
- Steal an Egg: Roblox Games API https://games.roblox.com/v1/games?universeIds=10563114921 , game-passes API, omni-search (2026-12-01);
  AllThingsHow https://allthings.how/steal-an-egg-beginner-guide-biomes-speed-and-pets-explained/ ;
  GAMES.GG https://games.gg/roblox/guides/steal-an-egg-beginner-guide/ [3rd-party]; owner's fresh-account play and shop screenshots, 2026-12-01
- Grow a Garden: Roblox Games API https://games.roblox.com/v1/games?universeIds=7436755782 , game-passes API (2026-12-01);
  PocketGamer.biz https://www.pocketgamer.biz/robloxs-grow-a-garden-hits-industry-record-213m-concurrent-users-surpassing-pubg-fortnite-and-more ;
  GamesRadar, PC Gamer, Roonby (decline), Pro Game Guides beginner guide (June 2025) [3rd-party]; owner's fresh-account play and shop screenshots, 2026-12-01

## Related
- [[Game Design]]
- [[Game Design Process]]
- [[Roblox Game Design Lessons]]
