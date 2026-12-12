---
type: sop
status: in use
updated: 2026-12-12
---

# Game Design Process

The owner's repeatable process for every new Roblox game. Approved by the owner 2026-11-18. It is built for the owner's setup (see [[Game Design]] > Owner context; fill in team, ad budget per game and testers there). Evidence for each step lives in [[Roblox Game Design Lessons]]. Mistakes it guards against: [[Earlier Game Postmortem]].

**How AI uses this:** walk the owner through the current phase. Fill the game's design doc (`Game Design/Games/<Game>.md`, from `Templates/Game Design Doc.md`) as decisions are made. Don't skip a gate without the owner saying so. The owner decides, AI researches and drafts.

**Owner rules (2026-11-18):**
- **The story is the owner's.** AI never writes story, lore, setting events, NPCs, endings or story-driven systems unless the owner asks for suggestions. AI researches and structures; the owner authors.
- **Analyze before designing.** Never draft a loop, systems or content before the reference analysis has been done *with* the owner (see Phase 2, step 0).
- **One reference at a time, one skeleton at a time** (owner, 2026-12-01; pushed back three times in one run). Stay on one reference game until the owner says it is fully broken down; don't jump ahead or merge references into a design. When design starts, pick one skeleton with the owner first, then design details inside it; never offer options that mix two references' loops.
- **Give honest opinions.** The owner wants AI to disagree when evidence points elsewhere, not just agree. State the disagreement with reasons, then let the owner decide.

## Phase 0: Idea Inbox
- Any idea goes into an idea inbox note (`Game Design/Idea Inbox.md`, create your own) as one line: date, idea, source (a game played, a video), what felt fun. No judging here.

## Phase 0.5: Quick screen
- **First, ask the owner which kinds of game they feel like making now** (genre / feeling), and screen or rank only those. Researching ideas the owner isn't motivated to build wastes the work.
When the inbox holds more ideas than can be validated, AI screens them all at once. It eliminates nothing; it only helps the owner pick 2-3 for Gate 1. Per idea:
- Closest Roblox games, with visits, CCU now, created and updated dates.
- Obvious off-platform proof, if any.
- Market guess (blue / red / purple).
- MVP size for solo plus AI: S ≈ 2 weeks, M 3-6, L > 6.
- Likely audience.
- Gate-1 priority.
Data comes from the public Roblox search and games APIs (no login). Results go to a dated note, `Game Design/Idea Screen <date>.md`, and the status column of the idea inbox.

## Phase 1: Validate (Gate 1)
AI does the research. About 1-2 days. An idea moves on only if all boxes are checked.
- [ ] **Demand**: the fantasy keyword has several high-visit games on Creator Exchange, a rising game on RoTrends, or off-platform proof (Steam, CrazyGames, TikTok challenge, mobile charts). Record the numbers.
- [ ] **Market type**: blue (no supply), red (saturated), or **purple (demand with weak execution, preferred)**. In a red market, a meaningful twist plus an original title and thumbnail are mandatory.
- [ ] **Target players**: age band, likely gender split, main device. Check that the fantasy and the art style attract *these* players.
- [ ] **Core fantasy**: one sentence a young kid understands. Lunch-table test.
- [ ] **Title draft**: "Verb a Noun", "Be a Noun" or "Escape the Noun", about 3rd-grade words, implied challenge.
- [ ] **Building-block grid** of the top 4-6 similar games: fantasy, unique mechanic, core loop, RNG, level design, tension, progression, collection.
- [ ] **Gameplay check**: every grid row is based on actually seeing the game played (the owner plays it for 10-15 min, or AI reads a gameplay video), not only its description and thumbnail. Unchecked rows are marked unverified.
- [ ] **The twist**: which ≥20% changes, mostly the fantasy and the unique mechanic. Every other system is one players already know from a popular game.
- [ ] **Fit**: buildable by the owner plus AI as an MVP in a few weeks. If not, cut the scope or drop the idea. Story-driven games may judge fit after the story spine (Phase 2 step 0.5).
- [ ] **Owner motivation** confirmed (asked in Phase 0.5, before deep research).
→ Passed: create the design doc. Failed: leave it in the inbox with the reason.

## Phase 2: Design the MVP
- **Step 0: reference analysis, with the owner, before anything else.** For each reference game (Roblox and off-platform):
  - Its core loop.
  - Who plays it (age, gender lean, device, solo or co-op).
  - **Why it is fun**: the moments players love, from reviews, videos and the owner's own play.
  - What the owner liked and disliked about it.
  AI gathers evidence; the owner adds their own play experience. Only then decide which blocks to borrow.
- **Step 0.5 (story-driven games only): story spine, by the owner, worked backward.** AI asks one question at a time
  and writes down the answers; it adds no story content.
  1. Ending(s): how does a run end?
  2. Backstory: what happened before the player starts?
  3. Constraint: what does that force the player to do?
  4. Derive: areas the layout needs, map size, NPCs, key items.
  5. Scope it: if too big for the MVP, ship one ending / part of the map first and add the rest through updates.
- Core loop in one line, plus feedback (sound and VFX) for every core action.
- **First 90 seconds script**: the title's promise delivered within 5-30 s, one mechanic at a time, no shop or offers, contextual tutorials for everything else.
- Progression for the first 30-60 min: milestones and the minute each should happen.
- Social element (co-play, visible flex, PvP or co-op) and one clippable moment.
- Monetization draft: starter pack, pain-relieving consumables, a price ladder. Light for now; it's tuned after retention is healthy.
- Art style chosen for the target players, not for speed.
- **Cut list**: what is *not* in the MVP.
- **Success and stop criteria written now** (see Phase 8), before any ad money is spent.

## Phase 3: Build the MVP
- Build in Studio with AI (code stack: [[Code Stack]], Systems topic).
- Funnel events from day one: every onboarding step and every early progression milestone.
- Keep a published test place separate from the live place.

## Phase 4: Test before ads (Gate 2)
- [ ] The owner plays on a fresh alt account and writes a minute-by-minute timeline.
- [ ] Played on a phone and, if possible, a console.
- [ ] 3+ testers from a testing community, free or paid. Paid testers grind ~2-3 h with a fixed log: item, cost, unlock time, where they got stuck, what was confusing.
- [ ] Testers finish the tutorial without help, and nobody hits a progression wall in the first 30 min.
- [ ] No economy-breaking exploits found.
→ Fix and retest until all boxes are checked. This gate exists so problems are found before ads, not during them.

## Phase 5: Packaging
- 10-25 thumbnails across concept types (before/after, first-person, two characters, one character plus an action). Check each on mobile (qptr.io).
- Final title (keyword checked; keep it stable afterwards, renaming hurts search), icon, and description with a summary in the first sentence.
- **A custom thumbnail is required** for any Home recommendation impressions. Keep **2-5 active thumbnails** (Roblox personalizes which one each user sees). Upload a real gameplay video: no trailer, voiceover or promo text.
- No copied titles or images, no reward-led titles ("free Robux"), and metadata that matches the gameplay. All of these reduce exposure.
Facts: [[Roblox Discovery and Analytics]].

## Phase 6: Launch, stage 1 (beta + data)
- Publish in **beta mode**: the game is public but outside Home recommendations and their tracking, so weak early stats don't count against it.
- Ads: about **US$50-80 of the US$200** over 4-7 days (goal: Plays, recommended targeting, daily budget, several thumbnails). Unverified proposal, to be adjusted after the first real run.
- Read: onboarding funnel, new-user first-session retention (still there at 1 and 5 min?), D1, average playtime (≥10 min matters for engagement rewards), device split. Ads data can take up to 48 h. D7 shows only 7 days after a cohort's first play.
- Patch daily: bugs, then tutorial versions compared through funnels.
- Note: the Analytics dashboard needs >10 DAU and 10 play hours for 7 straight days. Before that, rely on funnels, playtests and in-game feedback.
- Leave beta only when D1 and early bounce look healthy against the similar-games benchmark band.

## Phase 7: Launch, stage 2 (go public, iterate)
- Turn beta off and spend the rest of the budget (about US$120-150). Use the Ads Manager goal **"Qualify for Kids and Select"** until the highly engaged players threshold is met (Audience Reach tab; [[Roblox Kids and Select Gate]]), then "Plays".
- Ranking uses only players who came from Home recommendations. Ad players help the game get considered, but their stats never count toward ranking. After ads, read **Acquisition > Home Recommendations**.
- Weekly cycle: pick the **weakest signal** in priority order:
  1. PTR (fix with packaging).
  2. First-play bounce (title promise vs the first 60 s).
  3. D1 play days (onboarding).
  4. D2-7 play days (progression).
  5. D8-28 play days (endgame, social).
  6. Playtime.
  7. Co-play.
  8. Spend.
  Write "if I change Y, signal X improves", back it with 3 sources (player feedback, a dashboard curve, a competitor check), ship, measure (most signals update within 24 h, retention needs its window), then keep or revert.
- Benchmarks are a guide only; they don't affect ranking. Experiments (A/B) only pay off from about 1000 DAU, so a small game uses sequential keep/revert instead.

## Phase 8: Decide (Gate 3)
Criteria are copied into the design doc in Phase 2.
- **Success → live ops**: Home recommendation impressions exceed ad impressions, and CCU holds after ads stop. Live-ops cadence: patches any time, small updates every 2-4 weeks (weekly in the first month), big ones every 2-3 months.
- **Stop → postmortem**: after 2-3 cycles, the weakest top-tier signal (PTR, bounce, D1 or D2-7) is still below the similar-games benchmark band and not improving. Don't spend more. Exact numbers are to be set from the owner's own data after a few games.
- An RFY impression drop right after ads is normal (ad players count as already reached), not a reason to stop.

## Phase 9: Postmortem
- Finish the design doc's postmortem: what worked, what didn't, data, lessons.
- Add new general lessons to [[Roblox Game Design Lessons]]. Update this SOP if the process itself was wrong.

## Changelog
- 2026-11-18: first version approved by the owner; not yet run on a real game.
- 2026-11-18: phases 5-8 filled from official docs (beta mode, ad budget split proposal, signal priority, data thresholds).
- 2026-11-18: added Phase 0.5 quick screen (owner approved), first run on 28 inbox ideas.
- 2026-11-18: Gate 1 now requires a gameplay check for the building-block grid (AI misread a game's loop from its description).
- 2026-11-18: owner-motivation check added to Phase 0.5 and Gate 1.
- 2026-11-18: owner rules added (owner authors the story; analyze references with the owner before designing; honest opinions). Phase 2 now starts with a reference analysis. Trigger: AI drafted a core loop with invented story and systems and skipped the analysis.

- 2026-11-19: Phase 2 step 0.5 added, story spine worked backward for story-driven games (owner's request).
- 2026-11-24: cleanup: one-off origin notes removed from rules, motivation check kept once, fit exception moved into Gate 1.
- 2026-12-01: owner rule added: one reference at a time, one skeleton at a time .

## Related
- [[Game Design]]
- [[Roblox Game Design Lessons]]
- [[Earlier Game Postmortem]]
- [[Roblox Kids and Select Gate]]
- [[Roblox Discovery and Analytics]]
