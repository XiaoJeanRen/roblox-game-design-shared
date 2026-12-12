---
type: platform-rule
source: Roblox official (create.roblox.com/docs, DevForum staff posts)
checked: 2026-11-18
---

# Roblox Discovery and Analytics

Official facts on how Home recommendations rank games and what the Creator Analytics dashboard measures. 24 official sources were read on 2026-11-18 and paraphrased below. This note outranks YouTuber claims. Check the docs again if a fact matters and the note is more than a few months old.

## Design takeaways
1. **Only organic "Recommended for You" (RFY) players count for ranking.** Ads, search, friends and social traffic only help a game get *retrieved* (considered). Ad players' stats never feed ranking, and ads don't change RFY ranking.
2. **Signal tiers.**
   - Most important: play-through rate (PTR), first-play bounce (under 60 s and 61-180 s, negative), play days per user (D1, D2-7 and D8-28), and playtime per user (capped at 60 min/day).
   - Important: intentional co-play days (invites, joins, private and reserved servers), qualified play sessions, spend days, and Robux spent.
   - All signals are per-user averages, so small games aren't disadvantaged.
3. **Windows are D1 / D2-7 / D8-28** since 2026-06-16 (no longer 7 days). Early signals (PTR, bounce, D1) apply right away.
4. **Benchmarks are a guide only.** Similar-game benchmarks (50th-90th percentile of games with 100+ DAU) don't affect the algorithm, and genre tags aren't a ranking factor.
5. **A custom thumbnail is required** for any Home recommendation impressions. Thumbnail personalization uses 2-5 active thumbnails (+8.5% qualified PTR on average). Gameplay videos autoplay in RFY (+39% playtime in tests) but don't change ranking.
6. **Copies get deprioritized.** Titles, visuals or place files that closely copy other games are deprioritized. Visibility goes to the game that *first added* the unique metadata. Also penalized: reward-led titles, giveaway marketing, and mismatched metadata.
7. **Beta mode** keeps a public game out of RFY and out of Home Recommendations tracking. Use it to test with friends or ads before being judged.
8. **Retention comes before monetization** (stated). Diagnosis:
   - Early leavers or low D1 → onboarding (fun within 5 min).
   - Low D7 → progression.
   - Low D30 → endgame and social features.
   - Suggested cadence: small updates every 2-4 weeks, big ones every 2-3 months.
9. **Data thresholds.**
   - Analytics needs >10 DAU and 10 play hours for 7 straight days.
   - Insights and Performance need 100+ DAU. AI reports need 1000+ DAU.
   - Experiments (A/B tests of config values) are only useful from about 1000 DAU.
   - A small game must rely on funnels, playtests and keep/revert updates.
10. **Data timing.**
    - Most RFY signals update within 24 h.
    - Ads data can take up to 48 h.
    - D7 and D30 retention show only 7 and 30 days after a cohort's first play.
    - An RFY impression drop after running ads is not a penalty: ad-acquired users count as already reached.
11. **Kids and Select.**
    - Threshold and its changes: [[Roblox Kids and Select Gate]] (the one place that tracks it).
    - Progress shows in Creator Hub > Audience Reach.
    - Ads Manager has a "Qualify for Kids and Select" goal.
    - Details: [[Roblox Kids and Select Gate]].
12. **Money facts.**
    - The top 15% of payers bring about 50% of revenue.
    - Daily Engagement Rewards (paid when an Active Spender plays) need at least 10 min of playtime.
    - Plan monetization before launch with consumables and durables at several price points.

## Source notes
---

### 1. Discovery (docs)
URL: https://create.roblox.com/docs/discovery#how-recommendation-works (markdown: /docs/en-us/discovery.md)
- Recommended for You (RFY) works in two stages. **Retrieval** first picks a candidate set per user using engagement, retention and monetization. **Ranking** then personalizes the order for each user.
- **Ranking uses only users who arrived organically from RFY.** Players from ads, curation, friends, search or social media don't count toward ranking. Those sources can still help a game get *retrieved*, meaning considered at all.
- Even a few players can be enough to signal that a game deserves wider distribution. Roblox calls this "explore and expand": it tests new user cohorts after a change and keeps showing the game to similar cohorts if they engage and monetize well.
- Four things move impressions: your own updates and gameplay changes, Roblox algorithm changes, overall Home traffic (seasonality: weekly, summer, holidays) and competing games.
- **Most important signals:**
  - Play-through rate: plays after seeing the game in RFY.
  - First-play bounce rate: a negative signal, measured in two buckets, under 60 s and 61-180 s.
  - Play days per user: split into D1, D2-7 and D8-28.
  - Playtime per user: capped at 60 min per user, per game, per day.
- **Important signals:**
  - Intentional co-play days per user: returning to play with friends via join, invite or private server.
  - Qualified play sessions per user: meaningful sessions, with accidental clicks and quick exits filtered out.
  - Spend days per user.
  - Robux spent per user.
- All signals are per-user averages, not totals, and count only organic RFY users. Roblox says this keeps small games with engaged players from being disadvantaged.
- Dashboard path: Analytics > Acquisition > Home Recommendations tab. An impression drop usually follows a fall in PTR, play days or playtime, or a rise in bounce rate.
- Diagnosis tip: compare D1, D2-7 and D8-28 separately. If D1 is stable while D2-7 and D8-28 fall, the problem is retention.
- **Benchmarks** (shown for similar games) are only a rough guide and do not affect the algorithm in any way.
- PTR can dip temporarily while impressions rise during early discovery. It should stabilize afterward.
- Ads example: 10K daily RFY players plus 5K from ads. RFY traffic should hold if the RFY cohort's behavior doesn't change. Ad users never count toward RFY ranking.
- **A custom thumbnail is required.** Games with only the default thumbnail get no Home recommendation impressions.
- Don'ts:
  - Irrelevant keywords.
  - Thumbnails or metadata that don't match the gameplay.
  - Reward-led titles (Roblox's example: "Robux! Play now!").
  - Leaning on promotional monetary rewards.
  - **Titles, visuals or place files that closely copy existing games**, which get deprioritized.
  - Repetitive titles or images. Following a trend is fine if you add your own spin.
- Quality is reassessed with every update. A "reduced exposure" banner on the Creator Dashboard updates daily. To appeal, go through Support > Discovery Content Quality > Quality Reduced Exposure, with the Universe ID and creator ID.
- Search is moving to semantic, natural-language queries in all supported languages.
- Other Home surfaces: Discover charts, Standout Games (hand-curated novel games), Live Events and experience events (up to 5 thumbnails), plus experience notifications.
- The page does not mention beta mode, maturity ratings, deep play-through rate, rolling windows or data latency.

### 2. Discovery FAQ (docs)
URL: https://create.roblox.com/docs/discovery-faq
- Sponsored tiles go through the ads system and are not RFY candidates. A game can appear in both for the same user, spaced apart.
- Engagement, retention and spend from **ad-acquired users are excluded from RFY signals**. This still holds if that user later returns through Home.
- An RFY impression drop after running ads is not a penalty. Ad-acquired users count as already acquired, so they generally won't be shown the game in RFY.
- Signals are staged:
  1. First session: PTR and first-play bounce.
  2. Day 1: playtime, play days, spend, co-play.
  3. Days 2-7.
  4. Days 8-28.
- Early signals apply immediately, so new games don't wait 28 days. The page says "moving window" and gives no fixed 7-day rolling window.
- D2-7 play days = how many of those 6 days users played, on average. D1, D2-7 and D8-28 are evaluated separately, then combined to set impression volume.
- **Genre and gameplay type are not explicit ranking factors.** The algorithm learns from behavior, so changing the genre tag doesn't change the signals.
- Benchmark games don't affect recommendations, and your benchmark group can change as the game scales.
- Accurate genre tags and an accurate gameplay video set expectations. Inaccurate descriptions cause bounces.
- Thumbnails or titles that are virtually indistinguishable from other games can reduce discoverability. Reusing your **own** thumbnails within your own game or group network should not hurt. When games are alike, **visibility goes to the game that first added the unique metadata or place file**, not the one created first.
- Roblox prioritizes retention improvements over monetization.
- Retrieval needs only a very low minimum of plays from any source. Each user's pre-ranking list narrows to roughly 100 games on their Home.
- Reduced-exposure causes:
  - Giveaway-led marketing.
  - Mismatched metadata.
  - Non-unique games.
  - Safety or Community Standards violations.
- Ordinary ranking fluctuation, seasonality and competition are not penalties.
- The algorithm tests games daily.

### 3. DevForum (staff): "Recommended For You Algorithm Improvements That Better Value Long-Term Retention" (2026-06-16)
URL: https://devforum.roblox.com/t/recommended-for-you-algorithm-improvements-that-better-value-long-term-retention/4684575
- The RFY observation window was **expanded from 7 days to 28 days**. Long-term retention is measured directly in D1, D2-7 and D8-28 windows. The signals are:
  - Playtime.
  - Play days.
  - Qualified play sessions.
  - Intentional co-play days.
  - Spend days.
  - Robux spent.
- **QPTR removed. Play-through rate (PTR) and first-play bounce rate added.** Their job is to measure what happens right after a click, separately from session quality and retention.
- Roblox now publishes the relative importance of signals (the Most important / Important tiers in the docs).
- All signals are based on users who joined organically from the RFY sort on Home. Dashboard: Creator Analytics > Acquisition > Home Recommendations.
- Benchmarks and benchmark games don't affect the algorithm in any way.
- Thumbnail personalization will be tested using PTR.

### 4. DevForum (staff): "Boost Your Discovery with the Improved RFY Algorithm and Analytics" (2025-04-01, updated 2025-12-11). Historical: the old signal set
URL: https://devforum.roblox.com/t/boost-your-discovery-with-the-improved-recommended-for-you-algorithm-and-analytics-for-creators/3587441
- Signals at the time (superseded in June 2026) all used **7-day** windows:
  - qPTR.
  - 7-day playtime per user (60-min/day cap).
  - 7-day play days per user.
  - **7-day spend days per user**.
  - 7-day Robux spent per user.
  - 7-day intentional co-play days per user.
- Intentional co-play means joining friends via invite, join or private server, not matchmaking. **As of 2025-12-11, sessions in reserved servers count as intentional co-play.**
- Roblox says users who play more often, spend, and play with friends retain better long-term. The post recommends invite prompts and private servers.
- Changes to signals usually show up in impressions a few days later. **Most signals update within 24 h.**
- Benchmarks don't directly affect the algorithm. A list of similar experiences your users also like appears at the bottom of the tab.
- Home is where over 90% of traffic starts.
- Staff comment: the dashboard's QPTR is session-level, meaning qualified plays divided by Home-rec impressions. It used to be unique-user-level.
- No single signal is "most important". They work together. Better retention, engagement and monetization all strengthen the signals.

### 5. DevForum (staff): "How we are improving Home this year" (2026-03-10, updates through 2026-07-29)
URL: https://devforum.roblox.com/t/how-we-are-improving-home-this-year/4502571
- Today's Picks became **Standout Games**, curated novel games with a nomination form.
- New RFY signal, **Deep play-through rate**: conversion into sustained, deeper interest, aimed at helping deep games.
- **2026-03-26:** new signal "qualified play sessions per user in the last 7 days". "Not interested" feedback from users is being integrated into discovery. A Not-interested stat appears on the Overview tab.
- Weights are moving toward dynamic, personalized weighting, so there is no single global formula. Judge each signal by how relevant it is to your genre (for example, deep games naturally have fewer repeat plays).
- Ads are now blended throughout the RFY sort, clearly labeled. Ad-acquired behavior should not affect organic RFY ranking.
- Gameplay videos:
  - 2026-04: shown in Standout Games.
  - 2026-05: in an RFY test.
  - 2026-07-29: autoplay in RFY on hover or on scroll-stop, with up to +39% RFY playtime in tests.
  - Videos don't change ranking. Upload them in Place settings > Videos. They must be real, current gameplay: no trailers, voiceover, lyrics or promo text.
- Roblox is testing onboarding for older and new players. It advises clear, intuitive onboarding.

### 6. DevForum (staff): "A new way to test before launch: Experience Betas" (2025-12-12)
URL: https://devforum.roblox.com/t/a-new-way-to-test-before-launch-experience-betas/4144485
- A beta game is public: accessible, searchable and linkable. It **does not appear in recommendation sorts like RFY and is not tracked by the Home Recommendations system** until you leave beta.
- To enable: Creator Hub > Settings > Privacy = Public > toggle "Enable beta mode". You can switch between private and beta freely.
- Players see no beta label by default.
- Suggested beta audience: friends, community links or Sponsored Ads.
- Best practice: set KPI targets before launch. Early betas focus on D1; later betas cover D7, D30 and monetization. Use Funnel Events, Custom Events and the Player Feedback API.
- The maturity questionnaire is still required in beta.
- Community threads (not staff) report that impressions are slow to return after leaving beta. That part is unverified.

### 7. Analytics dashboard (docs)
URL: https://create.roblox.com/docs/en-us/production/analytics/analytics-dashboard
- Eligibility: more than 10 DAU and 10 play hours for 7 consecutive days. Requires a verified email, 2SV and accepted terms.
- Dashboard sections: Overview, Retention, Engagement, Acquisition, Demographics, Feedback, Monetization, Explore (custom charts and formulas), and Sales data.
- **Similar-game benchmarks** cover Retention, Average Session Time, ARPPU, ARPDAU, CVR and Play Through Rate. They show the 50th-90th percentile band of games with at least 100 DAU. Comparison group, in fallback order:
  1. Games with similar players.
  2. Genre, if the game has an internal genre.
  3. All experiences.
- "Overall success" benchmarks compare against the top 1000 games by rolling 30-day playtime, in tiers of Top 200, 500 and 1000. Games under 30 days old are excluded. Updated daily.
- Segments:
  - Active payer status (percentile within your game): Top 15%, Intermediate 35%, Casual 50%, Lapsed (no spend in 30 days), Never.
  - Platform spender: Active = $9.99 or more spent anywhere on Roblox in the last 60 days.
  - In-experience activity: Early / Active / Lapsed / Reactivated, on 30-day windows.
  - User engagement: days played in the last 7 days. 0 = inactive, 1 = low, 2-3 = medium, 4-7 = high.
  - Plus first-played cohort, memory group, platform and OS.
- The L7 (7-day moving average) option removes weekly seasonality.
- Sales CSV regenerates every 48 h. Charts can't be exported until the game has been enrolled for 48 h.
- No general data latency is stated.

### 8. Analytics overview (docs)
URL: https://create.roblox.com/docs/production/analytics
- Analytics Home has a watchlist of up to 9 games. Benchmark scorecards need 100+ DAU.
- AnalyticsService:GetPlayerSegmentsAsync() lets the game read player segments at runtime, for example to target offers.

### 9. Acquisition (docs)
URL: https://create.roblox.com/docs/production/analytics/acquisition
- Metrics:
  - Users with plays: unique new users who played.
  - **Conversion rate**: % of new users who played after an impression.
  - D7 retention: share of new players who play again on day 8 after their first session.
  - 7D playtime per user (cumulative).
  - 30D payer conversion.
  - 30D revenue per user (excludes subscriptions, engagement payouts and immersive ads).
- Charts:
  - New and returning users with plays and impressions, per source.
  - Play-through rate.
  - Cumulative new-user funnel.
- Sources:
  - Home recommendations.
  - Continue play, Today's Picks, Home other, Friends.
  - Search: includes the "Recommended" row on the Experience Details Page.
  - Charts.
  - Sponsored ads (incl. Sponsored Takeovers).
  - Search ads, Portal ads.
  - Teleport, Other.
- With "Exclude from Recommendations" on, Home-rec metrics are 0.
- The page has no "user/experience details page CTR" metric.
- The page advises keeping session time, D1, payer conversion and ARPPU at or above the similar-game benchmarks.

### 10. Engagement (docs)
URL: https://create.roblox.com/docs/production/analytics/engagement
- Average session time = total time / sessions.
- **New User First Session Retention**: share of new users still playing X minutes after their first join (for example, 5 min). It compares the current period with the previous one.
- Advice:
  - Get players into the fun in the first 5 minutes.
  - Use short contextual tooltips instead of long tutorials.
  - Give starter items or currency.
  - Design for group play.
  - Set short-, mid- and long-term goals.
  - Keep enough content unlocked for the first session.
  - Test on low-end devices.
- If first-session retention drops after an update, check the onboarding changes and the error and performance reports.

### 11. Retention (docs)
URL: https://create.roblox.com/docs/production/analytics/retention
- D1 / D7 / D30 retention, indexed by first-play date (cohorts). Daily cohorts cover 10 days; weekly cohorts (Mon-Sun) cover 10 weeks.
- Down-funnel metrics: 7D playtime, 7D player conversion, 7D and 30D revenue per user.
- **D7 data appears 7 days after a cohort's first play, and D30 after 30 days**, so the newest points are empty.
- A dip after a big influx of new users is typical and temporary.
- Guidance:
  - D1 = core loop and FTUE (onboarding of 5 minutes or less).
  - D7 = progression.
  - D30 = endgame and social systems (trading, guilds, PvP, leaderboards).
- Update cadence: small updates every 2-4 weeks, big features every 2-3 months.

### 12. Monetization (docs)
URL: https://create.roblox.com/docs/production/analytics/monetization
- Revenue is reported hourly and daily, split into dev products, passes and commissions.
- Conversion rate = paying users / DAU.
- ARPPU = revenue per paying user.
- ARPDAU = revenue per DAU (payer conversion combined with ARPPU).
- The page doesn't define "spend days".
- Advice:
  - Plan monetization before launch.
  - Mix consumables and durables, at several price points.
  - Offer welcome or first-purchase deals.
  - Add seasonal items.
- High ARPPU with low ARPDAU means revenue comes from a few whales, so broaden spending.

### 13. Get started with analytics (docs)
URL: https://create.roblox.com/docs/production/analytics/get-started
- Diagnostics:
  - Many players leaving early: check onboarding, difficulty spikes or unclear goals.
  - Low D1: check onboarding.
  - Low D7: check progression.
  - Low D30: check endgame.
  - Low ARPPU: check item value.
- The top 15% of payers account for about 50% of revenue on average.
- Daily Engagement Rewards pay a bonus per day an Active Spender plays, with at least 10 min of playtime required. So average playtime of around 10 min or less is a warning sign.

### 14. Insights (docs)
URL: https://create.roblox.com/docs/production/analytics/insights
- Insights:
  - Overview alerts, updated daily: need 100+ DAU.
  - Achievement panel: 6-month highs.
  - AI weekly and monthly analytics reports: need 1000+ DAU.
  - AI player-feedback reports: need 20+ comments.

### 15. Funnel events (docs)
URL: https://create.roblox.com/docs/production/analytics/funnel-events
- API:
  - LogOnboardingFunnelStepEvent: one-time funnels.
  - LogFunnelStepEvent: recurring funnels, such as a shop, using a funnelSessionId.
  - Calls are server-only and work only in published games.
- Up to 10 funnel tabs.
- Skipped steps mark the earlier steps complete.
- A step expires after 180 days of inactivity.
- Filters apply to step 1 only. Cohorts are grouped by funnel entry date.
- Start with an onboarding funnel. The Plant example showed 70% dropping off at one step.
- Validate step numbers on the server.
- How we design and build one: [[Onboarding Funnel]] (Systems topic).

### 16. Experiments (docs)
URL: https://create.roblox.com/docs/production/experiments
- These are A/B tests of **config** values (in-experience, needs code via ConfigService:GetConfigForPlayerAsync) or of matchmaking configs (no code).
- **Rollout %** = share of players enrolled. Up to 2 variants plus control. Example: a 40% rollout with a 50/50 split gives about 20% / 20%.
- Duration is 14-60 days.
- Default metrics:
  - D1 and D7 retention.
  - Playtime.
  - ARPU and ARPPU.
  - Payer conversion.
  - Session time.
- Up to 3 custom metrics from custom, economy or funnel events. New events can take up to 24 h to appear.
- Early-harm monitoring (first 24 h, every 5 min):
  - Thresholds: Playtime -10%, ARPU -20%, payer conversion -20%.
  - No harm decisions are made with fewer than 10,000 enrolled players.
- Results update daily. A change is significant when its confidence interval excludes 0. The page warns about SRM.
- **Games under about 1000 DAU may struggle to get useful data** (minimum detectable effect).
- One active experiment per config key.

### 17. Feedback (docs)
URL: https://create.roblox.com/docs/production/analytics/feedback
- Metrics: total votes, % upvotes, and the change vs. the previous period.
- Comments are attached to votes, logged since 2025-03-17, filtered, and include device and platform.
- Ratings update at end of day. Data can be exported as CSV.

### 18. Performance (docs)
URL: https://create.roblox.com/docs/production/analytics/performance
- Path: Monitoring > Performance. Needs 100+ DAU.
- Client metrics:
  - FPS.
  - CPU time: under 16 ms for 60 FPS.
  - Crash rate = crashes / ended sessions.
  - OOM exits.
  - Memory %.
- Server metrics:
  - FPS: 60 is the cap.
  - CPU time: under 16 ms.
  - Memory: keep under 50% and about 3 GB.
- Compare by Place Version, and roll back if severe.
- Crashes early in a session also feed first-play bounce (community observation, not staff).

### 19. Publish games and places (docs)
URL: https://create.roblox.com/docs/production/publishing/publish-games-and-places
- **Exclude from recommendations** (public games only): removes the game from RFY. Path: Audience > Advanced Settings > Recommendations.
- Content questionnaire:
  - Answering "No" to age-restricted content gives a "Content May Vary" rating, and release goes **only to age-checked 16+**.
  - All-ages release needs a Minimal, Mild or Moderate (9+) rating.
- Release to 16+: account in good standing and at least 2 days old, plus an age check.
- Release to all ages (Kids & Select):
  - Age verification.
  - 2FA.
  - 2 months of Plus or Premium, or a refundable fee.
  - Passing the Kids & Select evaluation.
- Early testers: up to 10 invited friends (age rules apply).
- Metadata:
  - Keep the name stable (renaming hurts findability).
  - Don't repeat words.
  - Use at most 1-2 emojis.
  - Put a summary in the first sentence of the description.
  - No keyword stuffing.
  - Set Genre and Subgenre.

### 20. Roblox Kids and Select (docs)
URL: https://create.roblox.com/docs/production/publishing/kids-and-select
- Kids (5-8): Minimal or Mild content.
- Select (9-15): up to Moderate (9+).
- Roblox (16+): all except Restricted.
- Evaluation:
  1. Trial: available only to **age-checked 16+**.
  2. Highly-engaged-player (HEP) analysis, checked hourly for bots.
  3. Safety review.
  4. Threshold: **250 unique plays by HEPs within 60 days** (as the docs read on 2026-11-18).
- HEP: made a **minimum purchase anywhere on Roblox in the last 60 days** and spent time in your game in that window. No spend in your game is needed, so free-to-play counts. Exact tenure and playtime criteria are not published and may change.
- Progress shows in the Creator Hub **Audience Reach** tab.
- Expedited review: refundable 50,000 Robux.

### 21. DevForum (staff): "Highly Engaged Player Threshold Drops to 250" (2026-08-20)
URL: https://devforum.roblox.com/t/highly-engaged-player-threshold-drops-to-250/4820164
- Timeline:
  - 2026-07-06: HEP definition relaxed (+33% new games entering the catalog).
  - 2026-07-16: **maintenance bar** to stay in the catalog cut from 100 to 25 HEPs.
  - 2026-08-19: entry threshold cut from 500 to 250.

### 22. DevForum (staff): "Making Publishing Easier: Our Vision and What's Coming" (2026-09-12)
URL: https://devforum.roblox.com/t/making-publishing-easier-our-vision-and-whats-coming/4865780
- Roadmap:
  - Expedited review fee cut from 100,000 to 50,000 Robux (immediate).
  - Facial age estimation instead of ID for under-18 creators.
  - Asset iteration and early testers (10 friends).
  - A single-question path to 16+ (Sept 2026).
  - **HEP threshold for Kids & Select to drop from 250 to 100, scheduled "November 2026"**.
- No launch post confirming 100 was found as of 2026-11-18, and the docs still say 250.

### 23. Thumbnails (docs)
URL: https://create.roblox.com/docs/production/publishing/thumbnails
- Up to 10 images or videos. 16:9, ideally 1920x1080. Video uploads: 3 per month.
- **Thumbnail personalization** (Home): starts with 2-5 active thumbnails. Each user sees the one most likely to engage them.
  - Average +8.5% qualified PTR in tests.
  - Keep several active.
  - Refresh them with major updates, then leave them alone.
  - The table shows Impressions, Qualified Plays, Avg Playtime, Qualified PTR and Winning Segment.
- Keep key elements away from the bottom edge, where the player-count overlay sits.
- Don'ts:
  - Misrepresented gameplay.
  - Visuals beyond what's in the game.
  - Real-life footage.
  - Voiceover or lyrics.
  - Promo claims like "50% off".
  - Heavy text.

### 24. Ads Manager (docs)
URL: https://create.roblox.com/docs/production/promotion/ads-manager
- Sponsored ads appear on Home and in search. **Running ads does not change RFY ranking.**
- Games whose metadata or place files closely resemble existing games may rank lower in search and get weaker ad results.
- Goals:
  - Plays.
  - Earnings (limited).
  - **Qualify for Kids and Select**: targets age-checked HEPs. Higher cost per play; stops once the threshold is met.
- Auto-bidding. Daily or lifetime budget.
- Robux-to-credit conversion is irreversible, minimum 1 credit. Card payments need age 18+.
- Audiences:
  - All.
  - New: never played, or not in 180+ days.
  - Recent: last 30 days, needs 10k+ players.
  - Lapsed: 30-180 days ago, needs 20k+.
- Metrics:
  - Impressions.
  - Clicks.
  - Plays.
  - Playtime.
  - CPP.
  - Earnings.
  - ROAS.
- Attribution covers up to 30 days. **Data can take up to 48 h.**
- Moderation: campaigns about 24 h, assets about 48 h.

### 25. Event types and limits: economy, custom, journey events, custom fields (docs, read 2026-12-10)
URLs: https://create.roblox.com/docs/production/analytics/event-types , .../economy-events , .../custom-events ,
.../custom-fields , .../journey-events
- All `AnalyticsService` calls: server only, published games only (Studio and client calls are dropped).
- Rate: 120 + 20 x CCU calls a minute per server, all kinds together; past it, events drop silently.
- Limits (reset daily; data rolls off 90 days after the last event): 3 custom fields (CustomField01-03, string
  values; past 8,000 combined values they group as "Other"); economy: 10 currencies, transaction types past 20 and
  item SKUs past 100 group as "Other"; funnels: 10, 100 steps each; custom: 100 event names.
- Economy: `LogEconomyEvent(player, flowType Source/Sink, currency, amount (always positive), endingBalance (after),
  transactionType, itemSku?, customFields?)`. Standard types: IAP, TimedReward, Onboarding, Shop, Gameplay,
  ContextualPurchase (own names allowed). No SKU shows "N/A". Dashboard: sources vs sinks by category, average
  wallet (payers vs non-payers), top sources / sinks; up to 5 currencies shown.
- Custom: `LogCustomEvent(player, name, value?, customFields?)`; aggregations count, unique users, sum, avg, min,
  max, avg per user; charts take up to 24 h. Prefer one name + a field over many names.
- Recurring funnels: only the 10 most recent `funnelSessionId`s per player per funnel count; repeated steps are
  ignored but still use the rate.
- Journeys (`LogJourneyEvent(player, journey, node, sessionId?, ...)`, up to 3 custom fields): branching flows of
  2-10 stages x 1-10 nodes; the journey must first be configured in Creator Hub (Analytics > Journeys) or as a
  `JourneysConfig` creator config (Open Cloud key with universe:write); nodes not in the published config don't
  count. Sessions and Users views, Sankey chart, filters by custom fields, payer, new user, platform. Configs are
  processed daily; a new version does not move existing users.
- "View Events" on the Economy / Funnel / Custom pages lists recent events in near real time (the check after
  publishing); errors go to the Error Report.
- How we set analytics up: [[Game Analytics]] (Systems topic).

## Related
- [[Game Design]]
- [[Roblox Kids and Select Gate]]
- [[Game Design Process]]
- [[Roblox Game Design Lessons]]
