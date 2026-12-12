---
type: source
source: Tizzy RBLX
title: "I Made 3 Viral Roblox Games in a Row (Here's What I Wish I Knew Sooner)"
url: https://www.youtube.com/watch?v=_JyiKfNNqls
published: 2026-10-15
views: 83965
views_checked: 2026-11-18
phases: [core-loop, feedback/juice, retention, metrics/analytics, monetization, live-ops, scope/speed, ai-tools]
---

# Tizzy - Raise Anomaly Postmortem

Video: [I Made 3 Viral Roblox Games in a Row (Here's What I Wish I Knew Sooner)](https://www.youtube.com/watch?v=_JyiKfNNqls) (2026-10-15)
Topic: Post-mortem of "Raise Anomaly" (simulator): onboarding, progression balancing, monetization, testing, team management lessons.

Paraphrased notes, not a transcript. "(creator's claim)" marks statements about Roblox rules or the algorithm that are not verified against official docs.

## Key points
- Previous viral releases: Hack a Business, Build a Base and Steal, Raise Anomaly. Raise Anomaly's "$44K/mo" title was extrapolated from one weekend; real lifetime revenue came in ~$10-12K short, and the game died to ~235 CCU after about a month. Creator is moving away from trend simulators because they only live ~1 month.
- Track every onboarding step as a funnel (join > steal egg > enter safe zone > return to plot > equip egg > place egg > hatch egg). Biggest drop-off was "steal the egg", blamed on a misleading title / core loop choice.
- First 90 seconds must be frictionless: auto-equip the stolen egg (top egg games do this) instead of making players pick it from the hotbar.
- Pre-load needed items (e.g. 3 hamburgers in inventory) and teach the food shop only when the player runs out: "contextual tutorial".
- Make the first core action a big "wow" moment (first feed grows the anomaly ~5x more than normal).
- Teach the core loop only (get the thing > earn from it > progress to get more), then set players free. Avoid fast context switching; let players feel one upgrade before teaching the next.
- Contextual tutorials fire from back-end triggers, e.g. player reaches 1K cash -> teach trails; first time plot is full -> teach plot upgrade; typically 5-10 min into a session.
- Progression mistake: launch D1 retention was 6-8% (a "home wreck"); after a progression overhaul it rose to ~16%. Cause: a progression wall around minute 10 (treadmills too expensive, players didn't know how to upgrade plots). Creator only tested on his already-progressed account; always test on a fresh alt.
- Track progression milestones as funnels too (1st, 2nd... treadmill purchase, plot upgrades). Data showed only ~60% bought the first treadmill and 26% upgraded their plot -> made early items cheaper.
- Balancing method: own playthrough timeline notes (minute 1 first treadmill, minute 5 zone 3...) + quantitative funnels + paid testers (2-3 people, ~1,000-2,000 Robux each, ~3 hours grind) writing a structured log (item, cost, unlock time, zone reached, where they got stuck). Feed logs plus a reference game (Steal an Egg) to GPT to brainstorm rebalancing. Early game fixed first, then mid/late game.
- All-time peak ~20K CCU during admin abuse; creator believes a fixed launch D1 would have scaled higher.
- Monetization: launch with strong monetization from day one. Whale products (limited character "Locust", 1,000 in stock at 1,000 Robux; admin treadmill) were added ~2 weeks late. Limiteds with real scarcity sold well; a snake-corgi limited targeted the ~50% female audience.
- Regrets: selling cash packs and overly generous admin-abuse spam likely broke the economy; don't make paid items too OP.
- Mono structure: spam consumables (instant hatch) and cheap stacked entry products (speed multiplier tier 1 at 5 Robux had 61,000 sales; tier 2 at 9 Robux; up to ~tier 12) to cross the player-to-payer threshold (a "loss leader" idea).
- ARPDAU went from ~0.9-1.0 to ~2.0 after adding whale sinks; dipped and recovered to ~2.0 after fixing mobile shop UX.
- In-game feedback prompt (a mailbox players walk up to) plus AI summarization of feedback (lag, inventory, balance themes).
- Have a dedicated tester group before launch and a separate published test place (bugs appear on live Roblox that don't in Studio). Testers found economy-breaking exploits (a tester reaching a quadrillion cash).
- Team: give modelers an AI-made art-style reference from the start (8 modelers churned, 3 inconsistent art styles, ~$800 wasted on AI-generated badly rigged models, ~$300 wasted on a scrapped map). "Hire fast, fire faster"; don't accept repeated missed deadlines; one bad team member can poison culture.
- Closing pitch: new FPS game after ~6 months of work; "use slop to stack cash, then fund passion projects".

## Actionable checklist
1. Instrument an onboarding funnel with an event for every step; find the biggest drop-off.
2. Remove friction in the first 90 s: auto-equip, pre-filled inventory, no shop trips before they are needed.
3. Make the first core action an exaggerated wow moment.
4. Teach only the core loop up front; move everything else into trigger-based contextual tutorials.
5. Instrument progression milestones (each purchase tier/zone) as funnels.
6. Playtest on a fresh alt account and write a minute-by-minute progression timeline.
7. Pay 2-3 testers to grind ~3 h and log costs/unlock times/stuck points in a fixed format; give logs + reference-game data to an AI to propose rebalancing.
8. Ship whale products (scarce limiteds) and consumables at launch; avoid cash packs and OP paid items.
9. Add cheap stacked entry-level products (5, 9 Robux...) to convert first-time payers.
10. Add an in-game feedback prompt; summarize feedback with AI.
11. Run a tester group and a published test place before launch.
12. Provide an art style guide/references to all contractors; replace non-delivering members quickly.

## Related
- [[Game Design]]
- [[Tizzy RBLX]]
- [[Roblox Game Design Lessons]]
