---
type: knowledge
sources: [Tizzy RBLX]
updated: 2026-12-04
---

# Roblox Game Design Lessons

Lessons from outside sources, grouped by design phase. Each line links to the note that holds the details and numbers. This is a knowledge base, not the owner's process: the process is [[Game Design Process]], which picks from here. "(creator's claim)" = not verified against official Roblox docs.

## 1. Finding ideas
- Ideas are cheap. Look for **proven demand** first, then build. [[Tizzy - Build a Base and Steal Behind the Scenes]]
- **Off-platform proof**: Steam wishlists, CrazyGames / Cool Math Games / Addicting Games / Newgrounds charts, Xbox Game Pass, iOS / Google Play charts, TikTok challenges, Minecraft / Garry's Mod minigames. Kids who can't buy or run the original look for a Roblox version ("where can I play this?" comments). Simplify adult mechanics for a young audience. [[Tizzy - Finding Ideas Off Platform]], [[Tizzy - Predicting a Hit Checklist]]
- **On-platform rising games** (RoTrends): high CCU relative to visits, created recently, easy to build, 90-day CCU trending up. Best target: a proven loop with a loyal small player base whose dev stopped updating (bug complaints in the community = the gap). Avoid modded clones and front-page trend clones; they die within about a month. [[Tizzy - Finding Rising Games on RoTrends]]
- **Train intuition**: a "Games to Watch" sheet. Log rising games, write a CCU prediction with reasons, check again after 1 week, 2 weeks and 1 month. [[Tizzy - Games to Watch Method]]
- AI-only builds suit simple genres (quiz, clicker, simple simulator) with many players per game. [[Tizzy - AI-Made Games]]

## 2. Validating the market
- Search the fantasy keyword on **Creator Exchange**, sort by visits, play the leaders. Classify the market: blue = no supply, red = saturated, **purple = demand with weak execution (preferred)**. [[Tizzy - Supply and Demand of Fantasies]]
- Trend phases: first-to-market, then template clones flood in, then most die. In a saturated market only a meaningful twist plus an original title and thumbnail survive. Roblox lowers the rank of experiences whose metadata or place files closely resemble existing ones (creator quoting docs). Don't use templates. [[Tizzy - Supply and Demand of Fantasies]]
- Underserved audiences (adults, specific hobbies) can be a blue ocean. [[Tizzy - Supply and Demand of Fantasies]]

## 3. Core fantasy, title and audience
- The **core fantasy** is the feeling the game promises and the reason players click. Write it in one kid-friendly sentence. Test: would a 7-year-old daydream about it, and would kids at a lunch table get it? [[Tizzy - Sponsored Ads and Titles]], [[Tizzy - Five Traits of Viral Games]]
- **The fantasy picks the audience.** "Save animals" or "raise" fantasies pulled a mostly female audience; "steal" pulled a different one. [[Tizzy - Game Design Building Blocks]]
- Titles: about 3rd-grade reading level. Use "Verb a Noun", "Be a Noun" or "Escape the Noun", with a clear feeling and an implied challenge. Check the keyword on Creator Exchange (several high-visit games using it). A retitle doubled ad CTR from 1.54% to 3.27%. [[Tizzy - Sponsored Ads and Titles]]
- Most Roblox players are young (a claimed typical age of about 9) and mobile (about 80%, creator's claim). "Simple scales, fancy fails." [[Tizzy - Build a Base and Steal Behind the Scenes]], [[Tizzy - Predicting a Hit Checklist]]

## 4. Core loop and mechanics
- **Building-block grid**: compare the top 4-6 games of a niche on fantasy (verb), unique mechanic, core loop, RNG placement, level design, tension, progression and collection. Copy the shared blocks and change at least about 20%, mostly the fantasy and the unique mechanic. A bigger hit needs more stacked innovations. [[Tizzy - Game Design Building Blocks]]
- **Readability**: every system should already be known from a popular Roblox game (HUD buttons, base lock, plots). Copy the function, not the form. [[Tizzy - Predicting a Hit Checklist]]
- **A simple mechanic with depth**: PvP, building or roleplay make every session different. PvE gets "solved" in minutes. [[Tizzy - Build a Base and Steal Early Success]], [[Tizzy - Five Traits of Viral Games]]
- **Social by design**: about 10x more fun with friends, visible flex (big bases, fast players, leaderboards), co-op and free private servers. [[Tizzy - Five Traits of Viral Games]], [[Tizzy - Games to Watch Method]]
- **The base is a display case**: other players walk past your pen, camp or garden and see your best collection and income. In PvE-safe games it can't be robbed, so it is pure flex. [[Reference Analysis - Summon and RNG Collectors]]
- **Clippable moments**: picture how a YouTuber would play the game, and exaggerate those moments (for example, ragdoll-flinging thieves). [[Tizzy - Build a Base and Steal Behind the Scenes]]
- **Feedback on every action**: a sound plus a visual effect (camera shake, particles). Low average playtime means the loop isn't satisfying. [[Tizzy - Improving Game Stats]]
- Don't copy mechanics across genres blindly: auto-roll broke one economy (endgame reached in about 3 h). Watch time-to-endgame. [[Tizzy - Build a Base and Steal Early Success]]
- **One peak moment, polished hardest**: hit games share the same collection systems and differ in one moment (win → summon, roll reveal, a screen of eggs to tap, the run home with a stolen egg). Pick it first and spend most of the polish there. [[Reference Analysis - Summon and RNG Collectors]]
- **An AFK training station for the player's own stat** (drum → power, treadmill → speed): the stat lives on the player, so it survives every pet swap. [[Reference Analysis - Summon and RNG Collectors]]
  - Roblox disconnects a player who has been idle for 20 minutes (official docs, `Player.Idled`: client only, fires about 2 minutes into idling and every 30 s after). An AFK station holds an idle player at most that long, so a passive timer longer than that needs offline progress or an idle warning.
- **Grow the core action, don't pile on new verbs**: upgrades add outcomes to the one main action (more eggs per hatch, Bonus / clover results per roll), so its peak moment gets bigger all game. [[Reference Analysis - Summon and RNG Collectors]]
- **Leftovers are never junk**: duplicates and low-tier items always feed something (fuse, golden machine, index count, converter machines). [[Reference Analysis - Summon and RNG Collectors]]
- **Turn what players already do into progress**: count a repeated action and pay it back (a roll-count currency, per-activity mastery levels). [[Reference Analysis - Summon and RNG Collectors]]

## 5. Onboarding (first 90 seconds)
- Deliver the title's promise within 5-30 s, often with a short cutscene that makes the player care. Cutscenes cut bounce rate from about 22% to about 15%. [[Tizzy - Five Traits of Viral Games]], [[Tizzy - Build a Base and Steal Behind the Scenes]]
- Teach one mechanic at a time, by doing, not by text. Show no UI or offers during the tutorial. Lead with the most fun mechanic. [[Tizzy - Five Traits of Viral Games]], [[Tizzy - Build a Base and Steal Early Success]]
- Teach only the core loop up front. Everything else comes from **contextual tutorials** fired by triggers (e.g. first full plot, first 1K cash). Pre-fill the inventory and auto-equip. Make the first core action an exaggerated "wow". [[Tizzy - Raise Anomaly Postmortem]]
- **Manual first, then automate**: let the player do an action by hand before giving its automation (auto roll, auto hatch, Equip Best). The automation then needs no explanation and feels earned. [[Reference Analysis - Summon and RNG Collectors]]
- **Rig the first experience**: script the first results (the first rolls go weak, weak, strong) and compress the first timers (the first egg hatches in 3 s), so every new player gets the lesson and the wow. [[Reference Analysis - Summon and RNG Collectors]]
- **End the tutorial by opening the next growth path** (the next zone, the treadmill), so the player leaves it holding a goal. [[Reference Analysis - Summon and RNG Collectors]]
- **Always one next goal on screen**: a short objective line or quest tracker that never runs out, so there is no "tutorial over, now what?" gap. [[Reference Analysis - Summon and RNG Collectors]]
- Iterate the tutorial daily in launch week and compare versions through funnels (one game needed about 9). [[Tizzy - Build a Base and Steal Early Success]]

## 6. Progression and retention
- The game is a funnel: impression → click (PTR) → survive the first 60 s (bounce) → D1 (onboarding) → D7 (events, enough content) → D28 (deep progression such as an index). Fix the biggest leak. [[Tizzy - Algorithm Changes June 2026]]
- Progression walls kill D1, and they show up only on a fresh account: always test on a fresh alt (one game doubled D1 after removing a minute-10 wall). [[Tizzy - Raise Anomaly Postmortem]]
- **Balancing method**: your own minute-by-minute timeline, plus milestone funnels, plus 2-3 paid testers grinding about 3 h with a structured log. Give it all to an AI along with a reference game's pacing. [[Tizzy - Raise Anomaly Postmortem]]
  - In a catch-many, keep-the-best game, size gates (boss HP, recommended power) against the army players keep: the best few of the 50-100 catches per zone, often a Big or Shiny, not the average catch. A gate sized on the average catch falls several times faster than planned, and a skilled player skips the training it was meant to ask for. A one-player simulator of the game's rules, calibrated with a short Studio playtest, shows this before testers do. (one project's progress test, 2026-12-04)
- Retention hooks: collection / index, sunk cost (time spent building a base), flexable rares, classes (survival), a curiosity hook for tomorrow, events and admin abuse for D7. [[Tizzy - Build a Base and Steal Early Success]], [[Tizzy - Improving Game Stats]]
- **Online beats offline**: offline gives base progress (growth, income); the exciting RNG and the faster rates need you online (online-only drops, counters and weather mutations, daycare 3x faster while online, tap damage on top of AFK). [[Reference Analysis - Summon and RNG Collectors]]
- **Scarce things restock on a short, visible timer** (eggs every 5 min, seed stock every 5 min, day/night respawns): the whole server rushes together, and players plan their return around it. [[Reference Analysis - Summon and RNG Collectors]]
- When evaluating any game, play about 2 h, not 10 min. If all the content is seen within an hour, players leave. [[Tizzy - Finding Rising Games on RoTrends]]

## 7. Monetization
- Monetize only after players stay. Engagement signals matter more than revenue for discovery (creator's reading of Roblox docs). Never put monetization above gameplay. [[Tizzy - Algorithm Changes June 2026]], [[Tizzy - Live Ops Process]]
- **Best sellers relieve a pain**: grind (speed tiers), fear of theft while AFK (24-h base lock), status (limited cosmetics), fear of missing gains (2x offline earnings shown at the collect pad). [[Tizzy - Monetization Explained]]
- Prefer **consumable dev products** over game passes (repeat purchases, "spend days per user"). [[Tizzy - Monetization Explained]]
- **Price ladder**: a cheap starter pack, cheap stacked entry products (a 5-Robux tier sold 61,000 times) to turn players into payers, 3 tiers (small / medium / large), and scarce limiteds for whales. Launch with whale products from day one. [[Tizzy - Improving Game Stats]], [[Tizzy - Raise Anomaly Postmortem]]
- **Placement and timing**: offer Robux exactly when the player can't afford something, add a "+" next to the currency, auto-open the shop on the 3rd failed purchase (capped per session), and put prompts where foot traffic is highest. Payer conversion roughly doubled, from 0.3% to 0.75%. [[Tizzy - Build a Base and Steal Early Success]], [[Tizzy - Monetization Explained]]
- **A near-free permanent multiplier as the entry product**: x2 of the main stat with no time limit for about 3 Robux ("x2 speed, only 3", "x4 power, only 20") on a permanent HUD button, so almost every player pays once (payers and spend days are ranking signals). Further steps cost more and are capped. [[Reference Analysis - Summon and RNG Collectors]]
- **A Robux price beside every money purchase** (a seed for 10 coins or 6 Robux, a treadmill upgrade for $15K or 15 Robux): skipping the wait is always one tap away. [[Reference Analysis - Summon and RNG Collectors]]
- **Limited RNG packs**: a themed, time-limited pack with its odds shown, sold in a 1 / 3 / 10 (or 50) ladder with a crossed-out price on the big tier. [[Reference Analysis - Summon and RNG Collectors]]
- **Purchases the whole server enjoys** (server luck x2, seed rain): the buyer becomes the hero and others stay for the boost. [[Reference Analysis - Summon and RNG Collectors]]
- Protect the economy: no cash packs that skip progression, no overpowered paid items, no economy-breaking admin-abuse giveaways. [[Tizzy - Raise Anomaly Postmortem]]

## 8. Thumbnail, icon and discovery
- The thumbnail shows **what the player will feel**. Use 1-2 characters with readable emotions, a simple high-contrast background, and Bacon / noob characters. A twist on a known game puts its unique mechanic in the text. Concept types: before/after, first-person, two-character scene, one character plus an action. [[Tizzy - Thumbnails with AI]]
- Check readability on mobile with qptr.io. Test many: 10-25 per ad campaign, 2-3 new per week later. PTR decays as impressions grow. [[Tizzy - Thumbnails with AI]], [[Tizzy - Hack a Business Seven Lessons]]
- **Algorithm (official, corrects Tizzy)**: any traffic, ads included, only helps a game get *considered*. Ranking uses only players who arrived from Home recommendations, as per-user averages over D1 / D2-7 / D8-28 (not a 7-day window). Benchmarks against similar games are a guide and don't affect ranking. More ads can't save weak stats (Tizzy agrees). [[Roblox Discovery and Analytics]], [[Tizzy - Algorithm Explained]]
- Signal tiers (official). Most important: PTR, first-play bounce (<60 s, 61-180 s), play days, playtime (capped at 60 min/day). Important: intentional co-play days, qualified sessions, spend days, Robux spent. Dashboard: Acquisition > Home Recommendations. [[Roblox Discovery and Analytics]], [[Tizzy - Algorithm Changes June 2026]]
- A custom thumbnail is required for Home impressions. Keep 2-5 active thumbnails (Roblox personalizes them) and add a real gameplay video (autoplays in RFY). [[Roblox Discovery and Analytics]]
- **New-game gate (official)**: a new game reaches only 16+ players until enough "highly engaged players" have played it; Home Recommendations traffic fills it faster than ads. Threshold and costs: [[Roblox Kids and Select Gate]]. [[Tizzy - 500 Highly Engaged Players Gate]]
- **Ads playbook**: recommended targeting, a daily budget, at least 3-7 days, and Robux-converted credits. Stop when Home Recommendation impressions exceed ad impressions. [[Tizzy - Sponsored Ads and Titles]]
- Beta mode hides the game from Home recommendations and their tracking (confirmed by Roblox staff), so use it to fix stats with ad traffic first. [[Tizzy - Algorithm Explained]], [[Roblox Discovery and Analytics]]

## 9. Iteration and live ops
- **Every update is a hypothesis**: "if I add / remove / improve Y, stat X improves." Back it with three signals (player feedback, a dashboard curve, a competitor check), ship, measure over 7 days, then keep or revert. Target one stat per update. [[Tizzy - Improving Game Stats]], [[Tizzy - Hack a Business Seven Lessons]]
- Instrument funnels for every onboarding and progression step. Slice them by device (in one game, console tutorial completion was 30% vs 77% overall, which revealed a bug). Use new-user first-session retention (30 s / 1 min / 5 min). Experiments only A/B-test config values and need about 1000 DAU to be useful (official). [[Tizzy - Five Traits of Viral Games]], [[Roblox Discovery and Analytics]]
- Cadence: patches any day; every update ends with a playtest by core players before release. (One studio ships weekly; the official guidance used in [[Game Design Process]] is every 2-4 weeks.) [[Tizzy - Live Ops Process]]
- Feedback sources: the Discord core (8-10 playtesters), group forum, Creator Dashboard feedback AI summary, an in-game feedback mailbox, and low-view YouTube videos of kids playing your game. [[Tizzy - Live Ops Process]], [[Tizzy - Raise Anomaly Postmortem]]
- Data timing (official): most RFY signals update within 24 h, ads data within 48 h, D7 and D30 retention only after 7 and 30 days. Be patient before judging. [[Roblox Discovery and Analytics]]

## 10. Production
- MVP = core loop plus some progression. Launch early and iterate on data; don't polish for months in isolation. [[Tizzy - Production Process]], [[Tizzy - Hack a Business Seven Lessons]]
- Keep a published test place separate from the live game, and a tester group before launch (bugs show up on live servers that don't in Studio). [[Tizzy - Raise Anomaly Postmortem]]
- Prototype with AI before hiring. Do art, world and UI for the core loop first, then code. Give all modelers one art-style reference from the start. [[Tizzy - Production Process]], [[Tizzy - Raise Anomaly Postmortem]]
- Playtest on mobile and console yourself. Watch a young kid play on a phone without instructions. [[Tizzy - Predicting a Hit Checklist]]

## Changelog
- 2026-11-18: created from the 22 [[Tizzy RBLX]] videos.
- 2026-11-18: gate threshold corrected from the official DevForum announcement (500 → 250 → 100 in Nov 2026).
- 2026-11-18: algorithm, beta, Experiments and data-timing lines corrected against [[Roblox Discovery and Analytics]].
- 2026-11-24: single-game numbers trimmed (kept in the source notes); gate threshold kept only in [[Roblox Kids and Select Gate]].
- 2026-12-01: six rules added from the collector reference analysis (each seen in 2+ games: Summon a Pet Army, Slime RNG, Pet Simulator X / 99).
- 2026-12-01: four more after Steal an Egg (peak moment, AFK player-stat station, rig the first experience, end the tutorial on the next growth path).
- 2026-12-01: five more after Grow a Garden (restock timers, base as display case, Robux price beside money purchases, limited RNG packs, server-wide purchases); "Online beats offline" reworded.
- 2026-12-01: added the near-free permanent multiplier entry product (owner's correction; seen in Summon a Pet Army and Steal an Egg).
- 2026-12-04: Roblox's 20-minute idle kick under the AFK station; size gates against the kept army under the balancing method (from one project's progress test).

## Related
- [[Game Design]]
- [[Tizzy RBLX]]
- [[Earlier Game Postmortem]]
