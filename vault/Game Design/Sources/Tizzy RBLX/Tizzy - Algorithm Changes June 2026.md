---
type: source
source: Tizzy RBLX
title: "BIG UPDATE! New Roblox Algorithm Changes June 2026"
url: https://www.youtube.com/watch?v=pu2o80prNV8
published: 2026-06-21
views: 24141
views_checked: 2026-11-18
phases: [discovery/algorithm, metrics/analytics, thumbnail/icon, retention, live-ops]
---

# Tizzy - Algorithm Changes June 2026

Video: [BIG UPDATE! New Roblox Algorithm Changes June 2026](https://www.youtube.com/watch?v=pu2o80prNV8) (2026-06-21)
Topic: June 2026 Home Recommendations metric changes (QPTR split into PTR + first-play bounce rate, D28 tracked) and how to treat the game as a funnel.

Paraphrased notes, not a transcript. "(creator's claim)" marks statements about Roblox rules or the algorithm that are not verified against official docs.

## Key points
- New Home Recommendations stats in Creator Dashboard > Acquisition > Home Recs (creator's claim of the change): QPTR deprecated and split into Playthrough Rate (PTR: % of home impressions converting to play sessions) and First-Play Bounce Rate (% of new players leaving within the first 60 s; a 61-180 s bucket also exists).
- Bounce rate is a negative metric: the dashboard notes high rates lower Home Recs exposure; want it low. Creator's Hack a Business was ~20% ("too high").
- Experience detail page matters: Acquisition shows "user detail page CTR" (players who played from the detail page / viewers of it). Quick win: put your best thumbnails (from ads/Home Recs) on the detail page, each showing a different aspect of gameplay.
- Bounce rate reflects clickbait: mismatch between packaging and the first 60 s. Clickbait "mysterious game" clones and X99 modded clones/templates are now punished (creator's claim). Top devs experiment with intro cutscenes (Grow a Garden 2 has a ~15 s cutscene).
- Other key metrics: play days per user (now measured to D28), playtime per user; D1, D7, D28. Roblox has been explicit that engagement signals matter more than monetization (creator's reading of official docs/Roblox Learn videos, citing a principal PM "Sandeep" and VP of engineering "Benam").
- Clones need a meaningful core-loop twist (Hack a Business is inspired by Oil Empire with a twist).
- Ranking time unchanged; changes aim to surface higher-quality games. Farm or Die was "destroyed" by the new algorithm due to poor retention.
- Game-as-funnel: Home impression -> click (PTR) -> survive first 60 s (bounce) -> D1 -> D7 (days 2-7) -> D28 (days 8-28). Find the biggest leak vs genre benchmarks and form a hypothesis for that stage.
- Stage-to-fix mapping: PTR = packaging (thumbnail + title; test new thumbnails); bounce = expectation mismatch title/thumbnail vs first 60 s; D1 = tutorial/onboarding (first-time user experience); D7 = weekly events (admin abuse) plus enough content/mechanics (Hack a Business could be completed in ~2.5 h, so a big content update was planned); D28 = deeper progression mechanics (e.g. an index), meaningful ways to interact with content, not just more models.
- Filter funnels by device: tutorial completion 77% overall but console was ~30%, revealing a console bug.
- A/B test updates: Creator Dashboard "Experiments" lets you ship an update to a percentage of users and measure its effect on a stat (creator hadn't used it yet).

## Actionable checklist
1. In Acquisition > Home Recs, compare PTR, bounce rate, play days, playtime against similar games.
2. Check user detail page CTR; populate the detail page with your best, varied thumbnails.
3. Locate the biggest funnel leak and pick the matching lever (packaging, first-60-s promise, onboarding, events/content, deep progression).
4. Ensure the first 60 s deliver exactly what the title/thumbnail promise (consider a short cutscene).
5. Segment tutorial funnels by device and traffic source.
6. Make each update target one stat; use Experiments for A/B tests where possible.
7. Avoid clickbait and template clones; add a meaningful twist.

## Related
- [[Game Design]]
- [[Tizzy RBLX]]
- [[Roblox Game Design Lessons]]
